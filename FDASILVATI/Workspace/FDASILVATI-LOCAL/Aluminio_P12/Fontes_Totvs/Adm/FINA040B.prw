#Include 'Protheus.ch'
#Include 'RwMake.ch'
#Include 'TopConn.ch'
#Include "FWAdapterEAI.ch"

/*
{Protheus.doc} FINA040B()
	Atualização da situação bancario do título                                                            
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	26/08/2014
*/

Function FINA040B()

Return

/*
{Protheus.doc} IntegDef(cXML,nTypeTrans,cTypeMessage,cVersion)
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

Static Function IntegDef( cXML, nTypeTrans, cTypeMessage, cVersion )

Local aRet := {}

aRet := FINI040B(cXml, nTypeTrans, cTypeMessage, AllTrim(cVersion))

Return aRet
