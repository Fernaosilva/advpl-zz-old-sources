#INCLUDE "PROTHEUS.CH" 

//FIX para preencher todos os registros existentes onde o GW3_TPCTE = '' and GW3_CTE != ''.

Function GFEFIX12()
	
	Local cQuery
	Local cAlias := GetNextAlias()
	
	cQuery := "	SELECT *"
	cQuery += "	 FROM " + RetSQLName("GW3") + " GW3"
	cQuery += "	WHERE GW3.GW3_CTE <> ''"
	cQuery += "   AND GW3.GW3_TPCTE = ''"
	cQuery += "   AND D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	dbSelectArea("GW3")
	GW3->(dbSetOrder(1))
	(cAlias)->(dbGoTop())
	While (cAlias)->(!Eof() .and. (cAlias)->GW3_CTE <> '' .and. empty((cAlias)->GW3_TPCTE) )
		If GW3->(dbSeek((cAlias)->GW3_FILIAL + (cAlias)->GW3_CDESP + (cAlias)->GW3_EMISDF + (cAlias)->GW3_SERDF + (cAlias)->GW3_NRDF + (cAlias)->GW3_DTEMIS))
			RecLock("GW3",.F.)
				GW3->GW3_TPCTE := "0"
			GW3->( MsUnlock() )
		EndIf 
	(cAlias)->(dbSkip())
	EndDo	
	(cAlias)->(dbCloseArea())
	
	GFEUFIXATU("GFEFIX12")
Return
