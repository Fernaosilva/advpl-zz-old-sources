#INCLUDE "PROTHEUS.CH"
#INCLUDE "OMSXFUN.CH"

Static nTipoOper := OsVlEntCom()
Static aNfsRatPes:= {}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSAVALDAI ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de gravacao de itens do arquivo DAI                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Alias da origem do SC9                                ³±±
±±³          ³ExpC2: Numero da Carga                                       ³±±
±±³          ³ExpC3: Sequencia da Carga                                    ³±±
±±³          ³ExpN2: Evento da Carga                                       ³±±
±±³          ³       1 - Inclui no DAI                                     ³±±
±±³          ³       2 - Estorna DAI e atualiza DAK (SC9)                  ³±±
±±³          ³       3 - Estorna DAI e atualiza DAK (SD2)                  ³±±
±±³          ³       4 - Exclui cabecalho da carga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo gravar os dados do arquivo DAI ³±±
±±³          ³e DAK partindo do SC9 para inclusao ou do SD2 para exclusao  ³±±
±±³          ³de notas                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsAvalDAI(cAlias,nEvento,aRotas,lDelDAK,aCargaAnt,cFilCar,oMdl)
Static cFilCar  := xFilial("DAK")
Local aArea     := GetArea()
Local aAreaDAK  := DAK->(GetArea())
Local aAreaDAI  := DAI->(GetArea())
Local aAreaSC9  := SC9->(GetArea())
Local nPeso     := 0
Local nPesoProd := 0
Local nCapVol   := 0
Local nCapArm   := 0
Local cCarga    := SC9->C9_CARGA
Local cSeqCar   := SC9->C9_SEQCAR
Local cPedido   := SC9->C9_PEDIDO
Local cItem     := SC9->C9_ITEM
Local cSequen   := SC9->C9_SEQUEN
Local cFilPV    := "" 
Local cAliasDAI := "DAI"
Local cAliasDAK := "DAK"
Local lQuery    := .F.
Local lAlocVei  := SuperGetMv("MV_ALOCVEI",.F.,.T.)
Local nX        := 0
Local nRecSF2   := 0
Local aRecDAN   := {}
Local cSeekDAN  := ""
Local aRecSDB   := {}
Local cSeekSDB  := ""
Local cCliente  := ""
Local cLoja     := ""
Local cSeek     := ""
Local nValor    := 0
Local cIdent    := ""
Local lFreteEmb := .F.
Local lRet      := .T.
Local lOSAVDAI  := ExistBlock("OSAVDAI")
Local lOMSXEST  := ExistBlock("OMSXEST")

#IFDEF TOP
	Local cQuery   := ""
	Local aStruDAI := DAI->(dbStruct())
#ENDIF

DEFAULT cAlias    := "DAI"
DEFAULT aRotas    := Array(15)
DEFAULT lDelDAK   := .T.
DEFAULT aCargaAnt := {}
DEFAULT cFilCar   := xFilial("DAK")
Default oMdl      := Nil

//-- Ponto de entrada antes da gravacao de itens do arquivo DAI
If lOSAVDAI
	lRet := ExecBlock("OSAVDAI",.F.,.F.,{nEvento})
	If  Valtype(lRet) != "L" 
		lRet := .T.
	EndIf
EndIf

If lRet
	Do Case
		Case nEvento == 1
	
			cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SC9"))
	
			DbSelectArea("SB1")
			DbSetOrder(1)
			If	MsSeek(OsFilial("SB1",cFilPV)+SC9->C9_PRODUTO)
				//-- Calculo peso do item do pedido
				nPesoProd := OsPesoProd(SC9->C9_PRODUTO)
				nPeso     := (nPesoProd * SC9->C9_QTDLIB)
				//-- Calcula capacidade volumetrica
				nCapArm   := OsPrCapArm(SB1->B1_COD,cFilPv)
				nCapVol   := (nCapArm   * SC9->C9_QTDLIB)
				//-- Acumula valores do DAI correspondente ao SC9
				RecLock("DAI")
					DAI->DAI_PESO   += nPeso
					DAI->DAI_CAPVOL += nCapVol
				MsUnlock()
				//-- Inclui Novo valor no DAK
				OsAvalDAK("DAK",1,aRotas,cFilCar)
			EndIf
		Case nEvento == 2
	
			//-- Array com os dados da roteirizacao	
			AAdd(aRotas, DAI->DAI_ROTEIR)	//   [01] Codigo da Rota
			AAdd(aRotas, DAI->DAI_PERCUR)	//   [02] Codigo da Zona
			AAdd(aRotas, DAI->DAI_ROTA)		//   [03] Codigo do Setor
			AAdd(aRotas, Nil)				//   [04] Motorista
			AAdd(aRotas, Nil)				//   [05] Caminhao
			AAdd(aRotas, Nil)				//   [06] Ajudante 1
			AAdd(aRotas, Nil)				//   [07] Ajudante 2
			AAdd(aRotas, Nil)				//   [08] Ajudante 3
			AAdd(aRotas, DAI->DAI_CHEGAD)	//   [09] Hora chegada
			AAdd(aRotas, DAI->DAI_TMSERV)	//   [10] Time Service
			AAdd(aRotas, DAI->DAI_DTCHEG)	//   [11] Data chegada
			AAdd(aRotas, DAI->DAI_DTSAID)	//   [12] Data saida
			AAdd(aRotas, Nil)				//   [13] Hora de inicio de entrega
			AAdd(aRotas, Nil)				//   [14] Valor do Frete (DAI_VALFRE)*
			AAdd(aRotas, Nil)				//   [15] Frete Autonomo (DAI_FREAUT)*
	
			cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SC9"))
	
			DbSelectArea("SB1")
			DbSetOrder(1)
			If	MsSeek(OsFilial("SB1",cFilPV)+SC9->C9_PRODUTO)
				//-- Calculo peso do item do pedido
				nPesoProd := OsPesoProd(SC9->C9_PRODUTO)
				nPeso     := (nPesoProd * SC9->C9_QTDLIB)
				//-- Calcula capacidade volumetrica
				nCapArm   := OsPrCapArm(SC9->C9_PRODUTO,cFilPv)
				nCapVol   := nCapArm * SC9->C9_QTDLIB
				//-- Retira valores do DAI correspondente ao SC9 excluido
				RecLock("DAI",.F.)
					DAI->DAI_CAPVOL -= nCapVol
					DAI->DAI_PESO   -= nPeso
				MsUnlock()
				//-- Estorna o acumulado do DAK
				OsAvalDAK("DAK",2,,cFilCar)
				//-- Estorna o SC9 da carga atual
				RecLock("SC9",.F.)
					SC9->C9_CARGA   := ""
					SC9->C9_SEQCAR  := ""
					SC9->C9_SEQENT  := ""
				MsUnLock()
	
				If !OsHasSc9(cCarga,cSeqCar,cFilPV,SC9->C9_PEDIDO)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Estorna o frete do pedido de venda                                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If	lFreteEmb
						OmsFretPV(cCarga,cSeqCar,2)
					EndIf
	
					RecLock("DAI",.F.)
						dbDelete()
					Msunlock()
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rateia o frete do pedido de venda                                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If	lFreteEmb
						DbSelectArea("DAS")
						DbSetOrder(1)
						If	MsSeek(xFilial("DAS")+cCarga+cSeqCar)
							OmsRatFre(cCarga,cSeqCar,Val(DAS->DAS_RATFRE),DAS->DAS_VALFRE,DAS->DAS_FREAUT)
						EndIf
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Exclui unitizacao pois a mesma nao corresponde mais a original        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					OsDelUnt(cCarga,cSeqCar,cPedido,cItem,cSequen)
	
					DbSelectArea("DAK")
					DbSetOrder(1)
					If	MsSeek(cFilCar+cCarga+cSeqCar)
						RecLock("DAK")
							DAK->DAK_PTOENT := OsPtoEntr(cCarga,cSeqCar,cFilCar)
						MsUnlock()
					EndIf
	
					//-- PE apos o estorno do item da Carga (DAK)
					If lOMSXEST
						ExecBlock("OMSXEST",.F.,.F.,{"DAI",cCarga,cSeqCar})
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Deleta DAK caso nao exista mais DAI e DAH                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("DAI")
					DbSetOrder(1)
					If !MsSeek(cFilCar+cCarga+cSeqCar)
	
						DbSelectArea("DAH")
						DbSetOrder(1)
						If !MsSeek(cFilCar+cCarga+cSeqCar)
	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Retira a reserva do veiculo                                           ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
							If	lAlocVei
								OsVAgenda(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_CAMINH,2)
							EndIf
	
							If	lDelDAK
								DbSelectArea("DAK")
								DbSetOrder(1)
								If	MsSeek(cFilCar+cCarga+cSeqCar)
									DbSelectArea("SF2")
									DbSetOrder(5)
									cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SF2"))
									If	MsSeek(OsFilial("SF2",cFilPV)+cCarga+cSeqCar)
										While SF2->(!Eof()) .And. SF2->F2_FILIAL+SF2->F2_CARGA+SF2->F2_SEQCAR == ;
												OsFilial("SF2",cFilPV)+cCarga+cSeqCar
											DbSelectArea("SF2")
											dbSkip()
											nRecSF2 := SF2->(Recno())
											dbSkip(-1)
	
											RecLock("SF2")
											SF2->F2_CARGA  := ""
											SF2->F2_SEQCAR := ""
											MsUnLock()
											SF2->(FkCommit())
	
											DbSelectArea("SF2")
											dbGoTo(nRecSF2)
										EndDo
									EndIf
	
									//--Exclui os relacionamentos do Frete Embarcador
									If lFreteEmb
										OMDelFrt(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_IDENT,DAK->DAK_CAMINH,DAK->DAK_MOTORI)
									EndIf
	                        
									If IsInCallStack('Ma461Estor') .and. FindFunction("MaEnvEAI")										
										oMdl:= MaEnvEAI(,,5,"OMSA200",,,.F.,.T.) 										
									EndIf
	
									Reclock("DAK")
									dbDelete()
									MsUnlock()
									
									If IsInCallStack('Ma461Estor') .and. FindFunction("MaEnvEAI")
										MaEnvEAI(,,5,"OMSA200",,,.T.,.F.,oMdl) 
									EndIf
									
									//-- PE apos o estorno da Carga (DAK)
									If lOMSXEST
										ExecBlock("OMSXEST",.F.,.F.,{"DAK",cCarga,cSeqCar})
									EndIf
								EndIf
							EndIf
						EndIf
					Else
						//-- se estornou DAI atualiza DAK_FEZNF
						OsAvalDAK("SC9",7,,cFilCar)
					EndIf
				Else
					//-- se estornou item do pedido atualiza DAK_FEZNF
					OsAvalDAK("SC9",7,,cFilCar)
				EndIf
			EndIf
	
		Case nEvento == 3

			cFilPv  := IIf(nTipoOper<>1,SD2->D2_FILIAL,xFilial("SD2"))
			cFilCar := OsFilOpe(SF2->F2_CARGA,SF2->F2_SEQCAR,SF2->F2_SEQENT,SF2->F2_CLIENTE,SF2->F2_LOJA,SD2->D2_PEDIDO)

			nCapArm := OsPrCapArm(SD2->D2_COD,cFilPv)
			DbSelectArea("SB1")
			DbSetOrder(1)
			If	MsSeek(OsFilial("SB1",cFilPV)+SD2->D2_COD)
				//-- Verifica se existe algum item do pedido na carga, caso nao exista deleta o DAI
				#IFDEF TOP
					If	TcSrvType() <> "AS/400"
						lQuery    := .T.
						cAliasDAI := "QRYDAI"
						cQuery := "SELECT DAI.*,DAI.R_E_C_N_O_ RECDAI ,DAK.*, DAK.R_E_C_N_O_ RECDAK FROM "
						cQuery += RetSqlName("DAI")+ " DAI, "
						cQuery += RetSqlName("DAK")+ " DAK "
						cQuery += " WHERE "
						cQuery += "DAI_FILIAL = '"+OsFilial("DAI",cFilCar)+"' AND "
						cQuery += "DAI_CLIENT = '"+SD2->D2_CLIENTE+"' AND "
						cQuery += "DAI_LOJA   = '"+SD2->D2_LOJA   +"' AND "
						cQuery += "DAI_PEDIDO = '"+SD2->D2_PEDIDO +"' AND "
						cQuery += "DAI_COD    = '"+SF2->F2_CARGA  +"' AND "
						cQuery += "DAI_SEQCAR = '"+SF2->F2_SEQCAR +"' AND "
						cQuery += "DAI.D_E_L_E_T_ = ' ' AND "
						cQuery += "DAK_FILIAL = '"+OsFilial("DAK",cFilCar)+"' AND "
						cQuery += "DAK_COD    = DAI.DAI_COD AND "
						cQuery += "DAK_SEQCAR = DAI_SEQCAR AND "
						cQuery += "DAK.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAI,.T.,.T.)
						For nX := 1 To Len(aStruDAI)
							If aStruDAI[nX][2]!="C"
								TcSetField(cAliasDAI,aStruDAI[nX][1],aStruDAI[nX][2],aStruDAI[nX][3],aStruDAI[nX][4])
							EndIf
						Next nX

					Else
				#ENDIF

						cAliasDAI := "DAI"

						DbSelectArea("DAI")
						DbSetOrder(5)
						MsSeek(OsFilial("DAI",cFilCar)+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_PEDIDO+SF2->F2_CARGA+SF2->F2_SEQCAR)

						DbSelectArea("DAK")
						DbSetOrder(1)
						MsSeek(OsFilial("DAI",cFilCar)+(cAliasDAI)->DAI_COD+(cAliasDAI)->DAI_SEQCAR)

				#IFDEF TOP
					EndIf
				#ENDIF

				AAdd(aRotas, (cAliasDAI)->DAI_ROTEIR)
				AAdd(aRotas, (cAliasDAI)->DAI_PERCUR)
				AAdd(aRotas, (cAliasDAI)->DAI_ROTA  )
				AAdd(aRotas, (cAliasDAK)->DAK_CAMINH)
				AAdd(aRotas, (cAliasDAK)->DAK_MOTORI)
				AAdd(aRotas, (cAliasDAK)->DAK_AJUDA1)
				AAdd(aRotas, (cAliasDAK)->DAK_AJUDA2)
				AAdd(aRotas, (cAliasDAK)->DAK_AJUDA3)
				AAdd(aRotas, (cAliasDAI)->DAI_CHEGAD)
				AAdd(aRotas, (cAliasDAI)->DAI_TMSERV)
				AAdd(aRotas, (cAliasDAI)->DAI_DTCHEG)
				AAdd(aRotas, (cAliasDAI)->DAI_DTSAID)
				AAdd(aRotas, (cAliasDAK)->DAK_HRSTAR)
				If	DAI->(FieldPos("DAI_VALFRE")) > 0 .And. DAI->(FieldPos("DAI_FREAUT")) > 0
					AAdd(aRotas, (cAliasDAI)->DAI_VALFRE)
					AAdd(aRotas, (cAliasDAI)->DAI_FREAUT)
				EndIf

				//-- Estorna o frete do pedido de venda
				If	lFreteEmb
					OmsFretPV((cAliasDAK)->DAK_COD,(cAliasDAK)->DAK_SEQCAR,2)
				EndIf

				While (cAliasDAI)->(!Eof()) .And. OsFilial("DAI",cFilCar) == (cAliasDAI)->DAI_FILIAL .And.;
					SD2->D2_CLIENTE == (cAliasDAI)->DAI_CLIENT .And.;
					SD2->D2_LOJA    == (cAliasDAI)->DAI_LOJA   .And.;
					SD2->D2_PEDIDO  == (cAliasDAI)->DAI_PEDIDO .And.;
					SF2->F2_CARGA   == (cAliasDAI)->DAI_COD    .And.;
					SF2->F2_SEQCAR  == (cAliasDAI)->DAI_SEQCAR

					If	nTipoOper == 1 .Or. (cAliasDAI)->DAI_FILPV == cFilPv

						//-- Calculo peso do item do pedido
						nPesoProd := OsPesoProd(SB1->B1_COD)
						nPeso     := (nPesoProd * SD2->D2_QUANT)
						//-- Calcula capacidade volumetrica
						nCapVol := nCapArm * SD2->D2_QUANT
						If	lQuery
							DAI->(MsGoto((cAliasDAI)->RECDAI))
							DAK->(MsGoto((cAliasDAI)->RECDAK))
						EndIf
						//-- Retira valores do DAI correspondente ao SC9 excluido
						RecLock("DAI",.F.)
							DAI->DAI_CAPVOL -= nCapVol
							DAI->DAI_PESO   -= nPeso
						MsUnlock()
						//-- Exclui o acumulado do DAK
						OsAvalDAK("DAK",8,aRotas,cFilcar)
						If !OsHasSc9(SF2->F2_CARGA,SF2->F2_SEQCAR,cFilPv,SD2->D2_PEDIDO)
							RecLock("DAI",.F.)
							dbDelete()
							Msunlock()

							//-- Exclui unitizacao pois a mesma nao corresponde mais a original
							OsDelUnt(SF2->F2_CARGA,SF2->F2_SEQCAR,,,,cFilCar)

							RecLock("DAK")
								DAK->DAK_PTOENT := OsPtoEntr(cCarga,cSeqCar,cFilCar)
							MsUnlock()

							//-- Template DCL-EST - Estorno de Cargas com Compartimentos/Lacres associados.
							If ExistTemplate("OMSXEST")
								ExecTemplate("OMSXEST",.F.,.F.,{"DAI",cCarga,cSeqCar,SD2->D2_PEDIDO,SD2->D2_COD})
							EndIf
							//-- PE apos o estorno do item da Carga (DAK) na exclusao da Fatura
							If lOMSXEST
								ExecBlock("OMSXEST",.F.,.F.,{"DAI",cCarga,cSeqCar})
							EndIf
						EndIf
					EndIf

					DbSelectArea(cAliasDAI)
					dbSkip()

				EndDo
				If	lFreteEmb
					//-- Rateia o frete do pedido de venda
					DbSelectArea("DAS")
					DbSetOrder(1)
					If	MsSeek(OsFilial("DAS",cFilCar)+SF2->F2_CARGA+SF2->F2_SEQCAR)
						OmsRatFre(SF2->F2_CARGA,SF2->F2_SEQCAR,Val(DAS->DAS_RATFRE),DAS->DAS_VALFRE,DAS->DAS_FREAUT)
					EndIf
				EndIf
				//-- Deleta DAK caso nao exista mais DAI
				If	lDelDAK
					DbSelectArea("DAI")
					DbSetOrder(1)
					If !MsSeek(OsFilial("DAI",cFilCar)+SF2->F2_CARGA+SF2->F2_SEQCAR)

						SF2->(FkCommit())

						//-- Estorna SDB com Carga referente a esta movimentacao
						aRecSDB := {}
						DbSelectArea('SDB')
						DbSetOrder(14) //-- DB_FILIAL+DB_CARGA+DB_SEQCAR+DB_SERVIC+DB_TAREFA+DB_ATIVID
						If	MsSeek(cSeekSDB:=xFilial('SDB')+SF2->F2_CARGA+SF2->F2_SEQCAR, .F.)
							Do While !Eof() .And. cSeekSDB == DB_FILIAL+DB_CARGA+DB_SEQCAR 
								AAdd(aRecSDB, Recno())
								dbSkip()
							EndDo
						EndIf
						For nX := 1 to Len(aRecSDB)
							dbGoTo(aRecSDB[nX])
							RecLock('SDB', .F.)
							Replace DB_CARGA  With CriaVar('DB_CARGA' , .F.)
							Replace DB_SEQCAR With CriaVar('DB_SEQCAR', .F.)
							Replace DB_UNITIZ With CriaVar('DB_UNITIZ', .F.)
							MsUnlock()
						Next nX

						//-- Deleta DAN com Carga referente a esta movimentacao
						aRecDAN := {}
						DbSelectArea('DAN')
						DbSetOrder(2) //-- DAN_FILIAL+DAN_CODCAR+DAN_SEQCAR+DAN_CODVEI
						If	MsSeek(cSeekDAN:=OsFilial("DAN",cFilCar)+SF2->F2_CARGA+SF2->F2_SEQCAR, .F.)
							Do While !Eof() .And. cSeekDAN == DAN_FILIAL+DAN_CODCAR+DAN_SEQCAR
								AAdd(aRecDAN, Recno())
								dbSkip()
							EndDo
						EndIf
						For nX := 1 to Len(aRecDAN)
							dbGoTo(aRecDAN[nX])
							RecLock('DAN', .F.)
							dbDelete()
							MsUnlock()
						Next nX

						DbSelectArea("DAK")
						DbSetOrder(1)
						If	MsSeek(OsFilial("DAK",cFilCar)+SF2->F2_CARGA+SF2->F2_SEQCAR)
							//--Excluir relacionamentos do Frete Embarcador
							If	lFreteEmb
								OMDelFrt(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_IDENT,DAK->DAK_CAMINH,DAK->DAK_MOTORI)
							EndIf
							Reclock("DAK")
							dbDelete()
							MsUnlock()

							If FindFunction("MaEnvEAI")
								oMdl:= MaEnvEAI(,,5,"OMSA200",,,.F.)
							EndIf
							//-- PE apos o estorno da Carga (DAK) na exclusao da Fatura
							If lOMSXEST
								ExecBlock("OMSXEST",.F.,.F.,{"DAK",cCarga,cSeqCar})
							EndIf

						EndIf
					EndIf
				EndIf
			EndIf

		Case nEvento == 4
	
			DbSelectArea("DAI")
			DbSetOrder(1)
			If !MsSeek(OsFilial("DAI",cFilCar)+SF2->F2_CARGA+SF2->F2_SEQCAR)
	
				SF2->(FkCommit())
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Estorna SDB com Carga referente a esta movimentacao                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRecSDB := {}
				DbSelectArea("SDB")
				DbSetOrder(14) //-- DB_FILIAL+DB_CARGA+DB_SEQCAR+DB_SERVIC+DB_TAREFA+DB_ATIVID
				If MsSeek(cSeekSDB:=xFilial("SDB")+SF2->F2_CARGA+SF2->F2_SEQCAR, .F.)
					Do While !Eof() .And. cSeekSDB == DB_FILIAL+DB_CARGA+DB_SEQCAR
						AAdd(aRecSDB, Recno())
						dbSkip()
					EndDo
				EndIf
				For nX := 1 to Len(aRecSDB)
					dbGoTo(aRecSDB[nX])
					RecLock('SDB', .F.)
						Replace DB_CARGA  With CriaVar('DB_CARGA' , .F.)
						Replace DB_SEQCAR With CriaVar('DB_SEQCAR', .F.)
						Replace DB_UNITIZ With CriaVar('DB_UNITIZ', .F.)
					MsUnlock()
				Next nX
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Deleta DAN com Carga referente a esta movimentacao                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRecDAN := {}
				DbSelectArea('DAN')
				DbSetOrder(2) //-- DAN_FILIAL+DAN_CODCAR+DAN_SEQCAR+DAN_CODVEI
				If MsSeek(cSeekDAN:=OsFilial("DAN",cFilCar)+SF2->F2_CARGA+SF2->F2_SEQCAR, .F.)
					Do While !Eof() .And. cSeekDAN == DAN_FILIAL+DAN_CODCAR+DAN_SEQCAR
						AAdd(aRecDAN, Recno())
						dbSkip()
					EndDo
				EndIf
				For nX := 1 to Len(aRecDAN)
					dbGoTo(aRecDAN[nX])
					RecLock('DAN', .F.)
					dbDelete()
					MsUnlock()
				Next nX
	
				DbSelectArea("DAK")
				DbSetOrder(1)
				If MsSeek(OsFilial("DAK",cFilCar)+SF2->F2_CARGA+SF2->F2_SEQCAR)
					//--Excluir relacionamentos do Frete Embarcador
					If lFreteEmb
						OMDelFrt(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_IDENT,DAK->DAK_CAMINH,DAK->DAK_MOTORI)
					EndIf
					
					//--Caso integração GFE x Protheus ativa
					//--Exclui o romaneio
					OMSA200IPG(5,,,.T.)
					
					Reclock("DAK")
					dbDelete()
					MsUnlock()
					If FindFunction("MaEnvEAI")	
						oMdl:= MaEnvEAI(,,5,"OMSA200",,,.F.)
					EndIf
					
					//-- PE apos o estorno da Carga (DAK) na exclusao da Fatura
					If lOMSXEST
						ExecBlock("OMSXEST",.F.,.F.,{"DAK",SF2->F2_CARGA,SF2->F2_SEQCAR})
					EndIf
				EndIf
			EndIf
	
		Case nEvento == 5
	
			If Len(aCargaAnt) > 0
	
				//--Pesquisa o item anterior, e tira o vinculo com
				//--o pedido que nao estara mais naquela carga, uma nota
				//--pode estar em varios DAI's, por isso o Loop
				DAI->(DbSetOrder(1))
				DAI->(dbGoTo(aCargaAnt[7]))
				If DAI->(FieldPos("DAI_FILPV")) > 0
					cFilPv := DAI->DAI_FILPV
				EndIf
				cCliente := DAI->DAI_CLIENT
				cLoja    := DAI->DAI_LOJA
				cPedido  := DAI->DAI_PEDIDO
				nPeso    := DAI->DAI_PESO
				nCapVol  := DAI->DAI_CAPVOL
				RecLock("DAI",.F.)
				DAI->DAI_NFISCA := ""
				DAI->DAI_SERIE  := ""
				DAI->(MsUnlock())
	
				//--Calcula o Valor atraves da Nota Fiscal
				SD2->(DbSetOrder(3))
				If SD2->(DbSeek(cSeek := xFilial("SD2")+aCargaAnt[3]+aCargaAnt[4]))
					While SD2->(!Eof() .And. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE == cSeek)
						nValor += (SD2->D2_PRCVEN * SD2->D2_QUANT)
						SD2->(dbSkip())
					EndDo
				EndIf
	
				//Criar o novo DAI, para a nova carga
				RecLock("DAI",.T.)
				DAI->DAI_FILIAL  := xFilial("DAI")
				DAI->DAI_COD     := aCargaAnt[5]
				DAI->DAI_SEQCAR  := aCargaAnt[6]
				DAI->DAI_SEQUEN  := OsSeqEnt(aCargaAnt[5],aCargaAnt[6],cPedido)
				DAI->DAI_PEDIDO  := cPedido
				If DAI->(FieldPos("DAI_FILPV")) > 0
					DAI->DAI_FILPV := cFilPv
				EndIf
				DAI->DAI_NFISCA  := aCargaAnt[3] //Nota Anterior no Novo DAI
				DAI->DAI_SERIE   := aCargaAnt[4] //Serie Anterior no Novo DAI
				DAI->DAI_CLIENT  := cCliente
				DAI->DAI_LOJA    := cLoja
				DAI->DAI_ROTEIR  := aRotas[1]
				DAI->DAI_PERCUR  := aRotas[2]
				DAI->DAI_ROTA    := aRotas[3]
				DAI->DAI_SEQROT  := Space(6)
				DAI->DAI_DATA    := dDataBase
				DAI->DAI_HORA    := Time()
				DAI->DAI_CARORI  := "CARGA"
				DAI->DAI_PESO    := nPeso
				DAI->DAI_CAPVOL  := nCapVol
				DAI->DAI_CHEGAD  := aRotas[9]
				DAI->DAI_TMSERV  := aRotas[10]
				DAI->DAI_DTCHEG  := aRotas[11]
				DAI->DAI_DTSAID  := aRotas[12]
				DAI->(Msunlock())
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Acumula a carga no DAK com peso e volume                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DAK->(DbSetOrder(1))
				If DAK->(DbSeek(xFilial("DAK")+aCargaAnt[5]+aCargaAnt[6]))
					RecLock("DAK",.F.)
					cIdent          := DAK->DAK_IDENT
					DAK->DAK_PESO   += nPeso
					DAK->DAK_CAPVOL += nCapVol
					DAK->DAK_VALOR  += nValor
					DAK->DAK_PTOENT := OsPtoEntr(aCargaAnt[5],aCargaAnt[6])
					DAK->DAK_FEZNF  := "1" //Gravar como Faturado
					DAK->(MsUnlock())
				EndIf
	
				//Grava o codigo da nova carga na nota fiscal
				SF2->(DbSetOrder(1))
				If SF2->(DbSeek(xFilial("SF2")+aCargaAnt[3]+aCargaAnt[4]))
					RecLock("SF2",.F.)
					SF2->F2_CARGA  := aCargaAnt[5]
					SF2->F2_SEQCAR := aCargaAnt[6]
					SF2->(MsUnlock())
				EndIf
			EndIf
			If	lFreteEmb
				//-- Atualizar o DFI da carga antiga ao apontar ocorrencias
				OMSAtuCar(aCargaAnt[1],aCargaAnt[2],,,,,,,4)
				//Criar o novo DFI para a carga de reentrega
				OMSAtuCar(aCargaAnt[5],aCargaAnt[6],cIdent,nCapVol,nPeso,nValor,DAK->DAK_DATA,,1)
			EndIf
	EndCase
EndIf

If lQuery
	DbSelectArea(cAliasDAI)
	dbCloseArea()
	DbSelectArea("DAI")
EndIf

RestArea( aAreaDAK )
RestArea( aAreaDAI )
RestArea( aAreaSC9 )
RestArea( aArea    )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSAVALDAK ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de analise do DAK                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Alias da origem do SC9                                ³±±
±±³          ³ExpN2: Evento da Carga                                       ³±±
±±³          ³       1 - Inclui no DAK                                     ³±±
±±³          ³       2 - Exclui no DAK                                     ³±±
±±³          ³       3 - Flag de Unitizacao                                ³±±
±±³          ³       4 - Estorna Unitizacao                                ³±±
±±³          ³       5 - Flag de Retorno de Carga                          ³±±
±±³          ³       6 - Estorna Retorno de Carga                          ³±±
±±³          ³       7 - Flag de Faturamento da Carga                      ³±±
±±³          ³       8 - Exclusao da nota fiscal de saida                  ³±±
±±³          ³       9 - Flag de Prestacao de Contas Conferido             ³±±
±±³          ³      10 - Flag de Prestacao de Contas Conferido e finalizado³±±
±±³          ³      11 - Flag de Bloqueio de carga                         ³±±
±±³          ³      12 - Flag de estorno do bloqueio de carga              ³±±
±±³          ³      13 - Estorno da baixa do titulo no Financeiro          ³±±
±±³          ³      14 - Baixa do titulo no Financeiro                     ³±±
±±³          ³ExpL3: Array com os dados da roteirizacao (OPC)              ³±±
±±³          ³       [1] Codigo da Rota                                    ³±±
±±³          ³       [2] Codigo da Zona                                    ³±±
±±³          ³       [3] Codigo do Setor                                   ³±±
±±³          ³       [4] Motorista                                         ³±±
±±³          ³       [5] Caminhao                                          ³±±
±±³          ³       [6] Ajudante 1                                        ³±±
±±³          ³       [7] Ajudante 2                                        ³±±
±±³          ³       [8] Ajudante 3                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo gravar os dados do arquivo DAI ³±±
±±³          ³e DAK partindo do SC9 para inclusao ou do SD2 para exclusao  ³±±
±±³          ³de notas                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsAvalDAK(cAlias,nEvento,aRotas,cFilCar,lRemito)
Local aArea     := GetArea()
Local aAreaDAK  := DAK->(GetArea())
Local aAreaDAI  := DAI->(GetArea())
Local aAreaSC9  := SC9->(GetArea())
Local aAreaSF2  := SF2->(GetArea())
Local aRecDBN   := {}
Local aRecDAK   := {}
Local aRecDCF   := {}
Local cCodUni   := ""
Local cAliasSC9 := "SC9"
Local cAliasDBN := "DBN"
Local cAliasSE1 := "SE1"
Local cFilPv    := ""
Local cPrefixo  := ""
Local lQuery    := .F.
Local lFezNf    := .F.
Local lTitAb    := .F.
Local lAlocVei  := SuperGetMv("MV_ALOCVEI",.F.,.T.)
Local lIntDL    := IntDL()
Local nCapArm   := 0
Local nPeso     := 0
Local nPesoProd := 0
Local nCapVol   := 0
Local nVlEntcom := 0
Local nX        := 0
Local lFreteEmb := .F.
Local cIdDCF    := ""

#IFDEF TOP
	Local cQuery    := ""
#ENDIF

DEFAULT cAlias  := "DAK"
DEFAULT aRotas  := Array(15)
DEFAULT cFilCar := xFilial("DAK")
DEFAULT lRemito	:= .F.

nVlEntcom := OsVlEntCom(cFilCar)
cFilPv    := IIf(nVlEntCom<>1,DAI->DAI_FILPV,xFilial("SC9"))
//-- Calculo peso do item do pedido
nPesoProd := OsPesoProd(SC9->C9_PRODUTO)
nPeso     := (nPesoProd * SC9->C9_QTDLIB)
//-- Calcula capacidade volumetrica
nCapArm   := OsPrCapArm(SB1->B1_COD,cFilPv)
nCapVol   := (nCapArm * SC9->C9_QTDLIB)

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao ou aucumulador do DAK                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nEvento == 1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe DAK para a carga a ser criada                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("DAK")
		DbSetOrder(1)
		If !MsSeek(OsFilial("DAK",cFilCar)+SC9->C9_CARGA+SC9->C9_SEQCAR)
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			// ³ Gera o Arquivo DAK.                                         ³
			// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("DAK")
			RecLock("DAK",.T.)
				DAK->DAK_COD    := SC9->C9_CARGA
				DAK->DAK_SEQCAR := SC9->C9_SEQCAR
				DAK->DAK_FILIAL := OsFilial("DAK",cFilCar)
				DAK->DAK_CAMINH := aRotas[4]
				DAK->DAK_MOTORI := aRotas[5]
				DAK->DAK_AJUDA1 := aRotas[6]
				DAK->DAK_AJUDA2 := aRotas[7]
				DAK->DAK_AJUDA3 := aRotas[8]
				DAK->DAK_DATA   := dDatabase
				DAK->DAK_HORA   := Time()
				DAK->DAK_PESO   := 0
				DAK->DAK_CAPVOL := 0
				DAK->DAK_PTOENT := 0
				DAK->DAK_VALOR  := 0
				DAK->DAK_JUNTOU := "MANUAL"
				DAK->DAK_FLGUNI := "2"
				DAK->DAK_HRSTAR := aRotas[13]
				DAK->DAK_FEZNF  := "2"
				DAK->DAK_ACECAR := "2"
				DAK->DAK_ACEFIN := "2"
				DAK->DAK_ACEVAS := "2"
			MsUnlock()

			If lAlocVei .And. !Empty(aRotas[4])
				OsVAgenda(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_CAMINH,1)
			EndIf

		Else
			RecLock("DAK",.F.)
			If ('TMSA360' $ AllTrim(FunName()))
				DAK->DAK_FEZNF  := "1" //Se vier do Registro de Ocorrencia grava faturado
			Else
				DAK->DAK_FEZNF  := "2"
			EndIf
			DAK->DAK_ACECAR := "2"
			DAK->DAK_ACEFIN := "2"
			DAK->DAK_ACEVAS := "2"
			MsUnlock()
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acumula a carga no DAK com peso e volume                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("DAK",.F.)
		DAK->DAK_PESO   += nPeso
		DAK->DAK_CAPVOL += nCapVol
		DAK->DAK_VALOR  += A410Arred(( SC9->C9_QTDLIB * SC9->C9_PRCVEN ),"DAK_VALOR")
		DAK->DAK_PTOENT := OsPtoEntr(DAK->DAK_COD,DAK->DAK_SEQCAR)
		MsUnlock()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclusao de DAI ou estorno do DAK                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nEvento == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se ainda existe um DAI, caso nao exista deleta o DAK      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("DAK")
		DbSetOrder(1)
		If MsSeek(OsFilial("DAK",cFilCar)+SC9->C9_CARGA+SC9->C9_SEQCAR)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retira valores do DAK correspondente ao SC9 excluido                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("DAK")
				DAK->DAK_PESO   -= Iif(DAK->DAK_PESO > 0,nPeso, 0 )
				DAK->DAK_CAPVOL -= Iif(DAK->DAK_CAPVOL > 0,nCapVol,0 )
				DAK->DAK_VALOR  -= A410Arred(Iif(DAK->DAK_VALOR > 0,SC9->C9_QTDLIB * SC9->C9_PRCVEN, 0 ),"DAK_VALOR")
				DAK->DAK_PTOENT := OsPtoEntr(DAK->DAK_COD,DAK->DAK_SEQCAR,cFilCar)
			MsUnlock()
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Flag de unitizacao no DAK                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nEvento == 3
		DbSelectArea("DAK")
		RecLock("DAK",.F.)
			DAK->DAK_FLGUNI := "1"
		MsUnlock()
	Case nEvento == 4

		aRecDBN   := {}
		aRecDAK   := {}

		cCodUni := DBN->DBN_CODUNI
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui movimentacao de unitizacao da carga                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		DbSelectArea("DBN")
		DbSetOrder(1)

		#IFDEF TOP

			If TcSrvType() <> "AS/400"

				lQuery    := .T.
				cAliasDBN := "QRYDBN"

				cQuery    := "SELECT DBN.*, DBN.R_E_C_N_O_ RECDBN FROM "
				cQuery    += RetSqlName("DBN")+ " DBN "
				cQuery    += " WHERE "
				cQuery    += "DBN_FILIAL = '"+xFilial("DBN")+"' AND "
				cQuery    += "DBN_CODUNI = '"+cCodUni+"' AND "
				cQuery    += "DBN.D_E_L_E_T_ = ' '"
				cQuery    += "ORDER BY "+SqlOrder(DBN->(IndexKey()))

				cQuery := ChangeQuery(cQuery)

				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDBN,.T.,.T.)
			Else
		#ENDIF
				DbSelectArea("DBN")
				DbSetOrder(1)
				MsSeek(xFilial("DBN")+cCodUni)

		#IFDEF TOP
			EndIf
		#ENDIF

		While DBN->(!Eof()) .And. (cAliasDBN)->DBN_FILIAL+(cAliasDBN)->DBN_CODUNI == xFilial("DBN")+cCodUni	

			cCarga := (cAliasDBN)->DBN_CARGA+(cAliasDBN)->DBN_SEQCAR
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Excluo a paletizacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While (cAliasDBN)->(!Eof()) .And. (cAliasDBN)->DBN_FILIAL == xFilial("DBN") .And. ;
				(cAliasDBN)->DBN_CARGA+(cAliasDBN)->DBN_SEQCAR == cCarga

				If lQuery
					DBN->(MsGoto((cAliasDBN)->RECDBN))
				EndIf
				If lIntDL
					AAdd(aRecDBN, DBN->(Recno()))
				Else
					RecLock("DBN",.F.)
					dbDelete()
					MsUnlock()
				EndIf

				(cAliasDBN)->(dbSkip())

			Enddo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Altero o flag do arquivo de cargas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DAK->(DbSetOrder(1))
			If DAK->(MsSeek(xFilial("DAK")+cCarga))
				If lIntDL
					AAdd(aRecDAK, DAK->(Recno()))
				Else
					RecLock("DAK",.F.)
					Replace DAK_FLGUNI With "2"
					MsUnlock()
				EndIf
			EndIf
		Enddo
		//-- Se integrado ao WMS, So exclui a Unitizacao se os Servicos de WMS NAO tiverem sido executados
		If lIntDL .And. Len(aRecDBN) > 0
			//-- Preenche o vetor aRecDCF
			If !WmsDelDCF('4',,,,aRecDBN,aRecDCF)
				Aviso('SIGAOMS', STR0035, {'Ok'}) //'Os Servicos de WMS gerados por esta Unitizacao ja foram executados. A Unitizacao nao podera ser excluida.'
			Else
				//-- Exclui Unitizacao
				For nX := 1 to Len(aRecDBN)
					DBN->(dbGoTo(aRecDBN[nX]))
					If RecLock('DBN', .F.)
						dbDelete()
						MsUnlock()
					EndIf
				Next nX
				//-- Altero o flag do arquivo de cargas
				For nX := 1 to Len(aRecDAK)
					DAK->(dbGoTo(aRecDAK[nX]))
					If RecLock('DAK', .F.)
						Replace DAK_FLGUNI With '2'
						MsUnlock()
					EndIf
				Next nX
				//-- Exclui os Servicos do WMS
				For nX := 1 to Len(aRecDCF)
					DCF->(dbGoTo(aRecDCF[nX]))
					cIdDCF   := If(DCF->(FieldPos("DCF_ID"))>0,DCF->DCF_ID,"")
					cServEmb := DCF->DCF_SERVIC
					If RecLock('DCF', .F.)
						dbDelete()
						MsUnlock()
						//-	Verifica servico de Embalagem e Expedicao
						If	!Empty(cIdDCF) .And. WmsVldSrv('3',@cServEmb,,,DCF->DCF_CODPRO)
							#IFDEF TOP
								DbSelectArea('SC9')
								//-- Obtem SC9 referente ao mesmo ID do SDB.
								cAliasSC9 := GetNextAlias()
								cQuery := "SELECT R_E_C_N_O_ RECSC9"
								cQuery += " FROM"
								cQuery += " "+RetSqlName('SC9')+" SC9"
								cQuery += " WHERE"
								cQuery += " C9_FILIAL = '"+xFilial("SC9")+"'"
								cQuery += " AND C9_IDDCF = '"+cIdDCF+"'"
								cQuery += " AND SC9.D_E_L_E_T_ = ' ' "
								cQuery := ChangeQuery(cQuery)
								DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSC9,.F.,.T.)
								While (cAliasSC9)->(!Eof())
									SC9->(MsGoTo((cAliasSC9)->RECSC9))
									If	RecLock('SC9',.F.)
										SC9->C9_IDDCF:=''
										MsUnlock()
									EndIf
									(cAliasSC9)->(DbSkip())
								EndDo
								DbSelectArea(cAliasSC9)
								DbCloseArea()
							#ENDIF
						EndIf
					EndIf
				Next nX
			EndIf
		EndIf

		If lQuery
			DbSelectArea(cAliasDBN)
			dbCloseArea()
			DbSelectArea("DBN")
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Flag de Acerto de Carga                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nEvento == 5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tira o empenho do veiculo pois ele ja esta disponivel                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAlocVei
			OsVAgenda(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_CAMINH,2)
		EndIf
		DbSelectArea("DAK")
		RecLock("DAK",.F.)
			DAK->DAK_ACECAR := "1"
			DAK->DAK_ACEVAS := "1"
			DAK->DAK_DTACCA := dDataBase
		MsUnlock()

		//Gravar o Pernoite no Retorno da Carga
		If	lFreteEmb
			OMSAtuCar(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_IDENT,,,,,,3)
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estorno do Flag de Acerto de Carga                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nEvento == 6
		DbSelectArea("DAK")
		RecLock("DAK" ,.F.)
			DAK->DAK_ACECAR := "2"
			DAK->DAK_ACEVAS := "2"
			DAK->DAK_DTACCA := Ctod("")
		MsUnlock()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tira o empenho do veiculo pois ele ja esta disponivel                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAlocVei
			OsVAgenda(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_CAMINH,1)
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faturamento da Carga                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case nEvento == 7
		#IFDEF TOP
			If TcSrvType() <> "AS/400"
				lQuery    := .T.
				cAliasSC9 := "TOPSC9"
				SC9->(dbCommit())
				cQuery := "SELECT COUNT(*) QTDEPED "
				cQuery += "FROM "+RetSqlName("SC9")+" SC9, "+RetSqlName("DAI")+" DAI "
				cQuery += "WHERE DAI.DAI_FILIAL='"+cFilCar  +"' AND "
				cQuery += "DAI.DAI_COD='"   +DAK->DAK_COD   +"' AND "
				cQuery += "DAI.DAI_SEQCAR='"+DAK->DAK_SEQCAR+"' AND "
				cQuery += "DAI.D_E_L_E_T_=' ' AND "
				If	nVlEntcom <> 1
					cQuery += "SC9.C9_FILIAL=DAI.DAI_FILPV AND "
				Else
					cQuery += "SC9.C9_FILIAL='"+xFilial("SC9")+"' AND "
				EndIf
				cQuery += "SC9.C9_PEDIDO=DAI.DAI_PEDIDO AND "
				cQuery += "SC9.C9_CARGA =DAI.DAI_COD    AND "
				cQuery += "SC9.C9_SEQCAR=DAI.DAI_SEQCAR AND "
				cQuery += "SC9.C9_SERIENF='"+Space(Len(SC9->C9_SERIENF))+"' AND "
				cQuery += "SC9.C9_NFISCAL='"+Space(Len(SC9->C9_NFISCAL))+"' AND "
				cQuery += "SC9.D_E_L_E_T_=' ' "
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC9,.T.,.T.)
				If	(cAliasSC9)->QTDEPED == 0
					RecLock("DAK")
					DAK->DAK_FEZNF := "1"
					MsUnlock()
					If	lFreteEmb
						OMSAtuCar(DAK->DAK_COD,DAK->DAK_SEQCAR,DAK->DAK_IDENT,,,,,,1)
					EndIf
				EndIf
				DbSelectArea(cAliasSC9)
				dbCloseArea()
			EndIf
		#ENDIF
		If	!lQuery
			If nVlEntcom == 1
				SC9->(DbSetOrder(6)) //C9_FILIAL+C9_SERIENF+C9_NFISCAL+C9_CARGA+C9_SEQCAR
				If SC9->(!MsSeek(xFilial("SC9")+Space(Len(SC9->C9_SERIENF+SC9->C9_NFISCAL))+DAK->DAK_COD+DAK->DAK_SEQCAR))
					RecLock("DAK")
					DAK->DAK_FEZNF := "1"
					MsUnlock()
				EndIf
			Else
				lFezNf := .T.
				DAI->(DbSetOrder(1)) //DAI_FILIAL+DAI_COD+DAI_SEQCAR+DAI_SEQUEN+DAI_PEDIDO
				DAI->(MsSeek(cFilCar+DAK->DAK_COD+DAK->DAK_SEQCAR))
				While DAI->(!Eof() .And. ;
					DAI_FILIAL == xFilial("DAI") .And. ;
					DAI_COD    == DAK->DAK_COD   .And. ;
					DAI_SEQCAR == DAK->DAK_SEQCAR)
					SC9->(DbSetOrder(6)) //C9_FILIAL+C9_SERIENF+C9_NFISCAL+C9_CARGA+C9_SEQCAR
					If SC9->(MsSeek(OsFilial("SC9",DAI->DAI_FILPV)+Space(Len(C9_SERIENF+C9_NFISCAL))+DAK->DAK_COD+DAK->DAK_SEQCAR))
						lFezNf := .F.
						Exit
					EndIf
					DAI->(dbSkip())
				EndDo
				If lFezNf
					RecLock("DAK")
					DAK->DAK_FEZNF := "1"
					MsUnlock()
				EndIf
			EndIf
		EndIf

		If cPaisLoc == "ARG" .And. lRemito
			DbSelectArea("DAI")	
			DAI->(DbSetOrder(4)) //DAI_FILIAL+DAI_PEDIDO+DAI_COD+DAI_SEQCAR                                                                                                                        
			If DAI->(MsSeek(cFilCar+SD2->D2_PEDIDO+DAK->(DAK_COD+DAK->DAK_SEQCAR)))			
				If Empty(DAI->DAI_REMITO)		
					RecLock("DAI",.F.)
					DAI->DAI_REMITO		:= SD2->D2_DOC
					DAI->DAI_SERREM		:= SD2->D2_SERIE
					MsUnlock()
				EndIf
			Endif
		EndIf

	Case nEvento == 8

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula peso, volume e valor baseado no SD2                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//-- Calculo peso do item do pedido
		nPesoProd := OsPesoProd(SD2->D2_COD)
		nPeso     := (nPesoProd * SD2->D2_QUANT)
		//-- Calcula capacidade volumetrica
		nCapArm := OsPrCapArm(SD2->D2_COD,SD2->D2_FILIAL)
		nCapVol := ( nCapArm * SD2->D2_QUANT )

		DbSelectArea("DAK")
		DbSetOrder(1)
		If MsSeek(OsFilial("DAK",cFilCar)+SF2->F2_CARGA+SF2->F2_SEQCAR)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retira valores do DAK correspondente ao SC9 excluido                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			RecLock("DAK")
				DAK->DAK_PESO   -= Iif(DAK->DAK_PESO > 0,nPeso, 0 )
				DAK->DAK_CAPVOL -= Iif(DAK->DAK_CAPVOL > 0,nCapVol,0 )
				DAK->DAK_VALOR  -= A410Arred(Iif(DAK->DAK_VALOR > 0,SD2->D2_QUANT * SD2->D2_PRCVEN, 0 ),"DAK_VALOR")
				DAK->DAK_PTOENT := OsPtoEntr(DAK->DAK_COD,DAK->DAK_SEQCAR,cFilCar)
			MsUnlock()
		EndIf

		//--Exclui o DFI na Exclusao do Documento de Saida
		If lFreteEmb
			OMSAtuCar(,,DAK->DAK_IDENT,,,,,,2)
		EndIf

	Case nEvento == 9

		RecLock("DAK",.F.)
			DAK->DAK_ACEFIN := "1"
		MsUnlock()

	Case nEvento == 10

		RecLock("DAK",.F.)
			DAK->DAK_ACEFIN := "3"
		MsUnlock()

	Case nEvento == 11

		If DAK->(FieldPos("DAK_BLQCAR")) > 0
			RecLock("DAK",.F.)
				DAK->DAK_BLQCAR := "1"
			MsUnlock()
		EndIf

	Case nEvento == 12

		If DAK->(FieldPos("DAK_BLQCAR")) > 0
			RecLock("DAK",.F.)
				DAK->DAK_BLQCAR := "2"
			MsUnlock()
		EndIf

	Case nEvento == 13
		//-- Cancelamento da baixa do titulo no SIGAFIN
		If	AllTrim(SE1->E1_ORIGEM) == 'MATA460' .AND. AllTrim(SE1->E1_TIPO) == 'NF'
			SF2->(DbSetOrder(2))
			If	SF2->(DbSeek(xFilial("SF2")+SE1->(E1_CLIENTE+E1_LOJA+E1_NUM+E1_SERIE)))
				DAK->(DbSetOrder(1))
				If	DAK->(DbSeek(xFilial("DAK")+SF2->(F2_CARGA+F2_SEQCAR)) .And. DAK_ACEFIN=="1")
					//-- Verifica se houve conferencia do retorno financ.
					DAP->(DbSetOrder(1))
					If	DAP->(MsSeek(xFilial("DAP")+DAK->DAK_COD+DAK->DAK_SEQCAR))
						//-- Flag de Prestacao de Contas Conferido
						RecLock("DAK",.F.)
							DAK->DAK_ACEFIN := "3" //-- Status "Conferido"
						MsUnlock()
					Else
						//-- Flag de Prestacao de Contas em aberto
						RecLock("DAK",.F.)
							DAK->DAK_ACEFIN := "2" //-- Status "Em aberto"
						MsUnlock()
					EndIf
					//-- Verifica se houve acerto financeiro.
					DAM->(DbSetOrder(2)) //DAM_FILIAL+DAM_PREFIX+DAM_NUMERO+DAM_PARCEL+DAM_TIPO+DAM_CLIENT+DAM_LOJA
					If DAM->(DbSeek(xFilial("DAM")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
						RecLock("DAM",.F.)
						DAM->(DbDelete())
						MsUnlock()
					EndIf
				EndIf
			EndIf
		EndIf

	Case nEvento == 14
		//-- Baixa do titulo no SIGAFIN
		If	AllTrim(SE1->E1_ORIGEM) == 'MATA460' .AND. AllTrim(SE1->E1_TIPO) == 'NF'
			SF2->(DbSetOrder(2))
			If	SF2->(DbSeek(xFilial("SF2")+SE1->(E1_CLIENTE+E1_LOJA+E1_NUM+E1_SERIE)))
				DAK->(DbSetOrder(1))
				If	DAK->(DbSeek(xFilial("DAK")+SF2->(F2_CARGA+F2_SEQCAR)) .And. DAK_ACEFIN$"23")
					//-- Verificar se possui titulos em aberto
					SF2->(DbSetOrder(5))
					If	SF2->(DbSeek(xFilial("SF2")+DAK->(DAK_COD+DAK_SEQCAR)))
						While SF2->(!EOF() .And. F2_CARGA+F2_SEQCAR == DAK->(DAK_COD+DAK_SEQCAR))
							If	SF2->F2_TIPO <> "D"
								cPrefixo := IIf(Empty(SF2->F2_PREFIXO),&(GetMv("MV_1DUPREF")),SF2->F2_PREFIXO)
								//-- Pesquisa titulos em aberto
								SE1->(dbSetOrder(2))
								#IFDEF TOP
									cAliasSE1:= GetNextAlias()
									cQuery := "SELECT 1 "
									cQuery += "FROM "+RetSqlName("SE1")+" SE1 "
									cQuery += "WHERE SE1.E1_FILIAL= '"+xFilial("SE1")+"'"
									cQuery += " AND SE1.E1_PREFIXO= '"+cPrefixo+"'"
									cQuery += " AND SE1.E1_NUM    = '"+SF2->F2_DUPL+"'"
									cQuery += " AND SE1.E1_CLIENTE= '"+SF2->F2_CLIENTE+"'"
									cQuery += " AND SE1.E1_LOJA   = '"+SF2->F2_LOJA+"'"
									cQuery += " AND SE1.E1_BAIXA  = ''"
									cQuery += " AND SE1.E1_VALOR  = SE1.E1_SALDO"
									cQuery += " AND SE1.D_E_L_E_T_= ' ' "
									cQuery := ChangeQuery(cQuery)
									dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE1,.T.,.T.)
									lTitAb := (cAliasSE1)->(!EOF())
									dbSelectArea(cAliasSE1)
									(cAliasSE1)->(dbCloseArea())
									//-- Encontrou titulos em aberto
									If	lTitAb 
										Exit
									EndIf
								#ENDIF
							EndIf
							SF2->(dbSkip())
						EndDo
					EndIf
					//-- Flag de Prestacao de Contas
					RecLock("DAK",.F.)
						DAK->DAK_ACECAR := "1"
						If	lTitAb
							DAK->DAK_ACEFIN := "3" //-- Status "Conferido"
						Else
							DAK->DAK_ACEFIN := "1" //-- Status "Conferido e Efetuado"
						EndIf
					MsUnlock()
				EndIf
			EndIf
		EndIf
EndCase

RestArea( aAreaSF2 )
RestArea( aAreaSC9 )
RestArea( aAreaDAK )
RestArea( aAreaDAI )
RestArea( aArea    )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSHASSC9  ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de verificacao de pedidos de uma determinada carga    ³±±
±±³          ³no SC9                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da Carga                                       ³±±
±±³          ³ExpC2: Sequencia da Carga                                    ³±±
±±³          ³ExpC3: Filial do Pedido de Venda                             ³±±
±±³          ³ExpC4: Numero do pedido                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 := .F. nao existe                                      ³±±
±±³          ³         .T. existe                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar se existe SC9 para uma ³±±
±±³          ³determinada carga                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsHasSc9(cCarga,cSeqCar,cFilPv,cPedido)
Local aArea     := GetArea()
Local aAreaSC9  := SC9->(GetArea())
Local lRet      := .F.
Local lQuery    := .F.
Local cAliasSC9 := "SC9"

#IFDEF TOP
	Local cQuery    := .F.
#ENDIF

DbSelectArea("SC9")
DbSetOrder(1)

#IFDEF TOP
	If TcSrvType()<>"AS/400"
		lQuery    := .T.
		cAliasSC9 := "Oms200Proc"
		SC9->(dbCommit())
		cQuery := "SELECT COUNT(*) QTDEPED "
		cQuery += "FROM "+RetSqlName("SC9")+" SC9 "
		cQuery += "WHERE SC9.C9_FILIAL='"+OsFilial("SC9",cFilPV)+"' AND "
		cQuery += "SC9.C9_CARGA ='"+cCarga +"' AND "
		cQuery += "SC9.C9_SEQCAR='"+cSeqCar+"' AND "
		cQuery += "SC9.C9_PEDIDO='"+cPedido+"' AND "
		cQuery += "SC9.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC9,.T.,.T.)
		lRet := Iif((cAliasSC9)->QTDEPED == 0,.F.,.T.)
	Else
#ENDIF
		MsSeek(OsFilial("SC9",cFilPV)+cPedido)
		While ( !Eof() .And. (cAliasSC9)->C9_FILIAL==OsFilial("SC9",cFilPV) .And.;
				(cAliasSC9)->C9_PEDIDO == cPedido )
			If (cAliasSC9)->C9_CARGA == cCarga .And. (cAliasSC9)->C9_SEQCAR == cSeqCar
				lRet := .T.
				Exit
			EndIf
			DbSelectArea(cAliasSC9)
			dbSkip()
		EndDo
#IFDEF TOP
	EndIf
#ENDIF

If lQuery
	DbSelectArea(cAliasSC9)
	dbCloseArea()
	DbSelectArea("SC9")
EndIf

RestArea( aAreaSC9 )
RestArea( aArea    )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSPTOENTR ³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de Calculo de pontos de entrega na carga              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero da Carga                                       ³±±
±±³          ³ExpC2: Sequencia da Carga                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Quantidade de pontos de entrega da carga              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular a quantidade de pontos³±±
±±³          ³de  entrega na carga                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsPtoEntr(cCarga,cSeqCar,cFilCar)
Local aArea     := GetArea()
Local aAreaDAI  := DAI->(GetArea())
Local lLocalEnt := SC5->(FieldPos("C5_CLIENT")) > 0
Local aClientes := {}
Local cOper     := ""
Local cFilPv    := ""
Local cQuery    := ""
Local cAliasDAI := "DAI"
Local cCodCli   := "SC5.C5_CLIENTE"
Local cLojCli   := "SC5.C5_LOJACLI"
Local nTpVlEnt  := OsVlEntCom()
Local nPtoEntr  := 0

Default cFilCar := xFilial("DAI")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula pontos de entrega de uma carga                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	If TcSrvType()<>"AS/400"
		If lLocalEnt
			cCodCli := "SC5.C5_CLIENT"
			cLojCli := "SC5.C5_LOJAENT"
		EndIf
		cFilPv := IIf(nTpVlEnt<>1,"DAI.DAI_FILPV",("'"+xFilial("SC9")+"'"))
		cOper  := IIf(Upper(TcGetDb())$'ORACLE.POSTGRES.DB2.INFORMIX','||','+')
		DAI->(dbCommit())
		cAliasDAI := "OSPTOENTR"
		cQuery := "SELECT COUNT(DISTINCT "+cCodCli+cOper+cLojCli+") DAI_COUNT "
		cQuery += "FROM "      +RetSqlName("DAI")+" DAI "
		cQuery += "INNER JOIN "+RetSqlName("SC5")+" SC5 ON "
		cQuery += "SC5.C5_FILIAL  = "+cFilPv+" AND "
		cQuery += "SC5.C5_NUM     = DAI.DAI_PEDIDO AND "
		cQuery += "SC5.D_E_L_E_T_ = ' ' "
		cQuery += "WHERE "
		cQuery += "DAI.DAI_FILIAL = '"+OsFilial("DAI",cFilCar)+"' AND "
		cQuery += "DAI.DAI_COD    = '"+cCarga +"' AND "
		cQuery += "DAI.DAI_SEQCAR = '"+cSeqCar+"' AND "
		cQuery += "DAI.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAI,.T.,.T.)
		If (cAliasDAI)->(!Eof())
			nPtoEntr := (cAliasDAI)->DAI_COUNT
		EndIf
		(cAliasDAI)->(dbCloseArea())
		DbSelectArea("SC9")
	Else
#ENDIF
		DAI->(DbSetOrder(1))
		DAI->(MsSeek(OsFilial("DAI",cFilCar)+cCarga+cSeqCar))
		While DAI->(!Eof()) .And.;
			DAI->DAI_FILIAL+DAI->DAI_COD+DAI->DAI_SEQCAR == OsFilial("DAI",cFilCar)+cCarga+cSeqCar
			If Ascan(aClientes,{|x| x[1]+x[2] == DAI->DAI_CLIENT+DAI->DAI_LOJA}) == 0
				AAdd(aClientes,{DAI->DAI_CLIENT,DAI->DAI_LOJA})
			EndIf
			DAI->(dbSkip())
		EndDo
		nPtoEntr := Len(aClientes)
#IFDEF TOP
	EndIf
#ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restauda DAI por seguranca                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aAreaDAI )
RestArea( aArea    )

Return( nPtoEntr )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSPRCAPARM³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de Calculo de Volume do produto                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do produto                                     ³±±
±±³          ³       DEFAULT: SB1 posicionado                              ³±±
±±³          ³ExpC2: Filial a ser pesquisada                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Volume do produto                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular o volume do produto   ³±±
±±³          ³solicitado de acordo com o cadastro do SB5 da pasta logistica³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsPrCapArm(cProduto,cFilPv)
Local aArea    := GetArea()
Local aAreaSB1 := SB1->(GetArea())
Local aAreaSB5 := SB5->(GetArea())
Local nCapac   := 0

DEFAULT cProduto := SB1->B1_PRODUTO

If	ExistBlock("OMSCPARM")
	nCapac := ExecBlock("OMSCPARM",.F.,.F.,{cProduto,cFilPv})
Else
	SB1->(DbSetOrder(1))
	If	SB1->(MsSeek(OsFilial("SB1",cFilPv)+cProduto))
		SB5->(DbSetOrder(1))
		If	SB5->(MsSeek(OsFilial("SB5",cFilPv)+cProduto))
			nCapac := (SB5->B5_ALTURLC * SB5->B5_LARGLC * SB5->B5_COMPRLC)
		EndIf
	EndIf
EndIf

RestArea( aAreaSB1 )
RestArea( aAreaSB5 )
RestArea( aArea    )

Return( nCapac )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsPesoProd³ Autor ³ Vicco                 ³ Data ³16.04.2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de Calculo de Peso do produto                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do produto                                     ³±±
±±³          ³       DEFAULT: SB1 posicionado                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Peso do produto                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular o peso do produto     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsPesoProd(cProduto)

Local cCpoPeso  := IIf(Getmv("MV_PESOCAR") == "L","B1_PESO","B1_PESBRU")
Local lOM200PES := ExistBlock("OM200PES")
Local nRetPE    := 0
Local nPesoProd := 0

nPesoProd := SB1->(FieldGet(FieldPos(cCpoPeso)))

//-- Permite informar peso variavel do produto do pedido de vendas usado no calculo do peso da carga.
If lOM200PES
	nRetPE := ExecBlock("OM200PES",.F.,.F.,{cProduto})
	If	ValType(nRetPE) == "N"
		nPesoProd := nRetPE
	EndIf
EndIf

Return( nPesoProd )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSAGLFORMA³ Autor ³ Henry Fila            ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de Calculo Aglutinado das formas de pagamento         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero da Carga                                       ³±±
±±³          ³ExpC2: Sequencia da Carga                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array com as formas aglutinadas                       ³±±
±±³          ³     [1] - Codigo da forma aglutinada                        ³±±
±±³          ³     [2] - Descricao da forma aglutinada                     ³±±
±±³          ³     [3] - Valor Aglutinado                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular as formas de pagamento³±±
±±³          ³de uma carga aglutinada de acordo com os parametros :        ³±±
±±³          ³     MV_OMSBXCR                                              ³±±
±±³          ³     MV_OMSBXLQ                                              ³±±
±±³          ³     MV_OMSBXCP                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsAglForma(cCarga,cSeqCar)
Local aArea     := GetArea()
Local aRetorno  := {}
Local aFormas   := OsFormasPg(cCarga,cSeqCar,1)
Local cQuery    := ""
Local cAliasDAP := "DAP"
Local cAliasDAM := "DAM"
Local cFormaBx  := SuperGetMv("MV_OMSBXCR",.F.,"")
Local cFormaLq  := SuperGetMv("MV_OMSBXLQ",.F.,"")
Local cFormaCp  := SuperGetMv("MV_OMSBXCP",.F.,"")
Local cFormaAglt:= ""
Local cDescAglt := ""

Local lQuery    := .F.

Local nPosRet   := 0
Local nPosForma := 0
Local nTotDev   := 0

#IFDEF TOP
	Local nX    := 0
#ENDIF

#IFDEF TOP

	If ( TcSrvType() != "AS/400" )
		lQuery    := .T.
		//-- Acerto Financeiro
		cAliasDAP := "QRYDAP"
		DAP->(dbCommit())
		cQuery := "SELECT DAP_FILIAL,DAP_CARGA,DAP_SEQCAR,DAP_CODGRU,DAP_PREVIS,DAP_REALIZ "
		cQuery += " FROM "+RetSqlName("DAP") + " DAP "
		cQuery += "WHERE "
		cQuery += "DAP.DAP_FILIAL = '"+xFilial("DAP")+"' AND "
		cQuery += "DAP.DAP_CARGA  = '"+cCarga +"' AND "
		cQuery += "DAP.DAP_SEQCAR = '"+cSeqCar+"' AND "
		cQuery += "DAP.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAP,.T.,.T.)
		TcSetField(cAliasDAP,"DAP_PREVIS","N",TamSX3("DAP_PREVIS")[1],TamSX3("DAP_PREVIS")[2])
		TcSetField(cAliasDAP,"DAP_REALIZ","N",TamSX3("DAP_REALIZ")[1],TamSX3("DAP_REALIZ")[2])
		//-- Movimentacao Acerto Financeiro
		cAliasDAM := "QRYDAM"
		DAM->(dbCommit())
		cQuery := "SELECT DAM_FILIAL,DAM_CARGA,DAM_SEQCAR,DAM_TPBAIX,DAM_VALOR "
		cQuery += " FROM "+RetSqlName("DAM") + " DAM "
		cQuery += "WHERE "
		cQuery += "DAM.DAM_FILIAL = '"+xFilial("DAM")+"' AND "
		cQuery += "DAM.DAM_CARGA  = '"+cCarga +"' AND "
		cQuery += "DAM.DAM_SEQCAR = '"+cSeqCar+"' AND "
		cQuery += "DAM.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAM,.T.,.T.)
		TcSetField(cAliasDAM,"DAM_VALOR","N",TamSX3("DAM_VALOR")[1],TamSX3("DAM_VALOR")[2])
	Else
#ENDIF
		DbSelectArea("DAP")
		DbSetOrder(1)
		MsSeek(xFilial("DAP")+cCarga+cSeqCar)

		DbSelectArea("DAM")
		DbSetOrder(1)
		MsSeek(xFilial("DAM")+cCarga+cSeqCar)
#IFDEF TOP
	EndIf
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se houveram devolucoes nao previstas nas formas      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosForma := Ascan(aFormas,{|x| Alltrim(x[3]) == "" })
If nPosForma > 0
	nTotDev := aFormas[nPosForma][6]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui sempre a linha outros para informacoes que não estavam previstas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aRetorno,{"OT","OUTROS",0,nTotDev,0,0})

While (cAliasDAP)->(!Eof())
	nTotDev := 0
	Do Case
		Case Alltrim((cAliasDAP)->DAP_CODGRU) $ cFormaBx
			cFormaAglt := "BX"
			cDescAglt  := "BAIXAS SIMPLES"
		Case Alltrim((cAliasDAP)->DAP_CODGRU) $ cFormaLq
			cFormaAglt := "LQ"
			cDescAglt  := "LIQUIDACOES"
		Case Alltrim((cAliasDAP)->DAP_CODGRU) $ cFormaCp
			cFormaAglt := "CP"
			cDescAglt  := "COMPENSACOES"
		OtherWise
			cFormaAglt := "OT"
			cDescAglt  := "OUTROS"
	EndCase
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o total de devolucao do item                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosForma := Ascan(aFormas,{|x| x[3] == (cAliasDAP)->DAP_CODGRU })
	If nPosForma > 0
		nTotDev := aFormas[nPosForma][6]
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acumula as formas por movimentacao                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosRet := Ascan(aRetorno,{|x| x[1] == cFormaAglt})
	If nPosRet == 0
		AAdd(aRetorno,{cFormaAglt,cDescAglt,(cAliasDAP)->DAP_PREVIS,nTotDev,(cAliasDAP)->DAP_REALIZ,0})
	Else
		aRetorno[nPosRet][3] += (cAliasDAP)->DAP_PREVIS
		aRetorno[nPosRet][4] += nTotDev
		aRetorno[nPosRet][5] += (cAliasDAP)->DAP_REALIZ
	EndIf
	(cAliasDAP)->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca no DAM caso ja exista baixas realizadas                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasDAM)
While (cAliasDAM)->(!Eof())
	Do Case
		Case (cAliasDAM)->DAM_TPBAIX == "1"
			cFormaAglt := "BX"
			cDescAglt  := "BAIXAS SIMPLES"
		Case (cAliasDAM)->DAM_TPBAIX == "2"
			cFormaAglt := "LQ"
			cDescAglt  := "LIQUIDACOES"
		Case (cAliasDAM)->DAM_TPBAIX == "3"
			cFormaAglt := "CP"
			cDescAglt  := "COMPENSACOES"
		OtherWise
			cFormaAglt := "OT"
			cDescAglt  := "OUTROS"
	EndCase
	nPosRet := Ascan(aRetorno,{|x| x[1] == cFormaAglt})
	If nPosRet == 0
		AAdd(aRetorno,{cFormaAglt,cDescAglt,0,0,0,(cAliasDAM)->DAM_VALOR})
	Else
		aRetorno[nPosRet][6] += (cAliasDAM)->DAM_VALOR
	EndIf
	(cAliasDAM)->(dbSkip())
EndDo

If lQuery
	(cAliasDAP)->(dbCloseArea())
	(cAliasDAM)->(dbCloseArea())
	DbSelectArea("DAP")
	DbSetOrder(1)
EndIf

RestArea(aArea)
Return(aRetorno)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSPCCPCOB   ³ Autor ³ Henry Fila          ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de implantacao do titulo de cobranca no contas a pagar³±±
±±³          ³para o fornecedor determinado na tabela DA4 ( Motorista )    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da Carga                                       ³±±
±±³          ³ExpC2: Sequencia da carga                                    ³±±
±±³          ³ExpN3: Valor da implantacao do titulo de cobranca            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica o sucesso da implantacao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo gravar os titulos de cobranca  ³±±
±±³          ³para o motorista responsavel pela carga. O codigo do fornece-³±±
±±³          ³dor eh obtido da tabela DA4 ( Motorista ). Para valores posi-³±±
±±³          ³tivos serao gerados titulos do tipo NDF.                     ³±±
±±³          ³para o motorista responsavel pela carga.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OSPcCpCob(cCarga,cSeqCar,nValor)

Local aArea      := GetArea()
Local aCargas    := {}
Local cMay       := ""
Local cPrefixo   := &(SuperGetMv("MV_PCPREFI" ,.F.,'"CRG"'))
Local cNatureza  := &(SuperGetMv("MV_PCNATU" ,.F.,Space(Len(SE2->E2_NATUREZ))))
Local cNumTit    := DAK->DAK_COD
Local cTipo      := Iif(nValor > 0, SuperGetMv("MV_PCCRED" ,.F.,"NCF"),MV_CPNEG)
Local cAliasDAP  := "DAP"
Local lGravou    := .F.
Local nPrzVencto := SuperGetMv("MV_PCVENCT",.F.,0)  //Qtde de dias para o vencimento do titulo do motorista

//-- Ponto de entrada gravacao do Titulo de Cobranca para Motoristra/Fornecedor.
If ExistBlock("OSCOBFOR")
	lGravou := ExecBlock("OSCOBFOR",.F.,.F.,{cCarga,cSeqCar,nValor})
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se esta preenchido o fornecedor amarrado com o motorista³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DA4->(DbSetOrder(1))
	DA4->(MsSeek(xFilial("DA4")+DAK->DAK_MOTORI))
	If !Empty(DA4->DA4_FORNEC)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca numero do titulo a gerar                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SE2")
		cMay := "SE2"+ Alltrim(xFilial("SE2"))
		DbSetOrder(1)
		While ( MsSeek(xFilial("SE2")+cPrefixo+cNumTit+"1"+cTipo) .or. ;
				!MayIUseCode(cMay+cPrefixo+cNumTit+"1"+cTipo) )
			cNumTit := Soma1(cNumTit,Len(SE2->E2_NUM))
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona registros                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SE2")
		DbSetOrder(1)
		DbSeek(xFilial("SE2") + cPrefixo + cNumTit)
			If Found() // Avalia o retorno do último DbSeek realizado
				RecLock("SE2", .F.)
			Else
				RecLock("SE2", .T.)
			EndIf
					nValor := xMoeda(Abs(nValor),1,1,dDataBase)
					SE2->E2_FILIAL  := xFilial("SE2")
					SE2->E2_NUM     := cNumTit
					SE2->E2_PREFIXO := cPrefixo
					SE2->E2_PARCELA := ""
					SE2->E2_TIPO    := cTipo
					SE2->E2_FORNECE := DA4->DA4_FORNEC
					SE2->E2_LOJA    := DA4->DA4_LOJA
					SE2->E2_NOMFOR  := SA2->A2_NREDUZ
					SE2->E2_EMIS1   := dDataBase
					SE2->E2_EMISSAO := dDataBase
					SE2->E2_VENCTO  := dDataBase + nPrzVencto
					SE2->E2_VENCREA := DataValida(SE2->E2_VENCTO,.T.)
					SE2->E2_VENCORI := SE2->E2_VENCTO
					SE2->E2_MOEDA   := 1
					SE2->E2_VALOR   := nValor
					SE2->E2_SALDO   := nValor
					SE2->E2_NATUREZ := cNatureza
					SE2->E2_VLCRUZ  := nValor
					SE2->E2_ORIGEM  := ""
					SE2->E2_RATEIO  := "N"
					SE2->E2_HIST    := "DIFERENCA DE CARGA"
				MsUnLock()
		FaAvalSe2(1,"OMSA341")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Titulo gerado no DAP para amarração no SE2                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		(cAliasDAP)->(DbSetOrder(1))
		(cAliasDAP)->(MsSeek(xFilial("DAP")+DAK->DAK_COD+DAK->DAK_SEQCAR))

		While (cAliasDAP)->(!Eof()) .And. (cAliasDAP)->DAP_FILIAL+(cAliasDAP)->DAP_CARGA+(cAliasDAP)->DAP_SEQCAR == ;
			xFilial("DAP")+DAK->DAK_COD+DAK->DAK_SEQCAR

			RecLock("DAP",.F.)
				DAP->DAP_PREFIX := SE2->E2_PREFIXO
				DAP->DAP_NUM    := SE2->E2_NUM
				DAP->DAP_PARCEL := SE2->E2_PARCELA
				DAP->DAP_TIPO   := SE2->E2_TIPO
				DAP->DAP_FORNEC := SE2->E2_FORNECE
				DAP->DAP_LOJA   := SE2->E2_LOJA
				DAP->DAP_FILCP := xFilial("SE2")
			MsUnlock()

			(cAliasDAP)->(dbSkip())
		EndDo

	EndIf
EndIf

RestArea( aArea )

Return( lGravou )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OSFormasPg ºAutor  ³Henry Fila          º Data ³  08/17/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Traz as formas de pagamento de uma determinada carga com    º±±
±±º          ³seu rateio especifico                                       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Carga                                                ³±±
±±³          ³ExpC2: Sequencia da carga                                   ³±±
±±³          ³ExpN3: Moeda de retorno                                     ³±±
±±³          ³ExpN4: Aglutina por:                                        ³±±
±±³          ³       [1] Forma de pagamento                               ³±±
±±³          ³       [2] Forma de pagamento/Pedido                        ³±±
±±³          ³       [3] Forma de pagametno/Cliente                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array: [1] Moeda                                            ³±±
±±³          ³       [2] Valor do parametro ExpN4                         ³±±
±±³          ³       [3] Forma                                            ³±±
±±³          ³       [4] Descricao                                        ³±±
±±³          ³       [5] Valor faturado ja rateado                        ³±±
±±³          ³       [6] Valor devolvido ja reteado                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar o refresh no objeto da³±±
±±³          ³getdados na troca dos folders                               ³±±
±±³          ³       [6] Valor                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsFormasPg(cCarga,cSeqcar,nMoeda,nTpAgl,aDevol)
Local aArea     := GetArea()
Local aFormas   := {}
Local aPedidos  := {}
Local aValDup   := {}
Local aValNCC   := {}
Local aStruSF2  := {}
Local aStruSD2  := {}
Local aStruSF4  := {}
Local aNFDev    := {}
Local bWhile
Local cIndSD1   := ""
Local cIndSF2   := ""
Local cKeySD1   := ""
Local cQuery    := ""
Local cAliasSF2 := "SF2"
Local cAliasSD2 := "SD2"
Local cAliasSD1 := "SD1"
Local cAliasSF4 := "SF4"
Local cAliasSF42:= "SF4"
Local cNota     := ""
Local cSerie    := ""
Local cCliente  := ""
Local cLoja     := ""
Local cAglutina := ""
Local cCondicao := ""
Local cFilNf    := ""
Local cKey      := ""
Local cCampos   := ""
Local nValMerc  := 0
Local nValDup   := 0
Local nValor    := 0
Local nTotal    := 0
Local nMoedaTit := 0
Local nValFat   := 0
Local nRateio   := 0
Local nAcRateio := 0
Local nIndSd1   := 0
Local nValorDev := 0
Local nImpos    := 0
Local nY		:= 0
Local nX		:= 0
Local nZ        := 0
Local nUlt      := 0
Local nDespesas := 0
Local nFaturas  := 0
Local nPosForma := 0
Local nRecno	:= 0
Local lQuery    := .F.
Local lSkip     := .F.

DEFAULT nTpAgl  := 1
DEFAULT aDevol  := {}

#IFDEF TOP

	SF2->(DbSetOrder(5)) //F2_FILIAL+F2_CARGA+F2_SEQCAR+F2_SERIE+F2_DOC+F2_CLIENTE+F2_LOJA
	lQuery := .T.
	cCampos := "F2_FILIAL|F2_DOC|F2_SERIE|F2_CLIENTE|F2_LOJA|F2_FRETE|F2_DESPESA|F2_SEGURO|F2_VALFAT|F2_TIPO"
	cCampos += "D2_FILIAL|D2_DOC|D2_SERIE|D2_CLIENTE|D2_LOJA|D2_TES|D2_TOTAL|D2_ITEM|D2_PEDIDO|D2_ITEMPV|D2_QUANT|D2_VALIPI|D2_ICMSRET|D2_IPI|D2_TIPODOC"
	If cPaisLoc <> "BRA"
		SX3->(DbSetOrder(2))
		SX3->(DbSeek('D2_VALIMP'))
		While !SX3->(EOF()) .And. Substr(SX3->X3_CAMPO,1,9) == 'D2_VALIMP'
			cCampos += SX3->X3_CAMPO+"|"
			SX3->(DbSkip())
		EndDo
	EndIf
	cCampos += "F4_DUPLIC|F4_AGREG|F4_INCSOL"
	bWhile := {|| (cAliasSF2)->(!Eof()) }

	aStruSF2 := SF2->(dbStruct())
	aStruSD2 := SD2->(dbStruct())
	aStruSF4 := SF4->(dbStruct())

	For nX := 1 To Len(aStruSF2)
		If Alltrim(aStruSF2[nX][1]) $ cCampos
			cQuery += ",SF2."+aStruSF2[nX][1]
		EndIf
	Next nX

	For nX := 1 To Len(aStruSD2)
		If Alltrim(aStruSD2[nX][1]) $ cCampos
			cQuery += ",SD2."+aStruSD2[nX][1]
		EndIf
	Next nX

	For nX := 1 To Len(aStruSF4)
		If Alltrim(aStruSF4[nX][1]) $ cCampos
			cQuery += ",SF4."+aStruSF4[nX][1]
		EndIf
	Next nX

	cAliasSF2 := "QRYFORMAS"
	cAliasSD2 := "QRYFORMAS"
	cAliasSF4 := "QRYFORMAS"

	cQuery := "SELECT "+SubStr(cQuery,2)+" FROM  "
	cQuery += RetSqlName("SF2") + " SF2, "
	cQuery += RetSqlName("SD2") + " SD2, "
	cQuery += RetSqlName("SF4") + " SF4 "
	cQuery += "WHERE "
	If nTipoOper == 1
		cQuery += "SF2.F2_FILIAL = '" + xFilial("SF2") + "' AND "
	EndIf
	cQuery += "SF2.F2_CARGA  = '" + cCarga  + "' AND "
	cQuery += "SF2.F2_SEQCAR = '" + cSeqCar + "' AND "
	cQuery += "SF2.D_E_L_E_T_= ' ' AND "
	If cPaisLoc<>"BRA"
		cQuery+=" NOT ("+IsRemito(3,'D2_TIPODOC')+ ") AND "
	EndIf
	//-- Itens NF
	cQuery += "SD2.D2_FILIAL  = " + Iif(nTipoOper == 1, "'"+xFilial("SD2")+"'", OsFilQry("SD2","SF2.F2_FILIAL"))+" AND "
	cQuery += "SD2.D2_DOC     = SF2.F2_DOC     AND "
	cQuery += "SD2.D2_SERIE   = SF2.F2_SERIE   AND "
	cQuery += "SD2.D2_CLIENTE = SF2.F2_CLIENTE AND "
	cQuery += "SD2.D2_LOJA    = SF2.F2_LOJA    AND "
	cQuery += "SD2.D_E_L_E_T_ = ' ' AND "
	//-- Cadastro TES
	cQuery += "SF4.F4_FILIAL  = " + Iif(nTipoOper == 1, "'"+xFilial("SF4")+"'", OsFilQry("SF4","SF2.F2_FILIAL"))+" AND "
	cQuery += "SF4.F4_CODIGO  = SD2.D2_TES AND "
	cQuery += "SF4.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY "+SqlOrder(SF2->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF2,.T.,.T.)

	For nX := 1 To Len(aStruSF2)
		If aStruSF2[nX][2]!="C" .And. FieldPos(aStruSF2[nX][1])>0
			TcSetField(cAliasSF2,aStruSF2[nX][1],aStruSF2[nX][2],aStruSF2[nX][3],aStruSF2[nX][4])
		EndIf
	Next nX

	For nX := 1 To Len(aStruSD2)
		If aStruSD2[nX][2]!="C" .And. FieldPos(aStruSD2[nX][1])>0
			TcSetField(cAliasSD2,aStruSD2[nX][1],aStruSD2[nX][2],aStruSD2[nX][3],aStruSD2[nX][4])
		EndIf
	Next nX

	For nX := 1 To Len(aStruSF4)
		If aStruSF4[nX][2]!="C" .And. FieldPos(aStruSF4[nX][1])>0
			TcSetField(cAliasSF4,aStruSF4[nX][1],aStruSF4[nX][2],aStruSF4[nX][3],aStruSF4[nX][4])
		EndIf
	Next nX
#ELSE
	DbSelectArea("SD1")
	SD1->(DbSetOrder(2)) //D1_FILIAL+D1_COD+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA
	cIndSD1 := CriaTrab(NIL,.F.)
	cKeySD1 := "D1_FILIAL+D1_NFORI+D1_SERIORI+D1_ITEMORI"
	IndRegua("SD1",cIndSD1,cKeySD1,,,"Selecionando Registros ...") //"Selecionando Registros ..."
	nIndSD1 := RetIndex("SD1")+1
	dbSetIndex(cIndSD1+OrdBagExt())
	If nTipoOper == 1
		DbSelectArea(cAliasSF2)
		DbSetOrder(5)
		MsSeek(xFilial(cAliasSF2)+cCarga+cSeqCar)
		bWhile := {|| (cAliasSF2)->(!Eof()) .And. SF2->F2_FILIAL+SF2->F2_CARGA+SF2->F2_SEQCAR== xFilial("SF2")+cCarga+cSeqCar }
	Else
		DbSelectArea(cAliasSF2)
		DbSetOrder(5)
		cIndSF2 := CriaTrab(Nil,.F.)
		cKey := IndexKey()
		cCondicao := 'F2_CARGA == "'+cCarga+'" .And. F2_SEQCAR == "'+cSeqCar+'" .And. '
		cCondicao += 'F2_TIPO <> "D" .And. F2_TIPO <> "B"'
		If cPaisLoc<>"BRA"
			cCondicao += ' .And. !(' + IsRemito(2,'SD2->D2_TIPODOC') + ')'
		EndIf
		IndRegua(cAliasSF2,cIndSF2,cKey,,cCondicao)
		nIndSF2 := RetIndex(cAliasSF2)
		#IFNDEF TOP
		dbSetIndex(cIndSF2+OrdBagExt())
		#ENDIF
		DbSetOrder(nIndSF2+1)
		dbGoTop()
		bWhile  := {|| (cAliasSF2)->(!Eof()) }
	EndIf
#ENDIF

While (cAliasSF2)->(!Eof()) .And. If(lQuery,.T.,Eval(bWhile))

	aPedidos := {}
	lSkip    := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco o SD2 para chegar ao pedido para pegar as³
	//³formas de pagamento                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(cAliasSF2)->F2_TIPO $ "DB"

		If !lQuery
			DbSelectArea(cAliasSD2)
			DbSetOrder(3)
			MsSeek(OsFilial(cAliasSD2,(cAliasSF2)->F2_FILIAL)+(cAliasSF2)->F2_DOC+(cAliasSF2)->F2_SERIE+(cAliasSF2)->F2_CLIENTE+(cAliasSF2)->F2_LOJA)
		EndIf

		nValMerc := 0
		aValDup  := {}

		cFilNf   := OsFilial("SF2",(cAliasSF2)->F2_FILIAL)
		cNota    := (cAliasSF2)->F2_DOC
		cSerie   := (cAliasSF2)->F2_SERIE
		cCliente := (cAliasSF2)->F2_CLIENTE
		cLoja    := (cAliasSF2)->F2_LOJA
		nDespesas:= (cAliasSF2)->F2_FRETE+(cAliasSF2)->F2_DESPESA+(cAliasSF2)->F2_SEGURO
		nFaturas := (cAliasSF2)->F2_VALFAT
		While (cAliasSD2)->(!Eof() .And. D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA == cFilNf+cNota+cSerie+cCliente+cLoja)

			If !lQuery
				DbSelectArea("SF4")
				DbSetOrder(1)
				MsSeek(OsFilial("SF4",(cAliasSD2)->D2_FILIAL)+(cAliasSD2)->D2_TES)
			EndIf

			nValMerc += (cAliasSD2)->D2_TOTAL
			nImpos   := Iif((cAliasSF4)->F4_INCSOL=="S".And.(cAliasSF4)->F4_DUPLIC=="S",(cAliasSD2)->D2_ICMSRET,0)
			AAdd(aValDup,{	(cAliasSD2)->D2_FILIAL,;		//1
							(cAliasSD2)->D2_DOC,;			//2
							(cAliasSD2)->D2_SERIE,;			//3
							(cAliasSD2)->D2_ITEM,;			//4
							(cAliasSD2)->D2_PEDIDO,;		//5
							(cAliasSD2)->D2_ITEMPV,;		//6
							(cAliasSD2)->D2_QUANT,;			//7
							(cAliasSD2)->D2_TOTAL+nImpos,;	//08
							(cAliasSF4)->F4_DUPLIC,;		//09
							0,;								//10 - Despesas acessorias
							0,;								//11 - Total da duplicata para este item
							0,;								//12 - Total de devolução para este item
							(cAliasSD2)->D2_TIPODOC})		//13

			DbSelectArea(cAliasSD2)
			(cAliasSD2)->(dbSkip())
			lSkip := .T.
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rateia as despesas acessorias                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRateio   := nDespesas
		nAcRateio := 0
		nValFat   := 0
		For nX := 1 To Len(aValDup)
			If nX <> Len(aValDup)
				aValDup[nX][10] := NoRound(aValDup[nX][8]*nRateio/nValMerc,2)
			Else
				aValDup[nX][10] := nRateio - nAcRateio
			EndIf
			nAcRateio += aValDup[nX][10]
			If	aValDup[nX][09] == "S" .And. !IsRemito(1,"'"+aValDup[nX][13]+"'")
				nValFat += aValDup[nX][8]+aValDup[nX][10]
			EndIf
		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rateia a diferenca do valor faturado           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nUlt      := 0
		nRateio   := nFaturas - nValFat
		nAcRateio := 0
		For nX := 1 To Len(aValDup)
			If aValDup[nX][09] == "S" .And. !IsRemito(1,"'"+aValDup[nX][13]+"'")
				If nX <> Len(aValDup)
					aValDup[nX][11] := NoRound((aValDup[nX][8]+aValdup[nX][10])*nRateio/nValFat,2)
					nUlt := nX
				Else
					aValDup[nX][11] := nRateio - nAcRateio
				EndIf
				nAcRateio += aValDup[nX][11]
			EndIf
		Next nX
		If	nRateio > nAcRateio .And. nUlt > 0
			aValDup[nUlt][11] += nRateio - nAcRateio
		EndIf
		// A Matriz aValDup contém todos os itens de nota fiscal de saída 
		// Na posição 12 de cada linha da matriz - item faturado - deve ser atualizado o valor da devolução dos itens
		// O alias SD1 foi indexado de pela serie, nota e item de saída (D1_NFORI,D1_SEIRORI, D1_ITEMORI)
		// Deve-se totalizar as devoluções no SD1 para o item faturado e atualizar a posição 12 da linha atual da Matriz aValDup
		For nX := 1 To Len(aValDup)
			//-- Busca as devolução deste item no SD1
#IFDEF TOP
			cAliasSD1 := GetNextAlias()
			cQuery := "SELECT "
			cQuery += "D1_DOC, D1_SERIE,   D1_FORNECE, D1_LOJA, D1_NFORI,  D1_SERIORI, D1_FORNECE, D1_LOJA, "
			cQuery += "D1_COD, D1_ITEMORI, D1_TOTAL,   D1_TES,  D1_VALDESC, D1_VALIPI, D1_ICMSRET, F4_INCSOL, D1_TIPODOC "
			cQuery += " FROM "
			cQuery += RetSqlName("SD1") + " SD1, "
			cQuery += RetSqlName("SF4") + " SF4  "
			cQuery += "WHERE "
			cQuery += "D1_FILIAL      = '"+OsFilial("SD1",aValDup[nX][1])+"' AND "
			cQuery += "D1_FORNECE     = '"+cCliente+"' AND "
			cQuery += "D1_LOJA        = '"+cLoja   +"' AND "
			cQuery += "D1_TIPO        = 'D' AND "
			cQuery += "SD1.D_E_L_E_T_ = ' ' AND "
			cQuery += "F4_FILIAL      = '"+OsFilial("SF4",xFilial("SD1"))+"' AND "
			cQuery += "F4_CODIGO      = D1_TES AND "
			cQuery += "F4_DUPLIC      = 'S' AND "
			cQuery += "SF4.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1,.T.,.T.)
			While (cAliasSD1)->(!EOF())
				nImpos := 0
				//-- Condicoes retiradas da consulta SQL (QUERY)
				If	(cAliasSD1)->D1_NFORI       = aValDup[nX][2] .AND. ;
					(cAliasSD1)->D1_SERIORI     = aValDup[nX][3] .AND. ;
					(cAliasSD1)->D1_ITEMORI     = aValDup[nX][4]

					If	!Empty((cAliasSD1)->D1_TES) .And. !IsRemito(1,(cAliasSD1)+"->D1_TIPODOC")
						nImpos := Iif(F4_INCSOL=="S",(cAliasSD1)->D1_ICMSRET,0)
						aValDup[nX][12] += (cAliasSD1)->(D1_TOTAL-D1_VALDESC+D1_VALIPI)+nImpos
						If aScan(aDevol,{|x| x[1]==(cAliasSD1)->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA,D1_NFORI+D1_SERIORI+D1_FORNECE+D1_LOJA+D1_COD+Alltrim(D1_ITEMORI))})==0
							AAdd(aDevol,{			(cAliasSD1)->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA,D1_NFORI+D1_SERIORI+D1_FORNECE+D1_LOJA+D1_COD+Alltrim(D1_ITEMORI))})
						EndIf
					EndIf
				EndIf
				(cAliasSD1)->(dbSkip())
			EndDo
			(cAliasSD1)->(dbCloseArea())
#ELSE
			DbSelectArea("SD1")
			DbSetOrder(nIndSD1)
			If	SD1->(MsSeek(OsFilial("SD1",aValDup[nX][1]) + aValDup[nX][2] + aValDup[nX][3] + aValDup[nX][4]))
				While !Eof() .And. SD1->D1_FILIAL + SD1->D1_NFORI + SD1->D1_SERIORI + AllTrim(SD1->D1_ITEMORI) ==;
				 OsFilial("SD1",aValDup[nX][1]) + aValDup[nX][2] + aValDup[nX][3] + aValDup[nX][4]
					nImpos := 0
					DbSelectArea("SF4")
					SF4->(DbSetOrder(1))
					If	SF4->(MsSeek(OsFilial("SF4",SD1->D1_FILIAL)+SD1->D1_TES))
						If	SF4->F4_DUPLIC == "S" .And. !Empty(SD1->D1_TES) .And. SD1->D1_TIPO=="D" .And. !IsRemito(1,"D1_TIPODOC")
							nImpos := Iif(SF4->F4_INCSOL=="S".And.SF4->F4_DUPLIC=="S",SD1->D1_ICMSRET,0)
							aValDup[nX][12] += SD1->(D1_TOTAL-D1_VALDESC+D1_VALIPI)+nImpos
							If aScan(aDevol,{|x| x[1]==SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA,D1_NFORI+D1_SERIORI+D1_FORNECE+D1_LOJA+D1_COD+Alltrim(D1_ITEMORI))})==0
								AAdd(aDevol,{			SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA,D1_NFORI+D1_SERIORI+D1_FORNECE+D1_LOJA+D1_COD+Alltrim(D1_ITEMORI))})
							EndIf
						EndIf
					EndIf
					DbSelectArea("SD1")
					SD1->(dbSkip())
				EndDo
			EndIf
#ENDIF
		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rateia por pedido                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aValDup)
			aValDup[nX][11] += (aValDup[nX][8]+aValdup[nX][10])
			If aValDup[nX][09] == "S" .And. !IsRemito(1,"'"+aValDup[nX][13]+"'")
				nY := aScan(aPedidos,{|x| x[2]==aValDup[nX][5]})
				If nY == 0
					AAdd(aPedidos, { aValDup[nX][1], aValDup[nX][5], aValDup[nX][11],aValDup[nX][12],cCliente+cLoja })
				Else
					aPedidos[nY][3] += aValDup[nX][11]
					aPedidos[nY][4] += aValDup[nX][12]
				EndIf
			EndIf
		Next nX

		For nY := 1 to Len(aPedidos)
			Do Case
				Case nTpAgl == 1 //Forma de pagto/
					cAglutina := ""
				Case nTpAgl == 2 //Forma de pagto/Pedido
					cAglutina := aPedidos[nY][2]
				Case nTpAgl == 3 //Forma de pagto/Cliente
					cAglutina := aPedidos[nY][5]
			EndCase

			DbSelectArea("SCV")
			SCV->(DbSetOrder(1)) //CV_FILIAL+CV_PEDIDO+CV_FORMAPG
			If SCV->(MsSeek(OsFilial("SCV",aPedidos[nY][1])+aPedidos[nY][2]))
				While SCV->(!Eof() .And. CV_FILIAL+CV_PEDIDO == OsFilial("SCV",aPedidos[nY][1])+aPedidos[nY][2])

					nValor    := aPedidos[nY][3] * (SCV->CV_RATFOR / 100)
					nValor    := xMoeda(nValor,1,nMoeda)

					nValorDev := aPedidos[nY][4] * (SCV->CV_RATFOR / 100)
					nValorDev := Round(xMoeda(nValorDev,nMoedaTit,nMoeda),2)

					nPosForma :=Ascan(aFormas,{|x| x[3] == SCV->CV_FORMAPG .And. x[2]==cAglutina})
					If nPosForma == 0
						AAdd(aFormas, {nMoeda,cAglutina,SCV->CV_FORMAPG,Tabela("24",SCV->CV_FORMAPG,.F.),nValor,nValorDev } )
					Else
						aFormas[nPosForma][5] += nValor
						aFormas[nPosForma][6] += nValorDev
					EndIf
					SCV->(dbSkip())
				EndDo
			Else
				nValor    := aPedidos[nY][3]
				nValor    := xMoeda(nValor,nMoedaTit,nMoeda)

				nValorDev := aPedidos[nY][4]
				nValorDev := Round(xMoeda(nValorDev,nMoedaTit,nMoeda),2)

				nPosForma :=Ascan(aFormas,{|x| x[3] == Space(Len(SCV->CV_FORMAPG)) .And. x[2]==cAglutina })
				If nPosForma == 0
					AAdd(aFormas, {nMoeda,cAglutina,Space(Len(SCV->CV_FORMAPG)),Space(30),nValor,nValorDev})
				Else
					aFormas[nPosForma][5] += nValor
					aFormas[nPosForma][6] += nValorDev
				EndIf
			EndIf

		Next nY

	EndIf

	If !lQuery .Or. !lSkip
		DbSelectArea(cAliasSF2)
		(cAliasSF2)->(dbSkip())
	EndIf

EndDo
	
If lQuery
	(cAliasSF2)->(dbCloseArea())
	DbSelectArea("SF2")
	DbSetOrder(1)
EndIf

RestArea( aArea )
Return( aFormas )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsCargaNf ³ Autor ³ Henry Fila            ³ Data ³27.07.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que retorna clientes e respecitvas notas da carga     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Carga da tabela de solicitacao de compra              ³±±
±±³          ³ExpC2: Sequencia                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³aClientes                                                    ³±±
±±³          ³    [1]-Filial SA1                                           ³±±
±±³          ³    [2]-Filial SF2                                           ³±±
±±³          ³    [3]-Codigo do Cliente                                    ³±±
±±³          ³    [4]-Loja                                                 ³±±
±±³          ³    [5]-Nome                                                 ³±±
±±³          ³    [6]-aNotas                                               ³±±
±±³          ³        [1]-Numero do documento de saida                     ³±±
±±³          ³        [2]-Serie                                            ³±±
±±³          ³        [3]-Duplicata                                        ³±±
±±³          ³        [4]-Prefixo                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsCargaNf(cCarga,cSeqCar)
Local aArea     := GetArea()
Local aClientes := {}
Local cAliasSF2 := "SF2"
Local cAliasSA1 := "SA1"
Local cQuery    := ""
Local cIndSF2   := ""
Local cCondicao := ""
Local cKey      := ""
Local nPosCli   := 0
Local nIndSF2   := 0
Local lQuery    := .F.

DbSelectArea("SF2")
DbSetOrder(5) //F2_FILIAL+F2_CARGA+F2_SEQCAR+F2_SERIE+F2_DOC+F2_CLIENTE+F2_LOJA
#IFDEF TOP
	cAliasSF2 := "OsCargaNf"
	cAliasSA1 := "OsCargaNf"
	lQuery := .T.
	cQuery := "SELECT F2_FILIAL, F2_CARGA, F2_SEQCAR, F2_SEQENT, F2_CLIENTE, F2_LOJA, F2_DOC, F2_SERIE, F2_DUPL, F2_PREFIXO, F2_TIPO, A1_NOME "
	cQuery += "FROM "+RetSqlName("SF2")+" SF2, "+RetSqlName("SA1")+" SA1 "
	cQuery += "WHERE "
	If nTipoOper == 1
		cQuery += "SF2.F2_FILIAL='"+xFilial("SF2")+"' AND "
	EndIf
	cQuery += "SF2.F2_CARGA   = '"+cCarga +"' AND "
	cQuery += "SF2.F2_SEQCAR  = '"+cSeqCar+"' AND "
	cQuery += "SF2.D_E_L_E_T_ = ' ' AND "
	//-- Cadastro de Clientes
	cQuery += "SA1.A1_FILIAL  = '"+xFilial("SA1")+"' AND "
	cQuery += "SA1.A1_COD     = SF2.F2_CLIENTE AND "
	cQuery += "SA1.A1_LOJA    = SF2.F2_LOJA    AND "
	cQuery += "SA1.D_E_L_E_T_=' '"
	cQuery += "ORDER BY F2_FILIAL,F2_CARGA,F2_SEQCAR,F2_SERIE,F2_DOC,F2_CLIENTE,F2_LOJA"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF2,.T.,.T.)
#ELSE
	cIndSF2 := CriaTrab(NIL,.F.)
	cKey := "F2_FILIAL+F2_CARGA+F2_SEQCAR+F2_SERIE+F2_DOC+F2_CLIENTE+F2_LOJA"
	If nTipoOper == 1
		cCondicao += "F2_FILIAL='"+xFilial("SF2")+"' .And. "
	EndIf
	cCondicao += 'F2_CARGA == "'+cCarga+'" .And. F2_SEQCAR == "'+cSeqCar+'" .And.'
	cCondicao += 'F2_TIPO <> "D" .And. F2_TIPO <> "B"'
	IndRegua(cAliasSF2,cIndSF2,cKey,,cCondicao)
	nIndSF2 := RetIndex(cAliasSF2)
	dbSetIndex(cIndSF2+OrdBagExt())
	DbSetOrder(nIndSF2+1)
	SF2->(dbGoTop())
#ENDIF

SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD+A1_LOJA
DbSelectArea(cAliasSF2)
While (cAliasSF2)->(!EOF())
	If !(cAliasSF2)->F2_TIPO $ "DB"
		nPosCli := Ascan(aClientes,{|x| x[1]+x[3]+x[4] == OsFilial("SA1",(cAliasSF2)->F2_FILIAL)+(cAliasSF2)->F2_CLIENTE+(cAliasSF2)->F2_LOJA})
		If nPosCli == 0
			If !lQuery
				//-- Retorna nome do cliente
				SA1->(MsSeek(OsFilial("SA1",(cAliasSF2)->F2_FILIAL)+(cAliasSF2)->F2_CLIENTE+(cAliasSF2)->F2_LOJA))
			EndIf
			AAdd(aClientes,{OsFilial("SA1",(cAliasSF2)->F2_FILIAL),(cAliasSF2)->F2_FILIAL,(cAliasSF2)->F2_CLIENTE,(cAliasSF2)->F2_LOJA,(cAliasSA1)->A1_NOME,{}})
			nPosCli := Len(aClientes)
		EndIf
		//-- Acrescenta numero + serie da nota e duplicata + prefixo
		AAdd(aClientes[nPosCli][6],{(cAliasSF2)->F2_DOC,(cAliasSF2)->F2_SERIE,(cAliasSF2)->F2_DUPL,(cAliasSF2)->F2_PREFIXO})
	EndIf
	(cAliasSF2)->(dbSkip())
EndDo

If lQuery
	(cAliasSF2)->(dbCloseArea())
EndIf

//-- Indica se na prestacao de contas os titulos serao mostrados em ordem de entrega da carga. 1=Sim;2=Nao
If SuperGetMv("MV_PRSTORD",.F.,"2") == "1"
	aClientes := aSort(aClientes,,,{|x,y| x[2]+x[3]+x[4] < y[2]+y[3]+y[4] } )
EndIf

RestArea(aArea)
Return(aClientes)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsSeqEnt  ³ Autor ³ Henry Fila            ³ Data ³27.07.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que retorna a sequencia de entrega de um determinado  ³±±
±±³          ³pedido dentro de uma carga                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero da Carga                                       ³±±
±±³          ³ExpC2: Sequencia                                             ³±±
±±³          ³ExpC2: Numero do Pedido                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 : Sequencia de entrega                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsSeqEnt(cCarga,cSeqCar,cPedido)
Local aArea    := GetArea()
Local aAreaDAI := DAI->(GetArea())
Local nSeqInc  := SuperGetMV("MV_OMSENTR",.F.,5)
Local cSeqEnt  := ""

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca no DAI o numero da sequencia de entrega caso o pedido              ³
//³ja exista na carga de destino                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("DAI")
DbSetOrder(4)
If MsSeek(xFilial("DAI")+cPedido+cCarga+cSeqCar)
	cSeqEnt := DAI->DAI_SEQUEN
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura a proxima sequencia disponivel na carga de destino   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("DAI")
	DbSetOrder(1)
	MsSeek(xFilial("DAI")+cCarga+cSeqCar+'zzzzzz',.T.)
	dbSkip(-1)
	If Eof() .Or. cCarga+cSeqCar <> DAI->DAI_COD+DAI->DAI_SEQCAR
		cSeqEnt := "000005"
	Else
		nSeqInc := IIF(nSeqInc > 0,nSeqInc,5)
		cSeqEnt := StrZero(Val(DAI_SEQUEN)+nSeqInc,6)
	EndIf
EndIf

RestArea( aAreaDAI )
RestArea( aArea    )

Return( cSeqEnt )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsVlEntCom³ Autor ³ Henry Fila            ³ Data ³10.12.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que Valida a Entrega Compartilhada no modulo OMS      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Filial da tabela DAK (Cargas).                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 : Sequencia de entrega                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar a integridade das tabe-³±±
±±³          ³las verificando se e possivel realizar a entrega compartilha-³±±
±±³          ³da, tendo o seguinte criterio :                              ³±±
±±³          ³   E necessario que a tabela de rotas, zonas e setores este- ³±±
±±³          ³ja compartilhada  e a de clientes por setor igual ao SA1     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsVlEntCom(cFilcar)
Local nTipo  := 0
Local aArea  := GetArea()
Local lFilPv := (DAI->(FieldPos("DAI_FILPV")) > 0)

Default cFilCar := cFilAnt

Do Case

	Case !lFilPv .And. !OlCheck(cFilCar)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tipo 1 - Busca filial do metodo padrao                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTipo := 1

	Case lFilPv .And. If(FindFunction("fwFilial"),Empty(fwFilial("DAK")),Empty(xFilial("DAK"))) .And. !OlCheck(cFilCar)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tipo 2 busca filiais de/ate no sistema em todas as rotinas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTipo := 2

	Case lFilPv .And. OlCheck(cFilCar)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tipo 3 - Busca filial de/ate em todas as rotinas          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTipo := 3

	OtherWise
		nTipo := 1

EndCase

RestArea( aArea )

Return( nTipo )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsFilial  ³ Autor ³ Henry Fila            ³ Data ³10.12.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que faz o tratamento de filiais                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Alias solicitado                                     ³±±
±±³          ³ExpC2 : Filial de destino                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 : Filial do alias desejado                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsFilial(cAlias,cCodFil)
Local cRetFil := ""

DEFAULT cCodFil := cFilAnt

If	If(FindFunction("fwFilial"),Empty(fwFilial(cAlias)),Empty(xFilial(cAlias))) .Or. Empty(cCodFil)
	cRetFil := xFilial(cAlias)
Else
	cRetFil := cCodFil
EndIf

Return( cRetFil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsFilQry  ³ Autor ³ Henry Fila            ³ Data ³10.12.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que faz o tratamento de filiais para query's          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Alias solicitado                                     ³±±
±±³          ³ExpC2 : Expressao para ser colocada quando o alias for exclu-³±±
±±³          ³        sivo (campo de ligacao)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 : Expressao com a Filial desejada                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsFilQry(cAlias,cFilQry)
Local cExpFil := ""

DEFAULT cFilQry := ""

If	If(FindFunction("fwFilial"),Empty(fwFilial(cAlias)),Empty(xFilial(cAlias))) .Or. Empty(cFilQry)
	cExpFil := "'"+xFilial(cAlias)+"'"
Else
	cExpFil := cFilQry
EndIf

Return( cExpFil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsFilOpe  ³ Autor ³ VICCO                 ³ Data ³04.11.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que retorna filial se excl.docto de saida gerado      ³±±
±±³          ³atraves de carga na filial do admin. operador logistico      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Cod. da Carga                                        ³±±
±±³          ³ExpC2 : Seq. da Carga                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 : Expressao com filial do admin. operador logistico    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsFilOpe(cCarga,cSeqCar,cSeqEnt,cCliente,cLoja,cPedido)
Local aArea     := GetArea()
Local lOperador := (SuperGetMV("MV_APDLOPE", .F., .F.).And.IntDL())
Local cFilOpera := SuperGetMV("MV_APDLFOP", .F., "")
Local lFilPv    := (DAI->(FieldPos("DAI_FILPV")) > 0)
Local cFilRet   := xFilial("DAK")
Local cAliasDAI := "DAI"

If	lOperador .And. lFilPv .And. !Empty(cFilRet) .And. cFilOpera <> cFilAnt
	DbSelectArea("DAI")
	DAI->(DbSetOrder(1)) //DAI_FILIAL+DAI_COD+DAI_SEQCAR+DAI_SEQUEN+DAI_PEDIDO
	#IFDEF TOP
		If	TcSrvType() <> "AS/400"
			lQuery    := .T.
			cAliasDAI := GetNextAlias()
			cQuery := "SELECT 1 FROM "
			cQuery += RetSqlName("DAI")+ " DAI, "
			cQuery += " WHERE "
			cQuery += "DAI_FILIAL = '"+cFilOpera+"' AND "
			cQuery += "DAI_COD    = '"+cCarga   +"' AND "
			cQuery += "DAI_SEQCAR = '"+cSeqCar  +"' AND "
			cQuery += "DAI_SEQUEN = '"+cSeqEnt +"' AND "
			cQuery += "DAI_PEDIDO = '"+cPedido  +"' AND "
			cQuery += "DAI_CLIENT = '"+cCliente +"' AND "
			cQuery += "DAI_LOJA   = '"+cLoja    +"' AND "
			cQuery += "DAI_FILPV  = '"+xFilial("SC9")+"' AND "
			cQuery += "DAI.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAI,.T.,.T.)
			DbSelectArea(cAliasDAI)
			If	(cAliasDAI)->(!Eof())
				cFilRet := cFilOpera
			EndIf
			dbCloseArea()
		EndIf
	#ENDIF
EndIf
RestArea( aArea )

Return( cFilRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsRoteiro ³ Autor ³ Henry Fila            ³ Data ³10.12.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que traz a roteirizacao de determinadas informacoes   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Rota                                                 ³±±
±±³          ³ExpC2 : Zona                                                 ³±±
±±³          ³ExpC3 : Setor                                                ³±±
±±³          ³ExpC4 : Cliente                                              ³±±
±±³          ³ExpC5 : Loja                                                 ³±±
±±³          ³ExpC6 : Cep                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1 : Array com a roteirizacao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsRoteiro(cRota,cZona,cSetor,cCliente,cLoja,cCep,nDirecao,lAll)
Local aArea      := GetArea()
Local aRetorno   := {}
Local aControle1 := {}
Local aControle2 := {}

Local cQuery     := ""
Local cAliasQry  := ""

Local lQuery     := .F.

Local nPosZona   := 0

Default lAll     := .F.
Default nDirecao := 1

If Empty(cRota)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao mandou rota e nao mandou zona                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cZona)        //nao mandei rota e nao mandei zona

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nao mandou rota, nao mandou zona e nao mandou setor , somente o cliente       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(cSetor)

			DA7->(DbSetOrder(2))
			If DA7->(MsSeek(xFilial("DA7")+cCliente+cLoja))

				While DA7->(!Eof()) .And. DA7->DA7_FILIAL+DA7->DA7_CLIENT+DA7->DA7_LOJA == ;
					xFilial("DA7")+cCliente+cLoja

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se traz todos os dados (rota, zona e setor do cliente      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					If lAll

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Busca as rotas do cliente                                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

						DA9->(DbSetOrder(2))
						If DA9->(MsSeek(xFilial("DA9")+DA7->DA7_PERCUR+DA7->DA7_ROTA))

							While DA9->(!Eof()) .And. DA9->DA9_FILIAL+DA9->DA9_PERCUR+DA9->DA9_ROTA == ;
								xFilial("DA9")+DA7->DA7_PERCUR+DA7->DA7_ROTA

								DA8->(DbSetOrder(1))
								If DA8->(MsSeek(xFilial("DA8")+DA9->DA9_ROTEIR))

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Adiciona no array a rota,zona e setor do cliente                ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

									AAdd(aRetorno, {DA8->DA8_COD,DA7->DA7_PERCUR,DA7->DA7_ROTA } )

								EndIf

								DA9->(dbSkip())

							EndDo

						EndIf

					Else

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Adiciona no array o setor do cliente                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

						AAdd(aRetorno, (DA7->DA7_ROTA ) )

					EndIf

					DA7->(dbSkip())

				EndDo

			EndIf


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nao mandou rota, nao mandou zona, somenteo SETOR                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Direcao 1 traz os clientes do setor                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If nDirecao == 1

				#IFDEF TOP

					If TcSrvType() <> "AS/400"

						cAliasQry := "TOPDA7"
						lQuery    := .T.

						cQuery := "SELECT DA7_FILIAL,DA7_PERCUR,DA7_ROTA,DA7_CLIENT,DA7_LOJA FROM "
						cQuery += RetSqlName("DA7") + " DA7 "
						cQuery += "WHERE "
						cQuery += "DA7.DA7_FILIAL = '"+xFilial("DA7")+"' AND "
						cQuery += "DA7.DA7_ROTA = '"+cSetor+"' AND "
						cQuery += "DA7.D_E_L_E_T_ = ' ' "

						cQuery := ChangeQuery(cQuery)

						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
					Else

				#ENDIF
						cAliasQry := "DA7"

				#IFDEF TOP
					EndIf
				#ENDIF

				DbSelectArea(cAliasQry)

				If !lQuery
					DbSetOrder(1)
					MsSeek(xFilial(cAliasQry))
				EndIf

				While !Eof() .And. xFilial(cAliasQry) == (cAliasQry)->DA7_FILIAL

					If (cAliasQry)->DA7_ROTA == cSetor
						AAdd(aRetorno, {(cAliasQry)->DA7_CLIENT,(cAliasQry)->DA7_LOJA})
					EndIf

					DbSelectArea(cAliasQry)
					dbSkip()

				EndDo


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Direcao 2 traz as ZONAS do setor                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else

				#IFDEF TOP

					If TcSrvType() <> "AS/400"

						cAliasQry := "TOPDA9"
						lQuery    := .T.

						cQuery := "SELECT DA9_FILIAL,DA9_ROTEIR,DA9_PERCUR,DA9_ROTA FROM "
						cQuery += RetSqlName("DA9") + " DA9 "
						cQuery += "WHERE "
						cQuery += "DA9.DA9_FILIAL = '"+xFilial("DA9")+"' AND "
						cQuery += "DA9.DA9_ROTA = '"+cSetor+"' AND "
						cQuery += "DA9.D_E_L_E_T_ = ' ' "

						cQuery := ChangeQuery(cQuery)

						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
					Else

				#ENDIF
						cAliasQry := "DA9"

				#IFDEF TOP
					EndIf
				#ENDIF

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Traz ROTA e ZONA do setor selecionado                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				DbSelectArea(cAliasQry)
				If !lQuery
					DbSetOrder(1)
					MsSeek(xFilial(cAliasQry))
				EndIf

				While !Eof() .And. xFilial(cAliasQry) == (cAliasQry)->DA9_FILIAL

					If (cAliasQry)->DA9_ROTA == cSetor

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Traz AS ROTAS E ZONAS do setor selecionado                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

						If lAll
							If Ascan(aRetorno,{|x| x[1]+x[2] == (cAliasQry)->DA9_ROTEIR+(cAliasQry)->DA9_PERCUR } ) == 0
								AAdd(aRetorno, {(cAliasQry)->DA9_ROTEIR,(cAliasQry)->DA9_PERCUR})
							EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Traz SOMENTE AS ZONAS do setor selecionado                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Else

							If Ascan(aRetorno,{|x| x[1] == (cAliasQry)->DA9_PERCUR } ) == 0
								AAdd(aRetorno, {(cAliasQry)->DA9_PERCUR})
							EndIf

						EndIf

					EndIf

					DbSelectArea(cAliasQry)
					dbSkip()

				EndDo

			EndIf

		EndIf

	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Somente a ZONA                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If Empty(cSetor)

			If nDirecao == 1

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Traz todos os setores da zona                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				#IFDEF TOP

					If TcSrvType() <> "AS/400"

						cAliasQry := "TOPDA6"
						lQuery    := .T.

						cQuery := "SELECT DA6_FILIAL,DA6_PERCUR,DA6_ROTA FROM "
						cQuery += RetSqlName("DA6") + " DA6 "
						cQuery += "WHERE "
						cQuery += "DA6.DA6_FILIAL = '"+xFilial("DA6")+"' AND "
						cQuery += "DA6.DA6_PERCUR = '"+cZona+"' AND "
						cQuery += "DA6.D_E_L_E_T_ = ' ' "

						cQuery := ChangeQuery(cQuery)

						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
					Else

				#ENDIF
						cAliasQry := "DA6"

				#IFDEF TOP
					EndIf
				#ENDIF

				DbSelectArea(cAliasQry)
				If !lQuery
					DbSetOrder(1)
					MsSeek(xFilial(cAliasQry))
				EndIf

				While !Eof() .And. xFilial(cAliasQry) == (cAliasQry)->DA6_FILIAL

					If (cAliasQry)->DA6_PERCUR == cZona

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Traz os SETORES E OS CLIENTES da zona selecionada               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

						If lAll

							DbSelectArea("DA7")
							DbSetOrder(1)
							If MsSeek(xFilial("DA7")+ (cAliasQry)->DA6_PERCUR+(cAliasQry)->DA6_ROTA)
								While !Eof() .And. DA7->DA7_FILIAL+DA7->DA7_PERCUR+DA7->DA7_ROTA == ;
									xFilial("DA7")+ (cAliasQry)->DA6_PERCUR+(cAliasQry)->DA6_ROTA

									If Ascan(aRetorno,{|x| x[1] == (cAliasQry)->DA6_ROTA}) == 0
										AAdd(aRetorno, {(cAliasQry)->DA6_ROTA,{{DA7->DA7_CLIENT,DA7->DA7_LOJA}}})
									Else
										AAdd(aRetorno[Len(aRetorno)][2], {DA7->DA7_CLIENT,DA7->DA7_LOJA} )
									EndIf

									DA7->(dbSkip())

								EndDo

							EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Traz SOMENTE AS ZONAS do setor selecionado                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Else

							If Ascan(aRetorno,{|x| x[1] == (cAliasQry)->DA6_PERCUR } ) == 0
								AAdd(aRetorno,{(cAliasQry)->DA6_PERCUR,{}})
							EndIf

						EndIf

					EndIf

					DbSelectArea(cAliasQry)
					dbSkip()

				EndDo

			Else

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Traz todas as ROTAS da ZONA                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				#IFDEF TOP

					If TcSrvType() <> "AS/400"

						cAliasQry := "TOPDA9"
						lQuery    := .T.

						cQuery := "SELECT DA9_FILIAL,DA9_ROTEIR,DA9_PERCUR,DA9_ROTA FROM "
						cQuery += RetSqlName("DA9") + " DA9 "
						cQuery += "WHERE "
						cQuery += "DA9.DA9_FILIAL = '"+xFilial("DA9")+"' AND "
						cQuery += "DA9.DA9_PERCUR = '"+cZona+"' AND "
						cQuery += "DA9.D_E_L_E_T_ = ' ' "

						cQuery := ChangeQuery(cQuery)

						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
					Else

				#ENDIF
						cAliasQry := "DA9"

				#IFDEF TOP
					EndIf
				#ENDIF

				DbSelectArea(cAliasQry)
				If !lQuery
					DbSetOrder(1)
					MsSeek(xFilial(cAliasQry))
				EndIf

				While !Eof() .And. xFilial(cAliasQry) == (cAliasQry)->DA9_FILIAL

					If (cAliasQry)->DA9_PERCUR == cZona
						If Ascan(aRetorno,{|x| x[1] == (cAliasQry)->DA9_ROTEIR} ) == 0
							AAdd(aRetorno,{(cAliasQry)->DA9_ROTEIR})
						EndIf
					EndIf

					DbSelectArea(cAliasQry)
					dbSkip()
				EndDo

			EndIf

		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Traz todas as ROTAS da ZONA e do SETOR (ZONA E SETOR PREENCHIDO)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			#IFDEF TOP

				If TcSrvType() <> "AS/400"

					cAliasQry := "TOPDA9"
					lQuery    := .T.

					cQuery := "SELECT DA9_FILIAL,DA9_ROTEIR,DA9_PERCUR,DA9_ROTA FROM "
					cQuery += RetSqlName("DA9") + " DA9 "
					cQuery += "WHERE "
					cQuery += "DA9.DA9_FILIAL = '"+xFilial("DA9")+"' AND "
					cQuery += "DA9.DA9_PERCUR = '"+cZona+"' AND "
					cQuery += "DA9.DA9_ROTA = '"+cSetor+"' AND "
					cQuery += "DA9.D_E_L_E_T_ = ' ' "

					cQuery := ChangeQuery(cQuery)

					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
				Else

			#ENDIF
					cAliasQry := "DA9"

			#IFDEF TOP
				EndIf
			#ENDIF

			DbSelectArea(cAliasQry)
			If !lQuery
				DbSetOrder(1)
				MsSeek(xFilial(cAliasQry))
			EndIf

			While !Eof() .And. xFilial(cAliasQry) == (cAliasQry)->DA9_FILIAL

				If (cAliasQry)->DA9_PERCUR == cZona .And. (cAliasQry)->DA9_ROTA == cSetor

					If Ascan(aRetorno,{|x| x[1] == (cAliasQry)->DA9_ROTEIR} ) == 0						
						AAdd(aRetorno,{(cAliasQry)->DA9_ROTEIR})
					EndIf

				EndIf

				DbSelectArea(cAliasQry)
				dbSkip()

			Enddo

		EndIf

	EndIf

Else                       //mandei rota

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Traz todas as ROTAS da ZONA e do SETOR (ZONA E SETOR PREENCHIDO)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	#IFDEF TOP

		If TcSrvType() <> "AS/400"

			cAliasQry := "TOPDA9"
			lQuery    := .T.

			cQuery := "SELECT DA9_FILIAL,DA9_ROTEIR,DA9_PERCUR,DA9_ROTA FROM "
			cQuery += RetSqlName("DA9") + " DA9 "
			cQuery += "WHERE "
			cQuery += "DA9.DA9_FILIAL = '"+xFilial("DA9")+"' AND "
			cQuery += "DA9.DA9_ROTEIR = '"+cRota+"' AND "
			cQuery += "DA9.D_E_L_E_T_ = ' ' "

			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
		Else

	#ENDIF
			cAliasQry := "DA9"

	#IFDEF TOP
		EndIf
	#ENDIF

	DbSelectArea(cAliasQry)
	If !lQuery
		DbSetOrder(1)
		MsSeek(xFilial(cAliasQry)+cRota)
	EndIf

	While !Eof() .And. (cAliasQry)->DA9_FILIAL+(cAliasQry)->DA9_ROTEIR == ;
			xFilial(cAliasQry)+cRota

		If lAll


			DbSelectArea("DA7")
			DbSetOrder(1)
			If MsSeek(xFilial("DA7")+(cAliasQry)->DA9_PERCUR+(cAliasQry)->DA9_ROTA)

				While !Eof() .And. DA7->DA7_FILIAL+DA7->DA7_PERCUR+DA7->DA7_ROTA == ;
						xFilial("DA7")+ (cAliasQry)->DA9_PERCUR+(cAliasQry)->DA9_ROTA									

					If Ascan(aRetorno,{ |x| x[1]+x[2] == (cAliasQry)->DA9_PERCUR + (cAliasQry)->DA9_ROTA} ) == 0
						AAdd(aRetorno,{ (cAliasQry)->DA9_PERCUR,(cAliasQry)->DA9_ROTA,{{DA7->DA7_CLIENT,DA7->DA7_LOJA}}} )
					Else
						AAdd(aRetorno[Len(aRetorno)][3], {DA7->DA7_CLIENT,DA7->DA7_LOJA} )
					EndIf

					DbSelectArea("DA7")
					dbSkip()

				EndDo
			EndIf

		Else
			If Ascan(aRetorno,{ |x| x[1]+x[2] == (cAliasQry)->DA9_PERCUR + (cAliasQry)->DA9_ROTA} ) == 0						
				AAdd(aRetorno,{ (cAliasQry)->DA9_PERCUR,(cAliasQry)->DA9_ROTA} )
			EndIf
		EndIf

		DbSelectArea(cAliasQry)
		dbSkip()

	Enddo

EndIf

If lQuery
	DbSelectArea(cAliasQry)
	dbCloseArea()
	DbSelectArea("DAK")
EndIf

RestArea( aArea )

Return( aRetorno )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMSFILCG  ³ Autor ³ Henry Fila            ³ Data ³19.12.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Traz todas as Filiais correspondentes a uma carga            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Numero da Carga                                      ³±±
±±³          ³ExpC2 : Sequencia da Carga                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1 : Array com as filiais da carga                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo retornar todas as filiais de   ³±±
±±³          ³uma determinada carga                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsFilCg(cCarga,cSeqCar)

Local aArea    := GetArea()
Local aAreaDAI := DAI->(GetArea())
Local aRetorno := {}
Local cAlias   := "DAI"
Local lQuery   := .F.

#IFDEF TOP
	Local cQuery   := ""
#ENDIF

#IFDEF TOP
	If TcSrvType() <> "AS/400"

		lQuery := .T.
		cAlias := "TOPDAI"

		cQuery := "SELECT DAI_FILPV "
		cQuery += "FROM "+RetSqlName("DAI")+ " DAI "
		cQuery += "WHERE "
		cQuery += "DAI_FILIAL = '"+xFilial("DAI")+"' AND "
		cQuery += "DAI_COD = '"+cCarga+"' AND "
		cQuery += "DAI_SEQCAR = '"+cSeqCar+"' AND "
		cQuery += "DAI.D_E_L_E_T_ = ' '"

		cQuery += "GROUP BY DAI_FILPV"

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

		While !Eof()

			If aScan(aRetorno,(cAlias)->DAI_FILPV) == 0
				AAdd(aRetorno,(cAlias)->DAI_FILPV)
			EndIf

			DbSelectArea(cAlias)
			dbSkip()

		EndDo
	Else
#ENDIF
		DbSelectArea(cAlias)
		DbSetOrder(1)
		MsSeek(xFilial(cAlias)+cCarga+cSeqCar)

		While !Eof() .And. (cAlias)->DAI_FILIAL == xFilial("DAI") .And. ;
					(cAlias)->DAI_COD == cCarga .And.;
					(cAlias)->DAI_SEQCAR == cSeqCar

			If aScan(aRetorno,(cAlias)->DAI_FILPV) == 0
				AAdd(aRetorno,(cAlias)->DAI_FILPV)
			EndIf

			DbSelectArea(cAlias)
			dbSkip()
		EndDo
#IFDEF TOP
	EndIf
#ENDIF
If lQuery
	DbSelectArea(cAlias)
	dbCloseArea()
	DbSelectArea("DAI")
EndIf
RestArea( aAreaDAI )
RestArea( aArea    )

Return( aRetorno )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSSEQCAR  ³ Autor ³ Henry Fila            ³ Data ³19.12.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Traz a proxima sequencia de carga                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Numero da Carga                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 : Numero da proxima sequencia da carga                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo retornar todas as filiais de   ³±±
±±³          ³uma determinada carga                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsSeqCar(cCarga)

Local aArea      := GetArea()
Local aAreaDAK   := DAK->(GetArea())

Local cAliasDAK  := "DAK"
Local cNextSeq   := "01"

Local nSequencia := 1

#IFDEF TOP
	Local cQuery     := ""
	Local lQuery     := .F.
#ENDIF

#IFDEF TOP
	If TcSrvType() <> 'AS/400'

		lQuery    := .T.
		cAliasDAK := "QRYDAK"

		cQuery := "SELECT * FROM "
		cQuery += RetSqlName("DAK")+ " DAK "
		cQuery += "WHERE "
		cQuery += "DAK_FILIAL ='"+xFilial("DAK")+"' AND "
		cQuery += "DAK_COD ='"+cCarga+"' AND "
		cQuery += "DAK.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)
		dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDAK,.F.,.T.)

	Else
#ENDIF
		DbSelectArea("DAK")
		DbSetOrder(1)
		MsSeek(xFilial("DAK")+cCarga)
#IFDEF TOP
	EndIf
#ENDIF

DbSelectArea(cAliasDAK)

While (cAliasDAK)->(!Eof()) .And. (cAliasDAK)->DAK_FILIAL == xFilial("DAK") .And. ;
	(cAliasDAK)->DAK_COD == cCarga

	nSequencia++
	cNextSeq := StrZero(nSequencia,2)

	dbSkip()
EndDo

If lQuery
	DbSelectArea(cAliasDAK)
	dbCloseArea()
EndIf

RestArea( aAreaDAK )
RestArea( aArea    )

Return( cNextSeq )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OSBLQEXEC ³ Autor ³ Henry Fila            ³ Data ³19.12.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Identifica se a carga tem bloqueio de execucao de servico    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Numero da Carga                                      ³±±
±±³          ³ExpC2 : Sequencia da Carga                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 : .T. Tem execucao em andamentoa carga                 ³±±
±±³          ³        .F. Nao tem execucao em andamento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo retornar todas as filiais de   ³±±
±±³          ³uma determinada carga                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsBlqExec(cCarga,cSeqCar)

Local aArea     := GetArea()
Local aAreaDCF  := DCF->(GetArea())

Local bWhile    := {|| }

Local cQuery    := ""
Local cAliasDCF := "DCF"

Local lQuery    := .F.
Local lBloqueio := .F.
Local lCpoSeq   := (DCF->(FieldPos("DCF_SEQCAR")) > 0)



#IFDEF TOP

	If TcSrvType() != "AS/400"

		lQuery    := .T.
		cAliasDCF := "TRBDCF"

		cQuery := "SELECT * "
		cQuery += "FROM "+RetSqlName("DCF") + " DCF "
		cQuery += "WHERE "
		cQuery += "DCF_FILIAL = '"+xFilial("DCF")+"' AND "
		cQuery += "DCF_CARGA = '"+cCarga+"' AND "
		If DCF->(FieldPos("DCF_SEQCAR")) > 0
			cQuery += "DCF_SEQCAR = '"+cSeqCar+"' AND "
		EndIf
		cQuery += "DCF.D_E_L_E_T_ = ' '"

		cQuery := ChangeQuery(cQuery)
		dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDCF,.F.,.T.)


	Else
#ENDIF

		DbSelectArea("DCF")
		DbSetOrder(4)
		If lCpoSeq
			MsSeek(xFilial("DCF")+cCarga+cSeqCar)
		Else
			MsSeek(xFilial("DCF")+cCarga)
		EndIf

#IFDEF TOP
	EndIf
#ENDIF


If lCpoSeq
	bWhile := {||	(cAliasDCF)->(!Eof()) .And. (cAliasDCF)->DCF_FILIAL == xFilial("DCF") .And. ;
					(cAliasDCF)->DCF_CARGA == cCarga .And. ;
					(cAliasDCF)->DCF_SEQCAR == cSeqCar }
Else
	bWhile := {||	(cAliasDCF)->(!Eof()) .And. (cAliasDCF)->DCF_FILIAL == xFilial("DCF") .And. ;
					(cAliasDCF)->DCF_CARGA == cCarga  }

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a carga ja existe execucao de servico em andamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While Eval(bWhile)

		If (cAliasDCF)->DCF_STSERV == "2"
			lBloqueio := .T.
		Exit
	EndIf

	(cAliasDCF)->(dbSkip())

EndDo

If lQuery
	DbSelectArea(cAliasDCF)
	dbCloseArea()

	DbSelectArea("DAK")
	DbSetOrder(1)
EndIf

RestArea( aAreaDCF )
RestArea( aArea    )

Return( lBloqueio )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsCgDesp  ³ Autor ³ Henry Fila            ³ Data ³27.07.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que retorna os valores de despesas acessorias  da     ³±±
±±³          ³carga                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Carga                                                 ³±±
±±³          ³ExpC2: Sequencia                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Valor total das despesas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsCgDesp(cCarga,cSeqCar)

Local aArea    := GetArea()
Local aAreaSF2 := SF2->(GetArea())

Local nTotDesp := 0
Local nTipoOper := OsVlEntCom()

Local cQuery   := ""
Local cAliasSF2:= "SF2"

Local lQuery   := .F.

#IFDEF TOP
	If TcSrvType() <> "AS/400"

		lQuery    := .T.
		cAliasSF2 := "QRYSF2"

		cQuery := "SELECT SUM(F2_DESPESA+F2_SEGURO+F2_FRETE) TOTDESP "
		cQuery += "FROM "+ RetSqlName("SF2")+" SF2 "
		cQuery += " WHERE "
		If nTipoOper == 1
			cQuery += "SF2.F2_FILIAL = '"+xFilial("SF2")+"' AND "
		EndIf
		cQuery += " F2_CARGA = '"+cCarga+"' AND "
		cQuery += " F2_SEQCAR = '"+cSeqCar+ "' AND "
		cQuery += " F2_TIPO <> 'D' AND "
		cQuery += " F2_TIPO <> 'B' AND "
		cQuery += " SF2.D_E_L_E_T_ = ' ' "

		cQuery   := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF2,.T.,.T.)

		nTotDesp := (cAliasSF2)->TOTDESP

	Else
#ENDIF

		If nTipoOper == 1

			DbSelectArea(cAliasSF2)
			DbSetOrder(5)
			MsSeek(xFilial(cAliasSF2)+cCarga+cSeqCar)

			bWhile    := {|| (cAliasSF2)->(!Eof()) .And. SF2->F2_FILIAL+SF2->F2_CARGA+SF2->F2_SEQCAR== ;
									xFilial("SF2")+cCarga+cSeqCar }
		Else

			DbSelectArea(cAliasSF2)
			DbSetOrder(5)
			cIndSF2 := CriaTrab(Nil,.F.)
			cKey := IndexKey()

			cCondicao := 'F2_CARGA == "'+cCarga+'" .And. F2_SEQCAR == "'+cSeqCar+'" .And. '
			cCondicao += 'F2_TIPO <> "D" .And. F2_TIPO <> "B"'

			IndRegua(cAliasSF2,cIndSF2,cKey,,cCondicao)
			nIndSF2 := RetIndex(cAliasSF2)
			#IFNDEF TOP
			dbSetIndex(cIndSF2+OrdBagExt())
			#ENDIF
			DbSetOrder(nIndSF2+1)
			dbGoTop()

			bWhile  := {|| (cAliasSF2)->(!Eof()) }

		EndIf


		While Eval(bWhile)

			If (cAliasSF2)->F2_TIPO <> "D" .And. (cAliasSF2)->F2_TIPO <> "B"
				nTotDesp += (cAliasSF2)->F2_FRETE+(cAliasSF2)->F2_SEGURO+(cAliasSF2)->F2_DESPESA
			EndIf

			DbSelectArea(cAliasSF2)
			dbSkip()
		Enddo

#IFDEF TOP
	EndIf
#ENDIF

If lQuery
	DbSelectArea(cAliasSF2)
	dbCloseArea()
	DbSelectArea("DAK")
EndIf

RestArea( aAreaSF2 )
RestArea( aArea    )

Return( nTotDesp )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsDtEntr ³ Autor ³ Henry Fila            ³ Data ³27.07.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que retorna o melhor dia de entrega de acordo com o   ³±±
±±³          ³calendario de entregas                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do Calendario                                  ³±±
±±³          ³ExpD2: Data da entrega                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpD1: Melhor data de entrega                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsDtEntr(cCodCal,dDataEntr)
Local aArea    := GetArea()
Local aAreaDAA := DAA->(GetArea())
Local aAreaDAB := DAB->(GetArea())
Local aSemana  := {}

Local cDia     := SubStr(DtoS(dDataEntr),7,2) 
Local dDataCalc:= DdataBase
Local dDataReal:= dDataBase

Local nSemana  := 0
Local nNumDia  := DoW(dDataEntr)
Local nX       := 0

Local lFound   := .F.
Local lSemana  := .T.

DAA->(DbSetOrder(1))
If DAA->(MsSeek(xFilial("DAA")+cCodCal))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena as sequencias e as frequencias de entrega do calendario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DAB->(DbSetOrder(1))
	If DAB->(MsSeek(xFilial("DAB")+DAA->DAA_CODIGO))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o calendario eh por semana ou por dia³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lSemana := Iif(!Empty(DAB->DAB_FREQUE),.T.,.F.)
		While DAB->(!Eof()) .And. DAB->DAB_FILIAL == xFilial("DAA") .And. DAB->DAB_CODIGO == cCodCal
			AAdd(aSemana,Alltrim(Iif(!Empty(DAB->DAB_FREQUE),DAB->DAB_FREQUE,DAB->DAB_DATDIA)))
			DAB->(dbSkip())
		EndDo
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o calendario for por semana                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lSemana

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se for menor busca o mes anterior                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cDia < DAA->DAA_DIA
			dDataCalc := StoD(SubStr(DtoS(FirstDay(dDataEntr)-1),1,6)+DAA->DAA_DIA)
		Else
			dDataCalc := dDataEntr
		EndIf

		nSemana := 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Procura qual semana cai a data de entrega        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While dDataCalc <= dDataEntr
			If DoW(dDataCalc) == 7
				nSemana++
				nSemana := If(nSemana > Len(aSemana),1,nSemana )
			EndIf
			dDataCalc := dDataCalc + 1
		EndDo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acha a melhor data                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !lFound

			For nX := 1 to Len(aSemana[nSemana])
				If nNumDia <= Val(SubStr(aSemana[nSemana],nX,1))
					dDataEntr := dDataEntr + (Val(SubStr(aSemana[nSemana],nX,1))-nNumDia)
					lFound    := .T.
					Exit
				EndIf
			Next

			If !lFound
				nSemana++
				nSemana   := If(nSemana > Len(aSemana),1,nSemana )
				dDataEntr := dDataEntr + ( 8 - nNumDia )
				nNumDia   := Dow(dDataEntr)
			EndIf

		Enddo

		dDataReal := dDataEntr

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o calendario for por dia                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else

		For nX := 1 to Len(aSemana)

			dDataCalc :=Ctod(Alltrim(aSemana[nX])+"/"+StrZero(Month(dDataEntr),2)+"/"+StrZero(Year(dDataEntr),4))

			If !Empty(dDataCalc) .And. dDataCalc >= dDataEntr
				dDataReal := dDataCalc
				lFound    := .T.
			EndIf

		Next

		If !lFound
			dDataReal := CtoD(Alltrim(aSemana[1])+"/"+SubStr(DtoC(LastDay(dDataEntr)+1),4))

			If Empty(dDataReal)
				While Empty(dDataReal)
					dDataReal := CtoD(Alltrim(aSemana[1])+"/"+SubStr(DtoC(LastDay(dDataEntr)+1),4))				
				Enddo
			EndIf
		EndIf

	EndIf

EndIf

RestArea( aAreaDAA )
RestArea( aAreaDAB )
RestArea( aArea    )

Return( dDataReal )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsSrvTime³ Autor ³ Henry Fila            ³ Data ³18.06.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que retorna o tempo de descarga de um produto para um ³±±
±±³          ³determinado clientegas                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Grupo de Venda                                        ³±±
±±³          ³ExpC2: Codigo do Cliente                                     ³±±
±±³          ³ExpC3: Loja                                                  ³±±
±±³          ³ExpC4: Produto                                               ³±±
±±³          ³ExpN5: Peso                                                  ³±±
±±³          ³ExpN6: Volume                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: Tempo de descarregamento                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsSrvTime(cGrpVen,cCliente,cLoja,nPeso,nVolume)
Local aArea    := GetArea()
Local aAreaDAF := DAF->(GetArea())
Local aAreaDAG := DAG->(GetArea())
Local aAreaSB1 := SB1->(GetArea())
Local aGrupos  := {}

Local cHora    := "0000:00"

Local nY       := 0
Local nX       := 0

DEFAULT cGrpVen := Space(Len(SA1->A1_GRPVEN))
DEFAULT cCliente:= Space(Len(SA1->A1_COD))
DEFAULT cLoja   := Space(Len(SA1->A1_LOJA))

DAF->(DbSetOrder(2)) //DAF_FILIAL+DAF_CODIGO
If DAF->(!MsSeek(xFilial("DAF")+SPace(Len(SA1->A1_GRPVEN))+cCliente+cLoja))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Traz grupos superiores ao original para busca                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cGrpVen <> Space(Len(SA1->A1_GRPVEN))
		MaCliStrUp( cGrpVen, aGrupos )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ordena por niveis de grupos                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aGrupos := aSort(aGrupos,,,{|x,y| x[2] < y[2] } )
	For nX := 1 to Len(aGrupos)
		If DAF->(MsSeek(xFilial("DAF")+aGrupos[nX][1]+Space(Len(SA1->A1_COD))+Space(Len(SA1->A1_LOJA))))	
			Exit
		EndIf
	Next nX

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Traz os tempos de time service para os grupos                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DAF->(Found())
	DbSelectArea("DAG")
	DAG->(DbSetOrder(1))
	DAG->(MsSeek(xFilial("DAG")+DAF->DAF_CODIGO))
	While DAG->(!Eof()) .And. DAG->DAG_FILIAL == xFilial("DAG") .And. DAG->DAG_CODIGO == DAF->DAF_CODIGO
		If nPeso <= DAG->DAG_PESO .Or. nVolume <= DAG->DAG_VOLUME
			cHora := DAG->DAG_TEMPO
			Exit
		EndIf
		DAG->(dbSkip())
	EndDo
EndIf

RestArea( aAreaDAF )
RestArea( aAreaDAG )
RestArea( aAreaSB1 )
RestArea( aArea    )

Return( cHora )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsHasDA7 ³ Autor ³ Henry Fila            ³ Data ³18.06.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que verifica se o cliente ou cep estao cadastrados em ³±±
±±³          ³algum setor                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da filial da busca                             ³±±
±±³          ³ExpC2: Codigo do Cliente                                     ³±±
±±³          ³ExpC3: Loja                                                  ³±±
±±³          ³ExpC4: Alias da tabela de Clientes (SA1) ou Fornecedor (SA2) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: [1] Registro do DA7 correspondente ao cliente ou cep  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsHasDa7(cFilCli,cCliente,cLoja,cAliasCli)
Local aAreaDA7 := DA7->(GetArea())
Local aArea    := GetArea()
Local aRecno   := {}
Local cTipoCep := SuperGetMv("MV_ROTCEP", .F.,"1")
Local cAlocPer := SuperGetMv("MV_ALOCPER",.F.,"N")
Local cCep     := ""

Default cAliasCli := "SA1"

DA7->(DbSetOrder(2))
If DA7->(MsSeek(OsFilial("DA7",cFilCli)+cCliente+cLoja))
	If	SuperGetMv("MV_ROTATV",.F.,"2") == "2"
		AAdd(aRecno, DA7->(Recno()))
	Else
		While !DA7->(Eof()) .And.;
			DA7->DA7_FILIAL == OsFilial("DA7",cFilCli) .And.;
			DA7->DA7_CLIENT == cCliente .And.;
			DA7->DA7_LOJA   == cLoja
			DA6->(DbSetOrder(1))
			If	DA6->(MsSeek(OsFilial("DA6",cFilCli)+DA7->DA7_PERCUR+DA7->DA7_ROTA)) .And. IIf(!Empty(DA6->DA6_CODCAL),OmsDtEntr(DA6->DA6_CODCAL,dDataBase)==dDataBase,.T.)
				AAdd(aRecno, DA7->(Recno()))
				If	cAlocPer <> "S"
					Exit
				EndIf
			EndIf
			DA7->(dbSkip())
		EndDo
	EndIf
Else
	(cAliasCli)->(DbSetOrder(1))
	If (cAliasCli)->(MsSeek(OsFilial(cAliasCli,cFilCli)+cCliente+cLoja))
		If cAliasCli == "SA1"
			Do Case
			Case cTipoCep == "1"
				cCep := SA1->A1_CEP
			Case cTipoCep == "2"
				cCep := If(!Empty(SA1->A1_CEPE),SA1->A1_CEPE,SA1->A1_CEP)
			Case cTipoCep == "3"
				cCep := SA1->A1_CEPE
			EndCase
		ElseIf cAliasCli == "SA2"
			cCep := SA2->A2_CEP
		EndIf
		
		If Empty(cCEP)
			RestArea( aAreaDA7 )
			RestArea( aArea )
			Return( aRecno )
		EndIf
		
		DA7->(DbSetOrder(3))
		If	DA7->(MsSeek(OsFilial("DA7",cFilCli)+cCep))
			If	SuperGetMv("MV_ROTATV",.F.,"2") == "2"
				AAdd(aRecno, DA7->(Recno()))
			Else
				While !DA7->(Eof()) .And.;
					DA7->DA7_FILIAL == OsFilial("DA7",cFilCli) .And.;
					DA7->DA7_CEPDE  == cCep

					DA6->(DbSetOrder(1))
					If	DA6->(MsSeek(OsFilial("DA6",cFilCli)+DA7->DA7_PERCUR+DA7->DA7_ROTA)) .And. IIf(!Empty(DA6->DA6_CODCAL),OmsDtEntr(DA6->DA6_CODCAL,dDataBase)==dDataBase,.T.)
						AAdd(aRecno,DA7->(Recno()))
						If	cAlocPer <> "S"
							Exit
						EndIf
					EndIf
					DA7->(dbSkip())
				EndDo
			EndIf
		EndIf
		If	Empty(aRecNo)
			DA7->(MsSeek(OsFilial("DA7",cFilCli)+cCep,.T.))
			If	SuperGetMv("MV_ROTATV",.F.,"2") == "2"
				DA7->(dbSkip(-1))
			Else
				DA7->(dbSkip(-1))
				While DA7->(!Bof()) .And. ;
					DA7->DA7_FILIAL == OsFilial("DA7",cFilCli) .And. ;
					 cCep >=DA7->DA7_CEPDE .And. cCep <= DA7->DA7_CEPATE
					DA7->(dbSkip(-1))
			 	EndDo
				If !Bof()
					DA7->(dbSkip())
				EndIf
			EndIf
			While DA7->(!Eof()) .And. ;
				DA7->DA7_FILIAL == OsFilial("DA7",cFilCli) .And. ;
				DA7->DA7_CEPATE >= cCep
				If	cCep >=DA7->DA7_CEPDE .And. cCep <= DA7->DA7_CEPATE
					If	SuperGetMv("MV_ROTATV",.F.,"2") == "2"
						AAdd(aRecno, DA7->(Recno()))
						Exit
					Else
						DA6->(DbSetOrder(1))
						If	DA6->(MsSeek(OsFilial("DA6",cFilCli)+DA7->DA7_PERCUR+DA7->DA7_ROTA)) .And. IIf(!Empty(DA6->DA6_CODCAL),OmsDtEntr(DA6->DA6_CODCAL,dDataBase)==dDataBase,.T.)
							AAdd(aRecno,DA7->(Recno()))
							If	cAlocPer <> "S"
								Exit
							EndIf
						EndIf
					EndIf
				EndIf
				DA7->(dbSkip())
			Enddo
		EndIf
	EndIf
EndIf
RestArea( aAreaDA7 )
RestArea( aArea    )

Return( aRecno )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsVldCale³ Autor ³ Henry Fila            ³ Data ³18.06.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que verifica se os calendarios possuem integridade    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da filial da busca                             ³±±
±±³          ³ExpC2: Codigo do Cliente                                     ³±±
±±³          ³ExpC3: Loja                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: [1] Registro do DA7 correspondente ao cliente ou cep  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsVldCal(cCalSup,cCalComp)

Local aArea    := GetArea()
Local aAreaDAA := DAA->(GetArea())
Local aAreaDAB := DAB->(GetArea())
Local aCal1    := {}
Local aCal2    := {}

Local cDiaSup  := ""
Local cDiaComp := ""
Local cTipoSup := ""
Local cTipoComp:= ""

Local lRet  := .T.
Local nX	:= 0
Local nY    := 0

DAA->(DbSetOrder(1))
If DAA->(MsSeek(xFilial("DAA")+cCalSup))

	cDiaSup  := DAA->DAA_DIA
	cTipoSup := DAA->DAA_TIPO

	DAB->(DbSetOrder(1))
	If DAB->(MsSeek(xFilial("DAB")+DAA->DAA_CODIGO))

		While DAB->(!Eof()) .And. DAB->DAB_FILIAL == xFilial("DAB") .And.;
									DAB->DAB_CODIGO == DAA->DAA_CODIGO

			AAdd(aCal1,{DAB->DAB_NUMSEM,Iif(cTipoSup == "1",DAB->DAB_FREQUE, DAB->DAB_DATDIA)})
			DAB->(dbSkip())

		Enddo
	EndIf


	DAA->(DbSetOrder(1))
	If DAA->(MsSeek(xFilial("DAA")+cCalComp))

		cDiaComp  := DAA->DAA_DIA
		cTipoComp := DAA->DAA_TIPO

		DAB->(DbSetOrder(1))
		If DAB->(MsSeek(xFilial("DAB")+DAA->DAA_CODIGO))
			While DAB->(!Eof()) .And. DAB->DAB_FILIAL == xFilial("DAB") .And.;
										DAB->DAB_CODIGO == DAA->DAA_CODIGO


				AAdd(aCal2,{DAB->DAB_NUMSEM,Iif(cTipoComp == "1",DAB->DAB_FREQUE, DAB->DAB_DATDIA)	})                         

				DAB->(dbSkip())
			EndDo
		EndIf

	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se os calendarios sao da mesma integridade³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( (cDiaSup == cDiaComp) .Or. (Len(aCal1) == Len(aCal2)) ) .And. ( cTipoSup == cTipoComp  )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o calendario eh semanal                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If cTipoSup == "1" .And. cTipoComp == "1"

			For nX := 1 to Len(aCal2)

				For nY := 1 to Len(Alltrim(aCal2[nX][2]))

					cDia := SubStr(Alltrim(aCal2[nX][2]),nY,1)

					If !(cDia $ aCal1[nX][2])
						nX := Len(aCal2)
						nY := Len(aCal2[nX][2])
						lRet := .F.
					EndIf

				Next nY

			Next nX

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o calendario eh mensal                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else 

			For nX := 1 to Len(aCal2)

				If Ascan(aCal1,{|x| Alltrim(x[2]) == Alltrim(aCal2[nX][2]) }) == 0
					lRet := .F.
				EndIf

			Next nX

		EndIf


	Else
		lRet := .F.
	EndIf

EndIf

RestArea( aAreaDAA )
RestArea( aAreaDAB )
RestArea( aArea    )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsHasCg  ³ Autor ³ Henry Fila            ³ Data ³18.06.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao que verifica se o pedido existe carga montada         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da pedido                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: .F. Nao existe carga    .T. Existe carga              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsHasCg(cPedido,cItem)

Local aArea    := GetArea()
Local aAreaSC9 := SC9->(GetArea())

Local cAliasSC9:= "SC9"

Local lQuery   := .F.
Local lRet     := .F.
Local lOmsPedCg:= ExistBlock("OMSPEDCG")
Local lRetPE   := .F.

#IFDEF TOP
	Local cQuery   := ""
#ENDIF

Default cItem := "" 

#IFDEF TOP
	If TcSrvType() <> "AS/400"

		lQuery    := .T.
		cAliasSC9 := "QRYSC9"

		cQuery := "SELECT COUNT(*) RECSC9 FROM "
		cQuery += RetSqlName("SC9") + " SC9 " 
		cQuery += " WHERE "
		cQuery += "C9_FILIAL = '"+xFilial("SC9")+"' AND "
		cQuery += "C9_PEDIDO = '"+cPedido+"' AND "
		If !Empty(cItem)
			cQuery += "C9_ITEM = '"+cItem+"' AND "
		EndIf
		cQuery += "C9_CARGA <> '"+Space(Len(SC9->C9_CARGA))+"' AND "
		cQuery += "SC9.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC9,.T.,.T.)

		If (cAliasSC9)->RECSC9 > 0
			lRet := .T.
		EndIf
		DbSelectArea(cAliasSC9)
		dbCloseArea()
		DbSelectArea("SC9")

	Else

#ENDIF

		SC9->(DbSetOrder(1))
		If SC9->(MsSeek(xFilial("SC9")+cPedido))
			While SC9->(!Eof()) .And. SC9->C9_FILIAL == xFilial("SC9") .And.;
								SC9->C9_PEDIDO == cPedido .And. !lRet

				If !Empty(SC9->C9_CARGA)
					lRet := .T.
				EndIf
				SC9->(dbSkip())
			EndDo
		EndIf

#IFDEF TOP
	EndIf
#ENDIF

If lOmsPedCg
	lRetPE:= ExecBlock("OMSPEDCG",.F.,.F.,{cPedido,lRet})
	If ValType(lRetPE) == "L" 
		lRet:= lRetPE
	EndIf
EndIf
RestArea( aAreaSC9 )
RestArea( aArea    )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsJanEntr³ Autor ³ Henry Fila            ³ Data ³12.04.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Valida janela de entregas do cliente                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpN1 := OmsJanEntr(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpD6]     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codigo do grupo do cliente                           ³±±
±±³          ³ExpC2 - Codigo do cliente                                    ³±±
±±³          ³ExpC3 - Loja do cliente                                      ³±±
±±³          ³ExpC4 - Horario a ser pesquisado na janela                   ³±±
±±³          ³ExpC5 - Veiculo a ser pesquisado na janela                   ³±±
±±³          ³ExpC6 - Data da item a ser pesquisado                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - .T.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo retornar a validacao da janela ³±±
±±³          ³de entrega de acordo com os parametros entrega               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsJanEntr(cGrpVen,cCliente,cLoja,cHora,cVeiculo,dData)
Local aGrupos    := {}
Local aArea      := GetArea()
Local aAreaDAE   := DAE->(GetArea())
Local aAreaDA5   := DA5->(GetArea())
Local aAreaDA6   := DA6->(GetArea())
Local aAreaDA7   := DA7->(GetArea())
Local aAreaDA8   := DA8->(GetArea())
Local aAreaDA9   := DA6->(GetArea())
Local cGrpVei    := ""
Local cQuery     := ""
Local cAliasDAE  := "DAE"
Local nRetorno   := 1
Local nRetAnt    := 1
Local lRet       := .T.
Local lQuery     := .F.
Local nX         := 0
Local lBlqCalend := .F.
Local lBlqHora   := .F.
Local lBlqVei    := .F.

DEFAULT cGrpVen := Space(Len(SA1->A1_GRPVEN))
DEFAULT cCliente:= Space(Len(SA1->A1_COD))
DEFAULT cLoja   := Space(Len(SA1->A1_LOJA))

DA3->(DbSetOrder(1))
If DA3->(MsSeek(xFilial("DA3")+cVeiculo))
	cGrpVei := DA3->DA3_CODGRU
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe janela de entrega para o cliente ou grupo        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DAD->(DbSetOrder(2))
If	DAD->(!MsSeek(xFilial("DAD")+Space(Len(SA1->A1_GRPVEN))+cCliente+cLoja))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Traz grupos superiores ao original para busca                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cGrpVen <> Space(Len(SA1->A1_GRPVEN))
		MaCliStrUp( cGrpVen, aGrupos )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ordena por niveis de grupos                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aGrupos := aSort(aGrupos,,,{|x,y| x[2] < y[2] } )
	For nX := 1 to Len(aGrupos)
		If DAD->(MsSeek(xFilial("DAD")+aGrupos[nX][1]+Space(Len(SA1->A1_COD))+Space(Len(SA1->A1_LOJA))))	
			Exit
		EndIf
	Next
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se encontrar regras de entrega verifica se a condicao esta entre    ³
//³alguma                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	DAD->(Found())
	nRetorno := 0
	#IFDEF TOP
		(cAliasDAE)->(DbSetOrder(1))
		If	TcSrvType() <> "AS/400"
			lQuery    := .T.
			cAliasDAE := "QRYDAE"
			cQuery := "SELECT DAE_FILIAL,DAE_CODIGO,DAE_HRINI,DAE_HRFIM,DAE_CODVEI,DAE_GRUVEI,DAE_REGRA,DAE_CODCAL"
			cQuery += " FROM "+ RetSqlName("DAE") + " DAE "
			cQuery += " WHERE "
			cQuery += "DAE_FILIAL = '"+xFilial("DAE")+"' AND "
			cQuery += "DAE_CODIGO = '"+DAD->DAD_CODIGO+"' AND "
			cQuery += "DAE.D_E_L_E_T_ = ' ' "
			cQuery += "ORDER BY "+SqlOrder(DAE->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAE,.T.,.T.)
		Else
	#ENDIF
			(cAliasDAE)->(DbSetOrder(1))
			(cAliasDAE)->(MsSeek(xFilial("DAE")+DAD->DAD_CODIGO))
	#IFDEF TOP
		EndIf
	#ENDIF
	While (cAliasDAE)->(!Eof() .And. DAE_FILIAL+DAE_CODIGO == xFilial("DAE")+DAD->DAD_CODIGO)
		lBlqCalend := .F.
		lBlqVei    := .F.
		lBlqHora   := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica restricao por calendário                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty((cAliasDAE)->DAE_CODCAL)
			If	dData <> OmsDtEntr((cAliasDAE)->DAE_CODCAL,dData)
				lBlqCalend := (cAliasDAE)->DAE_REGRA == "1"
			Else
				lBlqCalend := (cAliasDAE)->DAE_REGRA == "2"
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica restricao por veiculo                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case !Empty((cAliasDAE)->DAE_CODVEI) .And. !Empty(cVeiculo)
				If	cVeiculo <> (cAliasDAE)->DAE_CODVEI
					lBlqVei := (cAliasDAE)->DAE_REGRA == "1"
				Else
					lBlqVei := (cAliasDAE)->DAE_REGRA == "2"
				EndIf
			Case !Empty((cAliasDAE)->DAE_GRUVEI) .And. !Empty(cGrpVei)
				If	cGrpVei <> (cAliasDAE)->DAE_GRUVEI
					lBlqVei := (cAliasDAE)->DAE_REGRA == "1"
				Else
					lBlqVei := (cAliasDAE)->DAE_REGRA == "2"
				EndIf
		EndCase
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica janela de horarios da regra              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty((cAliasDAE)->DAE_HRINI) .And. !Empty((cAliasDAE)->DAE_HRFIM)
			If	cHora >= (cAliasDAE)->DAE_HRINI .And. cHora <= (cAliasDAE)->DAE_HRFIM
				lBlqHora := (cAliasDAE)->DAE_REGRA == "2"
			Else
				lBlqHora := (cAliasDAE)->DAE_REGRA == "1"
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Analisa o codigo de retorno                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case lBlqCalend
				nRetorno := 4
			Case lBlqVei
				nRetorno := 2
			Case lBlqHora
				nRetorno := 3
			Otherwise
				nRetorno := 1
		EndCase
		If	nRetorno > nRetAnt
			nRetAnt  := nRetorno
		Else
			nRetorno := nRetAnt
		EndIf
		DbSelectArea(cAliasDAE)
		(cAliasDAE)->(dbSkip())
	EndDo
	If lQuery
		DbSelectArea(cAliasDAE)
		dbCloseArea()
		DbSelectArea("DAE")
	EndIf
EndIf
If	nRetorno <= 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso nao exista regra para o cliente verifica se existe para o setor³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DA7->(DbSetOrder(2)) //DA7_FILIAL+DA5_CLIENT+DA7_LOJA+DA7_PERCUR+DA7_ROTA
	If	DA7->(MsSeek(xFilial("DA7")+cCliente+cLoja))
		DA6->(DbSetOrder(1)) //DA6_FILIAL+DA6_PERCUR+DA6_ROTA
		If	DA6->(MsSeek(xFilial("DA6")+DA7->DA7_PERCUR+DA7->DA7_ROTA))
			If !Empty(DA6->DA6_CODCAL)
				If	dData <> OmsDtEntr(DA6->DA6_CODCAL,dData)
					nRetorno := 4
				EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso nao exista calendario para o setor verfica se existe para a zona    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DA5->(DbSetOrder(1)) //DA5_FILIAL+DA5_COD
				If	DA5->(MsSeek(xFilial("DA5")+DA6->DA6_PERCUR))
					If !Empty(DA5->DA5_CODCAL)
						If	dData <> OmsDtEntr(DA5->DA5_CODCAL,dData)
							nRetorno := 4
						EndIf
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Caso nao exista calendario para a zona  verfica se existe para a rota    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DA9->(DbSetOrder(2)) //DA9_FILIAL+DA9_PERCUR+DA9_ROTA+DA9_ROTEIR
						If	DA9->(MsSeek(xFilial("DA9")+DA6->DA6_PERCUR+DA6->DA6_ROTA))	
							DA8->(DbSetOrder(1)) //DA8_FILIAL+DA8_COD
							If	DA8->(MsSeek(xFilial("DA8")+DA9->DA9_ROTEIR))
								If !Empty(DA8->DA8_CODCAL)
									If	dData <> OmsDtEntr(DA8->DA8_CODCAL,dData)
										nRetorno := 4
									EndIf
								Else
									nRetorno := 1
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	Else
		nRetorno := 1
	EndIf
EndIf
RestArea( aArea    )
RestArea( aAreaDAE )
RestArea( aAreaDA5 )
RestArea( aAreaDA6 )
RestArea( aAreaDA7 )
RestArea( aAreaDA8 )
RestArea( aAreaDA9 )

Return( nRetorno )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsVeiDisp³ Autor ³ Henry Fila            ³ Data ³19.03.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Verifica se um veiculo esta disponivel                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpN1 := OmsVeiDisp(ExpC1)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codigo do veiculo                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 - .T.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo retornar a validacao da dispo- ³±±
±±³          ³nibilidade do veiculo                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsVeiDisp(cVeiculo,dDtIni,cHoraIni,dDtFim,cHoraFim)

Local aArea    := GetArea()
Local aAreaDA3 := DA3->(GetArea())

Local lRet := .T.

If lRet
	DbSelectArea("DAN")
	DbSetOrder(3)
	MsSeek(xFilial("DAN")+cVeiculo+DTOS(dDtFim)+cHoraFim,.T.)
	If ( 	DAN->DAN_CODVEI == cVeiculo .And. ;
			( (	dDtFim   <= DAN->DAN_DATFIM .And.;
				cHoraFim <= DAN->DAN_HORFIM .And.;
				dDtFim   >= DAN->DAN_DATINI .And.;
				cHoraFim >= DAN->DAN_HORINI ) .Or.;
			(	dDtIni   <= DAN->DAN_DATFIM .And.;
				cHoraIni <= DAN->DAN_HORFIM .And.;
				dDtIni   >= DAN->DAN_DATINI .And.;
				cHoraIni >= DAN->DAN_HORINI) ))
		lRet := .F.
	EndIf
EndIf

RestArea( aAreaDA3 )
RestArea( aArea    )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsTimeCg ³ Autor ³ Henry Fila            ³ Data ³19.03.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Traz os dados da carga com horarios de entrada e saida       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpN1 := OmsTimeCg(ExpC1,ExcC2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codigo da carga (opcional)                           ³±±
±±³          ³ExpC2 - Sequencia da carga (opcional)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1 - Array com os dados da carga                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo retornar os dados das cargas   ³±±
±±³          ³com horarios de entrega                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsTimeCg(cCarga,cSeqCar,cVeiculo)
Local aArea     := GetArea()
Local aAreaDAN  := DAN->(GetArea())
Local aAreaDAK  := DAK->(GetArea())
Local aAreaDAI  := DAI->(GetArea())
Local aCargas   := {}
Local aItens    := {}
Local aStruDAK  := DAK->(dbStruct())
Local aStruDAI  := DAI->(dbStruct())

Local bWhile    := {||}

Local cIndDAN   := ""
Local cKeyDAN   := ""
Local cCondicao := ""
Local cAliasDAK := "DAK"
Local cAliasDAN := "DAN"
Local cAliasDAI := "DAI"
Local cAliasDA3 := "DA3"
Local cQuery    := ""
Local cCargaCtl := ""
Local cSeqCarCtl:= ""
Local cHrSaid   := ""

Local nTotalHr  := 0
Local nIndDAN   := 0
Local nHrSaid   := 0

Local lQuery    := .F.
Local lSkip     := .F.

#IFDEF TOP
	Local nX	:= 0
#ENDIF

DEFAULT cCarga  := ""
DEFAULT cSeqCar := ""
DEFAULT cVeiculo:= ""

#IFDEF TOP
	DAK->(dbCommit())
	lQuery := .T.

	cAliasDAK := "QRYDAK"
	cAliasDAI := "QRYDAK"
	cAliasDA3 := "QRYDAK"

	cQuery := "SELECT DAK_COD, DAK_SEQCAR, DAK_DATA, DAK_HRSTAR, DAK_CAMINH, DAK.R_E_C_N_O_ DAKREC, "
	cQuery += "DAI_FILIAL, DAI_COD, DAI_SEQCAR, DAI_PEDIDO, DAI_CLIENT, DAI_LOJA, DAI_SEQUEN, DAI_DTCHEG, "
	cQuery += "DAI_CHEGAD, DAI_TMSERV, DAI_DTSAID, DAI_PESO, DAI_CAPVOL "
	If !Empty(cVeiculo)
		cQuery += ",DA3_DESC "
	EndIf
	cQuery += " FROM " 
	cQuery += RetSqlName("DAK")+ " DAK, "
	cQuery += RetSqlName("DAI")+ " DAI  "
	If !Empty(cVeiculo)
		cQuery += ", "+ RetSqlName("DA3")+ " DA3  "
	EndIf
	cQuery += " WHERE "
	cQuery += "DAK_FILIAL = '"+xFilial("DAK")+"' AND "
	cQuery += "DAK_ACECAR = '2' AND "
	cQuery += "DAK_ACEFIN = '2' AND "
	cQuery += "DAK_ACEVAS = '2' AND "
	cQuery += "DAK.D_E_L_E_T_ = ' ' AND "

	If !Empty(cCarga) .And. !Empty(cSeqCar)
		cQuery += "DAK_COD    = '"+cCarga+"'AND "
		cQuery += "DAK_SEQCAR = '"+cSeqCar+"' AND "
	EndIf

	If !Empty(cVeiculo)
		cQuery += "DAK_CAMINH = '"+cVeiculo+"' AND "
		cQuery += "DA3_FILIAL = '"+xFilial("DA3")+"' AND "
		cQuery += "DA3_COD    = DAK_CAMINH AND "
		cQuery += "DA3.D_E_L_E_T_ = ' ' AND "
	EndIf

	cQuery += "DAI_FILIAL = '"+xFilial("DAI")+"' AND "
	cQuery += "DAI_COD    = DAK_COD AND "
	cQuery += "DAI_SEQCAR = DAK_SEQCAR AND "
	cQuery += "DAI.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY DAK_COD,DAK_SEQCAR, DAI_SEQUEN"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAK,.T.,.T.)

	For nX := 1 To Len(aStruDAK)
		If aStruDAK[nX][2]!="C" .And. FieldPos(aStruDAK[nX][1])>0
			TcSetField(cAliasDAK,aStruDAK[nX][1],aStruDAK[nX][2],aStruDAK[nX][3],aStruDAK[nX][4])
		EndIf
	Next nX
	For nX := 1 To Len(aStruDAI)
		If aStruDAI[nX][2]!="C" .And. FieldPos(aStruDAI[nX][1])>0
			TcSetField(cAliasDAI,aStruDAI[nX][1],aStruDAI[nX][2],aStruDAI[nX][3],aStruDAI[nX][4])
		EndIf
	Next nX

	bWhile := {|| (cAliasDAK)->(!Eof()) }

#ELSE

	If Empty(cCarga) .And. Empty(cSeqCar)
		DbSelectArea("DAK")
		DbSetOrder(1)
		cIndDAK := CriaTrab(Nil,.F.)
		cKeyDAK := IndexKey()

		cCondicao := 'DAK_FILIAL =="'+xFilial("DAK")+'" .And. DAK_ACECAR == "2" .And.'

		If !Empty(cCarga) .And. !Empty(cSeqCar)
			cCondicao += 'DAK_COD =="' +cCarga+ '" .And. DAK_SEQCAR =="'+cSeqCar+'" .And.'
		EndIf
		cCondicao += 'DAK_ACECAR == "2" .And. DAK_ACEVAS == "2" .And. DAK_ACEFIN == "2"'

		IndRegua("DAK",cIndDAK,cKeyDAK,,cCondicao,"Selecionando Registros ...") //"Selecionando Registros ..."
		nIndDAK := RetIndex("DAK")+1
		#IFNDEF TOP
		dbSetIndex(cIndDAK+OrdBagExT())
		#ENDIF
		dbGoTop()

		bWhile := {|| (cAliasDAK)->(!Eof()) }

	Else

		DAK->(DbSetOrder(1))
		DAK->(MsSeek(xFilial("DAK")+cCarga+cSeqCar ))
		bWhile := {|| (cAliasDAK)->(!Eof()) .And. (cAliasDAK)->DAK_FILIAL == xFilial("DAK") .And.;
													(cAliasDAK)->DAK_COD == cCarga .And.;
													(cAliasDAK)->DAK_SEQCAR == cSeqCar	}
	EndIf

#ENDIF

While Eval(bWhile)

	If !lQuery
		//-- Itens da carga
		(cAliasDAI)->(DbSetOrder(1))
		(cAliasDAI)->(MsSeek(xFilial("DAI")+(cAliasDAK)->DAK_COD+(cAliasDAK)->DAK_SEQCAR))
		//-- Veiculos
		(cAliasDA3)->(DbSetOrder(1))
		(cAliasDA3)->(MsSeek(xFilial("DA3")+(cAliasDAK)->DAK_CAMINH))
	EndIf

	aItens     := {}
	cCargaCtl  := (cAliasDAI)->DAI_COD
	cSeqCarCtl := (cAliasDAI)->DAI_SEQCAR
	lSkip      := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estrutura do array de retorno                              ³
	//³              [1] - Codigo da carga                        ³
	//³              [2] - Sequencia da carga                     ³
	//³              [3] - Veiculo da carga                       ³
	//³              [4] - Descricao do veiculo                   ³
	//³              [5] - Recno                                  ³
	//³              [6] - Data da Carga                          ³
	//³              [7] - Hora de inicio da entrega              ³
	//³              [8] - Data de Saida final da carga           ³
	//³              [9] - Hora de Saida final da carga           ³
	//³              [10] - SubArray com os itens da carga        ³
	//³                    [1] - Sequencia de entrega             ³
	//³                    [2] - Pedido                           ³
	//³                    [3] - Cliente                          ³
	//³                    [4] - Loja                             ³
	//³                    [5] - Data de Chegada                  ³
	//³                    [6] - Hora de Chegada                  ³
	//³                    [7] - Time Service                     ³
	//³                    [8] - Data Saida                       ³
	//³                    [9] - Hora Saida                       ³
	//³                    [10] - Peso                            ³
	//³                    [11] - Capacidade volumetrica          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	AAdd(aCargas,{	(cAliasDAK)->DAK_COD,;
					(cAliasDAK)->DAK_SEQCAR,;
					(cAliasDAK)->DAK_CAMINH,;
					Iif(Empty(cVeiculo),"",(cAliasDA3)->DA3_DESC),;
					Iif(!lQuery,(cAliasDAK)->(Recno()),(cAliasDAK)->DAKREC),;
					(cAliasDAK)->DAK_DATA,;
					(cAliasDAK)->DAK_HRSTAR,,,});

	While (cAliasDAI)->(!Eof()) .And.	(cAliasDAI)->DAI_FILIAL == xFilial("DAI") .And. ;
										(cAliasDAI)->DAI_COD    == cCargaCtl      .And. ;
										(cAliasDAI)->DAI_SEQCAR == cSeqCarCtl

		nHrSaid := HoratoInt((cAliasDAI)->DAI_CHEGAD,2)+HoratoInt((cAliasDAI)->DAI_TMSERV,4)

		Do Case
			Case nHrSaid > 24
				nHrSaid -= 24
			Case nHrSaid == 24
				nHrSaid := 0
		EndCase

		aCargas[Len(aCargas)][8] := (cAliasDAI)->DAI_DTSAID
		aCargas[Len(aCargas)][9] := IntToHora(nHrSaid)

		AAdd(aItens, {(cAliasDAI)->DAI_SEQUEN,;
						(cAliasDAI)->DAI_PEDIDO,;
						(cAliasDAI)->DAI_CLIENT,;
						(cAliasDAI)->DAI_LOJA,;
						(cAliasDAI)->DAI_DTCHEG,;
						(cAliasDAI)->DAI_CHEGAD,;
						(cAliasDAI)->DAI_TMSERV,;
						(cAliasDAI)->DAI_DTSAID,;
						IntToHora(nHrSaid),;
						(cAliasDAI)->DAI_PESO,;
						(cAliasDAI)->DAI_CAPVOL})
		(cAliasDAI)->(dbSkip())
	EndDo

	aCargas[Len(aCargas)][10] := aItens

	If !lSkip .Or. !lQuery
		(cAliasDAK)->(dbSkip())
	EndIf
EndDo

If lQuery 
	DbSelectArea(cAliasDAK)
	dbCloseArea()
EndIf

RestArea( aAreaDAK )
RestArea( aAreaDAI )
RestArea( aArea    )

Return( aCargas )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsVAgenda ³ Autor ³ Henry Fila            ³ Data ³19.03.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Faz o agendamento o veiculo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpN1 := OsvAgenda(ExpC1,ExcC2,ExpN3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codigo da carga (opcional)                           ³±±
±±³          ³ExpC2 - Sequencia da carga (opcional)                        ³±±
±±³          ³ExpC3 - Indica qual o evento sera efetuado sendo             ³±±
±±³          ³        1 - Aloca o veiculo com a carga                      ³±±
±±³          ³        2 - Desaloca o veiculo da carga                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo alocar o veiculo               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsVAgenda(cCarga,cSeqCar,cVeiculo,nEvento)

Local aCargas := {}
Local aArea   := GetArea()

Do Case

Case nEvento == 1

	DA3->(DbSetOrder(1))
	If DA3->(MsSeek(xFilial("DA3")+cVeiculo))
		RecLock("DA3",.F.)
		aCargas := OmsTimeCg(cCarga,cSeqCar)
		If !Empty(aCargas) .And. OmsVeiDisp(cVeiculo,aCargas[1][6],aCargas[1][7],aCargas[1][8],aCargas[1][9])
			RecLock("DAN",.T.)
			DAN->DAN_FILIAL := xFilial("DAN")
			DAN->DAN_CODVEI := cVeiculo
			DAN->DAN_CODCAR := cCarga
			DAN->DAN_SEQCAR := cSeqCar
			DAN->DAN_DATINI := aCargas[1][6]
			DAN->DAN_HORINI := aCargas[1][7]
			DAN->DAN_DATFIM := aCargas[1][8]
			DAN->DAN_HORFIM := aCargas[1][9]
			DAN->DAN_TPALOC := "1"
			MsUnlock()
			RecLock("DA3",.F.)
			DA3->DA3_STATUS := "3"
			MsUnlock()
		EndIf
	EndIf

Case nEvento == 2

	DA3->(DbSetOrder(1))
	If DA3->(MsSeek(xFilial("DA3")+cVeiculo))
		RecLock("DA3",.F.)
			DA3->DA3_STATUS := "2"
		MsUnlock()
	EndIf

	DAN->(DbSetOrder(1))
	If DAN->(MsSeek(xFilial("DAN")+cVeiculo+cCarga+cSeqCar))
		RecLock("DAN",.F.)
			dbDelete()
		MsUnlock()
	EndIf
EndCase

RestArea( aArea )

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsTimeVei³ Autor ³ Henry Fila            ³ Data ³19.03.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Traz os horarios ddas alocacoes                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpN1 := OmsTimeVei(ExpC1,ExpC2,ExpC3)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codigo da carga                                      ³±±
±±³          ³ExpC2 - Sequencia                                            ³±±
±±³          ³ExpC3 - Veiculo                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1 - .T.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo retornar os horarios das aloca ³±±
±±³          ³coes do veiculo                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsTimeVei(cCarga,cSeqCar,cVeiculo)
Local aCargas   := {}
Local cQuery    := ""
Local cIndDAN   := ""
Local cKeyDAN   := ""

Local cAliasDAN := "DAN"
Local cAliasDA3 := "DA3"

Local lQuery  := .F.

Local nIndDAN := 0

#IFDEF TOP
	Local aStruDAN  := {}
	Local nY := 0
#ENDIF

DbSelectArea("DAN")
#IFDEF TOP

	lQuery := .T.

	aStruDAN  := DAN->(dbStruct())

	cAliasDAN := "QRYDAN"
	cAliasDA3 := "QRYDAN"

	cQuery := "SELECT DAN.*, DA3_DESC FROM "
	cQuery += RetSqlName("DAN") + " DAN, "
	cQuery += RetSqlName("DA3") + " DA3 "
	cQuery += "WHERE "
	cQuery += "DAN_FILIAL = '"+xFilial("DAN")+"' AND "

	If !Empty(cCarga) .And. !Empty(cSeqCar)
		cQuery += "DAN_COD    = '"+cCarga+"' AND "
		cQuery += "DAN_SEQCAR = '"+cSeqCar+"' AND "
	EndIf

	If !Empty(cVeiculo)
		cQuery += "DAN_CODVEI = '"+cVeiculo+"' AND "
	EndIf

	cQuery += "DAN_TPALOC = '1' AND "
	cQuery += "DAN.D_E_L_E_T_ = ' 'AND "

	cQuery += "DA3_FILIAL = '"+xFilial("DA3")+"' AND "
	cQuery += "DA3_COD = DAN_CODVEI AND "
	cQuery += "DA3.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY DAN_CODVEI,DAN_DATINI,DAN_CODCAR,DAN_SEQCAR"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDAN,.T.,.T.)

	For nY := 1 To Len(aStruDAN)
		If aStruDAN[nY][2]<>"C"
			TcSetField(cAliasDAN,aStruDAN[nY][1],aStruDAN[nY][2],aStruDAN[nY][3],aStruDAN[nY][4])
		EndIf
	Next nY

#ELSE

	DbSelectArea("DAN")
	DbSetOrder(1)
	cIndDAN := CriaTrab(Nil,.F.)
	cKeyDAN := IndexKey()

	cCond := 'DAN_FILIAL == "'+xFilial("DAN")+'" '
	
	If !Empty(cCarga) .And. !Empty(cSeqCar)
		cCond += '.And. DAN_CODCAR == "'+cCarga+'" .And. DAN_SEQCAR == "'+cSeqCar+'"  '
	EndIf

	If !Empty(cVeiculo)
		cCond += '.And. DAN_CODVEI == "'+cVeiculo+'" '
	EndIf

	IndRegua("DAN",cIndDAN,cKeyDAN,,cCond,"Selecionando Registros ...")
	nIndDAN := RetIndex("DAN")+1

	#IFNDEF TOP
		dbSetIndex(cIndDAN+OrdBagExT())
	#ENDIF

	DbSetOrder(nIndDAN)
	dbGoTop()

#ENDIF

While (cAliasDAN)->(!Eof())

	If !lQuery 
		DA3->(DbSetOrder(1))
		DA3->(MsSeek(xFilial("DA3")+DAN->DAN_CODVEI))
	EndIf

	AAdd(aCargas,{	(cAliasDAN)->DAN_CODVEI,;
					(cAliasDA3)->DA3_DESC  ,;
					(cAliasDAN)->DAN_CODCAR,;
					(cAliasDAN)->DAN_SEQCAR,;
					(cAliasDAN)->DAN_DATINI,;
					(cAliasDAN)->DAN_HORINI,;
					(cAliasDAN)->DAN_DATFIM,;
					(cAliasDAN)->DAN_HORFIM,;
					(cAliasDAN)->DAN_TPALOC})

	(cAliasDAN)->(dbSkip())

EndDo

aCargas := aSort(aCargas,,,{|x,y| +Dtos(x[5])+x[6] < +Dtos(y[7])+y[8] })

If lQuery
	DbSelectArea(cAliasDAN)
	dbCloseArea()
EndIf

Return( aCargas )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OmsVCDispoºAutor  ³Henry Fila          º Data ³  05/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mostra janela de veiculos disponiveis                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsCVDisp(dDtIni,cHoraIni,dDtFim,cHoraFim,nPeso,nVolume)
Local aArrayVei := {}
Local aArea     := GetArea()
Local aAreaDA3  := DA3->(GetArea())
Local cBitmap   := "PROJETOAP"
Local cListVei  := ""
Local cVeiculo  := ""
Local lDisable  := .F.
Local cCpoCapac := IIf(SuperGetmv("MV_OMSCAPA",.F.,"1")=="1","DA3_CAPACN","DA3_CAPACM")
Local nCapac    := 0
Local oEnable   := LoadBitmap(GetResources(), "ENABLE")
Local oDisable  := LoadBitmap(GetResources(), "DISABLE")
Local oListVei
Local oDlg
Local oBmp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca modelos de carga e joga no array³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro: MV_OSFILVE               ³
//³                                    ³
//³1-Mostra os veiculos indisponíveis. ³
//³2-Não mostra veiculos indisponíveis.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DA3->(DbSetOrder(1))
DA3->(MsSeek(xFilial("DA3")))
While DA3->(!Eof()) .And. DA3->DA3_FILIAL == xFilial("DA3")
	nCapac := DA3->(FieldGet(FieldPos(cCpoCapac)))
	lDisponivel := DA3->DA3_ATIVO == "1" .And. OmsVeiDisp(DA3->DA3_COD,dDtIni,cHoraIni,dDtFim,cHoraFim)
	If	GetNewPar("MV_OSFILVE",1)==1 .Or. (lDisponivel .And. nPeso <= nCapac .And. nVolume <= DA3->DA3_VOLMAX )
		AAdd(aArrayVei,{lDisponivel,DA3->DA3_COD,DA3->DA3_DESC,nCapac,DA3->DA3_VOLMAX})
	EndIf
	DA3->(dbSkip())
EndDo

If	Len(aArrayVei) == 0
	AAdd(aArrayVei,{.F.,CriaVar("DA3_COD",.F.),CriaVar("DA3_DESC",.F.),CriaVar("DA3_CAPACN",.F.),CriaVar("DA3_VOLMAX",.F.)})
	lDisable := .T.
EndIf

DEFINE FONT oFont NAME "Arial" SIZE 0, -11

cBitmap := "PROJETOAP"

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0001) FROM 280,320 TO 580,840 OF oMainWnd PIXEL //"Disponibilidade de Veiculos"
@ 0 , 0 BITMAP oBmp RESNAME cBitMap oF oDlg SIZE 48,488 NOBORDER WHEN .F. PIXEL

@ 06,50 SAY OemtoAnsi(STR0004)  Of oDlg Pixel
@ 15,50 SAY STR0005+Dtoc(dDtIni)+STR0006+cHoraIni+ STR0007+Dtoc(dDtFim)+STR0006+cHoraFim  Of oDlg Pixel

@ 23,50 LISTBOX oListVei Var cListVei FIELDS HEADER " ",;
	OemToAnsi(STR0002),;
	OemToAnsi(STR0003),;
	OemtoAnsi(STR0008),;
	OemToAnsi(STR0009) SIZE 210,100  OF oDlg PIXEL 

	oListVei:nFreeze := 1
	oListVei:SetArray(aArrayVei)
	oListVei:bLine:={ ||{Iif(aArrayVei[oListVei:nAT,1],oEnable,oDisable),;
	aArrayVei[oListVei:nAT,2],;
	aArrayVei[oListVei:nAT,3],;
	aArrayVei[oListVei:nAT,4],;
	aArrayVei[oListVei:nAT,5]}}

DEFINE SBUTTON oBut2 FROM 130, 195 TYPE 1 ENABLE OF oDlg PIXEL ACTION (Iif(aArrayVei[oListVei:nAt][1],cVeiculo := aArrayVei[oListVei:nAt][2],Help(" ",1,"OMSVEIEMP")),Iif(!Empty(cVeiculo),oDlg:End(),))
DEFINE SBUTTON oBut2 FROM 130, 225 TYPE 2 ENABLE OF oDlg PIXEL ACTION (nOpca := 0, oDlg:End())

ACTIVATE MSDIALOG oDlg

Restarea( aAreaDA3 )
Restarea( aArea    )

Return( cVeiculo )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OmsVisCg  ³ Autor ³Henry Fila             ³ Data ³02.03.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de interface da visualizacao da carga                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array da Carga                                         ³±±
±±³          ³ExpA2: Array dos Pedidos                                      ³±±
±±³          ³ExpC2: Hora de inicio da carga                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsVisCg(cAlias,nReg,nOpc,dDataIni,cHrStart)

Local aObj       := {}
Local aSize      := MsAdvSize( .T. )
Local aPosObj1   := {}
Local aObjects   := {}
Local aArrayDAI  := {}
Local aPedCli    := {}
Local aButtons   := {	{ "RELATORIO" , { || OmsVisLeg()}, OemtoAnsi(STR0031), OemtoAnsi(STR0031) },; //"Hora Inicial"
						{ "PESQUISA", { || OmsPesqVis(aCampos,aCpoBrw,oPedMan)}, OemtoAnsi(STR0037), OemtoAnsi(STR0038) } } //"Pesquisa de pedidos"
Local aCampos    := {}
Local aCpoBrw    := {}
Local aCpoAdd    := {}

Local cCliente   := ""
Local cLoja      := ""
Local cFilPv     := ""
Local cCliEnt    := ""
Local cLojaEnt   := ""
Local cNomeCli   := ""
Local cLine      := ""
Local nTipoOper  := OsVlEntCom()
Local nX         := 0

Local lRet       := .T.
Local lFreteEmb  := .F.
Local lLocalEnt  := SC5->(FieldPos("C5_CLIENT"))  > 0
Local lOSVCGADD  := ExistBlock("OSVCGADD")
Local lOSVCGCLI  := ExistBlock("OSVCGCLI")
Local oDlgman
Local oPedMan
Local oSayNewSeq
Local oNewSeq
Local oSaySeqAtu
Local oSeqAtual
Local oMenu
Local oLiberado   := LoadBitmap( GetResources(), "PMSTASK4" )
Local oCalend     := LoadBitmap( GetResources(), "PMSTASK1" )
Local oHorario    := LoadBitmap( GetResources(), "PMSTASK2" )
Local oVeiculo    := LoadBitmap( GetResources(), "PMSTASK3" )
Local oSayCli
Local oSayEnd
Local oSayChP
Local oSayTmSrv
Local oSaySdP
Local oSayBai
Local oSayEst
Local oSayMun
Local oSayCep
Local oSayRestr
Local oBold

DEFAULT cHrStart := DAK->DAK_HRSTAR

//-- Tratamento efetuado devido o quarto parametro ser reservado pelo aRotina
If ValType(dDataIni) <> "D"
	dDataIni := DAI->DAI_DTCHEG
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ha campos a adicionar                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOSVCGADD
	aCpoAdd := ExecBlock("OSVCGADD",.F.,.F.)
EndIf

DEFINE FONT oBold    NAME "Arial" SIZE 0,-12 BOLD

AAdd(aCampos, {"DAI_SEQUEN", "C", 6, 0})
AAdd(aCampos, {"DAI_ROTEIR", "C", 6, 0})
AAdd(aCampos, {"DAI_PEDIDO", "C", 6, 0})
AAdd(aCampos, {"DAI_DTCHEG", "D", 8, 0})
AAdd(aCampos, {"DAI_CHEGAD", "C", 5, 0})
AAdd(aCampos, {"DAI_TMSERV", "C", 7, 0})
AAdd(aCampos, {"DAI_DTSAID", "D", 8, 0})
AAdd(aCampos, {"DAI_CLIENT", "C", 6, 0})
AAdd(aCampos, {"DAI_LOJA"  , "C", 2, 0})

If lFreteEmb
	AAdd(aCampos, {"DAI_VALFRE", "C", TamSx3("DAI_VALFRE")[1], TamSx3("DAI_VALFRE")[2]})
	AAdd(aCampos, {"DAI_VALFRE", "C", TamSx3("DAI_FREAUT")[1], TamSx3("DAI_FREAUT")[2]})
EndIf

AAdd(aCpoBrw, {""          ,, OemtoAnsi("")})
AAdd(aCpoBrw, {"DAI_SEQUEN",, OemtoAnsi(STR0010)}) //"Sequencia"
AAdd(aCpoBrw, {"DAI_ROTEIR",, OemtoAnsi(STR0011)}) //"Rota"
AAdd(aCpoBrw, {""          ,, OemtoAnsi("")})
AAdd(aCpoBrw, {""          ,, OemtoAnsi("")})
AAdd(aCpoBrw, {"DAI_PEDIDO",, OemtoAnsi(STR0012)}) //"Pedido"
AAdd(aCpoBrw, {"DAI_DTCHEG",, OemtoAnsi(STR0013)}) //"Data Chegada"
AAdd(aCpoBrw, {"DAI_CHEGAD",, OemtoAnsi(STR0014)}) //"Chegada Prevista"
AAdd(aCpoBrw, {"DAI_TMSERV",, OemtoAnsi(STR0015)}) //"Time Service"
AAdd(aCpoBrw, {"DAI_DTSAID",, OemtoAnsi(STR0016)}) //"Data Saida"
AAdd(aCpoBrw, {"DAI_CLIENT",, OemtoAnsi(STR0017)}) //"Cliente"
AAdd(aCpoBrw, {"DAI_LOJA"  ,, OemtoAnsi(STR0018)}) //"Loja"

If lFreteEmb
	AAdd(aCpoBrw, {"DAI_VALFRE",, RetTitle("DAI_VALFRE")})
	AAdd(aCpoBrw, {"DAI_FREAUT",, RetTitle("DAI_FREAUT")})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona campos de pesquisa                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aCpoAdd)
	DbSelectArea("SX3")
	DbSetOrder(2)
	MsSeek(aCpoAdd[nX][1])

	AAdd(aCampos,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

	AAdd(aCpoBrw,{aCpoAdd[nX][1],,aCpoAdd[nX][2]})
Next nX
DbSelectArea("SX3")
DbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega na memoria os dados do cabecalho da carga                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RegToMemory( "DAK", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega no array os dados do item da carga                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("DAI")
DbSetOrder(1)
MsSeek(xFilial()+DAK->DAK_COD+DAK_SEQCAR)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a filial do cliente e esta usando modo operador logistico       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SC5"))

While DAI->(!Eof() .And. DAI_FILIAL+DAI_COD+DAI_SEQCAR == xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR)
	//-- Pesquisa Pedido de Venda
	cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SC5"))
	DbSelectArea("SC5")
	DbSetOrder(1)
	MsSeek(OsFilial("SC5",cFilPV)+DAI->DAI_PEDIDO)
	//-- Cod.Cliente + Loja do item da carga - Endereco de entrega
	cCliEnt  := If(lLocalEnt.And.!Empty(SC5->C5_CLIENT), SC5->C5_CLIENT, SC5->C5_CLIENTE)
	cLojaEnt := If(lLocalEnt.And.!Empty(SC5->C5_LOJAENT),SC5->C5_LOJAENT,SC5->C5_LOJACLI)
	//-- Cod.Cliente + Loja do item da carga
	cCliente := DAI->DAI_CLIENT
	cLoja    := DAI->DAI_LOJA
	//-- Ponto de entrada para alterar cliente/loja na visualizacao de cargas.
	If	lOSVCGCLI
		aRetPE := ExecBlock("OSVCGCLI",.F.,.F.,{DAI->DAI_FILIAL, DAI->DAI_PEDIDO, DAI->DAI_CLIENT, DAI->DAI_LOJA})
		If	ValType(aRetPE)=="A"
			cCliEnt  := aRetPE[1]
			cLojaEnt := aRetPE[2]
			cCliente := aRetPE[1]
			cLoja    := aRetPE[2]
		EndIf
	EndIf
	//-- Array aPedCli contendo cliente+loja usado para exibir rodape
	aAdd(aPedCli,{SC5->C5_TIPO,cCliEnt,cLojaEnt})
	If	SC5->C5_TIPO $ "DB"
		cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SA2"))
		SA2->(DbSetOrder(1))
		SA2->(MsSeek(OsFilial("SA2",cFilPv)+cCliente+cLoja))
		cNomeCli := SA2->A2_NOME

		SA2->(MsSeek(OsFilial("SA2",cFilPv)+cCliEnt+cLojaEnt))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclui no array para a montagem da tela                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAdd(aArrayDAI,{"",;
						DAI->DAI_SEQUEN,;
						DAI->DAI_ROTEIR,;
						DAI->DAI_PERCUR,;
						DAI->DAI_ROTA,;
						DAI->DAI_PEDIDO,;
						DAI->DAI_DTCHEG,;
						DAI->DAI_CHEGAD,;
						DAI->DAI_TMSERV,;
						DAI->DAI_DTSAID,;
						cCliente,;
						cLoja,;
						DAI->DAI_PESO,;
						DAI->DAI_CAPVOL,;
						cNomeCli,;
						SA2->A2_END,;
						SA2->A2_BAIRRO,;
						SA2->A2_MUN,;
						SA2->A2_EST,;
						SA2->A2_CEP,;
						If(DAI->(FieldPos("DAI_FILPV"))>0,DAI->DAI_FILPV,OsFilial("SA2",cFilPv)),;
						If(lFreteEmb,TransForm(DAI->DAI_VALFRE,PesqPict("DAI","DAI_VALFRE")),""),;
						If(lFreteEmb,TransForm(DAI->DAI_FREAUT,PesqPict("DAI","DAI_FREAUT")),"")})
	Else
		cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SA1"))
		SA1->(DbSetOrder(1))
		SA1->(MsSeek(OsFilial("SA1",cFilPv)+cCliente+cLoja))
		cNomeCli := SA1->A1_NOME

		SA1->(MsSeek(OsFilial("SA1",cFilPv)+cCliEnt+cLojaEnt))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclui no array para a montagem da tela                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case SuperGetMv("MV_ROTCEP",.F.,"1") == "1"
				AAdd(aArrayDAI,{"",;
							DAI->DAI_SEQUEN,;
							DAI->DAI_ROTEIR,;
							DAI->DAI_PERCUR,;
							DAI->DAI_ROTA,;
							DAI->DAI_PEDIDO,;
							DAI->DAI_DTCHEG,;
							DAI->DAI_CHEGAD,;
							DAI->DAI_TMSERV,;
							DAI->DAI_DTSAID,;
							cCliente,;
							cLoja,;
							DAI->DAI_PESO,;
							DAI->DAI_CAPVOL,;
							cNomeCli,;
							SA1->A1_END,;
							SA1->A1_BAIRRO,;
							SA1->A1_MUN,;
							SA1->A1_EST,;
							SA1->A1_CEP,;
							IIf(DAI->(FieldPos("DAI_FILPV"))>0,DAI->DAI_FILPV,OsFilial("SA1",cFilPv)),;
							IIf(lFreteEmb,TransForm(DAI->DAI_VALFRE,PesqPict("DAI","DAI_VALFRE")),""),;
							IIf(lFreteEmb,TransForm(DAI->DAI_FREAUT,PesqPict("DAI","DAI_FREAUT")),"")})
			Case SuperGetMv("MV_ROTCEP",.F.,"1") == "2"
				AAdd(aArrayDAI,{"",;
							DAI->DAI_SEQUEN,;
							DAI->DAI_ROTEIR,;
							DAI->DAI_PERCUR,;
							DAI->DAI_ROTA,;
							DAI->DAI_PEDIDO,;
							DAI->DAI_DTCHEG,;
							DAI->DAI_CHEGAD,;
							DAI->DAI_TMSERV,;
							DAI->DAI_DTSAID,;
							cCliente,;
							cLoja,;
							DAI->DAI_PESO,;
							DAI->DAI_CAPVOL,;
							cNomeCli,;
							IIf(Empty(SA1->A1_ENDENT),SA1->A1_END,SA1->A1_ENDENT),;
							IIf(Empty(SA1->A1_BAIRROE),SA1->A1_BAIRRO,SA1->A1_BAIRROE),;
							IIf(Empty(SA1->A1_MUNE),SA1->A1_MUN,SA1->A1_MUNE),;
							IIf(Empty(SA1->A1_ESTE),SA1->A1_EST,SA1->A1_ESTE),;
							IIf(Empty(SA1->A1_CEPE),SA1->A1_CEP,SA1->A1_CEPE),;
							IIf(DAI->(FieldPos("DAI_FILPV"))>0,DAI->DAI_FILPV,OsFilial("SA1",cFilPv)),;
							IIf(lFreteEmb,TransForm(DAI->DAI_VALFRE,PesqPict("DAI","DAI_VALFRE")),""),;
							IIf(lFreteEmb,TransForm(DAI->DAI_FREAUT,PesqPict("DAI","DAI_FREAUT")),"")})
			OtherWise
				AAdd(aArrayDAI,{"",;
							DAI->DAI_SEQUEN,;
							DAI->DAI_ROTEIR,;
							DAI->DAI_PERCUR,;
							DAI->DAI_ROTA,;
							DAI->DAI_PEDIDO,;
							DAI->DAI_DTCHEG,;
							DAI->DAI_CHEGAD,;
							DAI->DAI_TMSERV,;
							DAI->DAI_DTSAID,;
							cCliente,;
							cLoja,;
							DAI->DAI_PESO,;
							DAI->DAI_CAPVOL,;
							cNomeCli,;
							SA1->A1_ENDENT,;
							SA1->A1_BAIRROE,;
							SA1->A1_MUNE,;
							SA1->A1_ESTE,;
							SA1->A1_CEPE,;
							IIf(DAI->(FieldPos("DAI_FILPV"))>0,DAI->DAI_FILPV,OsFilial("SA1",cFilPv)),;
							IIf(lFreteEmb,TransForm(DAI->DAI_VALFRE,PesqPict("DAI","DAI_VALFRE")),""),;
							IIf(lFreteEmb,TransForm(DAI->DAI_FREAUT,PesqPict("DAI","DAI_FREAUT")),"")})
		EndCase
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona campos customizados                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aCpoAdd)
			AAdd(Atail(aArrayDAI),DAI->(FieldGet(FieldPos(aCpoAdd[nX][1]))))
		Next nX
	EndIf
	DbSelectArea("DAI")
	DAI->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recalculo do horario / dia de chegada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Oms200Time(cHrStart,dDataIni,aArrayDAI,DAK->DAK_CAMINH,21,11,12,3,4,5,13,14,8,9,1,7,10)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Interface                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aObjects := {}
AAdd(aObjects,{100,100,.T.,.T.		} )
AAdd(aObjects,{100, 50,.T.,.T.,.T.	} )
AAdd(aObjects,{100, 60,.T.,.F.		} )

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 } 
aPosObj1 := MsObjSize( aInfo, aObjects)

DEFINE MSDIALOG oDlgMan FROM aSize[7], 000 TO aSize[6],aSize[5] TITLE cCadastro OF oMainWnd PIXEL //"Sequencia da Carga "

DbSelectArea("DAK")
EnChoice( "DAK", nReg, 2   ,,,,,aPosObj1[1], , 3, , , , , ,.T.,,,,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ListBox dos pedido                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ aPosObj1[2,1],aPosObj1[2,2] LISTBOX oPedMan VAR cVar Fields HEADER OemtoAnsi(" "),;
OemtoAnsi(STR0010),; //"Sequencia"
OemtoAnsi(STR0011),; //"Rota"
OemtoAnsi(STR0012),; //"Pedido"
OemtoAnsi(STR0013),; //"Data Chegada"
OemtoAnsi(STR0014),; //"Chegada Prevista"
OemtoAnsi(STR0015),; //"Time Service"
OemtoAnsi(STR0016),; //"Data Saida"
OemtoAnsi(STR0017),; //"Cliente"
OemtoAnsi(STR0018),; //"Loja"
OemToAnsi(STR0019),; //"Nome"
RetTitle("A1_END"),; //"Endereco"
OemToAnsi(STR0020),; //'Bairro'
OemToAnsi(STR0021),; //'Cidade'
OemToAnsi(STR0022),; //'UF'
RetTitle("A1_CEP"),; //"CEP"
If(nTipoOper<>1,RetTitle("DAI_FILIAL"),""),;  //"Filial"
If(lFreteEmb,RetTitle("DAI_VALFRE"),""),;
If(lFreteEmb,RetTitle("DAI_FREAUT"),"");
SIZE aPosObj1[2,3],aPosObj1[2,4] OF oDlgMan PIXEL
oPedMan:SetArray(aArrayDAI)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona campos customizados                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aCpoAdd)
	AAdd(oPedMan:aHeaders,aCpoAdd[nX][2])
Next nX

cLine := '{ ||{Iif(aArrayDAI[oPedMan:nAT,1]==1,oLiberado,'
cLine += 'Iif(aArrayDAI[oPedMan:nAT,1]==2,oVeiculo,'
cLine += 'Iif(aArrayDAI[oPedMan:nAT,1]==3,oHorario,'
cLine += 'Iif(aArrayDAI[oPedMan:nAT,1]==4,oCalend,oLiberado)))),'
cLine += 'aArrayDAI[oPedMan:nAT,2],'
cLine += 'aArrayDAI[oPedMan:nAT,3],'
cLine += 'aArrayDAI[oPedMan:nAT,6],'
cLine += 'aArrayDAI[oPedMan:nAT,7],'
cLine += 'aArrayDAI[oPedMan:nAT,8],'
cLine += 'aArrayDAI[oPedMan:nAT,9],'
cLine += 'aArrayDAI[oPedMan:nAT,10],'
cLine += 'aArrayDAI[oPedMan:nAT,11],'
cLine += 'aArrayDAI[oPedMan:nAT,12],'
cLine += 'aArrayDAI[oPedMan:nAT,15],'
cLine += 'aArrayDAI[oPedMan:nAT,16],'
cLine += 'aArrayDAI[oPedMan:nAT,17],'
cLine += 'aArrayDAI[oPedMan:nAT,18],'
cLine += 'aArrayDAI[oPedMan:nAT,19],'
cLine += 'aArrayDAI[oPedMan:nAT,20],'
cLine += 'If(nTipoOper<>1,aArrayDAI[oPedMan:nAT,21],),'
If lFreteEmb
	cLine += 'aArrayDAI[oPedMan:nAT,22],'
	cLine += 'aArrayDAI[oPedMan:nAT,23],'
Else 
	cLine += ','
EndIf

For nX := 1 To Len(aCpoAdd)
	If nX <= Len(aCpoAdd)
		cLine += ','
	EndIf
	cLine += 'aArrayDAI[oPedMan:nAT,'+StrZero(nX+23,2)+']'
Next nX
cLine += '}}'

oPedMan:bLine:=&cLine

oPedMan:bChange  := {|| OmsVisMsg(aArrayDAI,oPedMan,oSayCli,oSayEnd,oSayBai,oSayMun,oSayEst,oSayCep,oSayChP,oSayTmSrv,oSaySdP,oSayRestr,aPedCli)}
oPedMan:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rodape da janela                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ aPosObj1[3,1], aPosObj1[3,2] TO  aPosObj1[3,3], aPosObj1[3,4] LABEL  OemToAnsi(STR0023)   OF oDlgMan PIXEL   //"Dados da Entrega"

@ aPosObj1[3,1]+10,05 Say OemtoAnsi(STR0017)+":" SIZE 040,08 Of oDlgMan PIXEL //"Cliente: "
@ aPosObj1[3,1]+10,30 Say oSayCli Prompt "" SIZE 300,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+20,05 Say OemtoAnsi(STR0024)+":" SIZE 060,08 Of oDlgMan PIXEL  //"Endereco:"
@ aPosObj1[3,1]+20,30 Say oSayEnd Prompt "" SIZE 300,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+20,170 Say OemtoAnsi(STR0020)+":" SIZE 060,08 Of oDlgMan PIXEL  //"Bairro"
@ aPosObj1[3,1]+20,210 Say oSayBai Prompt "" SIZE 300,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+30,05 Say OemtoAnsi(STR0021)+":" SIZE 060,08 Of oDlgMan PIXEL  //"Cidade"
@ aPosObj1[3,1]+30,30 Say oSayMun Prompt "" SIZE 300,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+30,90 Say OemtoAnsi(STR0022)+":" SIZE 060,08 Of oDlgMan PIXEL  //"Estado"
@ aPosObj1[3,1]+30,120 Say oSayEst Prompt "" SIZE 040,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+30,170 Say OemtoAnsi(STR0025)+":" SIZE 060,08 Of oDlgMan PIXEL  //"Cep"
@ aPosObj1[3,1]+30,210 Say oSayCep Prompt "" SIZE 040,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+40,05 Say OemtoAnsi(STR0014)+":" SIZE 060,08 Of oDlgMan PIXEL  //"Chegada Prevista:"
@ aPosObj1[3,1]+40,50 Say oSayChP Prompt "" SIZE 040,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+40,90 Say OemtoAnsi(STR0015)+":" SIZE 060,08 Of oDlgMan PIXEL  //"Time Service:"
@ aPosObj1[3,1]+40,125 Say oSayTmSrv Prompt "" SIZE 040,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+40,170 Say OemtoAnsi(STR0026)+":" SIZE 060,08 Of oDlgMan PIXEL  //"Saida Prevista"
@ aPosObj1[3,1]+40,210 Say oSaySdP Prompt "" SIZE 040,08 Of oDlgMan PIXEL

@ aPosObj1[3,1]+50,04 Say oSayRestr Prompt "  " SIZE 0150,08 Of oDlgMan PIXEL  FONT oBold COLOR If(lRet,CLR_HBLUE,CLR_HRED)


ACTIVATE MSDIALOG  oDlgMan ON INIT EnchoiceBar( oDlgMan, { || nOpca := 1,oDlgMan:End()}, {||oDlgMan:End()},,aButtons)

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OmsVisMsg ³ Autor ³Henry Fila             ³ Data ³02.03.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina de mensagem do rodape da sequencia de carga            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array da Carga                                         ³±±
±±³          ³ExpO2: Objeto do ListBox                                      ³±±
±±³          ³ExpO3: Objeto do Cliente                                      ³±±
±±³          ³ExpO4: Objeto do Endereco                                     ³±±
±±³          ³ExpO5: Objeto da chegada prevista                             ³±±
±±³          ³ExpO6: Objeto dO TIME SERVICE                                 ³±±
±±³          ³ExpO7: Objeto da SAIDA PREVISTA                               ³±±
±±³          ³ExpO8: Array contendo tipo pedido+cliente+loja                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsVisMsg(aArrayDAI,oPedMan,oSayCli,oSayEnd,oSayBai,oSayMun,oSayEst,oSayCep,oSayChP,oSayTmSrv,oSaySdP,oSayRestr,aPedCli)
Local aArea     := GetArea()
Local aAreaSA1  := SA1->(GetArea())
Local cCliEnt   := ""
Local cLojaEnt  := ""
Local cTipoPed  := ""
Local cFilPv    := ""
Local nTipoOper := OsVlEntCom()

//-- Array aPedCli contendo cliente+loja usado para exibir rodape
cTipoPed := aPedCli[oPedMan:nAt][1]
cCliEnt  := aPedCli[oPedMan:nAt][2]
cLojaEnt := aPedCli[oPedMan:nAt][3]

If cTipoPed $ "DB"
	cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SA2"))
	SA2->(DbSetOrder(1))
	SA2->(MsSeek(OsFilial("SA2",cFilPV)+cCliEnt+cLojaEnt))
	oSayCli:SetText(SA2->A2_COD+"-"+SA2->A2_LOJA+"   "+SA2->A2_NOME)
Else
	cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SA1"))
	SA1->(MsSeek(OsFilial("SA1",cFilPV)+cCliEnt+cLojaEnt))
	oSayCli:SetText(SA1->A1_COD+"-"+SA1->A1_LOJA+"   "+SA1->A1_NOME)
EndIf

oSayEnd:SetText(Alltrim(aArrayDAI[oPedMan:nAt][16]))
oSayBai:SetText(aArrayDAI[oPedMan:nAt][17])
oSayMun:SetText(aArrayDAI[oPedMan:nAt][18])
oSayEst:SetText(aArrayDAI[oPedMan:nAt][19])
oSayCep:SetText(aArrayDAI[oPedMan:nAt][20])
oSayChP:SetText(aArrayDAI[oPedMan:nAt][8])
oSayTmSrv:SetText(aArrayDAI[oPedMan:nAt][9])
oSaySdP:SetText(IntToHora(HoraToInt(aArrayDAI[oPedMan:nAt][8],2)+HoraToInt(aArrayDAI[oPedMan:nAt][9],4),2))
If ValType(oSayRestr)=="O"
	oSayRestr:SetText(If(aArrayDAI[oPedMan:nAt][1]==1,OemtoAnsi(STR0033),OemtoAnsi(STR0034))) //"Carga sem restricao de entrega"###"Carga possui restricao de entrega"
	oSayRestr:nClrText:=If(aArrayDAI[oPedMan:nAt][1]==1,CLR_HBLUE,CLR_HRED)
EndIf
RestArea( aAreaSA1 )
RestArea( aArea    )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ OmsVisLeg³ Autor ³ Henry Fila            ³ Data ³23/01/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Exibe a legenda dos status do pedido                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsVisLeg()
Local aLegenda := {	{ "PMSTASK4", OemToAnsi(STR0027) },; //"Entrega permitida"
					{ "PMSTASK1", OemToAnsi(STR0028) },; //"Restricao por calendario"
					{ "PMSTASK2", OemToAnsi(STR0029) },; //"Restricao por horario"
					{ "PMSTASK3", OemToAnsi(STR0030) } } //"Restricao por veiculo"
					
BrwLegenda( cCadastro, OemToAnsi( STR0032 ), aLegenda  ) //"Status"

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OmsVldHr  ³ Autor ³Henry Fila             ³ Data ³02.03.2001  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da hora inicial digitada                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. ou .F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Hora                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsVldHr(cNewHr)

Local lRet := .T.

Do Case
	Case Val(SubStr(cNewHr,1,2)) > 23
		Help(" ",1,"OMS200HORA") //Horario invalido
		lRet := .F.
	Case Val(SubStr(cNewHr,3,2)) > 60
		Help(" ",1,"OMS200MIN") //Horario invalido
		lRet := .F.
EndCase

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OsDelUnt  ³ Autor ³ Henry Fila            ³ Data ³27.07.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Funcao exclui a unitizacao caso haja alguma modificacao na   ³±±
±±³          ³carga apos gerada                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Carga                                                 ³±±
±±³          ³ExpC2: Sequencia                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OsDelUnt(cCarga,cSeqCar,cPedido,cItem,cSequen,cFilCar)
Local aArea := GetArea()

Default cPedido := ""
Default cItem   := ""
Default cSequen := ""
Default cFilCar := xFilial("DBN")

If !Empty(cPedido) .And. !Empty(cItem) .And. !Empty(cSequen)
	DBN->(DbSetOrder(3))
	If DBN->(MsSeek(OsFilial("DBN",cFilCar)+cPedido+cItem+cSequen+cCarga))
		While DBN->(!Eof()) .And. DBN->DBN_FILIAL == xFilial("DBN") .And. ;
									DBN->DBN_PEDIDO == cPedido .And. ;
									DBN->DBN_ITEM == cItem .And. ;
									DBN->DBN_SEQUEN == cSequen .And. ;
									DBN->DBN_CARGA == cCarga
			RecLock("DBN",.F.)
			dbDelete()
			MsUnlock()
			DBN->(dbSkip())
		EndDo
	EndIf
Else
	DBN->(DbSetOrder(4))
	If DBN->(MsSeek(OsFilial("DBN",cFilCar)+cCarga))
		While DBN->(!Eof()) .And. DBN->DBN_FILIAL == xFilial("DBN") .And. ;
									DBN->DBN_CARGA == cCarga
			RecLock("DBN",.F.)
			dbDelete()
			MsUnlock()
			DBN->(dbSkip())
		EndDo
	EndIf
EndIf

RestArea( aArea )

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsPesqVis³ Autor ³ Kleber Dias Gomes     ³ Data ³29/11/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Pesquisa registro.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array com a estrutura                                ³±±
±±³          ³ExpA2 : Array com os dados de exibicao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo pesquisar.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsPesqVis(aCampos,aCpoBrw,oPedMan)

Local aCpoLbl  := {}
Local aCpo     := {}

Local cCpoLbl  := ""
Local cCpo     := ""
Local xPesq := Space(6)

Local nX       := 0
Local nTipo    := 0
Local nOpca    := 0
Local nPArray  := 0
Local nPosBrw  := 0

Local oDlg

For nX := 1 to Len(aCpoBrw)
	If !Empty(aCpoBrw[nX][3])
		AAdd(aCpoLbl,aCpoBrw[nX][3])
		AAdd(aCpo,aCpoBrw[nX][1])
	EndIf
Next

DEFINE MSDIALOG oDlg TITLE OemtoAnsi(STR0037)  FROM 09,0 TO 20,50 OF oMainWnd

	@ 000, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 30, 1000 NOBORDER WHEN .F. PIXEL ADJUST

	@ 014,035 SAY OemtoAnsi(STR0039) of oDlg PIXEL
	@ 014,075 MSCOMBOBOX oCpo VAR cCpoLbl ITEMS aCpoLbl SIZE 55, 65 OF oDlg PIXEL ON CHANGE (nTipo := oCpo:nAt,OmsPesPict(nTipo,aCampos,aCpo,@xPesq,oPesq,@cCpo))
	@ 028,035 SAY OemtoAnsi(STR0040) of oDlg PIXEL
	@ 028,075 MSGET oPesq VAR xPesq Picture "@!" SIZE 113, 10 Of oDlg PIXEL

	DEFINE SBUTTON oBut1 FROM 062, 130 TYPE 1 ACTION ( nOpca := 1, oDlg:End() ) ENABLE of oDlg
	DEFINE SBUTTON oBut1 FROM 062, 160 TYPE 2 ACTION ( nOpca := 0, oDlg:End() )  ENABLE of oDlg

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1
	nPosBrw := Ascan(aCpoBrw,{|x| x[3] == Alltrim(cCpoLbl)})
	nPArray := Ascan(oPedMan:AARRAY,{|x| x[nPosBrw] == If(ValType(xPesq)<>"C",xPesq,AllTrim(xPesq))})
	If nPArray > 0
		oPedMan:nAT := nPArray
		oPedMan:Refresh()
		oPedMan:SetFocus()
	EndIf
EndIf

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsPesPict³ Autor ³ Kleber Dias Gomes     ³ Data ³29/11/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Tratamento da pesquisa                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 : Posicao do campo no Array                            ³±±
±±³          ³ExpA2 : Array com a estrutura do arquivo                     ³±±
±±³          ³ExpA3 : Array com os campos e labels do arquivo              ³±±
±±³          ³ExpX4 : Variavel de pesquisa                                 ³±±
±±³          ³ExpN5 : Objeto da variavel de pesquisa                       ³±±
±±³          ³ExpC6 : Nome do campo por referencia para ser pesquisado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo tratar a pesquisa.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OmsPesPict(nTipo,aCampos,aCpo,xPesq,oPesq,cCpo)

Local nPosCpo := 0
Local cPict   := ""

nPosCpo := Ascan(aCampos,{|x| x[1] == Alltrim(aCpo[nTipo])})

If nPosCpo > 0

	cCpo  := aCampos[nPosCpo][1]

	Do Case
		Case aCampos[nPosCpo][2] == "N"
			xPesq := 0
			cPict := "@E 99,999,999.99"
		Case aCampos[nPosCpo][2] == "D"
			xPesq := dDataBase
			cPict := "@D"
		Case aCampos[nPosCpo][2] == "C"
			xPesq := Space(aCampos[nPosCpo][3])
			cPict := Replicate("!",aCampos[nPosCpo][3])
	EndCase
EndIf

oPesq:oGet:Picture := cPict
oPesq:Refresh()

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMSAtuCar  ³ Autor ³ Rodolfo K. Rosseto   ³ Data ³11.Jul.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravacao da tabela DFI, base para o Contr.Carreteiro       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSA200                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Carga                                    ³±±
±±³          ³ ExpC2 = Sequencia da Carga                                 ³±±
±±³          ³ ExpC3 = Codigo do Identificador                            ³±±
±±³          ³ ExpN4 = Numero de Volumes                                  ³±±
±±³          ³ ExpN5 = Total de Peso                                      ³±±
±±³          ³ ExpN6 = Valor da Mercadoria                                ³±±
±±³          ³ ExpD7 = Data Inicial da Carga                              ³±±
±±³          ³ ExpD8 = Data de Retorno da Carga                           ³±±                    	
±±³          ³ ExpN9 = 1=Faturamento;2=Estorno;3=Retorno de Carga         ³±±
±±³          ³         4=Apontamento de Ocorrencias;5=Estorno do Retorno  ³±±
±±³          ³           de Carga                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMSAtuCar(cCarga,cSeqCar,cIdent,nQtdVol,nPeso,nValor,dDatIni,dDatFim,nAcao)

Local cTpUso     := "2" //--Carga
Local nQtd       := 0
Local cNfSer     := ""
Local aDiaFimSem := {}
Local aDiaSem    := {}
Local nOdoSai    := 0
Local nOdoEnt    := 0
Local nKmVge     := 0
Local nCnt       := 0
Local nValMer    := 0
Local cSeekSF2   := ""
Local cSeekSDG   := ""
Local cSeekSD2   := ""
Local cSeekDAI   := ""
Local nPesOco    := 0
Local nVolOco    := 0
Local nQtdOco    := 0
Local nValFre    := 0
Local nTipoOper  := OsVlEntCom()
Local lRespOco   := .F.
Local aAreaDFI   := DFI->(GetArea())
Local aAreaDAI   := DAI->(GetArea())
Local aAreaDUV   := DUV->(GetArea())
Local aAreaDA3   := DA3->(GetArea())
Local aAreaSC5   := SC5->(GetArea())
Local aAreaSC9   := SC9->(GetArea())
Local aAreaSD2   := SD2->(GetArea())
Local aAreaSF2   := SF2->(GetArea())
Local aPedidos   := {0,0}

Local cCodCli    := ""
Local cLojCli    := ""
Local nQtdEnt    := 0
Local nValDev    := 0
Local cDesDev    := GetMv('MV_DESDEV',,'') //--Despesa de Devolucao

Default cCarga   := ""
Default cSeqCar  := ""
Default cIdent   := ""
Default nQtdVol  := 0
Default nPeso    := 0
Default nValor   := 0
Default dDatIni  := Ctod("")
Default dDatFim  := Ctod("")

DbSelectArea("DFI") //Selecionando para criar a nova tabela
DFI->(DbSetOrder(1))
DAI->(DbSetOrder(1))
DUV->(DbSetOrder(2))
DA3->(DbSetOrder(1))
SC5->(DbSetOrder(1))
SC9->(DbSetOrder(1))
SD2->(DbSetOrder(3))
SF2->(DbSetOrder(5))

If nAcao == 1 //Faturamento de Carga
	If DAI->(MsSeek(cSeekDAI := xFilial("DAI")+cCarga))
		//--Contagem da Quantidade de Documentos, atraves da nota fiscal gerada
		While DAI->( !Eof() .And. DAI->DAI_FILIAL + DAI->DAI_COD == cSeekDAI )
			SC5->(MsSeek(IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SC5"))+DAI->DAI_PEDIDO))
			If SC5->C5_TPFRETE == "C" //--Gravar o DFI com os Pedidos CIF, pois e para eles que calcularemos o Frete
				aPedidos[01] += 1
				//--Calcula o numero de documentos, de acordo com a nota fiscal
				If cNfSer <> DAI->DAI_NFISCA+DAI->DAI_SERIE
					nQtd   += 1
					cNfSer := DAI->DAI_NFISCA+DAI->DAI_SERIE
				EndIf
				//--Verifica a Quantidade de Entregas, de acordo com o DAI para determinado cliente
				If cCodCli+cLojCli != DAI->DAI_CLIENT+DAI->DAI_LOJA
					nQtdEnt += 1
				EndIf
				cCodCli := DAI->DAI_CLIENT
				cLojCli := DAI->DAI_LOJA
				nPeso   := DAI->DAI_PESO

				SC9->(MsSeek(IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SC9"))+SC5->C5_NUM))
				DbSelectArea("SC9")
				While !Eof() .And.;
					SC9->C9_FILIAL == IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SC9")) .And.;
					SC9->C9_PEDIDO == SC5->C5_NUM .And. SC9->C9_CARGA == DAI->DAI_COD .And.;
					SC9->C9_SEQCAR == DAI->DAI_SEQCAR .And.;
					SC9->C9_NFISCAL == Space(Len(SC9->C9_NFISCAL))

					nValor  := SC9->C9_QTDLIB * SC9->C9_PRCVEN //--Valor da Mercadoria
					nQtdVol := SC9->C9_QTDLIB //--Quantidade de Volumes (Caixas)

					DbSelectArea("SC9")
					dbSkip()
				EndDo

				SF2->(DbSeek(IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SF2"))+DAI->DAI_COD+DAI->DAI_SEQCAR))
				SD2->(DbSeek(IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SF2"))+SF2->F2_DOC+SF2->F2_SERIE))
				DbSelectArea("SD2")
				While !Eof() .And. SD2->D2_FILIAL == IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SD2")) .And.;
					SD2->D2_DOC == SF2->F2_DOC .And. SD2->D2_SERIE == SF2->F2_SERIE

					nValor  += SD2->D2_TOTAL //--Valor da Mercadoria
					nQtdVol += Sd2->D2_QUANT //--Quantidade de Volumes (Caixas)

					DbSelectArea("SD2")
					dbSkip()
				EndDo
			Else
				aPedidos[02] += 1
			EndIf
			DAI->(DbSkip())
		EndDo

		//Calcula a diaria semana e final de semana
		Do While dDatIni <= dDatFim
			//-- Se for Sabado ou Domingo
			If Dow(dDatIni) == 7 .Or. Dow(dDatIni) == 1
				If Ascan(aDiaFimSem,Dtos(dDatIni) ) == 0
					AAdd(aDiaFimSem,Dtos(dDatIni) )
				EndIf
			Else
				If Ascan(aDiaSem,Dtos(dDatIni) ) == 0
					AAdd(aDiaSem,Dtos(dDatIni) )
				EndIf
			EndIf
			dDatIni += 1
		EndDo

		//--Verifica o Valor do Frete informado na
		//--Montagem da Carga ou na Associacao do Veiculo
		DAS->(DbSetOrder(1))
		If DAS->(DbSeek(xFilial("DAS")+cCarga+cSeqCar))
			nValFre := DAS->DAS_VALFRE
		EndIf

	EndIf

	If !DFI->(MsSeek(xFilial("DFI")+cTpUso+cIdent))
		RecLock("DFI",.T.)
		DFI->DFI_FILIAL  := xFilial("DFI")
		DFI->DFI_IDENT   := cIdent
		DFI->DFI_TIPUSO  := cTpUso //Tipo de Uso = Carga
	Else
		RecLock("DFI",.F.)
	EndIf
	DFI->DFI_QTDVOL  := nQtdVol
	DFI->DFI_QTDENT  := nQtdEnt
	DFI->DFI_PESO    := nPeso
	DFI->DFI_VALMER  := nValor
	DFI->DFI_VALFRE  := nValFre
	DFI->DFI_VALTOT  := nValFre
	DFI->DFI_QTDDOC  := nQtd
	DFI->DFI_QTDIAS  := Len(aDiaSem)
	DFI->DFI_QTFIMS  := Len(aDiaFimSem)
	DFI->DFI_TIPTRA  := "1" // OMS gravamos sempre Rodoviario
	DFI->DFI_SERTMS  := "3" //OMS gravamos sempre Entrega

	If aPedidos[1]==0 .And. aPedidos[2]<>0 //--Se nao tem pedidos CIF e tem FOB, nao gera contrato de carreteiro
		DFI->DFI_STATUS  := "4" //--Nao Gera Contrato
	Else //Se tiver pedidos CIF gero contrato
		DFI->DFI_STATUS  := "1" //--Em Aberto
	EndIf

	DFI->(MsUnlock())	

ElseIf nAcao == 2 //--Estorno do faturamento
	If DFI->(MsSeek(xFilial("DFI")+cTpUso+cIdent))
		RecLock("DFI",.F.)
		DFI->(DbDelete())
		DFI->(MsUnlock())
	EndIf
ElseIf nAcao == 3 //--Retorno de Carga

	If DUV->(MsSeek(xFilial("DUV")+cIdent)) .And. DUV->DUV_TIPUSO == '2' //--TipUso Carga
		//--Somente quilometragem da Frota Propria
		If DA3->(MsSeek(xFilial("DA3")+DUV->DUV_CODVEI)) .And. DA3->DA3_FROVEI == '1' .And. DA3->DA3_COD == DUV->DUV_CODVEI
			cSeek := xFilial("DUV")+cIdent
			While DUV->(!Eof()) .And. DUV->DUV_FILIAL+DUV->DUV_IDENT == cSeek
				nCnt += 1
				//O primeiro registro contem a primeira saida do veiculo
				If nCnt == 1 .And. DUV->DUV_TIPMOV == "2" //--Saida
					nOdoSai := DUV->DUV_ODOVEI
				EndIf
				//O ultimo registro contem a ultima entrada do veiculo
				If DUV->DUV_TIPMOV == "1" //--Entrada
					nOdoEnt := DUV->DUV_ODOVEI
				EndIf
				DUV->(DbSkip())
			EndDo
			If nCnt > 0 //So calculo se encontro DUV
				If nOdoEnt >= nOdoSai
					nKmVge += nOdoEnt - nOdoSai
				Else
					//-- Virada de Odometro
					nKmVge += 999999 - nOdoSai
					nKmVge += nOdoEnt
				EndIf
			EndIf
		EndIf
	EndIf
	
	//--Verificar o Registro de Ocorrencias no Retorno	
	DUA->(DbSetOrder(9))
	DT2->(DbSetOrder(1))
	If DUA->(DbSeek(cSeek := xFilial("DUA")+cTpUso+cIdent))
		DAK->(DbSetOrder(1))
		DAK->(MsSeek(xFilial("DAK")+cCarga+cSeqCar))
		While DUA->(!Eof() .And. DUA->DUA_FILIAL+DUA->DUA_TIPUSO+DUA->DUA_IDENT == cSeek)
			//--Se o responsavel nao for o Motorista vou pagar pelos volumes e quantidades entregues
			If DT2->(DbSeek(xFilial("DT2")+DUA->DUA_CODOCO))
				If DT2->DT2_RESOCO != '3' //--3=Motorista
					lRespOco := .T.
					nPesOco += DUA->DUA_PESOCO
					nVolOco += DUA->DUA_QTDOCO
					nQtdOco ++
				Else
					//--Se a culpa e do motorista, vou abater o valor que iria pagar a ele
					DAI->(DbSetOrder(3))
					If DAI->(DbSeek(cSeekDAI := xFilial("DAI")+DUA->DUA_DOC+DUA->DUA_SERIE))
						While DAI->( !Eof() .And. DAI->DAI_FILIAL + DAI->DAI_NFISCA + DAI->DAI_SERIE == cSeekDAI )
							nValDev += DAI->DAI_VALFRE
							DAI->(dbSkip())
						EndDo
					EndIf
					//--Gravar o DG com o Abatimento
					TMA250GrvSDG("DEV",,,cDesDev,nValDev,,DAK->DAK_CAMINH,,cTpUso,cIdent)
				EndIf
			EndIf
			DUA->(dbSkip())
		EndDo
	EndIf

	Pergunte("TMA340",.F.)
	If DFI->(MsSeek(xFilial("DFI")+cTpUso+cIdent))
		RecLock("DFI",.F.)
		DFI->DFI_QTDPER := mv_par01
		DFI->DFI_QTDKM  := nKmVge
		DFI->DFI_DATENC := dDataBase
		//-- Se o Status e 4 (Nao Gera Contrato), nao pode mudar, porque neste caso nao gero contrato
		DFI->DFI_STATUS := IIf(DFI->DFI_STATUS=="4","4","2")
		If lRespOco //Se Responsavel pela ocorrencia
			DFI->DFI_PESOCO := (DFI->DFI_PESO - nPesOco)
			DFI->DFI_VOLOCO := (DFI->DFI_QTDVOL - nVolOco)
			DFI->DFI_QTDOCO := nQtdOco
		Else
			DFI->DFI_PESOCO := DFI->DFI_PESO
			DFI->DFI_VOLOCO := DFI->DFI_QTDVOL
			DFI->DFI_QTDOCO := DFI->DFI_QTDDOC
		EndIf
		DFI->(MsUnlock())
	EndIf

ElseIf nAcao == 4 //--Apontamento de Ocorrencias
	DAK->(DbSetOrder(1))
	DAI->(DbSetOrder(1))
	DFI->(DbSetOrder(1))
	SF2->(DbSetOrder(1))
	SD2->(DbSetOrder(3))
	If DAK->(DbSeek(xFilial("DAK")+cCarga+cSeqCar))
		RecLock("DAK",.F.)
		If DAI->(DbSeek(cSeek := xFilial("DAI")+cCarga))
			//--Procura os dai's com numero de nota, pois sem o numero foi transferido para outra carga
			//--Consideramos uma nota por dai, caso existam varios dai's para a mesma nota
			While DAI->( !Eof() .And. DAI->DAI_FILIAL + DAI->DAI_COD == cSeek )
				If !Empty(DAI->DAI_NFISCA)
					If cNfSer <> DAI->DAI_NFISCA+DAI->DAI_SERIE
						nQtd    += 1
						cNfSer  := DAI->DAI_NFISCA+DAI->DAI_SERIE
						nPesOco += DAI->DAI_PESO
						nVolOco += DAI->DAI_CAPVOL
						//Valor da mercadoria para as notas que ficaram na carga anterior
						If SF2->(DbSeek(cSeekSF2 := xFilial("SF2")+DAI->DAI_NFISCA+DAI->DAI_SERIE))
							While SF2->(!Eof() .And. SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE == cSeekSF2)
								If SD2->(DbSeek(cSeekSD2 := xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE))
									While SD2->(!Eof() .And. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE == cSeekSD2)
										nValMer += (SD2->D2_QUANT * SD2->D2_PRCVEN)
										SD2->(DbSkip())
									EndDo
								EndIf
								SF2->(dbSkip())
							EndDo
						EndIf
					EndIf
				EndIf
				DAI->(DbSkip())
			EndDo
			//--Atualiza o DFI com os novos valores apos apontar ocorrencia
			If DFI->(DbSeek(xFilial("DFI")+"2"+DAK->DAK_IDENT))
				RecLock("DFI",.F.)
				DFI->DFI_VALMER := nValMer
				DFI->(MsUnlock())
			EndIf
		EndIf
		//--Atualiza o DAK com os novos valores apos lancar ocorrencia,
		//--Este DAK e o anterior, da carga que foi retirado itens para reentrega
		DAK->DAK_PESO   := nPesOco
		DAK->DAK_CAPVOL := nVolOco
		DAK->DAK_VALOR  := nValMer
		DAK->DAK_PTOENT := OsPtoEntr(cCarga,cSeqCar)
		DAK->(MsUnlock())
	EndIf
ElseIf nAcao == 5 //Estorna o Retorno da Carga
	If DFI->(MsSeek(xFilial("DFI")+cTpUso+cIdent))
		RecLock("DFI",.F.)
		DFI->DFI_QTDPER := 0
		DFI->DFI_QTDKM  := 0
		DFI->DFI_DATENC := Ctod('')
		//--Ao estornar, se o Status e 4 (Nao Gera Contrato), nao posso voltar para Em Aberto
		DFI->DFI_STATUS := IIf(DFI->DFI_STATUS=="4","4","1")
		DFI->DFI_PESOCO := 0
		DFI->DFI_VOLOCO := 0
		DFI->(MsUnlock())
	EndIf
	//--Deletar o DG de devolucao, caso exista
	SDG->(DbSetOrder(8))
	If SDG->(DbSeek(cSeekSDG := xFilial("SDG")+cTpUso+cIdent))
		While SDG->(!Eof() .And. SDG->DG_FILIAL+SDG->DG_TIPUSO+SDG->DG_IDENT == cSeekSDG)
			If SDG->DG_ORIGEM == "DEV"
				RecLock("SDG",.F.)
				SDG->(dbDelete())
				SDG->(MsUnLock())
			EndIf
			SDG->(dbSkip())
		EndDo
	EndIf
EndIf

RestArea( aAreaDFI )
RestArea( aAreaDAI )
RestArea( aAreaDUV )
RestArea( aAreaDA3 )
RestArea( aAreaSC5 )
RestArea( aAreaSC9 )
RestArea( aAreaSD2 )
RestArea( aAreaSF2 )

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMSRATFRE³ Autor ³ Kleber Dias Gomes      ³ Data ³15/08/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de rateio do valor do frete nos itens da carga        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero da Carga                                       ³±±
±±³          ³ExpC2: Sequencia da Carga                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsRatFre(cCarga,cSeqCar,nRatFre,nValFre,nFreAut,aArrayMan,cAliasTRB,aFretReg,cMarca)

Local aArea     := GetArea()
Local aAreaDAK  := DAK->(GetArea())
Local aAreaDAI  := DAI->(GetArea())
Local aAreaSC9  := SC9->(GetArea())
Local aAreaSC5  := SC5->(GetArea())
Local aAreaSC6  := SC6->(GetArea())
Local aAreaSF2  := SF2->(GetArea())
Local aAreaSD2  := SD2->(GetArea())
Local aAreaTRB  := {}
Local cAliasDAI := "DAI"
Local cAliasSC9 := "SC9"
Local cAliasSD2 := "SD2"
Local lQuery    := .F.
Local lContinua := .T.
Local lGetSC9   := .F.
Local lFirst    := .T.
Local nFreRat   := 0
Local nValRef   := 0
Local nValRat   := 0
Local nTipoOper := OsVlEntCom()
Local nX        := 0
Local nItemCIF  := 0
Local nItemFOB  := 0
Local aItRatCIF := {}
Local aItRatFOB := {}
Local nPosMan   := 0
Local nPFreReg  := 0
Local nVFreReg  := 0

Default nRatFre  := 0
Default nValFre  := 0
Default nFreAut  := 0
Default aArrayMan:= {}
Default aFretReg := {}
Default cAliasTRB:= ""
Default cMarca   := ""

If !Empty(cAliasTRB)
	aAreaTRB := (cAliasTRB)->(GetArea())
EndIf

If !Empty(aFretReg) .And. nValFre == 0
	aFretReg := {}
EndIf

If !Empty(aArrayMan)
	If nValFre == 0
		For nX := 1 To Len(aArrayMan)
			aArrayMan[nX][23] := 0
		Next nX
	EndIf
	If nFreAut == 0
		For nX := 1 To Len(aArrayMan)
			aArrayMan[nX][24] := 0		
		Next nX
	EndIf
	If nValFre == 0 .And. nFreAut == 0
		lContinua := .F.
	EndIf

	If lContinua
		aEval(aArrayMan,{|x| If(x[22]=="C",AAdd(aItRatCIF,{x[5]+x[6]+x[7]+x[12],x[14],x[25],x[26]}),;
														AAdd(aItRatFOB,{x[5]+x[6]+x[7]+x[12],x[14],x[25],x[26]}))})
	EndIf
Else
	If nValFre == 0 .Or. nFreAut == 0
		DbSelectArea("DAI")
		DbSetOrder(1)
		MsSeek(xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR)
		While !Eof() .And.;
			DAI->DAI_FILIAL == xFilial("DAI") .And.;
			DAI->DAI_COD == DAK->DAK_COD .And.;
			DAI->DAI_SEQCAR == DAK->DAK_SEQCAR
			RecLock("DAI",.F.)
			If nValFre == 0
				DAI->DAI_VALFRE := 0
			EndIf
			If nFreAut == 0
				DAI->DAI_FREAUT := 0
			EndIf
			MsUnlock()
			DbSelectArea("DAI")
			dbSkip()
		EndDo
	EndIf

	If nValFre == 0 .And. nFreAut == 0
		lContinua := .F.
	EndIf

	If lContinua
		DAI->(dbCommit())
		DAI->(DbSetOrder(1))
		#IFDEF TOP
			cAliasDAI := GetNextAlias()
			lQuery := .T.

			BeginSql Alias cAliasDAI
				SELECT *
				FROM %Table:DAI% DAI
				WHERE DAI_FILIAL = %xFilial:DAI% AND 
				DAI.DAI_COD = %exp:DAK->DAK_COD% AND
				DAI.DAI_SEQCAR = %exp:DAK->DAK_SEQCAR% AND
				DAI.%notdel%
				ORDER BY %Order:DAI%
			EndSql

		#ELSE
			DAI->(MsSeek(xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR))
		#ENDIF
		DbSelectArea(cAliasDAI)
		While !Eof() .And.;
			(cAliasDAI)->DAI_FILIAL == xFilial("DAI") .And.;
			(cAliasDAI)->DAI_COD == DAK->DAK_COD .And.;
			(cAliasDAI)->DAI_SEQCAR == DAK->DAK_SEQCAR
			
			DbSelectArea("SC5")
			DbSetOrder(1)
			MsSeek(IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC5"))+(cAliasDAI)->DAI_PEDIDO)
			If SC5->C5_TPFRETE=="C"  //Rateio o Frete a Pagar para pedidos CIF
				nItemCIF++
				AAdd(aItRatCIF,Array(4))
				aItRatCIF[nItemCIF][1] := (cAliasDAI)->DAI_FILIAL+(cAliasDAI)->DAI_COD+(cAliasDAI)->DAI_SEQCAR+(cAliasDAI)->DAI_SEQUEN+(cAliasDAI)->DAI_PEDIDO // Chave DAI
				aItRatCIF[nItemCIF][2] := (cAliasDAI)->DAI_PESO   //Peso
				aItRatCIF[nItemCIF][3] := (cAliasDAI)->DAI_CAPVOL //Volume
				aItRatCIF[nItemCIF][4] := 0 //Quantidade
				#IFDEF TOP
					cAliasSC9 := GetNextAlias()
					lQuery := .T.

					BeginSql Alias cAliasSC9
						SELECT *
						FROM %Table:SC9% SC9
						WHERE C9_FILIAL = %exp:IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC9"))% AND 
						SC9.C9_CARGA = %exp:DAK->DAK_COD% AND
						SC9.C9_SEQCAR = %exp:DAK->DAK_SEQCAR% AND
						SC9.C9_PEDIDO = %exp:(cAliasDAI)->DAI_PEDIDO% AND
						SC9.C9_NFISCAL = %exp:Space(Len(SF2->F2_DOC))% AND
						SC9.%notdel%
					EndSql
					TcSetField(cAliasSC9,"C9_QTDLIB","N",TamSx3("C9_QTDLIB")[1],TamSx3("C9_QTDLIB")[2])
				#ELSE
					SC9->(DbSetOrder(1))
					SC9->(MsSeek(IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC9"))+SC5->C5_NUM))
				#ENDIF
				DbSelectArea(cAliasSC9)
				While !Eof() .And.;
					(cAliasSC9)->C9_FILIAL == IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC9")) .And.;
					(cAliasSC9)->C9_PEDIDO == SC5->C5_NUM

					If (cAliasSC9)->C9_CARGA == DAK->DAK_COD .And. (cAliasSC9)->C9_SEQCAR == DAK->DAK_SEQCAR
						aItRatCIF[nItemCIF][4] += (cAliasSC9)->C9_QTDLIB //Quantidade
						lGetSC9 := .T.
					EndIf
					DbSelectArea(cAliasSC9)
					dbSkip()
				EndDo
				If lQuery
					DbSelectArea(cAliasSC9)
					dbCloseArea()
					DbSelectArea("SC9")
				EndIf
				If !lGetSC9
					SF2->(DbSetOrder(5))
					SF2->(DbSeek(IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SF2"))+DAK->DAK_COD+DAK->DAK_SEQCAR))
					#IFDEF TOP
						cAliasSD2 := GetNextAlias()
						lQuery := .T.
						BeginSql Alias cAliasSD2
							SELECT *
							FROM %Table:SD2% SD2
							WHERE D2_FILIAL = %exp:IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SD2"))% AND 
							SD2.D2_DOC = %exp:SF2->F2_DOC% AND
							SD2.D2_SERIE = %exp:SF2->F2_SERIE% AND
							SD2.D2_CLIENTE = %exp:SF2->F2_CLIENTE% AND
							SD2.D2_LOJA = %exp:SF2->F2_LOJA% AND
							SD2.%notdel%
						EndSql
						
						TcSetField(cAliasSD2,"D2_QUANT","N",TamSx3("D2_QUANT")[1],TamSx3("D2_QUANT")[2])
					#ELSE
						SD2->(DbSetOrder(3))
						SD2->(DbSeek(IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SF2"))+SF2->F2_DOC+SF2->F2_SERIE))	
					#ENDIF
					DbSelectArea(cAliasSD2)
					While !Eof() .And. (cAliasSD2)->D2_FILIAL == IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SD2")) .And.;
						(cAliasSD2)->D2_DOC == SF2->F2_DOC .And.;
						(cAliasSD2)->D2_SERIE == SF2->F2_SERIE

						aItRatCIF[nItemCIF][4] += (cAliasSD2)->D2_QUANT //--Quantidade
						DbSelectArea(cAliasSD2)
						dbSkip()
					EndDo
					If lQuery
						DbSelectArea(cAliasSD2)
						dbCloseArea()
						DbSelectArea("SD2")
					EndIf
				EndIf
			Else
				nItemFOB++
				AAdd(aItRatFOB,Array(4))
				aItRatFOB[nItemFOB][1] := (cAliasDAI)->DAI_FILIAL+(cAliasDAI)->DAI_COD+(cAliasDAI)->DAI_SEQCAR+(cAliasDAI)->DAI_SEQUEN+(cAliasDAI)->DAI_PEDIDO // Chave DAI
				aItRatFOB[nItemFOB][2] := (cAliasDAI)->DAI_PESO   //Peso
				aItRatFOB[nItemFOB][3] := (cAliasDAI)->DAI_CAPVOL //Volume
				aItRatFOB[nItemFOB][4] := 0 //Quantidade
				#IFDEF TOP
					cAliasSC9 := GetNextAlias()
					lQuery := .T.

					BeginSql Alias cAliasSC9
						SELECT *
						FROM %Table:SC9% SC9
						WHERE C9_FILIAL = %exp:IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC9"))% AND 
						SC9.C9_CARGA = %exp:DAK->DAK_COD% AND
						SC9.C9_SEQCAR = %exp:DAK->DAK_SEQCAR% AND
						SC9.C9_PEDIDO = %exp:(cAliasDAI)->DAI_PEDIDO% AND
						SC9.C9_NFISCAL = %exp:Space(Len(SF2->F2_DOC))% AND
						SC9.%notdel%
					EndSql
					TcSetField(cAliasSC9,"C9_QTDLIB","N",TamSx3("C9_QTDLIB")[1],TamSx3("C9_QTDLIB")[2])
				#ELSE
					SC9->(DbSetOrder(1))
					SC9->(MsSeek(IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC9"))+SC5->C5_NUM))
				#ENDIF
				DbSelectArea(cAliasSC9)
				While !Eof() .And.;
					(cAliasSC9)->C9_FILIAL == IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC9")) .And.;
					(cAliasSC9)->C9_PEDIDO == SC5->C5_NUM

					If (cAliasSC9)->C9_CARGA == DAK->DAK_COD .And. (cAliasSC9)->C9_SEQCAR == DAK->DAK_SEQCAR						
						aItRatFOB[nItemFOB][4] += (cAliasSC9)->C9_QTDLIB //Quantidade
					EndIf
					DbSelectArea(cAliasSC9)
					dbSkip()
				EndDo
				If lQuery
					DbSelectArea(cAliasSC9)
					dbCloseArea()
					DbSelectArea("SC9")
				EndIf
				SF2->(DbSetOrder(5))
				SF2->(DbSeek(IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SF2"))+DAK->DAK_COD+DAK->DAK_SEQCAR))
				#IFDEF TOP
					cAliasSD2 := GetNextAlias()
					lQuery := .T.
					BeginSql Alias cAliasSD2
						SELECT *
						FROM %Table:SD2% SD2
						WHERE D2_FILIAL = %exp:IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SD2"))% AND 
						SD2.D2_DOC = %exp:SF2->F2_DOC% AND
						SD2.D2_SERIE = %exp:SF2->F2_SERIE% AND
						SD2.D2_CLIENTE = %exp:SF2->F2_CLIENTE% AND
						SD2.D2_LOJA = %exp:SF2->F2_LOJA% AND
						SD2.%notdel%
					EndSql
					
					TcSetField(cAliasSD2,"D2_QUANT","N",TamSx3("D2_QUANT")[1],TamSx3("D2_QUANT")[2])
				#ELSE
					SD2->(DbSetOrder(3))
					SD2->(DbSeek(IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SF2"))+SF2->F2_DOC+SF2->F2_SERIE))	
				#ENDIF
				DbSelectArea(cAliasSD2)
				While !Eof() .And. (cAliasSD2)->D2_FILIAL == IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SD2")) .And.;
					(cAliasSD2)->D2_DOC == SF2->F2_DOC .And.;
					(cAliasSD2)->D2_SERIE == SF2->F2_SERIE
					aItRatFOB[nItemFOB][4] += (cAliasSD2)->D2_QUANT //--Quantidade
					DbSelectArea(cAliasSD2)
					dbSkip()
				EndDo
				If lQuery
					DbSelectArea(cAliasSD2)
					dbCloseArea()
					DbSelectArea("SD2")
				EndIf
			EndIf
			DbSelectArea(cAliasDAI)
			dbSkip()
		EndDo
		If lQuery
			DbSelectArea(cAliasDAI)
			dbCloseArea()
			DbSelectArea("DAI")
		EndIf
	EndIf
EndIf

If !Empty(aArrayMan)
	If !Empty(aItRatCIF)
		If nRatFre == 1     // Peso
			AEval( aItRatCIF, {|x| nValRef += x[ 2 ] })	
		ElseIf nRatFre == 2 // Quantidade
			AEval( aItRatCIF, {|x| nValRef += x[ 4 ] })	
		ElseIf nRatFre == 3 // Volume
			AEval( aItRatCIF, {|x| nValRef += x[ 3 ] })	
		ElseIf nRatFre == 4 // Item
			nValRef := Len(aItRatCIF)
		EndIf

		If !Empty(aFretReg)
			AEval( aFretReg, {|x| nVFreReg += x[ 3 ] })	
			If nValFre > nVFreReg
				nValFre -= nVFreReg
			Else
				nValFre := 0
			EndIf
		EndIf
		nValRat   := (nValFre/nValRef)
		
		If nValRat > 0
			For nX := 1 To Len(aItRatCIF)
				nPosMan := Ascan(aArrayMan,{|x| x[5]+x[6]+x[7]+x[12] == aItRatCIF[nX][1] })	
				If nRatFre == 1      // Peso
					nFreRat := NoRound(nValRat*aItRatCIF[nX][2],TamSx3("DAI_VALFRE")[2])
					aArrayMan[nPosMan][23] := nFreRat
				ElseIf nRatFre == 2  // Quantidade
					nFreRat := NoRound(nValRat*aItRatCIF[nX][4],TamSx3("DAI_VALFRE")[2])
					aArrayMan[nPosMan][23] := nFreRat
				ElseIf nRatFre == 3  // Volume
					nFreRat := NoRound(nValRat*aItRatCIF[nX][3],TamSx3("DAI_VALFRE")[2])
					aArrayMan[nPosMan][23] := nFreRat
				ElseIf nRatFre == 4  // Item
					nFreRat := nValRat
					aArrayMan[nPosMan][23] := nFreRat
				EndIf
				nValFre -= nFreRat
				If nX == Len(aItRatCIF) .And. nValFre <> 0
					aArrayMan[nPosMan][23] += nValFre
				EndIf
			Next nX
		EndIf
	EndIf

	If !Empty(aFretReg)
		For nX := 1 To Len(aItRatCIF)
			nPosMan := Ascan(aArrayMan,{|x| x[5]+x[6]+x[7]+x[12] == aItRatCIF[nX][1] })	
			nPFreReg:= AScan(aFretReg,{|x| x[1]==aArrayMan[nPosMan][21]})
			If nPFreReg > 0
				If nRatFre == 1      // Peso
					nFreRat := NoRound(aFretReg[nPFreReg][2]*aItRatCIF[nX][2],TamSx3("DAI_VALFRE")[2])
					aArrayMan[nPosMan][23]  := If(nValRat>0,aArrayMan[nPosMan][23]+nFreRat,nFreRat)
				ElseIf nRatFre == 2  // Quantidade
					nFreRat := NoRound(aFretReg[nPFreReg][2]*aItRatCIF[nX][4],TamSx3("DAI_VALFRE")[2])
					aArrayMan[nPosMan][23]  := If(nValRat>0,aArrayMan[nPosMan][23]+nFreRat,nFreRat)
				ElseIf nRatFre == 3  // Volume
					nFreRat := NoRound(aFretReg[nPFreReg][2]*aItRatCIF[nX][3],TamSx3("DAI_VALFRE")[2])
					aArrayMan[nPosMan][23]  := If(nValRat>0,aArrayMan[nPosMan][23]+nFreRat,nFreRat)
				ElseIf nRatFre == 4  // Item
					nFreRat := aFretReg[nPFreReg][2]
					aArrayMan[nPosMan][23]  := If(nValRat>0,aArrayMan[nPosMan][23]+nFreRat,nFreRat)
				EndIf
				aFretReg[nPFreReg][3] -= nFreRat
				If nX == Len(aItRatCIF) .And. aFretReg[nPFreReg][3] <> 0
					aArrayMan[nPosMan][23] += aFretReg[nPFreReg][3]
				EndIf
			EndIf
		Next nX
	EndIf
	
	If !Empty(aItRatFOB)
		nValRef := 0
		nValRat := 0
		nFreRat := 0
		If nRatFre == 1     // Peso
			AEval( aItRatFOB, {|x| nValRef += x[ 2 ] })	
		ElseIf nRatFre == 2 // Quantidade
			AEval( aItRatFOB, {|x| nValRef += x[ 4 ] })	
		ElseIf nRatFre == 3 // Volume
			AEval( aItRatFOB, {|x| nValRef += x[ 3 ] })	
		ElseIf nRatFre == 4 // Item
			nValRef := Len(aItRatFOB)
		EndIf
		nValRat   := (nFreAut/nValRef)
	
		For nX := 1 To Len(aItRatFOB)
			nPosMan := Ascan(aArrayMan,{|x| x[5]+x[6]+x[7]+x[12] == aItRatFOB[nX][1] })	
			If nRatFre == 1      // Peso
				nFreRat := NoRound(nValRat*aItRatFOB[nX][2],TamSx3("DAI_FREAUT")[2])
				aArrayMan[nPosMan][24] := nFreRat
			ElseIf nRatFre == 2  // Quantidade
				nFreRat := NoRound(nValRat*aItRatFOB[nX][4],TamSx3("DAI_FREAUT")[2])
				aArrayMan[nPosMan][24] := nFreRat
			ElseIf nRatFre == 3  // Volume
				nFreRat := NoRound(nValRat*aItRatFOB[nX][3],TamSx3("DAI_FREAUT")[2])
				aArrayMan[nPosMan][24] := nFreRat
			ElseIf nRatFre == 4  // Item
				nFreRat := nValRat
				aArrayMan[nPosMan][24] := nFreRat
			EndIf
			nFreAut -= nFreRat
			If nX == Len(aItRatFOB) .And. nFreAut <> 0
				aArrayMan[nPosMan][24] += nFreAut
			EndIf
		Next nX
	EndIf

	For nX := 1 To Len(aArrayMan)
		lFirst := .T.
		DbSelectArea(cAliasTRB)
		DbSetOrder(3)
		If MsSeek(aArrayMan[nX][2]+aArrayMan[nX][1]+aArrayMan[nX][12]+aArrayMan[nX][5])
			While !Eof() .And. (cAliasTRB)->PED_ROTA+(cAliasTRB)->PED_SEQROT+(cAliasTRB)->PED_FILORI+(cAliasTRB)->PED_PEDIDO ==;
				aArrayMan[nX][2]+aArrayMan[nX][1]+aArrayMan[nX][12]+aArrayMan[nX][5]
				If (cAliasTRB)->PED_CARGA == cCarga
					(cAliasTRB)->PED_VALFRE := 0
					(cAliasTRB)->PED_FREAUT := 0
					If TRBPED->PED_MARCA == cMarca .And. lFirst
						RecLock(cAliasTRB,.F.)
						(cAliasTRB)->PED_VALFRE := aArrayMan[nX][23]
						(cAliasTRB)->PED_FREAUT := aArrayMan[nX][24]
						MsUnlock()
						lFirst := .F.
					EndIf
				EndIf
				dbSkip()
			EndDo
		EndIf
	Next nX
Else
	DbSelectArea("DAI")
	DbSetOrder(1)
	If !Empty(aItRatCIF)
		If nRatFre == 1     // Peso
			AEval( aItRatCIF, {|x| nValRef += x[ 2 ] })
		ElseIf nRatFre == 2 // Quantidade
			AEval( aItRatCIF, {|x| nValRef += x[ 4 ] })
		ElseIf nRatFre == 3 // Volume
			AEval( aItRatCIF, {|x| nValRef += x[ 3 ] })
		ElseIf nRatFre == 4 // Item
			nValRef := Len(aItRatCIF)
		EndIf

		If !Empty(aFretReg)
			AEval( aFretReg, {|x| nVFreReg += x[ 3 ] })
			If nValFre > nVFreReg
				nValFre -= nVFreReg
			Else
				nValFre := 0
			EndIf
		EndIf

		nValRat   := (nValFre/nValRef)
		If nValRat > 0
			For nX := 1 To Len(aItRatCIF)
				If MsSeek(aItRatCIF[nX][1])
					RecLock("DAI",.F.)
					If nRatFre == 1      // Peso
						nFreRat := NoRound(nValRat*aItRatCIF[nX][2],TamSx3("DAI_VALFRE")[2])
						DAI_VALFRE := nFreRat
					ElseIf nRatFre == 2  // Quantidade
						nFreRat := NoRound(nValRat*aItRatCIF[nX][4],TamSx3("DAI_VALFRE")[2])
						DAI_VALFRE := nFreRat
					ElseIf nRatFre == 3  // Volume
						nFreRat := NoRound(nValRat*aItRatCIF[nX][3],TamSx3("DAI_VALFRE")[2])
						DAI_VALFRE := nFreRat
					ElseIf nRatFre == 4  // Item
						nFreRat := nValRat
						DAI_VALFRE := nFreRat
					EndIf
					nValFre -= nFreRat
					If nX == Len(aItRatCIF) .And. nValFre <> 0
						DAI_VALFRE += nValFre
					EndIf
					MsUnlock()
				EndIf
			Next nX
		EndIf

		If !Empty(aFretReg)
			For nX := 1 To Len(aItRatCIF)
				If MsSeek(aItRatCIF[nX][1])
					SA1->(DbSetOrder(1))
					SA1->(MsSeek(IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SA1"))+DAI->DAI_CLIENT+DAI->DAI_LOJA))
					nPFreReg := AScan(aFretReg,{|x| x[1]==SA1->A1_CDRDES})
					If nPFreReg > 0
						RecLock("DAI",.F.)
						If nRatFre == 1      // Peso
							nFreRat := NoRound(aFretReg[nPFreReg][2]*aItRatCIF[nX][2],TamSx3("DAI_VALFRE")[2])
							DAI_VALFRE  := If(nValRat>0,DAI_VALFRE+nFreRat,nFreRat)
						ElseIf nRatFre == 2  // Quantidade
							nFreRat := NoRound(aFretReg[nPFreReg][2]*aItRatCIF[nX][4],TamSx3("DAI_VALFRE")[2])
							DAI_VALFRE := If(nValRat>0,DAI_VALFRE+nFreRat,nFreRat)
						ElseIf nRatFre == 3  // Volume
							nFreRat := NoRound(aFretReg[nPFreReg][2]*aItRatCIF[nX][3],TamSx3("DAI_VALFRE")[2])
							DAI_VALFRE := If(nValRat>0,DAI_VALFRE+nFreRat,nFreRat)
						ElseIf nRatFre == 4  // Item
							nFreRat := aFretReg[nPFreReg][2]
							DAI_VALFRE := If(nValRat>0,DAI_VALFRE+nFreRat,nFreRat)
						EndIf
						aFretReg[nPFreReg][3] -= nFreRat
						If nX == Len(aItRatCIF) .And. aFretReg[nPFreReg][3] <> 0
							DAI_VALFRE += aFretReg[nPFreReg][3]
						EndIf
						MsUnlock()
					EndIf
				EndIf
			Next nX
		EndIf
	EndIf
	
	If !Empty(aItRatFOB)
		nValRef := 0
		nValRat := 0
		nFreRat := 0
		If nRatFre == 1     // Peso
			AEval( aItRatFOB, {|x| nValRef += x[ 2 ] })
		ElseIf nRatFre == 2 // Quantidade
			AEval( aItRatFOB, {|x| nValRef += x[ 4 ] })
		ElseIf nRatFre == 3 // Volume
			AEval( aItRatFOB, {|x| nValRef += x[ 3 ] })
		ElseIf nRatFre == 4 // Item
			nValRef := Len(aItRatFOB)
		EndIf
		nValRat   := (nFreAut/nValRef)

		For nX := 1 To Len(aItRatFOB)
			If MsSeek(aItRatFOB[nX][1])
				RecLock("DAI",.F.)
				If nRatFre == 1      // Peso
					nFreRat := NoRound(nValRat*aItRatFOB[nX][2],TamSx3("DAI_FREAUT")[2])
					DAI_FREAUT := nFreRat
				ElseIf nRatFre == 2  // Quantidade
					nFreRat := NoRound(nValRat*aItRatFOB[nX][4],TamSx3("DAI_FREAUT")[2])
					DAI_FREAUT := nFreRat
				ElseIf nRatFre == 3  // Volume
					nFreRat := NoRound(nValRat*aItRatFOB[nX][3],TamSx3("DAI_FREAUT")[2])
					DAI_FREAUT := nFreRat
				ElseIf nRatFre == 4  // Item
					nFreRat := nValRat
					DAI_FREAUT := nFreRat
				EndIf
				nFreAut -= nFreRat
				If nX == Len(aItRatFOB) .And. nFreAut <> 0
					DAI_FREAUT += nFreAut
				EndIf
				MsUnlock()
			EndIf
		Next nX
	EndIf
	OmsFretPV(cCarga,cSeqCar)
EndIf

If !Empty(aAreaTRB)
	RestArea( aAreaTRB )
EndIf
RestArea( aAreaSD2 )
RestArea( aAreaSF2 )
RestArea( aAreaSC6 )
RestArea( aAreaSC5 )
RestArea( aAreaSC9 )
RestArea( aAreaDAI )
RestArea( aAreaDAK )
RestArea( aArea    )

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsFretPV³ Autor ³ Henry Fila             ³ Data ³31/07/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de gravacao do valor do frete no pedido de venda.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero da Carga                                       ³±±
±±³          ³ExpC2: Sequencia da Carga                                    ³±±
±±³          ³ExpN3: 1-Inclusao;2-Exclusao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo gravar no pedido de venda da   ³±±
±±³          ³carga o valor do frete.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ APDL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsFretPV(cCarga,cSeqCar,nEvento)
Local aArea     := GetArea()
Local aAreaDAI  := DAI->(GetArea())
Local aAreaSC5  := SC5->(GetArea())
Local nTipoOper := OsVlEntCom()
Local cFilPv    := ""
Local nFreteAut := 0
Local lOmFrtPv  := ExistBlock("OMSFRETPV")

Default nEvento := 1
Default cSeqCar := ""

DbSelectArea("DAI")
DbSetOrder(1)
If DAI->(DbSeek(cSeekDAI := xFilial("DAI")+cCarga+cSeqCar))
	While DAI->(!Eof() .And. DAI->DAI_FILIAL+DAI->DAI_COD+DAI->DAI_SEQCAR == cSeekDAI)
		cFilPv := IIf(nTipoOper<>1,DAI->DAI_FILPV,xFilial("SC5"))
		DbSelectArea("SC5")
		DbSetOrder(1)
		If MsSeek(OsFilial("SC5",cFilPV)+DAI->DAI_PEDIDO)
			RecLock("SC5",.F.)
			If nEvento == 1
				If GetNewPar("MV_FRETEPV",.T.)
					SC5->C5_FRETE += DAI->DAI_VALFRE
				EndIf
				If SC5->C5_TPFRETE == "C"
					If lOmFrtPv
						nFreteAut :=ExecBlock('OMSFRETPV',.F.,.F.,{cCarga,cSeqCar,DAI->DAI_VALFRE,DAI->DAI_FREAUT,1})
						If ValType(nFreteAut) == "N"
							SC5->C5_FRETAUT += nFreteAut
						EndIf
					Else
						SC5->C5_FRETAUT += DAI->DAI_FREAUT
					EndIf
					nFreteAut := 0
				Else
					SC5->C5_FRETAUT += DAI->DAI_FREAUT
				EndIf
			ElseIf nEvento == 2
				If GetNewPar("MV_FRETEPV",.T.)
					SC5->C5_FRETE -= DAI->DAI_VALFRE
				EndIf
				If SC5->C5_TPFRETE == "C"
					If lOmFrtPv
						nFreteAut :=ExecBlock('OMSFRETPV',.F.,.F.,{cCarga,cSeqCar,DAI->DAI_VALFRE,DAI->DAI_FREAUT,1})
						If ValType(nFreteAut) == "N"
							SC5->C5_FRETAUT -= nFreteAut
						EndIf
					Else
						SC5->C5_FRETAUT -= DAI->DAI_FREAUT
					EndIf
					nFreteAut := 0
				Else
					SC5->C5_FRETAUT -= DAI->DAI_FREAUT
				EndIf
			ElseIf nEvento == 3
				If GetNewPar("MV_FRETEPV",.T.)
					SC5->C5_FRETE := DAI->DAI_VALFRE
				EndIf
				If SC5->C5_TPFRETE == "C"
					If lOmFrtPv
						nFreteAut :=ExecBlock('OMSFRETPV',.F.,.F.,{cCarga,cSeqCar,DAI->DAI_VALFRE,DAI->DAI_FREAUT,1})
						If ValType(nFreteAut) == "N"
							SC5->C5_FRETAUT := nFreteAut
						EndIf
					Else
						SC5->C5_FRETAUT := DAI->DAI_FREAUT
					EndIf
					nFreteAut := 0
				Else
					SC5->C5_FRETAUT := DAI->DAI_FREAUT
				EndIf
			EndIf
			MsUnlock()
		EndIf
		DbSelectArea("DAI")
		DAI->(dbSkip())
	EndDo
EndIf

RestArea( aAreaSC5 )
RestArea( aAreaDAI )
RestArea( aArea    )

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsDcSaida³ Autor ³ Richard Anderson      ³ Data ³ 01/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exibe browse dos documentos de saida vinculados a carga     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OmsDcSaida()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSA360                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsDcEntra()

Local   cCadastro  := STR0041 // "Documentos de Entrada"
Local   aRotOld    := Iif(Type('aRotina') == 'A',AClone(aRotina),{})
Local   aCampos    := {} 
Local   aIndexSF1  := {}
Local   cFiltraSF1 := ''
Local   bFiltraBrw := {}
Local   nRecnoSF2  := 0
Local   cFilSF1    := ''
Local   cFilDCT    := ''
Local   cCodFor    := ''
Local   cLojFor    := ''
Private nOpcSel    := 0  

aRotina := {}
AAdd( aRotina, { STR0043 ,"OMSConfSel",0,2,,,.T.} ) // "&Confirmar"

If Type('aCols') == 'A' .And. GdFieldPos('DFR_FILDCT') > 0
	cFilDCT := GdFieldGet('DFR_FILDCT')
	If Empty(cFilDCT)
		cFilSF1 := xFilial('SF1')
	Else
		cFilSF1 := cFilDCT
	EndIf
Else
	cFilSF1 := xFilial('SF1')
EndIf

If Type('M->DFQ_CODFOR') == 'C'
	cCodFor := M->DFQ_CODFOR
EndIf

If Type('M->DFQ_LOJFOR') == 'C'
	cLojFor := M->DFQ_LOJFOR
EndIf

SF1->(DbSetOrder(1))
cFiltraSF1 := "F1_FILIAL == '"+cFilSF1+"' .And."
cFiltraSF1 += "AllTrim(F1_ESPECIE) $ 'CTR;NFST'"
If !Empty(cCodFor)
	cFilTraSF1 += ".And. F1_FORNECE == '"+cCodFor+"'"
EndIf
If !Empty(cLojFor)
	cFilTraSF1 += ".And. F1_LOJA == '"+cLojFor+"'"
EndIf
bFiltraBrw := {|| FilBrowse("SF1",@aIndexSF1,@cFiltraSF1) }
Eval(bFiltraBrw)

MaWndBrowse(0,0,300,600,cCadastro,"SF1",aCampos,aRotina,,,,.T.)

nRecnoSF1 := SF1->(Recno())
aRotina   := AClone(aRotOld)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza o uso da funcao FilBrowse e retorna os indices padroes.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SF1",aIndexSF1)

SF1->(dbGoTo(nRecnoSF1))

Return( nOpcSel == 1 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsDcSaida³ Autor ³ Richard Anderson      ³ Data ³ 01/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exibe browse dos documentos de saida vinculados a carga     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OmsDcSaida()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSA360                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsDcSaida()

Local   cCadastro  := STR0042 // "Documentos de Saída"
Local   aRotOld    := Iif(Type('aRotina') == 'A',AClone(aRotina),{})
Local   aCampos    := {}
Local   aIndexSF2  := {}
Local   cFiltraSF2 := ''
Local   bFiltraBrw := {}
Local   nRecnoSF2  := 0
Local   cFilSF2    := ''
Local   cFilDCS    := ''
Private nOpcSel    := 0

aRotina := {}
AAdd( aRotina, { STR0043 ,"OMSConfSel",0,2,,,.T.} ) // "&Confirmar"

If Type('aCols') == 'A' .And. GdFieldPos('DFP_FILDCS') > 0
	cFilDCS := GdFieldGet('DFP_FILDCS')
	If Empty(cFilDCS)
		cFilSF2 := xFilial('SF2')
	Else
		cFilSF2 := cFilDCS
	EndIf
Else
	cFilSF2 := xFilial('SF2')
EndIf

SF2->(DbSetOrder(1))
cFiltraSF2 := "F2_FILIAL == '"+cFilSF2+"' .And. "
cFiltraSF2 += "F2_CARGA  <> ' '"
bFiltraBrw := {|| FilBrowse("SF2",@aIndexSF2,@cFiltraSF2) }
Eval(bFiltraBrw)

MaWndBrowse(0,0,300,600,cCadastro,"SF2",aCampos,aRotina,,,,.T.)

nRecnoSF2 := SF2->(Recno())
aRotina   := AClone(aRotOld)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza o uso da funcao FilBrowse e retorna os indices padroes.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SF2",aIndexSF2)

SF2->(dbGoTo(nRecnoSF2))

Return( nOpcSel == 1 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OmsConfSel³ Autor ³ Richard Anderson      ³ Data ³01.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Confirma selecao em browse especifico.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMSConfSel()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSXFUN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMSConfSel()

nOpcSel := 1

If Type("oWind") == "O"
	oWind:End()
Else
	oWnd:End()
EndIf

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMSFreCar ³ Autor ³ Rodolfo K. Rosseto    ³ Data ³09.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preparacao para a chamada do calculo do frete a pagar      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Codigo do Veiculo                                   ³±±
±±³          ³ExpC02: Codigo do Veiculo Anterior, quando troca o veiculo  ³±±
±±³          ³ExpC03: Tabela de Frete a Pagar                             ³±±
±±³          ³ExpC04: Tabela de Frete a Pagar, quando troca a Tabela      ³±±
±±³          ³ExpA05: Array com os Pedidos antes da Gravacao, em memoria  ³±±
±±³          ³ExpA06: Array Frete                                         ³±±
±±³          ³ExpA07: aHeader, para montagem na tela se associacao        ³±±
±±³          ³ExpA08: aCols, para montagem na tela se associacao  		  ³±±
±±³          ³ExpN09: Valor do Frete Total                                ³±±
±±³          ³ExpN10: Valor do Frete Autonomo                             ³±±
±±³          ³ExpN11: Evento = 1=Botao Associar;2=Menu Associar Veiculo   ³±±
±±³          ³ExpC12: Tipo da Tabela de Frete                             ³±±
±±³          ³ExpA13: Array com o Frete por Regiao, usado no Rateio		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMSFreCar()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSA200                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Retorno   |Array com o Frete Calculado, para preencher o aCols         |±±
±±|			 |de Comp.Frete na Montagem da Carga, ou Associacao do Veiculo|±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OmsFreCar(cVeiculo,cVeiAnt,cTabFre,cTabAnt,aArrayMan,aArrayFrt,aHeader,aCols,nFrete,nFreteAut,nEvento,cTipTab,aFretReg,lRefresh)
Local aArea      := GetArea()
Local aAreaDA3   := DA3->(GetArea())
Local aDestinos  := {}
Local aFornec    := {}
Local aFretAux   := {}
Local aNoFields  := {}
Local aItensCalc := {}
Local aMsgErr    := {}
Local aPeso      := {0,0}
Local aQtd       := {0,0}
Local aValor     := {0,0}
Local aFaixaTab  := {}
Local aRet       := {}
Local cCdrOri    := PadR(GetMV('MV_CDRORI',,''),TamSx3("A1_CDRDES")[1])
Local cCdrDes    := ""
Local cCodPro    := ""
Local cCodCli    := ""
Local cLojCli    := ""
Local cFilPv     := ""
Local cAliasDAI  := "DAI"
Local cAliasSC9  := "SC9"
Local cAliasSD2  := "SD2"
Local lPrdCal    := .F.
Local lContinua  := .T.
Local lQuery     := .F.
Local nCntFor    := 0
Local nCnt       := 0
Local nSeek      := 0
Local nPos       := 0
Local nTotQtdCx  := 0
Local nPCodPas   := aScan(aHeader,{|x| AllTrim(x[2])=="DAT_CODPAS"})
Local nPDescri   := aScan(aHeader,{|x| AllTrim(x[2])=="DAT_DESCRI"})
Local nPValPas   := aScan(aHeader,{|x| AllTrim(x[2])=="DAT_VALPAS"})
Local nItem      := 0
Local nTipoOper  := OsVlEntCom()
Local nY         := 0
Local nE         := 0
Local lDescFob   := GetNewPar("MV_OSDESCF",.F.)
Local cExpDescFob:= GetNewPar("MV_OSEXPDF","DA3->DA3_FROVEI=='3'")
Local aCalcAgr   := {}
Local aTmCalFr   := {}
Local lOmsCalFre := ExistBlock('OMSCALFRE')
Local lMsgErr    := .T.
Local aItensPed  := {}
Local lGrvFrtAut := ExistBlock('OMSFRTAUT')
Local nFrtAut    := 0

Default aArrayMan := {}
Default aFretReg  := {}
Default cTipTab   := "01"
Default lRefresh  := .T.

If (cVeiAnt == cVeiculo) .And. (cTabAnt == cTabFre) .And. (!Empty(cTabAnt) .Or. Empty(cTabFre))
	lContinua := .F.
EndIf

If	lContinua
	DbSelectArea("DA3")
	DbSetOrder(1) //DA3_FILIAL+DA3_COD
	MsSeek(xFilial("DA3")+cVeiculo)
	
	If	nEvento == 1
		aFornec := TMSContrFor(DA3->DA3_CODFOR,DA3->DA3_LOJFOR,,"3","1",.F.,DA3->DA3_TIPVEI)
		If Empty(aFornec)
			aFornec := TMSContrFor(DA3->DA3_CODFOR,DA3->DA3_LOJFOR,,"3","1",.F.) //Passa com o tipo de veiculo em branco
		EndIf
		If	Len(aFornec) > 0
			cTabFre := aFornec[1,2]
			cTipTab := aFornec[1,3]
			cTabAnt := cTabFre
		EndIf
	EndIf

	//--Estrutura do array aItensCalc
	// aItensCalc[01] - Tabela de Frete a Pagar
	// aItensCalc[02] - Tipo da Tabela
	// aItensCalc[03] - Regiao de Origem
	// aItensCalc[04] - Regiao de Destino
	// aItensCalc[05] - Peso da Mercadoria
	// aItensCalc[06] - Valor da Mercadoria
	// aItensCalc[07] - Quantidade de Volumes (Caixas)
	// aItensCalc[08] - Quantidade de Entregas
	// aItensCalc[09] - Codigo do municipio
	// aItensCalc[10] - C=CIF ou F=FOB
	// aItensCalc[11] - Numero do Pedido
	
	If !Empty(cTabFre)
		aFretReg  := {}
		aCols     := {}
		nFrete    := 0
		nFreteAut := 0
		If	Len(aArrayMan) > 0
			For nCntFor := 1 To Len(aArrayMan)

				cFilPv := IIf(nTipoOper<>1,aArrayMan[nCntFor][12],xFilial("SC5"))

				DbSelectArea("SC5")
				DbSetOrder(1) //C5_FILIAL+C5_NUM
				MsSeek(OsFilial("SC5",cFilPV)+aArrayMan[nCntFor][05])
				If	SC5->C5_TIPO$"DB"
					DbSelectArea("SA2")
					DbSetOrder(1)
					MsSeek(OsFilial("SA2",cFilPV)+aArrayMan[nCntFor][06]+aArrayMan[nCntFor][07])
				Else
					DbSelectArea("SA1")
					DbSetOrder(1) //A1_FILIAL+A1_COD+A1_LOJA
					MsSeek(OsFilial("SA1",cFilPV)+aArrayMan[nCntFor][06]+aArrayMan[nCntFor][07])
				EndIf
				
				AAdd(aItensCalc,Array(11))
				nItem++
				aItensCalc[nItem][01] := cTabFre //--Tabela
				aItensCalc[nItem][02] := cTipTab //--Tipo
				aItensCalc[nItem][03] := cCdrOri //--Origem
				aItensCalc[nItem][04] := aArrayMan[nCntFor][21] //--Destino
				aItensCalc[nItem][05] := 0
				aItensCalc[nItem][06] := 0
				aItensCalc[nItem][07] := 0
				aItensCalc[nItem][08] := 0
				aItensCalc[nItem][09] := IIF(SC5->C5_TIPO$"DB",SA2->A2_COD_MUN,SA1->A1_COD_MUN)
				aItensCalc[nItem][10] := aArrayMan[nCntFor][22] //--Cif ou Fob
				aItensCalc[nItem][11] := aArrayMan[nCntFor][05] //--Numero do Pedido
				If	aArrayMan[nCntFor][22] == "C" .Or. (aArrayMan[nCntFor][22] == "F" .And. lDescFob .And. &(cExpDescFob))	//--So calculo o Frete a Pagar para pedidos CIF, exceto para agregados
					aItensCalc[nItem][05] := aArrayMan[nCntFor][14]	//--Peso
					aItensCalc[nItem][06] := aArrayMan[nCntFor][25] 	//--Valor da Mercadoria
					aItensCalc[nItem][07] := aArrayMan[nCntFor][26] 	//--Quantidade de Volumes (Caixas)
				EndIf
				nTotQtdCx += aArrayMan[nCntFor][26]

				//A quantidade de entregas e definida pelo numero de clientes dos pedidos
				If	aArrayMan[nCntFor][22] == "C" 	//--So calculo o Frete a Pagar para pedidos CIF, exceto para agregados
					If	cCodCli+cLojCli != aArrayMan[nCntFor][06]+aArrayMan[nCntFor][07]
						aItensCalc[nItem][08] := 1 //--Qtd. Entregas
					EndIf
				EndIf
				cCodCli := aArrayMan[nCntFor][06] //--Cliente
				cLojCli := aArrayMan[nCntFor][07] //--Loja
				If	aArrayMan[nCntFor][22] == "C" //--So calculo o Frete a Pagar para pedidos CIF
					aPeso [01] += aArrayMan[nCntFor][14] //--Peso
					aValor[01] += aArrayMan[nCntFor][25] //--Valor da Mercadoria
					aQtd  [01] += aArrayMan[nCntFor][26] //--Quantidade de Volumes (Caixas)
				Else
					aPeso [02] += aArrayMan[nCntFor][14] //--Peso
					aValor[02] += aArrayMan[nCntFor][25] //--Valor da Mercadoria
					aQtd  [02] += aArrayMan[nCntFor][26] //--Quantidade de Volumes (Caixas)
				EndIf
			Next nCntFor
		Else
			//--Aqui pego os dados gravados do DAK, DAI entre outras tabelas para efetuar o calculo			
			DAI->(DbSetOrder(1))
			#IFDEF TOP
				cAliasDAI := GetNextAlias()
				lQuery := .T.

				BeginSql Alias cAliasDAI
					SELECT *
					FROM %Table:DAI% DAI
					WHERE DAI_FILIAL = %xFilial:DAI% AND 
					DAI.DAI_COD      = %exp:DAK->DAK_COD% AND
					DAI.DAI_SEQCAR   = %exp:DAK->DAK_SEQCAR% AND
					DAI.%notdel%
					ORDER BY %Order:DAI%
				EndSql

			#ELSE
				DAI->(MsSeek(xFilial("DAI")+DAK->DAK_COD+DAK->DAK_SEQCAR))
			#ENDIF
			DbSelectArea(cAliasDAI)
			While !Eof() .And.;
				(cAliasDAI)->DAI_FILIAL == xFilial("DAI") .And.;
				(cAliasDAI)->DAI_COD    == DAK->DAK_COD   .And.;
				(cAliasDAI)->DAI_SEQCAR == DAK->DAK_SEQCAR

				cFilPv := IIf(nTipoOper<>1,(cAliasDAI)->DAI_FILPV,xFilial("SC5"))

				DbSelectArea("SC5")
				DbSetOrder(1)
				If	MsSeek(OsFilial("SC5",cFilPV)+(cAliasDAI)->DAI_PEDIDO)
					If	SC5->C5_TIPO$"DB"
						DbSelectArea("SA2")
						DbSetOrder(1)
						MsSeek(OsFilial("SA2",cFilPV)+(cAliasDAI)->DAI_CLIENT+(cAliasDAI)->DAI_LOJA)
					Else
						DbSelectArea("SA1")
						DbSetOrder(1)
						MsSeek(OsFilial("SA1",cFilPV)+(cAliasDAI)->DAI_CLIENT+(cAliasDAI)->DAI_LOJA)
					EndIf
				EndIf
				nItem++
				AAdd(aItensCalc,Array(11))
				aItensCalc[nItem][01] := cTabFre							//--Tabela
				aItensCalc[nItem][02] := cTipTab							//--Tipo
				aItensCalc[nItem][03] := cCdrOri							//--Origem
				aItensCalc[nItem][04] := IIF(SC5->C5_TIPO$"DB","",SA1->A1_CDRDES)				//--Regiao Destino
				aItensCalc[nItem][05] := 0
				If	SC5->C5_TPFRETE=="C"
					aItensCalc[nItem][05] := (cAliasDAI)->DAI_PESO		//--Peso
					aPeso [01] += aItensCalc[nItem][05] //--Peso
				Else
					aPeso [02] += aItensCalc[nItem][05] //--Peso
				EndIf

				aItensCalc[nItem][06] := 0
				aItensCalc[nItem][07] := 0
				aItensCalc[nItem][08] := 0
				aItensCalc[nItem][09] := IIF(SC5->C5_TIPO$"DB",SA2->A2_COD_MUN,SA1->A1_COD_MUN)
				aItensCalc[nItem][10] := SC5->C5_TPFRETE
				aItensCalc[nItem][11] := SC5->C5_NUM
				If	SC5->C5_TPFRETE=="C" .Or. (SC5->C5_TPFRETE=="F" .And. lDescFob .And. &(cExpDescFob))
					#IFDEF TOP
						cAliasSC9 := GetNextAlias()
						lQuery := .T.
						BeginSql Alias cAliasSC9
							SELECT *
							FROM %Table:SC9% SC9
							WHERE C9_FILIAL = %exp:OsFilial("SC9",cFilPV)% AND 
							SC9.C9_CARGA    = %exp:DAK->DAK_COD%    AND
							SC9.C9_SEQCAR   = %exp:DAK->DAK_SEQCAR% AND
							SC9.C9_PEDIDO   = %exp:(cAliasDAI)->DAI_PEDIDO% AND
							SC9.C9_NFISCAL  = %exp:Space(Len(SF2->F2_DOC))% AND
							SC9.%notdel%
						EndSql
						TcSetField(cAliasSC9,"C9_QTDLIB","N",TamSx3("C9_QTDLIB")[1],TamSx3("C9_QTDLIB")[2])
						TcSetField(cAliasSC9,"C9_PRCVEN","N",TamSx3("C9_PRCVEN")[1],TamSx3("C9_PRCVEN")[2])
					#ELSE
						SC9->(DbSetOrder(1))
						SC9->(MsSeek(OsFilial("SC9",cFilPV)+SC5->C5_NUM))
					#ENDIF
					DbSelectArea(cAliasSC9)
					While !Eof() .And.;
						(cAliasSC9)->C9_FILIAL == OsFilial("SC9",cFilPV) .And.;
						(cAliasSC9)->C9_PEDIDO == SC5->C5_NUM

						If (cAliasSC9)->C9_CARGA == DAK->DAK_COD .And. (cAliasSC9)->C9_SEQCAR == DAK->DAK_SEQCAR
							If SC5->C5_TPFRETE == "C" //--So calculo o Frete a Pagar para pedidos CIF
								aValor[01] += (cAliasSC9)->C9_QTDLIB * (cAliasSC9)->C9_PRCVEN	//--Valor da Mercadoria
								aQtd  [01] += (cAliasSC9)->C9_QTDLIB										//--Quantidade de Volumes (Caixas)
								aItensCalc[nItem][06] += (cAliasSC9)->C9_QTDLIB * (cAliasSC9)->C9_PRCVEN	//--Valor da Mercadoria
								aItensCalc[nItem][07] += (cAliasSC9)->C9_QTDLIB							//--Quantidade de Volumes (Caixas)
							Else
								aValor[02] += (cAliasSC9)->C9_QTDLIB * (cAliasSC9)->C9_PRCVEN	//--Valor da Mercadoria
								aQtd  [02] += (cAliasSC9)->C9_QTDLIB							//--Quantidade de Volumes (Caixas)
							EndIf
							nTotQtdCx += (cAliasSC9)->C9_QTDLIB
						EndIf

						DbSelectArea(cAliasSC9)
						dbSkip()
					EndDo
					If	lQuery
						DbSelectArea(cAliasSC9)
						dbCloseArea()
						DbSelectArea("SC9")
					EndIf

					SF2->(DbSetOrder(5))
					SF2->(DbSeek(OsFilial("SF2",cFilPV)+DAK->DAK_COD+DAK->DAK_SEQCAR))
					#IFDEF TOP
						cAliasSD2 := GetNextAlias()
						lQuery := .T.
						BeginSql Alias cAliasSD2
							SELECT *
							FROM %Table:SD2% SD2
							WHERE D2_FILIAL = %exp:OsFilial("SD2",cFilPV)% AND 
							SD2.D2_DOC = %exp:SF2->F2_DOC% AND
							SD2.D2_SERIE = %exp:SF2->F2_SERIE% AND
							SD2.D2_CLIENTE = %exp:SF2->F2_CLIENTE% AND
							SD2.D2_LOJA = %exp:SF2->F2_LOJA% AND
							SD2.%notdel%
						EndSql
						TcSetField(cAliasSD2,"D2_QUANT","N",TamSx3("D2_QUANT")[1],TamSx3("D2_QUANT")[2])
						TcSetField(cAliasSD2,"D2_TOTAL","N",TamSx3("D2_TOTAL")[1],TamSx3("D2_TOTAL")[2])
					#ELSE
						SD2->(DbSetOrder(3))
						SD2->(DbSeek(OsFilial("SD2",cFilPV)+SF2->F2_DOC+SF2->F2_SERIE))	
					#ENDIF
					DbSelectArea(cAliasSD2)
					While !Eof() .And. (cAliasSD2)->D2_FILIAL == OsFilial("SD2",cFilPV) .And.;
						(cAliasSD2)->D2_DOC   == SF2->F2_DOC .And.;
						(cAliasSD2)->D2_SERIE == SF2->F2_SERIE
						If SC5->C5_TPFRETE == "C" //--So calculo o Frete a Pagar para pedidos CIF
							aValor[01] += (cAliasSD2)->D2_TOTAL				//--Valor da Mercadoria
							aQtd  [01] += (cAliasSD2)->D2_QUANT				//--Quantidade de Volumes (Caixas)
							aItensCalc[nItem][06] += (cAliasSD2)->D2_TOTAL	//--Valor da Mercadoria
							aItensCalc[nItem][07] += (cAliasSD2)->D2_QUANT	//--Quantidade de Volumes (Caixas)
						Else
							aValor[02] += (cAliasSD2)->D2_TOTAL				//--Valor da Mercadoria
							aQtd  [02] += (cAliasSD2)->D2_QUANT				//--Quantidade de Volumes (Caixas)
						EndIf
						nTotQtdCx += (cAliasSD2)->D2_QUANT
						DbSelectArea(cAliasSD2)
						dbSkip()
					EndDo
					If lQuery
						DbSelectArea(cAliasSD2)
						dbCloseArea()
						DbSelectArea("SD2")
					EndIf
				EndIf
				//A quantidade de entregas e definida pelo numero de clientes dos pedidos
				If SC5->C5_TPFRETE == "C" //--So calculo o Frete a Pagar para pedidos CIF
					If cCodCli+cLojCli != (cAliasDAI)->DAI_CLIENT+(cAliasDAI)->DAI_LOJA
						aItensCalc[nItem][08] := 1 //--Qtd. Entregas
					EndIf
				EndIf
				cCodCli := (cAliasDAI)->DAI_CLIENT 	//--Cliente
				cLojCli := (cAliasDAI)->DAI_LOJA 	//--Loja
				DbSelectArea(cAliasDAI)
				dbSkip()
			EndDo
			If lQuery
				DbSelectArea(cAliasDAI)
				dbCloseArea()
				DbSelectArea("DAI")
			EndIf
		EndIf
		If	Len(aItensCalc) > 0
			
			//--Antes de Agrupar o array por destinos para o calculo, passo ele pedido a pedido para o Ponto de Entrada
			//--Para efetuarem o tratamento quando o limite nao atinge o valor definido na Tabela de Frete a Pagar
			aItensPed := aClone(aItensCalc)
			
			//--Ordenar por destinos, para montagem do array com dados agrupados
			//--Nao mudar este asort, pois ele e necessario para criacao do arrary aCalcAgr
			aItensCalc := aSort(aItensCalc,,,{|x,y| x[4] < y[4] } )
			
			//Antes de Efetuar o calculo do frete, agrupo pelos destinos
			For nCntFor := 1 To Len(aItensCalc)
				nPos := Ascan(aDestinos,aItensCalc[nCntFor][4])
				If nPos == 0 //--Se nao existe o destino no array, adiciona
					AAdd(aDestinos,aItensCalc[nCntFor][4])
					AAdd(aCalcAgr,{aItensCalc[nCntFor][1],;
										aItensCalc[nCntFor][2],;
										aItensCalc[nCntFor][3],;
										aItensCalc[nCntFor][4],;
										aItensCalc[nCntFor][5],;
										aItensCalc[nCntFor][6],;
										aItensCalc[nCntFor][7],;
										aItensCalc[nCntFor][8],;
										aItensCalc[nCntFor][9]})
				Else //--Se ja existe o destino, agrupa
					aCalcAgr[Len(aCalcAgr)][1] := aItensCalc[nCntFor][1]
					aCalcAgr[Len(aCalcAgr)][2] := aItensCalc[nCntFor][2]
					aCalcAgr[Len(aCalcAgr)][3] := aItensCalc[nCntFor][3]
					aCalcAgr[Len(aCalcAgr)][4] := aItensCalc[nCntFor][4]
					aCalcAgr[Len(aCalcAgr)][5] += aItensCalc[nCntFor][5]
					aCalcAgr[Len(aCalcAgr)][6] += aItensCalc[nCntFor][6]
					aCalcAgr[Len(aCalcAgr)][7] += aItensCalc[nCntFor][7]
					aCalcAgr[Len(aCalcAgr)][8] += aItensCalc[nCntFor][8]
					aCalcAgr[Len(aCalcAgr)][9] := aItensCalc[nCntFor][9]
				EndIf
			Next nCntFor

			//Apos agrupar, volta ao nome original do array para prosseguir com o calculo, ja agrupado
			aItensCalc := aClone(aCalcAgr)

			For nCntFor := 1 To Len(aItensCalc)
				//-- Calcula a composicao do frete, baseado na tabela de frete especificada no contrato
				aFretAux:=TmsCalFret(aItensCalc[nCntFor][1]	,; // Tabela de Frete
											aItensCalc[nCntFor][2]	,; // Tipo da Tabela
														    		,; // Seq. Tabela
											aItensCalc[nCntFor][3]	,; // Origem
											aItensCalc[nCntFor][4]	,; // Destino
												               		,; // Cod. Cliente
																	,; // Loja Cliente
											If(lPrdCal,cCodPro,)	,; // Produto
												               		,; // Servico       															                																                
											"3"				 		,; // Serv. de Transp.
											"1"				 		,; // Tipo Transp.
												               		,; // No. Contrato
											aMsgErr			   		,; // Array Mensagens de Erro
															   		,; // NF's por Conhecimento
											0				   		,; // Valor da Mercadoria
											0						,; // Peso Real do Docto.
											0                  		,; // Peso Cubado do Docto.
											0				 		,; // Peso Cobrado
											0						,; // Qtde. de Volumes do Docto.
											0                  		,; // Desconto        
											0                  		,; // Seguro
											0                  		,; // Metro Cubico
											/*IIf(nCntFor==1, aDocVge[Len(aDocVge)][4], 0 )*/ ,; // Qtde. de Doctos
											/*IIf(nCntFor==1, aDocVge[Len(aDocVge)][5], 0 )*/ ,; // No. de Diarias ( Semana )
											/*IIf(nCntFor==1, aDocVge[Len(aDocVge)][7], 0 )*/ ,; // Km percorridos															
											/*IIf(nCntFor==1, aDocVge[Len(aDocVge)][6], 0 )*/ ,; // Pernoites
											.T.                		,; // Estabelece o valor minimo do componente
											.F.                		,; // Indica que o contrato e' de um cliente generico
											.F.                		,; // Ajuste automatico, envia msg se nao encontrar
											aItensCalc[nCntFor][8]/*Iif(nCntFor==Len(aItensCalc),nQtdEnt,0)*/,; // Qtde.de Entregas
											/*aDocVge[nCntFor][12]*/,; // Quantidade de Unitizadores
											0						,; // Valor do Frete do Despachante
											/*aDocVge[nCntFor][8]*/	,;	// CTRC sem Impostos
											/*aDocVge[nCntFor][9]*/	,; // CTRC com Impostos
											/*aValInf*/				,; // Valor Informado
											/*aTipVei*/				,; // Tipo de Veiculo
											''						,; // Documento de Transporte
											/*IIf(nCntFor==1, aDocVge[Len(aDocVge)][11], 0 )*/,;  // No. de Diarias ( Fim de Semana )
											aItensCalc[nCntFor][5]/*nPesoVge*/,;
											/*nPesoM3Vge*/			,;
											/*nMetro3Vge*/			,;
											aItensCalc[nCntFor][6]/*nValMerVge*/,;
											aItensCalc[nCntFor][7]/*Iif(nCntFor==Len(aItensCalc),nQtdCaixa,0)*//*nQtdVolVge*/,;
											/*nDiaArm*/,;
											@aFaixaTab,;
											/*cLotNfc*/,;
											/*aPesCub*/,;
											/*lPrcPdg*/)


				//-- Ponto de entrada para calcular componentes com valores especificos
				If	lOmsCalFre
					//-- Parametros passados para o ponto de entrada
					//-- [01]			= Vetor com a composicao do frete
					//-- [02]			= Quantidade Total de Caixas de Todos os Pedidos
					//-- [03]			= Vetor com a Faixas da Tabela
					//-- [04]			= Tabela de Frete a Pagar
					//-- [05]			= Tipo da Tabela de Frete a Pagar
					//-- [06]			= Array com os Pedidos se Agrupamento
					//-- [07]			= Regiao de Origem
					//-- [08]			= Regiao de Destino
					aTmCalFr:=ExecBlock('OMSCALFRE',.F.,.F.,{aFretAux,nTotQtdCx,aFaixaTab,aItensCalc[nCntFor][1],aItensCalc[nCntFor][2],aItensPed,aItensCalc[nCntFor][3],aItensCalc[nCntFor][4]})
					If	!Empty(aTmCalFr) .And. ValType(aTmCalFr)=='A'
						//-- Formato do vetor aTmCalFr. Retorno do ponto de entrada TMCALFRE
						//-- [01] = Codigo do componente
						//-- [02] = Valor do componente
						//-- Preenche o vetor aret com o retorno do ponto de entrada
						DT3->(DbSetOrder( 1 ))
						For nCnt := 1 To Len(aTmCalFr)
							If	ValType(aTmCalFr[nCnt,1])=='C' .And. ValType(aTmCalFr[nCnt,2])=='N'
								//-- Posiciona o componente de frete
								If	DT3->(MsSeek(xFilial('DT3') + aTmCalFr[nCnt,3]))
									//-- Pesquisa o componente no vetor aret
									nSeek := AScan(aFretAux,{|x|x[3]==aTmCalFr[nCnt,3]})
									If	nSeek <= 0
										AAdd( aRet, { '', 0, '', '', 0, 0, Space(Len(cCdrOri)), Space(Len(cCdrDes)), '', '', '','00', 0, 0 , "2"/*Iif(lCalMin, StrZero(2,Len(DT8->DT8_CALMIN)),"2")*/ } )
										nSeek := Len(aFretAux)
									EndIf
									aFretAux[nSeek,01] := AllTrim(DT3->DT3_DESCRI)
									aFretAux[nSeek,02] := aTmCalFr[nCnt,2]
									aFretAux[nSeek,03] := aTmCalFr[nCnt,3]
									aFretAux[nSeek,07] := '(*)' //-- Uma marca apenas para identificar q este componente foi calculado atraves do ponto de entrada
									aFretAux[nSeek,08] := ''
									aFretAux[nSeek,09] := ''
									aFretAux[nSeek,10] := ''
									aFretAux[nSeek,11] := ''
									aFretAux[nSeek,13] := 0
									aFretAux[nSeek,14] := 0
								EndIf
							EndIf
						Next
					EndIf
				EndIf

				//--A cada calculo, acumular os componentes no aCols
				If	Len(aFretAux) > 0
					For nCnt := 1 To Len(aFretAux)
						If	aFretAux[nCnt][3] != "TF"
							nPos := Ascan(aCols,{|x| x[nPCodPas] == aFretAux[nCnt][3]})
							If	nPos == 0 //--Se nao existe o componente no array, adiciona
								AAdd(aCols,Array(Len(aHeader)+1))
								aCols[Len(aCols),nPCodPas] := aFretAux[nCnt][3]
								aCols[Len(aCols),nPDescri] := aFretAux[nCnt][1]
								aCols[Len(aCols),nPValPas] := NoRound(aFretAux[nCnt][2],TamSx3("DAT_VALPAS")[2])
							Else //--Se ja existe o componente, soma o valor
								aCols[nPos][nPValPas] += NoRound(aFretAux[nCnt][2],TamSx3("DAT_VALPAS")[2])
							EndIf

							//--A variavel nFrete e exibida em Tela e gravada em DAS_VALFRE, cuidado ao alterar
							nFrete += NoRound(aFretAux[nCnt][2],TamSx3("DAT_VALPAS")[2])
							If !Empty(DA3->DA3_CODFOR+DA3->DA3_LOJFOR)
								DbSelectArea("SA2")
								DbSetOrder(1)
								MsSeek(xFilial("SA2")+DA3->DA3_CODFOR+DA3->DA3_LOJFOR)
							Else
								SA2->(MsGoto(0))
							EndIf

							If	SA2->(!Eof()) .And. (Len(AllTrim(SA2->A2_CGC))==11 .Or. "ISENT"$SA2->A2_INSCR .Or. Empty(SA2->A2_INSCR))	 .And.;
								aItensCalc[nCntFor][9]<>SubStr(SM0->M0_CODMUN,3)
								//--Valor do Frete Autonomo, exibido em tela e gravado em DAS_FREAUT, cuidado ao alterar
								nFreteAut += aFretAux[nCnt][2]
							EndIf
							aCols[Len(aCols),Len(aHeader)+1] := .F.

							If !Empty(aFretAux[nCnt,8])
								nSeek := AScan(aFretReg,{|x|x[1]==aFretAux[nCnt,8]})
								If	nSeek = 0
									AAdd( aFretReg, { aFretAux[nCnt,8], aFretAux[nCnt,2]/aFaixaTab[1][3],NoRound(aFretAux[nCnt,2],TamSx3("DAT_VALPAS")[2])})
								Else
									aFretReg[nSeek,2] += NoRound(aFretAux[nCnt,2]/aFaixaTab[1][3],TamSx3("DAT_VALPAS")[2])
									aFretReg[nSeek,3] += NoRound(aFretAux[nCnt,2],TamSx3("DAT_VALPAS")[2])
								EndIf
							EndIf
						EndIf
					Next nCnt
				EndIf
				aFaixaTab := {} //Apos o calculo, precisa zerar para trazer os novos componentes das regioes
			Next nCntFor

			//--Gravacao do Frete Autonomo
			If	lGrvFrtAut
				//--[1] - Valor do Frete Calculado
				//--[2] - Quantidade de Caixas CIF
				//--[3] - Quantidade de Caixas FOB
				//--[4] - Array com os Pedidos sem Agrupamento
				nFrtAut :=ExecBlock('OMSFRTAUT',.F.,.F.,{nFrete,aQtd[1],aQtd[2],aItensPed})
				If ValType(nFrtAut) == "N"
					nFreteAut := nFrtAut
				EndIf
			EndIf
			
		EndIf
	Else
		//--Se nao tiver tabela zerar, pois o frete sera informado
		aCols     := {}
		nFrete    := 0
		nFreteAut := 0
	EndIf

	//--Exibe erros ocorridos no calculo do frete
	If !Empty(aMsgErr)
		TmsMsgErr( aMsgErr )
	EndIf
	//--Monta uma linha em branco no aCols, para ser informado o Frete
	If Empty(aCols)
		AAdd(aCols,Array(Len(aHeader)+1))
		For nCnt := 1 To Len(aHeader)
			aCols[1][nCnt] := CriaVar(aHeader[nCnt][2])
		Next nCnt
		aCols[1][Len(aHeader)+1] := .F.
		cVeiAnt := ""
		cTabAnt := ""
	Else
		cVeiAnt := cVeiculo
		cTabAnt := cTabFre
	EndIf
	RestArea( aAreaDA3 )
	RestArea( aArea    )
Else
	cVeiAnt := ""
	cTabAnt := ""
EndIf

If	Len(aFretReg) == 1
	aFretReg := {}
EndIf

If	lRefresh
	oGet:Refresh()
	oTipTab:Refresh()
EndIf

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMDelFrt  ³ Autor ³ Rodolfo K. Rosseto    ³ Data ³29.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Excluir Relacionamentos do Frete Embarcador                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Codigo da Carga                                     ³±±
±±³          ³ExpC02: Sequencia da Carga                                  ³±±
±±³          ³ExpC03: Identificador da Carga                              ³±±
±±³          ³ExpC04: Codigo do Veiculo                                   ³±±
±±³          ³ExpA05: Codigo do Motorista                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMDelFrt()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSXFUN                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMDelFrt(cCarga,cSeqCar,cIdent,cVeic,cMotori)
Local lContVei  := GetMV('MV_CONTVEI',,.F.) // Parametro para verificar se o sistema devera' controlar veiculo/motorista
Local lFreteEmb := .F.
Local cSeekDAT  := ""
Local cSeekSDG  := ""

DAS->(DbSetOrder(1))
If	DAS->(MsSeek(xFilial("DAS")+cCarga+cSeqCar))
	RecLock("DAS", .F.)
	DAS->(dbDelete())
	MsUnLock()
EndIf

DAT->(DbSetOrder(1))
If	DAT->(MsSeek(cSeekDAT := xFilial("DAT")+cCarga+cSeqCar))
	While DAT->(!Eof()) .And. DAT->(DAT_FILIAL+DAT_COD+DAT_SEQCAR) == cSeekDAT
		RecLock("DAT", .F.)
		DAT->(dbDelete())
		MsUnLock()
		DAT->(dbSkip())
	EndDo
EndIf

SDG->(DbSetOrder(8))
If	SDG->(MsSeek(cSeekSDG := xFilial("SDG")+'2'+cIdent+cVeic))
	While SDG->(!EOF()) .And. SDG->(DG_FILIAL+DG_TIPUSO+DG_IDENT+DG_CODVEI) == cSeekSDG
		If	SDG->DG_ORIGEM == 'DAK'
			If !Empty(SDG->DG_BANCO)
				TMA240DelTit(SDG->DG_CODVEI,SDG->DG_HISTOR)
			EndIf
		Else
			TMSA070Bx('2', SDG->DG_NUMSEQ)
		EndIf
		RecLock("SDG", .F.)
		SDG->(dbDelete())
		MsUnLock()
		SDG->(dbSkip())
	EndDo
EndIf

If	lFreteEmb
	//--Exclui o DFI ao Excluir a Carga
	OMSAtuCar(,,cIdent,,,,,,2)
EndIf

If	lContVei
	//-- Altera Status de Veiculo para Liberado
	aAltStaDTU("3",cVeic)
	//-- Altera Status de Motorista para Liberado
	aAltStaDTO("3",cMotori)
EndIf

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Oms200ASDG³ Autor ³Kleber Dias Gomes      ³ Data ³05/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o arquivo SDG (Adiantamento da Viagem)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A240AtuSDG(ExpN1,ExpA2,ExpA3,ExpC4,ExpC5)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±³          ³ExpA2 - aHeader Auxiliar Getdados de Adiantamentos          ³±±
±±³          ³ExpA3 - Array contendo os Adiantamentos da Viagem           ³±±
±±³          ³ExpC4 - Identificador da Carga                              ³±±
±±³          ³ExpC5 - Codigo do Veiculo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³OMSA200                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Oms200ASDG(nOpcx, aHeaderAdt, aColsAdt, cCarga, cSeqCar, cIdent, cCodVei)

Local aArea      := GetArea()
Local cNumSeq    := ''
Local cTipAdtoPA := Padr( "PA", Len( SE2->E2_TIPO ) )    // Gera Titulo de Adiantamento do Tipo "PA"
Local cTipoDoc   := Padr( "PA", Len( SE5->E5_TIPODOC ) )
Local cDoc       := NextNumero("SDG",1,"DG_DOC",.T.)
Local cPrefixo   := &(SuperGetMv("MV_CTCPREF",.F.,''))
Local cParcela   := StrZero(1, Len(SE2->E2_PARCELA))
Local cParc      := StrZero(1, Len(SE2->E2_PARCELA))
Local cCodDes    := ''
Local cCusMed    := GetMv("MV_CUSMED")
Local cNatuDeb   := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) // Natureza Utilizada nos Titulos Gerados 
Local aCotacao   := {1,RecMoeda(dDataBase,2),RecMoeda(dDataBase,3),RecMoeda(dDataBase,4),RecMoeda(dDataBase,5)}
Local aDadosBco  := {}
Local aHistor    := {}
Local nPosNSeq   := Ascan( aHeaderAdt, { |x| AllTrim(x[2]) == "DG_NUMSEQ" } )
Local nPosVBai   := Ascan( aHeaderAdt, { |x| AllTrim(x[2]) == "DG_VALBAI" } )
Local nPosTDes   := Ascan( aHeaderAdt, { |x| AllTrim(x[2]) == "DG_TIPDES" } )
Local nValBai    := 0
Local nItemSDG   := 0
Local nTotAdiPA  := 0
Local nZ         := 0
Local nY         := 0
Local nCntFor    := 0
Local nSeek      := 0
Local lRet       := .T.
Local lNewSDG    := .F.
Local lNewSDGPA  := .F.
Local lDelTit    := .F.
Local lMovBcoChq := .T. //-- Gera movimento bancario sem cheque?
Local cCodForn   := ""
Local cLojForn   := ""
Local lTM240BCO  := ExistBlock("TM240BCO")

Private lMsHelpAuto := .T.

If Empty(cPrefixo)
	cPrefixo:=space(tamSX3("E5_PREFIXO")[1])
EndIf

SE5->(DbSetOrder(2))
If SE5->(MsSeek(cSeek:=xFilial('SE5')+cTipoDoc+Transform(cPrefixo,'')+cCarga))
	Do While !SE5->(Eof()) .And. SE5->(E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO) == cSeek
		cParc:=Soma1(SE5->E5_PARCELA)
		SE5->(dbSkip())
	EndDo
EndIf
cParcela := cParc

DA3->(DbSetOrder(1))
DA3->(MsSeek(xFilial('DA3')+cCodVei))
cCodForn := DA3->DA3_CODFOR
cLojForn := DA3->DA3_LOJFOR

For nZ := 1 to Len(aColsAdt)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os dados contidos na GetDados                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !aColsAdt[nZ][Len(aColsAdt[nZ])] //-- Verifica se a linha esta deletada
		//-- Se a Despesa foi 'Informada', INCLUIR SDG com origem igual a 'DTR' e Status igual a baixado;
		//-- Se a Despesa foi 'Selecionada', BAIXAR o SDG
		If aColsAdt[nZ][nPosTDes] == "1" //-- Despesa Informada
			cNumSeq := aColsAdt[nZ][nPosNSeq] //-- Numero da Sequencia
			SDG->(DbSetOrder(3))
			If SDG->(!MsSeek(xFilial("SDG")+cNumSeq))
				RecLock("SDG",.T.)
				SDG->DG_FILIAL  := xFilial("SDG")
				SDG->DG_DOC     := cDoc
				SDG->DG_EMISSAO := dDataBase
				SDG->DG_NUMSEQ  := ProxNum()
				SDG->DG_ORIGEM  := "DAK"
				lNewSDG         := .T.
			Else
				RecLock("SDG",.F.)
			EndIf
			For nY := 1 To Len(aHeaderAdt)
				If aHeaderAdt[nY][10] <> "V" .And. AllTrim(aHeaderAdt[nY][2]) <> "DG_NUMSEQ"
					SDG->(FieldPut(FieldPos(Trim(aHeaderAdt[nY][2])),aColsAdt[nZ][nY]))
				EndIf
			Next nY
			nItemSDG++
			nValor         := SDG->DG_TOTAL
			SDG->DG_IDENT  := cIdent
			SDG->DG_TIPUSO := '2'
			SDG->DG_CODVEI := cCodVei
			SDG->DG_ITEM   := StrZero(nItemSDG, Len(SDG->DG_ITEM))
			SDG->DG_CUSTO1 := nValor
			SDG->DG_CUSTO2 := If(aCotacao[2]>0,nValor/aCotacao[2],0)
			SDG->DG_CUSTO3 := If(aCotacao[3]>0,nValor/aCotacao[3],0)
			SDG->DG_CUSTO4 := If(aCotacao[4]>0,nValor/aCotacao[4],0)
			SDG->DG_CUSTO5 := If(aCotacao[5]>0,nValor/aCotacao[5],0)
			If SDG->(FieldPos("DG_MOTBAI")) > 0
				SDG->DG_SEQORI := SDG->DG_NUMSEQ
				SDG->DG_DATBAI := dDataBase
				SDG->DG_MOTBAI := StrZero(1,Len(SDG->DG_MOTBAI)) //-- Normal
				SDG->DG_STATUS := StrZero(3,Len(SDG->DG_STATUS)) //-- Baixa Total
			EndIf

			DT7->(DbSetOrder(1))
			If DT7->(FieldPos("DT7_CLVL")) > 0 .And. SDG->(FieldPos("DG_CLVL")) > 0 .And.;
				DT7->(MsSeek(xFilial('DT7')+SDG->DG_CODDES))
				SDG->DG_CLVL    := DT7->DT7_CLVL
				SDG->DG_ITEMCTA := DT7->DT7_ITEMCT
				SDG->DG_CONTA   := DT7->DT7_CONTA
				SDG->DG_CC      := DT7->DT7_CC
			EndIf
			MsUnlock()
		Else
			cNumSeq := aColsAdt[nZ][nPosNSeq] //-- Numero da Sequencia
			nValBai := aColsAdt[nZ][nPosVBai] //-- Valor da Baixa
			TMSA070Bx("1",cNumSeq,cIdent,cCodVei,,,nValBai)
		EndIf

		//-- Se tiver sido informada uma nova Despesa que Movimenta Financeiro
		If !Empty(SDG->DG_BANCO)
			If lNewSDG
				lNewSDGPA := .T.   //-- A Nova Despesa Incluida e' do Tipo "PA" 
			EndIf

			//-- Se na Alteracao tiver sido incluido uma nova despesa tipo "PA", deletar o Titulo a Pagar gerado anteriormente
			//-- e gera-lo novamente com o novo valor
			If nOpcx == 4 .And. lNewSDGPA
				lDelTit := .T.
			EndIf

			//-- A Quebra na geracao dos titulos sera' por Dados Bancarios; Motivo: Geracao do SE5
			nSeek := Ascan(aDadosBco, {|x| x[1]+x[2]+x[3]+x[4]==SDG->(DG_BANCO+DG_AGENCIA+DG_NUMCON+DG_NUMCHEQ) })
			If nSeek == 0
				//-- Parcela do Titulo que sera' gerado
				If Empty(aDadosBco)
					cParc := cParcela
				Else
					cParc := Soma1(cParc)
				EndIf
				AAdd(aDadosBco, {SDG->DG_BANCO, SDG->DG_AGENCIA, SDG->DG_NUMCON, SDG->DG_NUMCHEQ, SDG->DG_VALCOB, cParc, lMovBcoChq })
			Else
				aDadosBco[nSeek][5] += SDG->DG_VALCOB
			EndIf

			//-- Armazena no array o no. da Parcela do titulo correspondente a cada Despesa
			If !Empty(SDG->DG_BANCO)
				AAdd(aHistor, {SDG->DG_NUMSEQ, cParc })
			EndIf
		EndIf
	//-- Se a Linha estiver deletada
	Else
		cNumSeq := aColsAdt[nZ][nPosNSeq] //-- Numero da Sequencia
		nValBai := aColsAdt[nZ][nPosVBai] //-- Valor da Baixa
		//-- Se a Despesa foi Informada (origem == 'DTR') , deletar SDG
		If aColsAdt[nZ][nPosTDes] == "1"
			SDG->(DbSetOrder(3))
			If SDG->(MsSeek(xFilial("SDG")+cNumSeq))
				If cCusMed == "O" .And. SDG->(FieldPos('DG_DTLAEMI')) > 0 .And. !Empty(SDG->DG_DTLAEMI)
					nTotal += DetProva(nHdlPrv,"904","TMSA240",cLote) 
					AAdd(aRecnoSDG, SDG->(Recno()))
				EndIf
				//-- Se na alteracao do Complemento, o usuario deletar alguma despesa do Tipo 'PA',
				//-- o titulo de Adiantamento devera' ser deletado e gerado novamente com o novo valor
				If nOpcx == 4 .And. !Empty(SDG->DG_BANCO)
					TMA240DelTit(cCodVei,SDG->DG_HISTOR)
					lDelTit := .T.
				EndIf
				RecLock("SDG", .F.)
				dbDelete()
				MsUnLock()
			EndIf
		//-- Se a Despesa foi Selecionada (origem <> 'DTR') , estornar Baixa		   
		Else
			TMSA070Bx("2",cNumSeq)
		EndIf
	EndIf
Next

//-- Gera Titulo a Pagar das Despesas que Movimentam Financeiro (Tipo "PA");
//-- PS: O Titulo a Pagar das Depesas do Tipo 'NDF' (que nao Movimentam Financeiro),
//--     serao geradas no Contrato de Carreteiro
If lRet .And. !Empty(aDadosBco) .And. ( lNewSDGPA .Or. lDelTit)

	//-- Gravar no campo DG_HISTOR a Parcela do Titulo que sera' gerado
	//-- A Atualizacao deste campo deve ser feita aqui e nao na gravacao acima:
	//-- Ex: Suponhamos que exista no SDG, 3 despesas com a Parcela do Titulo == 1; Se na Alteracao
	//-- do complemento, deletarmos a 3a. Despesa, sera gerado um novo SE2 com parcela '2'; Sendo assim,
	//-- o campo DG_HISTOR da 1a. e 2a. despesa, devera' ser atualizado com o no. da parcela do novo titulo;
	SDG->(DbSetOrder(8))
	If SDG->(MsSeek(cSeek:=xFilial("SDG")+cIdent+cCodVei))
		Do While !SDG->(Eof()) .And. SDG->(DG_FILIAL+DG_IDENT+DG_CODVEI) == cSeek
			nSeek:= Ascan(aHistor, {|x| x[1] == SDG->DG_NUMSEQ })
			If nSeek > 0
				//-- Se foi incluida ou excluida alguma despesa, os titulos gerados anteriormente 
				//-- deverao ser excluidos, pois serao gerados novamente com o novo valor e nova parcela 
				If lDelTit
					TMA240DelTit(SDG->DG_CODVEI,SDG->DG_HISTOR)
				EndIf
				cParcela := aHistor[nSeek][2]
				RecLock('SDG',.F.)
				If SDG->(FieldPos('DG_PARC')) > 0
					SDG->DG_PARC   := cParcela
				Else
					SDG->DG_HISTOR := STR0043 + cParcela //"PARCELA TITULO = "
				EndIf
				MsUnLock()
			EndIf
			SDG->(dbSkip())
		EndDo
	EndIf

	//-- Gera os Titulos a Pagar conforme quebra do array de Dados Bancarios (aDadosBco)
	For nCntFor := 1 To Len(aDadosBco)

		nTotAdiPA := aDadosBco[nCntFor][5]
		cParcela  := aDadosBco[nCntFor][6]

		If lTM240BCO
			//-- aDadosBco[1] == Banco
			//-- aDadosBco[2] == Agencia
			//-- aDadosBco[3] == No.Conta
			//-- aDadosBco[4] == No.Cheque
			//-- aDadosBco[5] == Valor adiantamento
			//-- aDadosBco[6] == Parcela      
			//-- aDadosBco[7] == Movto. bancario sem cheque
			lMovBcoChq := ExecBlock('TM240BCO',.F.,.F.,{ aDadosBco[nCntFor][1],aDadosBco[nCntFor][2],aDadosBco[nCntFor][3],aDadosBco[nCntFor][4],aDadosBco[nCntFor][5] })
			If ValType(lMovBcoChq) <> "L"
				lMovBcoChq := .T.
			EndIf
			aDadosBco[nCntFor][7] := lMovBcoChq
		EndIf
		lRet:=A050ManSE2(,cCarga,cPrefixo,cTipAdtoPA,cParcela,nTotAdiPA,0,cCodForn,cLojForn,;
			cNatuDeb,1, Nil, "SIGATMS", Date(), , Date(), , ,aDadosBco[nCntFor])
	Next
EndIf

//-- Apresenta as Mensagens de Erro ocorridas durante o processamento da Rotina Automatica
If !lRet
	MostraErro()
EndIf

RestArea( aArea )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OmRtPesoIt³ Autor ³Katia                  ³ Data ³12.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo calcular o peso bruto do item ³±±
±±³          ³da Nota de Saida, quando ha a integração com o modulo       ³±±
±±³          ³SIGAGFE.  (Campo virtual D2_PBRUTO)                         ³±±
±±³          ³Novo parametro MV_GFERPB - Rateio do Peso Bruto da NF       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³nPeso                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Produto, Qtde da Nota                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ModelDef - Mata461()                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OmRtPesoIt(cCodPro, nQuant, cTipoNota,nValorIt)

Local  aArea      := GetArea()   
Local  cQuery     := ""
Local  cAliasSD  := ""      
Local  nPesoSD   := 0
Local  nPesoBru   := 0        
Local  nPos       := 0                                                                      
Local  cGFERPB    := SuperGetMv("MV_GFERPB",.F.,'0')  //Tipo de Rateio do Peso Bruto

Default nValorIt	:= 0
Default cCodPro  	:= ""
Default nQuant   	:= 0
Default cTipoNota	:= "S"

If cGFERPB == '1'
	// Documento de Saída
	If cTipoNota == "S"
		If ( nPos := Ascan( aNfsRatPes, { | e | e[1] == SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE } ) ) > 0
			nPesoSD := aNfsRatPes[nPos,2]
			
		Else
			Aadd( aNfsRatPes, { SF2->F2_FILIAL + SF2->F2_DOC + SF2->F2_SERIE, 0 } )
			nPos := Len(aNfsRatPes)
		
			//---- Calcula o Total do Peso dos Itens da Nota                           
			cAliasSD := GetNextAlias()
			cQuery := "SELECT SUM(SD2.D2_QUANT * B1_PESBRU) PESO  "
			cQuery += "FROM "+RetSqlName("SD2")+ " SD2, "
			cQuery +=         RetSqlName("SB1")+ " SB1 "
			cQuery += "WHERE "
			cQuery += " SD2.D2_FILIAL  = '" + SF2->F2_FILIAL  + "' AND "
			cQuery += " SD2.D2_DOC     = '" + SF2->F2_DOC     + "' AND "
			cQuery += " SD2.D2_SERIE   = '" + SF2->F2_SERIE   + "' AND "
			cQuery += " SD2.D2_CLIENTE = '" + SF2->F2_CLIENTE + "' AND "
			cQuery += " SD2.D2_LOJA    = '" + SF2->F2_LOJA    + "' AND "
			cQuery += " SD2.D_E_L_E_T_ = ' ' "
			cQuery += " AND SB1.B1_FILIAL = '" + xFilial("SB1") + "'"
			cQuery += " AND SB1.B1_COD = SD2.D2_COD " 
			cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD,.T.,.T.)
			TCSetField(cAliasSD,"PESO"  ,"N",TamSx3("F2_PBRUTO")[1],TamSx3("F2_PBRUTO")[2])
			If (cAliasSD)->(!Eof())
				nPesoSD := (cAliasSD)->PESO
			EndIf		
			(cAliasSD)->(DbCloseArea())           
			
			aNfsRatPes[nPos,2] := nPesoSD
	
			RestArea(aArea)
		EndIf
		
		nPeso   := ((Posicione("SB1",1,xFilial("SB1")+cCodPro,"B1_PESBRU") * nQuant) / nPesoSD)           	
		nPesoBru:= (SF2->F2_PBRUTO * nPeso)
	EndIf
	
	// Documento de Entrada
	If cTipoNota == "E"
		IF SuperGetMV("MV_NFGFEPL",,.F.)
			If ( nPos := Ascan( aNfsRatPes, { | e | e[1] == SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE } ) ) > 0
				nPesoBru := (nValorIt/SF1->F1_VALBRUT)*aNfsRatPes[nPos,2]
			Else
				Aadd( aNfsRatPes, { SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE, 0 } )
				nPos := Len(aNfsRatPes)	
				
				nPesoBru := (nValorIt/SF1->F1_VALBRUT)*SF1->F1_PBRUTO
				aNfsRatPes[nPos,2] := SF1->F1_PBRUTO
			Endif
		Else
			If ( nPos := Ascan( aNfsRatPes, { | e | e[1] == SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE } ) ) > 0
				nPesoSD := aNfsRatPes[nPos,2]
				
			Else
				Aadd( aNfsRatPes, { SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE, 0 } )
				nPos := Len(aNfsRatPes)
			
				//---- Calcula o Total do Peso dos Itens da Nota                           
				cAliasSD := GetNextAlias()
				cQuery := "SELECT SUM(SD1.D1_QUANT * B1_PESBRU) PESO  "
				cQuery += "FROM "+RetSqlName("SD1")+ " SD1, "
				cQuery +=         RetSqlName("SB1")+ " SB1 "
				cQuery += "WHERE "
				cQuery += " SD1.D1_FILIAL  = '" + SF1->F1_FILIAL  + "' AND "
				cQuery += " SD1.D1_DOC     = '" + SF1->F1_DOC     + "' AND "
				cQuery += " SD1.D1_SERIE   = '" + SF1->F1_SERIE   + "' AND "
				cQuery += " SD1.D1_FORNECE = '" + SF1->F1_FORNECE + "' AND "
				cQuery += " SD1.D1_LOJA    = '" + SF1->F1_LOJA    + "' AND "
				cQuery += " SD1.D_E_L_E_T_ = ' ' "
				cQuery += " AND SB1.B1_FILIAL = '" + xFilial("SB1") + "'"
				cQuery += " AND SB1.B1_COD = SD1.D1_COD " 
				cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD,.T.,.T.)
				TCSetField(cAliasSD,"PESO"  ,"N",TamSx3("F1_PBRUTO")[1],TamSx3("F1_PBRUTO")[2])
				If (cAliasSD)->(!Eof())
					nPesoSD := (cAliasSD)->PESO
				EndIf		
				(cAliasSD)->(DbCloseArea())           
				
				aNfsRatPes[nPos,2] := nPesoSD
		
				RestArea(aArea)
			EndIf
			
			nPeso   := ((Posicione("SB1",1,xFilial("SB1")+cCodPro,"B1_PESBRU") * nQuant) / nPesoSD)           	
			nPesoBru:= (SF1->F1_PBRUTO * nPeso)
		EndIf
	EndIf		                                                              			
Else
	nPesoBru:= (Posicione("SB1",1,xFilial("SB1")+cCodPro,"B1_PESBRU")) * nQuant
EndIf


Return ( nPesoBru )

