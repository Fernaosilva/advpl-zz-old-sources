#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"


/* ===============================================================================
WSDL Location    https://hnfe.sefaz.ba.gov.br/webservices/nfe/CadConsultaCadastro.asmx?wsdl
Gerado em        11/01/07 18:40:22
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */
           

User Function _MJZMCZA ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSCadConsultaCadastro
------------------------------------------------------------------------------- */

WSCLIENT WSCadConsultaCadastro

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD consultaCadastro
	WSMETHOD consultaCadastro_1

	WSDATA   _URL                      AS String
	WSDATA   cnfeCabecMsg              AS string
	WSDATA   cnfeDadosMsg              AS string
	WSDATA   cconsultaCadastroResult   AS string
	
	WSDATA   _HEADOUT                  AS Array of String

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSCadConsultaCadastro
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.070910P] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSCadConsultaCadastro
Return

WSMETHOD RESET WSCLIENT WSCadConsultaCadastro
	::cnfeCabecMsg       := NIL 
	::cnfeDadosMsg       := NIL 
	::cconsultaCadastroResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSCadConsultaCadastro
Local oClone := WSCadConsultaCadastro():New()
	oClone:_URL          := ::_URL 
	oClone:cnfeCabecMsg  := ::cnfeCabecMsg
	oClone:cnfeDadosMsg  := ::cnfeDadosMsg
	oClone:cconsultaCadastroResult := ::cconsultaCadastroResult
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method consultaCadastro of Service WSCadConsultaCadastro
------------------------------------------------------------------------------- */

WSMETHOD consultaCadastro WSSEND cnfeCabecMsg,cnfeDadosMsg WSRECEIVE cconsultaCadastroResult WSCLIENT WSCadConsultaCadastro
Local cSoap := "" , oXmlRet
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "3"$cSave         
Local cVersao  := SpedGetMv("MV_VERSAO",SPED001->ID_ENT)

WSDLSaveXML(lGrava)

BEGIN WSMETHOD
::_HEADOUT:= {}

Do Case
	Case cVersao < "2.00"

		cSoap += '<consultaCadastro xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro">'
		cSoap += WSSoapValue("nfeCabecMsg", ::cnfeCabecMsg, cnfeCabecMsg , "string", .F. , .F., 0 ) 
		cSoap += WSSoapValue("nfeDadosMsg", ::cnfeDadosMsg, cnfeDadosMsg , "string", .F. , .F., 0 ) 
		cSoap += "</consultaCadastro>"
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro/consultaCadastro",; 
			"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro",,,; 
			"https://hnfe.sefaz.ba.gov.br/webservices/nfe/CadConsultaCadastro.asmx")
		
		::Init()
		::cconsultaCadastroResult :=  WSAdvValue( oXmlRet,"_CONSULTACADASTRORESPONSE:_CONSULTACADASTRORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL)
	//--------------------------------------------------
	//Client dos Webservices versao 2.0 da NF-e
	//--------------------------------------------------	
	Case cVersao>="2.00"
		Do Case
			Case ".sp." $ Self:_URL
	      		cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"                                 	
			// Caso for a SEFAZ do estado do CE ou MS
			Case ".ce." $ Self:_URL .Or. ".ms." $ Self:_URL
				// Adiciona o header que a SEFAZ dos estados do CE e MS exigem
				aADD(::_HEADOUT,'Content-Type: application/soap+xml; charset=utf-8')
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"
			Otherwise
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"
		EndCase
		
		oXmlRet := SvcSoapCall(	Self,cSoap,; 
			"http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro2/consultaCadastro2",; 
			"DOCUMENTSOAP12","http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro2",::cnfeCabecMsg,,; 
			"https://homologacao.nfe.ms.gov.br/homologacao/services2/CadConsultaCadastro2")
					                                                                                                                             
		::Init()
		::cconsultaCadastroResult :=  XMLSaveStr(WSAdvValue( oXmlRet,"_CONSULTACADASTRO2RESULT:_RETCONSCAD","string",NIL,NIL,NIL,NIL,NIL),.F.)
		If Empty(Self:cconsultaCadastroResult)
			::cconsultaCadastroResult :=  XMLSaveStr(WSAdvValue( oXmlRet,"_CONSULTACADASTRO2RESPONSE:_CONSULTACADASTRO2RESULT:_RETCONSCAD","string",NIL,NIL,NIL,NIL,NIL),.F.)
		EndIf
		If Empty(::cconsultaCadastroResult)
			//--------------------------------------------------
			//Procura o namespace criado pela SEF
			//--------------------------------------------------
			cXML := Upper(XMLSaveStr(oxmlret,.F.))
			nX   := At('CONSULTACADASTRO2RESULT',cXml)-1
			nY   := Rat("<",substr(Upper(XMLSaveStr(oxmlret,.F.)),1,nX))+1
			cPrefixo := SubStr(cXml,nY,nX-nY)
			If !Empty(cPrefixo)
				::cconsultaCadastroResult :=  XMLSaveStr(WSAdvValue( oXmlRet,"_"+cPrefixo+"_CONSULTACADASTRO2RESULT:_RETCONSCAD","string",NIL,NIL,NIL,NIL,NIL),.F.) 
			EndIf
		Endif									 
EndCase

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method consultaCadastro_1 of Service WSCadConsultaCadastro
------------------------------------------------------------------------------- */

WSMETHOD consultaCadastro_1 WSSEND cnfeCabecMsg,cnfeDadosMsg WSRECEIVE cconsultaCadastroResult WSCLIENT WSCadConsultaCadastro
Local cSoap := "" , oXmlRet
Local cXML     := ""
Local cPrefixo := ""
Local nX       := 0
Local nY       := 0
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "4"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<consultaCadastro xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro">'
cSoap += WSSoapValue("nfeCabecMsg", ::cnfeCabecMsg, cnfeCabecMsg , "string", .F. , .F., 0 ) 
cSoap += WSSoapValue("nfeDadosMsg", ::cnfeDadosMsg, cnfeDadosMsg , "string", .F. , .F., 0 ) 
cSoap += "</consultaCadastro>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro/consultaCadastro",; 
	"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/CadConsultaCadastro",,,; 
	"https://hnfe.sefaz.ba.gov.br/webservices/nfe/CadConsultaCadastro.asmx")

::Init()
::cconsultaCadastroResult :=  WSAdvValue( oXmlRet,"_CONSULTACADASTRORESPONSE:_CONSULTACADASTRORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
If Empty(::cconsultaCadastroResult)
	//--------------------------------------------------
	//Procura o namespace criado pela SEF
	//--------------------------------------------------
	cXML := Upper(XMLSaveStr(oxmlret,.F.))
	nX   := At('CONSULTACADASTRORESPONSE',cXml)-1
	nY   := Rat("<",substr(Upper(XMLSaveStr(oxmlret,.F.)),1,nX))+1
	cPrefixo := SubStr(cXml,nY,nX-nY)
	If !Empty(cPrefixo)
		::cconsultaCadastroResult :=  WSAdvValue( oXmlRet,"_"+cPrefixo+"_CONSULTACADASTRORESPONSE:_"+cPrefixo+"_CONSULTACADASTRORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
	EndIf
Endif


END WSMETHOD

oXmlRet := NIL
Return .T.

