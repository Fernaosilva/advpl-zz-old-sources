#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Seller

WSRESTFUL ExtractGrouping DESCRIPTION "API para retornar totais agrupados (banco, saldos)" PATH "/first/api/v1/extractgrouping" MODULE "001"

WSDATA inidate AS STRING OPTIONAL
WSDATA enddate AS STRING OPTIONAL
WSDATA bank AS STRING OPTIONAL
WSDATA group AS STRING OPTIONAL
WSDATA max AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA highlighted as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL 

WSMETHOD GET DESCRIPTION "Retorna totais financeiros" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/ExtractGrouping?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE inidate, enddate, bank, group, max, order, page,highlighted, branches WSSERVICE ExtractGrouping
Local lRet := .F.
Local lNotFirst := .F.
Local cGroup
Local cTmp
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
	/*If !SmVldOrder(::order, {"TOTAL", "GROUPING"})
		THROW "Invalid order '" + ::order + "'"
	EndIf*/
	
	If !SmVldNumeric(::max)
		THROW "Invalid max '" + ::max + "'"
	EndIf		
	
	SmRestVldBasic(self)
	Default ::group := ""

	If !Empty(::group)
		::group := Upper(::group)
	EndIf
	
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
	
	cQuery  += " ROUND(SUM(E8_VALOR), 2) AS TOTAL"
	If ::group == "DATE"
		//Saldo Bancário Total por data
		cQuery  += ", E8_DATA AS grouping"
		cGroup := "E8_DATA"	
	ElseIf ::group == "BANK2" .Or. ::group == "BANK"
	//TODO: agrupamento por banco
		//Pesquisa por banco
		cQuery += ", E8_BANCO AS grouping"
		cGroup := "E8_BANCO"
	ElseIf ::group == "ALL"
		::group := ""
	EndIf

	cQuery  += " FROM SE8"
	
	If (::group == "BANK2" .Or. ::group == "BANK") .And. !Empty(::highlighted)
		cQuery += " INNER JOIN SA6"
		cQuery += " ON SA6.A6_FILIAL = '" + xFilial('SE8') + "' AND SA6.D_E_L_E_T_ = ' '" 
		cQuery += " AND SE8.E8_BANCO = SA6.A6_BANCO"
	EndIf
	
	cQuery  += " WHERE SE8.D_E_L_E_T_ = ' ' and " + SmWhereFilial("SE8", ::branches) 
	
	If ::group == "BANK"
		cQuery  += "AND SE8.E8_DATA = "
		cQuery  += " (SELECT MAX(E8_DATA) FROM SE8 AS SE82 WHERE SE82.E8_BANCO = SE8.E8_BANCO ) "
	EndIf
	
	If ::group != "BANK"	
		if !(empty(::inidate))
			cQuery  += " And E8_DATA >= '" + Left(JustChars(::inidate, "0123456789"), 8) + "'"
		endif
		if !(empty(::enddate))
			cQuery  += " And E8_DATA <= '" + Left(JustChars(::enddate, "0123456789"), 8) + "'"
		endif
	EndIf
	
	If !Empty(::bank)
		cQuery += " AND E8_BANCO = '" + SmVldSqlPar(::bank) + "'"
	Endif
	
	If (::group == "BANK2" .Or. ::group == "BANK") .And. !Empty(::highlighted)
		If ::highlighted == "TRUE"
			cQuery  += " AND A6_GESTAO = 1"
		Else
			cQuery  += " AND A6_GESTAO = 2"
		EndIf
	EndIf
	
	If !Empty(cGroup)
		cQuery  += " GROUP BY " + cGroup
		If !empty(::order)
			cOrderBy  += " ORDER BY " + ::order
		Else
			cOrderBy  += " ORDER BY " + cGroup
		EndIf
	EndIf

	lRet := .T.
		
	cTmp := SmRestSet(self, {|| GetJson(self, !Empty(::group)) }, cSelect, cQuery, cOrderBy, nOffset, nTop)
	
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

Static Function GetJson(self, lgrouping)

Local cJson := '{'

cJson += '"total":' + SmTrimJson(TOTAL)
If lgrouping
	cJson += ',"grouping":' + SmTrimJson(grouping)
Else
	cJson += ',"grouping":"All"'
EndIf

cJson += '}'

::SetResponse(cJson)

Return cJson