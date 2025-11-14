#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
                      

/* ===============================================================================
WSDL Location    https://homologacao.nfe.fazenda.sp.gov.br/nfeWEB/services/NfeConsultaSoap/wsdl/NfeConsulta.wsdl
Gerado em        06/18/07 21:44:52
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _STLPOSY ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNfeConsulta
------------------------------------------------------------------------------- */

WSCLIENT WSNfeConsulta

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD nfeConsultaNF

	WSDATA   _URL                      AS String
	WSDATA   cnfeCabecMsg              AS string
	WSDATA   cnfeDadosMsg              AS string
	WSDATA   cnfeConsultaNFResult      AS string
	
	WSDATA   _HEADOUT                  AS ARRAY OF STRING 
	
	/*Atributos de controle do certificado de comunicação SSL
	utilizado pelo server.(Controle do binário)*/
    WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNfeConsulta
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.070518A] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNfeConsulta
Return

WSMETHOD RESET WSCLIENT WSNfeConsulta
	::cnfeCabecMsg       := NIL 
	::cnfeDadosMsg       := NIL 
	::cnfeConsultaNFResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNfeConsulta
Local oClone := WSNfeConsulta():New()
	oClone:_URL          := ::_URL 
	oClone:cnfeCabecMsg  := ::cnfeCabecMsg
	oClone:cnfeDadosMsg  := ::cnfeDadosMsg
	oClone:cnfeConsultaNFResult := ::cnfeConsultaNFResult
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method nfeConsultaNF of Service WSNfeConsulta
------------------------------------------------------------------------------- */

WSMETHOD nfeConsultaNF WSSEND cnfeCabecMsg,cnfeDadosMsg WSRECEIVE cnfeConsultaNFResult WSCLIENT WSNfeConsulta
Local cSoap := "" , oXmlRet
Local cXML     := ""
Local cPrefixo := ""
Local nX       := 0
Local nY       := 0
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "6"$cSave
Local cVersao  := SpedGetMv("MV_VERSAO",SPED001->ID_ENT)

WSDLSaveXML(lGrava)

BEGIN WSMETHOD
::_HEADOUT := {}

Do Case
	Case cVersao < "2.00"
		If "/dec/"$Self:_URL
			cSoap += '<nfeConsultaNF xmlns="http://nfe.fazenda.df.gov.br/">'
			cSoap += WSSoapValue("nfeCabecMsg", ::cnfeCabecMsg, cnfeCabecMsg , "string", .F. , .F., 0 , NIL, .F.) 
			cSoap += WSSoapValue("nfeDadosMsg", ::cnfeDadosMsg, cnfeDadosMsg , "string", .F. , .F., 0 , NIL, .F.) 	
		Else
			cSoap += '<nfeConsultaNF xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta">'
			cSoap += WSSoapValue("nfeCabecMsg", ::cnfeCabecMsg, cnfeCabecMsg , "string", .F. , .F., 0 ) 
			cSoap += WSSoapValue("nfeDadosMsg", ::cnfeDadosMsg, cnfeDadosMsg , "string", .F. , .F., 0 ) 
		EndIf
		cSoap += "</nfeConsultaNF>"
		If "/dec/"$Self:_URL
			oXmlRet := SvcSoapCall(	Self,cSoap,; 	
			"http://nfe.fazenda.df.gov.br/nfeConsultaNF",; 
			"DOCUMENT","http://nfe.fazenda.df.gov.br/",,,; 
			"https://dec.fazenda.df.gov.br/dec/ServiceConsulta.asmx")
		Else
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta/nfeConsultaNF",; 
				"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta",,,; 
				"https://homologacao.nfe.fazenda.sp.gov.br:443/nfeWEB/services/NfeConsultaSoap")
		EndIf
		::Init()
		::cnfeConsultaNFResult :=  WSAdvValue( oXmlRet,"_NFECONSULTANFRESPONSE:_NFECONSULTANFRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
		If ::cnfeConsultaNFResult==Nil
			::cnfeConsultaNFResult :=  WSAdvValue( oXmlRet,"_P152_NFECONSULTANFRESPONSE:_P152_NFECONSULTANFRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
		EndIf
		If ::cnfeConsultaNFResult==Nil
			//--------------------------------------------------
			//Procura o namespace criado pela SEF
			//--------------------------------------------------
			cXML := Upper(XMLSaveStr(oxmlret,.F.))
			nX   := At('NFECONSULTANFRESPONSE',cXml)-1
			nY   := Rat("<",substr(Upper(XMLSaveStr(oxmlret,.F.)),1,nX))+1
			cPrefixo := SubStr(cXml,nY,nX-nY)
			If !Empty(cPrefixo)
				::cnfeConsultaNFResult :=  WSAdvValue( oXmlRet,"_"+cPrefixo+"_NFECONSULTANFRESPONSE:_"+cPrefixo+"_NFECONSULTANFRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
			EndIf
		EndIf	
	//--------------------------------------------------
	//Client dos Webservices versao 2.0 da NF-e
	//--------------------------------------------------	
	Case cVersao>="2.00"
		Do Case
			Case ".sp.//" $ Self:_URL
				cSoap += '<nfeConsultaNF2 xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta2">'
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"                                 	
				cSoap += "</nfeConsultaNF2>"
			// Caso for a SEFAZ do estado do CE ou MS
			Case ".ce." $ Self:_URL .Or. ".ms." $ Self:_URL
				// Adiciona o header que a SEFAZ dos estados do CE e MS exigem
				aADD(::_HEADOUT, 'Content-Type: application/soap+xml; charset=utf-8')
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"
			Otherwise
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"
        EndCase
		If "sefaz.mt." $ Self:_URL  .Or. "sefaz.am."  $ Self:_URL  .Or. "sefaz.go" $ Self:_URL
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta2/nfeConsultaNF2",; 
				"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta2",::cnfeCabecMsg,,; 
				"https://homologacao.sefaz.mt.gov.br/nfews/v2/services/NfeConsulta2")
		Else
	   		oXmlRet := SvcSoapCall(	Self,cSoap,;
				"http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta2/nfeConsultaNF2",; 
				"DOCUMENTSOAP12","http://www.portalfiscal.inf.br/nfe/wsdl/NfeConsulta2",::cnfeCabecMsg,,; 
				"https://hnfe.fazenda.mg.gov.br/nfe2/services/NfeConsulta2")				

		EndIf	
		::Init()
		::cnfeConsultaNFResult := Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_NFECONSULTANF2RESULT:_RETCONSSITNFE","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.))	      													 
		If Empty(Self:cnfeConsultaNFResult)
			::cnfeConsultaNFResult :=  Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_NFECONSULTANF2RESPONSE:_NFECONSULTANF2RESULT:_RETCONSSITNFE","string",NIL,NIL,NIL,NIL,NIL),.F.))	 
		EndIf
		If Self:cnfeConsultaNFResult==Nil .Or. Empty(Self:cnfeConsultaNFResult)
			//--------------------------------------------------
			//Procura o namespace criado pela SEF
			//--------------------------------------------------
			cXML := Upper(XMLSaveStr(oxmlret,.F.))
			nX   := At('NFECONSULTANF2RESULT',cXml)-1
			nY   := Rat("<",substr(Upper(XMLSaveStr(oxmlret,.F.)),1,nX))+1
			cPrefixo := SubStr(cXml,nY,nX-nY)
			If !Empty(cPrefixo)
				::cnfeConsultaNFResult :=  Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_"+cPrefixo+"_NFECONSULTANF2RESULT:_RETCONSSITNFE","string",NIL,NIL,NIL,NIL,NIL),.F.)) 
			EndIf
		EndIf
EndCase	

END WSMETHOD

oXmlRet := NIL
Return .T.