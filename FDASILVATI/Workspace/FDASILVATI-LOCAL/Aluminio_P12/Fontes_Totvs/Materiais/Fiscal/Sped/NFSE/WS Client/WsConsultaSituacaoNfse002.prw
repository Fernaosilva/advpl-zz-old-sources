#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    https://nfse.sefaz.salvador.ba.gov.br/ConsultaSituacaoNfse/ConsultaSituacaoNfse.svc?wsdl
Gerado em        02/12/10 11:03:11
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _BBXVLQU ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSConsultaSituacaoNfse
------------------------------------------------------------------------------- */

WSCLIENT WSConsultaSituacaoNfse002

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ConsultarSituacaoNfse

	WSDATA   _URL                      AS String
	WSDATA   cconsultaXml              AS string
	WSDATA   cConsultarSituacaoNfseResult AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSConsultaSituacaoNfse002
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20091104] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSConsultaSituacaoNfse002
Return

WSMETHOD RESET WSCLIENT WSConsultaSituacaoNfse002
	::cconsultaXml       := NIL 
	::cConsultarSituacaoNfseResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSConsultaSituacaoNfse002
Local oClone := WSConsultaSituacaoNfse002():New()                  
	oClone:_URL          := ::_URL 
	oClone:cconsultaXml  := ::cconsultaXml
	oClone:cConsultarSituacaoNfseResult := ::cConsultarSituacaoNfseResult
Return oClone

// WSDL Method ConsultarSituacaoNfse of Service WSConsultaSituacaoNfse002

WSMETHOD ConsultarSituacaoNfse WSSEND cconsultaXml WSRECEIVE cConsultarSituacaoNfseResult WSCLIENT WSConsultaSituacaoNfse002
Local cSoap := "" , oXmlRet
            
BEGIN WSMETHOD

Do Case
	Case  "salvador" $ Self:_URL 
		cSoap += '<ConsultarSituacaoNfse xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("consultaXml", ::cconsultaXml, cconsultaXml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarSituacaoNfse>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/IConsultaSituacaoNfse/ConsultarSituacaoNfse",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://nfse.sefaz.salvador.ba.gov.br/ConsultaSituacaoNfse/ConsultaSituacaoNfse.svc")
		
		::Init()
		::cConsultarSituacaoNfseResult :=  WSAdvValue( oXmlRet,"_CONSULTARSITUACAONFSERESPONSE:_CONSULTARSITUACAONFSERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
	OtherWise                                   		
		cSoap += '<ConsultarSituacaoLoteRps xmlns="http://www.e-governeapps2.com.br/">'
		cSoap += ::cconsultaXml
		cSoap += "</ConsultarSituacaoLoteRps>"
		
		oXmlRet := SvcSoapCall(Self,cSoap,;                       
			"http://www.e-governeapps2.com.br/ConsultarSituacaoLoteRps",; 
			"DOCUMENT","http://www.e-governeapps2.com.br/",,,; 
			"https://200.189.192.82/pilotonota_webservice/nfsews.asmx")
		
		::Init()
		::cConsultarSituacaoNfseResult :=  XMLSaveStr(WSAdvValue(oXmlRet,"_CONSULTARSITUACAOLOTERPSRESPONSE:_CONSULTARSITUACAOLOTERPSRESULT","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.) 		
EndCase															

END WSMETHOD

oXmlRet := NIL
Return .T.