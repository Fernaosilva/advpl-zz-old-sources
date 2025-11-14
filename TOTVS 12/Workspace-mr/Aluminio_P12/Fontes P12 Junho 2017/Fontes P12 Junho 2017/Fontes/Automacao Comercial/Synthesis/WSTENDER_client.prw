#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.114:8101/ws/WSTENDER.apw?WSDL
Generado en        05/12/14 10:03:14
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _PLKSVTS ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSTENDER
------------------------------------------------------------------------------- */

WSCLIENT WSWSTENDER

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD TENDERLOAN
	WSMETHOD TENDERPICKUP

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSLOAN                   AS WSTENDER_STTENDER
	WSDATA   oWSTENDERLOANRESULT       AS WSTENDER_SETRETTD
	WSDATA   oWSPICKUP                 AS WSTENDER_STTENDER
	WSDATA   oWSTENDERPICKUPRESULT     AS WSTENDER_SETRETTD

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTTENDER               AS WSTENDER_STTENDER

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSTENDER
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSTENDER
	::oWSLOAN            := WSTENDER_STTENDER():New()
	::oWSTENDERLOANRESULT := WSTENDER_SETRETTD():New()
	::oWSPICKUP          := WSTENDER_STTENDER():New()
	::oWSTENDERPICKUPRESULT := WSTENDER_SETRETTD():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTTENDER        := ::oWSLOAN
Return

WSMETHOD RESET WSCLIENT WSWSTENDER
	::oWSLOAN            := NIL 
	::oWSTENDERLOANRESULT := NIL 
	::oWSPICKUP          := NIL 
	::oWSTENDERPICKUPRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTTENDER        := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSTENDER
Local oClone := WSWSTENDER():New()
	oClone:_URL          := ::_URL 
	oClone:oWSLOAN       :=  IIF(::oWSLOAN = NIL , NIL ,::oWSLOAN:Clone() )
	oClone:oWSTENDERLOANRESULT :=  IIF(::oWSTENDERLOANRESULT = NIL , NIL ,::oWSTENDERLOANRESULT:Clone() )
	oClone:oWSPICKUP     :=  IIF(::oWSPICKUP = NIL , NIL ,::oWSPICKUP:Clone() )
	oClone:oWSTENDERPICKUPRESULT :=  IIF(::oWSTENDERPICKUPRESULT = NIL , NIL ,::oWSTENDERPICKUPRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTTENDER   := oClone:oWSLOAN
Return oClone

// WSDL Method TENDERLOAN of Service WSWSTENDER

WSMETHOD TENDERLOAN WSSEND oWSLOAN WSRECEIVE oWSTENDERLOANRESULT WSCLIENT WSWSTENDER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<TENDERLOAN xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("LOAN", ::oWSLOAN, oWSLOAN , "STTENDER", .T. , .F., 0 , NIL, .F.) 
cSoap += "</TENDERLOAN>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/TENDERLOAN",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSTENDER.apw")

::Init()
::oWSTENDERLOANRESULT:SoapRecv( WSAdvValue( oXmlRet,"_TENDERLOANRESPONSE:_TENDERLOANRESULT","SETRETTD",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method TENDERPICKUP of Service WSWSTENDER

WSMETHOD TENDERPICKUP WSSEND oWSPICKUP WSRECEIVE oWSTENDERPICKUPRESULT WSCLIENT WSWSTENDER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<TENDERPICKUP xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("PICKUP", ::oWSPICKUP, oWSPICKUP , "STTENDER", .T. , .F., 0 , NIL, .F.) 
cSoap += "</TENDERPICKUP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/TENDERPICKUP",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSTENDER.apw")

::Init()
::oWSTENDERPICKUPRESULT:SoapRecv( WSAdvValue( oXmlRet,"_TENDERPICKUPRESPONSE:_TENDERPICKUPRESULT","SETRETTD",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STTENDER

WSSTRUCT WSTENDER_STTENDER
	WSDATA   cCASH_ORIGIN              AS string
	WSDATA   cCASH_WHITHER             AS string
	WSDATA   dDT_MOVIMENT              AS date
	WSDATA   cID_BRANCH                AS string
	WSDATA   cOPERATOR                 AS string OPTIONAL
	WSDATA   cPREFIX                   AS string OPTIONAL
	WSDATA   nVL_CARD                  AS float OPTIONAL
	WSDATA   nVL_CASH                  AS float OPTIONAL
	WSDATA   nVL_CHECKS                AS float OPTIONAL
	WSDATA   nVL_CONVENTIO             AS float OPTIONAL
	WSDATA   nVL_DEBIT                 AS float OPTIONAL
	WSDATA   nVL_FINANCED              AS float OPTIONAL
	WSDATA   nVL_MOVIMENT              AS float
	WSDATA   nVL_OTHER                 AS float OPTIONAL
	WSDATA   nVL_VOUCHERS              AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSTENDER_STTENDER
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSTENDER_STTENDER
Return

WSMETHOD CLONE WSCLIENT WSTENDER_STTENDER
	Local oClone := WSTENDER_STTENDER():NEW()
	oClone:cCASH_ORIGIN         := ::cCASH_ORIGIN
	oClone:cCASH_WHITHER        := ::cCASH_WHITHER
	oClone:dDT_MOVIMENT         := ::dDT_MOVIMENT
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cOPERATOR            := ::cOPERATOR
	oClone:cPREFIX              := ::cPREFIX
	oClone:nVL_CARD             := ::nVL_CARD
	oClone:nVL_CASH             := ::nVL_CASH
	oClone:nVL_CHECKS           := ::nVL_CHECKS
	oClone:nVL_CONVENTIO        := ::nVL_CONVENTIO
	oClone:nVL_DEBIT            := ::nVL_DEBIT
	oClone:nVL_FINANCED         := ::nVL_FINANCED
	oClone:nVL_MOVIMENT         := ::nVL_MOVIMENT
	oClone:nVL_OTHER            := ::nVL_OTHER
	oClone:nVL_VOUCHERS         := ::nVL_VOUCHERS
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSTENDER_STTENDER
	Local cSoap := ""
	cSoap += WSSoapValue("CASH_ORIGIN", ::cCASH_ORIGIN, ::cCASH_ORIGIN , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CASH_WHITHER", ::cCASH_WHITHER, ::cCASH_WHITHER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_MOVIMENT", ::dDT_MOVIMENT, ::dDT_MOVIMENT , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("OPERATOR", ::cOPERATOR, ::cOPERATOR , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PREFIX", ::cPREFIX, ::cPREFIX , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_CARD", ::nVL_CARD, ::nVL_CARD , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_CASH", ::nVL_CASH, ::nVL_CASH , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_CHECKS", ::nVL_CHECKS, ::nVL_CHECKS , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_CONVENTIO", ::nVL_CONVENTIO, ::nVL_CONVENTIO , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_DEBIT", ::nVL_DEBIT, ::nVL_DEBIT , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_FINANCED", ::nVL_FINANCED, ::nVL_FINANCED , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_MOVIMENT", ::nVL_MOVIMENT, ::nVL_MOVIMENT , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_OTHER", ::nVL_OTHER, ::nVL_OTHER , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VL_VOUCHERS", ::nVL_VOUCHERS, ::nVL_VOUCHERS , "float", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure SETRETTD

WSSTRUCT WSTENDER_SETRETTD
	WSDATA   dDT_MOVIMENT              AS date
	WSDATA   nID_OPERATION             AS float
	WSDATA   cMESSAGE                  AS string
	WSDATA   nVL_MOVIMENT              AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSTENDER_SETRETTD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSTENDER_SETRETTD
Return

WSMETHOD CLONE WSCLIENT WSTENDER_SETRETTD
	Local oClone := WSTENDER_SETRETTD():NEW()
	oClone:dDT_MOVIMENT         := ::dDT_MOVIMENT
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cMESSAGE             := ::cMESSAGE
	oClone:nVL_MOVIMENT         := ::nVL_MOVIMENT
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSTENDER_SETRETTD
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDT_MOVIMENT       :=  WSAdvValue( oResponse,"_DT_MOVIMENT","date",NIL,"Property dDT_MOVIMENT as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","float",NIL,"Property nID_OPERATION as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nVL_MOVIMENT       :=  WSAdvValue( oResponse,"_VL_MOVIMENT","float",NIL,"Property nVL_MOVIMENT as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return