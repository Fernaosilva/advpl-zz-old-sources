#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://10.50.9.239/ProtheusEJB/ProdutoWSDL?wsdl
Gerado em        09/20/12 10:38:11
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.111215
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _WKUQJPR ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSProdutoService
------------------------------------------------------------------------------- */

WSCLIENT WSProdutoService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ExecManterProdutos

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSProdutoWsTO            AS ProdutoService_ProdutoWsTO
	WSDATA   oWSRetornoWsTO            AS ProdutoService_RetornoWsTO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSProdutoService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.111010P-20120120] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSProdutoService
	::oWSProdutoWsTO     := ProdutoService_PRODUTOWSTO():New()
	::oWSRetornoWsTO     := ProdutoService_RETORNOWSTO():New()
Return

WSMETHOD RESET WSCLIENT WSProdutoService
	::oWSProdutoWsTO     := NIL 
	::oWSRetornoWsTO     := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSProdutoService
Local oClone := WSProdutoService():New()
	oClone:_URL          := ::_URL 
	oClone:oWSProdutoWsTO :=  IIF(::oWSProdutoWsTO = NIL , NIL ,::oWSProdutoWsTO:Clone() )
	oClone:oWSRetornoWsTO :=  IIF(::oWSRetornoWsTO = NIL , NIL ,::oWSRetornoWsTO:Clone() )
Return oClone

// WSDL Method ExecManterProdutos of Service WSProdutoService

WSMETHOD ExecManterProdutos WSSEND oWSProdutoWsTO WSRECEIVE oWSRetornoWsTO WSCLIENT WSProdutoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ExecManterProdutos xmlns="http://ejb.produto.ws.protheuspos.itautec.com/jaws">'
cSoap += WSSoapValue("ProdutoWsTO", ::oWSProdutoWsTO, oWSProdutoWsTO , "ProdutoWsTO", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ExecManterProdutos>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://ejb.produto.ws.protheuspos.itautec.com/jaws",,,; 
	"http://RI188826D:8080/ProtheusEJB/ProdutoWSDL")

::Init()
::oWSRetornoWsTO:SoapRecv( WSAdvValue( oXmlRet,"_NS1_EXECMANTERPRODUTOSRESPONSE:_NS1_RETORNOWSTO","ns1:RetornoWsTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ProdutoWsTO

WSSTRUCT ProdutoService_ProdutoWsTO
	WSDATA   cempresaFilial            AS string OPTIONAL
	WSDATA   cgrupoEmpresa             AS string OPTIONAL
	WSDATA   cloja                     AS string OPTIONAL
	WSDATA   oWSpluCodigosWsTO         AS ProdutoService_PluCodigosWsTO OPTIONAL
	WSDATA   oWSpluPrecosLojaWsTO      AS ProdutoService_PluPrecosLojaWsTO OPTIONAL
	WSDATA   oWSpluProdutosAssociadoWsTO AS ProdutoService_PluProdutosAssociadoWsTO OPTIONAL
	WSDATA   oWSpluProdutosLojaWsTO    AS ProdutoService_PluProdutosLojaWsTO OPTIONAL
	WSDATA   oWSpluProdutosWsTO        AS ProdutoService_PluProdutosWsTO OPTIONAL
	WSDATA   csenha                    AS string OPTIONAL
	WSDATA   cusuario                  AS string OPTIONAL
	WSDATA   cversao                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_ProdutoWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_ProdutoWsTO
Return

WSMETHOD CLONE WSCLIENT ProdutoService_ProdutoWsTO
	Local oClone := ProdutoService_ProdutoWsTO():NEW()
	oClone:cempresaFilial       := ::cempresaFilial
	oClone:cgrupoEmpresa        := ::cgrupoEmpresa
	oClone:cloja                := ::cloja
	oClone:oWSpluCodigosWsTO    := IIF(::oWSpluCodigosWsTO = NIL , NIL , ::oWSpluCodigosWsTO:Clone() )
	oClone:oWSpluPrecosLojaWsTO := IIF(::oWSpluPrecosLojaWsTO = NIL , NIL , ::oWSpluPrecosLojaWsTO:Clone() )
	oClone:oWSpluProdutosAssociadoWsTO := IIF(::oWSpluProdutosAssociadoWsTO = NIL , NIL , ::oWSpluProdutosAssociadoWsTO:Clone() )
	oClone:oWSpluProdutosLojaWsTO := IIF(::oWSpluProdutosLojaWsTO = NIL , NIL , ::oWSpluProdutosLojaWsTO:Clone() )
	oClone:oWSpluProdutosWsTO   := IIF(::oWSpluProdutosWsTO = NIL , NIL , ::oWSpluProdutosWsTO:Clone() )
	oClone:csenha               := ::csenha
	oClone:cusuario             := ::cusuario
	oClone:cversao              := ::cversao
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_ProdutoWsTO
	Local cSoap := ""
	cSoap += WSSoapValue("empresaFilial", ::cempresaFilial, ::cempresaFilial , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("grupoEmpresa", ::cgrupoEmpresa, ::cgrupoEmpresa , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("loja", ::cloja, ::cloja , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("pluCodigosWsTO", ::oWSpluCodigosWsTO, ::oWSpluCodigosWsTO , "PluCodigosWsTO", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("pluPrecosLojaWsTO", ::oWSpluPrecosLojaWsTO, ::oWSpluPrecosLojaWsTO , "PluPrecosLojaWsTO", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("pluProdutosAssociadoWsTO", ::oWSpluProdutosAssociadoWsTO, ::oWSpluProdutosAssociadoWsTO , "PluProdutosAssociadoWsTO", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("pluProdutosLojaWsTO", ::oWSpluProdutosLojaWsTO, ::oWSpluProdutosLojaWsTO , "PluProdutosLojaWsTO", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("pluProdutosWsTO", ::oWSpluProdutosWsTO, ::oWSpluProdutosWsTO , "PluProdutosWsTO", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("senha", ::csenha, ::csenha , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("usuario", ::cusuario, ::cusuario , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("versao", ::cversao, ::cversao , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure RetornoWsTO

WSSTRUCT ProdutoService_RetornoWsTO
	WSDATA   ncodResposta              AS int OPTIONAL
	WSDATA   nidProcesso               AS int OPTIONAL
	WSDATA   cmensagemErro             AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_RetornoWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_RetornoWsTO
Return

WSMETHOD CLONE WSCLIENT ProdutoService_RetornoWsTO
	Local oClone := ProdutoService_RetornoWsTO():NEW()
	oClone:ncodResposta         := ::ncodResposta
	oClone:nidProcesso          := ::nidProcesso
	oClone:cmensagemErro        := ::cmensagemErro
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ProdutoService_RetornoWsTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ncodResposta       :=  WSAdvValue( oResponse,"_NS1_CODRESPOSTA","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::nidProcesso        :=  WSAdvValue( oResponse,"_NS1_IDPROCESSO","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::cmensagemErro      :=  WSAdvValue( oResponse,"_NS1_MENSAGEMERRO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure PluCodigosWsTO

WSSTRUCT ProdutoService_PluCodigosWsTO
	WSDATA   oWSpluCodigoWsTO          AS ProdutoService_PluCodigoWsTO OPTIONAL
	WSDATA   nquantidade               AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluCodigosWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluCodigosWsTO
	::oWSpluCodigoWsTO     := {} // Array Of  ProdutoService_PLUCODIGOWSTO():New()
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluCodigosWsTO
	Local oClone := ProdutoService_PluCodigosWsTO():NEW()
	oClone:oWSpluCodigoWsTO := NIL
	If ::oWSpluCodigoWsTO <> NIL 
		oClone:oWSpluCodigoWsTO := {}
		aEval( ::oWSpluCodigoWsTO , { |x| aadd( oClone:oWSpluCodigoWsTO , x:Clone() ) } )
	Endif 
	oClone:nquantidade          := ::nquantidade
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluCodigosWsTO
	Local cSoap := ""
	aEval( ::oWSpluCodigoWsTO , {|x| cSoap := cSoap  +  WSSoapValue("pluCodigoWsTO", x , x , "PluCodigoWsTO", .F. , .F., 0 , NIL, .F.)  } ) 
	cSoap += WSSoapValue("quantidade", ::nquantidade, ::nquantidade , "int", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluPrecosLojaWsTO

WSSTRUCT ProdutoService_PluPrecosLojaWsTO
	WSDATA   oWSpluPrecoLojaWsTO       AS ProdutoService_PluPrecoLojaWsTO OPTIONAL
	WSDATA   nquantidade               AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluPrecosLojaWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluPrecosLojaWsTO
	::oWSpluPrecoLojaWsTO  := {} // Array Of  ProdutoService_PLUPRECOLOJAWSTO():New()
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluPrecosLojaWsTO
	Local oClone := ProdutoService_PluPrecosLojaWsTO():NEW()
	oClone:oWSpluPrecoLojaWsTO := NIL
	If ::oWSpluPrecoLojaWsTO <> NIL 
		oClone:oWSpluPrecoLojaWsTO := {}
		aEval( ::oWSpluPrecoLojaWsTO , { |x| aadd( oClone:oWSpluPrecoLojaWsTO , x:Clone() ) } )
	Endif 
	oClone:nquantidade          := ::nquantidade
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluPrecosLojaWsTO
	Local cSoap := ""
	aEval( ::oWSpluPrecoLojaWsTO , {|x| cSoap := cSoap  +  WSSoapValue("pluPrecoLojaWsTO", x , x , "PluPrecoLojaWsTO", .F. , .F., 0 , NIL, .F.)  } ) 
	cSoap += WSSoapValue("quantidade", ::nquantidade, ::nquantidade , "int", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluProdutosAssociadoWsTO

WSSTRUCT ProdutoService_PluProdutosAssociadoWsTO
	WSDATA   oWSpluProdutoAssociadoWsTO AS ProdutoService_PluProdutoAssociadoWsTO OPTIONAL
	WSDATA   nquantidade               AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluProdutosAssociadoWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluProdutosAssociadoWsTO
	::oWSpluProdutoAssociadoWsTO := {} // Array Of  ProdutoService_PLUPRODUTOASSOCIADOWSTO():New()
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluProdutosAssociadoWsTO
	Local oClone := ProdutoService_PluProdutosAssociadoWsTO():NEW()
	oClone:oWSpluProdutoAssociadoWsTO := NIL
	If ::oWSpluProdutoAssociadoWsTO <> NIL 
		oClone:oWSpluProdutoAssociadoWsTO := {}
		aEval( ::oWSpluProdutoAssociadoWsTO , { |x| aadd( oClone:oWSpluProdutoAssociadoWsTO , x:Clone() ) } )
	Endif 
	oClone:nquantidade          := ::nquantidade
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluProdutosAssociadoWsTO
	Local cSoap := ""
	aEval( ::oWSpluProdutoAssociadoWsTO , {|x| cSoap := cSoap  +  WSSoapValue("pluProdutoAssociadoWsTO", x , x , "PluProdutoAssociadoWsTO", .F. , .F., 0 , NIL, .F.)  } ) 
	cSoap += WSSoapValue("quantidade", ::nquantidade, ::nquantidade , "int", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluProdutosLojaWsTO

WSSTRUCT ProdutoService_PluProdutosLojaWsTO
	WSDATA   oWSpluProdutoLojaWsTO     AS ProdutoService_PluProdutoLojaWsTO OPTIONAL
	WSDATA   nquantidade               AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluProdutosLojaWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluProdutosLojaWsTO
	::oWSpluProdutoLojaWsTO := {} // Array Of  ProdutoService_PLUPRODUTOLOJAWSTO():New()
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluProdutosLojaWsTO
	Local oClone := ProdutoService_PluProdutosLojaWsTO():NEW()
	oClone:oWSpluProdutoLojaWsTO := NIL
	If ::oWSpluProdutoLojaWsTO <> NIL 
		oClone:oWSpluProdutoLojaWsTO := {}
		aEval( ::oWSpluProdutoLojaWsTO , { |x| aadd( oClone:oWSpluProdutoLojaWsTO , x:Clone() ) } )
	Endif 
	oClone:nquantidade          := ::nquantidade
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluProdutosLojaWsTO
	Local cSoap := ""
	aEval( ::oWSpluProdutoLojaWsTO , {|x| cSoap := cSoap  +  WSSoapValue("pluProdutoLojaWsTO", x , x , "PluProdutoLojaWsTO", .F. , .F., 0 , NIL, .F.)  } ) 
	cSoap += WSSoapValue("quantidade", ::nquantidade, ::nquantidade , "int", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluProdutosWsTO

WSSTRUCT ProdutoService_PluProdutosWsTO
	WSDATA   oWSpluProdutoWsTO         AS ProdutoService_PluProdutoWsTO OPTIONAL
	WSDATA   nquantidade               AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluProdutosWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluProdutosWsTO
	::oWSpluProdutoWsTO    := {} // Array Of  ProdutoService_PLUPRODUTOWSTO():New()
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluProdutosWsTO
	Local oClone := ProdutoService_PluProdutosWsTO():NEW()
	oClone:oWSpluProdutoWsTO := NIL
	If ::oWSpluProdutoWsTO <> NIL 
		oClone:oWSpluProdutoWsTO := {}
		aEval( ::oWSpluProdutoWsTO , { |x| aadd( oClone:oWSpluProdutoWsTO , x:Clone() ) } )
	Endif 
	oClone:nquantidade          := ::nquantidade
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluProdutosWsTO
	Local cSoap := ""
	aEval( ::oWSpluProdutoWsTO , {|x| cSoap := cSoap  +  WSSoapValue("pluProdutoWsTO", x , x , "PluProdutoWsTO", .F. , .F., 0 , NIL, .F.)  } ) 
	cSoap += WSSoapValue("quantidade", ::nquantidade, ::nquantidade , "int", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluCodigoWsTO

WSSTRUCT ProdutoService_PluCodigoWsTO
	WSDATA   ncodInterno               AS int OPTIONAL
	WSDATA   ccodOperacao              AS string OPTIONAL
	WSDATA   ncodTipo                  AS byte OPTIONAL
	WSDATA   ccodVenda                 AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluCodigoWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluCodigoWsTO
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluCodigoWsTO
	Local oClone := ProdutoService_PluCodigoWsTO():NEW()
	oClone:ncodInterno          := ::ncodInterno
	oClone:ccodOperacao         := ::ccodOperacao
	oClone:ncodTipo             := ::ncodTipo
	oClone:ccodVenda            := ::ccodVenda
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluCodigoWsTO
	Local cSoap := ""
	cSoap += WSSoapValue("codInterno", ::ncodInterno, ::ncodInterno , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codOperacao", ::ccodOperacao, ::ccodOperacao , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codTipo", ::ncodTipo, ::ncodTipo , "byte", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codVenda", ::ccodVenda, ::ccodVenda , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluPrecoLojaWsTO

WSSTRUCT ProdutoService_PluPrecoLojaWsTO
	WSDATA   ncodInterno               AS int OPTIONAL
	WSDATA   ccodOperacao              AS string OPTIONAL
	WSDATA   cdataInicioValidade       AS string OPTIONAL
	WSDATA   nvalorPrecoCusto          AS double OPTIONAL
	WSDATA   nvalorPrecoVenda          AS double OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluPrecoLojaWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluPrecoLojaWsTO
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluPrecoLojaWsTO
	Local oClone := ProdutoService_PluPrecoLojaWsTO():NEW()
	oClone:ncodInterno          := ::ncodInterno
	oClone:ccodOperacao         := ::ccodOperacao
	oClone:cdataInicioValidade  := ::cdataInicioValidade
	oClone:nvalorPrecoCusto     := ::nvalorPrecoCusto
	oClone:nvalorPrecoVenda     := ::nvalorPrecoVenda
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluPrecoLojaWsTO
	Local cSoap := ""
	cSoap += WSSoapValue("codInterno", ::ncodInterno, ::ncodInterno , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codOperacao", ::ccodOperacao, ::ccodOperacao , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dataInicioValidade", ::cdataInicioValidade, ::cdataInicioValidade , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("valorPrecoCusto", ::nvalorPrecoCusto, ::nvalorPrecoCusto , "double", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("valorPrecoVenda", ::nvalorPrecoVenda, ::nvalorPrecoVenda , "double", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluProdutoAssociadoWsTO

WSSTRUCT ProdutoService_PluProdutoAssociadoWsTO
	WSDATA   ncodInterno               AS int OPTIONAL
	WSDATA   ncodInternoAssociado      AS int OPTIONAL
	WSDATA   ccodOperacao              AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluProdutoAssociadoWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluProdutoAssociadoWsTO
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluProdutoAssociadoWsTO
	Local oClone := ProdutoService_PluProdutoAssociadoWsTO():NEW()
	oClone:ncodInterno          := ::ncodInterno
	oClone:ncodInternoAssociado := ::ncodInternoAssociado
	oClone:ccodOperacao         := ::ccodOperacao
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluProdutoAssociadoWsTO
	Local cSoap := ""
	cSoap += WSSoapValue("codInterno", ::ncodInterno, ::ncodInterno , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codInternoAssociado", ::ncodInternoAssociado, ::ncodInternoAssociado , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codOperacao", ::ccodOperacao, ::ccodOperacao , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluProdutoLojaWsTO

WSSTRUCT ProdutoService_PluProdutoLojaWsTO
	WSDATA   ncodDigitaQtde            AS byte OPTIONAL
	WSDATA   ncodInterno               AS int OPTIONAL
	WSDATA   ccodLegenda               AS string OPTIONAL
	WSDATA   ccodOperacao              AS string OPTIONAL
	WSDATA   ccodTributacaoExterna     AS string OPTIONAL
	WSDATA   cindicPermiteDigitacaoDesconto AS string OPTIONAL
	WSDATA   cindicPermiteDigitacaoPreco AS string OPTIONAL
	WSDATA   npercImposto              AS double OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluProdutoLojaWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluProdutoLojaWsTO
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluProdutoLojaWsTO
	Local oClone := ProdutoService_PluProdutoLojaWsTO():NEW()
	oClone:ncodDigitaQtde       := ::ncodDigitaQtde
	oClone:ncodInterno          := ::ncodInterno
	oClone:ccodLegenda          := ::ccodLegenda
	oClone:ccodOperacao         := ::ccodOperacao
	oClone:ccodTributacaoExterna := ::ccodTributacaoExterna
	oClone:cindicPermiteDigitacaoDesconto := ::cindicPermiteDigitacaoDesconto
	oClone:cindicPermiteDigitacaoPreco := ::cindicPermiteDigitacaoPreco
	oClone:npercImposto         := ::npercImposto
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluProdutoLojaWsTO
	Local cSoap := ""
	cSoap += WSSoapValue("codDigitaQtde", ::ncodDigitaQtde, ::ncodDigitaQtde , "byte", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codInterno", ::ncodInterno, ::ncodInterno , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codLegenda", ::ccodLegenda, ::ccodLegenda , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codOperacao", ::ccodOperacao, ::ccodOperacao , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codTributacaoExterna", ::ccodTributacaoExterna, ::ccodTributacaoExterna , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("indicPermiteDigitacaoDesconto", ::cindicPermiteDigitacaoDesconto, ::cindicPermiteDigitacaoDesconto , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("indicPermiteDigitacaoPreco", ::cindicPermiteDigitacaoPreco, ::cindicPermiteDigitacaoPreco , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("percImposto", ::npercImposto, ::npercImposto , "double", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure PluProdutoWsTO

WSSTRUCT ProdutoService_PluProdutoWsTO
	WSDATA   ncodElemento              AS int OPTIONAL
	WSDATA   ncodGrupo                 AS int OPTIONAL
	WSDATA   ncodInterno               AS int OPTIONAL
	WSDATA   ncodOrigemProduto         AS int OPTIONAL
	WSDATA   ncodSubGrupo              AS int OPTIONAL
	WSDATA   ncodTipoProduto           AS int OPTIONAL
	WSDATA   ccodUnidade               AS string OPTIONAL
	WSDATA   cdescEmbalagem            AS string OPTIONAL
	WSDATA   cdescProduto              AS string OPTIONAL
	WSDATA   cdescResumida             AS string OPTIONAL
	WSDATA   cdtForaLinha              AS string OPTIONAL
	WSDATA   cindicGerarCodPesoVar     AS string OPTIONAL
	WSDATA   cindicMarcaPropria        AS string OPTIONAL
	WSDATA   cindicPesagemObrigatoria  AS string OPTIONAL
	WSDATA   cindicProducaoPropria     AS string OPTIONAL
	WSDATA   cindicVendePorCodigoInterno AS string OPTIONAL
	WSDATA   nncm                      AS int OPTIONAL
	WSDATA   npercCofins               AS double OPTIONAL
	WSDATA   npercPis                  AS double OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ProdutoService_PluProdutoWsTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ProdutoService_PluProdutoWsTO
Return

WSMETHOD CLONE WSCLIENT ProdutoService_PluProdutoWsTO
	Local oClone := ProdutoService_PluProdutoWsTO():NEW()
	oClone:ncodElemento         := ::ncodElemento
	oClone:ncodGrupo            := ::ncodGrupo
	oClone:ncodInterno          := ::ncodInterno
	oClone:ncodOrigemProduto    := ::ncodOrigemProduto
	oClone:ncodSubGrupo         := ::ncodSubGrupo
	oClone:ncodTipoProduto      := ::ncodTipoProduto
	oClone:ccodUnidade          := ::ccodUnidade
	oClone:cdescEmbalagem       := ::cdescEmbalagem
	oClone:cdescProduto         := ::cdescProduto
	oClone:cdescResumida        := ::cdescResumida
	oClone:cdtForaLinha         := ::cdtForaLinha
	oClone:cindicGerarCodPesoVar := ::cindicGerarCodPesoVar
	oClone:cindicMarcaPropria   := ::cindicMarcaPropria
	oClone:cindicPesagemObrigatoria := ::cindicPesagemObrigatoria
	oClone:cindicProducaoPropria := ::cindicProducaoPropria
	oClone:cindicVendePorCodigoInterno := ::cindicVendePorCodigoInterno
	oClone:nncm                 := ::nncm
	oClone:npercCofins          := ::npercCofins
	oClone:npercPis             := ::npercPis
Return oClone

WSMETHOD SOAPSEND WSCLIENT ProdutoService_PluProdutoWsTO
	Local cSoap := ""
	cSoap += WSSoapValue("codElemento", ::ncodElemento, ::ncodElemento , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codGrupo", ::ncodGrupo, ::ncodGrupo , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codInterno", ::ncodInterno, ::ncodInterno , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codOrigemProduto", ::ncodOrigemProduto, ::ncodOrigemProduto , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codSubGrupo", ::ncodSubGrupo, ::ncodSubGrupo , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codTipoProduto", ::ncodTipoProduto, ::ncodTipoProduto , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("codUnidade", ::ccodUnidade, ::ccodUnidade , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("descEmbalagem", ::cdescEmbalagem, ::cdescEmbalagem , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("descProduto", ::cdescProduto, ::cdescProduto , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("descResumida", ::cdescResumida, ::cdescResumida , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dtForaLinha", ::cdtForaLinha, ::cdtForaLinha , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("indicGerarCodPesoVar", ::cindicGerarCodPesoVar, ::cindicGerarCodPesoVar , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("indicMarcaPropria", ::cindicMarcaPropria, ::cindicMarcaPropria , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("indicPesagemObrigatoria", ::cindicPesagemObrigatoria, ::cindicPesagemObrigatoria , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("indicProducaoPropria", ::cindicProducaoPropria, ::cindicProducaoPropria , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("indicVendePorCodigoInterno", ::cindicVendePorCodigoInterno, ::cindicVendePorCodigoInterno , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ncm", ::nncm, ::nncm , "int", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("percCofins", ::npercCofins, ::npercCofins , "double", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("percPis", ::npercPis, ::npercPis , "double", .F. , .F., 0 , NIL, .F.) 
Return cSoap


