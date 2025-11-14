#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    https://nfsehml.sefaz.salvador.ba.gov.br/ConsultaSituacaoLoteRPS/ConsultaSituacaoLoteRPS.svc?wsdl
Gerado em        03/25/10 15:16:47
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _FOZVGEV ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSConsultaSituacaoLoteRPS
------------------------------------------------------------------------------- */

WSCLIENT WSConsultaSituacaoLoteRPS002

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ConsultarSituacaoLoteRPS

	WSDATA   _URL                      AS String
	WSDATA   cloteXML                  AS string
	WSDATA   cConsultarSituacaoLoteRPSResult AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSConsultaSituacaoLoteRPS002
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20100315] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSConsultaSituacaoLoteRPS002
Return

WSMETHOD RESET WSCLIENT WSConsultaSituacaoLoteRPS002
	::cloteXML           := NIL 
	::cConsultarSituacaoLoteRPSResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSConsultaSituacaoLoteRPS002
Local oClone := WSConsultaSituacaoLoteRPS002():New()
	oClone:_URL          := ::_URL 
	oClone:cloteXML      := ::cloteXML
	oClone:cConsultarSituacaoLoteRPSResult := ::cConsultarSituacaoLoteRPSResult
Return oClone

// WSDL Method ConsultarSituacaoLoteRPS of Service WSConsultaSituacaoLoteRPS002

WSMETHOD ConsultarSituacaoLoteRPS WSSEND cloteXML WSRECEIVE cConsultarSituacaoLoteRPSResult WSCLIENT WSConsultaSituacaoLoteRPS002
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

Do Case
	Case  "salvador" $ Self:_URL 
		cSoap += '<ConsultarSituacaoLoteRPS xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("loteXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarSituacaoLoteRPS>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/IConsultaSituacaoLoteRPS/ConsultarSituacaoLoteRPS",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://nfsehml.sefaz.salvador.ba.gov.br/ConsultaSituacaoLoteRPS/ConsultaSituacaoLoteRPS.svc")
		
		::Init()
		::cConsultarSituacaoLoteRPSResult :=  WSAdvValue( oXmlRet,"_CONSULTARSITUACAOLOTERPSRESPONSE:_CONSULTARSITUACAOLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
	OtherWise                                   		
		cSoap += '<ConsultarSituacaoLoteRps xmlns="http://www.e-governeapps2.com.br/">'
		cSoap += ::cloteXML
		cSoap += "</ConsultarSituacaoLoteRps>"
		                                                    		
		oXmlRet := SvcSoapCall(Self,cSoap,;                       
			"http://www.e-governeapps2.com.br/ConsultarSituacaoLoteRps",; 
			"DOCUMENT","http://www.e-governeapps2.com.br/",,,; 
			"https://200.189.192.82/pilotonota_webservice/nfsews.asmx")
		
		::Init()
		::cConsultarSituacaoLoteRPSResult :=  XMLSaveStr(WSAdvValue(oXmlRet,"_CONSULTARSITUACAOLOTERPSRESPONSE:_CONSULTARSITUACAOLOTERPSRESULT","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.) 		
EndCase															

END WSMETHOD

oXmlRet := NIL
Return .T.