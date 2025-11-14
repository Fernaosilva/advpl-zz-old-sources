#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://187.17.71.99:9002/sliic_crown/services/OrdensEmbarque?wsdl
Gerado em        07/18/16 17:24:33
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function ALUWS011 ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSExportacaoEmissorWSMService
------------------------------------------------------------------------------- */

WSCLIENT WSExportacaoEmissorWSMService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD obtemUltimoPosicionamento
	WSMETHOD obtemOrdensEmbarqueResumidas
	WSMETHOD confirmaRecebimentoOrdemEmbarqueResumida
	WSMETHOD obtemOrdemEmbarque
	WSMETHOD obtemNotasFiscaisOrdemEmbarque
	WSMETHOD obtemExpedicao

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cusername                 AS string
	WSDATA   cpassword                 AS string
	WSDATA   cplaca                    AS string
	WSDATA   oWSobtemUltimoPosicionamentoReturn AS ExportacaoEmissorWSMService_Posicionamento
	WSDATA   oWSobtemOrdensEmbarqueResumidasReturn AS ExportacaoEmissorWSMService_ArrayOfOrdemEmbarqueResumida
	WSDATA   nnumeroOE                 AS long
	WSDATA   nid                       AS long
	WSDATA   lconfirmaRecebimentoOrdemEmbarqueResumidaReturn AS boolean
	WSDATA   oWSobtemOrdemEmbarqueReturn AS ExportacaoEmissorWSMService_OrdemEmbarque
	WSDATA   oWSobtemNotasFiscaisOrdemEmbarqueReturn AS ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE
	WSDATA   oWSobtemExpedicaoReturn   AS ExportacaoEmissorWSMService_Expedicao

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSExportacaoEmissorWSMService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20150908] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSExportacaoEmissorWSMService
	::oWSobtemUltimoPosicionamentoReturn := ExportacaoEmissorWSMService_POSICIONAMENTO():New()
	::oWSobtemOrdensEmbarqueResumidasReturn := ExportacaoEmissorWSMService_ARRAYOFORDEMEMBARQUERESUMIDA():New()
	::oWSobtemOrdemEmbarqueReturn := ExportacaoEmissorWSMService_ORDEMEMBARQUE():New()
	::oWSobtemNotasFiscaisOrdemEmbarqueReturn := ExportacaoEmissorWSMService_ARRAYOFNOTAFISCALOE():New()
	::oWSobtemExpedicaoReturn := ExportacaoEmissorWSMService_EXPEDICAO():New()
Return

WSMETHOD RESET WSCLIENT WSExportacaoEmissorWSMService
	::cusername          := NIL 
	::cpassword          := NIL 
	::cplaca             := NIL 
	::oWSobtemUltimoPosicionamentoReturn := NIL 
	::oWSobtemOrdensEmbarqueResumidasReturn := NIL 
	::nnumeroOE          := NIL 
	::nid                := NIL 
	::lconfirmaRecebimentoOrdemEmbarqueResumidaReturn := NIL 
	::oWSobtemOrdemEmbarqueReturn := NIL 
	::oWSobtemNotasFiscaisOrdemEmbarqueReturn := NIL 
	::oWSobtemExpedicaoReturn := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSExportacaoEmissorWSMService
Local oClone := WSExportacaoEmissorWSMService():New()
	oClone:_URL          := ::_URL 
	oClone:cusername     := ::cusername
	oClone:cpassword     := ::cpassword
	oClone:cplaca        := ::cplaca
	oClone:oWSobtemUltimoPosicionamentoReturn :=  IIF(::oWSobtemUltimoPosicionamentoReturn = NIL , NIL ,::oWSobtemUltimoPosicionamentoReturn:Clone() )
	oClone:oWSobtemOrdensEmbarqueResumidasReturn :=  IIF(::oWSobtemOrdensEmbarqueResumidasReturn = NIL , NIL ,::oWSobtemOrdensEmbarqueResumidasReturn:Clone() )
	oClone:nnumeroOE     := ::nnumeroOE
	oClone:nid           := ::nid
	oClone:lconfirmaRecebimentoOrdemEmbarqueResumidaReturn := ::lconfirmaRecebimentoOrdemEmbarqueResumidaReturn
	oClone:oWSobtemOrdemEmbarqueReturn :=  IIF(::oWSobtemOrdemEmbarqueReturn = NIL , NIL ,::oWSobtemOrdemEmbarqueReturn:Clone() )
	oClone:oWSobtemNotasFiscaisOrdemEmbarqueReturn :=  IIF(::oWSobtemNotasFiscaisOrdemEmbarqueReturn = NIL , NIL ,::oWSobtemNotasFiscaisOrdemEmbarqueReturn:Clone() )
	oClone:oWSobtemExpedicaoReturn :=  IIF(::oWSobtemExpedicaoReturn = NIL , NIL ,::oWSobtemExpedicaoReturn:Clone() )
Return oClone

// WSDL Method obtemUltimoPosicionamento of Service WSExportacaoEmissorWSMService

WSMETHOD obtemUltimoPosicionamento WSSEND cusername,cpassword,cplaca WSRECEIVE oWSobtemUltimoPosicionamentoReturn WSCLIENT WSExportacaoEmissorWSMService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:obtemUltimoPosicionamento xmlns:q1="com.sliic.integracao.ordensembarque">'
cSoap += WSSoapValue("username", ::cusername, cusername , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("password", ::cpassword, cpassword , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("placa", ::cplaca, cplaca , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:obtemUltimoPosicionamento>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","com.sliic.integracao.ordensembarque",,,; 
	"http://187.17.71.99:9002/sliic_crown/services/OrdensEmbarque")

::Init()
::oWSobtemUltimoPosicionamentoReturn:SoapRecv( WSAdvValue( oXmlRet,"_OBTEMULTIMOPOSICIONAMENTORETURN","Posicionamento",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method obtemOrdensEmbarqueResumidas of Service WSExportacaoEmissorWSMService

WSMETHOD obtemOrdensEmbarqueResumidas WSSEND cusername,cpassword WSRECEIVE oWSobtemOrdensEmbarqueResumidasReturn WSCLIENT WSExportacaoEmissorWSMService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:obtemOrdensEmbarqueResumidas xmlns:q1="com.sliic.integracao.ordensembarque">'
cSoap += WSSoapValue("username", ::cusername, cusername , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("password", ::cpassword, cpassword , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:obtemOrdensEmbarqueResumidas>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","com.sliic.integracao.ordensembarque",,,; 
	"http://187.17.71.99:9002/sliic_crown/services/OrdensEmbarque")

::Init()
::oWSobtemOrdensEmbarqueResumidasReturn:SoapRecv( WSAdvValue( oXmlRet,"_OBTEMORDENSEMBARQUERESUMIDASRETURN","ArrayOfOrdemEmbarqueResumida",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method confirmaRecebimentoOrdemEmbarqueResumida of Service WSExportacaoEmissorWSMService

WSMETHOD confirmaRecebimentoOrdemEmbarqueResumida WSSEND cusername,cpassword,nnumeroOE,nid WSRECEIVE lconfirmaRecebimentoOrdemEmbarqueResumidaReturn WSCLIENT WSExportacaoEmissorWSMService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:confirmaRecebimentoOrdemEmbarqueResumida xmlns:q1="com.sliic.integracao.ordensembarque">'
cSoap += WSSoapValue("username", ::cusername, cusername , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("password", ::cpassword, cpassword , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("numeroOE", ::nnumeroOE, nnumeroOE , "long", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("id", ::nid, nid , "long", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:confirmaRecebimentoOrdemEmbarqueResumida>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","com.sliic.integracao.ordensembarque",,,; 
	"http://187.17.71.99:9002/sliic_crown/services/OrdensEmbarque")

::Init()
::lconfirmaRecebimentoOrdemEmbarqueResumidaReturn :=  WSAdvValue( oXmlRet,"_CONFIRMARECEBIMENTOORDEMEMBARQUERESUMIDARETURN","boolean",NIL,NIL,NIL,"L",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method obtemOrdemEmbarque of Service WSExportacaoEmissorWSMService

WSMETHOD obtemOrdemEmbarque WSSEND cusername,cpassword,nnumeroOE WSRECEIVE oWSobtemOrdemEmbarqueReturn WSCLIENT WSExportacaoEmissorWSMService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:obtemOrdemEmbarque xmlns:q1="com.sliic.integracao.ordensembarque">'
cSoap += WSSoapValue("username", ::cusername, cusername , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("password", ::cpassword, cpassword , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("numeroOE", ::nnumeroOE, nnumeroOE , "long", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:obtemOrdemEmbarque>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","com.sliic.integracao.ordensembarque",,,; 
	"http://187.17.71.99:9002/sliic_crown/services/OrdensEmbarque")

::Init()
::oWSobtemOrdemEmbarqueReturn:SoapRecv( WSAdvValue( oXmlRet,"_OBTEMORDEMEMBARQUERETURN","OrdemEmbarque",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method obtemNotasFiscaisOrdemEmbarque of Service WSExportacaoEmissorWSMService

WSMETHOD obtemNotasFiscaisOrdemEmbarque WSSEND cusername,cpassword,nnumeroOE WSRECEIVE oWSobtemNotasFiscaisOrdemEmbarqueReturn WSCLIENT WSExportacaoEmissorWSMService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:obtemNotasFiscaisOrdemEmbarque xmlns:q1="com.sliic.integracao.ordensembarque">'
cSoap += WSSoapValue("username", ::cusername, cusername , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("password", ::cpassword, cpassword , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("numeroOE", ::nnumeroOE, nnumeroOE , "long", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:obtemNotasFiscaisOrdemEmbarque>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","com.sliic.integracao.ordensembarque",,,; 
	"http://187.17.71.99:9002/sliic_crown/services/OrdensEmbarque")

::Init()
::oWSobtemNotasFiscaisOrdemEmbarqueReturn:SoapRecv( WSAdvValue( oXmlRet,"_OBTEMNOTASFISCAISORDEMEMBARQUERETURN","ArrayOfNotaFiscalOE",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method obtemExpedicao of Service WSExportacaoEmissorWSMService

WSMETHOD obtemExpedicao WSSEND cusername,cpassword,nnumeroOE WSRECEIVE oWSobtemExpedicaoReturn WSCLIENT WSExportacaoEmissorWSMService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:obtemExpedicao xmlns:q1="com.sliic.integracao.ordensembarque">'
cSoap += WSSoapValue("username", ::cusername, cusername , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("password", ::cpassword, cpassword , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("numeroOE", ::nnumeroOE, nnumeroOE , "long", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:obtemExpedicao>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","com.sliic.integracao.ordensembarque",,,; 
	"http://187.17.71.99:9002/sliic_crown/services/OrdensEmbarque")

::Init()
::oWSobtemExpedicaoReturn:SoapRecv( WSAdvValue( oXmlRet,"_OBTEMEXPEDICAORETURN","Expedicao",NIL,NIL,NIL,"O",NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure Posicionamento

WSSTRUCT ExportacaoEmissorWSMService_Posicionamento
	WSDATA   ccidade                   AS string OPTIONAL
	WSDATA   cdataHora                 AS dateTime OPTIONAL
	WSDATA   cestado                   AS string OPTIONAL
	WSDATA   nlatitude                 AS double OPTIONAL
	WSDATA   clocalizacao              AS string OPTIONAL
	WSDATA   nlongitude                AS double OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_Posicionamento
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_Posicionamento
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_Posicionamento
	Local oClone := ExportacaoEmissorWSMService_Posicionamento():NEW()
	oClone:ccidade              := ::ccidade
	oClone:cdataHora            := ::cdataHora
	oClone:cestado              := ::cestado
	oClone:nlatitude            := ::nlatitude
	oClone:clocalizacao         := ::clocalizacao
	oClone:nlongitude           := ::nlongitude
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_Posicionamento
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ccidade            :=  WSAdvValue( oResponse,"_CIDADE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataHora          :=  WSAdvValue( oResponse,"_DATAHORA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cestado            :=  WSAdvValue( oResponse,"_ESTADO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nlatitude          :=  WSAdvValue( oResponse,"_LATITUDE","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::clocalizacao       :=  WSAdvValue( oResponse,"_LOCALIZACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nlongitude         :=  WSAdvValue( oResponse,"_LONGITUDE","double",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfOrdemEmbarqueResumida

WSSTRUCT ExportacaoEmissorWSMService_ArrayOfOrdemEmbarqueResumida
	WSDATA   oWSOrdemEmbarqueResumida  AS ExportacaoEmissorWSMService_OrdemEmbarqueResumida OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ArrayOfOrdemEmbarqueResumida
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ArrayOfOrdemEmbarqueResumida
	::oWSOrdemEmbarqueResumida := {} // Array Of  ExportacaoEmissorWSMService_ORDEMEMBARQUERESUMIDA():New()
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ArrayOfOrdemEmbarqueResumida
	Local oClone := ExportacaoEmissorWSMService_ArrayOfOrdemEmbarqueResumida():NEW()
	oClone:oWSOrdemEmbarqueResumida := NIL
	If ::oWSOrdemEmbarqueResumida <> NIL 
		oClone:oWSOrdemEmbarqueResumida := {}
		aEval( ::oWSOrdemEmbarqueResumida , { |x| aadd( oClone:oWSOrdemEmbarqueResumida , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ArrayOfOrdemEmbarqueResumida
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSOrdemEmbarqueResumida , ExportacaoEmissorWSMService_OrdemEmbarqueResumida():New() )
  			::oWSOrdemEmbarqueResumida[len(::oWSOrdemEmbarqueResumida)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure OrdemEmbarqueResumida

WSSTRUCT ExportacaoEmissorWSMService_OrdemEmbarqueResumida
	WSDATA   cdataAtualizacao          AS dateTime OPTIONAL
	WSDATA   cdataCancelamento         AS dateTime OPTIONAL
	WSDATA   nidOE                     AS long OPTIONAL
	WSDATA   nnumeroOE                 AS long OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_OrdemEmbarqueResumida
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_OrdemEmbarqueResumida
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_OrdemEmbarqueResumida
	Local oClone := ExportacaoEmissorWSMService_OrdemEmbarqueResumida():NEW()
	oClone:cdataAtualizacao     := ::cdataAtualizacao
	oClone:cdataCancelamento    := ::cdataCancelamento
	oClone:nidOE                := ::nidOE
	oClone:nnumeroOE            := ::nnumeroOE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_OrdemEmbarqueResumida
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cdataAtualizacao   :=  WSAdvValue( oResponse,"_DATAATUALIZACAO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataCancelamento  :=  WSAdvValue( oResponse,"_DATACANCELAMENTO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::nidOE              :=  WSAdvValue( oResponse,"_IDOE","long",NIL,NIL,NIL,"N",NIL,NIL) 
	::nnumeroOE          :=  WSAdvValue( oResponse,"_NUMEROOE","long",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure OrdemEmbarque

WSSTRUCT ExportacaoEmissorWSMService_OrdemEmbarque
	WSDATA   cdataCancelamento         AS dateTime OPTIONAL
	WSDATA   cdataConclusao            AS dateTime OPTIONAL
	WSDATA   cdataConclusaoDeclarada   AS dateTime OPTIONAL
	WSDATA   cdataEmbarquePlanejada    AS dateTime OPTIONAL
	WSDATA   cdataEmissao              AS dateTime OPTIONAL
	WSDATA   cdataEmissaoNFs           AS dateTime OPTIONAL
	WSDATA   cdataVinculacao           AS dateTime OPTIONAL
	WSDATA   oWSempresaDestinoEspecifico AS ExportacaoEmissorWSMService_Empresa OPTIONAL
	WSDATA   oWSempresaEmbarcadora     AS ExportacaoEmissorWSMService_Empresa OPTIONAL
	WSDATA   oWSenderecoDestinoEspecifico AS ExportacaoEmissorWSMService_Endereco OPTIONAL
	WSDATA   oWSenderecoEmpresaEmbarcadora AS ExportacaoEmissorWSMService_Endereco OPTIONAL
	WSDATA   oWSentregas               AS ExportacaoEmissorWSMService_ArrayOfEntregaOE OPTIONAL
	WSDATA   oWSmotorista              AS ExportacaoEmissorWSMService_Motorista OPTIONAL
	WSDATA   oWSnotasFiscais           AS ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE OPTIONAL
	WSDATA   nnumEixos                 AS int OPTIONAL
	WSDATA   nnumeroOE                 AS long OPTIONAL
	WSDATA   cobservacoes              AS string OPTIONAL
	WSDATA   cobservacoesTransporte    AS string OPTIONAL
	WSDATA   npesoBruto                AS double OPTIONAL
	WSDATA   npesoLiquido              AS double OPTIONAL
	WSDATA   oWSplacaCarretas          AS ExportacaoEmissorWSMService_ArrayOf_xsd_string OPTIONAL
	WSDATA   cplacaCavalo              AS string OPTIONAL
	WSDATA   nprioridade               AS double OPTIONAL
	WSDATA   ctipoOrdemEmbarque        AS string OPTIONAL
	WSDATA   ctipoRecurso              AS string OPTIONAL
	WSDATA   oWStipoVeiculo            AS ExportacaoEmissorWSMService_TipoVeiculo OPTIONAL
	WSDATA   oWStransportadora         AS ExportacaoEmissorWSMService_Transportadora OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_OrdemEmbarque
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_OrdemEmbarque
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_OrdemEmbarque
	Local oClone := ExportacaoEmissorWSMService_OrdemEmbarque():NEW()
	oClone:cdataCancelamento    := ::cdataCancelamento
	oClone:cdataConclusao       := ::cdataConclusao
	oClone:cdataConclusaoDeclarada := ::cdataConclusaoDeclarada
	oClone:cdataEmbarquePlanejada := ::cdataEmbarquePlanejada
	oClone:cdataEmissao         := ::cdataEmissao
	oClone:cdataEmissaoNFs      := ::cdataEmissaoNFs
	oClone:cdataVinculacao      := ::cdataVinculacao
	oClone:oWSempresaDestinoEspecifico := IIF(::oWSempresaDestinoEspecifico = NIL , NIL , ::oWSempresaDestinoEspecifico:Clone() )
	oClone:oWSempresaEmbarcadora := IIF(::oWSempresaEmbarcadora = NIL , NIL , ::oWSempresaEmbarcadora:Clone() )
	oClone:oWSenderecoDestinoEspecifico := IIF(::oWSenderecoDestinoEspecifico = NIL , NIL , ::oWSenderecoDestinoEspecifico:Clone() )
	oClone:oWSenderecoEmpresaEmbarcadora := IIF(::oWSenderecoEmpresaEmbarcadora = NIL , NIL , ::oWSenderecoEmpresaEmbarcadora:Clone() )
	oClone:oWSentregas          := IIF(::oWSentregas = NIL , NIL , ::oWSentregas:Clone() )
	oClone:oWSmotorista         := IIF(::oWSmotorista = NIL , NIL , ::oWSmotorista:Clone() )
	oClone:oWSnotasFiscais      := IIF(::oWSnotasFiscais = NIL , NIL , ::oWSnotasFiscais:Clone() )
	oClone:nnumEixos            := ::nnumEixos
	oClone:nnumeroOE            := ::nnumeroOE
	oClone:cobservacoes         := ::cobservacoes
	oClone:cobservacoesTransporte := ::cobservacoesTransporte
	oClone:npesoBruto           := ::npesoBruto
	oClone:npesoLiquido         := ::npesoLiquido
	oClone:oWSplacaCarretas     := IIF(::oWSplacaCarretas = NIL , NIL , ::oWSplacaCarretas:Clone() )
	oClone:cplacaCavalo         := ::cplacaCavalo
	oClone:nprioridade          := ::nprioridade
	oClone:ctipoOrdemEmbarque   := ::ctipoOrdemEmbarque
	oClone:ctipoRecurso         := ::ctipoRecurso
	oClone:oWStipoVeiculo       := IIF(::oWStipoVeiculo = NIL , NIL , ::oWStipoVeiculo:Clone() )
	oClone:oWStransportadora    := IIF(::oWStransportadora = NIL , NIL , ::oWStransportadora:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_OrdemEmbarque
	Local oNode8
	Local oNode9
	Local oNode10
	Local oNode11
	Local oNode12
	Local oNode13
	Local oNode14
	Local oNode21
	Local oNode26
	Local oNode27
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cdataCancelamento  :=  WSAdvValue( oResponse,"_DATACANCELAMENTO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataConclusao     :=  WSAdvValue( oResponse,"_DATACONCLUSAO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataConclusaoDeclarada :=  WSAdvValue( oResponse,"_DATACONCLUSAODECLARADA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataEmbarquePlanejada :=  WSAdvValue( oResponse,"_DATAEMBARQUEPLANEJADA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataEmissao       :=  WSAdvValue( oResponse,"_DATAEMISSAO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataEmissaoNFs    :=  WSAdvValue( oResponse,"_DATAEMISSAONFS","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataVinculacao    :=  WSAdvValue( oResponse,"_DATAVINCULACAO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode8 :=  WSAdvValue( oResponse,"_EMPRESADESTINOESPECIFICO","Empresa",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode8 != NIL
		::oWSempresaDestinoEspecifico := ExportacaoEmissorWSMService_Empresa():New()
		::oWSempresaDestinoEspecifico:SoapRecv(oNode8)
	EndIf
	oNode9 :=  WSAdvValue( oResponse,"_EMPRESAEMBARCADORA","Empresa",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode9 != NIL
		::oWSempresaEmbarcadora := ExportacaoEmissorWSMService_Empresa():New()
		::oWSempresaEmbarcadora:SoapRecv(oNode9)
	EndIf
	oNode10 :=  WSAdvValue( oResponse,"_ENDERECODESTINOESPECIFICO","Endereco",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode10 != NIL
		::oWSenderecoDestinoEspecifico := ExportacaoEmissorWSMService_Endereco():New()
		::oWSenderecoDestinoEspecifico:SoapRecv(oNode10)
	EndIf
	oNode11 :=  WSAdvValue( oResponse,"_ENDERECOEMPRESAEMBARCADORA","Endereco",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode11 != NIL
		::oWSenderecoEmpresaEmbarcadora := ExportacaoEmissorWSMService_Endereco():New()
		::oWSenderecoEmpresaEmbarcadora:SoapRecv(oNode11)
	EndIf
	oNode12 :=  WSAdvValue( oResponse,"_ENTREGAS","ArrayOfEntregaOE",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode12 != NIL
		::oWSentregas := ExportacaoEmissorWSMService_ArrayOfEntregaOE():New()
		::oWSentregas:SoapRecv(oNode12)
	EndIf
	oNode13 :=  WSAdvValue( oResponse,"_MOTORISTA","Motorista",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode13 != NIL
		::oWSmotorista := ExportacaoEmissorWSMService_Motorista():New()
		::oWSmotorista:SoapRecv(oNode13)
	EndIf
	oNode14 :=  WSAdvValue( oResponse,"_NOTASFISCAIS","ArrayOfNotaFiscalOE",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode14 != NIL
		::oWSnotasFiscais := ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE():New()
		::oWSnotasFiscais:SoapRecv(oNode14)
	EndIf
	::nnumEixos          :=  WSAdvValue( oResponse,"_NUMEIXOS","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::nnumeroOE          :=  WSAdvValue( oResponse,"_NUMEROOE","long",NIL,NIL,NIL,"N",NIL,NIL) 
	::cobservacoes       :=  WSAdvValue( oResponse,"_OBSERVACOES","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cobservacoesTransporte :=  WSAdvValue( oResponse,"_OBSERVACOESTRANSPORTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::npesoBruto         :=  WSAdvValue( oResponse,"_PESOBRUTO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::npesoLiquido       :=  WSAdvValue( oResponse,"_PESOLIQUIDO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	oNode21 :=  WSAdvValue( oResponse,"_PLACACARRETAS","ArrayOf_xsd_string",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode21 != NIL
		::oWSplacaCarretas := ExportacaoEmissorWSMService_ArrayOf_xsd_string():New()
		::oWSplacaCarretas:SoapRecv(oNode21)
	EndIf
	::cplacaCavalo       :=  WSAdvValue( oResponse,"_PLACACAVALO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nprioridade        :=  WSAdvValue( oResponse,"_PRIORIDADE","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ctipoOrdemEmbarque :=  WSAdvValue( oResponse,"_TIPOORDEMEMBARQUE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ctipoRecurso       :=  WSAdvValue( oResponse,"_TIPORECURSO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode26 :=  WSAdvValue( oResponse,"_TIPOVEICULO","TipoVeiculo",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode26 != NIL
		::oWStipoVeiculo := ExportacaoEmissorWSMService_TipoVeiculo():New()
		::oWStipoVeiculo:SoapRecv(oNode26)
	EndIf
	oNode27 :=  WSAdvValue( oResponse,"_TRANSPORTADORA","Transportadora",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode27 != NIL
		::oWStransportadora := ExportacaoEmissorWSMService_Transportadora():New()
		::oWStransportadora:SoapRecv(oNode27)
	EndIf
Return

// WSDL Data Structure Empresa

WSSTRUCT ExportacaoEmissorWSMService_Empresa
	WSDATA   ccodigo                   AS string OPTIONAL
	WSDATA   cidentificacao            AS string OPTIONAL
	WSDATA   cnome                     AS string OPTIONAL
	WSDATA   ctipoIdentificacao        AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_Empresa
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_Empresa
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_Empresa
	Local oClone := ExportacaoEmissorWSMService_Empresa():NEW()
	oClone:ccodigo              := ::ccodigo
	oClone:cidentificacao       := ::cidentificacao
	oClone:cnome                := ::cnome
	oClone:ctipoIdentificacao   := ::ctipoIdentificacao
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_Empresa
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ccodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cidentificacao     :=  WSAdvValue( oResponse,"_IDENTIFICACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnome              :=  WSAdvValue( oResponse,"_NOME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ctipoIdentificacao :=  WSAdvValue( oResponse,"_TIPOIDENTIFICACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure Endereco

WSSTRUCT ExportacaoEmissorWSMService_Endereco
	WSDATA   cbairro                   AS string OPTIONAL
	WSDATA   ccep                      AS string OPTIONAL
	WSDATA   ccidade                   AS string OPTIONAL
	WSDATA   ccodigo                   AS string OPTIONAL
	WSDATA   ccomplemento              AS string OPTIONAL
	WSDATA   lenderecoPadrao           AS boolean OPTIONAL
	WSDATA   cestado                   AS string OPTIONAL
	WSDATA   nlatitude                 AS double OPTIONAL
	WSDATA   clogradouro               AS string OPTIONAL
	WSDATA   nlongitude                AS double OPTIONAL
	WSDATA   cnumeroLogradouro         AS string OPTIONAL
	WSDATA   cpais                     AS string OPTIONAL
	WSDATA   cpontosDetecta            AS string OPTIONAL
	WSDATA   nraioDetecta              AS double OPTIONAL
	WSDATA   ctipoDetecta              AS string OPTIONAL
	WSDATA   ctipoEndereco             AS string OPTIONAL
	WSDATA   ctipoLogradouro           AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_Endereco
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_Endereco
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_Endereco
	Local oClone := ExportacaoEmissorWSMService_Endereco():NEW()
	oClone:cbairro              := ::cbairro
	oClone:ccep                 := ::ccep
	oClone:ccidade              := ::ccidade
	oClone:ccodigo              := ::ccodigo
	oClone:ccomplemento         := ::ccomplemento
	oClone:lenderecoPadrao      := ::lenderecoPadrao
	oClone:cestado              := ::cestado
	oClone:nlatitude            := ::nlatitude
	oClone:clogradouro          := ::clogradouro
	oClone:nlongitude           := ::nlongitude
	oClone:cnumeroLogradouro    := ::cnumeroLogradouro
	oClone:cpais                := ::cpais
	oClone:cpontosDetecta       := ::cpontosDetecta
	oClone:nraioDetecta         := ::nraioDetecta
	oClone:ctipoDetecta         := ::ctipoDetecta
	oClone:ctipoEndereco        := ::ctipoEndereco
	oClone:ctipoLogradouro      := ::ctipoLogradouro
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_Endereco
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cbairro            :=  WSAdvValue( oResponse,"_BAIRRO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ccep               :=  WSAdvValue( oResponse,"_CEP","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ccidade            :=  WSAdvValue( oResponse,"_CIDADE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ccodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ccomplemento       :=  WSAdvValue( oResponse,"_COMPLEMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::lenderecoPadrao    :=  WSAdvValue( oResponse,"_ENDERECOPADRAO","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::cestado            :=  WSAdvValue( oResponse,"_ESTADO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nlatitude          :=  WSAdvValue( oResponse,"_LATITUDE","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::clogradouro        :=  WSAdvValue( oResponse,"_LOGRADOURO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nlongitude         :=  WSAdvValue( oResponse,"_LONGITUDE","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::cnumeroLogradouro  :=  WSAdvValue( oResponse,"_NUMEROLOGRADOURO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cpais              :=  WSAdvValue( oResponse,"_PAIS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cpontosDetecta     :=  WSAdvValue( oResponse,"_PONTOSDETECTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nraioDetecta       :=  WSAdvValue( oResponse,"_RAIODETECTA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ctipoDetecta       :=  WSAdvValue( oResponse,"_TIPODETECTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ctipoEndereco      :=  WSAdvValue( oResponse,"_TIPOENDERECO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ctipoLogradouro    :=  WSAdvValue( oResponse,"_TIPOLOGRADOURO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfEntregaOE

WSSTRUCT ExportacaoEmissorWSMService_ArrayOfEntregaOE
	WSDATA   oWSEntregaOE              AS ExportacaoEmissorWSMService_EntregaOE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ArrayOfEntregaOE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ArrayOfEntregaOE
	::oWSEntregaOE         := {} // Array Of  ExportacaoEmissorWSMService_ENTREGAOE():New()
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ArrayOfEntregaOE
	Local oClone := ExportacaoEmissorWSMService_ArrayOfEntregaOE():NEW()
	oClone:oWSEntregaOE := NIL
	If ::oWSEntregaOE <> NIL 
		oClone:oWSEntregaOE := {}
		aEval( ::oWSEntregaOE , { |x| aadd( oClone:oWSEntregaOE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ArrayOfEntregaOE
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSEntregaOE , ExportacaoEmissorWSMService_EntregaOE():New() )
  			::oWSEntregaOE[len(::oWSEntregaOE)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure Motorista

WSSTRUCT ExportacaoEmissorWSMService_Motorista
	WSDATA   ccnh                      AS string OPTIONAL
	WSDATA   cidentificacao            AS string OPTIONAL
	WSDATA   cnome                     AS string OPTIONAL
	WSDATA   crg                       AS string OPTIONAL
	WSDATA   ctipoIdentificacao        AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_Motorista
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_Motorista
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_Motorista
	Local oClone := ExportacaoEmissorWSMService_Motorista():NEW()
	oClone:ccnh                 := ::ccnh
	oClone:cidentificacao       := ::cidentificacao
	oClone:cnome                := ::cnome
	oClone:crg                  := ::crg
	oClone:ctipoIdentificacao   := ::ctipoIdentificacao
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_Motorista
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ccnh               :=  WSAdvValue( oResponse,"_CNH","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cidentificacao     :=  WSAdvValue( oResponse,"_IDENTIFICACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnome              :=  WSAdvValue( oResponse,"_NOME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::crg                :=  WSAdvValue( oResponse,"_RG","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ctipoIdentificacao :=  WSAdvValue( oResponse,"_TIPOIDENTIFICACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfNotaFiscalOE

WSSTRUCT ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE
	WSDATA   oWSNotaFiscalOE           AS ExportacaoEmissorWSMService_NotaFiscalOE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE
	::oWSNotaFiscalOE      := {} // Array Of  ExportacaoEmissorWSMService_NOTAFISCALOE():New()
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE
	Local oClone := ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE():NEW()
	oClone:oWSNotaFiscalOE := NIL
	If ::oWSNotaFiscalOE <> NIL 
		oClone:oWSNotaFiscalOE := {}
		aEval( ::oWSNotaFiscalOE , { |x| aadd( oClone:oWSNotaFiscalOE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ArrayOfNotaFiscalOE
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSNotaFiscalOE , ExportacaoEmissorWSMService_NotaFiscalOE():New() )
  			::oWSNotaFiscalOE[len(::oWSNotaFiscalOE)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOf_xsd_string

WSSTRUCT ExportacaoEmissorWSMService_ArrayOf_xsd_string
	WSDATA   cstring                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ArrayOf_xsd_string
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ArrayOf_xsd_string
	::cstring              := {} // Array Of  ""
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ArrayOf_xsd_string
	Local oClone := ExportacaoEmissorWSMService_ArrayOf_xsd_string():NEW()
	oClone:cstring              := IIf(::cstring <> NIL , aClone(::cstring) , NIL )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ArrayOf_xsd_string
	Local oNodes1 :=  WSAdvValue( oResponse,"_STRING","string",{},NIL,.T.,"S",NIL,"a") 
	::Init()
	If oResponse = NIL ; Return ; Endif 
	aEval(oNodes1 , { |x| aadd(::cstring ,  x:TEXT  ) } )
Return

// WSDL Data Structure TipoVeiculo

WSSTRUCT ExportacaoEmissorWSMService_TipoVeiculo
	WSDATA   ccodigo                   AS string OPTIONAL
	WSDATA   cdescricao                AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_TipoVeiculo
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_TipoVeiculo
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_TipoVeiculo
	Local oClone := ExportacaoEmissorWSMService_TipoVeiculo():NEW()
	oClone:ccodigo              := ::ccodigo
	oClone:cdescricao           := ::cdescricao
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_TipoVeiculo
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ccodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdescricao         :=  WSAdvValue( oResponse,"_DESCRICAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure Transportadora

WSSTRUCT ExportacaoEmissorWSMService_Transportadora
	WSDATA   ccnpj                     AS string OPTIONAL
	WSDATA   ccodigo                   AS string OPTIONAL
	WSDATA   cnome                     AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_Transportadora
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_Transportadora
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_Transportadora
	Local oClone := ExportacaoEmissorWSMService_Transportadora():NEW()
	oClone:ccnpj                := ::ccnpj
	oClone:ccodigo              := ::ccodigo
	oClone:cnome                := ::cnome
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_Transportadora
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ccnpj              :=  WSAdvValue( oResponse,"_CNPJ","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ccodigo            :=  WSAdvValue( oResponse,"_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnome              :=  WSAdvValue( oResponse,"_NOME","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure NotaFiscalOE

WSSTRUCT ExportacaoEmissorWSMService_NotaFiscalOE
	WSDATA   naltura                   AS double OPTIONAL
	WSDATA   ccentroEmissor            AS string OPTIONAL
	WSDATA   cchaveNFe                 AS string OPTIONAL
	WSDATA   ncomprimento              AS double OPTIONAL
	WSDATA   ccondicaoVenda            AS string OPTIONAL
	WSDATA   cdataEmissao              AS dateTime OPTIONAL
	WSDATA   oWSempresaRecebedora      AS ExportacaoEmissorWSMService_Empresa OPTIONAL
	WSDATA   oWSenderecoEmpresaRecebedora AS ExportacaoEmissorWSMService_Endereco OPTIONAL
	WSDATA   nlargura                  AS double OPTIONAL
	WSDATA   clocalEmissao             AS string OPTIONAL
	WSDATA   nnumEixos                 AS int OPTIONAL
	WSDATA   cnumero                   AS string OPTIONAL
	WSDATA   cnumeroRemessa            AS string OPTIONAL
	WSDATA   npesoBruto                AS double OPTIONAL
	WSDATA   cplacaCarretas            AS string OPTIONAL
	WSDATA   cplacaCavalo              AS string OPTIONAL
	WSDATA   nquantidade               AS int OPTIONAL
	WSDATA   cserie                    AS string OPTIONAL
	WSDATA   nvalor                    AS double OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_NotaFiscalOE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_NotaFiscalOE
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_NotaFiscalOE
	Local oClone := ExportacaoEmissorWSMService_NotaFiscalOE():NEW()
	oClone:naltura              := ::naltura
	oClone:ccentroEmissor       := ::ccentroEmissor
	oClone:cchaveNFe            := ::cchaveNFe
	oClone:ncomprimento         := ::ncomprimento
	oClone:ccondicaoVenda       := ::ccondicaoVenda
	oClone:cdataEmissao         := ::cdataEmissao
	oClone:oWSempresaRecebedora := IIF(::oWSempresaRecebedora = NIL , NIL , ::oWSempresaRecebedora:Clone() )
	oClone:oWSenderecoEmpresaRecebedora := IIF(::oWSenderecoEmpresaRecebedora = NIL , NIL , ::oWSenderecoEmpresaRecebedora:Clone() )
	oClone:nlargura             := ::nlargura
	oClone:clocalEmissao        := ::clocalEmissao
	oClone:nnumEixos            := ::nnumEixos
	oClone:cnumero              := ::cnumero
	oClone:cnumeroRemessa       := ::cnumeroRemessa
	oClone:npesoBruto           := ::npesoBruto
	oClone:cplacaCarretas       := ::cplacaCarretas
	oClone:cplacaCavalo         := ::cplacaCavalo
	oClone:nquantidade          := ::nquantidade
	oClone:cserie               := ::cserie
	oClone:nvalor               := ::nvalor
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_NotaFiscalOE
	Local oNode7
	Local oNode8
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::naltura            :=  WSAdvValue( oResponse,"_ALTURA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ccentroEmissor     :=  WSAdvValue( oResponse,"_CENTROEMISSOR","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cchaveNFe          :=  WSAdvValue( oResponse,"_CHAVENFE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ncomprimento       :=  WSAdvValue( oResponse,"_COMPRIMENTO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ccondicaoVenda     :=  WSAdvValue( oResponse,"_CONDICAOVENDA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataEmissao       :=  WSAdvValue( oResponse,"_DATAEMISSAO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode7 :=  WSAdvValue( oResponse,"_EMPRESARECEBEDORA","Empresa",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode7 != NIL
		::oWSempresaRecebedora := ExportacaoEmissorWSMService_Empresa():New()
		::oWSempresaRecebedora:SoapRecv(oNode7)
	EndIf
	oNode8 :=  WSAdvValue( oResponse,"_ENDERECOEMPRESARECEBEDORA","Endereco",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode8 != NIL
		::oWSenderecoEmpresaRecebedora := ExportacaoEmissorWSMService_Endereco():New()
		::oWSenderecoEmpresaRecebedora:SoapRecv(oNode8)
	EndIf
	::nlargura           :=  WSAdvValue( oResponse,"_LARGURA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::clocalEmissao      :=  WSAdvValue( oResponse,"_LOCALEMISSAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nnumEixos          :=  WSAdvValue( oResponse,"_NUMEIXOS","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::cnumero            :=  WSAdvValue( oResponse,"_NUMERO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnumeroRemessa     :=  WSAdvValue( oResponse,"_NUMEROREMESSA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::npesoBruto         :=  WSAdvValue( oResponse,"_PESOBRUTO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::cplacaCarretas     :=  WSAdvValue( oResponse,"_PLACACARRETAS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cplacaCavalo       :=  WSAdvValue( oResponse,"_PLACACAVALO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nquantidade        :=  WSAdvValue( oResponse,"_QUANTIDADE","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::cserie             :=  WSAdvValue( oResponse,"_SERIE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nvalor             :=  WSAdvValue( oResponse,"_VALOR","double",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure Expedicao

WSSTRUCT ExportacaoEmissorWSMService_Expedicao
	WSDATA   oWSareasPercorridas       AS ExportacaoEmissorWSMService_ArrayOfAreaPercorridaExpedicao OPTIONAL
	WSDATA   ncreditoCarbono           AS double OPTIONAL
	WSDATA   ncustoTotalFrete          AS double OPTIONAL
	WSDATA   ncustoTotalPedagio        AS double OPTIONAL
	WSDATA   cdataConclusaoEstimada    AS dateTime OPTIONAL
	WSDATA   cdataConclusaoPrazoContratual AS dateTime OPTIONAL
	WSDATA   cdataConclusaoReal        AS dateTime OPTIONAL
	WSDATA   cdataConsolidacao         AS dateTime OPTIONAL
	WSDATA   cdataEmbarqueEstimado     AS dateTime OPTIONAL
	WSDATA   cdataEmbarqueReal         AS dateTime OPTIONAL
	WSDATA   cdataFim                  AS dateTime OPTIONAL
	WSDATA   cdataFimCarregamentoEstimado AS dateTime OPTIONAL
	WSDATA   cdataFimCarregamentoReal  AS dateTime OPTIONAL
	WSDATA   cdataInicio               AS dateTime OPTIONAL
	WSDATA   cdataInicioCarregamentoEstimado AS dateTime OPTIONAL
	WSDATA   cdataInicioCarregamentoReal AS dateTime OPTIONAL
	WSDATA   cdataInicioHorarioServicoEstimado AS dateTime OPTIONAL
	WSDATA   cdataInicioHorarioServicoReal AS dateTime OPTIONAL
	WSDATA   cdataPrevisaoConclusao    AS dateTime OPTIONAL
	WSDATA   cdataPrevisaoEmbarque     AS dateTime OPTIONAL
	WSDATA   cdataSaidaEstimada        AS dateTime OPTIONAL
	WSDATA   cdataSaidaReal            AS dateTime OPTIONAL
	WSDATA   cdataUltimaAnalise        AS dateTime OPTIONAL
	WSDATA   ndistanciaContratualEstimada AS double OPTIONAL
	WSDATA   ndistanciaContratualReal  AS double OPTIONAL
	WSDATA   ndistanciaTotalEstimada   AS double OPTIONAL
	WSDATA   ndistanciaTotalReal       AS double OPTIONAL
	WSDATA   oWSfasesCumpridas         AS ExportacaoEmissorWSMService_ArrayOfFaseCumpridaExpedicao OPTIONAL
	WSDATA   cfontePosicionamento      AS string OPTIONAL
	WSDATA   cidentificacaoReferente   AS string OPTIONAL
	WSDATA   cmotivoConclusaoManualExpedicao AS string OPTIONAL
	WSDATA   oWSmotorista              AS ExportacaoEmissorWSMService_Motorista OPTIONAL
	WSDATA   npercentualConclusao      AS double OPTIONAL
	WSDATA   npesoBrutoTotal           AS double OPTIONAL
	WSDATA   cplacaCavalo              AS string OPTIONAL
	WSDATA   nprazoContratualEntrega   AS double OPTIONAL
	WSDATA   oWSrotaAtual              AS ExportacaoEmissorWSMService_RotaExpedicao OPTIONAL
	WSDATA   oWSrotasEstimadas         AS ExportacaoEmissorWSMService_ArrayOfRotaExpedicao OPTIONAL
	WSDATA   oWSrotasReais             AS ExportacaoEmissorWSMService_ArrayOfRotaExpedicao OPTIONAL
	WSDATA   cstatus                   AS string OPTIONAL
	WSDATA   ntempoAgHorarioEstimado   AS double OPTIONAL
	WSDATA   ntempoAgHorarioReal       AS double OPTIONAL
	WSDATA   ntempoTransitoEstimado    AS double OPTIONAL
	WSDATA   ntempoTransitoReal        AS double OPTIONAL
	WSDATA   ctipoFinalizacao          AS string OPTIONAL
	WSDATA   ctipoOrdemServico         AS string OPTIONAL
	WSDATA   oWStipoVeiculo            AS ExportacaoEmissorWSMService_TipoVeiculo OPTIONAL
	WSDATA   oWStransportadora         AS ExportacaoEmissorWSMService_Transportadora OPTIONAL
	WSDATA   oWSultimoPosicionamento   AS ExportacaoEmissorWSMService_Posicionamento OPTIONAL
	WSDATA   lurgente                  AS boolean OPTIONAL
	WSDATA   nvelocidadeMediaEstimada  AS double OPTIONAL
	WSDATA   nvelocidadeMediaReal      AS double OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_Expedicao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_Expedicao
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_Expedicao
	Local oClone := ExportacaoEmissorWSMService_Expedicao():NEW()
	oClone:oWSareasPercorridas  := IIF(::oWSareasPercorridas = NIL , NIL , ::oWSareasPercorridas:Clone() )
	oClone:ncreditoCarbono      := ::ncreditoCarbono
	oClone:ncustoTotalFrete     := ::ncustoTotalFrete
	oClone:ncustoTotalPedagio   := ::ncustoTotalPedagio
	oClone:cdataConclusaoEstimada := ::cdataConclusaoEstimada
	oClone:cdataConclusaoPrazoContratual := ::cdataConclusaoPrazoContratual
	oClone:cdataConclusaoReal   := ::cdataConclusaoReal
	oClone:cdataConsolidacao    := ::cdataConsolidacao
	oClone:cdataEmbarqueEstimado := ::cdataEmbarqueEstimado
	oClone:cdataEmbarqueReal    := ::cdataEmbarqueReal
	oClone:cdataFim             := ::cdataFim
	oClone:cdataFimCarregamentoEstimado := ::cdataFimCarregamentoEstimado
	oClone:cdataFimCarregamentoReal := ::cdataFimCarregamentoReal
	oClone:cdataInicio          := ::cdataInicio
	oClone:cdataInicioCarregamentoEstimado := ::cdataInicioCarregamentoEstimado
	oClone:cdataInicioCarregamentoReal := ::cdataInicioCarregamentoReal
	oClone:cdataInicioHorarioServicoEstimado := ::cdataInicioHorarioServicoEstimado
	oClone:cdataInicioHorarioServicoReal := ::cdataInicioHorarioServicoReal
	oClone:cdataPrevisaoConclusao := ::cdataPrevisaoConclusao
	oClone:cdataPrevisaoEmbarque := ::cdataPrevisaoEmbarque
	oClone:cdataSaidaEstimada   := ::cdataSaidaEstimada
	oClone:cdataSaidaReal       := ::cdataSaidaReal
	oClone:cdataUltimaAnalise   := ::cdataUltimaAnalise
	oClone:ndistanciaContratualEstimada := ::ndistanciaContratualEstimada
	oClone:ndistanciaContratualReal := ::ndistanciaContratualReal
	oClone:ndistanciaTotalEstimada := ::ndistanciaTotalEstimada
	oClone:ndistanciaTotalReal  := ::ndistanciaTotalReal
	oClone:oWSfasesCumpridas    := IIF(::oWSfasesCumpridas = NIL , NIL , ::oWSfasesCumpridas:Clone() )
	oClone:cfontePosicionamento := ::cfontePosicionamento
	oClone:cidentificacaoReferente := ::cidentificacaoReferente
	oClone:cmotivoConclusaoManualExpedicao := ::cmotivoConclusaoManualExpedicao
	oClone:oWSmotorista         := IIF(::oWSmotorista = NIL , NIL , ::oWSmotorista:Clone() )
	oClone:npercentualConclusao := ::npercentualConclusao
	oClone:npesoBrutoTotal      := ::npesoBrutoTotal
	oClone:cplacaCavalo         := ::cplacaCavalo
	oClone:nprazoContratualEntrega := ::nprazoContratualEntrega
	oClone:oWSrotaAtual         := IIF(::oWSrotaAtual = NIL , NIL , ::oWSrotaAtual:Clone() )
	oClone:oWSrotasEstimadas    := IIF(::oWSrotasEstimadas = NIL , NIL , ::oWSrotasEstimadas:Clone() )
	oClone:oWSrotasReais        := IIF(::oWSrotasReais = NIL , NIL , ::oWSrotasReais:Clone() )
	oClone:cstatus              := ::cstatus
	oClone:ntempoAgHorarioEstimado := ::ntempoAgHorarioEstimado
	oClone:ntempoAgHorarioReal  := ::ntempoAgHorarioReal
	oClone:ntempoTransitoEstimado := ::ntempoTransitoEstimado
	oClone:ntempoTransitoReal   := ::ntempoTransitoReal
	oClone:ctipoFinalizacao     := ::ctipoFinalizacao
	oClone:ctipoOrdemServico    := ::ctipoOrdemServico
	oClone:oWStipoVeiculo       := IIF(::oWStipoVeiculo = NIL , NIL , ::oWStipoVeiculo:Clone() )
	oClone:oWStransportadora    := IIF(::oWStransportadora = NIL , NIL , ::oWStransportadora:Clone() )
	oClone:oWSultimoPosicionamento := IIF(::oWSultimoPosicionamento = NIL , NIL , ::oWSultimoPosicionamento:Clone() )
	oClone:lurgente             := ::lurgente
	oClone:nvelocidadeMediaEstimada := ::nvelocidadeMediaEstimada
	oClone:nvelocidadeMediaReal := ::nvelocidadeMediaReal
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_Expedicao
	Local oNode1
	Local oNode28
	Local oNode32
	Local oNode37
	Local oNode38
	Local oNode39
	Local oNode47
	Local oNode48
	Local oNode49
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_AREASPERCORRIDAS","ArrayOfAreaPercorridaExpedicao",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSareasPercorridas := ExportacaoEmissorWSMService_ArrayOfAreaPercorridaExpedicao():New()
		::oWSareasPercorridas:SoapRecv(oNode1)
	EndIf
	::ncreditoCarbono    :=  WSAdvValue( oResponse,"_CREDITOCARBONO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ncustoTotalFrete   :=  WSAdvValue( oResponse,"_CUSTOTOTALFRETE","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ncustoTotalPedagio :=  WSAdvValue( oResponse,"_CUSTOTOTALPEDAGIO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::cdataConclusaoEstimada :=  WSAdvValue( oResponse,"_DATACONCLUSAOESTIMADA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataConclusaoPrazoContratual :=  WSAdvValue( oResponse,"_DATACONCLUSAOPRAZOCONTRATUAL","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataConclusaoReal :=  WSAdvValue( oResponse,"_DATACONCLUSAOREAL","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataConsolidacao  :=  WSAdvValue( oResponse,"_DATACONSOLIDACAO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataEmbarqueEstimado :=  WSAdvValue( oResponse,"_DATAEMBARQUEESTIMADO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataEmbarqueReal  :=  WSAdvValue( oResponse,"_DATAEMBARQUEREAL","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataFim           :=  WSAdvValue( oResponse,"_DATAFIM","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataFimCarregamentoEstimado :=  WSAdvValue( oResponse,"_DATAFIMCARREGAMENTOESTIMADO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataFimCarregamentoReal :=  WSAdvValue( oResponse,"_DATAFIMCARREGAMENTOREAL","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataInicio        :=  WSAdvValue( oResponse,"_DATAINICIO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataInicioCarregamentoEstimado :=  WSAdvValue( oResponse,"_DATAINICIOCARREGAMENTOESTIMADO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataInicioCarregamentoReal :=  WSAdvValue( oResponse,"_DATAINICIOCARREGAMENTOREAL","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataInicioHorarioServicoEstimado :=  WSAdvValue( oResponse,"_DATAINICIOHORARIOSERVICOESTIMADO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataInicioHorarioServicoReal :=  WSAdvValue( oResponse,"_DATAINICIOHORARIOSERVICOREAL","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataPrevisaoConclusao :=  WSAdvValue( oResponse,"_DATAPREVISAOCONCLUSAO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataPrevisaoEmbarque :=  WSAdvValue( oResponse,"_DATAPREVISAOEMBARQUE","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataSaidaEstimada :=  WSAdvValue( oResponse,"_DATASAIDAESTIMADA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataSaidaReal     :=  WSAdvValue( oResponse,"_DATASAIDAREAL","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataUltimaAnalise :=  WSAdvValue( oResponse,"_DATAULTIMAANALISE","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::ndistanciaContratualEstimada :=  WSAdvValue( oResponse,"_DISTANCIACONTRATUALESTIMADA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ndistanciaContratualReal :=  WSAdvValue( oResponse,"_DISTANCIACONTRATUALREAL","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ndistanciaTotalEstimada :=  WSAdvValue( oResponse,"_DISTANCIATOTALESTIMADA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ndistanciaTotalReal :=  WSAdvValue( oResponse,"_DISTANCIATOTALREAL","double",NIL,NIL,NIL,"N",NIL,NIL) 
	oNode28 :=  WSAdvValue( oResponse,"_FASESCUMPRIDAS","ArrayOfFaseCumpridaExpedicao",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode28 != NIL
		::oWSfasesCumpridas := ExportacaoEmissorWSMService_ArrayOfFaseCumpridaExpedicao():New()
		::oWSfasesCumpridas:SoapRecv(oNode28)
	EndIf
	::cfontePosicionamento :=  WSAdvValue( oResponse,"_FONTEPOSICIONAMENTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cidentificacaoReferente :=  WSAdvValue( oResponse,"_IDENTIFICACAOREFERENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cmotivoConclusaoManualExpedicao :=  WSAdvValue( oResponse,"_MOTIVOCONCLUSAOMANUALEXPEDICAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode32 :=  WSAdvValue( oResponse,"_MOTORISTA","Motorista",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode32 != NIL
		::oWSmotorista := ExportacaoEmissorWSMService_Motorista():New()
		::oWSmotorista:SoapRecv(oNode32)
	EndIf
	::npercentualConclusao :=  WSAdvValue( oResponse,"_PERCENTUALCONCLUSAO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::npesoBrutoTotal    :=  WSAdvValue( oResponse,"_PESOBRUTOTOTAL","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::cplacaCavalo       :=  WSAdvValue( oResponse,"_PLACACAVALO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nprazoContratualEntrega :=  WSAdvValue( oResponse,"_PRAZOCONTRATUALENTREGA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	oNode37 :=  WSAdvValue( oResponse,"_ROTAATUAL","RotaExpedicao",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode37 != NIL
		::oWSrotaAtual := ExportacaoEmissorWSMService_RotaExpedicao():New()
		::oWSrotaAtual:SoapRecv(oNode37)
	EndIf
	oNode38 :=  WSAdvValue( oResponse,"_ROTASESTIMADAS","ArrayOfRotaExpedicao",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode38 != NIL
		::oWSrotasEstimadas := ExportacaoEmissorWSMService_ArrayOfRotaExpedicao():New()
		::oWSrotasEstimadas:SoapRecv(oNode38)
	EndIf
	oNode39 :=  WSAdvValue( oResponse,"_ROTASREAIS","ArrayOfRotaExpedicao",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode39 != NIL
		::oWSrotasReais := ExportacaoEmissorWSMService_ArrayOfRotaExpedicao():New()
		::oWSrotasReais:SoapRecv(oNode39)
	EndIf
	::cstatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ntempoAgHorarioEstimado :=  WSAdvValue( oResponse,"_TEMPOAGHORARIOESTIMADO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ntempoAgHorarioReal :=  WSAdvValue( oResponse,"_TEMPOAGHORARIOREAL","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ntempoTransitoEstimado :=  WSAdvValue( oResponse,"_TEMPOTRANSITOESTIMADO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ntempoTransitoReal :=  WSAdvValue( oResponse,"_TEMPOTRANSITOREAL","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ctipoFinalizacao   :=  WSAdvValue( oResponse,"_TIPOFINALIZACAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ctipoOrdemServico  :=  WSAdvValue( oResponse,"_TIPOORDEMSERVICO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode47 :=  WSAdvValue( oResponse,"_TIPOVEICULO","TipoVeiculo",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode47 != NIL
		::oWStipoVeiculo := ExportacaoEmissorWSMService_TipoVeiculo():New()
		::oWStipoVeiculo:SoapRecv(oNode47)
	EndIf
	oNode48 :=  WSAdvValue( oResponse,"_TRANSPORTADORA","Transportadora",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode48 != NIL
		::oWStransportadora := ExportacaoEmissorWSMService_Transportadora():New()
		::oWStransportadora:SoapRecv(oNode48)
	EndIf
	oNode49 :=  WSAdvValue( oResponse,"_ULTIMOPOSICIONAMENTO","Posicionamento",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode49 != NIL
		::oWSultimoPosicionamento := ExportacaoEmissorWSMService_Posicionamento():New()
		::oWSultimoPosicionamento:SoapRecv(oNode49)
	EndIf
	::lurgente           :=  WSAdvValue( oResponse,"_URGENTE","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::nvelocidadeMediaEstimada :=  WSAdvValue( oResponse,"_VELOCIDADEMEDIAESTIMADA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::nvelocidadeMediaReal :=  WSAdvValue( oResponse,"_VELOCIDADEMEDIAREAL","double",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfAreaPercorridaExpedicao

WSSTRUCT ExportacaoEmissorWSMService_ArrayOfAreaPercorridaExpedicao
	WSDATA   oWSAreaPercorridaExpedicao AS ExportacaoEmissorWSMService_AreaPercorridaExpedicao OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ArrayOfAreaPercorridaExpedicao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ArrayOfAreaPercorridaExpedicao
	::oWSAreaPercorridaExpedicao := {} // Array Of  ExportacaoEmissorWSMService_AREAPERCORRIDAEXPEDICAO():New()
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ArrayOfAreaPercorridaExpedicao
	Local oClone := ExportacaoEmissorWSMService_ArrayOfAreaPercorridaExpedicao():NEW()
	oClone:oWSAreaPercorridaExpedicao := NIL
	If ::oWSAreaPercorridaExpedicao <> NIL 
		oClone:oWSAreaPercorridaExpedicao := {}
		aEval( ::oWSAreaPercorridaExpedicao , { |x| aadd( oClone:oWSAreaPercorridaExpedicao , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ArrayOfAreaPercorridaExpedicao
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSAreaPercorridaExpedicao , ExportacaoEmissorWSMService_AreaPercorridaExpedicao():New() )
  			::oWSAreaPercorridaExpedicao[len(::oWSAreaPercorridaExpedicao)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfFaseCumpridaExpedicao

WSSTRUCT ExportacaoEmissorWSMService_ArrayOfFaseCumpridaExpedicao
	WSDATA   oWSFaseCumpridaExpedicao  AS ExportacaoEmissorWSMService_FaseCumpridaExpedicao OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ArrayOfFaseCumpridaExpedicao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ArrayOfFaseCumpridaExpedicao
	::oWSFaseCumpridaExpedicao := {} // Array Of  ExportacaoEmissorWSMService_FASECUMPRIDAEXPEDICAO():New()
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ArrayOfFaseCumpridaExpedicao
	Local oClone := ExportacaoEmissorWSMService_ArrayOfFaseCumpridaExpedicao():NEW()
	oClone:oWSFaseCumpridaExpedicao := NIL
	If ::oWSFaseCumpridaExpedicao <> NIL 
		oClone:oWSFaseCumpridaExpedicao := {}
		aEval( ::oWSFaseCumpridaExpedicao , { |x| aadd( oClone:oWSFaseCumpridaExpedicao , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ArrayOfFaseCumpridaExpedicao
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSFaseCumpridaExpedicao , ExportacaoEmissorWSMService_FaseCumpridaExpedicao():New() )
  			::oWSFaseCumpridaExpedicao[len(::oWSFaseCumpridaExpedicao)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure RotaExpedicao

WSSTRUCT ExportacaoEmissorWSMService_RotaExpedicao
	WSDATA   ncustoFrete               AS double OPTIONAL
	WSDATA   cdataFimDescarga          AS dateTime OPTIONAL
	WSDATA   cdataFimPrazoContratual   AS dateTime OPTIONAL
	WSDATA   cdataFimTransito          AS dateTime OPTIONAL
	WSDATA   cdataInicioDescarga       AS dateTime OPTIONAL
	WSDATA   cdataInicioHorarioServico AS dateTime OPTIONAL
	WSDATA   cdataInicioTransito       AS dateTime OPTIONAL
	WSDATA   ndistancia                AS double OPTIONAL
	WSDATA   oWSempresaDestino         AS ExportacaoEmissorWSMService_Empresa OPTIONAL
	WSDATA   oWSempresaOrigem          AS ExportacaoEmissorWSMService_Empresa OPTIONAL
	WSDATA   oWSenderecoEmpresaDestino AS ExportacaoEmissorWSMService_Endereco OPTIONAL
	WSDATA   oWSenderecoEmpresaOrigem  AS ExportacaoEmissorWSMService_Endereco OPTIONAL
	WSDATA   nordem                    AS int OPTIONAL
	WSDATA   npercentualConclusao      AS double OPTIONAL
	WSDATA   npesoTotalEntrega         AS double OPTIONAL
	WSDATA   nprazoContratualEntrega   AS double OPTIONAL
	WSDATA   cstatus                   AS string OPTIONAL
	WSDATA   ctipo                     AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_RotaExpedicao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_RotaExpedicao
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_RotaExpedicao
	Local oClone := ExportacaoEmissorWSMService_RotaExpedicao():NEW()
	oClone:ncustoFrete          := ::ncustoFrete
	oClone:cdataFimDescarga     := ::cdataFimDescarga
	oClone:cdataFimPrazoContratual := ::cdataFimPrazoContratual
	oClone:cdataFimTransito     := ::cdataFimTransito
	oClone:cdataInicioDescarga  := ::cdataInicioDescarga
	oClone:cdataInicioHorarioServico := ::cdataInicioHorarioServico
	oClone:cdataInicioTransito  := ::cdataInicioTransito
	oClone:ndistancia           := ::ndistancia
	oClone:oWSempresaDestino    := IIF(::oWSempresaDestino = NIL , NIL , ::oWSempresaDestino:Clone() )
	oClone:oWSempresaOrigem     := IIF(::oWSempresaOrigem = NIL , NIL , ::oWSempresaOrigem:Clone() )
	oClone:oWSenderecoEmpresaDestino := IIF(::oWSenderecoEmpresaDestino = NIL , NIL , ::oWSenderecoEmpresaDestino:Clone() )
	oClone:oWSenderecoEmpresaOrigem := IIF(::oWSenderecoEmpresaOrigem = NIL , NIL , ::oWSenderecoEmpresaOrigem:Clone() )
	oClone:nordem               := ::nordem
	oClone:npercentualConclusao := ::npercentualConclusao
	oClone:npesoTotalEntrega    := ::npesoTotalEntrega
	oClone:nprazoContratualEntrega := ::nprazoContratualEntrega
	oClone:cstatus              := ::cstatus
	oClone:ctipo                := ::ctipo
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_RotaExpedicao
	Local oNode9
	Local oNode10
	Local oNode11
	Local oNode12
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::ncustoFrete        :=  WSAdvValue( oResponse,"_CUSTOFRETE","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::cdataFimDescarga   :=  WSAdvValue( oResponse,"_DATAFIMDESCARGA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataFimPrazoContratual :=  WSAdvValue( oResponse,"_DATAFIMPRAZOCONTRATUAL","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataFimTransito   :=  WSAdvValue( oResponse,"_DATAFIMTRANSITO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataInicioDescarga :=  WSAdvValue( oResponse,"_DATAINICIODESCARGA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataInicioHorarioServico :=  WSAdvValue( oResponse,"_DATAINICIOHORARIOSERVICO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataInicioTransito :=  WSAdvValue( oResponse,"_DATAINICIOTRANSITO","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::ndistancia         :=  WSAdvValue( oResponse,"_DISTANCIA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	oNode9 :=  WSAdvValue( oResponse,"_EMPRESADESTINO","Empresa",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode9 != NIL
		::oWSempresaDestino := ExportacaoEmissorWSMService_Empresa():New()
		::oWSempresaDestino:SoapRecv(oNode9)
	EndIf
	oNode10 :=  WSAdvValue( oResponse,"_EMPRESAORIGEM","Empresa",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode10 != NIL
		::oWSempresaOrigem := ExportacaoEmissorWSMService_Empresa():New()
		::oWSempresaOrigem:SoapRecv(oNode10)
	EndIf
	oNode11 :=  WSAdvValue( oResponse,"_ENDERECOEMPRESADESTINO","Endereco",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode11 != NIL
		::oWSenderecoEmpresaDestino := ExportacaoEmissorWSMService_Endereco():New()
		::oWSenderecoEmpresaDestino:SoapRecv(oNode11)
	EndIf
	oNode12 :=  WSAdvValue( oResponse,"_ENDERECOEMPRESAORIGEM","Endereco",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode12 != NIL
		::oWSenderecoEmpresaOrigem := ExportacaoEmissorWSMService_Endereco():New()
		::oWSenderecoEmpresaOrigem:SoapRecv(oNode12)
	EndIf
	::nordem             :=  WSAdvValue( oResponse,"_ORDEM","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::npercentualConclusao :=  WSAdvValue( oResponse,"_PERCENTUALCONCLUSAO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::npesoTotalEntrega  :=  WSAdvValue( oResponse,"_PESOTOTALENTREGA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::nprazoContratualEntrega :=  WSAdvValue( oResponse,"_PRAZOCONTRATUALENTREGA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::cstatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ctipo              :=  WSAdvValue( oResponse,"_TIPO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfRotaExpedicao

WSSTRUCT ExportacaoEmissorWSMService_ArrayOfRotaExpedicao
	WSDATA   oWSRotaExpedicao          AS ExportacaoEmissorWSMService_RotaExpedicao OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ArrayOfRotaExpedicao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ArrayOfRotaExpedicao
	::oWSRotaExpedicao     := {} // Array Of  ExportacaoEmissorWSMService_ROTAEXPEDICAO():New()
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ArrayOfRotaExpedicao
	Local oClone := ExportacaoEmissorWSMService_ArrayOfRotaExpedicao():NEW()
	oClone:oWSRotaExpedicao := NIL
	If ::oWSRotaExpedicao <> NIL 
		oClone:oWSRotaExpedicao := {}
		aEval( ::oWSRotaExpedicao , { |x| aadd( oClone:oWSRotaExpedicao , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ArrayOfRotaExpedicao
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSRotaExpedicao , ExportacaoEmissorWSMService_RotaExpedicao():New() )
  			::oWSRotaExpedicao[len(::oWSRotaExpedicao)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure EntregaOE

WSSTRUCT ExportacaoEmissorWSMService_EntregaOE
	WSDATA   oWSempresaRecebedora      AS ExportacaoEmissorWSMService_Empresa OPTIONAL
	WSDATA   oWSenderecoEmpresaRecebedora AS ExportacaoEmissorWSMService_Endereco OPTIONAL
	WSDATA   oWSitens                  AS ExportacaoEmissorWSMService_ArrayOfItemOE OPTIONAL
	WSDATA   nnumeroEntrega            AS long OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_EntregaOE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_EntregaOE
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_EntregaOE
	Local oClone := ExportacaoEmissorWSMService_EntregaOE():NEW()
	oClone:oWSempresaRecebedora := IIF(::oWSempresaRecebedora = NIL , NIL , ::oWSempresaRecebedora:Clone() )
	oClone:oWSenderecoEmpresaRecebedora := IIF(::oWSenderecoEmpresaRecebedora = NIL , NIL , ::oWSenderecoEmpresaRecebedora:Clone() )
	oClone:oWSitens             := IIF(::oWSitens = NIL , NIL , ::oWSitens:Clone() )
	oClone:nnumeroEntrega       := ::nnumeroEntrega
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_EntregaOE
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_EMPRESARECEBEDORA","Empresa",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSempresaRecebedora := ExportacaoEmissorWSMService_Empresa():New()
		::oWSempresaRecebedora:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_ENDERECOEMPRESARECEBEDORA","Endereco",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSenderecoEmpresaRecebedora := ExportacaoEmissorWSMService_Endereco():New()
		::oWSenderecoEmpresaRecebedora:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_ITENS","ArrayOfItemOE",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSitens := ExportacaoEmissorWSMService_ArrayOfItemOE():New()
		::oWSitens:SoapRecv(oNode3)
	EndIf
	::nnumeroEntrega     :=  WSAdvValue( oResponse,"_NUMEROENTREGA","long",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure AreaPercorridaExpedicao

WSSTRUCT ExportacaoEmissorWSMService_AreaPercorridaExpedicao
	WSDATA   cdataEntrada              AS dateTime OPTIONAL
	WSDATA   cdataSaida                AS dateTime OPTIONAL
	WSDATA   cnomeArea                 AS string OPTIONAL
	WSDATA   nordem                    AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_AreaPercorridaExpedicao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_AreaPercorridaExpedicao
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_AreaPercorridaExpedicao
	Local oClone := ExportacaoEmissorWSMService_AreaPercorridaExpedicao():NEW()
	oClone:cdataEntrada         := ::cdataEntrada
	oClone:cdataSaida           := ::cdataSaida
	oClone:cnomeArea            := ::cnomeArea
	oClone:nordem               := ::nordem
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_AreaPercorridaExpedicao
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cdataEntrada       :=  WSAdvValue( oResponse,"_DATAENTRADA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataSaida         :=  WSAdvValue( oResponse,"_DATASAIDA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnomeArea          :=  WSAdvValue( oResponse,"_NOMEAREA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nordem             :=  WSAdvValue( oResponse,"_ORDEM","int",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure FaseCumpridaExpedicao

WSSTRUCT ExportacaoEmissorWSMService_FaseCumpridaExpedicao
	WSDATA   cdataPrimeiraEntrada      AS dateTime OPTIONAL
	WSDATA   cdataUltimaSaida          AS dateTime OPTIONAL
	WSDATA   cnomeArea                 AS string OPTIONAL
	WSDATA   cnomeFase                 AS string OPTIONAL
	WSDATA   ntempoTotalPermanencia    AS double OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_FaseCumpridaExpedicao
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_FaseCumpridaExpedicao
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_FaseCumpridaExpedicao
	Local oClone := ExportacaoEmissorWSMService_FaseCumpridaExpedicao():NEW()
	oClone:cdataPrimeiraEntrada := ::cdataPrimeiraEntrada
	oClone:cdataUltimaSaida     := ::cdataUltimaSaida
	oClone:cnomeArea            := ::cnomeArea
	oClone:cnomeFase            := ::cnomeFase
	oClone:ntempoTotalPermanencia := ::ntempoTotalPermanencia
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_FaseCumpridaExpedicao
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cdataPrimeiraEntrada :=  WSAdvValue( oResponse,"_DATAPRIMEIRAENTRADA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cdataUltimaSaida   :=  WSAdvValue( oResponse,"_DATAULTIMASAIDA","dateTime",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnomeArea          :=  WSAdvValue( oResponse,"_NOMEAREA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnomeFase          :=  WSAdvValue( oResponse,"_NOMEFASE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ntempoTotalPermanencia :=  WSAdvValue( oResponse,"_TEMPOTOTALPERMANENCIA","double",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfItemOE

WSSTRUCT ExportacaoEmissorWSMService_ArrayOfItemOE
	WSDATA   oWSItemOE                 AS ExportacaoEmissorWSMService_ItemOE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ArrayOfItemOE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ArrayOfItemOE
	::oWSItemOE            := {} // Array Of  ExportacaoEmissorWSMService_ITEMOE():New()
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ArrayOfItemOE
	Local oClone := ExportacaoEmissorWSMService_ArrayOfItemOE():NEW()
	oClone:oWSItemOE := NIL
	If ::oWSItemOE <> NIL 
		oClone:oWSItemOE := {}
		aEval( ::oWSItemOE , { |x| aadd( oClone:oWSItemOE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ArrayOfItemOE
	Local nRElem1 , nTElem1
	Local aNodes1 := WSRPCGetNode(oResponse,.T.)
	::Init()
	If oResponse = NIL ; Return ; Endif 
	nTElem1 := len(aNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( aNodes1[nRElem1] )
			aadd(::oWSItemOE , ExportacaoEmissorWSMService_ItemOE():New() )
  			::oWSItemOE[len(::oWSItemOE)]:SoapRecv(aNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ItemOE

WSSTRUCT ExportacaoEmissorWSMService_ItemOE
	WSDATA   naltura                   AS double OPTIONAL
	WSDATA   ccodigoLocalEmbarque      AS string OPTIONAL
	WSDATA   ccodigoProduto            AS string OPTIONAL
	WSDATA   ncomprimento              AS double OPTIONAL
	WSDATA   cembalagem                AS string OPTIONAL
	WSDATA   nlargura                  AS double OPTIONAL
	WSDATA   clocalizacaoPatio         AS string OPTIONAL
	WSDATA   cnomeCliente              AS string OPTIONAL
	WSDATA   cnomeProduto              AS string OPTIONAL
	WSDATA   nnumeroItem               AS int OPTIONAL
	WSDATA   cnumeroLote               AS string OPTIONAL
	WSDATA   nnumeroVolume             AS long OPTIONAL
	WSDATA   nordemVenda               AS long OPTIONAL
	WSDATA   npesoBruto                AS double OPTIONAL
	WSDATA   npesoLiquido              AS double OPTIONAL
	WSDATA   nquantidade               AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ExportacaoEmissorWSMService_ItemOE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ExportacaoEmissorWSMService_ItemOE
Return

WSMETHOD CLONE WSCLIENT ExportacaoEmissorWSMService_ItemOE
	Local oClone := ExportacaoEmissorWSMService_ItemOE():NEW()
	oClone:naltura              := ::naltura
	oClone:ccodigoLocalEmbarque := ::ccodigoLocalEmbarque
	oClone:ccodigoProduto       := ::ccodigoProduto
	oClone:ncomprimento         := ::ncomprimento
	oClone:cembalagem           := ::cembalagem
	oClone:nlargura             := ::nlargura
	oClone:clocalizacaoPatio    := ::clocalizacaoPatio
	oClone:cnomeCliente         := ::cnomeCliente
	oClone:cnomeProduto         := ::cnomeProduto
	oClone:nnumeroItem          := ::nnumeroItem
	oClone:cnumeroLote          := ::cnumeroLote
	oClone:nnumeroVolume        := ::nnumeroVolume
	oClone:nordemVenda          := ::nordemVenda
	oClone:npesoBruto           := ::npesoBruto
	oClone:npesoLiquido         := ::npesoLiquido
	oClone:nquantidade          := ::nquantidade
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ExportacaoEmissorWSMService_ItemOE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::naltura            :=  WSAdvValue( oResponse,"_ALTURA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::ccodigoLocalEmbarque :=  WSAdvValue( oResponse,"_CODIGOLOCALEMBARQUE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ccodigoProduto     :=  WSAdvValue( oResponse,"_CODIGOPRODUTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::ncomprimento       :=  WSAdvValue( oResponse,"_COMPRIMENTO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::cembalagem         :=  WSAdvValue( oResponse,"_EMBALAGEM","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nlargura           :=  WSAdvValue( oResponse,"_LARGURA","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::clocalizacaoPatio  :=  WSAdvValue( oResponse,"_LOCALIZACAOPATIO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnomeCliente       :=  WSAdvValue( oResponse,"_NOMECLIENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cnomeProduto       :=  WSAdvValue( oResponse,"_NOMEPRODUTO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nnumeroItem        :=  WSAdvValue( oResponse,"_NUMEROITEM","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::cnumeroLote        :=  WSAdvValue( oResponse,"_NUMEROLOTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nnumeroVolume      :=  WSAdvValue( oResponse,"_NUMEROVOLUME","long",NIL,NIL,NIL,"N",NIL,NIL) 
	::nordemVenda        :=  WSAdvValue( oResponse,"_ORDEMVENDA","long",NIL,NIL,NIL,"N",NIL,NIL) 
	::npesoBruto         :=  WSAdvValue( oResponse,"_PESOBRUTO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::npesoLiquido       :=  WSAdvValue( oResponse,"_PESOLIQUIDO","double",NIL,NIL,NIL,"N",NIL,NIL) 
	::nquantidade        :=  WSAdvValue( oResponse,"_QUANTIDADE","int",NIL,NIL,NIL,"N",NIL,NIL) 
Return


