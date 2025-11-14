#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Seller
//TODO: situação do estoque e estoque zerado
WSRESTFUL GroupedStock DESCRIPTION "API para retornar o estoque" PATH "/first/api/v1/groupedstock" MODULE "003"

WSDATA product AS STRING OPTIONAL
WSDATA stock AS STRING OPTIONAL
WSDATA minimal AS STRING OPTIONAL
WSDATA max AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA fullInfo AS STRING OPTIONAL
WSDATA page AS STRING OPTIONAL
WSDATA storage AS STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna o estoque de cada produto" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/GroupedStock/* || /GroupedStock?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE product, max, order, minimal, fullInfo, page, storage, stock WSSERVICE GroupedStock
Local lRet := .F.
Local nLen := Len(::AURLPARMS) //Os parâmetros de url
Local lNotFirst := .F.
Local cSelect
Local cOrderBy
Local lDesc
Local cTmp
Local cSellers
Local lhaving := .F.
Local nTop
Local nPage
Local nOffset
Local nCount
Local aFilters
Local aValues
Local oErr

::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP
TRY
	cTmp    := GetNextAlias()
	
	/*If !SmVldOrder(::order, {"PRODUCTID", "PRODUCT", "STOCK", "STATUS", "STORAGE", "MINIMAL" })
		THROW "Invalid order '" + ::order + "'"
	EndIf*/
	
	SmVldSqlPar(::product)
	SmVldSqlPar(::stock)
	
	//SmRestVldBasic(self)
	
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

	cQuery  += " B2_CODPROD AS PRODUCTID, SUM(B2_QATU) AS STOCK"
	lDesc := (Empty(::fullInfo) .Or. Upper(::fullInfo) == "TRUE") .Or. !Empty(::product)
	If lDesc
		cQuery += ", MAX(B1_DESCRI) AS PRODUCT"
		cQuery += ", MAX(B2_LOCAL) AS storage"
		cQuery += ", MAX(B1_EMIN) AS minimal"
		cQuery += ", CASE WHEN SUM(B2_QATU) = 0 then 'Zerado'" 
		cQuery += 		" WHEN SUM(B2_QATU) > MAX(B1_EMIN) then 'Em dia'"
		cQuery += 		" ELSE 'Abaixo do mínimo'"
 		cQuery += " END AS status"
	EndIf
	if nLen > 0
		cQuery += ", B2_LOTE as lot"
	Endif
	cQuery  += 				" FROM SB2 "
	If lDesc
		cQuery  += 				" INNER JOIN SB1 ON SB1.B1_FILIAL = '" + xFilial('SB1') + "' "
		cQuery  += 				" AND SB1.B1_CODPROD = B2_CODPROD "
		cQuery  += 				" AND SB1.D_E_L_E_T_ = ' '"
	Endif
	
	cQuery += " WHERE B2_FILIAL = '" + xFilial("SB2") + "' And SB2.D_E_L_E_T_ = ' '"
	If !Empty(::storage)
		cQuery += " and B2_LOCAL = '" + ::storage + "'"
	Endif

	if nLen < 3
		lRet := .T.
		if nLen > 0
			cQuery += " And B2_QATU > 0"
			cQuery += " And B2_CODPROD = '" + ::AURLPARMS[1] + "'"
		EndIf
		
		If nlen > 1
			cQuery += " And B2_LOCAL = '" + ::AURLPARMS[2] + "'"
		Endif

		cQuery  += " And B2_QATU >= 0"

		if !(empty(::product))
			cQuery  += " And SB1.B1_DESCRI LIKE '%" + SmVldSqlPar(::product) + "%'"
		endif

		cQuery += " GROUP BY B2_CODPROD, B2_LOCAL"
		If nLen > 0
			cQuery += ",B2_LOTE"
		EndIf

		if !(empty(::stock))
			If lhaving
				cQuery += " And "
			Else
				cQuery += " HAVING "
			EndIf
			cQuery  += "SUM(B2_QATU) >= " + SmVldSqlPar(::stock)
			lhaving = .T.
		endif

		if !(empty(::minimal))
			If lhaving
				cQuery += " And "
			Else
				cQuery += " HAVING "
			EndIf
			cQuery  += "MAX(B1_EMIN) >= " + SmVldSqlPar(::minimal)
		endif
		
		if !(empty(::order))
			cOrderBy += " ORDER BY " + Upper(::order)
		endif
		
		cTmp := SmRestSet(self, {|| GetJson(self, lDesc) }, cSelect, cQuery, cOrderBy, nOffset, nTop)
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

Static Function GetJson(self, lDesc, lLot)

Local cJson := '{'

cJson += '"productid":' + SmTrimJson(PRODUCTID)
if lDesc
	cJson += ',"product":' + SmTrimJson(PRODUCT)
	cJson += ',"minimal":' + SmTrimJson(minimal)
	cJson += ',"storage":' + SmTrimJson(storage)
	cJson += ',"status":' + SmTrimJson(status)
EndIf
cJson += ',"stock":' + SmTrimJson(STOCK)
if lLot
	cJson += ',"lot":' + SmTrimJson(lot)
EndIf
cJson += '}'

::SetResponse(cJson)

Return cJson