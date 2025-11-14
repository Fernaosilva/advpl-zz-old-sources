#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://webservices.sef.sc.gov.br/wsDfeSiv/Recepcao.asmx?WSDL
Gerado em        09/22/17 10:23:45
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _LHKRFDF ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSRecepcao
------------------------------------------------------------------------------- */

WSCLIENT WSRecepcao

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD Consultar
	WSMETHOD Enviar
	WSMETHOD Validar

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cpRecibo                  AS string
	WSDATA   cConsultarResult          AS string
	WSDATA   cpXmlZipado               AS base64Binary
	WSDATA   cEnviarResult             AS string
	WSDATA   lpValidarPafEcfEEcf       AS boolean
	WSDATA   lpValidarAssinaturaDigital AS boolean
	WSDATA   cpXml                     AS string
	WSDATA   cValidarResult            AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSRecepcao
::Init()
If !ExistFunc("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20170816 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSRecepcao
Return

WSMETHOD RESET WSCLIENT WSRecepcao
	::cpRecibo           := NIL 
	::cConsultarResult   := NIL 
	::cpXmlZipado        := NIL 
	::cEnviarResult      := NIL 
	::lpValidarPafEcfEEcf := NIL 
	::lpValidarAssinaturaDigital := NIL 
	::cpXml              := NIL 
	::cValidarResult     := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSRecepcao
Local oClone := WSRecepcao():New()
	oClone:_URL          := ::_URL 
	oClone:cpRecibo      := ::cpRecibo
	oClone:cConsultarResult := ::cConsultarResult
	oClone:cpXmlZipado   := ::cpXmlZipado
	oClone:cEnviarResult := ::cEnviarResult
	oClone:lpValidarPafEcfEEcf := ::lpValidarPafEcfEEcf
	oClone:lpValidarAssinaturaDigital := ::lpValidarAssinaturaDigital
	oClone:cpXml         := ::cpXml
	oClone:cValidarResult := ::cValidarResult
Return oClone

// WSDL Method Consultar of Service WSRecepcao

WSMETHOD Consultar WSSEND cpRecibo WSRECEIVE cConsultarResult WSCLIENT WSRecepcao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<Consultar xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pRecibo", ::cpRecibo, cpRecibo , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</Consultar>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/Consultar",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://webservices.sef.sc.gov.br/wsDfeSiv/Recepcao.asmx")

::Init()
::cConsultarResult   :=  WSAdvValue( oXmlRet,"_CONSULTARRESPONSE:_CONSULTARRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Enviar of Service WSRecepcao

WSMETHOD Enviar WSSEND cpXmlZipado WSRECEIVE cEnviarResult WSCLIENT WSRecepcao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<Enviar xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pXmlZipado", ::cpXmlZipado, cpXmlZipado , "base64Binary", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</Enviar>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/Enviar",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://webservices.sef.sc.gov.br/wsDfeSiv/Recepcao.asmx")

::Init()
::cEnviarResult      :=  WSAdvValue( oXmlRet,"_ENVIARRESPONSE:_ENVIARRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Validar of Service WSRecepcao

WSMETHOD Validar WSSEND lpValidarPafEcfEEcf,lpValidarAssinaturaDigital,cpXml WSRECEIVE cValidarResult WSCLIENT WSRecepcao
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<Validar xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pValidarPafEcfEEcf", ::lpValidarPafEcfEEcf, lpValidarPafEcfEEcf , "boolean", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("pValidarAssinaturaDigital", ::lpValidarAssinaturaDigital, lpValidarAssinaturaDigital , "boolean", .T. , .F., 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("pXml", ::cpXml, cpXml , "string", .F. , .F., 0 , NIL, .F.,.F.) 
cSoap += "</Validar>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/Validar",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://webservices.sef.sc.gov.br/wsDfeSiv/Recepcao.asmx")

::Init()
::cValidarResult     :=  WSAdvValue( oXmlRet,"_VALIDARRESPONSE:_VALIDARRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.