#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://win7-pc/rfid/ws/rfid?wsdl
Gerado em        12/23/14 15:02:38
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _KWOQLEX ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSrfidService
------------------------------------------------------------------------------- */

WSCLIENT WSrfidService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD iniciarAntena
	WSMETHOD encerrarAntena
	WSMETHOD carga
	WSMETHOD atualizarEstoque
	WSMETHOD entradaDeMercadoria
	WSMETHOD adicionarCodigoDeBarra

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   nidLeitor                 AS long
	WSDATA   ccodigoFilial             AS string
	WSDATA   ntimeOut                  AS long
	WSDATA   oWSconferencia            AS rfidService_conferencia
	WSDATA   ncodio                    AS long
	WSDATA   cfilial                   AS string
	WSDATA   ccodigo                   AS string
	WSDATA   cnome                     AS string
	WSDATA   ccodigoDeBarra            AS string
	WSDATA   lreturn                   AS boolean
	WSDATA   ccodProd                  AS string
	WSDATA   ncustoReposicao           AS double
	WSDATA   nestoque                  AS double
	WSDATA   clocal                    AS string
	WSDATA   oWSentrada                AS rfidService_entradaMercadoria

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSrfidService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.121227P-20130604] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSrfidService
	::oWSconferencia     := rfidService_CONFERENCIA():New()
	::oWSentrada         := rfidService_ENTRADAMERCADORIA():New()
Return

WSMETHOD RESET WSCLIENT WSrfidService
	::nidLeitor          := NIL 
	::ccodigoFilial      := NIL 
	::ntimeOut           := NIL 
	::oWSconferencia     := NIL 
	::ncodio             := NIL 
	::cfilial            := NIL 
	::ccodigo            := NIL 
	::cnome              := NIL 
	::ccodigoDeBarra     := NIL 
	::lreturn            := NIL 
	::ccodProd           := NIL 
	::ncustoReposicao    := NIL 
	::nestoque           := NIL 
	::clocal             := NIL 
	::oWSentrada         := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSrfidService
Local oClone := WSrfidService():New()
	oClone:_URL          := ::_URL 
	oClone:nidLeitor     := ::nidLeitor
	oClone:ccodigoFilial := ::ccodigoFilial
	oClone:ntimeOut      := ::ntimeOut
	oClone:oWSconferencia :=  IIF(::oWSconferencia = NIL , NIL ,::oWSconferencia:Clone() )
	oClone:ncodio        := ::ncodio
	oClone:cfilial       := ::cfilial
	oClone:ccodigo       := ::ccodigo
	oClone:cnome         := ::cnome
	oClone:ccodigoDeBarra := ::ccodigoDeBarra
	oClone:lreturn       := ::lreturn
	oClone:ccodProd      := ::ccodProd
	oClone:ncustoReposicao := ::ncustoReposicao
	oClone:nestoque      := ::nestoque
	oClone:clocal        := ::clocal
	oClone:oWSentrada    :=  IIF(::oWSentrada = NIL , NIL ,::oWSentrada:Clone() )
Return oClone

// WSDL Method iniciarAntena of Service WSrfidService

WSMETHOD iniciarAntena WSSEND nidLeitor,ccodigoFilial,ntimeOut WSRECEIVE oWSconferencia WSCLIENT WSrfidService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<iniciarAntena xmlns="http://www.pcsist.com.br/rfid">'
cSoap += WSSoapValue("idLeitor", ::nidLeitor, nidLeitor , "long", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("codigoFilial", ::ccodigoFilial, ccodigoFilial , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("timeOut", ::ntimeOut, ntimeOut , "long", .F. , .F., 0 , NIL, .F.) 
cSoap += "</iniciarAntena>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://www.pcsist.com.br/rfid",,,; 
	"http://win7-pc:80/rfid/ws/rfid")

::Init()

//Atencao o metodo recebido precisa ter inclusa o namespace "_RFID_ pois se nao o protheus nao respeita o retorno
::oWSconferencia:SoapRecv( WSAdvValue( oXmlRet,"_RFID_INICIARANTENARESPONSE:_RETURN","conferencia",NIL,NIL,NIL,NIL,NIL,NIL) )


END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method encerrarAntena of Service WSrfidService

WSMETHOD encerrarAntena WSSEND ncodio,cfilial WSRECEIVE oWSconferencia WSCLIENT WSrfidService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<encerrarAntena xmlns="http://www.pcsist.com.br/rfid">'
cSoap += WSSoapValue("codio", ::ncodio, ncodio , "long", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("filial", ::cfilial, cfilial , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</encerrarAntena>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://www.pcsist.com.br/rfid",,,; 
	"http://win7-pc:80/rfid/ws/rfid")

::Init()
::oWSconferencia:SoapRecv( WSAdvValue( oXmlRet,"_ENCERRARANTENARESPONSE:_RETURN","conferencia",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method carga of Service WSrfidService

WSMETHOD carga WSSEND ccodigo,cnome,ccodigoDeBarra WSRECEIVE lreturn WSCLIENT WSrfidService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<carga xmlns="http://www.pcsist.com.br/rfid">'
cSoap += WSSoapValue("codigo", ::ccodigo, ccodigo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nome", ::cnome, cnome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("codigoDeBarra", ::ccodigoDeBarra, ccodigoDeBarra , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</carga>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://www.pcsist.com.br/rfid",,,; 
	"http://win7-pc:80/rfid/ws/rfid")

::Init()
::lreturn            :=  WSAdvValue( oXmlRet,"_CARGARESPONSE:_RETURN:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method atualizarEstoque of Service WSrfidService

WSMETHOD atualizarEstoque WSSEND cfilial,ccodProd,ncustoReposicao,nestoque,clocal WSRECEIVE lreturn WSCLIENT WSrfidService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<atualizarEstoque xmlns="http://www.pcsist.com.br/rfid">'
cSoap += WSSoapValue("filial", ::cfilial, cfilial , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("codProd", ::ccodProd, ccodProd , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("custoReposicao", ::ncustoReposicao, ncustoReposicao , "double", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("estoque", ::nestoque, nestoque , "double", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("local", ::clocal, clocal , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</atualizarEstoque>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://www.pcsist.com.br/rfid",,,; 
	"http://win7-pc:80/rfid/ws/rfid")

::Init()
::lreturn            :=  WSAdvValue( oXmlRet,"_ATUALIZARESTOQUERESPONSE:_RETURN:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method entradaDeMercadoria of Service WSrfidService

WSMETHOD entradaDeMercadoria WSSEND oWSentrada WSRECEIVE lreturn WSCLIENT WSrfidService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<entradaDeMercadoria xmlns="http://www.pcsist.com.br/rfid">'
cSoap += WSSoapValue("entrada", ::oWSentrada, oWSentrada , "entradaMercadoria", .F. , .F., 0 , "http://www.pcsist.com.br/rfid", .F.) 
cSoap += "</entradaDeMercadoria>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://www.pcsist.com.br/rfid",,,; 
	"http://win7-pc:80/rfid/ws/rfid")

::Init()
::lreturn            :=  WSAdvValue( oXmlRet,"_ENTRADADEMERCADORIARESPONSE:_RETURN:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method adicionarCodigoDeBarra of Service WSrfidService

WSMETHOD adicionarCodigoDeBarra WSSEND ccodigo,ccodigoDeBarra WSRECEIVE lreturn WSCLIENT WSrfidService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<adicionarCodigoDeBarra xmlns="http://www.pcsist.com.br/rfid">'
cSoap += WSSoapValue("codigo", ::ccodigo, ccodigo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("codigoDeBarra", ::ccodigoDeBarra, ccodigoDeBarra , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</adicionarCodigoDeBarra>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://www.pcsist.com.br/rfid",,,; 
	"http://win7-pc:80/rfid/ws/rfid")

::Init()
::lreturn            :=  WSAdvValue( oXmlRet,"_ADICIONARCODIGODEBARRARESPONSE:_RETURN:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure conferencia

WSSTRUCT rfidService_conferencia
	WSDATA   ccodigo                   AS string OPTIONAL
	WSDATA   oWSitens                  AS rfidService_itens OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT rfidService_conferencia
	::Init()
Return Self

WSMETHOD INIT WSCLIENT rfidService_conferencia
Return

WSMETHOD CLONE WSCLIENT rfidService_conferencia
	Local oClone := rfidService_conferencia():NEW()
	oClone:ccodigo              := ::ccodigo
	oClone:oWSitens             := IIF(::oWSitens = NIL , NIL , ::oWSitens:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT rfidService_conferencia
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ccodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode2 :=  WSAdvValue( oResponse,"_ITENS","itens",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSitens := rfidService_itens():New()
		::oWSitens:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure entradaMercadoria

WSSTRUCT rfidService_entradaMercadoria
	WSDATA   cfilial                   AS string OPTIONAL
	WSDATA   ccodigo                   AS string OPTIONAL
	WSDATA   oWSitensEntrada           AS rfidService_itensEntrada OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT rfidService_entradaMercadoria
	::Init()
Return Self

WSMETHOD INIT WSCLIENT rfidService_entradaMercadoria
Return

WSMETHOD CLONE WSCLIENT rfidService_entradaMercadoria
	Local oClone := rfidService_entradaMercadoria():NEW()
	oClone:cfilial              := ::cfilial
	oClone:ccodigo              := ::ccodigo
	oClone:oWSitensEntrada      := IIF(::oWSitensEntrada = NIL , NIL , ::oWSitensEntrada:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT rfidService_entradaMercadoria
	Local cSoap := ""
	cSoap += WSSoapValue("filial", ::cfilial, ::cfilial , "string", .F. , .F., 0 , "http://www.pcsist.com.br/rfid", .F.) 
	cSoap += WSSoapValue("codigo", ::ccodigo, ::ccodigo , "string", .F. , .F., 0 , "http://www.pcsist.com.br/rfid", .F.) 
	cSoap += WSSoapValue("itensEntrada", ::oWSitensEntrada, ::oWSitensEntrada , "itensEntrada", .F. , .F., 0 , "http://www.pcsist.com.br/rfid", .F.) 
Return cSoap

// WSDL Data Structure itens

WSSTRUCT rfidService_itens
	WSDATA   oWSitem                   AS rfidService_itemIntegracao OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT rfidService_itens
	::Init()
Return Self

WSMETHOD INIT WSCLIENT rfidService_itens
	::oWSitem              := {} // Array Of  rfidService_ITEMINTEGRACAO():New()
Return

WSMETHOD CLONE WSCLIENT rfidService_itens
	Local oClone := rfidService_itens():NEW()
	oClone:oWSitem := NIL
	If ::oWSitem <> NIL 
		oClone:oWSitem := {}
		aEval( ::oWSitem , { |x| aadd( oClone:oWSitem , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT rfidService_itens
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ITEM","itemIntegracao",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSitem , rfidService_itemIntegracao():New() )
			::oWSitem[len(::oWSitem)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure itensEntrada

WSSTRUCT rfidService_itensEntrada
	WSDATA   oWSitemEntrada            AS rfidService_itemIntegracao OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT rfidService_itensEntrada
	::Init()
Return Self

WSMETHOD INIT WSCLIENT rfidService_itensEntrada
	::oWSitemEntrada       := {} // Array Of  rfidService_ITEMINTEGRACAO():New()
Return

WSMETHOD CLONE WSCLIENT rfidService_itensEntrada
	Local oClone := rfidService_itensEntrada():NEW()
	oClone:oWSitemEntrada := NIL
	If ::oWSitemEntrada <> NIL 
		oClone:oWSitemEntrada := {}
		aEval( ::oWSitemEntrada , { |x| aadd( oClone:oWSitemEntrada , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT rfidService_itensEntrada
	Local cSoap := ""
	aEval( ::oWSitemEntrada , {|x| cSoap := cSoap  +  WSSoapValue("itemEntrada", x , x , "itemIntegracao", .F. , .F., 0 , "http://www.pcsist.com.br/rfid", .F.)  } ) 
Return cSoap

// WSDL Data Structure itemIntegracao

WSSTRUCT rfidService_itemIntegracao
	WSDATA   ccodigo                   AS string OPTIONAL
	WSDATA   nquantidade               AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT rfidService_itemIntegracao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT rfidService_itemIntegracao
Return

WSMETHOD CLONE WSCLIENT rfidService_itemIntegracao
	Local oClone := rfidService_itemIntegracao():NEW()
	oClone:ccodigo              := ::ccodigo
	oClone:nquantidade          := ::nquantidade
Return oClone

WSMETHOD SOAPSEND WSCLIENT rfidService_itemIntegracao
	Local cSoap := ""
	cSoap += WSSoapValue("codigo", ::ccodigo, ::ccodigo , "string", .F. , .F., 0 , "http://www.pcsist.com.br/rfid", .F.) 
	cSoap += WSSoapValue("quantidade", ::nquantidade, ::nquantidade , "int", .F. , .F., 0 , "http://www.pcsist.com.br/rfid", .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT rfidService_itemIntegracao
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ccodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nquantidade        :=  WSAdvValue( oResponse,"_QUANTIDADE","int",NIL,NIL,NIL,"N",NIL,NIL) 
Return


