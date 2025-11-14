#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://ensi-herp02.sistema-cni.org.br:8184/WSCNIESTAT.apw?WSDL
Gerado em        06/27/12 16:32:25
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.111215
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _HJKMVJJ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSCNIESTAT
------------------------------------------------------------------------------- */

WSCLIENT WSWSCNIESTAT

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD GETSTATUSBUT
	WSMETHOD PUTESTATUS

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cCPEDIDO                  AS string
	WSDATA   cGETSTATUSBUTRESULT       AS string
	WSDATA   cPUTESTATUSRESULT         AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSCNIESTAT
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.111010P-20120314] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSCNIESTAT
Return

WSMETHOD RESET WSCLIENT WSWSCNIESTAT
	::cCPEDIDO           := NIL 
	::cGETSTATUSBUTRESULT := NIL 
	::cPUTESTATUSRESULT  := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSCNIESTAT
Local oClone := WSWSCNIESTAT():New()
	oClone:_URL          := ::_URL 
	oClone:cCPEDIDO      := ::cCPEDIDO
	oClone:cGETSTATUSBUTRESULT := ::cGETSTATUSBUTRESULT
	oClone:cPUTESTATUSRESULT := ::cPUTESTATUSRESULT
Return oClone

// WSDL Method GETSTATUSBUT of Service WSWSCNIESTAT

WSMETHOD GETSTATUSBUT WSSEND cCPEDIDO WSRECEIVE cGETSTATUSBUTRESULT WSCLIENT WSWSCNIESTAT
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETSTATUSBUT xmlns="http://ensi-herp02.sistema-cni.org.br:8184/">'
cSoap += WSSoapValue("CPEDIDO", ::cCPEDIDO, cCPEDIDO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETSTATUSBUT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ensi-herp02.sistema-cni.org.br:8184/GETSTATUSBUT",; 
	"DOCUMENT","http://ensi-herp02.sistema-cni.org.br:8184/",,"1.031217",; 
	"http://ensi-herp02.sistema-cni.org.br:8184/WSCNIESTAT.apw")

::Init()
::cGETSTATUSBUTRESULT :=  WSAdvValue( oXmlRet,"_GETSTATUSBUTRESPONSE:_GETSTATUSBUTRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUTESTATUS of Service WSWSCNIESTAT

WSMETHOD PUTESTATUS WSSEND cCPEDIDO WSRECEIVE cPUTESTATUSRESULT WSCLIENT WSWSCNIESTAT
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUTESTATUS xmlns="http://ensi-herp02.sistema-cni.org.br:8184/">'
cSoap += WSSoapValue("CPEDIDO", ::cCPEDIDO, cCPEDIDO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</PUTESTATUS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ensi-herp02.sistema-cni.org.br:8184/PUTESTATUS",; 
	"DOCUMENT","http://ensi-herp02.sistema-cni.org.br:8184/",,"1.031217",; 
	"http://ensi-herp02.sistema-cni.org.br:8184/WSCNIESTAT.apw")

::Init()
::cPUTESTATUSRESULT  :=  WSAdvValue( oXmlRet,"_PUTESTATUSRESPONSE:_PUTESTATUSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



