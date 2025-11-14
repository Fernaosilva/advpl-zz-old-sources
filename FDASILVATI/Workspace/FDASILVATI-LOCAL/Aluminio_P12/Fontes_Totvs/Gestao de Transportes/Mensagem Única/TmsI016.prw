#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "TMSI016.CH"

//-----------------------------------------------------------
/*/{Protheus.doc} TmsI016()
@author	: Eduardo Alberti
@descricao	: Cadastramento de Identificacao de Produto - Integração EAI (Pack-Locator / Venture)
@since		: 23/Jun/2015
@using		: TMSA016
@sample	: TMSI016( cXML, nTypeTrans, cTypeMessage )
@version	: 1.0
/*/
//-----------------------------------------------------------
Function TMSI016( cXML, nTypeTrans, cTypeMessage )

	Local lRet				:= .T.
	Local cEvent			:= "upsert"
	Local aArea				:= GetArea()
	Local cXMLRet			:= ""
	Local cError			:= ""
	Local cWarning			:= ""

	Private oXmlRec 		:= Nil
	
	//==========================================================================================
	// Envio De Inclusão/Alteração/Exclusão Cadastro
	//==========================================================================================
	If nTypeTrans == TRANS_SEND

		// Monta Cabeçalho
		cXMLRet := "<BusinessEvent>"
		cXMLRet +=		"<Entity>PRODUCTIDENTIFIER</Entity>"
		cXMLRet +=    "<Event>" + cEvent + "</Event>"
		cXMLRet += "</BusinessEvent>"

		//-- Abre Tag De Conteudos
		cXMLRet += "<BusinessContent>"

		//-- Insere Conteúdos
		cXMLRet += 	"<SystemBranch>" + DYL->DYL_FILIAL + "</SystemBranch>"
		cXMLRet += 	"<ProductIdentificationTp>" + DYL->DYL_TPIDPD + "</ProductIdentificationTp>" 
		cXMLRet += 	"<ProdIdTpDescription>" + Alltrim(DYL->DYL_DESCRI) + "</ProdIdTpDescription>" 
		cXMLRet += 	"<PictureCode>" + DYL->DYL_CODPIC + "</PictureCode>"
		cXMLRet += 	"<PictureDetail>" + Alltrim(TABELA("DW",DYL->DYL_CODPIC,.F.)) + "</PictureDetail>"
		
		//-- Verifica Se Campo Existe No Dicionário
		If DYL->(FieldPos("DYL_FLTOBR")) > 0  		
			cXMLRet += 	"<MandatoryFilter>" + DYL->DYL_FLTOBR + "</MandatoryFilter>"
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
				cXmlRet :=  STR0001  //"ERRO - Xml vazio ou com erro"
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
					cXmlRet := STR0002  //"Processamento OK "
					lRet:= .T.

				// Caso Seja Retorno De Erro
				Else
					
					lRet    := .T.
					cXmlRet :=  STR0003  //"ERRO EAI - Status vazio ou com erro."
					Help("",1,"TMSI016001",,STR0003 ,1,0)	 //"ERRO EAI - Status vazio ou com erro."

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
				cXmlRet := STR0004 + cWarning + ' | ' + cError  // "AVISO|ERRO - "
				Help("",1,"TMSI016002",, STR0004 + cWarning + ' | ' + cError + STR0005 ,1,0) //"AVISO|ERRO - " ### "Registro Não Cadastrado No Sistema."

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
