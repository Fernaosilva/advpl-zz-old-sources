#INCLUDE "PROTHEUS.CH"                
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "TMSI141.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSI141
Função de recebimento da conferencia do retorno de viagens de entrega.

@class
@author	Paulo Henrique Corrêa Cardoso	
@version	1.0
@since		12/05/2015
@return	
@Param		cXML: 			Xml.
@Param		nTypeTrans: 	Tipo de transação: Envio/Recebimento.
@Param		cTypeMessage: 	Tipo da mensagem.
@sample

/*/
//-------------------------------------------------------------------
Function TMSI141( cXML, nTypeTrans, cTypeMessage )
Local lRet     		:= .T.			// Recebe o Retorno
Local cXMLRet  		:= ""			// Recebe o XML de Retorno
Local cError		:= ""			// Recebe o Erro
Local cWarning 		:= ""			// Recebe o Aviso
Local cEvent		:= "upsert"		// Recebe o Evento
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
Local aEtqs			:= {}			// Recebe as Etiquetas do xml
Local oBusCont		:= NIL			// Recebe o Obejeto BusinessContent
Local oBusMess	 	:= NIL			// Recebe o Obejeto BusinessMessage
Local lErro		 	:= .F.			// Recebe se houve erro
Local oXml 			:= Nil			// Recebe o Objeto do XML
Local oBusDocs		:= NIL			// Recebe o Objeto de Documentos
Local oBusNFs		:= NIL			// Recebe o Objeto de NFs
Local nCntEtq		:= 0			// Recebe o Contador de Etiquetas
Local cCliRem		:= ""			// Recebe o Cliete Remetente
Local cLojRem		:= ""			// Recebe a Loja do Cliente Remetente
Local cLote 		:= ""			// Recebe o Lote
Local lFalhaEtq		:= .F.			// Recebe se houve falha nas etiquetas
Local nCntNf		:= 0			// Recebe o Contador das NFs
Local nCntDoc		:= 0			// Recebe o Contador de Docs
Local nCount		:= 0			// Recebe o Contador
Local aCpo	 	 	:={}			// Recebe os dados da Etiqueta
Local cStatus	 	:= ""			// Recebe o Status
Local aAtuEtqs	 	:= {}			// Recebe as Etiquetas que serão atualizadas
Local aRetAtu	 	:= {}			// Recebe a Retorno da ROtina de Atualização de Etiquetas
Local cAtvChg		:= ""			// Recebe a Atividade de chegada
Local cCodOco 		:= ""			// Recebe o Código da Ocorrência
Local nTotReg   	:= 0
Local nTotF         := 0
Local cAliasT    	:= GetNextAlias()
Local bQuery     	:= {|| Iif(Select(cAliasT) > 0, (cAliasT)->(dbCloseArea()), Nil) , dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T.), dbSelectArea(cAliasT), (cAliasT)->(dbEval({|| nTotReg++ })), (cAliasT)->(dbGoTop())  }
Local cDbType    	:= TCGetDB()
Local cFuncNull 	:= ""
Local aOcoGer		:= {}
Local cbkpModulo	:= cModulo
Local nbkpModulo	:= nModulo
Local aOrderSts		:= {}
Local cOcoEncPro	:= SuperGetMv( "MV_OCOENVG" , .F. ,"",  )	

// Tratamento para ISNULL em diferentes BD's
Do Case
	Case cDbType $ "DB2/POSTGRES"
		cFuncNull	:= "COALESCE"
	Case cDbType $ "ORACLE/INFORMIX"
  		cFuncNull	:= "NVL"
 	Otherwise
 		cFuncNull	:= "ISNULL"
EndCase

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
					
					// Recebe a Filial de Origem
					If !lErro .AND.  XmlChildEx( oBusCont, "_BRANCHOFORIGIN" ) # NIL
						cFilOri := PadR(oBusCont:_BranchOfOrigin:Text, TamSX3("DTQ_FILORI")[1])
					Else
						lErro := .T.	
					EndIf
					
					// Recebe a Viagem
					If !lErro .AND.  XmlChildEx( oBusCont, "_NUMBEROFTRIP" ) # NIL
						cViagem := PadR(oBusCont:_NumberOfTrip:Text, TamSX3("DTQ_VIAGEM")[1])
					Else
						lErro := .T.	
					EndIf
					
					
					cAtvChg	:= SuperGetMv( "MV_ATIVCHG" , .F. ,"",  )
					dbSelectArea("DTW")
					DTW->( dbSetOrder(4) )
					// Verifica se possui apontamento de Chegada de Viagem
					If Iif(DTW->( dbSeek(FwxFilial("DTW") + cFilOri + cViagem + cAtvChg  ) ) , !Empty(DTW->DTW_DATINI) , .F.)
					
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
														cLote 	:= Posicione("DTC",2,FWxFilial("DTC")+cNumNF+cSerNf+cCliRem+cLojRem+cProduto+cFilDoc , "DTC_LOTNFC")
													
														dbSelectArea("DDR")
														DDR->( dbSetOrder(2) )
														If DDR->( dbseek( FwxFilial("DDR") + cFilDoc + cNumNF + cSerNf + cLote + cProduto) )
															
															// Prepara variaveis de Atualização de Etiquetas		
															aAtuEtqs := {}
																							
															// Varre as Etiquetas da nota
															While DDR->(!EOF()) .AND. DDR->DDR_FILIAL == FwxFilial("DDR") .AND. DDR->DDR_FILNFC == cFilDoc .AND.;
																		DDR->DDR_NUMNFC == cNumNF .AND. DDR->DDR_SERNFC == cSerNf .AND. DDR->DDR_LOTNFC ==  cLote .AND.;
																		DDR->DDR_CODPRO == cProduto 
																  
																If   DDR->DDR_STATUS == "7" // Verificar Chegada de viagem 
																	aCpo := {}
																	cCodOco := ""	
																	// Define os Status das Etiquetas
																	If (nPos := ASCAN(aEtqs, { |x| x[1] == DDR->DDR_CODETI }))  == 0
																		cStatus := "F" // Entrege
																		cCodOco := cOcoEncPro //Ocorrencia de Encerra Processo por Doc (MV_OCOENVG)
																	Else
																		cStatus := "G" // Não Entregue
																		lFalhaEtq := .T.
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
																	  
																EndIf
																
																AADD(aAtuEtqs,aCpo)
																DDR->( dbSkip() )
															EndDo
															
															// Atualiza os Status
															aRetAtu := A055xAut( cFilDoc, cNumNF, cSerNf, cCliRem, cLojRem ,cLote, cProduto, aAtuEtqs, MODEL_OPERATION_UPDATE , .F. )
															// Verifica erro na atualização de Etiquetas
															If ! aRetAtu[1]
																cXmlRet := aRetAtu[2] 
																lErro := .T.
																lRet := .T.
																Exit
															Else
																
																// Utilizado para diferenciar o time entre os registros e acertar a ordenação
																Sleep ( 1000 )
																
																//-- Verifica Se Estorno Da NF é Total
																cQuery := ""
																cQuery += " SELECT          DDR.DDR_FILIAL,DDR.DDR_FILORI,DDR.DDR_FILNFC,DDR.DDR_NUMNFC,DDR_SERNFC, "
																cQuery += " 					DDR.DDR_CLIREM,DDR.DDR_LOJREM,DDR.DDR_LOTNFC,DDR.DDR_CODPRO, "
																cQuery += " 					DDR.DDR_CODETI,DDR.DDR_STATUS, "
																cQuery += "                (SELECT  " + cFuncNull + "(DDW.DDW_STATUS,' ') "
																cQuery += "                 FROM    " +	RetSqlName("DDW") + " DDW "
																cQuery += "                 INNER JOIN (    SELECT      DDW2.DDW_CODETI,MAX(DDW2.R_E_C_N_O_) AS DDWREC "
																cQuery += "                                 FROM        " +	RetSqlName("DDW") + " DDW2 "
																cQuery += "                                 WHERE       DDW2.DDW_FILIAL  =  '" + xFilial("DDW") + "' "
																cQuery += "                                 AND         DDW2.DDW_FILORI  =  DDR.DDR_FILORI "
																cQuery += "                                 AND         DDW2.DDW_CODETI  =  DDR.DDR_CODETI "
																cQuery += "                                 AND         DDW2.D_E_L_E_T_  =  ' ' "
																cQuery += "                                 GROUP BY    DDW2.DDW_CODETI ) TRB "
																cQuery += "                 ON      TRB.DDWREC      =  DDW.R_E_C_N_O_ "
																cQuery += "                 WHERE   DDW.DDW_FILIAL  =  '" + xFilial("DDW") + "' "
																cQuery += "                 AND     DDW.DDW_FILORI  =  DDR.DDR_FILORI "
																cQuery += "                 AND     DDW.DDW_CODETI  =  DDR.DDR_CODETI "
																cQuery += "                 AND     DDW.D_E_L_E_T_  =  ' '  ) AS DDW_STATUS "
																cQuery += " FROM            " +	RetSqlName("DDR") + " DDR "
																cQuery += " WHERE           DDR.DDR_FILIAL =  '" + xFilial("DDR") + "' "
																cQuery += " AND             DDR.DDR_FILNFC =  '" + cFilDoc        + "' "
																cQuery += " AND             DDR.DDR_NUMNFC =  '" + cNumNF         + "' "
																cQuery += " AND             DDR.DDR_SERNFC =  '" + cSerNf         + "' "
																cQuery += " AND             DDR.DDR_LOTNFC =  '" + cLote          + "' "
																cQuery += " AND             DDR.D_E_L_E_T_ = ' ' "
	
																cQuery := ChangeQuery(cQuery)
	
																//-- Executa Query
																Eval(bQuery)
	
																nTotF := 0
																DbSelectArea(cAliasT)
																While (cAliasT)->(!Eof())
	
																	If Alltrim((cAliasT)->DDW_STATUS) == 'G'
																		nTotF ++
																	EndIf
	
																	(cAliasT)->(DbSkip())
																EndDo
	
																//-- Se Todos Registros = 'F' Estorna Toda Viagem
																If nTotF == nTotReg
	
																	DbSelectArea(cAliasT)
																	(cAliasT)->(DbGoTop())
																	While (cAliasT)->(!Eof())
	
																		//-- Remove as etiquetas da viagem e volta ao ultimo status antes da viagem
																		TMSRemovVg((cAliasT)->DDR_FILNFC,;	//-- cFilNfc
																					(cAliasT)->DDR_NUMNFC,;	//-- cNfc
																					(cAliasT)->DDR_SERNFC,;	//-- cSerNfc
																					(cAliasT)->DDR_CLIREM,;	//-- cCliRem
																					(cAliasT)->DDR_LOJREM,;	//-- cLojRem
																					(cAliasT)->DDR_LOTNFC,;	//-- cLotNfc
																					(cAliasT)->DDR_CODPRO )	//-- cProduto
	
																		(cAliasT)->(DbSkip())
																	EndDo
																EndIf
	
																//-- Fecha Arquivo Temporário
																If Select(cAliasT) > 0
																	(cAliasT)->(DbCloseArea())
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
									
					
							If lRet .AND. !lErro .AND. !Empty(cFilOri) .AND. !Empty(cViagem)
								cModulo := "TMS" 
								nModulo := 43
								
								AADD(aOrderSts,"G")
								AADD(aOrderSts,"F")
								// Gera Ocorrencias Automaticas para as Não Entregues
			 					aOcoGer := IntColGOco(cFilOri,cViagem,,aOrderSts)
			 					If Len(aOcoGer)== 3 
				 					If Empty(aOcoGer[3])
				 						// Grava a Ocorrencia nas Etiquetas
				 						TMSLotDDR( cFilOri ,Nil, 'G' , 'G',cViagem,,aOcoGer[1],aOcoGer[2],.F.)
				 						TMSLotDDR( cFilOri ,Nil, 'F' , 'F',cViagem,,aOcoGer[1],aOcoGer[2],.F.)
									Else
										lErro 	:= .T.
										cXmlRet := aOcoGer[3]
										lRet := .T.
									EndIf
								Else
									lErro 	:= .T.
									cXmlRet := STR0007 // "Problema ao buscar dados para a inclusao de Ocorrencias"
									lRet := .T.
								EndIf
			 					
			 					cModulo := cbkpModulo
								nModulo := nbkpModulo
							Else
								lErro := .T.
							EndIf
						Else
							lErro := .T.					
						EndIf
					Else
						cXmlRet :=  STR0006  //"A viagem precisa possuir um Apontamento de Atividade do tipo Chegada de Viagem"
						Help("", 1, "TMSI210001", , STR0006, 1, 0) //"A viagem precisa possuir um Apontamento de Atividade do tipo Chegada de Viagem"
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
			cXmlRet :=  STR0005 //ERRO EAI - Falha ao manipular o XML
			Help("", 1, "TMSI210001", , STR0005, 1, 0) //ERRO EAI - Falha ao manipular o XML
		EndIf
		
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
	
		oXml := XmlParser( cXml, '_', @cError, @cWarning )

		If oXml <> Nil .And. Empty(cError) .And. Empty(cWarning)
		
			// Identifica se o processamento pelo parceiro ocorreu com sucesso.
			If XmlChildEx( oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .AND. ;
				Upper(oXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == 'OK'
				
				cXmlRet :=  STR0001 //Processamento OK.
				
			Else
				lRet    := .T.
			
				cXmlRet :=  STR0002 //ERRO EAI - Status vazio ou com erro
				
				Help("", 1, "TMSI210002", , STR0004 + " - " + STR0003, 1, 0) //"AVISO|ERRO" - "A etiqueta e codigo da ocorrencia nao serão atualizados no sistema"
				
				//------------------------------------------------------------------//
				//  Transforma estrutura das mensagens de erro em array				//
				// para concatenar com a mensagem de retorno						//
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
			cXmlRet := STR0004 + " - " + cWarning + ' | ' + cError//AVISO|ERRO - cWarning | cError
			Help("", 1, "TMSI210003", , STR0004 + " - " + cWarning + ' | ' + cError + " - " + STR0003, 1, 0) //AVISO|ERRO - cWarning | cError - A etiqueta nao sera atualizada no sistema
			
		EndIf
	ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
			cXMLRet := '1.000'
	EndIf	

EndIf
RestArea(aArea)

Return {lRet, cXMLRet}