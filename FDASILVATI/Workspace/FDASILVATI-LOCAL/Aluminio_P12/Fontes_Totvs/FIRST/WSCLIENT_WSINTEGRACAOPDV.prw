#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw?WSDL
Gerado em        11/13/15 13:41:22
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _PTTQFRM ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSINTEGRACAOPDV
------------------------------------------------------------------------------- */

WSCLIENT WSINTEGRACAOPDV

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CONFIRMARDADOS
	WSMETHOD CONFIRMARESTOQUE
	WSMETHOD ENVIARDADOS
	WSMETHOD ENVIARESTOQUE
	WSMETHOD GETINFOENTIDADE
	WSMETHOD OBTERDADOS
	WSMETHOD OBTERENTIDADE
	WSMETHOD OBTERESTOQUE
	WSMETHOD OBTERTOKEN
	WSMETHOD SERVICOATIVO
	WSMETHOD SETENTIDADE

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cCODIGO                   AS string
	WSDATA   cTOKEN                    AS string
	WSDATA   cINTERMEDIARIA            AS string
	WSDATA   cSTATUS                   AS string
	WSDATA   cMENSAGEM                 AS base64Binary
	WSDATA   lCONFIRMARDADOSRESULT     AS boolean
	WSDATA   dDATA                     AS date
	WSDATA   cHORA                     AS string
	WSDATA   lCONFIRMARESTOQUERESULT   AS boolean
	WSDATA   cCLASSE                   AS string
	WSDATA   cVCHAVE                   AS string
	WSDATA   cMANUTENCAO               AS string
	WSDATA   cXML                      AS base64Binary
	WSDATA   cENVIARDADOSRESULT        AS string
	WSDATA   oWSXESTOQUE               AS INTEGRACAOPDV_STRMESTOQUE
	WSDATA   lENVIARESTOQUERESULT      AS boolean
	WSDATA   cMETAINFO                 AS base64Binary
	WSDATA   cGETINFOENTIDADERESULT    AS base64Binary
	WSDATA   cFILTROCLASSE             AS string
	WSDATA   oWSOBTERDADOSRESULT       AS INTEGRACAOPDV_ARRAYOFSTRLISTADADOS
	WSDATA   cCNPJ                     AS string
	WSDATA   cISPDV                    AS string
	WSDATA   cESTACAO                  AS string
	WSDATA   cOBTERENTIDADERESULT      AS string
	WSDATA   oWSOBTERESTOQUERESULT     AS INTEGRACAOPDV_STRZESTOQUE
	WSDATA   cNOME                     AS string
	WSDATA   cDATAHORA                 AS string
	WSDATA   cASSINATURA               AS string
	WSDATA   cOBTERTOKENRESULT         AS string
	WSDATA   lSERVICOATIVORESULT       AS boolean
	WSDATA   cSETENTIDADERESULT        AS base64Binary

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTRMESTOQUE            AS INTEGRACAOPDV_STRMESTOQUE

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSINTEGRACAOPDV
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSINTEGRACAOPDV
	::oWSXESTOQUE        := INTEGRACAOPDV_STRMESTOQUE():New()
	::oWSOBTERDADOSRESULT := INTEGRACAOPDV_ARRAYOFSTRLISTADADOS():New()
	::oWSOBTERESTOQUERESULT := INTEGRACAOPDV_STRZESTOQUE():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTRMESTOQUE     := ::oWSXESTOQUE
Return

WSMETHOD RESET WSCLIENT WSINTEGRACAOPDV
	::cCODIGO            := NIL 
	::cTOKEN             := NIL 
	::cINTERMEDIARIA     := NIL 
	::cSTATUS            := NIL 
	::cMENSAGEM          := NIL 
	::lCONFIRMARDADOSRESULT := NIL 
	::dDATA              := NIL 
	::cHORA              := NIL 
	::lCONFIRMARESTOQUERESULT := NIL 
	::cCLASSE            := NIL 
	::cVCHAVE            := NIL 
	::cMANUTENCAO        := NIL 
	::cXML               := NIL 
	::cENVIARDADOSRESULT := NIL 
	::oWSXESTOQUE        := NIL 
	::lENVIARESTOQUERESULT := NIL 
	::cMETAINFO          := NIL 
	::cGETINFOENTIDADERESULT := NIL 
	::cFILTROCLASSE      := NIL 
	::oWSOBTERDADOSRESULT := NIL 
	::cCNPJ              := NIL 
	::cISPDV             := NIL 
	::cESTACAO           := NIL 
	::cOBTERENTIDADERESULT := NIL 
	::oWSOBTERESTOQUERESULT := NIL 
	::cNOME              := NIL 
	::cDATAHORA          := NIL 
	::cASSINATURA        := NIL 
	::cOBTERTOKENRESULT  := NIL 
	::lSERVICOATIVORESULT := NIL 
	::cSETENTIDADERESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTRMESTOQUE     := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSINTEGRACAOPDV
Local oClone := WSINTEGRACAOPDV():New()
	oClone:_URL          := ::_URL 
	oClone:cCODIGO       := ::cCODIGO
	oClone:cTOKEN        := ::cTOKEN
	oClone:cINTERMEDIARIA := ::cINTERMEDIARIA
	oClone:cSTATUS       := ::cSTATUS
	oClone:cMENSAGEM     := ::cMENSAGEM
	oClone:lCONFIRMARDADOSRESULT := ::lCONFIRMARDADOSRESULT
	oClone:dDATA         := ::dDATA
	oClone:cHORA         := ::cHORA
	oClone:lCONFIRMARESTOQUERESULT := ::lCONFIRMARESTOQUERESULT
	oClone:cCLASSE       := ::cCLASSE
	oClone:cVCHAVE       := ::cVCHAVE
	oClone:cMANUTENCAO   := ::cMANUTENCAO
	oClone:cXML          := ::cXML
	oClone:cENVIARDADOSRESULT := ::cENVIARDADOSRESULT
	oClone:oWSXESTOQUE   :=  IIF(::oWSXESTOQUE = NIL , NIL ,::oWSXESTOQUE:Clone() )
	oClone:lENVIARESTOQUERESULT := ::lENVIARESTOQUERESULT
	oClone:cMETAINFO     := ::cMETAINFO
	oClone:cGETINFOENTIDADERESULT := ::cGETINFOENTIDADERESULT
	oClone:cFILTROCLASSE := ::cFILTROCLASSE
	oClone:oWSOBTERDADOSRESULT :=  IIF(::oWSOBTERDADOSRESULT = NIL , NIL ,::oWSOBTERDADOSRESULT:Clone() )
	oClone:cCNPJ         := ::cCNPJ
	oClone:cISPDV        := ::cISPDV
	oClone:cESTACAO      := ::cESTACAO
	oClone:cOBTERENTIDADERESULT := ::cOBTERENTIDADERESULT
	oClone:oWSOBTERESTOQUERESULT :=  IIF(::oWSOBTERESTOQUERESULT = NIL , NIL ,::oWSOBTERESTOQUERESULT:Clone() )
	oClone:cNOME         := ::cNOME
	oClone:cDATAHORA     := ::cDATAHORA
	oClone:cASSINATURA   := ::cASSINATURA
	oClone:cOBTERTOKENRESULT := ::cOBTERTOKENRESULT
	oClone:lSERVICOATIVORESULT := ::lSERVICOATIVORESULT
	oClone:cSETENTIDADERESULT := ::cSETENTIDADERESULT

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTRMESTOQUE := oClone:oWSXESTOQUE
Return oClone

// WSDL Method CONFIRMARDADOS of Service WSINTEGRACAOPDV

WSMETHOD CONFIRMARDADOS WSSEND cCODIGO,cTOKEN,cINTERMEDIARIA,cSTATUS,cMENSAGEM WSRECEIVE lCONFIRMARDADOSRESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONFIRMARDADOS xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TOKEN", ::cTOKEN, cTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("INTERMEDIARIA", ::cINTERMEDIARIA, cINTERMEDIARIA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("STATUS", ::cSTATUS, cSTATUS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MENSAGEM", ::cMENSAGEM, cMENSAGEM , "base64Binary", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CONFIRMARDADOS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/CONFIRMARDADOS",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::lCONFIRMARDADOSRESULT :=  WSAdvValue( oXmlRet,"_CONFIRMARDADOSRESPONSE:_CONFIRMARDADOSRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CONFIRMARESTOQUE of Service WSINTEGRACAOPDV

WSMETHOD CONFIRMARESTOQUE WSSEND cCODIGO,cTOKEN,dDATA,cHORA WSRECEIVE lCONFIRMARESTOQUERESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONFIRMARESTOQUE xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TOKEN", ::cTOKEN, cTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DATA", ::dDATA, dDATA , "date", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("HORA", ::cHORA, cHORA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CONFIRMARESTOQUE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/CONFIRMARESTOQUE",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::lCONFIRMARESTOQUERESULT :=  WSAdvValue( oXmlRet,"_CONFIRMARESTOQUERESPONSE:_CONFIRMARESTOQUERESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ENVIARDADOS of Service WSINTEGRACAOPDV

WSMETHOD ENVIARDADOS WSSEND cCODIGO,cTOKEN,cCLASSE,cVCHAVE,cMANUTENCAO,cXML WSRECEIVE cENVIARDADOSRESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ENVIARDADOS xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TOKEN", ::cTOKEN, cTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CLASSE", ::cCLASSE, cCLASSE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VCHAVE", ::cVCHAVE, cVCHAVE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MANUTENCAO", ::cMANUTENCAO, cMANUTENCAO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("XML", ::cXML, cXML , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ENVIARDADOS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/ENVIARDADOS",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::cENVIARDADOSRESULT :=  WSAdvValue( oXmlRet,"_ENVIARDADOSRESPONSE:_ENVIARDADOSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ENVIARESTOQUE of Service WSINTEGRACAOPDV

WSMETHOD ENVIARESTOQUE WSSEND cCODIGO,cTOKEN,oWSXESTOQUE WSRECEIVE lENVIARESTOQUERESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ENVIARESTOQUE xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TOKEN", ::cTOKEN, cTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("XESTOQUE", ::oWSXESTOQUE, oWSXESTOQUE , "STRMESTOQUE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ENVIARESTOQUE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/ENVIARESTOQUE",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::lENVIARESTOQUERESULT :=  WSAdvValue( oXmlRet,"_ENVIARESTOQUERESPONSE:_ENVIARESTOQUERESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GETINFOENTIDADE of Service WSINTEGRACAOPDV

WSMETHOD GETINFOENTIDADE WSSEND cMETAINFO WSRECEIVE cGETINFOENTIDADERESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETINFOENTIDADE xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("METAINFO", ::cMETAINFO, cMETAINFO , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETINFOENTIDADE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/GETINFOENTIDADE",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::cGETINFOENTIDADERESULT :=  WSAdvValue( oXmlRet,"_GETINFOENTIDADERESPONSE:_GETINFOENTIDADERESULT:TEXT","base64Binary",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method OBTERDADOS of Service WSINTEGRACAOPDV

WSMETHOD OBTERDADOS WSSEND cCODIGO,cTOKEN,cFILTROCLASSE WSRECEIVE oWSOBTERDADOSRESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<OBTERDADOS xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TOKEN", ::cTOKEN, cTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FILTROCLASSE", ::cFILTROCLASSE, cFILTROCLASSE , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</OBTERDADOS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/OBTERDADOS",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::oWSOBTERDADOSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_OBTERDADOSRESPONSE:_OBTERDADOSRESULT","ARRAYOFSTRLISTADADOS",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method OBTERENTIDADE of Service WSINTEGRACAOPDV

WSMETHOD OBTERENTIDADE WSSEND cCNPJ,cISPDV,cESTACAO WSRECEIVE cOBTERENTIDADERESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<OBTERENTIDADE xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ISPDV", ::cISPDV, cISPDV , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ESTACAO", ::cESTACAO, cESTACAO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</OBTERENTIDADE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/OBTERENTIDADE",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::cOBTERENTIDADERESULT :=  WSAdvValue( oXmlRet,"_OBTERENTIDADERESPONSE:_OBTERENTIDADERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method OBTERESTOQUE of Service WSINTEGRACAOPDV

WSMETHOD OBTERESTOQUE WSSEND cCODIGO,cTOKEN WSRECEIVE oWSOBTERESTOQUERESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<OBTERESTOQUE xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TOKEN", ::cTOKEN, cTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</OBTERESTOQUE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/OBTERESTOQUE",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::oWSOBTERESTOQUERESULT:SoapRecv( WSAdvValue( oXmlRet,"_OBTERESTOQUERESPONSE:_OBTERESTOQUERESULT","STRZESTOQUE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method OBTERTOKEN of Service WSINTEGRACAOPDV

WSMETHOD OBTERTOKEN WSSEND cCODIGO,cCNPJ,cNOME,cDATAHORA,cASSINATURA WSRECEIVE cOBTERTOKENRESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<OBTERTOKEN xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NOME", ::cNOME, cNOME , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DATAHORA", ::cDATAHORA, cDATAHORA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ASSINATURA", ::cASSINATURA, cASSINATURA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</OBTERTOKEN>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/OBTERTOKEN",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::cOBTERTOKENRESULT  :=  WSAdvValue( oXmlRet,"_OBTERTOKENRESPONSE:_OBTERTOKENRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SERVICOATIVO of Service WSINTEGRACAOPDV

WSMETHOD SERVICOATIVO WSSEND cCODIGO WSRECEIVE lSERVICOATIVORESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SERVICOATIVO xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</SERVICOATIVO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/SERVICOATIVO",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::lSERVICOATIVORESULT :=  WSAdvValue( oXmlRet,"_SERVICOATIVORESPONSE:_SERVICOATIVORESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SETENTIDADE of Service WSINTEGRACAOPDV

WSMETHOD SETENTIDADE WSSEND cMETAINFO WSRECEIVE cSETENTIDADERESULT WSCLIENT WSINTEGRACAOPDV
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SETENTIDADE xmlns="http://serie1.totvs.com.br:88/wspdv/">'
cSoap += WSSoapValue("METAINFO", ::cMETAINFO, cMETAINFO , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += "</SETENTIDADE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://serie1.totvs.com.br:88/wspdv/SETENTIDADE",; 
	"DOCUMENT","http://serie1.totvs.com.br:88/wspdv/",,"1.031217",; 
	"http://serie1.totvs.com.br:88/wspdv/INTEGRACAOPDV.apw")

::Init()
::cSETENTIDADERESULT :=  WSAdvValue( oXmlRet,"_SETENTIDADERESPONSE:_SETENTIDADERESULT:TEXT","base64Binary",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STRMESTOQUE

WSSTRUCT INTEGRACAOPDV_STRMESTOQUE
	WSDATA   oWSESTOQUE                AS INTEGRACAOPDV_ARRAYOFSTRESTOQUE
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT INTEGRACAOPDV_STRMESTOQUE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT INTEGRACAOPDV_STRMESTOQUE
Return

WSMETHOD CLONE WSCLIENT INTEGRACAOPDV_STRMESTOQUE
	Local oClone := INTEGRACAOPDV_STRMESTOQUE():NEW()
	oClone:oWSESTOQUE           := IIF(::oWSESTOQUE = NIL , NIL , ::oWSESTOQUE:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT INTEGRACAOPDV_STRMESTOQUE
	Local cSoap := ""
	cSoap += WSSoapValue("ESTOQUE", ::oWSESTOQUE, ::oWSESTOQUE , "ARRAYOFSTRESTOQUE", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure ARRAYOFSTRLISTADADOS

WSSTRUCT INTEGRACAOPDV_ARRAYOFSTRLISTADADOS
	WSDATA   oWSSTRLISTADADOS          AS INTEGRACAOPDV_STRLISTADADOS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT INTEGRACAOPDV_ARRAYOFSTRLISTADADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT INTEGRACAOPDV_ARRAYOFSTRLISTADADOS
	::oWSSTRLISTADADOS     := {} // Array Of  INTEGRACAOPDV_STRLISTADADOS():New()
Return

WSMETHOD CLONE WSCLIENT INTEGRACAOPDV_ARRAYOFSTRLISTADADOS
	Local oClone := INTEGRACAOPDV_ARRAYOFSTRLISTADADOS():NEW()
	oClone:oWSSTRLISTADADOS := NIL
	If ::oWSSTRLISTADADOS <> NIL 
		oClone:oWSSTRLISTADADOS := {}
		aEval( ::oWSSTRLISTADADOS , { |x| aadd( oClone:oWSSTRLISTADADOS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT INTEGRACAOPDV_ARRAYOFSTRLISTADADOS
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STRLISTADADOS","STRLISTADADOS",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTRLISTADADOS , INTEGRACAOPDV_STRLISTADADOS():New() )
			::oWSSTRLISTADADOS[len(::oWSSTRLISTADADOS)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STRZESTOQUE

WSSTRUCT INTEGRACAOPDV_STRZESTOQUE
	WSDATA   dDATA                     AS date
	WSDATA   oWSESTOQUE                AS INTEGRACAOPDV_ARRAYOFSTRESTOQUE
	WSDATA   cHORA                     AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT INTEGRACAOPDV_STRZESTOQUE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT INTEGRACAOPDV_STRZESTOQUE
Return

WSMETHOD CLONE WSCLIENT INTEGRACAOPDV_STRZESTOQUE
	Local oClone := INTEGRACAOPDV_STRZESTOQUE():NEW()
	oClone:dDATA                := ::dDATA
	oClone:oWSESTOQUE           := IIF(::oWSESTOQUE = NIL , NIL , ::oWSESTOQUE:Clone() )
	oClone:cHORA                := ::cHORA
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT INTEGRACAOPDV_STRZESTOQUE
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDATA              :=  WSAdvValue( oResponse,"_DATA","date",NIL,"Property dDATA as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_ESTOQUE","ARRAYOFSTRESTOQUE",NIL,"Property oWSESTOQUE as s0:ARRAYOFSTRESTOQUE on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSESTOQUE := INTEGRACAOPDV_ARRAYOFSTRESTOQUE():New()
		::oWSESTOQUE:SoapRecv(oNode2)
	EndIf
	::cHORA              :=  WSAdvValue( oResponse,"_HORA","string",NIL,"Property cHORA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFSTRESTOQUE

WSSTRUCT INTEGRACAOPDV_ARRAYOFSTRESTOQUE
	WSDATA   oWSSTRESTOQUE             AS INTEGRACAOPDV_STRESTOQUE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT INTEGRACAOPDV_ARRAYOFSTRESTOQUE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT INTEGRACAOPDV_ARRAYOFSTRESTOQUE
	::oWSSTRESTOQUE        := {} // Array Of  INTEGRACAOPDV_STRESTOQUE():New()
Return

WSMETHOD CLONE WSCLIENT INTEGRACAOPDV_ARRAYOFSTRESTOQUE
	Local oClone := INTEGRACAOPDV_ARRAYOFSTRESTOQUE():NEW()
	oClone:oWSSTRESTOQUE := NIL
	If ::oWSSTRESTOQUE <> NIL 
		oClone:oWSSTRESTOQUE := {}
		aEval( ::oWSSTRESTOQUE , { |x| aadd( oClone:oWSSTRESTOQUE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT INTEGRACAOPDV_ARRAYOFSTRESTOQUE
	Local cSoap := ""
	aEval( ::oWSSTRESTOQUE , {|x| cSoap := cSoap  +  WSSoapValue("STRESTOQUE", x , x , "STRESTOQUE", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT INTEGRACAOPDV_ARRAYOFSTRESTOQUE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_STRESTOQUE","STRESTOQUE",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSTRESTOQUE , INTEGRACAOPDV_STRESTOQUE():New() )
			::oWSSTRESTOQUE[len(::oWSSTRESTOQUE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STRLISTADADOS

WSSTRUCT INTEGRACAOPDV_STRLISTADADOS
	WSDATA   cCLASSE                   AS string
	WSDATA   cINTERMEDIARIA            AS string
	WSDATA   cMANUTENCAO               AS string
	WSDATA   cORIGEM                   AS string
	WSDATA   cVCHAVE                   AS string
	WSDATA   cXML                      AS base64Binary
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT INTEGRACAOPDV_STRLISTADADOS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT INTEGRACAOPDV_STRLISTADADOS
Return

WSMETHOD CLONE WSCLIENT INTEGRACAOPDV_STRLISTADADOS
	Local oClone := INTEGRACAOPDV_STRLISTADADOS():NEW()
	oClone:cCLASSE              := ::cCLASSE
	oClone:cINTERMEDIARIA       := ::cINTERMEDIARIA
	oClone:cMANUTENCAO          := ::cMANUTENCAO
	oClone:cORIGEM              := ::cORIGEM
	oClone:cVCHAVE              := ::cVCHAVE
	oClone:cXML                 := ::cXML
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT INTEGRACAOPDV_STRLISTADADOS
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCLASSE            :=  WSAdvValue( oResponse,"_CLASSE","string",NIL,"Property cCLASSE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cINTERMEDIARIA     :=  WSAdvValue( oResponse,"_INTERMEDIARIA","string",NIL,"Property cINTERMEDIARIA as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMANUTENCAO        :=  WSAdvValue( oResponse,"_MANUTENCAO","string",NIL,"Property cMANUTENCAO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cORIGEM            :=  WSAdvValue( oResponse,"_ORIGEM","string",NIL,"Property cORIGEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cVCHAVE            :=  WSAdvValue( oResponse,"_VCHAVE","string",NIL,"Property cVCHAVE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cXML               :=  WSAdvValue( oResponse,"_XML","base64Binary",NIL,"Property cXML as s:base64Binary on SOAP Response not found.",NIL,"SB",NIL,NIL) 
Return

// WSDL Data Structure STRESTOQUE

WSSTRUCT INTEGRACAOPDV_STRESTOQUE
	WSDATA   cARMAZEM                  AS string
	WSDATA   cCHAVE                    AS string
	WSDATA   nESTOQUE                  AS float
	WSDATA   cLOTE                     AS string
	WSDATA   cORIGEM                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT INTEGRACAOPDV_STRESTOQUE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT INTEGRACAOPDV_STRESTOQUE
Return

WSMETHOD CLONE WSCLIENT INTEGRACAOPDV_STRESTOQUE
	Local oClone := INTEGRACAOPDV_STRESTOQUE():NEW()
	oClone:cARMAZEM             := ::cARMAZEM
	oClone:cCHAVE               := ::cCHAVE
	oClone:nESTOQUE             := ::nESTOQUE
	oClone:cLOTE                := ::cLOTE
	oClone:cORIGEM              := ::cORIGEM
Return oClone

WSMETHOD SOAPSEND WSCLIENT INTEGRACAOPDV_STRESTOQUE
	Local cSoap := ""
	cSoap += WSSoapValue("ARMAZEM", ::cARMAZEM, ::cARMAZEM , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CHAVE", ::cCHAVE, ::cCHAVE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ESTOQUE", ::nESTOQUE, ::nESTOQUE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOTE", ::cLOTE, ::cLOTE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ORIGEM", ::cORIGEM, ::cORIGEM , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT INTEGRACAOPDV_STRESTOQUE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cARMAZEM           :=  WSAdvValue( oResponse,"_ARMAZEM","string",NIL,"Property cARMAZEM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCHAVE             :=  WSAdvValue( oResponse,"_CHAVE","string",NIL,"Property cCHAVE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nESTOQUE           :=  WSAdvValue( oResponse,"_ESTOQUE","float",NIL,"Property nESTOQUE as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cLOTE              :=  WSAdvValue( oResponse,"_LOTE","string",NIL,"Property cLOTE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cORIGEM            :=  WSAdvValue( oResponse,"_ORIGEM","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return


