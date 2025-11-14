#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "TMSIINTCOL.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSIINTCOL
Função de recebimento e envio do carregamento ou do descarregento.

@class
@author	Paulo Henrique Correa Cardoso
@version	1.0
@since		28/11/2014
@return	
@Param		cXML: 			Xml.
@Param		nTypeTrans: 	Tipo de transação: Envio/Recebimento.
@Param		cTypeMessage: 	Tipo da mensagem.
@sample

/*/
//-------------------------------------------------------------------
Function TMSIINTCOL( cXML, nTypeTrans, cTypeMessage )

Local lRet     		:= .T.					// Recebe o Retorno
Local cXMLRet  		:= ""					// Recebe o XML de Retorno
Local cError		:= ""					// Recebe o Erro
Local cWarning 		:= ""					// Recebe o Aviso
Local cEvent		:= "upsert"				// Recebe o Evento
Local aArea			:= GetArea()			// Recebe a Area ativa
Local cFilOri		:= ""					// Recebe a Filial de Origem
Local cViagem		:= ""					// Recebe a Viagem
Local cSerVia		:= ""					// Recebe o Serviço de transpote da Viagem
Local cFilDoc		:= ""					// Recebe a Filial do Documento
Local cDoc			:= ""					// Recebe o Numero do Documento
Local cSerDoc		:= ""					// Recebe a serie do documento
Local cNumNf		:= ""					// Recebe o numero da NF
Local cCgc			:= ""					// Recebe o CGC do Cliente Remetente
Local cProduto		:= ""					// Recebe o código do produto
Local cChvCte		:= ""					// Recebe a Chave do CTE
Local cChvCtg		:= ""					// Recebe a Chave do CTG
Local cSerNf		:= ""					// Recebe a Serie da NF
Local cFilDca		:= ""					// Recebe a Flial da DCA	
Local cQuery		:= ""					// Recebe a Query
Local cAliasQry 	:= ""					// Recebe o Proximo alias disponivel
Local aEtqs			:= {}					// Recebe as Etiquetas do xml
Local oBusCont		:= NIL					// Recebe o Obejeto BusinessContent
Local oBusMess	 	:= NIL					// Recebe o Obejeto BusinessMessage
Local lErro		 	:= .F.					// Recebe se houve erro
Local oXml 			:= Nil					// Recebe o Objeto do XML
Local oBusDocs		:= NIL					// Recebe o Objeto de Documentos
Local oBusNFs		:= NIL					// Recebe o Objeto de NFs
Local nCntEtq		:= 0					// Recebe o Contador de Etiquetas
Local cCliRem		:= ""					// Recebe o Cliete Remetente
Local cLojRem		:= ""					// Recebe a Loja do Cliente Remetente
Local cLote 		:= ""					// Recebe o Lote
Local aAtuSts		:= {}					// Recebe as etiquetas que serão atualizadas
Local lFalhaEtq		:= .F.					// Recebe se houve falha nas etiquetas
Local nCntNf		:= 0					// Recebe o Contador das NFs
Local nCntDoc		:= 0					// Recebe o Contador de Docs
Local nCount		:= 0					// Recebe o Contador
Local cTypeOper		:= ""					// Recebe o Tipo de operação C= Carregamento D= Descarregamento
Local lPassou 		:= .F.					// Recebe a Flag de continuidade do processamento
Local aCpo	 	 	:={}					// Recebe os dados da Etiqueta
Local cStatus	 	:= ""					// Recebe o Status
Local aAtuEtqs	 	:= {}					// Recebe as Etiquetas que serão atualizadas
Local aRetAtu	 	:= {}					// Recebe a Retorno da ROtina de Atualização de Etiquetas
Local cDtTmIni		:= ""					// Recebe a Data e Hora inicial para o apontamento de descarregemanto
Local cDtTmFim		:= ""					// Recebe a Data e Hora final para o apontamento de descarregemanto
Local dDataIni		:= CTOD("  /  /  ")		// Recebe a Data Inicial para apontamento de descarregemanto
Local cHoraIni		:= ""					// Recebe a Hora Inicial para apontamento de descarregemanto
Local dDataFim		:= CTOD("  /  /  ")		// Recebe a Data Final para apontamento de descarregemanto
Local cHoraFim		:= ""					// Recebe a Hora Final para apontamento de descarregemanto
Local lCarreg350	:= Nil					// Verifica se é um carregamento vindo do TMSA350
Local lCarreg360	:= Nil					// Verifica se é um carregamento vindo do TMSA360
Local lCarreg210	:= Nil					// Verifica se é um carregamento vindo do TMSA210
Local lTmsa029		:= Nil					// Verifica se é um carregamento vindo do TMSA029
Local lEstorno		:= .F.					// Verifica se é uma operação de Estorno
Local aRecDTA		:= {}					// Recebe os Recnos dos Documentos
Local lFalhaDTA		:= .F.					// Verifica falha na DTA
Local cCodOco 		:= ""					// Recebe o Código da Ocorrência

//Trata as Variaveis Inclui e Altera
If ( Type("Inclui") == "U" )
	Private Inclui := .F.
EndIf

If ( Type("Altera") == "U" )
	Private Altera := .T.
EndIf


If nTypeTrans == TRANS_RECEIVE
	
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		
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
					
					// Recebe o Tipo da Operação
					If !lErro .AND.  XmlChildEx( oBusCont, "_TYPEOFOPERATION" ) # NIL
						cTypeOper := AllTrim(PadR(oBusCont:_TypeOfOperation:Text, 2))
					Else
						lErro := .T.	
					EndIf
					
					// Recebe a Filial 
					If !lErro .AND.  XmlChildEx( oBusCont, "_BRANCHOFORIGIN" ) # NIL
						cFilOri := PadR(oBusCont:_BranchOfOrigin:Text, TamSX3("DTQ_FILORI")[1])
					Else
						lErro := .T.	
					EndIf
					
					// Recebe a Viagem
					If !lErro .AND. XmlChildEx( oBusCont, "_NUMBEROFTRIP" ) # NIL 
						cViagem := PadR(oBusCont:_NumberOfTrip:Text, TamSX3("DTQ_VIAGEM")[1])
					Else
						lErro := .T.
					EndIf
					
					// Recebe a Data e Hora inical de Apontamento de descarregamento
					If cTypeOper $ "D|DE" .AND. !lErro .AND. XmlChildEx( oBusCont, "_DATETIMEINITIALNOTATION" ) # NIL 
						cDtTmIni := PadR(oBusCont:_DateTimeInitialNotation:Text, Len("yyyyMMdd-hh:mm"))
						
						//Formato o conteudo 
						dDataIni := STOD(SUBSTR(cDtTmIni,1,8))
						cHoraIni := StrTran( SUBSTR(cDtTmIni,10,5) ,":","")			
					EndIf		
					
					// Recebe a Data e Hora final de Apontamento de descarregamento
					If cTypeOper $ "D|DE" .AND. !lErro .AND. XmlChildEx( oBusCont, "_DATETIMEFINALNOTATION" ) # NIL 
						cDtTmFim := PadR(oBusCont:_DateTimeFinalNotation:Text, Len("yyyyMMdd-hh:mm") )
						
						//Formato o conteudo 
						dDataFim := STOD(SUBSTR(cDtTmFim,1,8))
						cHoraFim := StrTran( SUBSTR(cDtTmFim,10,5) ,":","")
					EndIf
					
					// Verifica os Documentos
					If !lErro .AND.  XmlChildEx( oBusCont, "_LISTOFDOCUMENT" ) # NIL 
						
						// Transforma o Objeto de Documentos em Array
						If 	XmlChildEx( oBusCont:_ListOfDocument, "_DOCUMENT" ) # NIL 
							If ValType(oBusCont:_ListOfDocument:_Document) <> "A"  
								XmlNode2Arr(oBusCont:_ListOfDocument:_Document, "_DOCUMENT")
							EndIf
							
							// Varre os Documentos
							For nCntDoc := 1 To Len(oBusCont:_ListOfDocument:_Document)
								
								If !lErro
									// Salva o Obj de Docs
									oBusDocs := oBusCont:_ListOfDocument:_Document[nCntDoc]
									
									// Recebe a Filial 
									If !lErro .AND.  XmlChildEx( oBusDocs, "_BRANCHOFDOCUMENT" ) # NIL
										cFilDoc := PadR(oBusDocs:_BranchOfDocument:Text, TamSX3("DUD_FILDOC")[1])
									Else
										lErro := .T.	
									EndIf
									
									// Recebe o Documento 
									If !lErro .AND.  XmlChildEx( oBusDocs, "_NUMBEROFDOCUMENT" ) # NIL
										cDoc := PadR(oBusDocs:_NumberOfDocument:Text, TamSX3("DUD_DOC")[1])
									Else
										lErro := .T.	
									EndIf
									
									// Recebe a Serie do Documento 
									If !lErro .AND.  XmlChildEx( oBusDocs, "_SERIESOFDOCUMENT" ) # NIL
										cSerDoc := PadR(oBusDocs:_SeriesOfDocument:Text, TamSX3("DUD_SERIE")[1])
									Else
										lErro := .T.	
									EndIf
									
									// Verifica as Notas
									If XmlChildEx( oBusDocs, "_LISTOFNF" ) # NIL 
							
										// Transforma o Objeto de Notas em Array
										If 	XmlChildEx( oBusDocs:_ListOfNF, "_NF" ) # NIL 
											
											If ValType(oBusDocs:_ListOfNF:_NF) <> "A"  
												XmlNode2Arr(oBusDocs:_ListOfNF:_NF, "_NF")
											EndIf
											
											// Varre as Notas
											For nCntNf := 1 To Len(oBusDocs:_ListOfNF:_NF)
												
												// Salva o Obj de Notas
												oBusNfs := oBusDocs:_ListOfNF:_NF[nCntNf]
																					
												// Recebe o Numero da Nota
												If !lErro .AND. XmlChildEx( oBusNfs, "_DOCCUSTOMER" ) # NIL 
													cNumNF := PadR(oBusNfs:_DocCustomer:Text, TamSX3("DTC_NUMNFC")[1])
												Else
													lErro := .T.
												EndIf
												
												// Recebe a Serie da Nota
												If !lErro .AND. XmlChildEx( oBusNfs, "_SERIESCUSTOMERDOC" ) # NIL 
													cSerNf := PadR(oBusNfs:_SeriesCustomerDoc:Text, TamSX3("DTC_SERNFC")[1])
												Else
													lErro := .T.
												EndIf
												// Recebe o Produto
												If !lErro .AND.  XmlChildEx( oBusNfs, "_PRODUCT" ) # NIL 
													cProduto := PadR(oBusNfs:_Product:Text, TamSX3("DTC_CODPRO")[1])
												Else
													lErro := .T.
												EndIf
												
												// Recebe o CGC
												If !lErro .AND. XmlChildEx( oBusNfs, "_CGC" ) # NIL
													cCgc := PadR(oBusNfs:_CGC:Text, TamSX3("A1_CGC")[1])
												Else
													lErro := .T.
												EndIf
																										
												// Verifica as Etiquetas
												If !lErro .AND. XmlChildEx( oBusNfs, "_LISTOFLABEL" ) # NIL 
										
													// Transforma o Objeto de Etiquetas em Array
													If 	XmlChildEx( oBusNfs:_ListOfLabel, "_LABEL" ) # NIL 
														If ValType(oBusNfs:_ListOfLabel:_Label) <> "A"  
															XmlNode2Arr(oBusNfs:_ListOfLabel:_Label, "_LABEL")
														EndIf
														
																		
														// Monta o Array de Etiquetas
														aEtqs	:= {}
														For nCntEtq := 1 To Len(oBusNfs:_ListOfLabel:_Label)
														
															cEtq  := ""
																												
															// Recebe o codigo da Etiqueta
															cEtq  := PadR(oBusNfs:_ListOfLabel:_Label[nCntEtq]:_LabelCode:Text, TamSX3("DDR_CODETI")[1])
															
															// Recebe o codigo da Ocorrencia		
															cCodOco := PadR(oBusNfs:_ListOfLabel:_Label[nCntEtq]:_CodeOfOccurrence:Text, TamSX3("DDW_CODOCO")[1])
															
															Aadd(aEtqs,{cEtq,cCodOco})
																		
														Next nCntEtq
													EndIf
												EndIf
												
												If !(Empty(cCgc) .OR. Empty(cNumNF) .OR. Empty(cFilOri) .OR. Empty(cSerNf) .OR. Empty(cProduto) )
					
													cCliRem	:= Posicione("SA1",3,FWxFilial("SA1") + cCgc , "A1_COD")
													cLojRem	:= Posicione("SA1",3,FWxFilial("SA1") + cCgc , "A1_LOJA")
													cLote 	:= Posicione("DTC",2,FWxFilial("DTC")+cNumNF+cSerNf+cCliRem+cLojRem+cProduto+cFilDoc, "DTC_LOTNFC")
												
													dbSelectArea("DTA")
													DTA->(dbSetOrder(1))
													If DTA->(dbSeek( FwxFilial("DTA")+ cFilDoc + cDoc + cSerDoc + cFilOri + cViagem ))
													
													
														// Verifica se ja foi bloqueado e posteriormente liberado
														If DTA->DTA_STATUS !=  Iif("C" $ cTypeOper,"1","3")
															If (cBlqSts := Tmsa029Blq( 9  ,"TMSA140" ,Iif("C" $ cTypeOper,"98","99") ,cFilOri,"DUC","1",xFilial('DUC')+cFilOri+cViagem,'','' ) )== 'L' // Totalmente Liberado
																					
																cXmlRet := STR0007 + cFilDoc + " - " + cDoc + STR0008 //"Documento: " ### " nao pode mais ser alterado, pois a solicitacao ja esta concluida."
																lRet := .T.
																lErro := .T.
																Exit
															ElseIf cBlqSts != "N"
																
																//Exclui o bloqueio na DTC
																DUC->( DbSetOrder( 1 ) )
																If DUC->( MsSeek( xFilial('DUC') + cFilOri + cViagem + Iif("C" $ cTypeOper,"98","99")) )
																	RecLock('DUC',.F.,.T.)
																	DUC->(DbDelete())
																	MsUnLock()
																EndIf
																
																Tmsa029Blq( 5  ,"TMSA140" ,Iif("C" $ cTypeOper,"98","99") ,cFilOri,"DUC","1",xFilial('DUC')+cFilOri+cViagem,'','',5 )
															EndIf
														EndIf
														
														dbSelectArea("DDR")
														DDR->( dbSetOrder(2) )
														If DDR->( dbseek( FwxFilial("DDR") + cFilDoc + cNumNF + cSerNf + cLote + cProduto) )
															
															// Prepara variaveis de Atualização de Etiquetas		
															aAtuEtqs := {}
															lFalhaDTA := .F.
																
															// Varre as Etiquetas da nota
															While DDR->(!EOF()) .AND. DDR->DDR_FILIAL == FwxFilial("DDR") .AND. DDR->DDR_FILNFC == cFilDoc .AND.;
																		DDR->DDR_NUMNFC == cNumNF .AND. DDR->DDR_SERNFC == cSerNf .AND. DDR->DDR_LOTNFC ==  cLote .AND.;
																		DDR->DDR_CODPRO == cProduto 
																  
																If DDR->DDR_STATUS $ Iif(cTypeOper $ "C|CE","6|8|D","A|C|E")
																	  
																	aCpo := {}	
																	cCodOco := ""
																	// Define os Status das Etiquetas
																	If (nPos := ASCAN(aEtqs, { |x| x[1] == DDR->DDR_CODETI }))  == 0
																		cStatus := Iif(cTypeOper $ "C|CE","7","B") // Carregado ou Descarregado
																	Else
																		cStatus := Iif(cTypeOper $ "C|CE","8","C") // Falha Carreg ou Falha Descarregamento
																		lFalhaEtq := .T.
																		lFalhaDTA := .T.
																		cCodOco := aEtqs[nPos][2]
																	EndIf
																																  
																	// Campos que serão atualizados na Etiqueta 
																	AADD(aCpo,{"DDR", "DDR_STATUS"  , cStatus})
																	AADD(aCpo,{"DDR", "DDR_FILORI"  , DDR->DDR_FILORI})
																	AADD(aCpo,{"DDR", "DDR_CODETI"  , DDR->DDR_CODETI})
																	AADD(aCpo,{"DDW", "DDW_FILORI"  , DDR->DDR_FILORI})
																	AADD(aCpo,{"DDW", "DDW_CODETI"  , DDR->DDR_CODETI})
																	AADD(aCpo,{"DDW", "DDW_CODOPE"  , "1"})
																	AADD(aCpo,{"DDW", "DDW_FILDOC"  , cFilDoc})
																	AADD(aCpo,{"DDW", "DDW_DOC"  	, cDoc})
																	AADD(aCpo,{"DDW", "DDW_SERIE"  	, cSerDoc})
																	AADD(aCpo,{"DDW", "DDW_DATMOV"  , dDataBase})
																	AADD(aCpo,{"DDW", "DDW_HORETI"  , TIME()})
																	AADD(aCpo,{"DDW", "DDW_CODUSR"  , RetCodUsr()})
																	AADD(aCpo,{"DDW", "DDW_NOMUSR"  , AllTrim(UsrFullName(RetCodUsr()))})
																	AADD(aCpo,{"DDW", "DDW_FUNCAO"  , FUNNAME()})
																	AADD(aCpo,{"DDW", "DDW_STATUS"  , cStatus})
																	AADD(aCpo,{"DDW", "DDW_VIAGEM"  , cViagem})
																	AADD(aCpo,{"DDW", "DDW_FILVGM"  , cFilOri})
																	AADD(aCpo,{"DDW", "DDW_CODOCO"  , cCodOco })
																	AADD(aAtuEtqs,aCpo)
																	
																EndIf
																
																DDR->( dbSkip() )
															EndDo
															
															// Monta o array com os Recnos da DTA
															AADD(aRecDTA,{DTA->(RECNO()),lFalhaDTA}) 
															
															
															If Len(aAtuEtqs) > 0
																// Atualiza os Status
																aRetAtu := A055xAut( cFilDoc, cNumNF, cSerNf, cCliRem, cLojRem ,cLote, cProduto, aAtuEtqs, MODEL_OPERATION_UPDATE , .F. )
											
																// Verifica erro na atualização de Etiquetas
																If ! aRetAtu[1]
																	cXmlRet := aRetAtu[2] 
																	lRet := .T.
																	lErro := .T.
																	Exit
																EndIf
															EndIf
														EndIf
													EndIf
												EndIf			
										
											Next nCntNf
											
										EndIf
									EndIf
								EndIf
							Next nCntDoc
						EndIf

						If !lErro
							//-- EAlberti Em 21May2015
							//-- Verifica/Efetua Bloqueio da Viagem
							
							//Verifica se tem alguma falha na viagem
							If !lFalhaEtq
								lFalhaEtq := IColQtdSts(cFilOri,cViagem,"8,C") > 0  //	8 - "Falha Carregamento" | C - "Falha Descarregamento"
							EndIf
							
							If lFalhaEtq
								TmsBlqViag( cFilOri, cViagem,,,,, .F. )
							EndIf
												
							If  "C" $ cTypeOper //Efetiva o Carragemanto
								IntEftCar(cFilOri,cViagem,aRecDTA)
								
							ElseIf "D" $ cTypeOper //Efetiva o Descarragemanto
								IntEftDes(cFilOri,cViagem,aRecDTA,dDataIni,cHoraIni,dDataFim,cHoraFim)
							EndIf
							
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
		
		If lErro .AND. Empty(cXmlRet)
			// "Falha ao gerar o objeto XML"
			lRet := .T.
			cXmlRet := STR0005 //ERRO EAI - Falha ao manipular o XML
			Help("", 1, "TMSI210001", , STR0005, 1, 0) //ERRO EAI - Falha ao manipular o XML
		EndIf
		
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
	
		oXml := XmlParser( cXml, '_', @cError, @cWarning )

		If oXml <> Nil .And. Empty(cError) .And. Empty(cWarning)
		
			// Identifica se o processamento pelo parceiro ocorreu com sucesso.
			If XmlChildEx( oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .AND. ;
				Upper(oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == 'OK'
				
				cXmlRet := STR0001 //Processamento OK.
				
			Else
				lRet    := .T.
			
				cXmlRet := STR0002 //ERRO EAI - Status vazio ou com erro
				
				Help("", 1, "TMSI210002", , STR0002 + " - " + STR0003, 1, 0) //ERRO EAI - Status vazio ou com erro - A etiqueta nao sera atualizada no sistema
				
				//------------------------------------------------------------------
				//  Transforma estrutura das mensagens de erro em array
				// para concatenar com a mensagem de retorno
				//------------------------------------------------------------------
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
			cXmlRet :=STR0004 + " - " + cWarning + ' | ' + cError  //AVISO|ERRO - cWarning | cError
			Help("", 1, "TMSI210003", , STR0004 + " - " + cWarning + ' | ' + cError + " - " + STR0003, 1, 0) //AVISO|ERRO - cWarning | cError - A etiqueta nao sera atualizada no sistema
			
		EndIf
	ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
			cXMLRet := '1.000'
	EndIf	
	
ElseIf nTypeTrans == TRANS_SEND

	// Se tiver vindo do tmsa210
	lCarreg210 := RetCar210()
	If lCarreg210 != Nil .AND. !lPassou
		If lCarreg210 
			cTypeOper := "C"
		Else
			cTypeOper := "D"		
		EndIf
		lPassou := .T.
	EndIf

	// Se tiver vindo do tmsa350
	lCarreg350 := RetCar350()
	If lCarreg350 != Nil .AND. !lPassou
		If lCarreg350 
			cTypeOper := "C"
		Else
			cTypeOper := "D"		
		EndIf
		lPassou := .T.
	EndIf
	
	// Se tiver vindo do tmsa360 - Chegada Eventual
	lCarreg360 := RetCar360()
	If lCarreg360 != Nil .AND. !lPassou
		If lCarreg360 
			cTypeOper := "CE"
		Else
			cTypeOper := "DE"		
		EndIf
		lPassou := .T.
	EndIf	
		
	
	// Se tiver vindo do tmsa029
	lTmsa029 := TmsA029Car()
	If lTmsa029 <> Nil .And. lTmsa029 .AND. !lPassou
		cTypeOper := 'C'
		lPassou := .T.
	EndIf
	
	// Verifica se é uma operação de Estorno
	lEstorno := IntColEst()

	If lPassou 
	
		cFilOri := DTQ->DTQ_FILORI
		cViagem := DTQ->DTQ_VIAGEM
		cSerVia := DTQ->DTQ_SERTMS
		
		cAliasQry := GetNextAlias()	
		cQuery := " SELECT  DTQ.DTQ_FILDES AS FILDES, "
		cQuery += "			DUD.DUD_FILDOC, "
		cQuery += "			DUD.DUD_DOC, 	"
		cQuery += "			DUD.DUD_SERIE, 	"
		cQuery += "			DUD.DUD_FILDCA, "
		cQuery += "			DT6.DT6_CHVCTE, "
		cQuery += "			DT6.DT6_CHVCTG, "
		cQuery += "			DTC.DTC_NUMNFC, "
		cQuery += "			DTC.DTC_SERNFC, "
		cQuery += "			DTC.DTC_CODPRO, "
		cQuery += "			SA1.A1_CGC "
		cQuery += "FROM " + RetSqlName("DTQ") + " DTQ "
		cQuery += "INNER JOIN " + RetSqlName("DUD") + " DUD "
		cQuery += "		ON DTQ.DTQ_FILIAL  = DUD.DUD_FILIAL "
		cQuery += "		   AND DTQ.DTQ_FILORI = DUD.DUD_FILORI "
		cQuery += "		   AND DTQ.DTQ_VIAGEM = DUD.DUD_VIAGEM "
		cQuery += "INNER JOIN " + RetSqlName("DT6") + " DT6 "
		cQuery += "		ON DUD.DUD_FILIAL = DT6.DT6_FILIAL "
		cQuery += "		   AND DUD.DUD_FILDOC = DT6.DT6_FILDOC "
		cQuery += "		   AND DUD.DUD_DOC = DT6.DT6_DOC "
		cQuery += "		   AND DUD.DUD_SERIE = DT6.DT6_SERIE "		
		cQuery += "INNER JOIN " + RetSqlName("DTC") + " DTC "
		cQuery += "		ON DUD.DUD_FILIAL = DTC.DTC_FILIAL "
		cQuery += "		   AND DUD.DUD_FILDOC = DTC.DTC_FILDOC "
		cQuery += "		   AND DUD.DUD_DOC = DTC.DTC_DOC "
		cQuery += "		   AND DUD.DUD_SERIE = DTC.DTC_SERIE "
		cQuery += "INNER JOIN " + RetSqlName("SA1") + " SA1 "
		cQuery += "		ON DTC.DTC_FILIAL = SA1.A1_FILIAL "
		cQuery += "		   AND DTC.DTC_CLIREM = SA1.A1_COD "
		cQuery += "		   AND DTC.DTC_LOJREM = SA1.A1_LOJA "
		cQuery += "WHERE DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
		cQuery += "		 AND DTQ.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DUD.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DT6.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DTC.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DTC.DTC_CNFCOL = '1' "
		cQuery += "		 AND SA1.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DTQ.DTQ_FILORI = '" + cFilOri + "' "
		cQuery += "		 AND DTQ.DTQ_VIAGEM = '" + cViagem + "' "
		cQuery += "		 AND EXISTS "
		cQuery += "				( SELECT DDR.R_E_C_N_O_ "
		cQuery += "					FROM " + RetSqlName("DDR") + " DDR "
		cQuery += "					WHERE DTC.DTC_FILIAL = DDR.DDR_FILIAL "
		cQuery += "						  AND DTC.DTC_FILORI = DDR.DDR_FILNFC "
		cQuery += "						 AND DTC.DTC_NUMNFC = DDR.DDR_NUMNFC "
		cQuery += "						 AND DTC.DTC_SERNFC = DDR.DDR_SERNFC "
		cQuery += "						 AND DTC.DTC_LOTNFC = DDR.DDR_LOTNFC "
		cQuery += "						 AND DTC.DTC_CODPRO = DDR.DDR_CODPRO "
		cQuery += "						 AND DDR.D_E_L_E_T_ = ' ' "
		cQuery += " AND DDR.DDR_STATUS  "+ Iif(cTypeOper $ "C|CE"," <= '5' "," = '9' ") +")"
				
		cQuery += " UNION "

		cQuery += " SELECT  DTQ.DTQ_FILDES AS FILDES, "
		cQuery += "			DUD.DUD_FILDOC, "
		cQuery += "			DUD.DUD_DOC, 	"
		cQuery += "			DUD.DUD_SERIE, 	"
		cQuery += "			DUD.DUD_FILDCA, "
		cQuery += "			DT6.DT6_CHVCTE, "
		cQuery += "			DT6.DT6_CHVCTG, "
		cQuery += "			DY4.DY4_NUMNFC AS DTC_NUMNFC, "
		cQuery += "			DY4.DY4_SERNFC AS DTC_SERNFC, "
		cQuery += "			DY4.DY4_CODPRO AS DTC_CODPRO, "
		cQuery += "			SA1.A1_CGC "
		cQuery += "FROM " + RetSqlName("DTQ") + " DTQ "
		cQuery += "INNER JOIN " + RetSqlName("DUD") + " DUD "
		cQuery += "		ON DTQ.DTQ_FILIAL  = DUD.DUD_FILIAL "
		cQuery += "		   AND DTQ.DTQ_FILORI = DUD.DUD_FILORI "
		cQuery += "		   AND DTQ.DTQ_VIAGEM = DUD.DUD_VIAGEM "
		cQuery += "INNER JOIN " + RetSqlName("DT6") + " DT6 "
		cQuery += "		ON DUD.DUD_FILIAL = DT6.DT6_FILIAL "
		cQuery += "		   AND DUD.DUD_FILDOC = DT6.DT6_FILDOC "
		cQuery += "		   AND DUD.DUD_DOC = DT6.DT6_DOC "
		cQuery += "		   AND DUD.DUD_SERIE = DT6.DT6_SERIE "
		cQuery += "INNER JOIN " + RetSqlName("DY4") + " DY4 "
		cQuery += "		ON DUD.DUD_FILIAL = DY4.DY4_FILIAL "
		cQuery += "		   AND DUD.DUD_FILDOC = DY4.DY4_FILDOC "
		cQuery += "		   AND DUD.DUD_DOC = DY4.DY4_DOC "
		cQuery += "		   AND DUD.DUD_SERIE = DY4.DY4_SERIE "
		
		cQuery += "INNER JOIN " + RetSqlName("DTC") + " DTC "
		cQuery += "		ON DTC.DTC_FILIAL = '"+ FwxFilial("DTC") +"' "
		cQuery += "		   AND DTC.DTC_NUMNFC = DY4.DY4_NUMNFC  "
		cQuery += "		   AND DTC.DTC_SERNFC = DY4.DY4_SERNFC  "
		cQuery += "		   AND DTC.DTC_CLIREM = DY4.DY4_CLIREM  "
		cQuery += "		   AND DTC.DTC_LOJREM = DY4.DY4_LOJREM  "  
		cQuery += "		   AND DTC.DTC_CODPRO = DY4.DY4_CODPRO  "
		cQuery += "		   AND DTC.DTC_FILORI = DY4.DY4_FILORI  "
		cQuery += "		   AND DTC.DTC_LOTNFC = DY4.DY4_LOTNFC  " 
		cQuery += "INNER JOIN " + RetSqlName("SA1") + " SA1 "
		cQuery += "		ON DY4.DY4_FILIAL = SA1.A1_FILIAL "
		cQuery += "		   AND DY4.DY4_CLIREM = SA1.A1_COD "
		cQuery += "		   AND DY4.DY4_LOJREM = SA1.A1_LOJA "
		cQuery += "WHERE DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
		cQuery += "		 AND DTQ.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DUD.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DT6.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DY4.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DTC.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DTC.DTC_CNFCOL = '1' "
		cQuery += "		 AND SA1.D_E_L_E_T_ = ' ' "
		cQuery += "		 AND DTQ.DTQ_FILORI = '" + cFilOri + "' "
		cQuery += "		 AND DTQ.DTQ_VIAGEM = '" + cViagem + "' "
		cQuery += "		 AND EXISTS "
		cQuery += "				( SELECT DDR.R_E_C_N_O_ "
		cQuery += "					FROM " + RetSqlName("DDR") + " DDR "
		cQuery += "					WHERE DY4.DY4_FILIAL = DDR.DDR_FILIAL "
		cQuery += "						  AND DY4.DY4_FILORI = DDR.DDR_FILNFC "
		cQuery += "						 AND DY4.DY4_NUMNFC = DDR.DDR_NUMNFC "
		cQuery += "						 AND DY4.DY4_SERNFC = DDR.DDR_SERNFC "
		cQuery += "						 AND DY4.DY4_LOTNFC = DDR.DDR_LOTNFC "
		cQuery += "						 AND DY4.DY4_CODPRO = DDR.DDR_CODPRO "
		cQuery += "						 AND DDR.D_E_L_E_T_ = ' ' "
		cQuery += " AND DDR.DDR_STATUS  "+ Iif(cTypeOper $ "C|CE"," <= '5' "," = '9' ") +")"

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, , cQuery), cAliasQry, .F., .T.)
		
		If (cAliasQry)->(!Eof())
		
			cXMLRet := "<BusinessEvent>"
			cXMLRet +=     "<Entity>LOADINGANDUNLOADING</Entity>"
			cXMLRet +=     "<Event>" + cEvent + "</Event>"
			cXMLRet += "</BusinessEvent>"
		
			cXMLRet += "<BusinessContent>"
			cXMLRet += 	"<TypeOfOperation>" + cTypeOper + "</TypeOfOperation>"
			cXMLRet += 	"<Reversal>" + Iif(lEstorno,"S","N") + "</Reversal>
			cXMLRet += 	"<BranchOfOrigin>" + cFilOri + "</BranchOfOrigin>"
			cXMLRet +=	"<TargetBranch>" + (cAliasQry)->FILDES + "</TargetBranch>"
			cXMLRet +=	"<ListOfVehicle>"
			
			dbSelectArea("DTR")
			DTR->(dbSetOrder(1))
			
			// Posiciona nos veiculos da Viagem
			If DTR->( dbSeek(FwxFilial("DTR")+cFilOri+cViagem) )
			
				// Busca e adiciona todos os veiculos da viagem
				While DTR->(!EOF()).AND. DTR->DTR_FILIAL == FwxFilial("DTR") .AND. DTR->DTR_FILORI == cFilOri .AND. DTR->DTR_VIAGEM == cViagem
					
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
			cXMLRet += 	"<NumberOfTrip>" + cViagem + "</NumberOfTrip>"
			cXMLRet += 	"<TypeOfTrip>" + cSerVia + "</TypeOfTrip>"
			cXMLRet += 	"<ListOfDocument>"
			
			cFilDoc := ""
			cDoc    := ""
			cSerDoc  := ""
			cFilDca := ""
			cChvCte := ""
			cChvCtg := ""
			
			While (cAliasQry)->(!Eof())
			
				If cFilDoc  != (cAliasQry)->DUD_FILDOC .OR.;
					cDoc    != (cAliasQry)->DUD_DOC .OR.;
					cSerDoc  != (cAliasQry)->DUD_SERIE .OR.;
					cFilDca != (cAliasQry)->DUD_FILDCA .OR.;
					cChvCte != (cAliasQry)->DT6_CHVCTE .OR.;
					cChvCtg != (cAliasQry)->DT6_CHVCTG
					
					If cFilDoc != ""
						cXMLRet += 	"</ListOfNF>"
						cXMLRet += "</Document>"
					EndIf
										
					cFilDoc := (cAliasQry)->DUD_FILDOC
					cDoc    := (cAliasQry)->DUD_DOC
					cSerDoc  := (cAliasQry)->DUD_SERIE
					cFilDca := (cAliasQry)->DUD_FILDCA
					cChvCte := (cAliasQry)->DT6_CHVCTE
					cChvCtg := (cAliasQry)->DT6_CHVCTG
					
					cXMLRet += "<Document>"
					cXMLRet += 	"<BranchOfDocument>" + cFilDoc + "</BranchOfDocument>"
					cXMLRet += 	"<NumberOfDocument>" + cDoc + "</NumberOfDocument>"
					cXMLRet += 	"<SeriesOfDocument>" + cSerDoc + "</SeriesOfDocument>"
					cXMLRet += 	"<DischargeBranch>" + cFilDca + "</DischargeBranch>"
					cXMLRet += 	"<KeyCte>" + cChvCte + "</KeyCte>"
					cXMLRet += 	"<KeyCtg>" + cChvCtg + "</KeyCtg>"
					cXMLRet += 	"<ListOfNF>"
				EndIf
				
				cNumNf  := (cAliasQry)->DTC_NUMNFC
				cSerNf  := (cAliasQry)->DTC_SERNFC
				cProduto := (cAliasQry)->DTC_CODPRO
				cCgc    := (cAliasQry)->A1_CGC
				
				cXMLRet += "<NF>"
				cXMLRet += 	"<DocCustomer>" + cNumNf + "</DocCustomer>"
				cXMLRet += 	"<SeriesCustomerDoc>" + cSerNf + "</SeriesCustomerDoc>"
				cXMLRet += 	"<Product>" + cProduto + "</Product>"
				cXMLRet += 	"<Cgc>" + cCgc + "</Cgc>"
				cXMLRet += "</NF>"
				
				dbSelectArea("DDR")
				DDR->( dbSetOrder(2) )
				If DDR->( dbseek( FwxFilial("DDR") + cFilDoc + cNumNf + cSerNf) )
					cLote := DDR->DDR_LOTNFC
					 
					aAtuEtqs := {} 
					While DDR->(!EOF()) .AND. DDR->DDR_FILIAL == FwxFilial("DDR") .AND. DDR->DDR_FILNFC == cFilDoc .AND.;
										DDR->DDR_NUMNFC == cNumNf .AND. DDR->DDR_SERNFC == cSerNf 
						
						If  DDR->DDR_STATUS ==  Iif(cTypeOper $ "C|CE","5","9")	
							cStatus :=  Iif(cTypeOper $ "C|CE","6","A")	
							aCpo := {}
							// Campos que serão atualizados na Etiqueta 
							AADD(aCpo,{"DDR", "DDR_STATUS"  , cStatus})
							AADD(aCpo,{"DDR", "DDR_FILORI"  , DDR->DDR_FILORI})
							AADD(aCpo,{"DDR", "DDR_CODETI"  , DDR->DDR_CODETI})
							AADD(aCpo,{"DDW", "DDW_FILORI"  , DDR->DDR_FILORI})
							AADD(aCpo,{"DDW", "DDW_CODETI"  , DDR->DDR_CODETI})
							AADD(aCpo,{"DDW", "DDW_CODOPE"  , "1"})
							AADD(aCpo,{"DDW", "DDW_FILDOC"  , cFilDoc})
							AADD(aCpo,{"DDW", "DDW_DOC"  	, cDoc})
							AADD(aCpo,{"DDW", "DDW_SERIE"  	, cSerDoc})
							AADD(aCpo,{"DDW", "DDW_DATMOV"  , dDataBase})
							AADD(aCpo,{"DDW", "DDW_HORETI"  , TIME()})
							AADD(aCpo,{"DDW", "DDW_CODUSR"  , RetCodUsr()})
							AADD(aCpo,{"DDW", "DDW_NOMUSR"  , AllTrim(UsrFullName(RetCodUsr()))})
							AADD(aCpo,{"DDW", "DDW_FUNCAO"  , FUNNAME()})
							AADD(aCpo,{"DDW", "DDW_STATUS"  , cStatus})
							AADD(aCpo,{"DDW", "DDW_VIAGEM"  , cViagem})
							AADD(aCpo,{"DDW", "DDW_FILVGM"  , cFilOri})
							
							AADD(aAtuEtqs,aCpo)
						EndIf
						
						DDR->( dbSkip() )
					EndDo
	
					// Atualiza os Status e grava a viagem nas Etqs
					aRetAtu := A055xAut( cFilDoc, cNumNF, cSerNf, DDR->DDR_CLIREM, DDR->DDR_LOJREM ,cLote, cProduto, aAtuEtqs, MODEL_OPERATION_UPDATE , .T. )

					// Verifica erro na atualização de Etiquetas
					If ! aRetAtu[1]
						lRet := .T.
						Exit
					EndIf
					
				EndIf
				
				(cAliasQry)->(dbSkip())
				
			EndDo
			
			cXMLRet +=		"</ListOfNF>"
			cXMLRet += "</Document>"
				
			cXMLRet += 	"</ListOfDocument>"
			cXMLRet += "</BusinessContent>"
		EndIf	
		(cAliasQry)->(dbCloseArea())
	EndIf
EndIf

RestArea(aArea)

Return {lRet, cXMLRet}
