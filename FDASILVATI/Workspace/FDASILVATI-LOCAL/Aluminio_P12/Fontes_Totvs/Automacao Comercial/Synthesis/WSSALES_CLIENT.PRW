#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.114:8101/ws/WSSALES.apw?WSDL
Generado en        06/24/14 08:28:34
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _LTWLNLR ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSSALES
------------------------------------------------------------------------------- */

WSCLIENT WSWSSALES

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CONSULTSALE
	WSMETHOD LISTSALE
	WSMETHOD NEWSALE
	WSMETHOD PAYPRESALE
	WSMETHOD RETURNSALE
	WSMETHOD SEARCHNCC

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSCONSULTSALE            AS WSSALES_STLISTSALE
	WSDATA   oWSCONSULTSALERESULT      AS WSSALES_STCNSALE
	WSDATA   oWSLISTSALE               AS WSSALES_STLISTSALE
	WSDATA   oWSLISTSALERESULT         AS WSSALES_STLTSALE
	WSDATA   oWSSALE                   AS WSSALES_STSALE
	WSDATA   oWSNEWSALERESULT          AS WSSALES_STNSRET
	WSDATA   oWSPAYPRESALE             AS WSSALES_STSALE
	WSDATA   oWSPAYPRESALERESULT       AS WSSALES_STNSRET
	WSDATA   oWSRETURNSALE             AS WSSALES_STRETSALE
	WSDATA   oWSRETURNSALERESULT       AS WSSALES_STRSRET
	WSDATA   oWSSEARCHNCC              AS WSSALES_STSCNCC
	WSDATA   oWSSEARCHNCCRESULT        AS WSSALES_ARRAYOFSTNCCRET

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTLISTSALE             AS WSSALES_STLISTSALE
	WSDATA   oWSSTSALE                 AS WSSALES_STSALE
	WSDATA   oWSSTRETSALE              AS WSSALES_STRETSALE
	WSDATA   oWSSTSCNCC                AS WSSALES_STSCNCC

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSSALES
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSSALES
	::oWSCONSULTSALE     := WSSALES_STLISTSALE():New()
	::oWSCONSULTSALERESULT := WSSALES_STCNSALE():New()
	::oWSLISTSALE        := WSSALES_STLISTSALE():New()
	::oWSLISTSALERESULT  := WSSALES_STLTSALE():New()
	::oWSSALE            := WSSALES_STSALE():New()
	::oWSNEWSALERESULT   := WSSALES_STNSRET():New()
	::oWSPAYPRESALE      := WSSALES_STSALE():New()
	::oWSPAYPRESALERESULT := WSSALES_STNSRET():New()
	::oWSRETURNSALE      := WSSALES_STRETSALE():New()
	::oWSRETURNSALERESULT := WSSALES_STRSRET():New()
	::oWSSEARCHNCC       := WSSALES_STSCNCC():New()
	::oWSSEARCHNCCRESULT := WSSALES_ARRAYOFSTNCCRET():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTLISTSALE      := ::oWSCONSULTSALE
	::oWSSTSALE          := ::oWSSALE
	::oWSSTRETSALE       := ::oWSRETURNSALE
	::oWSSTSCNCC         := ::oWSSEARCHNCC
Return

WSMETHOD RESET WSCLIENT WSWSSALES
	::oWSCONSULTSALE     := NIL 
	::oWSCONSULTSALERESULT := NIL 
	::oWSLISTSALE        := NIL 
	::oWSLISTSALERESULT  := NIL 
	::oWSSALE            := NIL 
	::oWSNEWSALERESULT   := NIL 
	::oWSPAYPRESALE      := NIL 
	::oWSPAYPRESALERESULT := NIL 
	::oWSRETURNSALE      := NIL 
	::oWSRETURNSALERESULT := NIL 
	::oWSSEARCHNCC       := NIL 
	::oWSSEARCHNCCRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTLISTSALE      := NIL
	::oWSSTSALE          := NIL
	::oWSSTRETSALE       := NIL
	::oWSSTSCNCC         := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSSALES
Local oClone := WSWSSALES():New()
	oClone:_URL          := ::_URL 
	oClone:oWSCONSULTSALE :=  IIF(::oWSCONSULTSALE = NIL , NIL ,::oWSCONSULTSALE:Clone() )
	oClone:oWSCONSULTSALERESULT :=  IIF(::oWSCONSULTSALERESULT = NIL , NIL ,::oWSCONSULTSALERESULT:Clone() )
	oClone:oWSLISTSALE   :=  IIF(::oWSLISTSALE = NIL , NIL ,::oWSLISTSALE:Clone() )
	oClone:oWSLISTSALERESULT :=  IIF(::oWSLISTSALERESULT = NIL , NIL ,::oWSLISTSALERESULT:Clone() )
	oClone:oWSSALE       :=  IIF(::oWSSALE = NIL , NIL ,::oWSSALE:Clone() )
	oClone:oWSNEWSALERESULT :=  IIF(::oWSNEWSALERESULT = NIL , NIL ,::oWSNEWSALERESULT:Clone() )
	oClone:oWSPAYPRESALE :=  IIF(::oWSPAYPRESALE = NIL , NIL ,::oWSPAYPRESALE:Clone() )
	oClone:oWSPAYPRESALERESULT :=  IIF(::oWSPAYPRESALERESULT = NIL , NIL ,::oWSPAYPRESALERESULT:Clone() )
	oClone:oWSRETURNSALE :=  IIF(::oWSRETURNSALE = NIL , NIL ,::oWSRETURNSALE:Clone() )
	oClone:oWSRETURNSALERESULT :=  IIF(::oWSRETURNSALERESULT = NIL , NIL ,::oWSRETURNSALERESULT:Clone() )
	oClone:oWSSEARCHNCC  :=  IIF(::oWSSEARCHNCC = NIL , NIL ,::oWSSEARCHNCC:Clone() )
	oClone:oWSSEARCHNCCRESULT :=  IIF(::oWSSEARCHNCCRESULT = NIL , NIL ,::oWSSEARCHNCCRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTLISTSALE := oClone:oWSCONSULTSALE
	oClone:oWSSTSALE     := oClone:oWSSALE
	oClone:oWSSTRETSALE  := oClone:oWSRETURNSALE
	oClone:oWSSTSCNCC    := oClone:oWSSEARCHNCC
Return oClone

// WSDL Method CONSULTSALE of Service WSWSSALES

WSMETHOD CONSULTSALE WSSEND oWSCONSULTSALE WSRECEIVE oWSCONSULTSALERESULT WSCLIENT WSWSSALES
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONSULTSALE xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("CONSULTSALE", ::oWSCONSULTSALE, oWSCONSULTSALE , "STLISTSALE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CONSULTSALE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/CONSULTSALE",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSSALES.apw")

::Init()
::oWSCONSULTSALERESULT:SoapRecv( WSAdvValue( oXmlRet,"_CONSULTSALERESPONSE:_CONSULTSALERESULT","STCNSALE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method LISTSALE of Service WSWSSALES

WSMETHOD LISTSALE WSSEND oWSLISTSALE WSRECEIVE oWSLISTSALERESULT WSCLIENT WSWSSALES
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<LISTSALE xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("LISTSALE", ::oWSLISTSALE, oWSLISTSALE , "STLISTSALE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</LISTSALE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/LISTSALE",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSSALES.apw")

::Init()
::oWSLISTSALERESULT:SoapRecv( WSAdvValue( oXmlRet,"_LISTSALERESPONSE:_LISTSALERESULT","STLTSALE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method NEWSALE of Service WSWSSALES

WSMETHOD NEWSALE WSSEND oWSSALE WSRECEIVE oWSNEWSALERESULT WSCLIENT WSWSSALES
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<NEWSALE xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("SALE", ::oWSSALE, oWSSALE , "STSALE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</NEWSALE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/NEWSALE",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSSALES.apw")

::Init()
::oWSNEWSALERESULT:SoapRecv( WSAdvValue( oXmlRet,"_NEWSALERESPONSE:_NEWSALERESULT","STNSRET",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PAYPRESALE of Service WSWSSALES

WSMETHOD PAYPRESALE WSSEND oWSPAYPRESALE WSRECEIVE oWSPAYPRESALERESULT WSCLIENT WSWSSALES
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PAYPRESALE xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("PAYPRESALE", ::oWSPAYPRESALE, oWSPAYPRESALE , "STSALE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</PAYPRESALE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/PAYPRESALE",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSSALES.apw")

::Init()
::oWSPAYPRESALERESULT:SoapRecv( WSAdvValue( oXmlRet,"_PAYPRESALERESPONSE:_PAYPRESALERESULT","STNSRET",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method RETURNSALE of Service WSWSSALES

WSMETHOD RETURNSALE WSSEND oWSRETURNSALE WSRECEIVE oWSRETURNSALERESULT WSCLIENT WSWSSALES
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<RETURNSALE xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("RETURNSALE", ::oWSRETURNSALE, oWSRETURNSALE , "STRETSALE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</RETURNSALE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/RETURNSALE",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSSALES.apw")

::Init()
::oWSRETURNSALERESULT:SoapRecv( WSAdvValue( oXmlRet,"_RETURNSALERESPONSE:_RETURNSALERESULT","STRSRET",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SEARCHNCC of Service WSWSSALES

WSMETHOD SEARCHNCC WSSEND oWSSEARCHNCC WSRECEIVE oWSSEARCHNCCRESULT WSCLIENT WSWSSALES
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SEARCHNCC xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("SEARCHNCC", ::oWSSEARCHNCC, oWSSEARCHNCC , "STSCNCC", .T. , .F., 0 , NIL, .F.) 
cSoap += "</SEARCHNCC>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/SEARCHNCC",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSSALES.apw")

::Init()
::oWSSEARCHNCCRESULT:SoapRecv( WSAdvValue( oXmlRet,"_SEARCHNCCRESPONSE:_SEARCHNCCRESULT","ARRAYOFSTNCCRET",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STLISTSALE

WSSTRUCT WSSALES_STLISTSALE
	WSDATA   dDT_SALE                  AS date OPTIONAL
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cID_RETAIL_STORE          AS string OPTIONAL
	WSDATA   cID_SALE_POS              AS string OPTIONAL
	WSDATA   cOFFICIAL_BILL            AS string OPTIONAL
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSDATA   cSERIE_OFFICIAL_BILL      AS string OPTIONAL
	WSDATA   cTYPE_SALE                AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STLISTSALE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STLISTSALE
Return

WSMETHOD CLONE WSCLIENT WSSALES_STLISTSALE
	Local oClone := WSSALES_STLISTSALE():NEW()
	oClone:dDT_SALE             := ::dDT_SALE
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cID_RETAIL_STORE     := ::cID_RETAIL_STORE
	oClone:cID_SALE_POS         := ::cID_SALE_POS
	oClone:cOFFICIAL_BILL       := ::cOFFICIAL_BILL
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
	oClone:cSERIE_OFFICIAL_BILL := ::cSERIE_OFFICIAL_BILL
	oClone:cTYPE_SALE           := ::cTYPE_SALE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STLISTSALE
	Local cSoap := ""
	cSoap += WSSoapValue("DT_SALE", ::dDT_SALE, ::dDT_SALE , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CUSTOMER", ::cID_CUSTOMER, ::cID_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_RETAIL_STORE", ::cID_RETAIL_STORE, ::cID_RETAIL_STORE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_SALE_POS", ::cID_SALE_POS, ::cID_SALE_POS , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("OFFICIAL_BILL", ::cOFFICIAL_BILL, ::cOFFICIAL_BILL , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RETAIL_STORE_CUSTOMER", ::cRETAIL_STORE_CUSTOMER, ::cRETAIL_STORE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SERIE_OFFICIAL_BILL", ::cSERIE_OFFICIAL_BILL, ::cSERIE_OFFICIAL_BILL , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TYPE_SALE", ::cTYPE_SALE, ::cTYPE_SALE , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure STCNSALE

WSSTRUCT WSSALES_STCNSALE
	WSDATA   oWSSALES                  AS WSSALES_ARRAYOFSALE
	WSDATA   oWSSTATUS                 AS WSSALES_STSTATUS
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STCNSALE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STCNSALE
Return

WSMETHOD CLONE WSCLIENT WSSALES_STCNSALE
	Local oClone := WSSALES_STCNSALE():NEW()
	oClone:oWSSALES             := IIF(::oWSSALES = NIL , NIL , ::oWSSALES:Clone() )
	oClone:oWSSTATUS            := IIF(::oWSSTATUS = NIL , NIL , ::oWSSTATUS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STCNSALE
	Local oNode1
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_SALES","ARRAYOFSALE",NIL,"Property oWSSALES as s0:ARRAYOFSALE on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSSALES := WSSALES_ARRAYOFSALE():New()
		::oWSSALES:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_STATUS","STSTATUS",NIL,"Property oWSSTATUS as s0:STSTATUS on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSSTATUS := WSSALES_STSTATUS():New()
		::oWSSTATUS:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure STLTSALE

WSSTRUCT WSSALES_STLTSALE
	WSDATA   oWSSALE                   AS WSSALES_ARRAYOFSTSALE OPTIONAL
	WSDATA   oWSSTATUS                 AS WSSALES_STSTATUS
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STLTSALE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STLTSALE
Return

WSMETHOD CLONE WSCLIENT WSSALES_STLTSALE
	Local oClone := WSSALES_STLTSALE():NEW()
	oClone:oWSSALE              := IIF(::oWSSALE = NIL , NIL , ::oWSSALE:Clone() )
	oClone:oWSSTATUS            := IIF(::oWSSTATUS = NIL , NIL , ::oWSSTATUS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STLTSALE
	Local oNode1
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_SALE","ARRAYOFSTSALE",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSSALE := WSSALES_ARRAYOFSTSALE():New()
		::oWSSALE:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_STATUS","STSTATUS",NIL,"Property oWSSTATUS as s0:STSTATUS on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSSTATUS := WSSALES_STSTATUS():New()
		::oWSSTATUS:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure STNSRET

WSSTRUCT WSSALES_STNSRET
	WSDATA   nID_OPERATION             AS integer
	WSDATA   cID_SALE                  AS string
	WSDATA   cMESSAGE                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STNSRET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STNSRET
Return

WSMETHOD CLONE WSCLIENT WSSALES_STNSRET
	Local oClone := WSSALES_STNSRET():NEW()
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cID_SALE             := ::cID_SALE
	oClone:cMESSAGE             := ::cMESSAGE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STNSRET
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","integer",NIL,"Property nID_OPERATION as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cID_SALE           :=  WSAdvValue( oResponse,"_ID_SALE","string",NIL,"Property cID_SALE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure STRETSALE

WSSTRUCT WSSALES_STRETSALE
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cID_PRODUCT               AS string
	WSDATA   cID_RETAIL_STORE          AS string
	WSDATA   cID_SALE_POS              AS string
	WSDATA   cNUM_NCC                  AS string
	WSDATA   cOFFICIAL_BILL            AS string
	WSDATA   nQUANTITY                 AS float
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSDATA   cSERIE_NCC                AS string
	WSDATA   cSERIE_OFFICIAL_BILL      AS string
	WSDATA   nVALUE_UNIT               AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STRETSALE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STRETSALE
Return

WSMETHOD CLONE WSCLIENT WSSALES_STRETSALE
	Local oClone := WSSALES_STRETSALE():NEW()
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cID_PRODUCT          := ::cID_PRODUCT
	oClone:cID_RETAIL_STORE     := ::cID_RETAIL_STORE
	oClone:cID_SALE_POS         := ::cID_SALE_POS
	oClone:cNUM_NCC             := ::cNUM_NCC
	oClone:cOFFICIAL_BILL       := ::cOFFICIAL_BILL
	oClone:nQUANTITY            := ::nQUANTITY
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
	oClone:cSERIE_NCC           := ::cSERIE_NCC
	oClone:cSERIE_OFFICIAL_BILL := ::cSERIE_OFFICIAL_BILL
	oClone:nVALUE_UNIT          := ::nVALUE_UNIT
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STRETSALE
	Local cSoap := ""
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CUSTOMER", ::cID_CUSTOMER, ::cID_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_PRODUCT", ::cID_PRODUCT, ::cID_PRODUCT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_RETAIL_STORE", ::cID_RETAIL_STORE, ::cID_RETAIL_STORE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_SALE_POS", ::cID_SALE_POS, ::cID_SALE_POS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NUM_NCC", ::cNUM_NCC, ::cNUM_NCC , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("OFFICIAL_BILL", ::cOFFICIAL_BILL, ::cOFFICIAL_BILL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("QUANTITY", ::nQUANTITY, ::nQUANTITY , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RETAIL_STORE_CUSTOMER", ::cRETAIL_STORE_CUSTOMER, ::cRETAIL_STORE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SERIE_NCC", ::cSERIE_NCC, ::cSERIE_NCC , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SERIE_OFFICIAL_BILL", ::cSERIE_OFFICIAL_BILL, ::cSERIE_OFFICIAL_BILL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_UNIT", ::nVALUE_UNIT, ::nVALUE_UNIT , "float", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure STRSRET

WSSTRUCT WSSALES_STRSRET
	WSDATA   dDT_VALID_NCC             AS date
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cMSG_ERROR                AS string
	WSDATA   cNCC_NUMBER               AS string
	WSDATA   cNCC_SERIE                AS string
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSDATA   nVALUE_TOTAL              AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STRSRET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STRSRET
Return

WSMETHOD CLONE WSCLIENT WSSALES_STRSRET
	Local oClone := WSSALES_STRSRET():NEW()
	oClone:dDT_VALID_NCC        := ::dDT_VALID_NCC
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cMSG_ERROR           := ::cMSG_ERROR
	oClone:cNCC_NUMBER          := ::cNCC_NUMBER
	oClone:cNCC_SERIE           := ::cNCC_SERIE
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
	oClone:nVALUE_TOTAL         := ::nVALUE_TOTAL
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STRSRET
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDT_VALID_NCC      :=  WSAdvValue( oResponse,"_DT_VALID_NCC","date",NIL,"Property dDT_VALID_NCC as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cID_CUSTOMER       :=  WSAdvValue( oResponse,"_ID_CUSTOMER","string",NIL,"Property cID_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMSG_ERROR         :=  WSAdvValue( oResponse,"_MSG_ERROR","string",NIL,"Property cMSG_ERROR as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNCC_NUMBER        :=  WSAdvValue( oResponse,"_NCC_NUMBER","string",NIL,"Property cNCC_NUMBER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNCC_SERIE         :=  WSAdvValue( oResponse,"_NCC_SERIE","string",NIL,"Property cNCC_SERIE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cRETAIL_STORE_CUSTOMER :=  WSAdvValue( oResponse,"_RETAIL_STORE_CUSTOMER","string",NIL,"Property cRETAIL_STORE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nVALUE_TOTAL       :=  WSAdvValue( oResponse,"_VALUE_TOTAL","float",NIL,"Property nVALUE_TOTAL as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure STSCNCC

WSSTRUCT WSSALES_STSCNCC
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cNCC_NUMBER               AS string
	WSDATA   cNCC_PREFIX               AS string
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STSCNCC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STSCNCC
Return

WSMETHOD CLONE WSCLIENT WSSALES_STSCNCC
	Local oClone := WSSALES_STSCNCC():NEW()
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cNCC_NUMBER          := ::cNCC_NUMBER
	oClone:cNCC_PREFIX          := ::cNCC_PREFIX
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STSCNCC
	Local cSoap := ""
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CUSTOMER", ::cID_CUSTOMER, ::cID_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NCC_NUMBER", ::cNCC_NUMBER, ::cNCC_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NCC_PREFIX", ::cNCC_PREFIX, ::cNCC_PREFIX , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RETAIL_STORE_CUSTOMER", ::cRETAIL_STORE_CUSTOMER, ::cRETAIL_STORE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure ARRAYOFSTNCCRET

WSSTRUCT WSSALES_ARRAYOFSTNCCRET
	WSDATA   oWSSTNCCRET               AS WSSALES_STNCCRET OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSTNCCRET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSTNCCRET
	::oWSSTNCCRET          := {} // Array Of  WSSALES_STNCCRET():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSTNCCRET
	Local oClone := WSSALES_ARRAYOFSTNCCRET():NEW()
	oClone:oWSSTNCCRET := NIL
	If ::oWSSTNCCRET <> NIL 
		oClone:oWSSTNCCRET := {}
		aEval( ::oWSSTNCCRET , { |x| aadd( oClone:oWSSTNCCRET , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSTNCCRET
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STNCCRET","STNCCRET",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTNCCRET , WSSALES_STNCCRET():New() )
			::oWSSTNCCRET[len(::oWSSTNCCRET)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFSALE

WSSTRUCT WSSALES_ARRAYOFSALE
	WSDATA   oWSSALE                   AS WSSALES_SALE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSALE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSALE
	::oWSSALE              := {} // Array Of  WSSALES_SALE():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSALE
	Local oClone := WSSALES_ARRAYOFSALE():NEW()
	oClone:oWSSALE := NIL
	If ::oWSSALE <> NIL 
		oClone:oWSSALE := {}
		aEval( ::oWSSALE , { |x| aadd( oClone:oWSSALE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSALE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_SALE","SALE",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSALE , WSSALES_SALE():New() )
			::oWSSALE[len(::oWSSALE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STSTATUS

WSSTRUCT WSSALES_STSTATUS
	WSDATA   nID_OPERATION             AS integer
	WSDATA   cMESSAGE                  AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STSTATUS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STSTATUS
Return

WSMETHOD CLONE WSCLIENT WSSALES_STSTATUS
	Local oClone := WSSALES_STSTATUS():NEW()
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cMESSAGE             := ::cMESSAGE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STSTATUS
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","integer",NIL,"Property nID_OPERATION as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFSTSALE

WSSTRUCT WSSALES_ARRAYOFSTSALE
	WSDATA   oWSSTSALE                 AS WSSALES_STSALE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSTSALE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSTSALE
	::oWSSTSALE            := {} // Array Of  WSSALES_STSALE():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSTSALE
	Local oClone := WSSALES_ARRAYOFSTSALE():NEW()
	oClone:oWSSTSALE := NIL
	If ::oWSSTSALE <> NIL 
		oClone:oWSSTSALE := {}
		aEval( ::oWSSTSALE , { |x| aadd( oClone:oWSSTSALE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSTSALE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STSALE","STSALE",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTSALE , WSSALES_STSALE():New() )
			::oWSSTSALE[len(::oWSSTSALE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STNCCRET

WSSTRUCT WSSALES_STNCCRET
	WSDATA   dDT_VALID_NCC             AS date
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cMSG_ERROR                AS string
	WSDATA   cNCC_NUMBER               AS string
	WSDATA   cNCC_SERIE                AS string
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSDATA   nVALUE_TOTAL              AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STNCCRET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STNCCRET
Return

WSMETHOD CLONE WSCLIENT WSSALES_STNCCRET
	Local oClone := WSSALES_STNCCRET():NEW()
	oClone:dDT_VALID_NCC        := ::dDT_VALID_NCC
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cMSG_ERROR           := ::cMSG_ERROR
	oClone:cNCC_NUMBER          := ::cNCC_NUMBER
	oClone:cNCC_SERIE           := ::cNCC_SERIE
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
	oClone:nVALUE_TOTAL         := ::nVALUE_TOTAL
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STNCCRET
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDT_VALID_NCC      :=  WSAdvValue( oResponse,"_DT_VALID_NCC","date",NIL,"Property dDT_VALID_NCC as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cID_CUSTOMER       :=  WSAdvValue( oResponse,"_ID_CUSTOMER","string",NIL,"Property cID_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMSG_ERROR         :=  WSAdvValue( oResponse,"_MSG_ERROR","string",NIL,"Property cMSG_ERROR as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNCC_NUMBER        :=  WSAdvValue( oResponse,"_NCC_NUMBER","string",NIL,"Property cNCC_NUMBER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNCC_SERIE         :=  WSAdvValue( oResponse,"_NCC_SERIE","string",NIL,"Property cNCC_SERIE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cRETAIL_STORE_CUSTOMER :=  WSAdvValue( oResponse,"_RETAIL_STORE_CUSTOMER","string",NIL,"Property cRETAIL_STORE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nVALUE_TOTAL       :=  WSAdvValue( oResponse,"_VALUE_TOTAL","float",NIL,"Property nVALUE_TOTAL as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure SALE

WSSTRUCT WSSALES_SALE
	WSDATA   dDATE_VALID               AS date
	WSDATA   dDT_SALE                  AS date
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cID_RETAIL_STORE          AS string
	WSDATA   cID_SALE_POS              AS string
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSDATA   nTOTAL_VALUE              AS float
	WSDATA   cTYPE_CUSTOMER            AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_SALE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_SALE
Return

WSMETHOD CLONE WSCLIENT WSSALES_SALE
	Local oClone := WSSALES_SALE():NEW()
	oClone:dDATE_VALID          := ::dDATE_VALID
	oClone:dDT_SALE             := ::dDT_SALE
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cID_RETAIL_STORE     := ::cID_RETAIL_STORE
	oClone:cID_SALE_POS         := ::cID_SALE_POS
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
	oClone:nTOTAL_VALUE         := ::nTOTAL_VALUE
	oClone:cTYPE_CUSTOMER       := ::cTYPE_CUSTOMER
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_SALE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDATE_VALID        :=  WSAdvValue( oResponse,"_DATE_VALID","date",NIL,"Property dDATE_VALID as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDT_SALE           :=  WSAdvValue( oResponse,"_DT_SALE","date",NIL,"Property dDT_SALE as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cID_BRANCH         :=  WSAdvValue( oResponse,"_ID_BRANCH","string",NIL,"Property cID_BRANCH as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_CUSTOMER       :=  WSAdvValue( oResponse,"_ID_CUSTOMER","string",NIL,"Property cID_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_RETAIL_STORE   :=  WSAdvValue( oResponse,"_ID_RETAIL_STORE","string",NIL,"Property cID_RETAIL_STORE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_SALE_POS       :=  WSAdvValue( oResponse,"_ID_SALE_POS","string",NIL,"Property cID_SALE_POS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cRETAIL_STORE_CUSTOMER :=  WSAdvValue( oResponse,"_RETAIL_STORE_CUSTOMER","string",NIL,"Property cRETAIL_STORE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nTOTAL_VALUE       :=  WSAdvValue( oResponse,"_TOTAL_VALUE","float",NIL,"Property nTOTAL_VALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cTYPE_CUSTOMER     :=  WSAdvValue( oResponse,"_TYPE_CUSTOMER","string",NIL,"Property cTYPE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure STSALE

WSSTRUCT WSSALES_STSALE
	WSDATA   oWSHEADER                 AS WSSALES_STHEADER
	WSDATA   oWSITEMS                  AS WSSALES_ARRAYOFSTITEMS
	WSDATA   oWSNCC                    AS WSSALES_ARRAYOFSTNCC OPTIONAL
	WSDATA   oWSPAYMENTS               AS WSSALES_ARRAYOFSTPAYMENTS OPTIONAL
	WSDATA   oWSTAX                    AS WSSALES_ARRAYOFSTTAX OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STSALE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STSALE
Return

WSMETHOD CLONE WSCLIENT WSSALES_STSALE
	Local oClone := WSSALES_STSALE():NEW()
	oClone:oWSHEADER            := IIF(::oWSHEADER = NIL , NIL , ::oWSHEADER:Clone() )
	oClone:oWSITEMS             := IIF(::oWSITEMS = NIL , NIL , ::oWSITEMS:Clone() )
	oClone:oWSNCC               := IIF(::oWSNCC = NIL , NIL , ::oWSNCC:Clone() )
	oClone:oWSPAYMENTS          := IIF(::oWSPAYMENTS = NIL , NIL , ::oWSPAYMENTS:Clone() )
	oClone:oWSTAX               := IIF(::oWSTAX = NIL , NIL , ::oWSTAX:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STSALE
	Local cSoap := ""
	cSoap += WSSoapValue("HEADER", ::oWSHEADER, ::oWSHEADER , "STHEADER", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ITEMS", ::oWSITEMS, ::oWSITEMS , "ARRAYOFSTITEMS", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NCC", ::oWSNCC, ::oWSNCC , "ARRAYOFSTNCC", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PAYMENTS", ::oWSPAYMENTS, ::oWSPAYMENTS , "ARRAYOFSTPAYMENTS", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX", ::oWSTAX, ::oWSTAX , "ARRAYOFSTTAX", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STSALE
	Local oNode1
	Local oNode2
	Local oNode3
	Local oNode4
	Local oNode5
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_HEADER","STHEADER",NIL,"Property oWSHEADER as s0:STHEADER on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSHEADER := WSSALES_STHEADER():New()
		::oWSHEADER:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_ITEMS","ARRAYOFSTITEMS",NIL,"Property oWSITEMS as s0:ARRAYOFSTITEMS on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSITEMS := WSSALES_ARRAYOFSTITEMS():New()
		::oWSITEMS:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_NCC","ARRAYOFSTNCC",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSNCC := WSSALES_ARRAYOFSTNCC():New()
		::oWSNCC:SoapRecv(oNode3)
	EndIf
	oNode4 :=  WSAdvValue( oResponse,"_PAYMENTS","ARRAYOFSTPAYMENTS",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode4 != NIL
		::oWSPAYMENTS := WSSALES_ARRAYOFSTPAYMENTS():New()
		::oWSPAYMENTS:SoapRecv(oNode4)
	EndIf
	oNode5 :=  WSAdvValue( oResponse,"_TAX","ARRAYOFSTTAX",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode5 != NIL
		::oWSTAX := WSSALES_ARRAYOFSTTAX():New()
		::oWSTAX:SoapRecv(oNode5)
	EndIf
Return

// WSDL Data Structure STHEADER

WSSTRUCT WSSALES_STHEADER
	WSDATA   cADM_FIN                  AS string OPTIONAL
	WSDATA   nCHANGE_CURRENCY_1        AS float OPTIONAL
	WSDATA   nCHANGE_CURRENCY_2        AS float OPTIONAL
	WSDATA   nCHANGE_CURRENCY_3        AS float OPTIONAL
	WSDATA   nCHANGE_CURRENCY_4        AS float OPTIONAL
	WSDATA   nCHANGE_CURRENCY_5        AS float OPTIONAL
	WSDATA   nCREDIT_VALUE             AS float OPTIONAL
	WSDATA   nCURRENCY                 AS float OPTIONAL
	WSDATA   dDATE_VALID               AS date OPTIONAL
	WSDATA   nDESC_FIN                 AS float OPTIONAL
	WSDATA   dDT_EMIS_NF               AS date OPTIONAL
	WSDATA   dDT_SALE                  AS date
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cID_OPERATOR              AS string
	WSDATA   cID_RESERVE               AS string OPTIONAL
	WSDATA   cID_RETAIL_STORE          AS string
	WSDATA   cID_SALE_POS              AS string
	WSDATA   cID_SELLER                AS string OPTIONAL
	WSDATA   cID_SHIFT                 AS string
	WSDATA   cID_SUPERVISOR            AS string OPTIONAL
	WSDATA   cID_WORKSTATION           AS string
	WSDATA   nNET_VALUE                AS float
	WSDATA   cOFFICIAL_BILL            AS string
	WSDATA   cPDV_NUMBER               AS string
	WSDATA   nPERC_DISCOUNT            AS float OPTIONAL
	WSDATA   nRATE_CURRENCY            AS float OPTIONAL
	WSDATA   cRESERVE                  AS string OPTIONAL
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSDATA   cSERIE_OFFICIAL_BILL      AS string
	WSDATA   cTIME_SALE                AS string
	WSDATA   nTOTAL_DISCOUNTS          AS float OPTIONAL
	WSDATA   nTOTAL_VALUE              AS float
	WSDATA   cTYPE_CUSTOMER            AS string
	WSDATA   cTYPE_SALE                AS string
	WSDATA   oWSUSERFIELDS             AS WSSALES_ARRAYOFUSERFIELD OPTIONAL
	WSDATA   nVL_GROSS                 AS float
	WSDATA   nVL_MERC                  AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STHEADER
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STHEADER
Return

WSMETHOD CLONE WSCLIENT WSSALES_STHEADER
	Local oClone := WSSALES_STHEADER():NEW()
	oClone:cADM_FIN             := ::cADM_FIN
	oClone:nCHANGE_CURRENCY_1   := ::nCHANGE_CURRENCY_1
	oClone:nCHANGE_CURRENCY_2   := ::nCHANGE_CURRENCY_2
	oClone:nCHANGE_CURRENCY_3   := ::nCHANGE_CURRENCY_3
	oClone:nCHANGE_CURRENCY_4   := ::nCHANGE_CURRENCY_4
	oClone:nCHANGE_CURRENCY_5   := ::nCHANGE_CURRENCY_5
	oClone:nCREDIT_VALUE        := ::nCREDIT_VALUE
	oClone:nCURRENCY            := ::nCURRENCY
	oClone:dDATE_VALID          := ::dDATE_VALID
	oClone:nDESC_FIN            := ::nDESC_FIN
	oClone:dDT_EMIS_NF          := ::dDT_EMIS_NF
	oClone:dDT_SALE             := ::dDT_SALE
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cID_OPERATOR         := ::cID_OPERATOR
	oClone:cID_RESERVE          := ::cID_RESERVE
	oClone:cID_RETAIL_STORE     := ::cID_RETAIL_STORE
	oClone:cID_SALE_POS         := ::cID_SALE_POS
	oClone:cID_SELLER           := ::cID_SELLER
	oClone:cID_SHIFT            := ::cID_SHIFT
	oClone:cID_SUPERVISOR       := ::cID_SUPERVISOR
	oClone:cID_WORKSTATION      := ::cID_WORKSTATION
	oClone:nNET_VALUE           := ::nNET_VALUE
	oClone:cOFFICIAL_BILL       := ::cOFFICIAL_BILL
	oClone:cPDV_NUMBER          := ::cPDV_NUMBER
	oClone:nPERC_DISCOUNT       := ::nPERC_DISCOUNT
	oClone:nRATE_CURRENCY       := ::nRATE_CURRENCY
	oClone:cRESERVE             := ::cRESERVE
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
	oClone:cSERIE_OFFICIAL_BILL := ::cSERIE_OFFICIAL_BILL
	oClone:cTIME_SALE           := ::cTIME_SALE
	oClone:nTOTAL_DISCOUNTS     := ::nTOTAL_DISCOUNTS
	oClone:nTOTAL_VALUE         := ::nTOTAL_VALUE
	oClone:cTYPE_CUSTOMER       := ::cTYPE_CUSTOMER
	oClone:cTYPE_SALE           := ::cTYPE_SALE
	oClone:oWSUSERFIELDS        := IIF(::oWSUSERFIELDS = NIL , NIL , ::oWSUSERFIELDS:Clone() )
	oClone:nVL_GROSS            := ::nVL_GROSS
	oClone:nVL_MERC             := ::nVL_MERC
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STHEADER
	Local cSoap := ""
	cSoap += WSSoapValue("ADM_FIN", ::cADM_FIN, ::cADM_FIN , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CHANGE_CURRENCY_1", ::nCHANGE_CURRENCY_1, ::nCHANGE_CURRENCY_1 , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CHANGE_CURRENCY_2", ::nCHANGE_CURRENCY_2, ::nCHANGE_CURRENCY_2 , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CHANGE_CURRENCY_3", ::nCHANGE_CURRENCY_3, ::nCHANGE_CURRENCY_3 , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CHANGE_CURRENCY_4", ::nCHANGE_CURRENCY_4, ::nCHANGE_CURRENCY_4 , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CHANGE_CURRENCY_5", ::nCHANGE_CURRENCY_5, ::nCHANGE_CURRENCY_5 , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CREDIT_VALUE", ::nCREDIT_VALUE, ::nCREDIT_VALUE , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CURRENCY", ::nCURRENCY, ::nCURRENCY , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DATE_VALID", ::dDATE_VALID, ::dDATE_VALID , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DESC_FIN", ::nDESC_FIN, ::nDESC_FIN , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_EMIS_NF", ::dDT_EMIS_NF, ::dDT_EMIS_NF , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_SALE", ::dDT_SALE, ::dDT_SALE , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CUSTOMER", ::cID_CUSTOMER, ::cID_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_OPERATOR", ::cID_OPERATOR, ::cID_OPERATOR , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_RESERVE", ::cID_RESERVE, ::cID_RESERVE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_RETAIL_STORE", ::cID_RETAIL_STORE, ::cID_RETAIL_STORE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_SALE_POS", ::cID_SALE_POS, ::cID_SALE_POS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_SELLER", ::cID_SELLER, ::cID_SELLER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_SHIFT", ::cID_SHIFT, ::cID_SHIFT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_SUPERVISOR", ::cID_SUPERVISOR, ::cID_SUPERVISOR , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_WORKSTATION", ::cID_WORKSTATION, ::cID_WORKSTATION , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NET_VALUE", ::nNET_VALUE, ::nNET_VALUE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("OFFICIAL_BILL", ::cOFFICIAL_BILL, ::cOFFICIAL_BILL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PDV_NUMBER", ::cPDV_NUMBER, ::cPDV_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PERC_DISCOUNT", ::nPERC_DISCOUNT, ::nPERC_DISCOUNT , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RATE_CURRENCY", ::nRATE_CURRENCY, ::nRATE_CURRENCY , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RESERVE", ::cRESERVE, ::cRESERVE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RETAIL_STORE_CUSTOMER", ::cRETAIL_STORE_CUSTOMER, ::cRETAIL_STORE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SERIE_OFFICIAL_BILL", ::cSERIE_OFFICIAL_BILL, ::cSERIE_OFFICIAL_BILL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TIME_SALE", ::cTIME_SALE, ::cTIME_SALE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TOTAL_DISCOUNTS", ::nTOTAL_DISCOUNTS, ::nTOTAL_DISCOUNTS , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TOTAL_VALUE", ::nTOTAL_VALUE, ::nTOTAL_VALUE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TYPE_CUSTOMER", ::cTYPE_CUSTOMER, ::cTYPE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TYPE_SALE", ::cTYPE_SALE, ::cTYPE_SALE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERFIELDS", ::oWSUSERFIELDS, ::oWSUSERFIELDS , "ARRAYOFUSERFIELD", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_GROSS", ::nVL_GROSS, ::nVL_GROSS , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_MERC", ::nVL_MERC, ::nVL_MERC , "float", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STHEADER
	Local oNode36
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cADM_FIN           :=  WSAdvValue( oResponse,"_ADM_FIN","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCHANGE_CURRENCY_1 :=  WSAdvValue( oResponse,"_CHANGE_CURRENCY_1","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nCHANGE_CURRENCY_2 :=  WSAdvValue( oResponse,"_CHANGE_CURRENCY_2","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nCHANGE_CURRENCY_3 :=  WSAdvValue( oResponse,"_CHANGE_CURRENCY_3","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nCHANGE_CURRENCY_4 :=  WSAdvValue( oResponse,"_CHANGE_CURRENCY_4","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nCHANGE_CURRENCY_5 :=  WSAdvValue( oResponse,"_CHANGE_CURRENCY_5","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nCREDIT_VALUE      :=  WSAdvValue( oResponse,"_CREDIT_VALUE","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nCURRENCY          :=  WSAdvValue( oResponse,"_CURRENCY","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::dDATE_VALID        :=  WSAdvValue( oResponse,"_DATE_VALID","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::nDESC_FIN          :=  WSAdvValue( oResponse,"_DESC_FIN","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::dDT_EMIS_NF        :=  WSAdvValue( oResponse,"_DT_EMIS_NF","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::dDT_SALE           :=  WSAdvValue( oResponse,"_DT_SALE","date",NIL,"Property dDT_SALE as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cID_BRANCH         :=  WSAdvValue( oResponse,"_ID_BRANCH","string",NIL,"Property cID_BRANCH as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_CUSTOMER       :=  WSAdvValue( oResponse,"_ID_CUSTOMER","string",NIL,"Property cID_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_OPERATOR       :=  WSAdvValue( oResponse,"_ID_OPERATOR","string",NIL,"Property cID_OPERATOR as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_RESERVE        :=  WSAdvValue( oResponse,"_ID_RESERVE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID_RETAIL_STORE   :=  WSAdvValue( oResponse,"_ID_RETAIL_STORE","string",NIL,"Property cID_RETAIL_STORE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_SALE_POS       :=  WSAdvValue( oResponse,"_ID_SALE_POS","string",NIL,"Property cID_SALE_POS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_SELLER         :=  WSAdvValue( oResponse,"_ID_SELLER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID_SHIFT          :=  WSAdvValue( oResponse,"_ID_SHIFT","string",NIL,"Property cID_SHIFT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_SUPERVISOR     :=  WSAdvValue( oResponse,"_ID_SUPERVISOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID_WORKSTATION    :=  WSAdvValue( oResponse,"_ID_WORKSTATION","string",NIL,"Property cID_WORKSTATION as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nNET_VALUE         :=  WSAdvValue( oResponse,"_NET_VALUE","float",NIL,"Property nNET_VALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cOFFICIAL_BILL     :=  WSAdvValue( oResponse,"_OFFICIAL_BILL","string",NIL,"Property cOFFICIAL_BILL as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPDV_NUMBER        :=  WSAdvValue( oResponse,"_PDV_NUMBER","string",NIL,"Property cPDV_NUMBER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nPERC_DISCOUNT     :=  WSAdvValue( oResponse,"_PERC_DISCOUNT","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nRATE_CURRENCY     :=  WSAdvValue( oResponse,"_RATE_CURRENCY","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cRESERVE           :=  WSAdvValue( oResponse,"_RESERVE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cRETAIL_STORE_CUSTOMER :=  WSAdvValue( oResponse,"_RETAIL_STORE_CUSTOMER","string",NIL,"Property cRETAIL_STORE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cSERIE_OFFICIAL_BILL :=  WSAdvValue( oResponse,"_SERIE_OFFICIAL_BILL","string",NIL,"Property cSERIE_OFFICIAL_BILL as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTIME_SALE         :=  WSAdvValue( oResponse,"_TIME_SALE","string",NIL,"Property cTIME_SALE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nTOTAL_DISCOUNTS   :=  WSAdvValue( oResponse,"_TOTAL_DISCOUNTS","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nTOTAL_VALUE       :=  WSAdvValue( oResponse,"_TOTAL_VALUE","float",NIL,"Property nTOTAL_VALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cTYPE_CUSTOMER     :=  WSAdvValue( oResponse,"_TYPE_CUSTOMER","string",NIL,"Property cTYPE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTYPE_SALE         :=  WSAdvValue( oResponse,"_TYPE_SALE","string",NIL,"Property cTYPE_SALE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode36 :=  WSAdvValue( oResponse,"_USERFIELDS","ARRAYOFUSERFIELD",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode36 != NIL
		::oWSUSERFIELDS := WSSALES_ARRAYOFUSERFIELD():New()
		::oWSUSERFIELDS:SoapRecv(oNode36)
	EndIf
	::nVL_GROSS          :=  WSAdvValue( oResponse,"_VL_GROSS","float",NIL,"Property nVL_GROSS as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVL_MERC           :=  WSAdvValue( oResponse,"_VL_MERC","float",NIL,"Property nVL_MERC as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFSTITEMS

WSSTRUCT WSSALES_ARRAYOFSTITEMS
	WSDATA   oWSSTITEMS                AS WSSALES_STITEMS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSTITEMS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSTITEMS
	::oWSSTITEMS           := {} // Array Of  WSSALES_STITEMS():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSTITEMS
	Local oClone := WSSALES_ARRAYOFSTITEMS():NEW()
	oClone:oWSSTITEMS := NIL
	If ::oWSSTITEMS <> NIL 
		oClone:oWSSTITEMS := {}
		aEval( ::oWSSTITEMS , { |x| aadd( oClone:oWSSTITEMS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_ARRAYOFSTITEMS
	Local cSoap := ""
	aEval( ::oWSSTITEMS , {|x| cSoap := cSoap  +  WSSoapValue("STITEMS", x , x , "STITEMS", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSTITEMS
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STITEMS","STITEMS",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTITEMS , WSSALES_STITEMS():New() )
			::oWSSTITEMS[len(::oWSSTITEMS)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFSTNCC

WSSTRUCT WSSALES_ARRAYOFSTNCC
	WSDATA   oWSSTNCC                  AS WSSALES_STNCC OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSTNCC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSTNCC
	::oWSSTNCC             := {} // Array Of  WSSALES_STNCC():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSTNCC
	Local oClone := WSSALES_ARRAYOFSTNCC():NEW()
	oClone:oWSSTNCC := NIL
	If ::oWSSTNCC <> NIL 
		oClone:oWSSTNCC := {}
		aEval( ::oWSSTNCC , { |x| aadd( oClone:oWSSTNCC , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_ARRAYOFSTNCC
	Local cSoap := ""
	aEval( ::oWSSTNCC , {|x| cSoap := cSoap  +  WSSoapValue("STNCC", x , x , "STNCC", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSTNCC
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STNCC","STNCC",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTNCC , WSSALES_STNCC():New() )
			::oWSSTNCC[len(::oWSSTNCC)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFSTPAYMENTS

WSSTRUCT WSSALES_ARRAYOFSTPAYMENTS
	WSDATA   oWSSTPAYMENTS             AS WSSALES_STPAYMENTS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSTPAYMENTS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSTPAYMENTS
	::oWSSTPAYMENTS        := {} // Array Of  WSSALES_STPAYMENTS():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSTPAYMENTS
	Local oClone := WSSALES_ARRAYOFSTPAYMENTS():NEW()
	oClone:oWSSTPAYMENTS := NIL
	If ::oWSSTPAYMENTS <> NIL 
		oClone:oWSSTPAYMENTS := {}
		aEval( ::oWSSTPAYMENTS , { |x| aadd( oClone:oWSSTPAYMENTS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_ARRAYOFSTPAYMENTS
	Local cSoap := ""
	aEval( ::oWSSTPAYMENTS , {|x| cSoap := cSoap  +  WSSoapValue("STPAYMENTS", x , x , "STPAYMENTS", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSTPAYMENTS
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STPAYMENTS","STPAYMENTS",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTPAYMENTS , WSSALES_STPAYMENTS():New() )
			::oWSSTPAYMENTS[len(::oWSSTPAYMENTS)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFSTTAX

WSSTRUCT WSSALES_ARRAYOFSTTAX
	WSDATA   oWSSTTAX                  AS WSSALES_STTAX OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSTTAX
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSTTAX
	::oWSSTTAX             := {} // Array Of  WSSALES_STTAX():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSTTAX
	Local oClone := WSSALES_ARRAYOFSTTAX():NEW()
	oClone:oWSSTTAX := NIL
	If ::oWSSTTAX <> NIL 
		oClone:oWSSTTAX := {}
		aEval( ::oWSSTTAX , { |x| aadd( oClone:oWSSTTAX , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_ARRAYOFSTTAX
	Local cSoap := ""
	aEval( ::oWSSTTAX , {|x| cSoap := cSoap  +  WSSoapValue("STTAX", x , x , "STTAX", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSTTAX
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STTAX","STTAX",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTTAX , WSSALES_STTAX():New() )
			::oWSSTTAX[len(::oWSSTTAX)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFUSERFIELD

WSSTRUCT WSSALES_ARRAYOFUSERFIELD
	WSDATA   oWSUSERFIELD              AS WSSALES_USERFIELD OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFUSERFIELD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFUSERFIELD
	::oWSUSERFIELD         := {} // Array Of  WSSALES_USERFIELD():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFUSERFIELD
	Local oClone := WSSALES_ARRAYOFUSERFIELD():NEW()
	oClone:oWSUSERFIELD := NIL
	If ::oWSUSERFIELD <> NIL 
		oClone:oWSUSERFIELD := {}
		aEval( ::oWSUSERFIELD , { |x| aadd( oClone:oWSUSERFIELD , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_ARRAYOFUSERFIELD
	Local cSoap := ""
	aEval( ::oWSUSERFIELD , {|x| cSoap := cSoap  +  WSSoapValue("USERFIELD", x , x , "USERFIELD", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFUSERFIELD
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_USERFIELD","USERFIELD",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSUSERFIELD , WSSALES_USERFIELD():New() )
			::oWSUSERFIELD[len(::oWSUSERFIELD)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STITEMS

WSSTRUCT WSSALES_STITEMS
	WSDATA   cCODBAR                   AS string OPTIONAL
	WSDATA   cDELIVERY                 AS string OPTIONAL
	WSDATA   dDT_EMIS_OFFICIAL_BILL    AS date OPTIONAL
	WSDATA   cID_PRODUCT               AS string
	WSDATA   cID_RESERVATION           AS string OPTIONAL
	WSDATA   cID_RESERVATION_STORE     AS string OPTIONAL
	WSDATA   cID_SELLER                AS string OPTIONAL
	WSDATA   cID_TABLE_PRICE           AS string OPTIONAL
	WSDATA   cLOCAL                    AS string
	WSDATA   cOFFICIAL_BILL            AS string OPTIONAL
	WSDATA   cPDV_NUMBER               AS string
	WSDATA   nPRICE_TABLE              AS float OPTIONAL
	WSDATA   oWSPROMO                  AS WSSALES_ARRAYOFSTITPROMO OPTIONAL
	WSDATA   nQUANTITY                 AS float
	WSDATA   cRESERVE_BRANCH           AS string OPTIONAL
	WSDATA   cRESERVE_COMPANY          AS string OPTIONAL
	WSDATA   nSEQUENCE                 AS integer
	WSDATA   cSERIE_NUMBER             AS string OPTIONAL
	WSDATA   cSERIE_OFFICIAL_BILL      AS string OPTIONAL
	WSDATA   oWSTAX_PRODUCT            AS WSSALES_ARRAYOFSTTXPRD OPTIONAL
	WSDATA   cTES                      AS string OPTIONAL
	WSDATA   nTX_DISCOUNT              AS float OPTIONAL
	WSDATA   cTYPE_SALE                AS string
	WSDATA   cUNIT2_OF_MEASURE         AS string OPTIONAL
	WSDATA   cUNIT_OF_MEASURE          AS string
	WSDATA   oWSUSERFIELDS             AS WSSALES_ARRAYOFUSERFIELD OPTIONAL
	WSDATA   nVALUE_ACCRETION_FIN      AS float OPTIONAL
	WSDATA   nVALUE_ITEM               AS float
	WSDATA   nVALUE_UNIT               AS float
	WSDATA   nVL_DISCOUNT              AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STITEMS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STITEMS
Return

WSMETHOD CLONE WSCLIENT WSSALES_STITEMS
	Local oClone := WSSALES_STITEMS():NEW()
	oClone:cCODBAR              := ::cCODBAR
	oClone:cDELIVERY            := ::cDELIVERY
	oClone:dDT_EMIS_OFFICIAL_BILL := ::dDT_EMIS_OFFICIAL_BILL
	oClone:cID_PRODUCT          := ::cID_PRODUCT
	oClone:cID_RESERVATION      := ::cID_RESERVATION
	oClone:cID_RESERVATION_STORE := ::cID_RESERVATION_STORE
	oClone:cID_SELLER           := ::cID_SELLER
	oClone:cID_TABLE_PRICE      := ::cID_TABLE_PRICE
	oClone:cLOCAL               := ::cLOCAL
	oClone:cOFFICIAL_BILL       := ::cOFFICIAL_BILL
	oClone:cPDV_NUMBER          := ::cPDV_NUMBER
	oClone:nPRICE_TABLE         := ::nPRICE_TABLE
	oClone:oWSPROMO             := IIF(::oWSPROMO = NIL , NIL , ::oWSPROMO:Clone() )
	oClone:nQUANTITY            := ::nQUANTITY
	oClone:cRESERVE_BRANCH      := ::cRESERVE_BRANCH
	oClone:cRESERVE_COMPANY     := ::cRESERVE_COMPANY
	oClone:nSEQUENCE            := ::nSEQUENCE
	oClone:cSERIE_NUMBER        := ::cSERIE_NUMBER
	oClone:cSERIE_OFFICIAL_BILL := ::cSERIE_OFFICIAL_BILL
	oClone:oWSTAX_PRODUCT       := IIF(::oWSTAX_PRODUCT = NIL , NIL , ::oWSTAX_PRODUCT:Clone() )
	oClone:cTES                 := ::cTES
	oClone:nTX_DISCOUNT         := ::nTX_DISCOUNT
	oClone:cTYPE_SALE           := ::cTYPE_SALE
	oClone:cUNIT2_OF_MEASURE    := ::cUNIT2_OF_MEASURE
	oClone:cUNIT_OF_MEASURE     := ::cUNIT_OF_MEASURE
	oClone:oWSUSERFIELDS        := IIF(::oWSUSERFIELDS = NIL , NIL , ::oWSUSERFIELDS:Clone() )
	oClone:nVALUE_ACCRETION_FIN := ::nVALUE_ACCRETION_FIN
	oClone:nVALUE_ITEM          := ::nVALUE_ITEM
	oClone:nVALUE_UNIT          := ::nVALUE_UNIT
	oClone:nVL_DISCOUNT         := ::nVL_DISCOUNT
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STITEMS
	Local cSoap := ""
	cSoap += WSSoapValue("CODBAR", ::cCODBAR, ::cCODBAR , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DELIVERY", ::cDELIVERY, ::cDELIVERY , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_EMIS_OFFICIAL_BILL", ::dDT_EMIS_OFFICIAL_BILL, ::dDT_EMIS_OFFICIAL_BILL , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_PRODUCT", ::cID_PRODUCT, ::cID_PRODUCT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_RESERVATION", ::cID_RESERVATION, ::cID_RESERVATION , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_RESERVATION_STORE", ::cID_RESERVATION_STORE, ::cID_RESERVATION_STORE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_SELLER", ::cID_SELLER, ::cID_SELLER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_TABLE_PRICE", ::cID_TABLE_PRICE, ::cID_TABLE_PRICE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOCAL", ::cLOCAL, ::cLOCAL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("OFFICIAL_BILL", ::cOFFICIAL_BILL, ::cOFFICIAL_BILL , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PDV_NUMBER", ::cPDV_NUMBER, ::cPDV_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PRICE_TABLE", ::nPRICE_TABLE, ::nPRICE_TABLE , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PROMO", ::oWSPROMO, ::oWSPROMO , "ARRAYOFSTITPROMO", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("QUANTITY", ::nQUANTITY, ::nQUANTITY , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RESERVE_BRANCH", ::cRESERVE_BRANCH, ::cRESERVE_BRANCH , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RESERVE_COMPANY", ::cRESERVE_COMPANY, ::cRESERVE_COMPANY , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SEQUENCE", ::nSEQUENCE, ::nSEQUENCE , "integer", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SERIE_NUMBER", ::cSERIE_NUMBER, ::cSERIE_NUMBER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SERIE_OFFICIAL_BILL", ::cSERIE_OFFICIAL_BILL, ::cSERIE_OFFICIAL_BILL , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_PRODUCT", ::oWSTAX_PRODUCT, ::oWSTAX_PRODUCT , "ARRAYOFSTTXPRD", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TES", ::cTES, ::cTES , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TX_DISCOUNT", ::nTX_DISCOUNT, ::nTX_DISCOUNT , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TYPE_SALE", ::cTYPE_SALE, ::cTYPE_SALE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("UNIT2_OF_MEASURE", ::cUNIT2_OF_MEASURE, ::cUNIT2_OF_MEASURE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("UNIT_OF_MEASURE", ::cUNIT_OF_MEASURE, ::cUNIT_OF_MEASURE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERFIELDS", ::oWSUSERFIELDS, ::oWSUSERFIELDS , "ARRAYOFUSERFIELD", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_ACCRETION_FIN", ::nVALUE_ACCRETION_FIN, ::nVALUE_ACCRETION_FIN , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_ITEM", ::nVALUE_ITEM, ::nVALUE_ITEM , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_UNIT", ::nVALUE_UNIT, ::nVALUE_UNIT , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_DISCOUNT", ::nVL_DISCOUNT, ::nVL_DISCOUNT , "float", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STITEMS
	Local oNode13
	Local oNode20
	Local oNode26
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODBAR            :=  WSAdvValue( oResponse,"_CODBAR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDELIVERY          :=  WSAdvValue( oResponse,"_DELIVERY","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::dDT_EMIS_OFFICIAL_BILL :=  WSAdvValue( oResponse,"_DT_EMIS_OFFICIAL_BILL","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::cID_PRODUCT        :=  WSAdvValue( oResponse,"_ID_PRODUCT","string",NIL,"Property cID_PRODUCT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_RESERVATION    :=  WSAdvValue( oResponse,"_ID_RESERVATION","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID_RESERVATION_STORE :=  WSAdvValue( oResponse,"_ID_RESERVATION_STORE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID_SELLER         :=  WSAdvValue( oResponse,"_ID_SELLER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID_TABLE_PRICE    :=  WSAdvValue( oResponse,"_ID_TABLE_PRICE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLOCAL             :=  WSAdvValue( oResponse,"_LOCAL","string",NIL,"Property cLOCAL as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cOFFICIAL_BILL     :=  WSAdvValue( oResponse,"_OFFICIAL_BILL","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPDV_NUMBER        :=  WSAdvValue( oResponse,"_PDV_NUMBER","string",NIL,"Property cPDV_NUMBER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nPRICE_TABLE       :=  WSAdvValue( oResponse,"_PRICE_TABLE","float",NIL,NIL,NIL,"N",NIL,NIL) 
	oNode13 :=  WSAdvValue( oResponse,"_PROMO","ARRAYOFSTITPROMO",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode13 != NIL
		::oWSPROMO := WSSALES_ARRAYOFSTITPROMO():New()
		::oWSPROMO:SoapRecv(oNode13)
	EndIf
	::nQUANTITY          :=  WSAdvValue( oResponse,"_QUANTITY","float",NIL,"Property nQUANTITY as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cRESERVE_BRANCH    :=  WSAdvValue( oResponse,"_RESERVE_BRANCH","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cRESERVE_COMPANY   :=  WSAdvValue( oResponse,"_RESERVE_COMPANY","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nSEQUENCE          :=  WSAdvValue( oResponse,"_SEQUENCE","integer",NIL,"Property nSEQUENCE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cSERIE_NUMBER      :=  WSAdvValue( oResponse,"_SERIE_NUMBER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cSERIE_OFFICIAL_BILL :=  WSAdvValue( oResponse,"_SERIE_OFFICIAL_BILL","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode20 :=  WSAdvValue( oResponse,"_TAX_PRODUCT","ARRAYOFSTTXPRD",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode20 != NIL
		::oWSTAX_PRODUCT := WSSALES_ARRAYOFSTTXPRD():New()
		::oWSTAX_PRODUCT:SoapRecv(oNode20)
	EndIf
	::cTES               :=  WSAdvValue( oResponse,"_TES","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nTX_DISCOUNT       :=  WSAdvValue( oResponse,"_TX_DISCOUNT","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cTYPE_SALE         :=  WSAdvValue( oResponse,"_TYPE_SALE","string",NIL,"Property cTYPE_SALE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cUNIT2_OF_MEASURE  :=  WSAdvValue( oResponse,"_UNIT2_OF_MEASURE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUNIT_OF_MEASURE   :=  WSAdvValue( oResponse,"_UNIT_OF_MEASURE","string",NIL,"Property cUNIT_OF_MEASURE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode26 :=  WSAdvValue( oResponse,"_USERFIELDS","ARRAYOFUSERFIELD",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode26 != NIL
		::oWSUSERFIELDS := WSSALES_ARRAYOFUSERFIELD():New()
		::oWSUSERFIELDS:SoapRecv(oNode26)
	EndIf
	::nVALUE_ACCRETION_FIN :=  WSAdvValue( oResponse,"_VALUE_ACCRETION_FIN","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nVALUE_ITEM        :=  WSAdvValue( oResponse,"_VALUE_ITEM","float",NIL,"Property nVALUE_ITEM as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVALUE_UNIT        :=  WSAdvValue( oResponse,"_VALUE_UNIT","float",NIL,"Property nVALUE_UNIT as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVL_DISCOUNT       :=  WSAdvValue( oResponse,"_VL_DISCOUNT","float",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure STNCC

WSSTRUCT WSSALES_STNCC
	WSDATA   dDT_VALID_NCC             AS date
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cNCC_NUMBER               AS string
	WSDATA   cNCC_SERIE                AS string
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSDATA   nVALUE_TOTAL              AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STNCC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STNCC
Return

WSMETHOD CLONE WSCLIENT WSSALES_STNCC
	Local oClone := WSSALES_STNCC():NEW()
	oClone:dDT_VALID_NCC        := ::dDT_VALID_NCC
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cNCC_NUMBER          := ::cNCC_NUMBER
	oClone:cNCC_SERIE           := ::cNCC_SERIE
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
	oClone:nVALUE_TOTAL         := ::nVALUE_TOTAL
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STNCC
	Local cSoap := ""
	cSoap += WSSoapValue("DT_VALID_NCC", ::dDT_VALID_NCC, ::dDT_VALID_NCC , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CUSTOMER", ::cID_CUSTOMER, ::cID_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NCC_NUMBER", ::cNCC_NUMBER, ::cNCC_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NCC_SERIE", ::cNCC_SERIE, ::cNCC_SERIE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RETAIL_STORE_CUSTOMER", ::cRETAIL_STORE_CUSTOMER, ::cRETAIL_STORE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_TOTAL", ::nVALUE_TOTAL, ::nVALUE_TOTAL , "float", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STNCC
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDT_VALID_NCC      :=  WSAdvValue( oResponse,"_DT_VALID_NCC","date",NIL,"Property dDT_VALID_NCC as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cID_BRANCH         :=  WSAdvValue( oResponse,"_ID_BRANCH","string",NIL,"Property cID_BRANCH as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_CUSTOMER       :=  WSAdvValue( oResponse,"_ID_CUSTOMER","string",NIL,"Property cID_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNCC_NUMBER        :=  WSAdvValue( oResponse,"_NCC_NUMBER","string",NIL,"Property cNCC_NUMBER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNCC_SERIE         :=  WSAdvValue( oResponse,"_NCC_SERIE","string",NIL,"Property cNCC_SERIE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cRETAIL_STORE_CUSTOMER :=  WSAdvValue( oResponse,"_RETAIL_STORE_CUSTOMER","string",NIL,"Property cRETAIL_STORE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nVALUE_TOTAL       :=  WSAdvValue( oResponse,"_VALUE_TOTAL","float",NIL,"Property nVALUE_TOTAL as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure STPAYMENTS

WSSTRUCT WSSALES_STPAYMENTS
	WSDATA   cADMIN_FINAN              AS string OPTIONAL
	WSDATA   nCHANGE                   AS float OPTIONAL
	WSDATA   cCONDITION_PAYMENT        AS string
	WSDATA   cCUIT                     AS string OPTIONAL
	WSDATA   nCURRENCY                 AS float
	WSDATA   nDISCOUNT                 AS float OPTIONAL
	WSDATA   cMETHOD_PAYMENT           AS string
	WSDATA   cNAME_CUSTOMER            AS string OPTIONAL
	WSDATA   cNOTES                    AS string OPTIONAL
	WSDATA   cNUMBER_CARD              AS string OPTIONAL
	WSDATA   cSEQUENCE                 AS string
	WSDATA   cTYPE_CARD                AS string OPTIONAL
	WSDATA   oWSUSERFIELDS             AS WSSALES_ARRAYOFUSERFIELD OPTIONAL
	WSDATA   nVALUE                    AS float
	WSDATA   nVALUE_CURRENCY_1         AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STPAYMENTS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STPAYMENTS
Return

WSMETHOD CLONE WSCLIENT WSSALES_STPAYMENTS
	Local oClone := WSSALES_STPAYMENTS():NEW()
	oClone:cADMIN_FINAN         := ::cADMIN_FINAN
	oClone:nCHANGE              := ::nCHANGE
	oClone:cCONDITION_PAYMENT   := ::cCONDITION_PAYMENT
	oClone:cCUIT                := ::cCUIT
	oClone:nCURRENCY            := ::nCURRENCY
	oClone:nDISCOUNT            := ::nDISCOUNT
	oClone:cMETHOD_PAYMENT      := ::cMETHOD_PAYMENT
	oClone:cNAME_CUSTOMER       := ::cNAME_CUSTOMER
	oClone:cNOTES               := ::cNOTES
	oClone:cNUMBER_CARD         := ::cNUMBER_CARD
	oClone:cSEQUENCE            := ::cSEQUENCE
	oClone:cTYPE_CARD           := ::cTYPE_CARD
	oClone:oWSUSERFIELDS        := IIF(::oWSUSERFIELDS = NIL , NIL , ::oWSUSERFIELDS:Clone() )
	oClone:nVALUE               := ::nVALUE
	oClone:nVALUE_CURRENCY_1    := ::nVALUE_CURRENCY_1
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STPAYMENTS
	Local cSoap := ""
	cSoap += WSSoapValue("ADMIN_FINAN", ::cADMIN_FINAN, ::cADMIN_FINAN , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CHANGE", ::nCHANGE, ::nCHANGE , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CONDITION_PAYMENT", ::cCONDITION_PAYMENT, ::cCONDITION_PAYMENT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUIT", ::cCUIT, ::cCUIT , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CURRENCY", ::nCURRENCY, ::nCURRENCY , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DISCOUNT", ::nDISCOUNT, ::nDISCOUNT , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("METHOD_PAYMENT", ::cMETHOD_PAYMENT, ::cMETHOD_PAYMENT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NAME_CUSTOMER", ::cNAME_CUSTOMER, ::cNAME_CUSTOMER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NOTES", ::cNOTES, ::cNOTES , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NUMBER_CARD", ::cNUMBER_CARD, ::cNUMBER_CARD , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SEQUENCE", ::cSEQUENCE, ::cSEQUENCE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TYPE_CARD", ::cTYPE_CARD, ::cTYPE_CARD , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERFIELDS", ::oWSUSERFIELDS, ::oWSUSERFIELDS , "ARRAYOFUSERFIELD", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE", ::nVALUE, ::nVALUE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_CURRENCY_1", ::nVALUE_CURRENCY_1, ::nVALUE_CURRENCY_1 , "float", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STPAYMENTS
	Local oNode13
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cADMIN_FINAN       :=  WSAdvValue( oResponse,"_ADMIN_FINAN","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCHANGE            :=  WSAdvValue( oResponse,"_CHANGE","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cCONDITION_PAYMENT :=  WSAdvValue( oResponse,"_CONDITION_PAYMENT","string",NIL,"Property cCONDITION_PAYMENT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCUIT              :=  WSAdvValue( oResponse,"_CUIT","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCURRENCY          :=  WSAdvValue( oResponse,"_CURRENCY","float",NIL,"Property nCURRENCY as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nDISCOUNT          :=  WSAdvValue( oResponse,"_DISCOUNT","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cMETHOD_PAYMENT    :=  WSAdvValue( oResponse,"_METHOD_PAYMENT","string",NIL,"Property cMETHOD_PAYMENT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNAME_CUSTOMER     :=  WSAdvValue( oResponse,"_NAME_CUSTOMER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNOTES             :=  WSAdvValue( oResponse,"_NOTES","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNUMBER_CARD       :=  WSAdvValue( oResponse,"_NUMBER_CARD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cSEQUENCE          :=  WSAdvValue( oResponse,"_SEQUENCE","string",NIL,"Property cSEQUENCE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTYPE_CARD         :=  WSAdvValue( oResponse,"_TYPE_CARD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode13 :=  WSAdvValue( oResponse,"_USERFIELDS","ARRAYOFUSERFIELD",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode13 != NIL
		::oWSUSERFIELDS := WSSALES_ARRAYOFUSERFIELD():New()
		::oWSUSERFIELDS:SoapRecv(oNode13)
	EndIf
	::nVALUE             :=  WSAdvValue( oResponse,"_VALUE","float",NIL,"Property nVALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVALUE_CURRENCY_1  :=  WSAdvValue( oResponse,"_VALUE_CURRENCY_1","float",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure STTAX

WSSTRUCT WSSALES_STTAX
	WSDATA   cSEQUENCE                 AS string
	WSDATA   nTAX_ABLE_AMOUNT          AS float
	WSDATA   nTAX_AMOUNT               AS float
	WSDATA   cTAX_AUTHORITY            AS string
	WSDATA   nTAX_PERCENTAGE           AS float
	WSDATA   cTAX_TYPE                 AS string
	WSDATA   cTAX_TYPE_CODE            AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STTAX
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STTAX
Return

WSMETHOD CLONE WSCLIENT WSSALES_STTAX
	Local oClone := WSSALES_STTAX():NEW()
	oClone:cSEQUENCE            := ::cSEQUENCE
	oClone:nTAX_ABLE_AMOUNT     := ::nTAX_ABLE_AMOUNT
	oClone:nTAX_AMOUNT          := ::nTAX_AMOUNT
	oClone:cTAX_AUTHORITY       := ::cTAX_AUTHORITY
	oClone:nTAX_PERCENTAGE      := ::nTAX_PERCENTAGE
	oClone:cTAX_TYPE            := ::cTAX_TYPE
	oClone:cTAX_TYPE_CODE       := ::cTAX_TYPE_CODE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STTAX
	Local cSoap := ""
	cSoap += WSSoapValue("SEQUENCE", ::cSEQUENCE, ::cSEQUENCE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_ABLE_AMOUNT", ::nTAX_ABLE_AMOUNT, ::nTAX_ABLE_AMOUNT , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_AMOUNT", ::nTAX_AMOUNT, ::nTAX_AMOUNT , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_AUTHORITY", ::cTAX_AUTHORITY, ::cTAX_AUTHORITY , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_PERCENTAGE", ::nTAX_PERCENTAGE, ::nTAX_PERCENTAGE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_TYPE", ::cTAX_TYPE, ::cTAX_TYPE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_TYPE_CODE", ::cTAX_TYPE_CODE, ::cTAX_TYPE_CODE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STTAX
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cSEQUENCE          :=  WSAdvValue( oResponse,"_SEQUENCE","string",NIL,"Property cSEQUENCE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nTAX_ABLE_AMOUNT   :=  WSAdvValue( oResponse,"_TAX_ABLE_AMOUNT","float",NIL,"Property nTAX_ABLE_AMOUNT as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTAX_AMOUNT        :=  WSAdvValue( oResponse,"_TAX_AMOUNT","float",NIL,"Property nTAX_AMOUNT as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cTAX_AUTHORITY     :=  WSAdvValue( oResponse,"_TAX_AUTHORITY","string",NIL,"Property cTAX_AUTHORITY as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nTAX_PERCENTAGE    :=  WSAdvValue( oResponse,"_TAX_PERCENTAGE","float",NIL,"Property nTAX_PERCENTAGE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cTAX_TYPE          :=  WSAdvValue( oResponse,"_TAX_TYPE","string",NIL,"Property cTAX_TYPE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTAX_TYPE_CODE     :=  WSAdvValue( oResponse,"_TAX_TYPE_CODE","string",NIL,"Property cTAX_TYPE_CODE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure USERFIELD

WSSTRUCT WSSALES_USERFIELD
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
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_USERFIELD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_USERFIELD
Return

WSMETHOD CLONE WSCLIENT WSSALES_USERFIELD
	Local oClone := WSSALES_USERFIELD():NEW()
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

WSMETHOD SOAPSEND WSCLIENT WSSALES_USERFIELD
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

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_USERFIELD
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cUSERCOMBOBOX      :=  WSAdvValue( oResponse,"_USERCOMBOBOX","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nUSERDEC           :=  WSAdvValue( oResponse,"_USERDEC","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cUSERF3            :=  WSAdvValue( oResponse,"_USERF3","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERNAME          :=  WSAdvValue( oResponse,"_USERNAME","string",NIL,"Property cUSERNAME as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lUSEROBLIG         :=  WSAdvValue( oResponse,"_USEROBLIG","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::cUSERPICTURE       :=  WSAdvValue( oResponse,"_USERPICTURE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nUSERSIZE          :=  WSAdvValue( oResponse,"_USERSIZE","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cUSERTAG           :=  WSAdvValue( oResponse,"_USERTAG","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERTITLE         :=  WSAdvValue( oResponse,"_USERTITLE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERTYPE          :=  WSAdvValue( oResponse,"_USERTYPE","string",NIL,"Property cUSERTYPE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFSTITPROMO

WSSTRUCT WSSALES_ARRAYOFSTITPROMO
	WSDATA   oWSSTITPROMO              AS WSSALES_STITPROMO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSTITPROMO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSTITPROMO
	::oWSSTITPROMO         := {} // Array Of  WSSALES_STITPROMO():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSTITPROMO
	Local oClone := WSSALES_ARRAYOFSTITPROMO():NEW()
	oClone:oWSSTITPROMO := NIL
	If ::oWSSTITPROMO <> NIL 
		oClone:oWSSTITPROMO := {}
		aEval( ::oWSSTITPROMO , { |x| aadd( oClone:oWSSTITPROMO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_ARRAYOFSTITPROMO
	Local cSoap := ""
	aEval( ::oWSSTITPROMO , {|x| cSoap := cSoap  +  WSSoapValue("STITPROMO", x , x , "STITPROMO", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSTITPROMO
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STITPROMO","STITPROMO",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTITPROMO , WSSALES_STITPROMO():New() )
			::oWSSTITPROMO[len(::oWSSTITPROMO)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFSTTXPRD

WSSTRUCT WSSALES_ARRAYOFSTTXPRD
	WSDATA   oWSSTTXPRD                AS WSSALES_STTXPRD OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_ARRAYOFSTTXPRD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_ARRAYOFSTTXPRD
	::oWSSTTXPRD           := {} // Array Of  WSSALES_STTXPRD():New()
Return

WSMETHOD CLONE WSCLIENT WSSALES_ARRAYOFSTTXPRD
	Local oClone := WSSALES_ARRAYOFSTTXPRD():NEW()
	oClone:oWSSTTXPRD := NIL
	If ::oWSSTTXPRD <> NIL 
		oClone:oWSSTTXPRD := {}
		aEval( ::oWSSTTXPRD , { |x| aadd( oClone:oWSSTTXPRD , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_ARRAYOFSTTXPRD
	Local cSoap := ""
	aEval( ::oWSSTTXPRD , {|x| cSoap := cSoap  +  WSSoapValue("STTXPRD", x , x , "STTXPRD", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_ARRAYOFSTTXPRD
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STTXPRD","STTXPRD",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTTXPRD , WSSALES_STTXPRD():New() )
			::oWSSTTXPRD[len(::oWSSTTXPRD)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STITPROMO

WSSTRUCT WSSALES_STITPROMO
	WSDATA   cID_PROMO                 AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STITPROMO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STITPROMO
Return

WSMETHOD CLONE WSCLIENT WSSALES_STITPROMO
	Local oClone := WSSALES_STITPROMO():NEW()
	oClone:cID_PROMO            := ::cID_PROMO
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STITPROMO
	Local cSoap := ""
	cSoap += WSSoapValue("ID_PROMO", ::cID_PROMO, ::cID_PROMO , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STITPROMO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cID_PROMO          :=  WSAdvValue( oResponse,"_ID_PROMO","string",NIL,"Property cID_PROMO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure STTXPRD

WSSTRUCT WSSALES_STTXPRD
	WSDATA   cSEQUENCE                 AS string
	WSDATA   nTAX_ABLE_AMOUNT          AS float
	WSDATA   nTAX_AMOUNT               AS float
	WSDATA   cTAX_AUTHORITY            AS string
	WSDATA   nTAX_PERCENTAGE           AS float
	WSDATA   cTAX_TYPE                 AS string
	WSDATA   cTAX_TYPE_CODE            AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSALES_STTXPRD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSALES_STTXPRD
Return

WSMETHOD CLONE WSCLIENT WSSALES_STTXPRD
	Local oClone := WSSALES_STTXPRD():NEW()
	oClone:cSEQUENCE            := ::cSEQUENCE
	oClone:nTAX_ABLE_AMOUNT     := ::nTAX_ABLE_AMOUNT
	oClone:nTAX_AMOUNT          := ::nTAX_AMOUNT
	oClone:cTAX_AUTHORITY       := ::cTAX_AUTHORITY
	oClone:nTAX_PERCENTAGE      := ::nTAX_PERCENTAGE
	oClone:cTAX_TYPE            := ::cTAX_TYPE
	oClone:cTAX_TYPE_CODE       := ::cTAX_TYPE_CODE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSALES_STTXPRD
	Local cSoap := ""
	cSoap += WSSoapValue("SEQUENCE", ::cSEQUENCE, ::cSEQUENCE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_ABLE_AMOUNT", ::nTAX_ABLE_AMOUNT, ::nTAX_ABLE_AMOUNT , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_AMOUNT", ::nTAX_AMOUNT, ::nTAX_AMOUNT , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_AUTHORITY", ::cTAX_AUTHORITY, ::cTAX_AUTHORITY , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_PERCENTAGE", ::nTAX_PERCENTAGE, ::nTAX_PERCENTAGE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_TYPE", ::cTAX_TYPE, ::cTAX_TYPE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_TYPE_CODE", ::cTAX_TYPE_CODE, ::cTAX_TYPE_CODE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSALES_STTXPRD
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cSEQUENCE          :=  WSAdvValue( oResponse,"_SEQUENCE","string",NIL,"Property cSEQUENCE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nTAX_ABLE_AMOUNT   :=  WSAdvValue( oResponse,"_TAX_ABLE_AMOUNT","float",NIL,"Property nTAX_ABLE_AMOUNT as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTAX_AMOUNT        :=  WSAdvValue( oResponse,"_TAX_AMOUNT","float",NIL,"Property nTAX_AMOUNT as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cTAX_AUTHORITY     :=  WSAdvValue( oResponse,"_TAX_AUTHORITY","string",NIL,"Property cTAX_AUTHORITY as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nTAX_PERCENTAGE    :=  WSAdvValue( oResponse,"_TAX_PERCENTAGE","float",NIL,"Property nTAX_PERCENTAGE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cTAX_TYPE          :=  WSAdvValue( oResponse,"_TAX_TYPE","string",NIL,"Property cTAX_TYPE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTAX_TYPE_CODE     :=  WSAdvValue( oResponse,"_TAX_TYPE_CODE","string",NIL,"Property cTAX_TYPE_CODE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return