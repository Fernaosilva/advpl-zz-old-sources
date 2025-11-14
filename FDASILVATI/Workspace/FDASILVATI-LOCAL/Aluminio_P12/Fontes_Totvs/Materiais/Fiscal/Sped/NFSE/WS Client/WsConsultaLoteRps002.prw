#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    https://nfsehml.sefaz.salvador.ba.gov.br/ConsultaLoteRPS/ConsultaLoteRPS.svc?wsdl
Gerado em        03/22/10 09:02:53
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _LJQQNSO ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSConsultaLoteRPS
------------------------------------------------------------------------------- */

WSCLIENT WSConsultaLoteRPS002

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ConsultarLoteRPS

	WSDATA   _URL                      AS String
	WSDATA   cloteXML                  AS string
	WSDATA   ccabec                    AS string
	WSDATA   cmsg                      AS string
	WSDATA   cConsultarLoteRPSResult   AS string
	
	/*Atributos de controle do certificado de comunicação SSL
	utilizado pelo server.(Controle do binário)*/
    WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL 
	

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSConsultaLoteRPS002
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20091104] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSConsultaLoteRPS002
Return

WSMETHOD RESET WSCLIENT WSConsultaLoteRPS002
	::cloteXML           := NIL 
	::ccabec             := NIL 
	::cmsg               := NIL 
	::cConsultarLoteRPSResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSConsultaLoteRPS002
Local oClone := WSConsultaLoteRPS002():New()
	oClone:_URL          := ::_URL 
	oClone:cloteXML      := ::cloteXML
	oClone:ccabec        := ::ccabec
	oClone:cmsg          := ::cmsg
	oClone:cConsultarLoteRPSResult := ::cConsultarLoteRPSResult
Return oClone

// WSDL Method ConsultarLoteRPS of Service WSConsultaLoteRPS002

WSMETHOD ConsultarLoteRPS WSSEND cloteXML, ccabec, cmsg WSRECEIVE cConsultarLoteRPSResult WSCLIENT WSConsultaLoteRPS002
Local cSoap := "" , oXmlRet 
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "W"$cSave

WSDLSaveXML(lGrava)
             
BEGIN WSMETHOD                             
Do Case

	Case "salvador" $ Self:_URL 	

		cSoap += '<ConsultarLoteRPS xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("loteXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarLoteRPS>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/IConsultaLoteRPS/ConsultarLoteRPS",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://nfsehml.sefaz.salvador.ba.gov.br/ConsultaLoteRPS/ConsultaLoteRPS.svc")
		::Init()
		::cConsultarLoteRPSResult :=  WSAdvValue( oXmlRet,"_CONSULTARLOTERPSRESPONSE:_CONSULTARLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 		

	Case "mgjoaomonlevade" $ Self:_URL   .Or. "Uberaba" $ Self:_URL

		::cmsg  := ::cloteXML
		cmsg    := cloteXML
		
		cSoap += '<ConsultarLoteRps xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("cabec", ::ccabec, ccabec , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("msg", ::cmsg, cmsg , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarLoteRps>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/INfseServices/ConsultarLoteRps",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://www.webiss.com.br/mgjoaomonlevade_wsNFSe_homolog/NfseServices.svc")
		
		::Init()
		::cConsultarLoteRpsResult :=  WSAdvValue( oXmlRet,"_CONSULTARLOTERPSRESPONSE:_CONSULTARLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

	Case "ginfes" $ Self:_URL
		
  		cSoap += '<q1:ConsultarLoteRpsV3 xmlns:q1="http://homologacao.ginfes.com.br">'
		cSoap += WSSoapValue("arg0", ::ccabec, ccabec , "string", .T. , .T. , 0 , NIL, .F.) 
		cSoap += WSSoapValue("arg1", ::cloteXML, cloteXML , "string", .T. , .T. , 0 , NIL, .F.) 
		cSoap += "</q1:ConsultarLoteRpsV3>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"",; 
			"RPCX","http://homologacao.ginfes.com.br",,,; 
			"https://homologacao.ginfes.com.br//ServiceGinfesImpl")
		
		::Init()
		::cConsultarLoteRpsResult            :=  WSAdvValue( oXmlRet,"_RETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 
		
	Case "notacarioca" $ Self:_URL   //RJ-Rio de Janeiro	

		cSoap += '<ConsultarLoteRpsRequest xmlns="http://notacarioca.rio.gov.br/">'
		cSoap += WSSoapValue("inputXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarLoteRpsRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://notacarioca.rio.gov.br/ConsultarLoteRps",; 
			"DOCUMENT","http://notacarioca.rio.gov.br/",,,; 
			"https://homologacao.notacarioca.rio.gov.br/WSNacional/nfse.asmx")
		
		::Init()
		::cConsultarLoteRpsResult   :=  WSAdvValue( oXmlRet,"_CONSULTARLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

	Case "sp.gov.br" $ Self:_URL   //São Paulo (3550308)
	
		cSoap += '<ConsultaLoteRequest xmlns="http://www.prefeitura.sp.gov.br/nfe">'
		cSoap += WSSoapValue("VersaoSchema", 1, 1 , "int", .T. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("MensagemXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultaLoteRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.prefeitura.sp.gov.br/nfe/ws/consultaLote",; 
			"DOCUMENT","http://www.prefeitura.sp.gov.br/nfe",,,; 
			"https://nfe.prefeitura.sp.gov.br/ws/lotenfe.asmx")
		
		::Init()
		::cConsultarLoteRpsResult       :=  WSAdvValue( oXmlRet,"_CONSULTALOTERESPONSE:_RETORNOXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

	Case "recife.pe.gov.br" $ Self:_URL   //Recife (2611606)

		cSoap += '<ConsultaLoteRequest xmlns="http://www.recife.pe.gov.br/nfe">'
		cSoap += WSSoapValue("VersaoSchema", 2, 2 , "int", .T. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("MensagemXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultaLoteRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.recife.pe.gov.br/nfe/ws/consultaLote",; 
			"DOCUMENT","http://www.recife.pe.gov.br/nfe",,,; 
			"https://nfse.recife.pe.gov.br/ws/LoteNFe.asmx")
		
		::Init()
		::cConsultarLoteRpsResult        :=  WSAdvValue( oXmlRet,"_CONSULTALOTERESPONSE:_RETORNOXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 		
		
	Case "bhiss-ws" $ Self:_URL   //Belo Horizonte (3106200)
	
		cSoap += '<ns2:ConsultarLoteRpsRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
		cSoap += WSSoapValue("nfseCabecMsg", ::cCabec  , cCabec  , "string", .T. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("nfseDadosMsg", ::cLoteXML, cLoteXML, "string", .T. , .F., 0 , NIL, .F.) 
		cSoap += "</ns2:ConsultarLoteRpsRequest>"
			
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://ws.bhiss.pbh.gov.br/ConsultarLoteRps",; 
			"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
			"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")
	
		::Init()
		::cConsultarLoteRpsResult        :=  WSAdvValue( oXmlRet,"_NS2_CONSULTARLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
		
	Case "americana" $ Self:_URL   //SP-Americana (3501608)
		
		cSoap += '<ConsultarLoteRpsRequest xmlns="http://www.nfe.com.br/">'
		cSoap += WSSoapValue("inputXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</ConsultarLoteRpsRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.nfe.com.br/ConsultarLoteRps",; 
			"DOCUMENT","http://www.nfe.com.br/",,,; 
			"https://nfse.americana.sp.gov.br:442/WSNacional/nfse.asmx")
		
		::Init()
		::cConsultarLoteRpsResult         :=  WSAdvValue( oXmlRet,"_CONSULTARLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 		
		
	OtherWise			

		cSoap += '<ConsultarLoteRps xmlns="http://www.e-governeapps2.com.br/">
		cSoap += ::cloteXML
		cSoap += "</ConsultarLoteRps>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.e-governeapps2.com.br/ConsultarLoteRps",; 
			"DOCUMENT","http://www.e-governeapps2.com.br/",,,;
			"https://200.189.192.82/pilotonota_webservice/nfsews.asmx")

		::Init()
		::cConsultarLoteRPSResult :=  XMLSaveStr(WSAdvValue( oXmlRet,"_CONSULTARLOTERPSRESPONSE:_CONSULTARLOTERPSRESULT","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.)
EndCase	 		
END WSMETHOD

oXmlRet := NIL
Return .T.
