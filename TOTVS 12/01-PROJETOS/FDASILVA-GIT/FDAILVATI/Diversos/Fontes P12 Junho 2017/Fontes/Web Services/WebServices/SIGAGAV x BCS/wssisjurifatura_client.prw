#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSSISJURIFATURA.apw?WSDL
Gerado em        06/08/09 09:27:30
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _PEMZWMH ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSSISJURIFATURA
------------------------------------------------------------------------------- */

WSCLIENT WSWSSISJURIFATURA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD GETCLIENTEPEND

	WSDATA   _URL                      AS String
	WSDATA   cCODCLIENTE               AS string
	WSDATA   cLOJA                     AS string
	WSDATA   oWSGETCLIENTEPENDRESULT   AS WSSISJURIFATURA_DADOSCLIENTE

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSSISJURIFATURA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090220] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSSISJURIFATURA
	::oWSGETCLIENTEPENDRESULT := WSSISJURIFATURA_DADOSCLIENTE():New()
Return

WSMETHOD RESET WSCLIENT WSWSSISJURIFATURA
	::cCODCLIENTE        := NIL 
	::cLOJA              := NIL 
	::oWSGETCLIENTEPENDRESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSSISJURIFATURA
Local oClone := WSWSSISJURIFATURA():New()
	oClone:_URL          := ::_URL 
	oClone:cCODCLIENTE   := ::cCODCLIENTE
	oClone:cLOJA         := ::cLOJA
	oClone:oWSGETCLIENTEPENDRESULT :=  IIF(::oWSGETCLIENTEPENDRESULT = NIL , NIL ,::oWSGETCLIENTEPENDRESULT:Clone() )
Return oClone

// WSDL Method GETCLIENTEPEND of Service WSWSSISJURIFATURA

WSMETHOD GETCLIENTEPEND WSSEND cCODCLIENTE,cLOJA WSRECEIVE oWSGETCLIENTEPENDRESULT WSCLIENT WSWSSISJURIFATURA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETCLIENTEPEND xmlns="http://localhost/">'
cSoap += WSSoapValue("CODCLIENTE", ::cCODCLIENTE, cCODCLIENTE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LOJA", ::cLOJA, cLOJA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETCLIENTEPEND>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/GETCLIENTEPEND",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSSISJURIFATURA.apw")

::Init()
::oWSGETCLIENTEPENDRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETCLIENTEPENDRESPONSE:_GETCLIENTEPENDRESULT","DADOSCLIENTE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure DADOSCLIENTE

WSSTRUCT WSSISJURIFATURA_DADOSCLIENTE
	WSDATA   oWSFAT_PENDENCIA          AS WSSISJURIFATURA_ARRAYOFCLI_FAT_PENDENCIA
	WSDATA   cMENSAGEM                 AS string
	WSDATA   lTUDO_OK                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURIFATURA_DADOSCLIENTE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURIFATURA_DADOSCLIENTE
Return

WSMETHOD CLONE WSCLIENT WSSISJURIFATURA_DADOSCLIENTE
	Local oClone := WSSISJURIFATURA_DADOSCLIENTE():NEW()
	oClone:oWSFAT_PENDENCIA     := IIF(::oWSFAT_PENDENCIA = NIL , NIL , ::oWSFAT_PENDENCIA:Clone() )
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:lTUDO_OK             := ::lTUDO_OK
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURIFATURA_DADOSCLIENTE
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FAT_PENDENCIA","ARRAYOFCLI_FAT_PENDENCIA",NIL,"Property oWSFAT_PENDENCIA as s0:ARRAYOFCLI_FAT_PENDENCIA on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFAT_PENDENCIA := WSSISJURIFATURA_ARRAYOFCLI_FAT_PENDENCIA():New()
		::oWSFAT_PENDENCIA:SoapRecv(oNode1)
	EndIf
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lTUDO_OK           :=  WSAdvValue( oResponse,"_TUDO_OK","boolean",NIL,"Property lTUDO_OK as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFCLI_FAT_PENDENCIA

WSSTRUCT WSSISJURIFATURA_ARRAYOFCLI_FAT_PENDENCIA
	WSDATA   oWSCLI_FAT_PENDENCIA      AS WSSISJURIFATURA_CLI_FAT_PENDENCIA OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURIFATURA_ARRAYOFCLI_FAT_PENDENCIA
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURIFATURA_ARRAYOFCLI_FAT_PENDENCIA
	::oWSCLI_FAT_PENDENCIA := {} // Array Of  WSSISJURIFATURA_CLI_FAT_PENDENCIA():New()
Return

WSMETHOD CLONE WSCLIENT WSSISJURIFATURA_ARRAYOFCLI_FAT_PENDENCIA
	Local oClone := WSSISJURIFATURA_ARRAYOFCLI_FAT_PENDENCIA():NEW()
	oClone:oWSCLI_FAT_PENDENCIA := NIL
	If ::oWSCLI_FAT_PENDENCIA <> NIL 
		oClone:oWSCLI_FAT_PENDENCIA := {}
		aEval( ::oWSCLI_FAT_PENDENCIA , { |x| aadd( oClone:oWSCLI_FAT_PENDENCIA , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURIFATURA_ARRAYOFCLI_FAT_PENDENCIA
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLI_FAT_PENDENCIA","CLI_FAT_PENDENCIA",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSCLI_FAT_PENDENCIA , WSSISJURIFATURA_CLI_FAT_PENDENCIA():New() )
			::oWSCLI_FAT_PENDENCIA[len(::oWSCLI_FAT_PENDENCIA)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure CLI_FAT_PENDENCIA

WSSTRUCT WSSISJURIFATURA_CLI_FAT_PENDENCIA
	WSDATA   cNUM_TITULO               AS string
	WSDATA   cPARCELA                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURIFATURA_CLI_FAT_PENDENCIA
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURIFATURA_CLI_FAT_PENDENCIA
Return

WSMETHOD CLONE WSCLIENT WSSISJURIFATURA_CLI_FAT_PENDENCIA
	Local oClone := WSSISJURIFATURA_CLI_FAT_PENDENCIA():NEW()
	oClone:cNUM_TITULO          := ::cNUM_TITULO
	oClone:cPARCELA             := ::cPARCELA
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURIFATURA_CLI_FAT_PENDENCIA
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cNUM_TITULO        :=  WSAdvValue( oResponse,"_NUM_TITULO","string",NIL,"Property cNUM_TITULO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPARCELA           :=  WSAdvValue( oResponse,"_PARCELA","string",NIL,"Property cPARCELA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return


