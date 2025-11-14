#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWADAPTEREAI.CH'
#INCLUDE 'FINI100.CH'

/*/{Protheus.doc} FINI100
Funcao de integracao com o adapter EAI para envio e recebimento do
cadastro de movimentos bancários utilizando o conceito de mensagem unica.

@param cXml Xml passado para a rotina
@param nType Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param cTypeMsg Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return lRet indica se a mensagem foi processada com sucesso
@return	cXmlRet Xml de retorno da funcao

@author	marylly.araujo
@since 28/08/2013
@version MP11.90
@obs Para definir uma chave que fosse única dos movimentos bancários, foram agregadas mais informações na 
/*/
Function FINI100( cXml, nType, cTypeMessage ) 
	Local cXmlRet := ''
	Local cErroXml := ''
	Local cWarnXml := ''
	Local aErroAuto := {}
	Local cLogErro := ''
	Local nCount := 0
	Local lRet := .T.
	Local cSA6ValInt := ''
	Local cSE5ValInt := ''
	Local aSEDValInt := {}
	Local aSE5ValInt := {}
	Local cValExt := ''
	Local cEvent := 'upsert'
	Local cMarca := ''
	Local aCab := {}
	Local nOpcExec := 0
	Local cSE5IdMov := '66'
	Local cCarteira := ''
	Local cNaturez := ''
	Local aXX4Area := {}
	Local cOperation := CVALTOCHAR(GetMsgOpc())
	Local cTpMoeda := ''
	Local lHotel := SuperGetMV( "MV_INTHTL", , .F. )
	Local cNatHotel := SuperGetMV( "MV_HTLNAMB", , "" )
	Local aAux := {}
	Local cValExtTit := ""
	Local cPrefix := ""
	Local cNum := ""
	Local cParcela := ""
	Local cTipo := ""
	Local cChaveTit := ""
	Local aAreaSE1 := {}
	Local cBanco := ""
	Local cAgencia := ""
	Local cConta := ""
	
	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .T.
	Private lAutoErrNoFile := .T.
	Private oXmlFIN100 := Nil
	
	DbSelectArea("SE5")
	SE5->( DbSetOrder(19) ) //Filial + Id do Movimento Financeiro
	
	DbSelectArea("XX4")
	
	Do Case 
		//Verificação do tipo de transação recebimento ou envio
		//Trata o envio
		Case  nType == TRANS_SEND
						
			//InternalId do Cadastro de Bancos
			cSA6ValInt := M70MontInt( cFilAnt, SE5->E5_BANCO, SE5->E5_AGENCIA, SE5->E5_CONTA )
			
			//InternalId do Movimento Financeiro
			cSE5ValInt := F100MntInt( cFilAnt, SE5->E5_IDMOVI )
					
			cXMLRet := '<BusinessEvent>'
			cXMLRet +=     '<Entity>BankTransaction</Entity>'
			cXMLRet +=     '<Event>' + cEvent + '</Event>'
			cXMLRet +=     '<Identification>'
			cXMLRet +=         '<key name="InternalId">' + cSE5ValInt + '</key>'
			cXMLRet +=     '</Identification>'
			cXMLRet += '</BusinessEvent>'  
			
			cXMLRet += '<BusinessContent>'
			cXMLRet +=	  '<InternalId>' + cSE5ValInt + '</InternalId>'
			cXMLRet +=	  '<OperationType>' + cOperation + '</OperationType>'
			cXMLRet +=	  '<CompanyId>' + cEmpAnt + '</CompanyId>'
			cXMLRet +=	  '<BranchId>' + cFilAnt + '</BranchId>'

			//Tratamento dos dados bancários, utilizando ou não a msg MATI070 - Bancos
			aXX4Area := XX4->( GetArea() ) //Guardando a área da mensagem posicionada nos movimentos bancários
			If FWHasEAI( "MATA070", .T.,, .T. )	
				cXMLRet += '<BankInternalId>' + cSA6ValInt + '</BankInternalId>'
			Else
				cXMLRet += '<BankCode>' + SE5->E5_BANCO + '</BankCode>'
				cXMLRet += '<Agency>' + SE5->E5_AGENCIA + '</Agency>'
				cXMLRet += '<NumberAccount>' + SE5->E5_CONTA + '</NumberAccount>'
			EndIf
			RestArea( aXX4Area ) //Restaurando a área da mensagem do cadastro de naturezas para os movimentos bancários
			
			cXMLRet +=	  '<MovementDate>' + Transform( dToS( SE5->E5_DATA ), "@R 9999-99-99" ) + '</MovementDate>'
			cXMLRet +=	  '<EntryValue>' + CVALTOCHAR( SE5->E5_VALOR ) + '</EntryValue>'
			If SE5->E5_RECPAG == 'R'
				cXMLRet += '<MovementType>2</MovementType>'
			ElseIf SE5->E5_RECPAG == 'P'
				cXMLRet += '<MovementType>1</MovementType>'
			EndIf
			cXMLRet +=	   '<ComplementaryHistory>' + SE5->E5_HISTOR + '</ComplementaryHistory>'
			
			//Quando a movimentação é por cheque, a identificação do documento é o número do cheque
			If SE5->E5_MOEDA == 'CH'
				cXMLRet += '<DocumentNumber>' + SE5->E5_NUMCHEQ + '</DocumentNumber>'
			Else
				cXMLRet += '<DocumentNumber>' + SE5->E5_DOCUMEN + '</DocumentNumber>'
			EndIf
			
			//Tratamento da natureza financeira, utilizando ou não a msg FINI010 - Naturezas Financeiras
			aXX4Area := XX4->( GetArea() ) // Guardando a área da mensagem posicionada nos movimentos bancários
			If FWHasEAI("FINA010",.T.,,.T.)
				cNaturez := F10MontInt( XFILIAL('SED'), SE5->E5_NATUREZ )
				cXMLRet += '<FinancialCode>' + cNaturez + '</FinancialCode>'
			Else
				cXMLRet += '<FinancialCode>' + SE5->E5_NATUREZ + '</FinancialCode>'
			EndIf
			RestArea( aXX4Area ) //Restaurando a área da mensagem do cadastro de naturezas para os movimentos bancários
			
			If SE5->E5_MOEDA == 'CC'
				cXMLRet += '<CurrencyType>1</CurrencyType>'
			ElseIf SE5->E5_MOEDA == 'CD'
				cXMLRet += '<CurrencyType>2</CurrencyType>'
			ElseIf SE5->E5_MOEDA == 'CH'
				cXMLRet += '<CurrencyType>3</CurrencyType>'
			ElseIf SE5->E5_MOEDA == 'R$'
				cXMLRet += '<CurrencyType>4</CurrencyType>'
			EndIf
			
			cXMLRet +=	  '<TypingDate>' + Transform( dToS( SE5->E5_DTDIGIT ), "@R 9999-99-99" ) + '</TypingDate>'
			cXMLRet +=	  '<AvailabilityDate>' + Transform( dToS( SE5->E5_DTDISPO ), "@R 9999-99-99" ) + '</AvailabilityDate>'
			cXMLRet +=	  '<OriginalBranchId>' + SE5->E5_FILORIG + '</OriginalBranchId>'
			cXMLRet += '</BusinessContent>'
			
		Case  nType == TRANS_RECEIVE
		
			If cTypeMessage == EAI_MESSAGE_BUSINESS
				
				oXmlFIN100 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
				
				If oXmlFIN100 <> Nil .AND. Empty(cErroXml) .AND. Empty(cWarnXml)
					If ( XmlChildEx( oXmlFIN100:_TOTVSMessage, '_BUSINESSMESSAGE' ) <> nil )
						//Recebe Nome do Produto (ex: RM ou PROTHEUS) e guarda na variavel cMarca
						If XmlChildEx( oXmlFIN100:_TOTVSMessage:_MessageInformation:_Product, '_NAME' ) <> Nil 					
							cMarca := oXmlFIN100:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
						EndIf
						
						//Recebe o codigo da Conta no Cadastro externo e guarda na variavel cValExt
					   	If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage, '_BUSINESSEVENT' ) <> Nil
					   		
					   		If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessEvent, '_IDENTIFICATION' ) <> Nil
					   			cSE5ValExt := oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_key:Text
					   			
								//Apenas verifica se existe o Registro no XXF para saber se é Inclusão, Alteração ou Exclusão	
					   			aSE5ValInt := F100GetInt( cSE5ValExt, cMarca )  
					   			If aSE5ValInt[1] // Registro encontrado na integração
					   				cSE5ValInt := aSE5ValInt[3]
					   			EndIf
					   		EndIf
					   		
					   		If Upper( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text ) == "UPSERT"
					   			If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_OPERATIONTYPE' ) <> Nil
					   				nOpcExec := Val( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperationType:Text )
								EndIf
							EndIf
							 							
							//Verificação da existência do conteúdo da mensagem de negócio
							If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage, '_BUSINESSCONTENT' ) <> Nil
								
								//Filial do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_BRANCHID' ) <> Nil
									Aadd( aCab, { "E5_FILIAL", xFilial("SE5"), Nil } )
								EndIf
						
								//Data do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_MOVEMENTDATE') <> Nil
									Aadd( aCab, { "E5_DATA" ,StoD( StrTran(oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_MovementDate:Text, '-', '' ) ), Nil } )
								EndIf
														
								//Tipo de Moeda do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_CURRENCYTYPE' ) <> Nil
									cTpMoeda := oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CurrencyType:Text
									If cTpMoeda == '1'
										Aadd( aCab, { "E5_MOEDA" ,'CC', Nil } )
									ElseIf cTpMoeda == '2'
										Aadd( aCab, { "E5_MOEDA" ,'CD', Nil } )
									ElseIf cTpMoeda == '3'
										Aadd( aCab, { "E5_MOEDA" ,'CH', Nil } )
									ElseIf cTpMoeda == '4'								
										Aadd( aCab, { "E5_MOEDA" ,'R$', Nil } )
									EndIf
								EndIf
								
								//Valor do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_ENTRYVALUE' ) <> Nil
									Aadd( aCab, { "E5_VALOR", Val(oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_EntryValue:Text), Nil } )
								EndIf
								
								//Tipo do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_MOVEMENTTYPE' ) <> Nil
									If Val( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_MovementType:Text ) == 1 //Carteira a Pagar
										cCarteira := 'P'
									ElseIf Val( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_MovementType:Text ) == 2 //Carteira a Receber
										cCarteira := 'R'
									EndIf
									
									If nOpcExec == 5 .OR. nOpcExec == 6
										If cCarteira == 'R'
											cCarteira := 'P'
											nOpcExec := 3
										ElseIf cCarteira == 'P'
											cCarteira := 'R'
											nOpcExec := 4
										EndIf
									EndIf						
									
									Aadd( aCab, { "E5_RECPAG", cCarteira, Nil } )
								EndIf
								
								//Natureza Financeira do Documento do Movimento Financeiro
								If lHotel
									Aadd( aCab, { "E5_NATUREZ", cNatHotel, Nil } )
								Else
									If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_FINANCIALCODE' ) <> Nil
										cNaturez := oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialCode:Text
										
										//Verifica se o ambiente trabalha com a mensagem única do cadastro de naturezas financeiras para tratar o InternalId
										aXX4Area := XX4->( GetArea() ) // Guardando a área da mensagem posicionada nos movimentos bancários		
										If FWHasEAI( "FINA010",, .T., .T. )
											aSEDValInt := F10GetInt( cNaturez, cMarca )		        	
						        							
											If Len(aSEDValInt) > 0
												If aSEDValInt[1]
													Aadd( aCab, { "E5_NATUREZ", aSEDValInt[2][3], Nil } )
												Else
													lRet := .F.
													cLogErro += '<Message type="ERROR" code="c2">' + STR0003 + '</Message>' //"Natureza financeira não existente."
												EndIf
											Else
												lRet := .F.
												cLogErro += '<Message type="ERROR" code="c2">' + STR0003 + '</Message>' //"Natureza financeira não existente."
											EndIf
										Else
											cNaturez := oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialCode:Text
											If EMPTY(cNaturez)
												lRet := .F.
												cLogErro += '<Message type="ERROR" code="c2">' + STR0004 + '</Message>' //Natureza financeira não definida.
											Else
												Aadd( aCab, { "E5_NATUREZ", cNaturez, Nil } )
											EndIf						
										EndIf
										RestArea( aXX4Area ) //Restaurando a área da mensagem do cadastro de naturezas para os movimentos bancários
									Else
										If cCarteira == 'R'
											cNaturez := GETMV( "MV_SLMNATR", .T., "" )
											If !Empty( cNaturez )
												Aadd( aCab, { "E5_NATUREZ", cNaturez, Nil } )
											Else
												lRet := .F.
												cLogErro += '<Message type="ERROR" code="c2">' + STR0004 + '</Message>' //Natureza financeira não definida.
											EndIf
										ElseIf cCarteira == 'P'
											cNaturez := GETMV( "MV_SLMNATP", .T., "" )
											If !EMPTY(cNaturez)
												Aadd( aCab, { "E5_NATUREZ", cNaturez, Nil } )
											Else
												lRet := .F.
												cLogErro += '<Message type="ERROR" code="c2">' + STR0004 + '</Message>' //Natureza financeira não definida.
											EndIf
										EndIf
									EndIf			
								EndIf
	
								//Encontra o banco, agência e conta no protheus através do internalid de banco recebido
					        	If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_BANKINTERNALID' ) <> Nil .AND. ; 
					        	! Empty( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BankInternalId:Text )					        	
			
									aSA6ValInt := M70GetInt( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BankInternalId:Text, cMarca )
					        							
									If Len(aSA6ValInt) > 0
										If aSA6ValInt[1]
											cBanco := aSA6ValInt[2][3]
											cAgencia := aSA6ValInt[2][4]
											cConta := aSA6ValInt[2][5]											
										Else
											lRet := .F.
										EndIf
									Else
										lRet := .F.
									EndIf
								
								Else 
																	
									//Se for integração com hotelaria, então verifica o banco através do RA informado na mensagem 
									If lHotel .AND. Upper( AllTrim( cMarca ) ) == "BEMATECH"  
										
										//Encontra o banco, agência e conta no protheus através do internalid de banco recebido
										If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_ACCOUNTRECEIVABLEDOCUMENTINTERNALID' ) <> Nil
											cValExtTit := oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AccountReceivableDocumentInternalId:Text
											
											If !Empty( cValExtTit )
												aAux := IntTRcInt( cValExtTit, cMarca )
												If aAux[1]

													cPrefix	:= Padr( aAux[2][3], TamSX3("E1_PREFIXO")[1] )
													cNum := Padr( aAux[2][4], TamSX3("E1_NUM")[1] )
													cParcela := Padr( aAux[2][5], TamSX3("E1_PARCELA")[1] )
													cTipo := Padr( aAux[2][6], TamSX3("E1_TIPO")[1] )
													
													cChaveTit := FWxFilial("SE1") + cPrefix + cNum + cParcela + cTipo
												Else
													lRet := .F.
													cLogErro += '<Message type="ERROR" code="c2">' + STR0008 + AllTrim(cValExtTit) + '</Message>' //"O título a receber informado não foi encontrado no de/para do Protheus: "
												Endif
											Else
												lRet := .F.
												cLogErro += '<Message type="ERROR" code="c2">' + STR0009 + "'AccountReceivableDocumentInternalId'." + '</Message>' //"Valor não informado na tag "
											Endif
										Else
											lRet := .F.
											cLogErro += '<Message type="ERROR" code="c2">' + STR0010 + "'AccountReceivableDocumentInternalId'." + '</Message>' //"Tag não encontrada no XML: "
										Endif
										
										//Procura o título informado e pega o banco do mesmo
										If lRet .AND. !Empty( cChaveTit )
											aAreaSE1 := SE1->( GetArea() )
											SE1->( dbSetOrder( 1 ) )
											
											If SE1->( msSeek( cChaveTit ) )												
												cBanco := SE1->E1_PORTADO
												cAgencia := SE1->E1_AGEDEP
												cConta := SE1->E1_CONTA																						
											Endif
											
											RestArea( aAreaSE1 )
											aSize ( aAreaSE1, 0 )
											aAreaSE1 := Nil
										Endif
																		
									Else //Se não tem internalId e não for hotelaria, então pega as informações nas tags individuais
										
										If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_BANKCODE' ) <> Nil
											cBanco := oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BankCode:Text
										EndIf
										
										If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_AGENCY' ) <> Nil
											cAgencia := oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Agency:Text
										EndIf
										
										If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_NUMBERACCOUNT') <> Nil
											cConta := oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NumberAccount:Text
										EndIf
									
									Endif
									
								EndIf
								
								If !Empty(cBanco) .AND. !Empty(cAgencia) .AND. !Empty(cConta)
									Aadd( aCab, { "E5_BANCO", cBanco, Nil } )
									Aadd( aCab, { "E5_AGENCIA", cAgencia, Nil } )
									Aadd( aCab, { "E5_CONTA", cConta, Nil } )
								Else
									lRet := .F.
									cLogErro += '<Message type="ERROR" code="c2">' + STR0011 + '</Message>' //"Banco, agência e conta não informados corretamente para realização do movimento."
								Endif
																									        																					
								//Identificação do Documento do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_DOCUMENTNUMBER' ) <> Nil
									If cTpMoeda == '3' // Quando o movimento é por cheque, a identificação do documento é o número do cheque
										Aadd( aCab, { "E5_NUMCHEQ", oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text, Nil } )
										Aadd( aCab, { "E5_MODSPB", "3", Nil } )
									Else
										Aadd( aCab, { "E5_DOCUMEN" ,oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text, Nil } )
									EndIf
								EndIf
								
								//Histórico do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_COMPLEMENTARYHISTORY' ) <> Nil
									If nOpcExec == 5
										Aadd( aCab, { "E5_HISTOR", STR0001, Nil } ) //"CANCELAMENTO"
									ElseIf nOpcExec == 6
										Aadd( aCab, { "E5_HISTOR", STR0002, Nil } ) //"ESTORNO"
									Else
										Aadd( aCab, { "E5_HISTOR", oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ComplementaryHistory:Text, Nil } )
									EndIf
								EndIf					
																
								//Data de Digitação do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_TYPINGDATE') <> Nil
									Aadd( aCab, { "E5_DTDIGIT" ,stod(StrTran(oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_TypingDate:Text, '-', '' ) ), Nil } )
								EndIf
								
								//Data de Disponibilidade do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_AVAILABILITYDATE' ) <> Nil
									Aadd( aCab, { "E5_DTDISPO" ,stod(StrTran(oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AvailabilityDate:Text, '-', '') ), Nil } )
								EndIf
								
								//Filial de Origem do Movimento Financeiro
								If XmlChildEx( oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_ORIGINALBRANCHID' ) <> Nil
									Aadd( aCab, { "E5_FILORIG", oXmlFIN100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OriginalBranchId:Text, Nil } )
								EndIf
							EndIf	
													
							//Inclusão de movimento a pagar ou a receber
							If lRet
								MSExecAuto( {|x,y,z,w| FINA100(x,y,z,w), cSE5IdMov := SE5->E5_IDMOVI },, aCab, nOpcExec )				
														
								If aSE5ValInt[1] .AND. !EMPTY(cSE5IdMov)
									SE5->( DbSetOrder(19) ) //Filial + Id do Movimento Financeiro
									If !SE5->( DbSeek( XFILIAL('SE5') + aSE5ValInt[2][2] + aSE5ValInt[2][3] ) )
										cSE5ValInt := F100MntInt( , cSE5IdMov )
									EndIf							
								EndIf
														
								If lMsErroAuto
									aErroAuto := GetAutoGRLog()
									For nCount := 1 To Len(aErroAuto)
										cLogErro += '<Message type="ERROR" code="c2">' + StrTran(StrTran(StrTran( aErroAuto[nCount], "<", " "), "-", " "), "/", " ") + " " + '</Message>'
									Next nCount
									//Monta XML de Erro de execução da rotina automatica.
									lRet := .F.
									cXMLRet := cLogErro
								Else
									cSE5ValInt := F100MntInt( , cSE5IdMov )
									
									If !Empty(cSE5ValExt)	.And.!Empty(cSE5ValInt)
											CFGA070Mnt( cMarca, "SE5", "E5_IDMOVI", cSE5ValExt, cSE5ValInt )					
											//Monta xml com status do processamento da rotina automatica OK.
											cXMLRet := "<ListOfInternalId>"
								            cXMLRet +=     "<InternalId>"
								            cXMLRet +=         "<Name>BankTransaction</Name>"
								            cXMLRet +=         "<Origin>" 		+ cSE5ValExt + "</Origin>" //Valor recebido na tag
								            cXMLRet +=         "<Destination>" 	+ cSE5ValInt + "</Destination>" //Valor XXF gerado
								            cXMLRet +=     "</InternalId>"
								            cXMLRet += "</ListOfInternalId>"					 
									EndIf
								EndIf
							Else
								cXMLRet := cLogErro	
							EndIf
						EndIf
					EndIf			
				EndIf
			ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
	
				oXmlFIN100 := XmlParser( cXml, "_", @cErroXml, @cWarnXml )
				//Se não houve erros na resposta
				If Upper( oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text ) == "OK"
					//Verifica se a marca foi informada
					If Type( "oXmlFIN100:_TOTVSMessage:_MessageInformation:_Product:_name:Text" ) != "U" .And. ;
		            	 !Empty(oXmlFIN100:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
		            	 
		               cProduct := oXmlFIN100:_TOTVSMessage:_MessageInformation:_Product:_name:Text
		            Else
		               lRet := .F.
		               cXmlRet := STR0005 + "|" //"Erro no retorno. O Product é obrigatório!"
		               Return { lRet, cXmlRet }
		            EndIf
		
		            //Se não for array e existir, transforma a estrutura em array
		            cEvent := Type( "oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId" )
		            If cEvent <> "U" .And. cEvent <> "A"
		               //Transforma em array
		               XmlNode2Arr( oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId, "_InternalId" )
			
			            //Verifica se o código interno foi informado
			            If Type( "oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text" ) != "U" .And. ;
			            	 !Empty( oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text )
			            	 
			               cValInt := oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text
			            Else
			               lRet := .F.
			               cXmlRet := STR0006 //"Erro no retorno. O OriginalInternalId é obrigatório!"
			               Return { lRet, cXmlRet }
			            EndIf
			
			            //Verifica se o código externo foi informado
			            If Type( "oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text" ) != "U" .And. ;
			                 !Empty( oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text )
			            	 
			               cValExt := oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text
			            Else
			               lRet := .F.
			               cXmlRet := STR0007 //"Erro no retorno. O DestinationInternalId é obrigatório"
			               Return { lRet, cXmlRet }
			            EndIf
						
						If !Empty( cProduct ) .And. !Empty( cValInt ) .And. !Empty( cValExt )
						
							CFGA070Mnt( cProduct, "SE5", "E5_IDMOVI", cValExt, cValInt ) 
						
						EndIf
					EndIf
		         Else
		            //Se não for array
		            If Type("oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message") != "A"
		               //Transforma em array
		               XmlNode2Arr( oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message" )
		            EndIf
		
		            //Percorre o array para obter os erros gerados
		            For nCount := 1 To Len(oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
		               cError := oXmlFIN100:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nCount]:Text + "|"
		            Next nCount
		
		            lRet := .F.
		            cXmlRet := cError
		         EndIf	
			ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS //Informação das versões compatíveis com a mensagem única.
		   		cXMLRet := '2.000|2.001'
			EndIf
	EndCase

Return { lRet, cXmlRet, "BANKTRANSACTION" }

/*/{Protheus.doc} F100MntInt
Recebe um registro no Protheus e gera o InternalId deste registro

@param		cFil	Filial do Registro
@param		cCod	Codigo de Identificação do Movimento Financeiro

@author	marylly.araujo
@version	MP11.90
@since		28/08/13
@return	cRetorno - Retorna o InternalId do registro
@sample	exemplo de retorno - {'Empresa'|'xFilial'|'codigo'}}
								//		01		02				03				
/*/			
Function F100MntInt( cIntFil, cCodigo )
	Local cRetCode := ''
	Default cIntFil	:= xFilial('SE5')
	
	cIntFil	:= xFilial( "SE5", cIntFil )
	
	cRetCode := cEmpAnt + '|' + RTrim(cIntFil) + '|' + RTrim(cCodigo)
Return cRetCode

/*/{Protheus.doc} F100GetInt
Recebe um codigo, busca seu InternalId e faz a quebra da chave

@param		cCode	InternalID recebido na mensagem.
@param		cMarca	Produto que enviou a mensagem

@author	marylly.araujo
@version MP11.90
@since 28/08/13
@return	aRetorno Array contendo os campos da chave primaria da natureza e o seu internalid.
@sample	exemplo de retorno - {.T., {'Empresa', 'xFilial', 'Codigo' },InternalId}
										//   01          02         03
/*/         
Function F100GetInt( cCodigo, cMarca )
	Local cValInt := ''
	Local aRetorno := {}
	Local aAux := {}
	Local nX := 0
	Local aCampos := {cEmpAnt,'E5_FILIAL','E5_IDMOVI'}
	
	cValInt := CFGA070Int( cMarca, 'SE5', 'E5_IDMOVI', cCodigo )
	If !Empty( cValInt )
		aAux := Separa( cValInt, '|' )
		
		aAdd( aRetorno, .T. )
		aAdd( aRetorno, aAux )
		aAdd( aRetorno, cValInt )
		
		aRetorno[2][1] := Padr( aRetorno[2][1], Len(cEmpAnt) )
		
		For nX := 2 to Len( aRetorno[2] ) //corrigindo o tamanho dos campos
			aRetorno[2][nX] := Padr( aRetorno[2][nX], TamSX3(aCampos[nx])[1] )
		Next nX
	Else
		aAdd( aRetorno, .F. )
	EndIf
	
Return aRetorno

/*/{Protheus.doc} SetIdMov
Função para definição do modo de edição da mensagem única de  movimentos financeiros

@param cOpc Modo de edição do processo

@author marylly.araujo
@since 28/08/2013
@version MP11.90
/*/
FUNCTION SetIdMov( nIdMov )

	cSE5IdMov := nIdMov

Return Nil
