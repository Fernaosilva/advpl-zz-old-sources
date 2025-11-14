#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"


WSRESTFUL SellingGrouping DESCRIPTION "API para retornar faturamento total (notas nao canceladas)" PATH "/first/api/v1/sellinggrouping" MODULE "004"

WSDATA inidate AS STRING OPTIONAL
WSDATA enddate AS STRING OPTIONAL
WSDATA group AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page AS STRING OPTIONAL
WSDATA branches AS STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna faturamento total (notas nao canceladas)" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/SellingGrouping/{id} || /SellingGrouping?"
				

END WSRESTFUL

WSMETHOD GET WSRECEIVE inidate,enddate,group,order,max, page, branches WSSERVICE SellingGrouping
Local lRet := .T.
Local cTmp
Local lNotFirst := .F.
Local cSelect
Local cOrderBy
Local nTop
Local nPage
Local nOffset
Local nCount
Local oErr

::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP
TRY
	cTmp    := GetNextAlias()
		
	/*If !SmVldOrder(::order, {"GROUPING", "DESCRIPTION", "QUANTITY", "TOTAL" })
		THROW "Invalid order '" + ::order + "'"
	EndIf*/	
		

	SmRestVldBasic(self)
	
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
		::group := Upper(::group)
		If !SmContains(::group, "STATE", ",")
			::group := Left(::group, 1)
		EndIf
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
	
	cQuery  += "  COUNT (*) as quantity, Round(SUM(total), 2) as total"
	cQuery  += "	FROM (SELECT "
	
	If !Empty(::group)
		If ::group == "D"
			cQuery += "D2_EMISSAO as grouping,"
		ElseIf ::group == "W"
			cQuery += "Left(D2_EMISSAO, 4) + RIGHT('0' + RTRIM(CONVERT(CHARACTER, DATEPART(wk, CONVERT(DATE, D2_EMISSAO)))),2) as grouping,"
		ElseIf ::group == "M"
			cQuery += "Left(D2_EMISSAO, 6) as grouping,"
		ElseIf ::group == "R"
			cQuery += "CASE"
			cQuery += " WHEN F2_EST IN ('SP', 'RJ', 'MG', 'ES') THEN 'SUDESTE'"
			cQuery += " WHEN F2_EST IN ('RS', 'PR', 'SC') THEN 'SUL'"
			cQuery += " WHEN F2_EST IN ('RO', 'AC', 'AM', 'RR', 'PA', 'AP', 'TO') THEN 'NORTE'"
			cQuery += " WHEN F2_EST IN ('MA', 'PI', 'CE', 'RN', 'PB', 'PE', 'AL', 'SE', 'BA') THEN 'NORDESTE'"
			cQuery += " WHEN F2_EST IN ('MS', 'MT', 'GO', 'DF') THEN 'CENTRO-OESTE'"
			cQuery += " ELSE 'DESCONHECIDA'"
			cQuery += "END as grouping,"
		ElseIf ::group == "STATE"
			cQuery += "F2_EST as grouping,"
		ElseIf ::group == "S"
			cQuery += "F2_VEND1 as grouping,"
		ElseIf ::group == "C"
			cQuery += "F2_PESSOA as grouping,"	
		ElseIf ::group == "P"
			cQuery += "D2_CODPROD as grouping,"
		ElseIf ::group == "A"
			::group := "" //All
		EndIf
	EndIf
	
	cQuery  += " D2_VALBRUT -"
	cQuery  += 		" ISNULL((SELECT SUM(D1_VALBRUT)"
	cQuery  += 			" FROM SD1"
	cQuery  += 				" INNER JOIN SF1 ON SF1.D_E_L_E_T_ = ' ' and F1_DOC = D1_DOC and F1_SERIE = D1_SERIE and F1_PESSOA = D1_PESSOA and F1_TIPO = D1_TIPO"
	cQuery  += 				" WHERE SD1.D_E_L_E_T_ = ' ' and F1_FILIAL = D1_FILIAL"
	cQuery  += 					" And F1_FILORIG = D1_FILORIG"
	cQuery  += 					" And D1_NFORI = D2_DOC"
	cQuery  += 					" And D1_SERIORI = D2_SERIE"
	cQuery  += 					" And D1_PESSOA = D2_PESSOA"
	cQuery  += 					" And D1_ITEMORI = D2_ITEM"
	cQuery  +=					" And D1_FILORIG = F2_FILORIG"
	If Len(Alltrim(xFilial("SD1"))) == Len(Alltrim(xFilial("SF2")))
		 //Faturamento e compras no mesmo esquema de centralização
		cQuery  +=				" And D1_FILIAL = F2_FILIAL"
	ElseIf Len(Alltrim(xFilial("SD1"))) > Len(Alltrim(xFilial("SF2")))
		//Compras decentralizado, faturamento centralizado
		cQuery  +=				" And D1_FILIAL LIKE '" + cEmpAnt + "%'"
	Else
		//Compras centralizado, faturamento decentralizado
		cQuery  +=				" And D1_FILIAL = '" + cEmpAnt + "  '"
	EndIf
	cQuery  += 				" And F1_STATUS != '2'  and SD1.D_E_L_E_T_ = ' '), 0) AS total"
	cQuery  += " FROM SD2 INNER JOIN SF2 ON F2_FILIAL = D2_FILIAL and F2_DOC = D2_DOC and F2_SERIE = D2_SERIE AND SD2.D_E_L_E_T_ = ' '"
	cQuery  += " Where  SF2.D_E_L_E_T_ = ' ' and F2_STATUS != '2' and " + SmWhereFilial("SF2", ::branches)
	
	if !(empty(::inidate))
		cQuery  += " And F2_EMISSAO >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
	endif
	if !(empty(::enddate))
		cQuery  += " And F2_EMISSAO <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
	endif
	
	cQuery  += ") as orig"
	
	If !Empty(::group)
		cQuery  += " GROUP BY grouping"
		if Empty(::order)
			cOrderBy  := " ORDER BY grouping"
		EndIf
	EndIf
	If !Empty(::order)
		cOrderBy := " ORDER BY " + ::order
	EndIf

	cTmp := SmRestSet(self, {|| GetJson(self, ::group) }, cSelect, cQuery, cOrderBy, nOffset, nTop)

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
	
Static Function GetJson(self, Cparam)
	
	Local cJson := '{'
	if !Empty(Cparam)
		cJson += '"grouping":' + SmTrimJson(grouping) + ','
		If Cparam $ "CSP"
			cJson += '"description":' + SmTrimJson(description) + ','
		Else
			cJson += '"description":' + smtrimjson(grouping) + ','
		EndIf
	Else
		cJson += '"grouping":"All",'
		cJson += '"description":"All",'
	endif
	cJson += '"quantity":' + SmTrimJson(quantity)
	cJson += ',"total":' + SmTrimJson(ROUND(total,2))
	
	cJson += '}'
	
	::SetResponse(cJson)

Return cJson