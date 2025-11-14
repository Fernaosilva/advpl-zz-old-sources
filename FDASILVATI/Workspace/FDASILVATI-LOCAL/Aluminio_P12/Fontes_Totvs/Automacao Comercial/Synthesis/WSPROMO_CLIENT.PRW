#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.114:8101/ws/WSPROMO.apw?WSDL
Generado en        05/12/14 10:04:46
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _VRYXJQS ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSPROMO
------------------------------------------------------------------------------- */

WSCLIENT WSWSPROMO

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD NEWPROMO

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSPROMO                  AS WSPROMO_STPROMO
	WSDATA   oWSNEWPROMORESULT         AS WSPROMO_STRPROMO

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTPROMO                AS WSPROMO_STPROMO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSPROMO
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSPROMO
	::oWSPROMO           := WSPROMO_STPROMO():New()
	::oWSNEWPROMORESULT  := WSPROMO_STRPROMO():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTPROMO         := ::oWSPROMO
Return

WSMETHOD RESET WSCLIENT WSWSPROMO
	::oWSPROMO           := NIL 
	::oWSNEWPROMORESULT  := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTPROMO         := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSPROMO
Local oClone := WSWSPROMO():New()
	oClone:_URL          := ::_URL 
	oClone:oWSPROMO      :=  IIF(::oWSPROMO = NIL , NIL ,::oWSPROMO:Clone() )
	oClone:oWSNEWPROMORESULT :=  IIF(::oWSNEWPROMORESULT = NIL , NIL ,::oWSNEWPROMORESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTPROMO    := oClone:oWSPROMO
Return oClone

// WSDL Method NEWPROMO of Service WSWSPROMO

WSMETHOD NEWPROMO WSSEND oWSPROMO WSRECEIVE oWSNEWPROMORESULT WSCLIENT WSWSPROMO
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<NEWPROMO xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("PROMO", ::oWSPROMO, oWSPROMO , "STPROMO", .T. , .F., 0 , NIL, .F.) 
cSoap += "</NEWPROMO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/NEWPROMO",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSPROMO.apw")

::Init()
::oWSNEWPROMORESULT:SoapRecv( WSAdvValue( oXmlRet,"_NEWPROMORESPONSE:_NEWPROMORESULT","STRPROMO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STPROMO

WSSTRUCT WSPROMO_STPROMO
	WSDATA   cDESC_PROMO               AS string
	WSDATA   dDT_FINAL                 AS date OPTIONAL
	WSDATA   dDT_INITIAL               AS date OPTIONAL
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_PROMO                 AS string
	WSDATA   cRETAIL_STORE             AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSPROMO_STPROMO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSPROMO_STPROMO
Return

WSMETHOD CLONE WSCLIENT WSPROMO_STPROMO
	Local oClone := WSPROMO_STPROMO():NEW()
	oClone:cDESC_PROMO          := ::cDESC_PROMO
	oClone:dDT_FINAL            := ::dDT_FINAL
	oClone:dDT_INITIAL          := ::dDT_INITIAL
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_PROMO            := ::cID_PROMO
	oClone:cRETAIL_STORE        := ::cRETAIL_STORE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSPROMO_STPROMO
	Local cSoap := ""
	cSoap += WSSoapValue("DESC_PROMO", ::cDESC_PROMO, ::cDESC_PROMO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_FINAL", ::dDT_FINAL, ::dDT_FINAL , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_INITIAL", ::dDT_INITIAL, ::dDT_INITIAL , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_PROMO", ::cID_PROMO, ::cID_PROMO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RETAIL_STORE", ::cRETAIL_STORE, ::cRETAIL_STORE , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure STRPROMO

WSSTRUCT WSPROMO_STRPROMO
	WSDATA   nID_OPERATION             AS float
	WSDATA   cID_PROMO                 AS string
	WSDATA   cMESSAGE                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSPROMO_STRPROMO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSPROMO_STRPROMO
Return

WSMETHOD CLONE WSCLIENT WSPROMO_STRPROMO
	Local oClone := WSPROMO_STRPROMO():NEW()
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cID_PROMO            := ::cID_PROMO
	oClone:cMESSAGE             := ::cMESSAGE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSPROMO_STRPROMO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","float",NIL,"Property nID_OPERATION as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cID_PROMO          :=  WSAdvValue( oResponse,"_ID_PROMO","string",NIL,"Property cID_PROMO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return