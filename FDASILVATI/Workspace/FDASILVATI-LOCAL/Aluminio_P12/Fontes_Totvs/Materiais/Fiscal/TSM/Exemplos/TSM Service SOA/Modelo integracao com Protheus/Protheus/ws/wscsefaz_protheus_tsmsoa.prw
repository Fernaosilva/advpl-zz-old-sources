#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost:8112/p10/SEFAZ_PROTHEUS_TSMSOA.apw?WSDL
Gerado em        07/09/10 14:10:24
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _MYKUQYC ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSSEFAZ_PROTHEUS_TSMSOA
------------------------------------------------------------------------------- */

WSCLIENT WSSEFAZ_PROTHEUS_TSMSOA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD RECEPCAOTSM_SOA

	WSDATA   _URL                      AS String
	WSDATA   oWSNFE                    AS SEFAZ_PROTHEUS_TSMSOA_NFEX
	WSDATA   oWSRECEPCAOTSM_SOARESULT  AS SEFAZ_PROTHEUS_TSMSOA_ARRAYOFIDNFES

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSNFEX                   AS SEFAZ_PROTHEUS_TSMSOA_NFEX

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSSEFAZ_PROTHEUS_TSMSOA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20100401] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSSEFAZ_PROTHEUS_TSMSOA
	::oWSNFE             := SEFAZ_PROTHEUS_TSMSOA_NFEX():New()
	::oWSRECEPCAOTSM_SOARESULT := SEFAZ_PROTHEUS_TSMSOA_ARRAYOFIDNFES():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSNFEX            := ::oWSNFE
Return

WSMETHOD RESET WSCLIENT WSSEFAZ_PROTHEUS_TSMSOA
	::oWSNFE             := NIL 
	::oWSRECEPCAOTSM_SOARESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSNFEX            := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSSEFAZ_PROTHEUS_TSMSOA
Local oClone := WSSEFAZ_PROTHEUS_TSMSOA():New()
	oClone:_URL          := ::_URL 
	oClone:oWSNFE        :=  IIF(::oWSNFE = NIL , NIL ,::oWSNFE:Clone() )
	oClone:oWSRECEPCAOTSM_SOARESULT :=  IIF(::oWSRECEPCAOTSM_SOARESULT = NIL , NIL ,::oWSRECEPCAOTSM_SOARESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSNFEX       := oClone:oWSNFE
Return oClone

// WSDL Method RECEPCAOTSM_SOA of Service WSSEFAZ_PROTHEUS_TSMSOA

WSMETHOD RECEPCAOTSM_SOA WSSEND oWSNFE WSRECEIVE oWSRECEPCAOTSM_SOARESULT WSCLIENT WSSEFAZ_PROTHEUS_TSMSOA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<RECEPCAOTSM_SOA xmlns="http://localhost:8112/sefaz_protheus_tsmsoa.apw">'
cSoap += WSSoapValue("NFE", ::oWSNFE, oWSNFE , "NFEX", .T. , .F., 0 , NIL, .F.) 
cSoap += "</RECEPCAOTSM_SOA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8112/sefaz_protheus_tsmsoa.apw/RECEPCAOTSM_SOA",; 
	"DOCUMENT","http://localhost:8112/sefaz_protheus_tsmsoa.apw",,"1.031217",; 
	"http://localhost:8112/p10/SEFAZ_PROTHEUS_TSMSOA.apw")

::Init()
::oWSRECEPCAOTSM_SOARESULT:SoapRecv( WSAdvValue( oXmlRet,"_RECEPCAOTSM_SOARESPONSE:_RECEPCAOTSM_SOARESULT","ARRAYOFIDNFES",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure NFEX

WSSTRUCT SEFAZ_PROTHEUS_TSMSOA_NFEX
	WSDATA   oWSNFE                    AS SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SEFAZ_PROTHEUS_TSMSOA_NFEX
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SEFAZ_PROTHEUS_TSMSOA_NFEX
Return

WSMETHOD CLONE WSCLIENT SEFAZ_PROTHEUS_TSMSOA_NFEX
	Local oClone := SEFAZ_PROTHEUS_TSMSOA_NFEX():NEW()
	oClone:oWSNFE               := IIF(::oWSNFE = NIL , NIL , ::oWSNFE:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT SEFAZ_PROTHEUS_TSMSOA_NFEX
	Local cSoap := ""
	cSoap += WSSoapValue("NFE", ::oWSNFE, ::oWSNFE , "ARRAYOFNFEX1", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure ARRAYOFIDNFES

WSSTRUCT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFIDNFES
	WSDATA   oWSIDNFES                 AS SEFAZ_PROTHEUS_TSMSOA_IDNFES OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFIDNFES
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFIDNFES
	::oWSIDNFES            := {} // Array Of  SEFAZ_PROTHEUS_TSMSOA_IDNFES():New()
Return

WSMETHOD CLONE WSCLIENT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFIDNFES
	Local oClone := SEFAZ_PROTHEUS_TSMSOA_ARRAYOFIDNFES():NEW()
	oClone:oWSIDNFES := NIL
	If ::oWSIDNFES <> NIL 
		oClone:oWSIDNFES := {}
		aEval( ::oWSIDNFES , { |x| aadd( oClone:oWSIDNFES , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFIDNFES
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_IDNFES","IDNFES",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSIDNFES , SEFAZ_PROTHEUS_TSMSOA_IDNFES():New() )
			::oWSIDNFES[len(::oWSIDNFES)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFNFEX1

WSSTRUCT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1
	WSDATA   oWSNFEX1                  AS SEFAZ_PROTHEUS_TSMSOA_NFEX1 OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1
	::oWSNFEX1             := {} // Array Of  SEFAZ_PROTHEUS_TSMSOA_NFEX1():New()
Return

WSMETHOD CLONE WSCLIENT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1
	Local oClone := SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1():NEW()
	oClone:oWSNFEX1 := NIL
	If ::oWSNFEX1 <> NIL 
		oClone:oWSNFEX1 := {}
		aEval( ::oWSNFEX1 , { |x| aadd( oClone:oWSNFEX1 , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT SEFAZ_PROTHEUS_TSMSOA_ARRAYOFNFEX1
	Local cSoap := ""
	aEval( ::oWSNFEX1 , {|x| cSoap := cSoap  +  WSSoapValue("NFEX1", x , x , "NFEX1", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure IDNFES

WSSTRUCT SEFAZ_PROTHEUS_TSMSOA_IDNFES
	WSDATA   cID                       AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SEFAZ_PROTHEUS_TSMSOA_IDNFES
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SEFAZ_PROTHEUS_TSMSOA_IDNFES
Return

WSMETHOD CLONE WSCLIENT SEFAZ_PROTHEUS_TSMSOA_IDNFES
	Local oClone := SEFAZ_PROTHEUS_TSMSOA_IDNFES():NEW()
	oClone:cID                  := ::cID
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SEFAZ_PROTHEUS_TSMSOA_IDNFES
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cID                :=  WSAdvValue( oResponse,"_ID","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure NFEX1

WSSTRUCT SEFAZ_PROTHEUS_TSMSOA_NFEX1
	WSDATA   cIDNFE                    AS string OPTIONAL
	WSDATA   cXML                      AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SEFAZ_PROTHEUS_TSMSOA_NFEX1
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SEFAZ_PROTHEUS_TSMSOA_NFEX1
Return

WSMETHOD CLONE WSCLIENT SEFAZ_PROTHEUS_TSMSOA_NFEX1
	Local oClone := SEFAZ_PROTHEUS_TSMSOA_NFEX1():NEW()
	oClone:cIDNFE               := ::cIDNFE
	oClone:cXML                 := ::cXML
Return oClone

WSMETHOD SOAPSEND WSCLIENT SEFAZ_PROTHEUS_TSMSOA_NFEX1
	Local cSoap := ""
	cSoap += WSSoapValue("IDNFE", ::cIDNFE, ::cIDNFE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("XML", ::cXML, ::cXML , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap


