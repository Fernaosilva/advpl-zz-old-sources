#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Seller

WSRESTFUL Selling DESCRIPTION "API para retornar pedidos em aberto" PATH "/first/api/v1/selling" MODULE "004"

WSDATA inidate AS STRING OPTIONAL
WSDATA enddate AS STRING OPTIONAL
WSDATA status AS STRING OPTIONAL
WSDATA sellers AS STRING OPTIONAL
WSDATA product AS STRING OPTIONAL
WSDATA productId AS STRING OPTIONAL
WSDATA customer AS STRING OPTIONAL
WSDATA customerId AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page AS STRING OPTIONAL
WSDATA branches AS STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna os pedidos" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/Selling/* || /Selling?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE inidate,enddate,status,sellers,product,productId,customer,customerId,order,max, page, branches WSSERVICE Selling 
#IFDEF TOP
Local lRet := .F.
Local nLen := Len(::AURLPARMS) //Os parâmetros de url
Local oErr
Local cTmp

TRY
	::SetContentType("application/json") //Seta o contenttype

	If nLen >= 3 .And. Upper(::AURLPARMS[3]) == "ITEMS"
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
	
	cQuery += " D2_FILIAL AS branch,"
	cQuery := " D2_ITEM AS id,"
	cQuery += " D2_CODPROD AS productid, B1_DESCRI AS product,"
	cQuery += " D2_QUANT AS quantity, D2_PRCUNI AS price,"
	cQuery += " D2_TOTAL AS total, D2_LOTE AS lot,"
	cQuery += " D2_LOCAL AS storage"
	cQuery += " FROM SD2"
	cQuery += " INNER JOIN SB1"
	cQuery += " ON D2_CODPROD = B1_CODPROD AND SB1.D_E_L_E_T_ = ' '"
	cQuery += " AND B1_FILIAL = '" + xFilial('SB1') +"'"
	cQuery += " WHERE SD2.D_E_L_E_T_ = ' '"
	cQuery += " AND " + SmWhereFilial("SD2", ::branches)	
	cQuery += " AND D2_SERIE = '" + ::AURLPARMS[1] + "'"
	cQuery += " AND D2_DOC = '" + ::AURLPARMS[2] + "'"
	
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
Local cSelect
Local cOrderBy
Local nTop
Local nPage
Local nOffset
Local nCount

	/*If !SmVldOrder(::order, {"DATE", "NUMBER", "SERIAL", "CLIENTID", "CLIENT", "SELLERID", "SELLER", "STATE", "TOTAL", "STATUS" })
		THROW "Invalid order '" + ::order + "'"
	EndIf*/						
	
	SmRestVldBasic(self)

	/*If !SmVldOrder(::order, {"STATUS", "DATE", "TOTAL", "SERIAL", "NUMBER", "STATE", "CLIENTID", "CLIENT", "SELLERID", "SELLER"})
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

	cQuery += " F2_FILIAL AS branch,"
	cQuery  +=  " case when F2_STATUS = '1' AND F2_TIPO = '1' then 'NF.Normal'"
	cQuery  +=  		" when F2_STATUS = '1' AND F2_TIPO = '2' then 'NF.Devolucao'"
	cQuery  +=  		" when F2_STATUS = '1' AND F2_TIPO = '3' then 'NF.Complemento de precos'"
	cQuery  +=  		" when F2_STATUS = '1' AND F2_TIPO = '6' then 'NF.Complemento de ICMS'"
	cQuery  +=  		" when F2_STATUS = '1' AND F2_TIPO = '7' then 'NF.Complemento de IPI'"
	cQuery  +=  		" when F2_STATUS = '1' AND F2_TIPO = '4' then 'NF.Beneficiamento'"	
	cQuery  +=  		" when F2_STATUS = '2' then 'NF.Cancelada'"	
	cQuery  += " end as status," 
	cQuery  += " F2_EMISSAO as date, F2_VALBRUT as total, F2_SERIE as serial"
	cQuery  += ", F2_DOC as number, F2_UFEMB as state, F2_PESSOA as customerId, SA1.A1_NOME AS customer"
	cQuery  += ", F2_VEND1 as sellerId, VEND.A1_NOME AS seller"
	cQuery  += " FROM SF2"
	cQuery  += 		" INNER JOIN SA1 ON SA1.A1_FILIAL = '" + xFilial('SA1') +"'"
	cQuery  += 						" and SA1.A1_PESSOA = F2_PESSOA And SA1.D_E_L_E_T_ = ' '"
	cQuery  += 		" INNER JOIN SA1 AS VEND ON VEND.A1_FILIAL = " + xFilial('SA1')
	cQuery  +=				" and VEND.A1_PESSOA = F2_VEND1 And VEND.D_E_L_E_T_ = ' '"
	cQuery  += " WHERE SF2.D_E_L_E_T_  = ' '  and " + SmWhereFilial("SF2", ::branches)
	
	if nLen > 1
		If !SmVldNumeric(::AURLPARMS[2])
			THROW "Invalid document number '" + ::AURLPARMS[2] + "'"
		EndIf
	Endif

	if nLen > 1
		cQuery += " And F2_SERIE = '" + SmVldSqlPar(::AURLPARMS[1]) + "'"
		cQuery += " And F2_DOC = '" + Padl(::AURLPARMS[2], 9, "0") + "'"
		cTmp := SmRestUnique(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy)
		lRet := !Empty(cTmp)
	else
		If nlen > 0
			cQuery += " And F2_SERIE = '" + SmVldSqlPar(::AURLPARMS[1]) + "'"
		Endif
		lRet := .T.
		if !(empty(::inidate))
			cQuery  += " And F2_EMISSAO >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
		endif
		if !(empty(::enddate))
			cQuery  += " And F2_EMISSAO <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
		endif
		If !Empty(::status)
			cStatus := StrToKArr(SmVldSqlPar(::status), ",")
			cStatus := Join(cStatus, ",", {|cItem| "'" + SmVldSqlPar(cItem) + "'"})
			cQuery  += " And F2_STATUS IN (" + cStatus + ")"
		EndIf
	
		If !Empty(::sellers)
			cSellers := StrToKArr(SmVldSqlPar(::sellers), ",")
			cSellers := Join(cSellers, ",", {|cItem| "'" + SmVldSqlPar(cItem) + "'"})
			cQuery  += " And F2_VEND1 IN (" + cSellers + ")"
		EndIf
	
		If !Empty(::product) .Or. !Empty(::productId)
			cQuery  += " And EXISTS (SELECT D2_DOC"
			cQuery  += 						" FROM SD2"
	
			If !Empty(::product)
				cQuery  += 					" INNER JOIN SB1 ON B1_FILIAL = '" + xFilial("SB1") + "'"
				cQuery  +=									" and B1_CODPROD = D2_CODPROD AND SB1.D_E_L_E_T_ = ' '"
			EndIf
	
			cQuery  += 						" WHERE D2_FILIAL = F2_FILIAL"
			cQuery  += 							" and D2_SERIE + D2_DOC = F2_SERIE + F2_DOC"
			cQuery  += 							" and SD2.D_E_L_E_T_ = ' '"
	
			If !Empty(::product)
				cQuery  += 						" and B1_DESCRI LIKE '%" + SmVldSqlPar(::product) + "%'"
			EndIf
	
			If !Empty(::productId)
				cQuery  += 						" and D2_CODPROD = '" + SmVldSqlPar(::productId) + "'"
			EndIf
			cQuery += ")"
		EndIf
	
		If !Empty(::customer)
			cQuery  += " And SA1.A1_NOME LIKE '%" + SmVldSqlPar(::customer) + "%'"
		EndIf
	
		If !Empty(::customerId)
			cQuery  += " And F2_PESSOA = '" + SmVldSqlPar(::customerId) + "'"
		Endif
	
	
		If !Empty(::order)
			cOrderBy := " ORDER BY " + ::order
		EndIf
		cTmp := SmRestSet(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy, nOffset, nTop)
	EndIf
	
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
cJson += '"date":' + SmTrimJson(date)
cJson += ',"number":' + SmTrimJson(number)
cJson += ',"serial":' + SmTrimJson(serial)
cJson += ',"customerId":' + SmTrimJson(customerId)
cJson += ',"customer":' + SmTrimJson(customer)
cJson += ',"sellerId":' + SmTrimJson(sellerId)
cJson += ',"seller":' + SmTrimJson(seller)
cJson += ',"state":' + SmTrimJson(state)
cJson += ',"total":' + SmTrimJson(total)
cJson += ',"status":' + SmTrimJson(status)

cJson += "}"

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