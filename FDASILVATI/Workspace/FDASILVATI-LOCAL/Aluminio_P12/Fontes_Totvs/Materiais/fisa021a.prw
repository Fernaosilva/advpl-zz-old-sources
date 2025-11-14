#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://www.issnetonline.com.br/webservice/wsentrada.asmx?WSDL
Gerado em        05/21/09 14:29:50
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _UMOTAKE ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWsEntrada
------------------------------------------------------------------------------- */

WSCLIENT WSWsEntrada

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD NfdEntrada
	WSMETHOD ConsultarAtividades

	WSDATA   _URL                      AS String
	WSDATA   cCpfUsuario               AS string
	WSDATA   cHashSenha                AS string
	WSDATA   nCodigoMunicipio          AS int
	WSDATA   cNfd                      AS string
	WSDATA   cNfdEntradaResult         AS string
	WSDATA   cInscricaoMunicipal       AS string
	WSDATA   cConsultarAtividadesResult AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWsEntrada
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080806P-20090121] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWsEntrada
Return

WSMETHOD RESET WSCLIENT WSWsEntrada
	::cCpfUsuario        := NIL 
	::cHashSenha         := NIL 
	::nCodigoMunicipio   := NIL 
	::cNfd               := NIL 
	::cNfdEntradaResult  := NIL 
	::cInscricaoMunicipal := NIL 
	::cConsultarAtividadesResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWsEntrada
Local oClone := WSWsEntrada():New()
	oClone:_URL          := ::_URL 
	oClone:cCpfUsuario   := ::cCpfUsuario
	oClone:cHashSenha    := ::cHashSenha
	oClone:nCodigoMunicipio := ::nCodigoMunicipio
	oClone:cNfd          := ::cNfd
	oClone:cNfdEntradaResult := ::cNfdEntradaResult
	oClone:cInscricaoMunicipal := ::cInscricaoMunicipal
	oClone:cConsultarAtividadesResult := ::cConsultarAtividadesResult
Return oClone

// WSDL Method NfdEntrada of Service WSWsEntrada

WSMETHOD NfdEntrada WSSEND cCpfUsuario,cHashSenha,nCodigoMunicipio,cNfd WSRECEIVE cNfdEntradaResult WSCLIENT WSWsEntrada
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<NfdEntrada xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("CpfUsuario", ::cCpfUsuario, cCpfUsuario , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("HashSenha", ::cHashSenha, cHashSenha , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CodigoMunicipio", ::nCodigoMunicipio, nCodigoMunicipio , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Nfd", ::cNfd, cNfd , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</NfdEntrada>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/NfdEntrada",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webservice/wsentrada.asmx")

::Init()
::cNfdEntradaResult  :=  WSAdvValue( oXmlRet,"_NFDENTRADARESPONSE:_NFDENTRADARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarAtividades of Service WSWsEntrada

WSMETHOD ConsultarAtividades WSSEND cCpfUsuario,cHashSenha,cInscricaoMunicipal,nCodigoMunicipio WSRECEIVE cConsultarAtividadesResult WSCLIENT WSWsEntrada
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ConsultarAtividades xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("CpfUsuario", ::cCpfUsuario, cCpfUsuario , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("HashSenha", ::cHashSenha, cHashSenha , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("InscricaoMunicipal", ::cInscricaoMunicipal, cInscricaoMunicipal , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CodigoMunicipio", ::nCodigoMunicipio, nCodigoMunicipio , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ConsultarAtividades>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/ConsultarAtividades",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webservice/wsentrada.asmx")

::Init()
::cConsultarAtividadesResult :=  WSAdvValue( oXmlRet,"_CONSULTARATIVIDADESRESPONSE:_CONSULTARATIVIDADESRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



