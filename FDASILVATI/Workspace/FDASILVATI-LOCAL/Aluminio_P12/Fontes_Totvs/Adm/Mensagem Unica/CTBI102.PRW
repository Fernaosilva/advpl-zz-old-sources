#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWADAPTEREAI.CH'
#INCLUDE 'CTBI102.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} CTBI102
Funcao de integracao com o adapter EAI para envio e recebimento do cadastro de lançamentos contábeis
utilizando o conceito de mensagem unica.
@param	cXml Xml passado para a rotina.
@param	Type Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param	cTypeMsg Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return	lRet indica se a mensagem foi processada com sucesso
@return	cXmlRet Xml de retorno da funcao

@author	marylly.araujo
@since		12/11/2013
@version	MP11.90
@obs		Nenhuma observação

/*/
//-------------------------------------------------------------------

Function CTBI102(cXml, nType, cTypeMessage) 
Local cXmlRet		:= ''
Local cXmlAux 		:= ''
Local cErroXml		:= ''
Local cWarnXml		:= ''
Local aErroAuto	:= {}
Local cLogErro		:= ''
Local nCount		:= 0
Local lRet			:= .T.
Local cCT2ValInt	:= ''
Local aCT2ValInt	:= {}
Local cValExt		:= ''
Local cValInt		:= ''
Local cMarca		:= ''
Local aCT2Area		:= {}
Local aCab			:= {}
Local nOpcExec		:= 0
Local aXX4Area		:= {}
Local aItens		:= {}
Local cLote		:= ''
Local cSubLote		:= STRZERO(1,TamSX3("CT2_SBLOTE")[1])
Local cDoc 		:= STRZERO(1,TamSX3("CT2_DOC")[1])
Local dDataLanc	:= CTOD("  \  \  ")
Local aAux			:= {}
Local cVersao		:= ''
Local cModuloAnt  := cModulo
Local oXmlAux 		:= Nil
Local cTipoNo     := ""
Local aMoedaInt   := {}
Local cMoeVer     := ""
Local aItensAux   := {}
Local nPosicao    := 0
Local nY           := 0
Local nX           := 0
Local aDeletado  := {}
Local cCT2ValExt	:= ""
Local cLock := "CTBI102LOCK"
Local aRet			:= {}
Local aResult	:= {}
Local aAceiteDebt := {.F.,.F.,.F.}
Local aAceiteCred := {.F.,.F.,.F.}
Local nTamAux := 0

Local cHist := ""
Local nSeqHis := 1
Local nSeqLan := 1
Local nLinhaTemp := 1
Local nLinha := 1
Local nTamHist 	:= TamSX3("CT2_HIST")[1]
Local nTamLin	:= TamSX3("CT2_LINHA")[1]
Local nTamLan	:= TamSX3("CT2_SEQLAN")[1]
Local nTamSHist	:= TamSX3("CT2_SEQHIS")[1] 


Private lMsErroAuto		:= .F.
Private lMsHelpAuto 		:= .T.
Private lAutoErrNoFile 	:= .T.
Private oXmlCTB102		:= Nil
Private CTF_LOCK			:= 0
Private lSubLote 			:= .T.

cModulo := "CTB"

DbSelectArea("CT2")
aCT2Area := CT2->(GetArea())
CT2->(DbSetOrder(1)) // Filial + Data de Movimento + Lote + SubLote + Documento

DbSelectArea("XX4")


//Se for envio de mensagem, somente retorna o XML informado na chamada da IntegDef, pois o XML está sendo montado
//Em outra função, quebrando o xml de acordo com um limite de linhas de lançamento.
If nType == TRANS_SEND
	
	cXMLRet := cXml

ElseIf nType == TRANS_RECEIVE
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		oXmlCTB102 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
		
		If oXmlCTB102 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
			If ( XmlChildEx( oXmlCTB102:_TOTVSMessage, '_BUSINESSMESSAGE' ) <> nil )
				
				//Versão da Mensagem Única
				If XmlChildEx( oXmlCTB102:_TOTVSMessage:_MessageInformation, '_VERSION') <> Nil
					cVersao := StrTokArr(oXmlCTB102:_TOTVSMessage:_MessageInformation:_Version:Text, ".")[1]
				Else
					lRet    := .F.
					cXmlRet := OemToAnsi(STR0008) //"Versão da mensagem não informada!"
				EndIf
				
				If lRet
					//Recebe Nome do Produto (ex: RM ou PROTHEUS) e guarda na variavel cMarca
					If XmlChildEx( oXmlCTB102:_TOTVSMessage:_MessageInformation:_Product, '_NAME') <> Nil
						cMarca :=  oXmlCTB102:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
					EndIf
					
					//Recebe o codigo da Conta no Cadastro externo e guarda na variavel cValExt
					If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage, '_BUSINESSEVENT') <> Nil
						
						//Apenas verifica se existe o Registro no XXF para saber se é Inclusão, Alteração ou Exclusão
						
						If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage, '_BUSINESSCONTENT') <> Nil
							//Número do lote
							If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_INTERNALID') <> Nil
								cCT2ValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
							EndIf
						EndIf
						
						If Empty(cCT2ValExt)
							If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessEvent, '_IDENTIFICATION') <> Nil
								cCT2ValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_key:Text
							EndIf
						EndIf
						
						//Apenas verifica se existe o Registro no XXF para saber se é Inclusão, Alteração ou Exclusão
						If !Empty(cCT2ValExt)
							aCT2ValInt := C102GetInt(cCT2ValExt, cMarca)
							If aCT2ValInt[1] // Registro encontrado na integração
								cCT2ValInt := aCT2ValInt[3]
							EndIf
						Else
							aAdd(aCT2ValInt,.F.)
						EndIf
						
						//Verifica o tipo de operação a ser realizada, com base no valor da TAG <Event>
						If Upper(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
							//Se o ID do lançamento já estiver cadastrado, é alteração(4), senão, é inclusão (3)
							IF aCT2ValInt[1]
								cData		:= AllTrim(aCT2ValInt[2][3])
								cLote		:= AllTrim(aCT2ValInt[2][4])
								cSubLote	:= AllTrim(aCT2ValInt[2][5])
								cDoc		:= AllTrim(aCT2ValInt[2][6])
								CT2->(dbSetOrder(1))//CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC
								If CT2->(MsSeek(xFilial("CT2") + cData + cLote + cSubLote + cDoc ))
									nOpcExec := 4
								Else
									nOpcExec := 3
								EndIf
							Else
								nOpcExec := 3
							Endif
						ElseIf Upper(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
							//Se o ID do lançamento não estiver cadastrado, retorna erro na exclusão
							IF aCT2ValInt[1]
								nOpcExec := 5
							Else
								lRet    := .F.
								cXmlRet := "ERROEXC001: " + OemToAnsi(STR0003) //"O lançamento a ser excluído não foi encontrado na base Protheus."
							Endif
						Else
							lRet    := .F.
							cXmlRet := OemToAnsi(STR0004) //"O tipo de operação não foi informado corretamente na tag Event."
						EndIf
						
						If lRet
							//Verificação da existência do conteúdo da mensagem de negócio
							If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage, '_BUSINESSCONTENT') <> Nil
								//Número do lote
								If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_BATCHNUMBER') <> Nil
									cLote := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BatchNumber:Text
									nLote := Val(cLote)
									cLote := STRZERO(nLote,TamSX3("CT2_LOTE")[1])
								EndIf
								//Número do sublote
								If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_SUBLOT') <> Nil
									cSubLote := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_SubLot:Text
									nSubLote := Val(cSubLote)
									cSubLote := STRZERO(nSubLote,TamSX3("CT2_SBLOTE")[1])
								EndIf
								//Número do documento
								If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_DOCUMENT') <> Nil
									cDoc := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Document:Text
									nDoc := Val(cDoc)
									cDoc := STRZERO(nDoc,TamSX3("CT2_DOC")[1])
								EndIf
								
								If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_ENTRIES') <> Nil .AND. ;
										XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries, '_ENTRY') <> Nil
									
									//Se for mais de um linha de lançamento, então faz um loop no array de objetos de nós
									If ValType(XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries, '_ENTRY')) == 'A'
										
										For nCount := 1 To Len(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry)
											aAux := {}
											
											Aadd( aAux, { "CT2_FILIAL" ,xFilial("CT2"), Nil })
											//Linha do Lançamento Contábil
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_ITEM') <> Nil
												nSeqLan := Val(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_Item:Text)
																								
												//Pegando o valor da sequencia do lancamento
												IF nOpcExec = 4
													nLinhaTemp := LinhaLanc(StrZero(nSeqLan,nTamLan),cData,cLote,cSubLote,cDoc)
													IF nLinhaTemp == '0'
														Aadd( aAux, { "CT2_LINHA", StrZero(nLinha,nTamLin), Nil })
													Else
														Aadd( aAux, { "CT2_LINHA", nLinhaTemp, Nil })
													EndIf
												Else
													Aadd( aAux, { "CT2_LINHA", StrZero(nLinha,nTamLin), Nil })	
												ENDIF
												
												Aadd( aAux, { "CT2_SEQLAN", StrZero(nSeqLan,nTamLan), Nil })
																								
											EndIf
											//Tipo da Linha do Lançamento Contábil
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_ITEMTYPE') <> Nil
												Aadd( aAux, { "CT2_DC", Val(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_ItemType:Text), Nil })
											EndIf
											//Data do Lançamento Contábil
											If Empty(dDataLanc)
												If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount], '_MOVEMENTDATE') <> Nil
													dDataLanc := stod(StrTran( Left(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_MovementDate:Text,10), '-', '') )
												EndIf
											EndIf
											//Tipo de Saldo a Linha do Lançamento Contábil
											cTpSaldo := ''
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_BALANCETYPE') <> Nil
												cTpSaldo := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_BalanceType:Text
											EndIf
											
											If !Empty(cTpSaldo)
												Aadd( aAux, { "CT2_TPSALDO",cTpSaldo , Nil })
											Else
												Aadd( aAux, { "CT2_TPSALDO",'1' , Nil })
											EndIf
											
											//Valor do Lançamento Contábil
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_ENTRYVALUE') <> Nil
												Aadd( aAux, { "CT2_VALOR", Val(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_EntryValue:Text), Nil })
											EndIf
											
											aXX4Area := XX4->( GetArea() ) // Guardando a área da mensagem posicionada nos lançamentos contabéis
											
											//Moeda da Linha do Lançamento Contábil
											cMoeda := ''
											If FWHasEAI( "CTBA140",,,.T. )
												If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_CURRENCYINTERNALID') <> Nil
													cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CurrencyInternalID:Text
													//Pega a versão da mensagem de integração de moedas em uso
													cMoeVer := MsgUVer( "CURRENCY" , "CTBA140" )
													//Pega o valor interno da moeda recebida
													aMoedaInt := IntMoeInt( cValExt, cMarca, AllTrim(cMoeVer) )
													If aMoedaInt[1]
														cValInt := aMoedaInt[2][3]
														cMoeda := cValInt
													Else
														cXMLRet := aMoedaInt[2]
														lRet := .F.
													Endif
												Endif
											ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_CURRENCYCODE') <> Nil
												cMoeda := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CurrencyCode:Text
												
											EndIf
											
											If !Empty(cMoeda)
												Aadd( aAux, { "CT2_MOEDLC",cMoeda , Nil })
											Else
												Aadd( aAux, { "CT2_MOEDLC",'01' , Nil })
											EndIf
											
											
											//Conta Contábil a Débito da Linha do Lançamento Contábil
											If FWHasEAI( "CTBA020",,,.T. )
												If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_DEBITACCOUNTINTERNALID') <> Nil
													cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_DebitAccountInternalID:Text
													cValInt := Alltrim(GetCtint(cValExt, cMarca))
													
													Aadd( aAux, { "CT2_DEBITO", cValInt , Nil })
												Endif
											ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_DEBITACCOUNTCODE') <> Nil
												Aadd( aAux, { "CT2_DEBITO", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_DebitAccountCode:Text, Nil })
											EndIf
											
											//Conta Contábil a Crédito da Linha do Lançamento Contábil
											If FWHasEAI("CTBA020",,,.T.)
												If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_CREDITACCOUNTINTERNALID') <> Nil
													cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CreditAccountInternalID:Text
													cValInt := Alltrim(GetCtint(cValExt, cMarca))
													
													Aadd( aAux, { "CT2_CREDIT", cValInt , Nil })
												Endif
											ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_CREDITACCOUNTCODE') <> Nil
												Aadd( aAux, { "CT2_CREDIT", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CreditAccountCode:Text, Nil })
											EndIf
											
											//validação para não pegar as informações de item e classe de valor, caso o campo diga que nao e venha da RM.
											IF cMarca = "RM" .and. SuperGetMv("MV_ACENTIN",,.F.)
												nTamAux :=Len(aAux)
												
												IF aAux[nTamAux][1] == "CT2_DEBITO"
													aAceiteDebt := VldPlanoAceite(aAux[nTamAux][2])											
												Else
													IF aAux[nTamAux - 1][1] == "CT2_DEBITO" 
														aAceiteDebt := VldPlanoAceite(aAux[nTamAux - 1][2])
													EndIf
													If aAux[nTamAux][1] == "CT2_CREDIT"
														aAceiteCred := VldPlanoAceite(aAux[nTamAux][2])
													EndIF
												EndIF
											else
												afill(aAceiteDebt,.T.)
												afill(aAceiteCred,.T.)
											EndIf
											
											If aAceiteDebt[3]
												//Tratamento dos centros de custos utilizando ou não a msg MATI070 - Bancos
												If FWHasEAI( "CTBA030",,,.T. )
													//InternalId do Centro de Custo a Débito da Linha do Lançamento Contábil
													If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_COSTCENTERDEBITINTERNALID') <> Nil
														If !Empty(AllTrim(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CostCenterDebitInternalId:Text))
															aRet := IntCusInt(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CostCenterDebitInternalId:Text,cMarca)
															If aRet[1]
																Aadd( aAux, { "CT2_CCD" ,AllTrim(aRet[2][3]),Nil})
															Else
																cXMLRet := aRet[2]
																lRet := .F.
															EndIf
														Endif
													EndIf
												ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_COSTCENTERCODE') <> Nil
													//Centro de Custo a Débito da Linha do Lançamento Contábil
													Aadd( aAux, { "CT2_CCD", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CostCenterCode:Text, Nil })
												EndIf
											EndIf
											
											IF aAceiteCred[3]
												//Tratamento dos centros de custos utilizando ou não a msg CTBA030 - Custos
												If FWHasEAI( "CTBA030",,,.T. )
													//InternalId do Centro de Custo a Débito da Linha do Lançamento Contábil
													If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_COSTCENTERCREDITINTERNALID') <> Nil
														If !Empty(AllTrim(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CostCenterCreditInternalId:Text))		
															aRet := IntCusInt(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CostCenterCreditInternalId:Text,cMarca)
															If aRet[1]
																Aadd( aAux, { "CT2_CCC" ,AllTrim(aRet[2][3]),Nil})
															Else
																cXMLRet := aRet[2]
																lRet := .F.
															EndIf
														Endif
													EndIf
												ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_COSTCENTERCREDITCODE') <> Nil
													//Centro de Custo a Crédito da Linha do Lançamento Contábil
													Aadd( aAux, { "CT2_CCC", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_CostCenterCode:Text, Nil })
												EndIf
											EndIf
											
											If aAceiteDebt[1]
												//Item contábil a debito
												If FWHasEAI("CTBA040",,,.T.)
													If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_ACCOUNTINGITEMDEBITINTERNALID') <> Nil
														cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_AccountingItemDebitInternalId:Text
														aResult := C040GetInt(cValExt, cMarca)
														if aResult[1]
															cValInt := AllTrim(aResult[2,len(aResult[2])]) 													
															Aadd( aAux, { "CT2_ITEMD", cValInt , Nil })
														Else
															cXMLRet := EncodeUTF8("Item contábil não encontrado no de/para. -> " + cValExt)														
															lRet := .F.
														EndIf
													Endif
												ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_ACCOUNTINGITEMDEBITCODE') <> Nil
													Aadd( aAux, { "CT2_ITEMD", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_AccountingItemDebitCode:Text, Nil })
												EndIf
											EndIF
											If aAceiteCred [1]											
												//Item contábil a crédito
												If FWHasEAI("CTBA040",,,.T.)
													If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_ACCOUNTINGITEMCREDITINTERNALID') <> Nil
														cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_AccountingItemCreditInternalId:Text
														aResult := C040GetInt(cValExt, cMarca)
														if aResult[1]
															cValInt := AllTrim(aResult[2,len(aResult[2])])													
															Aadd( aAux, { "CT2_ITEMC", cValInt , Nil })
														Else
															cXMLRet := EncodeUTF8("Item contábil não encontrado no de/para. -> " + cValExt)														
															lRet := .F.
														EndIf
													Endif
												ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_ACCOUNTINGITEMCREDITCODE') <> Nil
													Aadd( aAux, { "CT2_ITEMC", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_AccountingItemCreditCode:Text, Nil })
												EndIf
											EndIf
												
											If aAceiteDebt[2]										
												//Classe de valor a débito
												If FWHasEAI("CTBA060",,,.T.)
													If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_CLASSVALUEDEBITINTERNALID') <> Nil
														cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_ClassValueDebitInternalId:Text
														If C060GetInt(cValExt, cMarca)[1]													
															Aadd( aAux, { "CT2_CLVLDB", C060GetInt(cValExt, cMarca)[2][3] , Nil })
														EndIf
													Endif
												ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_CLASSVALUEDEBITCODE') <> Nil
													Aadd( aAux, { "CT2_CLVLDB", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_ClassValueDebitCode:Text, Nil })
												EndIf
											EndIf
											If aAceiteCred[2]									
												//Classe de valor a crédito
												If FWHasEAI("CTBA060",,,.T.)
													If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_CLASSVALUECREDITINTERNALID') <> Nil
														cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_ClassValueCreditInternalId:Text
														If C060GetInt(cValExt, cMarca)[1]													
															Aadd( aAux, { "CT2_CLVLCR", C060GetInt(cValExt, cMarca)[2][3] , Nil })
														EndIf
													Endif
												ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_CLASSVALUECREDITCODE') <> Nil
													Aadd( aAux, { "CT2_CLVLCR", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_ClassValueCreditCode:Text, Nil })
												EndIf
											EndIf
											
											XX4->( RestArea(aXX4Area) ) // Restaurando a área da mensagem de lançamentos contabéis
											
											aAdd( aAux, { "CT2_ORIGEM", "CTBI102", Nil })
											
											//Histórico da Linha do Lançamento Contábil
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_HISTORYCODE') <> Nil
												Aadd( aAux, { "CT2_HP", oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_HistoryCode:Text, Nil })
											EndIf
											//Complemento do Histórico da Linha do Lançamento Contábil
											
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_COMPLEMENTARYHISTORY') <> Nil
												cHist := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_ComplementaryHistory:Text
												Aadd( aAux, { "CT2_HIST",cHist, Nil })
											EndIf
											
											aAdd(aItens,aAux)
											
											// Cria novas linhas para continuação de historico
											If nOpcExec == 3
												while len(cHist) > nTamHist
													aAux := {}
													
													nLinha++
													nSeqHis++
																										
													cHist := substr(cHist,nTamHist + 1,len(chist))
													
													Aadd( aAux, { "CT2_LINHA", StrZero(nLinha,nTamLin), Nil })
													Aadd( aAux, { "CT2_DC","4", Nil })
													Aadd( aAux, { "CT2_HP","", Nil })
													Aadd( aAux, { "CT2_HIST",cHist, Nil })
													Aadd( aAux, {'CT2_VALOR'  , 0  , NIL})
													
													If !Empty(cMoeda)
														Aadd( aAux, { "CT2_MOEDLC",cMoeda , Nil })
													Else
														Aadd( aAux, { "CT2_MOEDLC",'01' , Nil })
													EndIf
													
													aAdd(aItens,aAux)
																									
												EndDo
												
												nSeqHis:=1
												nSeqLan++
											EndIf
											
											nLinha++
											
											
											//Verifica se a linha de lançamento ta excluída
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount],'_ITEMDELETED') <> Nil
												If !Empty( AllTrim( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_ItemDeleted:Text ) )
													Aadd( aDeletado, oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry[nCount]:_ItemDeleted:Text )
												Else
													aAdd( aDeletado, '2' )
												Endif
											Else
												aAdd( aDeletado, '2' )
											EndIf
										Next nCount
										
									Else //Se for uma única linha de lançamento, pega o valor direto no objeto de nó
										
										aAux := {}
										
										//Filial do Lançamento Contábil
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_BRANCHID') <> Nil
											Aadd( aAux, { "CT2_FILIAL" ,xFilial("CT2"), Nil })
										EndIf
										//Linha do Lançamento Contábil
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_ITEM') <> Nil
											Aadd( aAux, { "CT2_LINHA" ,oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_Item:Text, Nil })
										EndIf
										//Tipo da Linha do Lançamento Contábil
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_ITEMTYPE') <> Nil
											Aadd( aAux, { "CT2_DC" ,Val(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_ItemType:Text), Nil })
										EndIf
										//Data do Lançamento Contábil
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry, '_MOVEMENTDATE') <> Nil
											dDataLanc := stod(StrTran(Left(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_MovementDate:Text,10), '-', '') )
										EndIf
										
										cTpSaldo := ''
										//Tipo de Saldo a Linha do Lançamento Contábil
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_BALANCETYPE') <> Nil
											cTpSaldo := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_BalanceType:Text
										EndIf
										
										If !Empty(cTpSaldo)
											Aadd( aAux, { "CT2_TPSALDO",cTpSaldo , Nil })
										Else
											Aadd( aAux, { "CT2_TPSALDO",'1' , Nil })
										EndIf
																				
										//Valor do Lançamento Contábil
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_ENTRYVALUE') <> Nil
											Aadd( aAux, { "CT2_VALOR" ,Val(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_EntryValue:Text), Nil })
										EndIf
										//Histórico da Linha do Lançamento Contábil
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_HISTORYCODE') <> Nil
											Aadd( aAux, { "CT2_HP" ,oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_HistoryCode:Text, Nil })
										EndIf
										//Complemento do Histórico da Linha do Lançamento Contábil
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_COMPLEMENTARYHISTORY') <> Nil
											Aadd( aAux, { "CT2_HIST" ,oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_ComplementaryHistory:Text, Nil })
										EndIf
										
										aXX4Area := XX4->( GetArea() ) // Guardando a área da mensagem posicionada nos lançamentos contabéis
										
										//Moeda da Linha do Lançamento Contábil
										cMoeda := ""
										If FWHasEAI( "CTBA140",,,.T. )
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_CURRENCYINTERNALID') <> Nil
												cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CurrencyInternalID:Text
												//Pega a versão da mensagem de integração de moedas em uso
												cMoeVer := MsgUVer( "CURRENCY" , "CTBA140" )
												//Pega o valor interno da moeda recebida
												aMoedaInt := IntMoeInt( cValExt, cMarca, AllTrim(cMoeVer) )
												If aMoedaInt[1]
													cValInt := aMoedaInt[2][3]
													cMoeda := cValInt
												Else
													cXMLRet := aMoedaInt[2]
													lRet := .F.
												Endif								
											Endif
										ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_CURRENCYCODE') <> Nil
											cMoeda := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CurrencyCode:Text
										EndIf
										
										If !Empty(cMoeda)
											Aadd( aAux, { "CT2_MOEDLC",cMoeda , Nil })
										Else
											Aadd( aAux, { "CT2_MOEDLC",'01' , Nil })
										EndIf
										
										
										//Conta Contábil a Débito da Linha do Lançamento Contábil
										If FWHasEAI( "CTBA020",,,.T. )
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_DEBITACCOUNTINTERNALID') <> Nil
												cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_DebitAccountInternalID:Text
												cValInt := GetCtint(cValExt, cMarca)
												
												Aadd( aAux, { "CT2_DEBITO", cValInt , Nil })
											Endif
										ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_DEBITACCOUNTCODE') <> Nil
											Aadd( aAux, { "CT2_DEBITO" ,oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_DebitAccountCode:Text, Nil })
										EndIf
										
										//Conta Contábil a Crédito da Linha do Lançamento Contábil
										If FWHasEAI( "CTBA020",,,.T. )
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_CREDITACCOUNTINTERNALID') <> Nil
												cValExt := oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CreditAccountInternalID:Text
												cValInt := GetCtint(cValExt, cMarca)
												
												Aadd( aAux, { "CT2_CREDIT", cValInt , Nil })
											Endif
										ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_CREDITACCOUNTCODE') <> Nil
											Aadd( aAux, { "CT2_CREDIT" ,oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CreditAccountCode:Text, Nil })
										EndIf
										
										//Tratamento dos centros de custos utilizando ou não a msg MATI070 - Bancos
										If FWHasEAI( "CTBA030",,,.T. )
											//InternalId do Centro de Custo a Débito da Linha do Lançamento Contábil
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_COSTCENTERDEBITINTERNALID') <> Nil
												If !Empty(AllTrim(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CostCenterDebitInternalId:Text))
													aRet := IntCusInt(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CostCenterDebitInternalId:Text,cMarca)
														If aRet[1]
															Aadd( aAux, { "CT2_CCD" ,AllTrim(aRet[2][3]),Nil})
														Else
															cXMLRet := aRet[2]
															lRet := .F.
														EndIf
												Endif
											EndIf
										ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_COSTCENTERCODE') <> Nil
											//Centro de Custo a Débito da Linha do Lançamento Contábil
											Aadd( aAux, { "CT2_CCD" ,oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CostCenterCode:Text, Nil })
										EndIf
										
										//Tratamento dos centros de custos utilizando ou não a msg CTBA030 - Custos
										If FWHasEAI( "CTBA030",,,.T. )
											//InternalId do Centro de Custo a Crédito da Linha do Lançamento Contábil
											If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_COSTCENTERCREDITINTERNALID') <> Nil
												If !Empty(AllTrim(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CostCenterCreditInternalId:Text))
													aRet := IntCusInt(oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CostCenterCreditInternalId:Text,cMarca)
														If aRet[1]
															Aadd( aAux, { "CT2_CCC" ,AllTrim(aRet[2][3]),Nil})
														Else
															cXMLRet := aRet[2]
															lRet := .F.
														EndIf
												Endif
											EndIf
										ElseIf XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_COSTCENTERCREDITCODE') <> Nil
											//Centro de Custo a Crédito da Linha do Lançamento Contábil
											Aadd( aAux, { "CT2_CCC" ,oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_CostCenterCode:Text, Nil })
										EndIf
										
										XX4->( RestArea(aXX4Area) ) // Restaurando a área da mensagem de lançamentos contabéis
										
										aAdd( aAux, { "CT2_ORIGEM" , "CTBI102", Nil })
										
										aAdd(aItens,aAux)
										
										//Verifica se a linha de lançamento ta excluída
										If XmlChildEx( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry,'_ITEMDELETED') <> Nil
											If !Empty( AllTrim( oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_ItemDeleted:Text ) )
												Aadd( aDeletado, oXmlCTB102:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Entries:_Entry:_ItemDeleted:Text )
											Else
												aAdd( aDeletado, '2' )
											Endif
										Else
											aAdd( aDeletado, '2' )
										EndIf
									Endif
									
								Endif
								
								//Se for inclusão e o lote/sublote/doc não foram informados, verifica qual é o próximo documento
								//disponível do lote para efetuar os lançamentos contabéis.
								If nOpcExec == 3
									//Garante que o cModulo está definido como CTB para poder pegar o lote correto da X5,
									//caso o lote esteja vazio e depois volta o cModulo para o que era antes para evitar problemas
									//(o cModulo pode estar com um valor diferente quando a rotina é chamada pelo EAI)
									cModulo  := "CTB"
									CTF_LOCK := 0
									C050Next(dDataLanc,@cLote,@cSubLote,@cDoc,,,,@CTF_LOCK,nOpcExec,1)
									//Exclusão ou Alteração
								ElseIf nOpcExec == 5 .OR. nOpcExec == 4
									
									dDataLanc := StoD(aCT2ValInt[2][3])
									cLote		:= AllTrim(aCT2ValInt[2][4])
									cSubLote	:= AllTrim(aCT2ValInt[2][5])
									cDoc		:= AllTrim(aCT2ValInt[2][6])
									aAreaCTF := getArea()
									dbSelectArea("CTF")
									dbSetOrder(1)
									If CTF->(msSeek(xFilial("CTF")+Dtos(dDataLanc)+cLote+cSubLote+cDoc))
										CtbDestrava(CTF->CTF_DATA,CTF->CTF_LOTE,CTF->CTF_SBLOTE,CTF->CTF_DOC,CTF->(recno()))
									Endif
									RestARea(aAreaCTF)
									
								EndIf
								
								aadd(aCab, {'DDATALANC' 	, dDataLanc               , NIL})
								aadd(aCab, {'CLOTE' 		, cLote					    , NIL})
								aadd(aCab, {'CSUBLOTE' 	, cSubLote					, NIL})
								aadd(aCab, {'CDOC' 		, cDoc						, NIL})
								
								If nOpcExec == 3 .OR. nOpcExec == 5 .OR. nOpcExec == 4
									//Se for exclusão, zera o aItens
									If  nOpcExec == 5
										aItens := {}
									ElseIf nOpcExec == 4
										
										aAreaCT2 := CT2->(GetArea())
										CT2->(dbSetOrder(1)) // CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC
										For nCount := 1 To Len( aItens )
											//Se a linha de lançamento recebida já exitir na base, altera os valores ou excluí a linha
											nPosLin := aScan( aItens[nCount], { |x| Alltrim(x[1]) == "CT2_LINHA" } )
											If nPosLin > 0
												cLinha := aItens[nCount][nPosLin][2]
												//Se a linha já existir, marca para alteração
												If CT2->(MsSeek( xFilial("CT2") +  DTOS(dDataLanc) + cLote + cSubLote + cDoc + cLinha))
													AADD(aItens[nCount] , { 'LINPOS','CT2_LINHA',cLinha } )
													
													//Verifica se a linha de lançamento foi excluída
													If aDeletado[nCount] == "1"
														AADD(aItens[nCount] ,{"AUTDELETA","S",NIL})
													EndIf
												EndIf
											Endif
										Next nCount
										
										RestArea(aAreaCT2)
									Endif
								Endif
								
								If lRet	
									MSExecAuto({|x, y, z| CTBA102(x, y, z)}, aCab, aItens, nOpcExec)
								EndIf	
							EndIf
							
							If lRet
								If lMsErroAuto
									aErroAuto := GetAutoGRLog()
									For nCount := 1 To Len(aErroAuto)
										cLogErro += aErroAuto[nCount]
									Next nCount
									// Monta XML de Erro de execução da rotina automatica.
									lRet := .F.
									cXMLRet := _noTags(cLogErro)
								Else
									If nOpcExec != 5 //Se o evento é diferente de delete
										//Grava o registro na tabela XXF (de/para)
										cCT2ValInt := C102MntInt( cFilAnt, DTOS(dDataLanc) ,cLote, cSubLote, cDoc )
										CFGA070Mnt( cMarca, "CT2", "CT2_DOC", cCT2ValExt, cCT2ValInt, .F. )
										
										//Monta xml com status do processamento da rotina automatica OK.
										cXMLRet := "<ListOfInternalId>"
										cXMLRet +=     "<InternalId>"
										cXMLRet +=         "<Name>AccountingEntryInternalId</Name>"
										cXMLRet +=         "<Origin>" + cCT2ValExt + "</Origin>" // Valor recebido na tag
										cXMLRet +=         "<Destination>" + cCT2ValInt + "</Destination>" // Valor XXF gerado
										cXMLRet +=     "</InternalId>"
										cXMLRet += "</ListOfInternalId>"	
										
									Else
										//Exclui o registro na tabela XXF (de/para)
										CFGA070Mnt( cMarca, "CT2", "CT2_DOC", cCT2ValExt, cCT2ValInt, .T. )
									Endif
									
								EndIf
							EndIf
						EndIf
					Endif
				EndIf
			Endif
		EndIf
	
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
		oXmlCTB102 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
		// Se não houve erros na resposta
		If Upper(oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == "OK"
			if	Type("oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_Event:Text") == "U" .Or. ;
				Upper(oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_Event:Text) == "UPSERT"				
				// Verifica se a marca foi informada
				If Type("oXmlCTB102:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. ;
						!Empty(oXmlCTB102:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
				
					cMarca := oXmlCTB102:_TOTVSMessage:_MessageInformation:_Product:_name:Text
				Else
					lRet    := .F.
					cXmlRet := STR0001 + "|" // "Erro no retorno. O Product é obrigatório!"
				EndIf
				
				If lRet
					// Se não for array e existir, transforma a estrutura em array
					cTipoNo := Type("oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId")
					If cTipoNo <> "U" .And. cTipoNo <> "A"
						// Transforma em array
						XmlNode2Arr(oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId, "_InternalId")
						
						// Verifica se o código interno foi informado
						If Type("oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text") != "U" .And. ;
								!Empty(oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text)
						
							cValInt := oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text
						Else
							lRet    := .F.
							cXmlRet := STR0002 // "Erro no retorno. O OriginalInternalId é obrigatório!"
						EndIf
						
						If lRet
							// Verifica se o código externo foi informado
							If Type("oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text") != "U" .And. ;
									!Empty(oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text)
							
								cValExt := oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text
							Else
								lRet    := .F.
								cXmlRet := STR0002 //"Erro no retorno. O DestinationInternalId é obrigatório"
							EndIf
							
							If lRet
								//Obtém a mensagem original enviada
								If Type("oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text") != "U" .And. !Empty(oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text)
									cXmlAux := oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text
								Else
									lRet := .F.
									cXmlRet := OemToAnsi(STR0005) //"Conteúdo do MessageContent inválido ou vazio!"
								EndIf
								
								If lRet
									oXmlAux := XmlParser(cXmlAux, "_", @cErroXml, @cWarnXml)
									If oXmlAux != Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
										
										If Upper(oXmlAux:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
											//Insere / Atualiza o registro na tabela XXF (de/para)
											CFGA070Mnt(cMarca, "CT2", "CT2_DOC", cValExt, cValInt, .F.)
										Else
											lRet := .F.
											cXmlRet := OemToAnsi(STR0006) //"Evento do retorno inválido!"
										EndIf
									Else
										lRet := .F.
										cXmlRet := OemToAnsi(STR0007) //"Erro no parser do retorno!"
									Endif
								Endif
	
							Endif
							
						Endif
					EndIf
				Endif
			EndIf
		Else
			// Se não for array
			If Type("oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message") != "A"
				// Transforma em array
				XmlNode2Arr(oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
			EndIf
			
			// Percorre o array para obter os erros gerados
			For nCount := 1 To Len(oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
				cError := oXmlCTB102:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nCount]:Text + "|"
			Next nCount
			
			lRet    := .F.
			cXmlRet := cError
		EndIf
	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS // Informação das versões compatíveis com a mensagem única.
		cXMLRet := '2.000'
	EndIf

EndIf

cXmlRet := EncodeUTF8( cXmlRet )

cModulo := cModuloAnt
CT2->(RestArea(aCT2Area))

Return { lRet, cXmlRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} C102MntInt
Recebe um registro no Protheus e gera o InternalId deste registro

@param		cFil	Filial do Registro
@param		cCod	Codigo de Identificação do Movimento Financeiro

@author	marylly.araujo
@version	MP11.90
@since		12/11/13
@return	cRetorno - Retorna o InternalId do registro
@sample	exemplo de retorno - {'Empresa'|'xFilial'|'DataLanc'|'Lote'|'Sublote'|'Documento'}
								//		01		02				03			04		05			06				
/*/			
//-------------------------------------------------------------------
Function C102MntInt(cIntFil,dData,cLote,cSubLote,cDoc)
Local cRetCode	:= ''
Default cIntFil	:= xFilial('CT2')

cIntFil	:= xFilial("CT2",cIntFil)

cRetCode	:= cEmpAnt + '|' + RTrim(cIntFil) + '|' + RTrim(dData) + '|' + RTrim(cLote)  + '|' + RTrim(cSubLote) + '|' + RTrim(cDoc)

Return cRetCode

//-------------------------------------------------------------------
/*/{Protheus.doc} C102GetInt
Recebe um codigo, busca seu InternalId e faz a quebra da chave

@param		cCodigo InternalID recebido na mensagem.
@param		cMarca	Produto que enviou a mensagem

@author	marylly.araujo
@version	MP11.90
@since		12/11/13
@return	aRetorno Array contendo os campos da chave primaria da natureza e o seu internalid.
@sample	exemplo de retorno - {.T., {'Empresa', 'xFilial', 'Codigo' },InternalId}
/*/										//   01          02         03         
//-------------------------------------------------------------------
Function C102GetInt(cCodigo, cMarca)
Local cValInt		:= ''
Local aRetorno	:= {}
Local aAux			:= {}
Local nX			:= 0
Local aCampos		:= {cEmpAnt,'CT2_FILIAL','CT2_DATA','CT2_LOTE','CT2_SBLOTE','CT2_DOC'}

cValInt := CFGA070Int(cMarca, 'CT2', 'CT2_DOC', cCodigo)
If !Empty(cValInt)
	aAux := Separa(cValInt,'|')
	
	aAdd(aRetorno, .T. )
	aAdd(aRetorno, aAux )
	aAdd(aRetorno, cValInt )
	
	aRetorno[2][1] := Padr(aRetorno[2][1],Len(cEmpAnt))
	
	For nX :=2 to 	Len(aRetorno[2]) //corrigindo  o tamanho dos campos
		aRetorno[2][nX] := Padr(aRetorno[2][nX],TamSX3(aCampos[nx])[1])
	Next nX
Else
	aAdd(aRetorno,.F.)
EndIf

Return aRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCtInt
Busca o código interno da conta contábil, com base no código externo recebido

@param		cValExt Valor externo recebido na mensagem.
@param		cMarca	Produto que enviou a mensagem

@author	Pedro Alencar
@version	MP11.90
@since		17/03/14
@return	cRet Código da Conta interna
/*/										//   01          02         03         
//-------------------------------------------------------------------
Static Function GetCtInt(cValExt, cMarca)
	Local cRet := ""
	Local aValInt := {}
	
	cRet := CFGA070INT( cMarca, "CT1" , "CT1_CONTA", cValExt )
												
	//Retira PIPES utilizados na InternalID
   	If !Empty(cRet) .AND. "|" $ cRet
   		aValInt := Separa(cRet,"|")
   		
	   	If Len(aValInt) > 2
			cRet := aValInt[3]
		EndIf	
   	EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MsgUVer(cMensagem,cRotina)
Função que verifica a versão de uma mensagem única cadastrada no adapter EAI
		
@param	cMensagem Nome da Mensagem única a ser pesquisada
@param cRotina	 Rotina que possui a IntegDef da Mensagem Unica
@return cVersion Versão da mensagem única cadastrada no Configurador.
	
@author Pedro Alencar
@version P11
@since	18/03/2014											
/*/
//-------------------------------------------------------------------
Static Function MsgUVer(cMensagem,cRotina)
	Local aArea:= GetArea()
	Local aAreaXX4:={}
	Local cVersion:='1.000'
	
	If FindFunction("GETROTINTEG") 
		dbSelectArea('XX4')
		aAreaXX4 := XX4->( GetArea() )
		XX4->( dbSetOrder(1) )
		
		cRotina := Padr( Upper(cRotina), Len(XX4_ROTINA) )		
		If XX4->( MsSeek( Xfilial('XX4') + cRotina + PADR( Upper(cMensagem), Len(XX4_MODEL) ) ) )
			If  XX4->( FieldPos('XX4_SNDVER') ) > 0 .AND. !Empty( XX4->XX4_SNDVER )
				cVersion := XX4->XX4_SNDVER
			Endif
		Endif
		XX4->( RestArea(aAreaXX4) )
	Endif
	
	RestArea(aArea)
Return cVersion


//-------------------------------------------------------------------
/*/{Protheus.doc} VldPlanoAceite(cCodplan)
função ira verificar se o plano de contas utilizado permite o uso de item e classe de valor
		
@param	cMensagem Nome da Mensagem única a ser pesquisada
@return	lAceiteItem - se o Item pode ser usado
@return	lAceiteClasse - se a Classe pode ser usada
	
@author Caio Quiqueto
@version P11
@since	20/08/2015										
/*/
//-------------------------------------------------------------------

Static function VldPlanoAceite(cCodplan)
local lAceiteItem 	:= .F.
local lAceiteClasse	:= .F.
local lAceiteCentro	:= .F.
Local aArea:= GetArea()

	DbSelectArea("CT1")
	
	CT1->(dbSetOrder(1))
	
	If CT1->(dbSeek(xFilial("CT1")+ cCodplan))
		lAceiteItem := CT1->(CT1_ACITEM) == "1"
		lAceiteClasse := CT1->(CT1_ACCLVL) == "1"
		lAceiteCentro := CT1->(CT1_ACCUST) == "1"
	EndIf


RestArea(aArea)
return {lAceiteItem,lAceiteClasse,lAceiteCentro}


//-------------------------------------------------------------------
/*/{Protheus.doc} LinhaLanc(cSeqLan,cData,cLote,cSubLote,cDoc)
função ira verificar se o plano de contas utilizado permite o uso de item e classe de valor
		
@param	cMensagem Nome da Mensagem única a ser pesquisada
@return	lAceiteItem - se o Item pode ser usado
@return	lAceiteClasse - se a Classe pode ser usada
	
@author Caio Quiqueto
@version P11
@since	20/08/2015										
/*/
//-------------------------------------------------------------------

Static function LinhaLanc(cSeqLan,cData,cLote,cSubLote,cDoc)
Local aArea := Getarea()
Local cLinha:= ''
	
	DbSelectArea("CT2")
	
	CT2->(dbSetOrder(10))
	
	If CT2->(MsSeek(xFilial("CT2") + cData + cLote + cSubLote + cDoc +  cSeqLan))
		cLinha := CT2->CT2_LINHA
	ELSE
		cLinha := '0'
	EndIf

RestArea(aArea)
Return cLinha