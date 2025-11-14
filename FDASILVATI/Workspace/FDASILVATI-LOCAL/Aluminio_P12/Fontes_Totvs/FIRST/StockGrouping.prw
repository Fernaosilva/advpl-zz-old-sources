#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Seller

WSRESTFUL StockGrouping DESCRIPTION "API para retornar o placar de estoque" PATH "/first/api/v1/stockgrouping" MODULE "003"

WSDATA branches AS STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna o placar de estoque" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/StockGrouping?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE branches WSSERVICE StockGrouping
Local lRet := .F.
Local lNotFirst := .F.
Local cTmp
Local cSelect := ""
::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP
TRY
	//SmRestVldBasic(self)
	cTmp    := GetNextAlias()
	
	cQuery  := ""
	cSelect := "SELECT"
	cQuery  += " (SELECT COUNT(*) FROM (SELECT B2_CODPROD, SUM(B2_QATU) AS QTD FROM SB2"
	cQuery  += 				" WHERE " + SmWhereFilial("SB2", ::branches)
	cQuery  += 				" AND SB2.D_E_L_E_T_ = ' ' "
	cQuery  += 				" GROUP BY B2_CODPROD) AS GROUP1 WHERE QTD >= 0) AS TOTAL,"
	cQuery  += 		" (SELECT COUNT(*) FROM (SELECT B2_CODPROD, SUM(CASE WHEN B2_QATU > 0 THEN B2_QATU ELSE 0 END) AS QTD, B1_EMIN FROM SB2 "
	cQuery  += 				" INNER JOIN SB1 ON SB1.B1_FILIAL = '" + xFilial('SB1') + "'"
	cQuery  += 				" AND SB1.D_E_L_E_T_ = ' ' "
	cQuery  += 				" AND SB1.B1_CODPROD = B2_CODPROD "
	cQuery  += 				" WHERE B2_QATU >= 0 "
	cQuery  += 				" AND " + SmWhereFilial("SB2", ::branches)
	cQuery  += 				" AND SB2.D_E_L_E_T_ = ' '"
	cQuery  += 				" GROUP BY B2_CODPROD, B1_EMIN) AS T1"
	cQuery  +=					" WHERE QTD > B1_EMIN) AS aboveMinimal,"
	cQuery  += 		" (SELECT COUNT(*) FROM (SELECT B2_CODPROD, SUM(CASE WHEN B2_QATU > 0 THEN B2_QATU ELSE 0 END) AS QTD, B1_EMIN FROM SB2 "
	cQuery  += 				" INNER JOIN SB1 ON SB1.B1_FILIAL = '" + xFilial('SB1') + "'"
	cQuery  += 				" AND SB1.D_E_L_E_T_ = ' ' "
	cQuery  += 				" AND SB1.B1_CODPROD = B2_CODPROD "
	cQuery  += 				" WHERE " + SmWhereFilial("SB2", ::branches)
	cQuery  += 				" AND SB2.D_E_L_E_T_ = ' '"
	cQuery  += 				" GROUP BY B2_CODPROD, B1_EMIN) AS T1"
	cQuery  +=					" WHERE QTD <= B1_EMIN) AS BELOWMinimal,"
	cQuery  += 		" (SELECT COUNT(*) FROM (SELECT B2_CODPROD, SUM(CASE WHEN B2_QATU > 0 THEN B2_QATU ELSE 0 END) AS QTD, B1_EMIN FROM SB2 "
	cQuery  += 				" INNER JOIN SB1 ON SB1.B1_FILIAL = '" + xFilial('SB1') + "'"
	cQuery  += 				" AND SB1.D_E_L_E_T_ = ' ' "
	cQuery  += 				" AND SB1.B1_CODPROD = B2_CODPROD "
	cQuery  += 				" AND " + SmWhereFilial("SB2", ::branches)
	cQuery  += 				" AND SB2.D_E_L_E_T_ = ' '"
	cQuery  += 				" GROUP BY B2_CODPROD, B1_EMIN) AS T1 WHERE QTD <= 0) AS ZERO"
	
	lRet := .T.
		
	cTmp := SmRestSet(self, {|| GetJson(self) }, cSelect, cQuery, "")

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

cJson += '"total":' + SmTrimJson(TOTAL)
cJson += ',"aboveMinimal":' + SmTrimJson(ABOVEMinimal)
cJson += ',"belowMinimal":' + SmTrimJson(BELOWMinimal)
cJson += ',"zero":' + SmTrimJson(ZERO)
cJson += '}'

::SetResponse(cJson)

Return cJson