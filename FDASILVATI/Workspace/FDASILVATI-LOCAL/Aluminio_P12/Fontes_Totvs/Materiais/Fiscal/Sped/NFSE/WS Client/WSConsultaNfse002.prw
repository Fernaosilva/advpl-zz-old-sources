#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    https://nfse.sefaz.salvador.ba.gov.br/ConsultaNfse/ConsultaNfse.svc?wsdl
Gerado em        02/12/10 10:57:44
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _DTRXPJM ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSConsultaNfse
------------------------------------------------------------------------------- */

WSCLIENT WSConsultaNfse002

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ConsultarNfse

	WSDATA   _URL                      AS String
	WSDATA   cconsultaxml              AS string
	WSDATA   cConsultarNfseResult      AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSConsultaNfse002
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20091104] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSConsultaNfse002
Return

WSMETHOD RESET WSCLIENT WSConsultaNfse002
	::cconsultaxml       := NIL 
	::cConsultarNfseResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSConsultaNfse002
Local oClone := WSConsultaNfse002():New()
	oClone:_URL          := ::_URL 
	oClone:cconsultaxml  := ::cconsultaxml
	oClone:cConsultarNfseResult := ::cConsultarNfseResult
Return oClone

// WSDL Method ConsultarNfse of Service WSConsultaNfse002

WSMETHOD ConsultarNfse WSSEND cconsultaxml WSRECEIVE cConsultarNfseResult WSCLIENT WSConsultaNfse002
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ConsultarNfse xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("consultaxml", ::cconsultaxml, cconsultaxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ConsultarNfse>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IConsultaNfse/ConsultarNfse",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"https://nfse.sefaz.salvador.ba.gov.br/ConsultaNfse/ConsultaNfse.svc")

::Init()
::cConsultarNfseResult :=  WSAdvValue( oXmlRet,"_CONSULTARNFSERESPONSE:_CONSULTARNFSERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.