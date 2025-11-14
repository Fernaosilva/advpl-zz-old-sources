#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWADAPTEREAI.CH'
#INCLUDE 'ATFI051.CH'


//-------------------------------------------------------------------
/*/{Protheus.doc} ATFI051
Funcao de integracao com o adapter EAI para envio e recebimento do
Calculo Mensal de Depreciação utilizando o conceito de mensagem unica.

@param		cXml Xml passado para a rotina
@param		nType Determina se e uma mensagem a ser enviada (TRANS_SEND)
@param		cTypeMsg Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE )

@return	lRet indica se a mensagem foi processada com sucesso
@return	cXmlRet Xml de retorno da funcao

@author	Wilson Possani de Godoi
@since		14/11/2013
@version	MP11.90
@obs		

/*/
//-------------------------------------------------------------------

Function ATFI051( cXml, nType, cTypeMessage) 
Local cXmlRet			:= ''
Local cErroXml			:= ''
Local cWarnXml			:= ''
Local lRet				:= .T.

Private lMsErroAuto		:= .F.
Private lMsHelpAuto		:= .T.
Private oXmlATF051		:= Nil

If lRet
	// verificação do tipo de transação recebimento ou envio
	// trata o envio
	If nType == TRANS_SEND   

		// Recebe o cXMLRet que já foi criado no (ATFA051)
		cXmlRet			:= cXml                           
		//Apresentar uma mensagem para o Usuário
		
	
	ElseIf nType == TRANS_RECEIVE
	
		If   cTypeMessage == EAI_MESSAGE_WHOIS // Informação das versões compatíveis com a mensagem única.
			cXMLRet := '1.000'
		
		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE // EAI_MESSAGE_RESPONSE == resposta de uma BUSINESS_MESSAGE 
			oXmlATF051 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
			If ! (oXmlATF051 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml))
				lRet    := .F.
				cXMLRet :=  STR0001+" " + cErroXml + ' | ' + cWarnXml  //'Erro na leitura do XML |' 
				//Colocar resultado num Log e apresentar na tela ao final do Processo todo.
				
			EndIf						
		EndIf
		
	EndIf

EndIf

Return { lRet, cXmlRet }

