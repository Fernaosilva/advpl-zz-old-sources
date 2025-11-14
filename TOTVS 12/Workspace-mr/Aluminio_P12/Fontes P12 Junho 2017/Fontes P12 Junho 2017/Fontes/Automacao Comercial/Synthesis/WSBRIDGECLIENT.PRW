#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://spod2836:8080/bridge-server-soap/services/bcservice?wsdl
Generado en        06/03/14 16:29:02
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _BVEVDJY ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSBridge
------------------------------------------------------------------------------- */

WSCLIENT WSBridge

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD execute

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cservice                  AS string
	WSDATA   crequest                  AS string
	WSDATA   creturn                   AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSBridge
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSBridge
Return

WSMETHOD RESET WSCLIENT WSBridge
	::cservice           := NIL 
	::crequest           := NIL 
	::creturn            := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSBridge
Local oClone := WSBridge():New()
	oClone:_URL          := ::_URL 
	oClone:cservice      := ::cservice
	oClone:crequest      := ::crequest
	oClone:creturn       := ::creturn
Return oClone

// WSDL Method execute of Service WSBridge

WSMETHOD execute WSSEND cservice,crequest WSRECEIVE creturn WSCLIENT WSBridge
Local cSoap := "" , oXmlRet
Local aHeadOut	:= {}

Local cPostResp := ""
Local cHeadRet	:= ""
Local nPosRet1	:= 0
Local nPosRet2	:= 0

BEGIN WSMETHOD

cSoap += '<soapenv:Envelope '
cSoap += 'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" '
cSoap += 'xmlns:ser="http://services.business.soap.bridge.synthesis.com/">'
cSoap += '<soapenv:Header>'
cSoap += ''
cSoap += '</soapenv:Header>'
cSoap += '<soapenv:Body>'
cSoap += '<ser:execute>'
cSoap +=  WSSoapValue("service", ::cservice, cservice , "string", .F. , .F., 0 , NIL, .F.) 
cSoap +=  WSSoapValue("request", ::crequest, crequest , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ser:execute>"
cSoap += '</soapenv:Body>'
cSoap += '</soapenv:Envelope>'

// Acrescenta Informações adicionais no Header da requisição
aadd(aHeadOut,'SOAPAction: ""')
aadd(aHeadOut,'Content-Type: text/xml;charset='+"utf-8")   
aadd(aHeadOut,'User-Agent: Jakarta Commons-HttpClient/3.1 Host: spod2836:8080 Content-Length: 1932')
//aadd(aHeadOut,'User-Agent: Jakarta Commons-HttpClient/3.1 Host: 190.193.97.234:8080 Content-Length: 1932')

cPostResp := HttpPost(::_URL,"",cSoap,30,aHeadOut,@cHeadRet)

cPostResp := StrTran(cPostResp,'&lt;','<')
cPostResp := StrTran(cPostResp,'&gt;','>')

//Busca inicio do retorno do Bridge
nPosRet1 := At("<bridgeCoreResponse>",cPostResp)
 
//Busca final do retorno do Bridge
nPosRet2 := At("</bridgeCoreResponse>",cPostResp) + Len("</bridgeCoreResponse>")
nPosRet2 := nPosRet2 - nPosRet1
  
::Init()

If nPosRet1 <> 0 .AND. nPosRet2 <> 0
	::creturn :=  SubStr(cPostResp,nPosRet1,nPosRet2)
Else
	::creturn :=  cPostResp
EndIf

END WSMETHOD

oXmlRet := NIL
Return .T.