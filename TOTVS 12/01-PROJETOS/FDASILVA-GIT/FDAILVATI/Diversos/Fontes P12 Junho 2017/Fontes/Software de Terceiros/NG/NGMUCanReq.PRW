#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "NGMUCH.CH"

#DEFINE _nVERSAO 03 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} NGMUCanReq
Integracao com mensagem unica (cancelamento de requisicao - SC/SA/SD3)

@author Felipe Nathan Welter
@since 16/07/12
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Function NGMUCanReq(nRecNo,cTbl)

	Private cTable := cTbl
	Private lOKCan := .F.

	dbSelectArea(cTbl)
	dbGoTo(nRecNo)

	MsgRun('Aguarde integração com backoffice...','CancelRequest',;
			{|| FWIntegDef("NGMUCANREQ", EAI_MESSAGE_BUSINESS, TRANS_SEND, Nil, "NGMUCANREQ") })

Return lOkCan

//---------------------------------------------------------------------
/*/{Protheus.doc} IntegDef
Integracao com mensagem unica (cancelamento de requisicao)

@author Felipe Nathan Welter
@since 16/07/12
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )

	Local lRet := .F.
	Local cXMLRet  	:= ''
	Local cError		:= ''
	Local cWarning 	:= ''
	Local nX

	Local cInternalId := '', cRequestInternalId := ''

	If nTypeTrans == TRANS_RECEIVE

		If cTypeMessage == EAI_MESSAGE_BUSINESS

			//nao foi necessario implementar esse trecho para integracao

/*			oXmlMU := XmlParser(cXML, "_", @cError, @cWarning)

			If oXmlMU <> Nil .And. Empty(cError) .And. Empty(cWarning)

					//cTable == "SD3"
					//---------------------------------------------------------------------
					//recebe mensagem, exclui insumo e estorna movimentacao no estoque
					//---------------------------------------------------------------------
					If Upper(oXmlMU:_TOTVSMessage:_BusinessMessage:_BusinessRequest:_Operation:Text) == "CANCELREQUEST"

						If oXmlMU:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Type:Text == "002" //baixa de estoque

							//encontra codigo de/para
							cRefer  := oXmlMU:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
							cAlias  := "SD3"
							cField  := "D3_DOC"
							cValExt := oXmlMU:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RequestInternalId:Text
							cNumSeq := CFGA070Int( cRefer, cAlias, cField, cValExt )
							cNumSeq := StrTokArr(cNumSeq,'|')
							cNumSeq := cNumSeq[2]

							dbSelectArea("STL")
							dbSetOrder(07)
							If dbSeek(xFilial("STL")+cNumSeq)

								//Consistencia de fechamento do estoque
								If NGCHKMESFE(STL->TL_DTINICI,STL->TL_TIPOREG,.F.)
									//Deleta o insumo e integra‡Æo com a microsiga
									If !NGDELINTEG(STL->TL_ORDEM,STL->TL_PLANO,STL->TL_TAREFA,STL->TL_TIPOREG,STL->TL_CODIGO,STL->TL_SEQRELA)
										conout(" [problema na exclusao do insumo]")
									Else

										//exclui relacionamento na tabela de/para
										cRefer  := oXmlMU:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
										cAlias  := "SD3"
										cField  := "D3_NUM"
										cValExt := oXmlMU:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RequestInternalId:Text
										cValInt := CFGA070Int( cRefer, cAlias, cField, cValExt )
										lDelete := .T.
										nOrdem  := 3  //excluir
										CFGA070Mnt( cRefer, cAlias, cField, cValExt, cValInt, lDelete, nOrdem )

										lRet := .T.
									EndIf
								EndIf

							EndIf

							cXMLRet += '<ListOfInternalId>' //<!-- Lista de retorno por internalID -->
							cXMLRet += '   <InternalId>'//<!--Tipo de retorno de InternalID -->
							cXMLRet += '      <Name>'+'StockTurnOver'+'</Name>'// <!-- Nome da Entidade detentora dos internalIDs -->
							cXMLRet += '      <Origin>'+cValInt+'</Origin>'//<!-- Valor do internalID no sistema de origem -->
							cXMLRet += '      <Destination>'+cValExt+'</Destination>'//<!-- Valor do internalID no sistema de destino -->
							cXMLRet += '   </InternalId>'
							cXMLRet += '</ListOfInternalId>'

						EndIf
					EndIf

					//cTable == "SC1"

					//cTable == "SCP"

			EndIf*/

			lRet := .T.
			cXMLRet := '<TAGX>TESTE DE RECEPCAO BUSINESS MESSAGE</TAGX>'

		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE

			oXmlMU := XmlParser(cXML, "_", @cError, @cWarning)
			If oXmlMU <> Nil .And. Empty(cError) .And. Empty(cWarning)
				If Upper(oXmlMU:_TOTVSMESSAGE:_RESPONSEMESSAGE:_PROCESSINGINFORMATION:_STATUS:Text) == "ERROR"
					cObs := STR0009+CRLF  //'inconsistência no backoffice.'
					cObs += STR0005  //'Motivo: '
					xObj := oXmlMU:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message
					cObs += NGMUError( xObj )

					MsgAlert(cObs+CRLF+STR0007,STR0008)  //"Para mais detalhes consulte o log do EAI."##"Integração BackOffice"
					lRet := .T.
					lOKCan := .F.
					cXMLRet := cObs

					NGIntMULog("NGMUCANREQ",cValToChar(nTypeTrans)+"|"+cTypeMessage,cXML)

				ElseIf Upper(oXmlMU:_TOTVSMESSAGE:_RESPONSEMESSAGE:_PROCESSINGINFORMATION:_STATUS:Text) == "OK"

					//nao ha de-para nessa mensagem

					lOKCan := .T.
					lRet := .T.
					cXMLRet := ''

				EndIf
			EndIf

//			cXMLRet := '<TAGX>TESTE DE RECEPCAO RESPONSE MESSAGE</TAGX>'
//			lRet := .T.

		ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
			cXMLRet := '1.000'
			lRet := .T.
		Endif

	ElseIf nTypeTrans == TRANS_SEND


		If cTable == "SD3"

//			cXMLRet := '<BusinessMessage>'

				//---------------------------------------------------------------------
				//envia mensagem de baixa de estoque
				//---------------------------------------------------------------------

				//ou a chave unica da tabela SD3 ou talvez deva se usar o DOC (agrupador)
				//cInternalId := SD3->D3_FILIAL+'|'+SD3->D3_OP+'|'+SD3->D3_COD+'|'+SD3->D3_LOCAL
				//cInternalId := SD3->D3_FILIAL+'|'+SD3->D3_NUMSEQ+'|'+SD3->D3_CHAVE+'|'+SD3->D3_COD
				cInternalId := cEmpAnt+'|'+SD3->D3_FILIAL+'|'+SD3->D3_DOC +'|'+'STO'
				cRequestInternalId := cEmpAnt+'|'+SD3->D3_FILIAL+'|'+SD3->D3_NUMSEQ+'|'+SD3->D3_CHAVE+'|'+SD3->D3_COD
				cXMLRet += FWEAIBusRequest("CANCELREQUEST")

						//nesse caso o NUMSEQ e DOC sao iguais a da mensagem de requisicao (baixa)
				cXMLRet += '<BusinessContent>'
					cXMLRet += '	<Code>'                  + SD3->D3_DOC + '</Code>' //Codigo do cancelamento
					cXMLRet += '	<InternalId>'            + cInternalId + '</InternalId>' //Codigo de integracao do cancelamento
					cXMLRet += '	<RequestInternalId>'     + cRequestInternalId + '</RequestInternalId>'  //Codigo de integracao do registro a cancelar
					cXMLRet += '	<Type>'                  + '002' + '</Type>'  //Tipo da entidade a cancelar
					cXMLRet += '	<CancelDateTime>'        + FWTimeStamp ( 3,dDataBase,SubStr(Time(),1,8) ) + '</CancelDateTime>' //Data de cancelamento
					cXMLRet += '	<CancelReason>'          + '' + '</CancelReason>' //Motivo do cancelamento
					cXMLRet += '	<CancelRelatedRequests>' + 'true' + '</CancelRelatedRequests>' //Indica se cancela solicitacoes relacionadas
				cXMLRet += '</BusinessContent>'

//			cXMLRet += '</BusinessMessage>'

			lRet := .T.

		ElseIf cTable == "SC1"

//			cXMLRet := '<BusinessMessage>'
				cInternalId := cEmpAnt+'|'+SC1->C1_FILIAL + '|' + SC1->C1_NUM +'|'+'SC'
				
				If SuperGetMV("MV_NGMNTCP", .F., "N") == "S" 
					cRequestInternalId := cInternalId
				Else
					cRequestInternalId := cEmpAnt+'|'+SC1->C1_FILIAL + '|' + SC1->C1_NUM +'|' + SC1->C1_ITEM + '|' + SC1->C1_LOCAL 
				EndIf
				
				cXMLRet += FWEAIBusRequest("CANCELREQUEST")

						//nesse caso o NUMSEQ e DOC sao iguais a da mensagem de requisicao (baixa)
				cXMLRet += '<BusinessContent>'
					cXMLRet += '	<Code>'                  + SC1->C1_NUM + '</Code>' //Codigo do cancelamento
					cXMLRet += '	<InternalId>'            + cInternalId + '</InternalId>' //Codigo de integracao do cancelamento
					cXMLRet += '	<RequestInternalId>'     + cInternalId + '</RequestInternalId>'  //Codigo de integracao do registro a cancelar
					cXMLRet += '	<Type>'                  + '000' + '</Type>'  //Tipo da entidade a cancelar
					cXMLRet += '	<CancelDateTime>'        + FWTimeStamp ( 3,dDataBase,SubStr(Time(),1,8) ) + '</CancelDateTime>' //Data de cancelamento
					cXMLRet += '	<CancelReason>'          + '' + '</CancelReason>' //Motivo do cancelamento
					cXMLRet += '	<CancelRelatedRequests>' + 'true' + '</CancelRelatedRequests>' //Indica se cancela solicitacoes relacionadas
				cXMLRet += '</BusinessContent>'

//			cXMLRet += '</BusinessMessage>'

			lRet := .T.

		ElseIf cTable == "SCP"

//			cXMLRet := '<BusinessMessage>'

				cInternalId := cEmpAnt+'|'+SCP->CP_FILIAL + '|' + SCP->CP_NUM +'|'+'SA'
				
				If SuperGetMV( "MV_NGMNTAS",.F.,"2" ) == "1" // caso aglutinação de SA
					cRequestInternalId := cEmpAnt+'|'+xFilial("SCP") + '|' + SCP->CP_NUM + '|' + SCP->CP_ITEM + '|' + SCP->CP_LOCAL
				Else
					cRequestInternalId := cInternalId
				EndIf
				
				cXMLRet += FWEAIBusRequest("CANCELREQUEST")

						//nesse caso o NUMSEQ e DOC sao iguais a da mensagem de requisicao (baixa)
				cXMLRet += '<BusinessContent>'
					cXMLRet += '	<Code>'                  + SCP->CP_NUM + '</Code>' //Codigo do cancelamento
					cXMLRet += '	<InternalId>'            + cInternalId + '</InternalId>' //Codigo de integracao do cancelamento
					cXMLRet += '	<RequestInternalId>'     + cRequestInternalId + '</RequestInternalId>'  //Codigo de integracao do registro a cancelar
					cXMLRet += '	<Type>'                  + '001' + '</Type>'  //Tipo da entidade a cancelar
					cXMLRet += '	<CancelDateTime>'        + FWTimeStamp ( 3,dDataBase,SubStr(Time(),1,8) ) + '</CancelDateTime>' //Data de cancelamento
					cXMLRet += '	<CancelReason>'          + '' + '</CancelReason>' //Motivo do cancelamento
					cXMLRet += '	<CancelRelatedRequests>' + 'true' + '</CancelRelatedRequests>' //Indica se cancela solicitacoes relacionadas
				cXMLRet += '</BusinessContent>'

//			cXMLRet += '</BusinessMessage>'

			lRet := .T.

		ElseIf cTable == "STJ"

//			cXMLRet := '<BusinessMessage>'

				cInternalId := cEmpAnt+'|'+STJ->TJ_FILIAL + '|' + STJ->TJ_ORDEM +'|'+'OS'

				cXMLRet += FWEAIBusRequest("CANCELREQUEST")

						//nesse caso o NUMSEQ e DOC sao iguais a da mensagem de requisicao (baixa)
				cXMLRet += '<BusinessContent>'
					cXMLRet += '	<Code>'                  + STJ->TJ_ORDEM + '</Code>' //Codigo do cancelamento
					cXMLRet += '	<InternalId>'            + cInternalId + '</InternalId>' //Codigo de integracao do cancelamento
					cXMLRet += '	<RequestInternalId>'     + cInternalId + '</RequestInternalId>'  //Codigo de integracao do registro a cancelar
					cXMLRet += '	<Type>'                  + '003' + '</Type>'  //Tipo da entidade a cancelar
					cXMLRet += '	<CancelDateTime>'        + FWTimeStamp ( 3,dDataBase,SubStr(Time(),1,8) ) + '</CancelDateTime>' //Data de cancelamento
					cXMLRet += '	<CancelReason>'          + '' + '</CancelReason>' //Motivo do cancelamento
					cXMLRet += '	<CancelRelatedRequests>' + 'true' + '</CancelRelatedRequests>' //Indica se cancela solicitacoes relacionadas
				cXMLRet += '</BusinessContent>'

//			cXMLRet += '</BusinessMessage>'

			lRet := .T.

		EndIf

	EndIf

	//ajusta o XML pois com o caracter < o parser espera uma tag XML
	cXmlRet := StrTran(cXmlRet,'< --',':::')
	
	//Ponto de entrada para alteração do XML
	If ExistBlock("NGMUPE01")
   		cXMLRet := ExecBlock("NGMUPE01",.F.,.F.,{cXmlRet, lRet, "NGMUCanReq" ,1})
	Endif

Return { lRet, cXMLRet }