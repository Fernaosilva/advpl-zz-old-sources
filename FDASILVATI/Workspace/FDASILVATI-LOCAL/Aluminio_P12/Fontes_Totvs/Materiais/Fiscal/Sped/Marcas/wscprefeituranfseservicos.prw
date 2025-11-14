#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"


/* ===============================================================================
WSDL Location    https://bhisshomologa.pbh.gov.br/bhiss-ws/nfse?wsdl
Gerado em        10/13/09 11:09:57
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _JNPHGYO ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNfseWSServiceABRASF
------------------------------------------------------------------------------- */

WSCLIENT WSNfseWSServiceABRASF

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CancelarNfse
	WSMETHOD ConsultarLoteRps
	WSMETHOD ConsultarNfse
	WSMETHOD ConsultarNfsePorRps
	WSMETHOD ConsultarSituacaoLoteRps
	WSMETHOD RecepcionarLoteRps
	WSMETHOD GerarNfse

	WSDATA   _URL                      AS String
	WSDATA   cnfseCabecMsg             AS string
	WSDATA   cnfseDadosMsg             AS string
	WSDATA   coutputXML                AS string
	
	/*Atributos de controle do certificado de comunicação SSL
	utilizado pelo server.(Controle do binário)*/
    WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL    	

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNfseWSServiceABRASF
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090626] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNfseWSServiceABRASF
Return

WSMETHOD RESET WSCLIENT WSNfseWSServiceABRASF
	::cnfseCabecMsg      := NIL 
	::cnfseDadosMsg      := NIL 
	::coutputXML         := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNfseWSServiceABRASF
Local oClone := WSNfseWSServiceABRASF():New()
	oClone:_URL          := ::_URL 
	oClone:cnfseCabecMsg := ::cnfseCabecMsg
	oClone:cnfseDadosMsg := ::cnfseDadosMsg
	oClone:coutputXML    := ::coutputXML
Return oClone

// WSDL Method CancelarNfse of Service WSNfseWSServiceABRASF

WSMETHOD CancelarNfse WSSEND cnfseCabecMsg,cnfseDadosMsg WSRECEIVE coutputXML WSCLIENT WSNfseWSServiceABRASF
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "I"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ns2:CancelarNfseRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
cSoap += WSSoapValue("nfseCabecMsg", ::cnfseCabecMsg, cnfseCabecMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nfseDadosMsg", ::cnfseDadosMsg, cnfseDadosMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ns2:CancelarNfseRequest>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ws.bhiss.pbh.gov.br/CancelarNfse",; 
	"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
	"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")

::Init()
::coutputXML         :=  WSAdvValue( oXmlRet,"_NS2_CANCELARNFSERESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarLoteRps of Service WSNfseWSServiceABRASF

WSMETHOD ConsultarLoteRps WSSEND cnfseCabecMsg,cnfseDadosMsg WSRECEIVE coutputXML WSCLIENT WSNfseWSServiceABRASF
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "J"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ns2:ConsultarLoteRpsRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
cSoap += WSSoapValue("nfseCabecMsg", ::cnfseCabecMsg, cnfseCabecMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nfseDadosMsg", ::cnfseDadosMsg, cnfseDadosMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ns2:ConsultarLoteRpsRequest>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ws.bhiss.pbh.gov.br/ConsultarLoteRps",; 
	"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
	"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")

::Init()
::coutputXML         :=  WSAdvValue( oXmlRet,"_NS2_CONSULTARLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarNfse of Service WSNfseWSServiceABRASF

WSMETHOD ConsultarNfse WSSEND cnfseCabecMsg,cnfseDadosMsg WSRECEIVE coutputXML WSCLIENT WSNfseWSServiceABRASF
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "K"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ns2:ConsultarNfseRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
cSoap += WSSoapValue("nfseCabecMsg", ::cnfseCabecMsg, cnfseCabecMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nfseDadosMsg", ::cnfseDadosMsg, cnfseDadosMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ns2:ConsultarNfseRequest>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ws.bhiss.pbh.gov.br/ConsultarNfse",; 
	"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
	"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")

::Init()
::coutputXML         :=  WSAdvValue( oXmlRet,"_OUTPUT:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarNfsePorRps of Service WSNfseWSServiceABRASF

WSMETHOD ConsultarNfsePorRps WSSEND cnfseCabecMsg,cnfseDadosMsg WSRECEIVE coutputXML WSCLIENT WSNfseWSServiceABRASF
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "L"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ns2:ConsultarNfsePorRpsRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
cSoap += WSSoapValue("nfseCabecMsg", ::cnfseCabecMsg, cnfseCabecMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nfseDadosMsg", ::cnfseDadosMsg, cnfseDadosMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ns2:ConsultarNfsePorRpsRequest>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ws.bhiss.pbh.gov.br/ConsultarNfsePorRps",; 
	"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
	"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")

::Init()
::coutputXML         :=  WSAdvValue( oXmlRet,"_NS2_CONSULTARNFSEPORRPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConsultarSituacaoLoteRps of Service WSNfseWSServiceABRASF

WSMETHOD ConsultarSituacaoLoteRps WSSEND cnfseCabecMsg,cnfseDadosMsg WSRECEIVE coutputXML WSCLIENT WSNfseWSServiceABRASF
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "M"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ns2:ConsultarSituacaoLoteRpsRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
cSoap += WSSoapValue("nfseCabecMsg", ::cnfseCabecMsg, cnfseCabecMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nfseDadosMsg", ::cnfseDadosMsg, cnfseDadosMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ns2:ConsultarSituacaoLoteRpsRequest>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ws.bhiss.pbh.gov.br/ConsultarSituacaoLoteRps",; 
	"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
	"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")

::Init()
::coutputXML         :=  WSAdvValue( oXmlRet,"_NS2_CONSULTARSITUACAOLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method RecepcionarLoteRps of Service WSNfseWSServiceABRASF

WSMETHOD RecepcionarLoteRps WSSEND cnfseCabecMsg,cnfseDadosMsg WSRECEIVE coutputXML WSCLIENT WSNfseWSServiceABRASF
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "N"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ns2:RecepcionarLoteRpsRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
cSoap += WSSoapValue("nfseCabecMsg", ::cnfseCabecMsg, cnfseCabecMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nfseDadosMsg", ::cnfseDadosMsg, cnfseDadosMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ns2:RecepcionarLoteRpsRequest>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ws.bhiss.pbh.gov.br/RecepcionarLoteRps",; 
	"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
	"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")

::Init()
::coutputXML         :=  WSAdvValue( oXmlRet,"_NS2_RECEPCIONARLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GerarNfse of Service WSNfseWSServiceABRASF

WSMETHOD GerarNfse WSSEND cnfseCabecMsg,cnfseDadosMsg WSRECEIVE coutputXML WSCLIENT WSNfseWSServiceABRASF
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "O"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<ns2:GerarNfseRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
cSoap += WSSoapValue("nfseCabecMsg", ::cnfseCabecMsg, cnfseCabecMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nfseDadosMsg", ::cnfseDadosMsg, cnfseDadosMsg , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ns2:GerarNfseRequest>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ws.bhiss.pbh.gov.br/GerarNfse",; 
	"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
	"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")

::Init()
::coutputXML         :=  WSAdvValue( oXmlRet,"_OUTPUT:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

