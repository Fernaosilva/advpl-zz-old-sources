#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "TMSI540.CH"

//-----------------------------------------------------------
/*/{Protheus.doc} TmsI540()
@author	: Eduardo Alberti
@descricao	: Registro De Pendências - Integração EAI (Pack-Locator / Venture)
@since		: 19/Jun/2015
@using		: TMSA540
@sample	: TMSI540( cXML, nTypeTrans, cTypeMessage )
@version	: 1.0
/*/
//-----------------------------------------------------------
Function TMSI540( cXML, nTypeTrans, cTypeMessage )

	Local lRet				:= .T.
	Local cEvent			:= "upsert"
	Local aArea				:= GetArea()
	Local cXMLRet			:= ""
	Local cError			:= ""
	Local cWarning			:= ""

	Private oXmlRec 		:= Nil
	
	cEvent := iIf(Empty(a540EaiSta()),cEvent,a540EaiSta())

	//==========================================================================================
	// Envio De Registro De Pendências
	//==========================================================================================
	If nTypeTrans == TRANS_SEND
		conout(ProcName())
		// Monta Cabeçalho
		cXMLRet := "<BusinessEvent>"
		cXMLRet +=		"<Entity>POINTPENDINGS</Entity>"
		cXMLRet +=    "<Event>" + cEvent + "</Event>"
		cXMLRet += "</BusinessEvent>"

		//-- Abre Tag De Conteudos
		cXMLRet += "<BusinessContent>"

		//-- Insere Conteúdos
		cXMLRet += 	"<PendingItemBranch>" + DUU->DUU_FILPND + "</PendingItemBranch>"
		cXMLRet += 	"<PendingItemNumber>" + DUU->DUU_NUMPND + "</PendingItemNumber>"
		
		If Upper(cEvent) <> 'DELETE'
		
			cXMLRet += 	"<PendingItemDate>" + Transform(DtoS(DUU->DUU_DATPND),"@R 9999-99-99") + "</PendingItemDate>"
			cXMLRet += 	"<PendingItemTime>" + Substr(DUU->DUU_HORPND,01,02) + ":" + Substr(DUU->DUU_HORPND,03,02) + "</PendingItemTime>"
			cXMLRet += 	"<TypePendingItem>" + DUU->DUU_TIPPND + "</TypePendingItem>"
			cXMLRet += 	"<PendingDescription>" + TMSValField("DUU->DUU_TIPPND",.F.,"DUU_DESPND") + "</PendingDescription>"
			cXMLRet += 	"<DocumentBranch>" + DUU->DUU_FILDOC + "</DocumentBranch>"
			cXMLRet += 	"<DocumentNumber>" + DUU->DUU_DOC + "</DocumentNumber>"
			cXMLRet += 	"<DocumentSeries>" + DUU->DUU_SERIE + "</DocumentSeries>"
			cXMLRet += 	"<OriginBranch>" + DUU->DUU_FILORI + "</OriginBranch>"
			cXMLRet += 	"<TripNumber>" + DUU->DUU_VIAGEM + "</TripNumber>"
			cXMLRet += 	"<CustomerCode>" + DUU->DUU_CODCLI + "</CustomerCode>"
			cXMLRet += 	"<CustomerStore>" + DUU->DUU_LOJCLI + "</CustomerStore>"
			cXMLRet += 	"<CustomerName>" + Posicione("SA1",1,xFilial("SA1")+DUU->DUU_CODCLI+DUU->DUU_LOJCLI,"A1_NOME") + "</CustomerName>"
			cXMLRet += 	"<OccurrenceCode>" + DUU->DUU_CODOCO + "</OccurrenceCode>"
			cXMLRet += 	"<OccurrenceDescription>" + Posicione("DT2",1,xFilial("DT2")+DUU->DUU_CODOCO,"DT2_DESCRI") + "</OccurrenceDescription>"
			cXMLRet += 	"<Volumes>" + Transform(DUU->DUU_QTDOCO,PesqPict("DUU","DUU_QTDOCO")) + "</Volumes>"
			cXMLRet += 	"<GoodsValue>" + Transform(Posicione("DT6",1,xFilial("DT6")+DUU->DUU_FILDOC+DUU->DUU_DOC+DUU->DUU_SERIE,"DT6_VALMER"),PesqPict("DT6","DT6_VALMER")) + "</GoodsValue>"
			cXMLRet += 	"<LossValue>" + Transform(DUU->DUU_VALPRE,PesqPict("DUU","DUU_VALPRE")) + "</LossValue>"
			cXMLRet += 	"<ReasonCode>" + DUU->DUU_CODMTV + "</ReasonCode>"
			cXMLRet += 	"<Reason>" + MSMM(DUU->DUU_CODMTV) + "</Reason>"
			cXMLRet += 	"<ClosureDate>" + Transform(DtoS(DUU->DUU_DATENC),"@R 9999-99-99") + "</ClosureDate>"
			cXMLRet += 	"<ClosingTime>" + Substr(DUU->DUU_HORENC,01,02) + ":" + Substr(DUU->DUU_HORENC,03,02) + "</ClosingTime>"
			cXMLRet += 	"<ClosingObsCode>" + DUU->DUU_CODENC + "</ClosingObsCode>"
			cXMLRet += 	"<ClosingObservation>" + MSMM(DUU->DUU_CODENC) + "</ClosingObservation>"
			cXMLRet += 	"<CompensationBranch>" + DUU->DUU_FILRID + "</CompensationBranch>"
			cXMLRet += 	"<IndemnityNumber>" + DUU->DUU_NUMRID	+ "</IndemnityNumber>"
			cXMLRet += 	"<PendingItemStatus>" + DUU->DUU_STATUS + "</PendingItemStatus>"
			cXMLRet += 	"<ConciliationStatus>" + DUU->DUU_STACON + "</ConciliationStatus>"
			cXMLRet += 	"<ConciliationNumber>" + DUU->DUU_NUMCON + "</ConciliationNumber>"

		EndIf	

		//-- Fecha Tag De Conteúdos
		cXMLRet += "</BusinessContent>"

	//==========================================================================================
	// Recebimento De Registro
	//==========================================================================================
	ElseIf nTypeTrans == TRANS_RECEIVE

		//==========================================================================================
		// Recebimento De Registro - CADASTRO
		//==========================================================================================
		If cTypeMessage == EAI_MESSAGE_BUSINESS

			// Efetua Parser Do XML
			oXmlDlg := XmlParser(cXml, "_", @cError, @cWarning)

			// Verifica Se o Objeto Está Vazio ou Se Existem Erros Ou Avisos
			If oXmlDlg <> Nil .And. Empty(cError) .And. Empty(cWarning)
				lRet := .T.
				cXmlRet := "OK"
			Else
				lRet := .T.
				cXmlRet := STR0001 //"ERRO - Xml vazio ou com erro"
			EndIf

		//==========================================================================================
		// RECEBIMENTO DE RESPOSTA DA MENSAGEM DE ENVIO
		//==========================================================================================
		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE

			// Efetua Parser Do XML
			oXmlDlg := XmlParser( cXml, '_', @cError , @cWarning )

			// Verifica Se o Objeto Está Vazio ou Se Existem Erros Ou Avisos
			If oXmlDlg <> Nil .And. Empty(cError) .And. Empty(cWarning)

				// Verifica Se Objeto está Vazio Ou é Um Array
				If XmlChildEx( oXmlDlg:_TotvsMessage:_ResponseMessage:_ProcessingInformation, '_LISTOFMESSAGES' ) <> Nil .And. ;
						ValType(oXmlDlg:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages)<>'A'
					XmlNode2Arr(oXmlDlg:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages, "_ListOfMessages")
				EndIf

				oXmlDlg := oXmlDlg:_TotvsMessage

				// Retorna Um Ou Mais Nós Da Estrutura - Verifica Se a Inclusão Pelo Parceiro Ocorreu Com Sucesso
				If XmlChildEx( oXmlDlg:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .AND. ;
						Upper(oXmlDlg:_ResponseMessage:_ProcessingInformation:_Status:Text)== 'OK'
					cXmlRet := STR0002 //"Processamento OK "
					lRet:= .T.

				// Caso Seja Retorno De Erro
				Else
					
					lRet    := .T.
					cXmlRet := STR0003 //"ERRO EAI - Status vazio ou com erro."
					Help("",1,"TMSI540001",,STR0003 ,1,0)	 //"ERRO EAI - Status vazio ou com erro."

					// Transforma Estrutura Das Mensagens De Erro Em Array Para Concatenar Com Mensagem
					If XmlChildEx( oXmlDlg:_ResponseMessage:_ProcessingInformation, '_LISTOFMESSAGES' ) <> Nil .And. ;
							ValType(oXmlDlg:_ResponseMessage:_ProcessingInformation:_ListOfMessages)<>'A' // Verifica se é <> de array
						XmlNode2Arr(oXmlDlg:_ResponseMessage:_ProcessingInformation:_ListOfMessages, "_LISTOFMESSAGES") // Transforma em array
					EndIf

					// Caso Com Erro e Dentro Da Transação, Desarma TTS
					If InTransaction()
						DisarmTransaction()
					EndIf
				EndIf

			// Caso Objeto Esteja Vazio E Tenha Erro
			Else
				lRet    := .T.
				cXmlRet :=  STR0004 + cWarning + ' | ' + cError // "AVISO|ERRO - "
				Help("",1,"TMSI540002",, STR0004 + cWarning + ' | ' + cError + STR0005,1,0) //"AVISO|ERRO - " ### "A Pendencia Não Está Cadastrada No Sistema."

			EndIf

		//==========================================================================================
		// Retorno De Teste De Intergração EAI
		//==========================================================================================
		ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
			cXMLRet := '1.000'
		EndIf
	EndIf

	// Converte String De Origem CP1252(Windows 1252) Para UTF-8 (8-bit Unicode Transf Format)
	cXMLRet := EncodeUTF8( cXMLRet )   

	RestArea(aArea) 	  

Return {lRet, cXMLRet}
