#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/CAASCTBMOVIMENTOS.apw?WSDL
Gerado em        04/28/08 17:36:40
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _DEPZISQ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSCAASCTBMOVIMENTOS
------------------------------------------------------------------------------- */

WSCLIENT WSCAASCTBMOVIMENTOS

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CTBSALDOSDOPERIODO

	WSDATA   _URL                      AS String
	WSDATA   cUSERTOKEN                AS string
	WSDATA   oWSSALDOSDOPERIODO        AS CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO
	WSDATA   cCTBSALDOSDOPERIODORESULT AS string

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSCAAS_CTBSALDOSDOPERIODO AS CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSCAASCTBMOVIMENTOS
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.071210P-20080117] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSCAASCTBMOVIMENTOS
	::oWSSALDOSDOPERIODO := CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSCAAS_CTBSALDOSDOPERIODO := ::oWSSALDOSDOPERIODO
Return

WSMETHOD RESET WSCLIENT WSCAASCTBMOVIMENTOS
	::cUSERTOKEN         := NIL 
	::oWSSALDOSDOPERIODO := NIL 
	::cCTBSALDOSDOPERIODORESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSCAAS_CTBSALDOSDOPERIODO := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSCAASCTBMOVIMENTOS
Local oClone := WSCAASCTBMOVIMENTOS():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERTOKEN    := ::cUSERTOKEN
	oClone:oWSSALDOSDOPERIODO :=  IIF(::oWSSALDOSDOPERIODO = NIL , NIL ,::oWSSALDOSDOPERIODO:Clone() )
	oClone:cCTBSALDOSDOPERIODORESULT := ::cCTBSALDOSDOPERIODORESULT

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSCAAS_CTBSALDOSDOPERIODO := oClone:oWSSALDOSDOPERIODO
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method CTBSALDOSDOPERIODO of Service WSCAASCTBMOVIMENTOS
------------------------------------------------------------------------------- */

WSMETHOD CTBSALDOSDOPERIODO WSSEND cUSERTOKEN,oWSSALDOSDOPERIODO WSRECEIVE cCTBSALDOSDOPERIODORESULT WSCLIENT WSCAASCTBMOVIMENTOS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CTBSALDOSDOPERIODO xmlns="http://webservices.totvs.com.br/CAASctbmovimentos.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SALDOSDOPERIODO", ::oWSSALDOSDOPERIODO, oWSSALDOSDOPERIODO , "CAAS_CTBSALDOSDOPERIODO", .T. , .F., 0 ) 
cSoap += "</CTBSALDOSDOPERIODO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/CAASctbmovimentos.apw/CTBSALDOSDOPERIODO",; 
	"DOCUMENT","http://webservices.totvs.com.br/CAASctbmovimentos.apw",,"1.031217",; 
	"http://localhost/ws/CAASCTBMOVIMENTOS.apw")

::Init()
::cCTBSALDOSDOPERIODORESULT :=  WSAdvValue( oXmlRet,"_CTBSALDOSDOPERIODORESPONSE:_CTBSALDOSDOPERIODORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure CAAS_CTBSALDOSDOPERIODO
------------------------------------------------------------------------------- */

WSSTRUCT CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO
	WSDATA   cID_ENT                   AS string
	WSDATA   oWSSALDOS                 AS CAASCTBMOVIMENTOS_ARRAYOFCAAS_CTBSALDOPERIODO
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO
Return

WSMETHOD CLONE WSCLIENT CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO
	Local oClone := CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO():NEW()
	oClone:cID_ENT              := ::cID_ENT
	oClone:oWSSALDOS            := IIF(::oWSSALDOS = NIL , NIL , ::oWSSALDOS:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT CAASCTBMOVIMENTOS_CAAS_CTBSALDOSDOPERIODO
	Local cSoap := ""
	cSoap += WSSoapValue("ID_ENT", ::cID_ENT, ::cID_ENT , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("SALDOS", ::oWSSALDOS, ::oWSSALDOS , "ARRAYOFCAAS_CTBSALDOPERIODO", .T. , .F., 0 ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFCAAS_CTBSALDOPERIODO
------------------------------------------------------------------------------- */

WSSTRUCT CAASCTBMOVIMENTOS_ARRAYOFCAAS_CTBSALDOPERIODO
	WSDATA   oWSCAAS_CTBSALDOPERIODO   AS CAASCTBMOVIMENTOS_CAAS_CTBSALDOPERIODO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CAASCTBMOVIMENTOS_ARRAYOFCAAS_CTBSALDOPERIODO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CAASCTBMOVIMENTOS_ARRAYOFCAAS_CTBSALDOPERIODO
	::oWSCAAS_CTBSALDOPERIODO := {} // Array Of  CAASCTBMOVIMENTOS_CAAS_CTBSALDOPERIODO():New()
Return

WSMETHOD CLONE WSCLIENT CAASCTBMOVIMENTOS_ARRAYOFCAAS_CTBSALDOPERIODO
	Local oClone := CAASCTBMOVIMENTOS_ARRAYOFCAAS_CTBSALDOPERIODO():NEW()
	oClone:oWSCAAS_CTBSALDOPERIODO := NIL
	If ::oWSCAAS_CTBSALDOPERIODO <> NIL 
		oClone:oWSCAAS_CTBSALDOPERIODO := {}
		aEval( ::oWSCAAS_CTBSALDOPERIODO , { |x| aadd( oClone:oWSCAAS_CTBSALDOPERIODO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT CAASCTBMOVIMENTOS_ARRAYOFCAAS_CTBSALDOPERIODO
	Local cSoap := ""
	aEval( ::oWSCAAS_CTBSALDOPERIODO , {|x| cSoap := cSoap  +  WSSoapValue("CAAS_CTBSALDOPERIODO", x , x , "CAAS_CTBSALDOPERIODO", .F. , .F., 0 )  } ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure CAAS_CTBSALDOPERIODO
------------------------------------------------------------------------------- */

WSSTRUCT CAASCTBMOVIMENTOS_CAAS_CTBSALDOPERIODO
	WSDATA   cCODCTA                   AS string
	WSDATA   cDCFIN                    AS string
	WSDATA   cDCINI                    AS string
	WSDATA   dDTFIM                    AS date
	WSDATA   dDTINI                    AS date
	WSDATA   nVLCRED                   AS float
	WSDATA   nVLDEB                    AS float
	WSDATA   nVLSLDFIN                 AS float
	WSDATA   nVLSLDINI                 AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CAASCTBMOVIMENTOS_CAAS_CTBSALDOPERIODO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CAASCTBMOVIMENTOS_CAAS_CTBSALDOPERIODO
Return

WSMETHOD CLONE WSCLIENT CAASCTBMOVIMENTOS_CAAS_CTBSALDOPERIODO
	Local oClone := CAASCTBMOVIMENTOS_CAAS_CTBSALDOPERIODO():NEW()
	oClone:cCODCTA              := ::cCODCTA
	oClone:cDCFIN               := ::cDCFIN
	oClone:cDCINI               := ::cDCINI
	oClone:dDTFIM               := ::dDTFIM
	oClone:dDTINI               := ::dDTINI
	oClone:nVLCRED              := ::nVLCRED
	oClone:nVLDEB               := ::nVLDEB
	oClone:nVLSLDFIN            := ::nVLSLDFIN
	oClone:nVLSLDINI            := ::nVLSLDINI
Return oClone

WSMETHOD SOAPSEND WSCLIENT CAASCTBMOVIMENTOS_CAAS_CTBSALDOPERIODO
	Local cSoap := ""
	cSoap += WSSoapValue("CODCTA", ::cCODCTA, ::cCODCTA , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("DCFIN", ::cDCFIN, ::cDCFIN , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("DCINI", ::cDCINI, ::cDCINI , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("DTFIM", ::dDTFIM, ::dDTFIM , "date", .T. , .F., 0 ) 
	cSoap += WSSoapValue("DTINI", ::dDTINI, ::dDTINI , "date", .T. , .F., 0 ) 
	cSoap += WSSoapValue("VLCRED", ::nVLCRED, ::nVLCRED , "float", .T. , .F., 0 ) 
	cSoap += WSSoapValue("VLDEB", ::nVLDEB, ::nVLDEB , "float", .T. , .F., 0 ) 
	cSoap += WSSoapValue("VLSLDFIN", ::nVLSLDFIN, ::nVLSLDFIN , "float", .T. , .F., 0 ) 
	cSoap += WSSoapValue("VLSLDINI", ::nVLSLDINI, ::nVLSLDINI , "float", .T. , .F., 0 ) 
Return cSoap


