#INCLUDE "PROTHEUS.CH"
#INCLUDE "QIPUPDAT.CH" 
#INCLUDE "FILEIO.CH"
#INCLUDE "TBICONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QIPUPDAT  ³ Autor ³ Quality				³ Data ³30/12/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibiliza a versao 10  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ STR		 ³ Ultimo utilizado:  		                                  ³±±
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
Function QIPUPDAT() 

//Indica se a Atualizacao sera efetuada a partir do Migrador DOS
Local lMigrador		:= If(Type("__UpDate101")<>"U",__UpDate101,.F.) 
Local cStartPath	:= GetSrvProfString("Startpath","")
Local cJobFile		:= ""
Local cJobAux		:= ""
Local cQuery        := ""
Local aThreads		:= {}
Local cThread		:= ""
Local lQIPMult		:= ( GetNewPar("MV_QIPMULT",1) > 1 )	//Processamento em Multi-Thread
Local nThreads		:= GetNewPar("MV_QIPMULT",1)			//Quantidade de Threads
Local nThreadsAnt	:= 0
Local lCtrlNrSer 	:= GetMV("MV_QPNRSER",.T.,.F.)
Local lQuery		:= .F.
Local cAlias		:= ""
Local lQPAtuGrp     := .F.
Local lStartJob		:= .F.
Local cQEtapa		:= GetNewPar("MV_QETAPA","1/2/3/4/5/6")
Local nX			:= 0
Local aRange		:= {}
Local aRecno		:= {}
Local nRecIni		:= 0	//Recno Inicial
Local nRecFim		:= 0	//Recno Final
Local nPosIni 		:= 0
Local nPosFim 		:= 0
Local cWhere        := ""
Local lQIPMSC2		:= ExistBlock("QIPMSC2")
Local lQIPMQPR		:= ExistBlock("QIPMQPR")
Local lQIPMQP6		:= ExistBlock("QIPMQP6")
Local lQIPMQP7		:= ExistBlock("QIPMQP7")
Local lQIPMQP8		:= ExistBlock("QIPMQP8")

Local lQIPPQP7 		:= ExistBlock("QIPPQP7")
Local lQIPPQP8		:= ExistBlock("QIPPQP8")

If Type("_Upd101")<>"U" .And. !_Upd101 //-- Executa apenas se estiver vindo da versão 811 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o ambiente TOP e/ou CODEBASE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		If TcSrvType() <> "AS/400"
			lQuery := .T.
		Endif
	#ENDIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe o PE QPATUGRP         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("QPAtuGrp")
		lQPAtuGrp := ExecBlock("QPAtuGrp")
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento de Limite de Threads          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nThreads > 15
		nThreads 	:= 15
		nThreadsAnt := 15
	Else
		nThreadsAnt := nThreads
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
	//³ Inicializa o log de processamento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogIni( {},"QIPUPDAT")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("INICIO")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento em Unica Thread                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lQIPMult
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Amostras por Lote x O.P.									 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If "1" $ cQEtapa
			AtuQPK(lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult,lCtrlNrSer)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a QPK - Liberacao Urgente...                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AtuQPKLU(lQuery)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Roteiro de Operacoes										 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If "2" $ cQETapa
			AtuRotOpe(lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult)
		Endif
	
		If "3" $ cQEtapa .And. QQK->(FieldPos("QQK_GRUPO")) > 0
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grupo de Produtos		 									 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lQPAtuGrp
				AtuGrpPro(lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Relacionamento Produto x Cliente.					 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AtuQQ4(lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³  Status da Especificação por Grup de Produtos 				 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AtuStaGrp(lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult)
			
		Endif
	
		If "4" $ cQEtapa .And. QQK->(FieldPos("QQK_GRUPO")) > 0	
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³  Atualiza os Planos de Amostragens por Ensaios				 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AtuPlaAmo(lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult)
	
		Endif   
		
		If "6" $ cQEtapa .AND. QPT->(FieldPos("QPT_TIPO")) > 0	
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a tabela de instrumentos associados à medição, QPT ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			ThreadQPT(lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,,)
		Endif
	
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Otimizacao da Multi-Thread somente em TOP     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lQuery
	
			If "1" $ cQEtapa	//Processa Etapa 1 - SC2 e QPR
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ SC2 - Inicio de Processamento             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery 	+= "FROM "+RetSqlName("SC2") + " SC2 "
				cQuery 	+= "WHERE C2_FILIAL = '" + xFilial("SC2") + "' " 
				cQuery 	+= "AND SC2.D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMSC2 - Ponto de Entrada para filtro no SC2 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMSC2
					cWhere := ExecBlock("QIPMSC2",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere) > 1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
	
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim := (cAlias)->RECMAX
	
				(cAlias)->(dbCloseArea())
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Range de Registros                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM "+RetSqlName("SC2") + " SC2 "
				cQuery += "WHERE C2_FILIAL = '" + xFilial("SC2") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMSC2 - Ponto de Entrada para filtro no SC2 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMSC2
					cWhere := ExecBlock("QIPMSC2",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere) > 1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
	
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
	
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "SC2"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"	//Informacoes do semaforo
						cThread	:= "ThreadSC2"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
						GlbUnLock()
						ConOut(STR0011+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,.F.,nRecIni,nRecFim)
					Next
	
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
				Endif
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QPR - Inicio de Processamento             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery 	+= "FROM "+RetSqlName("QPR") + " QPR "
				cQuery 	+= "WHERE QPR_FILIAL = '" + xFilial("QPR") + "' " 
				cQuery 	+= "AND QPR.D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMQPR - Ponto de Entrada para filtro no QPR ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMQPR
					cWhere  := ExecBlock("QIPMQPR",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere)>1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
	
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
	
				(cAlias)->(dbCloseArea())
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Range de Registros da QPR                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM "+RetSqlName("QPR") + " QPR "
				cQuery += "WHERE QPR_FILIAL = '" + xFilial("QPR") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMQPR - Ponto de Entrada para filtro no QPR ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMQPR
					cWhere  := ExecBlock("QIPMQPR",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere)>1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
	
				cQuery += "ORDER BY R_E_C_N_O_ "
	
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QPR"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"	//Informacoes do semaforo
						cThread	:= "ThreadQPR"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
						GlbUnLock()
						ConOut(STR0011+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,lCtrlNrSer,nRecIni,nRecFim)
					Next
	
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
				Endif
	        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a QPK - Liberacao Urgente...                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AtuQPKLU(lQuery)
			
			Endif
			
			If "2" $ cQEtapa 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QP7 - Inicio de Processamento             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery	+= "FROM "+RetSqlName("QP7") + " QP7 "
				cQuery	+= "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' " 
				cQuery	+= "AND QP7.D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMQP7 - Ponto de Entrada para filtro no QP7 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMQP7
					cWhere  := ExecBlock("QIPMQP7",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere)>1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
	
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
	
				(cAlias)->(dbCloseArea())
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Range de Registros da QP7                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM "+RetSqlName("QP7") + " QP7 "
				cQuery += "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMQP7 - Ponto de Entrada para filtro no QP7 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMQP7
					cWhere  := ExecBlock("QIPMQP7",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere)>1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
				
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QP7"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"	//Informacoes do semaforo
						cThread	:= "ThreadQP7"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
						GlbUnLock()
						ConOut(STR0011+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,lCtrlNrSer,nRecIni,nRecFim)
					Next
		
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
				Endif
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QP8 - Inicio de Processamento             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery 	+= "FROM "+RetSqlName("QP8") + " QP8 "
				cQuery 	+= "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' " 
				cQuery 	+= "AND QP8.D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMQP8 - Ponto de Entrada para filtro no QP8 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMQP8
					cWhere  := ExecBlock("QIPMQP8",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere)>1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
	
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
	
				(cAlias)->(dbCloseArea())
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Range de Registros da QP8                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM "+RetSqlName("QP8") + " QP8 "
				cQuery += "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMQP8 - Ponto de Entrada para filtro no QP8 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMQP8
					cWhere  := ExecBlock("QIPMQP8",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere)>1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
				
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QP8"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
						cThread	:= "ThreadQP8"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
						GlbUnLock()
						ConOut(STR0011+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,lCtrlNrSer,nRecIni,nRecFim)
					Next
		
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
				Endif
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QP6 - Inicio de Processamento             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery 	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery 	+= "FROM " + RetSqlName("QP6") + " QP6 "
				cQuery 	+= "WHERE QP6_FILIAL = '" + xFilial("QP6") + "' " 
				cQuery 	+= "AND QP6.D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMQP6 - Ponto de Entrada para filtro no QP6 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMQP6
					cWhere  := ExecBlock("QIPMQP6",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere)>1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
	
				cQuery 	:= ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
	
				(cAlias)->(dbCloseArea())
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Range de Registros da QP6                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM " + RetSqlName("QP6") + " QP6 "
				cQuery += "WHERE QP6_FILIAL = '" + xFilial("QP6") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPMQP6 - Ponto de Entrada para filtro no QP6 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPMQP6
					cWhere  := ExecBlock("QIPMQP6",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere)>1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
				
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QP6"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
						cThread	:= "ThreadQP6"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
						GlbUnLock()
						ConOut(STR0011+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,lCtrlNrSer,nRecIni,nRecFim)
					Next
		
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
				Endif
	
			Endif
	
			If "3" $ cQEtapa .And. QQK->(FieldPos("QQK_GRUPO")) > 0
		
				aThreads := {}
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grupo de Produtos		 									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQPAtuGrp
					cJobAux		:= "AtuGrpPro"//+cEmpAnt+cFilAnt
					cJobFile	:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
					cThread		:= "AtuGrpPro"
					AADD(aThreads,{cJobFile,cJobAux,cThread,0,0})
					PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
					GlbUnLock()
					StartJob(cThread,GetEnvServer(),.F.,lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult)
		        EndIf
		  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza Relacionamento Produto x Cliente					 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cJobAux		:= "AtuQQ4"//+cEmpAnt+cFilAnt
				cJobFile	:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
				cThread		:= "AtuQQ4"
				AADD(aThreads,{cJobFile,cJobAux,cThread,0,0})
				PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
				GlbUnLock()
				StartJob(cThread,GetEnvServer(),.F.,lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³  Status da Especificação por Grup de Produtos 				 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cJobAux		:= "AtuStaGrp"//+cEmpAnt+cFilAnt
				cJobFile	:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
				cThread		:= "AtuStaGrp"
				AADD(aThreads,{cJobFile,cJobAux,cThread,0,0})
				PutGlbValue(cJobAux,"0")					//Inicializa variavel global de controle de thread
				GlbUnLock()
				StartJob(cThread,GetEnvServer(),.F.,lMigrador,lQuery,cEmpAnt,cFilAnt,cJobFile,cJobAux,lQIPMult)
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Controle de execucao de Multiplas Threads                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
	
			Endif
				
			If "4" $ cQEtapa .And. QQK->(FieldPos("QQK_GRUPO")) > 0
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QP7A - Inicio de Processamento            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery	+= "FROM " + RetSqlName("QP7") + " QP7 "
				cQuery	+= "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' " 
				cQuery	+= "AND QP7.D_E_L_E_T_ = ' ' "
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPPQP7 - Ponto de Entrada para filtro no QP7A ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPPQP7
					cWhere := ExecBlock("QIPPQP7",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere) > 1
						cQuery += ' AND ' + cWhere + ' '
					EndIf
				EndIf	
	
				cQuery	:= ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
	
				(cAlias)->(dbCloseArea())
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Range de Registros da QP7A                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM " + RetSqlName("QP7") + " QP7 "
				cQuery += "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPPQP7 - Ponto de Entrada para filtro no QP7A ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPPQP7
					cWhere := ExecBlock("QIPPQP7",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere) > 1
						cQuery += ' AND ' + cWhere + ' '
					EndIf
				EndIf	
				
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QP7A"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
						cThread	:= "ThreadQP7A"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
						GlbUnLock()
						ConOut(STR0011+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,lCtrlNrSer,nRecIni,nRecFim)
					Next
		
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
				Endif
			Endif	
	
			If "5" $ cQEtapa .And. QQK->(FieldPos("QQK_GRUPO")) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QP8A - Inicio de Processamento            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery	+= "FROM "+RetSqlName("QP8") + " QP8 "
				cQuery	+= "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' " 
				cQuery	+= "AND QP8.D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPPQP8 - Ponto de Entrada para filtro no QP8A ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPPQP8
					cWhere := ExecBlock("QIPPQP8",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere) > 1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
	
				cQuery	:= ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
				
				(cAlias)->(dbCloseArea())
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Range de Registros da QP8A                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM " + RetSqlName("QP8") + " QP8 "
				cQuery += "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QIPPQP8 - Ponto de Entrada para filtro no QP8A ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lQIPPQP8
					cWhere := ExecBlock("QIPPQP8",.F.,.F.)
					If ValType(cWhere) == "C" .And. Len(cWhere) > 1
						cQuery += ' AND '+cWhere + ' '
					EndIf
				EndIf	
				
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QP8A"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
						cThread	:= "ThreadQP8A"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
						GlbUnLock()
						ConOut(STR0011+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,.T.,lCtrlNrSer,nRecIni,nRecFim)
					Next
		
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
				Endif
				
			Endif	
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a tabela de instrumentos associados à medição, QPT ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If "6" $ cQEtapa .AND. QPT->(FieldPos("QPT->TIPO")) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ QPTA - Inicio de Processamento            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aThreads:= {}
				nThreads:= nThreadsAnt
				cAlias 	:= GetNextAlias()
				cQuery	:= "SELECT MIN( R_E_C_N_O_ ) RECMIN, MAX( R_E_C_N_O_ ) RECMAX "
				cQuery	+= "FROM "+RetSqlName("QPT") + " QPT "
				cQuery	+= "WHERE QPT_FILIAL = '" + xFilial("QPT") + "' " 
				cQuery	+= "AND QPT.D_E_L_E_T_ = ' ' "
	
				cQuery	:= ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
				nRecIni	:= (cAlias)->RECMIN
				nRecFim	:= (cAlias)->RECMAX
				
				(cAlias)->(dbCloseArea())
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Range de Registros da QP8A             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cAlias := GetNextAlias()
				cQuery := "SELECT R_E_C_N_O_ RECNO "
				cQuery += "FROM " + RetSqlName("QPT") + " QPT "
				cQuery += "WHERE QPT_FILIAL = '" + xFilial("QPT") + "' AND " 
				cQuery += "R_E_C_N_O_ >= " + Str(nRecIni) + " AND R_E_C_N_O_ <= " + Str(nRecFim) + " AND "
				cQuery += "D_E_L_E_T_ = ' ' "
	
				cQuery += "ORDER BY R_E_C_N_O_ "
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
				
				aRecno := {}
				While !Eof()
					AADD( aRecno, (cAlias)->RECNO )
					dbSkip()
				Enddo
				(cAlias)->(dbCloseArea())
				
				aRange := {}
				If Len( aRecno ) > 0
					nTotRegs   := Len( aRecno )
					nTotThread := Int( nTotRegs / nThreads )
					For nX := 1 To nTotRegs
						nPosIni := nX
						nPosFim := IIf( (nX + nTotThread) > nTotRegs, nTotRegs, (nX + nTotThread) )
						AADD( aRange, {aRecno[nPosIni],aRecno[nPosFim]} )
						nX := nPosFim
					Next
					aRecno := {}
				Endif
	
				If Len( aRange ) > 0
					For nX := 1 To Len( aRange )
						nRecIni	:= aRange[nX][1]
						nRecFim	:= aRange[nX][2]
						cJobAux	:= "QPTA"+StrZero(nX,2)//+cEmpAnt+cFilAnt
						cJobFile:= cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"		//Informacoes do semaforo
						cThread	:= "ThreadQPT"
						AADD(aThreads,{cJobFile,cJobAux,cThread,nRecIni,nRecFim})
						PutGlbValue(cJobAux,"0")	//Inicializa variavel global de controle de thread
						GlbUnLock()
						ConOut(STR0011+cJobAux+" - Recno: "+cValToChar(nRecIni)+" a "+cValToChar(nRecFim))
						StartJob(cThread,GetEnvServer(),lStartJob,lMigrador,.T.,cEmpAnt,cFilAnt,cJobFile,cJobAux,nRecIni,nRecFim)
					Next
		
					CtrlMThrd(lQuery,aThreads,lMigrador,cEmpAnt,cFilAnt,lQIPMult,lCtrlNrSer)
				Endif
			Endif	
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o log de processamento   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcLogAtu("FIM")
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuQPK	³ Autor ³ Cleber Labio			³ Data ³16/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao dos Lotes  x Ordens de Producoes				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuQPK(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local cFatApr		:= " " //Aprovado
Local cFatRep		:= " " //Reprovado 
Local cFatApC		:= " " //Condicional
Local cFatLU		:= " " //Liberacao urgente

Local cQuery		:= ""
Local nQPR_OP		:= 0
Local nQPK_LOTE		:= 0
Local nQPK_NUMSER	:= 0
Local nQPL_OP		:= 0
Local nQPM_OP		:= 0
Local cAliasSC2		:= "SC2"
Local cAliasQPR		:= "QPR"
Local cMens			:= ""
Local cWhere        := ""

Local lQIPMSC2      := .F.
Local lQIPMQPR      := .F.

Local cSitOp                        
Local cSeek 
Local cMetodo
Local cRevDoc             
Local cRoteiro 
Local cModoSC2
Local cModoSG2   
Local nHd1

Private __cInterNet

If lQIPMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf
	
	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)
	
	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()
	
	// Seta job para nao consumir licencas
	RpcSetType(3)
	
	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIP")
	
	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB AtuQPK            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"(AtuQPK"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

lQIPMSC2	:= ExistBlock("QIPMSC2")
lQIPMQPR	:= ExistBlock("QIPMQPR")
nQPR_OP		:= TamSX3("QPR_OP")[1]
nQPK_LOTE	:= TamSX3("QPK_LOTE")[1]
nQPK_NUMSER	:= TamSX3("QPK_NUMSER")[1]
nQPL_OP		:= TamSX3("QPL_OP")[1]
nQPM_OP		:= TamSX3("QPM_OP")[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza modo de compartilhamento QPK e QQK.    		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2")
dbSeek("SC2")  
cModoSC2 := SX2->X2_MODO

dbSeek("SG2")  
cModoSG2 := SX2->X2_MODO

dbSeek("QPK")
If SX2->X2_MODO <> cModoSC2
	RecLock("SX2",.F.)
	SX2->X2_MODO := cModoSC2
	MsUnlock()
EndIF	  

dbSeek("QQK")
If SX2->X2_MODO <> cModoSG2
	RecLock("SX2",.F.)
	SX2->X2_MODO := cModoSG2
	MsUnlock()
EndIF	  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os Fatores Aprovado, Aprovado Condicional e Reprovado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPD")
dbSeek(xFilial("QPD"))
While !QPD->(Eof()) .And. QPD->QPD_FILIAL == xFilial("QPD")
	If QPD->QPD_CATEG == "1"
		cFatApr := Iif(Empty(cFatApr),QPD->QPD_CODFAT,cFatApr)
	ElseIf QPD->QPD_CATEG == "2"
		cFatApC := Iif(Empty(cFatApC),QPD->QPD_CODFAT,cFatApC)
	ElseIf QPD->QPD_CATEG == "3"
		cFatRep := Iif(Empty(cFatRep),QPD->QPD_CODFAT,cFatRep)
	ElseIf QPD->QPD_CATEG == "4"
		cFatLU := Iif(Empty(cFatLU),QPD->QPD_CODFAT,cFatLU)
	EndIf
	QPD->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SC2 - Inicio do Processamento    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
dbSetOrder(1)
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(SC2->(LastRec()))                      
EndIf	

If lQuery	
	SC2->(dbSetOrder(1))
	cAliasSC2 := GetNextAlias()
	cQuery := "SELECT C2_FILIAL,C2_REVI,C2_ROTEIRO,C2_IDEINV,C2_NUM,C2_ITEM,C2_SEQUEN,"
	cQuery +=        "C2_PRODUTO,C2_QUANT,C2_UM,C2_LOCAL,C2_CHAVE,C2_CERQUA,C2_LAUDO,"
	cQuery +=        "C2_EMISSAO,C2_DATPRI "
	cQuery +=   "FROM "+RetSqlName("SC2") + " SC2 "
	cQuery +=  "WHERE C2_FILIAL = '" + xFilial("SC2") + "' " 
	cQuery +=        "AND SC2.D_E_L_E_T_ = ' ' "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QIPMSC2 - Ponto de Entrada para filtro no SC2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQIPMSC2
		cWhere  := ExecBlock("QIPMSC2",.F.,.F.)
		If ValType(cWhere) == "C" .And. Len(cWhere)>1
			cQuery += ' AND '+cWhere + ' '
		EndIf
	EndIf	
	cQuery += "ORDER BY "+SqlOrder(SC2->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC2,.T.,.T.)
	aEval(SC2->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasSC2,x[1],x[2],x[3],x[4]),Nil)})
Else
	dbSeek(xFilial("SC2"))
Endif

While (cAliasSC2)->(!Eof()) .And. (cAliasSC2)->C2_FILIAL == xFilial("SC2")

	// Verifica se a Ordem de Producao possui Controle de Inspecao no SIGAQIP
	If !Empty((cAliasSC2)->C2_REVI) .And. !Empty((cAliasSC2)->C2_ROTEIRO) .And. !EMpty((cAliasSC2)->C2_IDEINV)

   		dbSelectArea("QPR")
   		dbSetOrder(1)
   		If !dbSeek(xFilial("")+PadR((cAliasSC2)->(C2_NUM+C2_ITEM+C2_SEQUEN),nQPR_OP))    
   
			//Chave para a pesquisa no QPK 
			cSeek := PadR((cAliasSC2)->(C2_NUM+C2_ITEM+C2_SEQUEN),nQPR_OP)+Space(nQPK_LOTE)+;
				Space(nQPK_NUMSER)+(cAliasSC2)->(C2_PRODUTO+C2_REVI)
			
			dbSelectArea("QPK")
			dbSetOrder(1)
			If !dbSeek(xFilial("SC2")+cSeek)
				RecLock("QPK",.T.)
				QPK->QPK_FILIAL  := xFilial("SC2")
				QPK->QPK_OP      := (cAliasSC2)->(C2_NUM+C2_ITEM+C2_SEQUEN)
				QPK->QPK_PRODUT  := (cAliasSC2)->C2_PRODUTO
				QPK->QPK_REVI    := (cAliasSC2)->C2_REVI
				QPK->QPK_TAMLOT  := (cAliasSC2)->C2_QUANT
				QPK->QPK_UM      := (cAliasSC2)->C2_UM
				QPK->QPK_LOCAL   := (cAliasSC2)->C2_LOCAL
				QPK->QPK_CHAVE   := (cAliasSC2)->C2_CHAVE
				QPK->QPK_CERQUA  := (cAliasSC2)->C2_CERQUA
				QPK->QPK_LAUDO   := (cAliasSC2)->C2_LAUDO
				QPK->QPK_EMISSAO := (cAliasSC2)->C2_EMISSAO
				QPK->QPK_DTPROD  := (cAliasSC2)->C2_DATPRI
				MsUnlock()
			EndIf 
				
	    EndIF
	    
	EndIf     
	(cAliasSC2)->(dbSkip())

	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0006) //"Atualizando Lotes x Ordens de Producoes..."
	Else		
		UpdInc01(STR0006,.T.) //"Atualizando Lotes x Ordens de Producoes..."
	EndIf
EndDo
           
If lQuery
	(cAliasSC2)->(dbCloseArea())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QPR - Inicio do Processamento    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPR")
dbSetOrder(1)
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(LastRec())                      
EndIf	

If lQuery	
	QPR->(dbSetOrder(1))
	cAliasQPR := GetNextAlias()
	cQuery := "SELECT QPR_FILIAL,QPR_MBROWS,QPR_OP,QPR_LOTE,QPR_PRODUT,QPR_REVI,QPR_OPERAC,QPR_LABOR,QPR_ENSAIO, "
	cQuery +=        "QPR_DTMEDI,QPR_HRMEDI,QPR_AMOSTR,QPR_ROTEIR,QPR_CHAVE,R_E_C_N_O_ "
	cQuery +=   "FROM "+RetSqlName("QPR") + " QPR "
	cQuery +=  "WHERE QPR_FILIAL = '" + xFilial("QPR") + "' " 
	cQuery +=        "AND QPR.D_E_L_E_T_ = ' ' "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QIPMQPR - Ponto de Entrada para filtro no QPR ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQIPMQPR
		cWhere  := ExecBlock("QIPMQPR",.F.,.F.)
		If ValType(cWhere) == "C" .And. Len(cWhere)>1
			cQuery += ' AND '+cWhere + ' '
		EndIf
	EndIf	
	cQuery += "ORDER BY "+SqlOrder(QPR->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQPR,.T.,.T.)
	aEval(QPR->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQPR,x[1],x[2],x[3],x[4]),Nil)})
Else
	dbSeek(xFilial("QPR"))
Endif

While (cAliasQPR)->(!Eof()) .And. (cAliasQPR)->QPR_FILIAL == xFilial("QPR")
	
	If !Empty((cAliasQPR)->QPR_MBROWS)
		
		// Posiciona Ordem de Producao
		dbSelectArea("SC2")
		dbSetOrder(1)
		dbSeek(xFilial("SC2")+AllTrim((cAliasQPR)->QPR_OP))
		cRoteiro := If(!Eof(),C2_ROTEIRO," ")
		
		cSitOp := QUpSitua((cAliasQPR)->QPR_OP,cFatApr,cFatRep,cFatApC,cFatLU)
		                   
		If lCtrlNrSer
			//Chave para pesquisa no QPK
			cSeek := (cAliasQPR)->QPR_OP+Space(nQPK_LOTE)+(cAliasQPR)->QPR_LOTE+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)
		Else
			//Chave para pesquisa no QPK
			cSeek := (cAliasQPR)->QPR_OP+(cAliasQPR)->QPR_LOTE+Space(nQPK_NUMSER)+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)
		Endif
		
		QPK->(dbSetOrder(1))
		If QPK->(dbSeek(xFilial("SC2")+cSeek))
			RecLock("QPK",.F.)
			QPK->QPK_SITOP  := cSitOp
			QPK->QPK_NUMSER := If(lCtrlNrSer,(cAliasQPR)->QPR_LOTE," ")
			QPK->QPK_LOTE   := If(lCtrlNrSer," ",(cAliasQPR)->QPR_LOTE)
			MsUnlock()
		Else
			RecLock("QPK",.T.)
			QPK->QPK_FILIAL  := xFilial("SC2")
			QPK->QPK_OP      := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
			QPK->QPK_PRODUT  := SC2->C2_PRODUTO
			QPK->QPK_REVI    := SC2->C2_REVI
			QPK->QPK_TAMLOT  := SC2->C2_QUANT
			QPK->QPK_UM      := SC2->C2_UM
			QPK->QPK_LOCAL   := SC2->C2_LOCAL
			QPK->QPK_CHAVE   := SC2->C2_CHAVE
			QPK->QPK_CERQUA  := SC2->C2_CERQUA
			QPK->QPK_LAUDO   := SC2->C2_LAUDO
			QPK->QPK_EMISSAO := SC2->C2_EMISSAO
			QPK->QPK_DTPROD  := SC2->C2_DATPRI
			QPK->QPK_SITOP	 := cSitOp
			QPK->QPK_NUMSER	 := If(lCtrlNrSer,(cAliasQPR)->QPR_LOTE," ")
		 	QPK->QPK_LOTE    := If(lCtrlNrSer," ",(cAliasQPR)->QPR_LOTE)
			MsUnlock()
		EndIf
				
		//Atualizacao do Laudo Geral e dos Laudos dos Laboratorios
		If lQuery	
			cQuery := "UPDATE"
			cQuery += " "+RetSqlName("QPL")+""
			cQuery += " SET QPL_LOTE = '"+IIf(lCtrlNrSer," ",QPK->QPK_LOTE)+"',"
			cQuery += " QPL_NUMSER = '"+IIf(lCtrlNrSer,QPK->QPK_NUMSER," ")+"',"
			cQuery += " QPL_ROTEIR = CASE WHEN QPL_ROTEIR = '' THEN ('"+cRoteiro+"') ELSE QPL_ROTEIR END"
			cQuery += " WHERE QPL_FILIAL = '"+xFilial("QPL")+"'"
			cQuery += " AND QPL_OP = '"+(cAliasQPR)->QPR_OP+"'"
			cQuery += " AND QPL_LOTE = '"+(cAliasQPR)->QPR_LOTE+"'"
			cQuery += " AND D_E_L_E_T_ <> '*'"

			TcSqlExec( cQuery )
			TcRefresh( RetSqlName("QPL") )
		Else
			dbSelectArea("QPL")
			dbSetOrder(2)
			If dbSeek(xFilial("QPL")+PadR((cAliasQPR)->QPR_OP,nQPL_OP)+(cAliasQPR)->QPR_LOTE)
				While QPL->(!EOF()) .And. ;
					QPL->QPL_FILIAL+Alltrim(QPL->QPL_OP)+QPL->QPL_LOTE == xFilial("QPL")+Alltrim((cAliasQPR)->QPR_OP)+(cAliasQPR)->QPR_LOTE
					RecLock("QPL",.F.)
					QPL->QPL_LOTE   := If(lCtrlNrSer," ",QPK->QPK_LOTE)
					QPL->QPL_NUMSER := If(lCtrlNrSer,QPK->QPK_NUMSER," ")
					If Empty(QPL->QPL_ROTEIR)	
						QPL->QPL_ROTEIR := cRoteiro
					EndIf	
					MsUnlock()
					dbSelectArea("QPL")
					dbSkip()
				EndDo
			Endif
		Endif 
		
		//Atualizacao dos Laudos das Operacoes
		If lQuery	
			cQuery := "UPDATE"
			cQuery += " "+RetSqlName("QPM")+""
			cQuery += " SET QPM_LOTE = '"+IIf(lCtrlNrSer," ",QPK->QPK_LOTE)+"',"
			cQuery += " QPM_NUMSER = '"+IIf(lCtrlNrSer,QPK->QPK_NUMSER," ")+"',"
			cQuery += " QPM_ROTEIR = CASE WHEN QPM_ROTEIR = '' THEN ('"+cRoteiro+"') ELSE QPM_ROTEIR END"
			cQuery += " WHERE QPM_FILIAL = '"+xFilial("QPM")+"'"
			cQuery += " AND QPM_OP = '"+(cAliasQPR)->QPR_OP+"'"
			cQuery += " AND QPM_LOTE = '"+(cAliasQPR)->QPR_LOTE+"'"
			cQuery += " AND D_E_L_E_T_ <> '*'"
			
			TcSqlExec( cQuery )	
			TcRefresh( RetSqlName("QPM") )
		Else
			dbSelectArea("QPM")
			dbSetOrder(2)
			If dbSeek(xFilial("QPM")+PADR((cAliasQPR)->QPR_OP,nQPM_OP)+(cAliasQPR)->QPR_LOTE)
				While QPM->(!EOF()) .And. ;
					QPM->QPM_FILIAL+Alltrim(QPM->QPM_OP)+QPM->QPM_LOTE == xFilial("QPM")+Alltrim((cAliasQPR)->QPR_OP)+(cAliasQPR)->QPR_LOTE
					RecLock("QPM",.F.)
					QPM->QPM_LOTE   := If(lCtrlNrSer," ",QPK->QPK_LOTE)
					QPM->QPM_NUMSER := If(lCtrlNrSer,QPK->QPK_NUMSER," ")
					If Empty(QPM->QPM_ROTEIR)
						QPM->QPM_ROTEIR := cRoteiro
					EndIf	
					MsUnlock()
					dbSelectArea("QPM")
					dbSkip()
				EndDo
			Endif
		EndIf

	Else
	
		dbSelectArea("SC2")
		dbSetOrder(1)
		dbSeek(xFilial("SC2")+AllTrim((cAliasQPR)->QPR_OP))
		cRoteiro := If(!Eof(),C2_ROTEIRO," ")
		If lCtrlNrSer
			//Chave para pesquisa no QPK                             
			cSeek := (cAliasQPR)->QPR_OP+Space(nQPK_LOTE)+(cAliasQPR)->(QPR_LOTE+QPR_PRODUT+QPR_REVI)
		Else
			//Chave para pesquisa no QPK
			cSeek := (cAliasQPR)->(QPR_OP+QPR_LOTE)+Space(nQPK_NUMSER)+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)
		Endif
		
		QPK->(dbSetOrder(1))
		QPK->(dbSeek(xFilial("SC2")+cSeek))

	EndIf

	If lQuery
		cQuery := "UPDATE"
		cQuery += " "+RetSqlName("QPR")+""
		cQuery += " SET QPR_LOTE = '"+IIf(lCtrlNrSer," ",QPK->QPK_LOTE)+"',"
		cQuery += " QPR_NUMSER = '"+IIf(lCtrlNrSer,QPK->QPK_NUMSER," ")+"'"

		If Empty((cAliasQPR)->QPR_ROTEIR)
			cQuery += ", QPR_ROTEIR = '"+cRoteiro+"'"
		Endif
				
		cQuery += " WHERE R_E_C_N_O_ = "+Str((cAliasQPR)->R_E_C_N_O_)
		cQuery += " AND D_E_L_E_T_ <> '*'"
		
		TcSqlExec( cQuery )
		TcRefresh( RetSqlName("QPR") )
	Else
	    dbSelectArea("QPR")
		RecLock("QPR",.F.) 
		QPR->QPR_LOTE   := If(lCtrlNrSer," ",QPK->QPK_LOTE)
		QPR->QPR_NUMSER := If(lCtrlNrSer,QPK->QPK_NUMSER," ")
		If Empty(QPR->QPR_ROTEIR)
			QPR->QPR_ROTEIR := cRoteiro
		EndIf	
		MsUnlock()
	Endif
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Encontra metodo para atualizacao dos campos de metodo e revisao do QPR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMetodo := " "
	cRevDoc := " "
	dbSelectArea("QP1")
	dbSetOrder(1)
	If dbSeek(xFilial("QP1")+(cAliasQPR)->QPR_ENSAIO)
		If QP1->QP1_TPCART == "X"
			dbSelectArea("QP8")	
		    dbSetOrder(1)
		    If dbSeek(xFilial("QP8")+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)+cRoteiro+(cAliasQPR)->(QPR_OPERAC+QPR_ENSAIO))
		   		cMetodo	:= QP8->QP8_METODO
		   		cRevDoc	:= QA_UltRvDc(QP8->QP8_METODO,dDataBase,.f.)  	
			EndIf		
		Else
			dbSelectArea("QP7")	
  		    dbSetOrder(1)
		    If dbSeek(xFilial("QP7")+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)+cRoteiro+(cAliasQPR)->(QPR_OPERAC+QPR_ENSAIO))
		   		cMetodo	:= QP7->QP7_METODO	
		   		cRevDoc	:= QA_UltRvDc(QP7->QP7_METODO,dDataBase,.f.)  	
			EndIf		
		EndIf
	EndIf

	If !Empty(cMetodo)
		If lQuery
			cQuery := "UPDATE"
			cQuery += " "+RetSqlName("QPR")+""
			cQuery += " SET QPR_METODO = '"+cMetodo+"',"
			cQuery += " QPR_RVDOC = '"+cRevDoc+"'"

			cQuery += " WHERE R_E_C_N_O_ = "+Str((cAliasQPR)->R_E_C_N_O_)
			cQuery += " AND D_E_L_E_T_ <> '*'"
			
			TcSqlExec( cQuery )
			TcRefresh( RetSqlName("QPR") )
		Else
		    dbSelectArea("QPR")
			RecLock("QPR",.F.) 
			QPR->QPR_METODO := cMetodo
			QPR->QPR_RVDOC  := cRevDoc 
			MsUnlock()                                        
		Endif
	Endif
	
	dbSelectArea(cAliasQPR)
	dbSkip()
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0001) //"Atualizando os Registros do Relacionamento Lote x Ordem de Producao (QPK)..." 
	Else		
		UpdInc01(STR0001,.T.) //"Atualizando os Registros do Relacionamento Lote x Ordem de Producao (QPK)..." 
	EndIf
EndDo

If lQuery
	(cAliasQPR)->(dbCloseArea())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalizando JOB AtuQPK              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0012)+"(AtuQPK"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

If lQIPMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ QUpSitua ³ Autor ³ Cleber Labio			³ Data ³16/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao da Situacao da Inspecao da O.P.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QUpSitua(cOp,cFatApr,cFatRep,cFatApC,cFatLU)

Local cSitua   := " "
Local cSeek    := (xFilial("QPL")+padr(cOP,TamSX3("QPL_OP")[1]))

//Verifica se possui Laudo Geral
dbSelectArea("QPL")
dbSetOrder(1)      
If dbSeek(cSeek) .and. (IIF(Empty(QPL->QPL_LABOR),.t.,.f.))
	If QPL->QPL_LAUDO == cFatApr
		cSitua := "2"
	ElseIf QPL->QPL_LAUDO == cFatRep
		cSitua := "3"
	ElseIf QPL->QPL_LAUDO == cFatApC
		cSitua := "5" 
	ElseIf QPL->QPL_LAUDO == cFatLU
		cSitua := "4" 
	EndIF
EndIf

If Empty(cSitua)
	cSitua := "7"		//Sem Laudo com Medicoes
EndIf

Return(cSitua)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuRotOpe ³ Autor ³ Paulo Emidio de Barros³ Data ³16/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibiliza a tabela do Roteiro de Operacoes			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuRotOpe(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local cProduto  := " "
Local cRevisao  := " "
Local cRoteiro  := " "
Local cOperacao := " "            
Local aAreaAnt  := {}
Local cChave    := " "                           
Local aDados    := {}
Local lFase3QP6 := .F.
Local cWhereBkp := ""
Local cWhere    := ""

Local lQIPMQP6	:= .F.
Local lQIPMQP7	:= .F.
Local lQIPMQP8	:= .F.

Local cAliasSG2 := "SG2"
Local cAliasQP6	:= "QP6"
Local cAliasQP7	:= "QP7"
Local cAliasQP8	:= "QP8"

Local cQuery	:= ""
Local cMens		:= ""

Local nHd1

Private __cInterNet

If lQIPMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf
	
	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)
	
	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()
	
	// Seta job para nao consumir licencas
	RpcSetType(3)
	
	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIP")
	
	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB AtuRotOpe         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"(AtuRotOpe"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

cWhere		:= ""
lQIPMQP6	:= ExistBlock("QIPMQP6")
lQIPMQP7	:= ExistBlock("QIPMQP7")
lQIPMQP8	:= ExistBlock("QIPMQP8")

lFase3QP6	:= (QP6->(FieldPos("QP6_SITREV")) > 0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o QQK atraves dos Ensaios Mensuraveis				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QP7")
dbSetOrder(1) //produto+revisao+roteiro+operacao+ensaio	

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(QP7->(LastRec()))
EndIf

If lQuery	
	QP7->(dbSetOrder(1))
	cAliasQP7 := GetNextAlias()
	cQuery := "SELECT DISTINCT QP7_FILIAL,QP7_PRODUT,QP7_REVI,QP7_CODREC,QP7_OPERAC "
	cQuery +=   "FROM "+RetSqlName("QP7") + " QP7 "
	cQuery +=  "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' " 
	cQuery +=        "AND QP7.D_E_L_E_T_ = ' ' "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QIPMQP7 - Ponto de Entrada para filtro no QP7 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQIPMQP7
		cWhere  := ExecBlock("QIPMQP7",.F.,.F.)
		If ValType(cWhere) == "C" .And. Len(cWhere)>1
			cQuery += ' AND '+cWhere + ' '
		EndIf
	EndIf	
	cQuery += "ORDER BY "+SqlOrder("QP7_FILIAL+QP7_PRODUT+QP7_REVI+QP7_CODREC+QP7_OPERAC")
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP7,.T.,.T.)
	aEval(QP7->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP7,x[1],x[2],x[3],x[4]),Nil)})
Else
	dbSeek(xFilial("QP7"))
Endif

While (cAliasQP7)->(!Eof()) .And. (cAliasQP7)->QP7_FILIAL == xFilial("QP7") 
    
	//Obtem a Operacao Atual
	cProduto  := (cAliasQP7)->QP7_PRODUT
	cRevisao  := (cAliasQP7)->QP7_REVI
	cRoteiro  := (cAliasQP7)->QP7_CODREC
	cOperacao := (cAliasQP7)->QP7_OPERAC

    While (cAliasQP7)->(!Eof()) .And. (cAliasQP7)->QP7_FILIAL == xFilial("QP7") .And. ;
		(cAliasQP7)->(QP7_PRODUT+QP7_REVI+QP7_CODREC+QP7_OPERAC) == (cProduto+cRevisao+cRoteiro+cOperacao)
                                               
		//Testa a existencia de itens duplicados no SG2 (Roteiro de Operacoes)	
		SG2->(dbSetOrder(1))

		If lQuery	
			SG2->(dbSetOrder(1))
			cAliasSG2 := GetNextAlias()
			cQuery := "SELECT G2_FILIAL,G2_PRODUTO,G2_CODIGO,G2_OPERAC,G2_RECURSO,G2_FERRAM,G2_LINHAPR, "
			cQuery +=         "G2_TPLINHA,G2_DESCRI,G2_MAOOBRA,G2_SETUP,G2_FORMSTP,G2_LOTEPAD,G2_TEMPAD,"
			cQuery +=         "G2_TPOPER,G2_TPSOBRE,G2_TEMPSOB,G2_TPDESD,G2_TEMPDES,G2_DESPROP,G2_CTRAB,"
			cQuery +=         "G2_OPE_OBR,G2_SEQ_OBR,G2_LAU_OBR,G2_REVIPRD,G2_CHAVE,G2_ROTALT,G2_OPERGRP,"
			cQuery +=         "G2_GRSETUP,G2_GRUPREC,G2_NIVMONT,G2_CHAVMON,G2_TMAXPRO,G2_TPINTER,G2_MAXINCR,"
			cQuery +=         "G2_FOLMIN,G2_HOROTIM "
			cQuery +=   "FROM "+RetSqlName("SG2") + " SG2 "
			cQuery +=  "WHERE G2_FILIAL = '" + xFilial("SG2") + "' " 
			cQuery +=         "AND G2_PRODUTO = '" + cProduto + "' "
			cQuery +=         "AND G2_CODIGO = '"  + cRoteiro + "' "
			cQuery +=         "AND G2_OPERAC = '"  + cOperacao+ "' "
			cQuery +=        "AND SG2.D_E_L_E_T_ = ' ' "
			cQuery += "ORDER BY "+SqlOrder(SG2->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSG2,.T.,.T.)
			aEval(SG2->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasSG2,x[1],x[2],x[3],x[4]),Nil)})
		Else
			(cAliasSG2)->(dbSeek(xFilial("SG2")+cProduto+cRoteiro+cOperacao))		
		Endif

		//Obtem somente a revisao para evitar a duplicacao no QQK
		While (cAliasSG2)->(!Eof()) .And. (cAliasSG2)->G2_FILIAL == xFilial("SG2") .And. ; 
			(cAliasSG2)->(G2_PRODUTO+G2_CODIGO+G2_OPERAC) == (cProduto+cRoteiro+cOperacao) 

			If (cAliasSG2)->G2_REVIPRD == cRevisao
				//Verifica se a Operacao ja esta gravada no QQK
				QQK->(dbSetOrder(1))
				If !QQK->(dbSeek(xFilial("SG2")+cProduto+cRevisao+cRoteiro+cOperacao))

                    //Atualiza o Roteiro de Operacoes
					aDados := {(cAliasSG2)->G2_CODIGO ,(cAliasSG2)->G2_PRODUTO,(cAliasSG2)->G2_OPERAC ,;
							   (cAliasSG2)->G2_RECURSO,(cAliasSG2)->G2_FERRAM ,(cAliasSG2)->G2_LINHAPR,;
							   (cAliasSG2)->G2_TPLINHA,(cAliasSG2)->G2_DESCRI ,(cAliasSG2)->G2_MAOOBRA,;
							   (cAliasSG2)->G2_SETUP  ,(cAliasSG2)->G2_FORMSTP,(cAliasSG2)->G2_LOTEPAD,;
							   (cAliasSG2)->G2_TEMPAD ,(cAliasSG2)->G2_TPOPER ,(cAliasSG2)->G2_TPSOBRE,;
							   (cAliasSG2)->G2_TEMPSOB,(cAliasSG2)->G2_TPDESD ,(cAliasSG2)->G2_TEMPDES,;
							   (cAliasSG2)->G2_DESPROP,(cAliasSG2)->G2_CTRAB  ,(cAliasSG2)->G2_OPE_OBR,;
							   (cAliasSG2)->G2_SEQ_OBR,(cAliasSG2)->G2_LAU_OBR,(cAliasSG2)->G2_REVIPRD,;
							   (cAliasSG2)->G2_CHAVE  ,(cAliasSG2)->G2_ROTALT ,(cAliasSG2)->G2_OPERGRP,;
							   (cAliasSG2)->G2_GRSETUP,(cAliasSG2)->G2_GRUPREC,(cAliasSG2)->G2_NIVMONT,;
							   (cAliasSG2)->G2_CHAVMON,(cAliasSG2)->G2_TMAXPRO,(cAliasSG2)->G2_TPINTER,;
							   (cAliasSG2)->G2_MAXINCR,(cAliasSG2)->G2_FOLMIN ,(cAliasSG2)->G2_HOROTIM}
				    AtuEspRot(aDados)

				EndIf         
    	                                         
			EndIf    	
			(cAliasSG2)->(dbSkip())
    	EndDo

		If lQuery
			(cAliasSG2)->(dbCloseArea())
		Endif

    	(cAliasQP7)->(dbSkip())            
    	
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0002) //"Atualizando as Operacoes x Ensaios Mensuraveis..."
		Else		
    		UpdInc01(STR0002,.T.) //"Atualizando as Operacoes x Ensaios Mensuraveis..."
    	EndIf
    EndDo

EndDo

If lQuery
	(cAliasQP7)->(dbCloseArea())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o QQK atraves dos Ensaios Textos					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QP8")
dbSetOrder(1) //produto+revisao+roteiro+operacao+ensaio	

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(QP8->(LastRec()))
EndIf

If lQuery	
	QP8->(dbSetOrder(1))
	cAliasQP8 := GetNextAlias()
	cQuery := "SELECT DISTINCT QP8_FILIAL,QP8_PRODUT,QP8_REVI,QP8_CODREC,QP8_OPERAC "
	cQuery +=   "FROM "+RetSqlName("QP8") + " QP8 "
	cQuery +=  "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' " 
	cQuery +=        "AND QP8.D_E_L_E_T_ = ' ' "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QIPMQP8 - Ponto de Entrada para filtro no QP8 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQIPMQP8
		cWhere  := ExecBlock("QIPMQP8",.F.,.F.)
		If ValType(cWhere) == "C" .And. Len(cWhere)>1
			cQuery += ' AND '+cWhere + ' '
		EndIf
	EndIf	
	cQuery += "ORDER BY "+SqlOrder("QP8_FILIAL+QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC")
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP8,.T.,.T.)
	aEval(QP8->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP8,x[1],x[2],x[3],x[4]),Nil)})
Else
	dbSeek(xFilial("QP8"))
Endif

While (cAliasQP8)->(!Eof()) .And. (cAliasQP8)->QP8_FILIAL == xFilial("QP8") 
    
	//Obtem a Operacao Atual
	cProduto  := (cAliasQP8)->QP8_PRODUT
	cRevisao  := (cAliasQP8)->QP8_REVI
	cRoteiro  := (cAliasQP8)->QP8_CODREC
	cOperacao := (cAliasQP8)->QP8_OPERAC

    While (cAliasQP8)->(!Eof()) .And. (cAliasQP8)->QP8_FILIAL == xFilial("QP8") .And. ;
		(cAliasQP8)->(QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC) == (cProduto+cRevisao+cRoteiro+cOperacao)
                                               
		//Testa a existencia de itens duplicados no SG2 (Roteiro de Operacoes)	
		SG2->(dbSetOrder(1))
		
		If lQuery	
			SG2->(dbSetOrder(1))
			cAliasSG2 := GetNextAlias()
			cQuery := "SELECT G2_FILIAL,G2_PRODUTO,G2_CODIGO,G2_OPERAC,G2_RECURSO,G2_FERRAM,G2_LINHAPR, "
			cQuery +=         "G2_TPLINHA,G2_DESCRI,G2_MAOOBRA,G2_SETUP,G2_FORMSTP,G2_LOTEPAD,G2_TEMPAD,"
			cQuery +=         "G2_TPOPER,G2_TPSOBRE,G2_TEMPSOB,G2_TPDESD,G2_TEMPDES,G2_DESPROP,G2_CTRAB,"
			cQuery +=         "G2_OPE_OBR,G2_SEQ_OBR,G2_LAU_OBR,G2_REVIPRD,G2_CHAVE,G2_ROTALT,G2_OPERGRP,"
			cQuery +=         "G2_GRSETUP,G2_GRUPREC,G2_NIVMONT,G2_CHAVMON,G2_TMAXPRO,G2_TPINTER,G2_MAXINCR,"
			cQuery +=         "G2_FOLMIN,G2_HOROTIM "
			cQuery +=   "FROM "+RetSqlName("SG2") + " SG2 "
			cQuery +=  "WHERE G2_FILIAL = '" + xFilial("SG2") + "' " 
			cQuery +=         "AND G2_PRODUTO = '" + cProduto + "' "
			cQuery +=         "AND G2_CODIGO = '"  + cRoteiro + "' "
			cQuery +=         "AND G2_OPERAC = '"  + cOperacao+ "' "
			cQuery +=        "AND SG2.D_E_L_E_T_ = ' ' "
			cQuery += "ORDER BY "+SqlOrder(SG2->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSG2,.T.,.T.)
			aEval(SG2->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasSG2,x[1],x[2],x[3],x[4]),Nil)})
		Else
			(cAliasSG2)->(dbSeek(xFilial("SG2")+cProduto+cRoteiro+cOperacao))
		Endif
		
		//Obtem somente a revisao para evitar a duplicacao no QQK
		While (cAliasSG2)->(!Eof()) .And. (cAliasSG2)->G2_FILIAL == xFilial("SG2") .And.; 
			(cAliasSG2)->(G2_PRODUTO+G2_CODIGO+G2_OPERAC) == (cProduto+cRoteiro+cOperacao)  

			If (cAliasSG2)->G2_REVIPRD == cRevisao
				//Verifica se a Operacao ja esta gravada no QQK
				QQK->(dbSetOrder(1))
				If !QQK->(dbSeek(xFilial("SG2")+cProduto+cRevisao+cRoteiro+cOperacao))
				
                    //Atualiza o Roteiro de Operacoes
					aDados := {(cAliasSG2)->G2_CODIGO ,(cAliasSG2)->G2_PRODUTO,(cAliasSG2)->G2_OPERAC ,;
							   (cAliasSG2)->G2_RECURSO,(cAliasSG2)->G2_FERRAM ,(cAliasSG2)->G2_LINHAPR,;
							   (cAliasSG2)->G2_TPLINHA,(cAliasSG2)->G2_DESCRI ,(cAliasSG2)->G2_MAOOBRA,;
							   (cAliasSG2)->G2_SETUP  ,(cAliasSG2)->G2_FORMSTP,(cAliasSG2)->G2_LOTEPAD,;
							   (cAliasSG2)->G2_TEMPAD ,(cAliasSG2)->G2_TPOPER ,(cAliasSG2)->G2_TPSOBRE,;
							   (cAliasSG2)->G2_TEMPSOB,(cAliasSG2)->G2_TPDESD ,(cAliasSG2)->G2_TEMPDES,;
							   (cAliasSG2)->G2_DESPROP,(cAliasSG2)->G2_CTRAB  ,(cAliasSG2)->G2_OPE_OBR,;
							   (cAliasSG2)->G2_SEQ_OBR,(cAliasSG2)->G2_LAU_OBR,(cAliasSG2)->G2_REVIPRD,;
							   (cAliasSG2)->G2_CHAVE  ,(cAliasSG2)->G2_ROTALT ,(cAliasSG2)->G2_OPERGRP,;
							   (cAliasSG2)->G2_GRSETUP,(cAliasSG2)->G2_GRUPREC,(cAliasSG2)->G2_NIVMONT,;
							   (cAliasSG2)->G2_CHAVMON,(cAliasSG2)->G2_TMAXPRO,(cAliasSG2)->G2_TPINTER,;
							   (cAliasSG2)->G2_MAXINCR,(cAliasSG2)->G2_FOLMIN ,(cAliasSG2)->G2_HOROTIM}
				    AtuEspRot(aDados)
				    
		        EndIf         
    	                                         
			EndIf    	
			(cAliasSG2)->(dbSkip())
			
   		EndDo

		If lQuery
			(cAliasSG2)->(dbCloseArea())
		Endif

    	(cAliasQP8)->(dbSkip())
    	
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0003) //"Atualizando as Operacoes x Ensaios Textos..."
		Else		
    		UpdInc01(STR0003,.T.) //"Atualizando as Operacoes x Ensaios Textos..."
        EndIf
    EndDo
	
EndDo

If lQuery
	(cAliasQP8)->(dbCloseArea())
Endif
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera o historico das Operacoes, atraves das Especifica-  ³
//³ coes dos ensaios Mensuraveis e/ou Texto, caso a gravacao atra³
//³ ves do SG2 nao tenha sido executada.						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QP6")
dbSetorder(1)

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(QP6->(LastRec()))
EndIf

If lQuery	
	QP6->(dbSetOrder(1))
	cAliasQP6 := GetNextAlias()
	cQuery := "SELECT QP6_FILIAL,QP6_PRODUT,QP6_REVI,QP6_REVINV,QP6_SITREV,R_E_C_N_O_ "
	cQuery +=   "FROM "+RetSqlName("QP6") + " QP6 "
	cQuery +=  "WHERE QP6_FILIAL = '" + xFilial("QP6") + "' " 
	cQuery +=        "AND QP6.D_E_L_E_T_ = ' ' "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QIPMQP6 - Ponto de Entrada para filtro no QP6 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQIPMQP6
		cWhere  := ExecBlock("QIPMQP6",.F.,.F.)
		If ValType(cWhere) == "C" .And. Len(cWhere)>1
			cQuery += ' AND '+cWhere + ' '
		EndIf
	EndIf	
	cQuery += "ORDER BY "+SqlOrder(QP6->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP6,.T.,.T.)
	aEval(QP6->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP6,x[1],x[2],x[3],x[4]),Nil)})
Else
	dbSeek(xFilial("QP6"))
Endif

While (cAliasQP6)->(!Eof()) .And. (cAliasQP6)->QP6_FILIAL == xFilial("QP6")

	cProduto := (cAliasQP6)->QP6_PRODUT
	cRevisao := (cAliasQP6)->QP6_REVI
    
	//Ensaios Mensuraveis
	QP7->(dbSetOrder(1))
	If lQuery	
		QP7->(dbSetOrder(1))
		cAliasQP7 := GetNextAlias()
		cQuery := "SELECT QP7_FILIAL,QP7_PRODUT,QP7_REVI,QP7_CODREC,QP7_OPERAC "
		cQuery +=   "FROM "+RetSqlName("QP7") + " QP7 "
		cQuery +=  "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' " 
		cQuery +=        "AND QP7_PRODUT = '"  + cProduto  + "' "
		cQuery +=        "AND QP7_REVI = '" + cRevisao     + "' "
		cQuery +=        "AND QP7.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY "+SqlOrder(QP7->(IndexKey()))
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP7,.T.,.T.)
		aEval(QP7->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP7,x[1],x[2],x[3],x[4]),Nil)})
	Else
		(cAliasQP7)->(dbSeek(xFilial("QP7")+cProduto+cRevisao))	
	Endif

	While (cAliasQP7)->(!Eof()) .And. (cAliasQP7)->QP7_FILIAL == xFilial("QP7") .And.;
		(cAliasQP7)->(QP7_PRODUT+QP7_REVI) == (cProduto+cRevisao)

		//Obtem o Roteiro e a Operacao Atual
		cRoteiro  := (cAliasQP7)->QP7_CODREC
		cOperacao := (cAliasQP7)->QP7_OPERAC

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a Operacao aasociada a Especificacao ja existe,  ³
		//³ caso contrario, a mesma e recuperada a partir da primeira ope³
		//³ racao cadastrada.											 ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QQK->(dbSetOrder(1))
		If !QQK->(dbSeek(xFilial("SG2")+cProduto+cRevisao+cRoteiro+cOperacao))						
		
			SG2->(dbSetOrder(1))
			If SG2->(dbSeek(xFilial("SG2")+cProduto+cRoteiro+cOperacao))
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Define uma nova chave para a Operacao associada ao ensaio,   ³
				//³ pois nao existe historico.									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAreaAnt := SG2->(GetArea())
				dbSelectArea("QQK")
				dbSetOrder(2)
		        cChave := QA_SXESXF("QQK","QQK_CHAVE",,2)
				ConfirmSX8()
                RestArea(aAreaAnt)

                    //Atualiza o Roteiro de Operacoes
				aDados := {SG2->G2_CODIGO ,SG2->G2_PRODUTO,SG2->G2_OPERAC ,;
						   SG2->G2_RECURSO,SG2->G2_FERRAM ,SG2->G2_LINHAPR,;
						   SG2->G2_TPLINHA,SG2->G2_DESCRI ,SG2->G2_MAOOBRA,;
						   SG2->G2_SETUP  ,SG2->G2_FORMSTP,SG2->G2_LOTEPAD,;
						   SG2->G2_TEMPAD ,SG2->G2_TPOPER ,SG2->G2_TPSOBRE,;
						   SG2->G2_TEMPSOB,SG2->G2_TPDESD ,SG2->G2_TEMPDES,;
						   SG2->G2_DESPROP,SG2->G2_CTRAB  ,SG2->G2_OPE_OBR,;
						   SG2->G2_SEQ_OBR,SG2->G2_LAU_OBR,cRevisao		   ,;
						   cChave		  ,SG2->G2_ROTALT ,SG2->G2_OPERGRP,;
						   SG2->G2_GRSETUP,SG2->G2_GRUPREC,SG2->G2_NIVMONT,;
						   SG2->G2_CHAVMON,SG2->G2_TMAXPRO,SG2->G2_TPINTER,;
						   SG2->G2_MAXINCR,SG2->G2_FOLMIN ,SG2->G2_HOROTIM}
			    AtuEspRot(aDados)

			EndIf             
		EndIf
       	(cAliasQP7)->(dbSkip())
        	
   	EndDo                    

	If lQuery
		(cAliasQP7)->(dbCloseArea())
	Endif
	                                                                  
	//Ensaios Textos
    QP8->(dbSetOrder(1))
	If lQuery	
		QP8->(dbSetOrder(1))
		cAliasQP8 := GetNextAlias()
		cQuery := "SELECT QP8_FILIAL,QP8_PRODUT,QP8_REVI,QP8_CODREC,QP8_OPERAC "
		cQuery +=   "FROM "+RetSqlName("QP8") + " QP8 "
		cQuery +=  "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' " 
		cQuery +=        "AND QP8_PRODUT = '"  + cProduto  + "' "
		cQuery +=        "AND QP8_REVI = '" + cRevisao     + "' "
		cQuery +=        "AND QP8.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY "+SqlOrder(QP8->(IndexKey()))
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP8,.T.,.T.)
		aEval(QP8->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP8,x[1],x[2],x[3],x[4]),Nil)})
	Else
		(cAliasQP8)->(dbSeek(xFilial("QP8")+cProduto+cRevisao))
	Endif
	
	While (cAliasQP8)->(!Eof()) .And. (cAliasQP8)->QP8_FILIAL == xFilial("QP8") .And. ;
		(cAliasQP8)->(QP8_PRODUT+QP8_REVI) == (cProduto+cRevisao)

		//Obtem o Roteiro e a Operacao Atual
		cRoteiro  := (cAliasQP8)->QP8_CODREC
		cOperacao := (cAliasQP8)->QP8_OPERAC

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a Operacao aasociada a Especificacao ja existe,  ³
		//³ caso contrario, a mesma e recuperada a partir da primeira ope³
		//³ racao cadastrada.											 ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QQK->(dbSetOrder(1))
		If !QQK->(dbSeek(xFilial("SG2")+cProduto+cRevisao+cRoteiro+cOperacao))						
		
			SG2->(dbSetOrder(1))
			If SG2->(dbSeek(xFilial("SG2")+cProduto+cRoteiro+cOperacao))
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Define uma nova chave para a Operacao associada ao ensaio,   ³
				//³ pois nao existe historico.									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAreaAnt := SG2->(GetArea())
				dbSelectArea("QQK")
				dbSetOrder(2)
		        cChave := QA_SXESXF("QQK","QQK_CHAVE",,2)
				ConfirmSX8()
                RestArea(aAreaAnt)

                    //Atualiza o Roteiro de Operacoes
				aDados := {SG2->G2_CODIGO ,SG2->G2_PRODUTO,SG2->G2_OPERAC ,;
						   SG2->G2_RECURSO,SG2->G2_FERRAM ,SG2->G2_LINHAPR,;
						   SG2->G2_TPLINHA,SG2->G2_DESCRI ,SG2->G2_MAOOBRA,;
						   SG2->G2_SETUP  ,SG2->G2_FORMSTP,SG2->G2_LOTEPAD,;
						   SG2->G2_TEMPAD ,SG2->G2_TPOPER ,SG2->G2_TPSOBRE,;
						   SG2->G2_TEMPSOB,SG2->G2_TPDESD ,SG2->G2_TEMPDES,;
						   SG2->G2_DESPROP,SG2->G2_CTRAB  ,SG2->G2_OPE_OBR,;
						   SG2->G2_SEQ_OBR,SG2->G2_LAU_OBR,cRevisao		   ,;
						   cChave		  ,SG2->G2_ROTALT ,SG2->G2_OPERGRP,;
						   SG2->G2_GRSETUP,SG2->G2_GRUPREC,SG2->G2_NIVMONT,;
						   SG2->G2_CHAVMON,SG2->G2_TMAXPRO,SG2->G2_TPINTER,;
						   SG2->G2_MAXINCR,SG2->G2_FOLMIN ,SG2->G2_HOROTIM}
			    AtuEspRot(aDados)

			EndIf
			
		EndIf
        (cAliasQP8)->(dbSkip())
        	
    EndDo                    

	If lQuery
		(cAliasQP8)->(dbCloseArea())
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza campo de Status da Revisão do Produto - CODEBASE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFase3QP6
		If !lQuery .And. Empty((cAliasQP6)->QP6_SITREV)
			dbSelectArea("QP6")
			RecLock("QP6",.F.)
			QP6->QP6_SITREV := "0"    
			MsUnlock()
		EndIf                     
	Endif
		
	(cAliasQP6)->(dbSkip())
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0004) //"Verificando a Integridade Especificacao x Operacoes x Ensaios Mensuraveis..." 
	Else		
	   	UpdInc01(STR0004,.T.) //"Verificando a Integridade Especificacao x Operacoes x Ensaios Mensuraveis..." 
    EndIf
EndDo

If lQuery
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza campo de Status da Revisão do Produto - TOP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFase3QP6
		cQuery := "UPDATE"
		cQuery += " "+RetSqlName("QP6")+""
		cQuery += " SET QP6_SITREV = '0'"
		cQuery += " WHERE QP6_SITREV = ''"
		cQuery += " AND D_E_L_E_T_ <> '*'"

		If lQIPMQP6
			cWhereBkp := ExecBlock("QIPMQP6",.F.,.F.,{cAliasQP6})
			If ValType(cWhereBkp) == "C" .And. Len(cWhereBkp) > 1
				cQuery += ' AND '+ cWhereBkp + ' '
			EndIf
		EndIf	
					
		TcSqlExec( cQuery )
		TcRefresh( RetSqlName("QP6") )
	Endif
	
	(cAliasQP6)->(dbCloseArea())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalizando JOB AtuRotOpe           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0012)+"(AtuRotOpe"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

If lQIPMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
		
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuEspRot ³ Autor ³ Paulo Emidio de Barros³ Data ³16/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os Roteiros x Especificacoes					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuEspRot(aDados)

RecLock("QQK",.T.)     
QQK->QQK_FILIAL := xFilial("SG2")
QQK->QQK_CODIGO := aDados[01]
QQK->QQK_PRODUT := aDados[02]
QQK->QQK_OPERAC := aDados[03]
QQK->QQK_RECURS := aDados[04]
QQK->QQK_FERRAM := aDados[05]
QQK->QQK_LINHAP := aDados[06]
QQK->QQK_TPLINH := aDados[07]
QQK->QQK_DESCRI := aDados[08]
QQK->QQK_MAOOBR := aDados[09]
QQK->QQK_SETUP  := aDados[10]
QQK->QQK_FORMST := aDados[11]
QQK->QQK_LOTEPA := aDados[12]
QQK->QQK_TEMPAD := aDados[13]
QQK->QQK_TPOPER := aDados[14]
QQK->QQK_TPSOBR := aDados[15]
QQK->QQK_TEMPSO := aDados[16]
QQK->QQK_TPDESD := aDados[17]
QQK->QQK_TEMPDE := aDados[18]
QQK->QQK_DESPRO := aDados[19]
QQK->QQK_CTRAB  := aDados[20]
QQK->QQK_OPE_OB := aDados[21]
QQK->QQK_SEQ_OB := aDados[22]
QQK->QQK_LAU_OB := aDados[23]
QQK->QQK_REVIPR := aDados[24]
QQK->QQK_CHAVE  := aDados[25]
QQK->QQK_ROTALT := aDados[26]
QQK->QQK_OPERGR := aDados[27]
QQK->QQK_GRSETU := aDados[28]
QQK->QQK_GRUPRE := aDados[29]
QQK->QQK_NIVMON := aDados[30]
QQK->QQK_CHAVMO := aDados[31]
QQK->QQK_TMAXPR := aDados[32]
QQK->QQK_TPINTE := aDados[33]
QQK->QQK_MAXINC := aDados[34]
QQK->QQK_FOLMIN := aDados[35]
QQK->QQK_HOROTI := aDados[36]
MsUnLock()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuGrpPro ³ Autor ³ Paulo Emidio de Barros³ Data ³16/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza as especificacoes definidas por Grupos de Produtos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuGrpPro(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local cGrupo 	:= " "
Local cMens		:= ""
Local nHd1

Private __cInterNet

If lQIPMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf
	
	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)
	
	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()
	
	// Seta job para nao consumir licencas
	RpcSetType(3)
	
	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIP")
	
	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB AtuGrpPro         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"(AtuGrpPro"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

QQK->(dbSetorder(1))
QQK->(dbSeek(xFilial("QQK")))
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QQK->(LastRec()))
Else	
	UpdSet01(QQK->(LastRec()))
EndIf
While QQK->(!Eof()) .And. QQK->QQK_FILIAL == xFilial("QQK") 

	//Verifica se o Produto esta definido em um Grupo 
	If QQK->QQK_OPERGR == "S"  
			                                          
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza as associacoes referentes a Operacao 				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QPA->(dbSetOrder(2)) //Produto
		QPA->(dbSeek(xFilial("QPA")+QQK->QQK_PRODUT))
		If QPA->(!Eof())
			RecLock("QQK",.F.)		
			QQK->QQK_GRUPO  := QPA->QPA_GRUPO
			QQK->QQK_REVIGR := QQK->QQK_REVIPR
			MsUnLock()
        
			//Atualiza as Amarracoes da Operacao associada ao Produto no Grupo 
	    	AtuOpeEns(QQK->QQK_PRODUT,QQK->QQK_REVIPR,QQK->QQK_CODIGO,QQK->QQK_OPERAC,QPA->QPA_GRUPO,QQK->QQK_REVIPR,1)

       EndIf                            
    	
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Produto esta definido em algum Grupo, se sim o ³
		//³ mesmo sera excluido, pois a amarracao na versao 8.11 sera rea³
		//³ lizada no registro do proprio produto.					     ³
		//³ Os registros no QP6 nao serao atualizados, pois para o funcio³
		//³ namento do Grupo de Produtos, ha necessidade de que a revisao³
		//³ do produto seja identica a que esta definida no Grupo de Pro-³
		//³ dutos.                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		//Nao considera as codificacoes com tamanho superior ao do Grupo de Produtos
		If Len(AllTrim(QQK->QQK_PRODUT)) <= TamSX3("QQC_GRUPO")[1]
		
			//Formata o Produto com o tamanho do Grupo
			cGrupo := PadR(AllTrim(QQK->QQK_PRODUT),TamSX3("QQC_GRUPO")[1])
	
			//Verifica a existencia do Grupo de Produtos
			QP3->(dbsetorder(1))
			QP3->(dbSeek(xFilial("QP3")+cGrupo))
			If QP3->(!Eof())
			    
				//Verifica se existe a definicao do Grupo x Produto
				QPA->(dbSetOrder(1)) //Grupo
				QPA->(dbSeek(xFilial("QPA")+QQK->QQK_PRODUT))
				If QPA->(!Eof())
				    
					//Exclui as Amarracoes da Operacao associada ao Grupo 
			    	AtuOpeEns(QQK->QQK_PRODUT,QQK->QQK_REVIPR,QQK->QQK_CODIGO,QQK->QQK_OPERAC,QPA->QPA_GRUPO,QQK->QQK_REVIPR,2)
		        
					//Exclui a operacao corrente
					RecLock("QQK",.F.)		
					dbDelete()
					MsUnLock()
				EndIf
				
			EndIf

        EndIf                            
	    
	EndIf
	QQK->(dbSkip())
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0005) //"Atualizando os Produtos relacionados por Grupo..."
	Else		
		UpdInc01(STR0005,.T.) //"Atualizando os Produtos relacionados por Grupo..."
	EndIf
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalizando JOB AtuGrpPro           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0012)+"(AtuGrpPro"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

If lQIPMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif

Return NIL
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuOpeEns ³ Autor ³ Paulo Emidio de Barros³ Data ³16/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os ensaios associados a Operacao definida na Espe-³±±
±±³			 ³ cificacao para os Produtos que possuem especificao por Gru-³±±
±±³			 ³ po.													  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuOpeEns(cProduto,cRevisao,cRoteiro,cOperacao,cGrupo,cRevGru,nOpcao)

Local aAlias   := {"QP7","QP8"} 
Local nAlias   := 0

For nAlias := 1 to Len(aAlias)
    
    //Atualiza os Ensaios Mensuraveis e Textos associados a Operacao
	(aAlias[nAlias])->(dbSetOrder(1))
	(aAlias[nAlias])->(dbSeek(xFilial(aAlias[nAlias])+cProduto+cRevisao+cRoteiro+cOperacao))
	While (aAlias[nAlias])->(!Eof()) .And.;
		(aAlias[nAlias])->(&(aAlias[nAlias]+"_FILIAL"))==xFilial(aAlias[nAlias]) .And.;
		(aAlias[nAlias])->(&(aAlias[nAlias]+"_PRODUT")+&(aAlias[nAlias]+"_REVI")+&(aAlias[nAlias]+"_CODREC")+&(aAlias[nAlias]+"_OPERAC"))==;	  		
  		(cProduto+cRevisao+cRoteiro+cOperacao)
  		
		//Atualiza as Nao-Conformidades associadas ao Ensaio
		QP9->(dbSetOrder(3))	
		QP9->(dbSeek(xFilial("QP9")+cProduto+cRevisao+cRoteiro+cOperacao+(aAlias[nAlias])->&(aAlias[nAlias]+"_ENSAIO")))
		While QP9->(!Eof()) .And. QP9->QP9_FILIAL==xFilial("QP9") .And.;
			QP9->(QP9_PRODUT+QP9_REVI+QP9_ROTEIR+QP9_OPERAC+QP9_ENSAIO)==;
			(cProduto+cRevisao+cRoteiro+cOperacao+(aAlias[nAlias])->&(aAlias[nAlias]+"_ENSAIO"))
		    RecLock("QP9",.F.)
		    If nOpcao == 1
				QP9->QP9_GRUPO  := cGrupo
				QP9->QP9_REVIGR := cRevGru
			Else	
				dbDelete()
			EndIf	
		    MsUnLock()
			QP9->(dbSkip())		
		EndDo
	
		//Atualiza os Instrumentos associados ao Ensaio
		QQ1->(dbSetOrder(3))	
		QQ1->(dbSeek(xFilial("QQ1")+cProduto+cRevisao+cRoteiro+cOperacao+(aAlias[nAlias])->&(aAlias[nAlias]+"_ENSAIO")))
		While QQ1->(!Eof()) .And. QQ1->QQ1_FILIAL==xFilial("QQ1") .And.;
			QQ1->(QQ1_PRODUT+QQ1_REVI+QQ1_ROTEIR+QQ1_OPERAC+QQ1_ENSAIO)==;
			(cProduto+cRevisao+cRoteiro+cOperacao+(aAlias[nAlias])->&(aAlias[nAlias]+"_ENSAIO"))
		    RecLock("QQ1",.F.)
		    If nOpcao == 1
				QQ1->QQ1_GRUPO  := cGrupo
				QQ1->QQ1_REVGRP := cRevGru
			Else	      
				dbDelete()
			EndIf	
		    MsUnLock()
			QQ1->(dbSkip())		
		EndDo
	                                
        //Atualiza os Planos de Amostragens associados aos ensaios                        
		QQH->(dbSetOrder(1))	
		QQH->(dbSeek(xFilial("QQH")+cProduto+cRevisao+cRoteiro+cOperacao+(aAlias[nAlias])->&(aAlias[nAlias]+"_ENSAIO")))
		While QQH->(!Eof()) .And. QQH->QQH_FILIAL==xFilial("QQH") .And.;
			QQH->(QQH_PRODUT+QQH_REVI+QQH_CODREC+QQH_OPERAC+QQH_ENSAIO)==;
			(cProduto+cRevisao+cRoteiro+cOperacao+(aAlias[nAlias])->&(aAlias[nAlias]+"_ENSAIO"))
		    RecLock("QQH",.F.)
		    If nOpcao == 1
				QQH->QQH_GRUPO  := cGrupo
				QQH->QQH_REVIGR := cRevGru
			Else          
				dbDelete()
			EndIf	
			MsUnLock()
			QQH->(dbSkip())		
		EndDo
                               
   		//Atualiza os Ensaios Mensuraveis e/ou Textos
        RecLock(aAlias[nAlias],.F.)
        If nOpcao == 1
	        (aAlias[nAlias])->(&(aAlias[nAlias]+"_GRUPO"))  := cGrupo
    	    (aAlias[nAlias])->(&(aAlias[nAlias]+"_REVIGR")) := cRevGru
    	Else 
    		dbDelete()
    	EndIf    
		MsUnLock()
	    (aAlias[nAlias])->(dbSkip())
	    
	EndDo

Next nAlias
	
//Atualiza a Rastreabilidade definida para a Operacao
QQ2->(dbSetOrder(1))
QQ2->(dbSeek(xFilial("QQ2")+cProduto+cRevisao+cRoteiro+cOperacao))
While QQ2->(!Eof()) .And. QQ2->QQ2_FILIAL==xFilial("QQ2") .And.;
	QQ2->(QQ2_CODIGO+QQ2_REVI+QQ2_ROTEIR+QQ2_OPERAC)==;
	(cProduto+cRevisao+cRoteiro+cOperacao)
	RecLock("QQ2",.F.)		
	If nOpcao == 1
		QQ2->QQ2_GRUPO  := cGrupo
		QQ2->QQ2_REVIGR := cRevGru
	Else      
		dbDelete()
	EndIf	
	MsUnLock()
    QQ2->(dbSkip())
EndDo

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuQQ4	³ Autor ³ Cleber Souza			³ Data ³16/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os relacionamentos Produto x Cliente              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuQQ4(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local cAliasQQ7	:= "QQ7"
Local cMens		:= ""
Local cQuery    := ""
Local nHd1

Private __cInterNet

If lQIPMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf
	
	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)
	
	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()
	
	// Seta job para nao consumir licencas
	RpcSetType(3)
	
	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIP")
	
	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB AtuQQ4            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"(AtuQQ4"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

QQ7->(dbSetorder(1))
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QQ7->(LastRec()))
Else	
	UpdSet01(QQ7->(LastRec())) 
EndIf

If lQuery	
	QQ7->(dbSetOrder(1))
	cAliasQQ7 := GetNextAlias()
	cQuery := "SELECT QQ7_FILIAL,QQ7_PRODUT,QQ7_CLIENT,QQ7_LOJA,QQ7_CHAVE,QQ7_MBROWS, "
	cQuery +=        "QQ7_LABOR,QQ7_ENSAIO,QQ7_CODREC,QQ7_OPERAC,R_E_C_N_O_ "
	cQuery +=   "FROM "+RetSqlName("QQ7") + " QQ7 "
	cQuery +=  "WHERE QQ7_FILIAL = '" + xFilial("QQ7") + "' " 
	cQuery +=        "AND QQ7.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY "+SqlOrder(QQ7->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQQ7,.T.,.T.)
	aEval(QQ7->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQQ7,x[1],x[2],x[3],x[4]),Nil)})
Else
	dbSeek(xFilial("QQ7"))
Endif

While (cAliasQQ7)->(!Eof())

	If !Empty((cAliasQQ7)->QQ7_MBROWS)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza cabecalho do relacionamento Produto x Cliente		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("QQ4")
		dbSetOrder(1)  
		If !dbSeek(xFilial("QQ4")+(cAliasQQ7)->(QQ7_PRODUT+QQ7_CLIENT+QQ7_LOJA))
			RecLock("QQ4",.T.)		
			QQ4->QQ4_FILIAL	:= (cAliasQQ7)->QQ7_FILIAL
			QQ4->QQ4_PRODUT	:= (cAliasQQ7)->QQ7_PRODUT
			QQ4->QQ4_CLIENT	:= (cAliasQQ7)->QQ7_CLIENT
			QQ4->QQ4_LOJA	:= (cAliasQQ7)->QQ7_LOJA
			QQ4->QQ4_CHAVE	:= (cAliasQQ7)->QQ7_CHAVE
			MsUnLock()
        EndIf                            

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza campo de Browse									 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lQuery
			cQuery := "UPDATE"
			cQuery += " "+RetSqlName("QQ7")+""
			cQuery += " SET QQ7_MBROWS = ' ',"
			cQuery += " QQ7_CHAVE = '"+Space(8)+"'"

			cQuery += " WHERE R_E_C_N_O_ = "+Str((cAliasQQ7)->R_E_C_N_O_)
			cQuery += " AND D_E_L_E_T_ <> '*'"
			
			TcSqlExec( cQuery ) 
			TcRefresh( RetSqlName("QQ7") )
		Else
			dbSelectArea("QQ7") 
			RecLock("QQ7",.F.)		
			QQ7->QQ7_MBROWS := Space(01) 
			QQ7->QQ7_CHAVE  := Space(08)
			MsUnLock()
	    Endif
	EndIf

	(cAliasQQ7)->(dbSkip())
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0007) //"Atualizando Relacionamento Produto x Cliente" 
	Else		
		UpdInc01(STR0007,.T.) //"Atualizando Relacionamento Produto x Cliente" 
	EndIf
EndDo

If lQuery
	(cAliasQQ7)->(dbCloseArea())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalizando JOB AtuQQ4              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0012)+"(AtuQQ4"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

If lQIPMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()	
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuStaGrp ³ Autor ³ Cleber Souza          ³ Data ³16/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza status da especificação por grupo de produtos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuStaGrp(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local nHd1, cMens

Private __cInterNet

If lQIPMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf
	
	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)
	
	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()
	
	// Seta job para nao consumir licencas
	RpcSetType(3)
	
	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIP")
	
	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB AtuStaGrp         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"(AtuStaGrp"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

QQC->(dbSetorder(1))
QQC->(dbSeek(xFilial("QQC")))
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(QQC->(LastRec()))
Else	
	UpdSet01(QQC->(LastRec()))
EndIf
While QQC->(!Eof()) .And. QQC->QQC_FILIAL==xFilial("QQC") 

	If Empty(QQC->QQC_SITREV)
    	dbSelectArea("QQC")
		RecLock("QQC",.F.) 
		QQC->QQC_SITREV := "0" 
    	MsUnlock()
    EndIf

	QQC->(dbSkip())
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0008) //"Atualizando Plano dos Ensaios Textos"
	Else		
	   	UpdInc01(STR0008,.T.) //"Atualizando Plano dos Ensaios Textos"
    EndIf
EndDo
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalizando JOB AtuStaGrp           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0012)+"(AtuStaGrp"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")
	
If lQIPMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AtuPlaAmo ³ Autor ³ Paulo Emidio de Barros³ Data ³14/06/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza a Estrutura do Plano de Amostragem no QQH		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuPlaAmo(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local nRecEns	:= 0
Local cAliasQP7	:= "QP7"
Local cAliasQP8	:= "QP8"
Local nHd1, cMens
Local cWhere    := ""
Local cQuery    := ""

Local lQIPPQP8	:= .F.
Local lQIPPQP7	:= .F.

Private __cInterNet

If lQIPMult
	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf
	
	// Criacao do arquivo de controle de jobs
	nHd1 := MSFCreate(cJobFile)
	
	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobAux,"1")
	GlbUnLock()
	
	// Seta job para nao consumir licencas
	RpcSetType(3)
	
	// Seta job para empresa filial desejada
	RpcSetEnv(cEmp,cFil,,,"QIP")
	
	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobAux,"2")
	GlbUnLock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB AtuPlaAmo         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"(AtuPlaAmo"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

lQIPPQP7 := ExistBlock("QIPPQP7")
lQIPPQP8 := ExistBlock("QIPPQP8")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QP7 - Ensaios Mensuraveis              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QP7->(dbSetorder(1))
nRecEns := QP7->(LastRec()) 
nRecEns += QP8->(LastRec()) 

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(nRecEns)
Else	
	UpdSet01(nRecEns)
EndIf

If lQuery	
	QP7->(dbSetOrder(1))
	cAliasQP7 := GetNextAlias()
	cQuery := "SELECT QP7_FILIAL,QP7_PRODUT,QP7_REVI,QP7_CODREC,QP7_OPERAC,QP7_ENSAIO, "
	cQuery +=        "QP7_PLAMO,QP7_GRUPO,QP7_REVIGR,QP7_DESPLA "
	cQuery +=   "FROM "+RetSqlName("QP7") + " QP7 "
	cQuery +=  "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' " 
	cQuery +=        "AND QP7.D_E_L_E_T_ = ' ' "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QIPPQP7 - Ponto de Entrada para filtro no QP7 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQIPPQP7
		cWhere  := ExecBlock("QIPPQP7",.F.,.F.)
		If ValType(cWhere) == "C" .And. Len(cWhere)>1
			cQuery += ' AND '+cWhere + ' '
		EndIf
	EndIf	
	cQuery += "ORDER BY "+SqlOrder(QP7->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP7,.T.,.T.)
	aEval(QP7->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP7,x[1],x[2],x[3],x[4]),Nil)})
Else
	(cAliasQP7)->(dbSeek(xFilial("QP7")))
Endif

While (cAliasQP7)->(!Eof()) .And. (cAliasQP7)->QP7_FILIAL == xFilial("QP7")

	If !Empty((cAliasQP7)->QP7_PLAMO) 
		QQH->(dbSetOrder(1))               
		If QQH->(dbSeek(xFilial("QQH")+(cAliasQP7)->(QP7_PRODUT+QP7_REVI+QP7_CODREC+QP7_OPERAC+QP7_ENSAIO)))
		    If Empty(QQH->QQH_PLANO) //Grava o Plano de Amostragem
				RecLock("QQH",.F.)	    
		    	QQH->QQH_PLANO := QA_Plano((cAliasQP7)->QP7_PLAMO) 
		    	MsUnLock()
			EndIf                                    
				    
		    If (cAliasQP7)->QP7_PLAMO == "I"
		    	RecLock("QQH",.F.) 
		    	QQH->QQH_NIVAMO	:= Substr((cAliasQP7)->QP7_DESPLA,9,2) // Considerar o da QP7 e nao o gravado na QQH
				QQH->QQH_AMOST	:= "PI"
				QQH->QQH_NQA	:= "ESP"+Substr((cAliasQP7)->QP7_DESPLA,9,2)
		        MsUnLock()
		    EndIf                                  
			
			If Empty(QQH->QQH_NIVAMO) .Or. Empty(QQH->QQH_AMOST)
				If (cAliasQP7)->QP7_PLAMO == "Z" //Plano Zero Defeito			
					RecLock("QQH",.F.)	    
					QQH->QQH_NIVAMO	:= "01"
					QQH->QQH_AMOST	:= "QS"
					MsUnLock()	
				EndIf    
		    EndIf

/*          TRATAMENTO PADRAO 
            =================
			If Empty(QQH->QQH_NIVAMO) .Or. Empty(QQH->QQH_AMOST)
				If (cAliasQP7)->QP7_PLAMO == "I" //Plano Interno
					RecLock("QQH",.F.)	    
					QQH->QQH_NIVAMO	:= "01"
					QQH->QQH_AMOST	:= "PI"
					MsUnLock()	
				ElseIf (cAliasQP7)->QP7_PLAMO == "Z" //Plano Zero Defeito			
					RecLock("QQH",.F.)	    
					QQH->QQH_NIVAMO	:= "01"
					QQH->QQH_AMOST	:= "QS"
					MsUnLock()	
				EndIf    
		    EndIf
*/
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Compatibiliza a gravacao do Plano Texto na tabela QQH	     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cAliasQP7)->QP7_PLAMO == "T" //Plano Texto
		    	RecLock("QQH",.T.)  
			    QQH->QQH_FILIAL := xFilial("QQH")
			    QQH->QQH_PRODUT := (cAliasQP7)->QP7_PRODUT
			    QQH->QQH_REVI   := (cAliasQP7)->QP7_REVI
		    	QQH->QQH_CODREC := (cAliasQP7)->QP7_CODREC
			    QQH->QQH_OPERAC := (cAliasQP7)->QP7_OPERAC
			    QQH->QQH_ENSAIO := (cAliasQP7)->QP7_ENSAIO
			    QQH->QQH_PLANO  := QA_Plano((cAliasQP7)->QP7_PLAMO) 
		    	QQH->QQH_AMOST  := "TX"
			    QQH->QQH_NIVAMO := "01"
			    QQH->QQH_NQA    := "0.010" //Sugere o NQA, pois nao existia a definicao nas versoes anteriores 
			    QQH->QQH_GRUPO  := (cAliasQP7)->QP7_GRUPO
		    	QQH->QQH_REVIGR := (cAliasQP7)->QP7_REVIGR
			    QQH->QQH_DESCRI := (cAliasQP7)->QP7_DESPLA
			    MsUnLock()
            EndIf
		EndIf
	EndIf
	(cAliasQP7)->(dbSkip())

	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0009) //"Atualizando Plano dos Ensaios Mensuraveis"
	Else		
	   	UpdInc01(STR0009,.T.) //"Atualizando Plano dos Ensaios Mensuraveis"
	EndIf
EndDo

If lQuery
	(cAliasQP7)->(dbCloseArea())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QP8 - Ensaios Textos                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QP8->(dbSetorder(1))

If lQuery	
	QP8->(dbSetOrder(1))
	cAliasQP8 := GetNextAlias()
	cQuery := "SELECT QP8_FILIAL,QP8_PRODUT,QP8_REVI,QP8_CODREC,QP8_OPERAC,QP8_ENSAIO, "
	cQuery +=        "QP8_PLAMO,QP8_GRUPO,QP8_REVIGR,QP8_DESPLA "
	cQuery +=   "FROM "+RetSqlName("QP8") + " QP8 "
	cQuery +=  "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' " 
	cQuery +=        "AND QP8.D_E_L_E_T_ = ' ' "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QIPPQP8 - Ponto de Entrada para filtro no QP8 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQIPPQP8
		cWhere  := ExecBlock("QIPPQP8",.F.,.F.)
		If ValType(cWhere) == "C" .And. Len(cWhere)>1
			cQuery += ' AND '+cWhere + ' '
		EndIf
	EndIf	
	cQuery += "ORDER BY "+SqlOrder(QP8->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP8,.T.,.T.)
	aEval(QP8->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP8,x[1],x[2],x[3],x[4]),Nil)})
Else
	(cAliasQP8)->(dbSeek(xFilial("QP8")))
Endif

While (cAliasQP8)->(!Eof()) .And. (cAliasQP8)->QP8_FILIAL == xFilial("QP8")

	If !Empty((cAliasQP8)->QP8_PLAMO) 
	
		If (cAliasQP8)->QP8_PLAMO == "I" .OR. (cAliasQP8)->QP8_PLAMO == "3"

			QQH->(dbSetOrder(1))
			If QQH->(dbSeek(xFilial("QQH")+(cAliasQP8)->(QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC+QP8_ENSAIO)))
    			While QQH->(QQH_PRODUT+QQH_REVI+QQH_CODREC+QQH_OPERAC+QQH_ENSAIO) == (cAliasQP8)->(QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC+QP8_ENSAIO)
					QQH->(RecLock("QQH",.F.))
					QQH->(dbDelete())
				    QQH->(MsUnLock())
				    QQH->(dbSkip())
				EndDo	

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Compatibiliza a gravacao do Plano Texto na tabela QQH	     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    	QQH->(RecLock("QQH",.T.))
			    QQH->QQH_FILIAL := xFilial("QQH")
			    QQH->QQH_PRODUT := (cAliasQP8)->QP8_PRODUT
			    QQH->QQH_REVI   := (cAliasQP8)->QP8_REVI
		    	QQH->QQH_CODREC := (cAliasQP8)->QP8_CODREC
			    QQH->QQH_OPERAC := (cAliasQP8)->QP8_OPERAC
			    QQH->QQH_ENSAIO := (cAliasQP8)->QP8_ENSAIO
			    QQH->QQH_PLANO  := QA_Plano((cAliasQP8)->QP8_PLAMO) 
				QQH->QQH_NIVAMO := Substr((cAliasQP8)->QP8_DESPLA,9,2)
				QQH->QQH_AMOST	:= "PI"
				QQH->QQH_NQA	:= "ESP"+Substr((cAliasQP8)->QP8_DESPLA,9,2)
			    QQH->(MsUnLock())
			EndIf

		Else	
	
			QQH->(dbSetOrder(1))
			If QQH->(dbSeek(xFilial("QQH")+(cAliasQP8)->(QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC+QP8_ENSAIO)))
			    If Empty(QQH->QQH_PLANO) //Grava o Plano de Amostragem
					RecLock("QQH",.F.)	    
			    	QQH->QQH_PLANO := QA_Plano((cAliasQP8)->QP8_PLAMO) 
			    	MsUnLock()
				EndIf                                    
				    
				If Empty(QQH->QQH_NIVAMO) .Or. Empty(QQH->QQH_AMOST)
					If (cAliasQP8)->QP8_PLAMO == "Z" //Plano Zero Defeito			
						RecLock("QQH",.F.)	    
						QQH->QQH_NIVAMO	:= "01"
						QQH->QQH_AMOST	:= "QS"
						MsUnLock()	
					EndIf    
			    EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Compatibiliza a gravacao do Plano Texto na tabela QQH	     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (cAliasQP8)->QP8_PLAMO == "T" //Plano Texto
			    	RecLock("QQH",.T.)  
				    QQH->QQH_FILIAL := xFilial("QQH")
				    QQH->QQH_PRODUT := (cAliasQP8)->QP8_PRODUT
				    QQH->QQH_REVI   := (cAliasQP8)->QP8_REVI
			    	QQH->QQH_CODREC := (cAliasQP8)->QP8_CODREC
				    QQH->QQH_OPERAC := (cAliasQP8)->QP8_OPERAC
				    QQH->QQH_ENSAIO := (cAliasQP8)->QP8_ENSAIO
				    QQH->QQH_PLANO  := QA_Plano((cAliasQP8)->QP8_PLAMO) 
			    	QQH->QQH_AMOST  := "TX"
				    QQH->QQH_NIVAMO := "01"
				    QQH->QQH_NQA    := "0.010" //Sugere o NQA, pois nao existia a definicao nas versoes anteriores 
				    QQH->QQH_GRUPO  := (cAliasQP8)->QP8_GRUPO
			    	QQH->QQH_REVIGR := (cAliasQP8)->QP8_REVIGR
				    QQH->QQH_DESCRI := (cAliasQP8)->QP8_DESPLA
				    MsUnLock()
	            EndIf
			Endif

		EndIf                
		
	EndIf
	(cAliasQP8)->(dbSkip())

	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0010) //"Atualizando Plano dos Ensaios Textos"
	Else		
	   	UpdInc01(STR0010,.T.) //"Atualizando Plano dos Ensaios Textos"
	EndIf
EndDo

If lQuery
	(cAliasQP8)->(dbCloseArea())
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalizando JOB AtuPlaAmo           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0012)+"(AtuPlaAmo"+cEmp+cFil+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")
	
If lQIPMult
	PutGlbValue(cJobAux,"3")
	GlbUnLock()

	RpcClearEnv()
	
	// Fecha arquivo de controle de semaforo
	FClose(nHd1)
Endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CtrlMThrd ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 28.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Controla a execucao de Multiplas Threads                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³QIPUPDAT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtrlMThrd(lQuery,aThreads,lMigrador,cEmp,cFil,lQIPMult,lCtrlNrSer)

Local cStartPath	:= GetSrvProfString("Startpath","")
Local nX			:= 0
Local nHdl			:= 0
Local nRetry_0		:= 0
Local nRetry_1		:= 0
Local nRetry_2		:= 0
Local nRetry_3		:= 0

Local cMens			:= ""
Local cJobFile		:= ""
Local cJobAux 		:= ""
Local cThread		:= ""
Local nRecIni		:= 0
Local nRecFim		:= 0

Private __cInterNet

For nX := 1 To Len( aThreads )

	// Informacoes do semaforo
	cJobFile:= aThreads[nX][1]
	cJobAux := aThreads[nX][2]
	cThread := aThreads[nX][3]
	nRecIni := aThreads[nX][4]
	nRecFim := aThreads[nX][5]
	
	nHdl    := 0  // Endereco do arquivo de semaforo
	nRetry_0:= 0  // Numero de tentativas de execucao
	nRetry_1:= 0  // Numero de tentativas de execucao
	nRetry_2:= 0  // Numero de tentativas de execucao
	nRetry_3:= 0  // Numero de tentativas de execucao
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analise das Threads em Execucao                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While .T.
		Do Case
			// TRATAMENTO PARA ERRO DE SUBIDA DE THREAD
			Case GetGlbValue(cJobAux) == "0"
				If nRetry_0 > 50
					// Nao foi possivel incializar a thread
					cMens := (OemToAnsi(STR0013)+cJobAux)	
					ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

					Final(OemToAnsi(STR0013)+cJobAux)	//"Nao foi possivel incializar a thread"
				Else
	            	nRetry_0++
				EndIf
	
			// TRATAMENTO PARA ERRO DE CONEXAO
			Case GetGlbValue(cJobAux) == "1"
				If FCreate(cJobFile) # -1
					If nRetry_1 > 5
						// Erro de conexao na thread ## Numero de tentativas excedidas
						cMens := (OemToAnsi(STR0014)+cJobAux)
						ProcLogAtu("MENSAGEM",cMens,OemToAnsi(STR0015),"QIPUPDAT")

						Final(OemToAnsi(STR0014)+cJobAux)	//"Erro de conexao na thread "
					Else
		    			// Inicializa variavel global de controle de Job
						PutGlbValue(cJobAux,"0")
						GlbUnLock()
	                            
						// Erro de conexao na thread ## Reiniciando a thread:
						cMens := (OemToAnsi(STR0014)+cJobAux)
						ProcLogAtu("MENSAGEM",cMens,OemToAnsi(STR0016)+cJobAux,"QIPUPDAT")

						// Nome do arquivo para nova thread
						cJobFile := cStartPath+Substr(CriaTrab(Nil,.F.),1,8)+".TXT"	
							         	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Dispara a thread novmente                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						StartJob(cThread,GetEnvServer(),.F.,lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)
					EndIf
					nRetry_1++ 
				EndIf
	
			// TRATAMENTO PARA ERRO DE APLICACAO
			Case GetGlbValue(cJobAux) == "2"
				If FCreate(cJobFile) # -1
					If nRetry_2 > 5
						// Erro de conexao na thread ## Erro de aplicacao na thread
						cMens := (OemToAnsi(STR0014)+cJobAux)
						ProcLogAtu("MENSAGEM",cMens,OemToAnsi(STR0017)+cJobAux,"QIPUPDAT")

						Final(OemToAnsi(STR0017)+cJobAux)	//"Erro de aplicacao na thread "
					Endif
					nRetry_2++
				EndIf
	
			// THREAD PROCESSADA CORRETAMENTE
			Case GetGlbValue(cJobAux) == "3"
				If File(cJobFile) .And. ((nHdl:=FOpen(cJobFile,FO_READWRITE)) > 0)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Finalizando JOB                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cMens := OemToAnsi(STR0012)+cJobAux
					ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")
					ConOut( cMens )
					Exit
				Else
					If nRetry_3 > 5
						Final(OemToAnsi(STR0018)+cJobFile) 	//"Erro de abertura no arquivo "
					Endif
				EndIf
				nRetry_3++ 
		EndCase
		Sleep(500)
	Enddo
	
	// Fecha o arquivo da thread
	FClose(nHdl)

	// Apaga arquivo da thread
	If File(cJobFile)
		FErase(cJobFile)
	EndIf
Next 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ThreadSC2	³ Autor ³ Sergio S. Fuzinaka	³ Data ³ 08.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Melhoria de performance no processamento da tabela SC2      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ThreadSC2(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local nQPR_OP		:= 0
Local nQPK_LOTE		:= 0
Local nQPK_NUMSER	:= 0
Local cAliasSC2		:= "SC2"
Local cSeek 		:= ""
Local cModoSC2		:= ""
Local cModoSG2		:= ""
Local cQuery        := ""
Local nHd1, cMens

Local lQIPMSC2      := .F.
Local lQIPMQPR      := .F.

Private __cInterNet

// Apaga arquivo ja existente
If File(cJobFile)
	fErase(cJobFile)
EndIf

// Criacao do arquivo de controle de jobs
nHd1 := MSFCreate(cJobFile)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue(cJobAux,"1")
GlbUnLock()

// Seta job para nao consumir licencas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv(cEmp,cFil,,,"QIP")

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue(cJobAux,"2")
GlbUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB ThreadSC2         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"("+cJobAux+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

lQIPMSC2	:= ExistBlock("QIPMSC2")
lQIPMQPR	:= ExistBlock("QIPMQPR")
nQPR_OP		:= TamSX3("QPR_OP")[1]
nQPK_LOTE	:= TamSX3("QPK_LOTE")[1]
nQPK_NUMSER	:= TamSX3("QPK_NUMSER")[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza modo de compartilhamento QPK e QQK.    		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2")
dbSeek("SC2")  
cModoSC2 := SX2->X2_MODO

dbSeek("SG2")  
cModoSG2 := SX2->X2_MODO

dbSeek("QPK")
If SX2->X2_MODO <> cModoSC2
	RecLock("SX2",.F.)
	SX2->X2_MODO := cModoSC2
	MsUnlock()
EndIF	  

dbSeek("QQK")
If SX2->X2_MODO <> cModoSG2
	RecLock("SX2",.F.)
	SX2->X2_MODO := cModoSG2
	MsUnlock()
EndIF	  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SC2 - Inicio do Processamento    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
dbSetOrder(1)
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(SC2->(LastRec()))                      
EndIf	

SC2->(dbSetOrder(1))
cAliasSC2	:= GetNextAlias()
cQuery := "SELECT C2_FILIAL,R_E_C_N_O_,C2_REVI,C2_ROTEIRO,C2_IDEINV,C2_NUM,C2_ITEM,C2_SEQUEN,C2_PRODUTO, "
cQuery +=        "C2_QUANT,C2_UM,C2_LOCAL,C2_CHAVE,C2_CERQUA,C2_LAUDO,C2_EMISSAO,C2_DATPRI "
cQuery +=   "FROM "+RetSqlName("SC2") + " SC2 "
cQuery +=  "WHERE C2_FILIAL = '" + xFilial("SC2") + "' " 
cQuery +=        "AND SC2.R_E_C_N_O_ >= " + STR(nRecIni) + " "
cQuery +=        "AND SC2.R_E_C_N_O_ <= " + STR(nRecFim) + " "
cQuery +=        "AND SC2.D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QIPMSC2 - Ponto de Entrada para filtro no SC2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQIPMSC2
	cWhere  := ExecBlock("QIPMSC2",.F.,.F.)
	If ValType(cWhere) == "C" .And. Len(cWhere)>1
		cQuery += ' AND '+cWhere + ' '
	EndIf
EndIf	

cQuery += "ORDER BY "+SqlOrder(SC2->(IndexKey()))
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC2,.T.,.T.)
aEval(SC2->(dbStruct()), {|x| If(x[2] <> "C" .And. FieldPos(x[1]) > 0, TcSetField(cAliasSC2,x[1],x[2],x[3],x[4]),Nil)})

While (cAliasSC2)->(!Eof())

	// Verifica se a Ordem de Producao possui Controle de Inspecao no SIGAQIP
	If !Empty((cAliasSC2)->C2_REVI) .And. !Empty((cAliasSC2)->C2_ROTEIRO) .And. !EMpty((cAliasSC2)->C2_IDEINV)

   		dbSelectArea("QPR")
   		dbSetOrder(1)
   		If !dbSeek(xFilial("")+PadR((cAliasSC2)->(C2_NUM+C2_ITEM+C2_SEQUEN),nQPR_OP))    
   
			//Chave para a pesquisa no QPK 
			cSeek := PadR((cAliasSC2)->(C2_NUM+C2_ITEM+C2_SEQUEN),nQPR_OP)+Space(nQPK_LOTE)+;
				Space(nQPK_NUMSER)+(cAliasSC2)->(C2_PRODUTO+C2_REVI)
			
			dbSelectArea("QPK")
			dbSetOrder(1)
			If !dbSeek(xFilial("SC2")+cSeek)
				RecLock("QPK",.T.)
				QPK->QPK_FILIAL  := xFilial("SC2")
				QPK->QPK_OP      := (cAliasSC2)->(C2_NUM+C2_ITEM+C2_SEQUEN)
				QPK->QPK_PRODUT  := (cAliasSC2)->C2_PRODUTO
				QPK->QPK_REVI    := (cAliasSC2)->C2_REVI
				QPK->QPK_TAMLOT  := (cAliasSC2)->C2_QUANT
				QPK->QPK_UM      := (cAliasSC2)->C2_UM
				QPK->QPK_LOCAL   := (cAliasSC2)->C2_LOCAL
				QPK->QPK_CHAVE   := (cAliasSC2)->C2_CHAVE
				QPK->QPK_CERQUA  := (cAliasSC2)->C2_CERQUA
				QPK->QPK_LAUDO   := (cAliasSC2)->C2_LAUDO
				QPK->QPK_EMISSAO := (cAliasSC2)->C2_EMISSAO
				QPK->QPK_DTPROD  := (cAliasSC2)->C2_DATPRI
				MsUnlock()
			EndIf 
				
	    EndIF
	    
	EndIf     
	(cAliasSC2)->(dbSkip())

	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0006) //"Atualizando Lotes x Ordens de Producoes..."
	Else		
		UpdInc01(STR0006,.T.) //"Atualizando Lotes x Ordens de Producoes..."
	EndIf
EndDo
           
(cAliasSC2)->(dbCloseArea())

PutGlbValue(cJobAux,"3")
GlbUnLock()

RpcClearEnv()
	
// Fecha arquivo de controle de semaforo
FClose(nHd1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ThreadQPR ³ Autor ³ Sergio S. Fuzinaka	³ Data ³ 08.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Melhoria de performance no processamento da tabela QPR      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ThreadQPR(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local cFatApr		:= ""	//Aprovado
Local cFatRep		:= ""	//Reprovado 
Local cFatApC		:= ""	//Condicional
Local cFatLU		:= ""	//Liberacao urgente

Local cQuery		:= ""
Local nQPK_LOTE		:= 0
Local nQPK_NUMSER	:= 0
Local cAliasQPR		:= "QPR"
Local nHd1, cMens, cWhere

Local lQIPMQPR      := .F.

Private __cInterNet

// Apaga arquivo ja existente
If File(cJobFile)
	fErase(cJobFile)
EndIf

// Criacao do arquivo de controle de jobs
nHd1 := MSFCreate(cJobFile)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue(cJobAux,"1")
GlbUnLock()

// Seta job para nao consumir licencas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv(cEmp,cFil,,,"QIP")

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue(cJobAux,"2")
GlbUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB ThreadQPR         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"("+cJobAux+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

cAliasQPR	:= "QPR"
cWhere		:= ""
lQIPMQPR	:= ExistBlock("QIPMQPR")
nQPK_LOTE	:= TamSX3("QPK_LOTE")[1]
nQPK_NUMSER	:= TamSX3("QPK_NUMSER")[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os Fatores Aprovado, Aprovado Condicional e Reprovado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPD")
dbSeek(xFilial("QPD"))
While !QPD->(Eof()) .And. QPD->QPD_FILIAL == xFilial("QPD")
	If QPD->QPD_CATEG == "1"
		cFatApr := Iif(Empty(cFatApr),QPD->QPD_CODFAT,cFatApr)
	ElseIf QPD->QPD_CATEG == "2"
		cFatApC := Iif(Empty(cFatApC),QPD->QPD_CODFAT,cFatApC)
	ElseIf QPD->QPD_CATEG == "3"
		cFatRep := Iif(Empty(cFatRep),QPD->QPD_CODFAT,cFatRep)
	ElseIf QPD->QPD_CATEG == "4"
		cFatLU := Iif(Empty(cFatLU),QPD->QPD_CODFAT,cFatLU)
	EndIf
	QPD->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QPR - Inicio do Processamento    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QPR")
dbSetOrder(1)
If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(LastRec())                      
EndIf	

QPR->(dbSetOrder(1))
cAliasQPR := GetNextAlias()
cQuery := "SELECT QPR_FILIAL,R_E_C_N_O_,QPR_MBROWS,QPR_OP,QPR_LOTE,QPR_PRODUT,QPR_REVI,QPR_OPERAC, "
cQuery +=        "QPR_LABOR,QPR_ENSAIO,QPR_DTMEDI,QPR_HRMEDI,QPR_AMOSTR,QPR_ROTEIR,QPR_CHAVE "
cQuery +=   "FROM "+RetSqlName("QPR") + " QPR "
cQuery +=  "WHERE QPR_FILIAL = '" + xFilial("QPR") + "' " 
cQuery +=        "AND QPR.R_E_C_N_O_ >= " + STR(nRecIni) + " "
cQuery +=        "AND QPR.R_E_C_N_O_ <= " + STR(nRecFim) + " "
cQuery +=        "AND QPR.D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QIPMQPR - Ponto de Entrada para filtro no QPR ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQIPMQPR
	cWhere  := ExecBlock("QIPMQPR",.F.,.F.)
	If ValType(cWhere) == "C" .And. Len(cWhere)>1
		cQuery += ' AND '+cWhere + ' '
	EndIf
EndIf	

cQuery += "ORDER BY "+SqlOrder(QPR->(IndexKey()))
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQPR,.T.,.T.)
aEval(QPR->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQPR,x[1],x[2],x[3],x[4]),Nil)})

While (cAliasQPR)->(!Eof())
	
	If !Empty((cAliasQPR)->QPR_MBROWS)
		
		// Posiciona Ordem de Producao
		dbSelectArea("SC2")
		dbSetOrder(1)
		dbSeek(xFilial("SC2")+AllTrim((cAliasQPR)->QPR_OP))
		cRoteiro := If(!Eof(),C2_ROTEIRO," ")
		
		cSitOp := QUpSitua((cAliasQPR)->QPR_OP,cFatApr,cFatRep,cFatApC,cFatLU)
		                   
		If lCtrlNrSer
			//Chave para pesquisa no QPK
			cSeek := (cAliasQPR)->QPR_OP+Space(nQPK_LOTE)+(cAliasQPR)->QPR_LOTE+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)
		Else
			//Chave para pesquisa no QPK
			cSeek := (cAliasQPR)->QPR_OP+(cAliasQPR)->QPR_LOTE+Space(nQPK_NUMSER)+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)
		Endif
		
		QPK->(dbSetOrder(1))
		If QPK->(dbSeek(xFilial("SC2")+cSeek))
			RecLock("QPK",.F.)
			QPK->QPK_SITOP  := cSitOp
			QPK->QPK_NUMSER := If(lCtrlNrSer,(cAliasQPR)->QPR_LOTE," ")
			QPK->QPK_LOTE   := If(lCtrlNrSer," ",(cAliasQPR)->QPR_LOTE)
			MsUnlock()
		Else
			RecLock("QPK",.T.)
			QPK->QPK_FILIAL  := xFilial("SC2")
			QPK->QPK_OP      := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
			QPK->QPK_PRODUT  := SC2->C2_PRODUTO
			QPK->QPK_REVI    := SC2->C2_REVI
			QPK->QPK_TAMLOT  := SC2->C2_QUANT
			QPK->QPK_UM      := SC2->C2_UM
			QPK->QPK_LOCAL   := SC2->C2_LOCAL
			QPK->QPK_CHAVE   := SC2->C2_CHAVE
			QPK->QPK_CERQUA  := SC2->C2_CERQUA
			QPK->QPK_LAUDO   := SC2->C2_LAUDO
			QPK->QPK_EMISSAO := SC2->C2_EMISSAO
			QPK->QPK_DTPROD  := SC2->C2_DATPRI
			QPK->QPK_SITOP  := cSitOp
			QPK->QPK_NUMSER := If(lCtrlNrSer,(cAliasQPR)->QPR_LOTE," ")
			QPK->QPK_LOTE   := If(lCtrlNrSer," ",(cAliasQPR)->QPR_LOTE)
			MsUnlock()
		EndIf
				
		//Atualizacao do Laudo Geral e dos Laudos dos Laboratorios
		cQuery := "UPDATE"
		cQuery += " "+RetSqlName("QPL")+""
		cQuery += " SET QPL_LOTE = '"+IIf(lCtrlNrSer," ",QPK->QPK_LOTE)+"',"
		cQuery += " QPL_NUMSER = '"+IIf(lCtrlNrSer,QPK->QPK_NUMSER," ")+"',"
		cQuery += " QPL_ROTEIR = CASE WHEN QPL_ROTEIR = '' THEN ('"+cRoteiro+"') ELSE QPL_ROTEIR END"
		cQuery += " WHERE QPL_FILIAL = '"+xFilial("QPL")+"'"
		cQuery += " AND QPL_OP = '"+(cAliasQPR)->QPR_OP+"'"
		cQuery += " AND QPL_LOTE = '"+(cAliasQPR)->QPR_LOTE+"'"
		cQuery += " AND D_E_L_E_T_ <> '*'"

		TcSqlExec( cQuery )
		TcRefresh( RetSqlName("QPL") )
		
		//Atualizacao dos Laudos das Operacoes
		cQuery := "UPDATE"
		cQuery += " "+RetSqlName("QPM")+""
		cQuery += " SET QPM_LOTE = '"+IIf(lCtrlNrSer," ",QPK->QPK_LOTE)+"',"
		cQuery += " QPM_NUMSER = '"+IIf(lCtrlNrSer,QPK->QPK_NUMSER," ")+"',"
		cQuery += " QPM_ROTEIR = CASE WHEN QPM_ROTEIR = '' THEN ('"+cRoteiro+"') ELSE QPM_ROTEIR END"
		cQuery += " WHERE QPM_FILIAL = '"+xFilial("QPM")+"'"
		cQuery += " AND QPM_OP = '"+(cAliasQPR)->QPR_OP+"'"
		cQuery += " AND QPM_LOTE = '"+(cAliasQPR)->QPR_LOTE+"'"
		cQuery += " AND D_E_L_E_T_ <> '*'"
		
		TcSqlExec( cQuery )	
		TcRefresh( RetSqlName("QPM") )

	Else
	
		dbSelectArea("SC2")
		dbSetOrder(1)
		dbSeek(xFilial("SC2")+AllTrim((cAliasQPR)->QPR_OP))
		cRoteiro := If(!Eof(),C2_ROTEIRO," ")
		If lCtrlNrSer
			//Chave para pesquisa no QPK                             
			cSeek := (cAliasQPR)->QPR_OP+Space(nQPK_LOTE)+(cAliasQPR)->(QPR_LOTE+QPR_PRODUT+QPR_REVI)
		Else
			//Chave para pesquisa no QPK
			cSeek := (cAliasQPR)->(QPR_OP+QPR_LOTE)+Space(nQPK_NUMSER)+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)
		Endif
		
		QPK->(dbSetOrder(1))
		QPK->(dbSeek(xFilial("SC2")+cSeek))

	EndIf

	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QPR")+""
	cQuery += " SET QPR_LOTE = '"+IIf(lCtrlNrSer," ",QPK->QPK_LOTE)+"',"
	cQuery += " QPR_NUMSER = '"+IIf(lCtrlNrSer,QPK->QPK_NUMSER," ")+"'"

	If Empty((cAliasQPR)->QPR_ROTEIR)
		cQuery += ", QPR_ROTEIR = '"+cRoteiro+"'"
	Endif
			
	cQuery += " WHERE R_E_C_N_O_ = "+Str((cAliasQPR)->R_E_C_N_O_)
	cQuery += " AND D_E_L_E_T_ <> '*'"
	
	TcSqlExec( cQuery )
	TcRefresh( RetSqlName("QPR") )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Encontra metodo para atualizacao dos campos de metodo e revisao do QPR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMetodo := " "
	cRevDoc := " "
	dbSelectArea("QP1")
	dbSetOrder(1)
	If dbSeek(xFilial("QP1")+(cAliasQPR)->QPR_ENSAIO)
		If QP1->QP1_TPCART == "X"
			dbSelectArea("QP8")	
		    dbSetOrder(1)
		    If dbSeek(xFilial("QP8")+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)+cRoteiro+(cAliasQPR)->(QPR_OPERAC+QPR_ENSAIO))
		   		cMetodo	:= QP8->QP8_METODO
		   		cRevDoc	:= QA_UltRvDc(QP8->QP8_METODO,dDataBase,.f.)  	
			EndIf		
		Else
			dbSelectArea("QP7")	
  		    dbSetOrder(1)
		    If dbSeek(xFilial("QP7")+(cAliasQPR)->(QPR_PRODUT+QPR_REVI)+cRoteiro+(cAliasQPR)->(QPR_OPERAC+QPR_ENSAIO))
		   		cMetodo	:= QP7->QP7_METODO	
		   		cRevDoc	:= QA_UltRvDc(QP7->QP7_METODO,dDataBase,.f.)  	
			EndIf		
		EndIf
	EndIf

	If !Empty(cMetodo)
		cQuery := "UPDATE"
		cQuery += " "+RetSqlName("QPR")+""
		cQuery += " SET QPR_METODO = '"+cMetodo+"',"
		cQuery += " QPR_RVDOC = '"+cRevDoc+"'"

		cQuery += " WHERE R_E_C_N_O_ = "+Str((cAliasQPR)->R_E_C_N_O_)
		cQuery += " AND D_E_L_E_T_ <> '*'"
		
		TcSqlExec( cQuery )
		TcRefresh( RetSqlName("QPR") )
	Endif
	
	dbSelectArea(cAliasQPR)
	dbSkip()
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0001) //"Atualizando os Registros do Relacionamento Lote x Ordem de Producao (QPK)..." 
	Else		
		UpdInc01(STR0001,.T.) //"Atualizando os Registros do Relacionamento Lote x Ordem de Producao (QPK)..." 
	EndIf
EndDo

(cAliasQPR)->(dbCloseArea())

PutGlbValue(cJobAux,"3")
GlbUnLock()

RpcClearEnv()
	
// Fecha arquivo de controle de semaforo
FClose(nHd1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ThreadQP7 ³ Autor ³ Sergio S. Fuzinaka	³ Data ³ 12.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Melhoria de performance no processamento da tabela QP7      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ThreadQP7(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local cProduto  := " "
Local cRevisao  := " "
Local cRoteiro  := " "
Local cOperacao := " "            
Local aDados    := {}
Local cAliasSG2 := "SG2"
Local cAliasQP7	:= "QP7"
Local cQuery	:= ""
Local nHd1, cWhere

Local lQIPMQP6	:= .F.
Local lQIPMQP7	:= .F.
Local lQIPMQP8	:= .F.

Private __cInterNet

// Apaga arquivo ja existente
If File(cJobFile)
	fErase(cJobFile)
EndIf

// Criacao do arquivo de controle de jobs
nHd1 := MSFCreate(cJobFile)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue(cJobAux,"1")
GlbUnLock()

// Seta job para nao consumir licencas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv(cEmp,cFil,,,"QIP")

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue(cJobAux,"2")
GlbUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB ThreadQP7         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"("+cJobAux+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

cWhere		:= ""
cAliasSG2 	:= "SG2"
cAliasQP7	:= "QP7"
lQIPMQP6	:= ExistBlock("QIPMQP6")
lQIPMQP7	:= ExistBlock("QIPMQP7")
lQIPMQP8	:= ExistBlock("QIPMQP8")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o QQK atraves dos Ensaios Mensuraveis				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QP7")
dbSetOrder(1) //produto+revisao+roteiro+operacao+ensaio	

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(QP7->(LastRec()))
EndIf

QP7->(dbSetOrder(1))
cAliasQP7 := GetNextAlias()
cQuery := "SELECT DISTINCT QP7_FILIAL,QP7_PRODUT,QP7_REVI,QP7_CODREC,QP7_OPERAC "
cQuery +=   "FROM "+RetSqlName("QP7") + " QP7 "
cQuery +=  "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' " 
cQuery +=        "AND QP7.R_E_C_N_O_ >= " + STR(nRecIni) + " "
cQuery +=        "AND QP7.R_E_C_N_O_ <= " + STR(nRecFim) + " "
cQuery +=        "AND QP7.D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QIPMQP7 - Ponto de Entrada para filtro no QP7 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQIPMQP7
	cWhere  := ExecBlock("QIPMQP7",.F.,.F.)
	If ValType(cWhere) == "C" .And. Len(cWhere)>1
		cQuery += ' AND '+cWhere + ' '
	EndIf
EndIf	

cQuery += "ORDER BY "+SqlOrder("QP7_FILIAL+QP7_PRODUT+QP7_REVI+QP7_CODREC+QP7_OPERAC")
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP7,.T.,.T.)
aEval(QP7->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP7,x[1],x[2],x[3],x[4]),Nil)})

While (cAliasQP7)->(!Eof())
    
	//Obtem a Operacao Atual
	cProduto  := (cAliasQP7)->QP7_PRODUT
	cRevisao  := (cAliasQP7)->QP7_REVI
	cRoteiro  := (cAliasQP7)->QP7_CODREC
	cOperacao := (cAliasQP7)->QP7_OPERAC

    While (cAliasQP7)->(!Eof()) .And. (cAliasQP7)->QP7_FILIAL == xFilial("QP7") .And. ;
		(cAliasQP7)->(QP7_PRODUT+QP7_REVI+QP7_CODREC+QP7_OPERAC) == (cProduto+cRevisao+cRoteiro+cOperacao)
                                               
		//Testa a existencia de itens duplicados no SG2 (Roteiro de Operacoes)	
		SG2->(dbSetOrder(1))
		cAliasSG2 := GetNextAlias()
		cQuery := "SELECT G2_FILIAL,G2_PRODUTO,G2_CODIGO,G2_OPERAC,G2_RECURSO,G2_FERRAM,G2_LINHAPR, "
		cQuery +=         "G2_TPLINHA,G2_DESCRI,G2_MAOOBRA,G2_SETUP,G2_FORMSTP,G2_LOTEPAD,G2_TEMPAD,"
		cQuery +=         "G2_TPOPER,G2_TPSOBRE,G2_TEMPSOB,G2_TPDESD,G2_TEMPDES,G2_DESPROP,G2_CTRAB,"
		cQuery +=         "G2_OPE_OBR,G2_SEQ_OBR,G2_LAU_OBR,G2_REVIPRD,G2_CHAVE,G2_ROTALT,G2_OPERGRP,"
		cQuery +=         "G2_GRSETUP,G2_GRUPREC,G2_NIVMONT,G2_CHAVMON,G2_TMAXPRO,G2_TPINTER,G2_MAXINCR,"
		cQuery +=         "G2_FOLMIN,G2_HOROTIM "
		cQuery +=   "FROM "+RetSqlName("SG2") + " SG2 "
		cQuery +=  "WHERE G2_FILIAL = '" + xFilial("SG2") + "' " 
		cQuery +=         "AND G2_PRODUTO = '" + cProduto + "' "
		cQuery +=         "AND G2_CODIGO = '"  + cRoteiro + "' "
		cQuery +=         "AND G2_OPERAC = '"  + cOperacao+ "' "
		cQuery +=        "AND SG2.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY "+SqlOrder(SG2->(IndexKey()))
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSG2,.T.,.T.)
		aEval(SG2->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasSG2,x[1],x[2],x[3],x[4]),Nil)})

		//Obtem somente a revisao para evitar a duplicacao no QQK
		While (cAliasSG2)->(!Eof()) .And. (cAliasSG2)->G2_FILIAL == xFilial("SG2") .And. ; 
			(cAliasSG2)->(G2_PRODUTO+G2_CODIGO+G2_OPERAC) == (cProduto+cRoteiro+cOperacao) 

			If (cAliasSG2)->G2_REVIPRD == cRevisao
				//Verifica se a Operacao ja esta gravada no QQK
				QQK->(dbSetOrder(1))
				If !QQK->(dbSeek(xFilial("SG2")+cProduto+cRevisao+cRoteiro+cOperacao))

                    //Atualiza o Roteiro de Operacoes
					aDados := {(cAliasSG2)->G2_CODIGO ,(cAliasSG2)->G2_PRODUTO,(cAliasSG2)->G2_OPERAC ,;
							   (cAliasSG2)->G2_RECURSO,(cAliasSG2)->G2_FERRAM ,(cAliasSG2)->G2_LINHAPR,;
							   (cAliasSG2)->G2_TPLINHA,(cAliasSG2)->G2_DESCRI ,(cAliasSG2)->G2_MAOOBRA,;
							   (cAliasSG2)->G2_SETUP  ,(cAliasSG2)->G2_FORMSTP,(cAliasSG2)->G2_LOTEPAD,;
							   (cAliasSG2)->G2_TEMPAD ,(cAliasSG2)->G2_TPOPER ,(cAliasSG2)->G2_TPSOBRE,;
							   (cAliasSG2)->G2_TEMPSOB,(cAliasSG2)->G2_TPDESD ,(cAliasSG2)->G2_TEMPDES,;
							   (cAliasSG2)->G2_DESPROP,(cAliasSG2)->G2_CTRAB  ,(cAliasSG2)->G2_OPE_OBR,;
							   (cAliasSG2)->G2_SEQ_OBR,(cAliasSG2)->G2_LAU_OBR,(cAliasSG2)->G2_REVIPRD,;
							   (cAliasSG2)->G2_CHAVE  ,(cAliasSG2)->G2_ROTALT ,(cAliasSG2)->G2_OPERGRP,;
							   (cAliasSG2)->G2_GRSETUP,(cAliasSG2)->G2_GRUPREC,(cAliasSG2)->G2_NIVMONT,;
							   (cAliasSG2)->G2_CHAVMON,(cAliasSG2)->G2_TMAXPRO,(cAliasSG2)->G2_TPINTER,;
							   (cAliasSG2)->G2_MAXINCR,(cAliasSG2)->G2_FOLMIN ,(cAliasSG2)->G2_HOROTIM}
				    AtuEspRot(aDados)

				EndIf         
    	                                         
			EndIf    	
			(cAliasSG2)->(dbSkip())
    	EndDo

		(cAliasSG2)->(dbCloseArea())

    	(cAliasQP7)->(dbSkip())            
    	
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0002) //"Atualizando as Operacoes x Ensaios Mensuraveis..."
		Else		
    		UpdInc01(STR0002,.T.) //"Atualizando as Operacoes x Ensaios Mensuraveis..."
    	EndIf
    EndDo

EndDo

(cAliasQP7)->(dbCloseArea())

PutGlbValue(cJobAux,"3")
GlbUnLock()

RpcClearEnv()
	
// Fecha arquivo de controle de semaforo
FClose(nHd1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ThreadQP8 ³ Autor ³ Sergio S. Fuzinaka	³ Data ³ 12.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Melhoria de performance no processamento da tabela QP8      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ThreadQP8(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local cProduto  := " "
Local cRevisao  := " "
Local cRoteiro  := " "
Local cOperacao := " "
Local cQuery    := ""
Local aDados    := {}
Local cAliasSG2 := "SG2"
Local cAliasQP8	:= "QP8"
Local nHd1,cWhere

Local lQIPMQP6	:= .F.
Local lQIPMQP7	:= .F.
Local lQIPMQP8	:= .F.

Private __cInterNet

// Apaga arquivo ja existente
If File(cJobFile)
	fErase(cJobFile)
EndIf

// Criacao do arquivo de controle de jobs
nHd1 := MSFCreate(cJobFile)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue(cJobAux,"1")
GlbUnLock()

// Seta job para nao consumir licencas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv(cEmp,cFil,,,"QIP")

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue(cJobAux,"2")
GlbUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalizando JOB ThreadQP8           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"("+cJobAux+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

cWhere		:= ""
cAliasSG2 	:= "SG2"
cAliasQP8	:= "QP8"
lQIPMQP6	:= ExistBlock("QIPMQP6")
lQIPMQP7	:= ExistBlock("QIPMQP7")
lQIPMQP8	:= ExistBlock("QIPMQP8")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o QQK atraves dos Ensaios Textos					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QP8")
dbSetOrder(1) //produto+revisao+roteiro+operacao+ensaio	

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(QP8->(LastRec()))
EndIf

QP8->(dbSetOrder(1))
cAliasQP8 := GetNextAlias()
cQuery := "SELECT DISTINCT QP8_FILIAL,QP8_PRODUT,QP8_REVI,QP8_CODREC,QP8_OPERAC "
cQuery +=   "FROM "+RetSqlName("QP8") + " QP8 "
cQuery +=  "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' " 
cQuery +=        "AND QP8.R_E_C_N_O_ >= " + STR(nRecIni) + " "
cQuery +=        "AND QP8.R_E_C_N_O_ <= " + STR(nRecFim) + " "
cQuery +=        "AND QP8.D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QIPMQP8 - Ponto de Entrada para filtro no QP8 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQIPMQP8
	cWhere  := ExecBlock("QIPMQP8",.F.,.F.)
	If ValType(cWhere) == "C" .And. Len(cWhere)>1
		cQuery += ' AND '+cWhere + ' '
	EndIf
EndIf	

cQuery += "ORDER BY "+SqlOrder("QP8_FILIAL+QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC")
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP8,.T.,.T.)
aEval(QP8->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP8,x[1],x[2],x[3],x[4]),Nil)})

While (cAliasQP8)->(!Eof())
    
	//Obtem a Operacao Atual
	cProduto  := (cAliasQP8)->QP8_PRODUT
	cRevisao  := (cAliasQP8)->QP8_REVI
	cRoteiro  := (cAliasQP8)->QP8_CODREC
	cOperacao := (cAliasQP8)->QP8_OPERAC

    While (cAliasQP8)->(!Eof()) .And. (cAliasQP8)->QP8_FILIAL == xFilial("QP8") .And. ;
		(cAliasQP8)->(QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC) == (cProduto+cRevisao+cRoteiro+cOperacao)
                                               
		//Testa a existencia de itens duplicados no SG2 (Roteiro de Operacoes)	
		SG2->(dbSetOrder(1))
		cAliasSG2 := GetNextAlias()
		cQuery := "SELECT G2_FILIAL,G2_PRODUTO,G2_CODIGO,G2_OPERAC,G2_RECURSO,G2_FERRAM,G2_LINHAPR, "
		cQuery +=         "G2_TPLINHA,G2_DESCRI,G2_MAOOBRA,G2_SETUP,G2_FORMSTP,G2_LOTEPAD,G2_TEMPAD,"
		cQuery +=         "G2_TPOPER,G2_TPSOBRE,G2_TEMPSOB,G2_TPDESD,G2_TEMPDES,G2_DESPROP,G2_CTRAB,"
		cQuery +=         "G2_OPE_OBR,G2_SEQ_OBR,G2_LAU_OBR,G2_REVIPRD,G2_CHAVE,G2_ROTALT,G2_OPERGRP,"
		cQuery +=         "G2_GRSETUP,G2_GRUPREC,G2_NIVMONT,G2_CHAVMON,G2_TMAXPRO,G2_TPINTER,G2_MAXINCR,"
		cQuery +=         "G2_FOLMIN,G2_HOROTIM "
		cQuery +=   "FROM "+RetSqlName("SG2") + " SG2 "
		cQuery +=  "WHERE G2_FILIAL = '" + xFilial("SG2") + "' " 
		cQuery +=         "AND G2_PRODUTO = '" + cProduto + "' "
		cQuery +=         "AND G2_CODIGO = '"  + cRoteiro + "' "
		cQuery +=         "AND G2_OPERAC = '"  + cOperacao+ "' "
		cQuery +=        "AND SG2.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY "+SqlOrder(SG2->(IndexKey()))
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSG2,.T.,.T.)
		aEval(SG2->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasSG2,x[1],x[2],x[3],x[4]),Nil)})
		//Obtem somente a revisao para evitar a duplicacao no QQK
		While (cAliasSG2)->(!Eof()) .And. (cAliasSG2)->G2_FILIAL == xFilial("SG2") .And.; 
			(cAliasSG2)->(G2_PRODUTO+G2_CODIGO+G2_OPERAC) == (cProduto+cRoteiro+cOperacao)  

			If (cAliasSG2)->G2_REVIPRD == cRevisao
				//Verifica se a Operacao ja esta gravada no QQK
				QQK->(dbSetOrder(1))
				If !QQK->(dbSeek(xFilial("SG2")+cProduto+cRevisao+cRoteiro+cOperacao))
				
                    //Atualiza o Roteiro de Operacoes
					aDados := {(cAliasSG2)->G2_CODIGO ,(cAliasSG2)->G2_PRODUTO,(cAliasSG2)->G2_OPERAC ,;
							   (cAliasSG2)->G2_RECURSO,(cAliasSG2)->G2_FERRAM ,(cAliasSG2)->G2_LINHAPR,;
							   (cAliasSG2)->G2_TPLINHA,(cAliasSG2)->G2_DESCRI ,(cAliasSG2)->G2_MAOOBRA,;
							   (cAliasSG2)->G2_SETUP  ,(cAliasSG2)->G2_FORMSTP,(cAliasSG2)->G2_LOTEPAD,;
							   (cAliasSG2)->G2_TEMPAD ,(cAliasSG2)->G2_TPOPER ,(cAliasSG2)->G2_TPSOBRE,;
							   (cAliasSG2)->G2_TEMPSOB,(cAliasSG2)->G2_TPDESD ,(cAliasSG2)->G2_TEMPDES,;
							   (cAliasSG2)->G2_DESPROP,(cAliasSG2)->G2_CTRAB  ,(cAliasSG2)->G2_OPE_OBR,;
							   (cAliasSG2)->G2_SEQ_OBR,(cAliasSG2)->G2_LAU_OBR,(cAliasSG2)->G2_REVIPRD,;
							   (cAliasSG2)->G2_CHAVE  ,(cAliasSG2)->G2_ROTALT ,(cAliasSG2)->G2_OPERGRP,;
							   (cAliasSG2)->G2_GRSETUP,(cAliasSG2)->G2_GRUPREC,(cAliasSG2)->G2_NIVMONT,;
							   (cAliasSG2)->G2_CHAVMON,(cAliasSG2)->G2_TMAXPRO,(cAliasSG2)->G2_TPINTER,;
							   (cAliasSG2)->G2_MAXINCR,(cAliasSG2)->G2_FOLMIN ,(cAliasSG2)->G2_HOROTIM}
				    AtuEspRot(aDados)
				    
		        EndIf         
    	                                         
			EndIf    	
			(cAliasSG2)->(dbSkip())
			
   		EndDo

		(cAliasSG2)->(dbCloseArea())

    	(cAliasQP8)->(dbSkip())
    	
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0003) //"Atualizando as Operacoes x Ensaios Textos..."
		Else		
    		UpdInc01(STR0003,.T.) //"Atualizando as Operacoes x Ensaios Textos..."
        EndIf
    EndDo
	
EndDo

(cAliasQP8)->(dbCloseArea())

PutGlbValue(cJobAux,"3")
GlbUnLock()

RpcClearEnv()
		
// Fecha arquivo de controle de semaforo
FClose(nHd1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ThreadQP6 ³ Autor ³ Sergio S. Fuzinaka	³ Data ³ 12.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Melhoria de performance no processamento da tabela QP6      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ThreadQP6(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local cProduto  := " "
Local cRevisao  := " "
Local cRoteiro  := " "
Local cOperacao := " "            
Local aAreaAnt  := {}
Local cChave    := " "                           
Local aDados    := {}
Local lFase3QP6 := .F.
Local cAliasQP6	:= "QP6"
Local cAliasQP7	:= "QP7"
Local cAliasQP8	:= "QP8"
Local cQuery	:= ""
Local nHd1, cMens, cWhere

Local lQIPMQP6	:= .F.

Private __cInterNet

// Apaga arquivo ja existente
If File(cJobFile)
	fErase(cJobFile)
EndIf

// Criacao do arquivo de controle de jobs
nHd1 := MSFCreate(cJobFile)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue(cJobAux,"1")
GlbUnLock()

// Seta job para nao consumir licencas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv(cEmp,cFil,,,"QIP")

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue(cJobAux,"2")
GlbUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finalizando JOB ThreadQP6           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"("+cJobAux+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

cWhere		:= ""
lQIPMQP6	:= ExistBlock("QIPMQP6")

lFase3QP6 := (QP6->(FieldPos("QP6_SITREV")) > 0)
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera o historico das Operacoes, atraves das Especifica-  ³
//³ coes dos ensaios Mensuraveis e/ou Texto, caso a gravacao atra³
//³ ves do SG2 nao tenha sido executada.						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QP6")
dbSetorder(1)

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(Len(aRegQA1))
Else	
	UpdSet01(QP6->(LastRec()))
EndIf

QP6->(dbSetOrder(1))
cAliasQP6 := GetNextAlias()
cQuery := "SELECT QP6_FILIAL,R_E_C_N_O_,QP6_PRODUT,QP6_REVI,QP6_REVINV,QP6_SITREV "
cQuery +=   "FROM "+RetSqlName("QP6") + " QP6 "
cQuery +=  "WHERE QP6_FILIAL = '" + xFilial("QP6") + "' " 
cQuery +=        "AND QP6.R_E_C_N_O_ >= " + STR(nRecIni) + " "
cQuery +=        "AND QP6.R_E_C_N_O_ <= " + STR(nRecFim) + " "
cQuery +=        "AND QP6.D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QIPMQP6 - Ponto de Entrada para filtro no QP6 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQIPMQP6
	cWhere  := ExecBlock("QIPMQP6",.F.,.F.)
	If ValType(cWhere) == "C" .And. Len(cWhere)>1
		cQuery += ' AND '+cWhere + ' '
	EndIf
EndIf	

cQuery += "ORDER BY "+SqlOrder(QP6->(IndexKey()))
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP6,.T.,.T.)
aEval(QP6->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP6,x[1],x[2],x[3],x[4]),Nil)})

While (cAliasQP6)->(!Eof())

	cProduto := (cAliasQP6)->QP6_PRODUT
	cRevisao := (cAliasQP6)->QP6_REVI
    
	//Ensaios Mensuraveis
	QP7->(dbSetOrder(1))
	cAliasQP7 := GetNextAlias()
	cQuery := "SELECT QP7_FILIAL,QP7_PRODUT,QP7_REVI,QP7_CODREC,QP7_OPERAC "
	cQuery +=   "FROM "+RetSqlName("QP7") + " QP7 "
	cQuery +=  "WHERE QP7_FILIAL = '" + xFilial("QP7") + "' " 
	cQuery +=        "AND QP7_PRODUT = '" + cProduto   + "' "
	cQuery +=        "AND QP7_REVI = '" + cRevisao     + "' "
	cQuery +=        "AND QP7.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY "+SqlOrder(QP7->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP7,.T.,.T.)
	aEval(QP7->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP7,x[1],x[2],x[3],x[4]),Nil)})

	While (cAliasQP7)->(!Eof()) .And. (cAliasQP7)->QP7_FILIAL == xFilial("QP7") .And.;
		(cAliasQP7)->(QP7_PRODUT+QP7_REVI) == (cProduto+cRevisao)

		//Obtem o Roteiro e a Operacao Atual
		cRoteiro  := (cAliasQP7)->QP7_CODREC
		cOperacao := (cAliasQP7)->QP7_OPERAC

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a Operacao aasociada a Especificacao ja existe,  ³
		//³ caso contrario, a mesma e recuperada a partir da primeira ope³
		//³ racao cadastrada.											 ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QQK->(dbSetOrder(1))
		If !QQK->(dbSeek(xFilial("SG2")+cProduto+cRevisao+cRoteiro+cOperacao))						
		
			SG2->(dbSetOrder(1))
			If SG2->(dbSeek(xFilial("SG2")+cProduto+cRoteiro+cOperacao))
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Define uma nova chave para a Operacao associada ao ensaio,   ³
				//³ pois nao existe historico.									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAreaAnt := SG2->(GetArea())
				dbSelectArea("QQK")
				dbSetOrder(2)
		        cChave := QA_SXESXF("QQK","QQK_CHAVE",,2)
				ConfirmSX8()
                RestArea(aAreaAnt)

                    //Atualiza o Roteiro de Operacoes
				aDados := {SG2->G2_CODIGO ,SG2->G2_PRODUTO,SG2->G2_OPERAC ,;
						   SG2->G2_RECURSO,SG2->G2_FERRAM ,SG2->G2_LINHAPR,;
						   SG2->G2_TPLINHA,SG2->G2_DESCRI ,SG2->G2_MAOOBRA,;
						   SG2->G2_SETUP  ,SG2->G2_FORMSTP,SG2->G2_LOTEPAD,;
						   SG2->G2_TEMPAD ,SG2->G2_TPOPER ,SG2->G2_TPSOBRE,;
						   SG2->G2_TEMPSOB,SG2->G2_TPDESD ,SG2->G2_TEMPDES,;
						   SG2->G2_DESPROP,SG2->G2_CTRAB  ,SG2->G2_OPE_OBR,;
						   SG2->G2_SEQ_OBR,SG2->G2_LAU_OBR,cRevisao		   ,;
						   cChave		  ,SG2->G2_ROTALT ,SG2->G2_OPERGRP,;
						   SG2->G2_GRSETUP,SG2->G2_GRUPREC,SG2->G2_NIVMONT,;
						   SG2->G2_CHAVMON,SG2->G2_TMAXPRO,SG2->G2_TPINTER,;
						   SG2->G2_MAXINCR,SG2->G2_FOLMIN ,SG2->G2_HOROTIM}
			    AtuEspRot(aDados)

			EndIf             
		EndIf
       	(cAliasQP7)->(dbSkip())
        	
   	EndDo                    

	(cAliasQP7)->(dbCloseArea())
	                                                                  
	//Ensaios Textos
	QP8->(dbSetOrder(1))
	cAliasQP8 := GetNextAlias()
	cQuery := "SELECT QP8_FILIAL,QP8_PRODUT,QP8_REVI,QP8_CODREC,QP8_OPERAC "
	cQuery +=   "FROM "+RetSqlName("QP8") + " QP8 "
	cQuery +=  "WHERE QP8_FILIAL = '" + xFilial("QP8") + "' " 
	cQuery +=        "AND QP8_PRODUT = '" + cProduto   + "' "
	cQuery +=        "AND QP8_REVI = '" + cRevisao     + "' "
	cQuery +=        "AND QP8.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY "+SqlOrder(QP8->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP8,.T.,.T.)
	aEval(QP8->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP8,x[1],x[2],x[3],x[4]),Nil)})
	
	While (cAliasQP8)->(!Eof()) .And. (cAliasQP8)->QP8_FILIAL == xFilial("QP8") .And. ;
		(cAliasQP8)->(QP8_PRODUT+QP8_REVI) == (cProduto+cRevisao)

		//Obtem o Roteiro e a Operacao Atual
		cRoteiro  := (cAliasQP8)->QP8_CODREC
		cOperacao := (cAliasQP8)->QP8_OPERAC

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a Operacao aasociada a Especificacao ja existe,  ³
		//³ caso contrario, a mesma e recuperada a partir da primeira ope³
		//³ racao cadastrada.											 ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QQK->(dbSetOrder(1))
		If !QQK->(dbSeek(xFilial("SG2")+cProduto+cRevisao+cRoteiro+cOperacao))						
		
			SG2->(dbSetOrder(1))
			If SG2->(dbSeek(xFilial("SG2")+cProduto+cRoteiro+cOperacao))
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Define uma nova chave para a Operacao associada ao ensaio,   ³
				//³ pois nao existe historico.									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAreaAnt := SG2->(GetArea())
				dbSelectArea("QQK")
				dbSetOrder(2)
		        cChave := QA_SXESXF("QQK","QQK_CHAVE",,2)
				ConfirmSX8()
                RestArea(aAreaAnt)

                    //Atualiza o Roteiro de Operacoes
				aDados := {SG2->G2_CODIGO ,SG2->G2_PRODUTO,SG2->G2_OPERAC ,;
						   SG2->G2_RECURSO,SG2->G2_FERRAM ,SG2->G2_LINHAPR,;
						   SG2->G2_TPLINHA,SG2->G2_DESCRI ,SG2->G2_MAOOBRA,;
						   SG2->G2_SETUP  ,SG2->G2_FORMSTP,SG2->G2_LOTEPAD,;
						   SG2->G2_TEMPAD ,SG2->G2_TPOPER ,SG2->G2_TPSOBRE,;
						   SG2->G2_TEMPSOB,SG2->G2_TPDESD ,SG2->G2_TEMPDES,;
						   SG2->G2_DESPROP,SG2->G2_CTRAB  ,SG2->G2_OPE_OBR,;
						   SG2->G2_SEQ_OBR,SG2->G2_LAU_OBR,cRevisao		   ,;
						   cChave		  ,SG2->G2_ROTALT ,SG2->G2_OPERGRP,;
						   SG2->G2_GRSETUP,SG2->G2_GRUPREC,SG2->G2_NIVMONT,;
						   SG2->G2_CHAVMON,SG2->G2_TMAXPRO,SG2->G2_TPINTER,;
						   SG2->G2_MAXINCR,SG2->G2_FOLMIN ,SG2->G2_HOROTIM}
			    AtuEspRot(aDados)

			EndIf
			
		EndIf
        (cAliasQP8)->(dbSkip())
        	
    EndDo                    

	(cAliasQP8)->(dbCloseArea())
	
	(cAliasQP6)->(dbSkip())
	
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0004) //"Verificando a Integridade Especificacao x Operacoes x Ensaios Mensuraveis..." 
	Else		
	   	UpdInc01(STR0004,.T.) //"Verificando a Integridade Especificacao x Operacoes x Ensaios Mensuraveis..." 
    EndIf
EndDo

(cAliasQP6)->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza campo de Status da Revisão do Produto.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFase3QP6
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QP6")+""
	cQuery += " SET QP6_SITREV = '0'"
	cQuery += " WHERE QP6_SITREV = ''"
	cQuery += " AND D_E_L_E_T_ <> '*'"

	If lQIPMQP6
		cWhereBkp := ExecBlock("QIPMQP6",.F.,.F.,{cAliasQP6})
		If ValType(cWhereBkp) == "C" .And. Len(cWhereBkp) > 1
			cQuery += ' AND '+ cWhereBkp + ' '
		EndIf
	EndIf	
					
	TcSqlExec( cQuery )
	TcRefresh( RetSqlName("QP6") )
Endif

PutGlbValue(cJobAux,"3")
GlbUnLock()

RpcClearEnv()
		
// Fecha arquivo de controle de semaforo
FClose(nHd1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ThreadQP7A³ Autor ³ Sergio S. Fuzinaka	³ Data ³ 12.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Melhoria de performance da rotina AtuPlaAmo()               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ThreadQP7A(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local nRecEns	:= 0
Local cAliasQP7	:= "QP7"
Local cQuery    := ""
Local nHd1,cMens,cWhere

Local lQIPPQP7	:= .F.

Private __cInterNet

// Apaga arquivo ja existente
If File(cJobFile)
	fErase(cJobFile)
EndIf

// Criacao do arquivo de controle de jobs
nHd1 := MSFCreate(cJobFile)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue(cJobAux,"1")
GlbUnLock()

// Seta job para nao consumir licencas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv(cEmp,cFil,,,"QIP")

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue(cJobAux,"2")
GlbUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB ThreadQP7A        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"("+cJobAux+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

cAliasQP7	:= "QP7"
lQIPPQP7 	:= ExistBlock("QIPPQP7")
cWhere		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QP7 - Ensaios Mensuraveis              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QP7->(dbSetorder(1))
nRecEns := QP7->(LastRec()) 

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(nRecEns)
Else	
	UpdSet01(nRecEns)
EndIf

QP7->(dbSetOrder(1))
cAliasQP7 := GetNextAlias()
cQuery := "SELECT QP7_FILIAL,QP7_PRODUT,QP7_REVI,QP7_CODREC,QP7_OPERAC,QP7_ENSAIO, "
cQuery +=        "QP7_PLAMO,QP7_GRUPO,QP7_REVIGR,QP7_DESPLA "
cQuery +=   "FROM "+RetSqlName("QP7") + " QP7 "
cQuery +=  "WHERE QP7_FILIAL = '" + xFilial("QP7")       + "' " 
cQuery +=        "AND QP7.R_E_C_N_O_ >= " + STR(nRecIni) + "  "
cQuery +=        "AND QP7.R_E_C_N_O_ <= " + STR(nRecFim) + "  "
cQuery +=        "AND QP7.D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QIPPQP7 - Ponto de Entrada para filtro no QP7 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQIPPQP7
	cWhere  := ExecBlock("QIPPQP7",.F.,.F.)
	If ValType(cWhere) == "C" .And. Len(cWhere)>1
		cQuery += ' AND '+cWhere + ' '
	EndIf
EndIf	

cQuery += "ORDER BY "+SqlOrder(QP7->(IndexKey()))
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP7,.T.,.T.)
aEval(QP7->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP7,x[1],x[2],x[3],x[4]),Nil)})

While (cAliasQP7)->(!Eof()) .And. (cAliasQP7)->QP7_FILIAL == xFilial("QP7")

	If !Empty((cAliasQP7)->QP7_PLAMO) 
		QQH->(dbSetOrder(1))               
		If QQH->(dbSeek(xFilial("QQH")+(cAliasQP7)->(QP7_PRODUT+QP7_REVI+QP7_CODREC+QP7_OPERAC+QP7_ENSAIO)))
		    If Empty(QQH->QQH_PLANO) //Grava o Plano de Amostragem
				RecLock("QQH",.F.)	    
		    	QQH->QQH_PLANO := QA_Plano((cAliasQP7)->QP7_PLAMO) 
		    	MsUnLock()
			EndIf                                    

		    If (cAliasQP7)->QP7_PLAMO == "I"
		    	RecLock("QQH",.F.) 
		    	QQH->QQH_NIVAMO	:= Substr((cAliasQP7)->QP7_DESPLA,9,2) // Considerar o da QP7 e nao o gravado na QQH
				QQH->QQH_AMOST	:= "PI"
				QQH->QQH_NQA	:= "ESP"+Substr((cAliasQP7)->QP7_DESPLA,9,2)
		        MsUnLock()
		    EndIf                                  
			
			If Empty(QQH->QQH_NIVAMO) .Or. Empty(QQH->QQH_AMOST)
				If (cAliasQP7)->QP7_PLAMO == "Z" //Plano Zero Defeito			
					RecLock("QQH",.F.)	    
					QQH->QQH_NIVAMO	:= "01"
					QQH->QQH_AMOST	:= "QS"
					MsUnLock()	
				EndIf    
		    EndIf
				    
/*          TRATAMENTO PADRAO
			=================
			If Empty(QQH->QQH_NIVAMO) .Or. Empty(QQH->QQH_AMOST)
				If (cAliasQP7)->QP7_PLAMO == "I" //Plano Interno
					RecLock("QQH",.F.)	    
					QQH->QQH_NIVAMO := "01"
					QQH->QQH_AMOST :=  "PI"
					MsUnLock()	
				ElseIf (cAliasQP7)->QP7_PLAMO == "Z" //Plano Zero Defeito			
					RecLock("QQH",.F.)	    
					QQH->QQH_NIVAMO := "01"
					QQH->QQH_AMOST :=  "QS"
					MsUnLock()	
				EndIf    
		    EndIf
*/
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Compatibiliza a gravacao do Plano Texto na tabela QQH	     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cAliasQP7)->QP7_PLAMO == "T" //Plano Texto
		    	RecLock("QQH",.T.)  
			    QQH->QQH_FILIAL := xFilial("QQH")
			    QQH->QQH_PRODUT := (cAliasQP7)->QP7_PRODUT
			    QQH->QQH_REVI   := (cAliasQP7)->QP7_REVI
		    	QQH->QQH_CODREC := (cAliasQP7)->QP7_CODREC
			    QQH->QQH_OPERAC := (cAliasQP7)->QP7_OPERAC
			    QQH->QQH_ENSAIO := (cAliasQP7)->QP7_ENSAIO
			    QQH->QQH_PLANO  := QA_Plano((cAliasQP7)->QP7_PLAMO) 
		    	QQH->QQH_AMOST  := "TX"
			    QQH->QQH_NIVAMO := "01"
			    QQH->QQH_NQA    := "0.010" //Sugere o NQA, pois nao existia a definicao nas versoes anteriores 
			    QQH->QQH_GRUPO  := (cAliasQP7)->QP7_GRUPO
		    	QQH->QQH_REVIGR := (cAliasQP7)->QP7_REVIGR
			    QQH->QQH_DESCRI := (cAliasQP7)->QP7_DESPLA
			    MsUnLock()
            EndIf
		EndIf
	EndIf
	(cAliasQP7)->(dbSkip())

	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0009) //"Atualizando Plano dos Ensaios Mensuraveis"
	Else		
	   	UpdInc01(STR0009,.T.) //"Atualizando Plano dos Ensaios Mensuraveis"
	EndIf
EndDo

(cAliasQP7)->(dbCloseArea())

PutGlbValue(cJobAux,"3")
GlbUnLock()

RpcClearEnv()
	
// Fecha arquivo de controle de semaforo
FClose(nHd1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ThreadQP8A³ Autor ³ Sergio S. Fuzinaka	³ Data ³ 12.12.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Melhoria de performance da rotina AtuPlaAmo()               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ThreadQP8A(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,lQIPMult,lCtrlNrSer,nRecIni,nRecFim)

Local nRecEns	:= 0
Local cAliasQP8	:= "QP8"
Local cQuery    := ""
Local nHd1, cMens, cWhere

Local lQIPPQP8	:= .F.

Private __cInterNet

// Apaga arquivo ja existente
If File(cJobFile)
	fErase(cJobFile)
EndIf

// Criacao do arquivo de controle de jobs
nHd1 := MSFCreate(cJobFile)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue(cJobAux,"1")
GlbUnLock()

// Seta job para nao consumir licencas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv(cEmp,cFil,,,"QIP")

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue(cJobAux,"2")
GlbUnLock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializando JOB                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011)+"("+cJobAux+")"
ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")

cAliasQP8	:= "QP8"
cQuery		:= ""
lQIPPQP8	:= ExistBlock("QIPPQP8")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QP8 - Ensaios Textos                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QP8->(dbSetorder(1))
nRecEns := QP8->(LastRec()) 

If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
	ProcRegua(nRecEns)
Else	
	UpdSet01(nRecEns)
EndIf

QP8->(dbSetOrder(1))
cAliasQP8 := GetNextAlias()
cQuery := "SELECT QP8_FILIAL,QP8_PRODUT,QP8_REVI,QP8_CODREC,QP8_OPERAC,QP8_ENSAIO, "
cQuery +=        "QP8_PLAMO,QP8_GRUPO,QP8_REVIGR,QP8_DESPLA "
cQuery +=   "FROM "+RetSqlName("QP8") + " QP8 "
cQuery +=  "WHERE QP8_FILIAL = '" + xFilial("QP8")       + "' " 
cQuery +=        "AND QP8.R_E_C_N_O_ >= " + STR(nRecIni) + "  "
cQuery +=        "AND QP8.R_E_C_N_O_ <= " + STR(nRecFim) + "  "
cQuery +=        "AND QP8.D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QIPPQP8 - Ponto de Entrada para filtro no QP8 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQIPPQP8
	cWhere  := ExecBlock("QIPPQP8",.F.,.F.)
	If ValType(cWhere) == "C" .And. Len(cWhere)>1
		cQuery += ' AND '+cWhere + ' '
	EndIf
EndIf	

cQuery += "ORDER BY "+SqlOrder(QP8->(IndexKey()))
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQP8,.T.,.T.)
aEval(QP8->(dbStruct()), {|x| If(x[2] <> "C", TcSetField(cAliasQP8,x[1],x[2],x[3],x[4]),Nil)})

While (cAliasQP8)->(!Eof()) .And. (cAliasQP8)->QP8_FILIAL == xFilial("QP8")

	If !Empty((cAliasQP8)->QP8_PLAMO) 

		If (cAliasQP8)->QP8_PLAMO == "I" .OR. (cAliasQP8)->QP8_PLAMO == "3"

			QQH->(dbSetOrder(1))
			If QQH->(dbSeek(xFilial("QQH")+(cAliasQP8)->(QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC+QP8_ENSAIO)))
    			While QQH->(QQH_PRODUT+QQH_REVI+QQH_CODREC+QQH_OPERAC+QQH_ENSAIO) == (cAliasQP8)->(QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC+QP8_ENSAIO)
					QQH->(RecLock("QQH",.F.))
					QQH->(dbDelete())
				    QQH->(MsUnLock())
				    QQH->(dbSkip())
				EndDo	

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Compatibiliza a gravacao do Plano Texto na tabela QQH	     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    	QQH->(RecLock("QQH",.T.))
			    QQH->QQH_FILIAL := xFilial("QQH")
			    QQH->QQH_PRODUT := (cAliasQP8)->QP8_PRODUT
			    QQH->QQH_REVI   := (cAliasQP8)->QP8_REVI
		    	QQH->QQH_CODREC := (cAliasQP8)->QP8_CODREC
			    QQH->QQH_OPERAC := (cAliasQP8)->QP8_OPERAC
			    QQH->QQH_ENSAIO := (cAliasQP8)->QP8_ENSAIO
			    QQH->QQH_PLANO  := QA_Plano((cAliasQP8)->QP8_PLAMO) 
				QQH->QQH_NIVAMO := Substr((cAliasQP8)->QP8_DESPLA,9,2)
				QQH->QQH_AMOST	:= "PI"
				QQH->QQH_NQA	:= "ESP"+Substr((cAliasQP8)->QP8_DESPLA,9,2)
			    QQH->(MsUnLock())
			EndIf

		Else

			QQH->(dbSetOrder(1))
			If QQH->(dbSeek(xFilial("QQH")+(cAliasQP8)->(QP8_PRODUT+QP8_REVI+QP8_CODREC+QP8_OPERAC+QP8_ENSAIO)))
	    
			    If Empty(QQH->QQH_PLANO) //Grava o Plano de Amostragem
					RecLock("QQH",.F.)	    
			    	QQH->QQH_PLANO := QA_Plano((cAliasQP8)->QP8_PLAMO) 
			    	MsUnLock()
				EndIf                                    
	
/*	   			If (cAliasQP8)->QP8_PLAMO == "I" //Plano Interno
					RecLock("QQH",.F.)	    
					QQH->QQH_NIVAMO := Substr((cAliasQP8)->QP8_DESPLA,9,2) // Considerar o da QP8 e nao o gravado na QQH
					QQH->QQH_AMOST	:= "PI"
					QQH->QQH_NQA	:= "ESP"+Substr((cAliasQP8)->QP8_DESPLA,9,2)
					MsUnLock()	
				Endif*/
				
				If Empty(QQH->QQH_NIVAMO) .Or. Empty(QQH->QQH_AMOST)
					If (cAliasQP8)->QP8_PLAMO == "Z" //Plano Zero Defeito			
						RecLock("QQH",.F.)	    
						QQH->QQH_NIVAMO	:= "01"
						QQH->QQH_AMOST	:= "QS"
						MsUnLock()	
					EndIf    
			    EndIf
				    
	/*			TRATAMENTO PADRAO
	            =================
				If Empty(QQH->QQH_NIVAMO) .Or. Empty(QQH->QQH_AMOST)
					If (cAliasQP8)->QP8_PLAMO == "I" //Plano Interno
						RecLock("QQH",.F.)	    
						QQH->QQH_NIVAMO := "01"
						QQH->QQH_AMOST :=  "PI"
						MsUnLock()	
					ElseIf (cAliasQP8)->QP8_PLAMO == "Z" //Plano Zero Defeito			
						RecLock("QQH",.F.)	    
						QQH->QQH_NIVAMO := "01"
						QQH->QQH_AMOST :=  "QS"
						MsUnLock()	
					EndIf    
			    EndIf
	*/
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Compatibiliza a gravacao do Plano Texto na tabela QQH	     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (cAliasQP8)->QP8_PLAMO == "T" //Plano Texto
			    	RecLock("QQH",.T.)  
				    QQH->QQH_FILIAL := xFilial("QQH")
				    QQH->QQH_PRODUT := (cAliasQP8)->QP8_PRODUT
				    QQH->QQH_REVI   := (cAliasQP8)->QP8_REVI
			    	QQH->QQH_CODREC := (cAliasQP8)->QP8_CODREC
				    QQH->QQH_OPERAC := (cAliasQP8)->QP8_OPERAC
				    QQH->QQH_ENSAIO := (cAliasQP8)->QP8_ENSAIO
				    QQH->QQH_PLANO  := QA_Plano((cAliasQP8)->QP8_PLAMO) 
			    	QQH->QQH_AMOST  := "TX"
				    QQH->QQH_NIVAMO := "01"
				    QQH->QQH_NQA    := "0.010" //Sugere o NQA, pois nao existia a definicao nas versoes anteriores 
				    QQH->QQH_GRUPO  := (cAliasQP8)->QP8_GRUPO
			    	QQH->QQH_REVIGR := (cAliasQP8)->QP8_REVIGR
				    QQH->QQH_DESCRI := (cAliasQP8)->QP8_DESPLA
				    MsUnLock()
	            EndIf
			EndIf                
		EndIf
	EndIf
	(cAliasQP8)->(dbSkip())

	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		IncProc(STR0010) //"Atualizando Plano dos Ensaios Textos"
	Else		
	   	UpdInc01(STR0010,.T.) //"Atualizando Plano dos Ensaios Textos"
	EndIf
EndDo

(cAliasQP8)->(dbCloseArea())
	
PutGlbValue(cJobAux,"3")
GlbUnLock()

RpcClearEnv()
	
// Fecha arquivo de controle de semaforo
FClose(nHd1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AtuQPKLU  ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 16/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualizacao da Libercao Urgente - QPK                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuQPKLU(lQuery)

Local cFatLU := ""
Local cQuery := ""

dbSelectArea("QPD")
dbSeek(xFilial("QPD"))
While !QPD->(Eof()) .And. QPD->QPD_FILIAL == xFilial("QPD")
	If QPD->QPD_CATEG == "4"
		cFatLU := Iif(Empty(cFatLU),QPD->QPD_CODFAT,cFatLU)
	EndIf
	QPD->(dbSkip())
EndDo

dbSelectArea("QPK")
dbSetOrder(1)

If lQuery
	cQuery := "UPDATE"
	cQuery += " "+RetSqlName("QPK")+""
	cQuery += " SET QPK_SITOP = '4'"
	cQuery += " WHERE QPK_FILIAL = '"+xFilial("QPK")+"' AND"
	cQuery += " QPK_LAUDO = '"+cFatLU+"' AND"	
	cQuery += " D_E_L_E_T_ <> '*'"
	
	TcSqlExec( cQuery )
	TcRefresh( RetSqlName("QPK") )
Else
	dbSeek(xFilial("QPK"))
	While QPK->(!Eof()) .And. QPK->QPK_FILIAL == xFilial("QPK")
		If QPK->QPK_LAUDO == cFatLU
			RecLock("QPK",.F.)
			QPK->QPK_SITOP := "4"		//Liberacao Urgente
			MsUnlock()
		Endif
		dbSelectArea("QPK")
	 	dbSkip()
	Enddo
Endif

Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ThreadQPT	³ Autor ³ Sandra Ribeiro Claudio       ³ 26.11.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gravação dos novos campos da QPT, inexistentes na versão 710³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ThreadQPT(lMigrador,lQuery,cEmp,cFil,cJobFile,cJobAux,nRecIni,nRecFim)

Local nHd1, cMens
Local nQPR_OP		:= 0
Local nQPK_LOTE		:= 0
Local nQPK_NUMSER	:= 0
Local cAliasQPT		:= "QPT"
Local cSeek 		:= ""
Local cQuery        := "" 
Local cChavAnt 		:= ""
Local cInstAnt 		:= ""
Local cRevIns  		:= ""
Local cTipoAnt 		:= ""
Local cRevTip  		:= ""
Local cValdaf	 	:= ""
Local cChavAtu 		:= ""
Local cInstAtu		:= ""
Local cRevIAtu 		:= ""
Local cTipoAtu 		:= ""
Local cRevTAtu 		:= "" 
Local cValdAn	 	:= ""
Local cDatMedi 		:= "" 
Local cRevGrv       := ""
Local lAux			:= .T.
Local lQIPMult		:= ( GetNewPar("MV_QIPMULT",1) > 1 )

Private __cInterNet

If lQuery
	If lQIPMult     //caso utilize mult thread
		// Apaga arquivo ja existente
		If File(cJobFile)
			fErase(cJobFile)
		EndIf
		
		// Criacao do arquivo de controle de jobs
		nHd1 := MSFCreate(cJobFile)
		
		// STATUS 1 - Iniciando execucao do Job
		PutGlbValue(cJobAux,"1")
		GlbUnLock()
		
		// Seta job para nao consumir licencas
		RpcSetType(3)
		
		// Seta job para empresa filial desejada
		RpcSetEnv(cEmp,cFil,,,"QIP")
		
		// STATUS 2 - Conexao efetuada com sucesso
		PutGlbValue(cJobAux,"2")
		GlbUnLock() 
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializando JOB ThreadQPT         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMens := OemToAnsi(STR0011)+"("+cJobAux+")"
	ProcLogAtu("MENSAGEM",cMens,cMens,"QIPUPDAT")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QPT - Inicio do Processamento    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QPT")
	dbSetOrder(1)
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		ProcRegua(Len(aRegQA1))
	Else	
		UpdSet01(QPT->(LastRec()))                      
	EndIf	
	
	QPT->(dbSetOrder(1))
	cAliasQPT	:= GetNextAlias()
	cQuery := "SELECT QPT.QPT_FILIAL ,QPT.QPT_CODMED, QPT.QPT_INSTR, QM2.QM2_REVINS, QM1.QM1_TIPO, "
	cQuery += "QM1.QM1_REVTIP, QPR.QPR_DTMEDI, QM2.QM2_VALDAF, QM2.QM2_VALDAN, QM1.QM1_DATREV "
	cQuery += "FROM "+RetSqlName("QPT") + " QPT "
	cQuery += "LEFT JOIN "+ RetSqlName("QPR")+ " QPR ON (QPR.QPR_FILIAL = QPT.QPT_FILIAL AND "
	cQuery += "QPR.QPR_CHAVE = QPT.QPT_CODMED) "
	cQuery += "LEFT JOIN "+ RetSqlName("QM2")+ " QM2 ON (QM2.QM2_FILIAL  = '" + xFilial("QM2") + "' AND "
	cQuery += "QM2.QM2_INSTR = QPT.QPT_INSTR AND QM2.QM2_VALDAF >= QPR.QPR_DTMEDI AND QM2.QM2_VALDAN >= QPR.QPR_DTMEDI "
	cQuery += "AND QM2.QM2_DATREV <= QPR.QPR_DTMEDI) "
	cQuery += "LEFT JOIN "+ RetSqlName("QM1")+ " QM1 ON (QM1.QM1_FILIAL  = QM2.QM2_FILIAL AND "
	cQuery += "QM1.QM1_TIPO = QM2.QM2_TIPO AND QM1.QM1_DATREV <= QPR.QPR_DTMEDI) "
	cQuery += "WHERE QPT.D_E_L_E_T_ = ' ' AND QPR.D_E_L_E_T_ = ' ' AND QM2.D_E_L_E_T_ = ' ' AND QM1.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY "+SqlOrder(" QPT_FILIAL,QPT_CODMED,QPT_INSTR, QM2_REVINS ")+" DESC "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQPT,.T.,.T.)
	aEval(QPT->(dbStruct()), {|x| If(x[2] <> "C" .And. FieldPos(x[1]) > 0, TcSetField(cAliasQPT,x[1],x[2],x[3],x[4]),Nil)})
	
	If  (cAliasQPT)->(!Eof())     
	    cChavAnt := (cAliasQPT)->QPT_CODMED
		cInstAnt := (cAliasQPT)->QPT_INSTR
		cRevIns  := (cAliasQPT)->QM2_REVINS
		cTipoAnt := (cAliasQPT)->QM1_TIPO
		cRevTip  := (cAliasQPT)->QM1_REVTIP
		cValdaf	 := (cAliasQPT)->QM2_VALDAF
		(cAliasQPT)->(dbSkip())
	EndIf
	
	
	While (cAliasQPT)->(!Eof())                                            
	    
		If (!Empty((cAliasQPT)->QM1_TIPO) .AND. !Empty((cAliasQPT)->QPT_INSTR))
			If QPT->(DbSeek(xFilial("QPT")+cChavAnt+cInstAnt) .AND. cChavAnt <> (cAliasQPT)->QPT_CODMED) //verifico se os registro têm chaves diferente  
				If Empty(QPT->QPT_TIPO)
					RecLock("QPT",.F.)          //Se encontrar o registro na QPT, gravo os campos não existentes anteriormente
						QPT->QPT_REVINS  := cRevIns
						QPT->QPT_TIPO    := cTipoAnt
						QPT->QPT_REVTIP  := cRevTip
					QPT->(MsUnlock())
				EndIf
			Else
				cChavAtu := (cAliasQPT)->QPT_CODMED
				cInstAtu := (cAliasQPT)->QPT_INSTR
				cRevIAtu := (cAliasQPT)->QM2_REVINS
				cTipoAtu := (cAliasQPT)->QM1_TIPO
				cRevTAtu := (cAliasQPT)->QM1_REVTIP 
				cValdAf	 := (cAliasQPT)->QM2_VALDAF 
				cValdAn	 := (cAliasQPT)->QM2_VALDAN
				cDatMedi := (cAliasQPT)->QPR_DTMEDI
				 
				If (cChavAtu == cChavAnt .AND. cInstAtu <> cInstAnt)  //chave igual e instrumentos diferentes
					If QPT->(DbSeek(xFilial("QPT")+cChavAnt+cInstAnt))
						If Empty(QPT->QPT_TIPO)
							RecLock("QPT",.F.)          //Se encontrar o registro na QPT, gravo os campos não existentes anteriormente
								QPT->QPT_REVINS  := cRevIns
								QPT->QPT_TIPO    := cTipoAnt
								QPT->QPT_REVTIP  := cRevTip
							QPT->(MsUnlock())
						EndIf
					EndIf
				ElseIf (cChavAtu == cChavAnt .AND. cInstAtu == cInstAnt)    //chave e instrumentos iguais
					While ((cChavAtu == cChavAnt .AND. cInstAtu == cInstAnt) .AND. lAux )
						If cRevIns > cRevIAtu
							cRevGrv := cRevIns
							lAux := .F.
						Else 
							cRevGrv := cRevIAtu
							lAux := .F.
						EndIf
					EndDo
					lAux := .T.
					If QPT->(DbSeek(xFilial("QPT")+cChavAnt+cInstAnt))
						If Empty(QPT->QPT_TIPO)
							RecLock("QPT",.F.)          //Se encontrar o registro na QPT, gravo os campos não existentes anteriormente
								QPT->QPT_REVINS  := cRevGrv
								QPT->QPT_TIPO    := cTipoAnt
								QPT->QPT_REVTIP  := cRevTip
							QPT->(MsUnlock())
						EndIf
					EndIf					
				ElseIf (cChavAtu == cChavAnt .AND. cInstAtu == cInstAnt .AND. cRevIAtu == cRevIns)  //tratamento para a primeira linha da tabela
					RecLock("QPT",.T.)
						QPT->QPT_FILIAL  := xFilial("QPT")
						QPT->QPT_CODMED  := cChavAnt
						QPT->QPT_INSTR   := cInstAnt
						QPT->QPT_REVINS  := cRevIns
						QPT->QPT_TIPO    := cTipoAnt
						QPT->QPT_REVTIP  := cRevTip
					QPT->(MsUnlock())
				EndIf	 	
			EndIf 
		EndIf     
	    
		// guardo o Atual
	    cChavAnt := (cAliasQPT)->QPT_CODMED
		cInstAnt := (cAliasQPT)->QPT_INSTR
		cRevIns  := (cAliasQPT)->QM2_REVINS
		cTipoAnt := (cAliasQPT)->QM1_TIPO
		cRevTip  := (cAliasQPT)->QM1_REVTIP
		(cAliasQPT)->(dbSkip())
	  
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0023) //"Atualizando Instrumentos das Mediçõess..."
		Else		
			UpdInc01(STR0023,.T.) //"Atualizando Instrumentos das Mediçõess..."
		EndIf
	EndDo

	// Atualizacao do ultimo registro		
	If QPT->(DbSeek(xFilial("QPT")+cChavAnt+cInstAnt))
		If Empty(QPT->QPT_TIPO)
			RecLock("QPT",.F.)
				QPT->QPT_REVINS  := cRevIns
				QPT->QPT_TIPO    := cTipoAnt
				QPT->QPT_REVTIP  := cRevTip
			QPT->(MsUnlock())
		EndIf
	EndIf
	           
	(cAliasQPT)->(dbCloseArea())
	
	If lQIPMult     //caso utilize mult thread
		PutGlbValue(cJobAux,"3")
		GlbUnLock()
		
		RpcClearEnv()
			
		// Fecha arquivo de controle de semaforo
		FClose(nHd1)
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ QPT - Inicio do Processamento    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QPT")
	dbSetOrder(1)
	If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
		ProcRegua(Len(aRegQA1))
	Else
		UpdSet01(QPT->(LastRec()))
	EndIf
	
	dbSelectArea("QPT")
	dbSelectArea("QPR")
	dbSelectArea("QM2")
	dbSelectArea("QM1")
	
	QPT->(dbSetOrder(1))
	QPR->(dbSetOrder(4))
	QM2->(dbSetOrder(1))
	QM1->(dbSetOrder(1))
	
	QPT->(dbSeek(xFilial("QPT")))
	
	While QPT->(!Eof())
		If !Empty(QPT->QPT_INSTR)
			
			QPR->(dbSeek(xFilial("QPR")+QPT->QPT_CODMED))
						
			QM2->(dbSeek(xFilial("QM2")+QPT->QPT_INSTR))
			While QM2->(!Eof()) 
				If QM2->QM2_INSTR == QPT->QPT_INSTR  .And. QM2->QM2_VALDAF >= QPR->QPR_DTMEDI .And. QM2->QM2_VALDAN <= QPR->QPR_DTMEDI
					Exit
				EndIf
				QM2->(dbSkip())
			EndDo
			
			QM1->(dbSeek(xFilial("QM1")+QM2->QM2_TIPO))
			While QM1->(!Eof())
				If QM1->QM1_TIPO == QM2->QM2_TIPO .And. QM1->QM1_DATREV <= QPR->QPR_DTMEDI
					Exit
				EndIf
				QM1->(dbSkip())
			EndDo
			
			If !Empty(QM2->QM2_INSTR) .And. !Empty(QM1->QM1_TIPO)
				If Empty(QPT->QPT_TIPO)
					RecLock("QPT",.F.)
						QPT->QPT_REVINS  := QM2->QM2_REVINS
						QPT->QPT_TIPO    := QM1->QM1_TIPO
						QPT->QPT_REVTIP  := QM1->QM1_REVTIP
					QPT->(MsUnlock())
				EndIf
			EndIf
		EndIf
		
		QPT->(dbSkip())	
		
		If lMigrador //Indica a Atualizacao a partir do Migrador para a Versao DOS
			IncProc(STR0023) //"Atualizando Instrumentos das Mediçõess..."
		Else		
			UpdInc01(STR0023,.T.) //"Atualizando Instrumentos das Mediçõess..."
		EndIf
	EndDo
EndIf

Return NIL