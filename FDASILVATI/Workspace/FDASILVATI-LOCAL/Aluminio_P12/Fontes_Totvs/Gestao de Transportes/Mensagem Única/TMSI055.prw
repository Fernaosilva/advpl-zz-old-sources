#INCLUDE "PROTHEUS.CH"                
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "TMSI055.CH"
#Include "FWMVCDEF.CH"

/*/-----------------------------------------------------------
{Protheus.doc} TMSI055()
Marca ou desmarca todos os itens do Grid

Uso: SIGATMS

@sample
//TMSI055( cXML, nTypeTrans, cTypeMessage )

@author Paulo Henrique Correa Cardoso
@since 09/03/2015
@version 1.0
-----------------------------------------------------------/*/
Function TMSI055( cXML, nTypeTrans, cTypeMessage )

Local lRet     	 	:= .T.	 										// Recebe o retorno
Local cError	 	:= ""											// Recebe o Erro
Local cWarning 	 	:= "" 											// Recebe o Warning
Local oBusCont	 	:= NIL											// Recebe o Obejeto BusinessContent
Local oBusMess	 	:= NIL											// Recebe o Obejeto BusinessMessage
Local lMVTMSCOBR 	:= SuperGetMv( "MV_TMSCOBR" , .F. , .F.,  )		// Verifica se a conferência das etiquetas é obrigatória antes do cálculo do frete.
Local cEvent	 	:= "upsert"										// Recebe o Evento do EAI
Local cNumNFC	 	:= ""											// Recebe o Numero da NFC
Local cSerieNFC	 	:= ""											// Recebe a Serie da NFC
Local cProduto	 	:= ""											// Recebe o Codigo do Produto
Local aAtuEtqs	 	:= {}											// Recebe as Etiquetas que serão atualizadas
Local aRetAtu	 	:= {}											// Recebe a Retorno da ROtina de Atualização de Etiquetas
Local cFilOri	 	:= ""											// Recebe a Filial de Origem
Local cCliRem	 	:= ""											// Recebe o Cliente Remetente
Local cLojRem	 	:= ""											// Recebe a Loja do Cliente Remetente
Local cLote		 	:= ""											// Recebe o Lote 
Local aCpo	 	 	:={}											// Recebe os dados da Etiqueta
Local cStatus	 	:= ""											// Recebe o Status
Local aEtqs		 	:= {}											// Recebe as Etiquetas
Local lErro		 	:= .F.											// Recebe se houve erro
Local oModel	 	:= NIL											// Recebe o Modelo
Local oMdlFldDDR 	:= NIL											// Recebe o Modelo do Cabecalho DDR
Local oMdlGrdDDR 	:= NIL											// Recebe o Modelo do Grid DDR
Local nOperat	 	:= 0											// Recebe a Operacao do Modelo 
Local cCgc		 	:= ""											// Recebe o CGC
Local cTipoRec	 	:= ""											// Recebe o Tipo da mensagem de Recebimento  onde 1 =  Inicio de Conferencia e 2 =  Conferido
Local cCompSts	 	:= ""											// Recebe o Status de Comparação para a busca das etiquetas na mensagem de recebimento
Local nCount	 	:= 0											// Rcebe o Contador
Local cXMLRet	 	:= ""											// Recebe o XML de Retorno
Local aArea		 	:= GetArea()									// Recebe a Area Atual
Local lAtuLot	 	:= .F.											// Verifica se Atualiza o Lote
Local oXml 	 	 	:= Nil											// Recebe o objeto do XML
Local lFalhaEtq	 	:= .F.											// Verifica se houve falha em alguma etiqueta no retorno da venture
Local cNomeCli	 	:= ""											// Recebe o Nome do Cliente.
Local cMsgBlq	 	:= ""
Local nTotReg    	:= 0
Local cAliasT    	:= ''
Local bQuery     	:= {|| Iif(Select(cAliasT) > 0, (cAliasT)->(dbCloseArea()), Nil) , dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T.), dbSelectArea(cAliasT), (cAliasT)->(dbEval({|| nTotReg++ })), (cAliasT)->(dbGoTop())  }

//-- Inicializa Controle Transacional TTS
Begin Transaction

Begin Sequence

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
					
					// Recebe a Filial 
					If !lErro .AND.  XmlChildEx( oBusCont, "_BRANCHOFORIGIN" ) # NIL
						cFilOri := PadR(oBusCont:_BranchOfOrigin:Text, TamSX3("DTC_FILORI")[1])
					Else
						lErro := .T.	
					EndIf
					
					// Recebe o Numero da Nota
					If !lErro .AND. XmlChildEx( oBusCont, "_NUMBEROFNFC" ) # NIL 
						cNumNFC := PadR(oBusCont:_NumberOfNFC:Text, TamSX3("DTC_NUMNFC")[1])
					Else
						lErro := .T.
					EndIf
					
					// Recebe a Serie da Nota
					If !lErro .AND. XmlChildEx( oBusCont, "_SERIEOFNFC" ) # NIL 
						cSerieNFC := PadR(oBusCont:_SerieOfNFC:Text, TamSX3("DTC_SERNFC")[1])
					Else
						lErro := .T.
					EndIf
					
					// Recebe o Produto
					If !lErro .AND.  XmlChildEx( oBusCont, "_PRODUCT" ) # NIL 
						cProduto := PadR(oBusCont:_Product:Text, TamSX3("DTC_CODPRO")[1])
					Else
						lErro := .T.
					EndIf
					
					// Recebe o CGC
					If !lErro .AND. XmlChildEx( oBusCont, "_CGC" ) # NIL
						cCgc := PadR(oBusCont:_CGC:Text, TamSX3("A1_CGC")[1])
					Else
						lErro := .T.
					EndIf
					
					// Recebe o Tipo da Mensagem de Recebimento
					If !lErro .AND. XmlChildEx( oBusCont, "_TYPEOFRECEIPT" ) # NIL
						cTipoRec := PadR(oBusCont:_TypeOfReceipt:Text, 1)
					Else
						lErro := .T.
					EndIf
										
					
					// Recebe as Etiquetas
					If !lErro .AND.  XmlChildEx( oBusCont, "_LISTOFLABEL" ) # NIL 
						
						// Transforma o Objeto de Etiquetas em Array
						If 	XmlChildEx( oBusCont:_ListOfLabel, "_LABEL" ) # NIL 
							If ValType(oBusCont:_ListOfLabel:_Label) <> "A"  
								XmlNode2Arr(oBusCont:_ListOfLabel:_Label, "_LABEL")
							EndIf
							
							// Monta o Array de Etiquetas
							aEtqs	:= {}
							For nCount := 1 To Len(oBusCont:_ListOfLabel:_Label)
																					
								Aadd(aEtqs,oBusCont:_ListOfLabel:_Label[nCount]:Text)
											
							Next nCount
						EndIf
									
					EndIf
					
					If !lErro
						If !(Empty(cCgc) .OR. Empty(cNumNFC) .OR. Empty(cFilOri) .OR. Empty(cSerieNFC) .OR. Empty(cProduto) )
						
							cCliRem	:= Posicione("SA1",3,FWxFilial("SA1") + cCgc , "A1_COD")
							cLojRem	:= Posicione("SA1",3,FWxFilial("SA1") + cCgc , "A1_LOJA")
							cLote 	:= Posicione("DTC",2,FWxFilial("DTC")+cNumNFC+cSerieNFC+cCliRem+cLojRem+cProduto+cFilOri, "DTC_LOTNFC")
						
							dbSelectArea("DDR")
							DDR->( dbSetOrder(2) )
							If DDR->( dbseek( FwxFilial("DDR") + cFilOri + cNumNFC + cSerieNFC + cLote + cProduto) )
								
								/*------------------------------------------------------------
								  --- Veriifica o tipo da mensagem -  Inicio de conferencio--- 
								  --- ou conferido, para a definição do Status de Busca    ---
								  ------------------------------------------------------------*/
								If cTipoRec == "1" 
									cCompSts := "1" 	// Aguardando Conferencia
								Else
									cCompSts := "2" 	// Em Conferencia
								EndIf
									
								// Varre as Etiquetas da nota
								cMsgBlq := ""
								While DDR->(!EOF()) .AND. DDR->DDR_FILIAL == FwxFilial("DDR") .AND. DDR->DDR_FILNFC == cFilOri .AND.;
											DDR->DDR_NUMNFC == cNumNFC .AND. DDR->DDR_SERNFC == cSerieNFC .AND. DDR->DDR_LOTNFC ==  cLote .AND.;
											DDR->DDR_CODPRO == cProduto
									  
									If DDR->DDR_STATUS == cCompSts 
									  				 
									  	aCpo := {}	
										// Define os Status das Etiquetas
										If cTipoRec == "1"
											cStatus := "2" // Em Conferencia
										Else
											If ASCAN(aEtqs, DDR->DDR_CODETI) == 0
												cStatus := "3" // Conferido 
											Else
												cStatus := "4" // Erro
												lFalhaEtq := .T.

												cMsgBlq   +=	( 	  DDR->DDR_CODETI													+ "#" +; //-- "Numero Da Etiqueta"
																	  DDR->DDR_NUMNFC + "-" + DDR->DDR_SERNFC							+ "#" +; //-- "Documento Cliente"
																	  DDR->DDR_CODPRO   												+ "#" +; //-- " Cod Produto"
																	  "Tipo :"+ STR0008 + DDR->DDR_LOTNFC + ' ' + STR0007				+ "#" +; //-- "Lote: " "Erro Conferência"
																	  ""																+ "|" )	 //-- "Campo não utilizado 
											EndIf
										EndIf
										
										// Campos que serão atualizados na Etiqueta 
										AADD(aCpo,{"DDR", "DDR_STATUS"  , cStatus})
										AADD(aCpo,{"DDR", "DDR_FILORI"  , DDR->DDR_FILORI})
										AADD(aCpo,{"DDR", "DDR_CODETI"  , DDR->DDR_CODETI})
										AADD(aCpo,{"DDW", "DDW_FILORI"  , DDR->DDR_FILORI})
										AADD(aCpo,{"DDW", "DDW_CODETI"  , DDR->DDR_CODETI})
										AADD(aCpo,{"DDW", "DDW_CODOPE"  , "1"})
										AADD(aCpo,{"DDW", "DDW_DATMOV"  , dDataBase})
										AADD(aCpo,{"DDW", "DDW_HORETI"  , TIME()})
										AADD(aCpo,{"DDW", "DDW_CODUSR"  , RetCodUsr()})
										AADD(aCpo,{"DDW", "DDW_NOMUSR"  , AllTrim(UsrFullName(RetCodUsr()))})
										AADD(aCpo,{"DDW", "DDW_FUNCAO"  , FUNNAME()})
										AADD(aCpo,{"DDW", "DDW_STATUS"  , cStatus})
										AADD(aAtuEtqs,aCpo)
									EndIf
									  
									DDR->( dbSkip() )
								EndDo
								
								// Atualiza os Status
								aRetAtu := A055xAut( cFilOri, cNumNFC, cSerieNFC, cCliRem, cLojRem ,cLote, cProduto, aAtuEtqs, MODEL_OPERATION_UPDATE , .F. )
								
								// Verifica erro na atualização de Etiquetas
								If ! aRetAtu[1]
									lRet := .T.
									cXmlRet :=  aRetAtu[2]  
								EndIf
													
								If lRet .AND. cTipoRec == "2" 
									
									// Posiciona No Lote De NFs Cliente
									DbSelectArea("DTP")
									DbSetOrder(1)
									MsSeek(xFilial("DTP") + cLote )

									If lFalhaEtq

										// Gera Bloqueio
										If FindFunction("TMSA029USE") .And. Tmsa029Use("TMSA055")
										
											// Inclui Bloqueio Tabela DDU
											If Tmsa029Blq( 3  ,; 																//-- 01 - nOpc
															'TMSA055',;															//-- 02 - Rotina
															'EC',;																//-- 03 - Tipo Bloq //-- EC -> 'ERRO CONFERENCIA ETIQUETAS'
															cFilOri,;															//-- 04 - Filial Origem
															'DDR',;																//-- 05 - Tabela Referencial
															'2',;																//-- 06 - Indice Da Tabela
															FwxFilial("DDR") + cFilOri + cNumNFC + cSerieNFC + cLote ,; 		//-- 07 - Chave Indexação
															cNumNFC + '-' + cSerieNFC + ' ' + cLote,;							//-- 08 - Código Que Será Apresentado Ao Usuário Para Identificação Do Registro
															cMsgBlq ) 															//-- 09 - Detalhes Adicionais a Respeito Do Bloqueio

										
											Else
												ConOut(ProcName() + " Erro Na Geração Do Bloqueio Tabela DDU. " + Time())
											EndIf
										Else

											lRet := .T.
											cXmlRet :=  STR0009 //STR0009 "ERRO As Regras De Bloqueio Da Rotina TMSA029 Não Existem Ou Estão Desativadas!"
											Help("", 1, "TMSI055004", , STR0009 , 1, 0) //-- "ERRO As Regras De Bloqueio Da Rotina TMSA029 Não Existem Ou Estão Desativadas!" 			

											//-- Executa RoolBack Nas Atualizações De Todas Tabelas
											If InTransaction()
												DisarmTransaction()
												Break
											EndIf
										EndIf
									EndIf

									//-- Verifica Se Ainda Existem Etiquetas Com Falha
									If !lFalhaEtq
									
										cAliasT := GetNextAlias()
										nTotReg := 0

										cQuery := ""

										cQuery += " SELECT  0 AS LINHA "
										cQuery += " FROM    " +	RetSqlName("DDR") + " DDR "
										cQuery += " WHERE   DDR.DDR_FILIAL = '" + xFilial("DDR") + "' "
										cQuery += " AND     DDR.DDR_FILORI = '" + cFilOri + "' "
										cQuery += " AND     DDR.DDR_LOTNFC = '" + cLote   + "' "
										cQuery += " AND     DDR.DDR_STATUS = '4' " //-- Falha Conferencia
										cQuery += " AND     DDR.D_E_L_E_T_ = ' ' "
									
										cQuery := ChangeQuery(cQuery)
									
										//-- Executa Query
										Eval(bQuery)

										If nTotReg > 0
											lFalhaEtq := .t. //-- Continua Com Falha Pois Ainda Existem Etiquetas Com Falha No DDR
										EndIf
										
										//-- Fecha Arquivo Temporário
										If !Empty(cAliasT) .And. Select(cAliasT) > 0
											(cAliasT)->(DbCloseArea())
										EndIf	
									EndIf
									
									If lFalhaEtq
										// Bloqueia o Lote e TMSAtuLote( cFilOri, cLote)
										TMSAtuLote( cFilOri, cLote, .F., {{"DTP_STATUS", "7"}} )
									Else
										TMSAtuLote( cFilOri, cLote)
									EndIf
								EndIf
							EndIf
						Else
							lRet := .T.
							cXmlRet :=  STR0006 //"ERRO EAI - Dados Obrigatorios estão faltando." 
							Help("", 1, "TMSI055001", , STR0006 , 1, 0) //"ERRO EAI - Dados Obrigatorios estão faltando." 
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
		
		If lErro
			// "Falha ao gerar o objeto XML"
			lRet := .T.
			cXmlRet :=  STR0005 //ERRO EAI - Falha ao manipular o XML
			Help("", 1, "TMSI055001", , STR0005, 1, 0) //ERRO EAI - Falha ao manipular o XML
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
			
				cXmlRet :=  STR0002  //ERRO EAI - Status vazio ou com erro
				
				Help("", 1, "TMSI055002", , STR0002 + " - " + STR0003, 1, 0) //ERRO EAI - Status vazio ou com erro - A etiqueta nao sera atualizada no sistema
				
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
			cXmlRet :=  STR0004 + " - " + cWarning + ' | ' + cError  //AVISO|ERRO - cWarning | cError
			Help("", 1, "TMSI055003", , STR0004 + " - " + cWarning + ' | ' + cError + " - " + STR0003, 1, 0) //AVISO|ERRO - cWarning | cError - A etiqueta nao sera atualizada no sistema
			
		EndIf
	ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
			cXMLRet := '1.000'
	EndIf

ElseIf nTypeTrans == TRANS_SEND
	
	oModel := FwModelActive()
	oMdlFldDDR := oModel:GetModel("MdFieldDDR")	
	oMdlGrdDDR := oModel:GetModel("MdGridDDR")		
	nOperat	:= oModel:GetOperation()
	
	cNumNFC		:= oMdlFldDDR:GetValue("DDR_NUMNFC")
	cSerieNFC 	:= oMdlFldDDR:GetValue("DDR_SERNFC")
	cProduto 	:= oMdlGrdDDR:GetValue("DDR_CODPRO")
	cFilOri 	:= oMdlFldDDR:GetValue("DDR_FILNFC")
	cCliRem		:= oMdlFldDDR:GetValue("DDR_CLIREM")
	cLojRem		:= oMdlFldDDR:GetValue("DDR_LOJREM")
	cLote 		:= oMdlFldDDR:GetValue("DDR_LOTNFC")
	cCgc 		:= Posicione("SA1",1,FwxFilial("SA1")+ cCliRem + cLojRem ,"A1_CGC" )	
	cNomeCli	:= Posicione("SA1",1,FwxFilial("SA1")+ cCliRem + cLojRem ,"A1_NOME" )
		
		
	If nOperat == MODEL_OPERATION_DELETE
		cEvent := "delete"
	EndIf	
		
	cXMLRet := "<BusinessEvent>"
	cXMLRet +=     "<Entity>DocumentsxVolume</Entity>"
	cXMLRet +=     "<Event>" + cEvent + "</Event>"
	cXMLRet += "</BusinessEvent>"
	
	cXMLRet += "<BusinessContent>"
	cXMLRet += 	"<BranchOfOrigin>" + cFilOri + "</BranchOfOrigin>"
	cXMLRet += 	"<NumberOfNFC>" + cNumNFC + "</NumberOfNFC>"
	cXMLRet += 	"<SerieOfNFC>" + cSerieNFC + "</SerieOfNFC>"
	cXMLRet += 	"<CustomerName>" + cNomeCli + "</CustomerName>"
	cXMLRet += 	"<CGC>" + cCgc + "</CGC>"
	cXMLRet += 	"<Product>" + cProduto + "</Product>"
	
	// Monta a estrutura de etiquetas caso a operacao nao seja exclusao
	If nOperat != MODEL_OPERATION_DELETE
		cXMLRet += 	"<ListOfLabel>"
		
		For nCount := 1 To oMdlGrdDDR:Length()
			oMdlGrdDDR:GoLine(nCount)
			
			If  !(oMdlGrdDDR:IsDeleted())
				cXMLRet += 	"<Label>"+ oMdlGrdDDR:GetValue("DDR_CODETI")  +"</Label>"
			EndIf
			
			If oMdlGrdDDR:GetValue("DDR_STATUS") == "1"
				lAtuLot	:= .T.
			EndIf
			
		Next nCount
		
		// Atualiza o Lote para Bloqueado
		If lAtuLot .AND. lMVTMSCOBR
			//-- Verifica Se Ainda Existem Etiquetas Bloqueadas
			If TmsStaDDR(cFilOri,cLote,'4')
				TMSAtuLote( cFilOri, cLote, .F., {{"DTP_STATUS", "7"}} )
			Else
				TMSAtuLote( cFilOri, cLote, .F., {{"DTP_STATUS", "6"}} )
			EndIf	
		EndIf
		
		cXMLRet += 	"</ListOfLabel>"
	EndIf
	
	cXMLRet += "</BusinessContent>"
	
EndIf

//-- Finaliza Controle De Sequence
End Sequence

//-- Encerra Controle Transacional TTS
End Transaction

RestArea(aArea)

Return {lRet, cXMLRet}
