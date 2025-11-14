#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    NFEARGENTINA.wsdl
Gerado em        04/01/10 08:49:12
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _PITWKJO ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSLoginCMSService
------------------------------------------------------------------------------- */

WSCLIENT WSLoginCMSService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD loginCms

	WSDATA   _URL                      AS String
	WSDATA   cin0                      AS string
	WSDATA   cloginCmsReturn           AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSLoginCMSService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20100325] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSLoginCMSService
Return

WSMETHOD RESET WSCLIENT WSLoginCMSService
	::cin0               := NIL 
	::cloginCmsReturn    := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSLoginCMSService
Local oClone := WSLoginCMSService():New()
	oClone:_URL          := ::_URL 
	oClone:cin0          := ::cin0
	oClone:cloginCmsReturn := ::cloginCmsReturn
Return oClone

// WSDL Method loginCms of Service WSLoginCMSService

WSMETHOD loginCms WSSEND cin0 WSRECEIVE cloginCmsReturn WSCLIENT WSLoginCMSService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

Do Case
	Case "wsaahomo" $ Self:_Url // HOMOLOGAÇÃO
		cSoap += '<loginCms xmlns="https://wsaahomo.afip.gov.ar/ws/services/LoginCms">'
		cSoap += WSSoapValue("in0", ::cin0, cin0 , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</loginCms>"

	oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","https://wsaahomo.afip.gov.ar/ws/services/LoginCms",,,; 
	"https://wsaahomo.afip.gov.ar/ws/services/LoginCms")
                                                                                	
	::Init()
	::cloginCmsReturn    :=  WSAdvValue( oXmlRet,"_LOGINCMSRESPONSE:_LOGINCMSRETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
	
	OtherWise	//PRODUÇÃO
		cSoap += '<loginCms xmlns="https://wsaa.afip.gov.ar/ws/services/LoginCms">'
		cSoap += WSSoapValue("in0", ::cin0, cin0 , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</loginCms>"
	
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
		"",; 
		"DOCUMENT","https://wsaa.afip.gov.ar/ws/services/LoginCms",,,; 
		"https://wsaa.afip.gov.ar/ws/services/LoginCms")

		::Init()
		::cloginCmsReturn    :=  WSAdvValue( oXmlRet,"_LOGINCMSRESPONSE:_LOGINCMSRETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
     EndCase
END WSMETHOD

oXmlRet := NIL
Return .T.



