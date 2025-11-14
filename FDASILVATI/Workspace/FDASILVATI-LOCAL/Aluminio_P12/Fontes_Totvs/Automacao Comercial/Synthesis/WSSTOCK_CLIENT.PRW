#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.114:8101/ws/WSSTOCK.apw?WSDL
Generado en        06/04/14 17:31:21
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _HPTQYVL ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSSTOCK
------------------------------------------------------------------------------- */

WSCLIENT WSWSSTOCK

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CONSULTSTOCK
	WSMETHOD RESERVE

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSCONSULT                AS WSSTOCK_STSTOCK
	WSDATA   oWSCONSULTSTOCKRESULT     AS WSSTOCK_STRTSTOCK
	WSDATA   oWSRESERVE                AS WSSTOCK_STRESERVE
	WSDATA   oWSRESERVERESULT          AS WSSTOCK_STRTRESERV

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTSTOCK                AS WSSTOCK_STSTOCK
	WSDATA   oWSSTRESERVE              AS WSSTOCK_STRESERVE

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSSTOCK
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSSTOCK
	::oWSCONSULT         := WSSTOCK_STSTOCK():New()
	::oWSCONSULTSTOCKRESULT := WSSTOCK_STRTSTOCK():New()
	::oWSRESERVE         := WSSTOCK_STRESERVE():New()
	::oWSRESERVERESULT   := WSSTOCK_STRTRESERV():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTSTOCK         := ::oWSCONSULT
	::oWSSTRESERVE       := ::oWSRESERVE
Return

WSMETHOD RESET WSCLIENT WSWSSTOCK
	::oWSCONSULT         := NIL 
	::oWSCONSULTSTOCKRESULT := NIL 
	::oWSRESERVE         := NIL 
	::oWSRESERVERESULT   := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTSTOCK         := NIL
	::oWSSTRESERVE       := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSSTOCK
Local oClone := WSWSSTOCK():New()
	oClone:_URL          := ::_URL 
	oClone:oWSCONSULT    :=  IIF(::oWSCONSULT = NIL , NIL ,::oWSCONSULT:Clone() )
	oClone:oWSCONSULTSTOCKRESULT :=  IIF(::oWSCONSULTSTOCKRESULT = NIL , NIL ,::oWSCONSULTSTOCKRESULT:Clone() )
	oClone:oWSRESERVE    :=  IIF(::oWSRESERVE = NIL , NIL ,::oWSRESERVE:Clone() )
	oClone:oWSRESERVERESULT :=  IIF(::oWSRESERVERESULT = NIL , NIL ,::oWSRESERVERESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTSTOCK    := oClone:oWSCONSULT
	oClone:oWSSTRESERVE  := oClone:oWSRESERVE
Return oClone

// WSDL Method CONSULTSTOCK of Service WSWSSTOCK

WSMETHOD CONSULTSTOCK WSSEND oWSCONSULT WSRECEIVE oWSCONSULTSTOCKRESULT WSCLIENT WSWSSTOCK
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONSULTSTOCK xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("CONSULT", ::oWSCONSULT, oWSCONSULT , "STSTOCK", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CONSULTSTOCK>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/CONSULTSTOCK",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSSTOCK.apw")

::Init()
::oWSCONSULTSTOCKRESULT:SoapRecv( WSAdvValue( oXmlRet,"_CONSULTSTOCKRESPONSE:_CONSULTSTOCKRESULT","STRTSTOCK",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method RESERVE of Service WSWSSTOCK

WSMETHOD RESERVE WSSEND oWSRESERVE WSRECEIVE oWSRESERVERESULT WSCLIENT WSWSSTOCK
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<RESERVE xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("RESERVE", ::oWSRESERVE, oWSRESERVE , "STRESERVE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</RESERVE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/RESERVE",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSSTOCK.apw")

::Init()
::oWSRESERVERESULT:SoapRecv( WSAdvValue( oXmlRet,"_RESERVERESPONSE:_RESERVERESULT","STRTRESERV",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STSTOCK

WSSTRUCT WSSTOCK_STSTOCK
	WSDATA   cID_BRANCH                AS string OPTIONAL
	WSDATA   cID_PRODUCT               AS string
	WSDATA   cLOCAL                    AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSTOCK_STSTOCK
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSTOCK_STSTOCK
Return

WSMETHOD CLONE WSCLIENT WSSTOCK_STSTOCK
	Local oClone := WSSTOCK_STSTOCK():NEW()
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_PRODUCT          := ::cID_PRODUCT
	oClone:cLOCAL               := ::cLOCAL
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSTOCK_STSTOCK
	Local cSoap := ""
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_PRODUCT", ::cID_PRODUCT, ::cID_PRODUCT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOCAL", ::cLOCAL, ::cLOCAL , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure STRTSTOCK

WSSTRUCT WSSTOCK_STRTSTOCK
	WSDATA   nID_OPERATION             AS integer
	WSDATA   cID_PRODUCT               AS string
	WSDATA   cMESSAGE                  AS string
	WSDATA   oWSSTOCK                  AS WSSTOCK_ARRAYOFSTSTCPRD OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSTOCK_STRTSTOCK
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSTOCK_STRTSTOCK
Return

WSMETHOD CLONE WSCLIENT WSSTOCK_STRTSTOCK
	Local oClone := WSSTOCK_STRTSTOCK():NEW()
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cID_PRODUCT          := ::cID_PRODUCT
	oClone:cMESSAGE             := ::cMESSAGE
	oClone:oWSSTOCK             := IIF(::oWSSTOCK = NIL , NIL , ::oWSSTOCK:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSTOCK_STRTSTOCK
	Local oNode4
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","integer",NIL,"Property nID_OPERATION as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cID_PRODUCT        :=  WSAdvValue( oResponse,"_ID_PRODUCT","string",NIL,"Property cID_PRODUCT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode4 :=  WSAdvValue( oResponse,"_STOCK","ARRAYOFSTSTCPRD",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode4 != NIL
		::oWSSTOCK := WSSTOCK_ARRAYOFSTSTCPRD():New()
		::oWSSTOCK:SoapRecv(oNode4)
	EndIf
Return

// WSDL Data Structure STRESERVE

WSSTRUCT WSSTOCK_STRESERVE
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cID_PRODUCT               AS string
	WSDATA   cLOCAL                    AS string
	WSDATA   nQUANT_RESERVE            AS float
	WSDATA   cRETAIL_STORE_CUSTOMER    AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSTOCK_STRESERVE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSTOCK_STRESERVE
Return

WSMETHOD CLONE WSCLIENT WSSTOCK_STRESERVE
	Local oClone := WSSTOCK_STRESERVE():NEW()
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cID_PRODUCT          := ::cID_PRODUCT
	oClone:cLOCAL               := ::cLOCAL
	oClone:nQUANT_RESERVE       := ::nQUANT_RESERVE
	oClone:cRETAIL_STORE_CUSTOMER := ::cRETAIL_STORE_CUSTOMER
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSTOCK_STRESERVE
	Local cSoap := ""
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CUSTOMER", ::cID_CUSTOMER, ::cID_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_PRODUCT", ::cID_PRODUCT, ::cID_PRODUCT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOCAL", ::cLOCAL, ::cLOCAL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("QUANT_RESERVE", ::nQUANT_RESERVE, ::nQUANT_RESERVE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RETAIL_STORE_CUSTOMER", ::cRETAIL_STORE_CUSTOMER, ::cRETAIL_STORE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure STRTRESERV

WSSTRUCT WSSTOCK_STRTRESERV
	WSDATA   dDT_VALID                 AS date
	WSDATA   nID_OPERATION             AS float
	WSDATA   cID_PRODUCT               AS string
	WSDATA   cID_RESERVE               AS string
	WSDATA   cMESSAGE                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSTOCK_STRTRESERV
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSTOCK_STRTRESERV
Return

WSMETHOD CLONE WSCLIENT WSSTOCK_STRTRESERV
	Local oClone := WSSTOCK_STRTRESERV():NEW()
	oClone:dDT_VALID            := ::dDT_VALID
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cID_PRODUCT          := ::cID_PRODUCT
	oClone:cID_RESERVE          := ::cID_RESERVE
	oClone:cMESSAGE             := ::cMESSAGE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSTOCK_STRTRESERV
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDT_VALID          :=  WSAdvValue( oResponse,"_DT_VALID","date",NIL,"Property dDT_VALID as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","float",NIL,"Property nID_OPERATION as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cID_PRODUCT        :=  WSAdvValue( oResponse,"_ID_PRODUCT","string",NIL,"Property cID_PRODUCT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_RESERVE        :=  WSAdvValue( oResponse,"_ID_RESERVE","string",NIL,"Property cID_RESERVE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFSTSTCPRD

WSSTRUCT WSSTOCK_ARRAYOFSTSTCPRD
	WSDATA   oWSSTSTCPRD               AS WSSTOCK_STSTCPRD OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSTOCK_ARRAYOFSTSTCPRD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSTOCK_ARRAYOFSTSTCPRD
	::oWSSTSTCPRD          := {} // Array Of  WSSTOCK_STSTCPRD():New()
Return

WSMETHOD CLONE WSCLIENT WSSTOCK_ARRAYOFSTSTCPRD
	Local oClone := WSSTOCK_ARRAYOFSTSTCPRD():NEW()
	oClone:oWSSTSTCPRD := NIL
	If ::oWSSTSTCPRD <> NIL 
		oClone:oWSSTSTCPRD := {}
		aEval( ::oWSSTSTCPRD , { |x| aadd( oClone:oWSSTSTCPRD , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSTOCK_ARRAYOFSTSTCPRD
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STSTCPRD","STSTCPRD",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTSTCPRD , WSSTOCK_STSTCPRD():New() )
			::oWSSTSTCPRD[len(::oWSSTSTCPRD)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STSTCPRD

WSSTRUCT WSSTOCK_STSTCPRD
	WSDATA   cBRANCH_ADRESS            AS string
	WSDATA   cBRANCH_NAME              AS string
	WSDATA   cID_BRANCH                AS string
	WSDATA   cLOCAL                    AS string
	WSDATA   cLOCAL_NAME               AS string
	WSDATA   nQUANT_STOCK              AS integer
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSTOCK_STSTCPRD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSTOCK_STSTCPRD
Return

WSMETHOD CLONE WSCLIENT WSSTOCK_STSTCPRD
	Local oClone := WSSTOCK_STSTCPRD():NEW()
	oClone:cBRANCH_ADRESS       := ::cBRANCH_ADRESS
	oClone:cBRANCH_NAME         := ::cBRANCH_NAME
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cLOCAL               := ::cLOCAL
	oClone:cLOCAL_NAME          := ::cLOCAL_NAME
	oClone:nQUANT_STOCK         := ::nQUANT_STOCK
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSTOCK_STSTCPRD
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cBRANCH_ADRESS     :=  WSAdvValue( oResponse,"_BRANCH_ADRESS","string",NIL,"Property cBRANCH_ADRESS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cBRANCH_NAME       :=  WSAdvValue( oResponse,"_BRANCH_NAME","string",NIL,"Property cBRANCH_NAME as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_BRANCH         :=  WSAdvValue( oResponse,"_ID_BRANCH","string",NIL,"Property cID_BRANCH as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cLOCAL             :=  WSAdvValue( oResponse,"_LOCAL","string",NIL,"Property cLOCAL as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cLOCAL_NAME        :=  WSAdvValue( oResponse,"_LOCAL_NAME","string",NIL,"Property cLOCAL_NAME as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nQUANT_STOCK       :=  WSAdvValue( oResponse,"_QUANT_STOCK","integer",NIL,"Property nQUANT_STOCK as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return