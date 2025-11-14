#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://192.168.10.210:8081/WS_SLC03.apw?WSDL
Gerado em        02/26/14 16:26:59
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _GTDOLYV ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWS_SLC03
------------------------------------------------------------------------------- */

WSCLIENT WSWS_SLC03

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD OECOMPLETA

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   n_NNUMOEM                 AS integer
	WSDATA   oWSOECOMPLETARESULT       AS WS_SLC03__XDADOS

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWS_SLC03
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWS_SLC03
	::oWSOECOMPLETARESULT := WS_SLC03__XDADOS():New()
Return

WSMETHOD RESET WSCLIENT WSWS_SLC03
	::n_NNUMOEM          := NIL 
	::oWSOECOMPLETARESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWS_SLC03
Local oClone := WSWS_SLC03():New()
	oClone:_URL          := ::_URL 
	oClone:n_NNUMOEM     := ::n_NNUMOEM
	oClone:oWSOECOMPLETARESULT :=  IIF(::oWSOECOMPLETARESULT = NIL , NIL ,::oWSOECOMPLETARESULT:Clone() )
Return oClone

// WSDL Method OECOMPLETA of Service WSWS_SLC03

WSMETHOD OECOMPLETA WSSEND n_NNUMOEM WSRECEIVE oWSOECOMPLETARESULT WSCLIENT WSWS_SLC03
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<OECOMPLETA xmlns="http://192.168.10.210:8081/">'
cSoap += WSSoapValue("_NNUMOEM", ::n_NNUMOEM, n_NNUMOEM , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</OECOMPLETA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://192.168.10.210:8081/OECOMPLETA",; 
	"DOCUMENT","http://192.168.10.210:8081/",,"1.031217",; 
	"http://192.168.10.210:8081/WS_SLC03.apw")

::Init()
::oWSOECOMPLETARESULT:SoapRecv( WSAdvValue( oXmlRet,"_OECOMPLETARESPONSE:_OECOMPLETARESULT","_XDADOS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure _XDADOS

WSSTRUCT WS_SLC03__XDADOS
	WSDATA   oWSREGSOEIT               AS WS_SLC03_ARRAYOFOEITEM
	WSDATA   oWSREGSOEMB               AS WS_SLC03_ARRAYOFOEMBARQ
	WSDATA   oWSREGSOENF               AS WS_SLC03_ARRAYOFOENOTA
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC03__XDADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC03__XDADOS
Return

WSMETHOD CLONE WSCLIENT WS_SLC03__XDADOS
	Local oClone := WS_SLC03__XDADOS():NEW()
	oClone:oWSREGSOEIT          := IIF(::oWSREGSOEIT = NIL , NIL , ::oWSREGSOEIT:Clone() )
	oClone:oWSREGSOEMB          := IIF(::oWSREGSOEMB = NIL , NIL , ::oWSREGSOEMB:Clone() )
	oClone:oWSREGSOENF          := IIF(::oWSREGSOENF = NIL , NIL , ::oWSREGSOENF:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC03__XDADOS
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_REGSOEIT","ARRAYOFOEITEM",NIL,"Property oWSREGSOEIT as s0:ARRAYOFOEITEM on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSREGSOEIT := WS_SLC03_ARRAYOFOEITEM():New()
		::oWSREGSOEIT:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_REGSOEMB","ARRAYOFOEMBARQ",NIL,"Property oWSREGSOEMB as s0:ARRAYOFOEMBARQ on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSREGSOEMB := WS_SLC03_ARRAYOFOEMBARQ():New()
		::oWSREGSOEMB:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_REGSOENF","ARRAYOFOENOTA",NIL,"Property oWSREGSOENF as s0:ARRAYOFOENOTA on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSREGSOENF := WS_SLC03_ARRAYOFOENOTA():New()
		::oWSREGSOENF:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure ARRAYOFOEITEM

WSSTRUCT WS_SLC03_ARRAYOFOEITEM
	WSDATA   oWSOEITEM                 AS WS_SLC03_OEITEM OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC03_ARRAYOFOEITEM
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC03_ARRAYOFOEITEM
	::oWSOEITEM            := {} // Array Of  WS_SLC03_OEITEM():New()
Return

WSMETHOD CLONE WSCLIENT WS_SLC03_ARRAYOFOEITEM
	Local oClone := WS_SLC03_ARRAYOFOEITEM():NEW()
	oClone:oWSOEITEM := NIL
	If ::oWSOEITEM <> NIL 
		oClone:oWSOEITEM := {}
		aEval( ::oWSOEITEM , { |x| aadd( oClone:oWSOEITEM , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC03_ARRAYOFOEITEM
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_OEITEM","OEITEM",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSOEITEM , WS_SLC03_OEITEM():New() )
			::oWSOEITEM[len(::oWSOEITEM)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFOEMBARQ

WSSTRUCT WS_SLC03_ARRAYOFOEMBARQ
	WSDATA   oWSOEMBARQ                AS WS_SLC03_OEMBARQ OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC03_ARRAYOFOEMBARQ
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC03_ARRAYOFOEMBARQ
	::oWSOEMBARQ           := {} // Array Of  WS_SLC03_OEMBARQ():New()
Return

WSMETHOD CLONE WSCLIENT WS_SLC03_ARRAYOFOEMBARQ
	Local oClone := WS_SLC03_ARRAYOFOEMBARQ():NEW()
	oClone:oWSOEMBARQ := NIL
	If ::oWSOEMBARQ <> NIL 
		oClone:oWSOEMBARQ := {}
		aEval( ::oWSOEMBARQ , { |x| aadd( oClone:oWSOEMBARQ , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC03_ARRAYOFOEMBARQ
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_OEMBARQ","OEMBARQ",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSOEMBARQ , WS_SLC03_OEMBARQ():New() )
			::oWSOEMBARQ[len(::oWSOEMBARQ)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFOENOTA

WSSTRUCT WS_SLC03_ARRAYOFOENOTA
	WSDATA   oWSOENOTA                 AS WS_SLC03_OENOTA OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC03_ARRAYOFOENOTA
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC03_ARRAYOFOENOTA
	::oWSOENOTA            := {} // Array Of  WS_SLC03_OENOTA():New()
Return

WSMETHOD CLONE WSCLIENT WS_SLC03_ARRAYOFOENOTA
	Local oClone := WS_SLC03_ARRAYOFOENOTA():NEW()
	oClone:oWSOENOTA := NIL
	If ::oWSOENOTA <> NIL 
		oClone:oWSOENOTA := {}
		aEval( ::oWSOENOTA , { |x| aadd( oClone:oWSOENOTA , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC03_ARRAYOFOENOTA
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_OENOTA","OENOTA",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSOENOTA , WS_SLC03_OENOTA():New() )
			::oWSOENOTA[len(::oWSOENOTA)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure OEITEM

WSSTRUCT WS_SLC03_OEITEM
	WSDATA   nALTURA                   AS float OPTIONAL
	WSDATA   cCODIGOLOCALEMBARQUE      AS string OPTIONAL
	WSDATA   cCODIGOPRODUTO            AS string OPTIONAL
	WSDATA   nCOMPRIMENTO              AS float OPTIONAL
	WSDATA   cEMBALAGEM                AS string OPTIONAL
	WSDATA   nLARGURA                  AS float OPTIONAL
	WSDATA   cLOCALIZACAOPATIO         AS string OPTIONAL
	WSDATA   cNOMECLIENTE              AS string OPTIONAL
	WSDATA   cNOMEPRODUTO              AS string OPTIONAL
	WSDATA   nNUMEROENTREGA            AS integer
	WSDATA   cNUMEROITEM               AS string OPTIONAL
	WSDATA   cNUMEROLOTE               AS string OPTIONAL
	WSDATA   nNUMEROOE                 AS integer
	WSDATA   nNUMEROVOLUME             AS integer
	WSDATA   cORDEMVENDA               AS string OPTIONAL
	WSDATA   nPESOBRUTO                AS float OPTIONAL
	WSDATA   nPESOLIQUIDO              AS float OPTIONAL
	WSDATA   nQUANTIDADE               AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC03_OEITEM
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC03_OEITEM
Return

WSMETHOD CLONE WSCLIENT WS_SLC03_OEITEM
	Local oClone := WS_SLC03_OEITEM():NEW()
	oClone:nALTURA              := ::nALTURA
	oClone:cCODIGOLOCALEMBARQUE := ::cCODIGOLOCALEMBARQUE
	oClone:cCODIGOPRODUTO       := ::cCODIGOPRODUTO
	oClone:nCOMPRIMENTO         := ::nCOMPRIMENTO
	oClone:cEMBALAGEM           := ::cEMBALAGEM
	oClone:nLARGURA             := ::nLARGURA
	oClone:cLOCALIZACAOPATIO    := ::cLOCALIZACAOPATIO
	oClone:cNOMECLIENTE         := ::cNOMECLIENTE
	oClone:cNOMEPRODUTO         := ::cNOMEPRODUTO
	oClone:nNUMEROENTREGA       := ::nNUMEROENTREGA
	oClone:cNUMEROITEM          := ::cNUMEROITEM
	oClone:cNUMEROLOTE          := ::cNUMEROLOTE
	oClone:nNUMEROOE            := ::nNUMEROOE
	oClone:nNUMEROVOLUME        := ::nNUMEROVOLUME
	oClone:cORDEMVENDA          := ::cORDEMVENDA
	oClone:nPESOBRUTO           := ::nPESOBRUTO
	oClone:nPESOLIQUIDO         := ::nPESOLIQUIDO
	oClone:nQUANTIDADE          := ::nQUANTIDADE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC03_OEITEM
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nALTURA            :=  WSAdvValue( oResponse,"_ALTURA","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cCODIGOLOCALEMBARQUE :=  WSAdvValue( oResponse,"_CODIGOLOCALEMBARQUE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODIGOPRODUTO     :=  WSAdvValue( oResponse,"_CODIGOPRODUTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCOMPRIMENTO       :=  WSAdvValue( oResponse,"_COMPRIMENTO","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cEMBALAGEM         :=  WSAdvValue( oResponse,"_EMBALAGEM","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nLARGURA           :=  WSAdvValue( oResponse,"_LARGURA","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cLOCALIZACAOPATIO  :=  WSAdvValue( oResponse,"_LOCALIZACAOPATIO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNOMECLIENTE       :=  WSAdvValue( oResponse,"_NOMECLIENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNOMEPRODUTO       :=  WSAdvValue( oResponse,"_NOMEPRODUTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nNUMEROENTREGA     :=  WSAdvValue( oResponse,"_NUMEROENTREGA","integer",NIL,"Property nNUMEROENTREGA as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cNUMEROITEM        :=  WSAdvValue( oResponse,"_NUMEROITEM","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNUMEROLOTE        :=  WSAdvValue( oResponse,"_NUMEROLOTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nNUMEROOE          :=  WSAdvValue( oResponse,"_NUMEROOE","integer",NIL,"Property nNUMEROOE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nNUMEROVOLUME      :=  WSAdvValue( oResponse,"_NUMEROVOLUME","integer",NIL,"Property nNUMEROVOLUME as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cORDEMVENDA        :=  WSAdvValue( oResponse,"_ORDEMVENDA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nPESOBRUTO         :=  WSAdvValue( oResponse,"_PESOBRUTO","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nPESOLIQUIDO       :=  WSAdvValue( oResponse,"_PESOLIQUIDO","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nQUANTIDADE        :=  WSAdvValue( oResponse,"_QUANTIDADE","float",NIL,"Property nQUANTIDADE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure OEMBARQ

WSSTRUCT WS_SLC03_OEMBARQ
	WSDATA   cBAIRRODESTESPECIFICO     AS string OPTIONAL
	WSDATA   cBAIRROEMBARCADOR         AS string OPTIONAL
	WSDATA   cCEPDESTESPECIFICO        AS string OPTIONAL
	WSDATA   cCEPEMBARCADOR            AS string OPTIONAL
	WSDATA   cCIDADEDESTESPECIFICO     AS string OPTIONAL
	WSDATA   cCIDADEEMBARCADOR         AS string OPTIONAL
	WSDATA   cCNHMOTORISTA             AS string OPTIONAL
	WSDATA   cCNPJDESTINOESPECIFICO    AS string OPTIONAL
	WSDATA   cCNPJEMBARCADOR           AS string
	WSDATA   cCNPJTRANSPORTADORA       AS string OPTIONAL
	WSDATA   cCODENDERECODESTESPECIFICO AS string OPTIONAL
	WSDATA   cCODENDERECOEMBARCADOR    AS string OPTIONAL
	WSDATA   cCODIGODESTINOESPECIFICO  AS string OPTIONAL
	WSDATA   cCODIGOEMBARCADOR         AS string OPTIONAL
	WSDATA   cCODIGOTIPOVEICULO        AS string OPTIONAL
	WSDATA   cCODIGOTRANSPORTADORA     AS string OPTIONAL
	WSDATA   cCPFMOTORISTA             AS string OPTIONAL
	WSDATA   cDATACANCELAMENTO         AS string OPTIONAL
	WSDATA   cDATACONCLUSAO            AS string OPTIONAL
	WSDATA   cDATACONCLUSAODECLARADA   AS string OPTIONAL
	WSDATA   cDATAEMISSAO              AS string OPTIONAL
	WSDATA   cDATAEMISSAONFS           AS string OPTIONAL
	WSDATA   cDATAPREVISAOEMBARQUE     AS string OPTIONAL
	WSDATA   cDATAVINCULACAO           AS string OPTIONAL
	WSDATA   cDESCRICAOTIPOVEICULO     AS string OPTIONAL
	WSDATA   nEIXOS                    AS integer OPTIONAL
	WSDATA   cESTADODESTESPECIFICO     AS string OPTIONAL
	WSDATA   cESTADOEMBARCADOR         AS string OPTIONAL
	WSDATA   cINDICACAOFROTA           AS string OPTIONAL
	WSDATA   cLOGRADOURODESTESPECIFICO AS string OPTIONAL
	WSDATA   cLOGRADOUROEMBARCADOR     AS string OPTIONAL
	WSDATA   cNOMEDESTINOESPECIFICO    AS string OPTIONAL
	WSDATA   cNOMEEMBARCADOR           AS string
	WSDATA   cNOMEMOTORISTA            AS string OPTIONAL
	WSDATA   cNOMETRANSPORTADORA       AS string OPTIONAL
	WSDATA   nNUMEROOE                 AS integer
	WSDATA   cNUMLOGRADOURODESTESPECIFICO AS string OPTIONAL
	WSDATA   cNUMLOGRADOUROEMBARCADOR  AS string OPTIONAL
	WSDATA   cOBSPROGRAMAO             AS string OPTIONAL
	WSDATA   cOBSTRANSPORTE            AS string OPTIONAL
	WSDATA   nPESOBRUTO                AS float OPTIONAL
	WSDATA   nPESOLIQUIDO              AS float OPTIONAL
	WSDATA   cPLACACAVALO              AS string OPTIONAL
	WSDATA   cPLACASCARRETA            AS string OPTIONAL
	WSDATA   cRGMOTORISTA              AS string OPTIONAL
	WSDATA   cTIPOLOGRADOURODESTESPECIFICO AS string OPTIONAL
	WSDATA   cTIPOLOGRADOUROEMBARCADOR AS string OPTIONAL
	WSDATA   cTIPOOE                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC03_OEMBARQ
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC03_OEMBARQ
Return

WSMETHOD CLONE WSCLIENT WS_SLC03_OEMBARQ
	Local oClone := WS_SLC03_OEMBARQ():NEW()
	oClone:cBAIRRODESTESPECIFICO := ::cBAIRRODESTESPECIFICO
	oClone:cBAIRROEMBARCADOR    := ::cBAIRROEMBARCADOR
	oClone:cCEPDESTESPECIFICO   := ::cCEPDESTESPECIFICO
	oClone:cCEPEMBARCADOR       := ::cCEPEMBARCADOR
	oClone:cCIDADEDESTESPECIFICO := ::cCIDADEDESTESPECIFICO
	oClone:cCIDADEEMBARCADOR    := ::cCIDADEEMBARCADOR
	oClone:cCNHMOTORISTA        := ::cCNHMOTORISTA
	oClone:cCNPJDESTINOESPECIFICO := ::cCNPJDESTINOESPECIFICO
	oClone:cCNPJEMBARCADOR      := ::cCNPJEMBARCADOR
	oClone:cCNPJTRANSPORTADORA  := ::cCNPJTRANSPORTADORA
	oClone:cCODENDERECODESTESPECIFICO := ::cCODENDERECODESTESPECIFICO
	oClone:cCODENDERECOEMBARCADOR := ::cCODENDERECOEMBARCADOR
	oClone:cCODIGODESTINOESPECIFICO := ::cCODIGODESTINOESPECIFICO
	oClone:cCODIGOEMBARCADOR    := ::cCODIGOEMBARCADOR
	oClone:cCODIGOTIPOVEICULO   := ::cCODIGOTIPOVEICULO
	oClone:cCODIGOTRANSPORTADORA := ::cCODIGOTRANSPORTADORA
	oClone:cCPFMOTORISTA        := ::cCPFMOTORISTA
	oClone:cDATACANCELAMENTO    := ::cDATACANCELAMENTO
	oClone:cDATACONCLUSAO       := ::cDATACONCLUSAO
	oClone:cDATACONCLUSAODECLARADA := ::cDATACONCLUSAODECLARADA
	oClone:cDATAEMISSAO         := ::cDATAEMISSAO
	oClone:cDATAEMISSAONFS      := ::cDATAEMISSAONFS
	oClone:cDATAPREVISAOEMBARQUE := ::cDATAPREVISAOEMBARQUE
	oClone:cDATAVINCULACAO      := ::cDATAVINCULACAO
	oClone:cDESCRICAOTIPOVEICULO := ::cDESCRICAOTIPOVEICULO
	oClone:nEIXOS               := ::nEIXOS
	oClone:cESTADODESTESPECIFICO := ::cESTADODESTESPECIFICO
	oClone:cESTADOEMBARCADOR    := ::cESTADOEMBARCADOR
	oClone:cINDICACAOFROTA      := ::cINDICACAOFROTA
	oClone:cLOGRADOURODESTESPECIFICO := ::cLOGRADOURODESTESPECIFICO
	oClone:cLOGRADOUROEMBARCADOR := ::cLOGRADOUROEMBARCADOR
	oClone:cNOMEDESTINOESPECIFICO := ::cNOMEDESTINOESPECIFICO
	oClone:cNOMEEMBARCADOR      := ::cNOMEEMBARCADOR
	oClone:cNOMEMOTORISTA       := ::cNOMEMOTORISTA
	oClone:cNOMETRANSPORTADORA  := ::cNOMETRANSPORTADORA
	oClone:nNUMEROOE            := ::nNUMEROOE
	oClone:cNUMLOGRADOURODESTESPECIFICO := ::cNUMLOGRADOURODESTESPECIFICO
	oClone:cNUMLOGRADOUROEMBARCADOR := ::cNUMLOGRADOUROEMBARCADOR
	oClone:cOBSPROGRAMAO        := ::cOBSPROGRAMAO
	oClone:cOBSTRANSPORTE       := ::cOBSTRANSPORTE
	oClone:nPESOBRUTO           := ::nPESOBRUTO
	oClone:nPESOLIQUIDO         := ::nPESOLIQUIDO
	oClone:cPLACACAVALO         := ::cPLACACAVALO
	oClone:cPLACASCARRETA       := ::cPLACASCARRETA
	oClone:cRGMOTORISTA         := ::cRGMOTORISTA
	oClone:cTIPOLOGRADOURODESTESPECIFICO := ::cTIPOLOGRADOURODESTESPECIFICO
	oClone:cTIPOLOGRADOUROEMBARCADOR := ::cTIPOLOGRADOUROEMBARCADOR
	oClone:cTIPOOE              := ::cTIPOOE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC03_OEMBARQ
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cBAIRRODESTESPECIFICO :=  WSAdvValue( oResponse,"_BAIRRODESTESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cBAIRROEMBARCADOR  :=  WSAdvValue( oResponse,"_BAIRROEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCEPDESTESPECIFICO :=  WSAdvValue( oResponse,"_CEPDESTESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCEPEMBARCADOR     :=  WSAdvValue( oResponse,"_CEPEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCIDADEDESTESPECIFICO :=  WSAdvValue( oResponse,"_CIDADEDESTESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCIDADEEMBARCADOR  :=  WSAdvValue( oResponse,"_CIDADEEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCNHMOTORISTA      :=  WSAdvValue( oResponse,"_CNHMOTORISTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCNPJDESTINOESPECIFICO :=  WSAdvValue( oResponse,"_CNPJDESTINOESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCNPJEMBARCADOR    :=  WSAdvValue( oResponse,"_CNPJEMBARCADOR","string",NIL,"Property cCNPJEMBARCADOR as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCNPJTRANSPORTADORA :=  WSAdvValue( oResponse,"_CNPJTRANSPORTADORA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODENDERECODESTESPECIFICO :=  WSAdvValue( oResponse,"_CODENDERECODESTESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODENDERECOEMBARCADOR :=  WSAdvValue( oResponse,"_CODENDERECOEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODIGODESTINOESPECIFICO :=  WSAdvValue( oResponse,"_CODIGODESTINOESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODIGOEMBARCADOR  :=  WSAdvValue( oResponse,"_CODIGOEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODIGOTIPOVEICULO :=  WSAdvValue( oResponse,"_CODIGOTIPOVEICULO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODIGOTRANSPORTADORA :=  WSAdvValue( oResponse,"_CODIGOTRANSPORTADORA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCPFMOTORISTA      :=  WSAdvValue( oResponse,"_CPFMOTORISTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATACANCELAMENTO  :=  WSAdvValue( oResponse,"_DATACANCELAMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATACONCLUSAO     :=  WSAdvValue( oResponse,"_DATACONCLUSAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATACONCLUSAODECLARADA :=  WSAdvValue( oResponse,"_DATACONCLUSAODECLARADA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATAEMISSAO       :=  WSAdvValue( oResponse,"_DATAEMISSAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATAEMISSAONFS    :=  WSAdvValue( oResponse,"_DATAEMISSAONFS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATAPREVISAOEMBARQUE :=  WSAdvValue( oResponse,"_DATAPREVISAOEMBARQUE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATAVINCULACAO    :=  WSAdvValue( oResponse,"_DATAVINCULACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDESCRICAOTIPOVEICULO :=  WSAdvValue( oResponse,"_DESCRICAOTIPOVEICULO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nEIXOS             :=  WSAdvValue( oResponse,"_EIXOS","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cESTADODESTESPECIFICO :=  WSAdvValue( oResponse,"_ESTADODESTESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cESTADOEMBARCADOR  :=  WSAdvValue( oResponse,"_ESTADOEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cINDICACAOFROTA    :=  WSAdvValue( oResponse,"_INDICACAOFROTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLOGRADOURODESTESPECIFICO :=  WSAdvValue( oResponse,"_LOGRADOURODESTESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLOGRADOUROEMBARCADOR :=  WSAdvValue( oResponse,"_LOGRADOUROEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNOMEDESTINOESPECIFICO :=  WSAdvValue( oResponse,"_NOMEDESTINOESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNOMEEMBARCADOR    :=  WSAdvValue( oResponse,"_NOMEEMBARCADOR","string",NIL,"Property cNOMEEMBARCADOR as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNOMEMOTORISTA     :=  WSAdvValue( oResponse,"_NOMEMOTORISTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNOMETRANSPORTADORA :=  WSAdvValue( oResponse,"_NOMETRANSPORTADORA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nNUMEROOE          :=  WSAdvValue( oResponse,"_NUMEROOE","integer",NIL,"Property nNUMEROOE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cNUMLOGRADOURODESTESPECIFICO :=  WSAdvValue( oResponse,"_NUMLOGRADOURODESTESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNUMLOGRADOUROEMBARCADOR :=  WSAdvValue( oResponse,"_NUMLOGRADOUROEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cOBSPROGRAMAO      :=  WSAdvValue( oResponse,"_OBSPROGRAMAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cOBSTRANSPORTE     :=  WSAdvValue( oResponse,"_OBSTRANSPORTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nPESOBRUTO         :=  WSAdvValue( oResponse,"_PESOBRUTO","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nPESOLIQUIDO       :=  WSAdvValue( oResponse,"_PESOLIQUIDO","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cPLACACAVALO       :=  WSAdvValue( oResponse,"_PLACACAVALO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPLACASCARRETA     :=  WSAdvValue( oResponse,"_PLACASCARRETA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cRGMOTORISTA       :=  WSAdvValue( oResponse,"_RGMOTORISTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTIPOLOGRADOURODESTESPECIFICO :=  WSAdvValue( oResponse,"_TIPOLOGRADOURODESTESPECIFICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTIPOLOGRADOUROEMBARCADOR :=  WSAdvValue( oResponse,"_TIPOLOGRADOUROEMBARCADOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTIPOOE            :=  WSAdvValue( oResponse,"_TIPOOE","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure OENOTA

WSSTRUCT WS_SLC03_OENOTA
	WSDATA   nALTURA                   AS float OPTIONAL
	WSDATA   cBAIRRORECEBEDOR          AS string OPTIONAL
	WSDATA   cCENTROEMISSOR            AS string OPTIONAL
	WSDATA   cCEPRECEBEDOR             AS string OPTIONAL
	WSDATA   cCIDADERECEBEDOR          AS string OPTIONAL
	WSDATA   cCNPJRECEBEDOR            AS string OPTIONAL
	WSDATA   cCODENDERECORECEBEDOR     AS string OPTIONAL
	WSDATA   cCODIGORECEBEDOR          AS string OPTIONAL
	WSDATA   nCOMPRIMENTO              AS float OPTIONAL
	WSDATA   cCONDICAOVENDA            AS string OPTIONAL
	WSDATA   cDATAEMISSAO              AS string
	WSDATA   nEIXOS                    AS integer OPTIONAL
	WSDATA   cESTADORECEBEDOR          AS string OPTIONAL
	WSDATA   nLARGURA                  AS float OPTIONAL
	WSDATA   cLOCALEMISSAO             AS string OPTIONAL
	WSDATA   cLOGRADOURORECEBEDOR      AS string OPTIONAL
	WSDATA   cNF                       AS string
	WSDATA   cNOMERECEBEDOR            AS string OPTIONAL
	WSDATA   nNUMEROOE                 AS integer
	WSDATA   cNUMLOGRADOURORECEBEDOR   AS string OPTIONAL
	WSDATA   nNUMREMESSA               AS integer OPTIONAL
	WSDATA   nPESOBRUTO                AS float OPTIONAL
	WSDATA   cPLACA1                   AS string OPTIONAL
	WSDATA   cPLACA2                   AS string OPTIONAL
	WSDATA   nQUANTIDADE               AS float OPTIONAL
	WSDATA   cSERIE                    AS string
	WSDATA   cTIPOLOGRADOURORECEBEDOR  AS string OPTIONAL
	WSDATA   nVALOR                    AS float OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WS_SLC03_OENOTA
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WS_SLC03_OENOTA
Return

WSMETHOD CLONE WSCLIENT WS_SLC03_OENOTA
	Local oClone := WS_SLC03_OENOTA():NEW()
	oClone:nALTURA              := ::nALTURA
	oClone:cBAIRRORECEBEDOR     := ::cBAIRRORECEBEDOR
	oClone:cCENTROEMISSOR       := ::cCENTROEMISSOR
	oClone:cCEPRECEBEDOR        := ::cCEPRECEBEDOR
	oClone:cCIDADERECEBEDOR     := ::cCIDADERECEBEDOR
	oClone:cCNPJRECEBEDOR       := ::cCNPJRECEBEDOR
	oClone:cCODENDERECORECEBEDOR := ::cCODENDERECORECEBEDOR
	oClone:cCODIGORECEBEDOR     := ::cCODIGORECEBEDOR
	oClone:nCOMPRIMENTO         := ::nCOMPRIMENTO
	oClone:cCONDICAOVENDA       := ::cCONDICAOVENDA
	oClone:cDATAEMISSAO         := ::cDATAEMISSAO
	oClone:nEIXOS               := ::nEIXOS
	oClone:cESTADORECEBEDOR     := ::cESTADORECEBEDOR
	oClone:nLARGURA             := ::nLARGURA
	oClone:cLOCALEMISSAO        := ::cLOCALEMISSAO
	oClone:cLOGRADOURORECEBEDOR := ::cLOGRADOURORECEBEDOR
	oClone:cNF                  := ::cNF
	oClone:cNOMERECEBEDOR       := ::cNOMERECEBEDOR
	oClone:nNUMEROOE            := ::nNUMEROOE
	oClone:cNUMLOGRADOURORECEBEDOR := ::cNUMLOGRADOURORECEBEDOR
	oClone:nNUMREMESSA          := ::nNUMREMESSA
	oClone:nPESOBRUTO           := ::nPESOBRUTO
	oClone:cPLACA1              := ::cPLACA1
	oClone:cPLACA2              := ::cPLACA2
	oClone:nQUANTIDADE          := ::nQUANTIDADE
	oClone:cSERIE               := ::cSERIE
	oClone:cTIPOLOGRADOURORECEBEDOR := ::cTIPOLOGRADOURORECEBEDOR
	oClone:nVALOR               := ::nVALOR
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WS_SLC03_OENOTA
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nALTURA            :=  WSAdvValue( oResponse,"_ALTURA","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cBAIRRORECEBEDOR   :=  WSAdvValue( oResponse,"_BAIRRORECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCENTROEMISSOR     :=  WSAdvValue( oResponse,"_CENTROEMISSOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCEPRECEBEDOR      :=  WSAdvValue( oResponse,"_CEPRECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCIDADERECEBEDOR   :=  WSAdvValue( oResponse,"_CIDADERECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCNPJRECEBEDOR     :=  WSAdvValue( oResponse,"_CNPJRECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODENDERECORECEBEDOR :=  WSAdvValue( oResponse,"_CODENDERECORECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODIGORECEBEDOR   :=  WSAdvValue( oResponse,"_CODIGORECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCOMPRIMENTO       :=  WSAdvValue( oResponse,"_COMPRIMENTO","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cCONDICAOVENDA     :=  WSAdvValue( oResponse,"_CONDICAOVENDA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDATAEMISSAO       :=  WSAdvValue( oResponse,"_DATAEMISSAO","string",NIL,"Property cDATAEMISSAO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nEIXOS             :=  WSAdvValue( oResponse,"_EIXOS","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cESTADORECEBEDOR   :=  WSAdvValue( oResponse,"_ESTADORECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nLARGURA           :=  WSAdvValue( oResponse,"_LARGURA","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cLOCALEMISSAO      :=  WSAdvValue( oResponse,"_LOCALEMISSAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cLOGRADOURORECEBEDOR :=  WSAdvValue( oResponse,"_LOGRADOURORECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNF                :=  WSAdvValue( oResponse,"_NF","string",NIL,"Property cNF as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNOMERECEBEDOR     :=  WSAdvValue( oResponse,"_NOMERECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nNUMEROOE          :=  WSAdvValue( oResponse,"_NUMEROOE","integer",NIL,"Property nNUMEROOE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cNUMLOGRADOURORECEBEDOR :=  WSAdvValue( oResponse,"_NUMLOGRADOURORECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nNUMREMESSA        :=  WSAdvValue( oResponse,"_NUMREMESSA","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::nPESOBRUTO         :=  WSAdvValue( oResponse,"_PESOBRUTO","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cPLACA1            :=  WSAdvValue( oResponse,"_PLACA1","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPLACA2            :=  WSAdvValue( oResponse,"_PLACA2","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nQUANTIDADE        :=  WSAdvValue( oResponse,"_QUANTIDADE","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cSERIE             :=  WSAdvValue( oResponse,"_SERIE","string",NIL,"Property cSERIE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTIPOLOGRADOURORECEBEDOR :=  WSAdvValue( oResponse,"_TIPOLOGRADOURORECEBEDOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nVALOR             :=  WSAdvValue( oResponse,"_VALOR","float",NIL,NIL,NIL,"N",NIL,NIL) 
Return


