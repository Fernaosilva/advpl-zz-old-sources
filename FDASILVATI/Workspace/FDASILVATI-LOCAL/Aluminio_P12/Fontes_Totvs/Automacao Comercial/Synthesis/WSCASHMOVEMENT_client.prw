#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.114:8101/ws/WSCASHMOVEMENT.apw?WSDL
Generado en        05/12/14 10:05:55
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _WYBZGSG ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSCASHMOVEMENT
------------------------------------------------------------------------------- */

WSCLIENT WSWSCASHMOVEMENT

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CLOSECASH
	WSMETHOD OPENCASH

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSCLOSECASH              AS WSCASHMOVEMENT_STCLCASH
	WSDATA   oWSCLOSECASHRESULT        AS WSCASHMOVEMENT_SETRETMV
	WSDATA   oWSOPENCASH               AS WSCASHMOVEMENT_STOPCASH
	WSDATA   oWSOPENCASHRESULT         AS WSCASHMOVEMENT_SETRETMV

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTCLCASH               AS WSCASHMOVEMENT_STCLCASH
	WSDATA   oWSSTOPCASH               AS WSCASHMOVEMENT_STOPCASH

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSCASHMOVEMENT
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSCASHMOVEMENT
	::oWSCLOSECASH       := WSCASHMOVEMENT_STCLCASH():New()
	::oWSCLOSECASHRESULT := WSCASHMOVEMENT_SETRETMV():New()
	::oWSOPENCASH        := WSCASHMOVEMENT_STOPCASH():New()
	::oWSOPENCASHRESULT  := WSCASHMOVEMENT_SETRETMV():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTCLCASH        := ::oWSCLOSECASH
	::oWSSTOPCASH        := ::oWSOPENCASH
Return

WSMETHOD RESET WSCLIENT WSWSCASHMOVEMENT
	::oWSCLOSECASH       := NIL 
	::oWSCLOSECASHRESULT := NIL 
	::oWSOPENCASH        := NIL 
	::oWSOPENCASHRESULT  := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTCLCASH        := NIL
	::oWSSTOPCASH        := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSCASHMOVEMENT
Local oClone := WSWSCASHMOVEMENT():New()
	oClone:_URL          := ::_URL 
	oClone:oWSCLOSECASH  :=  IIF(::oWSCLOSECASH = NIL , NIL ,::oWSCLOSECASH:Clone() )
	oClone:oWSCLOSECASHRESULT :=  IIF(::oWSCLOSECASHRESULT = NIL , NIL ,::oWSCLOSECASHRESULT:Clone() )
	oClone:oWSOPENCASH   :=  IIF(::oWSOPENCASH = NIL , NIL ,::oWSOPENCASH:Clone() )
	oClone:oWSOPENCASHRESULT :=  IIF(::oWSOPENCASHRESULT = NIL , NIL ,::oWSOPENCASHRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTCLCASH   := oClone:oWSCLOSECASH
	oClone:oWSSTOPCASH   := oClone:oWSOPENCASH
Return oClone

// WSDL Method CLOSECASH of Service WSWSCASHMOVEMENT

WSMETHOD CLOSECASH WSSEND oWSCLOSECASH WSRECEIVE oWSCLOSECASHRESULT WSCLIENT WSWSCASHMOVEMENT
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CLOSECASH xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("CLOSECASH", ::oWSCLOSECASH, oWSCLOSECASH , "STCLCASH", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CLOSECASH>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/CLOSECASH",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSCASHMOVEMENT.apw")

::Init()
::oWSCLOSECASHRESULT:SoapRecv( WSAdvValue( oXmlRet,"_CLOSECASHRESPONSE:_CLOSECASHRESULT","SETRETMV",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method OPENCASH of Service WSWSCASHMOVEMENT

WSMETHOD OPENCASH WSSEND oWSOPENCASH WSRECEIVE oWSOPENCASHRESULT WSCLIENT WSWSCASHMOVEMENT
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<OPENCASH xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("OPENCASH", ::oWSOPENCASH, oWSOPENCASH , "STOPCASH", .T. , .F., 0 , NIL, .F.) 
cSoap += "</OPENCASH>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/OPENCASH",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSCASHMOVEMENT.apw")

::Init()
::oWSOPENCASHRESULT:SoapRecv( WSAdvValue( oXmlRet,"_OPENCASHRESPONSE:_OPENCASHRESULT","SETRETMV",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STCLCASH

WSSTRUCT WSCASHMOVEMENT_STCLCASH
	WSDATA   dDT_CLOSE                 AS date
	WSDATA   dDT_OPEN                  AS date
	WSDATA   cFINAL_NUMBER             AS string
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_OPERATOR              AS string
	WSDATA   cID_STATION               AS string
	WSDATA   cPDV_NUMBER               AS string
	WSDATA   cTIME_CLOSE               AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCASHMOVEMENT_STCLCASH
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCASHMOVEMENT_STCLCASH
Return

WSMETHOD CLONE WSCLIENT WSCASHMOVEMENT_STCLCASH
	Local oClone := WSCASHMOVEMENT_STCLCASH():NEW()
	oClone:dDT_CLOSE            := ::dDT_CLOSE
	oClone:dDT_OPEN             := ::dDT_OPEN
	oClone:cFINAL_NUMBER        := ::cFINAL_NUMBER
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_OPERATOR         := ::cID_OPERATOR
	oClone:cID_STATION          := ::cID_STATION
	oClone:cPDV_NUMBER          := ::cPDV_NUMBER
	oClone:cTIME_CLOSE          := ::cTIME_CLOSE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCASHMOVEMENT_STCLCASH
	Local cSoap := ""
	cSoap += WSSoapValue("DT_CLOSE", ::dDT_CLOSE, ::dDT_CLOSE , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_OPEN", ::dDT_OPEN, ::dDT_OPEN , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FINAL_NUMBER", ::cFINAL_NUMBER, ::cFINAL_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_OPERATOR", ::cID_OPERATOR, ::cID_OPERATOR , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_STATION", ::cID_STATION, ::cID_STATION , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PDV_NUMBER", ::cPDV_NUMBER, ::cPDV_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TIME_CLOSE", ::cTIME_CLOSE, ::cTIME_CLOSE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure SETRETMV

WSSTRUCT WSCASHMOVEMENT_SETRETMV
	WSDATA   dDT_MOVIMENT              AS date
	WSDATA   nID_OPERATION             AS float
	WSDATA   cID_OPERATOR              AS string
	WSDATA   cMESSAGE                  AS string
	WSDATA   cPDV_NUMBER               AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCASHMOVEMENT_SETRETMV
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCASHMOVEMENT_SETRETMV
Return

WSMETHOD CLONE WSCLIENT WSCASHMOVEMENT_SETRETMV
	Local oClone := WSCASHMOVEMENT_SETRETMV():NEW()
	oClone:dDT_MOVIMENT         := ::dDT_MOVIMENT
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cID_OPERATOR         := ::cID_OPERATOR
	oClone:cMESSAGE             := ::cMESSAGE
	oClone:cPDV_NUMBER          := ::cPDV_NUMBER
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCASHMOVEMENT_SETRETMV
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDT_MOVIMENT       :=  WSAdvValue( oResponse,"_DT_MOVIMENT","date",NIL,"Property dDT_MOVIMENT as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","float",NIL,"Property nID_OPERATION as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cID_OPERATOR       :=  WSAdvValue( oResponse,"_ID_OPERATOR","string",NIL,"Property cID_OPERATOR as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPDV_NUMBER        :=  WSAdvValue( oResponse,"_PDV_NUMBER","string",NIL,"Property cPDV_NUMBER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure STOPCASH

WSSTRUCT WSCASHMOVEMENT_STOPCASH
	WSDATA   dDT_OPEN                  AS date
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_OPERATOR              AS string
	WSDATA   cID_STATION               AS string
	WSDATA   cINITIAL_NUMBER           AS string
	WSDATA   cPDV_NUMBER               AS string
	WSDATA   cSERIES                   AS string
	WSDATA   cTIME_OPEN                AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCASHMOVEMENT_STOPCASH
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCASHMOVEMENT_STOPCASH
Return

WSMETHOD CLONE WSCLIENT WSCASHMOVEMENT_STOPCASH
	Local oClone := WSCASHMOVEMENT_STOPCASH():NEW()
	oClone:dDT_OPEN             := ::dDT_OPEN
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_OPERATOR         := ::cID_OPERATOR
	oClone:cID_STATION          := ::cID_STATION
	oClone:cINITIAL_NUMBER      := ::cINITIAL_NUMBER
	oClone:cPDV_NUMBER          := ::cPDV_NUMBER
	oClone:cSERIES              := ::cSERIES
	oClone:cTIME_OPEN           := ::cTIME_OPEN
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCASHMOVEMENT_STOPCASH
	Local cSoap := ""
	cSoap += WSSoapValue("DT_OPEN", ::dDT_OPEN, ::dDT_OPEN , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_OPERATOR", ::cID_OPERATOR, ::cID_OPERATOR , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_STATION", ::cID_STATION, ::cID_STATION , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("INITIAL_NUMBER", ::cINITIAL_NUMBER, ::cINITIAL_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PDV_NUMBER", ::cPDV_NUMBER, ::cPDV_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SERIES", ::cSERIES, ::cSERIES , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TIME_OPEN", ::cTIME_OPEN, ::cTIME_OPEN , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap