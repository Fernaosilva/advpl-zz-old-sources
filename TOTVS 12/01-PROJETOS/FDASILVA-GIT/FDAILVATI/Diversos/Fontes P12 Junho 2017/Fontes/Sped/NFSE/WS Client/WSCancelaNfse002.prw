#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://200.189.192.82/pilotonota_webservice/nfsews.asmx?wsdl
Gerado em        02/12/10 11:03:11
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _BBXVOSO ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSCancelaNfse002
------------------------------------------------------------------------------- */

WSCLIENT WSCancelaNfse002

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CancelaNfse

	WSDATA   _URL                      AS String
	WSDATA   cCancelaNfseXml           AS string
	WSDATA   cCancelaNfseResult 	   AS string
	WSDATA   ccabec                    AS string
	
	/*Atributos de controle do certificado de comunicação SSL
	utilizado pelo server.(Controle do binário)*/
    WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL 		

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSCancelaNfse002
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20091104] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSCancelaNfse002
Return

WSMETHOD RESET WSCLIENT WSCancelaNfse002
	::cCancelaNfseXml       := NIL 
	::cCancelaNfseResult := NIL 
	::ccabec             := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSCancelaNfse002
Local oClone := WSCancelaNfse002():New()
	oClone:_URL          := ::_URL 
	oClone:ccabec         := ::ccabec
	oClone:cCancelaNfseXml  := ::cCancelaNfseXml
	oClone:cCancelaNfseResult := ::cCancelaNfseResult
Return oClone

// WSDL Method CancelaNfse of Service WSCancelaNfse002

WSMETHOD CancelaNfse WSSEND cCancelaNfseXml,cCabec WSRECEIVE cCancelaNfseResult WSCLIENT WSCancelaNfse002
Local cSoap 	:= "" , oXmlRet
Local cSave    	:= GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   	:= "1"$cSave .Or. "X"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD
Do Case

	Case "ginfes" $ Self:_URL //Santo Andre    	
	    
		If "homolog" $ Self:_URL 
	        cSoap += '<hom:CancelarNfse xmlns:hom="http://homologacao.ginfes.com.br">'
			cSoap += WSSoapValue("arg0", ::cCancelaNfseXml, cCancelaNfseXml , "string", .T. , .T. , 0 , NIL, .F.) 
			cSoap += "</hom:CancelarNfse>"
	
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"",; 
				"DOCUMENT","http://homologacao.ginfes.com.br",,,; 
				"https://homologacao.ginfes.com.br//ServiceGinfesImpl")                                          
				
			::Init()
			::cCancelaNfseResult            :=  WSAdvValue( oXmlRet,"_HOM_CANCELARNFSERESPONSE:_RETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 	
			
		ElseIf "produ" $ Self:_URL 		
	        
	        cSoap += '<prod:CancelarNfse xmlns:prod="http://producao.ginfes.com.br">'
			cSoap += WSSoapValue("arg0", ::cCancelaNfseXml, cCancelaNfseXml , "string", .T. , .T. , 0 , NIL, .F.) 
			cSoap += "</prod:CancelarNfse>"
	
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"",; 
				"DOCUMENT","http://homologacao.ginfes.com.br",,,; 
				"https://homologacao.ginfes.com.br//ServiceGinfesImpl")                                          
			
			::Init()
			::cCancelaNfseResult            :=  WSAdvValue( oXmlRet,"_PROD_CANCELARNFSERESPONSE:_RETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL)
			
		EndIf	
        
	Case "mgjoaomonlevade" $ Self:_URL  .Or. "Uberaba" $ Self:_URL    	
		
		cSoap += '<CancelarNfse xmlns="http://tempuri.org/">'
		cSoap += WSSoapValue("cabec", ::ccabec, ccabec , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("msg", ::cCancelaNfseXml, cCancelaNfseXml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</CancelarNfse>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://tempuri.org/INfseServices/CancelarNfse",; 
			"DOCUMENT","http://tempuri.org/",,,; 
			"https://www.webiss.com.br/mgjoaomonlevade_wsNFSe_homolog/NfseServices.svc")
		
		::Init()
		::cCancelaNfseResult :=  WSAdvValue( oXmlRet,"_CANCELARNFSERESPONSE:_CANCELARNFSERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

	Case "notacarioca" $ Self:_URL

		cSoap += '<CancelarNfseRequest xmlns="http://notacarioca.rio.gov.br/">'
		cSoap += WSSoapValue("inputXML", ::cCancelaNfseXml, cCancelaNfseXml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</CancelarNfseRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://notacarioca.rio.gov.br/CancelarNfse",; 
			"DOCUMENT","http://notacarioca.rio.gov.br/",,,; 
			"https://homologacao.notacarioca.rio.gov.br/WSNacional/nfse.asmx")
		
		::Init()
		::cCancelaNfseResult :=  WSAdvValue( oXmlRet,"_CANCELARNFSERESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
		
	Case "sp.gov.br" $ Self:_URL   //São Paulo (3550308)
	
		cSoap += '<CancelamentoNFeRequest xmlns="http://www.prefeitura.sp.gov.br/nfe">'
		cSoap += WSSoapValue("VersaoSchema", 1, 1 , "int", .T. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("MensagemXML", ::cCancelaNfseXml, cCancelaNfseXml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</CancelamentoNFeRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.prefeitura.sp.gov.br/nfe/ws/cancelamentoNFe",; 
			"DOCUMENT","http://www.prefeitura.sp.gov.br/nfe",,,; 
			"https://nfe.prefeitura.sp.gov.br/ws/lotenfe.asmx")
		
		::Init()
		::cCancelaNfseResult        :=  WSAdvValue( oXmlRet,"_CANCELAMENTONFERESPONSE:_RETORNOXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 
		
	Case "recife.pe.gov.br" $ Self:_URL   //Recife (2611606)
		
		cSoap += '<CancelamentoNFeRequest xmlns="http://www.recife.pe.gov.br/nfe">'
		cSoap += WSSoapValue("VersaoSchema", 2, 2 , "int", .T. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("MensagemXML", ::cCancelaNfseXml, cCancelaNfseXml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</CancelamentoNFeRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.recife.pe.gov.br/nfe/ws/cancelamentoNFe",; 
			"DOCUMENT","http://www.recife.pe.gov.br/nfe",,,; 
			"https://nfse.recife.pe.gov.br/ws/LoteNFe.asmx")
		
		::Init()
		::cCancelaNfseResult        :=  WSAdvValue( oXmlRet,"_CANCELAMENTONFERESPONSE:_RETORNOXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 		

	Case "bhiss-ws" $ Self:_URL   //Belo Horizonte (3106200)

		cSoap += '<ns2:CancelarNfseRequest xmlns:ns2="http://ws.bhiss.pbh.gov.br">'
		cSoap += WSSoapValue("nfseCabecMsg", ::cCabec         , cCabec         , "string", .T. , .F., 0 , NIL, .F.) 
		cSoap += WSSoapValue("nfseDadosMsg", ::cCancelaNfseXml, cCancelaNfseXml, "string", .T. , .F., 0 , NIL, .F.) 
		cSoap += "</ns2:CancelarNfseRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://ws.bhiss.pbh.gov.br/CancelarNfse",; 
			"DOCUMENT","http://ws.bhiss.pbh.gov.br",,,; 
			"https://bhisshomologa.pbh.gov.br:443/bhiss-ws/nfse")
		
		::Init()
		::cCancelaNfseResult        :=  WSAdvValue( oXmlRet,"_NS2_CANCELARNFSERESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 	
		
	Case "americana" $ Self:_URL   //SP-Americana (3501608)
	
		cSoap += '<CancelarNfseRequest xmlns="http://www.nfe.com.br/">'
		cSoap += WSSoapValue("inputXML", ::cCancelaNfseXml, cCancelaNfseXml , "string", .F. , .F., 0 , NIL, .F.) 
		cSoap += "</CancelarNfseRequest>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.nfe.com.br/CancelarNfse",; 
			"DOCUMENT","http://www.nfe.com.br/",,,; 
			"https://nfse.americana.sp.gov.br:442/WSNacional/nfse.asmx")
		
		::Init()
		::cCancelaNfseResult         :=  WSAdvValue( oXmlRet,"_CANCELARNFSERESPONSE:_OUTPUTXML:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 	

	OtherWise
	
		cSoap += '<CancelarNfse xmlns="http://www.e-governeapps2.com.br/">'
		cSoap +=  ::cCancelaNfseXml
		cSoap += "</CancelarNfse>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.e-governeapps2.com.br/CancelarNfse",; 
			"DOCUMENT","http://www.e-governeapps2.com.br/",,,; 
			"http://200.189.192.82/pilotonota_webservice/nfsews.asmx")
		
		::Init()
		::cCancelaNfseResult :=  XMLSaveStr(WSAdvValue( oXmlRet,"_CANCELARNFSERESPONSE:_CANCELARNFSERESULT","string ",NIL,NIL,NIL,NIL,NIL,NIL),.F.)
		
EndCase
END WSMETHOD

oXmlRet := NIL
Return .T.

