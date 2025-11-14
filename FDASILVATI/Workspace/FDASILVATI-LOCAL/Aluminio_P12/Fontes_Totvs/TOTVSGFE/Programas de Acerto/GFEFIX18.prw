#INCLUDE "PROTHEUS.CH" 

//FIX para buscar os cálculos correspondentes ao documento de frete e preencher os novos campos na tabela GWF

Function GFEFIX18()
	
	Local cQuery    := ""
	Local cUltDoc   := ""
	Local cAlias    := GetNextAlias()
	Local cAliasGW3 := GetNextAlias()

	If GWF->(FieldPos("GWF_CDESP")) = 0 .And. GWF->(FieldPos("GWF_EMISDF")) = 0 .And. GWF->(FieldPos("GWF_SERDF")) = 0 .And. GWF->(FieldPos("GWF_NRDF")) = 0 .And. GWF->(FieldPos("GWF_DTEMDF")) = 0
		Return .F.
	EndIf
		
	cQuery := " SELECT GW3_FILIAL,GW3_CDESP,GW3_EMISDF,GW3_SERDF,GW3_NRDF,GW3_DTEMIS,GW3_TPDF,GW3_EMISDF"
	cQuery += "   FROM "+RetSqlName('GW3')
	cQuery += "  WHERE GW3_SIT IN ('2','3','4')"
	cQuery += "    AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasGW3,.F.,.T.)
	
	While (cAliasGW3)->(!EoF())
	
		cQuery := " SELECT DISTINCT GWF.R_E_C_N_O_ RECNOGWF, GWF_NRCALC, GWF_TRANSP, GW4_TPDC, GW4_EMISDC, GW4_SERDC, GW4_NRDC"
		cQuery += "   FROM "+RetSqlName('GW4')+" GW4"
		cQuery += "  INNER JOIN "+RetSqlName('GWH')+" GWH"
		cQuery += "     ON GWH.GWH_FILIAL = GW4.GW4_FILIAL"
		cQuery += "    AND GWH.GWH_CDTPDC = GW4.GW4_TPDC"
		cQuery += "    AND GWH.GWH_EMISDC = GW4.GW4_EMISDC"
		cQuery += "    AND GWH.GWH_SERDC  = GW4.GW4_SERDC"
		cQuery += "    AND GWH.GWH_NRDC   = GW4.GW4_NRDC"
		cQuery += "    AND GWH.D_E_L_E_T_ = ' '"
		cQuery += "  INNER JOIN "+RetSqlName('GWF')+" GWF"
		cQuery += "     ON GWF.GWF_FILIAL = GWH_FILIAL"
		cQuery += "    AND GWF.GWF_NRCALC = GWH_NRCALC"
		cQuery += "    AND GWF.GWF_TPCALC = '"+(cAliasGW3)->GW3_TPDF+"'"
		cQuery += "    AND GWF.GWF_CDESP  = '"+Space(TamSX3("GWF_CDESP")[1])+"'"
		cQuery += "    AND GWF.GWF_EMISDF = '"+Space(TamSX3("GWF_EMISDF")[1])+"'"
		cQuery += "    AND GWF.GWF_SERDF  = '"+Space(TamSX3("GWF_SERDF")[1])+"'"
		cQuery += "    AND GWF.GWF_NRDF   = '"+Space(TamSX3("GWF_NRDF")[1])+"'"
		cQuery += "    AND GWF.GWF_DTEMDF = '"+Space(TamSX3("GWF_DTEMDF")[1])+"'"
		If SuperGetMV('MV_VLCNPJ',,'1') == "1"
			cQuery += " AND GWF.GWF_TRANSP = '"+(cAliasGW3)->GW3_EMISDF+"'"
		EndIf
		cQuery += "    AND GWF.D_E_L_E_T_ = ' '"
		cQuery += "  WHERE GW4.GW4_FILIAL = '"+(cAliasGW3)->GW3_FILIAL+"'"
		cQuery += "    AND GW4.GW4_EMISDF = '"+(cAliasGW3)->GW3_EMISDF+"'"
		cQuery += "    AND GW4.GW4_CDESP  = '"+(cAliasGW3)->GW3_CDESP +"'"
		cQuery += "    AND GW4.GW4_SERDF  = '"+(cAliasGW3)->GW3_SERDF +"'"
		cQuery += "    AND GW4.GW4_NRDF   = '"+(cAliasGW3)->GW3_NRDF  +"'"
		cQuery += "    AND GW4.GW4_DTEMIS = '"+(cAliasGW3)->GW3_DTEMIS+"'"
		cQuery += "    AND GW4.D_E_L_E_T_ = ' '"
		cQuery += "    ORDER BY GW4_TPDC, GW4_EMISDC, GW4_SERDC, GW4_NRDC, GWF_NRCALC"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAlias,.F.,.T.)
		
		cUltDoc := ""
		While (cAlias)->(!EoF())
			If cUltDoc != (cAlias)->(GW4_TPDC+GW4_EMISDC+GW4_SERDC+GW4_NRDC)
				If SuperGetMV('MV_VLCNPJ',,'1') == "1" .Or. SubStr(Posicione("GU3", 1, xFilial("GU3") + (cAliasGW3)->GW3_EMISDF, "GU3->GU3_IDFED"), 1, 8) == SubStr(Posicione("GU3", 1, xFilial("GU3") + (cAlias)->GWF_TRANSP, "GU3->GU3_IDFED"), 1, 8)
					cUltDoc := (cAlias)->(GW4_TPDC+GW4_EMISDC+GW4_SERDC+GW4_NRDC)
					GWF->(dbGoTo((cAlias)->RECNOGWF))
					RecLock("GWF",.F.)
					GWF->GWF_CDESP := (cAliasGW3)->GW3_CDESP  
					GWF->GWF_EMISDF:= (cAliasGW3)->GW3_EMISDF 
					GWF->GWF_SERDF := (cAliasGW3)->GW3_SERDF  
					GWF->GWF_NRDF  := (cAliasGW3)->GW3_NRDF   
					GWF->GWF_DTEMDF:= SToD((cAliasGW3)->GW3_DTEMIS)   
					MsUnlock("GWF")
				EndIf
			EndIf
			(cAlias)->(dbSkip())
		EndDo
		
		(cAlias)->(dbCloseArea())
		(cAliasGW3)->(dbSkip())
	EndDo
	(cAliasGW3)->(dbCloseArea())
	
	GFEUFIXATU("GFEFIX18")
Return .T.