#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.103.194:8080/INTEGRACAOJURIDICA.apw?WSDL
Gerado em        08/08/12 16:37:52
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.111215
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _XCKGMML ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSINTEGRACAOJURIDICA
------------------------------------------------------------------------------- */

WSCLIENT WSINTEGRACAOJURIDICA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ANDAMENTO
	WSMETHOD DESPESA
	WSMETHOD FOLLOW_UP
	WSMETHOD GARANTIA
	WSMETHOD PROCESSO
	WSMETHOD VALORES

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cCXML                     AS string
	WSDATA   cANDAMENTORESULT          AS string
	WSDATA   cDESPESARESULT            AS string
	WSDATA   cFOLLOW_UPRESULT          AS string
	WSDATA   cGARANTIARESULT           AS string
	WSDATA   cPROCESSORESULT           AS string
	WSDATA   cVALORESRESULT            AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSINTEGRACAOJURIDICA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120529] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSINTEGRACAOJURIDICA
Return

WSMETHOD RESET WSCLIENT WSINTEGRACAOJURIDICA
	::cCXML              := NIL 
	::cANDAMENTORESULT   := NIL 
	::cDESPESARESULT     := NIL 
	::cFOLLOW_UPRESULT   := NIL 
	::cGARANTIARESULT    := NIL 
	::cPROCESSORESULT    := NIL 
	::cVALORESRESULT     := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSINTEGRACAOJURIDICA
Local oClone := WSINTEGRACAOJURIDICA():New()
	oClone:_URL          := ::_URL 
	oClone:cCXML         := ::cCXML
	oClone:cANDAMENTORESULT := ::cANDAMENTORESULT
	oClone:cDESPESARESULT := ::cDESPESARESULT
	oClone:cFOLLOW_UPRESULT := ::cFOLLOW_UPRESULT
	oClone:cGARANTIARESULT := ::cGARANTIARESULT
	oClone:cPROCESSORESULT := ::cPROCESSORESULT
	oClone:cVALORESRESULT := ::cVALORESRESULT
Return oClone

// WSDL Method ANDAMENTO of Service WSINTEGRACAOJURIDICA

WSMETHOD ANDAMENTO WSSEND cCXML WSRECEIVE cANDAMENTORESULT WSCLIENT WSINTEGRACAOJURIDICA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ANDAMENTO xmlns="http://172.16.103.194:8080/">'
cSoap += WSSoapValue("CXML", ::cCXML, cCXML , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ANDAMENTO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.103.194:8080/ANDAMENTO",; 
	"DOCUMENT","http://172.16.103.194:8080/",,"1.031217",; 
	"http://172.16.103.194:8080/INTEGRACAOJURIDICA.apw")

::Init()
::cANDAMENTORESULT   :=  WSAdvValue( oXmlRet,"_ANDAMENTORESPONSE:_ANDAMENTORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method DESPESA of Service WSINTEGRACAOJURIDICA

WSMETHOD DESPESA WSSEND cCXML WSRECEIVE cDESPESARESULT WSCLIENT WSINTEGRACAOJURIDICA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DESPESA xmlns="http://172.16.103.194:8080/">'
cSoap += WSSoapValue("CXML", ::cCXML, cCXML , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DESPESA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.103.194:8080/DESPESA",; 
	"DOCUMENT","http://172.16.103.194:8080/",,"1.031217",; 
	"http://172.16.103.194:8080/INTEGRACAOJURIDICA.apw")

::Init()
::cDESPESARESULT     :=  WSAdvValue( oXmlRet,"_DESPESARESPONSE:_DESPESARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FOLLOW_UP of Service WSINTEGRACAOJURIDICA

WSMETHOD FOLLOW_UP WSSEND cCXML WSRECEIVE cFOLLOW_UPRESULT WSCLIENT WSINTEGRACAOJURIDICA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FOLLOW_UP xmlns="http://172.16.103.194:8080/">'
cSoap += WSSoapValue("CXML", ::cCXML, cCXML , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</FOLLOW_UP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.103.194:8080/FOLLOW_UP",; 
	"DOCUMENT","http://172.16.103.194:8080/",,"1.031217",; 
	"http://172.16.103.194:8080/INTEGRACAOJURIDICA.apw")

::Init()
::cFOLLOW_UPRESULT   :=  WSAdvValue( oXmlRet,"_FOLLOW_UPRESPONSE:_FOLLOW_UPRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GARANTIA of Service WSINTEGRACAOJURIDICA

WSMETHOD GARANTIA WSSEND cCXML WSRECEIVE cGARANTIARESULT WSCLIENT WSINTEGRACAOJURIDICA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GARANTIA xmlns="http://172.16.103.194:8080/">'
cSoap += WSSoapValue("CXML", ::cCXML, cCXML , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GARANTIA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.103.194:8080/GARANTIA",; 
	"DOCUMENT","http://172.16.103.194:8080/",,"1.031217",; 
	"http://172.16.103.194:8080/INTEGRACAOJURIDICA.apw")

::Init()
::cGARANTIARESULT    :=  WSAdvValue( oXmlRet,"_GARANTIARESPONSE:_GARANTIARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PROCESSO of Service WSINTEGRACAOJURIDICA

WSMETHOD PROCESSO WSSEND cCXML WSRECEIVE cPROCESSORESULT WSCLIENT WSINTEGRACAOJURIDICA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PROCESSO xmlns="http://172.16.103.194:8080/">'
cSoap += WSSoapValue("CXML", ::cCXML, cCXML , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</PROCESSO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.103.194:8080/PROCESSO",; 
	"DOCUMENT","http://172.16.103.194:8080/",,"1.031217",; 
	"http://172.16.103.194:8080/INTEGRACAOJURIDICA.apw")

::Init()
::cPROCESSORESULT    :=  WSAdvValue( oXmlRet,"_PROCESSORESPONSE:_PROCESSORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method VALORES of Service WSINTEGRACAOJURIDICA

WSMETHOD VALORES WSSEND cCXML WSRECEIVE cVALORESRESULT WSCLIENT WSINTEGRACAOJURIDICA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<VALORES xmlns="http://172.16.103.194:8080/">'
cSoap += WSSoapValue("CXML", ::cCXML, cCXML , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</VALORES>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.103.194:8080/VALORES",; 
	"DOCUMENT","http://172.16.103.194:8080/",,"1.031217",; 
	"http://172.16.103.194:8080/INTEGRACAOJURIDICA.apw")

::Init()
::cVALORESRESULT     :=  WSAdvValue( oXmlRet,"_VALORESRESPONSE:_VALORESRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.