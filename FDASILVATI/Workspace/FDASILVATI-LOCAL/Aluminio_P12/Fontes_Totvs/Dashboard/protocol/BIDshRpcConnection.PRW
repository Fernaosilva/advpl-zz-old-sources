#include "bifwIncs.ch"
#include "TbiConn.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshRpcConnection
Representa uma conexão do Dashboard do tipo RPC

@author		2481 - Paulo R Vieira
@version	P11
@since		26/11/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshRpcConnection from BIDshConnection
	
	data oRPC
	
	method BIDshRpcConnection() constructor
	method _new() constructor
	
	method request(cXml)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshRpcConnection
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		01/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshRpcConnection() class BIDshRpcConnection
	
	::BIDshConnection()
	aAdd(::FClassesName, "BIDSHRPCCONNECTION")
	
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
method _new() class BIDshRpcConnection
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
method request(cXml, oService) class BIDshRpcConnection
	
	Begin Sequence
		create rpcconn ::oRPC on ;
			server oService:getConnParameter("SERVERNAME") port nBIVal(oService:getConnParameter("PORT")) ;
			environment oService:getConnParameter("ENVIRONMENT") ;
			empresa oService:getConnParameter("EMPRESA") filial oService:getConnParameter("FILIAL")
		
		If valType(::oRPC) == "O"
			CallProc In ::oRPC ;
				Function oService:cServiceEntry ;
				Parameters cXML Result cXML
			
			close rpcconn ::oRPC
		Else
			cXml := ""
			varinfo("SERVERNAME", oService:getConnParameter("SERVERNAME"))
			varinfo("PORT", oService:getConnParameter("PORT"))
			varinfo("ENVIRONMENT", oService:getConnParameter("ENVIRONMENT"))
			varinfo("EMPRESA", oService:getConnParameter("EMPRESA"))
			varinfo("FILIAL", oService:getConnParameter("FILIAL"))
			varinfo("SERVICEENTRY", oService:cServiceEntry)
			varinfo("XML", cXML)
			ClassException BIDshRpcConnection Message "RPC " + STR0003 //"RPC Falha de conexão"
		EndIf
	End Sequence
	
return cXML