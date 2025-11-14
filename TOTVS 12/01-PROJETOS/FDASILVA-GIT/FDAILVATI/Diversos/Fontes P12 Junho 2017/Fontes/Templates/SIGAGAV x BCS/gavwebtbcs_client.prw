#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://vpcprotheus:8080/SisjuriWS/TitulosWSService?wsdl
Gerado em        06/09/09 09:07:55
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _IQNNKRP ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSTitulosWSService
------------------------------------------------------------------------------- */

WSCLIENT WSTitulosWSService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD INSERECR

	WSDATA   _URL                      AS String
	WSDATA   nNumeroTitulo             AS int
	WSDATA   nFilial                   AS int
	WSDATA   oWSTitulos                AS TitulosWSService_Titulos
	WSDATA   creturn                   AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSTitulosWSService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090220] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSTitulosWSService
	::oWSTitulos         := TitulosWSService_TITULOS():New()
Return

WSMETHOD RESET WSCLIENT WSTitulosWSService
	::nNumeroTitulo      := NIL 
	::nFilial            := NIL 
	::oWSTitulos         := NIL 
	::creturn            := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSTitulosWSService
Local oClone := WSTitulosWSService():New()
	oClone:_URL          := ::_URL 
	oClone:nNumeroTitulo := ::nNumeroTitulo
	oClone:nFilial       := ::nFilial
	oClone:oWSTitulos    :=  IIF(::oWSTitulos = NIL , NIL ,::oWSTitulos:Clone() )
	oClone:creturn       := ::creturn
Return oClone

// WSDL Method INSERECR of Service WSTitulosWSService

WSMETHOD INSERECR WSSEND nNumeroTitulo,nFilial,oWSTitulos WSRECEIVE creturn WSCLIENT WSTitulosWSService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<INSERECR xmlns="http://webservice/">'
cSoap += WSSoapValue("NumeroTitulo", ::nNumeroTitulo, nNumeroTitulo , "int", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("Filial", ::nFilial, nFilial , "int", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("Titulos", ::oWSTitulos, oWSTitulos , "Titulos", .F. , .F., 0 , NIL, .T.) 
cSoap += "</INSERECR>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://webservice/",,,; 
	"http://vpcprotheus:8080/SisjuriWS/TitulosWSService")


::Init()
::creturn  :=  WSAdvValue( oXmlRet,"_NS2_INSERECRRESPONSE:_RETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure Titulos

WSSTRUCT TitulosWSService_Titulos
	WSDATA   oWStitulo                 AS TitulosWSService_titulo OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TitulosWSService_Titulos
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TitulosWSService_Titulos
	::oWStitulo            := {} // Array Of  TitulosWSService_TITULO():New()
Return

WSMETHOD CLONE WSCLIENT TitulosWSService_Titulos
	Local oClone := TitulosWSService_Titulos():NEW()
	oClone:oWStitulo := NIL
	If ::oWStitulo <> NIL 
		oClone:oWStitulo := {}
		aEval( ::oWStitulo , { |x| aadd( oClone:oWStitulo , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT TitulosWSService_Titulos
	Local cSoap := ""
	aEval( ::oWStitulo , {|x| cSoap := cSoap  +  WSSoapValue("titulo", x , x , "titulo", .F. , .F., 0 , NIL, .T.)  } ) 
Return cSoap

// WSDL Data Structure titulo

WSSTRUCT TitulosWSService_titulo
	WSDATA   cPARCELA                  AS string OPTIONAL
	WSDATA   cDATA_VENC                AS string OPTIONAL
	WSDATA   nVALOR_HONORARIOS         AS decimal OPTIONAL
	WSDATA   nVALOR_TOTAL_RECEBIDO     AS decimal OPTIONAL
	WSDATA   nJUROS                    AS decimal OPTIONAL
	WSDATA   nMULTA                    AS decimal OPTIONAL
	WSDATA   nDESCONTO                 AS decimal OPTIONAL
	WSDATA   cDATA_RECEB               AS string OPTIONAL
	WSDATA   nPIS                      AS decimal OPTIONAL
	WSDATA   nCOFINS                   AS decimal OPTIONAL
	WSDATA   nCSLL                     AS decimal OPTIONAL
	WSDATA   nISS                      AS decimal OPTIONAL
	WSDATA   nINSS                     AS decimal OPTIONAL
	WSDATA   nIRRF                     AS decimal OPTIONAL
	WSDATA   nCOD_CLIENTE              AS int OPTIONAL
	WSDATA   nCOD_LOJA                 AS int OPTIONAL
	WSDATA   cMOEDA                    AS string OPTIONAL
	WSDATA   nVALOR_DESPESA            AS decimal OPTIONAL
	WSDATA   nSALDO                    AS decimal OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TitulosWSService_titulo
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TitulosWSService_titulo
Return

WSMETHOD CLONE WSCLIENT TitulosWSService_titulo
	Local oClone := TitulosWSService_titulo():NEW()
	oClone:cPARCELA             := ::cPARCELA
	oClone:cDATA_VENC           := ::cDATA_VENC
	oClone:nVALOR_HONORARIOS    := ::nVALOR_HONORARIOS
	oClone:nVALOR_TOTAL_RECEBIDO := ::nVALOR_TOTAL_RECEBIDO
	oClone:nJUROS               := ::nJUROS
	oClone:nMULTA               := ::nMULTA
	oClone:nDESCONTO            := ::nDESCONTO
	oClone:cDATA_RECEB          := ::cDATA_RECEB
	oClone:nPIS                 := ::nPIS
	oClone:nCOFINS              := ::nCOFINS
	oClone:nCSLL                := ::nCSLL
	oClone:nISS                 := ::nISS
	oClone:nINSS                := ::nINSS
	oClone:nIRRF                := ::nIRRF
	oClone:nCOD_CLIENTE         := ::nCOD_CLIENTE
	oClone:nCOD_LOJA            := ::nCOD_LOJA
	oClone:cMOEDA               := ::cMOEDA
	oClone:nVALOR_DESPESA       := ::nVALOR_DESPESA
	oClone:nSALDO               := ::nSALDO
Return oClone

WSMETHOD SOAPSEND WSCLIENT TitulosWSService_titulo
	Local cSoap := ""
	cSoap += WSSoapValue("PARCELA", ::cPARCELA, ::cPARCELA , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("DATA_VENC", ::cDATA_VENC, ::cDATA_VENC , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("VALOR_HONORARIOS", ::nVALOR_HONORARIOS, ::nVALOR_HONORARIOS , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("VALOR_TOTAL_RECEBIDO", ::nVALOR_TOTAL_RECEBIDO, ::nVALOR_TOTAL_RECEBIDO , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("JUROS", ::nJUROS, ::nJUROS , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("MULTA", ::nMULTA, ::nMULTA , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("DESCONTO", ::nDESCONTO, ::nDESCONTO , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("DATA_RECEB", ::cDATA_RECEB, ::cDATA_RECEB , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("PIS", ::nPIS, ::nPIS , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("COFINS", ::nCOFINS, ::nCOFINS , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("CSLL", ::nCSLL, ::nCSLL , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("ISS", ::nISS, ::nISS , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("INSS", ::nINSS, ::nINSS , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("IRRF", ::nIRRF, ::nIRRF , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("COD_CLIENTE", ::nCOD_CLIENTE, ::nCOD_CLIENTE , "int", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("COD_LOJA", ::nCOD_LOJA, ::nCOD_LOJA , "int", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("MOEDA", ::cMOEDA, ::cMOEDA , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("VALOR_DESPESA", ::nVALOR_DESPESA, ::nVALOR_DESPESA , "decimal", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("SALDO", ::nSALDO, ::nSALDO , "decimal", .F. , .F., 0 , NIL, .T.) 
Return cSoap