#INCLUDE 'PROTHEUS.CH'

Function SC1Update()

Local cQuery := ""
Local cChave := ""
Local nMin   := 0
Local nMax   := 0
Local nX     := 0
Local cAliasSC1 := "SC1"
#IFDEF TOP
	If TcSrvType()<>"AS/400"
		cAliasSC1 := "SC1UPDATE"
		
		cQuery := "SELECT MIN(R_E_C_N_O_) MINRECNO,"
		cQuery += "MAX(R_E_C_N_O_) MAXRECNO "
		cQuery += "FROM "+RetSqlName("SC1")+" "
		cQuery += "WHERE D_E_L_E_T_=' '"
		cQuery := ChangeQuery(cQuery)
	         
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC1)
		nMax := (cAliasSC1)->MAXRECNO
 		nMin := (cAliasSC1)->MINRECNO
		dbCloseArea()
		dbSelectArea("SC1")
		cQuery := "UPDATE "
		cQuery += RetSqlName("SC1")+" "	
		cQuery += "SET C1_QTDORIG = C1_QUANT "
		cQuery += "WHERE C1_QUANT > 0 AND "
		cQuery += "D_E_L_E_T_=' ' AND "
		For nX := nMin To nMax+4096 STEP 4096
			cChave := "R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+4096,10,0)+""
			TcSqlExec(cQuery+cChave)
		Next nX
		//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
		//쿌 tabela eh fechada para restaurar o buffer da aplicacao�
		//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
		dbSelectArea("SC1")
		dbCloseArea()
		ChkFile("SC1",.T.)
	Else
#ENDIF
		dbSelectArea("SC1")
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
			If SC1->C1_QUANT > 0
				Reclock("SC1",.F.)
				SC1->C1_QTDORIG := SC1->C1_QUANT
				MsUnlock()
			EndIf
			dbSkip()
		EndDo
#IFDEF TOP
	EndIf
#ENDIF
If !Empty(cQuery)
	dbCloseArea()
EndIf
dbSelectArea("SC1")
dbSetOrder(1)
Return(.T.)