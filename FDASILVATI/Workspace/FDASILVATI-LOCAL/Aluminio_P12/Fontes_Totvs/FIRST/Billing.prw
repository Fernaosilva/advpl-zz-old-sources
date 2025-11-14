#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Seller

WSRESTFUL Billing DESCRIPTION "API para retornar os títulos a pagar e receber" PATH "/first/api/v1/billing" MODULE "001"
WSDATA iniDate AS STRING OPTIONAL
WSDATA endDate AS STRING OPTIONAL
WSDATA max AS STRING OPTIONAL
WSDATA name AS STRING OPTIONAL
WSDATA type AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA movementType as STRING OPTIONAL
WSDATA description as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna os títulos a pagar e receber" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/Billing/{id} || /Billing?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE iniDate, endDate, movementType, name, max, order, page,description, branches WSSERVICE Billing
Local lRet := .F.
Local nLen := Len(::AURLPARMS) //Os parâmetros de url
Local lNotFirst := .F.
Local cTmp
Local lUnion := .F.
Local cQuery := ""
Local cSelect
Local cOrderBy
Local nTop
Local nPage
Local nOffset
Local nCount
Local cType
Local cParcela
Local cAux
Local cAuxQry
Local oErr

::SetContentType("application/json") //Seta o contenttype
//TODO: VALOR E SALDO NOS TITULOS
#IFDEF TOP
TRY
	If nLen > 0 .And. !Empty(::AURLPARMS[1]) .And. ::AURLPARMS[1] $ "CDcd"
		cType := Upper(::AURLPARMS[1])
	Endif
	
	If Empty(cType) .And. Empty(::movementType)
		cType := "All"
	EndIf
	
	/*If !SmVldOrder(::order, {"ID", "PARCEL", "TYPE", "ISSUE", "EXPIRATION", "NAME", "VALUE", "PAID" })
		THROW "Invalid order '" + ::order + "'"
	EndIf*/
	
	If !SmVldNumeric(::max)
		UserException("Invalid max '" + ::max + "'")
	EndIf
	
	If nLen > 2 .And. !SmVldNumeric(::AURLPARMS[3]) .And. Upper(::AURLPARMS[3]) != "NULL" 
		UserException("Invalid parc '" + ::AURLPARMS[3] + "'")
	EndIf

	SmRestVldBasic(self)
	
		
	cQuery   := ""
	cOrderBy := ""
	cSelect := ""
	If !Empty(::page)
		nPage := Val(::page)
	EndIf

	If Empty(npage)
		nPage := 1
	Endif

	cSelect  := "SELECT"
	If !Empty(::max)
		nTop := Val(::max)
		nOffset := (nPage - 1) * nTop
		nTop := nTop +  nOffset
		cSelect += " TOP " + cvaltochar(nTop) + " * FROM ("
	Else
		cQuery += " * FROM ("
		nTop := 0
		nOffset := 0
	EndIf
	
	If cType == "All" .Or. cType == "C" .Or. Upper(::movementType) == "C" 
		//Pesquisa de títulos a receber a partir do nome
		If Empty(::max)
			cQuery  += "SELECT"
		Else
			cSelect  += " SELECT "
		EndIf
		
		cQuery  += " E1_FILIAL AS BRANCH, "
		cQuery  += " E1_NUM AS ID, E1_PARCELA AS PARCEL, "
		cQuery  += " 'C' AS MovementType, E1_EMISSAO AS issue, A1_NOME AS person, E1_VENCTO AS expiration,"
		cQuery  += " E1_DESCRI as description," 
		cQuery  += " E1_PESSOA AS PersonId, E1_TIPO AS type,E1_SERIE AS serial,"
		cQuery  += " E1_VALOR AS VALUE, E1_SALDO AS PAID"
		cQuery  += " FROM SE1"
		cQuery  += " INNER JOIN SA1 ON SA1.A1_FILIAL = '" + xFilial('SA1') + "' AND SA1.D_E_L_E_T_ = ' '" 	
		cQuery  += " AND E1_PESSOA = A1_PESSOA "
		cQuery  += " WHERE SE1.D_E_L_E_T_ = ' ' and " + SmWhereFilial("SE1", ::branches)

		if !(empty(::inidate))
			cQuery  += " And E1_VENCTO >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
		endif
		if !(empty(::enddate))
			cQuery  += " And E1_VENCTO <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
		endif
		if nLen > 1
			cQuery += " And E1_NUM = '" + SmSQLPar(::AURLPARMS[2]) + "'"
		EndIf
		if nLen > 2
			cQuery += " And E1_PARCELA = '"
			cQuery += IIf(UPPER(::AURLPARMS[3]) == "NULL" .Or. Val(::AURLPARMS[3]) == 0 ;
						, Padl("", Len(SE1->E1_PARCELA)) ;
						, Padl(::AURLPARMS[3], Len(SE1->E1_PARCELA), "0")) ;
					 + "'"
		EndIf
		if nLen > 3
			//TODO - Bolar um esquema de enumeration mais adequado que um código numérico
			cAux := ::AURLPARMS[4]
			cQuery += " And E1_TIPO = '" + cAux + "'"
		EndIf
		if nLen > 4
			cAux := ::AURLPARMS[5]
			cQuery += " And E1_PESSOA = '" + SmSQlPar(cAux) + "'"
		EndIf
		if nLen > 5
			cAux := ::AURLPARMS[6]
			If Upper(cAux) == "NULL"
				cAux := PaDl("", Len(SE1->E1_SERIE))
			Endif
			cQuery += " And E1_SERIE = '" + SmSQlPar(cAux) + "'"
		EndIf
		If !Empty(::name)
			cQuery += " AND A1_NOME LIKE '%"+ SmSQLPar(::name) + "%' "
		EndIf
		If !Empty(::description)
			cQuery += " AND E1_DESCRI LIKE '%"+ SMSQLPar(::description) + "%' "
		EndIf
		lUnion := .T.
	Endif

	If cType == "All" .Or. cType == "D" .Or. Upper(::movementType) == "D"
		//Pesquisa de títulos a pagar a partir do nome
		If lUnion
			cQuery += " UNION "
		EndIf
		If Empty(::max) .Or. cType == "All"
			cQuery  += "SELECT"
		ElseIf cType != "All"
			cSelect  += " SELECT "
		EndIf
		
		cQuery  += " E2_FILIAL AS BRANCH, "
		cQuery  += " E2_NUM AS ID, E2_PARCELA AS PARCEL,"
		cQuery  += " 'D' AS MovementType, E2_EMISSAO AS issue, A1_NOME AS person, E2_VENCTO AS expiration,"
		cQuery  += " E2_DESCRI as description,"
		cQuery  += " E2_PESSOA AS PersonId, E2_TIPO AS type,E2_SERIE AS serial,"
		cQuery  += " E2_VALOR AS VALUE, E2_SALDO AS PAID"
		cQuery  += " FROM SE2"
		cQuery  += " INNER JOIN SA1 ON SA1.A1_FILIAL = '" + xFilial('SA1') + "' AND SA1.D_E_L_E_T_ = ' '" 	
		cQuery  += " AND E2_PESSOA = A1_PESSOA "
		cQuery  += " WHERE SE2.D_E_L_E_T_ = ' ' and " + SmWhereFilial("SE2", ::branches)

		if !(empty(::inidate))
			cQuery  += " And E2_VENCTO >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
		endif
		if !(empty(::enddate))
			cQuery  += " And E2_VENCTO <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
		endif
		if nLen > 1
			cQuery += " And E2_NUM = '" + SMSQLPar(::AURLPARMS[2]) + "'"
		EndIf
		if nLen > 2
			cQuery += " And E2_PARCELA = '"
			cQuery += IIf(UPPER(::AURLPARMS[3]) == "NULL" .Or. Val(::AURLPARMS[3]) == 0 ;
						, Padl("", Len(SE2->E2_PARCELA)) ;
						, Padl(::AURLPARMS[3], Len(SE2->E2_PARCELA), "0")) ;
					 + "'"
		EndIf
		if nLen > 3
			//TODO - Bolar um esquema de enumeration mais adequado que um código numérico
			cAux := ::AURLPARMS[4]
			cQuery += " And E2_TIPO = '" + cAux + "'"
		EndIf
		if nLen > 4
			cAux := ::AURLPARMS[5]
			cQuery += " And E2_PESSOA = '" + SmSQlPar(cAux) + "'"
		EndIf
		if nLen > 5
			cAux := ::AURLPARMS[6]
			If Upper(cAux) == "NULL"
				cAux := PaDl("", Len(SE2->E2_SERIE))
			Endif
			cQuery += " And E2_SERIE = '" + SmSQlPar(cAux) + "'"
		EndIf
		If !Empty(::name)
			cQuery += " AND A1_NOME LIKE '%"+ SMSQLPar(::name) + "%' "
		EndIf
		If !Empty(::description)
			cQuery += " AND E2_DESCRI LIKE '%"+ SMSQLPar(::description) + "%' "
		EndIf
	EndIf
	
	cOrderBy  += ") as orig"
	
	If Empty(::max)
		cAuxQry := ") AS orig"
	EndIf
	
	if nLen > 5		
		cTmp := SmRestUnique(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy,,, cAuxQry)
		lRet := !Empty(cTmp)
	else
		lRet := .T.
		
		if !(empty(::order))
			cOrderBy += " ORDER BY " + ::order
		endif
		
		cTmp := SmRestSet(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy, nOffset, nTop, cAuxQry)
	EndIf
	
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

Static Function GetJson(self)

Local cJson := '{'

SmJsonBranch(self, @cjson)
cJson += '"id":' + SmTrimJson(ID)
cJson += ',"parcel":' + SmTrimJson(PARCEL)
cJson += ',"movementType":' + SmTrimJson(movementType)
cJson += ',"type":' + SmTrimJson(type)
cJson += ',"description":' + SmTrimJson(description)
cJson += ',"issue":' + SmTrimJson(issue)
cJson += ',"expiration":' + SmTrimJson(expiration)
cJson += ',"personId":' + SmTrimJson(personId)
cJson += ',"person":' + SmTrimJson(person)
cJson += ',"value":' + SmTrimJson(VALUE)
cJson += ',"serial":' + SmTrimJson(serial)
cJson += ',"paid":' + SmTrimJson(PAID)
cJson += '}'

::SetResponse(cJson)

Return cJson