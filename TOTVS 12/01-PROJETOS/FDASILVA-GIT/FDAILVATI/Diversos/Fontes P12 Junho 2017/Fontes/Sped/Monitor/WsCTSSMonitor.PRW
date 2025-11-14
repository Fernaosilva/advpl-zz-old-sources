#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.91.126:8888/spedgustavo/TSSMONITOR.apw?WSDL
Gerado em        01/14/10 11:18:49
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _RYPYLJF ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSTSSMONITOR
------------------------------------------------------------------------------- */

WSCLIENT WSTSSMONITOR

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD GETEMPRESAS
	WSMETHOD LOGTRANSMISSAOLOTE
	WSMETHOD LOGTRANSMISSAOLOTENFE
	WSMETHOD RETTMPMEDIOTSS

	WSDATA   _URL                      AS String
	WSDATA   cUSERTOKEN                AS string
	WSDATA   cAUTORIZACAO              AS string
	WSDATA   oWSGETEMPRESASRESULT      AS TSSMONITOR_ARRAYOFTSSMENTIDADE
	WSDATA   cID_ENT                   AS string
	WSDATA   nLOTEINICIAL              AS integer
	WSDATA   nLOTEFINAL                AS integer
	WSDATA   nDECRESCENTE              AS integer
	WSDATA   nTPDATA                   AS integer
	WSDATA   dDTBASE                   AS date
	WSDATA   oWSLOGTRANSMISSAOLOTERESULT AS TSSMONITOR_ARRAYOFLOGLOTESTRANSMITIDOS
	WSDATA   nLOTETRANSM               AS integer
	WSDATA   oWSLOGTRANSMISSAOLOTENFERESULT AS TSSMONITOR_ARRAYOFLOGNFELOTESTRANSMITIDOS
	WSDATA   dDTMONITORAMENTO          AS date
	WSDATA   oWSRETTMPMEDIOTSSRESULT   AS TSSMONITOR_ARRAYOFCALCTMPMEDIOTSS

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSTSSMONITOR
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090701] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSTSSMONITOR
	::oWSGETEMPRESASRESULT := TSSMONITOR_ARRAYOFTSSMENTIDADE():New()
	::oWSLOGTRANSMISSAOLOTERESULT := TSSMONITOR_ARRAYOFLOGLOTESTRANSMITIDOS():New()
	::oWSLOGTRANSMISSAOLOTENFERESULT := TSSMONITOR_ARRAYOFLOGNFELOTESTRANSMITIDOS():New()
	::oWSRETTMPMEDIOTSSRESULT := TSSMONITOR_ARRAYOFCALCTMPMEDIOTSS():New()
Return

WSMETHOD RESET WSCLIENT WSTSSMONITOR
	::cUSERTOKEN         := NIL 
	::cAUTORIZACAO       := NIL 
	::oWSGETEMPRESASRESULT := NIL 
	::cID_ENT            := NIL 
	::nLOTEINICIAL       := NIL 
	::nLOTEFINAL         := NIL 
	::nDECRESCENTE       := NIL 
	::nTPDATA            := NIL 
	::dDTBASE            := NIL 
	::oWSLOGTRANSMISSAOLOTERESULT := NIL 
	::nLOTETRANSM        := NIL 
	::oWSLOGTRANSMISSAOLOTENFERESULT := NIL 
	::dDTMONITORAMENTO   := NIL 
	::oWSRETTMPMEDIOTSSRESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSTSSMONITOR
Local oClone := WSTSSMONITOR():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERTOKEN    := ::cUSERTOKEN
	oClone:cAUTORIZACAO  := ::cAUTORIZACAO
	oClone:oWSGETEMPRESASRESULT :=  IIF(::oWSGETEMPRESASRESULT = NIL , NIL ,::oWSGETEMPRESASRESULT:Clone() )
	oClone:cID_ENT       := ::cID_ENT
	oClone:nLOTEINICIAL  := ::nLOTEINICIAL
	oClone:nLOTEFINAL    := ::nLOTEFINAL
	oClone:nDECRESCENTE  := ::nDECRESCENTE
	oClone:nTPDATA       := ::nTPDATA
	oClone:dDTBASE       := ::dDTBASE
	oClone:oWSLOGTRANSMISSAOLOTERESULT :=  IIF(::oWSLOGTRANSMISSAOLOTERESULT = NIL , NIL ,::oWSLOGTRANSMISSAOLOTERESULT:Clone() )
	oClone:nLOTETRANSM   := ::nLOTETRANSM
	oClone:oWSLOGTRANSMISSAOLOTENFERESULT :=  IIF(::oWSLOGTRANSMISSAOLOTENFERESULT = NIL , NIL ,::oWSLOGTRANSMISSAOLOTENFERESULT:Clone() )
	oClone:dDTMONITORAMENTO := ::dDTMONITORAMENTO
	oClone:oWSRETTMPMEDIOTSSRESULT :=  IIF(::oWSRETTMPMEDIOTSSRESULT = NIL , NIL ,::oWSRETTMPMEDIOTSSRESULT:Clone() )
Return oClone

// WSDL Method GETEMPRESAS of Service WSTSSMONITOR

WSMETHOD GETEMPRESAS WSSEND cUSERTOKEN,cAUTORIZACAO WSRECEIVE oWSGETEMPRESASRESULT WSCLIENT WSTSSMONITOR
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETEMPRESAS xmlns="http://webservices.totvs.com.br/tssmonitor.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AUTORIZACAO", ::cAUTORIZACAO, cAUTORIZACAO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETEMPRESAS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/tssmonitor.apw/GETEMPRESAS",; 
	"DOCUMENT","http://webservices.totvs.com.br/tssmonitor.apw",,"1.031217",; 
	"http://172.16.91.126:8888/spedgustavo/TSSMONITOR.apw")

::Init()
::oWSGETEMPRESASRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETEMPRESASRESPONSE:_GETEMPRESASRESULT","ARRAYOFTSSMENTIDADE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method LOGTRANSMISSAOLOTE of Service WSTSSMONITOR

WSMETHOD LOGTRANSMISSAOLOTE WSSEND cUSERTOKEN,cID_ENT,nLOTEINICIAL,nLOTEFINAL,nDECRESCENTE,nTPDATA,dDTBASE WSRECEIVE oWSLOGTRANSMISSAOLOTERESULT WSCLIENT WSTSSMONITOR
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<LOGTRANSMISSAOLOTE xmlns="http://webservices.totvs.com.br/tssmonitor.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LOTEINICIAL", ::nLOTEINICIAL, nLOTEINICIAL , "integer", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LOTEFINAL", ::nLOTEFINAL, nLOTEFINAL , "integer", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DECRESCENTE", ::nDECRESCENTE, nDECRESCENTE , "integer", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TPDATA", ::nTPDATA, nTPDATA , "integer", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DTBASE", ::dDTBASE, dDTBASE , "date", .F. , .F., 0 , NIL, .F.) 
cSoap += "</LOGTRANSMISSAOLOTE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/tssmonitor.apw/LOGTRANSMISSAOLOTE",; 
	"DOCUMENT","http://webservices.totvs.com.br/tssmonitor.apw",,"1.031217",; 
	"http://172.16.91.126:8888/spedgustavo/TSSMONITOR.apw")

::Init()
::oWSLOGTRANSMISSAOLOTERESULT:SoapRecv( WSAdvValue( oXmlRet,"_LOGTRANSMISSAOLOTERESPONSE:_LOGTRANSMISSAOLOTERESULT","ARRAYOFLOGLOTESTRANSMITIDOS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method LOGTRANSMISSAOLOTENFE of Service WSTSSMONITOR

WSMETHOD LOGTRANSMISSAOLOTENFE WSSEND cUSERTOKEN,cID_ENT,nLOTETRANSM WSRECEIVE oWSLOGTRANSMISSAOLOTENFERESULT WSCLIENT WSTSSMONITOR
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<LOGTRANSMISSAOLOTENFE xmlns="http://webservices.totvs.com.br/tssmonitor.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LOTETRANSM", ::nLOTETRANSM, nLOTETRANSM , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</LOGTRANSMISSAOLOTENFE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/tssmonitor.apw/LOGTRANSMISSAOLOTENFE",; 
	"DOCUMENT","http://webservices.totvs.com.br/tssmonitor.apw",,"1.031217",; 
	"http://172.16.91.126:8888/spedgustavo/TSSMONITOR.apw")

::Init()
::oWSLOGTRANSMISSAOLOTENFERESULT:SoapRecv( WSAdvValue( oXmlRet,"_LOGTRANSMISSAOLOTENFERESPONSE:_LOGTRANSMISSAOLOTENFERESULT","ARRAYOFLOGNFELOTESTRANSMITIDOS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method RETTMPMEDIOTSS of Service WSTSSMONITOR

WSMETHOD RETTMPMEDIOTSS WSSEND cUSERTOKEN,cID_ENT,dDTMONITORAMENTO,nTPDATA,dDTBASE WSRECEIVE oWSRETTMPMEDIOTSSRESULT WSCLIENT WSTSSMONITOR
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<RETTMPMEDIOTSS xmlns="http://webservices.totvs.com.br/tssmonitor.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DTMONITORAMENTO", ::dDTMONITORAMENTO, dDTMONITORAMENTO , "date", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TPDATA", ::nTPDATA, nTPDATA , "integer", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DTBASE", ::dDTBASE, dDTBASE , "date", .F. , .F., 0 , NIL, .F.) 
cSoap += "</RETTMPMEDIOTSS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/tssmonitor.apw/RETTMPMEDIOTSS",; 
	"DOCUMENT","http://webservices.totvs.com.br/tssmonitor.apw",,"1.031217",; 
	"http://172.16.91.126:8888/spedgustavo/TSSMONITOR.apw")

::Init()
::oWSRETTMPMEDIOTSSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_RETTMPMEDIOTSSRESPONSE:_RETTMPMEDIOTSSRESULT","ARRAYOFCALCTMPMEDIOTSS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ARRAYOFTSSMENTIDADE

WSSTRUCT TSSMONITOR_ARRAYOFTSSMENTIDADE
	WSDATA   oWSTSSMENTIDADE           AS TSSMONITOR_TSSMENTIDADE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_ARRAYOFTSSMENTIDADE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_ARRAYOFTSSMENTIDADE
	::oWSTSSMENTIDADE      := {} // Array Of  TSSMONITOR_TSSMENTIDADE():New()
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_ARRAYOFTSSMENTIDADE
	Local oClone := TSSMONITOR_ARRAYOFTSSMENTIDADE():NEW()
	oClone:oWSTSSMENTIDADE := NIL
	If ::oWSTSSMENTIDADE <> NIL 
		oClone:oWSTSSMENTIDADE := {}
		aEval( ::oWSTSSMENTIDADE , { |x| aadd( oClone:oWSTSSMENTIDADE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_ARRAYOFTSSMENTIDADE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_TSSMENTIDADE","TSSMENTIDADE",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSTSSMENTIDADE , TSSMONITOR_TSSMENTIDADE():New() )
			::oWSTSSMENTIDADE[len(::oWSTSSMENTIDADE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFLOGLOTESTRANSMITIDOS

WSSTRUCT TSSMONITOR_ARRAYOFLOGLOTESTRANSMITIDOS
	WSDATA   oWSLOGLOTESTRANSMITIDOS   AS TSSMONITOR_LOGLOTESTRANSMITIDOS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_ARRAYOFLOGLOTESTRANSMITIDOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_ARRAYOFLOGLOTESTRANSMITIDOS
	::oWSLOGLOTESTRANSMITIDOS := {} // Array Of  TSSMONITOR_LOGLOTESTRANSMITIDOS():New()
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_ARRAYOFLOGLOTESTRANSMITIDOS
	Local oClone := TSSMONITOR_ARRAYOFLOGLOTESTRANSMITIDOS():NEW()
	oClone:oWSLOGLOTESTRANSMITIDOS := NIL
	If ::oWSLOGLOTESTRANSMITIDOS <> NIL 
		oClone:oWSLOGLOTESTRANSMITIDOS := {}
		aEval( ::oWSLOGLOTESTRANSMITIDOS , { |x| aadd( oClone:oWSLOGLOTESTRANSMITIDOS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_ARRAYOFLOGLOTESTRANSMITIDOS
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_LOGLOTESTRANSMITIDOS","LOGLOTESTRANSMITIDOS",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSLOGLOTESTRANSMITIDOS , TSSMONITOR_LOGLOTESTRANSMITIDOS():New() )
			::oWSLOGLOTESTRANSMITIDOS[len(::oWSLOGLOTESTRANSMITIDOS)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFLOGNFELOTESTRANSMITIDOS

WSSTRUCT TSSMONITOR_ARRAYOFLOGNFELOTESTRANSMITIDOS
	WSDATA   oWSLOGNFELOTESTRANSMITIDOS AS TSSMONITOR_LOGNFELOTESTRANSMITIDOS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_ARRAYOFLOGNFELOTESTRANSMITIDOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_ARRAYOFLOGNFELOTESTRANSMITIDOS
	::oWSLOGNFELOTESTRANSMITIDOS := {} // Array Of  TSSMONITOR_LOGNFELOTESTRANSMITIDOS():New()
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_ARRAYOFLOGNFELOTESTRANSMITIDOS
	Local oClone := TSSMONITOR_ARRAYOFLOGNFELOTESTRANSMITIDOS():NEW()
	oClone:oWSLOGNFELOTESTRANSMITIDOS := NIL
	If ::oWSLOGNFELOTESTRANSMITIDOS <> NIL 
		oClone:oWSLOGNFELOTESTRANSMITIDOS := {}
		aEval( ::oWSLOGNFELOTESTRANSMITIDOS , { |x| aadd( oClone:oWSLOGNFELOTESTRANSMITIDOS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_ARRAYOFLOGNFELOTESTRANSMITIDOS
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_LOGNFELOTESTRANSMITIDOS","LOGNFELOTESTRANSMITIDOS",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSLOGNFELOTESTRANSMITIDOS , TSSMONITOR_LOGNFELOTESTRANSMITIDOS():New() )
			::oWSLOGNFELOTESTRANSMITIDOS[len(::oWSLOGNFELOTESTRANSMITIDOS)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFCALCTMPMEDIOTSS

WSSTRUCT TSSMONITOR_ARRAYOFCALCTMPMEDIOTSS
	WSDATA   oWSCALCTMPMEDIOTSS        AS TSSMONITOR_CALCTMPMEDIOTSS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_ARRAYOFCALCTMPMEDIOTSS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_ARRAYOFCALCTMPMEDIOTSS
	::oWSCALCTMPMEDIOTSS   := {} // Array Of  TSSMONITOR_CALCTMPMEDIOTSS():New()
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_ARRAYOFCALCTMPMEDIOTSS
	Local oClone := TSSMONITOR_ARRAYOFCALCTMPMEDIOTSS():NEW()
	oClone:oWSCALCTMPMEDIOTSS := NIL
	If ::oWSCALCTMPMEDIOTSS <> NIL 
		oClone:oWSCALCTMPMEDIOTSS := {}
		aEval( ::oWSCALCTMPMEDIOTSS , { |x| aadd( oClone:oWSCALCTMPMEDIOTSS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_ARRAYOFCALCTMPMEDIOTSS
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CALCTMPMEDIOTSS","CALCTMPMEDIOTSS",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSCALCTMPMEDIOTSS , TSSMONITOR_CALCTMPMEDIOTSS():New() )
			::oWSCALCTMPMEDIOTSS[len(::oWSCALCTMPMEDIOTSS)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure TSSMENTIDADE

WSSTRUCT TSSMONITOR_TSSMENTIDADE
	WSDATA   cBAIRRO                   AS string OPTIONAL
	WSDATA   cCEP                      AS string
	WSDATA   cCEP_CP                   AS string OPTIONAL
	WSDATA   cCNPJ                     AS string OPTIONAL
	WSDATA   cCOD_MUN                  AS string
	WSDATA   cCOD_PAIS                 AS string
	WSDATA   cCOMPL                    AS string OPTIONAL
	WSDATA   cCP                       AS string OPTIONAL
	WSDATA   cCPF                      AS string OPTIONAL
	WSDATA   cDDD                      AS string OPTIONAL
	WSDATA   dDTRE                     AS date OPTIONAL
	WSDATA   cEMAIL                    AS string OPTIONAL
	WSDATA   cENDERECO                 AS string
	WSDATA   cFANTASIA                 AS string OPTIONAL
	WSDATA   cFAX                      AS string OPTIONAL
	WSDATA   cFONE                     AS string OPTIONAL
	WSDATA   cID_MATRIZ                AS string OPTIONAL
	WSDATA   cIE                       AS string OPTIONAL
	WSDATA   cIM                       AS string OPTIONAL
	WSDATA   cINDSITESP                AS string OPTIONAL
	WSDATA   cMUN                      AS string OPTIONAL
	WSDATA   cNIRE                     AS string
	WSDATA   cNIT                      AS string OPTIONAL
	WSDATA   cNOME                     AS string
	WSDATA   cNUM                      AS string OPTIONAL
	WSDATA   cSUFRAMA                  AS string OPTIONAL
	WSDATA   cUF                       AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_TSSMENTIDADE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_TSSMENTIDADE
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_TSSMENTIDADE
	Local oClone := TSSMONITOR_TSSMENTIDADE():NEW()
	oClone:cBAIRRO              := ::cBAIRRO
	oClone:cCEP                 := ::cCEP
	oClone:cCEP_CP              := ::cCEP_CP
	oClone:cCNPJ                := ::cCNPJ
	oClone:cCOD_MUN             := ::cCOD_MUN
	oClone:cCOD_PAIS            := ::cCOD_PAIS
	oClone:cCOMPL               := ::cCOMPL
	oClone:cCP                  := ::cCP
	oClone:cCPF                 := ::cCPF
	oClone:cDDD                 := ::cDDD
	oClone:dDTRE                := ::dDTRE
	oClone:cEMAIL               := ::cEMAIL
	oClone:cENDERECO            := ::cENDERECO
	oClone:cFANTASIA            := ::cFANTASIA
	oClone:cFAX                 := ::cFAX
	oClone:cFONE                := ::cFONE
	oClone:cID_MATRIZ           := ::cID_MATRIZ
	oClone:cIE                  := ::cIE
	oClone:cIM                  := ::cIM
	oClone:cINDSITESP           := ::cINDSITESP
	oClone:cMUN                 := ::cMUN
	oClone:cNIRE                := ::cNIRE
	oClone:cNIT                 := ::cNIT
	oClone:cNOME                := ::cNOME
	oClone:cNUM                 := ::cNUM
	oClone:cSUFRAMA             := ::cSUFRAMA
	oClone:cUF                  := ::cUF
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_TSSMENTIDADE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cBAIRRO            :=  WSAdvValue( oResponse,"_BAIRRO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCEP               :=  WSAdvValue( oResponse,"_CEP","string",NIL,"Property cCEP as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCEP_CP            :=  WSAdvValue( oResponse,"_CEP_CP","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCNPJ              :=  WSAdvValue( oResponse,"_CNPJ","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCOD_MUN           :=  WSAdvValue( oResponse,"_COD_MUN","string",NIL,"Property cCOD_MUN as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCOD_PAIS          :=  WSAdvValue( oResponse,"_COD_PAIS","string",NIL,"Property cCOD_PAIS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCOMPL             :=  WSAdvValue( oResponse,"_COMPL","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCP                :=  WSAdvValue( oResponse,"_CP","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCPF               :=  WSAdvValue( oResponse,"_CPF","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDDD               :=  WSAdvValue( oResponse,"_DDD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::dDTRE              :=  WSAdvValue( oResponse,"_DTRE","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::cEMAIL             :=  WSAdvValue( oResponse,"_EMAIL","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cENDERECO          :=  WSAdvValue( oResponse,"_ENDERECO","string",NIL,"Property cENDERECO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cFANTASIA          :=  WSAdvValue( oResponse,"_FANTASIA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cFAX               :=  WSAdvValue( oResponse,"_FAX","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cFONE              :=  WSAdvValue( oResponse,"_FONE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID_MATRIZ         :=  WSAdvValue( oResponse,"_ID_MATRIZ","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cIE                :=  WSAdvValue( oResponse,"_IE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cIM                :=  WSAdvValue( oResponse,"_IM","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cINDSITESP         :=  WSAdvValue( oResponse,"_INDSITESP","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMUN               :=  WSAdvValue( oResponse,"_MUN","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNIRE              :=  WSAdvValue( oResponse,"_NIRE","string",NIL,"Property cNIRE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNIT               :=  WSAdvValue( oResponse,"_NIT","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNOME              :=  WSAdvValue( oResponse,"_NOME","string",NIL,"Property cNOME as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNUM               :=  WSAdvValue( oResponse,"_NUM","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cSUFRAMA           :=  WSAdvValue( oResponse,"_SUFRAMA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUF                :=  WSAdvValue( oResponse,"_UF","string",NIL,"Property cUF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure LOGLOTESTRANSMITIDOS

WSSTRUCT TSSMONITOR_LOGLOTESTRANSMITIDOS
	WSDATA   nAMBIENTE                 AS integer
	WSDATA   nBYTELOTE                 AS integer
	WSDATA   dDATACLITSS               AS date
	WSDATA   dDATAGXMLCLI              AS date
	WSDATA   dDATAPROCSEF              AS date
	WSDATA   dDATARECSEF               AS date
	WSDATA   dDATASEFTSS               AS date
	WSDATA   dDATATSSCLI               AS date
	WSDATA   dDATATSSSEF               AS date
	WSDATA   cDETALHESTATUSLOTE        AS string
	WSDATA   cHORACLITSS               AS string
	WSDATA   cHORAGXMLCLI              AS string
	WSDATA   cHORAPROCSEF              AS string
	WSDATA   cHORARECSEF               AS string
	WSDATA   cHORASEFTSS               AS string
	WSDATA   cHORATSSCLI               AS string
	WSDATA   cHORATSSSEF               AS string
	WSDATA   nLOTE                     AS integer
	WSDATA   nMODELIDADE               AS integer
	WSDATA   cNFESLOTE                 AS string
	WSDATA   nQTDNFESLOTE              AS integer
	WSDATA   cSTATUSLOTE               AS string
	WSDATA   nTMPMEDNFECLIENTE         AS float
	WSDATA   nTMPMEDNFESEFAZ           AS float
	WSDATA   nTMPMEDNFETSS             AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_LOGLOTESTRANSMITIDOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_LOGLOTESTRANSMITIDOS
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_LOGLOTESTRANSMITIDOS
	Local oClone := TSSMONITOR_LOGLOTESTRANSMITIDOS():NEW()
	oClone:nAMBIENTE            := ::nAMBIENTE
	oClone:nBYTELOTE            := ::nBYTELOTE
	oClone:dDATACLITSS          := ::dDATACLITSS
	oClone:dDATAGXMLCLI         := ::dDATAGXMLCLI
	oClone:dDATAPROCSEF         := ::dDATAPROCSEF
	oClone:dDATARECSEF          := ::dDATARECSEF
	oClone:dDATASEFTSS          := ::dDATASEFTSS
	oClone:dDATATSSCLI          := ::dDATATSSCLI
	oClone:dDATATSSSEF          := ::dDATATSSSEF
	oClone:cDETALHESTATUSLOTE   := ::cDETALHESTATUSLOTE
	oClone:cHORACLITSS          := ::cHORACLITSS
	oClone:cHORAGXMLCLI         := ::cHORAGXMLCLI
	oClone:cHORAPROCSEF         := ::cHORAPROCSEF
	oClone:cHORARECSEF          := ::cHORARECSEF
	oClone:cHORASEFTSS          := ::cHORASEFTSS
	oClone:cHORATSSCLI          := ::cHORATSSCLI
	oClone:cHORATSSSEF          := ::cHORATSSSEF
	oClone:nLOTE                := ::nLOTE
	oClone:nMODELIDADE          := ::nMODELIDADE
	oClone:cNFESLOTE            := ::cNFESLOTE
	oClone:nQTDNFESLOTE         := ::nQTDNFESLOTE
	oClone:cSTATUSLOTE          := ::cSTATUSLOTE
	oClone:nTMPMEDNFECLIENTE    := ::nTMPMEDNFECLIENTE
	oClone:nTMPMEDNFESEFAZ      := ::nTMPMEDNFESEFAZ
	oClone:nTMPMEDNFETSS        := ::nTMPMEDNFETSS
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_LOGLOTESTRANSMITIDOS
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","integer",NIL,"Property nAMBIENTE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nBYTELOTE          :=  WSAdvValue( oResponse,"_BYTELOTE","integer",NIL,"Property nBYTELOTE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::dDATACLITSS        :=  WSAdvValue( oResponse,"_DATACLITSS","date",NIL,"Property dDATACLITSS as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATAGXMLCLI       :=  WSAdvValue( oResponse,"_DATAGXMLCLI","date",NIL,"Property dDATAGXMLCLI as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATAPROCSEF       :=  WSAdvValue( oResponse,"_DATAPROCSEF","date",NIL,"Property dDATAPROCSEF as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATARECSEF        :=  WSAdvValue( oResponse,"_DATARECSEF","date",NIL,"Property dDATARECSEF as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATASEFTSS        :=  WSAdvValue( oResponse,"_DATASEFTSS","date",NIL,"Property dDATASEFTSS as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATATSSCLI        :=  WSAdvValue( oResponse,"_DATATSSCLI","date",NIL,"Property dDATATSSCLI as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATATSSSEF        :=  WSAdvValue( oResponse,"_DATATSSSEF","date",NIL,"Property dDATATSSSEF as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cDETALHESTATUSLOTE :=  WSAdvValue( oResponse,"_DETALHESTATUSLOTE","string",NIL,"Property cDETALHESTATUSLOTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORACLITSS        :=  WSAdvValue( oResponse,"_HORACLITSS","string",NIL,"Property cHORACLITSS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORAGXMLCLI       :=  WSAdvValue( oResponse,"_HORAGXMLCLI","string",NIL,"Property cHORAGXMLCLI as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORAPROCSEF       :=  WSAdvValue( oResponse,"_HORAPROCSEF","string",NIL,"Property cHORAPROCSEF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORARECSEF        :=  WSAdvValue( oResponse,"_HORARECSEF","string",NIL,"Property cHORARECSEF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORASEFTSS        :=  WSAdvValue( oResponse,"_HORASEFTSS","string",NIL,"Property cHORASEFTSS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORATSSCLI        :=  WSAdvValue( oResponse,"_HORATSSCLI","string",NIL,"Property cHORATSSCLI as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORATSSSEF        :=  WSAdvValue( oResponse,"_HORATSSSEF","string",NIL,"Property cHORATSSSEF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nLOTE              :=  WSAdvValue( oResponse,"_LOTE","integer",NIL,"Property nLOTE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nMODELIDADE        :=  WSAdvValue( oResponse,"_MODELIDADE","integer",NIL,"Property nMODELIDADE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cNFESLOTE          :=  WSAdvValue( oResponse,"_NFESLOTE","string",NIL,"Property cNFESLOTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nQTDNFESLOTE       :=  WSAdvValue( oResponse,"_QTDNFESLOTE","integer",NIL,"Property nQTDNFESLOTE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cSTATUSLOTE        :=  WSAdvValue( oResponse,"_STATUSLOTE","string",NIL,"Property cSTATUSLOTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nTMPMEDNFECLIENTE  :=  WSAdvValue( oResponse,"_TMPMEDNFECLIENTE","float",NIL,"Property nTMPMEDNFECLIENTE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTMPMEDNFESEFAZ    :=  WSAdvValue( oResponse,"_TMPMEDNFESEFAZ","float",NIL,"Property nTMPMEDNFESEFAZ as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTMPMEDNFETSS      :=  WSAdvValue( oResponse,"_TMPMEDNFETSS","float",NIL,"Property nTMPMEDNFETSS as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure LOGNFELOTESTRANSMITIDOS

WSSTRUCT TSSMONITOR_LOGNFELOTESTRANSMITIDOS
	WSDATA   nBYTENFE                  AS integer
	WSDATA   dDATACLITSS               AS date
	WSDATA   dDATAGXMLCLI              AS date
	WSDATA   dDATAPROCSEF              AS date
	WSDATA   dDATARECSEF               AS date
	WSDATA   dDATASEFTSS               AS date
	WSDATA   dDATATSSCLI               AS date
	WSDATA   dDATATSSSEF               AS date
	WSDATA   cDETALHESTATUSNFE         AS string
	WSDATA   cHORACLITSS               AS string
	WSDATA   cHORAGXMLCLI              AS string
	WSDATA   cHORAPROCSEF              AS string
	WSDATA   cHORARECSEF               AS string
	WSDATA   cHORASEFTSS               AS string
	WSDATA   cHORATSSCLI               AS string
	WSDATA   cHORATSSSEF               AS string
	WSDATA   cNFECHV                   AS string
	WSDATA   cNFEID                    AS string
	WSDATA   cPROTOCOLO                AS string
	WSDATA   cRESPGXMLCLI              AS string
	WSDATA   cSTATUSNFE                AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_LOGNFELOTESTRANSMITIDOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_LOGNFELOTESTRANSMITIDOS
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_LOGNFELOTESTRANSMITIDOS
	Local oClone := TSSMONITOR_LOGNFELOTESTRANSMITIDOS():NEW()
	oClone:nBYTENFE             := ::nBYTENFE
	oClone:dDATACLITSS          := ::dDATACLITSS
	oClone:dDATAGXMLCLI         := ::dDATAGXMLCLI
	oClone:dDATAPROCSEF         := ::dDATAPROCSEF
	oClone:dDATARECSEF          := ::dDATARECSEF
	oClone:dDATASEFTSS          := ::dDATASEFTSS
	oClone:dDATATSSCLI          := ::dDATATSSCLI
	oClone:dDATATSSSEF          := ::dDATATSSSEF
	oClone:cDETALHESTATUSNFE    := ::cDETALHESTATUSNFE
	oClone:cHORACLITSS          := ::cHORACLITSS
	oClone:cHORAGXMLCLI         := ::cHORAGXMLCLI
	oClone:cHORAPROCSEF         := ::cHORAPROCSEF
	oClone:cHORARECSEF          := ::cHORARECSEF
	oClone:cHORASEFTSS          := ::cHORASEFTSS
	oClone:cHORATSSCLI          := ::cHORATSSCLI
	oClone:cHORATSSSEF          := ::cHORATSSSEF
	oClone:cNFECHV              := ::cNFECHV
	oClone:cNFEID               := ::cNFEID
	oClone:cPROTOCOLO           := ::cPROTOCOLO
	oClone:cRESPGXMLCLI         := ::cRESPGXMLCLI
	oClone:cSTATUSNFE           := ::cSTATUSNFE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_LOGNFELOTESTRANSMITIDOS
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nBYTENFE           :=  WSAdvValue( oResponse,"_BYTENFE","integer",NIL,"Property nBYTENFE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::dDATACLITSS        :=  WSAdvValue( oResponse,"_DATACLITSS","date",NIL,"Property dDATACLITSS as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATAGXMLCLI       :=  WSAdvValue( oResponse,"_DATAGXMLCLI","date",NIL,"Property dDATAGXMLCLI as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATAPROCSEF       :=  WSAdvValue( oResponse,"_DATAPROCSEF","date",NIL,"Property dDATAPROCSEF as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATARECSEF        :=  WSAdvValue( oResponse,"_DATARECSEF","date",NIL,"Property dDATARECSEF as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATASEFTSS        :=  WSAdvValue( oResponse,"_DATASEFTSS","date",NIL,"Property dDATASEFTSS as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATATSSCLI        :=  WSAdvValue( oResponse,"_DATATSSCLI","date",NIL,"Property dDATATSSCLI as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATATSSSEF        :=  WSAdvValue( oResponse,"_DATATSSSEF","date",NIL,"Property dDATATSSSEF as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cDETALHESTATUSNFE  :=  WSAdvValue( oResponse,"_DETALHESTATUSNFE","string",NIL,"Property cDETALHESTATUSNFE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORACLITSS        :=  WSAdvValue( oResponse,"_HORACLITSS","string",NIL,"Property cHORACLITSS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORAGXMLCLI       :=  WSAdvValue( oResponse,"_HORAGXMLCLI","string",NIL,"Property cHORAGXMLCLI as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORAPROCSEF       :=  WSAdvValue( oResponse,"_HORAPROCSEF","string",NIL,"Property cHORAPROCSEF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORARECSEF        :=  WSAdvValue( oResponse,"_HORARECSEF","string",NIL,"Property cHORARECSEF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORASEFTSS        :=  WSAdvValue( oResponse,"_HORASEFTSS","string",NIL,"Property cHORASEFTSS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORATSSCLI        :=  WSAdvValue( oResponse,"_HORATSSCLI","string",NIL,"Property cHORATSSCLI as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHORATSSSEF        :=  WSAdvValue( oResponse,"_HORATSSSEF","string",NIL,"Property cHORATSSSEF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNFECHV            :=  WSAdvValue( oResponse,"_NFECHV","string",NIL,"Property cNFECHV as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNFEID             :=  WSAdvValue( oResponse,"_NFEID","string",NIL,"Property cNFEID as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPROTOCOLO         :=  WSAdvValue( oResponse,"_PROTOCOLO","string",NIL,"Property cPROTOCOLO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cRESPGXMLCLI       :=  WSAdvValue( oResponse,"_RESPGXMLCLI","string",NIL,"Property cRESPGXMLCLI as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cSTATUSNFE         :=  WSAdvValue( oResponse,"_STATUSNFE","string",NIL,"Property cSTATUSNFE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure CALCTMPMEDIOTSS

WSSTRUCT TSSMONITOR_CALCTMPMEDIOTSS
	WSDATA   oWSTMPMED1DIA             AS TSSMONITOR_ARRAYOFESTGENTMPMEDIO
	WSDATA   oWSTMPMED2DIA             AS TSSMONITOR_ARRAYOFESTGENTMPMEDIO
	WSDATA   oWSTMPMEDHOJE             AS TSSMONITOR_ARRAYOFESTGENTMPMEDIO
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_CALCTMPMEDIOTSS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_CALCTMPMEDIOTSS
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_CALCTMPMEDIOTSS
	Local oClone := TSSMONITOR_CALCTMPMEDIOTSS():NEW()
	oClone:oWSTMPMED1DIA        := IIF(::oWSTMPMED1DIA = NIL , NIL , ::oWSTMPMED1DIA:Clone() )
	oClone:oWSTMPMED2DIA        := IIF(::oWSTMPMED2DIA = NIL , NIL , ::oWSTMPMED2DIA:Clone() )
	oClone:oWSTMPMEDHOJE        := IIF(::oWSTMPMEDHOJE = NIL , NIL , ::oWSTMPMEDHOJE:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_CALCTMPMEDIOTSS
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_TMPMED1DIA","ARRAYOFESTGENTMPMEDIO",NIL,"Property oWSTMPMED1DIA as s0:ARRAYOFESTGENTMPMEDIO on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSTMPMED1DIA := TSSMONITOR_ARRAYOFESTGENTMPMEDIO():New()
		::oWSTMPMED1DIA:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_TMPMED2DIA","ARRAYOFESTGENTMPMEDIO",NIL,"Property oWSTMPMED2DIA as s0:ARRAYOFESTGENTMPMEDIO on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSTMPMED2DIA := TSSMONITOR_ARRAYOFESTGENTMPMEDIO():New()
		::oWSTMPMED2DIA:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_TMPMEDHOJE","ARRAYOFESTGENTMPMEDIO",NIL,"Property oWSTMPMEDHOJE as s0:ARRAYOFESTGENTMPMEDIO on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSTMPMEDHOJE := TSSMONITOR_ARRAYOFESTGENTMPMEDIO():New()
		::oWSTMPMEDHOJE:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure ARRAYOFESTGENTMPMEDIO

WSSTRUCT TSSMONITOR_ARRAYOFESTGENTMPMEDIO
	WSDATA   oWSESTGENTMPMEDIO         AS TSSMONITOR_ESTGENTMPMEDIO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_ARRAYOFESTGENTMPMEDIO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_ARRAYOFESTGENTMPMEDIO
	::oWSESTGENTMPMEDIO    := {} // Array Of  TSSMONITOR_ESTGENTMPMEDIO():New()
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_ARRAYOFESTGENTMPMEDIO
	Local oClone := TSSMONITOR_ARRAYOFESTGENTMPMEDIO():NEW()
	oClone:oWSESTGENTMPMEDIO := NIL
	If ::oWSESTGENTMPMEDIO <> NIL 
		oClone:oWSESTGENTMPMEDIO := {}
		aEval( ::oWSESTGENTMPMEDIO , { |x| aadd( oClone:oWSESTGENTMPMEDIO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_ARRAYOFESTGENTMPMEDIO
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ESTGENTMPMEDIO","ESTGENTMPMEDIO",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSESTGENTMPMEDIO , TSSMONITOR_ESTGENTMPMEDIO():New() )
			::oWSESTGENTMPMEDIO[len(::oWSESTGENTMPMEDIO)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ESTGENTMPMEDIO

WSSTRUCT TSSMONITOR_ESTGENTMPMEDIO
	WSDATA   dDTTMP                    AS date
	WSDATA   nQTDNFS                   AS integer
	WSDATA   nTMPCLITSS                AS float
	WSDATA   nTMPESPERASEFAZ           AS float
	WSDATA   nTMPESPERATSS1            AS float
	WSDATA   nTMPESPERATSS2            AS float
	WSDATA   nTMPSEFAZTSS              AS float
	WSDATA   nTMPTSSSEFAZ              AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSMONITOR_ESTGENTMPMEDIO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSMONITOR_ESTGENTMPMEDIO
Return

WSMETHOD CLONE WSCLIENT TSSMONITOR_ESTGENTMPMEDIO
	Local oClone := TSSMONITOR_ESTGENTMPMEDIO():NEW()
	oClone:dDTTMP               := ::dDTTMP
	oClone:nQTDNFS              := ::nQTDNFS
	oClone:nTMPCLITSS           := ::nTMPCLITSS
	oClone:nTMPESPERASEFAZ      := ::nTMPESPERASEFAZ
	oClone:nTMPESPERATSS1       := ::nTMPESPERATSS1
	oClone:nTMPESPERATSS2       := ::nTMPESPERATSS2
	oClone:nTMPSEFAZTSS         := ::nTMPSEFAZTSS
	oClone:nTMPTSSSEFAZ         := ::nTMPTSSSEFAZ
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSMONITOR_ESTGENTMPMEDIO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDTTMP             :=  WSAdvValue( oResponse,"_DTTMP","date",NIL,"Property dDTTMP as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::nQTDNFS            :=  WSAdvValue( oResponse,"_QTDNFS","integer",NIL,"Property nQTDNFS as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTMPCLITSS         :=  WSAdvValue( oResponse,"_TMPCLITSS","float",NIL,"Property nTMPCLITSS as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTMPESPERASEFAZ    :=  WSAdvValue( oResponse,"_TMPESPERASEFAZ","float",NIL,"Property nTMPESPERASEFAZ as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTMPESPERATSS1     :=  WSAdvValue( oResponse,"_TMPESPERATSS1","float",NIL,"Property nTMPESPERATSS1 as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTMPESPERATSS2     :=  WSAdvValue( oResponse,"_TMPESPERATSS2","float",NIL,"Property nTMPESPERATSS2 as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTMPSEFAZTSS       :=  WSAdvValue( oResponse,"_TMPSEFAZTSS","float",NIL,"Property nTMPSEFAZTSS as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTMPTSSSEFAZ       :=  WSAdvValue( oResponse,"_TMPTSSSEFAZ","float",NIL,"Property nTMPTSSSEFAZ as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return


