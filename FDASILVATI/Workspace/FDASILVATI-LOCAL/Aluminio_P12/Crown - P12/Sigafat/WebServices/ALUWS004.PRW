#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://192.168.10.210:8081/WS_SLC02.apw?WSDL
Gerado em        02/26/14 16:08:18
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _KVXMQJZ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWS_SLC02
------------------------------------------------------------------------------- */

WSCLIENT WSWS_SLC02

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CONFIRMAOE

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   n_NIDZZE                  AS integer
	WSDATA   lCONFIRMAOERESULT         AS boolean

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWS_SLC02
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWS_SLC02
Return

WSMETHOD RESET WSCLIENT WSWS_SLC02
	::n_NIDZZE           := NIL 
	::lCONFIRMAOERESULT  := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWS_SLC02
Local oClone := WSWS_SLC02():New()
	oClone:_URL          := ::_URL 
	oClone:n_NIDZZE      := ::n_NIDZZE
	oClone:lCONFIRMAOERESULT := ::lCONFIRMAOERESULT
Return oClone

// WSDL Method CONFIRMAOE of Service WSWS_SLC02

WSMETHOD CONFIRMAOE WSSEND n_NIDZZE WSRECEIVE lCONFIRMAOERESULT WSCLIENT WSWS_SLC02
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONFIRMAOE xmlns="http://192.168.10.210:8081/">'
cSoap += WSSoapValue("_NIDZZE", ::n_NIDZZE, n_NIDZZE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CONFIRMAOE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://192.168.10.210:8081/CONFIRMAOE",; 
	"DOCUMENT","http://192.168.10.210:8081/",,"1.031217",; 
	"http://192.168.10.210:8081/WS_SLC02.apw")

::Init()
::lCONFIRMAOERESULT  :=  WSAdvValue( oXmlRet,"_CONFIRMAOERESPONSE:_CONFIRMAOERESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



