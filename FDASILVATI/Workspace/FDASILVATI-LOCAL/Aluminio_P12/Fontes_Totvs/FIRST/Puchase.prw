#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Seller

WSRESTFUL Purchase DESCRIPTION "API para retornar documentos de entrada" PATH "/first/api/v1/purchase" MODULE "002"

WSDATA inidate AS STRING OPTIONAL
WSDATA enddate AS STRING OPTIONAL
WSDATA status AS STRING OPTIONAL
WSDATA product AS STRING OPTIONAL
WSDATA productId AS STRING OPTIONAL
WSDATA customer AS STRING OPTIONAL
WSDATA customerId AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna documentos de entrada" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/Purchase/* || /Purchase?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE inidate,enddate,status,product,productId,customer,customerId,order,max,page,branches WSSERVICE Purchase
#IFDEF TOP
Local oErr
Local cTmp
Local lRet := .F.
Local nLen := Len(::AURLPARMS) //Os parâmetros de url

TRY
	::SetContentType("application/json") //Seta o contenttype

	If nLen >= 4 .And. Upper(::AURLPARMS[4]) == "ITEMS"
		lRet := GetItens(self, @cTmp)
	Else
		lRet := GetNotas(self, @cTmp)
	EndIf
		
CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

If Select(cTmp) > 0
	(cTmp)->(dbCloseArea())
EndIf

Return lRet

Static Function GetItens(self, cTmp)
	Local lRet := .F.
	Local nLen := Len(::AURLPARMS) //Os parâmetros de url
	Local lNotFirst := .F.
	Local cStatus
	Local nTop
	Local nPage
	Local nOffset
	Local nCount
	Local cSelect
	Local cQuery
	Local cOrderBy
	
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
	
	cQuery := " D1_FILIAL as branch, D1_ITEM AS id,"
	cQuery += " D1_CODPROD AS productid, B1_DESCRI AS product,"
	cQuery += " D1_QUANT AS quantity, D1_PRCUNI AS price,"
	cQuery += " D1_TOTAL AS total, D1_LOTE AS lot,"
	cQuery += " D1_LOCAL AS storage"
	cQuery += " FROM SD1"
	cQuery += " INNER JOIN SB1"
	cQuery += " ON D1_CODPROD = B1_CODPROD AND SB1.D_E_L_E_T_ = ' '"
	cQuery += " AND B1_FILIAL = '" + xFilial('SB1') +"'"
	cQuery += " WHERE SD1.D_E_L_E_T_ = ' '"
	cQuery += " AND " + SmWhereFilial("SD1", ::branches)
	cQuery += " AND D1_PESSOA = '" + ::AURLPARMS[1] + "'"
	cQuery += " AND D1_SERIE = '" + ::AURLPARMS[2] + "'"
	cQuery += " AND D1_DOC = '" + ::AURLPARMS[3] + "'"
	
	if !(empty(::order))
		cOrderBy += " ORDER BY " + ::order
	endif
	
	cTmp := SmRestSet(self, {|| GetJsnItm(self) }, cSelect, cQuery, cOrderBy, nOffset, nTop)
	
	If Select(cTmp) > 0
		lRet := !Empty(cTmp)
		(cTmp)->(dbCloseArea())
	EndIf
Return lRet

Static Function GetNotas(self, cTmp)
	Local lRet := .F.
	Local nLen := Len(::AURLPARMS) //Os parâmetros de url
	Local lNotFirst := .F.
	Local cSellers
	Local cStatus
	Local nTop
	Local nPage
	Local nOffset
	Local nCount	
						
	
	SmRestVldBasic(self)

	/*If !SmVldOrder(::order, {"STATUS", "DATE", "TOTAL", "SERIAL", "NUMBER", "STATE", "CLIENTID", "CLIENT" })
		THROW "Invalid order '" + ::order + "'"
	EndIf*/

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
	
	cQuery  += " F1_FILIAL as branch,"
	cQuery  +=  " case F1_TIPO when '1' then 'NF.Normal' "
	cQuery  +=  				" when '2' then 'NF.Devolucao' "
	cQuery  +=  				" when '3' then 'NF.Complemento de Preco' "
	cQuery  +=  				" when '6' then 'NF.Complemento de ICMS' "
	cQuery  +=  				" when '7' then 'NF. Complemento de IPI' "
	cQuery  +=  				" when '4' then 'NF. Beneficiamento' "
	cQuery  +=  " end as TYPE,"
	cQuery  += " case F1_STATUS when '2' then 'NF. Cancelada' 
	cQuery  += " else 'NF. Ativa' end as STATUS,"
	cQuery  += " case F1_FORMUL when '1' then 0 "
	cQuery  += 				" when '2' then 1 "
	cQuery  += " end as TPFORM,"
	cQuery  +=  " F1_EMISSAO as date, F1_VALBRUT as total, F1_SERIE as serial"
	cQuery  += ", F1_DOC as number, F1_PESSOA as customerId, SA1.A1_NOME AS customer"	
	cQuery  += " FROM SF1"
	cQuery  += 		" INNER JOIN SA1 ON SA1.A1_FILIAL = '" + xFilial('SA1') +"'"
	cQuery  += 						" and SA1.A1_PESSOA = F1_PESSOA And SA1.D_E_L_E_T_ = ' '"	
	cQuery  += " WHERE SF1.D_E_L_E_T_ = ' '  and " + SmWhereFilial("SF1", ::branches)
	
	if nLen > 2
		cQuery += " And F1_PESSOA = '" + SmVldSqlPar(::AURLPARMS[1]) + "'"
		cQuery += " And F1_SERIE = '" + SmVldSqlPar(::AURLPARMS[2]) + "'"
		cQuery += " And F1_DOC = '" + SmVldSqlPar(::AURLPARMS[3]) + "'"
		cTmp := SmRestUnique(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy)
		lRet := !Empty(cTmp)
	Else
		If nLen > 0
			cQuery += " And F1_PESSOA = '" + SmVldSqlPar(::AURLPARMS[1]) + "'"
			If nLen > 1
				cQuery += " And F1_SERIE = '" + SmVldSqlPar(::AURLPARMS[2]) + "'"
			Endif
		Endif
		lRet := .T.
		if !(empty(::inidate))
			cQuery  += " And F1_EMISSAO >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
		endif
		if !(empty(::enddate))
			cQuery  += " And F1_EMISSAO <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
		endif
		If !Empty(::status)
			cStatus := StrToKArr(SmVldSqlPar(::status), ",")
			cStatus := Join(cStatus, ",", {|cItem| "'" + SmVldSqlPar(cItem) + "'"})
			cQuery  += " And F1_STATUS IN (" + cStatus + ")"
		EndIf		
	
		If !Empty(::product) .or. !Empty(::productId)
			cQuery  += " And EXISTS (SELECT D1_DOC"
			cQuery  += 						" FROM SD1"
	
			If !Empty(::product)
				cQuery  += 					" INNER JOIN SB1 ON B1_FILIAL = '" + xFilial("SB1") + "'"
				cQuery  +=									" and B1_CODPROD = D1_CODPROD AND SB1.D_E_L_E_T_ = ' '"
			EndIf
	
			cQuery  += 						" WHERE D1_FILIAL = F1_FILIAL"
			cQuery  += 							" and D1_SERIE + D1_DOC = F1_SERIE + F1_DOC"
			cQuery  += 							" and SD1.D_E_L_E_T_ = ' '"
	
			If !Empty(::product)
				cQuery  += 						" and B1_DESCRI LIKE '%" + SmVldSqlPar(::product) + "%'"
			EndIf
	
			If !Empty(::productId)
				cQuery  += 						" and D1_CODPROD = '" + SmVldSqlPar(::productId) + "'"
			EndIf
			cQuery += ")"
		EndIf
	
		If !Empty(::customer)
			cQuery  += " And SA1.A1_NOME LIKE '%" + SmVldSqlPar(::customer) + "%'"
		EndIf
	
		If !Empty(::customerId)
			cQuery  += " And F1_PESSOA = '" + SmVldSqlPar(::customerId) + "'"
		Endif	
	
		if !(empty(::order))
			cOrderBy += " ORDER BY " + ::order
		endif
				
		cTmp := SmRestSet(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy, nOffset, nTop)
	EndIf
	
	If Select(cTmp) > 0
		(cTmp)->(dbCloseArea())
	EndIf
Return lRet

#ELSE

	SetRestFault(500, "Not implemented for non SQL environments", .T.)
Return lRet

#ENDIF

Static Function GetJson(self)
Local cJson := '{'

SmJsonBranch(self, @cjson)
cJson += '"date":' + SmTrimJson(date)
cJson += ',"number":' + SmTrimJson(number)
cJson += ',"serial":' + SmTrimJson(serial)
cJson += ',"customerId":' + SmTrimJson(customerId)
cJson += ',"customer":' + SmTrimJson(customer)
cJson += ',"status":' + SmTrimJson(status)
cJson += ',"type":' + SmTrimJson(type)
cJson += ',"tpform":' + SmTrimJson(tpform)
cJson += ',"total":' + SmTrimJson(total)
cJson += '}'

::SetResponse(cJson)

Return cJson

Static Function GetJsnItm(self)

Local cJson := '{'

cJson += '"id":' + SmTrimJson(id)
cJson += ',"productid":' + SmTrimJson(productid)
cJson += ',"product":' + SmTrimJson(product)
cJson += ',"quantity":' + SmTrimJson(quantity)
cJson += ',"price":' + SmTrimJson(price)
cJson += ',"total":' + SmTrimJson(total)
cJson += ',"lot":' + SmTrimJson(lot)
cJson += ',"storage":' + SmTrimJson(storage)

cJson += '}'

::SetResponse(cJson)

Return cJson