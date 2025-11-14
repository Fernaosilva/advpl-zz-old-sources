#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshProtocol
Interface para as classes de comunicação do protocolo

@author		2481 - Paulo R Vieira
@version	P11
@since		03/11/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshProtocol from bifwObject
	
	data viewType
	data view
	
	method BIDshProtocol(pViewType) constructor
	method _new() constructor
	
	method process(xmlString)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshProtocol
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		03/11/2009
@return    	Instância do objeto
@parameter	pViewType, string com o tipo de visão
@see       	Connector
/*/
//-------------------------------------------------------------------------------------
method BIDshProtocol(pViewType) class BIDshProtocol

	::bifwObject()
	aAdd(::FClassesName, "BIDSHPROTOCOL")
	
	::viewType 	:= pViewType
	::view		:= getViewEntity(pViewType)
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Construtor para única utilização interna pelo framework MVC.
NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização.

@author		2481 - Paulo R Vieira
@version	P11
@since		24/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method _new() class BIDshProtocol
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} process
Inicializa um envio de mensagem para o destino/connector e espera pela resposta, que será
devolvida para o executante desse método

@author		2481 - Paulo R Vieira
@version	P11
@since		03/11/2009
@return    	um objeto filho da classe BIDshView
@parameter 	xmlString, conteúdo do xml da String
/*/
//-------------------------------------------------------------------------------------
method process(xmlString) class BIDshProtocol
	
	::view:loadView(xmlString)
	
return ::view