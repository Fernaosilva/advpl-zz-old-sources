#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "TMSI360.CH"
#INCLUDE "FWMVCDEF.CH"

Static cFil360 	:= ""		// Recebe a Filial da Ocorrencia do TMSA360
Static cReg360 	:= ""		// Recebe o numero da Ocorrencia do TMSA360
Static nPosDtOco	:= 0	// Recebe a posição da data da ocorrencia
Static nPosHrOco	:= 0	// Recebe a posição da hora da ocorrencia
Static nPosTpOco	:= 0	// Recebe a posição do tipo de ocorrencia
Static nPosMotiv	:= 0	// Recebe a posição do motivo
Static nPosFilDoc	:= 0	// Recebe a posição da filial do documento
Static nPosDoc 		:= 0	// Recebe a posição do documento
Static nPosSerDoc	:= 0	// Recebe a posição da serie do documento
Static nPosQtdVol	:= 0	// Recebe a posição da quantidade de volume
Static nPosPesOco	:= 0	// Recebe a posição do peso
Static nPosFilTra	:= 0	// Recebe a posição da filial da viagem de transferencia
Static nPosVgmTra	:= 0	// Recebe a posição da viagem de transferencia
Static nPosRecebe	:= 0	// Recebe a posição do campo Recebido por
Static nPosDtChg	:= 0	// Recebe a posição da data de chegada
Static nPosHrChg	:= 0	// Recebe a posição da hora de chegada
Static nPosDtSai	:= 0	// Recebe a posição da data se saida
Static nPosHrSai	:= 0	// Recebe a posição da hora de saida
Static nPosKmChg	:= 0    // Recebe a posição do Km de chegada
Static nPosLnQtd	:= 0	// Recebe a Posição da linha da quantidade da nota no array aNFAvaria

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSI360
Função de Recebimento de apontamento de ocorrências.

@class
@author	Paulo Henrique Corrêa Cardoso	
@version	1.0
@since		21/05/2015
@return	{lRet, cXMLRet}
@Param		cXML, nTypeTrans: Tipo de transação Envio-Recebimento, cTypeMessa: 	Tipo da mensagem.
@sample

/*/
//-------------------------------------------------------------------
Function TMSI360( cXML, nTypeTrans, cTypeMessa )

	Local lRet     		:= .T.			// Recebe o Retorno
	Local cXMLRet  		:= ""			// Recebe o XML de Retorno
	Local cError		:= ""			// Recebe o Erro
	Local cWarning 		:= ""			// Recebe o Aviso
	Local cEvent		:= "upsert"	// Recebe o Evento
	Local aArea			:= GetArea()	// Recebe a Area ativa
	Local cFilOri		:= ""			// Recebe a Filial de Origem
	Local cViagem		:= ""			// Recebe a Viagem
	Local cFilDoc		:= ""			// Recebe a Filial do Documento
	Local cDoc			:= ""			// Recebe o Numero do Documento
	Local cSerDoc		:= ""			// Recebe a serie do documento
	Local cNumNf		:= ""			// Recebe o numero da NF
	Local cCgc			:= ""			// Recebe o CGC do Cliente Remetente
	Local cProduto		:= ""			// Recebe o código do produto
	Local cSerNf		:= ""			// Recebe a Serie da NF
	Local oBusCont		:= NIL			// Recebe o Obejeto BusinessContent
	Local oBusMess	 	:= NIL			// Recebe o Obejeto BusinessMessage
	Local lErro		 	:= .F.			// Recebe se houve erro
	Local oXml 			:= Nil			// Recebe o Objeto do XML
	Local oBusNFs		:= NIL			// Recebe o Objeto de NFs
	Local cCliRem		:= ""			// Recebe o Cliete Remetente
	Local cLojRem		:= ""			// Recebe a Loja do Cliente Remetente
	Local cLote 		:= ""			// Recebe o Lote
	Local nCntNf		:= 0			// Recebe o Contador das NFs
	Local nCount		:= 0			// Recebe o Contador
	Local cRegOcorr		:= ""			// Recebe o Codigo do Registro de Ocorrencia
	Local cCodOcorr		:= ""			// Recebe o Codigo da Ocorrencia
	Local oBusItem		:= NIL			// Recebe o Objeto de Item
	Local nCntItem		:= 0			// Recebe o contador de itens
	Local cFilNFC		:= ""			// Recebe a Filial da Nota
	Local cQuery		:= ""			// Recebe a Query
	Local cAliasQry		:= ""			// Recebe o Alias Temporario
	Local cDtTmOcor		:= ""			// Recebe a String Data e Hora da Ocorrencia
	Local dDatOcorr     := STOD("//")	// Recebe a Data de Ocorrencia
	Local cHorOcorr     := ""			// Recebe a Hora de Ocorrencia
	Local cMotivo       := ""			// Recebe o motivo da ocorrencia
	Local nQtdVolOcr    := 0 			// Recebe a Quantidade de volume da ocorrência
	Local nPeso         := 0			// Recebe o Peso da Ocorrencia
	Local cFilViaTra    := ""			// Recebe a Filial da Viagem de Transferencia
	Local cViaTranf     := ""			// Recebe a Viagem de Transferencia
	Local cDtTmChg      := ""			// Recebe a String Data e Hora de chegada
	Local dDatChg       := STOD("//")	// Recebe a Data de Chegada
	Local cHorChg       := ""			// Recebe a hora de chegada
	Local cDtTmSai      := ""			// Recebe a String Data e Hora de Saida
	Local dDatSai       := STOD("//")	// Recebe a data de saida
	Local cHorSai       := ""			// Recebe a hora de Saida
	Local nKmChg        := 0			// Recebe a Km de Chegada
	Local aItensNf      := {}			// Recebe os Itens da Nota para a chamada automatica do TMSA360
	Local aNfSer        := {}			// Recebe as Nota e series para a chamada automatica do TMSA360
	Local nQtdVolNf     := 0			// Recebe a quantidade de volume da nota
	Local aNotas        := {}			// Recebe as Notas
	Local aItem         := {}			// Recebe o item da Ocorrencia
	Local aItens        := {}			// Recebe os Itens da Ocorrencia
	Local aCab          := {}			// Recebe o Cabecalho da Ocorrencia
	Local cErroAuto     := ""			// Recebe o erro da rotina automatica
	Local cRecebPor		:= ""			// Recebe o Campo recebido Por
	Local cLinOco		:= ""
	Local nCntAvar		:= 0			// Recebe o contador do array de avarias
	Local nSeek			:= 0
		
	Local aIdProd		:= {}
	Local aIdPrdItem	:= {}
	Local cTpIdPd		:= ""
	Local cDetalhe		:= ""
	Local cbkpModulo	:= cModulo
	Local nbkpModulo	:= nModulo
	
	Private lMSErroAuto := .F.			// Recebe se houve erro na rotina automatica
	Default cXML		:= ""			// Recebe o XML
	Default nTypeTrans  := 0			// Recebe o Tipo de Transação
	Default cTypeMessa  := ""			// Recebe o Tipo de Mensagem
		
	cModulo := "TMS" 
	nModulo := 43
	
	If nTypeTrans == TRANS_RECEIVE
	
		If cTypeMessa == EAI_MESSAGE_BUSINESS
		
			// Parsea o XML
			oXml := XmlParser(cXml, "_", @cError, @cWarning)
			If oXml <> Nil .AND. Empty(cError) .AND. Empty(cWarning)
			
				oBusMess := XmlChildEx( oXml:_TOTVSMessage, '_BUSINESSMESSAGE' )
				If oBusMess <> Nil
				
					oBusCont :=  XmlChildEx( oBusMess, '_BUSINESSCONTENT' )
					If  oBusCont <> Nil
					
						// Recebe o Evento 
						If XmlChildEx( oBusMess, "_BUSINESSEVENT" ) # NIL
							If  XmlChildEx( oBusMess:_BusinessEvent, "_EVENT" ) # NIL
								cEvent := Upper(oBusMess:_BusinessEvent:_Event:Text)
							Else
								lErro := .T.
							EndIf
						Else
							lErro := .T.
						EndIf
					
							
						// Recebe o Codigo do Registro de Ocorrencia
						If !lErro .AND. XmlChildEx( oBusCont, "_CODOFREGOCCURRENCE" ) # NIL
							cRegOcorr := PadR(oBusCont:_CodOfRegOccurrence:Text, TamSX3("DTC_NUMNFC")[1])  //--> Definir Tamanho
						EndIf
					
						//--- Viagem ------------------------------------------------------------------------
						// Recebe a Filial de Origem
						If !lErro .AND.  XmlChildEx( oBusCont, "_BRANCHOFORIGIN" ) # NIL
							cFilOri := PadR(oBusCont:_BranchOfOrigin:Text, TamSX3("DTQ_FILORI")[1])
						EndIf
					
						// Recebe a Viagem
						If !lErro .AND.  XmlChildEx( oBusCont, "_NUMBEROFTRIP" ) # NIL
							cViagem := PadR(oBusCont:_NumberOfTrip:Text, TamSX3("DTQ_VIAGEM")[1])
						EndIf

						//----------------------------------------------------------------------------------

						// Verifica os Itens	
						If XmlChildEx( oBusCont, "_LISTOFITEMS" ) # NIL
			
							// Transforma o Objeto Items em Array
							If 	XmlChildEx( oBusCont:_ListOfItems, "_ITEM" ) # NIL
							
								If ValType(oBusCont:_ListOfItems:_Item) <> "A"
									XmlNode2Arr(oBusCont:_ListOfItems:_Item, "_ITEM")
								EndIf
							
								// Varre os Itens
								For nCntItem := 1 To Len(oBusCont:_ListOfItems:_Item)
													
									// Salva o Obj Item
									oBusItem := oBusCont:_ListOfItems:_Item[nCntItem]
								
									// Recebe a Data e Hora da Ocorrencia
									If !lErro .AND. XmlChildEx( oBusItem, "_OCCURRENCEDATETIME" ) # NIL
									
										cDtTmOcor := PadR(oBusItem:_OccurrenceDateTime:Text, Len("yyyyMMdd-hh:mm"))
									
										//Formato o conteudo 
										dDatOcorr := STOD(SUBSTR(cDtTmOcor,1,8))
										cHorOcorr := StrTran( SUBSTR(cDtTmOcor,10,5) ,":","")
									Else
										dDatOcorr := dDataBase
										cHorOcorr := StrTran( SUBSTR( TIME(), 1, 5) ,":","")
									EndIf
						
								
									// Recebe o Codigo da Ocorrencia
									If !lErro .AND. XmlChildEx( oBusItem, "_CODEOFOCCURRENCE" ) # NIL
										cCodOcorr := PadR(oBusItem:_CodeOfOccurrence:Text, TamSX3("DUA_CODOCO")[1])
									Else
										lErro := .T.
									EndIf
								
									// Recebe o Motivo
									If !lErro .AND. XmlChildEx( oBusItem, "_MOTIVE" ) # NIL
										cMotivo := PadR(oBusItem:_Motive:Text, TamSX3("DUA_MOTIVO")[1])
									EndIf
								
									//--- Documento --------------------------------------------------------------------
									// Recebe a Filial do documento
									If !lErro .AND.  XmlChildEx( oBusItem, "_BRANCHOFDOCUMENT" ) # NIL
										cFilDoc := PadR(oBusItem:_BranchOfDocument:Text, TamSX3("DUD_FILDOC")[1])
									EndIf
								
									// Recebe o Documento 
									If !lErro .AND.  XmlChildEx( oBusItem, "_NUMBEROFDOCUMENT" ) # NIL
										cDoc := PadR(oBusItem:_NumberOfDocument:Text, TamSX3("DUD_DOC")[1])
									EndIf
								
									// Recebe a Serie do Documento 
									If !lErro .AND.  XmlChildEx( oBusItem, "_SERIESOFDOCUMENT" ) # NIL
										cSerDoc := PadR(oBusItem:_SeriesOfDocument:Text, TamSX3("DUD_SERIE")[1])
									EndIf
									//----------------------------------------------------------------------------------
								
									// Recebe a Quantidade de Volumes da Ocorrencia
									If !lErro .AND. XmlChildEx( oBusItem, "_QTDOFVOLUMESOCCURRENCE" ) # NIL
										nQtdVolOcr := Val(PadR(oBusItem:_QtdOfVolumesOccurrence:Text, TamSX3("DUA_QTDOCO")[1]))
									Else
										lErro := .T.
									EndIf
								
									// Recebe o Peso da Ocorrencia
									If !lErro .AND. XmlChildEx( oBusItem, "_WEIGHTOFOCCURRENCE" ) # NIL
										nPeso := Val( PadR(oBusItem:_WeightOfOccurrence:Text, TamSX3("DUA_PESOCO")[1]) )
									EndIf
								
									// Recebe a Filial da Viagem de Transferencia
									If !lErro .AND. XmlChildEx( oBusItem, "_BRANCHOFTRIPTRANSFER" ) # NIL
										cFilViaTra := PadR(oBusItem:_BranchOfTripTransfer:Text, TamSX3("DUA_FILVTR")[1])
									EndIf
								
									// Recebe o Codigo da Viagem de Transferencia
									If !lErro .AND. XmlChildEx( oBusItem, "_NUMBEROFTRIPTRANSFER" ) # NIL
										cViaTranf := PadR(oBusItem:_NumberOfTripTransfer:Text, TamSX3("DUA_NUMVTR")[1])
									EndIf
								
									// Recebe o campo Recebido Por
									If !lErro .AND. XmlChildEx( oBusItem, "_RECEIVEDBY" ) # NIL
										cRecebPor := Val(PadR(oBusItem:_ReceivedBy:Text, TamSX3("DUA_RECEBE")[1]))
									EndIf
								
									// Recebe a Data e Hora de Chegada
									If !lErro .AND. XmlChildEx( oBusItem, "_ARRIVALDATETIME" ) # NIL
										cDtTmChg := PadR(oBusItem:_ArrivalDateTime:Text, Len("yyyyMMdd-hh:mm"))
									
										//Formato o conteudo 
										dDatChg := STOD(SUBSTR(cDtTmChg,1,8))
										cHorChg := StrTran( SUBSTR(cDtTmChg,10,5) ,":","")
									EndIf
								
									// Recebe a Data e Hora de Saida
									If !lErro .AND. XmlChildEx( oBusItem, "_DEPARTUREDATETIME" ) # NIL
										cDtTmSai := PadR(oBusItem:_DepartureDateTime:Text, Len("yyyyMMdd-hh:mm"))
									
										//Formato o conteudo 
										dDatSai := STOD(SUBSTR(cDtTmSai,1,8))
										cHorSai := StrTran( SUBSTR(cDtTmSai,10,5) ,":","")
									EndIf
								
									// Recebe o KM de Chegada
									If !lErro .AND. XmlChildEx( oBusItem, "_KMARRIVAL" ) # NIL
										nKmChg := Val(PadR(oBusItem:_KmArrival:Text, TamSX3("DUA_ODOCHG")[1]))
									EndIf
								
								
									//--- NF ---------------------------------------------------------------------------
									
									// Verifica as Notas
									If !lErro .AND. XmlChildEx( oBusItem, "_LISTOFNF" ) # NIL
						
										// Transforma o Objeto de Notas em Array
										If 	XmlChildEx( oBusItem:_ListOfNF, "_NF" ) # NIL
										
											If ValType(oBusItem:_ListOfNF:_NF) <> "A"
												XmlNode2Arr(oBusItem:_ListOfNF:_NF, "_NF")
											EndIf
										
											aItensNf 	:= {}
											aNfSer 		:= {}
											aIdPrdItem 	:= {}
		
											// Varre as Notas
											For nCntNf := 1 To Len(oBusItem:_ListOfNF:_NF)
											
												// Salva o Obj de Notas
												oBusNfs := oBusItem:_ListOfNF:_NF[nCntNf]
								
								
												// Recebe a Filial da Nota
												If !lErro .AND. XmlChildEx( oBusNfs, "_BRANCHOFNFC" ) # NIL
													cFilNFC := PadR(oBusNfs:_BranchOfNFC:Text, TamSX3("DTC_FILORI")[1])
												Else
													cFilNFC := Space( TamSX3("DTC_FILORI")[1])
												EndIf
											
												// Recebe o Numero da Nota
												If !lErro .AND. XmlChildEx( oBusNfs, "_DOCCUSTOMER" ) # NIL
													cNumNF := PadR(oBusNfs:_DocCustomer:Text, TamSX3("DTC_NUMNFC")[1])
												Else
													cNumNF := Space(TamSX3("DTC_NUMNFC")[1])
												EndIf
											
												// Recebe a Serie da Nota
												If !lErro .AND. XmlChildEx( oBusNfs, "_SERIESCUSTOMERDOC" ) # NIL
													cSerNf := PadR(oBusNfs:_SeriesCustomerDoc:Text, TamSX3("DTC_SERNFC")[1])
												Else
													cSerNf := Space(TamSX3("DTC_SERNFC")[1])
												EndIf
											
												// Recebe o Produto
												If !lErro .AND.  XmlChildEx( oBusNfs, "_PRODUCT" ) # NIL
													cProduto := PadR(oBusNfs:_Product:Text, TamSX3("DTC_CODPRO")[1])
												Else
													cProduto := Space(TamSX3("DTC_CODPRO")[1])
												EndIf
											
												// Recebe o CGC
												If !lErro .AND. XmlChildEx( oBusNfs, "_CGC" ) # NIL
													cCgc := PadR(oBusNfs:_CGC:Text, TamSX3("A1_CGC")[1])
												Else
													cCgc := Space(TamSX3("A1_CGC")[1])
												EndIf
											
												// Recebe a Quantidade de Volumes da Nota
												If !lErro .AND. XmlChildEx( oBusNfs, "_QTDOFVOLUMESNF" ) # NIL
													nQtdVolNf := Val(oBusNfs:_QtdOfVolumesNf:Text)
												Else
													nQtdVolNf := 0
												EndIf
																		
												//----------------------------------------------------------------------------------
								
												//Calcula o Peso caso o mesmo esteja zerado
												If Empty(nPeso).AND. !Empty(cFilDoc).AND. !Empty(cDoc) .AND. !Empty(cSerDoc)
													
													dbSelectArea("DT6")
													DT6->(dbSetOrder(1))
													
													If DT6->( dbSeek(FwxFilial("DT6") + cFilDoc + cDoc + cSerDoc))
														nPeso := (DT6->DT6_PESO / DT6_QTDVOL) * nQtdVolOcr
													EndIf
													
												EndIf
												
												// Preenche os dados da Nota
												If !(Empty(cCgc) .OR. Empty(cNumNF) .OR. Empty(cFilNFC) .OR. Empty(cSerNf) .OR. Empty(cProduto) )
							
													cCliRem	:= Posicione("SA1",3,FWxFilial("SA1") + cCgc , "A1_COD")
													cLojRem	:= Posicione("SA1",3,FWxFilial("SA1") + cCgc , "A1_LOJA")
																								
													dbSelectArea("DTC")
													DTC->( dbSetOrder(2) )
													If DTC->( dbSeek(FwxFilial("DTC") + cNumNF + cSerNf + cCliRem + cLojRem + cProduto + cFilNFC  ) )
												
														cLote 	:= DTC->DTC_LOTNFC
													
														AAdd(aItensNf,{cNumNF,cSerNf,DTC->DTC_QTDVOL,nQtdVolNf,.F.})
														AAdd(aNfSer,{cNumNF,cSerNf})
																											
													EndIf
																										
												EndIf
											
												// Recebe as Identificações do Produto
												If !lErro .AND.  XmlChildEx( oBusNfs, "_LISTOFIDPRODUCT" ) # NIL
													
													// Transforma o Objeto de Id Produto em Array
													If 	XmlChildEx( oBusNfs:_ListOfIdProduct, "_IDPRODUCT" ) # NIL
														If ValType(oBusNfs:_ListOfIdProduct:_IdProduct) <> "A"
															XmlNode2Arr(oBusNfs:_ListOfIdProduct:_IdProduct, "_IDPRODUCT")
														EndIf
	
														For nCount := 1 To Len(oBusNfs:_ListOfIdProduct:_IdProduct)
															
															oIdProd := oBusNfs:_ListOfIdProduct:_IdProduct[nCount]
															
															// Recebe o Codigo de Identificação do Produto
															If !lErro .AND. XmlChildEx( oIdProd, "_CODIDPROD" ) # NIL
																cTpIdPd := PadR( oIdProd:_CodIdProd:Text, TamSX3("DYM_TPIDPD")[1] )
															Else
																cTpIdPd := Space( TamSX3("DYM_TPIDPD")[1] )
															EndIf
															
															// Recebe o Codigo de Identificação do Produto
															If !lErro .AND. XmlChildEx( oIdProd, "_DETAILIDPROD" ) # NIL
																cDetalhe := PadR( oIdProd:_DetailIdProd:Text, TamSX3("DYM_DETALH")[1] )
															Else
																cDetalhe := Space( TamSX3("DYM_DETALH")[1] )
															EndIf
															
															AADD(aIdPrdItem,{cTpIdPd,"",cDetalhe,.F.})
										
														Next nCount
										
													EndIf
																
												EndIf
												
												If Len(aIdPrdItem) > 0
													AAdd( aIdProd,{cFilDoc + cDoc + cSerDoc + cNumNf + cSerNf ,aIdPrdItem})
												EndIf
																				
											Next nCntNf
									
										
											// Adiciona o Array de Notas
											dbSelectArea("DT2")
											DT2->(DbSetOrder(1))
											If DT2->(DbSeek(xFilial("DT2")+ cCodOcorr ))
										
												If Len(aItensNf) > 0
													cLinOco:= Alltrim(Str(nCntItem))
												
													AAdd(aNotas,{cFilDoc+cDoc+cSerDoc,aClone(aItensNf),aClone(aNfSer),DT2->DT2_CODOCO,DT2->DT2_TIPPND,cLinOco })
												EndIf
											EndIf
										
										EndIf
									EndIf
								
								
									// Realiza o apontamento de Ocorrência 
								
									aItem := {}
									//-- Itens da Ocorrencia
									AAdd(aItem,	{"DUA_SEQOCO", StrZero(nCntItem,Len(DUA->DUA_SEQOCO))	, Nil}	)
									AAdd(aItem,	{"DUA_DATOCO", dDatOcorr                         	 	, Nil}	)
									AAdd(aItem,	{"DUA_HOROCO", cHorOcorr                          	 	, Nil}	)
									AAdd(aItem,	{"DUA_CODOCO", cCodOcorr                         	 	, Nil}	)

								
									//Motivo
									If !Empty(cMotivo)
										AAdd(aItem,	{"DUA_MOTIVO", cMotivo  , Nil}	)
									EndIf
								
									// Documento
									If !Empty(cFilDoc) .AND. !Empty(cDoc) .AND. !Empty(cSerDoc)
										AAdd(aItem,	{"DUA_FILDOC", cFilDoc , Nil}	)
										AAdd(aItem,	{"DUA_DOC"   , cDoc    , Nil}	)
										AAdd(aItem,	{"DUA_SERIE" , cSerDoc , Nil}	)
									EndIf
									
									AAdd(aItem,	{"DUA_QTDOCO", nQtdVolOcr , Nil}	)
									
									//Peso
									If !Empty(nPeso)
										AAdd(aItem,	{"DUA_PESOCO", nPeso , Nil}	)
									EndIf
								
									// Viagem de Transferencia 
									If !Empty(cFilViaTra) .AND. !Empty(cViaTranf)
										AAdd(aItem, {"DUA_FILVTR", cFilViaTra , Nil})
										AAdd(aItem, {"DUA_NUMVTR", cViaTranf  , Nil})
									EndIf
								
									// Recebido Por 
									If !Empty(cRecebPor)
										AAdd(aItem, {"DUA_RECEBE", cRecebPor , Nil})
									EndIf
					
									// Data e Hora de Chegada			
									If !Empty(dDatChg) .And. !Empty(cHorChg)
										AAdd(aItem, {"DUA_DATCHG", dDatChg , Nil})
										AAdd(aItem, {"DUA_HORCHG", cHorChg , Nil})
									EndIf
							
									// Data e Hora de Saida
									If !Empty(dDatSai) .And. !Empty(cHorSai)
										AAdd(aItem, {"DUA_DATSAI", dDatSai	 , Nil})
										AAdd(aItem, {"DUA_HORSAI", cHorSai	 , Nil})
									EndIf

									//Km Chegada
									If !Empty(nKmChg)
										AAdd(aItem, {"DUA_ODOCHG", nKmChg , Nil})
									EndIf
								
							
									AADD(aItens,aItem)
								
								Next nCntItem
											
								//-- Cabecalho da Ocorrencia
								AAdd(aCab,{"DUA_FILORI",cFilOri,Nil})
								AAdd(aCab,{"DUA_VIAGEM",cViagem,Nil})
							
								
								lMsErroAuto := .F.
								MsExecAuto({|a,b,c,d,e|Tmsa360(a,b,c,d,e)},aCab,aItens,aNotas,3 , NIL/*aIdProd*/ )
								If lMsErroAuto
									cErroAuto := MostraErro()
								
									lRet := .T.
									cXmlRet := STR0001 + cErroAuto  //"ERRO EAI - Falha na apontamento da ocorrência - "
									Help("", 1, "TMSI210001", , STR0001 + cErroAuto, 1, 0) //"ERRO EAI - Falha na apontamento da ocorrência - "
								EndIf
													
							Else
								lErro := .T.
							EndIf
						Else
							lErro := .T.
						EndIf
					Else
						lErro := .T.
					EndIf
				Else
					lErro := .T.
				EndIf
			Else
				lErro := .T.
			EndIf
		
			If lErro
		
				// "Falha ao gerar o objeto XML"
				lRet := .T.
				cXmlRet := 	STR0002  //ERRO EAI - Falha ao manipular o XML
				Help("", 1, "TMSI210002", , STR0002, 1, 0) //ERRO EAI - Falha ao manipular o XML
			
			ElseIf lRet
				cXmlRet :=  STR0004 + cFil360+ "/" + cReg360 //"Filial/Código da Ocorrência gerada : "Filial/Código da Ocorrência gerada :" ##/######
			EndIf
		
		ElseIf cTypeMessa == EAI_MESSAGE_RESPONSE
	
			oXml := XmlParser( cXml, '_', @cError, @cWarning )

			If oXml <> Nil .And. Empty(cError) .And. Empty(cWarning)
		
				// Identifica se o processamento pelo parceiro ocorreu com sucesso.
				If XmlChildEx( oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .AND. ;
						Upper(oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == 'OK'
				
					cXmlRet := STR0003  //"Processamento OK."
				
				Else
					lRet    := .T.
			
					cXmlRet :=  STR0005  //ERRO EAI - Status vazio ou com erro
				
					Help("", 1, "TMSI210003", , STR0005 , 1, 0) //"AVISO|ERRO" - "A etiqueta e a ocorrencia nao serão manipuladas no sistema"
				
					//------------------------------------------------------------------//
					//  Transforma estrutura das mensagens de erro em array             //
					// para concatenar com a mensagem de retorno                        //
					//------------------------------------------------------------------//
					If XmlChildEx( oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation, '_LISTOFMESSAGES' ) <> Nil .AND. ;
							ValType(oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages) <> 'A'
					
						XmlNode2Arr(oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages, "_ListOfMessages")
					EndIf
			
					For nCount := 1 To Len( oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages )
				
						If XmlChildEx( oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages[nCount], '_MESSAGE' ) <> Nil
							cXmlRet += ' | ' + oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages[nCount]:_Message:Text
						EndIf

					Next nCount
				
					If InTransaction()
						DisarmTransaction()
					EndIf
			
				EndIf

			Else
		
				lRet    := .T.
				cXmlRet :=  + STR0006 + " - " + cWarning + ' | ' + cError  //AVISO|ERRO - cWarning | cError
				Help("", 1, "TMSI210004", , STR0006 + " - " + cWarning + ' | ' + cError , 1, 0) //AVISO|ERRO - cWarning | cError
			
			EndIf
		ElseIf   cTypeMessa == EAI_MESSAGE_WHOIS
			cXMLRet := '1.000'
		EndIf
	
	ElseIf nTypeTrans == TRANS_SEND

		// Estorno
		If IsInCallStack("TmsA360Est")
			cEvent := "delete"
		EndIf

		// Recebe as Posições dos campos	
		nPosDtOco 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_DATOCO' } )
		nPosHrOco 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_HOROCO' } )
		nPosTpOco 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_CODOCO' } )
		nPosMotiv 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_MOTIVO' } )
		nPosFilDoc 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_FILDOC' } )
		nPosDoc 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_DOC' 	  } )
		nPosSerDoc 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_SERIE'  } )
		nPosQtdVol 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_QTDOCO' } )
		nPosPesOco 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_PESOCO' } )
		nPosFilTra 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_FILVTR' } )
		nPosVgmTra 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_NUMVTR' } )
		nPosRecebe 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_RECEBE' } )
		nPosDtChg 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_DATCHG' } )
		nPosHrChg 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_HORCHG' } )
		nPosDtSai 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_DATSAI' } )
		nPosHrSai 		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_HORSAI' } )
		nPosKmChg  		:= Ascan(aHeader, { |x| AllTrim(x[2]) == 'DUA_ODOCHG' } )
 	
		cXMLRet := " <BusinessEvent>											 			"
		cXMLRet += "   <Entity>POINTINGOCCURRENCES</Entity>                      		"
		cXMLRet += "   <Event>"+ cEvent +"</Event>                                	"
		cXMLRet += " </BusinessEvent>                                            		"
		cXMLRet += " <BusinessContent>                                           		"
		cXMLRet += "   <CodOfRegOccurrence>"+ M->DUA_NUMOCO +"</CodOfRegOccurrence> 	"
		cXMLRet += "   <BranchOfOrigin>"+ M->DUA_FILORI +"</BranchOfOrigin>         	"
		cXMLRet += "   <NumberOfTrip>"+ M->DUA_VIAGEM + "</NumberOfTrip>            	"
		cXMLRet += "   <ListOfItems>                                             		"

		For nCntItem := 1 To Len(aCols)
	
			// Monta as Strings de data e hora
			If !Empty(aCols[nCntItem][nPosDtOco]) .And. !Empty(aCols[nCntItem][nPosHrOco])
				cDtTmOcor :=  DTOS(aCols[nCntItem][nPosDtOco]) + "-" + Left(aCols[nCntItem][nPosHrOco],2) + ":" + Right(aCols[nCntItem][nPosHrOco],2)
			EndIf
	
			If !Empty(aCols[nCntItem][nPosDtChg]) .And. !Empty(aCols[nCntItem][nPosHrChg])
				cDtTmChg  :=  DTOS(aCols[nCntItem][nPosDtChg]) + "-" + Left(aCols[nCntItem][nPosHrChg],2) + ":" + Right(aCols[nCntItem][nPosHrChg],2)
			EndIf
	
			If !Empty(aCols[nCntItem][nPosDtSai]) .And. !Empty(aCols[nCntItem][nPosHrSai])
				cDtTmSai  :=  DTOS(aCols[nCntItem][nPosDtSai]) + "-" + Left(aCols[nCntItem][nPosHrSai],2) + ":" + Right(aCols[nCntItem][nPosHrSai],2)
			EndIf
	
			cXMLRet += " 	<Item>                                                   							  					"
			cXMLRet += " 	  <OccurrenceDateTime>"+ cDtTmOcor +"</OccurrenceDateTime>							  					"
			cXMLRet += " 	  <CodeOfOccurrence>"+ aCols[nCntItem][nPosTpOco] +"</CodeOfOccurrence>               				"
			cXMLRet += " 	  <Motive>"+ aCols[nCntItem][nPosMotiv] +"</Motive>                       			  				"
			cXMLRet += " 	  <BranchOfDocument>"+ aCols[nCntItem][nPosFilDoc] +"</BranchOfDocument>              				"
			cXMLRet += " 	  <NumberOfDocument>"+ aCols[nCntItem][nPosDoc] +"</NumberOfDocument>      			  				"
			cXMLRet += " 	  <SeriesOfDocument>"+ aCols[nCntItem][nPosSerDoc] +"</SeriesOfDocument>              				"
			cXMLRet += " 	  <QtdOfVolumesOccurrence>"+ cValToChar(aCols[nCntItem][nPosQtdVol]) +"</QtdOfVolumesOccurrence>  "
			cXMLRet += " 	  <WeightOfOccurrence>"+ cValToChar(aCols[nCntItem][nPosPesOco]) +"</WeightOfOccurrence>          "
			cXMLRet += " 	  <BranchOfTripTransfer>"+ aCols[nCntItem][nPosFilTra] +"</BranchOfTripTransfer>      				"
			cXMLRet += " 	  <NumberOfTripTransfer>"+ aCols[nCntItem][nPosVgmTra] +"</NumberOfTripTransfer>      				"
			
			If !Empty(aCols[nCntItem][nPosFilTra]) .AND. !Empty(aCols[nCntItem][nPosVgmTra])
				cXMLRet += "	  <ListOfVehicle>"
				
				dbSelectArea("DTR")
				DTR->(dbSetOrder(1))
				
				// Posiciona nos veiculos da Viagem
				If DTR->( dbSeek(FwxFilial("DTR")+aCols[nCntItem][nPosFilTra]+aCols[nCntItem][nPosVgmTra]) )
				
					// Busca e adiciona todos os veiculos da viagem
					While DTR->(!EOF()).AND. DTR->DTR_FILIAL == FwxFilial("DTR") .AND. DTR->DTR_FILORI == aCols[nCntItem][nPosFilTra] .AND. DTR->DTR_VIAGEM == aCols[nCntItem][nPosVgmTra]
						
						/*======================================================
						== Caso o  veiculo possua Reboques, serão adicionados ==
						==  somente os reboques e não o codigo do cavalo.     ==
						======================================================*/
						
						// Adiciona o codigo do veiculo
						If Empty(DTR->DTR_CODRB1) .AND. Empty(DTR->DTR_CODRB2).AND. Iif( FieldPos("DTR_CODRB3") > 0 , Empty(DTR->DTR_CODRB3) , .T.)
						
							cXMLRet +=		"<VehicleCode>" + DTR->DTR_CODVEI + "</VehicleCode>"
						
						// Adiciona o codigo dos Reboques	
						Else
							// Primerio Reboque
							If !Empty(DTR->DTR_CODRB1) 
								cXMLRet +=		"<VehicleCode>" + DTR->DTR_CODRB1 + "</VehicleCode>"
							EndIf
							// Segundo Reboque
							If !Empty(DTR->DTR_CODRB2)
								cXMLRet +=		"<VehicleCode>" + DTR->DTR_CODRB2 + "</VehicleCode>"
							EndIf
							
							// Tratamento para o Terceiro reboque
							If	Iif( FieldPos("DTR_CODRB3") > 0 , !Empty(DTR->DTR_CODRB3) , .F.)
								cXMLRet +=		"<VehicleCode>" + DTR->DTR_CODRB3 + "</VehicleCode>"
							EndIf
						
						EndIf
						
						DTR->( dbSkip() )
					EndDo
					
				EndIf
				
				cXMLRet +=	"</ListOfVehicle>"
			EndIf
			
			cXMLRet += " 	  <ReceivedBy>"+ aCols[nCntItem][nPosRecebe] +"</ReceivedBy>                          				"
			cXMLRet += " 	  <ArrivalDateTime>"+ cDtTmChg +"</ArrivalDateTime>      							  					"
			cXMLRet += " 	  <DepartureDateTime>"+ cDtTmSai +"</DepartureDateTime>  							  					"
			cXMLRet += " 	  <KmArrival>"+ cValToChar(aCols[nCntItem][nPosKmChg]) +"</KmArrival>                             "

	
			cInNfs := ""
			If Len(aNFAvaria) > 0
				
				nSeek := Ascan(aNFAvaria, {|x| x[1]+x[4] == aCols[nCntItem][nPosFilDoc]+aCols[nCntItem][nPosDoc]+aCols[nCntItem][nPosSerDoc]+aCols[nCntItem][nPosTpOco]})
		
				If nSeek > 0
					For nCntAvar := 1 to Len(aNFAvaria[nSeek][2])
						cInNfs += "'"+ aNFAvaria[nSeek][2][nCntAvar][1] + aNFAvaria[nSeek][2][nCntAvar][2] + "'"
				
						If nCntAvar <  Len(aNFAvaria[nSeek][2])
							cInNfs += ','
						EndIf
				
					Next nCntAvar
				EndIf

		
				cAliasQry := GetNextAlias()
				cQuery := " SELECT  DTC_FILORI											   		"
				cQuery += " 	   ,DTC_NUMNFC                                             	"
				cQuery += " 	   ,DTC_SERNFC                                             	"
				cQuery += " 	   ,DTC_CODPRO                                             	"
				cQuery += " 	   ,DTC_QTDVOL                                             	"
				cQuery += " 	   ,DTC_CLIREM                                             	"
				cQuery += " 	   ,DTC_LOJREM                                             	"
				cQuery += " FROM " + RetSqlName ("DTC") + " AS DTC                     	"
				cQuery += " WHERE DTC_FILIAL 	= '"+ FwxFilial("DTC") +"'               	"
				cQuery += " 	  AND DTC_FILDOC 	= '"+ aCols[nCntItem][nPosFilDoc] +"'    	"
				cQuery += " 	  AND DTC_DOC 	= '"+ aCols[nCntItem][nPosDoc] +"'       	"
				cQuery += " 	  AND DTC_SERIE 	= '"+ aCols[nCntItem][nPosSerDoc] +"'    	"
				If !Empty(cInNfs)
				 cQuery += " 	  AND DTC_NUMNFC || DTC_SERNFC  IN ("+ cInNfs +")  	    	"
				EndIf 
				cQuery += " 	  AND DTC.D_E_L_E_T_ = ' '                              	"
				//cQuery += " 	  AND DDR_CODETI  IN ('','','')                       	"  IDENTIFICAÇÃO DE PRODUTO
		
				cQuery += " UNION                                                      	"
		
				cQuery += " SELECT  DY4_FILORI AS DTC_FILORI                             	"
				cQuery += " 	   ,DY4_NUMNFC AS DTC_NUMNFC                               	"
				cQuery += " 	   ,DY4_SERNFC AS DTC_SERNFC                               	"
				cQuery += " 	   ,DY4_CODPRO AS DTC_CODPRO                               	"
				cQuery += " 	   ,DY4_QTDVOL AS DTC_QTDVOL                               	"
				cQuery += " 	   ,DY4_CLIREM AS DTC_CLIREM                               	"
				cQuery += " 	   ,DY4_LOJREM AS DTC_LOJREM                               	"
				cQuery += " FROM " + RetSqlName ("DY4") + " AS DY4                       	"
				cQuery += " WHERE DY4_FILIAL 	= '"+ FwxFilial("DY4") +"'               	"
				cQuery += " 	  AND DY4_FILDOC 	= '"+ aCols[nCntItem][nPosFilDoc] +"'   	"
				cQuery += " 	  AND DY4_DOC 	= '"+ aCols[nCntItem][nPosDoc] +"'       	"
				cQuery += " 	  AND DY4_SERIE 	= '"+ aCols[nCntItem][nPosSerDoc] +"'    	"
				If !Empty(cInNfs)
				 cQuery += " 	  AND DY4_NUMNFC || DY4_SERNFC  IN ("+ cInNfs +")  	  	   	"
				EndIf 
				cQuery += " 	  AND DY4.D_E_L_E_T_ = ' '                                 	"
				//cQuery += " 	  AND DDR_CODETI  IN ('','','')                       	"  IDENTIFICAÇÃO DE PRODUTO
	
				cQuery := ChangeQuery( cQuery )
		
				dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasQry, .F., .T. )
		
				If (cAliasQry)->(!Eof())
					cXMLRet += " 	  <ListOfNF>        "
				EndIf
			
				While (cAliasQry)->(!Eof())
			
					cCgc 	:= Posicione("SA1",1,FwxFilial("SA1")+(cAliasQry)->DTC_CLIREM + (cAliasQry)->DTC_LOJREM, "A1_CGC" )
			
					// Busca a quantidade no Array aNFAvaria
					nSeek 	:= Ascan(aNFAvaria, {|x| x[1] + x[4] == aCols[nCntItem][nPosFilDoc]+aCols[nCntItem][nPosDoc]+aCols[nCntItem][nPosSerDoc] + aCols[nCntItem][nPosTpOco]})
					If nSeek > 0
						nPosLnQtd := Ascan(aNFAvaria[nSeek][2],{|x| x[1]+x[2] == (cAliasQry)->DTC_NUMNFC + (cAliasQry)->DTC_SERNFC })
				
				
						cXMLRet += " 		<NF>                                                 						"
						cXMLRet += " 		  <BranchOfNFC>"+ (cAliasQry)->DTC_FILORI +"</BranchOfNFC>             	"
						cXMLRet += " 		  <DocCustomer>"+ (cAliasQry)->DTC_NUMNFC +"</DocCustomer>             	"
						cXMLRet += " 		  <SeriesCustomerDoc>"+ (cAliasQry)->DTC_SERNFC +"</SeriesCustomerDoc> 	"
						cXMLRet += " 		  <Product>"+ (cAliasQry)->DTC_CODPRO +"</Product>                 		"
						cXMLRet += " 		  <Cgc>"+ cCgc +"</Cgc>                          						"
						cXMLRet += " 		  <QtdOfVolumesNf>"+ cValToChar(aNFAvaria[nSeek][2][nPosLnQtd][4]) +"</QtdOfVolumesNf>       	"
	
						If Type("aIdProduto") == "A" .And. Len(aIdProduto) > 0
							//-- Inclui Tag Do Vetor aIdProduto
							I360IdProduto(@cXMLRet,aIdProduto,nCntItem)
						EndIf
	
						cXMLRet += " 		</NF>              "
					EndIf
					(cAliasQry)->( dbSkip() )
			
					If (cAliasQry)->(Eof())
						cXMLRet += " 	  </ListOfNF>      "
					EndIf
			
				EndDo
			Else
				//-- Gera Tags Somente Se Array Contiver Dados
				If Type("aIdProduto") == "A" .And. Len(aIdProduto) > 0
					cXMLRet += " 	  <ListOfNF>											"
					cXMLRet += " 		<NF>												"
					cXMLRet += " 		  <BranchOfNFC></BranchOfNFC>             	"
					cXMLRet += " 		  <DocCustomer></DocCustomer>             	"
					cXMLRet += " 		  <SeriesCustomerDoc></SeriesCustomerDoc> 	"
					cXMLRet += " 		  <Product></Product>							"
					cXMLRet += " 		  <Cgc></Cgc>                          		"
					cXMLRet += " 		  <QtdOfVolumesNf></QtdOfVolumesNf>       	"
	
						//-- Inclui Tag Do Vetor aIdProduto
						I360IdProduto(@cXMLRet,aIdProduto,nCntItem)
	
					cXMLRet += " 		</NF>												"
					cXMLRet += " 	  </ListOfNF>											"
				EndIf
			EndIf
	
			cXMLRet += " 	</Item>														"
	
		Next nCntItem

		cXMLRet += "   </ListOfItems>             "
		cXMLRet += " </BusinessContent>           "
	
	EndIf
	
	cModulo := cbkpModulo
	nModulo := nbkpModulo

	RestArea(aArea)

Return {lRet, cXMLRet}
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} I360IdProduto
@autor		: Eduardo Alberti
@descricao	: Preenche Tag Id Do Produto
@since		: Jun./2015
@using		: TMSA360 - Registro de Ocorrencias
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Static Function I360IdProduto(cXMLRet,aIdProduto,nCntItem)

	Local		nIPrd	:= 0
	Local		nSeek2 := Ascan(aIdProduto,{ |x| x[1] == M->DUA_FILOCO + M->DUA_NUMOCO + aCols[nCntItem][nPosFilDoc] + aCols[nCntItem][nPosDoc] + aCols[nCntItem][nPosSerDoc] })
					
	If nSeek2 > 0

		cXMLRet += " 		  <ListOfIdProduct>"

		For nIPrd := 1 To Len(aIdProduto[nSeek2,2])
							
			If !(aIdProduto[nSeek2,2,nIPrd,4]) //-- Verifica Se Linha Nao Está Deletada

				cXMLRet += " 		  	<IdProduct>"
				cXMLRet += "				<CodIdProd>" 		+ aIdProduto[nSeek2,2,nIPrd,1] + "</CodIdProd>"
				cXMLRet += "				<DetailIdProd>" 	+ aIdProduto[nSeek2,2,nIPrd,3] + "</DetailIdProd>"
				cXMLRet += " 		  	</IdProduct>"

			EndIf

		Next nIPrd

		cXMLRet += " 		  </ListOfIdProduct>"
						
	EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} I360SetOco
Preenche as Variaveis staticas cFil360 e cReg360 a partir da gravação do  TMSA360

@class
@author	Paulo Henrique Corrêa Cardoso	
@version	1.0
@since		16/06/2015
@return	
@Param		cFilOco: 	Filial da Ocorrencia
@Param		cNumOco: 	Numero da Ocorrencia
@sample

/*/
//-------------------------------------------------------------------
Function I360SetOco(cFilOco,cNumOco)

	Default cFilOco := ""		// Recebe a Filial da Ocorrencia
	Default cNumOco := ""		// Recebe o Numero da Ocorrencia

	// Seta Variaveis Staticas
	cFil360 := cFilOco
	cReg360 := cNumOco

Return