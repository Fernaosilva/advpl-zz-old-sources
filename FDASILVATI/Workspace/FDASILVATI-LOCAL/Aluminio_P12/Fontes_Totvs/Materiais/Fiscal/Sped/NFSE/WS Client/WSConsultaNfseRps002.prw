#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    https://nfse.sefaz.salvador.ba.gov.br/ConsultaNfseRPS/ConsultaNfseRPS.svc?wsdl
Gerado em        02/12/10 11:00:22
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _FJIGRLS ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSConsultaNfseRPS
------------------------------------------------------------------------------- */

WSCLIENT WSConsultaNfseRPS002

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ConsultarNfseRPS

	WSDATA   _URL                      AS String
	WSDATA   cconsultaxml              AS string
	WSDATA   cConsultarNfseRPSResult   AS string
	WSDATA   ccabec                    AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSConsultaNfseRPS002
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20091104] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSConsultaNfseRPS002
Return

WSMETHOD RESET WSCLIENT WSConsultaNfseRPS002
	::cconsultaxml       := NIL 
	::cConsultarNfseRPSResult := NIL 
	::ccabec             := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSConsultaNfseRPS002
Local oClone := WSConsultaNfseRPS002():New()
	oClone:_URL          := ::_URL 
	oClone:cconsultaxml  := ::cconsultaxml
	oClone:cConsultarNfseRPSResult := ::cConsultarNfseRPSResult
	oClone:ccabec         := ::ccabec
Return oClone

// WSDL Method ConsultarNfseRPS of Service WSConsultaNfseRPS002

WSMETHOD ConsultarNfseRPS WSSEND cconsultaxml,ccabec WSRECEIVE cConsultarNfseRPSResult WSCLIENT WSConsultaNfseRPS002
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

Do Case
	Case "salvador" $ Self:_URL   
		cSoap += '<ConsultarNfseRPS xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("consultaxml", ::cconsultaxml, cconsultaxml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarNfseRPS>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/IConsultaNfseRPS/ConsultarNfseRPS",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://nfse.sefaz.salvador.ba.gov.br/ConsultaNfseRPS/ConsultaNfseRPS.svc")
		
		::Init()
		::cConsultarNfseRPSResult :=  WSAdvValue( oXmlRet,"_CONSULTARNFSERPSRESPONSE:_CONSULTARNFSERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

	Case "ginfes" $ Self:_URL
	
		cSoap += '<q1:ConsultarNfsePorRpsV3 xmlns:q1="http://homologacao.ginfes.com.br">'
		cSoap += WSSoapValue("arg0", ::ccabec, ccabec , "string", .T. , .T. , 0 , NIL, .F.) 
		cSoap += WSSoapValue("arg1", ::cconsultaxml, cconsultaxml , "string", .T. , .T. , 0 , NIL, .F.) 
		cSoap += "</q1:ConsultarNfsePorRpsV3>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"",; 
			"RPCX","http://homologacao.ginfes.com.br",,,; 
			"https://homologacao.ginfes.com.br//ServiceGinfesImpl")
		
		::Init()
		::cConsultarNfseRPSResult        :=  WSAdvValue( oXmlRet,"_RETURN","string",NIL,NIL,NIL,"S",NIL,NIL)
	
	Case "mgjoaomonlevade" $ Self:_URL  .Or. "Uberaba" $ Self:_URL
	
		cSoap += '<ConsultarNfsePorRps xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("cabec", ::ccabec, ccabec , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("msg", ::cconsultaxml, cconsultaxml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarNfsePorRps>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/INfseServices/ConsultarNfsePorRps",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://www1.webiss.com.br/Uberaba_wsNFSe_homolog/NfseServices.svc")
		
		::Init()
		::cConsultarNfseRPSResult :=  WSAdvValue( oXmlRet,"_CONSULTARNFSEPORRPSRESPONSE:_CONSULTARNFSEPORRPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL)		 	
		
	Case "notacarioca" $ Self:_URL   //RJ-Rio de Janeiro	
		cSoap += '<ConsultarNfsePorRpsRequest xmlns="http://notacarioca.rio.gov.br/">'
		cSoap += WSSoapValue("inputXML", ::cconsultaxml, cconsultaxml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarNfsePorRpsRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://notacarioca.rio.gov.br/ConsultarNfsePorRps",; 
			"DOCUMENT","http://notacarioca.rio.gov.br/",,,; 
			"https://homologacao.notacarioca.rio.gov.br/WSNacional/nfse.asmx")

		::Init()
		::cConsultarNfseRPSResult         :=  WSAdvValue( oXmlRet,"_CONSULTARNFSEPORRPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
				
	OtherWise
		cSoap += '<ConsultarNfsePorRps xmlns="http://www.e-governeapps2.com.br/">'
		cSoap += ::cconsultaxml
		cSoap += "</ConsultarNfsePorRps>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.e-governeapps2.com.br/ConsultarNfsePorRps"	,; 
			"DOCUMENT","http://www.e-governeapps2.com.br/",,,; 
			"https://200.189.192.82/pilotonota_webservice/nfsews.asmx")
		
		::Init()
		::cConsultarNfseRPSResult :=  Upper(XMLSaveStr(WSAdvValue(oXmlRet,"_CONSULTARNFSEPORRPSRESPONSE:_CONSULTARNFSEPORRPSRESULT","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.))	
EndCase
END WSMETHOD

oXmlRet := NIL
Return .T.
