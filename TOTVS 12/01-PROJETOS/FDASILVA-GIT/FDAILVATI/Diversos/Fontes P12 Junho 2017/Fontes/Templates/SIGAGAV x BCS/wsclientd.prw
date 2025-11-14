#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://192.168.11.8:8084/SisjuriWS/DespesaWSService?wsdl
Gerado em        12/15/11 13:48:31
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.110425
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _CKKRIMO ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSDespesaWSService
------------------------------------------------------------------------------- */

WSCLIENT WSDespesaWSService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD INSEREDESPESA
	WSMETHOD ALTERADESPESA
	WSMETHOD EXCLUIDESPESA

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   cdescricao                AS string
	WSDATA   ctimekeeper               AS string
	WSDATA   cgrupo                    AS string
	WSDATA   ccodigodespesa            AS string
	WSDATA   crateiodespesa            AS string
	WSDATA   ntipo                     AS decimal
	WSDATA   cmoeda                    AS string
	WSDATA   nvalor                    AS double
	WSDATA   cdata                     AS dateTime
	WSDATA   ncodcliente               AS decimal
	WSDATA   ncodcaso                  AS decimal
	WSDATA   nquantidade               AS decimal
	WSDATA   cfilial                   AS string
	WSDATA   creturn                   AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSDespesaWSService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.101202A-20110330] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSDespesaWSService
Return

WSMETHOD RESET WSCLIENT WSDespesaWSService
	::cdescricao         := NIL 
	::ctimekeeper        := NIL 
	::cgrupo             := NIL 
	::ccodigodespesa     := NIL 
	::crateiodespesa     := NIL 
	::ntipo              := NIL 
	::cmoeda             := NIL 
	::nvalor             := NIL 
	::cdata              := NIL 
	::ncodcliente        := NIL 
	::ncodcaso           := NIL 
	::nquantidade        := NIL 
	::cfilial            := NIL 
	::creturn            := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSDespesaWSService
Local oClone := WSDespesaWSService():New()
	oClone:_URL          := ::_URL 
	oClone:cdescricao    := ::cdescricao
	oClone:ctimekeeper   := ::ctimekeeper
	oClone:cgrupo        := ::cgrupo
	oClone:ccodigodespesa := ::ccodigodespesa
	oClone:crateiodespesa := ::crateiodespesa
	oClone:ntipo         := ::ntipo
	oClone:cmoeda        := ::cmoeda
	oClone:nvalor        := ::nvalor
	oClone:cdata         := ::cdata
	oClone:ncodcliente   := ::ncodcliente
	oClone:ncodcaso      := ::ncodcaso
	oClone:nquantidade   := ::nquantidade
	oClone:cfilial       := ::cfilial
	oClone:creturn       := ::creturn
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method INSEREDESPESA of Service WSDespesaWSService
------------------------------------------------------------------------------- */

WSMETHOD INSEREDESPESA WSSEND cdescricao,ctimekeeper,cgrupo,ccodigodespesa,crateiodespesa,ntipo,cmoeda,nvalor,cdata,ncodcliente,ncodcaso,nquantidade,cfilial WSRECEIVE creturn WSCLIENT WSDespesaWSService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<INSEREDESPESA xmlns="http://webservice/">'
cSoap += WSSoapValue("descricao", ::cdescricao, cdescricao , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("timekeeper", ::ctimekeeper, ctimekeeper , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("grupo", ::cgrupo, cgrupo , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("codigodespesa", ::ccodigodespesa, ccodigodespesa , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("rateiodespesa", ::crateiodespesa, crateiodespesa , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("tipo", ::ntipo, ntipo , "decimal", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("moeda", ::cmoeda, cmoeda , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("valor", ::nvalor, nvalor , "double", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("data", ::cdata, cdata , "dateTime", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("codcliente", ::ncodcliente, ncodcliente , "decimal", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("codcaso", ::ncodcaso, ncodcaso , "decimal", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("quantidade", ::nquantidade, nquantidade , "decimal", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("filial", ::cfilial, cfilial , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += "</INSEREDESPESA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://webservice/",,,; 
	"http://192.168.11.8:8084/SisjuriWS/DespesaWSService")

::Init()
::creturn            :=  WSAdvValue( oXmlRet,"_NS2_INSEREDESPESARESPONSE:_RETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ALTERADESPESA of Service WSDespesaWSService
------------------------------------------------------------------------------- */

WSMETHOD ALTERADESPESA WSSEND cdescricao,ctimekeeper,cgrupo,ccodigodespesa,crateiodespesa,ntipo,cmoeda,nvalor,cdata,ncodcliente,ncodcaso,nquantidade,cfilial WSRECEIVE creturn WSCLIENT WSDespesaWSService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ALTERADESPESA xmlns="http://webservice/">'
cSoap += WSSoapValue("descricao", ::cdescricao, cdescricao , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("timekeeper", ::ctimekeeper, ctimekeeper , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("grupo", ::cgrupo, cgrupo , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("codigodespesa", ::ccodigodespesa, ccodigodespesa , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("rateiodespesa", ::crateiodespesa, crateiodespesa , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("tipo", ::ntipo, ntipo , "decimal", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("moeda", ::cmoeda, cmoeda , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("valor", ::nvalor, nvalor , "double", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("data", ::cdata, cdata , "dateTime", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("codcliente", ::ncodcliente, ncodcliente , "decimal", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("codcaso", ::ncodcaso, ncodcaso , "decimal", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("quantidade", ::nquantidade, nquantidade , "decimal", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("filial", ::cfilial, cfilial , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += "</ALTERADESPESA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://webservice/",,,; 
	"http://192.168.11.8:8084/SisjuriWS/DespesaWSService")

::Init()
::creturn            :=  WSAdvValue( oXmlRet,"_NS2_ALTERADESPESARESPONSE:_RETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method EXCLUIDESPESA of Service WSDespesaWSService
------------------------------------------------------------------------------- */

WSMETHOD EXCLUIDESPESA WSSEND cgrupo,ccodigodespesa,crateiodespesa WSRECEIVE creturn WSCLIENT WSDespesaWSService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<EXCLUIDESPESA xmlns="http://webservice/">'
cSoap += WSSoapValue("grupo", ::cgrupo, cgrupo , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("codigodespesa", ::ccodigodespesa, ccodigodespesa , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("rateiodespesa", ::crateiodespesa, crateiodespesa , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += "</EXCLUIDESPESA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://webservice/",,,; 
	"http://192.168.11.8:8084/SisjuriWS/DespesaWSService")

::Init()
::creturn            :=  WSAdvValue( oXmlRet,"_NS2_EXCLUIDESPESARESPONSE:_RETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.