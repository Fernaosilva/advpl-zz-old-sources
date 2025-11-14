#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    https://homnfe.sefaz.am.gov.br/WSCadastroCLeHomologacao/CleCadastro?wsdl
Gerado em        01/20/11 11:20:20
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.101007
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _EIRERHI ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSCleCadastro
------------------------------------------------------------------------------- */

WSCLIENT WSCleCadastro

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD cleCadastroLote

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   ccleCabecMsg              AS string
	WSDATA   ccleDadosMsg              AS string
	WSDATA   ccleCadastroLoteResult    AS string
	WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL 	

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSCleCadastro
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.100812P-20101130] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSCleCadastro
Return

WSMETHOD RESET WSCLIENT WSCleCadastro
	::ccleCabecMsg       := NIL 
	::ccleDadosMsg       := NIL 
	::ccleCadastroLoteResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSCleCadastro
Local oClone := WSCleCadastro():New()
	oClone:_URL          := ::_URL 
	oClone:ccleCabecMsg  := ::ccleCabecMsg
	oClone:ccleDadosMsg  := ::ccleDadosMsg
	oClone:ccleCadastroLoteResult := ::ccleCadastroLoteResult
Return oClone

// WSDL Method cleCadastroLote of Service WSCleCadastro

WSMETHOD cleCadastroLote WSSEND ccleCabecMsg,ccleDadosMsg WSRECEIVE ccleCadastroLoteResult WSCLIENT WSCleCadastro
	
	Local cSoap := "" , oXmlRet
	Local cSave    := GetSrvProfString("CLE_SAVEWSDL"," ")
	Local lGrava   := "1"$cSave .Or. "9"$cSave
	
	WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<cleCadastroLote xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/CleCadastro">'
cSoap += WSSoapValue("cleCabecMsg", ::ccleCabecMsg, ccleCabecMsg , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cleDadosMsg", ::ccleDadosMsg, ccleDadosMsg , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</cleCadastroLote>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.portalfiscal.inf.br/nfe/wsdl/CleCadastro/cleCadastroLote",; 
	"DOCUMENT","http://www.portalfiscal.inf.br/nfe/wsdl/CleCadastro",,,; 
	Self:_URL)

::Init()
::ccleCadastroLoteResult :=  WSAdvValue( oXmlRet,"_CLECADASTROLOTERESPONSE:_CLECADASTROLOTERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,"xs") 

END WSMETHOD

oXmlRet := NIL
Return .T.



