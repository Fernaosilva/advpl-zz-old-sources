#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://spod1205:5700/ws/SAAS.apw?WSDL
Gerado em        07/18/14 09:27:08
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.110208
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _AMKLKQR ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSSAAS
------------------------------------------------------------------------------- */

WSCLIENT WSSAAS

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CHKUMOVIMAGE
	WSMETHOD CONSULTENV
	WSMETHOD CREATEENV
	WSMETHOD CREATEUMOVME
	WSMETHOD SENDUMOVIMAGE
	WSMETHOD SETAPPINI

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   oWSUMOVIMGCHK             AS SAAS_TUMOVIMGCHK
	WSDATA   cCHKUMOVIMAGERESULT       AS string
	WSDATA   cCNPJ                     AS string
	WSDATA   oWSCONSULTENVRESULT       AS SAAS_ACESSO
	WSDATA   oWSCLIENTE                AS SAAS_ACLIENTE
	WSDATA   oWSCREATEENVRESULT        AS SAAS_ACESSO
	WSDATA   oWSCREATEUMOVMERESULT     AS SAAS_TUMOVME
	WSDATA   oWSUMOVIMAGE              AS SAAS_TUMOVIMAGE
	WSDATA   cSENDUMOVIMAGERESULT      AS string
	WSDATA   cAPPINFO                  AS string
	WSDATA   oWSSETAPPINIRESULT        AS SAAS_APPINIINFO

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSTUMOVIMGCHK            AS SAAS_TUMOVIMGCHK
	WSDATA   oWSACLIENTE               AS SAAS_ACLIENTE
	WSDATA   oWSTUMOVIMAGE             AS SAAS_TUMOVIMAGE

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSSAAS
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.121227P-20131106] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSSAAS
	::oWSUMOVIMGCHK      := SAAS_TUMOVIMGCHK():New()
	::oWSCONSULTENVRESULT := SAAS_ACESSO():New()
	::oWSCLIENTE         := SAAS_ACLIENTE():New()
	::oWSCREATEENVRESULT := SAAS_ACESSO():New()
	::oWSCREATEUMOVMERESULT := SAAS_TUMOVME():New()
	::oWSUMOVIMAGE       := SAAS_TUMOVIMAGE():New()
	::oWSSETAPPINIRESULT := SAAS_APPINIINFO():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSTUMOVIMGCHK     := ::oWSUMOVIMGCHK
	::oWSACLIENTE        := ::oWSCLIENTE
	::oWSTUMOVIMAGE      := ::oWSUMOVIMAGE
Return

WSMETHOD RESET WSCLIENT WSSAAS
	::oWSUMOVIMGCHK      := NIL 
	::cCHKUMOVIMAGERESULT := NIL 
	::cCNPJ              := NIL 
	::oWSCONSULTENVRESULT := NIL 
	::oWSCLIENTE         := NIL 
	::oWSCREATEENVRESULT := NIL 
	::oWSCREATEUMOVMERESULT := NIL 
	::oWSUMOVIMAGE       := NIL 
	::cSENDUMOVIMAGERESULT := NIL 
	::cAPPINFO           := NIL 
	::oWSSETAPPINIRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSTUMOVIMGCHK     := NIL
	::oWSACLIENTE        := NIL
	::oWSTUMOVIMAGE      := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSSAAS
Local oClone := WSSAAS():New()
	oClone:_URL          := ::_URL 
	oClone:oWSUMOVIMGCHK :=  IIF(::oWSUMOVIMGCHK = NIL , NIL ,::oWSUMOVIMGCHK:Clone() )
	oClone:cCHKUMOVIMAGERESULT := ::cCHKUMOVIMAGERESULT
	oClone:cCNPJ         := ::cCNPJ
	oClone:oWSCONSULTENVRESULT :=  IIF(::oWSCONSULTENVRESULT = NIL , NIL ,::oWSCONSULTENVRESULT:Clone() )
	oClone:oWSCLIENTE    :=  IIF(::oWSCLIENTE = NIL , NIL ,::oWSCLIENTE:Clone() )
	oClone:oWSCREATEENVRESULT :=  IIF(::oWSCREATEENVRESULT = NIL , NIL ,::oWSCREATEENVRESULT:Clone() )
	oClone:oWSCREATEUMOVMERESULT :=  IIF(::oWSCREATEUMOVMERESULT = NIL , NIL ,::oWSCREATEUMOVMERESULT:Clone() )
	oClone:oWSUMOVIMAGE  :=  IIF(::oWSUMOVIMAGE = NIL , NIL ,::oWSUMOVIMAGE:Clone() )
	oClone:cSENDUMOVIMAGERESULT := ::cSENDUMOVIMAGERESULT
	oClone:cAPPINFO      := ::cAPPINFO
	oClone:oWSSETAPPINIRESULT :=  IIF(::oWSSETAPPINIRESULT = NIL , NIL ,::oWSSETAPPINIRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSTUMOVIMGCHK := oClone:oWSUMOVIMGCHK
	oClone:oWSACLIENTE   := oClone:oWSCLIENTE
	oClone:oWSTUMOVIMAGE := oClone:oWSUMOVIMAGE
Return oClone

// WSDL Method CHKUMOVIMAGE of Service WSSAAS

WSMETHOD CHKUMOVIMAGE WSSEND oWSUMOVIMGCHK WSRECEIVE cCHKUMOVIMAGERESULT WSCLIENT WSSAAS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CHKUMOVIMAGE xmlns="http://spod1205:5700/">'
cSoap += WSSoapValue("UMOVIMGCHK", ::oWSUMOVIMGCHK, oWSUMOVIMGCHK , "TUMOVIMGCHK", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CHKUMOVIMAGE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://spod1205:5700/CHKUMOVIMAGE",; 
	"DOCUMENT","http://spod1205:5700/",,"1.031217",; 
	"http://spod1205:5700/ws/SAAS.apw")

::Init()
::cCHKUMOVIMAGERESULT :=  WSAdvValue( oXmlRet,"_CHKUMOVIMAGERESPONSE:_CHKUMOVIMAGERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CONSULTENV of Service WSSAAS

WSMETHOD CONSULTENV WSSEND cCNPJ WSRECEIVE oWSCONSULTENVRESULT WSCLIENT WSSAAS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONSULTENV xmlns="http://spod1205:5700/">'
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CONSULTENV>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://spod1205:5700/CONSULTENV",; 
	"DOCUMENT","http://spod1205:5700/",,"1.031217",; 
	"http://spod1205:5700/ws/SAAS.apw")

::Init()
::oWSCONSULTENVRESULT:SoapRecv( WSAdvValue( oXmlRet,"_CONSULTENVRESPONSE:_CONSULTENVRESULT","ACESSO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CREATEENV of Service WSSAAS

WSMETHOD CREATEENV WSSEND oWSCLIENTE WSRECEIVE oWSCREATEENVRESULT WSCLIENT WSSAAS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CREATEENV xmlns="http://spod1205:5700/">'
cSoap += WSSoapValue("CLIENTE", ::oWSCLIENTE, oWSCLIENTE , "ACLIENTE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CREATEENV>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://spod1205:5700/CREATEENV",; 
	"DOCUMENT","http://spod1205:5700/",,"1.031217",; 
	"http://spod1205:5700/ws/SAAS.apw")

::Init()
::oWSCREATEENVRESULT:SoapRecv( WSAdvValue( oXmlRet,"_CREATEENVRESPONSE:_CREATEENVRESULT","ACESSO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CREATEUMOVME of Service WSSAAS

WSMETHOD CREATEUMOVME WSSEND cCNPJ WSRECEIVE oWSCREATEUMOVMERESULT WSCLIENT WSSAAS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CREATEUMOVME xmlns="http://spod1205:5700/">'
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CREATEUMOVME>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://spod1205:5700/CREATEUMOVME",; 
	"DOCUMENT","http://spod1205:5700/",,"1.031217",; 
	"http://spod1205:5700/ws/SAAS.apw")

::Init()
::oWSCREATEUMOVMERESULT:SoapRecv( WSAdvValue( oXmlRet,"_CREATEUMOVMERESPONSE:_CREATEUMOVMERESULT","TUMOVME",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SENDUMOVIMAGE of Service WSSAAS

WSMETHOD SENDUMOVIMAGE WSSEND oWSUMOVIMAGE WSRECEIVE cSENDUMOVIMAGERESULT WSCLIENT WSSAAS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SENDUMOVIMAGE xmlns="http://spod1205:5700/">'
cSoap += WSSoapValue("UMOVIMAGE", ::oWSUMOVIMAGE, oWSUMOVIMAGE , "TUMOVIMAGE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</SENDUMOVIMAGE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://spod1205:5700/SENDUMOVIMAGE",; 
	"DOCUMENT","http://spod1205:5700/",,"1.031217",; 
	"http://spod1205:5700/ws/SAAS.apw")

::Init()
::cSENDUMOVIMAGERESULT :=  WSAdvValue( oXmlRet,"_SENDUMOVIMAGERESPONSE:_SENDUMOVIMAGERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SETAPPINI of Service WSSAAS

WSMETHOD SETAPPINI WSSEND cAPPINFO WSRECEIVE oWSSETAPPINIRESULT WSCLIENT WSSAAS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SETAPPINI xmlns="http://spod1205:5700/">'
cSoap += WSSoapValue("APPINFO", ::cAPPINFO, cAPPINFO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</SETAPPINI>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://spod1205:5700/SETAPPINI",; 
	"DOCUMENT","http://spod1205:5700/",,"1.031217",; 
	"http://spod1205:5700/ws/SAAS.apw")

::Init()
::oWSSETAPPINIRESULT:SoapRecv( WSAdvValue( oXmlRet,"_SETAPPINIRESPONSE:_SETAPPINIRESULT","APPINIINFO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure TUMOVIMGCHK

WSSTRUCT SAAS_TUMOVIMGCHK
	WSDATA   cCNPJ                     AS string
	WSDATA   cCODIGO                   AS string
	WSDATA   cENTIDADE                 AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SAAS_TUMOVIMGCHK
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SAAS_TUMOVIMGCHK
Return

WSMETHOD CLONE WSCLIENT SAAS_TUMOVIMGCHK
	Local oClone := SAAS_TUMOVIMGCHK():NEW()
	oClone:cCNPJ                := ::cCNPJ
	oClone:cCODIGO              := ::cCODIGO
	oClone:cENTIDADE            := ::cENTIDADE
Return oClone

WSMETHOD SOAPSEND WSCLIENT SAAS_TUMOVIMGCHK
	Local cSoap := ""
	cSoap += WSSoapValue("CNPJ", ::cCNPJ, ::cCNPJ , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CODIGO", ::cCODIGO, ::cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ENTIDADE", ::cENTIDADE, ::cENTIDADE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure ACESSO

WSSTRUCT SAAS_ACESSO
	WSDATA   cAMBIENTE                 AS string
	WSDATA   cCNPJ                     AS string
	WSDATA   lLCREATED                 AS boolean
	WSDATA   lLEXIST                   AS boolean
	WSDATA   cMSG                      AS string
	WSDATA   cPORTA                    AS string
	WSDATA   cPROGRAMA                 AS string
	WSDATA   cSENHA                    AS string
	WSDATA   cSERVIDOR                 AS string
	WSDATA   cURLACESSO                AS string
	WSDATA   cUSUARIO                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SAAS_ACESSO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SAAS_ACESSO
Return

WSMETHOD CLONE WSCLIENT SAAS_ACESSO
	Local oClone := SAAS_ACESSO():NEW()
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:cCNPJ                := ::cCNPJ
	oClone:lLCREATED            := ::lLCREATED
	oClone:lLEXIST              := ::lLEXIST
	oClone:cMSG                 := ::cMSG
	oClone:cPORTA               := ::cPORTA
	oClone:cPROGRAMA            := ::cPROGRAMA
	oClone:cSENHA               := ::cSENHA
	oClone:cSERVIDOR            := ::cSERVIDOR
	oClone:cURLACESSO           := ::cURLACESSO
	oClone:cUSUARIO             := ::cUSUARIO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SAAS_ACESSO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","string",NIL,"Property cAMBIENTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCNPJ              :=  WSAdvValue( oResponse,"_CNPJ","string",NIL,"Property cCNPJ as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lLCREATED          :=  WSAdvValue( oResponse,"_LCREATED","boolean",NIL,"Property lLCREATED as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
	::lLEXIST            :=  WSAdvValue( oResponse,"_LEXIST","boolean",NIL,"Property lLEXIST as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
	::cMSG               :=  WSAdvValue( oResponse,"_MSG","string",NIL,"Property cMSG as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPORTA             :=  WSAdvValue( oResponse,"_PORTA","string",NIL,"Property cPORTA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPROGRAMA          :=  WSAdvValue( oResponse,"_PROGRAMA","string",NIL,"Property cPROGRAMA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cSENHA             :=  WSAdvValue( oResponse,"_SENHA","string",NIL,"Property cSENHA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cSERVIDOR          :=  WSAdvValue( oResponse,"_SERVIDOR","string",NIL,"Property cSERVIDOR as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cURLACESSO         :=  WSAdvValue( oResponse,"_URLACESSO","string",NIL,"Property cURLACESSO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cUSUARIO           :=  WSAdvValue( oResponse,"_USUARIO","string",NIL,"Property cUSUARIO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ACLIENTE

WSSTRUCT SAAS_ACLIENTE
	WSDATA   cBAIRRO                   AS string OPTIONAL
	WSDATA   cCEP                      AS string OPTIONAL
	WSDATA   cCIDADE                   AS string OPTIONAL
	WSDATA   cCNPJ                     AS string
	WSDATA   cCODIGOTOTVS              AS string
	WSDATA   cCONTATO                  AS string OPTIONAL
	WSDATA   cEMAIL                    AS string OPTIONAL
	WSDATA   cENDERECO                 AS string OPTIONAL
	WSDATA   cIE                       AS string OPTIONAL
	WSDATA   cLICENSE                  AS string
	WSDATA   cLOJATOTVS                AS string
	WSDATA   cRAZAOSOCIAL              AS string
	WSDATA   cTELEFONE                 AS string OPTIONAL
	WSDATA   cUF                       AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SAAS_ACLIENTE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SAAS_ACLIENTE
Return

WSMETHOD CLONE WSCLIENT SAAS_ACLIENTE
	Local oClone := SAAS_ACLIENTE():NEW()
	oClone:cBAIRRO              := ::cBAIRRO
	oClone:cCEP                 := ::cCEP
	oClone:cCIDADE              := ::cCIDADE
	oClone:cCNPJ                := ::cCNPJ
	oClone:cCODIGOTOTVS         := ::cCODIGOTOTVS
	oClone:cCONTATO             := ::cCONTATO
	oClone:cEMAIL               := ::cEMAIL
	oClone:cENDERECO            := ::cENDERECO
	oClone:cIE                  := ::cIE
	oClone:cLICENSE             := ::cLICENSE
	oClone:cLOJATOTVS           := ::cLOJATOTVS
	oClone:cRAZAOSOCIAL         := ::cRAZAOSOCIAL
	oClone:cTELEFONE            := ::cTELEFONE
	oClone:cUF                  := ::cUF
Return oClone

WSMETHOD SOAPSEND WSCLIENT SAAS_ACLIENTE
	Local cSoap := ""
	cSoap += WSSoapValue("BAIRRO", ::cBAIRRO, ::cBAIRRO , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CEP", ::cCEP, ::cCEP , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CIDADE", ::cCIDADE, ::cCIDADE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CNPJ", ::cCNPJ, ::cCNPJ , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CODIGOTOTVS", ::cCODIGOTOTVS, ::cCODIGOTOTVS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CONTATO", ::cCONTATO, ::cCONTATO , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EMAIL", ::cEMAIL, ::cEMAIL , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ENDERECO", ::cENDERECO, ::cENDERECO , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("IE", ::cIE, ::cIE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LICENSE", ::cLICENSE, ::cLICENSE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOJATOTVS", ::cLOJATOTVS, ::cLOJATOTVS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RAZAOSOCIAL", ::cRAZAOSOCIAL, ::cRAZAOSOCIAL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TELEFONE", ::cTELEFONE, ::cTELEFONE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("UF", ::cUF, ::cUF , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure TUMOVME

WSSTRUCT SAAS_TUMOVME
	WSDATA   cAMBIENTE                 AS string
	WSDATA   cTOKEN                    AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SAAS_TUMOVME
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SAAS_TUMOVME
Return

WSMETHOD CLONE WSCLIENT SAAS_TUMOVME
	Local oClone := SAAS_TUMOVME():NEW()
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:cTOKEN               := ::cTOKEN
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SAAS_TUMOVME
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","string",NIL,"Property cAMBIENTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTOKEN             :=  WSAdvValue( oResponse,"_TOKEN","string",NIL,"Property cTOKEN as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure TUMOVIMAGE

WSSTRUCT SAAS_TUMOVIMAGE
	WSDATA   cCNPJ                     AS string
	WSDATA   cCODIGO                   AS string
	WSDATA   cENTIDADE                 AS string
	WSDATA   cEXT                      AS string
	WSDATA   cIMAGE                    AS base64Binary
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SAAS_TUMOVIMAGE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SAAS_TUMOVIMAGE
Return

WSMETHOD CLONE WSCLIENT SAAS_TUMOVIMAGE
	Local oClone := SAAS_TUMOVIMAGE():NEW()
	oClone:cCNPJ                := ::cCNPJ
	oClone:cCODIGO              := ::cCODIGO
	oClone:cENTIDADE            := ::cENTIDADE
	oClone:cEXT                 := ::cEXT
	oClone:cIMAGE               := ::cIMAGE
Return oClone

WSMETHOD SOAPSEND WSCLIENT SAAS_TUMOVIMAGE
	Local cSoap := ""
	cSoap += WSSoapValue("CNPJ", ::cCNPJ, ::cCNPJ , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CODIGO", ::cCODIGO, ::cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ENTIDADE", ::cENTIDADE, ::cENTIDADE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EXT", ::cEXT, ::cEXT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("IMAGE", ::cIMAGE, ::cIMAGE , "base64Binary", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure APPINIINFO

WSSTRUCT SAAS_APPINIINFO
	WSDATA   cINFO                     AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SAAS_APPINIINFO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SAAS_APPINIINFO
Return

WSMETHOD CLONE WSCLIENT SAAS_APPINIINFO
	Local oClone := SAAS_APPINIINFO():NEW()
	oClone:cINFO                := ::cINFO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SAAS_APPINIINFO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cINFO              :=  WSAdvValue( oResponse,"_INFO","string",NIL,"Property cINFO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return


