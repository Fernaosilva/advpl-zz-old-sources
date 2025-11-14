#Include 'Protheus.ch'
#INCLUDE 'FWADAPTEREAI.CH'
#Include "FINI404.CH" 

/*/{Protheus.doc}FINI404
Mensagem unica de integração com RM, envio de dados dos fornecedores autonomos.
@param cXml	  Xml passado para a rotina
@param nType 	  Determina se e uma mensagem a ser enviada/recebida ( TRANS_SEND ou TRANS_RECEIVE)
@param cTypeMessage Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS)
@author William Matos
@since  19/06/15
/*/
Function FINI404( cXml, nType, cTypeMessage) 
Local cXmlRet		:= ''
Local cErroXml	:= ''
Local cWarnXml	:= ''
Local lRet			:= .T.
Local oXML			:= Nil

If nType == TRANS_SEND   
	cXmlRet := cXml                           
ElseIf nType == TRANS_RECEIVE
	
	If   cTypeMessage == EAI_MESSAGE_WHOIS 
		cXMLRet := '1.000'		
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE 
		
		oXML := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
		If ! (Empty(cErroXml) .And. Empty(cWarnXml))
			lRet    := .F.
			cXMLRet := STR0001 +" " + cErroXml + ' | ' + cWarnXml  //
			//Colocar resultado num Log e apresentar na tela ao final do Processo todo.
			
		EndIf	
											
	EndIf
			
EndIf

Return { lRet, cXmlRet }

 