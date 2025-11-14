#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://www.issnetonline.com.br/webservice/wsutil.asmx?wsdl
Gerado em        05/22/09 16:10:59
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _AXSLHYM ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWsUtil
------------------------------------------------------------------------------- */

WSCLIENT WSWsUtil

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD UrlNfd

	WSDATA   _URL                      AS String
	WSDATA   nCodigoMunicipio          AS int
	WSDATA   nnumeroNfd                AS int
	WSDATA   nSerieNfd                 AS int
	WSDATA   cInscricaoMunicipal       AS string
	WSDATA   cUrlNfdResult             AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWsUtil
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090122] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWsUtil
Return

WSMETHOD RESET WSCLIENT WSWsUtil
	::nCodigoMunicipio   := NIL 
	::nnumeroNfd         := NIL 
	::nSerieNfd          := NIL 
	::cInscricaoMunicipal := NIL 
	::cUrlNfdResult      := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWsUtil
Local oClone := WSWsUtil():New()
	oClone:_URL          := ::_URL 
	oClone:nCodigoMunicipio := ::nCodigoMunicipio
	oClone:nnumeroNfd    := ::nnumeroNfd
	oClone:nSerieNfd     := ::nSerieNfd
	oClone:cInscricaoMunicipal := ::cInscricaoMunicipal
	oClone:cUrlNfdResult := ::cUrlNfdResult
Return oClone

// WSDL Method UrlNfd of Service WSWsUtil

WSMETHOD UrlNfd WSSEND nCodigoMunicipio,nnumeroNfd,nSerieNfd,cInscricaoMunicipal WSRECEIVE cUrlNfdResult WSCLIENT WSWsUtil
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<UrlNfd xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("CodigoMunicipio", ::nCodigoMunicipio, nCodigoMunicipio , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numeroNfd", ::nnumeroNfd, nnumeroNfd , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("SerieNfd", ::nSerieNfd, nSerieNfd , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("InscricaoMunicipal", ::cInscricaoMunicipal, cInscricaoMunicipal , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</UrlNfd>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/UrlNfd",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webservice/wsutil.asmx")

::Init()
::cUrlNfdResult      :=  WSAdvValue( oXmlRet,"_URLNFDRESPONSE:_URLNFDRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



