#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
              
      

/* ===============================================================================
WSDL Location    https://homologacao.nfe.fazenda.sp.gov.br/nfeWEB/services/NfeStatusServicoSoap/wsdl/NfeStatusServico.wsdl
Gerado em        06/20/07 11:51:11
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _MOLXFLK ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNfeStatusServico
------------------------------------------------------------------------------- */

WSCLIENT WSNfeStatusServico

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD nfeStatusServicoNF

	WSDATA   _URL                      AS String
	WSDATA   cnfeCabecMsg              AS string
	WSDATA   cnfeDadosMsg              AS string
	WSDATA   cnfeStatusServicoNFResult AS string
	
	WSDATA   _HEADOUT                  AS ARRAY OF STRING  
	
	/*Atributos de controle do certificado de comunicação SSL
	utilizado pelo server.(Controle do binário)*/
    WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNfeStatusServico
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.070518A] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNfeStatusServico
Return

WSMETHOD RESET WSCLIENT WSNfeStatusServico
	::cnfeCabecMsg       := NIL 
	::cnfeDadosMsg       := NIL 
	::cnfeStatusServicoNFResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNfeStatusServico
Local oClone := WSNfeStatusServico():New()
	oClone:_URL          := ::_URL 
	oClone:cnfeCabecMsg  := ::cnfeCabecMsg
	oClone:cnfeDadosMsg  := ::cnfeDadosMsg
	oClone:cnfeStatusServicoNFResult := ::cnfeStatusServicoNFResult
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method nfeStatusServicoNF of Service WSNfeStatusServico
------------------------------------------------------------------------------- */

WSMETHOD nfeStatusServicoNF WSSEND cnfeCabecMsg,cnfeDadosMsg WSRECEIVE cnfeStatusServicoNFResult WSCLIENT WSNfeStatusServico
Local cSoap    := "" , oXmlRet
Local cXML     := ""
Local cPrefixo := ""
Local nX       := 0
Local nY       := 0
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "2"$cSave
Local cVersao  := SpedGetMv("MV_VERSAO",SPED001->ID_ENT)

WSDLSaveXML(lGrava)

BEGIN WSMETHOD
::_HEADOUT := {}

Do Case
	Case cVersao < "2.00"
		If "/dec/" $ Self:_URL 
			cSoap += '<nfeStatusServicoNF xmlns="http://nfe.fazenda.df.gov.br/">'
			cSoap += WSSoapValue("nfeCabecMsg", ::cnfeCabecMsg, cnfeCabecMsg , "string", .F. , .F., 0 , NIL, .F.) 
			cSoap += WSSoapValue("nfeDadosMsg", ::cnfeDadosMsg, cnfeDadosMsg , "string", .F. , .F., 0 , NIL, .F.) 
		Else
			cSoap += '<nfeStatusServicoNF xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico">'
			cSoap += WSSoapValue("nfeCabecMsg", ::cnfeCabecMsg, cnfeCabecMsg , "string", .F. , .F., 0 ) 
			cSoap += WSSoapValue("nfeDadosMsg", ::cnfeDadosMsg, cnfeDadosMsg , "string", .F. , .F., 0 ) 
		EndIf
		cSoap += "</nfeStatusServicoNF>"
		
		
		If "/dec/" $ Self:_URL 
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://nfe.fazenda.df.gov.br/nfeStatusServicoNF",; 
				"DOCUMENT","http://nfe.fazenda.df.gov.br/",,,; 
				"https://dec.fazenda.df.gov.br/dec/ServiceStatus.asmx")
		Else
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico/nfeStatusServicoNF",; 
				"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico",,,; 
				"https://homologacao.nfe.fazenda.sp.gov.br:443/nfeWEB/services/NfeStatusServicoSoap")
		EndIf
		
		::Init()
		::cnfeStatusServicoNFResult :=  WSAdvValue( oXmlRet,"_NFESTATUSSERVICONFRESPONSE:_NFESTATUSSERVICONFRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
		If Empty(::cnfeStatusServicoNFResult)
			::cnfeStatusServicoNFResult :=  WSAdvValue( oXmlRet,"_P870_NFESTATUSSERVICONFRESPONSE:_P870_NFESTATUSSERVICONFRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
		EndIf
		If Empty(::cnfeStatusServicoNFResult)
			//--------------------------------------------------
			//Procura o namespace criado pela SEF
			//--------------------------------------------------
			cXML := Upper(XMLSaveStr(oxmlret,.F.))
			nX   := At('NFESTATUSSERVICONFRESPONSE',cXml)-1
			nY   := Rat("<",substr(Upper(XMLSaveStr(oxmlret,.F.)),1,nX))+1
			cPrefixo := SubStr(cXml,nY,nX-nY)
			If !Empty(cPrefixo)
				::cnfeStatusServicoNFResult :=  WSAdvValue( oXmlRet,"_"+cPrefixo+"_NFESTATUSSERVICONFRESPONSE:_"+cPrefixo+"_NFESTATUSSERVICONFRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 	
			EndIf
		EndIf
	Case cVersao>="2.00"
		Do Case
			Case ".sp.//" $ Self:_URL
				cSoap +='<nfeStatusServicoNF2 xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico2">'
				cSoap += '<nfeDadosMsg>
				cSoap += ::cnfeDadosMsg                                                                         
				cSoap += "</nfeDadosMsg>"                                 						                
				cSoap += "</nfeStatusServicoNF2>"
			// Caso for a SEFAZ do estado do CE ou MS
			Case ".ce." $ Self:_URL .Or. ".ms." $ Self:_URL
				// Adiciona o header que a SEFAZ dos estados do CE e MS exigem
				aADD(::_HEADOUT, 'Content-Type: application/soap+xml; charset=utf-8')
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"
			Otherwise
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"                                 	
		EndCase
		If "sefaz.mt." $ Self:_URL  .Or.  "sefaz.am." $ Self:_URL
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico2/nfeStatusServicoNF2",; 
				"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico2",::cnfeCabecMsg,,; 
				"https://homologacao.sefaz.mt.gov.br/nfews/v2/services/NfeStatusServico2")
		Else
			oXmlRet := SvcSoapCall(	Self,cSoap,;
				"http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico2/nfeStatusServicoNF2",; 
				"DOCUMENTSOAP12","http://www.portalfiscal.inf.br/nfe/wsdl/NfeStatusServico2",::cnfeCabecMsg,,; 
				"https://hnfe.fazenda.mg.gov.br/nfe2/services/NfeStatus2")                        
		EndIf		
		::Init()
		::cnfeStatusServicoNFResult := Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_NFESTATUSSERVICONF2RESULT:_RETCONSSTATSERV","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.))	      													 
		If Empty(Self:cnfeStatusServicoNFResult)
			::cnfeStatusServicoNFResult :=  Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_NFESTATUSSERVICONF2RESPONSE:_NFESTATUSSERVICONF2RESULT:_RETCONSSTATSERV","string",NIL,NIL,NIL,NIL,NIL),.F.))	 
		EndIf
		If Self:cnfeStatusServicoNFResult==Nil .Or. Empty(Self:cnfeStatusServicoNFResult)
			//--------------------------------------------------
			//Procura o namespace criado pela SEF
			//--------------------------------------------------
			cXML := Upper(XMLSaveStr(oxmlret,.F.))
			nX   := At('NFESTATUSSERVICONF2RESULT',cXml)-1
			nY   := Rat("<",substr(Upper(XMLSaveStr(oxmlret,.F.)),1,nX))+1
			cPrefixo := SubStr(cXml,nY,nX-nY)
			If !Empty(cPrefixo)
				::cnfeStatusServicoNFResult :=  Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_"+cPrefixo+"_NFESTATUSSERVICONF2RESULT:_RETCONSSTATSERV","string",NIL,NIL,NIL,NIL,NIL),.F.)) 
			EndIf
		EndIf
EndCase			

END WSMETHOD

oXmlRet := NIL
Return .T.