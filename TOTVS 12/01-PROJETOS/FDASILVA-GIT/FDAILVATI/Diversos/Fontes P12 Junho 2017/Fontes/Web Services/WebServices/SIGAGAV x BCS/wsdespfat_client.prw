#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSDESPFAT.apw?WSDL
Gerado em        01/07/09 17:34:05
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.080707
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _VSZKOEF ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSDESPFAT
------------------------------------------------------------------------------- */

WSCLIENT WSWSDESPFAT

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DESPFATBCS

	WSDATA   _URL                      AS String
	WSDATA   oWSSTRUCTDESPFAT          AS WSDESPFAT_DESPFATSTRUCT
	WSDATA   oWSDESPFATBCSRESULT       AS WSDESPFAT_STRUCTSUCESSVIEW

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSDESPFATSTRUCT          AS WSDESPFAT_DESPFATSTRUCT

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSDESPFAT
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080307A-20080627] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSDESPFAT
	::oWSSTRUCTDESPFAT   := WSDESPFAT_DESPFATSTRUCT():New()
	::oWSDESPFATBCSRESULT := WSDESPFAT_STRUCTSUCESSVIEW():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSDESPFATSTRUCT   := ::oWSSTRUCTDESPFAT
Return

WSMETHOD RESET WSCLIENT WSWSDESPFAT
	::oWSSTRUCTDESPFAT   := NIL 
	::oWSDESPFATBCSRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSDESPFATSTRUCT   := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSDESPFAT
Local oClone := WSWSDESPFAT():New()
	oClone:_URL          := ::_URL 
	oClone:oWSSTRUCTDESPFAT :=  IIF(::oWSSTRUCTDESPFAT = NIL , NIL ,::oWSSTRUCTDESPFAT:Clone() )
	oClone:oWSDESPFATBCSRESULT :=  IIF(::oWSDESPFATBCSRESULT = NIL , NIL ,::oWSDESPFATBCSRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSDESPFATSTRUCT := oClone:oWSSTRUCTDESPFAT
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method DESPFATBCS of Service WSWSDESPFAT
------------------------------------------------------------------------------- */

WSMETHOD DESPFATBCS WSSEND oWSSTRUCTDESPFAT WSRECEIVE oWSDESPFATBCSRESULT WSCLIENT WSWSDESPFAT
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DESPFATBCS xmlns="http://localhost/">'
cSoap += WSSoapValue("STRUCTDESPFAT", ::oWSSTRUCTDESPFAT, oWSSTRUCTDESPFAT , "DESPFATSTRUCT", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DESPFATBCS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/DESPFATBCS",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSDESPFAT.apw")

::Init()
::oWSDESPFATBCSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DESPFATBCSRESPONSE:_DESPFATBCSRESULT","STRUCTSUCESSVIEW",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure DESPFATSTRUCT
------------------------------------------------------------------------------- */

WSSTRUCT WSDESPFAT_DESPFATSTRUCT
	WSDATA   cAUSERCODE                AS string
	WSDATA   cBDATAFATURA              AS string
	WSDATA   cBIDENTDESP               AS string
	WSDATA   cBPREFATURA               AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSDESPFAT_DESPFATSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSDESPFAT_DESPFATSTRUCT
Return

WSMETHOD CLONE WSCLIENT WSDESPFAT_DESPFATSTRUCT
	Local oClone := WSDESPFAT_DESPFATSTRUCT():NEW()
	oClone:cAUSERCODE           := ::cAUSERCODE
	oClone:cBDATAFATURA         := ::cBDATAFATURA
	oClone:cBIDENTDESP          := ::cBIDENTDESP
	oClone:cBPREFATURA          := ::cBPREFATURA
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSDESPFAT_DESPFATSTRUCT
	Local cSoap := ""
	cSoap += WSSoapValue("AUSERCODE", ::cAUSERCODE, ::cAUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BDATAFATURA", ::cBDATAFATURA, ::cBDATAFATURA , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BIDENTDESP", ::cBIDENTDESP, ::cBIDENTDESP , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BPREFATURA", ::cBPREFATURA, ::cBPREFATURA , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure STRUCTSUCESSVIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSDESPFAT_STRUCTSUCESSVIEW
	WSDATA   cMESSAGETEXT              AS string OPTIONAL
	WSDATA   lOK                       AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSDESPFAT_STRUCTSUCESSVIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSDESPFAT_STRUCTSUCESSVIEW
Return

WSMETHOD CLONE WSCLIENT WSDESPFAT_STRUCTSUCESSVIEW
	Local oClone := WSDESPFAT_STRUCTSUCESSVIEW():NEW()
	oClone:cMESSAGETEXT         := ::cMESSAGETEXT
	oClone:lOK                  := ::lOK
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSDESPFAT_STRUCTSUCESSVIEW
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cMESSAGETEXT       :=  WSAdvValue( oResponse,"_MESSAGETEXT","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::lOK                :=  WSAdvValue( oResponse,"_OK","boolean",NIL,"Property lOK as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return