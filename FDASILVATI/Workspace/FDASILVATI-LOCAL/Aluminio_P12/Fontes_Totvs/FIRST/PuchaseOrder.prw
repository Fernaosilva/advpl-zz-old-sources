#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Seller

WSRESTFUL PurchaseOrder DESCRIPTION "API para retornar pedidos de compra em aberto" PATH "/first/api/v1/purchaseorder" MODULE "002"

WSDATA inidate AS STRING OPTIONAL
WSDATA enddate AS STRING OPTIONAL
WSDATA status AS STRING OPTIONAL
WSDATA product AS STRING OPTIONAL
WSDATA productId AS STRING OPTIONAL
WSDATA provider AS STRING OPTIONAL
WSDATA max AS STRING OPTIONAL
WSDATA page AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA branches AS STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna os pedidos de compra" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/PurchaseOrder/{id} || /PurchaseOrder?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE inidate,enddate,status,product,productId, max, order, provider, page, branches WSSERVICE PurchaseOrder
#IFDEF TOP
Local lRet := .F.
Local nLen := Len(::AURLPARMS) //Os parâmetros de url
Local cTmp
TRY

	::SetContentType("application/json") //Seta o contenttype

	If nLen >= 2 .And. Upper(::AURLPARMS[2]) == "ITEMS"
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
	
	cQuery := " C8_FILIAL AS branch, C8_ITEM AS id,"
	cQuery += " C8_CODPROD AS productid, C8_DESCRI AS product,"
	cQuery += " C8_QUANT AS quantity, C8_PRCUNI AS price,"
	cQuery += " C8_TOTAL AS total, "
	cQuery += " C8_LOCAL AS storage"
	cQuery += " FROM SC8"
	cQuery += " INNER JOIN SB1"
	cQuery += " ON C8_CODPROD = B1_CODPROD AND SB1.D_E_L_E_T_ = ' '"
	cQuery += " AND B1_FILIAL = '" + xFilial('SB1') +"'"
	cQuery += " WHERE SC8.D_E_L_E_T_ = ' '"
	cQuery += " AND " + SmWhereFilial("SC8", ::branches)
	cQuery += " AND C8_NUMPED = '" + ::AURLPARMS[1] + "'"	
	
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
Local cSelect
Local cOrderBy
Local cStatus
Local nTop
Local nPage
Local nOffset
Local nCount

	cTmp    := GetNextAlias()
	
	/*If !SmVldOrder(::order, {"DATA", "ID", "PROVIDER", "PRODUCT" })
		THROW "Invalid order '" + ::order + "'"
	EndIf*/

	SmRestVldBasic(self)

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

	cQuery  += " C7_FILIAL AS BRANCH,"
	cQuery  += " C7_NUMPED AS ID, C7_EMISSAO AS DATE, C7_STATUS AS STATUS, C7_PESSOA AS PROVIDERID,"
	cQuery  += " A1_NOME as PROVIDER"
	cQuery  += " FROM SC7 "
	cQuery  += " INNER JOIN SA1 ON SA1.A1_FILIAL = '" + xFilial('SA1') + "' And SA1.D_E_L_E_T_ = ' '"
	cQuery  += 				" and SA1.A1_PESSOA = SC7.C7_PESSOA "		
	cQuery  += " WHERE SC7.D_E_L_E_T_  = ' '  and " + SmWhereFilial("SC7", ::branches)
	
	if nLen == 1
		cQuery += " And C7_NUMPED = '" + ::AURLPARMS[1] + "'"
		//cTmp := SmRestUnique(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy)
		cTmp := SmRestSet(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy, nOffset, nTop)
		lRet := !Empty(cTmp)
	else
		lRet := .T.
		If !Empty(::product) .or. !Empty(::productId)
			cQuery  += " And EXISTS (SELECT C7_NUMPED"
			cQuery  += 						" FROM SC8"
	
			If !Empty(::product)
				cQuery  += 					" INNER JOIN SB1 ON B1_FILIAL = '" + xFilial("SB1") + "'"
				cQuery  +=									" and B1_CODPROD = C8_CODPROD AND SB1.D_E_L_E_T_ = ' '"
			EndIf
	
			cQuery  += 						" WHERE C8_FILIAL = C7_FILIAL"
			cQuery  += 							" and C8_NUMPED = C7_NUMPED"
			cQuery  += 							" and SC8.D_E_L_E_T_ = ' '"
	
			If !Empty(::product)
				cQuery  += 						" and B1_DESCRI LIKE '%" + SmVldSqlPar(::product) + "%'"
			EndIf
	
			If !Empty(::productId)
				cQuery  += 						" and C8_CODPROD = '" + SmVldSqlPar(::productId) + "'"
			EndIf
			cQuery += ")"
		EndIf
		if !(empty(::provider))
			cQuery  += "And SA1.A1_NOME LIKE '%" + SmSqlPar(::provider) + "%'"
		endif
		if !(empty(::inidate))
			cQuery  += " And SC7.C7_EMISSAO >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
		endif
		if !(empty(::enddate))
			cQuery  += " And SC7.C7_EMISSAO <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
		endif
	 	if !empty(::status)
	 		cStatus := StrToKArr(SmVldSqlPar(::status), ",")
			cStatus := Join(cStatus, ",", {|cItem| "'" + SmVldSqlPar(cItem) + "'"})
			cQuery  += " And SC7.C7_STATUS IN (" + cStatus + ")"
		endif
			
		if !(empty(::order))
			cOrderBy  += "ORDER BY " + ::order
		endif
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
cJson += '"date":' + SmTrimJson(DATE)
cJson += ',"id":' + SmTrimJson(ID)
cJson += ',"provider":' + SmTrimJson(PROVIDER)
cJson += ',"status":' + SmTrimJson(STATUS)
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
cJson += ',"storage":' + SmTrimJson(storage)

cJson += '}'

::SetResponse(cJson)

Return cJson