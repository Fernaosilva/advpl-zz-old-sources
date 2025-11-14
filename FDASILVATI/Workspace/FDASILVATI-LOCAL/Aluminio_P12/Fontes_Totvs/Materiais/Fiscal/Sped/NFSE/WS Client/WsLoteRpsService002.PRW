#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    https://nfsehml.sefaz.salvador.ba.gov.br/EnvioLoteRPS/EnvioLoteRPS.svc?wsdl
Gerado em        02/03/10 08:39:16
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _QZUHFAW ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSEnvioLoteRPS
------------------------------------------------------------------------------- */

WSCLIENT EnvioLoteRPS002

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD EnviarLoteRPSComplementar
	WSMETHOD EnviarLoteRPS

	WSDATA   _URL                      AS String
	WSDATA   cloteXML                  AS string
	WSDATA   ccabec                    AS string
	WSDATA   cmsg                      AS string
	WSDATA   cpxmlDadosComplementares  AS string
	WSDATA   cEnviarLoteRPSComplementarResult AS string
	WSDATA   cEnviarLoteRPSResult      AS string
	
	/*Atributos de controle do certificado de comunicação SSL
	utilizado pelo server.(Controle do binário)*/
    WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL 	

ENDWSCLIENT

WSMETHOD NEW WSCLIENT EnvioLoteRPS002
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20091104] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT EnvioLoteRPS002
Return

WSMETHOD RESET WSCLIENT EnvioLoteRPS002
	::cloteXML           := NIL 
	::ccabec             := NIL 
	::cpxmlDadosComplementares := NIL 
	::cEnviarLoteRPSComplementarResult := NIL 
	::cEnviarLoteRPSResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT EnvioLoteRPS002
Local oClone := EnvioLoteRPS002():New()
	oClone:_URL          := ::_URL 
	oClone:cloteXML      := ::cloteXML
	oClone:ccabec         := ::ccabec
	oClone:cpxmlDadosComplementares := ::cpxmlDadosComplementares
	oClone:cEnviarLoteRPSComplementarResult := ::cEnviarLoteRPSComplementarResult
	oClone:cEnviarLoteRPSResult := ::cEnviarLoteRPSResult
Return oClone

// WSDL Method EnviarLoteRPSComplementar of Service EnvioLoteRPS002

WSMETHOD EnviarLoteRPSComplementar WSSEND cloteXML,cpxmlDadosComplementares,ccabec WSRECEIVE cEnviarLoteRPSComplementarResult WSCLIENT EnvioLoteRPS002
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<EnviarLoteRPSComplementar xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("loteXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pxmlDadosComplementares", ::cpxmlDadosComplementares, cpxmlDadosComplementares , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</EnviarLoteRPSComplementar>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IEnvioLoteRPS/EnviarLoteRPSComplementar",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"https://nfsehml.sefaz.salvador.ba.gov.br/EnvioLoteRPS/EnvioLoteRPS.svc")

::Init()
::cEnviarLoteRPSComplementarResult :=  WSAdvValue( oXmlRet,"_ENVIARLOTERPSCOMPLEMENTARRESPONSE:_ENVIARLOTERPSCOMPLEMENTARRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method EnviarLoteRPS of Service EnvioLoteRPS002

WSMETHOD EnviarLoteRPS WSSEND cloteXML, ccabec, cmsg WSRECEIVE cEnviarLoteRPSResult WSCLIENT EnvioLoteRPS002
Local cSoap 	:= "" , oXmlRet 
Local nAmbiente := 0
Local cSave    	:= GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   	:= "1"$cSave .Or. "V"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

Do Case
	Case "salvador" $ Self:_URL   

		cSoap += '<EnviarLoteRPS xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("loteXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</EnviarLoteRPS>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/IEnvioLoteRPS/EnviarLoteRPS",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://nfsehml.sefaz.salvador.ba.gov.br/EnvioLoteRPS/EnvioLoteRPS.svc")
		
		::Init()
		::cEnviarLoteRPSResult :=  WSAdvValue( oXmlRet,"_ENVIARLOTERPSRESPONSE:_ENVIARLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

	Case "mgjoaomonlevade" $ Self:_URL  .Or. "Uberaba" $ Self:_URL

		::cmsg  := ::cloteXML
		cmsg    := cloteXML

		cSoap += '<RecepcionarLoteRps xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("cabec", ::ccabec, ccabec , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("msg", ::cmsg, cmsg , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</RecepcionarLoteRps>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/INfseServices/RecepcionarLoteRps",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://www.webiss.com.br/mgjoaomonlevade_wsNFSe_homolog/NfseServices.svc")
		
		::Init()
		::cEnviarLoteRPSResult :=  WSAdvValue( oXmlRet,"_RECEPCIONARLOTERPSRESPONSE:_RECEPCIONARLOTERPSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
		
	Case "ginfes" $ Self:_URL   

		cSoap += '<q1:RecepcionarLoteRpsV3 xmlns:q1="http://homologacao.ginfes.com.br">'
		cSoap += WSSoapValue("arg0"  , ::ccabec, ccabec , "string", .T. , .T. , 0 , NIL, .F.) 
		cSoap += WSSoapValue("arg1", ::cloteXML, cloteXML , "string", .T. , .T. , 0 , NIL, .F.) 
		cSoap += "</q1:RecepcionarLoteRpsV3>"

		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"",; 
			"RPCX","http://homologacao.ginfes.com.br",,,; 
			"https://homologacao.ginfes.com.br//ServiceGinfesImpl")
		
		::Init()
		::cEnviarLoteRPSResult            :=  WSAdvValue( oXmlRet,"_RETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 
		
	Case "notacarioca" $ Self:_URL   //RJ-Rio de Janeiro
		
		cSoap += '<RecepcionarLoteRpsRequest xmlns="http://notacarioca.rio.gov.br/">'
		cSoap += WSSoapValue("inputXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</RecepcionarLoteRpsRequest>"
	
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://notacarioca.rio.gov.br/RecepcionarLoteRps",; 
			"DOCUMENT","http://notacarioca.rio.gov.br/",,,; 
			"https://homologacao.notacarioca.rio.gov.br/WSNacional/nfse.asmx")
		
		::Init()
		::cEnviarLoteRPSResult  :=  WSAdvValue( oXmlRet,"_RECEPCIONARLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 		
		                         
	Case "sp.gov.br" $ Self:_URL   //São Paulo (3550308)
	
		nAmbiente   := Val(SubStr(SpedGetMv("MV_NFSEAMB",SPED001->ID_ENT),1,1))
		
		/*Se for ambiente de homologação faz a montagem do lote diferente de produção*/
		If ( nAmbiente == 2 )

			cSoap += '<TesteEnvioLoteRPSRequest xmlns="http://www.prefeitura.sp.gov.br/nfe">'
			cSoap += WSSoapValue("VersaoSchema", 1, 1 , "int", .T. , .F., 0 , NIL, .F.) 
			cSoap += WSSoapValue("MensagemXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
			cSoap += "</TesteEnvioLoteRPSRequest>"
			
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.prefeitura.sp.gov.br/nfe/ws/testeenvio",; 
				"DOCUMENT","http://www.prefeitura.sp.gov.br/nfe",,,; 
				"https://nfe.prefeitura.sp.gov.br/ws/lotenfe.asmx")
			
			::Init()
			::cEnviarLoteRPSResult	:=  WSAdvValue( oXmlRet,"_TESTEENVIOLOTERPSRESPONSE:_RETORNOXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
			
		ElseIf ( nAmbiente == 1 )       
		
			cSoap += '<EnvioLoteRPSRequest xmlns="http://www.prefeitura.sp.gov.br/nfe">'
			cSoap += WSSoapValue("VersaoSchema", 1, 1 , "int", .T. , .F., 0 , NIL, .F.) 
			cSoap += WSSoapValue("MensagemXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
			cSoap += "</EnvioLoteRPSRequest>"
			
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.prefeitura.sp.gov.br/nfe/ws/envioLoteRPS",; 
				"DOCUMENT","http://www.prefeitura.sp.gov.br/nfe",,,; 
				"https://nfe.prefeitura.sp.gov.br/ws/lotenfe.asmx")
			
			::Init()
			::cEnviarLoteRPSResult	:=  WSAdvValue( oXmlRet,"_ENVIOLOTERPSRESPONSE:_RETORNOXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 		
			
		EndIf 
		
	Case "recife.pe.gov.br" $ Self:_URL   //Recife (2611606)
	
		nAmbiente   := Val(SubStr(SpedGetMv("MV_NFSEAMB",SPED001->ID_ENT),1,1))
		
		/*Se for ambiente de homologação faz a montagem do lote diferente de produção*/
		If ( nAmbiente == 2 )

			cSoap += '<TesteEnvioLoteRPSRequest xmlns="http://www.recife.pe.gov.br/nfe">'
			cSoap += WSSoapValue("VersaoSchema", 2, 2 , "int", .T. , .F., 0 , NIL, .F.) 
			cSoap += WSSoapValue("MensagemXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
			cSoap += "</TesteEnvioLoteRPSRequest>"
			
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.recife.pe.gov.br/nfe/ws/testeenvio",; 
				"DOCUMENT","http://www.recife.pe.gov.br/nfe",,,; 
				"https://nfse.recife.pe.gov.br/ws/LoteNFe.asmx")
			
			::Init()
			::cEnviarLoteRPSResult        :=  WSAdvValue( oXmlRet,"_TESTEENVIOLOTERPSRESPONSE:_RETORNOXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
			
		ElseIf ( nAmbiente == 1 )
		
			cSoap += '<EnvioLoteRPSRequest xmlns="http://www.recife.pe.gov.br/nfe">'
			cSoap += WSSoapValue("VersaoSchema", 2, 2, "int", .T. , .F., 0 , NIL, .F.) 
			cSoap += WSSoapValue("MensagemXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
			cSoap += "</EnvioLoteRPSRequest>"
			
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.recife.pe.gov.br/nfe/ws/envioLoteRPS",; 
				"DOCUMENT","http://www.recife.pe.gov.br/nfe",,,; 
				"https://nfse.recife.pe.gov.br/ws/LoteNFe.asmx")
			
			::Init()
			::cEnviarLoteRPSResult        :=  WSAdvValue( oXmlRet,"_ENVIOLOTERPSRESPONSE:_RETORNOXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
			
		EndIf		
		
	Case "americana" $ Self:_URL   //SP-Americana (3501608)
		
		cSoap += '<RecepcionarLoteRpsRequest xmlns="http://www.nfe.com.br/">'
		cSoap += WSSoapValue("inputXML", ::cloteXML, cloteXML , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</RecepcionarLoteRpsRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.nfe.com.br/RecepcionarLoteRps",; 
			"DOCUMENT","http://www.nfe.com.br/",,,; 
			"https://nfse.americana.sp.gov.br:442/WSNacional/nfse.asmx")
		
		::Init()
		::cEnviarLoteRPSResult         :=  WSAdvValue( oXmlRet,"_RECEPCIONARLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

	Case "bhiss-ws" $ Self:_URL   //MG-Belo Horizonte (3106200)
	
		cSoap += '<ns2:RecepcionarLoteRpsRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
		cSoap += WSSoapValue("nfseCabecMsg", ::cCabec  , cCabec  , "string", .T. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("nfseDadosMsg", ::cLoteXML, cLoteXML, "string", .T. , .F., 0 , NIL, .F.) 
		cSoap += "</ns2:RecepcionarLoteRpsRequest>"
			
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://ws.bhiss.pbh.gov.br/RecepcionarLoteRps",; 
			"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
			"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")
			
		::Init()
		::cEnviarLoteRPSResult  :=  WSAdvValue( oXmlRet,"_NS2_RECEPCIONARLOTERPSRESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 				

	OtherWise                                   		

		cSoap += '<RecepcionarLoteRps xmlns="http://www.e-governeapps2.com.br/">'
		cSoap += ::cloteXML
		cSoap += "</RecepcionarLoteRps>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.e-governeapps2.com.br/RecepcionarLoteRps",; 
			"DOCUMENT","http://www.e-governeapps2.com.br/",,,; 
			"https://200.189.192.82/pilotonota_webservice/nfsews.asmx")
		
		::Init()
		::cEnviarLoteRPSResult :=  Upper(XMLSaveStr(WSAdvValue(oXmlRet,"_RECEPCIONARLOTERPSRESPONSE:_RECEPCIONARLOTERPSRESULT","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.)) 		
EndCase			
END WSMETHOD

oXmlRet := NIL
Return .T.
