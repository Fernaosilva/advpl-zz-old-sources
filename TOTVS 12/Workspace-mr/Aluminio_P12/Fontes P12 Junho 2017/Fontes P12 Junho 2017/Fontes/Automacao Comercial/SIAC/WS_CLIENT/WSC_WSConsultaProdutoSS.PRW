#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://spod2899/SiacStoreEJB/ConsultaProdutoServiceBean?wsdl
Gerado em        05/27/13 17:36:01
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.111215
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _MNZSJHQ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSConsultaProdutoServiceService
------------------------------------------------------------------------------- */

WSCLIENT WSConsultaProdutoServiceService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD consultaProduto

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSConsultaProdutoRequest_1 AS ConsultaProdutoServiceService_ConsultaProdutoRequest
	WSDATA   oWSresult                 AS ConsultaProdutoServiceService_ConsultaProdutoResponse

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSConsultaProdutoServiceService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.111010P-20120120] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSConsultaProdutoServiceService
	::oWSConsultaProdutoRequest_1 := ConsultaProdutoServiceService_CONSULTAPRODUTOREQUEST():New()
	::oWSresult          := ConsultaProdutoServiceService_CONSULTAPRODUTORESPONSE():New()
Return

WSMETHOD RESET WSCLIENT WSConsultaProdutoServiceService
	::oWSConsultaProdutoRequest_1 := NIL 
	::oWSresult          := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSConsultaProdutoServiceService
Local oClone := WSConsultaProdutoServiceService():New()
	oClone:_URL          := ::_URL 
	oClone:oWSConsultaProdutoRequest_1 :=  IIF(::oWSConsultaProdutoRequest_1 = NIL , NIL ,::oWSConsultaProdutoRequest_1:Clone() )
	oClone:oWSresult     :=  IIF(::oWSresult = NIL , NIL ,::oWSresult:Clone() )
Return oClone

// WSDL Method consultaProduto of Service WSConsultaProdutoServiceService

WSMETHOD consultaProduto WSSEND oWSConsultaProdutoRequest_1 WSRECEIVE oWSresult WSCLIENT WSConsultaProdutoServiceService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

//cSoap += '<consultaProduto xmlns="http://ejb.consulta.ws.produto.siac.itautec.com/jaws">'
//cSoap += '<jaws:consultaProduto xmlns="http://ejb.consulta.ws.produto.siac.itautec.com/jaws">'

cSoap += '<consultaProduto xmlns="http://ejb.consulta.ws.produto.siac.itautec.com/jaws" '
cSoap += 'xmlns:jaws="http://ejb.consulta.ws.produto.siac.itautec.com/jaws" '
cSoap += 'xmlns:jaws1="http://to.consulta.ws.produto.siac.itautec.com/jaws">'

cSoap += WSSoapValue("jaws:ConsultaProdutoRequest_1", ::oWSConsultaProdutoRequest_1, oWSConsultaProdutoRequest_1 , "ConsultaProdutoRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</consultaProduto>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://ejb.consulta.ws.produto.siac.itautec.com/jaws",,,; 
	"http://SPOD2899:8080/SiacStoreEJB/ConsultaProdutoServiceBean")

::Init()
::oWSresult:SoapRecv( WSAdvValue( oXmlRet,"_NS1_CONSULTAPRODUTORESPONSE:_NS1_RESULT","ns1:ConsultaProdutoResponse",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ConsultaProdutoRequest

WSSTRUCT ConsultaProdutoServiceService_ConsultaProdutoRequest
	WSDATA   ncodigoCategoria          AS int OPTIONAL
	WSDATA   ncodigoLoja               AS short OPTIONAL
	WSDATA   nlistaCodigosProdutos     AS long OPTIONAL
	WSDATA   csenha                    AS string OPTIONAL
	WSDATA   cusuario                  AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoRequest
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoRequest
	::nlistaCodigosProdutos := {} // Array Of  0
Return

WSMETHOD CLONE WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoRequest
	Local oClone := ConsultaProdutoServiceService_ConsultaProdutoRequest():NEW()
	oClone:ncodigoCategoria     := ::ncodigoCategoria
	oClone:ncodigoLoja          := ::ncodigoLoja
	oClone:nlistaCodigosProdutos := IIf(::nlistaCodigosProdutos <> NIL , aClone(::nlistaCodigosProdutos) , NIL )
	oClone:csenha               := ::csenha
	oClone:cusuario             := ::cusuario
Return oClone

WSMETHOD SOAPSEND WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoRequest
	Local cSoap := ""
	cSoap += WSSoapValue("jaws1:codigoCategoria", ::ncodigoCategoria, ::ncodigoCategoria , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("jaws1:codigoLoja", ::ncodigoLoja, ::ncodigoLoja , "short", .F. , .F., 0 , NIL, .F.) 
	aEval( ::nlistaCodigosProdutos , {|x| cSoap := cSoap  +  WSSoapValue("jaws1:listaCodigosProdutos", x , x , "long", .F. , .F., 0 , NIL, .F.)  } ) 
	cSoap += WSSoapValue("jaws1:senha", ::csenha, ::csenha , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("jaws1:usuario", ::cusuario, ::cusuario , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure ConsultaProdutoResponse

WSSTRUCT ConsultaProdutoServiceService_ConsultaProdutoResponse
	WSDATA   oWSlistaProdutos          AS ConsultaProdutoServiceService_ConsultaProduto OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoResponse
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoResponse
	::oWSlistaProdutos     := {} // Array Of  ConsultaProdutoServiceService_CONSULTAPRODUTO():New()
Return

WSMETHOD CLONE WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoResponse
	Local oClone := ConsultaProdutoServiceService_ConsultaProdutoResponse():NEW()
	oClone:oWSlistaProdutos := NIL
	If ::oWSlistaProdutos <> NIL 
		oClone:oWSlistaProdutos := {}
		aEval( ::oWSlistaProdutos , { |x| aadd( oClone:oWSlistaProdutos , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoResponse
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_LISTAPRODUTOS","ConsultaProduto",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSlistaProdutos , ConsultaProdutoServiceService_ConsultaProduto():New() )
			::oWSlistaProdutos[len(::oWSlistaProdutos)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ConsultaProduto

WSSTRUCT ConsultaProdutoServiceService_ConsultaProduto
	WSDATA   ncodigoRetorno            AS short OPTIONAL
	WSDATA   oWSdetalhesProduto        AS ConsultaProdutoServiceService_ConsultaProdutoDetalhe OPTIONAL
	WSDATA   oWSdetalhesProdutoAssociado AS ConsultaProdutoServiceService_ConsultaProdutoDetalhe OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ConsultaProdutoServiceService_ConsultaProduto
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ConsultaProdutoServiceService_ConsultaProduto
Return

WSMETHOD CLONE WSCLIENT ConsultaProdutoServiceService_ConsultaProduto
	Local oClone := ConsultaProdutoServiceService_ConsultaProduto():NEW()
	oClone:ncodigoRetorno       := ::ncodigoRetorno
	oClone:oWSdetalhesProduto   := IIF(::oWSdetalhesProduto = NIL , NIL , ::oWSdetalhesProduto:Clone() )
	oClone:oWSdetalhesProdutoAssociado := IIF(::oWSdetalhesProdutoAssociado = NIL , NIL , ::oWSdetalhesProdutoAssociado:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ConsultaProdutoServiceService_ConsultaProduto
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	//::ncodigoRetorno     :=  WSAdvValue( oResponse,"_CODIGORETORNO","short",NIL,NIL,NIL,"N",NIL,NIL) 
	::ncodigoRetorno     :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_CODIGORETORNO","short",NIL,NIL,NIL,"N",NIL,NIL) 
	//oNode2 :=  WSAdvValue( oResponse,"_DETALHESPRODUTO","ConsultaProdutoDetalhe",NIL,NIL,NIL,"O",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_DETALHESPRODUTO","ConsultaProdutoDetalhe",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSdetalhesProduto := ConsultaProdutoServiceService_ConsultaProdutoDetalhe():New()
		::oWSdetalhesProduto:SoapRecv(oNode2)
	EndIf
	//oNode3 :=  WSAdvValue( oResponse,"_DETALHESPRODUTOASSOCIADO","ConsultaProdutoDetalhe",NIL,NIL,NIL,"O",NIL,NIL) 
	oNode3 :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_DETALHESPRODUTOASSOCIADO","ConsultaProdutoDetalhe",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSdetalhesProdutoAssociado := ConsultaProdutoServiceService_ConsultaProdutoDetalhe():New()
		::oWSdetalhesProdutoAssociado:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure ConsultaProdutoDetalhe

WSSTRUCT ConsultaProdutoServiceService_ConsultaProdutoDetalhe
	WSDATA   ncodGrupo                 AS int OPTIONAL
	WSDATA   ncodSecao                 AS int OPTIONAL
	WSDATA   ncodSubGrupo              AS int OPTIONAL
	WSDATA   ncodigoCategoria          AS short OPTIONAL
	WSDATA   ncodigoInterno            AS long OPTIONAL
	WSDATA   ncodigoPromocao           AS int OPTIONAL
	WSDATA   cdescEmbalagem            AS string OPTIONAL
	WSDATA   cdescricao                AS string OPTIONAL
	WSDATA   lindicAceitaDesconto      AS boolean OPTIONAL
	WSDATA   lindicAlertaQuantidade    AS boolean OPTIONAL
	WSDATA   lindicMarcaPropria        AS boolean OPTIONAL
	WSDATA   lindicPisCofins           AS boolean OPTIONAL
	WSDATA   lindicProducaoPropria     AS boolean OPTIONAL
	WSDATA   lindicQtdeAutorizada      AS boolean OPTIONAL
	WSDATA   lindicQtdeObrigatoria     AS boolean OPTIONAL
	WSDATA   lindicTemProdutoAssociado AS boolean OPTIONAL
	WSDATA   clegendaTributacao        AS string OPTIONAL
	WSDATA   corigemProduto            AS string OPTIONAL
	WSDATA   npreco                    AS double OPTIONAL
	WSDATA   nprecoCusto               AS double OPTIONAL
	WSDATA   nprecoPromocional         AS double OPTIONAL
	WSDATA   nprecoTotal               AS double OPTIONAL
	WSDATA   nquantidade               AS double OPTIONAL
	WSDATA   csimboloUniMedida         AS string OPTIONAL
	WSDATA   ntipoProduto              AS short OPTIONAL
	WSDATA   ntipoPromocao             AS short OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoDetalhe
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoDetalhe
Return

WSMETHOD CLONE WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoDetalhe
	Local oClone := ConsultaProdutoServiceService_ConsultaProdutoDetalhe():NEW()
	oClone:ncodGrupo            := ::ncodGrupo
	oClone:ncodSecao            := ::ncodSecao
	oClone:ncodSubGrupo         := ::ncodSubGrupo
	oClone:ncodigoCategoria     := ::ncodigoCategoria
	oClone:ncodigoInterno       := ::ncodigoInterno
	oClone:ncodigoPromocao      := ::ncodigoPromocao
	oClone:cdescEmbalagem       := ::cdescEmbalagem
	oClone:cdescricao           := ::cdescricao
	oClone:lindicAceitaDesconto := ::lindicAceitaDesconto
	oClone:lindicAlertaQuantidade := ::lindicAlertaQuantidade
	oClone:lindicMarcaPropria   := ::lindicMarcaPropria
	oClone:lindicPisCofins      := ::lindicPisCofins
	oClone:lindicProducaoPropria := ::lindicProducaoPropria
	oClone:lindicQtdeAutorizada := ::lindicQtdeAutorizada
	oClone:lindicQtdeObrigatoria := ::lindicQtdeObrigatoria
	oClone:lindicTemProdutoAssociado := ::lindicTemProdutoAssociado
	oClone:clegendaTributacao   := ::clegendaTributacao
	oClone:corigemProduto       := ::corigemProduto
	oClone:npreco               := ::npreco
	oClone:nprecoCusto          := ::nprecoCusto
	oClone:nprecoPromocional    := ::nprecoPromocional
	oClone:nprecoTotal          := ::nprecoTotal
	oClone:nquantidade          := ::nquantidade
	oClone:csimboloUniMedida    := ::csimboloUniMedida
	oClone:ntipoProduto         := ::ntipoProduto
	oClone:ntipoPromocao        := ::ntipoPromocao
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ConsultaProdutoServiceService_ConsultaProdutoDetalhe
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ncodGrupo          :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_CODGRUPO","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::ncodSecao          :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_CODSECAO","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::ncodSubGrupo       :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_CODSUBGRUPO","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::ncodigoCategoria   :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_CODIGOCATEGORIA","short",NIL,NIL,NIL,"N",NIL,NIL) 
	::ncodigoInterno     :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_CODIGOINTERNO","long",NIL,NIL,NIL,"N",NIL,NIL) 
	::ncodigoPromocao    :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_CODIGOPROMOCAO","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::cdescEmbalagem     :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_DESCEMBALAGEM","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdescricao         :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_DESCRICAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::lindicAceitaDesconto :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_INDICACEITADESCONTO","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lindicAlertaQuantidade :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_INDICALERTAQUANTIDADE","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lindicMarcaPropria :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_INDICMARCAPROPRIA","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lindicPisCofins    :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_INDICPISCOFINS","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lindicProducaoPropria :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_INDICPRODUCAOPROPRIA","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lindicQtdeAutorizada :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_INDICQTDEAUTORIZADA","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lindicQtdeObrigatoria :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_INDICQTDEOBRIGATORIA","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lindicTemProdutoAssociado :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_INDICTEMPRODUTOASSOCIADO","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::clegendaTributacao :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_LEGENDATRIBUTACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::corigemProduto     :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_ORIGEMPRODUTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::npreco             :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_PRECO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::nprecoCusto        :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_PRECOCUSTO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::nprecoPromocional  :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_PRECOPROMOCIONAL","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::nprecoTotal        :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_PRECOTOTAL","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::nquantidade        :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_QUANTIDADE","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::csimboloUniMedida  :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_SIMBOLOUNIMEDIDA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ntipoProduto       :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_TIPOPRODUTO","short",NIL,NIL,NIL,"N",NIL,NIL) 
	::ntipoPromocao      :=  WSAdvValue( oResponse,"_NS_LISTAPRODUTOS_TIPOPROMOCAO","short",NIL,NIL,NIL,"N",NIL,NIL) 
Return


