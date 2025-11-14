#INCLUDE  "QNCUPDAT.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³QNCUPDAT  ³ Autor ³ Leandro Sabino        ³ Data ³30/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update para compatibilizar o tamanho dos campos chaves dos  ³±±
±±³          ³arquivos QI2,QI3,QI4,QI5,QI6,QI7,QI8,QI9,        de 10 p/15 ³±±                                            
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³ 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QNCUPDAT() 
Local lMigrador  := If(Type("__UpDate101")<>"U",__UpDate101,.F.)  

dbSelectArea("QI2") 
dbSetOrder(1)
dbGotop() 

If Type("_Upd101")<>"U" .And. !_Upd101 //-- Executa apenas se estiver vindo da versão 811 
	
	If TamSX3("QI2_FNC")[1]  == 15	
	
		If lMigrador 
			ProcRegua(QI2->(LastRec()))
		Else		
			UpdSet01(QI2->(LastRec()))
		EndIf  
		
		While QI2->(!Eof())
			
			If len(AllTrim(QI2->QI2_FNC)) == 10
				RecLock("QI2",.F.)		
				Replace QI2->QI2_FNC WITH STRZERO(Val(QI2->QI2_FNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif
			
			If len(AllTrim(QI2->QI2_CODACA)) == 10
				RecLock("QI2",.F.)		
				Replace QI2->QI2_CODACA WITH STRZERO(Val(QI2->QI2_CODACA),15)
				MsUnLock()
				FKCOMMIT()
			Endif
			
			If lMigrador 
				IncProc(STR0001) //"Atualizando o arquivo de Nao-Conformidade"
			Else	
			   	UpdInc01(STR0001,.T.) //"Atualizando o arquivo de Nao-Conformidade"
		    EndIf
			
			QI2->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QI3") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QI3->(LastRec()))
		Else		
			UpdSet01(QI3->(LastRec()))
		EndIf  
		
		While QI3->(!Eof())
			If len(AllTrim(QI3->QI3_CODIGO)) == 10
				RecLock("QI3",.F.)		
				Replace QI3->QI3_CODIGO WITH STRZERO(Val(QI3->QI3_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif
	
			If lMigrador 
				IncProc(STR0002) //"Atualizando o arquivo de Cadastro de plano de acoes"
			Else	
			   	UpdInc01(STR0002,.T.)//"Atualizando o arquivo de Cadastro de plano de acoes" 
		    EndIf
			
			QI3->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QI4") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QI4->(LastRec()))
		Else		
			UpdSet01(QI4->(LastRec()))
		EndIf  
		
		While QI4->(!Eof())
			If len(AllTrim(QI4->QI4_CODIGO)) == 10
				RecLock("QI4",.F.)		
				Replace QI4->QI4_CODIGO WITH STRZERO(Val(QI4->QI4_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If lMigrador 
				IncProc(STR0003)//"Atualizando o arquivo de Acao corretiva x equipe" 
			Else	
			   	UpdInc01(STR0003,.T.)//"Atualizando o arquivo de Acao corretiva x equipe"
		    EndIf
			
			QI4->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QI5") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QI5->(LastRec()))
		Else		
			UpdSet01(QI5->(LastRec()))
		EndIf  
		
		While QI5->(!Eof())
			If len(AllTrim(QI5->QI5_CODIGO)) == 10
				RecLock("QI5",.F.)		
				Replace QI5->QI5_CODIGO WITH STRZERO(Val(QI5->QI5_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If lMigrador 
				IncProc(STR0004)//"Atualizando o arquivo de Acao corretiva x acoes" 
			Else	
			   	UpdInc01(STR0004,.T.) //"Atualizando o arquivo de Acao corretiva x acoes" 
		    EndIf
			
			QI5->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QI6") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QI6->(LastRec()))
		Else		
			UpdSet01(QI6->(LastRec()))
		EndIf  
		
		While QI6->(!Eof())
			If len(AllTrim(QI6->QI6_CODIGO)) == 10
				RecLock("QI6",.F.)		
				Replace QI6->QI6_CODIGO WITH STRZERO(Val(QI6->QI6_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If lMigrador 
				IncProc(STR0005)//"Atualizando o arquivo de Acao corretiva x causa"
			Else	
			   	UpdInc01(STR0005,.T.) //"Atualizando o arquivo de Acao corretiva x causa"
		    EndIf
			
			QI6->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QI7") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QI7->(LastRec()))
		Else		
			UpdSet01(QI7->(LastRec()))
		EndIf  
		
		While QI7->(!Eof())
			If len(AllTrim(QI7->QI7_CODIGO)) == 10
				RecLock("QI7",.F.)		
				Replace QI7->QI7_CODIGO WITH STRZERO(Val(QI7->QI7_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If lMigrador 
				IncProc(STR0006)//"Atualizando o arquivo de Acao corretiva x documentos " 
			Else	
			   	UpdInc01(STR0006,.T.)//"Atualizando o arquivo de Acao corretiva x documentos "  
		    EndIf
			
			QI7->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		
		dbSelectArea("QI8") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QI8->(LastRec()))
		Else		
			UpdSet01(QI8->(LastRec()))
		EndIf  
		
		While QI8->(!Eof())
			If len(AllTrim(QI8->QI8_CODIGO)) == 10
				RecLock("QI8",.F.)		
				Replace QI8->QI8_CODIGO With STRZERO(Val(QI8->QI8_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0007) //"Atualizando o arquivo de Acao corretiva x custos"
			Else	
			   	UpdInc01(STR0007,.T.) //"Atualizando o arquivo de Acao corretiva x custos"
		    EndIf
			
			QI8->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QI9") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QI9->(LastRec()))
		Else		
			UpdSet01(QI9->(LastRec()))
		EndIf  
		
		While QI9->(!Eof())
			If len(AllTrim(QI9->QI9_CODIGO)) == 10
				RecLock("QI9",.F.)		
				Replace QI9->QI9_CODIGO WITH STRZERO(Val(QI9->QI9_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If len(AllTrim(QI9->QI9_FNC)) == 10
				RecLock("QI9",.F.)		
				Replace QI9->QI9_FNC WITH STRZERO(Val(QI9->QI9_FNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif		
			
			If lMigrador 
				IncProc(STR0008)//"Atualizando o arquivo de Acao corretiva x nao conformidade"
			Else	
			   	UpdInc01(STR0008,.T.)//"Atualizando o arquivo de Acao corretiva x nao conformidade" 
		    EndIf
			
			QI9->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QIA") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QIA->(LastRec()))
		Else		
			UpdSet01(QIA->(LastRec()))
		EndIf  
		
		While QIA->(!Eof())
			If len(AllTrim(QIA->QIA_CODIGO)) == 10
				RecLock("QIA",.F.)		
				Replace QIA->QIA_CODIGO WITH STRZERO(Val(QIA->QIA_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If lMigrador 
				IncProc(STR0009)//"Atualizando o arquivo de Codigos Sequenciais" 
			Else	
			   	UpdInc01(STR0009,.T.)//"Atualizando o arquivo de Codigos Sequenciais" 
		    EndIf
			
			QIA->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QIE") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QIE->(LastRec()))
		Else		
			UpdSet01(QIE->(LastRec()))
		EndIf  
		
		While QIE->(!Eof())
			If len(AllTrim(QIE->QIE_CODIGO)) == 10
				RecLock("QIE",.F.)		
				Replace QIE->QIE_CODIGO WITH STRZERO(Val(QIE->QIE_CODIGO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If lMigrador 
				IncProc(STR0010)//"Atualizando o arquivo de Documentos Anexo Plano/Etapas" 
			Else	
			   	UpdInc01(STR0010,.T.)//"Atualizando o arquivo de Documentos Anexo Plano/Etapas" 
		    EndIf
			
			QIE->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QIF") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QIF->(LastRec()))
		Else		
			UpdSet01(QIF->(LastRec()))
		EndIf  
		
		While QIF->(!Eof())
			If len(AllTrim(QIF->QIF_FNC)) == 10
				RecLock("QIF",.F.)		
				Replace QIF->QIF_FNC WITH STRZERO(Val(QIF->QIF_FNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0011)//"Atualizando o arquivo de Documentos Anexos Ficha" 
			Else	
			   	UpdInc01(STR0011,.T.)//"Atualizando o arquivo de Documentos Anexos Ficha" 
		    EndIf
			
			QIF->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QIG") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QIG->(LastRec()))
		Else		    
			UpdSet01(QIG->(LastRec()))
		EndIf  
		
		While QIG->(!Eof())
			If len(AllTrim(QIG->QIG_FNC)) == 10
				RecLock("QIG",.F.)		
				Replace QIG->QIG_FNC WITH STRZERO(Val(QIG->QIG_FNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If lMigrador 
				IncProc(STR0012) //"Atualizando o arquivo de Log Transf de Nao Conformidade"
			Else	
			   	UpdInc01(STR0012,.T.)//"Atualizando o arquivo de Log Transf de Nao Conformidade" 
		    EndIf
			
			QIG->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QEU") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QEU->(LastRec()))
		Else		
			UpdSet01(QEU->(LastRec()))
		EndIf  
		
		While QEU->(!Eof())
			If len(AllTrim(QEU->QEU_CODNC)) == 10
				RecLock("QEU",.F.)		
				Replace QEU->QEU_CODNC WITH STRZERO(Val(QEU->QEU_CODNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0015)//"Atualizando o arquivo de Nao conformidades de entrada" 
			Else	
			   	UpdInc01(STR0015,.T.) //"Atualizando o arquivo de Nao conformidades de entrada"
		    EndIf
			
			QEU->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QUG") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QUG->(LastRec()))
		Else		
			UpdSet01(QUG->(LastRec()))
		EndIf  
		
		While QUG->(!Eof())
			If len(AllTrim(QUG->QUG_CODNC)) == 10
				RecLock("QUG",.F.)		
				Replace QUG->QUG_CODNC WITH STRZERO(Val(QUG->QUG_CODNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0016)//"Atualizando o arquivo de Nao conformidade associada" 
			Else	
			   	UpdInc01(STR0016,.T.)//"Atualizando o arquivo de Nao conformidade associada" 
		    EndIf
			
			QUG->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("QPU") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QPU->(LastRec()))
		Else		
			UpdSet01(QPU->(LastRec()))
		EndIf  
		
		While QPU->(!Eof())
			If len(AllTrim(QPU->QPU_CODNC)) == 10
				RecLock("QPU",.F.)		
				Replace QPU->QPU_CODNC WITH STRZERO(Val(QPU->QPU_CODNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			
			If lMigrador 
				IncProc(STR0017)//"Atualizando o arquivo de Nao Conformidade" 
			Else	            
			   	UpdInc01(STR0017,.T.) //"Atualizando o arquivo de Nao Conformidade"
		    EndIf
			
			QPU->(DbSkip())
			
		EndDo                               
		
		
		//=======================================================================================//
		dbSelectArea("QMJ") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(QMJ->(LastRec()))
		Else		
			UpdSet01(QMJ->(LastRec()))
		EndIf  
		
		While QMJ->(!Eof())
			If len(AllTrim(QMJ->QMJ_CODNC)) == 10
				RecLock("QMJ",.F.)		
				Replace QMJ->QMJ_CODNC WITH STRZERO(Val(QMJ->QMJ_CODNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
			If lMigrador 
				IncProc(STR0018)//"Atualizando o arquivo de Nao Conformidade por Instrumento" 
			Else	
			   	UpdInc01(STR0018,.T.)//"Atualizando o arquivo de Nao Conformidade por Instrumento" 
		    EndIf
			
			QMJ->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("SUD") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(SUD->(LastRec()))
		Else		
			UpdSet01(SUD->(LastRec()))
		EndIf  
		
		While SUD->(!Eof())
			If len(AllTrim(SUD->UD_CODFNC)) == 10
				RecLock("SUD",.F.)		
				Replace SUD->UD_CODFNC WITH STRZERO(Val(SUD->UD_CODFNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0019)//"Atualizando o arquivo de Itens do Telemarketing" 
			Else	
			   	UpdInc01(STR0019,.T.)//"Atualizando o arquivo de Itens do Telemarketing" 
		    EndIf
			
			SUD->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("ADE") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(ADE->(LastRec()))
		Else		
			UpdSet01(ADE->(LastRec()))
		EndIf  
		
		While ADE->(!Eof())
			If len(AllTrim(ADE->ADE_FNC)) == 10
				RecLock("ADE",.F.)		
				Replace ADE->ADE_FNC WITH STRZERO(Val(ADE->ADE_FNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0020)//"Atualizando o arquivo de Chamados de Help-Desk" 
			Else	
			   	UpdInc01(STR0020,.T.)//"Atualizando o arquivo de Chamados de Help-Desk" 
		    EndIf
			
			ADE->(DbSkip())
			
		EndDo                               
		
		//=======================================================================================//
		dbSelectArea("AB2") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(AB2->(LastRec()))
		Else		
			UpdSet01(AB2->(LastRec()))
		EndIf  
		
		While AB2->(!Eof())
			If len(AllTrim(AB2->AB2_CODFNC)) == 10
				RecLock("AB2",.F.)		
				Replace AB2->AB2_CODFNC WITH STRZERO(Val(AB2->AB2_CODFNC),15)        
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0021)//"Itens do chamado tecnico" 
			Else	
			   	UpdInc01(STR0021,.T.)//"Itens do chamado tecnico"
		    EndIf
			
			AB2->(DbSkip())
			
		EndDo                               
	
		//=======================================================================================//
		dbSelectArea("ADF") 
		dbSetOrder(1)
		dbGotop() 
		
		If lMigrador 
			ProcRegua(ADF->(LastRec()))
		Else		
			UpdSet01(ADF->(LastRec()))
		EndIf  
		
		While ADF->(!Eof())
			If len(AllTrim(ADF->ADF_FNC)) == 10
				RecLock("ADF",.F.)		
				Replace ADF->ADF_FNC WITH STRZERO(Val(ADF->ADF_FNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0023)//"Atualizando o arquivo de Itens de Chamados" 
			Else	
			   	UpdInc01(STR0023,.T.)//"Atualizando o arquivo de Itens de Chamados"
		    EndIf
			
			ADF->(DbSkip())
			
		EndDo                               
	
		dbSelectArea("AF9") 
		dbSetOrder(1)
		dbGotop() 
	
		If lMigrador 
			ProcRegua(AF9->(LastRec()))
		Else		
			UpdSet01(AF9->(LastRec()))
		EndIf  
	
		While AF9->(!Eof())
			If len(AllTrim(AF9->AF9_FNC)) == 10
				RecLock("AF9",.F.)		
				Replace AF9->AF9_FNC WITH STRZERO(Val(AF9->AF9_FNC),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
	
			If len(AllTrim(AF9->AF9_ACAO)) == 10
				RecLock("AF9",.F.)		
				Replace AF9->AF9_ACAO WITH STRZERO(Val(AF9->AF9_ACAO),15)
				MsUnLock()
				FKCOMMIT()
			Endif	
		
			If lMigrador 
				IncProc(STR0022)//"Atualizando o arquivo de Chamados de Help-Desk" 
			Else	
			   	UpdInc01(STR0022,.T.)//"Atualizando o arquivo de Chamados de Help-Desk" 
		    EndIf
			
			AF9->(DbSkip())
			
		EndDo                               
		
		dbSelectArea("QI2")
		dbSelectArea("QI3")
		dbSelectArea("QI4")
		dbSelectArea("QI5")
		dbSelectArea("QI6")
		dbSelectArea("QI7")
		dbSelectArea("QI8")
		dbSelectArea("QI9")
		dbSelectArea("QIA")
		dbSelectArea("QIE")
		dbSelectArea("QIF")
		dbSelectArea("QIG")
		dbSelectArea("QEU")
		dbSelectArea("QUG")
		dbSelectArea("QPU")
		dbSelectArea("QMJ")
		dbSelectArea("SUD")
		dbSelectArea("ADE")
		dbSelectArea("AB2")
		dbSelectArea("ADF") 
		dbSelectArea("AF9")	
	Endif
EndIf
	
Return(NIL)
                      

