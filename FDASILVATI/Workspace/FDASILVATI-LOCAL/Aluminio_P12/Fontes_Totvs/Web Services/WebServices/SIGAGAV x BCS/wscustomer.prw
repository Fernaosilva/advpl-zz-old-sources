#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSCUSTOMER.apw?WSDL
Gerado em        03/03/09 09:27:01
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.080707
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _NARVIGX ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSCUSTOMER
------------------------------------------------------------------------------- */

WSCLIENT WSWSCUSTOMER

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD EXCCUSTOMER
	WSMETHOD GETHEADER
	WSMETHOD GETTYPEOFADDRESS
	WSMETHOD GETTYPEOFPHONE
	WSMETHOD INCCUSTOMER

	WSDATA   _URL                      AS String
	WSDATA   cUSERCODE                 AS string
	WSDATA   cCUSTOMERID               AS string
	WSDATA   cCUSTOMERLJ               AS string
	WSDATA   lEXCCUSTOMERRESULT        AS boolean
	WSDATA   cHEADERTYPE               AS string
	WSDATA   oWSGETHEADERRESULT        AS WSCUSTOMER_ARRAYOFBRWHEADER
	WSDATA   oWSGETTYPEOFADDRESSRESULT AS WSCUSTOMER_ARRAYOFGENERICSTRUCT
	WSDATA   oWSGETTYPEOFPHONERESULT   AS WSCUSTOMER_ARRAYOFGENERICSTRUCT
	WSDATA   oWSCUSTOMER               AS WSCUSTOMER_CUSTOMERVIEW2
	WSDATA   cINCCUSTOMERRESULT        AS string

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSCUSTOMERVIEW2          AS WSCUSTOMER_CUSTOMERVIEW2

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSCUSTOMER
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080806P-20090121] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSCUSTOMER
	::oWSGETHEADERRESULT := WSCUSTOMER_ARRAYOFBRWHEADER():New()
	::oWSGETTYPEOFADDRESSRESULT := WSCUSTOMER_ARRAYOFGENERICSTRUCT():New()
	::oWSGETTYPEOFPHONERESULT := WSCUSTOMER_ARRAYOFGENERICSTRUCT():New()
	::oWSCUSTOMER        := WSCUSTOMER_CUSTOMERVIEW2():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSCUSTOMERVIEW2   := ::oWSCUSTOMER
Return

WSMETHOD RESET WSCLIENT WSWSCUSTOMER
	::cUSERCODE          := NIL 
	::cCUSTOMERID        := NIL 
	::cCUSTOMERLJ        := NIL 
	::lEXCCUSTOMERRESULT := NIL 
	::cHEADERTYPE        := NIL 
	::oWSGETHEADERRESULT := NIL 
	::oWSGETTYPEOFADDRESSRESULT := NIL 
	::oWSGETTYPEOFPHONERESULT := NIL 
	::oWSCUSTOMER        := NIL 
	::cINCCUSTOMERRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSCUSTOMERVIEW2   := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSCUSTOMER
Local oClone := WSWSCUSTOMER():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERCODE     := ::cUSERCODE
	oClone:cCUSTOMERID   := ::cCUSTOMERID
	oClone:cCUSTOMERLJ   := ::cCUSTOMERLJ
	oClone:lEXCCUSTOMERRESULT := ::lEXCCUSTOMERRESULT
	oClone:cHEADERTYPE   := ::cHEADERTYPE
	oClone:oWSGETHEADERRESULT :=  IIF(::oWSGETHEADERRESULT = NIL , NIL ,::oWSGETHEADERRESULT:Clone() )
	oClone:oWSGETTYPEOFADDRESSRESULT :=  IIF(::oWSGETTYPEOFADDRESSRESULT = NIL , NIL ,::oWSGETTYPEOFADDRESSRESULT:Clone() )
	oClone:oWSGETTYPEOFPHONERESULT :=  IIF(::oWSGETTYPEOFPHONERESULT = NIL , NIL ,::oWSGETTYPEOFPHONERESULT:Clone() )
	oClone:oWSCUSTOMER   :=  IIF(::oWSCUSTOMER = NIL , NIL ,::oWSCUSTOMER:Clone() )
	oClone:cINCCUSTOMERRESULT := ::cINCCUSTOMERRESULT

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSCUSTOMERVIEW2 := oClone:oWSCUSTOMER
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method EXCCUSTOMER of Service WSWSCUSTOMER
------------------------------------------------------------------------------- */

WSMETHOD EXCCUSTOMER WSSEND cUSERCODE,cCUSTOMERID,cCUSTOMERLJ WSRECEIVE lEXCCUSTOMERRESULT WSCLIENT WSWSCUSTOMER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<EXCCUSTOMER xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CUSTOMERID", ::cCUSTOMERID, cCUSTOMERID , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CUSTOMERLJ", ::cCUSTOMERLJ, cCUSTOMERLJ , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</EXCCUSTOMER>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/EXCCUSTOMER",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSCUSTOMER.apw")

::Init()
::lEXCCUSTOMERRESULT :=  WSAdvValue( oXmlRet,"_EXCCUSTOMERRESPONSE:_EXCCUSTOMERRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method GETHEADER of Service WSWSCUSTOMER
------------------------------------------------------------------------------- */

WSMETHOD GETHEADER WSSEND cHEADERTYPE WSRECEIVE oWSGETHEADERRESULT WSCLIENT WSWSCUSTOMER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETHEADER xmlns="http://localhost/">'
cSoap += WSSoapValue("HEADERTYPE", ::cHEADERTYPE, cHEADERTYPE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETHEADER>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/GETHEADER",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSCUSTOMER.apw")

::Init()
::oWSGETHEADERRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETHEADERRESPONSE:_GETHEADERRESULT","ARRAYOFBRWHEADER",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method GETTYPEOFADDRESS of Service WSWSCUSTOMER
------------------------------------------------------------------------------- */

WSMETHOD GETTYPEOFADDRESS WSSEND NULLPARAM WSRECEIVE oWSGETTYPEOFADDRESSRESULT WSCLIENT WSWSCUSTOMER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETTYPEOFADDRESS xmlns="http://localhost/">'
cSoap += "</GETTYPEOFADDRESS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/GETTYPEOFADDRESS",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSCUSTOMER.apw")

::Init()
::oWSGETTYPEOFADDRESSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETTYPEOFADDRESSRESPONSE:_GETTYPEOFADDRESSRESULT","ARRAYOFGENERICSTRUCT",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method GETTYPEOFPHONE of Service WSWSCUSTOMER
------------------------------------------------------------------------------- */

WSMETHOD GETTYPEOFPHONE WSSEND NULLPARAM WSRECEIVE oWSGETTYPEOFPHONERESULT WSCLIENT WSWSCUSTOMER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETTYPEOFPHONE xmlns="http://localhost/">'
cSoap += "</GETTYPEOFPHONE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/GETTYPEOFPHONE",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSCUSTOMER.apw")

::Init()
::oWSGETTYPEOFPHONERESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETTYPEOFPHONERESPONSE:_GETTYPEOFPHONERESULT","ARRAYOFGENERICSTRUCT",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method INCCUSTOMER of Service WSWSCUSTOMER
------------------------------------------------------------------------------- */

WSMETHOD INCCUSTOMER WSSEND cUSERCODE,cCUSTOMERID,oWSCUSTOMER WSRECEIVE cINCCUSTOMERRESULT WSCLIENT WSWSCUSTOMER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<INCCUSTOMER xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CUSTOMERID", ::cCUSTOMERID, cCUSTOMERID , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CUSTOMER", ::oWSCUSTOMER, oWSCUSTOMER , "CUSTOMERVIEW2", .T. , .F., 0 , NIL, .F.) 
cSoap += "</INCCUSTOMER>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/INCCUSTOMER",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSCUSTOMER.apw")

::Init()
::cINCCUSTOMERRESULT :=  WSAdvValue( oXmlRet,"_INCCUSTOMERRESPONSE:_INCCUSTOMERRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFBRWHEADER
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_ARRAYOFBRWHEADER
	WSDATA   oWSBRWHEADER              AS WSCUSTOMER_BRWHEADER OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_ARRAYOFBRWHEADER
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_ARRAYOFBRWHEADER
	::oWSBRWHEADER         := {} // Array Of  WSCUSTOMER_BRWHEADER():New()
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_ARRAYOFBRWHEADER
	Local oClone := WSCUSTOMER_ARRAYOFBRWHEADER():NEW()
	oClone:oWSBRWHEADER := NIL
	If ::oWSBRWHEADER <> NIL 
		oClone:oWSBRWHEADER := {}
		aEval( ::oWSBRWHEADER , { |x| aadd( oClone:oWSBRWHEADER , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCUSTOMER_ARRAYOFBRWHEADER
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_BRWHEADER","BRWHEADER",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSBRWHEADER , WSCUSTOMER_BRWHEADER():New() )
			::oWSBRWHEADER[len(::oWSBRWHEADER)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFGENERICSTRUCT
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_ARRAYOFGENERICSTRUCT
	WSDATA   oWSGENERICSTRUCT          AS WSCUSTOMER_GENERICSTRUCT OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_ARRAYOFGENERICSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_ARRAYOFGENERICSTRUCT
	::oWSGENERICSTRUCT     := {} // Array Of  WSCUSTOMER_GENERICSTRUCT():New()
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_ARRAYOFGENERICSTRUCT
	Local oClone := WSCUSTOMER_ARRAYOFGENERICSTRUCT():NEW()
	oClone:oWSGENERICSTRUCT := NIL
	If ::oWSGENERICSTRUCT <> NIL 
		oClone:oWSGENERICSTRUCT := {}
		aEval( ::oWSGENERICSTRUCT , { |x| aadd( oClone:oWSGENERICSTRUCT , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCUSTOMER_ARRAYOFGENERICSTRUCT
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_GENERICSTRUCT","GENERICSTRUCT",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSGENERICSTRUCT , WSCUSTOMER_GENERICSTRUCT():New() )
			::oWSGENERICSTRUCT[len(::oWSGENERICSTRUCT)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure CUSTOMERVIEW2
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_CUSTOMERVIEW2
	WSDATA   oWSADDRESSES              AS WSCUSTOMER_ARRAYOFADDRESSVIEW OPTIONAL
	WSDATA   cCUSTOMERCODE             AS string
	WSDATA   cDISTRICTID               AS string
	WSDATA   cEMAIL                    AS string
	WSDATA   cFEDERALID                AS string
	WSDATA   cHOMEPAGE                 AS string
	WSDATA   cNAME                     AS string
	WSDATA   cNICKNAME                 AS string
	WSDATA   cPAYMENTPLANCODE          AS string OPTIONAL
	WSDATA   cPESSOA                   AS string
	WSDATA   oWSPHONES                 AS WSCUSTOMER_ARRAYOFPHONEVIEW OPTIONAL
	WSDATA   cPRICETABLECODE           AS string OPTIONAL
	WSDATA   cSELLERCODE               AS string OPTIONAL
	WSDATA   cSTATEID                  AS string
	WSDATA   cTIPO                     AS string
	WSDATA   cUNITCUSTOMERCODE         AS string
	WSDATA   oWSUSERFIELDS             AS WSCUSTOMER_ARRAYOFUSERFIELD OPTIONAL
	WSDATA   cW1GCLIENTE               AS string
	WSDATA   cW1PIS                    AS string
	WSDATA   cW2COFINS                 AS string
	WSDATA   cW2CSLL                   AS string
	WSDATA   cW2IRRF                   AS string
	WSDATA   cW2OPTANTESIMPLES         AS string
	WSDATA   cW3CONTATO                AS string
	WSDATA   cW3DATAABERTURA           AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_CUSTOMERVIEW2
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_CUSTOMERVIEW2
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_CUSTOMERVIEW2
	Local oClone := WSCUSTOMER_CUSTOMERVIEW2():NEW()
	oClone:oWSADDRESSES         := IIF(::oWSADDRESSES = NIL , NIL , ::oWSADDRESSES:Clone() )
	oClone:cCUSTOMERCODE        := ::cCUSTOMERCODE
	oClone:cDISTRICTID          := ::cDISTRICTID
	oClone:cEMAIL               := ::cEMAIL
	oClone:cFEDERALID           := ::cFEDERALID
	oClone:cHOMEPAGE            := ::cHOMEPAGE
	oClone:cNAME                := ::cNAME
	oClone:cNICKNAME            := ::cNICKNAME
	oClone:cPAYMENTPLANCODE     := ::cPAYMENTPLANCODE
	oClone:cPESSOA              := ::cPESSOA
	oClone:oWSPHONES            := IIF(::oWSPHONES = NIL , NIL , ::oWSPHONES:Clone() )
	oClone:cPRICETABLECODE      := ::cPRICETABLECODE
	oClone:cSELLERCODE          := ::cSELLERCODE
	oClone:cSTATEID             := ::cSTATEID
	oClone:cTIPO                := ::cTIPO
	oClone:cUNITCUSTOMERCODE    := ::cUNITCUSTOMERCODE
	oClone:oWSUSERFIELDS        := IIF(::oWSUSERFIELDS = NIL , NIL , ::oWSUSERFIELDS:Clone() )
	oClone:cW1GCLIENTE          := ::cW1GCLIENTE
	oClone:cW1PIS               := ::cW1PIS
	oClone:cW2COFINS            := ::cW2COFINS
	oClone:cW2CSLL              := ::cW2CSLL
	oClone:cW2IRRF              := ::cW2IRRF
	oClone:cW2OPTANTESIMPLES    := ::cW2OPTANTESIMPLES
	oClone:cW3CONTATO           := ::cW3CONTATO
	oClone:cW3DATAABERTURA      := ::cW3DATAABERTURA
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCUSTOMER_CUSTOMERVIEW2
	Local cSoap := ""
	cSoap += WSSoapValue("ADDRESSES", ::oWSADDRESSES, ::oWSADDRESSES , "ARRAYOFADDRESSVIEW", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUSTOMERCODE", ::cCUSTOMERCODE, ::cCUSTOMERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DISTRICTID", ::cDISTRICTID, ::cDISTRICTID , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EMAIL", ::cEMAIL, ::cEMAIL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FEDERALID", ::cFEDERALID, ::cFEDERALID , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("HOMEPAGE", ::cHOMEPAGE, ::cHOMEPAGE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NAME", ::cNAME, ::cNAME , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NICKNAME", ::cNICKNAME, ::cNICKNAME , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PAYMENTPLANCODE", ::cPAYMENTPLANCODE, ::cPAYMENTPLANCODE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PESSOA", ::cPESSOA, ::cPESSOA , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PHONES", ::oWSPHONES, ::oWSPHONES , "ARRAYOFPHONEVIEW", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PRICETABLECODE", ::cPRICETABLECODE, ::cPRICETABLECODE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SELLERCODE", ::cSELLERCODE, ::cSELLERCODE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("STATEID", ::cSTATEID, ::cSTATEID , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TIPO", ::cTIPO, ::cTIPO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("UNITCUSTOMERCODE", ::cUNITCUSTOMERCODE, ::cUNITCUSTOMERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERFIELDS", ::oWSUSERFIELDS, ::oWSUSERFIELDS , "ARRAYOFUSERFIELD", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("W1GCLIENTE", ::cW1GCLIENTE, ::cW1GCLIENTE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("W1PIS", ::cW1PIS, ::cW1PIS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("W2COFINS", ::cW2COFINS, ::cW2COFINS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("W2CSLL", ::cW2CSLL, ::cW2CSLL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("W2IRRF", ::cW2IRRF, ::cW2IRRF , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("W2OPTANTESIMPLES", ::cW2OPTANTESIMPLES, ::cW2OPTANTESIMPLES , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("W3CONTATO", ::cW3CONTATO, ::cW3CONTATO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("W3DATAABERTURA", ::cW3DATAABERTURA, ::cW3DATAABERTURA , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure BRWHEADER
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_BRWHEADER
	WSDATA   cHEADERCOMBOBOX           AS string OPTIONAL
	WSDATA   nHEADERDEC                AS integer
	WSDATA   cHEADERF3                 AS string OPTIONAL
	WSDATA   cHEADERFIELD              AS string
	WSDATA   lHEADEROBLIG              AS boolean OPTIONAL
	WSDATA   cHEADERPICTURE            AS string
	WSDATA   nHEADERSIZE               AS integer
	WSDATA   cHEADERTITLE              AS string
	WSDATA   cHEADERTYPE               AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_BRWHEADER
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_BRWHEADER
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_BRWHEADER
	Local oClone := WSCUSTOMER_BRWHEADER():NEW()
	oClone:cHEADERCOMBOBOX      := ::cHEADERCOMBOBOX
	oClone:nHEADERDEC           := ::nHEADERDEC
	oClone:cHEADERF3            := ::cHEADERF3
	oClone:cHEADERFIELD         := ::cHEADERFIELD
	oClone:lHEADEROBLIG         := ::lHEADEROBLIG
	oClone:cHEADERPICTURE       := ::cHEADERPICTURE
	oClone:nHEADERSIZE          := ::nHEADERSIZE
	oClone:cHEADERTITLE         := ::cHEADERTITLE
	oClone:cHEADERTYPE          := ::cHEADERTYPE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCUSTOMER_BRWHEADER
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cHEADERCOMBOBOX    :=  WSAdvValue( oResponse,"_HEADERCOMBOBOX","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nHEADERDEC         :=  WSAdvValue( oResponse,"_HEADERDEC","integer",NIL,"Property nHEADERDEC as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cHEADERF3          :=  WSAdvValue( oResponse,"_HEADERF3","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHEADERFIELD       :=  WSAdvValue( oResponse,"_HEADERFIELD","string",NIL,"Property cHEADERFIELD as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lHEADEROBLIG       :=  WSAdvValue( oResponse,"_HEADEROBLIG","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::cHEADERPICTURE     :=  WSAdvValue( oResponse,"_HEADERPICTURE","string",NIL,"Property cHEADERPICTURE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nHEADERSIZE        :=  WSAdvValue( oResponse,"_HEADERSIZE","integer",NIL,"Property nHEADERSIZE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cHEADERTITLE       :=  WSAdvValue( oResponse,"_HEADERTITLE","string",NIL,"Property cHEADERTITLE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHEADERTYPE        :=  WSAdvValue( oResponse,"_HEADERTYPE","string",NIL,"Property cHEADERTYPE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure GENERICSTRUCT
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_GENERICSTRUCT
	WSDATA   cCODE                     AS string
	WSDATA   cDESCRIPTION              AS string
	WSDATA   nVALUE                    AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_GENERICSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_GENERICSTRUCT
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_GENERICSTRUCT
	Local oClone := WSCUSTOMER_GENERICSTRUCT():NEW()
	oClone:cCODE                := ::cCODE
	oClone:cDESCRIPTION         := ::cDESCRIPTION
	oClone:nVALUE               := ::nVALUE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCUSTOMER_GENERICSTRUCT
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODE              :=  WSAdvValue( oResponse,"_CODE","string",NIL,"Property cCODE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cDESCRIPTION       :=  WSAdvValue( oResponse,"_DESCRIPTION","string",NIL,"Property cDESCRIPTION as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nVALUE             :=  WSAdvValue( oResponse,"_VALUE","float",NIL,NIL,NIL,"N",NIL,NIL) 
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFADDRESSVIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_ARRAYOFADDRESSVIEW
	WSDATA   oWSADDRESSVIEW            AS WSCUSTOMER_ADDRESSVIEW OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_ARRAYOFADDRESSVIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_ARRAYOFADDRESSVIEW
	::oWSADDRESSVIEW       := {} // Array Of  WSCUSTOMER_ADDRESSVIEW():New()
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_ARRAYOFADDRESSVIEW
	Local oClone := WSCUSTOMER_ARRAYOFADDRESSVIEW():NEW()
	oClone:oWSADDRESSVIEW := NIL
	If ::oWSADDRESSVIEW <> NIL 
		oClone:oWSADDRESSVIEW := {}
		aEval( ::oWSADDRESSVIEW , { |x| aadd( oClone:oWSADDRESSVIEW , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCUSTOMER_ARRAYOFADDRESSVIEW
	Local cSoap := ""
	aEval( ::oWSADDRESSVIEW , {|x| cSoap := cSoap  +  WSSoapValue("ADDRESSVIEW", x , x , "ADDRESSVIEW", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFPHONEVIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_ARRAYOFPHONEVIEW
	WSDATA   oWSPHONEVIEW              AS WSCUSTOMER_PHONEVIEW OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_ARRAYOFPHONEVIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_ARRAYOFPHONEVIEW
	::oWSPHONEVIEW         := {} // Array Of  WSCUSTOMER_PHONEVIEW():New()
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_ARRAYOFPHONEVIEW
	Local oClone := WSCUSTOMER_ARRAYOFPHONEVIEW():NEW()
	oClone:oWSPHONEVIEW := NIL
	If ::oWSPHONEVIEW <> NIL 
		oClone:oWSPHONEVIEW := {}
		aEval( ::oWSPHONEVIEW , { |x| aadd( oClone:oWSPHONEVIEW , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCUSTOMER_ARRAYOFPHONEVIEW
	Local cSoap := ""
	aEval( ::oWSPHONEVIEW , {|x| cSoap := cSoap  +  WSSoapValue("PHONEVIEW", x , x , "PHONEVIEW", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFUSERFIELD
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_ARRAYOFUSERFIELD
	WSDATA   oWSUSERFIELD              AS WSCUSTOMER_USERFIELD OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_ARRAYOFUSERFIELD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_ARRAYOFUSERFIELD
	::oWSUSERFIELD         := {} // Array Of  WSCUSTOMER_USERFIELD():New()
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_ARRAYOFUSERFIELD
	Local oClone := WSCUSTOMER_ARRAYOFUSERFIELD():NEW()
	oClone:oWSUSERFIELD := NIL
	If ::oWSUSERFIELD <> NIL 
		oClone:oWSUSERFIELD := {}
		aEval( ::oWSUSERFIELD , { |x| aadd( oClone:oWSUSERFIELD , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCUSTOMER_ARRAYOFUSERFIELD
	Local cSoap := ""
	aEval( ::oWSUSERFIELD , {|x| cSoap := cSoap  +  WSSoapValue("USERFIELD", x , x , "USERFIELD", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure ADDRESSVIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_ADDRESSVIEW
	WSDATA   cADDRESS                  AS string
	WSDATA   cADDRESSNUMBER            AS string
	WSDATA   cCOUNTRY                  AS string OPTIONAL
	WSDATA   cDISTRICT                 AS string
	WSDATA   cSTATE                    AS string
	WSDATA   cTYPEOFADDRESS            AS string
	WSDATA   cZIPCODE                  AS string OPTIONAL
	WSDATA   cZONE                     AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_ADDRESSVIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_ADDRESSVIEW
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_ADDRESSVIEW
	Local oClone := WSCUSTOMER_ADDRESSVIEW():NEW()
	oClone:cADDRESS             := ::cADDRESS
	oClone:cADDRESSNUMBER       := ::cADDRESSNUMBER
	oClone:cCOUNTRY             := ::cCOUNTRY
	oClone:cDISTRICT            := ::cDISTRICT
	oClone:cSTATE               := ::cSTATE
	oClone:cTYPEOFADDRESS       := ::cTYPEOFADDRESS
	oClone:cZIPCODE             := ::cZIPCODE
	oClone:cZONE                := ::cZONE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCUSTOMER_ADDRESSVIEW
	Local cSoap := ""
	cSoap += WSSoapValue("ADDRESS", ::cADDRESS, ::cADDRESS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ADDRESSNUMBER", ::cADDRESSNUMBER, ::cADDRESSNUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("COUNTRY", ::cCOUNTRY, ::cCOUNTRY , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DISTRICT", ::cDISTRICT, ::cDISTRICT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("STATE", ::cSTATE, ::cSTATE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TYPEOFADDRESS", ::cTYPEOFADDRESS, ::cTYPEOFADDRESS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ZIPCODE", ::cZIPCODE, ::cZIPCODE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ZONE", ::cZONE, ::cZONE , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure PHONEVIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_PHONEVIEW
	WSDATA   cCOUNTRYAREACODE          AS string OPTIONAL
	WSDATA   cLOCALAREACODE            AS string OPTIONAL
	WSDATA   cPHONENUMBER              AS string OPTIONAL
	WSDATA   cTYPEOFPHONE              AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_PHONEVIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_PHONEVIEW
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_PHONEVIEW
	Local oClone := WSCUSTOMER_PHONEVIEW():NEW()
	oClone:cCOUNTRYAREACODE     := ::cCOUNTRYAREACODE
	oClone:cLOCALAREACODE       := ::cLOCALAREACODE
	oClone:cPHONENUMBER         := ::cPHONENUMBER
	oClone:cTYPEOFPHONE         := ::cTYPEOFPHONE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCUSTOMER_PHONEVIEW
	Local cSoap := ""
	cSoap += WSSoapValue("COUNTRYAREACODE", ::cCOUNTRYAREACODE, ::cCOUNTRYAREACODE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOCALAREACODE", ::cLOCALAREACODE, ::cLOCALAREACODE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PHONENUMBER", ::cPHONENUMBER, ::cPHONENUMBER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TYPEOFPHONE", ::cTYPEOFPHONE, ::cTYPEOFPHONE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure USERFIELD
------------------------------------------------------------------------------- */

WSSTRUCT WSCUSTOMER_USERFIELD
	WSDATA   cUSERCOMBOBOX             AS string OPTIONAL
	WSDATA   nUSERDEC                  AS integer OPTIONAL
	WSDATA   cUSERF3                   AS string OPTIONAL
	WSDATA   cUSERNAME                 AS string
	WSDATA   lUSEROBLIG                AS boolean OPTIONAL
	WSDATA   cUSERPICTURE              AS string OPTIONAL
	WSDATA   nUSERSIZE                 AS integer OPTIONAL
	WSDATA   cUSERTAG                  AS string OPTIONAL
	WSDATA   cUSERTITLE                AS string OPTIONAL
	WSDATA   cUSERTYPE                 AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCUSTOMER_USERFIELD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCUSTOMER_USERFIELD
Return

WSMETHOD CLONE WSCLIENT WSCUSTOMER_USERFIELD
	Local oClone := WSCUSTOMER_USERFIELD():NEW()
	oClone:cUSERCOMBOBOX        := ::cUSERCOMBOBOX
	oClone:nUSERDEC             := ::nUSERDEC
	oClone:cUSERF3              := ::cUSERF3
	oClone:cUSERNAME            := ::cUSERNAME
	oClone:lUSEROBLIG           := ::lUSEROBLIG
	oClone:cUSERPICTURE         := ::cUSERPICTURE
	oClone:nUSERSIZE            := ::nUSERSIZE
	oClone:cUSERTAG             := ::cUSERTAG
	oClone:cUSERTITLE           := ::cUSERTITLE
	oClone:cUSERTYPE            := ::cUSERTYPE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCUSTOMER_USERFIELD
	Local cSoap := ""
	cSoap += WSSoapValue("USERCOMBOBOX", ::cUSERCOMBOBOX, ::cUSERCOMBOBOX , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERDEC", ::nUSERDEC, ::nUSERDEC , "integer", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERF3", ::cUSERF3, ::cUSERF3 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERNAME", ::cUSERNAME, ::cUSERNAME , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USEROBLIG", ::lUSEROBLIG, ::lUSEROBLIG , "boolean", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERPICTURE", ::cUSERPICTURE, ::cUSERPICTURE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERSIZE", ::nUSERSIZE, ::nUSERSIZE , "integer", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERTAG", ::cUSERTAG, ::cUSERTAG , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERTITLE", ::cUSERTITLE, ::cUSERTITLE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERTYPE", ::cUSERTYPE, ::cUSERTYPE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap






/*
=======================================================================================================
INICIO DO WBESERVICE SERVER
=======================================================================================================
*/                  

#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

WSSERVICE WSCUSTOMER DESCRIPTION "Integracao do Protheus com o Sisjuri." 

WSDATA UserCode                 AS String
WSDATA CustomerID               AS String
WSDATA CustomerLJ               AS String
WSDATA lExcluiu					AS Boolean
WSDATA Customer                 As CustomerView2
WSDATA Header                   As Array Of BrwHeader
WSDATA HeaderType               As String
WSDATA CustomerCode             As String
WSDATA TypeOfAddress            As Array Of GenericStruct
WSDATA TypeOfPhone              As Array Of GenericStruct

WSMETHOD INCCUSTOMER		DESCRIPTION "Método de inclusão de cliente. Este método necessita que todos os dados sejam passados na estrutura, mesmo aqueles que não serão alterados, uma vez que todas as informações serão sobrepostas"
WSMETHOD EXCCUSTOMER		DESCRIPTION "Métdo de exclusão de cleinte."
WSMETHOD GetHeader			DESCRIPTION "Método que descreve as estruturas de retorno do serviço"
WSMETHOD GetTypeOfAddress	DESCRIPTION "Método que descreve os tipos de endereços"
WSMETHOD GetTypeOfPhone		DESCRIPTION "Método que descreve os tipos de telefones"

ENDWSSERVICE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODOS DO WEBSERVICE INCCUSTOMER  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³INCCUSTOMERAutor  ³ Microsiga             ³ Data ³29.05.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de inclsuao  dos dados de clientes                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo de identificacao do cliente                    ³±±
±±³          ³ExpO3: Estrutura a ser gravada                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este metodo atualiza os dados de um cliente                  ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ WEB SERVICES                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD INCCUSTOMER WSRECEIVE UserCode,CustomerID,Customer WSSEND CustomerCode WSSERVICE WSCUSTOMER

Local aArea		:= GetArea()
Local aDados	:= {}
Local aErro		:= {}
Local lRet		:= .T.
Local cLoja		:= ""
Local cCliente	:= ""
Local cErro		:= ""
Local nX		:= 0
Local SaveMod	:= nModulo
Local cCodPais

nModulo:= 65
PRIVATE lMsErroAuto := .F.
PRIVATE lAutoErrNoFile := .T.

// If PrtChkUser(::UserCode,"WSCUSTOMER","INCUSTOMER","SA1",::CustomerId)
// Function PrtChkUser(cCodigo,cIdWService,cMethod,cEntidade,cIdEntidade)

// Local cCliente	:= SubStr(::CustomerID,1,Len(SA1->A1_COD))
// Local cLoja		:= SubStr(::CustomerID,Len(SA1->A1_COD)+1)

cCliente:= strzero( val(::Customer:CustomerCode), TamSx3("A1_COD")[1] )
cLoja	:= strzero( val(::Customer:UnitCustomerCode), TamSx3("A1_LOJA")[1]) 
cGrpVen := iif(  empty(::Customer:W1GCliente), space(TamSx3("A1_GRPVEN")[1]), strzero( val(::Customer:W1GCliente), TamSx3("A1_GRPVEN")[1] )  )
cCodPais:= strzero( val(::Customer:Addresses[1]:Country), TamSx3("A1_PAIS")[1]) 

If PrtChkUser(::UserCode,"WSCUSTOMER","INCUSTOMER","SA1",::Customer)

	dbSelectArea("SA1")
	dbSetOrder(1)

	If( !Empty( ::Customer:UnitCustomerCode) )
		aadd(aDados,{"A1_LOJA", cLoja, } )
	EndIf

	If( !Empty( ::Customer:CustomerCode ) )
		aadd(aDados,{"A1_COD", cCliente, } )
	EndIf

	aadd(aDados,{"A1_NOME",::Customer:Name,})
	aadd(aDados,{"A1_NREDUZ",::Customer:NickName,})
	aadd(aDados,{"A1_PESSOA",::Customer:Pessoa,})		
	aadd(aDados,{"A1_TIPO",::Customer:TIPO,})				
	aadd(aDados,{"A1_CGC",::Customer:FederalID,})
//  A linha "A1_INSCR" deverah ser adicionada apos o campo "A1_EST" (Endereco comercial)
//  Erro detectado no Web o metodo de INCLUIR
//	aadd(aDados,{"A1_INSCR",::Customer:StateID,}) -> este comando esta logo abaixo
	aadd(aDados,{"A1_INSCRM",::Customer:DistrictID,})
	aadd(aDados,{"A1_HPAGE",::Customer:HomePage,})
	aadd(aDados,{"A1_EMAIL",::Customer:Email,})
	aadd(aDados,{"A1_GRPVEN",cGrpVen,})
	aadd(aDados,{"A1_CONTATO",::Customer:W3Contato,})
	aadd(aDados,{"A1_DTNASC",u_AtDateFormat(::Customer:W3DataAbertura) ,})
	aadd(aDados,{"A1_RECPIS",::Customer:W1Pis,})
	aadd(aDados,{"A1_RECCOFI",::Customer:W2Cofins,})
	aadd(aDados,{"A1_RECCSLL",::Customer:W2Csll,})
	aadd(aDados,{"A1_RECIRRF",::Customer:W2Irrf,})

//  Aguardando o Fabio/BCS alterar a estrutura do seu Client-WEB para ser atualizado
	aadd(aDados,{"A1_ABATIMP",::Customer:W3AbatImp,})

//  A informacao OPTANTE do SIMPLES nao tem no sistema SISJURI, e nao poderah ser adicionado
//	aadd(aDados,{"A1_SIMPLES",::Customer:W2OptanteSimples,})

	For nX := 1 To Len(::Customer:Addresses)
		Do Case
		Case ::Customer:Addresses[nX]:TypeOfAddress == "1"
			aadd(aDados,{"A1_END",AllTrim(::Customer:Addresses[nX]:Address)+", "+AllTrim(::Customer:Addresses[nX]:AddressNumber),})
			aadd(aDados,{"A1_MUN",::Customer:Addresses[nX]:District,})
			aadd(aDados,{"A1_EST",::Customer:Addresses[nX]:State,})
			aadd(aDados,{"A1_CEP",::Customer:Addresses[nX]:ZipCode,})
			aadd(aDados,{"A1_BAIRRO",::Customer:Addresses[nX]:Zone,})
			if !empty(::Customer:Addresses[nX]:Country)
				aadd(aDados,{"A1_PAIS", cCODPAIS,})
            endif
			// aadd(aDados,{"A1_CDRDES","" ,})  - consistencia da Regiao do Cliente - mata030, 030Reg

		Case ::Customer:Addresses[nX]:TypeOfAddress == "2"
			If Empty(::Customer:Addresses[nX]:Address)
				aadd(aDados,{"A1_ENDCOB","",Nil})
			Else
				aadd(aDados,{"A1_ENDCOB",AllTrim(::Customer:Addresses[nX]:Address)+", "+AllTrim(::Customer:Addresses[nX]:AddressNumber),})
			EndIf

			aadd(aDados,{"A1_MUNC",::Customer:Addresses[nX]:District,})
			aadd(aDados,{"A1_ESTC",::Customer:Addresses[nX]:State,})
			aadd(aDados,{"A1_CEPC",::Customer:Addresses[nX]:ZipCode,})
			aadd(aDados,{"A1_BAIRROC",::Customer:Addresses[nX]:Zone,})
		Case ::Customer:Addresses[nX]:TypeOfAddress == "3"
			If Empty(::Customer:Addresses[nX]:Address)
				aadd(aDados,{"A1_ENDENT","",Nil})
			Else				
				aadd(aDados,{"A1_ENDENT",AllTrim(::Customer:Addresses[nX]:Address)+", "+AllTrim(::Customer:Addresses[nX]:AddressNumber),})
			EndIf

			aadd(aDados,{"A1_MUNE",::Customer:Addresses[nX]:District,})
			aadd(aDados,{"A1_ESTE",::Customer:Addresses[nX]:State,})
			aadd(aDados,{"A1_CEPE",::Customer:Addresses[nX]:ZipCode,})
			aadd(aDados,{"A1_BAIRROE",::Customer:Addresses[nX]:Zone,})
		OtherWise
			lRet := .F.
			SetSoapFault("INCCUSTOMER","TypeOfAddress inválido") 
		EndCase
	Next nX

//  A linha "A1_INSCR" eh necessario ser incluido apos o campo "A1_EST" (Endereco Comercial)
//  Erro detectado apenas no modulo de inclusão Web. Este erro causou algumas horas em 12/03/2009 
	aadd(aDados,{"A1_INSCR",::Customer:StateID,})

	For nX := 1 To Len(::Customer:Phones)
		Do Case
		Case ::Customer:Phones[nX]:TypeOfPhone == "1"
			If ACJ->(LastRec()) == 0
				// aadd(aDados,{"A1_TEL",::Customer:Phones[nX]:CountryAreaCode+" "+::Customer:Phones[nX]:LocalAreaCode+" "+::Customer:Phones[nX]:PhoneNumber,})	
				aadd(aDados,{"A1_TEL",::Customer:Phones[nX]:PhoneNumber,})	
			Else				
				aadd(aDados,{"A1_TEL",::Customer:Phones[nX]:PhoneNumber,})
				aadd(aDados,{"A1_DDD",::Customer:Phones[nX]:LocalAreaCode,})
				aadd(aDados,{"A1_DDI",::Customer:Phones[nX]:CountryAreaCode,})	
			EndIf
		Case ::Customer:Phones[nX]:TypeOfPhone == "2"
			aadd(aDados,{"A1_FAX",::Customer:Phones[nX]:PhoneNumber,})
		OtherWise
			lRet := .F.
			SetSoapFault("INCCUSTOMER","TypeOfPhone invalido")		//"TypeOfPhone invalido"
		EndCase
	Next nX
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravacao ao do cadastro de clientes                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PutUserFields("SA1",@::Customer:UserFields,@aDados)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacao do cadastro de clientes                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados := WsAutoOpc(aDados)
		dbSelectArea("SA1")
		dbSetOrder(1)                   
		If  msSeek( xFilial("SA1") + cCliente + cLoja ) .AND. !Empty( ::Customer:CustomerCode )
			Mata030(aDados,4)    // alteracao
		 //	MsExecAuto({ | x,y | MATA030(x,y) },aDados, 3)

		Else
			Mata030(aDados,3)    // Inclusao
		EndIf

		::CustomerCode	:= SA1->A1_COD

		If lMsErroAuto
			aErro := GetAutoGRLog()
			cErro := ""
			For nX := 1 To Len(aErro)
				cErro += aErro[nX] + Chr(13)+Chr(10)
			Next nX	
			lRet := .F.
			SetSoapFault("INCCUSTOMER",cErro)
		Endif
	EndIf
Else
	lRet := .F.
	SetSoapFault("INCCUSTOMER", "Usuario Invalido.") //"Usuario inválido"
EndIf
nModulo := SaveMod
RestArea(aArea)
Return (lRet)


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetHeader ³Autor  ³ Eduardo Riera         ³ Data ³29.05.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de recuperacao dos headers deste WS                   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Nome da Estrutura                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este metodo devolve o header de uma estrutura                ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ WEB SERVICES                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
WSMETHOD GetHeader WSRECEIVE HeaderType WSSEND Header WSSERVICE WSCUSTOMER

Local nX := 0 

::Header := MtHeader2(::HeaderType)

If Empty(::Header)
	::Header := {}
	aadd(::Header,WSClassNew("BrwHeader"))
	nX++
	::Header[nX]:HeaderTitle  := RetTitle("A1_COD")
	::Header[nX]:HeaderField   := "CODE"
	::Header[nX]:HeaderPicture := SX3->X3_PICTURE
	::Header[nX]:HeaderSize    := SX3->X3_TAMANHO
	::Header[nX]:HeaderDec     := SX3->X3_DECIMAL
	::Header[nX]:HeaderType    := SX3->X3_TIPO
	::Header[nX]:HeaderComboBox:= X3Cbox()
	::Header[nX]:HeaderOblig   := X3OBRIGAT(SX3->X3_CAMPO)
	
	aadd(::Header,WSClassNew("BrwHeader"))
	nX++
	::Header[nX]:HeaderTitle  := RetTitle("A1_NOME")
	::Header[nX]:HeaderField   := "DESCRIPTION"
	::Header[nX]:HeaderPicture := SX3->X3_PICTURE
	::Header[nX]:HeaderSize    := SX3->X3_TAMANHO
	::Header[nX]:HeaderDec     := SX3->X3_DECIMAL
	::Header[nX]:HeaderType    := SX3->X3_TIPO
	::Header[nX]:HeaderComboBox:= X3Cbox()
	::Header[nX]:HeaderOblig   := X3OBRIGAT(SX3->X3_CAMPO)
			
EndIf
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetTypeOfA³Autor  ³ Eduardo Riera         ³ Data ³04.08.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de demonstracao do TypeOfAddress                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este metodo devolve o header de uma estrutura                ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ WEB SERVICES                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD GetTypeOfAddress WSRECEIVE NULLPARAM WSSEND TypeOfAddress WSSERVICE WSCUSTOMER

aadd(::TypeOfAddress,WsClassNew("GenericStruct"))
::TypeOfAddress[1]:Code := "1"
::TypeOfAddress[1]:Description := "COMERCIAL" //"COMERCIAL"
aadd(::TypeOfAddress,WsClassNew("GenericStruct"))
::TypeOfAddress[2]:Code := "2"
::TypeOfAddress[2]:Description := "COBRANCA" //"COBRANCA"
aadd(::TypeOfAddress,WsClassNew("GenericStruct"))
::TypeOfAddress[3]:Code := "3"
::TypeOfAddress[3]:Description := "ENTREGA" //"ENTREGA"

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetTypeOfA³Autor  ³ Eduardo Riera         ³ Data ³04.08.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de demonstracao do TypeOfAddress                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este metodo devolve o header de uma estrutura                ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ WEB SERVICES                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD GetTypeOfPhone WSRECEIVE NULLPARAM WSSEND TypeOfPhone WSSERVICE WSCUSTOMER

aadd(::TypeOfPhone,WsClassNew("GenericStruct"))
::TypeOfPhone[1]:Code := "1"
::TypeOfPhone[1]:Description := "COMERCIAL" //"COMERCIAL"
aadd(::TypeOfPhone,WsClassNew("GenericStruct"))
::TypeOfPhone[2]:Code := "2"
::TypeOfPhone[2]:Description := "FAX" //"FAX"
aadd(::TypeOfPhone,WsClassNew("GenericStruct"))

Return(.T.)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao da Estrutura de Cliente                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSTRUCT CustomerView2
	WSDATA CustomerCode                 As String  //Codigo do Cliente
	WSDATA UnitCustomerCode         	As String  //Loja do cliente
	WSDATA Name                        	As String  //Nome do cliente
	WSDATA NickName                     As String  //Nome Fantasia
	WSDATA Tipo							As String  //Tipo da Pessoa (X,F )
	WSDATA Pessoa						As String  //Pessoa Juridica, Fisica		
	WSDATA FederalID                    As String  //CNPJ (sem mascara ou sem pontos e barra)
	WSDATA StateID                      As String  //IE
	WSDATA DistrictID                   As String  //Inscricao Municipal
	WSDATA HomePage                     As String  //Home page
	WSDATA Email                        As String  //email
	WSDATA W1GCLIENTE					AS String  // GRUPO DO CLIENTE VALIDACAO -> "ACY"
	WSDATA W1Pis 						AS String  // Recolhe S,N,P (Empresa Publica)	
	WSDATA W2Cofins						AS String  // Recolhe S,N,P (Empresa Publica)
	WSDATA W2Csll						AS String  // Recolhe S,N,P (Empresa Publica)  
	WSDATA W2Irrf						AS String  // Recolhe 1-S,2-N
	WSDATA W2OptanteSimples				AS String  // Recolhe 1-S,2-N
	WSDATA PaymentPlanCode              As String  OPTIONAL //Condicao de Pagamento
	WSDATA PriceTableCode               As String  OPTIONAL //Codigo da Tabela de precos
	WSDATA SellerCode                   As String  OPTIONAL //Codigo do Vendedor
	WSDATA Addresses                    As Array Of AddressView OPTIONAL //Enderecos
	WSDATA Phones                       As Array Of PhoneView OPTIONAL
	WSDATA UserFields                   As Array Of UserField OPTIONAL
	WSDATA W3Contato					AS String
	WSDATA W3DataAbertura				AS String
	WSDATA W3AbatImp					AS String
ENDWSSTRUCT


Static Function MtHeader2(cStruct)

Local aArea   := GetArea()		//Variav. que guarda a area atual
Local nX      := 0				//Indice do array aHeader
Local aHeader := {}				//Array com o cabecalho/estrutura dos campos

cStruct := Upper(cStruct)

Do Case

	Case cStruct == "CUSTOMERVIEW2"

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_COD")
		aHeader[nX]:HeaderField   := "CUSTOMERCODE"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_LOJA")
		aHeader[nX]:HeaderField   := "UNITCUSTOMERCODE"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_NOME")
		aHeader[nX]:HeaderField   := "NAME"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_NREDUZ")
		aHeader[nX]:HeaderField   := "NICKNAME"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_CGC")
		aHeader[nX]:HeaderField   := "FEDERALID"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_INSCR")
		aHeader[nX]:HeaderField   := "STATEID"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_INSCRM")
		aHeader[nX]:HeaderField   := "DISTRICTID"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_HPAGE")
		aHeader[nX]:HeaderField   := "HOMEPAGE"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_EMAIL")
		aHeader[nX]:HeaderField   := "EMAIL"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3
		
		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_TIPO")
		aHeader[nX]:HeaderField   := "TYPE"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3
		
		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_PESSOA")
		aHeader[nX]:HeaderField   := "PESSOA"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

		aadd(aHeader,WSClassNew("BrwHeader"))
		nX++
		aHeader[nX]:HeaderTitle  := RetTitle("A1_GRPVEN")
		aHeader[nX]:HeaderField  := "W1GCLIENTE"
		aHeader[nX]:HeaderPicture := SX3->X3_PICTURE
		aHeader[nX]:HeaderSize    := SX3->X3_TAMANHO
		aHeader[nX]:HeaderDec     := SX3->X3_DECIMAL
		aHeader[nX]:HeaderType    := SX3->X3_TIPO
		aHeader[nX]:HeaderComboBox:= X3CBox()
		aHeader[nX]:HeaderOblig   := X3Obrigat(SX3->X3_CAMPO)
		aHeader[nX]:HeaderF3      := SX3->X3_F3

EndCase

RestArea(aArea)
Return(aHeader)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³EXCCUSTOMERAutor  ³ Microsiga             ³ Data ³29.05.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de exclusao  dos dados de clientes                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo de identificacao do cliente                    ³±±
±±³          ³ExpO3: Estrutura a ser gravada                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este metodo atualiza os dados de um cliente                  ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ WEB SERVICES                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

WSMETHOD EXCCUSTOMER WSRECEIVE UserCode,CustomerID,CustomerLJ WSSEND lExcluiu WSSERVICE WSCUSTOMER
Local aArea		:=	GetArea()
Local lRet		:=	.T.
Local aCustomer	:=	{}
Local aErro		:=	{}							
Local cErro		:=	""
Local nx		:=	0
Local cLoja		:= ""
Local cCliente	:= ""

lMsErroAuto		:=	.F.

// Forca a Ordem do SX5 para tratamento dentro da rotina automatica
SX5->(dbSetOrder(1))


cCliente	:= strzero( val(::CustomerID), TamSx3("A1_COD")[1] )
cLoja		:= strzero( val(::CustomerLJ), TamSx3("A1_LOJA")[1]) 

aCustomer	:=	{	{"A1_COD", cCliente, Nil},;
					{"A1_LOJA",CLoja, Nil}}


If PrtChkUser(::UserCode,"WSCUSTOMER","EXCCUSTOMER","SA1",::CustomerID)
	SA1->(DbSetOrder(1))
	If SA1->(DbSeek(xFilial("SA1")+ cCliente + cLoja ))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizacao do cadastro de clientes                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		aCustomer := WsAutoOpc(aCustomer)
//		MsExecAuto({ | x,y | MATA030(x,y) },aCustomer,5)    
		Mata030(aCustomer,5)
	
		If lMsErroAuto 	
		
			aErro := GetAutoGRLog()
			cErro := ""
	
			For nX := 1 To Len(aErro)
				cErro += aErro[nX] + Chr(13)+Chr(10)
			Next nX
			
   			lRet := .F.
			SetSoapFault("EXCCUSTOMER","Problema na exclusao automatica" + cErro)
		EndIf 
	ELSE
        lRet := .F.
		::lExcluiu:=.F.		
		SetSoapFault("EXCCUSTOMER","Cliente nao encontrado.") //"Cliente nao encontrado"
	EndIf
Else
    lRet := .F.
	::lExcluiu:=.F.
	SetSoapFault("EXCCUSTOMER","Usuario invalido.") //"Usuario inválido"
Endif	

::lExcluiu := lRet

RestArea(aArea)
Return (lRet)
