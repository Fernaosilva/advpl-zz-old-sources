#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://acessows.sytes.net:9191/recorte/webservice/20150600/EscritorioService.wsdl
Gerado em        12/12/16 12:06:25
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _JGFNJQP ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSEscritorioServiceService
------------------------------------------------------------------------------- */

WSCLIENT WSEscritorioServiceService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD cadastrar
	WSMETHOD setEscritorio
	WSMETHOD remover
	WSMETHOD getEscritorio
	WSMETHOD getEscritorios

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cnomeRelacional           AS string
	WSDATA   ctoken                    AS string
	WSDATA   ncodEscritorio            AS int
	WSDATA   oWScadastrarescritorio    AS EscritorioServiceService_Escritorio
	WSDATA   oWScadastrarreturn        AS EscritorioServiceService_ResultadoOperacao
	WSDATA   oWSsetEscritorioescritorio AS EscritorioServiceService_Escritorio
	WSDATA   oWSsetEscritorioreturn    AS EscritorioServiceService_ResultadoOperacao
	WSDATA   oWSremoverreturn          AS EscritorioServiceService_ResultadoOperacao
	WSDATA   oWSgetEscritorioreturn    AS EscritorioServiceService_ResultadoOperacaoRetornoEscritorio
	WSDATA   oWSgetEscritoriosreturn   AS EscritorioServiceService_ResultadoOperacaoRetornoArrayOfEscritorio

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSEscritorioServiceService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20161110 NG] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSEscritorioServiceService
	::oWScadastrarescritorio := EscritorioServiceService_ESCRITORIO():New()
	::oWScadastrarreturn := EscritorioServiceService_RESULTADOOPERACAO():New()
	::oWSsetEscritorioescritorio := EscritorioServiceService_ESCRITORIO():New()
	::oWSsetEscritorioreturn := EscritorioServiceService_RESULTADOOPERACAO():New()
	::oWSremoverreturn   := EscritorioServiceService_RESULTADOOPERACAO():New()
	::oWSgetEscritorioreturn := EscritorioServiceService_RESULTADOOPERACAORETORNOESCRITORIO():New()
	::oWSgetEscritoriosreturn := EscritorioServiceService_RESULTADOOPERACAORETORNOARRAYOFESCRITORIO():New()
Return

WSMETHOD RESET WSCLIENT WSEscritorioServiceService
	::cnomeRelacional    := NIL 
	::ctoken             := NIL 
	::oWScadastrarescritorio := NIL 
	::oWScadastrarreturn := NIL 
	::oWSsetEscritorioescritorio := NIL 
	::oWSsetEscritorioreturn := NIL 
	::oWSremoverreturn   := NIL 
	::oWSgetEscritorioreturn := NIL 
	::oWSgetEscritoriosreturn := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSEscritorioServiceService
Local oClone := WSEscritorioServiceService():New()
	oClone:_URL          := ::_URL 
	oClone:cnomeRelacional := ::cnomeRelacional
	oClone:ctoken        := ::ctoken
	oClone:oWScadastrarescritorio :=  IIF(::oWScadastrarescritorio = NIL , NIL ,::oWScadastrarescritorio:Clone() )
	oClone:oWScadastrarreturn :=  IIF(::oWScadastrarreturn = NIL , NIL ,::oWScadastrarreturn:Clone() )
	oClone:oWSsetEscritorioescritorio :=  IIF(::oWSsetEscritorioescritorio = NIL , NIL ,::oWSsetEscritorioescritorio:Clone() )
	oClone:oWSsetEscritorioreturn :=  IIF(::oWSsetEscritorioreturn = NIL , NIL ,::oWSsetEscritorioreturn:Clone() )
	oClone:oWSremoverreturn :=  IIF(::oWSremoverreturn = NIL , NIL ,::oWSremoverreturn:Clone() )
	oClone:oWSgetEscritorioreturn :=  IIF(::oWSgetEscritorioreturn = NIL , NIL ,::oWSgetEscritorioreturn:Clone() )
	oClone:oWSgetEscritoriosreturn :=  IIF(::oWSgetEscritoriosreturn = NIL , NIL ,::oWSgetEscritoriosreturn:Clone() )
Return oClone

// WSDL Method cadastrar of Service WSEscritorioServiceService

WSMETHOD cadastrar WSSEND cnomeRelacional,ctoken,oWScadastrarescritorio WSRECEIVE oWScadastrarreturn WSCLIENT WSEscritorioServiceService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:cadastrar xmlns:q1="http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php">'
cSoap += WSSoapValue("nomeRelacional", ::cnomeRelacional, cnomeRelacional , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("token", ::ctoken, ctoken , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("escritorio", ::oWScadastrarescritorio, oWScadastrarescritorio , "Escritorio", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += "</q1:cadastrar>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php#cadastrar",; 
	"RPCX","http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php",,,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php")

::Init()
::oWScadastrarreturn:SoapRecv( WSAdvValue( oXmlRet,"_RETURN","ResultadoOperacao",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method setEscritorio of Service WSEscritorioServiceService

WSMETHOD setEscritorio WSSEND cnomeRelacional,ctoken,oWSsetEscritorioescritorio WSRECEIVE oWSsetEscritorioreturn WSCLIENT WSEscritorioServiceService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:setEscritorio xmlns:q1="http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php">'
cSoap += WSSoapValue("nomeRelacional", ::cnomeRelacional, cnomeRelacional , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("token", ::ctoken, ctoken , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("escritorio", ::oWSsetEscritorioescritorio, oWSsetEscritorioescritorio , "Escritorio", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += "</q1:setEscritorio>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php#setEscritorio",; 
	"RPCX","http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php",,,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php")

::Init()
::oWSsetEscritorioreturn:SoapRecv( WSAdvValue( oXmlRet,"_RETURN","ResultadoOperacao",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method remover of Service WSEscritorioServiceService

WSMETHOD remover WSSEND cnomeRelacional,ctoken,ncodEscritorio WSRECEIVE oWSremoverreturn WSCLIENT WSEscritorioServiceService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:remover xmlns:q1="http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php">'
cSoap += WSSoapValue("nomeRelacional", ::cnomeRelacional, cnomeRelacional , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("token", ::ctoken, ctoken , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("codEscritorio", ::ncodEscritorio, ncodEscritorio , "int", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += "</q1:remover>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php#remover",; 
	"RPCX","http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php",,,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php")

::Init()
::oWSremoverreturn:SoapRecv( WSAdvValue( oXmlRet,"_RETURN","ResultadoOperacao",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method getEscritorio of Service WSEscritorioServiceService

WSMETHOD getEscritorio WSSEND cnomeRelacional,ctoken,ncodEscritorio WSRECEIVE oWSgetEscritorioreturn WSCLIENT WSEscritorioServiceService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:getEscritorio xmlns:q1="http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php">'
cSoap += WSSoapValue("nomeRelacional", ::cnomeRelacional, cnomeRelacional , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("token", ::ctoken, ctoken , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("codEscritorio", ::ncodEscritorio, ncodEscritorio , "int", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += "</q1:getEscritorio>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php#getEscritorio",; 
	"RPCX","http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php",,,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php")

::Init()
::oWSgetEscritorioreturn:SoapRecv( WSAdvValue( oXmlRet,"_RETURN","ResultadoOperacaoRetornoEscritorio",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method getEscritorios of Service WSEscritorioServiceService

WSMETHOD getEscritorios WSSEND cnomeRelacional,ctoken WSRECEIVE oWSgetEscritoriosreturn WSCLIENT WSEscritorioServiceService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:getEscritorios xmlns:q1="http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php">'
cSoap += WSSoapValue("nomeRelacional", ::cnomeRelacional, cnomeRelacional , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += WSSoapValue("token", ::ctoken, ctoken , "string", .T. , .T. , 0 , NIL, .F.,.F.) 
cSoap += "</q1:getEscritorios>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php#getEscritorios",; 
	"RPCX","http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php",,,; 
	"http://acessows.sytes.net:9191/recorte/webservice/20150600/service/escritorios.php")

::Init()
::oWSgetEscritoriosreturn:SoapRecv( WSAdvValue( oXmlRet,"_RETURN","ResultadoOperacaoRetornoArrayOfEscritorio",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure Escritorio

WSSTRUCT EscritorioServiceService_Escritorio
	WSDATA   ncodEscritorio            AS int OPTIONAL
	WSDATA   narea                     AS int OPTIONAL
	WSDATA   cnome                     AS string OPTIONAL
	WSDATA   csenha                    AS string OPTIONAL
	WSDATA   cendereco                 AS string OPTIONAL
	WSDATA   ccidade                   AS string OPTIONAL
	WSDATA   cestado                   AS string OPTIONAL
	WSDATA   ccep                      AS string OPTIONAL
	WSDATA   cperfilContratante        AS string OPTIONAL
	WSDATA   ctelefone                 AS string OPTIONAL
	WSDATA   cdataCadastro             AS dateTime OPTIONAL
	WSDATA   lbloqueado                AS boolean OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT EscritorioServiceService_Escritorio
	::Init()
Return Self

WSMETHOD INIT WSCLIENT EscritorioServiceService_Escritorio
Return

WSMETHOD CLONE WSCLIENT EscritorioServiceService_Escritorio
	Local oClone := EscritorioServiceService_Escritorio():NEW()
	oClone:ncodEscritorio       := ::ncodEscritorio
	oClone:narea                := ::narea
	oClone:cnome                := ::cnome
	oClone:csenha               := ::csenha
	oClone:cendereco            := ::cendereco
	oClone:ccidade              := ::ccidade
	oClone:cestado              := ::cestado
	oClone:ccep                 := ::ccep
	oClone:cperfilContratante   := ::cperfilContratante
	oClone:ctelefone            := ::ctelefone
	oClone:cdataCadastro        := ::cdataCadastro
	oClone:lbloqueado           := ::lbloqueado
Return oClone

WSMETHOD SOAPSEND WSCLIENT EscritorioServiceService_Escritorio
	Local cSoap := ""
	cSoap += WSSoapValue("codEscritorio", ::ncodEscritorio, ::ncodEscritorio , "int", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("area", ::narea, ::narea , "int", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("nome", ::cnome, ::cnome , "string", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("senha", ::csenha, ::csenha , "string", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("endereco", ::cendereco, ::cendereco , "string", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("cidade", ::ccidade, ::ccidade , "string", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("estado", ::cestado, ::cestado , "string", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("cep", ::ccep, ::ccep , "string", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("perfilContratante", ::cperfilContratante, ::cperfilContratante , "string", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("telefone", ::ctelefone, ::ctelefone , "string", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("dataCadastro", ::cdataCadastro, ::cdataCadastro , "dateTime", .F. , .T., 0 , NIL, .F.,.F.) 
	cSoap += WSSoapValue("bloqueado", ::lbloqueado, ::lbloqueado , "boolean", .F. , .T., 0 , NIL, .F.,.F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT EscritorioServiceService_Escritorio
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ncodEscritorio     :=  WSAdvValue( oResponse,"_CODESCRITORIO","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::narea              :=  WSAdvValue( oResponse,"_AREA","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::cnome              :=  WSAdvValue( oResponse,"_NOME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::csenha             :=  WSAdvValue( oResponse,"_SENHA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cendereco          :=  WSAdvValue( oResponse,"_ENDERECO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ccidade            :=  WSAdvValue( oResponse,"_CIDADE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cestado            :=  WSAdvValue( oResponse,"_ESTADO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ccep               :=  WSAdvValue( oResponse,"_CEP","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cperfilContratante :=  WSAdvValue( oResponse,"_PERFILCONTRATANTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ctelefone          :=  WSAdvValue( oResponse,"_TELEFONE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataCadastro      :=  WSAdvValue( oResponse,"_DATACADASTRO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::lbloqueado         :=  WSAdvValue( oResponse,"_BLOQUEADO","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure ResultadoOperacao

WSSTRUCT EscritorioServiceService_ResultadoOperacao
	WSDATA   lstatus                   AS boolean OPTIONAL
	WSDATA   oWSmensagens              AS EscritorioServiceService_ArrayOfMensagem OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT EscritorioServiceService_ResultadoOperacao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT EscritorioServiceService_ResultadoOperacao
Return

WSMETHOD CLONE WSCLIENT EscritorioServiceService_ResultadoOperacao
	Local oClone := EscritorioServiceService_ResultadoOperacao():NEW()
	oClone:lstatus              := ::lstatus
	oClone:oWSmensagens         := IIF(::oWSmensagens = NIL , NIL , ::oWSmensagens:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT EscritorioServiceService_ResultadoOperacao
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::lstatus            :=  WSAdvValue( oResponse,"_STATUS","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_MENSAGENS","ArrayOfMensagem",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSmensagens := EscritorioServiceService_ArrayOfMensagem():New()
		::oWSmensagens:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure ArrayOfMensagem

WSSTRUCT EscritorioServiceService_ArrayOfMensagem
	WSDATA   oWSMensagem               AS EscritorioServiceService_Mensagem OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT EscritorioServiceService_ArrayOfMensagem
	::Init()
Return Self

WSMETHOD INIT WSCLIENT EscritorioServiceService_ArrayOfMensagem
	::oWSMensagem          := {} // Array Of  EscritorioServiceService_MENSAGEM():New()
Return

WSMETHOD CLONE WSCLIENT EscritorioServiceService_ArrayOfMensagem
	Local oClone := EscritorioServiceService_ArrayOfMensagem():NEW()
	oClone:oWSMensagem := NIL
	If ::oWSMensagem <> NIL 
		oClone:oWSMensagem := {}
		aEval( ::oWSMensagem , { |x| aadd( oClone:oWSMensagem , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT EscritorioServiceService_ArrayOfMensagem
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSMensagem , EscritorioServiceService_Mensagem():New() )
  			::oWSMensagem[len(::oWSMensagem)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ResultadoOperacaoRetornoEscritorio

WSSTRUCT EscritorioServiceService_ResultadoOperacaoRetornoEscritorio
	WSDATA   oWSretorno                AS EscritorioServiceService_Escritorio OPTIONAL
	WSDATA   lstatus                   AS boolean OPTIONAL
	WSDATA   oWSmensagens              AS EscritorioServiceService_ArrayOfMensagem OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT EscritorioServiceService_ResultadoOperacaoRetornoEscritorio
	::Init()
Return Self

WSMETHOD INIT WSCLIENT EscritorioServiceService_ResultadoOperacaoRetornoEscritorio
Return

WSMETHOD CLONE WSCLIENT EscritorioServiceService_ResultadoOperacaoRetornoEscritorio
	Local oClone := EscritorioServiceService_ResultadoOperacaoRetornoEscritorio():NEW()
	oClone:oWSretorno           := IIF(::oWSretorno = NIL , NIL , ::oWSretorno:Clone() )
	oClone:lstatus              := ::lstatus
	oClone:oWSmensagens         := IIF(::oWSmensagens = NIL , NIL , ::oWSmensagens:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT EscritorioServiceService_ResultadoOperacaoRetornoEscritorio
	Local oNode1
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_RETORNO","Escritorio",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSretorno := EscritorioServiceService_Escritorio():New()
		::oWSretorno:SoapRecv(oNode1)
	EndIf
	::lstatus            :=  WSAdvValue( oResponse,"_STATUS","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	oNode3 :=  WSAdvValue( oResponse,"_MENSAGENS","ArrayOfMensagem",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSmensagens := EscritorioServiceService_ArrayOfMensagem():New()
		::oWSmensagens:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure ResultadoOperacaoRetornoArrayOfEscritorio

WSSTRUCT EscritorioServiceService_ResultadoOperacaoRetornoArrayOfEscritorio
	WSDATA   oWSretorno                AS EscritorioServiceService_ArrayOfEscritorio OPTIONAL
	WSDATA   ncount                    AS int OPTIONAL
	WSDATA   lstatus                   AS boolean OPTIONAL
	WSDATA   oWSmensagens              AS EscritorioServiceService_ArrayOfMensagem OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT EscritorioServiceService_ResultadoOperacaoRetornoArrayOfEscritorio
	::Init()
Return Self

WSMETHOD INIT WSCLIENT EscritorioServiceService_ResultadoOperacaoRetornoArrayOfEscritorio
Return

WSMETHOD CLONE WSCLIENT EscritorioServiceService_ResultadoOperacaoRetornoArrayOfEscritorio
	Local oClone := EscritorioServiceService_ResultadoOperacaoRetornoArrayOfEscritorio():NEW()
	oClone:oWSretorno           := IIF(::oWSretorno = NIL , NIL , ::oWSretorno:Clone() )
	oClone:ncount               := ::ncount
	oClone:lstatus              := ::lstatus
	oClone:oWSmensagens         := IIF(::oWSmensagens = NIL , NIL , ::oWSmensagens:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT EscritorioServiceService_ResultadoOperacaoRetornoArrayOfEscritorio
	Local oNode1
	Local oNode4
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_RETORNO","ArrayOfEscritorio",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSretorno := EscritorioServiceService_ArrayOfEscritorio():New()
		::oWSretorno:SoapRecv(oNode1)
	EndIf
	::ncount             :=  WSAdvValue( oResponse,"_COUNT","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::lstatus            :=  WSAdvValue( oResponse,"_STATUS","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	oNode4 :=  WSAdvValue( oResponse,"_MENSAGENS","ArrayOfMensagem",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode4 != NIL
		::oWSmensagens := EscritorioServiceService_ArrayOfMensagem():New()
		::oWSmensagens:SoapRecv(oNode4)
	EndIf
Return

// WSDL Data Structure Mensagem

WSSTRUCT EscritorioServiceService_Mensagem
	WSDATA   ncodMensagem              AS int OPTIONAL
	WSDATA   ctexto                    AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT EscritorioServiceService_Mensagem
	::Init()
Return Self

WSMETHOD INIT WSCLIENT EscritorioServiceService_Mensagem
Return

WSMETHOD CLONE WSCLIENT EscritorioServiceService_Mensagem
	Local oClone := EscritorioServiceService_Mensagem():NEW()
	oClone:ncodMensagem         := ::ncodMensagem
	oClone:ctexto               := ::ctexto
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT EscritorioServiceService_Mensagem
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ncodMensagem       :=  WSAdvValue( oResponse,"_CODMENSAGEM","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::ctexto             :=  WSAdvValue( oResponse,"_TEXTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfEscritorio

WSSTRUCT EscritorioServiceService_ArrayOfEscritorio
	WSDATA   oWSEscritorio             AS EscritorioServiceService_Escritorio OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT EscritorioServiceService_ArrayOfEscritorio
	::Init()
Return Self

WSMETHOD INIT WSCLIENT EscritorioServiceService_ArrayOfEscritorio
	::oWSEscritorio        := {} // Array Of  EscritorioServiceService_ESCRITORIO():New()
Return

WSMETHOD CLONE WSCLIENT EscritorioServiceService_ArrayOfEscritorio
	Local oClone := EscritorioServiceService_ArrayOfEscritorio():NEW()
	oClone:oWSEscritorio := NIL
	If ::oWSEscritorio <> NIL 
		oClone:oWSEscritorio := {}
		aEval( ::oWSEscritorio , { |x| aadd( oClone:oWSEscritorio , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT EscritorioServiceService_ArrayOfEscritorio
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSEscritorio , EscritorioServiceService_Escritorio():New() )
  			::oWSEscritorio[len(::oWSEscritorio)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return


