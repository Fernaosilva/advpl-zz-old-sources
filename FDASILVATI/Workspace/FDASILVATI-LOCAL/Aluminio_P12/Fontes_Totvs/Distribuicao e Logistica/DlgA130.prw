/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DLGA130  ³ Autor ³ Alex Egydio           ³ Data ³05.12.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recursos Humanos                                           ³±±
±±³          ³ Funcionario responsavel por um determinado tipo de         ³±±
±±³          ³ atividade utilizando-se geralmente do mesmo tipo de        ³±±
±±³          ³ equipamentos. Sao os conferentes, operadores de            ³±±
±±³          ³ empilhadeira, etc.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Dlga130(Void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function DLGA130()

	//-- Altera Dicionario SX3
	AjustaSX3()

	//-- Altera Dicionário SX7
	AjustaSX7()

	//-- Browse por Recurso Humano ou Funcao
	PutSx1('DLA130','01','Apresenta Browse por ?','Apresenta Browse por ?','Apresenta Browse por ?','mv_ch1','N',1,0,0,'C','','','','','mv_par01','Recurso Humano','','','','Funcao')

Return WMSA130()
//----------------------------------------------------------
// Ajuste de dicionário de campos SX3
//----------------------------------------------------------
Static Function AjustaSX3()

	Local aArea := GetArea()

	SX3->(DbSetOrder(2)) //X3_CAMPO
	If SX3->(DbSeek('DCI_DESFUN')) .And. Empty(SX3->X3_RELACAO)
		RecLock('SX3')
		SX3->X3_RELACAO := 'Iif( Inclui, "", Posicione("SRJ", 1, xFilial("SRJ")+DCI->DCI_FUNCAO, "RJ_DESC" ))'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DCD_CODFUN'))
		RecLock('SX3')
		SX3->X3_VALID   := 'NaoVazio() .And. ExistChav("DCD",M->DCD_CODFUN,1) .And. StaticCall(WMSA130,ValidField,A,B,C)'
		SX3->(MsUnlock())
	EndIf

	RestArea(aArea)
Return

//----------------------------------------------------------
// Ajuste de dicionário de gatilhos SX7
//----------------------------------------------------------
Static Function AjustaSX7()

	Local aAreaAnt := GetArea()

	SX7->(DbSetOrder(1)) //X7_CAMPO+X7_SEQUENC
	If SX7->(DbSeek('DCI_FUNCAO'+'001')) .And. AllTrim(SX7->X7_CONDIC) != '!Empty(M->DCI_FUNCAO)'
		RecLock('SX7')
		SX7->X7_CONDIC := '!Empty(M->DCI_FUNCAO)'
		SX7->(MsUnlock())
	EndIf

	RestArea(aAreaAnt)
Return