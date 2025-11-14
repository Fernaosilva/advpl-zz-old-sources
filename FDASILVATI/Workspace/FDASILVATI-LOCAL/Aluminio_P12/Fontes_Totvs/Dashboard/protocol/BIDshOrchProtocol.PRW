#include "bifwIncs.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshOrchProtocol
Orchestador de todo o procedimento para integração do dashboard com outras aplicações

@author		2481 - Paulo R Vieira
@version	P11
@since		03/11/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshOrchProtocol from bifwObject
	
	method BIDshOrchProtocol() constructor
	method _new() constructor
	
	method getDashboardServices(viewID)
	method sendRequest(operacao)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshOrchProtocol
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshOrchProtocol() class BIDshOrchProtocol
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHORCHPROTOCOL")
	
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
method _new() class BIDshOrchProtocol
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDashboardServices
Recupera os serviços e os parâmetros necessários que deverão ser passados na conexão com a aplicação
externa.

@author		2481 - Paulo R Vieira
@version	P11
@since		01/12/2009
@return    	Serviços disponíveis
/*/
//-------------------------------------------------------------------------------------
method getDashboardServices(oService) class BIDshOrchProtocol
	
	Local cXML := "", oConn
	
	cXML += ''+;
		'<?xml version="1.0" encoding="UTF-8"?>' +CRLF+;
		'<dashboard xmlns="http://www.w3schools.com" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.w3schools.com">'+CRLF+;
		'	<date>'+ cBIStr(Date()) + "-" + cBIStr(Time()) +'</date>'+CRLF+;
		'	<username>'+ oService:cUserName +'</username>'+CRLF+;
		'	<password>'+ oService:cPassword +'</password>'+CRLF+;
		'</dashboard>'
	
	// chama a implementação de conexão específica
	oConn := getBIDshConnection(oService:getConnParameter("CONN_TYPE"))
	cXML := oConn:request(cXML, oService)
	If empty(cXML)
		ClassException BIDshOrchProtocol Message "A conexão com a aplicação externa retornou conteúdo inválido. Verifique a conexão com a aplicação."
	EndIf
	
	oService := BIDshService():BIDshService()
	
return oService:loadService(cXML)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} sendRequest
Requisita uma operação via o protocolo do Dashboard. Será feita uma requisição ao
servidor externo

@author		2481 - Paulo R Vieira
@version	P11
@since		01/12/2009
@return    	XML de retorno
@parameter	Contém a operação a ser requisitada
/*/
//-------------------------------------------------------------------------------------
method sendRequest(operacao) class BIDshOrchProtocol
	
	Local nInd, cXML := ""
	Local aCmds 	:= operacao:commands
	Local oService	:= operacao:oService
	Local aParms	:= oService:aParameters
	
	paramtype 0 var operacao as object
	
	cXML += '<?xml version="1.0" encoding="UTF-8"?>' +CRLF+;
			'<dashboard xmlns="http://www.w3schools.com" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.w3schools.com">'+CRLF+;
			'	<date>'+ cBIStr(Date()) + "-" + cBIStr(Time()) +'</date>'+CRLF+;
			'	<service>'+ oService:cName +'</service>'+CRLF+;
			'	<serviceEntry>'+ oService:cServiceEntry +'</serviceEntry>'+CRLF+;
			'	<serviceToken>'+ oService:cServiceToken +'</serviceToken>'+CRLF+;
			'	<username>'+ oService:cUserName +'</username>'+CRLF+;
			'	<password>'+ oService:cPassword +'</password>'+CRLF+;
			'	<parameters>'+CRLF
	
	For nInd := 1 to len(aParms)
		cXML += '		<parameter>'+CRLF+;
		        '			<name>'+ aParms[nInd]:Name +'</name>'+CRLF+;
				'			<value>'+ aParms[nInd]:cValue +'</value>'+CRLF+;
				'		</parameter>'+CRLF
	Next
	
	cXML += '	</parameters>'+CRLF+;
			'	<operations>'+CRLF
			
	For nInd := 1 to len(aCmds)
		cXML += '		<operation>'+CRLF+;
		        '			<command>'+ aCmds[nInd, 1] +'</command>'+CRLF+;
		        '			<id>'+ cBIStr(aCmds[nInd, 2]:id) + '</id>'+CRLF+;
		        '			<type>'+ aCmds[nInd, 2]:type + '</type>'+CRLF+;
		        '			<value>'+ aCmds[nInd, 2]:value + '</value>'+CRLF+;
		        '		</operation>'+CRLF         	
	Next
	
	cXML += '	</operations>'+CRLF+;
			'</dashboard>'+CRLF
	
	// chama a implementação de conexão específica
	oConn := getBIDshConnection(oService:getConnParameter("CONN_TYPE"))
	cXML := oConn:request(cXML, operacao:oService)
	
	If empty(cXML)
		ClassException BIDshOrchProtocol Message STR0001 //"A conexão com a aplicação externa retornou conteúdo inválido. Verifique a conexão com a aplicação."
	EndIf
	
	oView := getBIViewEntity(operacao:viewType)
	oView:loadView(cXML)
	
return oView