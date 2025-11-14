#include "bifwIncs.ch"
#include "TbiConn.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshWSConnection
Representa uma conexão do Dashboard do tipo Web Service

@author		2481 - Paulo R Vieira
@version	P11
@since		04/12/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshWSConnection from BIDshConnection
	
	data oWS
	
	method BIDshWSConnection() constructor
	method _new() constructor
	
	method request(cXml)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshWSConnection
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		01/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshWSConnection() class BIDshWSConnection
	
	::BIDshConnection()
	aAdd(::FClassesName, "BIDshWSConnection")
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Construtor para única utilização interna pelo framework MVC.
NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização.

@author		2481 - Paulo R Vieira
@version	P11
@since		01/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method _new() class BIDshWSConnection
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} request
Implementação de uma requisição específica para conexões RPC

@author		2481 - Paulo R Vieira
@version	P11
@since		18/12/2009
@return    	XML de retorno
@parameter	Contém o XML em string a ser repassada para aplicação externa
@parameter	Serviço a ser chamado
/*/
//-------------------------------------------------------------------------------------
method request(cXml, oService) class BIDshWSConnection
	
	Begin Sequence
		oWS := &(oService:getConnParameter("CLIENT_WS") + "():New()")
		WsChgURL( @oWS, oService:getConnParameter("CLIENT_WS")+".APW" )
		
		If valType(::oWS) == "O"
			if &("oWS:" + upper(oService:cServiceEntry))
				cXml :=	&("oWS:oWS" + upper(oService:cServiceEntry))
			Else
				cXml := ""
			EndIf
		Else
			varinfo("CLIENT_WS", oService:getConnParameter("CLIENT_WS"))
			varinfo("SERVICEENTRY", oService:cServiceEntry)
			varinfo("XML", cXML)
			ClassException BIDshWSConnection Message "WebService" + STR0003 
		EndIf
	End Sequence
	
return cXML