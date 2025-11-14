#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.114:8101/ws/WSINFORMATIONZ.apw?WSDL
Generado en        05/12/14 10:05:10
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _ODNYKVJ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSINFORMATIONZ
------------------------------------------------------------------------------- */

WSCLIENT WSWSINFORMATIONZ

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD NEWINFORMATION

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSINFORMATIONZ           AS WSINFORMATIONZ_STREDZ
	WSDATA   oWSNEWINFORMATIONRESULT   AS WSINFORMATIONZ_STRREDZ

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTREDZ                 AS WSINFORMATIONZ_STREDZ

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSINFORMATIONZ
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSINFORMATIONZ
	::oWSINFORMATIONZ    := WSINFORMATIONZ_STREDZ():New()
	::oWSNEWINFORMATIONRESULT := WSINFORMATIONZ_STRREDZ():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTREDZ          := ::oWSINFORMATIONZ
Return

WSMETHOD RESET WSCLIENT WSWSINFORMATIONZ
	::oWSINFORMATIONZ    := NIL 
	::oWSNEWINFORMATIONRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTREDZ          := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSINFORMATIONZ
Local oClone := WSWSINFORMATIONZ():New()
	oClone:_URL          := ::_URL 
	oClone:oWSINFORMATIONZ :=  IIF(::oWSINFORMATIONZ = NIL , NIL ,::oWSINFORMATIONZ:Clone() )
	oClone:oWSNEWINFORMATIONRESULT :=  IIF(::oWSNEWINFORMATIONRESULT = NIL , NIL ,::oWSNEWINFORMATIONRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTREDZ     := oClone:oWSINFORMATIONZ
Return oClone

// WSDL Method NEWINFORMATION of Service WSWSINFORMATIONZ

WSMETHOD NEWINFORMATION WSSEND oWSINFORMATIONZ WSRECEIVE oWSNEWINFORMATIONRESULT WSCLIENT WSWSINFORMATIONZ
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<NEWINFORMATION xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("INFORMATIONZ", ::oWSINFORMATIONZ, oWSINFORMATIONZ , "STREDZ", .T. , .F., 0 , NIL, .F.) 
cSoap += "</NEWINFORMATION>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/NEWINFORMATION",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSINFORMATIONZ.apw")

::Init()
::oWSNEWINFORMATIONRESULT:SoapRecv( WSAdvValue( oXmlRet,"_NEWINFORMATIONRESPONSE:_NEWINFORMATIONRESULT","STRREDZ",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STREDZ

WSSTRUCT WSINFORMATIONZ_STREDZ
	WSDATA   nACCNT_VL                 AS float OPTIONAL
	WSDATA   nCANC_VL                  AS float OPTIONAL
	WSDATA   nDISCOUNTS                AS float OPTIONAL
	WSDATA   dDT_INFORMATIONZ          AS date
	WSDATA   dDT_MOVEMENT              AS date
	WSDATA   nEXEMPT                   AS float OPTIONAL
	WSDATA   nFINAL_NUM_FISCAL         AS float OPTIONAL
	WSDATA   nFINAL_TOT                AS float OPTIONAL
	WSDATA   cHR_INFORMATIONZ          AS string
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_WORKSTATION           AS string
	WSDATA   nIINT_NCC                 AS float OPTIONAL
	WSDATA   nINIT_NUM_FISCAL          AS float OPTIONAL
	WSDATA   nINITIAL_TOT              AS float OPTIONAL
	WSDATA   nISS_BASE                 AS float OPTIONAL
	WSDATA   nIVA_NCC                  AS float OPTIONAL
	WSDATA   cLAST_REMIT               AS string OPTIONAL
	WSDATA   cLASTA                    AS string OPTIONAL
	WSDATA   cLASTBC                   AS string OPTIONAL
	WSDATA   cNCC_A                    AS string OPTIONAL
	WSDATA   cNCC_BC                   AS string OPTIONAL
	WSDATA   nNCC_VALUE                AS float OPTIONAL
	WSDATA   nNOT_TAXED                AS float OPTIONAL
	WSDATA   cNUM_INFORMATIONZ         AS string
	WSDATA   cNUM_REPORT               AS string
	WSDATA   cOPER_ORDER_COUNT         AS string OPTIONAL
	WSDATA   nOTHER_REC                AS float OPTIONAL
	WSDATA   cPDV_NUMBER               AS string
	WSDATA   cPDV_SERIES               AS string
	WSDATA   nPERC_NCC                 AS float OPTIONAL
	WSDATA   cREMARKS                  AS string OPTIONAL
	WSDATA   cRESTART_TRANSAC          AS string OPTIONAL
	WSDATA   nTAX_SUBST                AS float OPTIONAL
	WSDATA   nVALUE_DOC                AS float OPTIONAL
	WSDATA   nVALUE_INT                AS float OPTIONAL
	WSDATA   nVALUE_PERC               AS float OPTIONAL
	WSDATA   nVALUE_VAT                AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSINFORMATIONZ_STREDZ
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSINFORMATIONZ_STREDZ
Return

WSMETHOD CLONE WSCLIENT WSINFORMATIONZ_STREDZ
	Local oClone := WSINFORMATIONZ_STREDZ():NEW()
	oClone:nACCNT_VL            := ::nACCNT_VL
	oClone:nCANC_VL             := ::nCANC_VL
	oClone:nDISCOUNTS           := ::nDISCOUNTS
	oClone:dDT_INFORMATIONZ     := ::dDT_INFORMATIONZ
	oClone:dDT_MOVEMENT         := ::dDT_MOVEMENT
	oClone:nEXEMPT              := ::nEXEMPT
	oClone:nFINAL_NUM_FISCAL    := ::nFINAL_NUM_FISCAL
	oClone:nFINAL_TOT           := ::nFINAL_TOT
	oClone:cHR_INFORMATIONZ     := ::cHR_INFORMATIONZ
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_WORKSTATION      := ::cID_WORKSTATION
	oClone:nIINT_NCC            := ::nIINT_NCC
	oClone:nINIT_NUM_FISCAL     := ::nINIT_NUM_FISCAL
	oClone:nINITIAL_TOT         := ::nINITIAL_TOT
	oClone:nISS_BASE            := ::nISS_BASE
	oClone:nIVA_NCC             := ::nIVA_NCC
	oClone:cLAST_REMIT          := ::cLAST_REMIT
	oClone:cLASTA               := ::cLASTA
	oClone:cLASTBC              := ::cLASTBC
	oClone:cNCC_A               := ::cNCC_A
	oClone:cNCC_BC              := ::cNCC_BC
	oClone:nNCC_VALUE           := ::nNCC_VALUE
	oClone:nNOT_TAXED           := ::nNOT_TAXED
	oClone:cNUM_INFORMATIONZ    := ::cNUM_INFORMATIONZ
	oClone:cNUM_REPORT          := ::cNUM_REPORT
	oClone:cOPER_ORDER_COUNT    := ::cOPER_ORDER_COUNT
	oClone:nOTHER_REC           := ::nOTHER_REC
	oClone:cPDV_NUMBER          := ::cPDV_NUMBER
	oClone:cPDV_SERIES          := ::cPDV_SERIES
	oClone:nPERC_NCC            := ::nPERC_NCC
	oClone:cREMARKS             := ::cREMARKS
	oClone:cRESTART_TRANSAC     := ::cRESTART_TRANSAC
	oClone:nTAX_SUBST           := ::nTAX_SUBST
	oClone:nVALUE_DOC           := ::nVALUE_DOC
	oClone:nVALUE_INT           := ::nVALUE_INT
	oClone:nVALUE_PERC          := ::nVALUE_PERC
	oClone:nVALUE_VAT           := ::nVALUE_VAT
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSINFORMATIONZ_STREDZ
	Local cSoap := ""
	cSoap += WSSoapValue("ACCNT_VL", ::nACCNT_VL, ::nACCNT_VL , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CANC_VL", ::nCANC_VL, ::nCANC_VL , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DISCOUNTS", ::nDISCOUNTS, ::nDISCOUNTS , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_INFORMATIONZ", ::dDT_INFORMATIONZ, ::dDT_INFORMATIONZ , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DT_MOVEMENT", ::dDT_MOVEMENT, ::dDT_MOVEMENT , "date", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EXEMPT", ::nEXEMPT, ::nEXEMPT , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FINAL_NUM_FISCAL", ::nFINAL_NUM_FISCAL, ::nFINAL_NUM_FISCAL , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FINAL_TOT", ::nFINAL_TOT, ::nFINAL_TOT , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("HR_INFORMATIONZ", ::cHR_INFORMATIONZ, ::cHR_INFORMATIONZ , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_WORKSTATION", ::cID_WORKSTATION, ::cID_WORKSTATION , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("IINT_NCC", ::nIINT_NCC, ::nIINT_NCC , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("INIT_NUM_FISCAL", ::nINIT_NUM_FISCAL, ::nINIT_NUM_FISCAL , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("INITIAL_TOT", ::nINITIAL_TOT, ::nINITIAL_TOT , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ISS_BASE", ::nISS_BASE, ::nISS_BASE , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("IVA_NCC", ::nIVA_NCC, ::nIVA_NCC , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LAST_REMIT", ::cLAST_REMIT, ::cLAST_REMIT , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LASTA", ::cLASTA, ::cLASTA , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LASTBC", ::cLASTBC, ::cLASTBC , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NCC_A", ::cNCC_A, ::cNCC_A , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NCC_BC", ::cNCC_BC, ::cNCC_BC , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NCC_VALUE", ::nNCC_VALUE, ::nNCC_VALUE , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NOT_TAXED", ::nNOT_TAXED, ::nNOT_TAXED , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NUM_INFORMATIONZ", ::cNUM_INFORMATIONZ, ::cNUM_INFORMATIONZ , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NUM_REPORT", ::cNUM_REPORT, ::cNUM_REPORT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("OPER_ORDER_COUNT", ::cOPER_ORDER_COUNT, ::cOPER_ORDER_COUNT , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("OTHER_REC", ::nOTHER_REC, ::nOTHER_REC , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PDV_NUMBER", ::cPDV_NUMBER, ::cPDV_NUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PDV_SERIES", ::cPDV_SERIES, ::cPDV_SERIES , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PERC_NCC", ::nPERC_NCC, ::nPERC_NCC , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("REMARKS", ::cREMARKS, ::cREMARKS , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RESTART_TRANSAC", ::cRESTART_TRANSAC, ::cRESTART_TRANSAC , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAX_SUBST", ::nTAX_SUBST, ::nTAX_SUBST , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_DOC", ::nVALUE_DOC, ::nVALUE_DOC , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_INT", ::nVALUE_INT, ::nVALUE_INT , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_PERC", ::nVALUE_PERC, ::nVALUE_PERC , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALUE_VAT", ::nVALUE_VAT, ::nVALUE_VAT , "float", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure STRREDZ

WSSTRUCT WSINFORMATIONZ_STRREDZ
	WSDATA   nID_OPERATION             AS float
	WSDATA   cMESSAGE                  AS string
	WSDATA   cNUM_INFORMATION          AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSINFORMATIONZ_STRREDZ
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSINFORMATIONZ_STRREDZ
Return

WSMETHOD CLONE WSCLIENT WSINFORMATIONZ_STRREDZ
	Local oClone := WSINFORMATIONZ_STRREDZ():NEW()
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cMESSAGE             := ::cMESSAGE
	oClone:cNUM_INFORMATION     := ::cNUM_INFORMATION
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSINFORMATIONZ_STRREDZ
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","float",NIL,"Property nID_OPERATION as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNUM_INFORMATION   :=  WSAdvValue( oResponse,"_NUM_INFORMATION","string",NIL,"Property cNUM_INFORMATION as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return