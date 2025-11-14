#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'CTBI012A.CH'
#INCLUDE 'FWADAPTEREAI.CH'


//-------------------------------------------------------------------
/*/{Protheus.doc} CTBI012A
Funcao de integracao com o adapter EAI para envio de saldos contabeis para a PIMS

@param		cXml Xml passado para a rotina
@param		nType Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param		cTypeMsg Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return	lRet indica se a mensagem foi processada com sucesso
@return	cXmlRet Xml de retorno da funcao

@author	Alvaro Camillo Neto
@since		09/09/2013
@version	MP11.90
@obs		

/*/
//-------------------------------------------------------------------

Function CTBI012A( cXml, nType, cTypeMessage) 
Local cXmlRet			:= ''
Local cErroXml			:= ''
Local cWarnXml			:= ''
Local lRet				:= .T.
Local oModel 	        := FWModelActive()
Local lCtba010          := IsIncallStack("Ctb010Grava")
Local oModelCQD         := Nil 
Local oModelCTG         := Nil 

Private oXmlCTB012		:= Nil

If !lCtba010
	oModelCQD	:= oModel:GetModel("CQDDETAIL")
	oModelCTG   := oModel:GetModel("CTGDETAIL")
EndIf

If lRet
	// verificação do tipo de transação recebimento ou envio
	// trata o envio
	If nType == TRANS_SEND
		
		If !lCtba010
			cXml := CT012Xml(oModelCTG:GetValue("CTG_DTINI"),oModelCTG:GetValue("CTG_DTFIM"))
		EndIf

		cXMLRet := cXml

	ElseIf nType == TRANS_RECEIVE
	
		If   cTypeMessage == EAI_MESSAGE_WHOIS // Informação das versões compatíveis com a mensagem única.
			cXMLRet := '1.000'
		
		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE // EAI_MESSAGE_RESPONSE == resposta de uma BUSINESS_MESSAGE
			oXmlCTB012 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
			If ! ( oXmlCTB012 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml) )
				lRet    := .F.
				cXMLRet :='<Message type="ERROR" code="c2">'+STR0001 +" " + cErroXml + ' | ' + cWarnXml+'</Message>'//'Erro na leitura do XML'
			EndIf
		EndIf
		
	EndIf

EndIf

Return { lRet, cXmlRet }