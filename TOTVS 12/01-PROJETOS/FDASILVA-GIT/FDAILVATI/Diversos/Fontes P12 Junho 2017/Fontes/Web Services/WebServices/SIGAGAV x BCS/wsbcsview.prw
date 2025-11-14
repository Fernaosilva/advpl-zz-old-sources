#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSBCSVIEW.apw?WSDL
Gerado em        12/11/08 13:43:59
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.080707
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _ORMVGEJ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSBCSVIEW
------------------------------------------------------------------------------- */

WSCLIENT WSWSBCSVIEW

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD BCSVIEWBILL

	WSDATA   _URL                      AS String
	WSDATA   oWSSTRUCTVIEWBILL         AS WSBCSVIEW_VIEWBILLSTRUCT
	WSDATA   oWSBCSVIEWBILLRESULT      AS WSBCSVIEW_ARRAYOFBILL2VIEW

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSVIEWBILLSTRUCT         AS WSBCSVIEW_VIEWBILLSTRUCT

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSBCSVIEW
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080307A-20080627] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSBCSVIEW
	::oWSSTRUCTVIEWBILL  := WSBCSVIEW_VIEWBILLSTRUCT():New()
	::oWSBCSVIEWBILLRESULT := WSBCSVIEW_ARRAYOFBILL2VIEW():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSVIEWBILLSTRUCT  := ::oWSSTRUCTVIEWBILL
Return

WSMETHOD RESET WSCLIENT WSWSBCSVIEW
	::oWSSTRUCTVIEWBILL  := NIL 
	::oWSBCSVIEWBILLRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSVIEWBILLSTRUCT  := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSBCSVIEW
Local oClone := WSWSBCSVIEW():New()
	oClone:_URL          := ::_URL 
	oClone:oWSSTRUCTVIEWBILL :=  IIF(::oWSSTRUCTVIEWBILL = NIL , NIL ,::oWSSTRUCTVIEWBILL:Clone() )
	oClone:oWSBCSVIEWBILLRESULT :=  IIF(::oWSBCSVIEWBILLRESULT = NIL , NIL ,::oWSBCSVIEWBILLRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSVIEWBILLSTRUCT := oClone:oWSSTRUCTVIEWBILL
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method BCSVIEWBILL of Service WSWSBCSVIEW
------------------------------------------------------------------------------- */

WSMETHOD BCSVIEWBILL WSSEND oWSSTRUCTVIEWBILL WSRECEIVE oWSBCSVIEWBILLRESULT WSCLIENT WSWSBCSVIEW
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BCSVIEWBILL xmlns="http://localhost/">'
cSoap += WSSoapValue("STRUCTVIEWBILL", ::oWSSTRUCTVIEWBILL, oWSSTRUCTVIEWBILL , "VIEWBILLSTRUCT", .T. , .F., 0 , NIL, .F.) 
cSoap += "</BCSVIEWBILL>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/BCSVIEWBILL",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSBCSVIEW.apw")

::Init()
::oWSBCSVIEWBILLRESULT:SoapRecv( WSAdvValue( oXmlRet,"_BCSVIEWBILLRESPONSE:_BCSVIEWBILLRESULT","ARRAYOFBILL2VIEW",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure VIEWBILLSTRUCT
------------------------------------------------------------------------------- */

WSSTRUCT WSBCSVIEW_VIEWBILLSTRUCT
	WSDATA   cAUSERCODE                AS string
	WSDATA   cBILLFILIAL               AS string
	WSDATA   cBILLNUMBER               AS string
	WSDATA   cBILLPREFIX               AS string
	WSDATA   cCUSTOMERCODE             AS string
	WSDATA   cCUSTOMERUNIT             AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSBCSVIEW_VIEWBILLSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSBCSVIEW_VIEWBILLSTRUCT
Return

WSMETHOD CLONE WSCLIENT WSBCSVIEW_VIEWBILLSTRUCT
	Local oClone := WSBCSVIEW_VIEWBILLSTRUCT():NEW()
	oClone:cAUSERCODE           := ::cAUSERCODE
	oClone:cBILLFILIAL          := ::cBILLFILIAL
	oClone:cBILLNUMBER          := ::cBILLNUMBER
	oClone:cBILLPREFIX          := ::cBILLPREFIX
	oClone:cCUSTOMERCODE        := ::cCUSTOMERCODE
	oClone:cCUSTOMERUNIT        := ::cCUSTOMERUNIT
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSBCSVIEW_VIEWBILLSTRUCT
	Local cSoap := ""
	cSoap += WSSoapValue("AUSERCODE", ::cAUSERCODE, ::cAUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLFILIAL", ::cBILLFILIAL, ::cBILLFILIAL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLNUMBER", ::cBILLNUMBER, ::cBILLNUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLPREFIX", ::cBILLPREFIX, ::cBILLPREFIX , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUSTOMERCODE", ::cCUSTOMERCODE, ::cCUSTOMERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUSTOMERUNIT", ::cCUSTOMERUNIT, ::cCUSTOMERUNIT , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFBILL2VIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSBCSVIEW_ARRAYOFBILL2VIEW
	WSDATA   oWSBILL2VIEW              AS WSBCSVIEW_BILL2VIEW OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSBCSVIEW_ARRAYOFBILL2VIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSBCSVIEW_ARRAYOFBILL2VIEW
	::oWSBILL2VIEW         := {} // Array Of  WSBCSVIEW_BILL2VIEW():New()
Return

WSMETHOD CLONE WSCLIENT WSBCSVIEW_ARRAYOFBILL2VIEW
	Local oClone := WSBCSVIEW_ARRAYOFBILL2VIEW():NEW()
	oClone:oWSBILL2VIEW := NIL
	If ::oWSBILL2VIEW <> NIL 
		oClone:oWSBILL2VIEW := {}
		aEval( ::oWSBILL2VIEW , { |x| aadd( oClone:oWSBILL2VIEW , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSBCSVIEW_ARRAYOFBILL2VIEW
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_BILL2VIEW","BILL2VIEW",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSBILL2VIEW , WSBCSVIEW_BILL2VIEW():New() )
			::oWSBILL2VIEW[len(::oWSBILL2VIEW)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure BILL2VIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSBCSVIEW_BILL2VIEW
	WSDATA   nBALANCECURRENCYVALUE     AS float OPTIONAL
	WSDATA   nBALANCEVALUE             AS float OPTIONAL
	WSDATA   cBANK                     AS string
	WSDATA   cBILLNUMBER               AS string
	WSDATA   cBILLTYPE                 AS string
	WSDATA   cCLASSCODE                AS string
	WSDATA   nCURRENCY                 AS integer
	WSDATA   cCURRENCYSIMBOL           AS string
	WSDATA   cCUSTOMERCODE             AS string OPTIONAL
	WSDATA   cCUSTOMERNAME             AS string OPTIONAL
	WSDATA   nDAYLYINTERESTRATE        AS float
	WSDATA   nDAYLYINTERESTVALUE       AS float
	WSDATA   nDAYSFORDISCOUNT          AS integer OPTIONAL
	WSDATA   nDECREASEVALUE            AS float
	WSDATA   nDEDUCTIONSVALUE          AS float OPTIONAL
	WSDATA   nDELAYINDAYS              AS integer
	WSDATA   cDTBAIXA                  AS string
	WSDATA   nFINANCIALDISCOUNT        AS float OPTIONAL
	WSDATA   cHISTORY                  AS string
	WSDATA   nINCREASEVALUE            AS float
	WSDATA   cINSTALLMENT              AS string
	WSDATA   dISSUEDATE                AS date
	WSDATA   nORIGINALCURRENCYVALUE    AS float
	WSDATA   dORIGINALDUEDATE          AS date
	WSDATA   nORIGINALVALUE            AS float
	WSDATA   cPREFIX                   AS string
	WSDATA   dREALDUEDATE              AS date
	WSDATA   cUNITCUSTOMERCODE         AS string OPTIONAL
	WSDATA   oWSUSERFIELDS             AS WSBCSVIEW_ARRAYOFUSERFIELD OPTIONAL
	WSDATA   nVALORCOFINS              AS float
	WSDATA   nVALORCSLL                AS float
	WSDATA   nVALORINSS                AS float
	WSDATA   nVALORIRRF                AS float
	WSDATA   nVALORISS                 AS float
	WSDATA   nVALORPIS                 AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSBCSVIEW_BILL2VIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSBCSVIEW_BILL2VIEW
Return

WSMETHOD CLONE WSCLIENT WSBCSVIEW_BILL2VIEW
	Local oClone := WSBCSVIEW_BILL2VIEW():NEW()
	oClone:nBALANCECURRENCYVALUE := ::nBALANCECURRENCYVALUE
	oClone:nBALANCEVALUE        := ::nBALANCEVALUE
	oClone:cBANK                := ::cBANK
	oClone:cBILLNUMBER          := ::cBILLNUMBER
	oClone:cBILLTYPE            := ::cBILLTYPE
	oClone:cCLASSCODE           := ::cCLASSCODE
	oClone:nCURRENCY            := ::nCURRENCY
	oClone:cCURRENCYSIMBOL      := ::cCURRENCYSIMBOL
	oClone:cCUSTOMERCODE        := ::cCUSTOMERCODE
	oClone:cCUSTOMERNAME        := ::cCUSTOMERNAME
	oClone:nDAYLYINTERESTRATE   := ::nDAYLYINTERESTRATE
	oClone:nDAYLYINTERESTVALUE  := ::nDAYLYINTERESTVALUE
	oClone:nDAYSFORDISCOUNT     := ::nDAYSFORDISCOUNT
	oClone:nDECREASEVALUE       := ::nDECREASEVALUE
	oClone:nDEDUCTIONSVALUE     := ::nDEDUCTIONSVALUE
	oClone:nDELAYINDAYS         := ::nDELAYINDAYS
	oClone:cDTBAIXA             := ::cDTBAIXA
	oClone:nFINANCIALDISCOUNT   := ::nFINANCIALDISCOUNT
	oClone:cHISTORY             := ::cHISTORY
	oClone:nINCREASEVALUE       := ::nINCREASEVALUE
	oClone:cINSTALLMENT         := ::cINSTALLMENT
	oClone:dISSUEDATE           := ::dISSUEDATE
	oClone:nORIGINALCURRENCYVALUE := ::nORIGINALCURRENCYVALUE
	oClone:dORIGINALDUEDATE     := ::dORIGINALDUEDATE
	oClone:nORIGINALVALUE       := ::nORIGINALVALUE
	oClone:cPREFIX              := ::cPREFIX
	oClone:dREALDUEDATE         := ::dREALDUEDATE
	oClone:cUNITCUSTOMERCODE    := ::cUNITCUSTOMERCODE
	oClone:oWSUSERFIELDS        := IIF(::oWSUSERFIELDS = NIL , NIL , ::oWSUSERFIELDS:Clone() )
	oClone:nVALORCOFINS         := ::nVALORCOFINS
	oClone:nVALORCSLL           := ::nVALORCSLL
	oClone:nVALORINSS           := ::nVALORINSS
	oClone:nVALORIRRF           := ::nVALORIRRF
	oClone:nVALORISS            := ::nVALORISS
	oClone:nVALORPIS            := ::nVALORPIS
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSBCSVIEW_BILL2VIEW
	Local oNode29
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nBALANCECURRENCYVALUE :=  WSAdvValue( oResponse,"_BALANCECURRENCYVALUE","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nBALANCEVALUE      :=  WSAdvValue( oResponse,"_BALANCEVALUE","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cBANK              :=  WSAdvValue( oResponse,"_BANK","string",NIL,"Property cBANK as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cBILLNUMBER        :=  WSAdvValue( oResponse,"_BILLNUMBER","string",NIL,"Property cBILLNUMBER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cBILLTYPE          :=  WSAdvValue( oResponse,"_BILLTYPE","string",NIL,"Property cBILLTYPE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCLASSCODE         :=  WSAdvValue( oResponse,"_CLASSCODE","string",NIL,"Property cCLASSCODE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nCURRENCY          :=  WSAdvValue( oResponse,"_CURRENCY","integer",NIL,"Property nCURRENCY as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cCURRENCYSIMBOL    :=  WSAdvValue( oResponse,"_CURRENCYSIMBOL","string",NIL,"Property cCURRENCYSIMBOL as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCUSTOMERCODE      :=  WSAdvValue( oResponse,"_CUSTOMERCODE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCUSTOMERNAME      :=  WSAdvValue( oResponse,"_CUSTOMERNAME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nDAYLYINTERESTRATE :=  WSAdvValue( oResponse,"_DAYLYINTERESTRATE","float",NIL,"Property nDAYLYINTERESTRATE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nDAYLYINTERESTVALUE :=  WSAdvValue( oResponse,"_DAYLYINTERESTVALUE","float",NIL,"Property nDAYLYINTERESTVALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nDAYSFORDISCOUNT   :=  WSAdvValue( oResponse,"_DAYSFORDISCOUNT","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::nDECREASEVALUE     :=  WSAdvValue( oResponse,"_DECREASEVALUE","float",NIL,"Property nDECREASEVALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nDEDUCTIONSVALUE   :=  WSAdvValue( oResponse,"_DEDUCTIONSVALUE","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::nDELAYINDAYS       :=  WSAdvValue( oResponse,"_DELAYINDAYS","integer",NIL,"Property nDELAYINDAYS as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cDTBAIXA           :=  WSAdvValue( oResponse,"_DTBAIXA","string",NIL,"Property cDTBAIXA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nFINANCIALDISCOUNT :=  WSAdvValue( oResponse,"_FINANCIALDISCOUNT","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cHISTORY           :=  WSAdvValue( oResponse,"_HISTORY","string",NIL,"Property cHISTORY as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nINCREASEVALUE     :=  WSAdvValue( oResponse,"_INCREASEVALUE","float",NIL,"Property nINCREASEVALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cINSTALLMENT       :=  WSAdvValue( oResponse,"_INSTALLMENT","string",NIL,"Property cINSTALLMENT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::dISSUEDATE         :=  WSAdvValue( oResponse,"_ISSUEDATE","date",NIL,"Property dISSUEDATE as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::nORIGINALCURRENCYVALUE :=  WSAdvValue( oResponse,"_ORIGINALCURRENCYVALUE","float",NIL,"Property nORIGINALCURRENCYVALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::dORIGINALDUEDATE   :=  WSAdvValue( oResponse,"_ORIGINALDUEDATE","date",NIL,"Property dORIGINALDUEDATE as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::nORIGINALVALUE     :=  WSAdvValue( oResponse,"_ORIGINALVALUE","float",NIL,"Property nORIGINALVALUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cPREFIX            :=  WSAdvValue( oResponse,"_PREFIX","string",NIL,"Property cPREFIX as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::dREALDUEDATE       :=  WSAdvValue( oResponse,"_REALDUEDATE","date",NIL,"Property dREALDUEDATE as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cUNITCUSTOMERCODE  :=  WSAdvValue( oResponse,"_UNITCUSTOMERCODE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode29 :=  WSAdvValue( oResponse,"_USERFIELDS","ARRAYOFUSERFIELD",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode29 != NIL
		::oWSUSERFIELDS := WSBCSVIEW_ARRAYOFUSERFIELD():New()
		::oWSUSERFIELDS:SoapRecv(oNode29)
	EndIf
	::nVALORCOFINS       :=  WSAdvValue( oResponse,"_VALORCOFINS","float",NIL,"Property nVALORCOFINS as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVALORCSLL         :=  WSAdvValue( oResponse,"_VALORCSLL","float",NIL,"Property nVALORCSLL as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVALORINSS         :=  WSAdvValue( oResponse,"_VALORINSS","float",NIL,"Property nVALORINSS as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVALORIRRF         :=  WSAdvValue( oResponse,"_VALORIRRF","float",NIL,"Property nVALORIRRF as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVALORISS          :=  WSAdvValue( oResponse,"_VALORISS","float",NIL,"Property nVALORISS as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nVALORPIS          :=  WSAdvValue( oResponse,"_VALORPIS","float",NIL,"Property nVALORPIS as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFUSERFIELD
------------------------------------------------------------------------------- */

WSSTRUCT WSBCSVIEW_ARRAYOFUSERFIELD
	WSDATA   oWSUSERFIELD              AS WSBCSVIEW_USERFIELD OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSBCSVIEW_ARRAYOFUSERFIELD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSBCSVIEW_ARRAYOFUSERFIELD
	::oWSUSERFIELD         := {} // Array Of  WSBCSVIEW_USERFIELD():New()
Return

WSMETHOD CLONE WSCLIENT WSBCSVIEW_ARRAYOFUSERFIELD
	Local oClone := WSBCSVIEW_ARRAYOFUSERFIELD():NEW()
	oClone:oWSUSERFIELD := NIL
	If ::oWSUSERFIELD <> NIL 
		oClone:oWSUSERFIELD := {}
		aEval( ::oWSUSERFIELD , { |x| aadd( oClone:oWSUSERFIELD , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSBCSVIEW_ARRAYOFUSERFIELD
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_USERFIELD","USERFIELD",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSUSERFIELD , WSBCSVIEW_USERFIELD():New() )
			::oWSUSERFIELD[len(::oWSUSERFIELD)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure USERFIELD
------------------------------------------------------------------------------- */

WSSTRUCT WSBCSVIEW_USERFIELD
	WSDATA   cUSERCOMBOBOX             AS string OPTIONAL
	WSDATA   nUSERDEC                  AS integer OPTIONAL
	WSDATA   cUSERF3                   AS string OPTIONAL
	WSDATA   cUSERNAME                 AS string
	WSDATA   lUSEROBLIG                AS boolean OPTIONAL
	WSDATA   cUSERPICTURE              AS string OPTIONAL
	WSDATA   nUSERSIZE                 AS integer OPTIONAL
	WSDATA   cUSERTAG                  AS string OPTIONAL
	WSDATA   cUSERTITLE                AS string OPTIONAL
	WSDATA   cUSERTYPE                 AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSBCSVIEW_USERFIELD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSBCSVIEW_USERFIELD
Return

WSMETHOD CLONE WSCLIENT WSBCSVIEW_USERFIELD
	Local oClone := WSBCSVIEW_USERFIELD():NEW()
	oClone:cUSERCOMBOBOX        := ::cUSERCOMBOBOX
	oClone:nUSERDEC             := ::nUSERDEC
	oClone:cUSERF3              := ::cUSERF3
	oClone:cUSERNAME            := ::cUSERNAME
	oClone:lUSEROBLIG           := ::lUSEROBLIG
	oClone:cUSERPICTURE         := ::cUSERPICTURE
	oClone:nUSERSIZE            := ::nUSERSIZE
	oClone:cUSERTAG             := ::cUSERTAG
	oClone:cUSERTITLE           := ::cUSERTITLE
	oClone:cUSERTYPE            := ::cUSERTYPE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSBCSVIEW_USERFIELD
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cUSERCOMBOBOX      :=  WSAdvValue( oResponse,"_USERCOMBOBOX","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nUSERDEC           :=  WSAdvValue( oResponse,"_USERDEC","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cUSERF3            :=  WSAdvValue( oResponse,"_USERF3","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERNAME          :=  WSAdvValue( oResponse,"_USERNAME","string",NIL,"Property cUSERNAME as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lUSEROBLIG         :=  WSAdvValue( oResponse,"_USEROBLIG","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::cUSERPICTURE       :=  WSAdvValue( oResponse,"_USERPICTURE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nUSERSIZE          :=  WSAdvValue( oResponse,"_USERSIZE","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cUSERTAG           :=  WSAdvValue( oResponse,"_USERTAG","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERTITLE         :=  WSAdvValue( oResponse,"_USERTITLE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERTYPE          :=  WSAdvValue( oResponse,"_USERTYPE","string",NIL,"Property cUSERTYPE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return






#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GetHeader ³Autor  ³ Adilson Soeiro        ³ Data ³21.03.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Método de recuperacao do header de titulos financeiros       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Nome da Estrutura                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o Método foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este Método devolve o header de uma estrutura                ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CRM/Materiais/Portais                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD GetHeader WSRECEIVE HeaderType WSSEND Header WSSERVICE FinanceCustomerBill

::Header := FinHeader(::HeaderType)

Return(.T.)

// ESTRUTURA CONTENDO RETORNO DO WS (T OU F) E MENSAGEM - Classe STRUCSUCESSVIEW encontrada em WSBILL.PRW
// WSSTRUCT StructSucessView
//	WSDATA OK						AS Boolean 							// F ou T caso o webservice funcione ou de algum erro
//	WSDATA MessageText				AS String				OPTIONAL	// Msg de erro caso ocorra
// ENDWSSTRUCT                   

WSSTRUCT ViewBillStruct
	WSDATA AUserCode				AS String
	WSDATA CustomerCode				As String				// Cliente relacionado ao titulo
	WSDATA CustomerUnit				As String				// Loja do cliente
	WSDATA BillFilial               AS string               // Filial Bill
	WSDATA BillPrefix				As String				// Prefixo do titulo
	WSDATA BillNumber				As String				// Numero do titulo
ENDWSSTRUCT 

//Adicionado alguns campos e criado uma nova estrutura Bill2View
//WSSTRUCT Bill2View  // Classe BILL2VIEW encontrada em WSADMSTRUCT.PRX
//	WSDATA Prefix                AS String   //Prefixo
//	WSDATA BillNumber            AS String   //Numero
//	WSDATA Installment           AS String   //Parcela
//	WSDATA BillType              AS String   //Tipo
//	WSDATA CustomerCode          As String   OPTIONAL //Codigo do Cliente
//	WSDATA UnitCustomerCode      As String   OPTIONAL //Loja do cliente
//	WSDATA CustomerName          As String   OPTIONAL //Nome do cliente
//	WSDATA ClassCode             AS String   //Natureza
//	WSDATA IssueDate             AS Date     //Emissao
//	WSDATA OriginalDueDate       AS Date     //Vencto Original
//	WSDATA RealDueDate           AS Date     //Vencto Real
//	WSDATA Currency              AS Integer  //Moeda
//	WSDATA CurrencySimbol        AS String   //Simbolo da Moeda
//	WSDATA OriginalValue         AS Float    //Valor
//	WSDATA OriginalCurrencyValue AS Float    //Valor na moeda corrente
//	WSDATA DeductionsValue       AS Float    OPTIONAL //Abatimento
//	WSDATA IncreaseValue         AS Float    //Acrescimo
//	WSDATA DecreaseValue         AS Float    //Decrescimo
//	WSDATA BalanceValue          AS Float    OPTIONAL //Saldo
//	WSDATA BalanceCurrencyValue  AS Float    OPTIONAL //Saldo em moeda corrente	
//	WSDATA Bank                  As String   //Portador
//	WSDATA History               As String   //Historico
//	WSDATA DelayInDays           As Integer  //Atraso em dias
// 	WSDATA DaylyInterestRate     As Float    //Percentual de Juros diario
// 	WSDATA DaylyInterestValue    As Float    //Taxa de permanencia
// 	WSDATA FinancialDiscount     As Float    OPTIONAL //Desconto financeiro
// 	WSDATA DaysForDiscount       As Integer  OPTIONAL //Dias para desconto financeiro
//	WSDATA UserFields            As Array of UserField OPTIONAL
//	WSDATA ValorIRRF             As Float    // Valor do IRRF
//	WSDATA ValorISS              As Float    // Valor do ISS
//	WSDATA ValorINSS             As Float    // Valor do INSS
//	WSDATA ValorCSLL             As Float    // Valor do CSLL
//	WSDATA ValorCOFINS           As Float    // Valor do COFINS
//	WSDATA ValorPIS				 As Float    // Valor do PIS
//	WSDATA DtBaixa				 As String   // Data da Baixa como CHAR
// ENDWSSTRUCT

WSSERVICE WSBCSVIEW DESCRIPTION  "Serviço de consulta as informações financeiras de clientes" //"Serviço de consulta as informações financeiras de clientes ( <b>Restrição de cliente</b> )"

	/////////////
	// Estruturas
	WSDATA SucessView				As StructSucessView		OPTIONAL	// Retorno de erro
	WSDATA StructViewBill			As ViewBillStruct					// Consulta de Titulo a Receber        
	WSDATA Header                   As Array Of BrwHeader
	WSDATA HeaderType               As String
	WSDATA ListOfBill               As Array Of Bill2View
	WSDATA Bill                     As Bill2View

	//////////
	// Métodos
	WSMETHOD BcsViewBill	DESCRIPTION "Método de consulta de Títulos em aberto no sistema Protheus"			

ENDWSSERVICE

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³BcsViewBill³Autor  ³ Eduardo Riera        ³ Data ³04.12.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Método de recuperacao dos titulos financeiros de um cliente  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Customer ID                                           ³±±
±±³          ³ExpC3: Expressao a ser adicionada na query                   ³±±
±±³          ³ExpC4: Expressao de ordenacao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o Método foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este Método recupera os titulos financeiro em aberto de um   ³±±
±±³          ³cliente                                                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CRM/Materiais/Portais                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD BcsViewBill WSRECEIVE StructViewBill  WSSEND ListOfBill WSSERVICE WSBCSVIEW

Local aArea     := GetArea()
Local lRetorno  := .F.
Local lQuery    := .F.

Local nY        := 0
Local nX        := 0
Local cQuery    := ""
Local cAliasSE1 := "SE1"
Local aStruSE1  := {}

Local cSvFilAnt	:= cFilAnt
Local cCodClie  := strzero( val(::StructViewBill:CustomerCode),TamSx3("E1_CLIENTE")[1] )
Local cLoja     := strzero( val(::StructViewBill:CustomerUnit),TamSx3("E1_LOJA")[1]   )
Local cPrefx	:= ::StructViewBill:BillPrefix
Local cFilBCS	:= strzero( val(::StructViewBill:BillFilial), TamSx3("E1_FILIAL")[1]) 

Local lErrorFil := .F.
Local lFilBCS	:= .F.
Local cTitulo	:= ::StructViewBill:BillNumber
Local cTit		:= ::StructViewBill:BillNumber 
Local cAche		:= ""
Local cSvEmpFil := ""
Local cMSG		:= "Usuario sem permissao" 
Local lVerTam 	:= .T.


// Parametro utilizado pela consultoria de implantacao
// Define o tamanho de digitos na numeração do documento de entrada na tabela "SE1"
Local nTamSE1   := GetNewPar("MV_MGV40D",6)

// Tratamento na numeracao do documento SE1
// O cliente Siqueira Castro trata com 6 casas decimais e as demais casas (3) serao conpletadas com brancos
// O tamanho no dicionario de "E1_NUM" eh 9. O cliente trata com 6 casas com zeros a esquerda e as demais com brancos

If len(cTitulo) > nTamSE1
    cMSG:= "Parametro incorreto na numeracao do titulo" 
    lVerTam:= .F.
   else
    If TamSX3("E1_NUM")[1] < nTamSE1+1 
	   cTit := strzero( val(cTit), TamSX3("E1_NUM")[1] )
    Else
	   cTit := strzero( val(cTit), nTamSE1) + space( TamSX3("E1_NUM")[1] - nTamSE1 )
    Endif
Endif

// DEFAULT ::IndexKey := SE1->(IndexKey())

::StructViewBill:CustomerCode := cCodClie
::StructViewBill:CustomerUnit := cLoja

If  lVerTam  .and. PrtChkUser(::StructViewBill:AUserCode,"WsBcsView","BcsViewBill","SE1")

	If  cFilAnt <> cFilBCS
		dbselectArea("SM0")
		cSvEmpFil	:= SM0->M0_CODIGO + SM0->M0_FILIAL 
		cAche		:= SM0->M0_CODIGO + cFilBCS
		dbseek( cAche )
		if !eof()
			cFilAnt :=cFilBCS
			lFilBcs := .T.
		Else
            // Cod. Filial BCS inexistente, retorno da filial do sistema
			dbseek( cSvEmpFil )
            lErrorFil := .T.
		endif
	Else
		lFilBcs := .F.
	Endif

	If !Empty(cCodClie)	.And.;
	   !Empty(cLoja)	.And.;
	   !Empty(cFilBCS)	.And.;
	   !Empty(cPrefx)	.And.;
	   !Empty(cTitulo)	.And. !lErrorFil

		lRetorno := .T.

		dbSelectArea("SE1")
		dbSetOrder(2)

		lQuery    := .T.
		aStruSE1  := SE1->(dbStruct())
		cAliasSE1 := "FINBRWBILL"

		cQuery := "SELECT E1_FILIAL,E1_CLIENTE,E1_LOJA,E1_SALDO,E1_TIPO,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_VALOR,"
		cQuery += "E1_NATUREZ,E1_EMISSAO,E1_VENCTO,E1_VENCREA,E1_MOEDA,E1_PORTADO,E1_HIST,E1_PORCJUR,E1_LIDESCF,"
		cQuery += "E1_VALJUR,E1_DESCFIN,E1_DIADESC,E1_DTVARIA,E1_BAIXA,E1_TIPODES,"
		cQuery += "E1_IRRF,E1_ISS,E1_INSS,E1_CSLL,E1_COFINS,E1_PIS,E1_BAIXA "
		cQuery += GetUserField("SE1")
		cQuery += "FROM "+RetSqlName("SE1")+" SE1 "
		cQuery += "WHERE "
		cQuery += "SE1.E1_FILIAL = '" +xFilial("SE1")+"' AND "
		cQuery += "SE1.E1_CLIENTE='"  +cCodClie      +"' AND "
		cQuery += "SE1.E1_LOJA='"     +cLoja         +"' AND "
		cQuery += "SE1.E1_PREFIXO='"  +cPrefx        +"' AND "
		cQuery += "SE1.E1_NUM='"      +cTit          +"' AND "
		cQuery += "SUBSTRING( SE1.E1_TIPO,3,1) <> '" + "-" + "' AND "
//		cQuery += "SE1.E1_SALDO > 0 AND "
		cQuery += "SE1.E1_TIPO NOT IN "+FormatIn(MV_CRNEG+"/"+MVRECANT+"/"+MVABATIM,"/")+" AND "
		cQuery += "SE1.D_E_L_E_T_=' ' "

//		cQuery := WsQueryAdd(cQuery,::QueryAddWhere)
//		cQuery += "ORDER BY "+WsSqlOrder(::IndexKey)

		cQuery := ChangeQuery(cQuery)	

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE1)

		For nX := 1 To Len(aStruSE1)
			If aStruSE1[nX][2]<>"C" .And. FieldPos(aStruSE1[nX][1])<>0
				TcSetField(cAliasSE1,aStruSE1[nX][1],aStruSE1[nX][2],aStruSE1[nX][3],aStruSE1[nX][4])
			EndIf
		Next nX

//		While xFilial("SE1") == (cAliasSE1)->E1_FILIAL	.And.;   // Selecao já ocorrida nA QUERY
//			  cCodClie == (cAliasSE1)->E1_CLIENTE		.And.;
//			  cLoja    == (cAliasSE1)->E1_LOJA			.And.;
//			  cPrefx   == (cAliasSE1)->E1_PREFIXO		.And.;
//			  nNumTit  == (cAliasSE1)->E1_NUM			.And. !Eof()

		While !eof()
			aadd(::ListOfBill,WSClassNew("Bill2View"))
			nY++
			Get2CRBill(@::ListOfBill[nY],cAliasSE1,.T.)
			dbSelectArea(cAliasSE1)
			dbSkip()
		EndDo

		dbSelectArea(cAliasSE1)
		dbCloseArea()
		dbSelectArea("SE1")

	Else
		lRetorno := .F.
		SetSoapFault("BcsViewBill","Dados invalidos para consulta")
	EndIf
Else
	lRetorno := .F.
	SetSoapFault("BcsViewBill", cMSG )
EndIf

If lFilBCS
   cFilAnt := cSvFilAnt
Endif


RestArea(aArea)
Return(lRetorno)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Get2CrBill³Autor  ³ Eduardo Riera         ³ Data ³04.12.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Montagem da estrutura de titulos financeiros                 ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto da estrutura de titulos                        ³±±
±±³          ³ExpC2: Alias do SE1                                          ³±±
±±³          ³ExpL3: Indica se a otimizacao deve ser utilizada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o Método foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta funcao atualiza a estrutura Bill com os dados do titulo ³±±
±±³          ³financeiro                                                   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CRM/Materiais/Portais                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Get2CRBill(oObjeto,cAliasSE1,lFast)

Local aValores 		:= {}	//Valores retornados pela funcao FaVlAtuCR

DEFAULT lFast := .F.
aValores := FaVlAtuCR(cAliasSE1,dDataBase,"NOR",lFast)
If lFast
	aValores[11] := Nil
	aValores[12] := Nil
EndIF

oObjeto:Prefix                := (cAliasSE1)->E1_PREFIXO
oObjeto:BillNumber            := (cAliasSE1)->E1_NUM
oObjeto:Installment           := (cAliasSE1)->E1_PARCELA	
oObjeto:BillType              := (cAliasSE1)->E1_TIPO
oObjeto:CustomerCode          := (cAliasSE1)->E1_CLIENTE
oObjeto:UnitCustomerCode      := (cAliasSE1)->E1_LOJA
oObjeto:ValorIRRF             := (cAliasSE1)->E1_IRRF
oObjeto:ValorISS              := (cAliasSE1)->E1_ISS
oObjeto:ValorINSS             := (cAliasSE1)->E1_INSS
oObjeto:ValorCSLL             := (cAliasSE1)->E1_CSLL
oObjeto:ValorCOFINS           := (cAliasSE1)->E1_COFINS
oObjeto:ValorPIS              := (cAliasSE1)->E1_PIS
oObjeto:DTBaixa               := dtoc( (cAliasSE1)->E1_BAIXA ) 

SA1->( DbSetOrder( 1 ) )

If SA1->( MsSeek( xFilial( "SA1" ) + ( cAliasSE1 )->E1_CLIENTE + ( cAliasSE1 )->E1_LOJA ) )
	oObjeto:CustomerName := SA1->A1_NOME
EndIf

oObjeto:ClassCode             := (cAliasSE1)->E1_NATUREZ
oObjeto:IssueDate             := (cAliasSE1)->E1_EMISSAO
oObjeto:OriginalDueDate       := (cAliasSE1)->E1_VENCTO
oObjeto:RealDueDate           := (cAliasSE1)->E1_VENCREA
oObjeto:Currency              := (cAliasSE1)->E1_MOEDA
oObjeto:CurrencySimbol        := SuperGetMV("MV_SIMB"+AllTrim(Str((cAliasSE1)->E1_MOEDA,2)))
oObjeto:OriginalValue         := (cAliasSE1)->E1_VALOR
//oObjeto:OriginalValue       := aValores[1]
oObjeto:OriginalCurrencyValue := xMoeda(aValores[01],(cAliasSE1)->E1_MOEDA,1)
oObjeto:DeductionsValue       := aValores[02]
oObjeto:IncreaseValue         := aValores[05]
oObjeto:DecreaseValue         := aValores[04]
oObjeto:BalanceValue          := (cAliasSE1)->E1_SALDO
//oObjeto:BalanceValue        := aValores[11]
oObjeto:BalanceCurrencyValue  := aValores[12]
oObjeto:Bank                  := (cAliasSE1)->E1_PORTADO
oObjeto:History               := (cAliasSE1)->E1_HIST
oObjeto:DelayInDays           := IIf((cAliasSE1)->E1_VENCREA>dDatabase,dDataBase-(cAliasSE1)->E1_VENCTO,0)
oObjeto:DaylyInterestRate     := (cAliasSE1)->E1_PORCJUR
oObjeto:DaylyInterestValue    := (cAliasSE1)->E1_VALJUR
oObjeto:FinancialDiscount     := (cAliasSE1)->E1_DESCFIN
oObjeto:DaysForDiscount       := (cAliasSE1)->E1_DIADESC
UserFields("SE1",@oObjeto:UserFields,cAliasSE1)

Return(.T.)

