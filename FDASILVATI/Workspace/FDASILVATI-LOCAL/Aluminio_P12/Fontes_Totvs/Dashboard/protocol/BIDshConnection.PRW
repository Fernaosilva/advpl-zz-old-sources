#include "bifwIncs.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshConnection
Abastração de uma coneção genérica. Será extendida para cada tipo de conexão específico.

@author		2481 - Paulo R Vieira
@version	P11
@since		01/12/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshConnection from bifwObject
	
	data oService
	data nConnID
	
	method BIDshConnection(oService) constructor
	method _new() constructor
	
	method request(cXml)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshConnection
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		01/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshConnection(oService) class BIDshConnection
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHCONNECTION")
	
	::oService	:= oService
	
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
method _new() class BIDshConnection
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} request
Implementação de uma requisição específica para cada tipo de conexão. Deverá ser implementado
pelas classes filhas

@author		2481 - Paulo R Vieira
@version	P11
@since		18/12/2009
@return    	XML de retorno
@parameter	Contém o XML em string a ser repassada para aplicação externa
/*/
//-------------------------------------------------------------------------------------
method request(cXml) class BIDshConnection
	RAISE ABSTRACT METHOD
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getBIDshConnection
Recupera a conexão utilizada pela visão

@author		2481 - Paulo R Vieira
@version	P11
@since		01/12/2009
@return    	Conexão associada a visão/view
@parameter	viewID, int contendo o código da View/Visão
/*/
//-------------------------------------------------------------------------------------
function getBIDshConnection(cConnType)
	
	Local oConn
	
	If "UDF" $ cConnType
		oConn := BIDshRpcConnection():BIDshRpcConnection()
	ElseIf "WS" $ cConnType
		oConn := BIDshWSConnection():BIDshWSConnection()
	Else
		ClassException BIDshConnection Message STR0002 + cConnType //"Conexão não implementada: "
	EndIf

return oConn