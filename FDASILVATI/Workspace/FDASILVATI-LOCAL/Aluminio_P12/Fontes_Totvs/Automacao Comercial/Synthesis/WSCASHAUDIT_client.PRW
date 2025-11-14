#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.114:8101/ws/WSCASHAUDIT.apw?WSDL
Generado en        05/12/14 10:06:08
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _YQORSAT ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSCASHAUDIT
------------------------------------------------------------------------------- */

WSCLIENT WSWSCASHAUDIT

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD NEWAUDIT

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSAUDIT                  AS WSCASHAUDIT_STAUDIT
	WSDATA   oWSNEWAUDITRESULT         AS WSCASHAUDIT_STRETAUD

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTAUDIT                AS WSCASHAUDIT_STAUDIT

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSCASHAUDIT
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSCASHAUDIT
	::oWSAUDIT           := WSCASHAUDIT_STAUDIT():New()
	::oWSNEWAUDITRESULT  := WSCASHAUDIT_STRETAUD():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTAUDIT         := ::oWSAUDIT
Return

WSMETHOD RESET WSCLIENT WSWSCASHAUDIT
	::oWSAUDIT           := NIL 
	::oWSNEWAUDITRESULT  := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTAUDIT         := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSCASHAUDIT
Local oClone := WSWSCASHAUDIT():New()
	oClone:_URL          := ::_URL 
	oClone:oWSAUDIT      :=  IIF(::oWSAUDIT = NIL , NIL ,::oWSAUDIT:Clone() )
	oClone:oWSNEWAUDITRESULT :=  IIF(::oWSNEWAUDITRESULT = NIL , NIL ,::oWSNEWAUDITRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTAUDIT    := oClone:oWSAUDIT
Return oClone

// WSDL Method NEWAUDIT of Service WSWSCASHAUDIT

WSMETHOD NEWAUDIT WSSEND oWSAUDIT WSRECEIVE oWSNEWAUDITRESULT WSCLIENT WSWSCASHAUDIT
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<NEWAUDIT xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("AUDIT", ::oWSAUDIT, oWSAUDIT , "STAUDIT", .T. , .F., 0 , NIL, .F.) 
cSoap += "</NEWAUDIT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/NEWAUDIT",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSCASHAUDIT.apw")

::Init()
::oWSNEWAUDITRESULT:SoapRecv( WSAdvValue( oXmlRet,"_NEWAUDITRESPONSE:_NEWAUDITRESULT","STRETAUD",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STAUDIT

WSSTRUCT WSCASHAUDIT_STAUDIT
	WSDATA   cADMIN_FINAN              AS string OPTIONAL
	WSDATA   cBANK_BRANCH              AS string
	WSDATA   nCURRENCY                 AS float
	WSDATA   dDT_CLOSE                 AS date
	WSDATA   dDT_MOVEMENT              AS date
	WSDATA   cECF_CODE                 AS string OPTIONAL
	WSDATA   cENTRY_TYPE               AS string
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CASHIER               AS string
	WSDATA   cID_STATION               AS string
	WSDATA   cMETHOD_PAYMENT           AS string
	WSDATA   nSALES_AMOUNT             AS float
	WSDATA   nVALUE                    AS float
	WSDATA   nVALUE_CALC               AS float
	WSDATA   nVALUE_EXHAUST            AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCASHAUDIT_STAUDIT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCASHAUDIT_STAUDIT
Return

WSMETHOD CLONE WSCLIENT WSCASHAUDIT_STAUDIT
	Local oClone := WSCASHAUDIT_STAUDIT():NEW()
	oClone:cADMIN_FINAN         := ::cADMIN_FINAN
	oClone:cBANK_BRANCH         := ::cBANK_BRANCH
	oClone:nCURRENCY            := ::nCURRENCY
	oClone:dDT_CLOSE            := ::dDT_CLOSE
	oClone:dDT_MOVEMENT         := ::dDT_MOVEMENT
	oClone:cECF_CODE            := ::cECF_CODE
	oClone:cENTRY_TYPE          := ::cENTRY_TYPE
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CASHIER          := ::cID_CASHIER
	oClone:cID_STATION          := ::cID_STATION
	oClone:cMETHOD_PAYMENT      := ::cMETHOD_PAYMENT
	oClone:nSALES_AMOUNT        := ::nSALES_AMOUNT
	oClone:nVALUE               := ::nVALUE
	oClone:nVALUE_CALC          := ::nVALUE_CALC
	oClone:nVALUE_EXHAUST       := ::nVALUE_EXHAUST
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCASHAUDIT_STAUDIT
	Local cSoap := ""
	cSoap += WSSoapValue("ADMIN_FINAN", ::cADMIN_FINAN, ::cADMIN_FINAN , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BANK_BRANCH", ::cBANK_BRANCH, ::cBANK_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CURRENCY", ::nCURRENCY, ::nCURRENCY , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_CLOSE", ::dDT_CLOSE, ::dDT_CLOSE , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_MOVEMENT", ::dDT_MOVEMENT, ::dDT_MOVEMENT , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ECF_CODE", ::cECF_CODE, ::cECF_CODE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ENTRY_TYPE", ::cENTRY_TYPE, ::cENTRY_TYPE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CASHIER", ::cID_CASHIER, ::cID_CASHIER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_STATION", ::cID_STATION, ::cID_STATION , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("METHOD_PAYMENT", ::cMETHOD_PAYMENT, ::cMETHOD_PAYMENT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SALES_AMOUNT", ::nSALES_AMOUNT, ::nSALES_AMOUNT , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE", ::nVALUE, ::nVALUE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_CALC", ::nVALUE_CALC, ::nVALUE_CALC , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_EXHAUST", ::nVALUE_EXHAUST, ::nVALUE_EXHAUST , "float", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure STRETAUD

WSSTRUCT WSCASHAUDIT_STRETAUD
	WSDATA   dDT_CLOSE                 AS date
	WSDATA   nID_OPERATION             AS float
	WSDATA   cMESSAGE                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCASHAUDIT_STRETAUD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCASHAUDIT_STRETAUD
Return

WSMETHOD CLONE WSCLIENT WSCASHAUDIT_STRETAUD
	Local oClone := WSCASHAUDIT_STRETAUD():NEW()
	oClone:dDT_CLOSE            := ::dDT_CLOSE
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cMESSAGE             := ::cMESSAGE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCASHAUDIT_STRETAUD
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDT_CLOSE          :=  WSAdvValue( oResponse,"_DT_CLOSE","date",NIL,"Property dDT_CLOSE as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","float",NIL,"Property nID_OPERATION as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return