#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://GetNewPar("MV_WSGFE","")/GetNewPar("MV_WSINST","")/WSGFE.apw?WSDL
Gerado em        02/19/13 10:48:13
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _KOSZLSE ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSGFE
------------------------------------------------------------------------------- */

WSCLIENT WSWSGFE

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CONTTAB
	WSMETHOD DELDATA
	WSMETHOD GETDATA
	WSMETHOD PUTDATA
	WSMETHOD SETDATA
	WSMETHOD UNDOINT

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cCTABELA                  AS string
	WSDATA   cCDADOS                   AS string
	WSDATA   nCONTTABRESULT            AS integer
	WSDATA   cDELDATARESULT            AS string
	WSDATA   cCCODINT                  AS string
	WSDATA   cCFIL                     AS string
	WSDATA   cGETDATARESULT            AS string
	WSDATA   cPUTDATARESULT            AS string
	WSDATA   cSETDATARESULT            AS string
	WSDATA   cUNDOINTRESULT            AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSGFE
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSGFE
Return

WSMETHOD RESET WSCLIENT WSWSGFE
	::cCTABELA           := NIL 
	::cCDADOS            := NIL 
	::nCONTTABRESULT     := NIL 
	::cDELDATARESULT     := NIL 
	::cCCODINT           := NIL 
	::cCFIL              := NIL 
	::cGETDATARESULT     := NIL 
	::cPUTDATARESULT     := NIL 
	::cSETDATARESULT     := NIL 
	::cUNDOINTRESULT     := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSGFE
Local oClone := WSWSGFE():New()
	oClone:_URL          := ::_URL 
	oClone:cCTABELA      := ::cCTABELA
	oClone:cCDADOS       := ::cCDADOS
	oClone:nCONTTABRESULT := ::nCONTTABRESULT
	oClone:cDELDATARESULT := ::cDELDATARESULT
	oClone:cCCODINT      := ::cCCODINT
	oClone:cCFIL         := ::cCFIL
	oClone:cGETDATARESULT := ::cGETDATARESULT
	oClone:cPUTDATARESULT := ::cPUTDATARESULT
	oClone:cSETDATARESULT := ::cSETDATARESULT
	oClone:cUNDOINTRESULT := ::cUNDOINTRESULT
Return oClone

// WSDL Method CONTTAB of Service WSWSGFE

WSMETHOD CONTTAB WSSEND cCTABELA,cCDADOS WSRECEIVE nCONTTABRESULT WSCLIENT WSWSGFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONTTAB xmlns="http://'+GetNewPar("MV_WSGFE","")+'/">'
cSoap += WSSoapValue("CTABELA", ::cCTABELA, cCTABELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CDADOS", ::cCDADOS, cCDADOS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CONTTAB>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://"+GetNewPar("MV_WSGFE","")+"/CONTTAB",; 
	"DOCUMENT","http://"+GetNewPar("MV_WSGFE","")+"/",,"1.031217",; 
	"http://"+GetNewPar("MV_WSGFE","")+"/"+GetNewPar("MV_WSINST","")+"/WSGFE.apw")

::Init()
::nCONTTABRESULT     :=  WSAdvValue( oXmlRet,"_CONTTABRESPONSE:_CONTTABRESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method DELDATA of Service WSWSGFE

WSMETHOD DELDATA WSSEND cCTABELA,cCDADOS WSRECEIVE cDELDATARESULT WSCLIENT WSWSGFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DELDATA xmlns="http://'+GetNewPar("MV_WSGFE","")+'/">'
cSoap += WSSoapValue("CTABELA", ::cCTABELA, cCTABELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CDADOS", ::cCDADOS, cCDADOS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DELDATA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://"+GetNewPar("MV_WSGFE","")+"/DELDATA",; 
	"DOCUMENT","http://"+GetNewPar("MV_WSGFE","")+"/",,"1.031217",; 
	"http://"+GetNewPar("MV_WSGFE","")+"/"+GetNewPar("MV_WSINST","")+"/WSGFE.apw")

::Init()
::cDELDATARESULT     :=  WSAdvValue( oXmlRet,"_DELDATARESPONSE:_DELDATARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GETDATA of Service WSWSGFE

WSMETHOD GETDATA WSSEND cCTABELA,cCCODINT,cCFIL WSRECEIVE cGETDATARESULT WSCLIENT WSWSGFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETDATA xmlns="http://'+GetNewPar("MV_WSGFE","")+'/">'
cSoap += WSSoapValue("CTABELA", ::cCTABELA, cCTABELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CCODINT", ::cCCODINT, cCCODINT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CFIL", ::cCFIL, cCFIL , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETDATA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://"+GetNewPar("MV_WSGFE","")+"/GETDATA",; 
	"DOCUMENT","http://"+GetNewPar("MV_WSGFE","")+"/",,"1.031217",; 
	"http://"+GetNewPar("MV_WSGFE","")+"/"+GetNewPar("MV_WSINST","")+"/WSGFE.apw")

::Init()
::cGETDATARESULT     :=  WSAdvValue( oXmlRet,"_GETDATARESPONSE:_GETDATARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PUTDATA of Service WSWSGFE

WSMETHOD PUTDATA WSSEND cCTABELA,cCDADOS WSRECEIVE cPUTDATARESULT WSCLIENT WSWSGFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUTDATA xmlns="http://'+GetNewPar("MV_WSGFE","")+'/">'
cSoap += WSSoapValue("CTABELA", ::cCTABELA, cCTABELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CDADOS", ::cCDADOS, cCDADOS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</PUTDATA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://"+GetNewPar("MV_WSGFE","")+"/PUTDATA",; 
	"DOCUMENT","http://"+GetNewPar("MV_WSGFE","")+"/",,"1.031217",; 
	"http://"+GetNewPar("MV_WSGFE","")+"/"+GetNewPar("MV_WSINST","")+"/WSGFE.apw")

::Init()
::cPUTDATARESULT     :=  WSAdvValue( oXmlRet,"_PUTDATARESPONSE:_PUTDATARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SETDATA of Service WSWSGFE

WSMETHOD SETDATA WSSEND cCTABELA,cCCODINT,cCDADOS WSRECEIVE cSETDATARESULT WSCLIENT WSWSGFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SETDATA xmlns="http://'+GetNewPar("MV_WSGFE","")+'/">'
cSoap += WSSoapValue("CTABELA", ::cCTABELA, cCTABELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CCODINT", ::cCCODINT, cCCODINT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CDADOS", ::cCDADOS, cCDADOS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</SETDATA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://"+GetNewPar("MV_WSGFE","")+"/SETDATA",; 
	"DOCUMENT","http://"+GetNewPar("MV_WSGFE","")+"/",,"1.031217",; 
	"http://"+GetNewPar("MV_WSGFE","")+"/"+GetNewPar("MV_WSINST","")+"/WSGFE.apw")

::Init()
::cSETDATARESULT     :=  WSAdvValue( oXmlRet,"_SETDATARESPONSE:_SETDATARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method UNDOINT of Service WSWSGFE

WSMETHOD UNDOINT WSSEND cCTABELA,cCCODINT,cCDADOS WSRECEIVE cUNDOINTRESULT WSCLIENT WSWSGFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<UNDOINT xmlns="http://'+GetNewPar("MV_WSGFE","")+'/">'
cSoap += WSSoapValue("CTABELA", ::cCTABELA, cCTABELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CCODINT", ::cCCODINT, cCCODINT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CDADOS", ::cCDADOS, cCDADOS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</UNDOINT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://"+GetNewPar("MV_WSGFE","")+"/UNDOINT",; 
	"DOCUMENT","http://"+GetNewPar("MV_WSGFE","")+"/",,"1.031217",; 
	"http://"+GetNewPar("MV_WSGFE","")+"/"+GetNewPar("MV_WSINST","")+"/WSGFE.apw")

::Init()
::cUNDOINTRESULT     :=  WSAdvValue( oXmlRet,"_UNDOINTRESPONSE:_UNDOINTRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



