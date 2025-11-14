#include "Protheus.ch"
#include "TopConn.ch"
#include "RwMake.ch"
#Include "FWAdapterEAI.ch"

#Define cVersaoWhois	"1.000"

/*
{Protheus.doc} FINI040B(cXML,nTypeTrans,cTypeMessage,cVersion)
	Atualização da situação bancario do título                                
		
	@param	cXML      		Conteudo xml para envio/recebimento
	@param nTypeTrans		Tipo de transacao. (Envio/Recebimento)              
	@param	cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)
	@param	cVersion		Versão em uso
	
	@retorno aRet			Array contendo o resultado da execucao e a mensagem Xml de retorno.
				aRet[1]	(boolean) Indica o resultado da execução da função
				aRet[2]	(caracter) Mensagem Xml para envio                             
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	26/08/2014
*/

Function FINI040B(cXML, nTypeTrans, cTypeMessage, cVersion)

Local lRet     	:= .T.
Local cXMLRet  	:= ""
Local cVersao  	:= ""
Local cFuncao		:= "FINA040B"
Local cNomeMsg	:= "UPDATECONTRACTSTATUSPARCEL"
Local aAreaXX4 	:= {}
Local aRet			:= {}

Private oXml			:= Nil
Private lMsErroAuto 	:= .F.

dbSelectArea('XX4')
aAreaXX4 := XX4->(GetArea())

If XX4->(FieldPos("XX4_SNDVER")) > 0
	XX4->(dbSetOrder(1))
	If XX4->(dbSeek(Xfilial('XX4') + PADR(cFuncao, Len(XX4_ROTINA)) + PADR(cNomeMsg, Len(XX4_MODEL))))
		If Empty(XX4->XX4_SNDVER)
			lRet    := .F.
			cXmlRet := "Versão não informada no cadastro do adapter."
			Return {lRet, cXmlRet}
		Else
			cVersao := StrTokArr(XX4->XX4_SNDVER, ".")[1]
		EndIf
	Endif
Endif

If nTypeTrans == TRANS_RECEIVE  
	
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		
		//Não implementado		
		
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
	
		//Não implementado
		
	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
	   	cXMLRet := cVersaoWhois
	EndIf
	
ElseIf nTypeTrans == TRANS_SEND
	
	If cVersao == "1"
		aRet := v1000(cXml, nTypeTrans, cTypeMessage)
	Endif
	
EndIf

If Len(aRet) == 0
	cXmlRet := EncodeUTF8(cXmlRet)
Else
	lRet	 := aRet[1]
	cXmlRet := aRet[2]
Endif
	
Return { lRet, cXMLRet }

/*
{Protheus.doc} v1000(cXML,nTypeTrans,cTypeMessage,cVersion)
	Atualização da situação bancario do título                              
		
	@param	cXML      		Conteudo xml para envio/recebimento
	@param nTypeTrans		Tipo de transacao. (Envio/Recebimento)              
	@param	cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)
	@param	cVersion		Versão em uso
	
	@retorno aRet			Array contendo o resultado da execucao e a mensagem Xml de retorno.
				aRet[1]	(boolean) Indica o resultado da execução da função
				aRet[2]	(caracter) Mensagem Xml para envio                             
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	26/08/2014
*/

Static Function v1000(cXml, nTypeTrans, cTypeMessage)

Local cXMLRet	:= ""
Local lRet		:= .T.

If nTypeTrans == TRANS_RECEIVE  
	
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		
		//Não implementado
	
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
	
		//Não implementado
	
	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
		cXMLRet := cVersaoWhois
	Endif
ElseIf nTypeTrans == TRANS_SEND
	
	cXMLRet :=	"<BusinessContent>"
	cXMLRet +=		"<CompanyInternalId>" + cEmpAnt + "|" + cFilAnt + "</CompanyInternalId>"
	cXMLRet +=		"<BranchId>" + cFilAnt+ "</BranchId>"
	If FindFunction("IntTRcExt")
		cXMLRet +=		"<AccountDocumentInternalId>" + IntTRcExt(,SE1->E1_FILIAL,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO)[2]+ "</AccountDocumentInternalId>"
	Else
		cXMLRet +=		"<AccountDocumentInternalId>" + AllTrim(cEmpAnt) + "|" + AllTrim(SE1->E1_FILIAL) + "|" + AllTrim(SE1->E1_PREFIXO) + "|" + AllTrim(SE1->E1_NUM) + "|" + AllTrim(SE1->E1_PARCELA) + "|" + AllTrim(SE1->E1_TIPO) + "</AccountDocumentInternalId>"
	Endif
	cXMLRet +=		"<RemittedBank>" + SE1->E1_SITUACA+ "</RemittedBank>"
	cXMLRet +=	"</BusinessContent>"

Endif

Return {lRet, cXmlRet}