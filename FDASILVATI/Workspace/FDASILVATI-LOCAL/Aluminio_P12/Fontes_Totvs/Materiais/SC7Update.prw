Function SC7Update()
Local cQuery := ""
Local aArea  := GetArea()
Local cAliasSC7 := "SC7"

dbSelectArea("SC7")
dbSetOrder(1)
#IFDEF TOP
	cAliasSC7 := "SC7TOP"
	cQuery := "SELECT C7_FILENT, R_E_C_N_O_ SC7RECNO FROM " + RetSqlName("SC7") + " WHERE C7_FILENT = '  ' "
	cQuery += "AND C7_FILIAL<>' ' "
	cQuery += "AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC7,.T.,.T.)
#ENDIF
dbGoTop()
If !Empty(xFilial("SC7"))
	While !(cAliasSC7)->(Eof())
		If Empty((cAliasSC7)->C7_FILENT)
			If !Empty(cQuery)
				SC7->(dbGoto((cAliasSC7)->SC7RECNO))
			EndIf
			Reclock("SC7",.F.)
			SC7->C7_FILENT := SC7->C7_FILIAL
			SC7->(MsUnlock())
		EndIf
		(cAliasSC7)->(dbSkip())
	EndDo
	If !Empty(cQuery)
		dbCloseArea(cAliasSC7)
	EndIf
EndIf
RestArea(aArea)

Return(.T.)