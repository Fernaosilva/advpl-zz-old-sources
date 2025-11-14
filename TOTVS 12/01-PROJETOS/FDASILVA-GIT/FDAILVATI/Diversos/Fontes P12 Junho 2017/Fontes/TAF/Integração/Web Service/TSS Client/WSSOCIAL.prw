#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    MV_TAFSURL + "?WSDL"
Gerado em        01/05/16 15:09:12
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function WSSOCIAL ; Return  // "dummy" function - Internal Use 

/* --------------------------------------------------------------------------------
WSDL Service WSTSSWSSOCIAL
------------------------------------------------------------------------------- */

WSCLIENT WSTSSWSSOCIAL

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CONSULTARDOCUMENTOS
	WSMETHOD ENVIARDOCUMENTOS

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSENTCONSDADOS           AS TSSWSSOCIAL_ENTCONSDADOS
	WSDATA   oWSCONSULTARDOCUMENTOSRESULT AS TSSWSSOCIAL_SAIDACONSDADOS
	WSDATA   oWSENTENVDADOS            AS TSSWSSOCIAL_ENTENVDADOS
	WSDATA   oWSENVIARDOCUMENTOSRESULT AS TSSWSSOCIAL_SAIDAENVDADOS

	// Estruturas mantidas por compatibilidade - NÃO USAR
	//WSDATA   oWSENTCONSDADOS           AS TSSWSSOCIAL_ENTCONSDADOS
	//WSDATA   oWSENTENVDADOS            AS TSSWSSOCIAL_ENTENVDADOS

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSTSSWSSOCIAL
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20150908] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSTSSWSSOCIAL
	::oWSENTCONSDADOS    := TSSWSSOCIAL_ENTCONSDADOS():New()
	::oWSCONSULTARDOCUMENTOSRESULT := TSSWSSOCIAL_SAIDACONSDADOS():New()
	::oWSENTENVDADOS     := TSSWSSOCIAL_ENTENVDADOS():New()
	::oWSENVIARDOCUMENTOSRESULT := TSSWSSOCIAL_SAIDAENVDADOS():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSENTCONSDADOS    := ::oWSENTCONSDADOS
	::oWSENTENVDADOS     := ::oWSENTENVDADOS
Return

WSMETHOD RESET WSCLIENT WSTSSWSSOCIAL
	::oWSENTCONSDADOS    := NIL 
	::oWSCONSULTARDOCUMENTOSRESULT := NIL 
	::oWSENTENVDADOS     := NIL 
	::oWSENVIARDOCUMENTOSRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSENTCONSDADOS    := NIL
	::oWSENTENVDADOS     := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSTSSWSSOCIAL
Local oClone := WSTSSWSSOCIAL():New()
	oClone:_URL          := ::_URL 
	oClone:oWSENTCONSDADOS :=  IIF(::oWSENTCONSDADOS = NIL , NIL ,::oWSENTCONSDADOS:Clone() )
	oClone:oWSCONSULTARDOCUMENTOSRESULT :=  IIF(::oWSCONSULTARDOCUMENTOSRESULT = NIL , NIL ,::oWSCONSULTARDOCUMENTOSRESULT:Clone() )
	oClone:oWSENTENVDADOS :=  IIF(::oWSENTENVDADOS = NIL , NIL ,::oWSENTENVDADOS:Clone() )
	oClone:oWSENVIARDOCUMENTOSRESULT :=  IIF(::oWSENVIARDOCUMENTOSRESULT = NIL , NIL ,::oWSENVIARDOCUMENTOSRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSENTCONSDADOS := oClone:oWSENTCONSDADOS
	oClone:oWSENTENVDADOS := oClone:oWSENTENVDADOS
Return oClone

// WSDL Method CONSULTARDOCUMENTOS of Service WSTSSWSSOCIAL

WSMETHOD CONSULTARDOCUMENTOS WSSEND oWSENTCONSDADOS WSRECEIVE oWSCONSULTARDOCUMENTOSRESULT WSCLIENT WSTSSWSSOCIAL
Local cSoap 	:= "" , oXmlRet
Local cUrl		:= GetMv("MV_TAFSURL")

If !("TSSWSSOCIAL.APW" # Upper(cUrl)) 
	If Substr(cUrl,(Len(cUrl)),1) $ "/"
		cUrl += "/"
	EndIf
	cUrl += "TSSWSSOCIAL.apw"
EndIf	

BEGIN WSMETHOD



cSoap += '<CONSULTARDOCUMENTOS xmlns="http://webservices.totvs.com.br/tsswssocial.apw">'
cSoap += WSSoapValue("ENTCONSDADOS", ::oWSENTCONSDADOS, oWSENTCONSDADOS , "ENTCONSDADOS", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CONSULTARDOCUMENTOS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/tsswssocial.apw/CONSULTARDOCUMENTOS",; 
	"DOCUMENT","http://webservices.totvs.com.br/tsswssocial.apw",,"1.031217",; 
	cUrl)

::Init()
::oWSCONSULTARDOCUMENTOSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_CONSULTARDOCUMENTOSRESPONSE:_CONSULTARDOCUMENTOSRESULT","SAIDACONSDADOS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ENVIARDOCUMENTOS of Service WSTSSWSSOCIAL

WSMETHOD ENVIARDOCUMENTOS WSSEND oWSENTENVDADOS WSRECEIVE oWSENVIARDOCUMENTOSRESULT WSCLIENT WSTSSWSSOCIAL
Local cSoap := "" , oXmlRet
Local cUrl		:= GetMv("MV_TAFSURL")

If !("TSSWSSOCIAL.APW" $ Upper(cUrl)) 
	If Substr(cUrl,(Len(cUrl)),1) # "/"
		cUrl += "/"
	EndIf
	cUrl += "TSSWSSOCIAL.apw"
EndIf	

BEGIN WSMETHOD

cSoap += '<ENVIARDOCUMENTOS xmlns="http://webservices.totvs.com.br/tsswssocial.apw">'
cSoap += WSSoapValue("ENTENVDADOS", ::oWSENTENVDADOS, oWSENTENVDADOS , "ENTENVDADOS", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ENVIARDOCUMENTOS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/tsswssocial.apw/ENVIARDOCUMENTOS",; 
	"DOCUMENT","http://webservices.totvs.com.br/tsswssocial.apw",,"1.031217",; 
	cUrl)

::Init()
::oWSENVIARDOCUMENTOSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_ENVIARDOCUMENTOSRESPONSE:_ENVIARDOCUMENTOSRESULT","SAIDAENVDADOS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ENTCONSDADOS

WSSTRUCT TSSWSSOCIAL_ENTCONSDADOS
	WSDATA   cAMBIENTE                 AS string
	WSDATA   oWSENTCONSDOCS            AS TSSWSSOCIAL_ARRAYOFENTCONSDOC
	WSDATA   cID_ENT                   AS string
	WSDATA   cUSERTOKEN                AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_ENTCONSDADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_ENTCONSDADOS
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_ENTCONSDADOS
	Local oClone := TSSWSSOCIAL_ENTCONSDADOS():NEW()
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:oWSENTCONSDOCS       := IIF(::oWSENTCONSDOCS = NIL , NIL , ::oWSENTCONSDOCS:Clone() )
	oClone:cID_ENT              := ::cID_ENT
	oClone:cUSERTOKEN           := ::cUSERTOKEN
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSSWSSOCIAL_ENTCONSDADOS
	Local cSoap := ""
	cSoap += WSSoapValue("AMBIENTE", ::cAMBIENTE, ::cAMBIENTE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ENTCONSDOCS", ::oWSENTCONSDOCS, ::oWSENTCONSDOCS , "ARRAYOFENTCONSDOC", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_ENT", ::cID_ENT, ::cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, ::cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure SAIDACONSDADOS

WSSTRUCT TSSWSSOCIAL_SAIDACONSDADOS
	WSDATA   cAMBIENTE                 AS string
	WSDATA   cID_ENT                   AS string
	WSDATA   oWSSAIDACONSDOCS          AS TSSWSSOCIAL_ARRAYOFSAIDACONSDOC OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_SAIDACONSDADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_SAIDACONSDADOS
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_SAIDACONSDADOS
	Local oClone := TSSWSSOCIAL_SAIDACONSDADOS():NEW()
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:cID_ENT              := ::cID_ENT
	oClone:oWSSAIDACONSDOCS     := IIF(::oWSSAIDACONSDOCS = NIL , NIL , ::oWSSAIDACONSDOCS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSWSSOCIAL_SAIDACONSDADOS
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","string",NIL,"Property cAMBIENTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_ENT            :=  WSAdvValue( oResponse,"_ID_ENT","string",NIL,"Property cID_ENT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode3 :=  WSAdvValue( oResponse,"_SAIDACONSDOCS","ARRAYOFSAIDACONSDOC",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSSAIDACONSDOCS := TSSWSSOCIAL_ARRAYOFSAIDACONSDOC():New()
		::oWSSAIDACONSDOCS:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure ENTENVDADOS

WSSTRUCT TSSWSSOCIAL_ENTENVDADOS
	WSDATA   cAMBIENTE                 AS string
	WSDATA   oWSENTENVDOCS             AS TSSWSSOCIAL_ARRAYOFENTENVDOC
	WSDATA   cID_ENT                   AS string
	WSDATA   cUSERTOKEN                AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_ENTENVDADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_ENTENVDADOS
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_ENTENVDADOS
	Local oClone := TSSWSSOCIAL_ENTENVDADOS():NEW()
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:oWSENTENVDOCS        := IIF(::oWSENTENVDOCS = NIL , NIL , ::oWSENTENVDOCS:Clone() )
	oClone:cID_ENT              := ::cID_ENT
	oClone:cUSERTOKEN           := ::cUSERTOKEN
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSSWSSOCIAL_ENTENVDADOS
	Local cSoap := ""
	cSoap += WSSoapValue("AMBIENTE", ::cAMBIENTE, ::cAMBIENTE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ENTENVDOCS", ::oWSENTENVDOCS, ::oWSENTENVDOCS , "ARRAYOFENTENVDOC", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_ENT", ::cID_ENT, ::cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, ::cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure SAIDAENVDADOS

WSSTRUCT TSSWSSOCIAL_SAIDAENVDADOS
	WSDATA   cAMBIENTE                 AS string
	WSDATA   cID_ENT                   AS string
	WSDATA   oWSSAIDAENVDOCS           AS TSSWSSOCIAL_ARRAYOFSAIDAENVDOC OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_SAIDAENVDADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_SAIDAENVDADOS
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_SAIDAENVDADOS
	Local oClone := TSSWSSOCIAL_SAIDAENVDADOS():NEW()
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:cID_ENT              := ::cID_ENT
	oClone:oWSSAIDAENVDOCS      := IIF(::oWSSAIDAENVDOCS = NIL , NIL , ::oWSSAIDAENVDOCS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSWSSOCIAL_SAIDAENVDADOS
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","string",NIL,"Property cAMBIENTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_ENT            :=  WSAdvValue( oResponse,"_ID_ENT","string",NIL,"Property cID_ENT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode3 :=  WSAdvValue( oResponse,"_SAIDAENVDOCS","ARRAYOFSAIDAENVDOC",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSSAIDAENVDOCS := TSSWSSOCIAL_ARRAYOFSAIDAENVDOC():New()
		::oWSSAIDAENVDOCS:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure ARRAYOFENTCONSDOC

WSSTRUCT TSSWSSOCIAL_ARRAYOFENTCONSDOC
	WSDATA   oWSENTCONSDOC             AS TSSWSSOCIAL_ENTCONSDOC OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_ARRAYOFENTCONSDOC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_ARRAYOFENTCONSDOC
	::oWSENTCONSDOC        := {} // Array Of  TSSWSSOCIAL_ENTCONSDOC():New()
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_ARRAYOFENTCONSDOC
	Local oClone := TSSWSSOCIAL_ARRAYOFENTCONSDOC():NEW()
	oClone:oWSENTCONSDOC := NIL
	If ::oWSENTCONSDOC <> NIL 
		oClone:oWSENTCONSDOC := {}
		aEval( ::oWSENTCONSDOC , { |x| aadd( oClone:oWSENTCONSDOC , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSSWSSOCIAL_ARRAYOFENTCONSDOC
	Local cSoap := ""
	aEval( ::oWSENTCONSDOC , {|x| cSoap := cSoap  +  WSSoapValue("ENTCONSDOC", x , x , "ENTCONSDOC", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ARRAYOFSAIDACONSDOC

WSSTRUCT TSSWSSOCIAL_ARRAYOFSAIDACONSDOC
	WSDATA   oWSSAIDACONSDOC           AS TSSWSSOCIAL_SAIDACONSDOC OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_ARRAYOFSAIDACONSDOC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_ARRAYOFSAIDACONSDOC
	::oWSSAIDACONSDOC      := {} // Array Of  TSSWSSOCIAL_SAIDACONSDOC():New()
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_ARRAYOFSAIDACONSDOC
	Local oClone := TSSWSSOCIAL_ARRAYOFSAIDACONSDOC():NEW()
	oClone:oWSSAIDACONSDOC := NIL
	If ::oWSSAIDACONSDOC <> NIL 
		oClone:oWSSAIDACONSDOC := {}
		aEval( ::oWSSAIDACONSDOC , { |x| aadd( oClone:oWSSAIDACONSDOC , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSWSSOCIAL_ARRAYOFSAIDACONSDOC
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_SAIDACONSDOC","SAIDACONSDOC",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSAIDACONSDOC , TSSWSSOCIAL_SAIDACONSDOC():New() )
			::oWSSAIDACONSDOC[len(::oWSSAIDACONSDOC)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFENTENVDOC

WSSTRUCT TSSWSSOCIAL_ARRAYOFENTENVDOC
	WSDATA   oWSENTENVDOC              AS TSSWSSOCIAL_ENTENVDOC OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_ARRAYOFENTENVDOC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_ARRAYOFENTENVDOC
	::oWSENTENVDOC         := {} // Array Of  TSSWSSOCIAL_ENTENVDOC():New()
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_ARRAYOFENTENVDOC
	Local oClone := TSSWSSOCIAL_ARRAYOFENTENVDOC():NEW()
	oClone:oWSENTENVDOC := NIL
	If ::oWSENTENVDOC <> NIL 
		oClone:oWSENTENVDOC := {}
		aEval( ::oWSENTENVDOC , { |x| aadd( oClone:oWSENTENVDOC , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSSWSSOCIAL_ARRAYOFENTENVDOC
	Local cSoap := ""
	aEval( ::oWSENTENVDOC , {|x| cSoap := cSoap  +  WSSoapValue("ENTENVDOC", x , x , "ENTENVDOC", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ARRAYOFSAIDAENVDOC

WSSTRUCT TSSWSSOCIAL_ARRAYOFSAIDAENVDOC
	WSDATA   oWSSAIDAENVDOC            AS TSSWSSOCIAL_SAIDAENVDOC OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_ARRAYOFSAIDAENVDOC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_ARRAYOFSAIDAENVDOC
	::oWSSAIDAENVDOC       := {} // Array Of  TSSWSSOCIAL_SAIDAENVDOC():New()
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_ARRAYOFSAIDAENVDOC
	Local oClone := TSSWSSOCIAL_ARRAYOFSAIDAENVDOC():NEW()
	oClone:oWSSAIDAENVDOC := NIL
	If ::oWSSAIDAENVDOC <> NIL 
		oClone:oWSSAIDAENVDOC := {}
		aEval( ::oWSSAIDAENVDOC , { |x| aadd( oClone:oWSSAIDAENVDOC , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSWSSOCIAL_ARRAYOFSAIDAENVDOC
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_SAIDAENVDOC","SAIDAENVDOC",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSAIDAENVDOC , TSSWSSOCIAL_SAIDAENVDOC():New() )
			::oWSSAIDAENVDOC[len(::oWSSAIDAENVDOC)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ENTCONSDOC

WSSTRUCT TSSWSSOCIAL_ENTCONSDOC
	WSDATA   cCODIGO                   AS string
	WSDATA   cID                       AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_ENTCONSDOC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_ENTCONSDOC
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_ENTCONSDOC
	Local oClone := TSSWSSOCIAL_ENTCONSDOC():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:cID                  := ::cID
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSSWSSOCIAL_ENTCONSDOC
	Local cSoap := ""
	cSoap += WSSoapValue("CODIGO", ::cCODIGO, ::cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID", ::cID, ::cID , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure SAIDACONSDOC

WSSTRUCT TSSWSSOCIAL_SAIDACONSDOC
	WSDATA   cAGENTE                   AS string OPTIONAL
	WSDATA   cAMBIENTE                 AS string OPTIONAL
	WSDATA   cCHAVE                    AS string OPTIONAL
	WSDATA   cCODIGO                   AS string
	WSDATA   cCODRECEITA               AS string OPTIONAL
	WSDATA   cDETSTATUS                AS string OPTIONAL
	WSDATA   cDHPROCESSA               AS string OPTIONAL
	WSDATA   cDHRECEPCAO               AS string OPTIONAL
	WSDATA   cDSCRECEITA               AS string OPTIONAL
	WSDATA   dDTENTRADA                AS date OPTIONAL
	WSDATA   dDTTRANS                  AS date OPTIONAL
	WSDATA   cENTIDADE                 AS string
	WSDATA   cHRENTRADA                AS string OPTIONAL
	WSDATA   cHRTRANS                  AS string OPTIONAL
	WSDATA   cID                       AS string
	WSDATA   cLOTE                     AS string OPTIONAL
	WSDATA   cPROTOCOLO                AS string OPTIONAL
	WSDATA   cRECIBO                   AS string OPTIONAL
	WSDATA   cSTATUS                   AS string
	WSDATA   lSUCESSO                  AS boolean
	WSDATA   cVERSAO                   AS string OPTIONAL
	WSDATA   cXMLERRORET               AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_SAIDACONSDOC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_SAIDACONSDOC
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_SAIDACONSDOC
	Local oClone := TSSWSSOCIAL_SAIDACONSDOC():NEW()
	oClone:cAGENTE              := ::cAGENTE
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:cCHAVE               := ::cCHAVE
	oClone:cCODIGO              := ::cCODIGO
	oClone:cCODRECEITA          := ::cCODRECEITA
	oClone:cDETSTATUS           := ::cDETSTATUS
	oClone:cDHPROCESSA          := ::cDHPROCESSA
	oClone:cDHRECEPCAO          := ::cDHRECEPCAO
	oClone:cDSCRECEITA          := ::cDSCRECEITA
	oClone:dDTENTRADA           := ::dDTENTRADA
	oClone:dDTTRANS             := ::dDTTRANS
	oClone:cENTIDADE            := ::cENTIDADE
	oClone:cHRENTRADA           := ::cHRENTRADA
	oClone:cHRTRANS             := ::cHRTRANS
	oClone:cID                  := ::cID
	oClone:cLOTE                := ::cLOTE
	oClone:cPROTOCOLO           := ::cPROTOCOLO
	oClone:cRECIBO              := ::cRECIBO
	oClone:cSTATUS              := ::cSTATUS
	oClone:lSUCESSO             := ::lSUCESSO
	oClone:cVERSAO              := ::cVERSAO
	oClone:cXMLERRORET          := ::cXMLERRORET
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSWSSOCIAL_SAIDACONSDOC
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAGENTE            :=  WSAdvValue( oResponse,"_AGENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCHAVE             :=  WSAdvValue( oResponse,"_CHAVE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCODIGO            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,"Property cCODIGO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCODRECEITA        :=  WSAdvValue( oResponse,"_CODRECEITA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDETSTATUS         :=  WSAdvValue( oResponse,"_DETSTATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDHPROCESSA        :=  WSAdvValue( oResponse,"_DHPROCESSA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDHRECEPCAO        :=  WSAdvValue( oResponse,"_DHRECEPCAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDSCRECEITA        :=  WSAdvValue( oResponse,"_DSCRECEITA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::dDTENTRADA         :=  WSAdvValue( oResponse,"_DTENTRADA","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::dDTTRANS           :=  WSAdvValue( oResponse,"_DTTRANS","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::cENTIDADE          :=  WSAdvValue( oResponse,"_ENTIDADE","string",NIL,"Property cENTIDADE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cHRENTRADA         :=  WSAdvValue( oResponse,"_HRENTRADA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHRTRANS           :=  WSAdvValue( oResponse,"_HRTRANS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID                :=  WSAdvValue( oResponse,"_ID","string",NIL,"Property cID as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cLOTE              :=  WSAdvValue( oResponse,"_LOTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPROTOCOLO         :=  WSAdvValue( oResponse,"_PROTOCOLO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cRECIBO            :=  WSAdvValue( oResponse,"_RECIBO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cSTATUS            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,"Property cSTATUS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
	::cVERSAO            :=  WSAdvValue( oResponse,"_VERSAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cXMLERRORET        :=  WSAdvValue( oResponse,"_XMLERRORET","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ENTENVDOC

WSSTRUCT TSSWSSOCIAL_ENTENVDOC
	WSDATA   cCODIGO                   AS string
	WSDATA   cID                       AS string
	WSDATA   cXML                      AS base64Binary
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_ENTENVDOC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_ENTENVDOC
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_ENTENVDOC
	Local oClone := TSSWSSOCIAL_ENTENVDOC():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:cID                  := ::cID
	oClone:cXML                 := ::cXML
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSSWSSOCIAL_ENTENVDOC
	Local cSoap := ""
	cSoap += WSSoapValue("CODIGO", ::cCODIGO, ::cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID", ::cID, ::cID , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("XML", ::cXML, ::cXML , "base64Binary", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure SAIDAENVDOC

WSSTRUCT TSSWSSOCIAL_SAIDAENVDOC
	WSDATA   cCODIGO                   AS string
	WSDATA   cDESCRICAO                AS string OPTIONAL
	WSDATA   cID                       AS string
	WSDATA   lSUCESSO                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSSWSSOCIAL_SAIDAENVDOC
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSSWSSOCIAL_SAIDAENVDOC
Return

WSMETHOD CLONE WSCLIENT TSSWSSOCIAL_SAIDAENVDOC
	Local oClone := TSSWSSOCIAL_SAIDAENVDOC():NEW()
	oClone:cCODIGO              := ::cCODIGO
	oClone:cDESCRICAO           := ::cDESCRICAO
	oClone:cID                  := ::cID
	oClone:lSUCESSO             := ::lSUCESSO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSSWSSOCIAL_SAIDAENVDOC
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODIGO            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,"Property cCODIGO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cDESCRICAO         :=  WSAdvValue( oResponse,"_DESCRICAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID                :=  WSAdvValue( oResponse,"_ID","string",NIL,"Property cID as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSUCESSO           :=  WSAdvValue( oResponse,"_SUCESSO","boolean",NIL,"Property lSUCESSO as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return


