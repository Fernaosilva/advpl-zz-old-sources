#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.75.29:82/ws/WSSISJURICOMPENSARA.apw?WSDL
Gerado em        06/17/09 09:37:18
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _WJQABOZ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSSISJURICOMPENSARA
------------------------------------------------------------------------------- */

WSCLIENT WSWSSISJURICOMPENSARA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD GETCOMPENSARA

	WSDATA   _URL                      AS String
	WSDATA   oWSRA_PARAMETROS          AS WSSISJURICOMPENSARA_RA_INFO
	WSDATA   oWSTI_PARAMETROS          AS WSSISJURICOMPENSARA_RA_INFO
	WSDATA   oWSGETCOMPENSARARESULT    AS WSSISJURICOMPENSARA_DADOSRARETORNO

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSRA_INFO                AS WSSISJURICOMPENSARA_RA_INFO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSSISJURICOMPENSARA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090220] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSSISJURICOMPENSARA
	::oWSRA_PARAMETROS   := WSSISJURICOMPENSARA_RA_INFO():New()
	::oWSTI_PARAMETROS   := WSSISJURICOMPENSARA_RA_INFO():New()
	::oWSGETCOMPENSARARESULT := WSSISJURICOMPENSARA_DADOSRARETORNO():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSRA_INFO         := ::oWSRA_PARAMETROS
Return

WSMETHOD RESET WSCLIENT WSWSSISJURICOMPENSARA
	::oWSRA_PARAMETROS   := NIL 
	::oWSTI_PARAMETROS   := NIL 
	::oWSGETCOMPENSARARESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSRA_INFO         := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSSISJURICOMPENSARA
Local oClone := WSWSSISJURICOMPENSARA():New()
	oClone:_URL          := ::_URL 
	oClone:oWSRA_PARAMETROS :=  IIF(::oWSRA_PARAMETROS = NIL , NIL ,::oWSRA_PARAMETROS:Clone() )
	oClone:oWSTI_PARAMETROS :=  IIF(::oWSTI_PARAMETROS = NIL , NIL ,::oWSTI_PARAMETROS:Clone() )
	oClone:oWSGETCOMPENSARARESULT :=  IIF(::oWSGETCOMPENSARARESULT = NIL , NIL ,::oWSGETCOMPENSARARESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSRA_INFO    := oClone:oWSRA_PARAMETROS
Return oClone

// WSDL Method GETCOMPENSARA of Service WSWSSISJURICOMPENSARA

WSMETHOD GETCOMPENSARA WSSEND oWSRA_PARAMETROS,oWSTI_PARAMETROS WSRECEIVE oWSGETCOMPENSARARESULT WSCLIENT WSWSSISJURICOMPENSARA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETCOMPENSARA xmlns="http://172.16.75.29:82/">'
cSoap += WSSoapValue("RA_PARAMETROS", ::oWSRA_PARAMETROS, oWSRA_PARAMETROS , "RA_INFO", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TI_PARAMETROS", ::oWSTI_PARAMETROS, oWSTI_PARAMETROS , "RA_INFO", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETCOMPENSARA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.75.29:82/GETCOMPENSARA",; 
	"DOCUMENT","http://172.16.75.29:82/",,"1.031217",; 
	"http://172.16.75.29:82/ws/WSSISJURICOMPENSARA.apw")

::Init()
::oWSGETCOMPENSARARESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETCOMPENSARARESPONSE:_GETCOMPENSARARESULT","DADOSRARETORNO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure RA_INFO

WSSTRUCT WSSISJURICOMPENSARA_RA_INFO
	WSDATA   oWSDADOS                  AS WSSISJURICOMPENSARA_ARRAYOFRA_DADOS
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICOMPENSARA_RA_INFO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICOMPENSARA_RA_INFO
Return

WSMETHOD CLONE WSCLIENT WSSISJURICOMPENSARA_RA_INFO
	Local oClone := WSSISJURICOMPENSARA_RA_INFO():NEW()
	oClone:oWSDADOS             := IIF(::oWSDADOS = NIL , NIL , ::oWSDADOS:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSISJURICOMPENSARA_RA_INFO
	Local cSoap := ""
	cSoap += WSSoapValue("DADOS", ::oWSDADOS, ::oWSDADOS , "ARRAYOFRA_DADOS", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure DADOSRARETORNO

WSSTRUCT WSSISJURICOMPENSARA_DADOSRARETORNO
	WSDATA   cMENSAGEM                 AS string
	WSDATA   oWSRA_INFORMACAO          AS WSSISJURICOMPENSARA_ARRAYOFRA_RETORNO
	WSDATA   lTUDO_OK                  AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICOMPENSARA_DADOSRARETORNO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICOMPENSARA_DADOSRARETORNO
Return

WSMETHOD CLONE WSCLIENT WSSISJURICOMPENSARA_DADOSRARETORNO
	Local oClone := WSSISJURICOMPENSARA_DADOSRARETORNO():NEW()
	oClone:cMENSAGEM            := ::cMENSAGEM
	oClone:oWSRA_INFORMACAO     := IIF(::oWSRA_INFORMACAO = NIL , NIL , ::oWSRA_INFORMACAO:Clone() )
	oClone:lTUDO_OK             := ::lTUDO_OK
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURICOMPENSARA_DADOSRARETORNO
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cMENSAGEM          :=  WSAdvValue( oResponse,"_MENSAGEM","string",NIL,"Property cMENSAGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_RA_INFORMACAO","ARRAYOFRA_RETORNO",NIL,"Property oWSRA_INFORMACAO as s0:ARRAYOFRA_RETORNO on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSRA_INFORMACAO := WSSISJURICOMPENSARA_ARRAYOFRA_RETORNO():New()
		::oWSRA_INFORMACAO:SoapRecv(oNode2)
	EndIf
	::lTUDO_OK           :=  WSAdvValue( oResponse,"_TUDO_OK","boolean",NIL,"Property lTUDO_OK as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFRA_DADOS

WSSTRUCT WSSISJURICOMPENSARA_ARRAYOFRA_DADOS
	WSDATA   oWSRA_DADOS               AS WSSISJURICOMPENSARA_RA_DADOS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICOMPENSARA_ARRAYOFRA_DADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICOMPENSARA_ARRAYOFRA_DADOS
	::oWSRA_DADOS          := {} // Array Of  WSSISJURICOMPENSARA_RA_DADOS():New()
Return

WSMETHOD CLONE WSCLIENT WSSISJURICOMPENSARA_ARRAYOFRA_DADOS
	Local oClone := WSSISJURICOMPENSARA_ARRAYOFRA_DADOS():NEW()
	oClone:oWSRA_DADOS := NIL
	If ::oWSRA_DADOS <> NIL 
		oClone:oWSRA_DADOS := {}
		aEval( ::oWSRA_DADOS , { |x| aadd( oClone:oWSRA_DADOS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSISJURICOMPENSARA_ARRAYOFRA_DADOS
	Local cSoap := ""
	aEval( ::oWSRA_DADOS , {|x| cSoap := cSoap  +  WSSoapValue("RA_DADOS", x , x , "RA_DADOS", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ARRAYOFRA_RETORNO

WSSTRUCT WSSISJURICOMPENSARA_ARRAYOFRA_RETORNO
	WSDATA   oWSRA_RETORNO             AS WSSISJURICOMPENSARA_RA_RETORNO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICOMPENSARA_ARRAYOFRA_RETORNO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICOMPENSARA_ARRAYOFRA_RETORNO
	::oWSRA_RETORNO        := {} // Array Of  WSSISJURICOMPENSARA_RA_RETORNO():New()
Return

WSMETHOD CLONE WSCLIENT WSSISJURICOMPENSARA_ARRAYOFRA_RETORNO
	Local oClone := WSSISJURICOMPENSARA_ARRAYOFRA_RETORNO():NEW()
	oClone:oWSRA_RETORNO := NIL
	If ::oWSRA_RETORNO <> NIL 
		oClone:oWSRA_RETORNO := {}
		aEval( ::oWSRA_RETORNO , { |x| aadd( oClone:oWSRA_RETORNO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURICOMPENSARA_ARRAYOFRA_RETORNO
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_RA_RETORNO","RA_RETORNO",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSRA_RETORNO , WSSISJURICOMPENSARA_RA_RETORNO():New() )
			::oWSRA_RETORNO[len(::oWSRA_RETORNO)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure RA_DADOS

WSSTRUCT WSSISJURICOMPENSARA_RA_DADOS
	WSDATA   cCLIENTE                  AS string
	WSDATA   cFILIAL                   AS string
	WSDATA   cLOJA                     AS string
	WSDATA   cNUM_TITULO               AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   cPREFIXO                  AS string
	WSDATA   cTIPO                     AS string
	WSDATA   cVALOR                    AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICOMPENSARA_RA_DADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICOMPENSARA_RA_DADOS
Return

WSMETHOD CLONE WSCLIENT WSSISJURICOMPENSARA_RA_DADOS
	Local oClone := WSSISJURICOMPENSARA_RA_DADOS():NEW()
	oClone:cCLIENTE             := ::cCLIENTE
	oClone:cFILIAL              := ::cFILIAL
	oClone:cLOJA                := ::cLOJA
	oClone:cNUM_TITULO          := ::cNUM_TITULO
	oClone:cPARCELA             := ::cPARCELA
	oClone:cPREFIXO             := ::cPREFIXO
	oClone:cTIPO                := ::cTIPO
	oClone:cVALOR               := ::cVALOR
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSSISJURICOMPENSARA_RA_DADOS
	Local cSoap := ""
	cSoap += WSSoapValue("CLIENTE", ::cCLIENTE, ::cCLIENTE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FILIAL", ::cFILIAL, ::cFILIAL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOJA", ::cLOJA, ::cLOJA , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NUM_TITULO", ::cNUM_TITULO, ::cNUM_TITULO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PARCELA", ::cPARCELA, ::cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PREFIXO", ::cPREFIXO, ::cPREFIXO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TIPO", ::cTIPO, ::cTIPO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("VALOR", ::cVALOR, ::cVALOR , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure RA_RETORNO

WSSTRUCT WSSISJURICOMPENSARA_RA_RETORNO
	WSDATA   cCLIENTE                  AS string
	WSDATA   cFILIAL                   AS string
	WSDATA   cLOJA                     AS string
	WSDATA   cNUM_TITULO               AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   cPOSICAO                  AS string
	WSDATA   cPREFIXO                  AS string
	WSDATA   cTIPO                     AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSSISJURICOMPENSARA_RA_RETORNO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSSISJURICOMPENSARA_RA_RETORNO
Return

WSMETHOD CLONE WSCLIENT WSSISJURICOMPENSARA_RA_RETORNO
	Local oClone := WSSISJURICOMPENSARA_RA_RETORNO():NEW()
	oClone:cCLIENTE             := ::cCLIENTE
	oClone:cFILIAL              := ::cFILIAL
	oClone:cLOJA                := ::cLOJA
	oClone:cNUM_TITULO          := ::cNUM_TITULO
	oClone:cPARCELA             := ::cPARCELA
	oClone:cPOSICAO             := ::cPOSICAO
	oClone:cPREFIXO             := ::cPREFIXO
	oClone:cTIPO                := ::cTIPO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSSISJURICOMPENSARA_RA_RETORNO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCLIENTE           :=  WSAdvValue( oResponse,"_CLIENTE","string",NIL,"Property cCLIENTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cFILIAL            :=  WSAdvValue( oResponse,"_FILIAL","string",NIL,"Property cFILIAL as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cLOJA              :=  WSAdvValue( oResponse,"_LOJA","string",NIL,"Property cLOJA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cNUM_TITULO        :=  WSAdvValue( oResponse,"_NUM_TITULO","string",NIL,"Property cNUM_TITULO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPARCELA           :=  WSAdvValue( oResponse,"_PARCELA","string",NIL,"Property cPARCELA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPOSICAO           :=  WSAdvValue( oResponse,"_POSICAO","string",NIL,"Property cPOSICAO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPREFIXO           :=  WSAdvValue( oResponse,"_PREFIXO","string",NIL,"Property cPREFIXO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTIPO              :=  WSAdvValue( oResponse,"_TIPO","string",NIL,"Property cTIPO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return