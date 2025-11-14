#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Seller

WSRESTFUL BillingGrouping DESCRIPTION "API para retornar totais de títulos agrupados por data" PATH "/first/api/v1/billingGrouping" MODULE "001"

WSDATA inidate AS STRING OPTIONAL
WSDATA enddate AS STRING OPTIONAL
WSDATA customer AS STRING OPTIONAL
WSDATA customerId AS STRING OPTIONAL
WSDATA movementType AS STRING OPTIONAL //Tipo de título: Debit ou Credit
WSDATA group AS STRING OPTIONAL //Agrpamento
WSDATA order AS STRING OPTIONAL //Order
WSDATA highlighted AS STRING OPTIONAL //true ou false
WSDATA max AS STRING OPTIONAL
WSDATA page AS STRING OPTIONAL
WSDATA branches AS STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna totais de títulos a pagar e a receber agrupados por data" ; //"Retorna totais de títulos a pagar e a receber agrupados por data"
				WSSYNTAX "/BillingGrouping?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE inidate, enddate, customer, customerId, movementType, group, order,highlighted, max, page, branches WSSERVICE BillingGrouping
Local lRet := .F.
Local lNotFirst := .F.
Local cFields := ""
Local aStruct
Local cTmp
Local lUnion := .F.
Local cSelect
Local cOrderBy
Local nTop
Local nPage
Local nOffset
Local nCount
Local oErr

::SetContentType("application/json") //Seta o contenttype

//TODO: vencimento real, filtrar por indicador de gestão

#IFDEF TOP
TRY
	If !Empty(::group)		
		::Group := Upper(::group)
	Endif
	
	/*If !SmVldOrder(::order, {"TOTAL", "EXPIRATION", "CUSTOMER", "CUSTOMERID", "TYPE"})
		THROW "Invalid order '" + ::order + "'"
	EndIf*/	

	SmRestVldBasic(self)

	If !Empty(::movementType)
		::movementType := Upper(::movementType)
	Endif

	cSelect  := "SELECT"
	cQuery   := ""
	cOrderBy := ""
	If !Empty(::page)
		nPage := Val(::page)
	EndIf

	If Empty(npage)
		nPage := 1
	Endif

	If !Empty(::max)
		nTop := Val(::max)
		nOffset := (nPage - 1) * nTop
		nTop := nTop +  nOffset
		cSelect += " TOP " + cvaltochar(nTop)
	Else
		nTop := 0
		nOffset := 0
	EndIf

	If !Empty(::max)
		cSelect  += " * FROM (SELECT"
	EndIf
	
	cQuery  += " SUM(total) as total"
	cQuery  += IIF(HasType(::group), ",type", "")
	cQuery  += IIF(HasExp(::group), ",expiration", "")
	cQuery  += IIF(HasCust(::group), ",max(customer) as customer, max(customerId) as customerId", "")

	cQuery  += " FROM ("
	If Empty(::movementType) .Or. "C" $ ::movementType 
		//Total que deve ser recebido no dia ou data solicitada
		cQuery  += "SELECT"
		cQuery  += 	" E1_SALDO AS TOTAL,'C' as type,E1_VENCTO as expiration"
		If !Empty(::customerId) .Or. !Empty(::customer) .or. HasCust(::group)
			cQuery  += ",A1_PESSOA AS customerId,A1_NOME AS customer"
		Endif
		cQuery  += " FROM SE1"
		If !Empty(::customer) .Or. !Empty(::customerId) .or. HasCust(::group)
			cQuery  += " INNER JOIN SA1 ON A1_PESSOA = E1_PESSOA AND SA1.D_E_L_E_T_ = ' '"
			If !Empty(::customerId)
				cQuery  += " and A1_PESSOA = '" + SmVldSqlPar(::customerId) + "'"
			EndIf
			If !Empty(::customer)
				cQuery  += " and A1_NOME LIKE '%" + SmVldSqlPar(::customer) + "%'"
			EndIf
		EndIf
		
		If !Empty(::highlighted)
			cQuery  += " INNER JOIN SA6 ON SA6.A6_BANCO = E1_BANCO"
		EndIf 
		
		cQuery  += " WHERE SE1.D_E_L_E_T_ = ' ' And " + SmWhereFilial('SE1', ::branches) 
		cQuery  += " AND E1_SALDO > 0"
		cQuery  += " AND E1_TIPO <> 'A'"
		cQuery  += " AND RTRIM(E1_STATUS) = ''"
		
		If !Empty(::highlighted)
			If ::highlighted == "TRUE"
				cQuery  += " AND A6_GESTAO = 1"
			Else
				cQuery  += " AND A6_GESTAO = 2"
			EndIf
		EndIf 

		if !(empty(::inidate))
			cQuery  += " And E1_VENCREA >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
		endif
		if !(empty(::enddate))
			cQuery  += " And E1_VENCREA <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
		endif

		lUnion := .T.
	EndIf
	If Empty(::movementType) .Or. "D" $ ::movementType
		//Total que deve ser pago no dia ou data solicitada
		If lUnion
			cQuery  += " UNION "
		EndIf
		cQuery  += "SELECT"
		cQuery  += " -E2_SALDO AS TOTAL, 'D' as type,E2_VENCTO as expiration"
		If !Empty(::customerId) .Or. !Empty(::customer) .or. HasCust(::group)
			cQuery  += ",A1_PESSOA AS customerId,A1_NOME AS customer"
		Endif
		cQuery  += " FROM SE2"
		If !Empty(::customer) .Or. !Empty(::customerId) .or. HasCust(::group)
			cQuery  += " INNER JOIN SA1 ON A1_PESSOA = E2_PESSOA AND SA1.D_E_L_E_T_ = ' '"
			If !Empty(::customerId)
				cQuery  += " and A1_PESSOA = '" + SmVldSqlPar(::customerId) + "'"
			EndIf
			If !Empty(::customer)
				cQuery  += " and A1_NOME LIKE '%" + SmVldSqlPar(::customer) + "%'"
			EndIf
		EndIf
		If !Empty(::highlighted)
			cQuery  += " INNER JOIN SA6 ON SA6.A6_BANCO = E2_BANCO"
		EndIf 
		
		cQuery  += " WHERE SE2.D_E_L_E_T_ = ' ' and " + SmWhereFilial("SE2", ::branches) 
		cQuery  += " AND E2_SALDO > 0"
		cQuery  += " AND E2_TIPO <> 'B'"
		cQuery  += " AND RTRIM(E2_STATUS) = ''"
		
		If !Empty(::highlighted)
			If ::highlighted == "TRUE"
				cQuery  += " AND A6_GESTAO = 1"
			Else
				cQuery  += " AND A6_GESTAO = 2"
			EndIf
		EndIf 
		
		if !(empty(::inidate))
			cQuery  += " And E2_VENCREA >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
		endif
		if !(empty(::enddate))
			cQuery  += " And E2_VENCREA <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
		endif
	EndIf
	cQuery  += ") AS orig"

	If !Empty(::max)
		cOrderBy  += ") as orig"
	EndIf

	If !Empty(::group)
		cQuery += " GROUP BY " + ::group
		If !Empty(::order)
			cOrderBy += " ORDER BY " + ::order
		Else
			cOrderBy += " ORDER BY " + ::group
		Endif
	EndIf
	

	lRet := .T.
	
	/*If !HasType(cGroup)
		cFields += '"All" as type'
	Endif
	If !HasExp(cGroup)
		If !Empty(cFields)
			cFields += ","
		EndIf
		cFields += '"All" as expiration'
	Endif
	If !HasCust(cGroup)
		If !Empty(cFields)
			cFields += ","
		EndIf
		cFields += '"All" as customer, "All" as customerId'
	Endif*/

	cTmp := SmRestSet(self, {|| GetJson(self, aStruct, cFields) }, cSelect, cQuery, cOrderBy, nOffset, nTop)

CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

If Select(cTmp) > 0
	(cTmp)->(dbCloseArea())
EndIf

#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
#ENDIF

Return lRet

Static Function GetJson(self, aStruct, cFields)
Local cJson := SmReg2Json(, aStruct, cFields)

::SetResponse(cJson)

Return cJson

Static Function HasType(cgroup)

Return !Empty(cGroup) .And. "TYPE" $ cGroup

Static Function HasExp(cgroup)

Return !Empty(cGroup) .And. "EXPIRATION" $ cGroup

Static Function HasCust(cgroup)

Return !Empty(cGroup) .And. ("CUSTOMER" $ cGroup .or. "CUSTOMERID" $ cGroup)