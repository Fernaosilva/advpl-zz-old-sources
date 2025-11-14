#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.75.29:82/ws/WSSISJURICONSULTARA.apw?WSDL
Gerado em        06/16/09 15:58:57
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _ZLOMJQM ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSSISJURICONSULTARA
------------------------------------------------------------------------------- */

WSCLIENT WSWSSISJURICONSULTARA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD GETCLIENTERA

	WSDATA   _URL                      AS String
	WSDATA   cCODCLIENTE               AS string
	WSDATA   cLOJA                     AS string
	WSDATA   oWSGETCLIENTERARESULT     AS WSSISJURICONSULTARA_DADOSRETORNO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSSISJURICONSULTARA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090220] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSSISJURICONSULTARA
	::oWSGETCLIENTERARESULT := WSSISJURICONSULTARA_DADOSRETORNO():New()
Return

WSMETHOD RESET WSCLIENT WSWSSISJURICONSULTARA
	::cCODCLIENTE        := NIL 
	::cLOJA              := NIL 
	::oWSGETCLIENTERARESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSSISJURICONSULTARA
Local oClone := WSWSSISJURICONSULTARA():New()
	oClone:_URL          := ::_URL 
	oClone:cCODCLIENTE   := ::cCODCLIENTE
	oClone:cLOJA         := ::cLOJA
	oClone:oWSGETCLIENTERARESULT :=  IIF(::oWSGETCLIENTERARESULT = NIL , NIL ,::oWSGETCLIENTERARESULT:Clone() )
Return oClone

// WSDL Method GETCLIENTERA of Service WSWSSISJURICONSULTARA

WSMETHOD GETCLIENTERA WSSEND cCODCLIENTE,cLOJA WSRECEIVE oWSGETCLIENTERARESULT WSCLIENT WSWSSISJURICONSULTARA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETCLIENTERA xmlns="http://172.16.75.29:82/">'
cSoap += WSSoapValue("CODCLIENTE", ::cCODCLIENTE, cCODCLIENTE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LOJA", ::cLOJA, cLOJA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETCLIENTERA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.75.29:82/GETCLIENTERA",; 
	"DOCUMENT","http://172.16.75.29:82/",,"1.031217",; 
	"http://172.16.75.29:82/ws/WSSISJURICONSULTARA.apw")

::Init()
::oWSGETCLIENTERARESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETCLIENTERARESPONSE:_GETCLIENTERARESULT","DADOSRETORNO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure DADOSRETORNO

WSSTRUCT WSSISJURICONSULTARA_DADOSRETORNO
	WSDATA   cMENSAGEM                 AS string
	WSDATA   oWSRA_PENDENTES           AS WSSISJURICONSULTARA_ARRAYOFRA_PENDENCIA
	WSDATA   lTUDO_OK                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICONSULTARA_DADOSRETORNO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICONSULTARA_DADOSRETORNO
Return

WSMETHOD CLONE WSCLIENT WSSISJURICONSULTARA_DADOSRETORNO
	Local oClone := WSSISJURICONSULTARA_DADOSRETORNO():NEW()
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:oWSRA_PENDENTES      := IIF(::oWSRA_PENDENTES = NIL , NIL , ::oWSRA_PENDENTES:Clone() )
	oClone:lTUDO_OK             := ::lTUDO_OK
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURICONSULTARA_DADOSRETORNO
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_RA_PENDENTES","ARRAYOFRA_PENDENCIA",NIL,"Property oWSRA_PENDENTES as s0:ARRAYOFRA_PENDENCIA on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSRA_PENDENTES := WSSISJURICONSULTARA_ARRAYOFRA_PENDENCIA():New()
		::oWSRA_PENDENTES:SoapRecv(oNode2)
	EndIf
	::lTUDO_OK           :=  WSAdvValue( oResponse,"_TUDO_OK","boolean",NIL,"Property lTUDO_OK as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFRA_PENDENCIA

WSSTRUCT WSSISJURICONSULTARA_ARRAYOFRA_PENDENCIA
	WSDATA   oWSRA_PENDENCIA           AS WSSISJURICONSULTARA_RA_PENDENCIA OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICONSULTARA_ARRAYOFRA_PENDENCIA
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICONSULTARA_ARRAYOFRA_PENDENCIA
	::oWSRA_PENDENCIA      := {} // Array Of  WSSISJURICONSULTARA_RA_PENDENCIA():New()
Return

WSMETHOD CLONE WSCLIENT WSSISJURICONSULTARA_ARRAYOFRA_PENDENCIA
	Local oClone := WSSISJURICONSULTARA_ARRAYOFRA_PENDENCIA():NEW()
	oClone:oWSRA_PENDENCIA := NIL
	If ::oWSRA_PENDENCIA <> NIL 
		oClone:oWSRA_PENDENCIA := {}
		aEval( ::oWSRA_PENDENCIA , { |x| aadd( oClone:oWSRA_PENDENCIA , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURICONSULTARA_ARRAYOFRA_PENDENCIA
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_RA_PENDENCIA","RA_PENDENCIA",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSRA_PENDENCIA , WSSISJURICONSULTARA_RA_PENDENCIA():New() )
			::oWSRA_PENDENCIA[len(::oWSRA_PENDENCIA)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure RA_PENDENCIA

WSSTRUCT WSSISJURICONSULTARA_RA_PENDENCIA
	WSDATA   cFILIAL                   AS string
	WSDATA   cNUM_TITULO               AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   cPREFIXO                  AS string
	WSDATA   nSALDO                    AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICONSULTARA_RA_PENDENCIA
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICONSULTARA_RA_PENDENCIA
Return

WSMETHOD CLONE WSCLIENT WSSISJURICONSULTARA_RA_PENDENCIA
	Local oClone := WSSISJURICONSULTARA_RA_PENDENCIA():NEW()
	oClone:cFILIAL              := ::cFILIAL
	oClone:cNUM_TITULO          := ::cNUM_TITULO
	oClone:cPARCELA             := ::cPARCELA
	oClone:cPREFIXO             := ::cPREFIXO
	oClone:nSALDO               := ::nSALDO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURICONSULTARA_RA_PENDENCIA
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cFILIAL            :=  WSAdvValue( oResponse,"_FILIAL","string",NIL,"Property cFILIAL as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNUM_TITULO        :=  WSAdvValue( oResponse,"_NUM_TITULO","string",NIL,"Property cNUM_TITULO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPARCELA           :=  WSAdvValue( oResponse,"_PARCELA","string",NIL,"Property cPARCELA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPREFIXO           :=  WSAdvValue( oResponse,"_PREFIXO","string",NIL,"Property cPREFIXO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nSALDO             :=  WSAdvValue( oResponse,"_SALDO","float",NIL,"Property nSALDO as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return