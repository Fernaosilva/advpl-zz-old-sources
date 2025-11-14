#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost:8111/tsm/TSMINITIAL.apw?WSDL
Gerado em        08/12/10 14:42:09
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.100712
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _QJDRVZP ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSTSMINITIAL
------------------------------------------------------------------------------- */

WSCLIENT WSTSMINITIAL

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD STATUSCERTIFICADO
	WSMETHOD STATUSCONEXAO
	WSMETHOD STATUSENTIDADE
	WSMETHOD STATUSSEFAZ
	WSMETHOD VERSAOWSTSM

	WSDATA   _URL                      AS String
	WSDATA   cUSERTOKEN                AS string
	WSDATA   cURL                      AS string
	WSDATA   cCNPJ                     AS string
	WSDATA   cCPF                      AS string
	WSDATA   cIE                       AS string
	WSDATA   cUF                       AS string
	WSDATA   oWSSTATUSCERTIFICADORESULT AS TSMINITIAL_ARRAYOFDIGITALCERTIFICATE
	WSDATA   nSTATUSCONEXAORESULT      AS integer
	WSDATA   nSTATUSENTIDADERESULT     AS integer
	WSDATA   cSTATUSSEFAZRESULT        AS string
	WSDATA   cVERSAOWSTSMRESULT        AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSTSMINITIAL
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.100601A-20100707] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSTSMINITIAL
	::oWSSTATUSCERTIFICADORESULT := TSMINITIAL_ARRAYOFDIGITALCERTIFICATE():New()
Return

WSMETHOD RESET WSCLIENT WSTSMINITIAL
	::cUSERTOKEN         := NIL 
	::cURL               := NIL 
	::cCNPJ              := NIL 
	::cCPF               := NIL 
	::cIE                := NIL 
	::cUF                := NIL 
	::oWSSTATUSCERTIFICADORESULT := NIL 
	::nSTATUSCONEXAORESULT := NIL 
	::nSTATUSENTIDADERESULT := NIL 
	::cSTATUSSEFAZRESULT := NIL 
	::cVERSAOWSTSMRESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSTSMINITIAL
Local oClone := WSTSMINITIAL():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERTOKEN    := ::cUSERTOKEN
	oClone:cURL          := ::cURL
	oClone:cCNPJ         := ::cCNPJ
	oClone:cCPF          := ::cCPF
	oClone:cIE           := ::cIE
	oClone:cUF           := ::cUF
	oClone:oWSSTATUSCERTIFICADORESULT :=  IIF(::oWSSTATUSCERTIFICADORESULT = NIL , NIL ,::oWSSTATUSCERTIFICADORESULT:Clone() )
	oClone:nSTATUSCONEXAORESULT := ::nSTATUSCONEXAORESULT
	oClone:nSTATUSENTIDADERESULT := ::nSTATUSENTIDADERESULT
	oClone:cSTATUSSEFAZRESULT := ::cSTATUSSEFAZRESULT
	oClone:cVERSAOWSTSMRESULT := ::cVERSAOWSTSMRESULT
Return oClone

// WSDL Method STATUSCERTIFICADO of Service WSTSMINITIAL

WSMETHOD STATUSCERTIFICADO WSSEND cUSERTOKEN,cURL,cCNPJ,cCPF,cIE,cUF WSRECEIVE oWSSTATUSCERTIFICADORESULT WSCLIENT WSTSMINITIAL
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<STATUSCERTIFICADO xmlns="http://localhost:8111/tsminitial.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("URL", ::cURL, cURL , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("CPF", ::cCPF, cCPF , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("IE", ::cIE, cIE , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("UF", ::cUF, cUF , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += "</STATUSCERTIFICADO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8111/tsminitial.apw/STATUSCERTIFICADO",; 
	"DOCUMENT","http://localhost:8111/tsminitial.apw",,"1.031217",; 
	"http://localhost:8111/tsm/TSMINITIAL.apw")

::Init()
::oWSSTATUSCERTIFICADORESULT:SoapRecv( WSAdvValue( oXmlRet,"_STATUSCERTIFICADORESPONSE:_STATUSCERTIFICADORESULT","ARRAYOFDIGITALCERTIFICATE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method STATUSCONEXAO of Service WSTSMINITIAL

WSMETHOD STATUSCONEXAO WSSEND cUSERTOKEN,cURL WSRECEIVE nSTATUSCONEXAORESULT WSCLIENT WSTSMINITIAL
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<STATUSCONEXAO xmlns="http://localhost:8111/tsminitial.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("URL", ::cURL, cURL , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += "</STATUSCONEXAO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8111/tsminitial.apw/STATUSCONEXAO",; 
	"DOCUMENT","http://localhost:8111/tsminitial.apw",,"1.031217",; 
	"http://localhost:8111/tsm/TSMINITIAL.apw")

::Init()
::nSTATUSCONEXAORESULT :=  WSAdvValue( oXmlRet,"_STATUSCONEXAORESPONSE:_STATUSCONEXAORESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method STATUSENTIDADE of Service WSTSMINITIAL

WSMETHOD STATUSENTIDADE WSSEND cUSERTOKEN,cURL,cCNPJ,cCPF,cIE,cUF WSRECEIVE nSTATUSENTIDADERESULT WSCLIENT WSTSMINITIAL
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<STATUSENTIDADE xmlns="http://localhost:8111/tsminitial.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("URL", ::cURL, cURL , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("CPF", ::cCPF, cCPF , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("IE", ::cIE, cIE , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("UF", ::cUF, cUF , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += "</STATUSENTIDADE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8111/tsminitial.apw/STATUSENTIDADE",; 
	"DOCUMENT","http://localhost:8111/tsminitial.apw",,"1.031217",; 
	"http://localhost:8111/tsm/TSMINITIAL.apw")

::Init()
::nSTATUSENTIDADERESULT :=  WSAdvValue( oXmlRet,"_STATUSENTIDADERESPONSE:_STATUSENTIDADERESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method STATUSSEFAZ of Service WSTSMINITIAL

WSMETHOD STATUSSEFAZ WSSEND cUSERTOKEN,cURL,cCNPJ,cCPF,cIE,cUF WSRECEIVE cSTATUSSEFAZRESULT WSCLIENT WSTSMINITIAL
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<STATUSSEFAZ xmlns="http://localhost:8111/tsminitial.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("URL", ::cURL, cURL , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("CPF", ::cCPF, cCPF , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("IE", ::cIE, cIE , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("UF", ::cUF, cUF , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += "</STATUSSEFAZ>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8111/tsminitial.apw/STATUSSEFAZ",; 
	"DOCUMENT","http://localhost:8111/tsminitial.apw",,"1.031217",; 
	"http://localhost:8111/tsm/TSMINITIAL.apw")

::Init()
::cSTATUSSEFAZRESULT :=  WSAdvValue( oXmlRet,"_STATUSSEFAZRESPONSE:_STATUSSEFAZRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method VERSAOWSTSM of Service WSTSMINITIAL

WSMETHOD VERSAOWSTSM WSSEND cUSERTOKEN WSRECEIVE cVERSAOWSTSMRESULT WSCLIENT WSTSMINITIAL
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<VERSAOWSTSM xmlns="http://localhost:8111/tsminitial.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += "</VERSAOWSTSM>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8111/tsminitial.apw/VERSAOWSTSM",; 
	"DOCUMENT","http://localhost:8111/tsminitial.apw",,"1.031217",; 
	"http://localhost:8111/tsm/TSMINITIAL.apw")

::Init()
::cVERSAOWSTSMRESULT :=  WSAdvValue( oXmlRet,"_VERSAOWSTSMRESPONSE:_VERSAOWSTSMRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ARRAYOFDIGITALCERTIFICATE

WSSTRUCT TSMINITIAL_ARRAYOFDIGITALCERTIFICATE
	WSDATA   oWSDIGITALCERTIFICATE     AS TSMINITIAL_DIGITALCERTIFICATE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSMINITIAL_ARRAYOFDIGITALCERTIFICATE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSMINITIAL_ARRAYOFDIGITALCERTIFICATE
	::oWSDIGITALCERTIFICATE := {} // Array Of  TSMINITIAL_DIGITALCERTIFICATE():New()
Return

WSMETHOD CLONE WSCLIENT TSMINITIAL_ARRAYOFDIGITALCERTIFICATE
	Local oClone := TSMINITIAL_ARRAYOFDIGITALCERTIFICATE():NEW()
	oClone:oWSDIGITALCERTIFICATE := NIL
	If ::oWSDIGITALCERTIFICATE <> NIL 
		oClone:oWSDIGITALCERTIFICATE := {}
		aEval( ::oWSDIGITALCERTIFICATE , { |x| aadd( oClone:oWSDIGITALCERTIFICATE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSMINITIAL_ARRAYOFDIGITALCERTIFICATE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_DIGITALCERTIFICATE","DIGITALCERTIFICATE",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSDIGITALCERTIFICATE , TSMINITIAL_DIGITALCERTIFICATE():New() )
			::oWSDIGITALCERTIFICATE[len(::oWSDIGITALCERTIFICATE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure DIGITALCERTIFICATE

WSSTRUCT TSMINITIAL_DIGITALCERTIFICATE
	WSDATA   nCERTIFICATETYPE          AS integer
	WSDATA   cISSUER                   AS base64Binary
	WSDATA   cSUBJECT                  AS string
	WSDATA   dVALIDFROM                AS date
	WSDATA   dVALIDTO                  AS date
	WSDATA   cVERSION                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSMINITIAL_DIGITALCERTIFICATE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSMINITIAL_DIGITALCERTIFICATE
Return

WSMETHOD CLONE WSCLIENT TSMINITIAL_DIGITALCERTIFICATE
	Local oClone := TSMINITIAL_DIGITALCERTIFICATE():NEW()
	oClone:nCERTIFICATETYPE     := ::nCERTIFICATETYPE
	oClone:cISSUER              := ::cISSUER
	oClone:cSUBJECT             := ::cSUBJECT
	oClone:dVALIDFROM           := ::dVALIDFROM
	oClone:dVALIDTO             := ::dVALIDTO
	oClone:cVERSION             := ::cVERSION
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSMINITIAL_DIGITALCERTIFICATE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nCERTIFICATETYPE   :=  WSAdvValue( oResponse,"_CERTIFICATETYPE","integer",NIL,"Property nCERTIFICATETYPE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cISSUER            :=  WSAdvValue( oResponse,"_ISSUER","base64Binary",NIL,"Property cISSUER as s:base64Binary on SOAP Response not found.",NIL,"SB",NIL,NIL) 
	::cSUBJECT           :=  WSAdvValue( oResponse,"_SUBJECT","string",NIL,"Property cSUBJECT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::dVALIDFROM         :=  WSAdvValue( oResponse,"_VALIDFROM","date",NIL,"Property dVALIDFROM as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dVALIDTO           :=  WSAdvValue( oResponse,"_VALIDTO","date",NIL,"Property dVALIDTO as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cVERSION           :=  WSAdvValue( oResponse,"_VERSION","string",NIL,"Property cVERSION as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return


