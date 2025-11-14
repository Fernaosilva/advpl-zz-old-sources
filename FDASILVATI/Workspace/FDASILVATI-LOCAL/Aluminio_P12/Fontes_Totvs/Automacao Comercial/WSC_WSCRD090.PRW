#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Este trecho de fonte foi criado a pedido da equipe de tecnologia apenas para suprir  Ё
//Ё uma falha do servidor.                                                               Ё
//Ё Fontes que nao contem nenhuma function (como os que contem os WebServices)           Ё
//Ё nao estavam sendo incluidos no patch.                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function ___WSCrdLCredito
Return Nil
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

/* ===============================================================================
WSDL Location    http://127.0.0.1/CRDLIMCRED.apw?WSDL
Gerado em        03/11/05 15:30:50
ObservaГУes      CСdigo-Fonte gerado por ADVPL WSDL Client 1.041104
                 AlteraГУes neste arquivo podem causar funcionamento incorreto
                 e serЦo perdidas caso o cСdigo-fonte seja gerado novamente.
=============================================================================== */

/* -------------------------------------------------------------------------------
WSDL Service WSCRDLIMCRED
------------------------------------------------------------------------------- */

WSCLIENT WSCRDLIMCRED

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD GETLIMCRED

	WSDATA   _URL                      AS String
	WSDATA   cUSRSESSIONID             AS string
	WSDATA   nNTIPO                    AS integer
	WSDATA   cCENTRADA                 AS string
	WSDATA   oWSGETLIMCREDRESULT       AS CRDLIMCRED_ARRAYOFWSLIMCRED

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSCRDLIMCRED
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O CСdigo-Fonte Client atual requer os executАveis do Protheus Build [7.00.050131A] ou superior. Atualize o Protheus ou gere o CСdigo-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSCRDLIMCRED
	::oWSGETLIMCREDRESULT := CRDLIMCRED_ARRAYOFWSLIMCRED():New()
Return

WSMETHOD RESET WSCLIENT WSCRDLIMCRED
	::cUSRSESSIONID      := NIL 
	::nNTIPO             := NIL 
	::cCENTRADA          := NIL 
	::oWSGETLIMCREDRESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSCRDLIMCRED
Local oClone := WSCRDLIMCRED():New()
	oClone:_URL          := ::_URL 
	oClone:cUSRSESSIONID := ::cUSRSESSIONID
	oClone:nNTIPO        := ::nNTIPO
	oClone:cCENTRADA     := ::cCENTRADA
	oClone:oWSGETLIMCREDRESULT :=  IIF(::oWSGETLIMCREDRESULT = NIL , NIL ,::oWSGETLIMCREDRESULT:Clone() )
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method GETLIMCRED of Service WSCRDLIMCRED
------------------------------------------------------------------------------- */

WSMETHOD GETLIMCRED WSSEND cUSRSESSIONID,nNTIPO,cCENTRADA WSRECEIVE oWSGETLIMCREDRESULT WSCLIENT WSCRDLIMCRED
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETLIMCRED xmlns="http://webservices.microsiga.com.br">'
cSoap += WSSoapValue("USRSESSIONID", ::cUSRSESSIONID, cUSRSESSIONID , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("NTIPO", ::nNTIPO, nNTIPO , "integer", .T. , .F., 0 ) 
cSoap += WSSoapValue("CENTRADA", ::cCENTRADA, cCENTRADA , "string", .T. , .F., 0 ) 
cSoap += "</GETLIMCRED>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.microsiga.com.br/GETLIMCRED",; 
	"DOCUMENT","http://webservices.microsiga.com.br",,"1.031217",; 
	"http://127.0.0.1/CRDLIMCRED.apw")

::Init()
::oWSGETLIMCREDRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETLIMCREDRESPONSE:_GETLIMCREDRESULT","ARRAYOFWSLIMCRED",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFWSLIMCRED
------------------------------------------------------------------------------- */

WSSTRUCT CRDLIMCRED_ARRAYOFWSLIMCRED
	WSDATA   oWSWSLIMCRED              AS CRDLIMCRED_WSLIMCRED OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CRDLIMCRED_ARRAYOFWSLIMCRED
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CRDLIMCRED_ARRAYOFWSLIMCRED
	::oWSWSLIMCRED         := {} // Array Of  CRDLIMCRED_WSLIMCRED():New()
Return

WSMETHOD CLONE WSCLIENT CRDLIMCRED_ARRAYOFWSLIMCRED
	Local oClone := CRDLIMCRED_ARRAYOFWSLIMCRED():NEW()
	oClone:oWSWSLIMCRED := NIL
	If ::oWSWSLIMCRED <> NIL 
		oClone:oWSWSLIMCRED := {}
		aEval( ::oWSWSLIMCRED , { |x| aadd( oClone:oWSWSLIMCRED , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CRDLIMCRED_ARRAYOFWSLIMCRED
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_WSLIMCRED","WSLIMCRED",{},NIL,.T.,"O",NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSWSLIMCRED , CRDLIMCRED_WSLIMCRED():New() )
			::oWSWSLIMCRED[len(::oWSWSLIMCRED)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure WSLIMCRED
------------------------------------------------------------------------------- */

WSSTRUCT CRDLIMCRED_WSLIMCRED
	WSDATA   nLIMCRED                  AS float
	WSDATA   nLIMUSD                   AS float
	WSDATA   cNOME                     AS string
	WSDATA   cRETORNO                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CRDLIMCRED_WSLIMCRED
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CRDLIMCRED_WSLIMCRED
Return

WSMETHOD CLONE WSCLIENT CRDLIMCRED_WSLIMCRED
	Local oClone := CRDLIMCRED_WSLIMCRED():NEW()
	oClone:nLIMCRED             := ::nLIMCRED
	oClone:nLIMUSD              := ::nLIMUSD
	oClone:cNOME                := ::cNOME
	oClone:cRETORNO             := ::cRETORNO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CRDLIMCRED_WSLIMCRED
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nLIMCRED           :=  WSAdvValue( oResponse,"_LIMCRED","float",NIL,"Property nLIMCRED as s:float on SOAP Response not found.",NIL,"N",NIL) 
	::nLIMUSD            :=  WSAdvValue( oResponse,"_LIMUSD","float",NIL,"Property nLIMUSD as s:float on SOAP Response not found.",NIL,"N",NIL) 
	::cNOME              :=  WSAdvValue( oResponse,"_NOME","string",NIL,"Property cNOME as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cRETORNO           :=  WSAdvValue( oResponse,"_RETORNO","string",NIL,"Property cRETORNO as s:string on SOAP Response not found.",NIL,"S",NIL) 
Return


