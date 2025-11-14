#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://192.168.10.210:8081/WS_SLC01.apw?WSDL
Gerado em        03/10/14 14:42:59
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _ESBQTLN ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWS_SLC01
------------------------------------------------------------------------------- */

WSCLIENT WSWS_SLC01

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD OERESUMIDA

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSOERESUMIDARESULT       AS WS_SLC01_ORDEMBS

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWS_SLC01
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWS_SLC01
	::oWSOERESUMIDARESULT := WS_SLC01_ORDEMBS():New()
Return

WSMETHOD RESET WSCLIENT WSWS_SLC01
	::oWSOERESUMIDARESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWS_SLC01
Local oClone := WSWS_SLC01():New()
	oClone:_URL          := ::_URL 
	oClone:oWSOERESUMIDARESULT :=  IIF(::oWSOERESUMIDARESULT = NIL , NIL ,::oWSOERESUMIDARESULT:Clone() )
Return oClone

// WSDL Method OERESUMIDA of Service WSWS_SLC01

WSMETHOD OERESUMIDA WSSEND NULLPARAM WSRECEIVE oWSOERESUMIDARESULT WSCLIENT WSWS_SLC01
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<OERESUMIDA xmlns="http://192.168.10.210:8081/">'
cSoap += "</OERESUMIDA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://192.168.10.210:8081/OERESUMIDA",; 
	"DOCUMENT","http://192.168.10.210:8081/",,"1.031217",; 
	"http://192.168.10.210:8081/WS_SLC01.apw")

::Init()
::oWSOERESUMIDARESULT:SoapRecv( WSAdvValue( oXmlRet,"_OERESUMIDARESPONSE:_OERESUMIDARESULT","ORDEMBS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ORDEMBS

WSSTRUCT WS_SLC01_ORDEMBS
	WSDATA   oWSREGISTROS              AS WS_SLC01_ARRAYOFORDEMB OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC01_ORDEMBS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC01_ORDEMBS
Return

WSMETHOD CLONE WSCLIENT WS_SLC01_ORDEMBS
	Local oClone := WS_SLC01_ORDEMBS():NEW()
	oClone:oWSREGISTROS         := IIF(::oWSREGISTROS = NIL , NIL , ::oWSREGISTROS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC01_ORDEMBS
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_REGISTROS","ARRAYOFORDEMB",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSREGISTROS := WS_SLC01_ARRAYOFORDEMB():New()
		::oWSREGISTROS:SoapRecv(oNode1)
	EndIf
Return

// WSDL Data Structure ARRAYOFORDEMB

WSSTRUCT WS_SLC01_ARRAYOFORDEMB
	WSDATA   oWSORDEMB                 AS WS_SLC01_ORDEMB OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC01_ARRAYOFORDEMB
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC01_ARRAYOFORDEMB
	::oWSORDEMB            := {} // Array Of  WS_SLC01_ORDEMB():New()
Return

WSMETHOD CLONE WSCLIENT WS_SLC01_ARRAYOFORDEMB
	Local oClone := WS_SLC01_ARRAYOFORDEMB():NEW()
	oClone:oWSORDEMB := NIL
	If ::oWSORDEMB <> NIL 
		oClone:oWSORDEMB := {}
		aEval( ::oWSORDEMB , { |x| aadd( oClone:oWSORDEMB , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC01_ARRAYOFORDEMB
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ORDEMB","ORDEMB",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSORDEMB , WS_SLC01_ORDEMB():New() )
			::oWSORDEMB[len(::oWSORDEMB)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ORDEMB

WSSTRUCT WS_SLC01_ORDEMB
	WSDATA   cDATAALTERACAO            AS string OPTIONAL
	WSDATA   cDATACANCELAMENTO         AS string OPTIONAL
	WSDATA   nIDORDEMB                 AS integer OPTIONAL
	WSDATA   nNUMEROOE                 AS integer OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC01_ORDEMB
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC01_ORDEMB
Return

WSMETHOD CLONE WSCLIENT WS_SLC01_ORDEMB
	Local oClone := WS_SLC01_ORDEMB():NEW()
	oClone:cDATAALTERACAO       := ::cDATAALTERACAO
	oClone:cDATACANCELAMENTO    := ::cDATACANCELAMENTO
	oClone:nIDORDEMB            := ::nIDORDEMB
	oClone:nNUMEROOE            := ::nNUMEROOE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC01_ORDEMB
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cDATAALTERACAO     :=  WSAdvValue( oResponse,"_DATAALTERACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATACANCELAMENTO  :=  WSAdvValue( oResponse,"_DATACANCELAMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nIDORDEMB          :=  WSAdvValue( oResponse,"_IDORDEMB","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::nNUMEROOE          :=  WSAdvValue( oResponse,"_NUMEROOE","integer",NIL,NIL,NIL,"N",NIL,NIL) 
Return


