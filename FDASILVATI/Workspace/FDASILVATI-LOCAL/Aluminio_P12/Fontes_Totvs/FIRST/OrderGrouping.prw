#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"


WSRESTFUL OrderGrouping DESCRIPTION "API para retornar agrupamento de pedido de venda" PATH "/first/api/v1/ordergrouping" MODULE "004"

WSDATA inidate AS STRING OPTIONAL
WSDATA enddate AS STRING OPTIONAL
WSDATA group AS STRING OPTIONAL
WSDATA status AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna faturamento total (notas nao canceladas)" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/orderGrouping/{id} || /orderGrouping?"
				

END WSRESTFUL

WSMETHOD GET WSRECEIVE inidate,enddate,group,status,order,max,page,branches WSSERVICE OrderGrouping
Local lRet := .T.
Local cTmp
Local lNotFirst := .F.
Local cStatus
Local nTop
Local nPage
Local nOffset
Local nCount
Local cSelect
Local cOrderBy
Local oErr
::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP
TRY
	/*If !SmVldOrder(::order, {"grouping", "description", "orders", "total" })
		THROW "Invalid order '" + ::order + "'"
	EndIf*/	

	SmRestVldBasic(self)
	
	cTmp    := GetNextAlias()
	cSelect  := "SELECT"
	cQuery   := ""
	cOrderBy := ""
	Default ::group := ""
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
	If !Empty(::group)
		::group := Upper(Left(::group, 1))
	EndIf
	If ::group == "S"
		cQuery += " (SELECT TOP 1 A1_NOME FROM SA1 WHERE A1_FILIAL = '" + xFilial("SA1") + "' and A1_PESSOA = grouping and D_E_L_E_T_ = ' ') as description,"
	ElseIf ::group == "C"
		cQuery += " (SELECT TOP 1 A1_NOME FROM SA1 WHERE A1_FILIAL = '" + xFilial("SA1") + "' and A1_PESSOA = grouping and D_E_L_E_T_ = ' ') as description,"	
	ElseIf ::group == "P"
		cQuery += " (SELECT TOP 1 B1_DESCRI FROM SB1 WHERE B1_FILIAL = '" + xFilial("SB1") + "' and B1_CODPROD = grouping and D_E_L_E_T_ = ' ') as description,"
	endif
	If !Empty(::group)
		cQuery += " grouping,"
	endif
	
	cQuery  += " COUNT (*) as orders, Round(SUM(total), 2) as total"
	cQuery  += " FROM (SELECT "
	
	If !Empty(::group)
		If ::group == "D"
			cQuery += "C5_EMISSAO as grouping,"
		ElseIf ::group == "W"
			cQuery += "Left(C5_EMISSAO, 4) + RIGHT('0' + RTRIM(CONVERT(CHARACTER, DATEPART(wk, CONVERT(DATE, C5_EMISSAO)))),2) as grouping,"
		ElseIf ::group == "M"
			cQuery += "Left(C5_EMISSAO, 6) as grouping,"
		ElseIf ::group == "S"
			cQuery += "Left(C5_VEND1, 6) as grouping,"
		ElseIf ::group == "R"
			cQuery += "CASE"
			cQuery += " WHEN C5_UFDEST = '  ' THEN"
			cQuery += 	" CASE"
			cQuery += 		" WHEN A1_EST IN ('SP', 'RJ', 'MG', 'ES') THEN 'SUDESTE'"
			cQuery += 		" WHEN A1_EST IN ('RS', 'PR', 'SC') THEN 'SUL'"
			cQuery += 		" WHEN A1_EST IN ('RO', 'AC', 'AM', 'RR', 'PA', 'AP', 'TO') THEN 'NORTE'"
			cQuery += 		" WHEN A1_EST IN ('MA', 'PI', 'CE', 'RN', 'PB', 'PE', 'AL', 'SE', 'BA') THEN 'NORDESTE'"
			cQuery += 		" WHEN A1_EST IN ('MS', 'MT', 'GO', 'DF') THEN 'CENTRO-OESTE'"
			cQuery += 	" ELSE 'DESCONHECIDA'"
			cQuery += 	" END"
			cQuery += " ELSE"
			cQuery += 	" CASE"
			cQuery += 		" WHEN C5_UFDEST IN ('SP', 'RJ', 'MG', 'ES') THEN 'SUDESTE'"
			cQuery += 		" WHEN C5_UFDEST IN ('RS', 'PR', 'SC') THEN 'SUL'"
			cQuery += 		" WHEN C5_UFDEST IN ('RO', 'AC', 'AM', 'RR', 'PA', 'AP', 'TO') THEN 'NORTE'"
			cQuery += 		" WHEN C5_UFDEST IN ('MA', 'PI', 'CE', 'RN', 'PB', 'PE', 'AL', 'SE', 'BA') THEN 'NORDESTE'"
			cQuery += 		" WHEN C5_UFDEST IN ('MS', 'MT', 'GO', 'DF') THEN 'CENTRO-OESTE'"
			cQuery += 	" ELSE 'DESCONHECIDA'"
			cQuery += 	" END"
			cQuery += " END as grouping,"
		ElseIf ::group == "C"
			cQuery += "Left(C5_PESSOA, 6) as grouping,"	
		ElseIf ::group == "P"
			cQuery += "C6_CODPROD as grouping,"
		ElseIf ::group == "U"
			cQuery += "CASE"
			cQuery += " WHEN C5_UFDEST = '  ' THEN A1_EST"
			cQuery += " ELSE C5_UFDEST"
			cQuery += " END as grouping,"
		ElseIf ::group == "A"
			::group := "" //All
		EndIf
	EndIf
	
	cQuery  += 	" C6_VALBRUT*(C6_QUANT - C6_QTDFAT)/C6_QUANT AS total"
	cQuery  += " FROM SC6 INNER JOIN SC5 ON C5_FILIAL = C6_FILIAL and C5_NUM = C6_NUM"
	If !Empty(::group) .And. ::group == "R"
		cQuery += " INNER JOIN SA1 ON A1_FILIAL = '" + xFilial("SA1") + "' and A1_PESSOA = C5_PESSOA and SA1.D_E_L_E_T_ = ' '"
	EndIf
	cQuery += " Where SC5.D_E_L_E_T_ = ' ' and " + SmWhereFilial("SC5", ::branches)
	cQuery += " and C5_TIPO = '1'"
	if !(empty(::inidate))
		cQuery  += " And C5_EMISSAO >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
	endif
	if !(empty(::enddate))
		cQuery  += " And C5_EMISSAO <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
	endif
	If !Empty(::status)
		::status := Upper(Left(::status, 1))
		cStatus := StrToKArr(::status, ",")
		cStatus := Join(cStatus, ",", {|cItem| "'" + cItem + "'"})
		cQuery  += " And C5_STATUS IN (" + cStatus + ")"
	EndIf
	cQuery  += ") as orig"
	If !Empty(::group)
		cQuery  += " GROUP BY grouping"
		if Empty(::order)
			cOrderBy  += " ORDER BY grouping"
		EndIf
	EndIf	
	
	cTmp := SmRestSet(self, {|| GetJson(self, ::group) }, cSelect, cQuery, cOrderBy, nOffset, nTop)

CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

If Select(cTmp) > 0
	(cTmp)->(dbCloseArea())
EndIf

Return lRet
#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
	Return .F.
#ENDIF
	
Static Function GetJson(self, Cparam)
	
	Local cJson := '{'
	if !Empty(cParam)
		cJson += '"grouping":' + smtrimjson(grouping) + ','
		If Cparam $ "CSP"
			cJson += '"description":' + smtrimjson(description) + ','
		Else
			cJson += '"description":' + smtrimjson(grouping) + ','
		EndIf
	Else
		cJson += '"grouping":"All",'
		cJson += '"description":"All",'
	endif
	cJson += '"orders":' + smtrimjson(orders)
	cJson += ',"total":' + smtrimjson(ROUND(total,2))
	
	cJson += '}'
	
	::SetResponse(cJson)


Return cJson