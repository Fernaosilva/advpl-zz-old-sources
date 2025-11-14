#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://www.issnetonline.com.br/webservice/wssaida.asmx?WSDL
Gerado em        05/21/09 14:32:45
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _CQETOPZ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWsSaida
------------------------------------------------------------------------------- */

WSCLIENT WSWsSaida

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD NfdSaida

	WSDATA   _URL                      AS String
	WSDATA   ccpfUsuario               AS string
	WSDATA   chashSenha                AS string
	WSDATA   cinscricaoMunicipal       AS string
	WSDATA   crecibo                   AS string
	WSDATA   cNfdSaidaResult           AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWsSaida
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080806P-20090121] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWsSaida
Return

WSMETHOD RESET WSCLIENT WSWsSaida
	::ccpfUsuario        := NIL 
	::chashSenha         := NIL 
	::cinscricaoMunicipal := NIL 
	::crecibo            := NIL 
	::cNfdSaidaResult    := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWsSaida
Local oClone := WSWsSaida():New()
	oClone:_URL          := ::_URL 
	oClone:ccpfUsuario   := ::ccpfUsuario
	oClone:chashSenha    := ::chashSenha
	oClone:cinscricaoMunicipal := ::cinscricaoMunicipal
	oClone:crecibo       := ::crecibo
	oClone:cNfdSaidaResult := ::cNfdSaidaResult
Return oClone

// WSDL Method NfdSaida of Service WSWsSaida

WSMETHOD NfdSaida WSSEND ccpfUsuario,chashSenha,cinscricaoMunicipal,crecibo WSRECEIVE cNfdSaidaResult WSCLIENT WSWsSaida
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<NfdSaida xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("cpfUsuario", ::ccpfUsuario, ccpfUsuario , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("hashSenha", ::chashSenha, chashSenha , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("inscricaoMunicipal", ::cinscricaoMunicipal, cinscricaoMunicipal , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("recibo", ::crecibo, crecibo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</NfdSaida>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/NfdSaida",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webservice/wssaida.asmx")

::Init()
::cNfdSaidaResult    :=  WSAdvValue( oXmlRet,"_NFDSAIDARESPONSE:_NFDSAIDARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



