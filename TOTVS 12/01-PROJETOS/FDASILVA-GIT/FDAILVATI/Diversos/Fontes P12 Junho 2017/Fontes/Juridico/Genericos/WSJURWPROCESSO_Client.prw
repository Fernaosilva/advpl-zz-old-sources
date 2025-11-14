#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.97.130/wsproc/JURWSPROCESSOS.apw?WSDL
Gerado em        02/06/12 14:16:27
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.110425
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _BHAYVMP ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSJURWSPROCESSOS
------------------------------------------------------------------------------- */

WSCLIENT WSJURWSPROCESSOS

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD PROCESSOINICIAL
	WSMETHOD PROCESSOS
	WSMETHOD QTDTOTALPROCESSOS

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   cCRECNO                   AS string
	WSDATA   nPROCESSOINICIALRESULT    AS integer
	WSDATA   oWSPROCESSOSRESULT        AS JURWSPROCESSOS_STRURETPROCESSO
	WSDATA   nQTDTOTALPROCESSOSRESULT  AS integer

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSJURWSPROCESSOS
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.101202A-20110106] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSJURWSPROCESSOS
	::oWSPROCESSOSRESULT := JURWSPROCESSOS_STRURETPROCESSO():New()
Return

WSMETHOD RESET WSCLIENT WSJURWSPROCESSOS
	::cCRECNO            := NIL 
	::nPROCESSOINICIALRESULT := NIL 
	::oWSPROCESSOSRESULT := NIL 
	::nQTDTOTALPROCESSOSRESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSJURWSPROCESSOS
Local oClone := WSJURWSPROCESSOS():New()
	oClone:_URL          := ::_URL 
	oClone:cCRECNO       := ::cCRECNO
	oClone:nPROCESSOINICIALRESULT := ::nPROCESSOINICIALRESULT
	oClone:oWSPROCESSOSRESULT :=  IIF(::oWSPROCESSOSRESULT = NIL , NIL ,::oWSPROCESSOSRESULT:Clone() )
	oClone:nQTDTOTALPROCESSOSRESULT := ::nQTDTOTALPROCESSOSRESULT
Return oClone

// WSDL Method PROCESSOINICIAL of Service WSJURWSPROCESSOS

WSMETHOD PROCESSOINICIAL WSSEND cCRECNO WSRECEIVE nPROCESSOINICIALRESULT WSCLIENT WSJURWSPROCESSOS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PROCESSOINICIAL xmlns="http://172.16.97.130/">'
cSoap += WSSoapValue("CRECNO", ::cCRECNO, cCRECNO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</PROCESSOINICIAL>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.97.130/PROCESSOINICIAL",; 
	"DOCUMENT","http://172.16.97.130/",,"1.031217",; 
	"http://172.16.97.130/wsproc/JURWSPROCESSOS.apw")

::Init()
::nPROCESSOINICIALRESULT :=  WSAdvValue( oXmlRet,"_PROCESSOINICIALRESPONSE:_PROCESSOINICIALRESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method PROCESSOS of Service WSJURWSPROCESSOS

WSMETHOD PROCESSOS WSSEND cCRECNO WSRECEIVE oWSPROCESSOSRESULT WSCLIENT WSJURWSPROCESSOS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PROCESSOS xmlns="http://172.16.97.130/">'
cSoap += WSSoapValue("CRECNO", ::cCRECNO, cCRECNO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</PROCESSOS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.97.130/PROCESSOS",; 
	"DOCUMENT","http://172.16.97.130/",,"1.031217",; 
	"http://172.16.97.130/wsproc/JURWSPROCESSOS.apw")

::Init()
::oWSPROCESSOSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_PROCESSOSRESPONSE:_PROCESSOSRESULT","STRURETPROCESSO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method QTDTOTALPROCESSOS of Service WSJURWSPROCESSOS

WSMETHOD QTDTOTALPROCESSOS WSSEND cCRECNO WSRECEIVE nQTDTOTALPROCESSOSRESULT WSCLIENT WSJURWSPROCESSOS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<QTDTOTALPROCESSOS xmlns="http://172.16.97.130/">'
cSoap += WSSoapValue("CRECNO", ::cCRECNO, cCRECNO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</QTDTOTALPROCESSOS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.97.130/QTDTOTALPROCESSOS",; 
	"DOCUMENT","http://172.16.97.130/",,"1.031217",; 
	"http://172.16.97.130/wsproc/JURWSPROCESSOS.apw")

::Init()
::nQTDTOTALPROCESSOSRESULT :=  WSAdvValue( oXmlRet,"_QTDTOTALPROCESSOSRESPONSE:_QTDTOTALPROCESSOSRESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STRURETPROCESSO

WSSTRUCT JURWSPROCESSOS_STRURETPROCESSO
	WSDATA   oWSAPROC                  AS JURWSPROCESSOS_ARRAYOFSTRUPROCESSO
	WSDATA   cCSTATUS                  AS string
	WSDATA   lLRET                     AS boolean
	WSDATA   cMSGERRO                  AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT JURWSPROCESSOS_STRURETPROCESSO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT JURWSPROCESSOS_STRURETPROCESSO
Return

WSMETHOD CLONE WSCLIENT JURWSPROCESSOS_STRURETPROCESSO
	Local oClone := JURWSPROCESSOS_STRURETPROCESSO():NEW()
	oClone:oWSAPROC             := IIF(::oWSAPROC = NIL , NIL , ::oWSAPROC:Clone() )
	oClone:cCSTATUS             := ::cCSTATUS
	oClone:lLRET                := ::lLRET
	oClone:cMSGERRO             := ::cMSGERRO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT JURWSPROCESSOS_STRURETPROCESSO
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_APROC","ARRAYOFSTRUPROCESSO",NIL,"Property oWSAPROC as s0:ARRAYOFSTRUPROCESSO on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSAPROC := JURWSPROCESSOS_ARRAYOFSTRUPROCESSO():New()
		::oWSAPROC:SoapRecv(oNode1)
	EndIf
	::cCSTATUS           :=  WSAdvValue( oResponse,"_CSTATUS","string",NIL,"Property cCSTATUS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lLRET              :=  WSAdvValue( oResponse,"_LRET","boolean",NIL,"Property lLRET as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
	::cMSGERRO           :=  WSAdvValue( oResponse,"_MSGERRO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFSTRUPROCESSO

WSSTRUCT JURWSPROCESSOS_ARRAYOFSTRUPROCESSO
	WSDATA   oWSSTRUPROCESSO           AS JURWSPROCESSOS_STRUPROCESSO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT JURWSPROCESSOS_ARRAYOFSTRUPROCESSO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT JURWSPROCESSOS_ARRAYOFSTRUPROCESSO
	::oWSSTRUPROCESSO      := {} // Array Of  JURWSPROCESSOS_STRUPROCESSO():New()
Return

WSMETHOD CLONE WSCLIENT JURWSPROCESSOS_ARRAYOFSTRUPROCESSO
	Local oClone := JURWSPROCESSOS_ARRAYOFSTRUPROCESSO():NEW()
	oClone:oWSSTRUPROCESSO := NIL
	If ::oWSSTRUPROCESSO <> NIL 
		oClone:oWSSTRUPROCESSO := {}
		aEval( ::oWSSTRUPROCESSO , { |x| aadd( oClone:oWSSTRUPROCESSO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT JURWSPROCESSOS_ARRAYOFSTRUPROCESSO
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STRUPROCESSO","STRUPROCESSO",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTRUPROCESSO , JURWSPROCESSOS_STRUPROCESSO():New() )
			::oWSSTRUPROCESSO[len(::oWSSTRUPROCESSO)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STRUPROCESSO

WSSTRUCT JURWSPROCESSOS_STRUPROCESSO
	WSDATA   cADVGPARTECONTRA          AS string
	WSDATA   cADVOGADO                 AS string
	WSDATA   cAREAJURIDICA             AS string
	WSDATA   cCIDADE                   AS string
	WSDATA   cCLIENTE                  AS string
	WSDATA   cCODIGOPROCESSO           AS string
	WSDATA   nCRECNO                   AS integer
	WSDATA   cDESCRICAOCLIENTE         AS string
	WSDATA   cESTADO                   AS string
	WSDATA   cFILIAL                   AS string
	WSDATA   cFORO                     AS string
	WSDATA   cINSTANCIA                AS string
	WSDATA   cLOJA                     AS string
	WSDATA   cNUMEROPROCESSO           AS string
	WSDATA   cPROCESSOORIGEM           AS string
	WSDATA   cTIPOACAO                 AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT JURWSPROCESSOS_STRUPROCESSO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT JURWSPROCESSOS_STRUPROCESSO
Return

WSMETHOD CLONE WSCLIENT JURWSPROCESSOS_STRUPROCESSO
	Local oClone := JURWSPROCESSOS_STRUPROCESSO():NEW()
	oClone:cADVGPARTECONTRA     := ::cADVGPARTECONTRA
	oClone:cADVOGADO            := ::cADVOGADO
	oClone:cAREAJURIDICA        := ::cAREAJURIDICA
	oClone:cCIDADE              := ::cCIDADE
	oClone:cCLIENTE             := ::cCLIENTE
	oClone:cCODIGOPROCESSO      := ::cCODIGOPROCESSO
	oClone:nCRECNO              := ::nCRECNO
	oClone:cDESCRICAOCLIENTE    := ::cDESCRICAOCLIENTE
	oClone:cESTADO              := ::cESTADO
	oClone:cFILIAL              := ::cFILIAL
	oClone:cFORO                := ::cFORO
	oClone:cINSTANCIA           := ::cINSTANCIA
	oClone:cLOJA                := ::cLOJA
	oClone:cNUMEROPROCESSO      := ::cNUMEROPROCESSO
	oClone:cPROCESSOORIGEM      := ::cPROCESSOORIGEM
	oClone:cTIPOACAO            := ::cTIPOACAO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT JURWSPROCESSOS_STRUPROCESSO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cADVGPARTECONTRA   :=  WSAdvValue( oResponse,"_ADVGPARTECONTRA","string",NIL,"Property cADVGPARTECONTRA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cADVOGADO          :=  WSAdvValue( oResponse,"_ADVOGADO","string",NIL,"Property cADVOGADO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cAREAJURIDICA      :=  WSAdvValue( oResponse,"_AREAJURIDICA","string",NIL,"Property cAREAJURIDICA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCIDADE            :=  WSAdvValue( oResponse,"_CIDADE","string",NIL,"Property cCIDADE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCLIENTE           :=  WSAdvValue( oResponse,"_CLIENTE","string",NIL,"Property cCLIENTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCODIGOPROCESSO    :=  WSAdvValue( oResponse,"_CODIGOPROCESSO","string",NIL,"Property cCODIGOPROCESSO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nCRECNO            :=  WSAdvValue( oResponse,"_CRECNO","integer",NIL,"Property nCRECNO as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cDESCRICAOCLIENTE  :=  WSAdvValue( oResponse,"_DESCRICAOCLIENTE","string",NIL,"Property cDESCRICAOCLIENTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cESTADO            :=  WSAdvValue( oResponse,"_ESTADO","string",NIL,"Property cESTADO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cFILIAL            :=  WSAdvValue( oResponse,"_FILIAL","string",NIL,"Property cFILIAL as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cFORO              :=  WSAdvValue( oResponse,"_FORO","string",NIL,"Property cFORO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cINSTANCIA         :=  WSAdvValue( oResponse,"_INSTANCIA","string",NIL,"Property cINSTANCIA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cLOJA              :=  WSAdvValue( oResponse,"_LOJA","string",NIL,"Property cLOJA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNUMEROPROCESSO    :=  WSAdvValue( oResponse,"_NUMEROPROCESSO","string",NIL,"Property cNUMEROPROCESSO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPROCESSOORIGEM    :=  WSAdvValue( oResponse,"_PROCESSOORIGEM","string",NIL,"Property cPROCESSOORIGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTIPOACAO          :=  WSAdvValue( oResponse,"_TIPOACAO","string",NIL,"Property cTIPOACAO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return