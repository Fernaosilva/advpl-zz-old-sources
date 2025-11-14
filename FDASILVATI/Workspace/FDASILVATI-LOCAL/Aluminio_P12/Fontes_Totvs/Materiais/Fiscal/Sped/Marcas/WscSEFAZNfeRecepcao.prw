#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
                


/* ===============================================================================
WSDL Location    https://homologacao.nfe.fazenda.sp.gov.br/nfeWEB/services/NfeRecepcaoSoap/wsdl/NfeRecepcao.wsdl
Gerado em        06/18/07 21:26:27
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _ERLXXSJ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNfeRecepcao
------------------------------------------------------------------------------- */

WSCLIENT WSNfeRecepcao

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD nfeRecepcaoLote

	WSDATA   _URL                      AS String
	WSDATA   cnfeCabecMsg              AS string
	WSDATA   cnfeDadosMsg              AS string
	WSDATA   cnfeRecepcaoLoteResult    AS string
	
	WSDATA   _HEADOUT                  AS ARRAY OF STRING 
	
	/*Atributos de controle do certificado de comunicação SSL
	utilizado pelo server.(Controle do binário)*/
    WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNfeRecepcao
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.070518A] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNfeRecepcao
Return

WSMETHOD RESET WSCLIENT WSNfeRecepcao
	::cnfeCabecMsg       := NIL 
	::cnfeDadosMsg       := NIL 
	::cnfeRecepcaoLoteResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNfeRecepcao
Local oClone := WSNfeRecepcao():New()
	oClone:_URL          := ::_URL 
	oClone:cnfeCabecMsg  := ::cnfeCabecMsg
	oClone:cnfeDadosMsg  := ::cnfeDadosMsg
	oClone:cnfeRecepcaoLoteResult := ::cnfeRecepcaoLoteResult
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method nfeRecepcaoLote of Service WSNfeRecepcao
------------------------------------------------------------------------------- */

WSMETHOD nfeRecepcaoLote WSSEND cnfeCabecMsg,cnfeDadosMsg WSRECEIVE cnfeRecepcaoLoteResult WSCLIENT WSNfeRecepcao
Local cSoap := "" , oXmlRet
Local cXML     := ""
Local cPrefixo := ""
Local nX       := 0
Local nY       := 0
Local cSave    := GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   := "1"$cSave .Or. "8"$cSave
Local cVersao  := SpedGetMv("MV_VERSAO",SPED001->ID_ENT)

WSDLSaveXML(lGrava)

BEGIN WSMETHOD
::_HEADOUT := {}

Do Case
	Case cVersao < "2.00"
		If "/dec/" $ Self:_URL
			cSoap += '<nfeRecepcaoLote xmlns="http://nfe.fazenda.df.gov.br/nfe">'
			cSoap += WSSoapValue("nfeCabecMsg", ::cnfeCabecMsg, cnfeCabecMsg , "string", .F. , .F., 0 , NIL, .F.) 
			cSoap += WSSoapValue("nfeDadosMsg", ::cnfeDadosMsg, cnfeDadosMsg , "string", .F. , .F., 0 , NIL, .F.) 
		Else
			cSoap += '<nfeRecepcaoLote xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao">'
			cSoap += WSSoapValue("nfeCabecMsg", ::cnfeCabecMsg, cnfeCabecMsg , "string", .F. , .F., 0 ) 
			cSoap += WSSoapValue("nfeDadosMsg", ::cnfeDadosMsg, cnfeDadosMsg , "string", .F. , .F., 0 ) 
		EndIf
		cSoap += "</nfeRecepcaoLote>"
		
		If "/dec/" $ Self:_URL
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://nfe.fazenda.df.gov.br/nfe/nfeRecepcaoLote",; 
				"DOCUMENT","http://nfe.fazenda.df.gov.br/nfe",,,; 
				"https://dec.fazenda.df.gov.br/dec/ServiceRecepcao.asmx")	
		Else
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao/nfeRecepcaoLote",; 
				"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao",,,; 
				"https://homologacao.nfe.fazenda.sp.gov.br:443/nfeWEB/services/NfeRecepcaoSoap")
		EndIf
		
		::Init()
		::cnfeRecepcaoLoteResult :=  WSAdvValue( oXmlRet,"_NFERECEPCAOLOTERESPONSE:_NFERECEPCAOLOTERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
		If ::cnfeRecepcaoLoteResult==Nil //SP
			::cnfeRecepcaoLoteResult :=  WSAdvValue( oXmlRet,"_P49_NFERECEPCAOLOTERESPONSE:_P49_NFERECEPCAOLOTERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
		EndIf
		If ::cnfeRecepcaoLoteResult==Nil
			//--------------------------------------------------
			//Procura o namespace criado pela SEF
			//--------------------------------------------------
			cXML := Upper(XMLSaveStr(oxmlret,.F.))
			nX   := At('NFERECEPCAOLOTERESPONSE',cXml)-1
			nY   := Rat("<",substr(Upper(XMLSaveStr(oxmlret,.F.)),1,nX))+1
			cPrefixo := SubStr(cXml,nY,nX-nY)
			If !Empty(cPrefixo)
				::cnfeRecepcaoLoteResult :=  WSAdvValue( oXmlRet,"_"+cPrefixo+"_NFERECEPCAOLOTERESPONSE:_"+cPrefixo+"_NFERECEPCAOLOTERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 
			EndIf
		EndIf                    
	//--------------------------------------------------
	//Client dos Webservices versao 2.0 da NF-e
	//--------------------------------------------------	
	Case cVersao>="2.00"
		Do Case
			Case ".sp.//" $ Self:_URL
	      		cSoap += '<nfeRecepcaoLote2 xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao2">'
	      		cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"                                 	
				cSoap += "</nfeRecepcaoLote2>"
			// Caso for a SEFAZ do estado do CE ou MS
			Case ".ce." $ Self:_URL .Or. ".ms." $ Self:_URL
				// Adiciona o header que a SEFAZ dos estados do CE e MS exigem
				aADD(::_HEADOUT, 'Content-Type: application/soap+xml; charset=utf-8')
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"
			Otherwise
				cSoap += '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao2">'
				cSoap += ::cnfeDadosMsg
				cSoap += "</nfeDadosMsg>"                                 	
        EndCase
        If "sefaz.mt." $ Self:_URL  .Or. "sefaz.am."  $ Self:_URL
				oXmlRet := SvcSoapCall(	Self,cSoap,; 
					"http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao2/nfeRecepcaoLote2",; 
					"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao2",::cnfeCabecMsg,,; 
					"https://homologacao.sefaz.mt.gov.br/nfews/v2/services/NfeRecepcao2")        

		Else        	
        		oXmlRet := SvcSoapCall(	Self,cSoap,;
					"http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao2/nfeRecepcaoLote2",; 
					"DOCUMENTSOAP12","http://www.portalfiscal.inf.br/nfe/wsdl/NfeRecepcao2",::cnfeCabecMsg,,; 
					"https://hnfe.fazenda.mg.gov.br/nfe2/services/NfeRecepcao2")
		EndIf
		::Init()
		::cnfeRecepcaoLoteResult := Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_NFERECEPCAOLOTE2RESULT:_RETENVINFE","string",NIL,NIL,NIL,NIL,NIL,NIL),.F.))	      													 
		If Empty(Self:cnfeRecepcaoLoteResult)
			::cnfeRecepcaoLoteResult :=  Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_NFERECEPCAOLOTE2RESPONSE:_NFERECEPCAOLOTE2RESULT:_RETENVINFE","string",NIL,NIL,NIL,NIL,NIL),.F.))	 
		EndIf
		If Self:cnfeRecepcaoLoteResult==Nil .Or. Empty(Self:cnfeRecepcaoLoteResult)
			//--------------------------------------------------
			//Procura o namespace criado pela SEF
			//--------------------------------------------------
			cXML := Upper(XMLSaveStr(oxmlret,.F.))
			nX   := At('NFERECEPCAOLOTE2RESULT',cXml)-1
			nY   := Rat("<",substr(Upper(XMLSaveStr(oxmlret,.F.)),1,nX))+1
			cPrefixo := SubStr(cXml,nY,nX-nY)
			If !Empty(cPrefixo)
				::cnfeRecepcaoLoteResult :=  Upper(XMLSaveStr(WSAdvValue( oXmlRet,"_"+cPrefixo+"_NFERECEPCAOLOTE2RESULT:_RETENVINFE","string",NIL,NIL,NIL,NIL,NIL),.F.)) 
			EndIf
		EndIf
EndCase

END WSMETHOD

oXmlRet := NIL
Return .T.