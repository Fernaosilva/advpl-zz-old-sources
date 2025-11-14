#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"


/* ===============================================================================
WSDL Location    http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx?wsdl
Gerado em        11/13/09 14:25:03
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _NSMONGZ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSServicos
------------------------------------------------------------------------------- */

WSCLIENT WSServicos

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD RecepcionarLoteRps
	WSMETHOD ConsultaSituacaoLoteRPS
	WSMETHOD ConsultarSituacaoLoteRPS
	WSMETHOD ConsultaNFSePorRPS
	WSMETHOD ConsultarNFSePorRPS
	WSMETHOD ConsultarLoteRps
	WSMETHOD ConsultarNfse
	WSMETHOD CancelarNfse

	WSDATA   _URL                      AS String
	WSDATA   cxml                      AS string
	WSDATA   cRecepcionarLoteRpsResult AS string
	WSDATA   cConsultaSituacaoLoteRPSResult AS string
	WSDATA   cConsultarSituacaoLoteRPSResult AS string
	WSDATA   cConsultaNFSePorRPSResult AS string
	WSDATA   cConsultarNFSePorRPSResult AS string
	WSDATA   cConsultarLoteRpsResult   AS string
	WSDATA   cConsultarNfseResult      AS string
	WSDATA   cCancelarNfseResult       AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSServicos
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090626] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSServicos
Return

WSMETHOD RESET WSCLIENT WSServicos
	::cxml               := NIL 
	::cRecepcionarLoteRpsResult := NIL 
	::cConsultaSituacaoLoteRPSResult := NIL 
	::cConsultarSituacaoLoteRPSResult := NIL 
	::cConsultaNFSePorRPSResult := NIL 
	::cConsultarNFSePorRPSResult := NIL 
	::cConsultarLoteRpsResult := NIL 
	::cConsultarNfseResult := NIL 
	::cCancelarNfseResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSServicos
Local oClone := WSServicos():New()
	oClone:_URL          := ::_URL 
	oClone:cxml          := ::cxml
	oClone:cRecepcionarLoteRpsResult := ::cRecepcionarLoteRpsResult
	oClone:cConsultaSituacaoLoteRPSResult := ::cConsultaSituacaoLoteRPSResult
	oClone:cConsultarSituacaoLoteRPSResult := ::cConsultarSituacaoLoteRPSResult
	oClone:cConsultaNFSePorRPSResult := ::cConsultaNFSePorRPSResult
	oClone:cConsultarNFSePorRPSResult := ::cConsultarNFSePorRPSResult
	oClone:cConsultarLoteRpsResult := ::cConsultarLoteRpsResult
	oClone:cConsultarNfseResult := ::cConsultarNfseResult
	oClone:cCancelarNfseResult := ::cCancelarNfseResult
Return oClone

// WSDL Method RecepcionarLoteRps of Service WSServicos

WSMETHOD RecepcionarLoteRps WSSEND cxml WSRECEIVE cRecepcionarLoteRpsResult WSCLIENT WSServicos
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "P"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<RecepcionarLoteRps xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("xml", ::cxml, cxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</RecepcionarLoteRps>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/RecepcionarLoteRps",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx")

::Init()
::cRecepcionarLoteRpsResult :=  WSAdvValue( oXmlRet,"_RECEPCIONARLOTERPSRESPONSE:_RECEPCIONARLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultaSituacaoLoteRPS of Service WSServicos

WSMETHOD ConsultaSituacaoLoteRPS WSSEND cxml WSRECEIVE cConsultaSituacaoLoteRPSResult WSCLIENT WSServicos
Local cSoap := "" , oXmlRet 
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "Q"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ConsultaSituacaoLoteRPS xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("xml", ::cxml, cxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ConsultaSituacaoLoteRPS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/ConsultaSituacaoLoteRPS",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx")

::Init()
::cConsultaSituacaoLoteRPSResult :=  WSAdvValue( oXmlRet,"_CONSULTASITUACAOLOTERPSRESPONSE:_CONSULTASITUACAOLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarSituacaoLoteRPS of Service WSServicos

WSMETHOD ConsultarSituacaoLoteRPS WSSEND cxml WSRECEIVE cConsultarSituacaoLoteRPSResult WSCLIENT WSServicos
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "Q"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ConsultarSituacaoLoteRPS xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("xml", ::cxml, cxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ConsultarSituacaoLoteRPS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/ConsultarSituacaoLoteRPS",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx")

::Init()
::cConsultarSituacaoLoteRPSResult :=  WSAdvValue( oXmlRet,"_CONSULTARSITUACAOLOTERPSRESPONSE:_CONSULTARSITUACAOLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultaNFSePorRPS of Service WSServicos

WSMETHOD ConsultaNFSePorRPS WSSEND cxml WSRECEIVE cConsultaNFSePorRPSResult WSCLIENT WSServicos
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "R"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ConsultaNFSePorRPS xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("xml", ::cxml, cxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ConsultaNFSePorRPS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/ConsultaNFSePorRPS",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx")

::Init()
::cConsultaNFSePorRPSResult :=  WSAdvValue( oXmlRet,"_CONSULTANFSEPORRPSRESPONSE:_CONSULTANFSEPORRPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarNFSePorRPS of Service WSServicos

WSMETHOD ConsultarNFSePorRPS WSSEND cxml WSRECEIVE cConsultarNFSePorRPSResult WSCLIENT WSServicos
Local cSoap := "" , oXmlRet 
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "R"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ConsultarNFSePorRPS xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("xml", ::cxml, cxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ConsultarNFSePorRPS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/ConsultarNFSePorRPS",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx")

::Init()
::cConsultarNFSePorRPSResult :=  WSAdvValue( oXmlRet,"_CONSULTARNFSEPORRPSRESPONSE:_CONSULTARNFSEPORRPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarLoteRps of Service WSServicos

WSMETHOD ConsultarLoteRps WSSEND cxml WSRECEIVE cConsultarLoteRpsResult WSCLIENT WSServicos
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "S"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ConsultarLoteRps xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("xml", ::cxml, cxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ConsultarLoteRps>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/ConsultarLoteRps",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx")

::Init()
::cConsultarLoteRpsResult :=  WSAdvValue( oXmlRet,"_CONSULTARLOTERPSRESPONSE:_CONSULTARLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarNfse of Service WSServicos

WSMETHOD ConsultarNfse WSSEND cxml WSRECEIVE cConsultarNfseResult WSCLIENT WSServicos
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "T"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ConsultarNfse xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("xml", ::cxml, cxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ConsultarNfse>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/ConsultarNfse",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx")

::Init()
::cConsultarNfseResult :=  WSAdvValue( oXmlRet,"_CONSULTARNFSERESPONSE:_CONSULTARNFSERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CancelarNfse of Service WSServicos

WSMETHOD CancelarNfse WSSEND cxml WSRECEIVE cCancelarNfseResult WSCLIENT WSServicos
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "U"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<CancelarNfse xmlns="http://www.issnetonline.com.br/webservice/nfd">'
cSoap += WSSoapValue("xml", ::cxml, cxml , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CancelarNfse>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.issnetonline.com.br/webservice/nfd/CancelarNfse",; 
	"DOCUMENT","http://www.issnetonline.com.br/webservice/nfd",,,; 
	"http://www.issnetonline.com.br/webserviceabrasf/homologacao/servicos.asmx")

::Init()
::cCancelarNfseResult :=  WSAdvValue( oXmlRet,"_CANCELARNFSERESPONSE:_CANCELARNFSERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

