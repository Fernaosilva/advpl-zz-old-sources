#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

Static lOptXML := ExistBlock("OPTXML")
Static cUrl := SuperGetMv("MV_OPTURL",.F.,"http://ws.opentechgr.com.br/sgropenteste2/sgropentech.asmx")

/* ===============================================================================
WSDL Location    \\localhost\c$\aProjetos\OpenTech\Fontes\WSClient\0204_sgropentech.wsdl
Gerado em        04/02/14 16:05:47
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _FJPQABD ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSsgrOpentech
------------------------------------------------------------------------------- */

WSCLIENT WSsgrOpentech

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD sgrAdicionarVeiculoRapidoComp
	WSMETHOD sgrAdicionarVeiculoRapidoCompV2
	WSMETHOD sgrAdicionarVeiculoRapidoCompV3
	WSMETHOD sgrAdicionarVeiculoRapidoCompV4
	WSMETHOD sgrListaDireitosAcesso
	WSMETHOD sgrValidaAcesso
	WSMETHOD sgrListaTipoDocumento
	WSMETHOD sgrRetornaPosEntrega
	WSMETHOD sgrRelPosVeic
	WSMETHOD sgrRelPosicaoVeiculo
	WSMETHOD sgrRelPosicaoVeiculoV2
	WSMETHOD sgrRelColetaEntregaAlertasTemperatura
	WSMETHOD sgrRelColetaEntregaDistanciaPercorrida
	WSMETHOD sgrRelColetaEntregaListaEntregas
	WSMETHOD sgrRelColetaEntregaHistoricoTemperaturas
	WSMETHOD sgrRelColetaEntregaTemperaturas
	WSMETHOD sgrAdicionarPessoaFisicaRapido
	WSMETHOD sgrAdicionarPessoaFisicaRapidoV2
	WSMETHOD sgrAdicionarPessoaFisicaRapidoV3
	WSMETHOD sgrVerificaViagemVeiculo
	WSMETHOD sgrConsultaCodigoVeiculo
	WSMETHOD sgrConsultaGoogleMaps
	WSMETHOD sgrNovaEntregaProduto
	WSMETHOD sgrNovaEntregaProdutoV2
	WSMETHOD sgrNovaEntregaProdutoV3
	WSMETHOD sgrIncluirDocumentoAE
	WSMETHOD sgrIniciarViagem
	WSMETHOD sgrFinalizarViagem
	WSMETHOD sgrCancelarViagem
	WSMETHOD sgrAlteraProdutoAe
	WSMETHOD sgrCancelarEntrega
	WSMETHOD sgrListaTPOperacao
	WSMETHOD sgrListaModelosGeral
	WSMETHOD sgrListaPontosApoioCliente
	WSMETHOD sgrListaVeicViagAtraso
	WSMETHOD sgrListaAtualizacoes
	WSMETHOD sgrGerarAEv2
	WSMETHOD sgrGerarAEv3
	WSMETHOD sgrGerarAEv4
	WSMETHOD sgrGerarAEv5
	WSMETHOD sgrGerarAEv6
	WSMETHOD sgrCriarAE
	WSMETHOD sgrCriarAEv2
	WSMETHOD sgrListaInformacoesVeiculo
	WSMETHOD sgrListaInformacoesEventos
	WSMETHOD sgrListaInformacoesEventosV2
	WSMETHOD sgrListaAE
	WSMETHOD sgrRetornaCodigoCNPJCPFOpen
	WSMETHOD sgrRetornaPosicaoFrota
	WSMETHOD sgrRetornaUltAENrControleCarga
	WSMETHOD sgrRetornaDestPorCodCli
	WSMETHOD sgrRetornaEnderecosLocalEntrega
	WSMETHOD sgrTrocarCavalo
	WSMETHOD sgrTrocarCavaloAE
	WSMETHOD sgrCadastroDestinatarios
	WSMETHOD sgrRetornaAtualizacoesMotoristas
	WSMETHOD sgrTrocarMotorista
	WSMETHOD sgrTrocarMotoristaAE
	WSMETHOD sgrRetornaAtualizacoesVeiculos
	WSMETHOD sgrRetornaQuilometragemVeiculo
	WSMETHOD sgrRetornaDocumentosReferenciaTempo
	WSMETHOD sgrTrocarRota
	WSMETHOD sgrProcMonit
	WSMETHOD sgrRetornaUltimaPosicaoVeiculo
	WSMETHOD sgrRetornaPosicaoVeiculo
	WSMETHOD sgrListaAlvosClienteInstrucao
	WSMETHOD sgrListaEntidadesMOPP
	WSMETHOD sgrIncluirDocumentosEntregas
	WSMETHOD sgrRetornaDocumentos
	WSMETHOD sgrAlterarPrevisaoFimViagem
	WSMETHOD sgrListaRegistrosTabelasAtualizados
	WSMETHOD sgrAmbevInsereLogErrosAE
	WSMETHOD sgrAmbevAtualizarEntregasErros
	WSMETHOD sgrAmbevAtualizarEntregasViagemGerada
	WSMETHOD sgrAmbevRetornarMotorista
	WSMETHOD sgrAmbevRetornarCDD
	WSMETHOD sgrAmbevRetornarEntregas
	WSMETHOD sgrHabilitarPesquisaExpressa
	WSMETHOD sgrRetornaReservasCliente
	WSMETHOD sgrRetornaRotasAlteradas
	WSMETHOD sgrRetornaRotaCliente
	WSMETHOD sgrAtualizarDocumentosEntregas
	WSMETHOD sgrTrocarCarreta
	WSMETHOD sgrTrocarCarretaAE
	WSMETHOD sgrRetornaJornadaMotorista
	WSMETHOD sgrGerarVeiculoV5
	WSMETHOD sgrGerarVeiculoV6
	WSMETHOD sgrAtualizarDocumentoAE
	WSMETHOD sgrGerarHashCliente
	WSMETHOD sgrEdicaoDocumentoV2
	WSMETHOD sgrLogin
	WSMETHOD sgrListaLogotipos
	WSMETHOD sgrListaPASUsuario
	WSMETHOD sgrListaEmpresasPASUsuario
	WSMETHOD sgrVerificaPAS
	WSMETHOD sgrVerificaCombEsc
	WSMETHOD sgrVerificaHorarioParaRodar
	WSMETHOD sgrListaImagens
	WSMETHOD sgrRetornaPF
	WSMETHOD sgrRetornaUnidades
	WSMETHOD sgrRetornaPJ
	WSMETHOD sgrListaTiposSensoresTemperatura
	WSMETHOD sgrAtualizaSensoresTemperaturaVeiculo
	WSMETHOD sgrRetornaVeic
	WSMETHOD sgrRetornaVeicV2
	WSMETHOD sgrEnviaPesquisaVeic
	WSMETHOD sgrEnviaPesquisaVeicV2
	WSMETHOD sgrEnviaPesquisaExpressaVeic
	WSMETHOD sgrEnviaPesquisaPF
	WSMETHOD sgrEnviaPesquisaPFV2
	WSMETHOD sgrEnviaPesquisaExpressaPF
	WSMETHOD sgrConsultaVeic
	WSMETHOD sgrConsultaPF
	WSMETHOD sgrListaCidades
	WSMETHOD sgrListaCidadesCliente
	WSMETHOD sgrAdicionaPFPJDocsAE
	WSMETHOD sgrAdicionaDocsAE
	WSMETHOD sgrListaRotas
	WSMETHOD sgrListaAEporData
	WSMETHOD sgrListaPontosRota
	WSMETHOD sgrListaTrechosRota
	WSMETHOD sgrListaParametrosTemperatura
	WSMETHOD sgrAtualizaParametrosTemperatura
	WSMETHOD sgrListaCidadesRota
	WSMETHOD sgrListaProdutos
	WSMETHOD sgrListaPais
	WSMETHOD sgrListaCategoriaCNH
	WSMETHOD sgrListaTransportadoras
	WSMETHOD sgrListaTransportadorasTotal
	WSMETHOD sgrListaDestinatarios
	WSMETHOD sgrListaUnidadesCliente
	WSMETHOD sgrListaOperacoesCliente
	WSMETHOD sgrListaBanco
	WSMETHOD sgrListaEmbarcadores
	WSMETHOD sgrProcuraCidade
	WSMETHOD sgrProcuraRota
	WSMETHOD sgrRetornaRotaOriDest
	WSMETHOD sgrGerarAE
	WSMETHOD sgrListaOrgaoEmissorRG
	WSMETHOD sgrListaMarcas
	WSMETHOD sgrListaModelos
	WSMETHOD sgrColetaEntregaReservaContato
	WSMETHOD sgrColetaEntregaLiberaContato
	WSMETHOD sgrListaUF
	WSMETHOD sgrListaEstadoCivil
	WSMETHOD sgrListaTipoRelacionamento
	WSMETHOD sgrListaNacionalidade
	WSMETHOD sgrColetaEntregaAdicionaContato
	WSMETHOD sgrColetaEntregaListaObservacoes
	WSMETHOD sgrColetaEntregaListaReservaContato
	WSMETHOD sgrColetaEntregaLista
	WSMETHOD sgrListaTiposVeiculos
	WSMETHOD sgrRetornaAtualizacoesEntregas
	WSMETHOD sgrRetornaAtualizacoesEntregasPorData
	WSMETHOD sgrListaCores
	WSMETHOD sgrEdicaoDocumento
	WSMETHOD sgrListaTiposCarroceria
	WSMETHOD sgrListaTiposVeiculosCarrocerias
	WSMETHOD sgrListaTiposAcessorio
	WSMETHOD sgrListaTiposAcessorioVeiculosCarrocerias
	WSMETHOD sgrListaTiposCombustivel
	WSMETHOD sgrListaProfissao
	WSMETHOD sgrListaTiposEstadoCivil
	WSMETHOD sgrListaTiposSituacaoResidencia
	WSMETHOD sgrListaTiposRelacionamento
	WSMETHOD sgrListaTiposOperacao
	WSMETHOD sgrListaTiposVinculoPF
	WSMETHOD sgrListaTiposVinculoVeic
	WSMETHOD sgrListaCamposOrdenacao
	WSMETHOD sgrListaTipoPessoaFisica
	WSMETHOD sgrListaEmpresasRastreamento
	WSMETHOD sgrListaUltimaAEVeiculo
	WSMETHOD sgrListaUltimaAEControleCarga
	WSMETHOD sgrRetornaPlacaVeiculo
	WSMETHOD sgrRetornaAE
	WSMETHOD sgrRetornaAEV2
	WSMETHOD sgrAdicionaRefPessoais
	WSMETHOD sgrAtualizaFotoPF
	WSMETHOD sgrRelColetaEntregaTempoRespostaOperador
	WSMETHOD sgrRelRotaCliente
	WSMETHOD sgrRelPFCliente
	WSMETHOD sgrRelHistViagem
	WSMETHOD sgrRelInstRastreamento
	WSMETHOD sgrRelProgramacao
	WSMETHOD sgrRelNaoConformidades
	WSMETHOD sgrListaTipoNConf
	WSMETHOD sgrRelRotasCli
	WSMETHOD sgrSituacaoViagem
	WSMETHOD sgrRelSugestoesReclamacoes
	WSMETHOD sgrRelDesempenhoViagem
	WSMETHOD sgrRelColetaseEntregas
	WSMETHOD sgrRelRelacaoAutorizacaoEmbarqueV2
	WSMETHOD sgrRelRelacaoAutorizacaoEmbarqueOrdenacao
	WSMETHOD sgrRelRelacaoAutorizacaoEmbarque
	WSMETHOD sgrGerarPessoaFisica
	WSMETHOD sgrGerarPessoaFisicaV2
	WSMETHOD sgrGerarPessoaFisicaV3
	WSMETHOD sgrGerarPessoaFisicaV4
	WSMETHOD sgrGerarVeiculo
	WSMETHOD sgrGerarVeiculoV2
	WSMETHOD sgrGerarVeiculoV3
	WSMETHOD sgrGerarVeiculoV4
	WSMETHOD sgrAdicionarVeiculoRapido
	WSMETHOD sgrAtualizarOperacaoVeiculoMotorista
	WSMETHOD sgrAtualizarUnidadeRespVeiculoMotorista

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cchaveacesso              AS string
	WSDATA   ncdpas                    AS int
	WSDATA   ncdcliente                AS int
	WSDATA   ncdpaisorigem             AS int
	WSDATA   ncdModVeic                AS int
	WSDATA   ncdTpVeic                 AS int
	WSDATA   ncdCor                    AS int
	WSDATA   nnrAnoFab                 AS int
	WSDATA   ncdTipoCar                AS int
	WSDATA   ncdCidLicencia            AS int
	WSDATA   cnrPlaca                  AS string
	WSDATA   ncdEmpRastrea             AS int
	WSDATA   ccdEnderRastr             AS string
	WSDATA   cnrFrota                  AS string
	WSDATA   oWSacessorios             AS sgrOpentech_ArrayOfInt
	WSDATA   oWSsgrAdicionarVeiculoRapidoCompResult AS sgrOpentech_sgrData
	WSDATA   cflVinculo                AS string
	WSDATA   oWSsgrAdicionarVeiculoRapidoCompV2Result AS sgrOpentech_sgrData
	WSDATA   ncdEmpRastrea2            AS int
	WSDATA   ccdEnderRastr2            AS string
	WSDATA   oWSsgrAdicionarVeiculoRapidoCompV3Result AS sgrOpentech_sgrData
	WSDATA   nvlCapPallets             AS decimal
	WSDATA   nvlTara                   AS decimal
	WSDATA   nvlCapVol                 AS decimal
	WSDATA   nvlCapPeso                AS decimal
	WSDATA   oWSsgrAdicionarVeiculoRapidoCompV4Result AS sgrOpentech_sgrData
	WSDATA   ccdsistema                AS string
	WSDATA   oWSsgrListaDireitosAcessoResult AS sgrOpentech_sgrData
	WSDATA   ccodigoAPL                AS string
	WSDATA   oWSsgrValidaAcessoResult  AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTipoDocumentoResult AS sgrOpentech_sgrData
	WSDATA   nAE                       AS int
	WSDATA   cnrDocumento              AS string
	WSDATA   cnrCNPJ                   AS string
	WSDATA   ncdCli                    AS int
	WSDATA   cnrContCarga              AS string
	WSDATA   oWSsgrRetornaPosEntregaResult AS sgrOpentech_sgrData
	WSDATA   lCidade                   AS boolean
	WSDATA   lPtoApoio                 AS boolean
	WSDATA   lPtoRef                   AS boolean
	WSDATA   cControleCarga            AS string
	WSDATA   oWSCavalo                 AS sgrOpentech_ArrayOfInt
	WSDATA   oWSCarreta1               AS sgrOpentech_ArrayOfInt
	WSDATA   oWSFrota                  AS sgrOpentech_ArrayOfString
	WSDATA   oWSsgrRelPosVeicResult    AS sgrOpentech_sgrData
	WSDATA   oWSCarreta                AS sgrOpentech_ArrayOfSgrVeiculo
	WSDATA   ncdtransp                 AS int
	WSDATA   oWSsgrRelPosicaoVeiculoResult AS sgrOpentech_sgrData
	WSDATA   cdtInicial                AS string
	WSDATA   cdtFinal                  AS string
	WSDATA   oWSsgrRelPosicaoVeiculoV2Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelColetaEntregaAlertasTemperaturaResult AS sgrOpentech_sgrData
	WSDATA   ncdpaisorigemveic         AS int
	WSDATA   nvisLojas                 AS int
	WSDATA   oWSsgrRelColetaEntregaDistanciaPercorridaResult AS sgrOpentech_sgrData
	WSDATA   ctiporelatorio            AS string
	WSDATA   ncddest                   AS int
	WSDATA   oWSsgrRelColetaEntregaListaEntregasResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelColetaEntregaHistoricoTemperaturasResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelColetaEntregaTemperaturasResult AS sgrOpentech_sgrData
	WSDATA   nnumDocOrgExp             AS int
	WSDATA   nnumDocUF                 AS int
	WSDATA   cstrDocVinculo            AS string
	WSDATA   cdtDocEmissao             AS string
	WSDATA   cdtDocEmissaoCNH          AS string
	WSDATA   cdtDocVencCNH             AS string
	WSDATA   cdtDocVencMOOP            AS string
	WSDATA   cstrDocCPF                AS string
	WSDATA   cstrDocRG                 AS string
	WSDATA   cstrDocNrCNH              AS string
	WSDATA   cstrDocCategoria          AS string
	WSDATA   cstrDocNrRegistro         AS string
	WSDATA   cdtDpNascimento           AS string
	WSDATA   nnumDpNacionalidade       AS int
	WSDATA   cstrDpNome                AS string
	WSDATA   nnumEndCidade             AS int
	WSDATA   cstrEndFone1              AS string
	WSDATA   cstrEndFone2              AS string
	WSDATA   cstrEndFax                AS string
	WSDATA   oWSsgrAdicionarPessoaFisicaRapidoResult AS sgrOpentech_sgrData
	WSDATA   ncdEntidadeMOPP           AS int
	WSDATA   cnrMOPP                   AS string
	WSDATA   cdtContratacao            AS string
	WSDATA   cnrMatricula              AS string
	WSDATA   oWSsgrAdicionarPessoaFisicaRapidoV2Result AS sgrOpentech_sgrData
	WSDATA   cDDD1                     AS string
	WSDATA   cDDD2                     AS string
	WSDATA   cDDDFax                   AS string
	WSDATA   oWSsgrAdicionarPessoaFisicaRapidoV3Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrVerificaViagemVeiculoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrConsultaCodigoVeiculoResult AS sgrOpentech_sgrData
	WSDATA   cendereco                 AS string
	WSDATA   oWSsgrConsultaGoogleMapsResult AS sgrOpentech_sgrData
	WSDATA   ncdviagem                 AS int
	WSDATA   oWSdocumentos             AS sgrOpentech_ArrayOfSgrDocumentoProduto
	WSDATA   oWSsgrNovaEntregaProdutoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrNovaEntregaProdutoV2Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrNovaEntregaProdutoV3Result AS sgrOpentech_sgrData
	WSDATA   ncdclienteopentech        AS int
	WSDATA   oWSsgrIncluirDocumentoAEResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrIniciarViagemResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrFinalizarViagemResult AS sgrOpentech_sgrData
	WSDATA   nflencerramonitoracao     AS int
	WSDATA   cdsjustificativa          AS string
	WSDATA   oWSsgrCancelarViagemResult AS sgrOpentech_sgrData
	WSDATA   ncdDoc                    AS int
	WSDATA   ncdViag                   AS int
	WSDATA   caProdVal                 AS string
	WSDATA   ncdOp                     AS int
	WSDATA   caProdValDoc              AS string
	WSDATA   oWSsgrAlteraProdutoAeResult AS sgrOpentech_sgrData
	WSDATA   cnrdoc                    AS string
	WSDATA   cnrcnpjcpf                AS string
	WSDATA   ncdprod                   AS int
	WSDATA   oWSsgrCancelarEntregaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTPOperacaoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaModelosGeralResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaPontosApoioClienteResult AS sgrOpentech_sgrData
	WSDATA   cdtIni                    AS dateTime
	WSDATA   cdtFim                    AS dateTime
	WSDATA   ncdCidOrig                AS int
	WSDATA   ncdCidDestDocumento       AS int
	WSDATA   oWSsgrListaVeicViagAtrasoResult AS sgrOpentech_sgrData
	WSDATA   cdtBase                   AS dateTime
	WSDATA   oWSsgrListaAtualizacoesResult AS sgrOpentech_sgrData
	WSDATA   ncdpaisorigemcavalo       AS int
	WSDATA   cnrplacacavalo            AS string
	WSDATA   ncdpaisorigemcarreta1     AS int
	WSDATA   cnrplacacarreta1          AS string
	WSDATA   ncdpaisorigemcarreta2     AS int
	WSDATA   cnrplacacarreta2          AS string
	WSDATA   ncdpaisorigemmot1         AS int
	WSDATA   cnrdocmotorista1          AS string
	WSDATA   ncdpaisorigemmot2         AS int
	WSDATA   cnrdocmotorista2          AS string
	WSDATA   cnomemot1                 AS string
	WSDATA   cnomemot2                 AS string
	WSDATA   ccdvincmot1               AS string
	WSDATA   ccdvincmot2               AS string
	WSDATA   cdtprevini                AS string
	WSDATA   cdtprevfim                AS string
	WSDATA   crastreadorcavalo         AS string
	WSDATA   ncdemprastrcavalo         AS int
	WSDATA   crastreadorcarreta1       AS string
	WSDATA   ncdemprastrcarreta1       AS int
	WSDATA   ncdcidorigem              AS int
	WSDATA   ncdciddestino             AS int
	WSDATA   ncdrota                   AS int
	WSDATA   nvlcarga                  AS decimal
	WSDATA   cnrfonecel                AS string
	WSDATA   ncdtipooperacao           AS int
	WSDATA   ncdembarcador             AS int
	WSDATA   cnrcontrolecarga          AS string
	WSDATA   oWSprodutos               AS sgrOpentech_ArrayOfSgrProduto
	WSDATA   oWSparadas                AS sgrOpentech_ArrayOfSgrPontoApoioViagem
	WSDATA   oWSsensorestemperatura    AS sgrOpentech_ArrayOfSgrSensorTemperatura
	WSDATA   oWSsgrGerarAEv2Result     AS sgrOpentech_sgrData
	WSDATA   ndistanciatotal           AS decimal
	WSDATA   oWSsgrGerarAEv3Result     AS sgrOpentech_sgrData
	WSDATA   npesocarga                AS decimal
	WSDATA   oWSsgrGerarAEv4Result     AS sgrOpentech_sgrData
	WSDATA   cdscontroleviag1          AS string
	WSDATA   cdscontroleviag2          AS string
	WSDATA   cdscontroleviag3          AS string
	WSDATA   cdscontroleviag4          AS string
	WSDATA   cdscontroleviag5          AS string
	WSDATA   cdscontroleviag6          AS string
	WSDATA   oWSsgrGerarAEv5Result     AS sgrOpentech_sgrData
	WSDATA   cnrDDDCelMot              AS string
	WSDATA   oWSsgrGerarAEv6Result     AS sgrOpentech_sgrData
	WSDATA   ncdcidibgeorigem          AS int
	WSDATA   ncdcidibgedestino         AS int
	WSDATA   ncdrotaopentech           AS int
	WSDATA   ccdrotacliente            AS string
	WSDATA   cnrcnpjcpftransportador   AS string
	WSDATA   ccdtransportadorcliente   AS string
	WSDATA   cnrfonecelular            AS string
	WSDATA   cnrcnpjcpfembarcador      AS string
	WSDATA   ccdembarcadorcliente      AS string
	WSDATA   oWSsgrCriarAEResult       AS sgrOpentech_sgrData
	WSDATA   oWSsgrCriarAEv2Result     AS sgrOpentech_sgrData
	WSDATA   cstrPlaca                 AS string
	WSDATA   oWSsgrListaInformacoesVeiculoResult AS sgrOpentech_sgrData
	WSDATA   nnrCliente                AS int
	WSDATA   oWSsgrListaInformacoesEventosResult AS sgrOpentech_sgrData
	WSDATA   nid                       AS int
	WSDATA   oWSsgrListaInformacoesEventosV2Result AS sgrOpentech_sgrData
	WSDATA   cdatainicial              AS dateTime
	WSDATA   cdatafinal                AS dateTime
	WSDATA   ntipo                     AS int
	WSDATA   cplaca                    AS string
	WSDATA   ntipoOperacao             AS int
	WSDATA   ncdCidDest                AS int
	WSDATA   cdtPrevisaoChegada        AS string
	WSDATA   oWSsgrListaAEResult       AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaCodigoCNPJCPFOpenResult AS sgrOpentech_sgrData
	WSDATA   cdtposicao                AS dateTime
	WSDATA   nposicaoatual             AS int
	WSDATA   oWSsgrRetornaPosicaoFrotaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaUltAENrControleCargaResult AS sgrOpentech_sgrData
	WSDATA   ccdCliExt                 AS string
	WSDATA   oWSsgrRetornaDestPorCodCliResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaEnderecosLocalEntregaResult AS sgrOpentech_sgrData
	WSDATA   ncdpaisorigemplacaatual   AS int
	WSDATA   cnrplacaatual             AS string
	WSDATA   ncdpaisorigemplacanova    AS int
	WSDATA   cnrplacanova              AS string
	WSDATA   ncdalvo                   AS int
	WSDATA   oWSsgrTrocarCavaloResult  AS sgrOpentech_sgrData
	WSDATA   cnrplacacavaloatual       AS string
	WSDATA   cnrplacacavalonova        AS string
	WSDATA   ncdalvoopentech           AS int
	WSDATA   oWSsgrTrocarCavaloAEResult AS sgrOpentech_sgrData
	WSDATA   oWSarrClientes            AS sgrOpentech_ArrayOfSgrDestinatariosCliente
	WSDATA   oWSsgrCadastroDestinatariosResult AS sgrOpentech_sgrData
	WSDATA   cdata                     AS dateTime
	WSDATA   oWSsgrRetornaAtualizacoesMotoristasResult AS sgrOpentech_sgrData
	WSDATA   ncdpaisorigemmotatual     AS int
	WSDATA   cnrdocmotoristaatual      AS string
	WSDATA   ncdpaisorigemmotnovo      AS int
	WSDATA   cnrdocmotoristanovo       AS string
	WSDATA   oWSsgrTrocarMotoristaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrTrocarMotoristaAEResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaAtualizacoesVeiculosResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaQuilometragemVeiculoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaDocumentosReferenciaTempoResult AS sgrOpentech_sgrData
	WSDATA   ncdrotaatual              AS int
	WSDATA   ncdrotanova               AS int
	WSDATA   cdtprevisaofimviagem      AS dateTime
	WSDATA   oWSsgrTrocarRotaResult    AS sgrOpentech_sgrData
	WSDATA   ncdproc                   AS int
	WSDATA   cdtInicio                 AS string
	WSDATA   cdtUltExec                AS string
	WSDATA   cdtUltReceb               AS string
	WSDATA   cdtUltGrava               AS string
	WSDATA   oWSsgrProcMonitResult     AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaUltimaPosicaoVeiculoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaPosicaoVeiculoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaAlvosClienteInstrucaoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaEntidadesMOPPResult AS sgrOpentech_sgrData
	WSDATA   cdtemissaodoc             AS string
	WSDATA   oWSsgrIncluirDocumentosEntregasResult AS sgrOpentech_sgrData
	WSDATA   ncdsituacaodoc            AS int
	WSDATA   cnrcontrolecliente1       AS string
	WSDATA   cnrcontrolecliente2       AS string
	WSDATA   cnrcontrolecliente3       AS string
	WSDATA   cnrcontrolecliente4       AS string
	WSDATA   cnrcontrolecliente5       AS string
	WSDATA   cnrcontrolecliente6       AS string
	WSDATA   oWSsgrRetornaDocumentosResult AS sgrOpentech_sgrData
	WSDATA   cdtprevisaofim            AS string
	WSDATA   oWSsgrAlterarPrevisaoFimViagemResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaRegistrosTabelasAtualizadosResult AS sgrOpentech_sgrData
	WSDATA   ncderro                   AS int
	WSDATA   cdescricao                AS string
	WSDATA   oWSsgrAmbevInsereLogErrosAEResult AS sgrOpentech_sgrData
	WSDATA   cdataremessa              AS dateTime
	WSDATA   oWSsgrAmbevAtualizarEntregasErrosResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrAmbevAtualizarEntregasViagemGeradaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrAmbevRetornarMotoristaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrAmbevRetornarCDDResult AS sgrOpentech_sgrData
	WSDATA   ncdd                      AS int
	WSDATA   lsemae                    AS boolean
	WSDATA   oWSsgrAmbevRetornarEntregasResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrHabilitarPesquisaExpressaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaReservasClienteResult AS sgrOpentech_sgrData
	WSDATA   cdtAlter                  AS dateTime
	WSDATA   oWSsgrRetornaRotasAlteradasResult AS sgrOpentech_sgrData
	WSDATA   ccdrotacli                AS string
	WSDATA   oWSsgrRetornaRotaClienteResult AS sgrOpentech_sgrData
	WSDATA   cnrControle1              AS string
	WSDATA   cnrControle2              AS string
	WSDATA   cnrControle3              AS string
	WSDATA   cnrControle4              AS string
	WSDATA   cnrControle5              AS string
	WSDATA   cnrControle6              AS string
	WSDATA   cvalorDoc                 AS string
	WSDATA   cpesoV                    AS string
	WSDATA   ccarga                    AS string
	WSDATA   oWSsgrAtualizarDocumentosEntregasResult AS sgrOpentech_sgrData
	WSDATA   ncdPaisOrigemCarretaAtual AS int
	WSDATA   cnrPlacaCarretaAtual      AS string
	WSDATA   ncdPaisOrigemCarretaNova  AS int
	WSDATA   cnrPlacaCarretaNova       AS string
	WSDATA   oWSsgrTrocarCarretaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrTrocarCarretaAEResult AS sgrOpentech_sgrData
	WSDATA   cnrdocMotorista           AS string
	WSDATA   cnomeMotorista            AS string
	WSDATA   ccdPaisorigemMot          AS string
	WSDATA   oWSsgrRetornaJornadaMotoristaResult AS sgrOpentech_sgrData
	WSDATA   ncdTpComb                 AS int
	WSDATA   nnrAnoMod                 AS int
	WSDATA   nvlOdometro               AS decimal
	WSDATA   cnrChassi                 AS string
	WSDATA   cnrRenavam                AS string
	WSDATA   cnrCert                   AS string
	WSDATA   cdtEmis                   AS string
	WSDATA   cdtTransf                 AS string
	WSDATA   ncdpaisorigemProp         AS int
	WSDATA   ncdOrgaEmisRG             AS int
	WSDATA   cdtExped                  AS string
	WSDATA   cnrCGCCPF                 AS string
	WSDATA   cnrIdent                  AS string
	WSDATA   ncdPaisNac                AS int
	WSDATA   ncdNaturalidade           AS int
	WSDATA   cdtNasc                   AS string
	WSDATA   cdsNome                   AS string
	WSDATA   cdsPai                    AS string
	WSDATA   cdsMae                    AS string
	WSDATA   cdsConjuge                AS string
	WSDATA   cflSexo                   AS string
	WSDATA   ncdCid                    AS int
	WSDATA   cdsRua                    AS string
	WSDATA   cnrRua                    AS string
	WSDATA   cdsBairro                 AS string
	WSDATA   cdsComplRua               AS string
	WSDATA   cnrCEP                    AS string
	WSDATA   cnrFone1                  AS string
	WSDATA   cnrFone2                  AS string
	WSDATA   cnrFax                    AS string
	WSDATA   cdsEmail                  AS string
	WSDATA   cdtVctoMapa               AS string
	WSDATA   cdtVctoCapacitacao        AS string
	WSDATA   cdtVctoCalibragem         AS string
	WSDATA   nnrMetaFinanceiraKm       AS decimal
	WSDATA   nnrMetaFinanceiraRs       AS decimal
	WSDATA   cnrCNPJCPFAlienador       AS string
	WSDATA   cdsNomeAlienador          AS string
	WSDATA   cantt                     AS string
	WSDATA   oWSsgrGerarVeiculoV5Result AS sgrOpentech_sgrData
	WSDATA   cnrDDD1                   AS string
	WSDATA   cnrDDD2                   AS string
	WSDATA   cnrDDDFax                 AS string
	WSDATA   oWSsgrGerarVeiculoV6Result AS sgrOpentech_sgrData
	WSDATA   ntpdoc                    AS int
	WSDATA   ncdcampo                  AS int
	WSDATA   cconteudo                 AS string
	WSDATA   oWSsgrAtualizarDocumentoAEResult AS sgrOpentech_sgrData
	WSDATA   csgrGerarHashClienteResult AS string
	WSDATA   cpDocProdutoValor         AS string
	WSDATA   cpViagProdutoValor        AS string
	WSDATA   oWSsgrEdicaoDocumentoV2Result AS sgrOpentech_sgrData
	WSDATA   cusuario                  AS string
	WSDATA   csenha                    AS string
	WSDATA   cdominio                  AS string
	WSDATA   oWSsgrLoginResult         AS sgrOpentech_sgrData
	WSDATA   ncdoperacao               AS int
	WSDATA   oWSsgrListaLogotiposResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaPASUsuarioResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaEmpresasPASUsuarioResult AS sgrOpentech_sgrData
	WSDATA   cPAS                      AS string
	WSDATA   oWSsgrVerificaPASResult   AS sgrOpentech_sgrData
	WSDATA   oWSsgrVerificaCombEscResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrVerificaHorarioParaRodarResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaImagensResult  AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaPFResult     AS sgrOpentech_sgrData
	WSDATA   nqtregistros              AS int
	WSDATA   cdsconteudo               AS string
	WSDATA   oWSsgrRetornaUnidadesResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaPJResult     AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposSensoresTemperaturaResult AS sgrOpentech_sgrData
	WSDATA   oWSsensores               AS sgrOpentech_ArrayOfSgrSensorTemperatura
	WSDATA   oWSsgrAtualizaSensoresTemperaturaVeiculoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaVeicResult   AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaVeicV2Result AS sgrOpentech_sgrData
	WSDATA   ncdveic                   AS int
	WSDATA   oWSsgrEnviaPesquisaVeicResult AS sgrOpentech_sgrData
	WSDATA   cemailretorno             AS string
	WSDATA   oWSsgrEnviaPesquisaVeicV2Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrEnviaPesquisaExpressaVeicResult AS sgrOpentech_sgrData
	WSDATA   ncdpessoa                 AS int
	WSDATA   oWSsgrEnviaPesquisaPFResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrEnviaPesquisaPFV2Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrEnviaPesquisaExpressaPFResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrConsultaVeicResult  AS sgrOpentech_sgrData
	WSDATA   oWSsgrConsultaPFResult    AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaCidadesResult  AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaCidadesClienteResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrAdicionaPFPJDocsAEResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrAdicionaDocsAEResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaRotasResult    AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaAEporDataResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaPontosRotaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTrechosRotaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaParametrosTemperaturaResult AS sgrOpentech_sgrData
	WSDATA   ncdtpsenstemp             AS int
	WSDATA   nvltolerasup              AS int
	WSDATA   nvlidealsup               AS int
	WSDATA   nvlidealinf               AS int
	WSDATA   nvltolerainf              AS int
	WSDATA   oWSsgrAtualizaParametrosTemperaturaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaCidadesRotaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaProdutosResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaPaisResult     AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaCategoriaCNHResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTransportadorasResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTransportadorasTotalResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaDestinatariosResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaUnidadesClienteResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaOperacoesClienteResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaBancoResult    AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaEmbarcadoresResult AS sgrOpentech_sgrData
	WSDATA   ctipopesquisa             AS string
	WSDATA   cparametro                AS string
	WSDATA   oWSsgrProcuraCidadeResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrProcuraRotaResult   AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaRotaOriDestResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrGerarAEResult       AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaOrgaoEmissorRGResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaMarcasResult   AS sgrOpentech_sgrData
	WSDATA   ncdmarcaveic              AS int
	WSDATA   oWSsgrListaModelosResult  AS sgrOpentech_sgrData
	WSDATA   ncdsolicitacont           AS int
	WSDATA   oWSsgrColetaEntregaReservaContatoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrColetaEntregaLiberaContatoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaUFResult       AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaEstadoCivilResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTipoRelacionamentoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaNacionalidadeResult AS sgrOpentech_sgrData
	WSDATA   cdtcontato                AS string
	WSDATA   nsitcontato               AS int
	WSDATA   cobservacao               AS string
	WSDATA   oWSsgrColetaEntregaAdicionaContatoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrColetaEntregaListaObservacoesResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrColetaEntregaListaReservaContatoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrColetaEntregaListaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposVeiculosResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaAtualizacoesEntregasResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaAtualizacoesEntregasPorDataResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaCoresResult    AS sgrOpentech_sgrData
	WSDATA   ldocViagem                AS boolean
	WSDATA   oWSsgrEdicaoDocumentoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposCarroceriaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposVeiculosCarroceriasResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposAcessorioResult AS sgrOpentech_sgrData
	WSDATA   ncdtpcar                  AS int
	WSDATA   oWSsgrListaTiposAcessorioVeiculosCarroceriasResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposCombustivelResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaProfissaoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposEstadoCivilResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposSituacaoResidenciaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposRelacionamentoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposOperacaoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposVinculoPFResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTiposVinculoVeicResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaCamposOrdenacaoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTipoPessoaFisicaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaEmpresasRastreamentoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaUltimaAEVeiculoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaUltimaAEControleCargaResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaPlacaVeiculoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaAEResult     AS sgrOpentech_sgrData
	WSDATA   oWSsgrRetornaAEV2Result   AS sgrOpentech_sgrData
	WSDATA   oWSReferencias            AS sgrOpentech_ArrayOfSgrRefPessoais
	WSDATA   oWSsgrAdicionaRefPessoaisResult AS sgrOpentech_sgrData
	WSDATA   cfoto                     AS base64Binary
	WSDATA   oWSsgrAtualizaFotoPFResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelColetaEntregaTempoRespostaOperadorResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelRotaClienteResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelPFClienteResult  AS sgrOpentech_sgrData
	WSDATA   ncdCarreta1               AS int
	WSDATA   oWSsgrRelHistViagemResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelInstRastreamentoResult AS sgrOpentech_sgrData
	WSDATA   nstatus                   AS int
	WSDATA   cordem                    AS string
	WSDATA   oWSsgrRelProgramacaoResult AS sgrOpentech_sgrData
	WSDATA   ncdMot                    AS int
	WSDATA   ncdTpNConf                AS int
	WSDATA   oWSsgrRelNaoConformidadesResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrListaTipoNConfResult AS sgrOpentech_sgrData
	WSDATA   lTrechos                  AS boolean
	WSDATA   lRotaTrechoPonto          AS boolean
	WSDATA   oWSsgrRelRotasCliResult   AS sgrOpentech_sgrData
	WSDATA   oWSsgrSituacaoViagemResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelSugestoesReclamacoesResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelDesempenhoViagemResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelColetaseEntregasResult AS sgrOpentech_sgrData
	WSDATA   nnrAE                     AS int
	WSDATA   ncdCidadeOrigem           AS int
	WSDATA   ncdCidadeDestino          AS int
	WSDATA   ncdMot1                   AS int
	WSDATA   ncdCavalo                 AS int
	WSDATA   ncdCarreta2               AS int
	WSDATA   lflAndamento              AS boolean
	WSDATA   lflAguardandoIni          AS boolean
	WSDATA   lflConcluida              AS boolean
	WSDATA   lflCancelada              AS boolean
	WSDATA   cdtPrevInicio             AS dateTime
	WSDATA   oWSsgrRelRelacaoAutorizacaoEmbarqueV2Result AS sgrOpentech_sgrData
	WSDATA   ccampoOrdem               AS string
	WSDATA   oWSsgrRelRelacaoAutorizacaoEmbarqueOrdenacaoResult AS sgrOpentech_sgrData
	WSDATA   oWSsgrRelRelacaoAutorizacaoEmbarqueResult AS sgrOpentech_sgrData
	WSDATA   cdtDocMOOP                AS string
	WSDATA   nnumDpProfissao           AS int
	WSDATA   nnumDpEstCivil            AS int
	WSDATA   nnumDpSitResidencia       AS int
	WSDATA   nnumDpNrAno               AS int
	WSDATA   nnumDpNrMeses             AS int
	WSDATA   nnumDpNaturalidade        AS int
	WSDATA   cstrDpPai                 AS string
	WSDATA   cstrDpMae                 AS string
	WSDATA   cstrDpConjuge             AS string
	WSDATA   cstrDpSexo                AS string
	WSDATA   cstrEndRua                AS string
	WSDATA   cstrEndBairro             AS string
	WSDATA   cstrEndNumero             AS string
	WSDATA   cstrEndComplemento        AS string
	WSDATA   cstrEndCEP                AS string
	WSDATA   cstrEndEmail              AS string
	WSDATA   cstrTipoPF                AS string
	WSDATA   oWSsgrGerarPessoaFisicaResult AS sgrOpentech_sgrData
	WSDATA   cnrMatriculaCliente       AS string
	WSDATA   cdtContratacaoCliente     AS string
	WSDATA   cdtVctoAso                AS string
	WSDATA   cdtVctoRec                AS string
	WSDATA   cdtVctoPsi                AS string
	WSDATA   oWSsgrGerarPessoaFisicaV2Result AS sgrOpentech_sgrData
	WSDATA   cstrDpApelido             AS string
	WSDATA   oWSsgrGerarPessoaFisicaV3Result AS sgrOpentech_sgrData
	WSDATA   cstrEndDDD1               AS string
	WSDATA   cstrEndDDD2               AS string
	WSDATA   cstrEndDDDFax             AS string
	WSDATA   oWSsgrGerarPessoaFisicaV4Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrGerarVeiculoResult  AS sgrOpentech_sgrData
	WSDATA   oWSsgrGerarVeiculoV2Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrGerarVeiculoV3Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrGerarVeiculoV4Result AS sgrOpentech_sgrData
	WSDATA   oWSsgrAdicionarVeiculoRapidoResult AS sgrOpentech_sgrData
	WSDATA   cflTipo                   AS string
	WSDATA   cnrPlacanrDocMotorista    AS string
	WSDATA   oWSsgrAtualizarOperacaoVeiculoMotoristaResult AS sgrOpentech_sgrData
	WSDATA   ncdunidaderesp            AS int
	WSDATA   oWSsgrAtualizarUnidadeRespVeiculoMotoristaResult AS sgrOpentech_sgrData

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSsgrOpentech
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.121227P-20131106] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSsgrOpentech
	::oWSacessorios      := sgrOpentech_ARRAYOFINT():New()
	::oWSsgrAdicionarVeiculoRapidoCompResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionarVeiculoRapidoCompV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionarVeiculoRapidoCompV3Result := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionarVeiculoRapidoCompV4Result := sgrOpentech_SGRDATA():New()
	::oWSsgrListaDireitosAcessoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrValidaAcessoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTipoDocumentoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaPosEntregaResult := sgrOpentech_SGRDATA():New()
	::oWSCavalo          := sgrOpentech_ARRAYOFINT():New()
	::oWSCarreta1        := sgrOpentech_ARRAYOFINT():New()
	::oWSFrota           := sgrOpentech_ARRAYOFSTRING():New()
	::oWSsgrRelPosVeicResult := sgrOpentech_SGRDATA():New()
	::oWSCarreta         := sgrOpentech_ARRAYOFSGRVEICULO():New()
	::oWSsgrRelPosicaoVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelPosicaoVeiculoV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrRelColetaEntregaAlertasTemperaturaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelColetaEntregaDistanciaPercorridaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelColetaEntregaListaEntregasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelColetaEntregaHistoricoTemperaturasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelColetaEntregaTemperaturasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionarPessoaFisicaRapidoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionarPessoaFisicaRapidoV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionarPessoaFisicaRapidoV3Result := sgrOpentech_SGRDATA():New()
	::oWSsgrVerificaViagemVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrConsultaCodigoVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrConsultaGoogleMapsResult := sgrOpentech_SGRDATA():New()
	::oWSdocumentos      := sgrOpentech_ARRAYOFSGRDOCUMENTOPRODUTO():New()
	::oWSsgrNovaEntregaProdutoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrNovaEntregaProdutoV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrNovaEntregaProdutoV3Result := sgrOpentech_SGRDATA():New()
	::oWSsgrIncluirDocumentoAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrIniciarViagemResult := sgrOpentech_SGRDATA():New()
	::oWSsgrFinalizarViagemResult := sgrOpentech_SGRDATA():New()
	::oWSsgrCancelarViagemResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAlteraProdutoAeResult := sgrOpentech_SGRDATA():New()
	::oWSsgrCancelarEntregaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTPOperacaoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaModelosGeralResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaPontosApoioClienteResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaVeicViagAtrasoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaAtualizacoesResult := sgrOpentech_SGRDATA():New()
	::oWSprodutos        := sgrOpentech_ARRAYOFSGRPRODUTO():New()
	::oWSparadas         := sgrOpentech_ARRAYOFSGRPONTOAPOIOVIAGEM():New()
	::oWSsensorestemperatura := sgrOpentech_ARRAYOFSGRSENSORTEMPERATURA():New()
	::oWSsgrGerarAEv2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarAEv3Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarAEv4Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarAEv5Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarAEv6Result := sgrOpentech_SGRDATA():New()
	::oWSsgrCriarAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrCriarAEv2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrListaInformacoesVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaInformacoesEventosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaInformacoesEventosV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrListaAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaCodigoCNPJCPFOpenResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaPosicaoFrotaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaUltAENrControleCargaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaDestPorCodCliResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaEnderecosLocalEntregaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrTrocarCavaloResult := sgrOpentech_SGRDATA():New()
	::oWSsgrTrocarCavaloAEResult := sgrOpentech_SGRDATA():New()
	::oWSarrClientes     := sgrOpentech_ARRAYOFSGRDESTINATARIOSCLIENTE():New()
	::oWSsgrCadastroDestinatariosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaAtualizacoesMotoristasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrTrocarMotoristaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrTrocarMotoristaAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaAtualizacoesVeiculosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaQuilometragemVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaDocumentosReferenciaTempoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrTrocarRotaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrProcMonitResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaUltimaPosicaoVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaPosicaoVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaAlvosClienteInstrucaoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaEntidadesMOPPResult := sgrOpentech_SGRDATA():New()
	::oWSsgrIncluirDocumentosEntregasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaDocumentosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAlterarPrevisaoFimViagemResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaRegistrosTabelasAtualizadosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAmbevInsereLogErrosAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAmbevAtualizarEntregasErrosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAmbevAtualizarEntregasViagemGeradaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAmbevRetornarMotoristaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAmbevRetornarCDDResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAmbevRetornarEntregasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrHabilitarPesquisaExpressaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaReservasClienteResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaRotasAlteradasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaRotaClienteResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAtualizarDocumentosEntregasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrTrocarCarretaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrTrocarCarretaAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaJornadaMotoristaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarVeiculoV5Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarVeiculoV6Result := sgrOpentech_SGRDATA():New()
	::oWSsgrAtualizarDocumentoAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrEdicaoDocumentoV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrLoginResult  := sgrOpentech_SGRDATA():New()
	::oWSsgrListaLogotiposResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaPASUsuarioResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaEmpresasPASUsuarioResult := sgrOpentech_SGRDATA():New()
	::oWSsgrVerificaPASResult := sgrOpentech_SGRDATA():New()
	::oWSsgrVerificaCombEscResult := sgrOpentech_SGRDATA():New()
	::oWSsgrVerificaHorarioParaRodarResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaImagensResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaPFResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaUnidadesResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaPJResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposSensoresTemperaturaResult := sgrOpentech_SGRDATA():New()
	::oWSsensores        := sgrOpentech_ARRAYOFSGRSENSORTEMPERATURA():New()
	::oWSsgrAtualizaSensoresTemperaturaVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaVeicResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaVeicV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrEnviaPesquisaVeicResult := sgrOpentech_SGRDATA():New()
	::oWSsgrEnviaPesquisaVeicV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrEnviaPesquisaExpressaVeicResult := sgrOpentech_SGRDATA():New()
	::oWSsgrEnviaPesquisaPFResult := sgrOpentech_SGRDATA():New()
	::oWSsgrEnviaPesquisaPFV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrEnviaPesquisaExpressaPFResult := sgrOpentech_SGRDATA():New()
	::oWSsgrConsultaVeicResult := sgrOpentech_SGRDATA():New()
	::oWSsgrConsultaPFResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaCidadesResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaCidadesClienteResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionaPFPJDocsAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionaDocsAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaRotasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaAEporDataResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaPontosRotaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTrechosRotaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaParametrosTemperaturaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAtualizaParametrosTemperaturaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaCidadesRotaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaProdutosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaPaisResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaCategoriaCNHResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTransportadorasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTransportadorasTotalResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaDestinatariosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaUnidadesClienteResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaOperacoesClienteResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaBancoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaEmbarcadoresResult := sgrOpentech_SGRDATA():New()
	::oWSsgrProcuraCidadeResult := sgrOpentech_SGRDATA():New()
	::oWSsgrProcuraRotaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaRotaOriDestResult := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaOrgaoEmissorRGResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaMarcasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaModelosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrColetaEntregaReservaContatoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrColetaEntregaLiberaContatoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaUFResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaEstadoCivilResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTipoRelacionamentoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaNacionalidadeResult := sgrOpentech_SGRDATA():New()
	::oWSsgrColetaEntregaAdicionaContatoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrColetaEntregaListaObservacoesResult := sgrOpentech_SGRDATA():New()
	::oWSsgrColetaEntregaListaReservaContatoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrColetaEntregaListaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposVeiculosResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaAtualizacoesEntregasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaAtualizacoesEntregasPorDataResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaCoresResult := sgrOpentech_SGRDATA():New()
	::oWSsgrEdicaoDocumentoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposCarroceriaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposVeiculosCarroceriasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposAcessorioResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposAcessorioVeiculosCarroceriasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposCombustivelResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaProfissaoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposEstadoCivilResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposSituacaoResidenciaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposRelacionamentoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposOperacaoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposVinculoPFResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTiposVinculoVeicResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaCamposOrdenacaoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTipoPessoaFisicaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaEmpresasRastreamentoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaUltimaAEVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaUltimaAEControleCargaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaPlacaVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaAEResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRetornaAEV2Result := sgrOpentech_SGRDATA():New()
	::oWSReferencias     := sgrOpentech_ARRAYOFSGRREFPESSOAIS():New()
	::oWSsgrAdicionaRefPessoaisResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAtualizaFotoPFResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelColetaEntregaTempoRespostaOperadorResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelRotaClienteResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelPFClienteResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelHistViagemResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelInstRastreamentoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelProgramacaoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelNaoConformidadesResult := sgrOpentech_SGRDATA():New()
	::oWSsgrListaTipoNConfResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelRotasCliResult := sgrOpentech_SGRDATA():New()
	::oWSsgrSituacaoViagemResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelSugestoesReclamacoesResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelDesempenhoViagemResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelColetaseEntregasResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelRelacaoAutorizacaoEmbarqueV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrRelRelacaoAutorizacaoEmbarqueOrdenacaoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrRelRelacaoAutorizacaoEmbarqueResult := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarPessoaFisicaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarPessoaFisicaV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarPessoaFisicaV3Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarPessoaFisicaV4Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarVeiculoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarVeiculoV2Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarVeiculoV3Result := sgrOpentech_SGRDATA():New()
	::oWSsgrGerarVeiculoV4Result := sgrOpentech_SGRDATA():New()
	::oWSsgrAdicionarVeiculoRapidoResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAtualizarOperacaoVeiculoMotoristaResult := sgrOpentech_SGRDATA():New()
	::oWSsgrAtualizarUnidadeRespVeiculoMotoristaResult := sgrOpentech_SGRDATA():New()
Return

WSMETHOD RESET WSCLIENT WSsgrOpentech
	::cchaveacesso       := NIL 
	::ncdpas             := NIL 
	::ncdcliente         := NIL 
	::ncdpaisorigem      := NIL 
	::ncdModVeic         := NIL 
	::ncdTpVeic          := NIL 
	::ncdCor             := NIL 
	::nnrAnoFab          := NIL 
	::ncdTipoCar         := NIL 
	::ncdCidLicencia     := NIL 
	::cnrPlaca           := NIL 
	::ncdEmpRastrea      := NIL 
	::ccdEnderRastr      := NIL 
	::cnrFrota           := NIL 
	::oWSacessorios      := NIL 
	::oWSsgrAdicionarVeiculoRapidoCompResult := NIL 
	::cflVinculo         := NIL 
	::oWSsgrAdicionarVeiculoRapidoCompV2Result := NIL 
	::ncdEmpRastrea2     := NIL 
	::ccdEnderRastr2     := NIL 
	::oWSsgrAdicionarVeiculoRapidoCompV3Result := NIL 
	::nvlCapPallets      := NIL 
	::nvlTara            := NIL 
	::nvlCapVol          := NIL 
	::nvlCapPeso         := NIL 
	::oWSsgrAdicionarVeiculoRapidoCompV4Result := NIL 
	::ccdsistema         := NIL 
	::oWSsgrListaDireitosAcessoResult := NIL 
	::ccodigoAPL         := NIL 
	::oWSsgrValidaAcessoResult := NIL 
	::oWSsgrListaTipoDocumentoResult := NIL 
	::nAE                := NIL 
	::cnrDocumento       := NIL 
	::cnrCNPJ            := NIL 
	::ncdCli             := NIL 
	::cnrContCarga       := NIL 
	::oWSsgrRetornaPosEntregaResult := NIL 
	::lCidade            := NIL 
	::lPtoApoio          := NIL 
	::lPtoRef            := NIL 
	::cControleCarga     := NIL 
	::oWSCavalo          := NIL 
	::oWSCarreta1        := NIL 
	::oWSFrota           := NIL 
	::oWSsgrRelPosVeicResult := NIL 
	::oWSCarreta         := NIL 
	::ncdtransp          := NIL 
	::oWSsgrRelPosicaoVeiculoResult := NIL 
	::cdtInicial         := NIL 
	::cdtFinal           := NIL 
	::oWSsgrRelPosicaoVeiculoV2Result := NIL 
	::oWSsgrRelColetaEntregaAlertasTemperaturaResult := NIL 
	::ncdpaisorigemveic  := NIL 
	::nvisLojas          := NIL 
	::oWSsgrRelColetaEntregaDistanciaPercorridaResult := NIL 
	::ctiporelatorio     := NIL 
	::ncddest            := NIL 
	::oWSsgrRelColetaEntregaListaEntregasResult := NIL 
	::oWSsgrRelColetaEntregaHistoricoTemperaturasResult := NIL 
	::oWSsgrRelColetaEntregaTemperaturasResult := NIL 
	::nnumDocOrgExp      := NIL 
	::nnumDocUF          := NIL 
	::cstrDocVinculo     := NIL 
	::cdtDocEmissao      := NIL 
	::cdtDocEmissaoCNH   := NIL 
	::cdtDocVencCNH      := NIL 
	::cdtDocVencMOOP     := NIL 
	::cstrDocCPF         := NIL 
	::cstrDocRG          := NIL 
	::cstrDocNrCNH       := NIL 
	::cstrDocCategoria   := NIL 
	::cstrDocNrRegistro  := NIL 
	::cdtDpNascimento    := NIL 
	::nnumDpNacionalidade := NIL 
	::cstrDpNome         := NIL 
	::nnumEndCidade      := NIL 
	::cstrEndFone1       := NIL 
	::cstrEndFone2       := NIL 
	::cstrEndFax         := NIL 
	::oWSsgrAdicionarPessoaFisicaRapidoResult := NIL 
	::ncdEntidadeMOPP    := NIL 
	::cnrMOPP            := NIL 
	::cdtContratacao     := NIL 
	::cnrMatricula       := NIL 
	::oWSsgrAdicionarPessoaFisicaRapidoV2Result := NIL 
	::cDDD1              := NIL 
	::cDDD2              := NIL 
	::cDDDFax            := NIL 
	::oWSsgrAdicionarPessoaFisicaRapidoV3Result := NIL 
	::oWSsgrVerificaViagemVeiculoResult := NIL 
	::oWSsgrConsultaCodigoVeiculoResult := NIL 
	::cendereco          := NIL 
	::oWSsgrConsultaGoogleMapsResult := NIL 
	::ncdviagem          := NIL 
	::oWSdocumentos      := NIL 
	::oWSsgrNovaEntregaProdutoResult := NIL 
	::oWSsgrNovaEntregaProdutoV2Result := NIL 
	::oWSsgrNovaEntregaProdutoV3Result := NIL 
	::ncdclienteopentech := NIL 
	::oWSsgrIncluirDocumentoAEResult := NIL 
	::oWSsgrIniciarViagemResult := NIL 
	::oWSsgrFinalizarViagemResult := NIL 
	::nflencerramonitoracao := NIL 
	::cdsjustificativa   := NIL 
	::oWSsgrCancelarViagemResult := NIL 
	::ncdDoc             := NIL 
	::ncdViag            := NIL 
	::caProdVal          := NIL 
	::ncdOp              := NIL 
	::caProdValDoc       := NIL 
	::oWSsgrAlteraProdutoAeResult := NIL 
	::cnrdoc             := NIL 
	::cnrcnpjcpf         := NIL 
	::ncdprod            := NIL 
	::oWSsgrCancelarEntregaResult := NIL 
	::oWSsgrListaTPOperacaoResult := NIL 
	::oWSsgrListaModelosGeralResult := NIL 
	::oWSsgrListaPontosApoioClienteResult := NIL 
	::cdtIni             := NIL 
	::cdtFim             := NIL 
	::ncdCidOrig         := NIL 
	::ncdCidDestDocumento := NIL 
	::oWSsgrListaVeicViagAtrasoResult := NIL 
	::cdtBase            := NIL 
	::oWSsgrListaAtualizacoesResult := NIL 
	::ncdpaisorigemcavalo := NIL 
	::cnrplacacavalo     := NIL 
	::ncdpaisorigemcarreta1 := NIL 
	::cnrplacacarreta1   := NIL 
	::ncdpaisorigemcarreta2 := NIL 
	::cnrplacacarreta2   := NIL 
	::ncdpaisorigemmot1  := NIL 
	::cnrdocmotorista1   := NIL 
	::ncdpaisorigemmot2  := NIL 
	::cnrdocmotorista2   := NIL 
	::cnomemot1          := NIL 
	::cnomemot2          := NIL 
	::ccdvincmot1        := NIL 
	::ccdvincmot2        := NIL 
	::cdtprevini         := NIL 
	::cdtprevfim         := NIL 
	::crastreadorcavalo  := NIL 
	::ncdemprastrcavalo  := NIL 
	::crastreadorcarreta1 := NIL 
	::ncdemprastrcarreta1 := NIL 
	::ncdcidorigem       := NIL 
	::ncdciddestino      := NIL 
	::ncdrota            := NIL 
	::nvlcarga           := NIL 
	::cnrfonecel         := NIL 
	::ncdtipooperacao    := NIL 
	::ncdembarcador      := NIL 
	::cnrcontrolecarga   := NIL 
	::oWSprodutos        := NIL 
	::oWSparadas         := NIL 
	::oWSsensorestemperatura := NIL 
	::oWSsgrGerarAEv2Result := NIL 
	::ndistanciatotal    := NIL 
	::oWSsgrGerarAEv3Result := NIL 
	::npesocarga         := NIL 
	::oWSsgrGerarAEv4Result := NIL 
	::cdscontroleviag1   := NIL 
	::cdscontroleviag2   := NIL 
	::cdscontroleviag3   := NIL 
	::cdscontroleviag4   := NIL 
	::cdscontroleviag5   := NIL 
	::cdscontroleviag6   := NIL 
	::oWSsgrGerarAEv5Result := NIL 
	::cnrDDDCelMot       := NIL 
	::oWSsgrGerarAEv6Result := NIL 
	::ncdcidibgeorigem   := NIL 
	::ncdcidibgedestino  := NIL 
	::ncdrotaopentech    := NIL 
	::ccdrotacliente     := NIL 
	::cnrcnpjcpftransportador := NIL 
	::ccdtransportadorcliente := NIL 
	::cnrfonecelular     := NIL 
	::cnrcnpjcpfembarcador := NIL 
	::ccdembarcadorcliente := NIL 
	::oWSsgrCriarAEResult := NIL 
	::oWSsgrCriarAEv2Result := NIL 
	::cstrPlaca          := NIL 
	::oWSsgrListaInformacoesVeiculoResult := NIL 
	::nnrCliente         := NIL 
	::oWSsgrListaInformacoesEventosResult := NIL 
	::nid                := NIL 
	::oWSsgrListaInformacoesEventosV2Result := NIL 
	::cdatainicial       := NIL 
	::cdatafinal         := NIL 
	::ntipo              := NIL 
	::cplaca             := NIL 
	::ntipoOperacao      := NIL 
	::ncdCidDest         := NIL 
	::cdtPrevisaoChegada := NIL 
	::oWSsgrListaAEResult := NIL 
	::oWSsgrRetornaCodigoCNPJCPFOpenResult := NIL 
	::cdtposicao         := NIL 
	::nposicaoatual      := NIL 
	::oWSsgrRetornaPosicaoFrotaResult := NIL 
	::oWSsgrRetornaUltAENrControleCargaResult := NIL 
	::ccdCliExt          := NIL 
	::oWSsgrRetornaDestPorCodCliResult := NIL 
	::oWSsgrRetornaEnderecosLocalEntregaResult := NIL 
	::ncdpaisorigemplacaatual := NIL 
	::cnrplacaatual      := NIL 
	::ncdpaisorigemplacanova := NIL 
	::cnrplacanova       := NIL 
	::ncdalvo            := NIL 
	::oWSsgrTrocarCavaloResult := NIL 
	::cnrplacacavaloatual := NIL 
	::cnrplacacavalonova := NIL 
	::ncdalvoopentech    := NIL 
	::oWSsgrTrocarCavaloAEResult := NIL 
	::oWSarrClientes     := NIL 
	::oWSsgrCadastroDestinatariosResult := NIL 
	::cdata              := NIL 
	::oWSsgrRetornaAtualizacoesMotoristasResult := NIL 
	::ncdpaisorigemmotatual := NIL 
	::cnrdocmotoristaatual := NIL 
	::ncdpaisorigemmotnovo := NIL 
	::cnrdocmotoristanovo := NIL 
	::oWSsgrTrocarMotoristaResult := NIL 
	::oWSsgrTrocarMotoristaAEResult := NIL 
	::oWSsgrRetornaAtualizacoesVeiculosResult := NIL 
	::oWSsgrRetornaQuilometragemVeiculoResult := NIL 
	::oWSsgrRetornaDocumentosReferenciaTempoResult := NIL 
	::ncdrotaatual       := NIL 
	::ncdrotanova        := NIL 
	::cdtprevisaofimviagem := NIL 
	::oWSsgrTrocarRotaResult := NIL 
	::ncdproc            := NIL 
	::cdtInicio          := NIL 
	::cdtUltExec         := NIL 
	::cdtUltReceb        := NIL 
	::cdtUltGrava        := NIL 
	::oWSsgrProcMonitResult := NIL 
	::oWSsgrRetornaUltimaPosicaoVeiculoResult := NIL 
	::oWSsgrRetornaPosicaoVeiculoResult := NIL 
	::oWSsgrListaAlvosClienteInstrucaoResult := NIL 
	::oWSsgrListaEntidadesMOPPResult := NIL 
	::cdtemissaodoc      := NIL 
	::oWSsgrIncluirDocumentosEntregasResult := NIL 
	::ncdsituacaodoc     := NIL 
	::cnrcontrolecliente1 := NIL 
	::cnrcontrolecliente2 := NIL 
	::cnrcontrolecliente3 := NIL 
	::cnrcontrolecliente4 := NIL 
	::cnrcontrolecliente5 := NIL 
	::cnrcontrolecliente6 := NIL 
	::oWSsgrRetornaDocumentosResult := NIL 
	::cdtprevisaofim     := NIL 
	::oWSsgrAlterarPrevisaoFimViagemResult := NIL 
	::oWSsgrListaRegistrosTabelasAtualizadosResult := NIL 
	::ncderro            := NIL 
	::cdescricao         := NIL 
	::oWSsgrAmbevInsereLogErrosAEResult := NIL 
	::cdataremessa       := NIL 
	::oWSsgrAmbevAtualizarEntregasErrosResult := NIL 
	::oWSsgrAmbevAtualizarEntregasViagemGeradaResult := NIL 
	::oWSsgrAmbevRetornarMotoristaResult := NIL 
	::oWSsgrAmbevRetornarCDDResult := NIL 
	::ncdd               := NIL 
	::lsemae             := NIL 
	::oWSsgrAmbevRetornarEntregasResult := NIL 
	::oWSsgrHabilitarPesquisaExpressaResult := NIL 
	::oWSsgrRetornaReservasClienteResult := NIL 
	::cdtAlter           := NIL 
	::oWSsgrRetornaRotasAlteradasResult := NIL 
	::ccdrotacli         := NIL 
	::oWSsgrRetornaRotaClienteResult := NIL 
	::cnrControle1       := NIL 
	::cnrControle2       := NIL 
	::cnrControle3       := NIL 
	::cnrControle4       := NIL 
	::cnrControle5       := NIL 
	::cnrControle6       := NIL 
	::cvalorDoc          := NIL 
	::cpesoV             := NIL 
	::ccarga             := NIL 
	::oWSsgrAtualizarDocumentosEntregasResult := NIL 
	::ncdPaisOrigemCarretaAtual := NIL 
	::cnrPlacaCarretaAtual := NIL 
	::ncdPaisOrigemCarretaNova := NIL 
	::cnrPlacaCarretaNova := NIL 
	::oWSsgrTrocarCarretaResult := NIL 
	::oWSsgrTrocarCarretaAEResult := NIL 
	::cnrdocMotorista    := NIL 
	::cnomeMotorista     := NIL 
	::ccdPaisorigemMot   := NIL 
	::oWSsgrRetornaJornadaMotoristaResult := NIL 
	::ncdTpComb          := NIL 
	::nnrAnoMod          := NIL 
	::nvlOdometro        := NIL 
	::cnrChassi          := NIL 
	::cnrRenavam         := NIL 
	::cnrCert            := NIL 
	::cdtEmis            := NIL 
	::cdtTransf          := NIL 
	::ncdpaisorigemProp  := NIL 
	::ncdOrgaEmisRG      := NIL 
	::cdtExped           := NIL 
	::cnrCGCCPF          := NIL 
	::cnrIdent           := NIL 
	::ncdPaisNac         := NIL 
	::ncdNaturalidade    := NIL 
	::cdtNasc            := NIL 
	::cdsNome            := NIL 
	::cdsPai             := NIL 
	::cdsMae             := NIL 
	::cdsConjuge         := NIL 
	::cflSexo            := NIL 
	::ncdCid             := NIL 
	::cdsRua             := NIL 
	::cnrRua             := NIL 
	::cdsBairro          := NIL 
	::cdsComplRua        := NIL 
	::cnrCEP             := NIL 
	::cnrFone1           := NIL 
	::cnrFone2           := NIL 
	::cnrFax             := NIL 
	::cdsEmail           := NIL 
	::cdtVctoMapa        := NIL 
	::cdtVctoCapacitacao := NIL 
	::cdtVctoCalibragem  := NIL 
	::nnrMetaFinanceiraKm := NIL 
	::nnrMetaFinanceiraRs := NIL 
	::cnrCNPJCPFAlienador := NIL 
	::cdsNomeAlienador   := NIL 
	::cantt              := NIL 
	::oWSsgrGerarVeiculoV5Result := NIL 
	::cnrDDD1            := NIL 
	::cnrDDD2            := NIL 
	::cnrDDDFax          := NIL 
	::oWSsgrGerarVeiculoV6Result := NIL 
	::ntpdoc             := NIL 
	::ncdcampo           := NIL 
	::cconteudo          := NIL 
	::oWSsgrAtualizarDocumentoAEResult := NIL 
	::csgrGerarHashClienteResult := NIL 
	::cpDocProdutoValor  := NIL 
	::cpViagProdutoValor := NIL 
	::oWSsgrEdicaoDocumentoV2Result := NIL 
	::cusuario           := NIL 
	::csenha             := NIL 
	::cdominio           := NIL 
	::oWSsgrLoginResult  := NIL 
	::ncdoperacao        := NIL 
	::oWSsgrListaLogotiposResult := NIL 
	::oWSsgrListaPASUsuarioResult := NIL 
	::oWSsgrListaEmpresasPASUsuarioResult := NIL 
	::cPAS               := NIL 
	::oWSsgrVerificaPASResult := NIL 
	::oWSsgrVerificaCombEscResult := NIL 
	::oWSsgrVerificaHorarioParaRodarResult := NIL 
	::oWSsgrListaImagensResult := NIL 
	::oWSsgrRetornaPFResult := NIL 
	::nqtregistros       := NIL 
	::cdsconteudo        := NIL 
	::oWSsgrRetornaUnidadesResult := NIL 
	::oWSsgrRetornaPJResult := NIL 
	::oWSsgrListaTiposSensoresTemperaturaResult := NIL 
	::oWSsensores        := NIL 
	::oWSsgrAtualizaSensoresTemperaturaVeiculoResult := NIL 
	::oWSsgrRetornaVeicResult := NIL 
	::oWSsgrRetornaVeicV2Result := NIL 
	::ncdveic            := NIL 
	::oWSsgrEnviaPesquisaVeicResult := NIL 
	::cemailretorno      := NIL 
	::oWSsgrEnviaPesquisaVeicV2Result := NIL 
	::oWSsgrEnviaPesquisaExpressaVeicResult := NIL 
	::ncdpessoa          := NIL 
	::oWSsgrEnviaPesquisaPFResult := NIL 
	::oWSsgrEnviaPesquisaPFV2Result := NIL 
	::oWSsgrEnviaPesquisaExpressaPFResult := NIL 
	::oWSsgrConsultaVeicResult := NIL 
	::oWSsgrConsultaPFResult := NIL 
	::oWSsgrListaCidadesResult := NIL 
	::oWSsgrListaCidadesClienteResult := NIL 
	::oWSsgrAdicionaPFPJDocsAEResult := NIL 
	::oWSsgrAdicionaDocsAEResult := NIL 
	::oWSsgrListaRotasResult := NIL 
	::oWSsgrListaAEporDataResult := NIL 
	::oWSsgrListaPontosRotaResult := NIL 
	::oWSsgrListaTrechosRotaResult := NIL 
	::oWSsgrListaParametrosTemperaturaResult := NIL 
	::ncdtpsenstemp      := NIL 
	::nvltolerasup       := NIL 
	::nvlidealsup        := NIL 
	::nvlidealinf        := NIL 
	::nvltolerainf       := NIL 
	::oWSsgrAtualizaParametrosTemperaturaResult := NIL 
	::oWSsgrListaCidadesRotaResult := NIL 
	::oWSsgrListaProdutosResult := NIL 
	::oWSsgrListaPaisResult := NIL 
	::oWSsgrListaCategoriaCNHResult := NIL 
	::oWSsgrListaTransportadorasResult := NIL 
	::oWSsgrListaTransportadorasTotalResult := NIL 
	::oWSsgrListaDestinatariosResult := NIL 
	::oWSsgrListaUnidadesClienteResult := NIL 
	::oWSsgrListaOperacoesClienteResult := NIL 
	::oWSsgrListaBancoResult := NIL 
	::oWSsgrListaEmbarcadoresResult := NIL 
	::ctipopesquisa      := NIL 
	::cparametro         := NIL 
	::oWSsgrProcuraCidadeResult := NIL 
	::oWSsgrProcuraRotaResult := NIL 
	::oWSsgrRetornaRotaOriDestResult := NIL 
	::oWSsgrGerarAEResult := NIL 
	::oWSsgrListaOrgaoEmissorRGResult := NIL 
	::oWSsgrListaMarcasResult := NIL 
	::ncdmarcaveic       := NIL 
	::oWSsgrListaModelosResult := NIL 
	::ncdsolicitacont    := NIL 
	::oWSsgrColetaEntregaReservaContatoResult := NIL 
	::oWSsgrColetaEntregaLiberaContatoResult := NIL 
	::oWSsgrListaUFResult := NIL 
	::oWSsgrListaEstadoCivilResult := NIL 
	::oWSsgrListaTipoRelacionamentoResult := NIL 
	::oWSsgrListaNacionalidadeResult := NIL 
	::cdtcontato         := NIL 
	::nsitcontato        := NIL 
	::cobservacao        := NIL 
	::oWSsgrColetaEntregaAdicionaContatoResult := NIL 
	::oWSsgrColetaEntregaListaObservacoesResult := NIL 
	::oWSsgrColetaEntregaListaReservaContatoResult := NIL 
	::oWSsgrColetaEntregaListaResult := NIL 
	::oWSsgrListaTiposVeiculosResult := NIL 
	::oWSsgrRetornaAtualizacoesEntregasResult := NIL 
	::oWSsgrRetornaAtualizacoesEntregasPorDataResult := NIL 
	::oWSsgrListaCoresResult := NIL 
	::ldocViagem         := NIL 
	::oWSsgrEdicaoDocumentoResult := NIL 
	::oWSsgrListaTiposCarroceriaResult := NIL 
	::oWSsgrListaTiposVeiculosCarroceriasResult := NIL 
	::oWSsgrListaTiposAcessorioResult := NIL 
	::ncdtpcar           := NIL 
	::oWSsgrListaTiposAcessorioVeiculosCarroceriasResult := NIL 
	::oWSsgrListaTiposCombustivelResult := NIL 
	::oWSsgrListaProfissaoResult := NIL 
	::oWSsgrListaTiposEstadoCivilResult := NIL 
	::oWSsgrListaTiposSituacaoResidenciaResult := NIL 
	::oWSsgrListaTiposRelacionamentoResult := NIL 
	::oWSsgrListaTiposOperacaoResult := NIL 
	::oWSsgrListaTiposVinculoPFResult := NIL 
	::oWSsgrListaTiposVinculoVeicResult := NIL 
	::oWSsgrListaCamposOrdenacaoResult := NIL 
	::oWSsgrListaTipoPessoaFisicaResult := NIL 
	::oWSsgrListaEmpresasRastreamentoResult := NIL 
	::oWSsgrListaUltimaAEVeiculoResult := NIL 
	::oWSsgrListaUltimaAEControleCargaResult := NIL 
	::oWSsgrRetornaPlacaVeiculoResult := NIL 
	::oWSsgrRetornaAEResult := NIL 
	::oWSsgrRetornaAEV2Result := NIL 
	::oWSReferencias     := NIL 
	::oWSsgrAdicionaRefPessoaisResult := NIL 
	::cfoto              := NIL 
	::oWSsgrAtualizaFotoPFResult := NIL 
	::oWSsgrRelColetaEntregaTempoRespostaOperadorResult := NIL 
	::oWSsgrRelRotaClienteResult := NIL 
	::oWSsgrRelPFClienteResult := NIL 
	::ncdCarreta1        := NIL 
	::oWSsgrRelHistViagemResult := NIL 
	::oWSsgrRelInstRastreamentoResult := NIL 
	::nstatus            := NIL 
	::cordem             := NIL 
	::oWSsgrRelProgramacaoResult := NIL 
	::ncdMot             := NIL 
	::ncdTpNConf         := NIL 
	::oWSsgrRelNaoConformidadesResult := NIL 
	::oWSsgrListaTipoNConfResult := NIL 
	::lTrechos           := NIL 
	::lRotaTrechoPonto   := NIL 
	::oWSsgrRelRotasCliResult := NIL 
	::oWSsgrSituacaoViagemResult := NIL 
	::oWSsgrRelSugestoesReclamacoesResult := NIL 
	::oWSsgrRelDesempenhoViagemResult := NIL 
	::oWSsgrRelColetaseEntregasResult := NIL 
	::nnrAE              := NIL 
	::ncdCidadeOrigem    := NIL 
	::ncdCidadeDestino   := NIL 
	::ncdMot1            := NIL 
	::ncdCavalo          := NIL 
	::ncdCarreta2        := NIL 
	::lflAndamento       := NIL 
	::lflAguardandoIni   := NIL 
	::lflConcluida       := NIL 
	::lflCancelada       := NIL 
	::cdtPrevInicio      := NIL 
	::oWSsgrRelRelacaoAutorizacaoEmbarqueV2Result := NIL 
	::ccampoOrdem        := NIL 
	::oWSsgrRelRelacaoAutorizacaoEmbarqueOrdenacaoResult := NIL 
	::oWSsgrRelRelacaoAutorizacaoEmbarqueResult := NIL 
	::cdtDocMOOP         := NIL 
	::nnumDpProfissao    := NIL 
	::nnumDpEstCivil     := NIL 
	::nnumDpSitResidencia := NIL 
	::nnumDpNrAno        := NIL 
	::nnumDpNrMeses      := NIL 
	::nnumDpNaturalidade := NIL 
	::cstrDpPai          := NIL 
	::cstrDpMae          := NIL 
	::cstrDpConjuge      := NIL 
	::cstrDpSexo         := NIL 
	::cstrEndRua         := NIL 
	::cstrEndBairro      := NIL 
	::cstrEndNumero      := NIL 
	::cstrEndComplemento := NIL 
	::cstrEndCEP         := NIL 
	::cstrEndEmail       := NIL 
	::cstrTipoPF         := NIL 
	::oWSsgrGerarPessoaFisicaResult := NIL 
	::cnrMatriculaCliente := NIL 
	::cdtContratacaoCliente := NIL 
	::cdtVctoAso         := NIL 
	::cdtVctoRec         := NIL 
	::cdtVctoPsi         := NIL 
	::oWSsgrGerarPessoaFisicaV2Result := NIL 
	::cstrDpApelido      := NIL 
	::oWSsgrGerarPessoaFisicaV3Result := NIL 
	::cstrEndDDD1        := NIL 
	::cstrEndDDD2        := NIL 
	::cstrEndDDDFax      := NIL 
	::oWSsgrGerarPessoaFisicaV4Result := NIL 
	::oWSsgrGerarVeiculoResult := NIL 
	::oWSsgrGerarVeiculoV2Result := NIL 
	::oWSsgrGerarVeiculoV3Result := NIL 
	::oWSsgrGerarVeiculoV4Result := NIL 
	::oWSsgrAdicionarVeiculoRapidoResult := NIL 
	::cflTipo            := NIL 
	::cnrPlacanrDocMotorista := NIL 
	::oWSsgrAtualizarOperacaoVeiculoMotoristaResult := NIL 
	::ncdunidaderesp     := NIL 
	::oWSsgrAtualizarUnidadeRespVeiculoMotoristaResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSsgrOpentech
Local oClone := WSsgrOpentech():New()
	oClone:_URL          := ::_URL 
	oClone:cchaveacesso  := ::cchaveacesso
	oClone:ncdpas        := ::ncdpas
	oClone:ncdcliente    := ::ncdcliente
	oClone:ncdpaisorigem := ::ncdpaisorigem
	oClone:ncdModVeic    := ::ncdModVeic
	oClone:ncdTpVeic     := ::ncdTpVeic
	oClone:ncdCor        := ::ncdCor
	oClone:nnrAnoFab     := ::nnrAnoFab
	oClone:ncdTipoCar    := ::ncdTipoCar
	oClone:ncdCidLicencia := ::ncdCidLicencia
	oClone:cnrPlaca      := ::cnrPlaca
	oClone:ncdEmpRastrea := ::ncdEmpRastrea
	oClone:ccdEnderRastr := ::ccdEnderRastr
	oClone:cnrFrota      := ::cnrFrota
	oClone:oWSacessorios :=  IIF(::oWSacessorios = NIL , NIL ,::oWSacessorios:Clone() )
	oClone:oWSsgrAdicionarVeiculoRapidoCompResult :=  IIF(::oWSsgrAdicionarVeiculoRapidoCompResult = NIL , NIL ,::oWSsgrAdicionarVeiculoRapidoCompResult:Clone() )
	oClone:cflVinculo    := ::cflVinculo
	oClone:oWSsgrAdicionarVeiculoRapidoCompV2Result :=  IIF(::oWSsgrAdicionarVeiculoRapidoCompV2Result = NIL , NIL ,::oWSsgrAdicionarVeiculoRapidoCompV2Result:Clone() )
	oClone:ncdEmpRastrea2 := ::ncdEmpRastrea2
	oClone:ccdEnderRastr2 := ::ccdEnderRastr2
	oClone:oWSsgrAdicionarVeiculoRapidoCompV3Result :=  IIF(::oWSsgrAdicionarVeiculoRapidoCompV3Result = NIL , NIL ,::oWSsgrAdicionarVeiculoRapidoCompV3Result:Clone() )
	oClone:nvlCapPallets := ::nvlCapPallets
	oClone:nvlTara       := ::nvlTara
	oClone:nvlCapVol     := ::nvlCapVol
	oClone:nvlCapPeso    := ::nvlCapPeso
	oClone:oWSsgrAdicionarVeiculoRapidoCompV4Result :=  IIF(::oWSsgrAdicionarVeiculoRapidoCompV4Result = NIL , NIL ,::oWSsgrAdicionarVeiculoRapidoCompV4Result:Clone() )
	oClone:ccdsistema    := ::ccdsistema
	oClone:oWSsgrListaDireitosAcessoResult :=  IIF(::oWSsgrListaDireitosAcessoResult = NIL , NIL ,::oWSsgrListaDireitosAcessoResult:Clone() )
	oClone:ccodigoAPL    := ::ccodigoAPL
	oClone:oWSsgrValidaAcessoResult :=  IIF(::oWSsgrValidaAcessoResult = NIL , NIL ,::oWSsgrValidaAcessoResult:Clone() )
	oClone:oWSsgrListaTipoDocumentoResult :=  IIF(::oWSsgrListaTipoDocumentoResult = NIL , NIL ,::oWSsgrListaTipoDocumentoResult:Clone() )
	oClone:nAE           := ::nAE
	oClone:cnrDocumento  := ::cnrDocumento
	oClone:cnrCNPJ       := ::cnrCNPJ
	oClone:ncdCli        := ::ncdCli
	oClone:cnrContCarga  := ::cnrContCarga
	oClone:oWSsgrRetornaPosEntregaResult :=  IIF(::oWSsgrRetornaPosEntregaResult = NIL , NIL ,::oWSsgrRetornaPosEntregaResult:Clone() )
	oClone:lCidade       := ::lCidade
	oClone:lPtoApoio     := ::lPtoApoio
	oClone:lPtoRef       := ::lPtoRef
	oClone:cControleCarga := ::cControleCarga
	oClone:oWSCavalo     :=  IIF(::oWSCavalo = NIL , NIL ,::oWSCavalo:Clone() )
	oClone:oWSCarreta1   :=  IIF(::oWSCarreta1 = NIL , NIL ,::oWSCarreta1:Clone() )
	oClone:oWSFrota      :=  IIF(::oWSFrota = NIL , NIL ,::oWSFrota:Clone() )
	oClone:oWSsgrRelPosVeicResult :=  IIF(::oWSsgrRelPosVeicResult = NIL , NIL ,::oWSsgrRelPosVeicResult:Clone() )
	oClone:oWSCarreta    :=  IIF(::oWSCarreta = NIL , NIL ,::oWSCarreta:Clone() )
	oClone:ncdtransp     := ::ncdtransp
	oClone:oWSsgrRelPosicaoVeiculoResult :=  IIF(::oWSsgrRelPosicaoVeiculoResult = NIL , NIL ,::oWSsgrRelPosicaoVeiculoResult:Clone() )
	oClone:cdtInicial    := ::cdtInicial
	oClone:cdtFinal      := ::cdtFinal
	oClone:oWSsgrRelPosicaoVeiculoV2Result :=  IIF(::oWSsgrRelPosicaoVeiculoV2Result = NIL , NIL ,::oWSsgrRelPosicaoVeiculoV2Result:Clone() )
	oClone:oWSsgrRelColetaEntregaAlertasTemperaturaResult :=  IIF(::oWSsgrRelColetaEntregaAlertasTemperaturaResult = NIL , NIL ,::oWSsgrRelColetaEntregaAlertasTemperaturaResult:Clone() )
	oClone:ncdpaisorigemveic := ::ncdpaisorigemveic
	oClone:nvisLojas     := ::nvisLojas
	oClone:oWSsgrRelColetaEntregaDistanciaPercorridaResult :=  IIF(::oWSsgrRelColetaEntregaDistanciaPercorridaResult = NIL , NIL ,::oWSsgrRelColetaEntregaDistanciaPercorridaResult:Clone() )
	oClone:ctiporelatorio := ::ctiporelatorio
	oClone:ncddest       := ::ncddest
	oClone:oWSsgrRelColetaEntregaListaEntregasResult :=  IIF(::oWSsgrRelColetaEntregaListaEntregasResult = NIL , NIL ,::oWSsgrRelColetaEntregaListaEntregasResult:Clone() )
	oClone:oWSsgrRelColetaEntregaHistoricoTemperaturasResult :=  IIF(::oWSsgrRelColetaEntregaHistoricoTemperaturasResult = NIL , NIL ,::oWSsgrRelColetaEntregaHistoricoTemperaturasResult:Clone() )
	oClone:oWSsgrRelColetaEntregaTemperaturasResult :=  IIF(::oWSsgrRelColetaEntregaTemperaturasResult = NIL , NIL ,::oWSsgrRelColetaEntregaTemperaturasResult:Clone() )
	oClone:nnumDocOrgExp := ::nnumDocOrgExp
	oClone:nnumDocUF     := ::nnumDocUF
	oClone:cstrDocVinculo := ::cstrDocVinculo
	oClone:cdtDocEmissao := ::cdtDocEmissao
	oClone:cdtDocEmissaoCNH := ::cdtDocEmissaoCNH
	oClone:cdtDocVencCNH := ::cdtDocVencCNH
	oClone:cdtDocVencMOOP := ::cdtDocVencMOOP
	oClone:cstrDocCPF    := ::cstrDocCPF
	oClone:cstrDocRG     := ::cstrDocRG
	oClone:cstrDocNrCNH  := ::cstrDocNrCNH
	oClone:cstrDocCategoria := ::cstrDocCategoria
	oClone:cstrDocNrRegistro := ::cstrDocNrRegistro
	oClone:cdtDpNascimento := ::cdtDpNascimento
	oClone:nnumDpNacionalidade := ::nnumDpNacionalidade
	oClone:cstrDpNome    := ::cstrDpNome
	oClone:nnumEndCidade := ::nnumEndCidade
	oClone:cstrEndFone1  := ::cstrEndFone1
	oClone:cstrEndFone2  := ::cstrEndFone2
	oClone:cstrEndFax    := ::cstrEndFax
	oClone:oWSsgrAdicionarPessoaFisicaRapidoResult :=  IIF(::oWSsgrAdicionarPessoaFisicaRapidoResult = NIL , NIL ,::oWSsgrAdicionarPessoaFisicaRapidoResult:Clone() )
	oClone:ncdEntidadeMOPP := ::ncdEntidadeMOPP
	oClone:cnrMOPP       := ::cnrMOPP
	oClone:cdtContratacao := ::cdtContratacao
	oClone:cnrMatricula  := ::cnrMatricula
	oClone:oWSsgrAdicionarPessoaFisicaRapidoV2Result :=  IIF(::oWSsgrAdicionarPessoaFisicaRapidoV2Result = NIL , NIL ,::oWSsgrAdicionarPessoaFisicaRapidoV2Result:Clone() )
	oClone:cDDD1         := ::cDDD1
	oClone:cDDD2         := ::cDDD2
	oClone:cDDDFax       := ::cDDDFax
	oClone:oWSsgrAdicionarPessoaFisicaRapidoV3Result :=  IIF(::oWSsgrAdicionarPessoaFisicaRapidoV3Result = NIL , NIL ,::oWSsgrAdicionarPessoaFisicaRapidoV3Result:Clone() )
	oClone:oWSsgrVerificaViagemVeiculoResult :=  IIF(::oWSsgrVerificaViagemVeiculoResult = NIL , NIL ,::oWSsgrVerificaViagemVeiculoResult:Clone() )
	oClone:oWSsgrConsultaCodigoVeiculoResult :=  IIF(::oWSsgrConsultaCodigoVeiculoResult = NIL , NIL ,::oWSsgrConsultaCodigoVeiculoResult:Clone() )
	oClone:cendereco     := ::cendereco
	oClone:oWSsgrConsultaGoogleMapsResult :=  IIF(::oWSsgrConsultaGoogleMapsResult = NIL , NIL ,::oWSsgrConsultaGoogleMapsResult:Clone() )
	oClone:ncdviagem     := ::ncdviagem
	oClone:oWSdocumentos :=  IIF(::oWSdocumentos = NIL , NIL ,::oWSdocumentos:Clone() )
	oClone:oWSsgrNovaEntregaProdutoResult :=  IIF(::oWSsgrNovaEntregaProdutoResult = NIL , NIL ,::oWSsgrNovaEntregaProdutoResult:Clone() )
	oClone:oWSsgrNovaEntregaProdutoV2Result :=  IIF(::oWSsgrNovaEntregaProdutoV2Result = NIL , NIL ,::oWSsgrNovaEntregaProdutoV2Result:Clone() )
	oClone:oWSsgrNovaEntregaProdutoV3Result :=  IIF(::oWSsgrNovaEntregaProdutoV3Result = NIL , NIL ,::oWSsgrNovaEntregaProdutoV3Result:Clone() )
	oClone:ncdclienteopentech := ::ncdclienteopentech
	oClone:oWSsgrIncluirDocumentoAEResult :=  IIF(::oWSsgrIncluirDocumentoAEResult = NIL , NIL ,::oWSsgrIncluirDocumentoAEResult:Clone() )
	oClone:oWSsgrIniciarViagemResult :=  IIF(::oWSsgrIniciarViagemResult = NIL , NIL ,::oWSsgrIniciarViagemResult:Clone() )
	oClone:oWSsgrFinalizarViagemResult :=  IIF(::oWSsgrFinalizarViagemResult = NIL , NIL ,::oWSsgrFinalizarViagemResult:Clone() )
	oClone:nflencerramonitoracao := ::nflencerramonitoracao
	oClone:cdsjustificativa := ::cdsjustificativa
	oClone:oWSsgrCancelarViagemResult :=  IIF(::oWSsgrCancelarViagemResult = NIL , NIL ,::oWSsgrCancelarViagemResult:Clone() )
	oClone:ncdDoc        := ::ncdDoc
	oClone:ncdViag       := ::ncdViag
	oClone:caProdVal     := ::caProdVal
	oClone:ncdOp         := ::ncdOp
	oClone:caProdValDoc  := ::caProdValDoc
	oClone:oWSsgrAlteraProdutoAeResult :=  IIF(::oWSsgrAlteraProdutoAeResult = NIL , NIL ,::oWSsgrAlteraProdutoAeResult:Clone() )
	oClone:cnrdoc        := ::cnrdoc
	oClone:cnrcnpjcpf    := ::cnrcnpjcpf
	oClone:ncdprod       := ::ncdprod
	oClone:oWSsgrCancelarEntregaResult :=  IIF(::oWSsgrCancelarEntregaResult = NIL , NIL ,::oWSsgrCancelarEntregaResult:Clone() )
	oClone:oWSsgrListaTPOperacaoResult :=  IIF(::oWSsgrListaTPOperacaoResult = NIL , NIL ,::oWSsgrListaTPOperacaoResult:Clone() )
	oClone:oWSsgrListaModelosGeralResult :=  IIF(::oWSsgrListaModelosGeralResult = NIL , NIL ,::oWSsgrListaModelosGeralResult:Clone() )
	oClone:oWSsgrListaPontosApoioClienteResult :=  IIF(::oWSsgrListaPontosApoioClienteResult = NIL , NIL ,::oWSsgrListaPontosApoioClienteResult:Clone() )
	oClone:cdtIni        := ::cdtIni
	oClone:cdtFim        := ::cdtFim
	oClone:ncdCidOrig    := ::ncdCidOrig
	oClone:ncdCidDestDocumento := ::ncdCidDestDocumento
	oClone:oWSsgrListaVeicViagAtrasoResult :=  IIF(::oWSsgrListaVeicViagAtrasoResult = NIL , NIL ,::oWSsgrListaVeicViagAtrasoResult:Clone() )
	oClone:cdtBase       := ::cdtBase
	oClone:oWSsgrListaAtualizacoesResult :=  IIF(::oWSsgrListaAtualizacoesResult = NIL , NIL ,::oWSsgrListaAtualizacoesResult:Clone() )
	oClone:ncdpaisorigemcavalo := ::ncdpaisorigemcavalo
	oClone:cnrplacacavalo := ::cnrplacacavalo
	oClone:ncdpaisorigemcarreta1 := ::ncdpaisorigemcarreta1
	oClone:cnrplacacarreta1 := ::cnrplacacarreta1
	oClone:ncdpaisorigemcarreta2 := ::ncdpaisorigemcarreta2
	oClone:cnrplacacarreta2 := ::cnrplacacarreta2
	oClone:ncdpaisorigemmot1 := ::ncdpaisorigemmot1
	oClone:cnrdocmotorista1 := ::cnrdocmotorista1
	oClone:ncdpaisorigemmot2 := ::ncdpaisorigemmot2
	oClone:cnrdocmotorista2 := ::cnrdocmotorista2
	oClone:cnomemot1     := ::cnomemot1
	oClone:cnomemot2     := ::cnomemot2
	oClone:ccdvincmot1   := ::ccdvincmot1
	oClone:ccdvincmot2   := ::ccdvincmot2
	oClone:cdtprevini    := ::cdtprevini
	oClone:cdtprevfim    := ::cdtprevfim
	oClone:crastreadorcavalo := ::crastreadorcavalo
	oClone:ncdemprastrcavalo := ::ncdemprastrcavalo
	oClone:crastreadorcarreta1 := ::crastreadorcarreta1
	oClone:ncdemprastrcarreta1 := ::ncdemprastrcarreta1
	oClone:ncdcidorigem  := ::ncdcidorigem
	oClone:ncdciddestino := ::ncdciddestino
	oClone:ncdrota       := ::ncdrota
	oClone:nvlcarga      := ::nvlcarga
	oClone:cnrfonecel    := ::cnrfonecel
	oClone:ncdtipooperacao := ::ncdtipooperacao
	oClone:ncdembarcador := ::ncdembarcador
	oClone:cnrcontrolecarga := ::cnrcontrolecarga
	oClone:oWSprodutos   :=  IIF(::oWSprodutos = NIL , NIL ,::oWSprodutos:Clone() )
	oClone:oWSparadas    :=  IIF(::oWSparadas = NIL , NIL ,::oWSparadas:Clone() )
	oClone:oWSsensorestemperatura :=  IIF(::oWSsensorestemperatura = NIL , NIL ,::oWSsensorestemperatura:Clone() )
	oClone:oWSsgrGerarAEv2Result :=  IIF(::oWSsgrGerarAEv2Result = NIL , NIL ,::oWSsgrGerarAEv2Result:Clone() )
	oClone:ndistanciatotal := ::ndistanciatotal
	oClone:oWSsgrGerarAEv3Result :=  IIF(::oWSsgrGerarAEv3Result = NIL , NIL ,::oWSsgrGerarAEv3Result:Clone() )
	oClone:npesocarga    := ::npesocarga
	oClone:oWSsgrGerarAEv4Result :=  IIF(::oWSsgrGerarAEv4Result = NIL , NIL ,::oWSsgrGerarAEv4Result:Clone() )
	oClone:cdscontroleviag1 := ::cdscontroleviag1
	oClone:cdscontroleviag2 := ::cdscontroleviag2
	oClone:cdscontroleviag3 := ::cdscontroleviag3
	oClone:cdscontroleviag4 := ::cdscontroleviag4
	oClone:cdscontroleviag5 := ::cdscontroleviag5
	oClone:cdscontroleviag6 := ::cdscontroleviag6
	oClone:oWSsgrGerarAEv5Result :=  IIF(::oWSsgrGerarAEv5Result = NIL , NIL ,::oWSsgrGerarAEv5Result:Clone() )
	oClone:cnrDDDCelMot  := ::cnrDDDCelMot
	oClone:oWSsgrGerarAEv6Result :=  IIF(::oWSsgrGerarAEv6Result = NIL , NIL ,::oWSsgrGerarAEv6Result:Clone() )
	oClone:ncdcidibgeorigem := ::ncdcidibgeorigem
	oClone:ncdcidibgedestino := ::ncdcidibgedestino
	oClone:ncdrotaopentech := ::ncdrotaopentech
	oClone:ccdrotacliente := ::ccdrotacliente
	oClone:cnrcnpjcpftransportador := ::cnrcnpjcpftransportador
	oClone:ccdtransportadorcliente := ::ccdtransportadorcliente
	oClone:cnrfonecelular := ::cnrfonecelular
	oClone:cnrcnpjcpfembarcador := ::cnrcnpjcpfembarcador
	oClone:ccdembarcadorcliente := ::ccdembarcadorcliente
	oClone:oWSsgrCriarAEResult :=  IIF(::oWSsgrCriarAEResult = NIL , NIL ,::oWSsgrCriarAEResult:Clone() )
	oClone:oWSsgrCriarAEv2Result :=  IIF(::oWSsgrCriarAEv2Result = NIL , NIL ,::oWSsgrCriarAEv2Result:Clone() )
	oClone:cstrPlaca     := ::cstrPlaca
	oClone:oWSsgrListaInformacoesVeiculoResult :=  IIF(::oWSsgrListaInformacoesVeiculoResult = NIL , NIL ,::oWSsgrListaInformacoesVeiculoResult:Clone() )
	oClone:nnrCliente    := ::nnrCliente
	oClone:oWSsgrListaInformacoesEventosResult :=  IIF(::oWSsgrListaInformacoesEventosResult = NIL , NIL ,::oWSsgrListaInformacoesEventosResult:Clone() )
	oClone:nid           := ::nid
	oClone:oWSsgrListaInformacoesEventosV2Result :=  IIF(::oWSsgrListaInformacoesEventosV2Result = NIL , NIL ,::oWSsgrListaInformacoesEventosV2Result:Clone() )
	oClone:cdatainicial  := ::cdatainicial
	oClone:cdatafinal    := ::cdatafinal
	oClone:ntipo         := ::ntipo
	oClone:cplaca        := ::cplaca
	oClone:ntipoOperacao := ::ntipoOperacao
	oClone:ncdCidDest    := ::ncdCidDest
	oClone:cdtPrevisaoChegada := ::cdtPrevisaoChegada
	oClone:oWSsgrListaAEResult :=  IIF(::oWSsgrListaAEResult = NIL , NIL ,::oWSsgrListaAEResult:Clone() )
	oClone:oWSsgrRetornaCodigoCNPJCPFOpenResult :=  IIF(::oWSsgrRetornaCodigoCNPJCPFOpenResult = NIL , NIL ,::oWSsgrRetornaCodigoCNPJCPFOpenResult:Clone() )
	oClone:cdtposicao    := ::cdtposicao
	oClone:nposicaoatual := ::nposicaoatual
	oClone:oWSsgrRetornaPosicaoFrotaResult :=  IIF(::oWSsgrRetornaPosicaoFrotaResult = NIL , NIL ,::oWSsgrRetornaPosicaoFrotaResult:Clone() )
	oClone:oWSsgrRetornaUltAENrControleCargaResult :=  IIF(::oWSsgrRetornaUltAENrControleCargaResult = NIL , NIL ,::oWSsgrRetornaUltAENrControleCargaResult:Clone() )
	oClone:ccdCliExt     := ::ccdCliExt
	oClone:oWSsgrRetornaDestPorCodCliResult :=  IIF(::oWSsgrRetornaDestPorCodCliResult = NIL , NIL ,::oWSsgrRetornaDestPorCodCliResult:Clone() )
	oClone:oWSsgrRetornaEnderecosLocalEntregaResult :=  IIF(::oWSsgrRetornaEnderecosLocalEntregaResult = NIL , NIL ,::oWSsgrRetornaEnderecosLocalEntregaResult:Clone() )
	oClone:ncdpaisorigemplacaatual := ::ncdpaisorigemplacaatual
	oClone:cnrplacaatual := ::cnrplacaatual
	oClone:ncdpaisorigemplacanova := ::ncdpaisorigemplacanova
	oClone:cnrplacanova  := ::cnrplacanova
	oClone:ncdalvo       := ::ncdalvo
	oClone:oWSsgrTrocarCavaloResult :=  IIF(::oWSsgrTrocarCavaloResult = NIL , NIL ,::oWSsgrTrocarCavaloResult:Clone() )
	oClone:cnrplacacavaloatual := ::cnrplacacavaloatual
	oClone:cnrplacacavalonova := ::cnrplacacavalonova
	oClone:ncdalvoopentech := ::ncdalvoopentech
	oClone:oWSsgrTrocarCavaloAEResult :=  IIF(::oWSsgrTrocarCavaloAEResult = NIL , NIL ,::oWSsgrTrocarCavaloAEResult:Clone() )
	oClone:oWSarrClientes :=  IIF(::oWSarrClientes = NIL , NIL ,::oWSarrClientes:Clone() )
	oClone:oWSsgrCadastroDestinatariosResult :=  IIF(::oWSsgrCadastroDestinatariosResult = NIL , NIL ,::oWSsgrCadastroDestinatariosResult:Clone() )
	oClone:cdata         := ::cdata
	oClone:oWSsgrRetornaAtualizacoesMotoristasResult :=  IIF(::oWSsgrRetornaAtualizacoesMotoristasResult = NIL , NIL ,::oWSsgrRetornaAtualizacoesMotoristasResult:Clone() )
	oClone:ncdpaisorigemmotatual := ::ncdpaisorigemmotatual
	oClone:cnrdocmotoristaatual := ::cnrdocmotoristaatual
	oClone:ncdpaisorigemmotnovo := ::ncdpaisorigemmotnovo
	oClone:cnrdocmotoristanovo := ::cnrdocmotoristanovo
	oClone:oWSsgrTrocarMotoristaResult :=  IIF(::oWSsgrTrocarMotoristaResult = NIL , NIL ,::oWSsgrTrocarMotoristaResult:Clone() )
	oClone:oWSsgrTrocarMotoristaAEResult :=  IIF(::oWSsgrTrocarMotoristaAEResult = NIL , NIL ,::oWSsgrTrocarMotoristaAEResult:Clone() )
	oClone:oWSsgrRetornaAtualizacoesVeiculosResult :=  IIF(::oWSsgrRetornaAtualizacoesVeiculosResult = NIL , NIL ,::oWSsgrRetornaAtualizacoesVeiculosResult:Clone() )
	oClone:oWSsgrRetornaQuilometragemVeiculoResult :=  IIF(::oWSsgrRetornaQuilometragemVeiculoResult = NIL , NIL ,::oWSsgrRetornaQuilometragemVeiculoResult:Clone() )
	oClone:oWSsgrRetornaDocumentosReferenciaTempoResult :=  IIF(::oWSsgrRetornaDocumentosReferenciaTempoResult = NIL , NIL ,::oWSsgrRetornaDocumentosReferenciaTempoResult:Clone() )
	oClone:ncdrotaatual  := ::ncdrotaatual
	oClone:ncdrotanova   := ::ncdrotanova
	oClone:cdtprevisaofimviagem := ::cdtprevisaofimviagem
	oClone:oWSsgrTrocarRotaResult :=  IIF(::oWSsgrTrocarRotaResult = NIL , NIL ,::oWSsgrTrocarRotaResult:Clone() )
	oClone:ncdproc       := ::ncdproc
	oClone:cdtInicio     := ::cdtInicio
	oClone:cdtUltExec    := ::cdtUltExec
	oClone:cdtUltReceb   := ::cdtUltReceb
	oClone:cdtUltGrava   := ::cdtUltGrava
	oClone:oWSsgrProcMonitResult :=  IIF(::oWSsgrProcMonitResult = NIL , NIL ,::oWSsgrProcMonitResult:Clone() )
	oClone:oWSsgrRetornaUltimaPosicaoVeiculoResult :=  IIF(::oWSsgrRetornaUltimaPosicaoVeiculoResult = NIL , NIL ,::oWSsgrRetornaUltimaPosicaoVeiculoResult:Clone() )
	oClone:oWSsgrRetornaPosicaoVeiculoResult :=  IIF(::oWSsgrRetornaPosicaoVeiculoResult = NIL , NIL ,::oWSsgrRetornaPosicaoVeiculoResult:Clone() )
	oClone:oWSsgrListaAlvosClienteInstrucaoResult :=  IIF(::oWSsgrListaAlvosClienteInstrucaoResult = NIL , NIL ,::oWSsgrListaAlvosClienteInstrucaoResult:Clone() )
	oClone:oWSsgrListaEntidadesMOPPResult :=  IIF(::oWSsgrListaEntidadesMOPPResult = NIL , NIL ,::oWSsgrListaEntidadesMOPPResult:Clone() )
	oClone:cdtemissaodoc := ::cdtemissaodoc
	oClone:oWSsgrIncluirDocumentosEntregasResult :=  IIF(::oWSsgrIncluirDocumentosEntregasResult = NIL , NIL ,::oWSsgrIncluirDocumentosEntregasResult:Clone() )
	oClone:ncdsituacaodoc := ::ncdsituacaodoc
	oClone:cnrcontrolecliente1 := ::cnrcontrolecliente1
	oClone:cnrcontrolecliente2 := ::cnrcontrolecliente2
	oClone:cnrcontrolecliente3 := ::cnrcontrolecliente3
	oClone:cnrcontrolecliente4 := ::cnrcontrolecliente4
	oClone:cnrcontrolecliente5 := ::cnrcontrolecliente5
	oClone:cnrcontrolecliente6 := ::cnrcontrolecliente6
	oClone:oWSsgrRetornaDocumentosResult :=  IIF(::oWSsgrRetornaDocumentosResult = NIL , NIL ,::oWSsgrRetornaDocumentosResult:Clone() )
	oClone:cdtprevisaofim := ::cdtprevisaofim
	oClone:oWSsgrAlterarPrevisaoFimViagemResult :=  IIF(::oWSsgrAlterarPrevisaoFimViagemResult = NIL , NIL ,::oWSsgrAlterarPrevisaoFimViagemResult:Clone() )
	oClone:oWSsgrListaRegistrosTabelasAtualizadosResult :=  IIF(::oWSsgrListaRegistrosTabelasAtualizadosResult = NIL , NIL ,::oWSsgrListaRegistrosTabelasAtualizadosResult:Clone() )
	oClone:ncderro       := ::ncderro
	oClone:cdescricao    := ::cdescricao
	oClone:oWSsgrAmbevInsereLogErrosAEResult :=  IIF(::oWSsgrAmbevInsereLogErrosAEResult = NIL , NIL ,::oWSsgrAmbevInsereLogErrosAEResult:Clone() )
	oClone:cdataremessa  := ::cdataremessa
	oClone:oWSsgrAmbevAtualizarEntregasErrosResult :=  IIF(::oWSsgrAmbevAtualizarEntregasErrosResult = NIL , NIL ,::oWSsgrAmbevAtualizarEntregasErrosResult:Clone() )
	oClone:oWSsgrAmbevAtualizarEntregasViagemGeradaResult :=  IIF(::oWSsgrAmbevAtualizarEntregasViagemGeradaResult = NIL , NIL ,::oWSsgrAmbevAtualizarEntregasViagemGeradaResult:Clone() )
	oClone:oWSsgrAmbevRetornarMotoristaResult :=  IIF(::oWSsgrAmbevRetornarMotoristaResult = NIL , NIL ,::oWSsgrAmbevRetornarMotoristaResult:Clone() )
	oClone:oWSsgrAmbevRetornarCDDResult :=  IIF(::oWSsgrAmbevRetornarCDDResult = NIL , NIL ,::oWSsgrAmbevRetornarCDDResult:Clone() )
	oClone:ncdd          := ::ncdd
	oClone:lsemae        := ::lsemae
	oClone:oWSsgrAmbevRetornarEntregasResult :=  IIF(::oWSsgrAmbevRetornarEntregasResult = NIL , NIL ,::oWSsgrAmbevRetornarEntregasResult:Clone() )
	oClone:oWSsgrHabilitarPesquisaExpressaResult :=  IIF(::oWSsgrHabilitarPesquisaExpressaResult = NIL , NIL ,::oWSsgrHabilitarPesquisaExpressaResult:Clone() )
	oClone:oWSsgrRetornaReservasClienteResult :=  IIF(::oWSsgrRetornaReservasClienteResult = NIL , NIL ,::oWSsgrRetornaReservasClienteResult:Clone() )
	oClone:cdtAlter      := ::cdtAlter
	oClone:oWSsgrRetornaRotasAlteradasResult :=  IIF(::oWSsgrRetornaRotasAlteradasResult = NIL , NIL ,::oWSsgrRetornaRotasAlteradasResult:Clone() )
	oClone:ccdrotacli    := ::ccdrotacli
	oClone:oWSsgrRetornaRotaClienteResult :=  IIF(::oWSsgrRetornaRotaClienteResult = NIL , NIL ,::oWSsgrRetornaRotaClienteResult:Clone() )
	oClone:cnrControle1  := ::cnrControle1
	oClone:cnrControle2  := ::cnrControle2
	oClone:cnrControle3  := ::cnrControle3
	oClone:cnrControle4  := ::cnrControle4
	oClone:cnrControle5  := ::cnrControle5
	oClone:cnrControle6  := ::cnrControle6
	oClone:cvalorDoc     := ::cvalorDoc
	oClone:cpesoV        := ::cpesoV
	oClone:ccarga        := ::ccarga
	oClone:oWSsgrAtualizarDocumentosEntregasResult :=  IIF(::oWSsgrAtualizarDocumentosEntregasResult = NIL , NIL ,::oWSsgrAtualizarDocumentosEntregasResult:Clone() )
	oClone:ncdPaisOrigemCarretaAtual := ::ncdPaisOrigemCarretaAtual
	oClone:cnrPlacaCarretaAtual := ::cnrPlacaCarretaAtual
	oClone:ncdPaisOrigemCarretaNova := ::ncdPaisOrigemCarretaNova
	oClone:cnrPlacaCarretaNova := ::cnrPlacaCarretaNova
	oClone:oWSsgrTrocarCarretaResult :=  IIF(::oWSsgrTrocarCarretaResult = NIL , NIL ,::oWSsgrTrocarCarretaResult:Clone() )
	oClone:oWSsgrTrocarCarretaAEResult :=  IIF(::oWSsgrTrocarCarretaAEResult = NIL , NIL ,::oWSsgrTrocarCarretaAEResult:Clone() )
	oClone:cnrdocMotorista := ::cnrdocMotorista
	oClone:cnomeMotorista := ::cnomeMotorista
	oClone:ccdPaisorigemMot := ::ccdPaisorigemMot
	oClone:oWSsgrRetornaJornadaMotoristaResult :=  IIF(::oWSsgrRetornaJornadaMotoristaResult = NIL , NIL ,::oWSsgrRetornaJornadaMotoristaResult:Clone() )
	oClone:ncdTpComb     := ::ncdTpComb
	oClone:nnrAnoMod     := ::nnrAnoMod
	oClone:nvlOdometro   := ::nvlOdometro
	oClone:cnrChassi     := ::cnrChassi
	oClone:cnrRenavam    := ::cnrRenavam
	oClone:cnrCert       := ::cnrCert
	oClone:cdtEmis       := ::cdtEmis
	oClone:cdtTransf     := ::cdtTransf
	oClone:ncdpaisorigemProp := ::ncdpaisorigemProp
	oClone:ncdOrgaEmisRG := ::ncdOrgaEmisRG
	oClone:cdtExped      := ::cdtExped
	oClone:cnrCGCCPF     := ::cnrCGCCPF
	oClone:cnrIdent      := ::cnrIdent
	oClone:ncdPaisNac    := ::ncdPaisNac
	oClone:ncdNaturalidade := ::ncdNaturalidade
	oClone:cdtNasc       := ::cdtNasc
	oClone:cdsNome       := ::cdsNome
	oClone:cdsPai        := ::cdsPai
	oClone:cdsMae        := ::cdsMae
	oClone:cdsConjuge    := ::cdsConjuge
	oClone:cflSexo       := ::cflSexo
	oClone:ncdCid        := ::ncdCid
	oClone:cdsRua        := ::cdsRua
	oClone:cnrRua        := ::cnrRua
	oClone:cdsBairro     := ::cdsBairro
	oClone:cdsComplRua   := ::cdsComplRua
	oClone:cnrCEP        := ::cnrCEP
	oClone:cnrFone1      := ::cnrFone1
	oClone:cnrFone2      := ::cnrFone2
	oClone:cnrFax        := ::cnrFax
	oClone:cdsEmail      := ::cdsEmail
	oClone:cdtVctoMapa   := ::cdtVctoMapa
	oClone:cdtVctoCapacitacao := ::cdtVctoCapacitacao
	oClone:cdtVctoCalibragem := ::cdtVctoCalibragem
	oClone:nnrMetaFinanceiraKm := ::nnrMetaFinanceiraKm
	oClone:nnrMetaFinanceiraRs := ::nnrMetaFinanceiraRs
	oClone:cnrCNPJCPFAlienador := ::cnrCNPJCPFAlienador
	oClone:cdsNomeAlienador := ::cdsNomeAlienador
	oClone:cantt         := ::cantt
	oClone:oWSsgrGerarVeiculoV5Result :=  IIF(::oWSsgrGerarVeiculoV5Result = NIL , NIL ,::oWSsgrGerarVeiculoV5Result:Clone() )
	oClone:cnrDDD1       := ::cnrDDD1
	oClone:cnrDDD2       := ::cnrDDD2
	oClone:cnrDDDFax     := ::cnrDDDFax
	oClone:oWSsgrGerarVeiculoV6Result :=  IIF(::oWSsgrGerarVeiculoV6Result = NIL , NIL ,::oWSsgrGerarVeiculoV6Result:Clone() )
	oClone:ntpdoc        := ::ntpdoc
	oClone:ncdcampo      := ::ncdcampo
	oClone:cconteudo     := ::cconteudo
	oClone:oWSsgrAtualizarDocumentoAEResult :=  IIF(::oWSsgrAtualizarDocumentoAEResult = NIL , NIL ,::oWSsgrAtualizarDocumentoAEResult:Clone() )
	oClone:csgrGerarHashClienteResult := ::csgrGerarHashClienteResult
	oClone:cpDocProdutoValor := ::cpDocProdutoValor
	oClone:cpViagProdutoValor := ::cpViagProdutoValor
	oClone:oWSsgrEdicaoDocumentoV2Result :=  IIF(::oWSsgrEdicaoDocumentoV2Result = NIL , NIL ,::oWSsgrEdicaoDocumentoV2Result:Clone() )
	oClone:cusuario      := ::cusuario
	oClone:csenha        := ::csenha
	oClone:cdominio      := ::cdominio
	oClone:oWSsgrLoginResult :=  IIF(::oWSsgrLoginResult = NIL , NIL ,::oWSsgrLoginResult:Clone() )
	oClone:ncdoperacao   := ::ncdoperacao
	oClone:oWSsgrListaLogotiposResult :=  IIF(::oWSsgrListaLogotiposResult = NIL , NIL ,::oWSsgrListaLogotiposResult:Clone() )
	oClone:oWSsgrListaPASUsuarioResult :=  IIF(::oWSsgrListaPASUsuarioResult = NIL , NIL ,::oWSsgrListaPASUsuarioResult:Clone() )
	oClone:oWSsgrListaEmpresasPASUsuarioResult :=  IIF(::oWSsgrListaEmpresasPASUsuarioResult = NIL , NIL ,::oWSsgrListaEmpresasPASUsuarioResult:Clone() )
	oClone:cPAS          := ::cPAS
	oClone:oWSsgrVerificaPASResult :=  IIF(::oWSsgrVerificaPASResult = NIL , NIL ,::oWSsgrVerificaPASResult:Clone() )
	oClone:oWSsgrVerificaCombEscResult :=  IIF(::oWSsgrVerificaCombEscResult = NIL , NIL ,::oWSsgrVerificaCombEscResult:Clone() )
	oClone:oWSsgrVerificaHorarioParaRodarResult :=  IIF(::oWSsgrVerificaHorarioParaRodarResult = NIL , NIL ,::oWSsgrVerificaHorarioParaRodarResult:Clone() )
	oClone:oWSsgrListaImagensResult :=  IIF(::oWSsgrListaImagensResult = NIL , NIL ,::oWSsgrListaImagensResult:Clone() )
	oClone:oWSsgrRetornaPFResult :=  IIF(::oWSsgrRetornaPFResult = NIL , NIL ,::oWSsgrRetornaPFResult:Clone() )
	oClone:nqtregistros  := ::nqtregistros
	oClone:cdsconteudo   := ::cdsconteudo
	oClone:oWSsgrRetornaUnidadesResult :=  IIF(::oWSsgrRetornaUnidadesResult = NIL , NIL ,::oWSsgrRetornaUnidadesResult:Clone() )
	oClone:oWSsgrRetornaPJResult :=  IIF(::oWSsgrRetornaPJResult = NIL , NIL ,::oWSsgrRetornaPJResult:Clone() )
	oClone:oWSsgrListaTiposSensoresTemperaturaResult :=  IIF(::oWSsgrListaTiposSensoresTemperaturaResult = NIL , NIL ,::oWSsgrListaTiposSensoresTemperaturaResult:Clone() )
	oClone:oWSsensores   :=  IIF(::oWSsensores = NIL , NIL ,::oWSsensores:Clone() )
	oClone:oWSsgrAtualizaSensoresTemperaturaVeiculoResult :=  IIF(::oWSsgrAtualizaSensoresTemperaturaVeiculoResult = NIL , NIL ,::oWSsgrAtualizaSensoresTemperaturaVeiculoResult:Clone() )
	oClone:oWSsgrRetornaVeicResult :=  IIF(::oWSsgrRetornaVeicResult = NIL , NIL ,::oWSsgrRetornaVeicResult:Clone() )
	oClone:oWSsgrRetornaVeicV2Result :=  IIF(::oWSsgrRetornaVeicV2Result = NIL , NIL ,::oWSsgrRetornaVeicV2Result:Clone() )
	oClone:ncdveic       := ::ncdveic
	oClone:oWSsgrEnviaPesquisaVeicResult :=  IIF(::oWSsgrEnviaPesquisaVeicResult = NIL , NIL ,::oWSsgrEnviaPesquisaVeicResult:Clone() )
	oClone:cemailretorno := ::cemailretorno
	oClone:oWSsgrEnviaPesquisaVeicV2Result :=  IIF(::oWSsgrEnviaPesquisaVeicV2Result = NIL , NIL ,::oWSsgrEnviaPesquisaVeicV2Result:Clone() )
	oClone:oWSsgrEnviaPesquisaExpressaVeicResult :=  IIF(::oWSsgrEnviaPesquisaExpressaVeicResult = NIL , NIL ,::oWSsgrEnviaPesquisaExpressaVeicResult:Clone() )
	oClone:ncdpessoa     := ::ncdpessoa
	oClone:oWSsgrEnviaPesquisaPFResult :=  IIF(::oWSsgrEnviaPesquisaPFResult = NIL , NIL ,::oWSsgrEnviaPesquisaPFResult:Clone() )
	oClone:oWSsgrEnviaPesquisaPFV2Result :=  IIF(::oWSsgrEnviaPesquisaPFV2Result = NIL , NIL ,::oWSsgrEnviaPesquisaPFV2Result:Clone() )
	oClone:oWSsgrEnviaPesquisaExpressaPFResult :=  IIF(::oWSsgrEnviaPesquisaExpressaPFResult = NIL , NIL ,::oWSsgrEnviaPesquisaExpressaPFResult:Clone() )
	oClone:oWSsgrConsultaVeicResult :=  IIF(::oWSsgrConsultaVeicResult = NIL , NIL ,::oWSsgrConsultaVeicResult:Clone() )
	oClone:oWSsgrConsultaPFResult :=  IIF(::oWSsgrConsultaPFResult = NIL , NIL ,::oWSsgrConsultaPFResult:Clone() )
	oClone:oWSsgrListaCidadesResult :=  IIF(::oWSsgrListaCidadesResult = NIL , NIL ,::oWSsgrListaCidadesResult:Clone() )
	oClone:oWSsgrListaCidadesClienteResult :=  IIF(::oWSsgrListaCidadesClienteResult = NIL , NIL ,::oWSsgrListaCidadesClienteResult:Clone() )
	oClone:oWSsgrAdicionaPFPJDocsAEResult :=  IIF(::oWSsgrAdicionaPFPJDocsAEResult = NIL , NIL ,::oWSsgrAdicionaPFPJDocsAEResult:Clone() )
	oClone:oWSsgrAdicionaDocsAEResult :=  IIF(::oWSsgrAdicionaDocsAEResult = NIL , NIL ,::oWSsgrAdicionaDocsAEResult:Clone() )
	oClone:oWSsgrListaRotasResult :=  IIF(::oWSsgrListaRotasResult = NIL , NIL ,::oWSsgrListaRotasResult:Clone() )
	oClone:oWSsgrListaAEporDataResult :=  IIF(::oWSsgrListaAEporDataResult = NIL , NIL ,::oWSsgrListaAEporDataResult:Clone() )
	oClone:oWSsgrListaPontosRotaResult :=  IIF(::oWSsgrListaPontosRotaResult = NIL , NIL ,::oWSsgrListaPontosRotaResult:Clone() )
	oClone:oWSsgrListaTrechosRotaResult :=  IIF(::oWSsgrListaTrechosRotaResult = NIL , NIL ,::oWSsgrListaTrechosRotaResult:Clone() )
	oClone:oWSsgrListaParametrosTemperaturaResult :=  IIF(::oWSsgrListaParametrosTemperaturaResult = NIL , NIL ,::oWSsgrListaParametrosTemperaturaResult:Clone() )
	oClone:ncdtpsenstemp := ::ncdtpsenstemp
	oClone:nvltolerasup  := ::nvltolerasup
	oClone:nvlidealsup   := ::nvlidealsup
	oClone:nvlidealinf   := ::nvlidealinf
	oClone:nvltolerainf  := ::nvltolerainf
	oClone:oWSsgrAtualizaParametrosTemperaturaResult :=  IIF(::oWSsgrAtualizaParametrosTemperaturaResult = NIL , NIL ,::oWSsgrAtualizaParametrosTemperaturaResult:Clone() )
	oClone:oWSsgrListaCidadesRotaResult :=  IIF(::oWSsgrListaCidadesRotaResult = NIL , NIL ,::oWSsgrListaCidadesRotaResult:Clone() )
	oClone:oWSsgrListaProdutosResult :=  IIF(::oWSsgrListaProdutosResult = NIL , NIL ,::oWSsgrListaProdutosResult:Clone() )
	oClone:oWSsgrListaPaisResult :=  IIF(::oWSsgrListaPaisResult = NIL , NIL ,::oWSsgrListaPaisResult:Clone() )
	oClone:oWSsgrListaCategoriaCNHResult :=  IIF(::oWSsgrListaCategoriaCNHResult = NIL , NIL ,::oWSsgrListaCategoriaCNHResult:Clone() )
	oClone:oWSsgrListaTransportadorasResult :=  IIF(::oWSsgrListaTransportadorasResult = NIL , NIL ,::oWSsgrListaTransportadorasResult:Clone() )
	oClone:oWSsgrListaTransportadorasTotalResult :=  IIF(::oWSsgrListaTransportadorasTotalResult = NIL , NIL ,::oWSsgrListaTransportadorasTotalResult:Clone() )
	oClone:oWSsgrListaDestinatariosResult :=  IIF(::oWSsgrListaDestinatariosResult = NIL , NIL ,::oWSsgrListaDestinatariosResult:Clone() )
	oClone:oWSsgrListaUnidadesClienteResult :=  IIF(::oWSsgrListaUnidadesClienteResult = NIL , NIL ,::oWSsgrListaUnidadesClienteResult:Clone() )
	oClone:oWSsgrListaOperacoesClienteResult :=  IIF(::oWSsgrListaOperacoesClienteResult = NIL , NIL ,::oWSsgrListaOperacoesClienteResult:Clone() )
	oClone:oWSsgrListaBancoResult :=  IIF(::oWSsgrListaBancoResult = NIL , NIL ,::oWSsgrListaBancoResult:Clone() )
	oClone:oWSsgrListaEmbarcadoresResult :=  IIF(::oWSsgrListaEmbarcadoresResult = NIL , NIL ,::oWSsgrListaEmbarcadoresResult:Clone() )
	oClone:ctipopesquisa := ::ctipopesquisa
	oClone:cparametro    := ::cparametro
	oClone:oWSsgrProcuraCidadeResult :=  IIF(::oWSsgrProcuraCidadeResult = NIL , NIL ,::oWSsgrProcuraCidadeResult:Clone() )
	oClone:oWSsgrProcuraRotaResult :=  IIF(::oWSsgrProcuraRotaResult = NIL , NIL ,::oWSsgrProcuraRotaResult:Clone() )
	oClone:oWSsgrRetornaRotaOriDestResult :=  IIF(::oWSsgrRetornaRotaOriDestResult = NIL , NIL ,::oWSsgrRetornaRotaOriDestResult:Clone() )
	oClone:oWSsgrGerarAEResult :=  IIF(::oWSsgrGerarAEResult = NIL , NIL ,::oWSsgrGerarAEResult:Clone() )
	oClone:oWSsgrListaOrgaoEmissorRGResult :=  IIF(::oWSsgrListaOrgaoEmissorRGResult = NIL , NIL ,::oWSsgrListaOrgaoEmissorRGResult:Clone() )
	oClone:oWSsgrListaMarcasResult :=  IIF(::oWSsgrListaMarcasResult = NIL , NIL ,::oWSsgrListaMarcasResult:Clone() )
	oClone:ncdmarcaveic  := ::ncdmarcaveic
	oClone:oWSsgrListaModelosResult :=  IIF(::oWSsgrListaModelosResult = NIL , NIL ,::oWSsgrListaModelosResult:Clone() )
	oClone:ncdsolicitacont := ::ncdsolicitacont
	oClone:oWSsgrColetaEntregaReservaContatoResult :=  IIF(::oWSsgrColetaEntregaReservaContatoResult = NIL , NIL ,::oWSsgrColetaEntregaReservaContatoResult:Clone() )
	oClone:oWSsgrColetaEntregaLiberaContatoResult :=  IIF(::oWSsgrColetaEntregaLiberaContatoResult = NIL , NIL ,::oWSsgrColetaEntregaLiberaContatoResult:Clone() )
	oClone:oWSsgrListaUFResult :=  IIF(::oWSsgrListaUFResult = NIL , NIL ,::oWSsgrListaUFResult:Clone() )
	oClone:oWSsgrListaEstadoCivilResult :=  IIF(::oWSsgrListaEstadoCivilResult = NIL , NIL ,::oWSsgrListaEstadoCivilResult:Clone() )
	oClone:oWSsgrListaTipoRelacionamentoResult :=  IIF(::oWSsgrListaTipoRelacionamentoResult = NIL , NIL ,::oWSsgrListaTipoRelacionamentoResult:Clone() )
	oClone:oWSsgrListaNacionalidadeResult :=  IIF(::oWSsgrListaNacionalidadeResult = NIL , NIL ,::oWSsgrListaNacionalidadeResult:Clone() )
	oClone:cdtcontato    := ::cdtcontato
	oClone:nsitcontato   := ::nsitcontato
	oClone:cobservacao   := ::cobservacao
	oClone:oWSsgrColetaEntregaAdicionaContatoResult :=  IIF(::oWSsgrColetaEntregaAdicionaContatoResult = NIL , NIL ,::oWSsgrColetaEntregaAdicionaContatoResult:Clone() )
	oClone:oWSsgrColetaEntregaListaObservacoesResult :=  IIF(::oWSsgrColetaEntregaListaObservacoesResult = NIL , NIL ,::oWSsgrColetaEntregaListaObservacoesResult:Clone() )
	oClone:oWSsgrColetaEntregaListaReservaContatoResult :=  IIF(::oWSsgrColetaEntregaListaReservaContatoResult = NIL , NIL ,::oWSsgrColetaEntregaListaReservaContatoResult:Clone() )
	oClone:oWSsgrColetaEntregaListaResult :=  IIF(::oWSsgrColetaEntregaListaResult = NIL , NIL ,::oWSsgrColetaEntregaListaResult:Clone() )
	oClone:oWSsgrListaTiposVeiculosResult :=  IIF(::oWSsgrListaTiposVeiculosResult = NIL , NIL ,::oWSsgrListaTiposVeiculosResult:Clone() )
	oClone:oWSsgrRetornaAtualizacoesEntregasResult :=  IIF(::oWSsgrRetornaAtualizacoesEntregasResult = NIL , NIL ,::oWSsgrRetornaAtualizacoesEntregasResult:Clone() )
	oClone:oWSsgrRetornaAtualizacoesEntregasPorDataResult :=  IIF(::oWSsgrRetornaAtualizacoesEntregasPorDataResult = NIL , NIL ,::oWSsgrRetornaAtualizacoesEntregasPorDataResult:Clone() )
	oClone:oWSsgrListaCoresResult :=  IIF(::oWSsgrListaCoresResult = NIL , NIL ,::oWSsgrListaCoresResult:Clone() )
	oClone:ldocViagem    := ::ldocViagem
	oClone:oWSsgrEdicaoDocumentoResult :=  IIF(::oWSsgrEdicaoDocumentoResult = NIL , NIL ,::oWSsgrEdicaoDocumentoResult:Clone() )
	oClone:oWSsgrListaTiposCarroceriaResult :=  IIF(::oWSsgrListaTiposCarroceriaResult = NIL , NIL ,::oWSsgrListaTiposCarroceriaResult:Clone() )
	oClone:oWSsgrListaTiposVeiculosCarroceriasResult :=  IIF(::oWSsgrListaTiposVeiculosCarroceriasResult = NIL , NIL ,::oWSsgrListaTiposVeiculosCarroceriasResult:Clone() )
	oClone:oWSsgrListaTiposAcessorioResult :=  IIF(::oWSsgrListaTiposAcessorioResult = NIL , NIL ,::oWSsgrListaTiposAcessorioResult:Clone() )
	oClone:ncdtpcar      := ::ncdtpcar
	oClone:oWSsgrListaTiposAcessorioVeiculosCarroceriasResult :=  IIF(::oWSsgrListaTiposAcessorioVeiculosCarroceriasResult = NIL , NIL ,::oWSsgrListaTiposAcessorioVeiculosCarroceriasResult:Clone() )
	oClone:oWSsgrListaTiposCombustivelResult :=  IIF(::oWSsgrListaTiposCombustivelResult = NIL , NIL ,::oWSsgrListaTiposCombustivelResult:Clone() )
	oClone:oWSsgrListaProfissaoResult :=  IIF(::oWSsgrListaProfissaoResult = NIL , NIL ,::oWSsgrListaProfissaoResult:Clone() )
	oClone:oWSsgrListaTiposEstadoCivilResult :=  IIF(::oWSsgrListaTiposEstadoCivilResult = NIL , NIL ,::oWSsgrListaTiposEstadoCivilResult:Clone() )
	oClone:oWSsgrListaTiposSituacaoResidenciaResult :=  IIF(::oWSsgrListaTiposSituacaoResidenciaResult = NIL , NIL ,::oWSsgrListaTiposSituacaoResidenciaResult:Clone() )
	oClone:oWSsgrListaTiposRelacionamentoResult :=  IIF(::oWSsgrListaTiposRelacionamentoResult = NIL , NIL ,::oWSsgrListaTiposRelacionamentoResult:Clone() )
	oClone:oWSsgrListaTiposOperacaoResult :=  IIF(::oWSsgrListaTiposOperacaoResult = NIL , NIL ,::oWSsgrListaTiposOperacaoResult:Clone() )
	oClone:oWSsgrListaTiposVinculoPFResult :=  IIF(::oWSsgrListaTiposVinculoPFResult = NIL , NIL ,::oWSsgrListaTiposVinculoPFResult:Clone() )
	oClone:oWSsgrListaTiposVinculoVeicResult :=  IIF(::oWSsgrListaTiposVinculoVeicResult = NIL , NIL ,::oWSsgrListaTiposVinculoVeicResult:Clone() )
	oClone:oWSsgrListaCamposOrdenacaoResult :=  IIF(::oWSsgrListaCamposOrdenacaoResult = NIL , NIL ,::oWSsgrListaCamposOrdenacaoResult:Clone() )
	oClone:oWSsgrListaTipoPessoaFisicaResult :=  IIF(::oWSsgrListaTipoPessoaFisicaResult = NIL , NIL ,::oWSsgrListaTipoPessoaFisicaResult:Clone() )
	oClone:oWSsgrListaEmpresasRastreamentoResult :=  IIF(::oWSsgrListaEmpresasRastreamentoResult = NIL , NIL ,::oWSsgrListaEmpresasRastreamentoResult:Clone() )
	oClone:oWSsgrListaUltimaAEVeiculoResult :=  IIF(::oWSsgrListaUltimaAEVeiculoResult = NIL , NIL ,::oWSsgrListaUltimaAEVeiculoResult:Clone() )
	oClone:oWSsgrListaUltimaAEControleCargaResult :=  IIF(::oWSsgrListaUltimaAEControleCargaResult = NIL , NIL ,::oWSsgrListaUltimaAEControleCargaResult:Clone() )
	oClone:oWSsgrRetornaPlacaVeiculoResult :=  IIF(::oWSsgrRetornaPlacaVeiculoResult = NIL , NIL ,::oWSsgrRetornaPlacaVeiculoResult:Clone() )
	oClone:oWSsgrRetornaAEResult :=  IIF(::oWSsgrRetornaAEResult = NIL , NIL ,::oWSsgrRetornaAEResult:Clone() )
	oClone:oWSsgrRetornaAEV2Result :=  IIF(::oWSsgrRetornaAEV2Result = NIL , NIL ,::oWSsgrRetornaAEV2Result:Clone() )
	oClone:oWSReferencias :=  IIF(::oWSReferencias = NIL , NIL ,::oWSReferencias:Clone() )
	oClone:oWSsgrAdicionaRefPessoaisResult :=  IIF(::oWSsgrAdicionaRefPessoaisResult = NIL , NIL ,::oWSsgrAdicionaRefPessoaisResult:Clone() )
	oClone:cfoto         := ::cfoto
	oClone:oWSsgrAtualizaFotoPFResult :=  IIF(::oWSsgrAtualizaFotoPFResult = NIL , NIL ,::oWSsgrAtualizaFotoPFResult:Clone() )
	oClone:oWSsgrRelColetaEntregaTempoRespostaOperadorResult :=  IIF(::oWSsgrRelColetaEntregaTempoRespostaOperadorResult = NIL , NIL ,::oWSsgrRelColetaEntregaTempoRespostaOperadorResult:Clone() )
	oClone:oWSsgrRelRotaClienteResult :=  IIF(::oWSsgrRelRotaClienteResult = NIL , NIL ,::oWSsgrRelRotaClienteResult:Clone() )
	oClone:oWSsgrRelPFClienteResult :=  IIF(::oWSsgrRelPFClienteResult = NIL , NIL ,::oWSsgrRelPFClienteResult:Clone() )
	oClone:ncdCarreta1   := ::ncdCarreta1
	oClone:oWSsgrRelHistViagemResult :=  IIF(::oWSsgrRelHistViagemResult = NIL , NIL ,::oWSsgrRelHistViagemResult:Clone() )
	oClone:oWSsgrRelInstRastreamentoResult :=  IIF(::oWSsgrRelInstRastreamentoResult = NIL , NIL ,::oWSsgrRelInstRastreamentoResult:Clone() )
	oClone:nstatus       := ::nstatus
	oClone:cordem        := ::cordem
	oClone:oWSsgrRelProgramacaoResult :=  IIF(::oWSsgrRelProgramacaoResult = NIL , NIL ,::oWSsgrRelProgramacaoResult:Clone() )
	oClone:ncdMot        := ::ncdMot
	oClone:ncdTpNConf    := ::ncdTpNConf
	oClone:oWSsgrRelNaoConformidadesResult :=  IIF(::oWSsgrRelNaoConformidadesResult = NIL , NIL ,::oWSsgrRelNaoConformidadesResult:Clone() )
	oClone:oWSsgrListaTipoNConfResult :=  IIF(::oWSsgrListaTipoNConfResult = NIL , NIL ,::oWSsgrListaTipoNConfResult:Clone() )
	oClone:lTrechos      := ::lTrechos
	oClone:lRotaTrechoPonto := ::lRotaTrechoPonto
	oClone:oWSsgrRelRotasCliResult :=  IIF(::oWSsgrRelRotasCliResult = NIL , NIL ,::oWSsgrRelRotasCliResult:Clone() )
	oClone:oWSsgrSituacaoViagemResult :=  IIF(::oWSsgrSituacaoViagemResult = NIL , NIL ,::oWSsgrSituacaoViagemResult:Clone() )
	oClone:oWSsgrRelSugestoesReclamacoesResult :=  IIF(::oWSsgrRelSugestoesReclamacoesResult = NIL , NIL ,::oWSsgrRelSugestoesReclamacoesResult:Clone() )
	oClone:oWSsgrRelDesempenhoViagemResult :=  IIF(::oWSsgrRelDesempenhoViagemResult = NIL , NIL ,::oWSsgrRelDesempenhoViagemResult:Clone() )
	oClone:oWSsgrRelColetaseEntregasResult :=  IIF(::oWSsgrRelColetaseEntregasResult = NIL , NIL ,::oWSsgrRelColetaseEntregasResult:Clone() )
	oClone:nnrAE         := ::nnrAE
	oClone:ncdCidadeOrigem := ::ncdCidadeOrigem
	oClone:ncdCidadeDestino := ::ncdCidadeDestino
	oClone:ncdMot1       := ::ncdMot1
	oClone:ncdCavalo     := ::ncdCavalo
	oClone:ncdCarreta2   := ::ncdCarreta2
	oClone:lflAndamento  := ::lflAndamento
	oClone:lflAguardandoIni := ::lflAguardandoIni
	oClone:lflConcluida  := ::lflConcluida
	oClone:lflCancelada  := ::lflCancelada
	oClone:cdtPrevInicio := ::cdtPrevInicio
	oClone:oWSsgrRelRelacaoAutorizacaoEmbarqueV2Result :=  IIF(::oWSsgrRelRelacaoAutorizacaoEmbarqueV2Result = NIL , NIL ,::oWSsgrRelRelacaoAutorizacaoEmbarqueV2Result:Clone() )
	oClone:ccampoOrdem   := ::ccampoOrdem
	oClone:oWSsgrRelRelacaoAutorizacaoEmbarqueOrdenacaoResult :=  IIF(::oWSsgrRelRelacaoAutorizacaoEmbarqueOrdenacaoResult = NIL , NIL ,::oWSsgrRelRelacaoAutorizacaoEmbarqueOrdenacaoResult:Clone() )
	oClone:oWSsgrRelRelacaoAutorizacaoEmbarqueResult :=  IIF(::oWSsgrRelRelacaoAutorizacaoEmbarqueResult = NIL , NIL ,::oWSsgrRelRelacaoAutorizacaoEmbarqueResult:Clone() )
	oClone:cdtDocMOOP    := ::cdtDocMOOP
	oClone:nnumDpProfissao := ::nnumDpProfissao
	oClone:nnumDpEstCivil := ::nnumDpEstCivil
	oClone:nnumDpSitResidencia := ::nnumDpSitResidencia
	oClone:nnumDpNrAno   := ::nnumDpNrAno
	oClone:nnumDpNrMeses := ::nnumDpNrMeses
	oClone:nnumDpNaturalidade := ::nnumDpNaturalidade
	oClone:cstrDpPai     := ::cstrDpPai
	oClone:cstrDpMae     := ::cstrDpMae
	oClone:cstrDpConjuge := ::cstrDpConjuge
	oClone:cstrDpSexo    := ::cstrDpSexo
	oClone:cstrEndRua    := ::cstrEndRua
	oClone:cstrEndBairro := ::cstrEndBairro
	oClone:cstrEndNumero := ::cstrEndNumero
	oClone:cstrEndComplemento := ::cstrEndComplemento
	oClone:cstrEndCEP    := ::cstrEndCEP
	oClone:cstrEndEmail  := ::cstrEndEmail
	oClone:cstrTipoPF    := ::cstrTipoPF
	oClone:oWSsgrGerarPessoaFisicaResult :=  IIF(::oWSsgrGerarPessoaFisicaResult = NIL , NIL ,::oWSsgrGerarPessoaFisicaResult:Clone() )
	oClone:cnrMatriculaCliente := ::cnrMatriculaCliente
	oClone:cdtContratacaoCliente := ::cdtContratacaoCliente
	oClone:cdtVctoAso    := ::cdtVctoAso
	oClone:cdtVctoRec    := ::cdtVctoRec
	oClone:cdtVctoPsi    := ::cdtVctoPsi
	oClone:oWSsgrGerarPessoaFisicaV2Result :=  IIF(::oWSsgrGerarPessoaFisicaV2Result = NIL , NIL ,::oWSsgrGerarPessoaFisicaV2Result:Clone() )
	oClone:cstrDpApelido := ::cstrDpApelido
	oClone:oWSsgrGerarPessoaFisicaV3Result :=  IIF(::oWSsgrGerarPessoaFisicaV3Result = NIL , NIL ,::oWSsgrGerarPessoaFisicaV3Result:Clone() )
	oClone:cstrEndDDD1   := ::cstrEndDDD1
	oClone:cstrEndDDD2   := ::cstrEndDDD2
	oClone:cstrEndDDDFax := ::cstrEndDDDFax
	oClone:oWSsgrGerarPessoaFisicaV4Result :=  IIF(::oWSsgrGerarPessoaFisicaV4Result = NIL , NIL ,::oWSsgrGerarPessoaFisicaV4Result:Clone() )
	oClone:oWSsgrGerarVeiculoResult :=  IIF(::oWSsgrGerarVeiculoResult = NIL , NIL ,::oWSsgrGerarVeiculoResult:Clone() )
	oClone:oWSsgrGerarVeiculoV2Result :=  IIF(::oWSsgrGerarVeiculoV2Result = NIL , NIL ,::oWSsgrGerarVeiculoV2Result:Clone() )
	oClone:oWSsgrGerarVeiculoV3Result :=  IIF(::oWSsgrGerarVeiculoV3Result = NIL , NIL ,::oWSsgrGerarVeiculoV3Result:Clone() )
	oClone:oWSsgrGerarVeiculoV4Result :=  IIF(::oWSsgrGerarVeiculoV4Result = NIL , NIL ,::oWSsgrGerarVeiculoV4Result:Clone() )
	oClone:oWSsgrAdicionarVeiculoRapidoResult :=  IIF(::oWSsgrAdicionarVeiculoRapidoResult = NIL , NIL ,::oWSsgrAdicionarVeiculoRapidoResult:Clone() )
	oClone:cflTipo       := ::cflTipo
	oClone:cnrPlacanrDocMotorista := ::cnrPlacanrDocMotorista
	oClone:oWSsgrAtualizarOperacaoVeiculoMotoristaResult :=  IIF(::oWSsgrAtualizarOperacaoVeiculoMotoristaResult = NIL , NIL ,::oWSsgrAtualizarOperacaoVeiculoMotoristaResult:Clone() )
	oClone:ncdunidaderesp := ::ncdunidaderesp
	oClone:oWSsgrAtualizarUnidadeRespVeiculoMotoristaResult :=  IIF(::oWSsgrAtualizarUnidadeRespVeiculoMotoristaResult = NIL , NIL ,::oWSsgrAtualizarUnidadeRespVeiculoMotoristaResult:Clone() )
Return oClone

// WSDL Method sgrAdicionarVeiculoRapidoComp of Service WSsgrOpentech

WSMETHOD sgrAdicionarVeiculoRapidoComp WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpVeic,ncdCor,nnrAnoFab,ncdTipoCar,ncdCidLicencia,cnrPlaca,ncdEmpRastrea,ccdEnderRastr,cnrFrota,oWSacessorios WSRECEIVE oWSsgrAdicionarVeiculoRapidoCompResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionarVeiculoRapidoComp xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionarVeiculoRapidoComp>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionarVeiculoRapidoComp",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionarVeiculoRapidoCompResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONARVEICULORAPIDOCOMPRESPONSE:_SGRADICIONARVEICULORAPIDOCOMPRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionarVeiculoRapidoCompV2 of Service WSsgrOpentech

WSMETHOD sgrAdicionarVeiculoRapidoCompV2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpVeic,ncdCor,nnrAnoFab,ncdTipoCar,ncdCidLicencia,cnrPlaca,ncdEmpRastrea,ccdEnderRastr,cnrFrota,cflVinculo,oWSacessorios WSRECEIVE oWSsgrAdicionarVeiculoRapidoCompV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionarVeiculoRapidoCompV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionarVeiculoRapidoCompV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionarVeiculoRapidoCompV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionarVeiculoRapidoCompV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONARVEICULORAPIDOCOMPV2RESPONSE:_SGRADICIONARVEICULORAPIDOCOMPV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionarVeiculoRapidoCompV3 of Service WSsgrOpentech

WSMETHOD sgrAdicionarVeiculoRapidoCompV3 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpVeic,ncdCor,nnrAnoFab,ncdTipoCar,ncdCidLicencia,cnrPlaca,ncdEmpRastrea,ccdEnderRastr,ncdEmpRastrea2,ccdEnderRastr2,cnrFrota,cflVinculo,oWSacessorios WSRECEIVE oWSsgrAdicionarVeiculoRapidoCompV3Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionarVeiculoRapidoCompV3 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea2", ::ncdEmpRastrea2, ncdEmpRastrea2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr2", ::ccdEnderRastr2, ccdEnderRastr2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionarVeiculoRapidoCompV3>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionarVeiculoRapidoCompV3",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionarVeiculoRapidoCompV3Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONARVEICULORAPIDOCOMPV3RESPONSE:_SGRADICIONARVEICULORAPIDOCOMPV3RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionarVeiculoRapidoCompV4 of Service WSsgrOpentech

WSMETHOD sgrAdicionarVeiculoRapidoCompV4 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpVeic,ncdCor,nnrAnoFab,ncdTipoCar,ncdCidLicencia,cnrPlaca,ncdEmpRastrea,ccdEnderRastr,ncdEmpRastrea2,ccdEnderRastr2,cnrFrota,cflVinculo,nvlCapPallets,nvlTara,nvlCapVol,nvlCapPeso,oWSacessorios WSRECEIVE oWSsgrAdicionarVeiculoRapidoCompV4Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionarVeiculoRapidoCompV4 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea2", ::ncdEmpRastrea2, ncdEmpRastrea2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr2", ::ccdEnderRastr2, ccdEnderRastr2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPallets", ::nvlCapPallets, nvlCapPallets , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlTara", ::nvlTara, nvlTara , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapVol", ::nvlCapVol, nvlCapVol , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPeso", ::nvlCapPeso, nvlCapPeso , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionarVeiculoRapidoCompV4>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionarVeiculoRapidoCompV4",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionarVeiculoRapidoCompV4Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONARVEICULORAPIDOCOMPV4RESPONSE:_SGRADICIONARVEICULORAPIDOCOMPV4RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaDireitosAcesso of Service WSsgrOpentech

WSMETHOD sgrListaDireitosAcesso WSSEND cchaveacesso,ccdsistema WSRECEIVE oWSsgrListaDireitosAcessoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaDireitosAcesso xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdsistema", ::ccdsistema, ccdsistema , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaDireitosAcesso>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaDireitosAcesso",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaDireitosAcessoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTADIREITOSACESSORESPONSE:_SGRLISTADIREITOSACESSORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrValidaAcesso of Service WSsgrOpentech

WSMETHOD sgrValidaAcesso WSSEND cchaveacesso,ccodigoAPL WSRECEIVE oWSsgrValidaAcessoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrValidaAcesso xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("codigoAPL", ::ccodigoAPL, ccodigoAPL , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrValidaAcesso>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrValidaAcesso",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrValidaAcessoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRVALIDAACESSORESPONSE:_SGRVALIDAACESSORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTipoDocumento of Service WSsgrOpentech

WSMETHOD sgrListaTipoDocumento WSSEND cchaveacesso WSRECEIVE oWSsgrListaTipoDocumentoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTipoDocumento xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTipoDocumento>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTipoDocumento",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTipoDocumentoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPODOCUMENTORESPONSE:_SGRLISTATIPODOCUMENTORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaPosEntrega of Service WSsgrOpentech

WSMETHOD sgrRetornaPosEntrega WSSEND cchaveacesso,nAE,cnrDocumento,cnrCNPJ,ncdCli,cnrContCarga WSRECEIVE oWSsgrRetornaPosEntregaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaPosEntrega xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AE", ::nAE, nAE , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrDocumento", ::cnrDocumento, cnrDocumento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCNPJ", ::cnrCNPJ, cnrCNPJ , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCli", ::ncdCli, ncdCli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrContCarga", ::cnrContCarga, cnrContCarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaPosEntrega>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaPosEntrega",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaPosEntregaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAPOSENTREGARESPONSE:_SGRRETORNAPOSENTREGARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelPosVeic of Service WSsgrOpentech

WSMETHOD sgrRelPosVeic WSSEND cchaveacesso,ncdpas,ncdcliente,lCidade,lPtoApoio,lPtoRef,cControleCarga,oWSCavalo,oWSCarreta1,oWSFrota WSRECEIVE oWSsgrRelPosVeicResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelPosVeic xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Cidade", ::lCidade, lCidade , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoApoio", ::lPtoApoio, lPtoApoio , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoRef", ::lPtoRef, lPtoRef , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ControleCarga", ::cControleCarga, cControleCarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Cavalo", ::oWSCavalo, oWSCavalo , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Carreta1", ::oWSCarreta1, oWSCarreta1 , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Frota", ::oWSFrota, oWSFrota , "ArrayOfString", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelPosVeic>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelPosVeic",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelPosVeicResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELPOSVEICRESPONSE:_SGRRELPOSVEICRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelPosicaoVeiculo of Service WSsgrOpentech

WSMETHOD sgrRelPosicaoVeiculo WSSEND cchaveacesso,ncdpas,ncdcliente,lCidade,lPtoApoio,lPtoRef,cControleCarga,oWSCavalo,oWSCarreta,oWSFrota,ncdtransp WSRECEIVE oWSsgrRelPosicaoVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelPosicaoVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Cidade", ::lCidade, lCidade , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoApoio", ::lPtoApoio, lPtoApoio , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoRef", ::lPtoRef, lPtoRef , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ControleCarga", ::cControleCarga, cControleCarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Cavalo", ::oWSCavalo, oWSCavalo , "ArrayOfSgrVeiculo", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Carreta", ::oWSCarreta, oWSCarreta , "ArrayOfSgrVeiculo", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Frota", ::oWSFrota, oWSFrota , "ArrayOfString", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelPosicaoVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelPosicaoVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelPosicaoVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELPOSICAOVEICULORESPONSE:_SGRRELPOSICAOVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelPosicaoVeiculoV2 of Service WSsgrOpentech

WSMETHOD sgrRelPosicaoVeiculoV2 WSSEND cchaveacesso,ncdpas,ncdcliente,lCidade,lPtoApoio,lPtoRef,cControleCarga,oWSCavalo,oWSCarreta,oWSFrota,ncdtransp,cdtInicial,cdtFinal WSRECEIVE oWSsgrRelPosicaoVeiculoV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelPosicaoVeiculoV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Cidade", ::lCidade, lCidade , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoApoio", ::lPtoApoio, lPtoApoio , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoRef", ::lPtoRef, lPtoRef , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ControleCarga", ::cControleCarga, cControleCarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Cavalo", ::oWSCavalo, oWSCavalo , "ArrayOfSgrVeiculo", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Carreta", ::oWSCarreta, oWSCarreta , "ArrayOfSgrVeiculo", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Frota", ::oWSFrota, oWSFrota , "ArrayOfString", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtInicial", ::cdtInicial, cdtInicial , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtFinal", ::cdtFinal, cdtFinal , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelPosicaoVeiculoV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelPosicaoVeiculoV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelPosicaoVeiculoV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELPOSICAOVEICULOV2RESPONSE:_SGRRELPOSICAOVEICULOV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelColetaEntregaAlertasTemperatura of Service WSsgrOpentech

WSMETHOD sgrRelColetaEntregaAlertasTemperatura WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicial,cdtfinal,ncdtransp WSRECEIVE oWSsgrRelColetaEntregaAlertasTemperaturaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelColetaEntregaAlertasTemperatura xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicial", ::cdtinicial, cdtinicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfinal", ::cdtfinal, cdtfinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelColetaEntregaAlertasTemperatura>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelColetaEntregaAlertasTemperatura",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelColetaEntregaAlertasTemperaturaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELCOLETAENTREGAALERTASTEMPERATURARESPONSE:_SGRRELCOLETAENTREGAALERTASTEMPERATURARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelColetaEntregaDistanciaPercorrida of Service WSsgrOpentech

WSMETHOD sgrRelColetaEntregaDistanciaPercorrida WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicial,cdtfinal,ncdtransp,ncdpaisorigemveic,cnrplaca,nvisLojas,cnrfrota WSRECEIVE oWSsgrRelColetaEntregaDistanciaPercorridaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelColetaEntregaDistanciaPercorrida xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicial", ::cdtinicial, cdtinicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfinal", ::cdtfinal, cdtfinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemveic", ::ncdpaisorigemveic, ncdpaisorigemveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("visLojas", ::nvisLojas, nvisLojas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelColetaEntregaDistanciaPercorrida>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelColetaEntregaDistanciaPercorrida",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelColetaEntregaDistanciaPercorridaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELCOLETAENTREGADISTANCIAPERCORRIDARESPONSE:_SGRRELCOLETAENTREGADISTANCIAPERCORRIDARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelColetaEntregaListaEntregas of Service WSsgrOpentech

WSMETHOD sgrRelColetaEntregaListaEntregas WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicial,cdtfinal,ncdtransp,ncdpaisorigemveic,cnrplaca,ctiporelatorio,ncddest,cnrfrota WSRECEIVE oWSsgrRelColetaEntregaListaEntregasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelColetaEntregaListaEntregas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicial", ::cdtinicial, cdtinicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfinal", ::cdtfinal, cdtfinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemveic", ::ncdpaisorigemveic, ncdpaisorigemveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tiporelatorio", ::ctiporelatorio, ctiporelatorio , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cddest", ::ncddest, ncddest , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelColetaEntregaListaEntregas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelColetaEntregaListaEntregas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelColetaEntregaListaEntregasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELCOLETAENTREGALISTAENTREGASRESPONSE:_SGRRELCOLETAENTREGALISTAENTREGASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelColetaEntregaHistoricoTemperaturas of Service WSsgrOpentech

WSMETHOD sgrRelColetaEntregaHistoricoTemperaturas WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicial,cdtfinal,ncdpaisorigemveic,cnrplaca WSRECEIVE oWSsgrRelColetaEntregaHistoricoTemperaturasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelColetaEntregaHistoricoTemperaturas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicial", ::cdtinicial, cdtinicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfinal", ::cdtfinal, cdtfinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemveic", ::ncdpaisorigemveic, ncdpaisorigemveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelColetaEntregaHistoricoTemperaturas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelColetaEntregaHistoricoTemperaturas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelColetaEntregaHistoricoTemperaturasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELCOLETAENTREGAHISTORICOTEMPERATURASRESPONSE:_SGRRELCOLETAENTREGAHISTORICOTEMPERATURASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelColetaEntregaTemperaturas of Service WSsgrOpentech

WSMETHOD sgrRelColetaEntregaTemperaturas WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicial,cdtfinal,ncdtransp WSRECEIVE oWSsgrRelColetaEntregaTemperaturasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelColetaEntregaTemperaturas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicial", ::cdtinicial, cdtinicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfinal", ::cdtfinal, cdtfinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelColetaEntregaTemperaturas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelColetaEntregaTemperaturas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelColetaEntregaTemperaturasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELCOLETAENTREGATEMPERATURASRESPONSE:_SGRRELCOLETAENTREGATEMPERATURASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionarPessoaFisicaRapido of Service WSsgrOpentech

WSMETHOD sgrAdicionarPessoaFisicaRapido WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,nnumDocOrgExp,nnumDocUF,cstrDocVinculo,cdtDocEmissao,cdtDocEmissaoCNH,cdtDocVencCNH,cdtDocVencMOOP,cstrDocCPF,cstrDocRG,cstrDocNrCNH,cstrDocCategoria,cstrDocNrRegistro,cdtDpNascimento,nnumDpNacionalidade,cstrDpNome,nnumEndCidade,cstrEndFone1,cstrEndFone2,cstrEndFax WSRECEIVE oWSsgrAdicionarPessoaFisicaRapidoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionarPessoaFisicaRapido xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocOrgExp", ::nnumDocOrgExp, nnumDocOrgExp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocUF", ::nnumDocUF, nnumDocUF , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocVinculo", ::cstrDocVinculo, cstrDocVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissao", ::cdtDocEmissao, cdtDocEmissao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissaoCNH", ::cdtDocEmissaoCNH, cdtDocEmissaoCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencCNH", ::cdtDocVencCNH, cdtDocVencCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencMOOP", ::cdtDocVencMOOP, cdtDocVencMOOP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCPF", ::cstrDocCPF, cstrDocCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocRG", ::cstrDocRG, cstrDocRG , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrCNH", ::cstrDocNrCNH, cstrDocNrCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCategoria", ::cstrDocCategoria, cstrDocCategoria , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrRegistro", ::cstrDocNrRegistro, cstrDocNrRegistro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDpNascimento", ::cdtDpNascimento, cdtDpNascimento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNacionalidade", ::nnumDpNacionalidade, nnumDpNacionalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpNome", ::cstrDpNome, cstrDpNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numEndCidade", ::nnumEndCidade, nnumEndCidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone1", ::cstrEndFone1, cstrEndFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone2", ::cstrEndFone2, cstrEndFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFax", ::cstrEndFax, cstrEndFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionarPessoaFisicaRapido>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionarPessoaFisicaRapido",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionarPessoaFisicaRapidoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONARPESSOAFISICARAPIDORESPONSE:_SGRADICIONARPESSOAFISICARAPIDORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionarPessoaFisicaRapidoV2 of Service WSsgrOpentech

WSMETHOD sgrAdicionarPessoaFisicaRapidoV2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,nnumDocOrgExp,nnumDocUF,cstrDocVinculo,cdtDocEmissao,cdtDocEmissaoCNH,cdtDocVencCNH,cdtDocVencMOOP,cstrDocCPF,cstrDocRG,cstrDocNrCNH,cstrDocCategoria,cstrDocNrRegistro,cdtDpNascimento,nnumDpNacionalidade,cstrDpNome,nnumEndCidade,cstrEndFone1,cstrEndFone2,cstrEndFax,ncdEntidadeMOPP,cnrMOPP,cdtContratacao,cnrMatricula WSRECEIVE oWSsgrAdicionarPessoaFisicaRapidoV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionarPessoaFisicaRapidoV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocOrgExp", ::nnumDocOrgExp, nnumDocOrgExp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocUF", ::nnumDocUF, nnumDocUF , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocVinculo", ::cstrDocVinculo, cstrDocVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissao", ::cdtDocEmissao, cdtDocEmissao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissaoCNH", ::cdtDocEmissaoCNH, cdtDocEmissaoCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencCNH", ::cdtDocVencCNH, cdtDocVencCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencMOOP", ::cdtDocVencMOOP, cdtDocVencMOOP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCPF", ::cstrDocCPF, cstrDocCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocRG", ::cstrDocRG, cstrDocRG , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrCNH", ::cstrDocNrCNH, cstrDocNrCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCategoria", ::cstrDocCategoria, cstrDocCategoria , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrRegistro", ::cstrDocNrRegistro, cstrDocNrRegistro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDpNascimento", ::cdtDpNascimento, cdtDpNascimento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNacionalidade", ::nnumDpNacionalidade, nnumDpNacionalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpNome", ::cstrDpNome, cstrDpNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numEndCidade", ::nnumEndCidade, nnumEndCidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone1", ::cstrEndFone1, cstrEndFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone2", ::cstrEndFone2, cstrEndFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFax", ::cstrEndFax, cstrEndFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEntidadeMOPP", ::ncdEntidadeMOPP, ncdEntidadeMOPP , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMOPP", ::cnrMOPP, cnrMOPP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtContratacao", ::cdtContratacao, cdtContratacao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMatricula", ::cnrMatricula, cnrMatricula , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionarPessoaFisicaRapidoV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionarPessoaFisicaRapidoV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionarPessoaFisicaRapidoV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONARPESSOAFISICARAPIDOV2RESPONSE:_SGRADICIONARPESSOAFISICARAPIDOV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionarPessoaFisicaRapidoV3 of Service WSsgrOpentech

WSMETHOD sgrAdicionarPessoaFisicaRapidoV3 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,nnumDocOrgExp,nnumDocUF,cstrDocVinculo,cdtDocEmissao,cdtDocEmissaoCNH,cdtDocVencCNH,cdtDocVencMOOP,cstrDocCPF,cstrDocRG,cstrDocNrCNH,cstrDocCategoria,cstrDocNrRegistro,cdtDpNascimento,nnumDpNacionalidade,cstrDpNome,nnumEndCidade,cstrEndFone1,cstrEndFone2,cstrEndFax,ncdEntidadeMOPP,cnrMOPP,cdtContratacao,cnrMatricula,cDDD1,cDDD2,cDDDFax WSRECEIVE oWSsgrAdicionarPessoaFisicaRapidoV3Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionarPessoaFisicaRapidoV3 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocOrgExp", ::nnumDocOrgExp, nnumDocOrgExp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocUF", ::nnumDocUF, nnumDocUF , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocVinculo", ::cstrDocVinculo, cstrDocVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissao", ::cdtDocEmissao, cdtDocEmissao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissaoCNH", ::cdtDocEmissaoCNH, cdtDocEmissaoCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencCNH", ::cdtDocVencCNH, cdtDocVencCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencMOOP", ::cdtDocVencMOOP, cdtDocVencMOOP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCPF", ::cstrDocCPF, cstrDocCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocRG", ::cstrDocRG, cstrDocRG , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrCNH", ::cstrDocNrCNH, cstrDocNrCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCategoria", ::cstrDocCategoria, cstrDocCategoria , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrRegistro", ::cstrDocNrRegistro, cstrDocNrRegistro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDpNascimento", ::cdtDpNascimento, cdtDpNascimento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNacionalidade", ::nnumDpNacionalidade, nnumDpNacionalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpNome", ::cstrDpNome, cstrDpNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numEndCidade", ::nnumEndCidade, nnumEndCidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone1", ::cstrEndFone1, cstrEndFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone2", ::cstrEndFone2, cstrEndFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFax", ::cstrEndFax, cstrEndFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEntidadeMOPP", ::ncdEntidadeMOPP, ncdEntidadeMOPP , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMOPP", ::cnrMOPP, cnrMOPP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtContratacao", ::cdtContratacao, cdtContratacao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMatricula", ::cnrMatricula, cnrMatricula , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DDD1", ::cDDD1, cDDD1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DDD2", ::cDDD2, cDDD2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DDDFax", ::cDDDFax, cDDDFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionarPessoaFisicaRapidoV3>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionarPessoaFisicaRapidoV3",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionarPessoaFisicaRapidoV3Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONARPESSOAFISICARAPIDOV3RESPONSE:_SGRADICIONARPESSOAFISICARAPIDOV3RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrVerificaViagemVeiculo of Service WSsgrOpentech

WSMETHOD sgrVerificaViagemVeiculo WSSEND cchaveacesso,cnrplaca WSRECEIVE oWSsgrVerificaViagemVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrVerificaViagemVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrVerificaViagemVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrVerificaViagemVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrVerificaViagemVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRVERIFICAVIAGEMVEICULORESPONSE:_SGRVERIFICAVIAGEMVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrConsultaCodigoVeiculo of Service WSsgrOpentech

WSMETHOD sgrConsultaCodigoVeiculo WSSEND cchaveacesso,cnrPlaca,ncdPaisOrigem WSRECEIVE oWSsgrConsultaCodigoVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrConsultaCodigoVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisOrigem", ::ncdPaisOrigem, ncdPaisOrigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrConsultaCodigoVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrConsultaCodigoVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrConsultaCodigoVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCONSULTACODIGOVEICULORESPONSE:_SGRCONSULTACODIGOVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrConsultaGoogleMaps of Service WSsgrOpentech

WSMETHOD sgrConsultaGoogleMaps WSSEND cchaveacesso,ncdCli,cendereco WSRECEIVE oWSsgrConsultaGoogleMapsResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrConsultaGoogleMaps xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCli", ::ncdCli, ncdCli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("endereco", ::cendereco, cendereco , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrConsultaGoogleMaps>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrConsultaGoogleMaps",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrConsultaGoogleMapsResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCONSULTAGOOGLEMAPSRESPONSE:_SGRCONSULTAGOOGLEMAPSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrNovaEntregaProduto of Service WSsgrOpentech

WSMETHOD sgrNovaEntregaProduto WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,oWSdocumentos WSRECEIVE oWSsgrNovaEntregaProdutoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrNovaEntregaProduto xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProduto", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrNovaEntregaProduto>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrNovaEntregaProduto",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrNovaEntregaProdutoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRNOVAENTREGAPRODUTORESPONSE:_SGRNOVAENTREGAPRODUTORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrNovaEntregaProdutoV2 of Service WSsgrOpentech

WSMETHOD sgrNovaEntregaProdutoV2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,oWSdocumentos WSRECEIVE oWSsgrNovaEntregaProdutoV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrNovaEntregaProdutoV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutosSeq", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrNovaEntregaProdutoV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrNovaEntregaProdutoV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrNovaEntregaProdutoV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRNOVAENTREGAPRODUTOV2RESPONSE:_SGRNOVAENTREGAPRODUTOV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrNovaEntregaProdutoV3 of Service WSsgrOpentech

WSMETHOD sgrNovaEntregaProdutoV3 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,oWSdocumentos WSRECEIVE oWSsgrNovaEntregaProdutoV3Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrNovaEntregaProdutoV3 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutosSeqV2", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrNovaEntregaProdutoV3>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrNovaEntregaProdutoV3",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrNovaEntregaProdutoV3Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRNOVAENTREGAPRODUTOV3RESPONSE:_SGRNOVAENTREGAPRODUTOV3RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrIncluirDocumentoAE of Service WSsgrOpentech

WSMETHOD sgrIncluirDocumentoAE WSSEND cchaveacesso,ncdpas,ncdclienteopentech,ncdviagem,oWSdocumentos WSRECEIVE oWSsgrIncluirDocumentoAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrIncluirDocumentoAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdclienteopentech", ::ncdclienteopentech, ncdclienteopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoAE", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrIncluirDocumentoAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrIncluirDocumentoAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrIncluirDocumentoAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRINCLUIRDOCUMENTOAERESPONSE:_SGRINCLUIRDOCUMENTOAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrIniciarViagem of Service WSsgrOpentech

WSMETHOD sgrIniciarViagem WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem WSRECEIVE oWSsgrIniciarViagemResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrIniciarViagem xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrIniciarViagem>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrIniciarViagem",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrIniciarViagemResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRINICIARVIAGEMRESPONSE:_SGRINICIARVIAGEMRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrFinalizarViagem of Service WSsgrOpentech

WSMETHOD sgrFinalizarViagem WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem WSRECEIVE oWSsgrFinalizarViagemResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrFinalizarViagem xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrFinalizarViagem>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrFinalizarViagem",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrFinalizarViagemResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRFINALIZARVIAGEMRESPONSE:_SGRFINALIZARVIAGEMRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrCancelarViagem of Service WSsgrOpentech

WSMETHOD sgrCancelarViagem WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,nflencerramonitoracao,cdsjustificativa WSRECEIVE oWSsgrCancelarViagemResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrCancelarViagem xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flencerramonitoracao", ::nflencerramonitoracao, nflencerramonitoracao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsjustificativa", ::cdsjustificativa, cdsjustificativa , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrCancelarViagem>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrCancelarViagem",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrCancelarViagemResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCANCELARVIAGEMRESPONSE:_SGRCANCELARVIAGEMRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAlteraProdutoAe of Service WSsgrOpentech

WSMETHOD sgrAlteraProdutoAe WSSEND ncdDoc,ncdViag,caProdVal,cchaveacesso,ncdOp,ncdpas,ncdCli,caProdValDoc WSRECEIVE oWSsgrAlteraProdutoAeResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAlteraProdutoAe xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("cdDoc", ::ncdDoc, ncdDoc , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("aProdVal", ::caProdVal, caProdVal , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOp", ::ncdOp, ncdOp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCli", ::ncdCli, ncdCli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("aProdValDoc", ::caProdValDoc, caProdValDoc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAlteraProdutoAe>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAlteraProdutoAe",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAlteraProdutoAeResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRALTERAPRODUTOAERESPONSE:_SGRALTERAPRODUTOAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrCancelarEntrega of Service WSsgrOpentech

WSMETHOD sgrCancelarEntrega WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,cnrdoc,cnrcnpjcpf,ncdprod WSRECEIVE oWSsgrCancelarEntregaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrCancelarEntrega xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdoc", ::cnrdoc, cnrdoc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcnpjcpf", ::cnrcnpjcpf, cnrcnpjcpf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdprod", ::ncdprod, ncdprod , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrCancelarEntrega>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrCancelarEntrega",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrCancelarEntregaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCANCELARENTREGARESPONSE:_SGRCANCELARENTREGARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTPOperacao of Service WSsgrOpentech

WSMETHOD sgrListaTPOperacao WSSEND cchaveacesso,ncdcli WSRECEIVE oWSsgrListaTPOperacaoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTPOperacao xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcli", ::ncdcli, ncdcli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTPOperacao>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTPOperacao",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTPOperacaoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATPOPERACAORESPONSE:_SGRLISTATPOPERACAORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaModelosGeral of Service WSsgrOpentech

WSMETHOD sgrListaModelosGeral WSSEND cchaveacesso WSRECEIVE oWSsgrListaModelosGeralResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaModelosGeral xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaModelosGeral>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaModelosGeral",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaModelosGeralResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAMODELOSGERALRESPONSE:_SGRLISTAMODELOSGERALRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaPontosApoioCliente of Service WSsgrOpentech

WSMETHOD sgrListaPontosApoioCliente WSSEND cchaveacesso,ncdcli WSRECEIVE oWSsgrListaPontosApoioClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaPontosApoioCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcli", ::ncdcli, ncdcli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaPontosApoioCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaPontosApoioCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaPontosApoioClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAPONTOSAPOIOCLIENTERESPONSE:_SGRLISTAPONTOSAPOIOCLIENTERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaVeicViagAtraso of Service WSsgrOpentech

WSMETHOD sgrListaVeicViagAtraso WSSEND cchaveacesso,ncdcli,cdtIni,cdtFim,ncdTransp,ncdCidOrig,ncdCidDestDocumento WSRECEIVE oWSsgrListaVeicViagAtrasoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaVeicViagAtraso xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcli", ::ncdcli, ncdcli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtIni", ::cdtIni, cdtIni , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtFim", ::cdtFim, cdtFim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTransp", ::ncdTransp, ncdTransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidOrig", ::ncdCidOrig, ncdCidOrig , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidDestDocumento", ::ncdCidDestDocumento, ncdCidDestDocumento , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaVeicViagAtraso>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaVeicViagAtraso",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaVeicViagAtrasoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAVEICVIAGATRASORESPONSE:_SGRLISTAVEICVIAGATRASORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaAtualizacoes of Service WSsgrOpentech

WSMETHOD sgrListaAtualizacoes WSSEND cchaveacesso,cdtBase WSRECEIVE oWSsgrListaAtualizacoesResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaAtualizacoes xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtBase", ::cdtBase, cdtBase , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaAtualizacoes>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaAtualizacoes",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaAtualizacoesResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAATUALIZACOESRESPONSE:_SGRLISTAATUALIZACOESRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarAEv2 of Service WSsgrOpentech

WSMETHOD sgrGerarAEv2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigemcavalo,cnrplacacavalo,ncdpaisorigemcarreta1,cnrplacacarreta1,ncdpaisorigemcarreta2,cnrplacacarreta2,ncdpaisorigemmot1,cnrdocmotorista1,ncdpaisorigemmot2,cnrdocmotorista2,cnomemot1,cnomemot2,ccdvincmot1,ccdvincmot2,cdtprevini,cdtprevfim,crastreadorcavalo,ncdemprastrcavalo,crastreadorcarreta1,ncdemprastrcarreta1,ncdcidorigem,ncdciddestino,ncdrota,nvlcarga,ncdtransp,cnrfonecel,ncdtipooperacao,ncdembarcador,cnrcontrolecarga,cnrfrota,oWSprodutos,oWSdocumentos,oWSparadas,oWSsensorestemperatura WSRECEIVE oWSsgrGerarAEv2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarAEv2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcavalo", ::ncdpaisorigemcavalo, ncdpaisorigemcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavalo", ::cnrplacacavalo, cnrplacacavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta1", ::ncdpaisorigemcarreta1, ncdpaisorigemcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta1", ::cnrplacacarreta1, cnrplacacarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta2", ::ncdpaisorigemcarreta2, ncdpaisorigemcarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta2", ::cnrplacacarreta2, cnrplacacarreta2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot1", ::ncdpaisorigemmot1, ncdpaisorigemmot1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista1", ::cnrdocmotorista1, cnrdocmotorista1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot2", ::ncdpaisorigemmot2, ncdpaisorigemmot2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista2", ::cnrdocmotorista2, cnrdocmotorista2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot1", ::cnomemot1, cnomemot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot2", ::cnomemot2, cnomemot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot1", ::ccdvincmot1, ccdvincmot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot2", ::ccdvincmot2, ccdvincmot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevini", ::cdtprevini, cdtprevini , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevfim", ::cdtprevfim, cdtprevfim , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcavalo", ::crastreadorcavalo, crastreadorcavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcavalo", ::ncdemprastrcavalo, ncdemprastrcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcarreta1", ::crastreadorcarreta1, crastreadorcarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcarreta1", ::ncdemprastrcarreta1, ncdemprastrcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidorigem", ::ncdcidorigem, ncdcidorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlcarga", ::nvlcarga, nvlcarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfonecel", ::cnrfonecel, cnrfonecel , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtipooperacao", ::ncdtipooperacao, ncdtipooperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdembarcador", ::ncdembarcador, ncdembarcador , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("produtos", ::oWSprodutos, oWSprodutos , "ArrayOfSgrProduto", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutos", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("paradas", ::oWSparadas, oWSparadas , "ArrayOfSgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sensorestemperatura", ::oWSsensorestemperatura, oWSsensorestemperatura , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarAEv2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarAEv2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarAEv2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARAEV2RESPONSE:_SGRGERARAEV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarAEv3 of Service WSsgrOpentech

WSMETHOD sgrGerarAEv3 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigemcavalo,cnrplacacavalo,ncdpaisorigemcarreta1,cnrplacacarreta1,ncdpaisorigemcarreta2,cnrplacacarreta2,ncdpaisorigemmot1,cnrdocmotorista1,ncdpaisorigemmot2,cnrdocmotorista2,cnomemot1,cnomemot2,ccdvincmot1,ccdvincmot2,cdtprevini,cdtprevfim,crastreadorcavalo,ncdemprastrcavalo,crastreadorcarreta1,ncdemprastrcarreta1,ncdcidorigem,ncdciddestino,ncdrota,nvlcarga,ncdtransp,cnrfonecel,ncdtipooperacao,ncdembarcador,cnrcontrolecarga,cnrfrota,ndistanciatotal,oWSprodutos,oWSdocumentos,oWSparadas,oWSsensorestemperatura WSRECEIVE oWSsgrGerarAEv3Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarAEv3 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcavalo", ::ncdpaisorigemcavalo, ncdpaisorigemcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavalo", ::cnrplacacavalo, cnrplacacavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta1", ::ncdpaisorigemcarreta1, ncdpaisorigemcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta1", ::cnrplacacarreta1, cnrplacacarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta2", ::ncdpaisorigemcarreta2, ncdpaisorigemcarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta2", ::cnrplacacarreta2, cnrplacacarreta2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot1", ::ncdpaisorigemmot1, ncdpaisorigemmot1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista1", ::cnrdocmotorista1, cnrdocmotorista1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot2", ::ncdpaisorigemmot2, ncdpaisorigemmot2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista2", ::cnrdocmotorista2, cnrdocmotorista2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot1", ::cnomemot1, cnomemot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot2", ::cnomemot2, cnomemot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot1", ::ccdvincmot1, ccdvincmot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot2", ::ccdvincmot2, ccdvincmot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevini", ::cdtprevini, cdtprevini , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevfim", ::cdtprevfim, cdtprevfim , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcavalo", ::crastreadorcavalo, crastreadorcavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcavalo", ::ncdemprastrcavalo, ncdemprastrcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcarreta1", ::crastreadorcarreta1, crastreadorcarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcarreta1", ::ncdemprastrcarreta1, ncdemprastrcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidorigem", ::ncdcidorigem, ncdcidorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlcarga", ::nvlcarga, nvlcarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfonecel", ::cnrfonecel, cnrfonecel , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtipooperacao", ::ncdtipooperacao, ncdtipooperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdembarcador", ::ncdembarcador, ncdembarcador , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("distanciatotal", ::ndistanciatotal, ndistanciatotal , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("produtos", ::oWSprodutos, oWSprodutos , "ArrayOfSgrProduto", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutosSeq", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("paradas", ::oWSparadas, oWSparadas , "ArrayOfSgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sensorestemperatura", ::oWSsensorestemperatura, oWSsensorestemperatura , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarAEv3>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarAEv3",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarAEv3Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARAEV3RESPONSE:_SGRGERARAEV3RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarAEv4 of Service WSsgrOpentech

WSMETHOD sgrGerarAEv4 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigemcavalo,cnrplacacavalo,ncdpaisorigemcarreta1,cnrplacacarreta1,ncdpaisorigemcarreta2,cnrplacacarreta2,ncdpaisorigemmot1,cnrdocmotorista1,ncdpaisorigemmot2,cnrdocmotorista2,cnomemot1,cnomemot2,ccdvincmot1,ccdvincmot2,cdtprevini,cdtprevfim,crastreadorcavalo,ncdemprastrcavalo,crastreadorcarreta1,ncdemprastrcarreta1,ncdcidorigem,ncdciddestino,ncdrota,nvlcarga,ncdtransp,cnrfonecel,ncdtipooperacao,ncdembarcador,cnrcontrolecarga,cnrfrota,ndistanciatotal,npesocarga,oWSprodutos,oWSdocumentos,oWSparadas,oWSsensorestemperatura WSRECEIVE oWSsgrGerarAEv4Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarAEv4 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcavalo", ::ncdpaisorigemcavalo, ncdpaisorigemcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavalo", ::cnrplacacavalo, cnrplacacavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta1", ::ncdpaisorigemcarreta1, ncdpaisorigemcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta1", ::cnrplacacarreta1, cnrplacacarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta2", ::ncdpaisorigemcarreta2, ncdpaisorigemcarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta2", ::cnrplacacarreta2, cnrplacacarreta2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot1", ::ncdpaisorigemmot1, ncdpaisorigemmot1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista1", ::cnrdocmotorista1, cnrdocmotorista1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot2", ::ncdpaisorigemmot2, ncdpaisorigemmot2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista2", ::cnrdocmotorista2, cnrdocmotorista2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot1", ::cnomemot1, cnomemot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot2", ::cnomemot2, cnomemot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot1", ::ccdvincmot1, ccdvincmot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot2", ::ccdvincmot2, ccdvincmot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevini", ::cdtprevini, cdtprevini , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevfim", ::cdtprevfim, cdtprevfim , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcavalo", ::crastreadorcavalo, crastreadorcavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcavalo", ::ncdemprastrcavalo, ncdemprastrcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcarreta1", ::crastreadorcarreta1, crastreadorcarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcarreta1", ::ncdemprastrcarreta1, ncdemprastrcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidorigem", ::ncdcidorigem, ncdcidorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlcarga", ::nvlcarga, nvlcarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfonecel", ::cnrfonecel, cnrfonecel , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtipooperacao", ::ncdtipooperacao, ncdtipooperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdembarcador", ::ncdembarcador, ncdembarcador , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("distanciatotal", ::ndistanciatotal, ndistanciatotal , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pesocarga", ::npesocarga, npesocarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("produtos", ::oWSprodutos, oWSprodutos , "ArrayOfSgrProduto", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutosSeqV2", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("paradas", ::oWSparadas, oWSparadas , "ArrayOfSgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sensorestemperatura", ::oWSsensorestemperatura, oWSsensorestemperatura , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarAEv4>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarAEv4",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarAEv4Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARAEV4RESPONSE:_SGRGERARAEV4RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarAEv5 of Service WSsgrOpentech

WSMETHOD sgrGerarAEv5 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigemcavalo,cnrplacacavalo,ncdpaisorigemcarreta1,cnrplacacarreta1,ncdpaisorigemcarreta2,cnrplacacarreta2,ncdpaisorigemmot1,cnrdocmotorista1,ncdpaisorigemmot2,cnrdocmotorista2,cnomemot1,cnomemot2,ccdvincmot1,ccdvincmot2,cdtprevini,cdtprevfim,crastreadorcavalo,ncdemprastrcavalo,crastreadorcarreta1,ncdemprastrcarreta1,ncdcidorigem,ncdciddestino,ncdrota,nvlcarga,ncdtransp,cnrfonecel,ncdtipooperacao,ncdembarcador,cnrcontrolecarga,cnrfrota,ndistanciatotal,npesocarga,cdscontroleviag1,cdscontroleviag2,cdscontroleviag3,cdscontroleviag4,cdscontroleviag5,cdscontroleviag6,oWSprodutos,oWSdocumentos,oWSparadas,oWSsensorestemperatura WSRECEIVE oWSsgrGerarAEv5Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarAEv5 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcavalo", ::ncdpaisorigemcavalo, ncdpaisorigemcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavalo", ::cnrplacacavalo, cnrplacacavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta1", ::ncdpaisorigemcarreta1, ncdpaisorigemcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta1", ::cnrplacacarreta1, cnrplacacarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta2", ::ncdpaisorigemcarreta2, ncdpaisorigemcarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta2", ::cnrplacacarreta2, cnrplacacarreta2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot1", ::ncdpaisorigemmot1, ncdpaisorigemmot1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista1", ::cnrdocmotorista1, cnrdocmotorista1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot2", ::ncdpaisorigemmot2, ncdpaisorigemmot2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista2", ::cnrdocmotorista2, cnrdocmotorista2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot1", ::cnomemot1, cnomemot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot2", ::cnomemot2, cnomemot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot1", ::ccdvincmot1, ccdvincmot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot2", ::ccdvincmot2, ccdvincmot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevini", ::cdtprevini, cdtprevini , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevfim", ::cdtprevfim, cdtprevfim , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcavalo", ::crastreadorcavalo, crastreadorcavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcavalo", ::ncdemprastrcavalo, ncdemprastrcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcarreta1", ::crastreadorcarreta1, crastreadorcarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcarreta1", ::ncdemprastrcarreta1, ncdemprastrcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidorigem", ::ncdcidorigem, ncdcidorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlcarga", ::nvlcarga, nvlcarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfonecel", ::cnrfonecel, cnrfonecel , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtipooperacao", ::ncdtipooperacao, ncdtipooperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdembarcador", ::ncdembarcador, ncdembarcador , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("distanciatotal", ::ndistanciatotal, ndistanciatotal , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pesocarga", ::npesocarga, npesocarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag1", ::cdscontroleviag1, cdscontroleviag1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag2", ::cdscontroleviag2, cdscontroleviag2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag3", ::cdscontroleviag3, cdscontroleviag3 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag4", ::cdscontroleviag4, cdscontroleviag4 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag5", ::cdscontroleviag5, cdscontroleviag5 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag6", ::cdscontroleviag6, cdscontroleviag6 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("produtos", ::oWSprodutos, oWSprodutos , "ArrayOfSgrProduto", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutosSeqV2", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("paradas", ::oWSparadas, oWSparadas , "ArrayOfSgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sensorestemperatura", ::oWSsensorestemperatura, oWSsensorestemperatura , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarAEv5>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarAEv5",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarAEv5Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARAEV5RESPONSE:_SGRGERARAEV5RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarAEv6 of Service WSsgrOpentech

WSMETHOD sgrGerarAEv6 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigemcavalo,cnrplacacavalo,ncdpaisorigemcarreta1,cnrplacacarreta1,ncdpaisorigemcarreta2,cnrplacacarreta2,ncdpaisorigemmot1,cnrdocmotorista1,ncdpaisorigemmot2,cnrdocmotorista2,cnomemot1,cnomemot2,ccdvincmot1,ccdvincmot2,cdtprevini,cdtprevfim,crastreadorcavalo,ncdemprastrcavalo,crastreadorcarreta1,ncdemprastrcarreta1,ncdcidorigem,ncdciddestino,ncdrota,nvlcarga,ncdtransp,cnrfonecel,ncdtipooperacao,ncdembarcador,cnrcontrolecarga,cnrfrota,ndistanciatotal,npesocarga,cdscontroleviag1,cdscontroleviag2,cdscontroleviag3,cdscontroleviag4,cdscontroleviag5,cdscontroleviag6,oWSprodutos,oWSdocumentos,oWSparadas,oWSsensorestemperatura,cnrDDDCelMot WSRECEIVE oWSsgrGerarAEv6Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

	
	cSoap += '<sgrGerarAEv6 xmlns="http://tempuri.org/">'
	cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdpaisorigemcavalo", ::ncdpaisorigemcavalo, ncdpaisorigemcavalo , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrplacacavalo", ::cnrplacacavalo, cnrplacacavalo , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdpaisorigemcarreta1", ::ncdpaisorigemcarreta1, ncdpaisorigemcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrplacacarreta1", ::cnrplacacarreta1, cnrplacacarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdpaisorigemcarreta2", ::ncdpaisorigemcarreta2, ncdpaisorigemcarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrplacacarreta2", ::cnrplacacarreta2, cnrplacacarreta2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdpaisorigemmot1", ::ncdpaisorigemmot1, ncdpaisorigemmot1 , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrdocmotorista1", ::cnrdocmotorista1, cnrdocmotorista1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdpaisorigemmot2", ::ncdpaisorigemmot2, ncdpaisorigemmot2 , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrdocmotorista2", ::cnrdocmotorista2, cnrdocmotorista2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nomemot1", ::cnomemot1, cnomemot1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nomemot2", ::cnomemot2, cnomemot2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdvincmot1", ::ccdvincmot1, ccdvincmot1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdvincmot2", ::ccdvincmot2, ccdvincmot2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dtprevini", ::cdtprevini, cdtprevini , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dtprevfim", ::cdtprevfim, cdtprevfim , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("rastreadorcavalo", ::crastreadorcavalo, crastreadorcavalo , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdemprastrcavalo", ::ncdemprastrcavalo, ncdemprastrcavalo , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("rastreadorcarreta1", ::crastreadorcarreta1, crastreadorcarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdemprastrcarreta1", ::ncdemprastrcarreta1, ncdemprastrcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdcidorigem", ::ncdcidorigem, ncdcidorigem , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vlcarga", ::nvlcarga, nvlcarga , "decimal", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrfonecel", ::cnrfonecel, cnrfonecel , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdtipooperacao", ::ncdtipooperacao, ncdtipooperacao , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdembarcador", ::ncdembarcador, ncdembarcador , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("distanciatotal", ::ndistanciatotal, ndistanciatotal , "decimal", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("pesocarga", ::npesocarga, npesocarga , "decimal", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dscontroleviag1", ::cdscontroleviag1, cdscontroleviag1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dscontroleviag2", ::cdscontroleviag2, cdscontroleviag2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dscontroleviag3", ::cdscontroleviag3, cdscontroleviag3 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dscontroleviag4", ::cdscontroleviag4, cdscontroleviag4 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dscontroleviag5", ::cdscontroleviag5, cdscontroleviag5 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dscontroleviag6", ::cdscontroleviag6, cdscontroleviag6 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("produtos", ::oWSprodutos, oWSprodutos , "ArrayOfSgrProduto", .F. , .F., 0 , NIL, .F.) 
	//cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutosSeqV2", .F. , .F., 0 , NIL, .F.)
	cSoap += __cDocs //DOCUMENTOS 
	cSoap += WSSoapValue("paradas", ::oWSparadas, oWSparadas , "ArrayOfSgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("sensorestemperatura", ::oWSsensorestemperatura, oWSsensorestemperatura , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrDDDCelMot", ::cnrDDDCelMot, cnrDDDCelMot , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += "</sgrGerarAEv6>"	

	//Ponto de Entrada para Recebimento de XML Externo
	If lOptXML
		cSoap := ExecBlock("OPTXML", .F., .F.,{cSoap})
	EndIf

	__cXML := cSoap


_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarAEv6",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarAEv6Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARAEV6RESPONSE:_SGRGERARAEV6RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrCriarAE of Service WSsgrOpentech

WSMETHOD sgrCriarAE WSSEND cchaveacesso,ncdpas,ncdclienteopentech,cnrplacacavalo,cnrplacacarreta1,cnrplacacarreta2,cnrdocmotorista1,cnrdocmotorista2,cdtprevini,cdtprevfim,ncdcidibgeorigem,ncdcidibgedestino,ncdrotaopentech,ccdrotacliente,cnrcnpjcpftransportador,ccdtransportadorcliente,cnrfonecelular,ncdtipooperacao,cnrcnpjcpfembarcador,ccdembarcadorcliente,cnrcontrolecarga,cnrfrota,ndistanciatotal,npesocarga,oWSprodutos,oWSdocumentos,oWSparadas,oWSsensorestemperatura WSRECEIVE oWSsgrCriarAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrCriarAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdclienteopentech", ::ncdclienteopentech, ncdclienteopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavalo", ::cnrplacacavalo, cnrplacacavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta1", ::cnrplacacarreta1, cnrplacacarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta2", ::cnrplacacarreta2, cnrplacacarreta2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista1", ::cnrdocmotorista1, cnrdocmotorista1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista2", ::cnrdocmotorista2, cnrdocmotorista2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevini", ::cdtprevini, cdtprevini , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevfim", ::cdtprevfim, cdtprevfim , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidibgeorigem", ::ncdcidibgeorigem, ncdcidibgeorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidibgedestino", ::ncdcidibgedestino, ncdcidibgedestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrotaopentech", ::ncdrotaopentech, ncdrotaopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrotacliente", ::ccdrotacliente, ccdrotacliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcnpjcpftransportador", ::cnrcnpjcpftransportador, cnrcnpjcpftransportador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransportadorcliente", ::ccdtransportadorcliente, ccdtransportadorcliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfonecelular", ::cnrfonecelular, cnrfonecelular , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtipooperacao", ::ncdtipooperacao, ncdtipooperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcnpjcpfembarcador", ::cnrcnpjcpfembarcador, cnrcnpjcpfembarcador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdembarcadorcliente", ::ccdembarcadorcliente, ccdembarcadorcliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("distanciatotal", ::ndistanciatotal, ndistanciatotal , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pesocarga", ::npesocarga, npesocarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("produtos", ::oWSprodutos, oWSprodutos , "ArrayOfSgrProduto", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoAE", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("paradas", ::oWSparadas, oWSparadas , "ArrayOfSgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sensorestemperatura", ::oWSsensorestemperatura, oWSsensorestemperatura , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrCriarAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrCriarAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrCriarAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCRIARAERESPONSE:_SGRCRIARAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrCriarAEv2 of Service WSsgrOpentech

WSMETHOD sgrCriarAEv2 WSSEND cchaveacesso,ncdpas,ncdclienteopentech,cnrplacacavalo,cnrplacacarreta1,cnrplacacarreta2,cnrdocmotorista1,cnrdocmotorista2,cdtprevini,cdtprevfim,ncdcidibgeorigem,ncdcidibgedestino,ncdrotaopentech,ccdrotacliente,cnrcnpjcpftransportador,ccdtransportadorcliente,cnrfonecelular,ncdtipooperacao,cnrcnpjcpfembarcador,ccdembarcadorcliente,cnrcontrolecarga,cnrfrota,ndistanciatotal,npesocarga,cdscontroleviag1,cdscontroleviag2,cdscontroleviag3,cdscontroleviag4,cdscontroleviag5,cdscontroleviag6,oWSprodutos,oWSdocumentos,oWSparadas,oWSsensorestemperatura WSRECEIVE oWSsgrCriarAEv2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrCriarAEv2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdclienteopentech", ::ncdclienteopentech, ncdclienteopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavalo", ::cnrplacacavalo, cnrplacacavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta1", ::cnrplacacarreta1, cnrplacacarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta2", ::cnrplacacarreta2, cnrplacacarreta2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista1", ::cnrdocmotorista1, cnrdocmotorista1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista2", ::cnrdocmotorista2, cnrdocmotorista2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevini", ::cdtprevini, cdtprevini , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevfim", ::cdtprevfim, cdtprevfim , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidibgeorigem", ::ncdcidibgeorigem, ncdcidibgeorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidibgedestino", ::ncdcidibgedestino, ncdcidibgedestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrotaopentech", ::ncdrotaopentech, ncdrotaopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrotacliente", ::ccdrotacliente, ccdrotacliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcnpjcpftransportador", ::cnrcnpjcpftransportador, cnrcnpjcpftransportador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransportadorcliente", ::ccdtransportadorcliente, ccdtransportadorcliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfonecelular", ::cnrfonecelular, cnrfonecelular , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtipooperacao", ::ncdtipooperacao, ncdtipooperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcnpjcpfembarcador", ::cnrcnpjcpfembarcador, cnrcnpjcpfembarcador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdembarcadorcliente", ::ccdembarcadorcliente, ccdembarcadorcliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("distanciatotal", ::ndistanciatotal, ndistanciatotal , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pesocarga", ::npesocarga, npesocarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag1", ::cdscontroleviag1, cdscontroleviag1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag2", ::cdscontroleviag2, cdscontroleviag2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag3", ::cdscontroleviag3, cdscontroleviag3 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag4", ::cdscontroleviag4, cdscontroleviag4 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag5", ::cdscontroleviag5, cdscontroleviag5 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dscontroleviag6", ::cdscontroleviag6, cdscontroleviag6 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("produtos", ::oWSprodutos, oWSprodutos , "ArrayOfSgrProduto", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoAE", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("paradas", ::oWSparadas, oWSparadas , "ArrayOfSgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sensorestemperatura", ::oWSsensorestemperatura, oWSsensorestemperatura , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrCriarAEv2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrCriarAEv2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrCriarAEv2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRCRIARAEV2RESPONSE:_SGRCRIARAEV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaInformacoesVeiculo of Service WSsgrOpentech

WSMETHOD sgrListaInformacoesVeiculo WSSEND cchaveacesso,cstrPlaca WSRECEIVE oWSsgrListaInformacoesVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaInformacoesVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strPlaca", ::cstrPlaca, cstrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaInformacoesVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaInformacoesVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaInformacoesVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAINFORMACOESVEICULORESPONSE:_SGRLISTAINFORMACOESVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaInformacoesEventos of Service WSsgrOpentech

WSMETHOD sgrListaInformacoesEventos WSSEND cchaveacesso,nnrCliente WSRECEIVE oWSsgrListaInformacoesEventosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaInformacoesEventos xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCliente", ::nnrCliente, nnrCliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaInformacoesEventos>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaInformacoesEventos",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaInformacoesEventosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAINFORMACOESEVENTOSRESPONSE:_SGRLISTAINFORMACOESEVENTOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaInformacoesEventosV2 of Service WSsgrOpentech

WSMETHOD sgrListaInformacoesEventosV2 WSSEND cchaveacesso,nnrCliente,nid WSRECEIVE oWSsgrListaInformacoesEventosV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaInformacoesEventosV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCliente", ::nnrCliente, nnrCliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("id", ::nid, nid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaInformacoesEventosV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaInformacoesEventosV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaInformacoesEventosV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAINFORMACOESEVENTOSV2RESPONSE:_SGRLISTAINFORMACOESEVENTOSV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaAE of Service WSsgrOpentech

WSMETHOD sgrListaAE WSSEND cchaveacesso,ncdpas,ncdcliente,cdatainicial,cdatafinal,ntipo,cplaca,ncdDest,ntipoOperacao,ncdCidOrig,ncdCidDest,cdtPrevisaoChegada,ncdTransp WSRECEIVE oWSsgrListaAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("datainicial", ::cdatainicial, cdatainicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("datafinal", ::cdatafinal, cdatafinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipo", ::ntipo, ntipo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("placa", ::cplaca, cplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdDest", ::ncdDest, ncdDest , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipoOperacao", ::ntipoOperacao, ntipoOperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidOrig", ::ncdCidOrig, ncdCidOrig , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidDest", ::ncdCidDest, ncdCidDest , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtPrevisaoChegada", ::cdtPrevisaoChegada, cdtPrevisaoChegada , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTransp", ::ncdTransp, ncdTransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAAERESPONSE:_SGRLISTAAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaCodigoCNPJCPFOpen of Service WSsgrOpentech

WSMETHOD sgrRetornaCodigoCNPJCPFOpen WSSEND cchaveacesso,ncdpas,ncdcliente,cnrcnpjcpf,ntipo WSRECEIVE oWSsgrRetornaCodigoCNPJCPFOpenResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaCodigoCNPJCPFOpen xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcnpjcpf", ::cnrcnpjcpf, cnrcnpjcpf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipo", ::ntipo, ntipo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaCodigoCNPJCPFOpen>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaCodigoCNPJCPFOpen",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaCodigoCNPJCPFOpenResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNACODIGOCNPJCPFOPENRESPONSE:_SGRRETORNACODIGOCNPJCPFOPENRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaPosicaoFrota of Service WSsgrOpentech

WSMETHOD sgrRetornaPosicaoFrota WSSEND cchaveacesso,ncdpas,ncdcliente,cdtposicao,nposicaoatual WSRECEIVE oWSsgrRetornaPosicaoFrotaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaPosicaoFrota xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtposicao", ::cdtposicao, cdtposicao , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("posicaoatual", ::nposicaoatual, nposicaoatual , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaPosicaoFrota>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaPosicaoFrota",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaPosicaoFrotaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAPOSICAOFROTARESPONSE:_SGRRETORNAPOSICAOFROTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaUltAENrControleCarga of Service WSsgrOpentech

WSMETHOD sgrRetornaUltAENrControleCarga WSSEND cchaveacesso,ncdpas,ncdcliente,cnrControleCarga WSRECEIVE oWSsgrRetornaUltAENrControleCargaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaUltAENrControleCarga xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControleCarga", ::cnrControleCarga, cnrControleCarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaUltAENrControleCarga>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaUltAENrControleCarga",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaUltAENrControleCargaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAULTAENRCONTROLECARGARESPONSE:_SGRRETORNAULTAENRCONTROLECARGARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaDestPorCodCli of Service WSsgrOpentech

WSMETHOD sgrRetornaDestPorCodCli WSSEND cchaveacesso,ncdpas,ncdcliente,ccdCliExt WSRECEIVE oWSsgrRetornaDestPorCodCliResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaDestPorCodCli xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCliExt", ::ccdCliExt, ccdCliExt , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaDestPorCodCli>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaDestPorCodCli",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaDestPorCodCliResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNADESTPORCODCLIRESPONSE:_SGRRETORNADESTPORCODCLIRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaEnderecosLocalEntrega of Service WSsgrOpentech

WSMETHOD sgrRetornaEnderecosLocalEntrega WSSEND cchaveacesso,ncdpas,ncdcliente,cnrcnpjcpf WSRECEIVE oWSsgrRetornaEnderecosLocalEntregaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaEnderecosLocalEntrega xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcnpjcpf", ::cnrcnpjcpf, cnrcnpjcpf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaEnderecosLocalEntrega>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaEnderecosLocalEntrega",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaEnderecosLocalEntregaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAENDERECOSLOCALENTREGARESPONSE:_SGRRETORNAENDERECOSLOCALENTREGARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrTrocarCavalo of Service WSsgrOpentech

WSMETHOD sgrTrocarCavalo WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,ncdpaisorigemplacaatual,cnrplacaatual,ncdpaisorigemplacanova,cnrplacanova,ncdalvo WSRECEIVE oWSsgrTrocarCavaloResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrTrocarCavalo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemplacaatual", ::ncdpaisorigemplacaatual, ncdpaisorigemplacaatual , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacaatual", ::cnrplacaatual, cnrplacaatual , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemplacanova", ::ncdpaisorigemplacanova, ncdpaisorigemplacanova , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacanova", ::cnrplacanova, cnrplacanova , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdalvo", ::ncdalvo, ncdalvo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrTrocarCavalo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrTrocarCavalo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrTrocarCavaloResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRTROCARCAVALORESPONSE:_SGRTROCARCAVALORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrTrocarCavaloAE of Service WSsgrOpentech

WSMETHOD sgrTrocarCavaloAE WSSEND cchaveacesso,ncdpas,ncdclienteopentech,ncdviagem,cnrplacacavaloatual,cnrplacacavalonova,ncdalvoopentech WSRECEIVE oWSsgrTrocarCavaloAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrTrocarCavaloAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdclienteopentech", ::ncdclienteopentech, ncdclienteopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavaloatual", ::cnrplacacavaloatual, cnrplacacavaloatual , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavalonova", ::cnrplacacavalonova, cnrplacacavalonova , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdalvoopentech", ::ncdalvoopentech, ncdalvoopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrTrocarCavaloAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrTrocarCavaloAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrTrocarCavaloAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRTROCARCAVALOAERESPONSE:_SGRTROCARCAVALOAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrCadastroDestinatarios of Service WSsgrOpentech

WSMETHOD sgrCadastroDestinatarios WSSEND cchaveacesso,ncdpas,ncdcliente,oWSarrClientes WSRECEIVE oWSsgrCadastroDestinatariosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrCadastroDestinatarios xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("arrClientes", ::oWSarrClientes, oWSarrClientes , "ArrayOfSgrDestinatariosCliente", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrCadastroDestinatarios>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrCadastroDestinatarios",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrCadastroDestinatariosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCADASTRODESTINATARIOSRESPONSE:_SGRCADASTRODESTINATARIOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaAtualizacoesMotoristas of Service WSsgrOpentech

WSMETHOD sgrRetornaAtualizacoesMotoristas WSSEND cchaveacesso,ncdpas,ncdcliente,cdata WSRECEIVE oWSsgrRetornaAtualizacoesMotoristasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaAtualizacoesMotoristas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("data", ::cdata, cdata , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaAtualizacoesMotoristas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaAtualizacoesMotoristas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaAtualizacoesMotoristasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAATUALIZACOESMOTORISTASRESPONSE:_SGRRETORNAATUALIZACOESMOTORISTASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrTrocarMotorista of Service WSsgrOpentech

WSMETHOD sgrTrocarMotorista WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,ncdpaisorigemmotatual,cnrdocmotoristaatual,ncdpaisorigemmotnovo,cnrdocmotoristanovo,ncdalvo WSRECEIVE oWSsgrTrocarMotoristaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrTrocarMotorista xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmotatual", ::ncdpaisorigemmotatual, ncdpaisorigemmotatual , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotoristaatual", ::cnrdocmotoristaatual, cnrdocmotoristaatual , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmotnovo", ::ncdpaisorigemmotnovo, ncdpaisorigemmotnovo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotoristanovo", ::cnrdocmotoristanovo, cnrdocmotoristanovo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdalvo", ::ncdalvo, ncdalvo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrTrocarMotorista>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrTrocarMotorista",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrTrocarMotoristaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRTROCARMOTORISTARESPONSE:_SGRTROCARMOTORISTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrTrocarMotoristaAE of Service WSsgrOpentech

WSMETHOD sgrTrocarMotoristaAE WSSEND cchaveacesso,ncdpas,ncdclienteopentech,ncdviagem,cnrdocmotoristaatual,cnrdocmotoristanovo,ncdalvoopentech WSRECEIVE oWSsgrTrocarMotoristaAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrTrocarMotoristaAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdclienteopentech", ::ncdclienteopentech, ncdclienteopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotoristaatual", ::cnrdocmotoristaatual, cnrdocmotoristaatual , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotoristanovo", ::cnrdocmotoristanovo, cnrdocmotoristanovo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdalvoopentech", ::ncdalvoopentech, ncdalvoopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrTrocarMotoristaAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrTrocarMotoristaAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrTrocarMotoristaAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRTROCARMOTORISTAAERESPONSE:_SGRTROCARMOTORISTAAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaAtualizacoesVeiculos of Service WSsgrOpentech

WSMETHOD sgrRetornaAtualizacoesVeiculos WSSEND cchaveacesso,ncdpas,ncdcliente,cdata WSRECEIVE oWSsgrRetornaAtualizacoesVeiculosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaAtualizacoesVeiculos xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("data", ::cdata, cdata , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaAtualizacoesVeiculos>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaAtualizacoesVeiculos",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaAtualizacoesVeiculosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAATUALIZACOESVEICULOSRESPONSE:_SGRRETORNAATUALIZACOESVEICULOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaQuilometragemVeiculo of Service WSsgrOpentech

WSMETHOD sgrRetornaQuilometragemVeiculo WSSEND cchaveacesso,ncdpas,ncdcliente,cnrplaca,cdtini,cdtfim WSRECEIVE oWSsgrRetornaQuilometragemVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaQuilometragemVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtini", ::cdtini, cdtini , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfim", ::cdtfim, cdtfim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaQuilometragemVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaQuilometragemVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaQuilometragemVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAQUILOMETRAGEMVEICULORESPONSE:_SGRRETORNAQUILOMETRAGEMVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaDocumentosReferenciaTempo of Service WSsgrOpentech

WSMETHOD sgrRetornaDocumentosReferenciaTempo WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrRetornaDocumentosReferenciaTempoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaDocumentosReferenciaTempo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaDocumentosReferenciaTempo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaDocumentosReferenciaTempo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaDocumentosReferenciaTempoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNADOCUMENTOSREFERENCIATEMPORESPONSE:_SGRRETORNADOCUMENTOSREFERENCIATEMPORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrTrocarRota of Service WSsgrOpentech

WSMETHOD sgrTrocarRota WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,ncdrotaatual,ncdrotanova,ncdciddestino,cdtprevisaofimviagem WSRECEIVE oWSsgrTrocarRotaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrTrocarRota xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrotaatual", ::ncdrotaatual, ncdrotaatual , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrotanova", ::ncdrotanova, ncdrotanova , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevisaofimviagem", ::cdtprevisaofimviagem, cdtprevisaofimviagem , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrTrocarRota>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrTrocarRota",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrTrocarRotaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRTROCARROTARESPONSE:_SGRTROCARROTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrProcMonit of Service WSsgrOpentech

WSMETHOD sgrProcMonit WSSEND cchaveacesso,ncdproc,cdtInicio,cdtUltExec,cdtUltReceb,cdtUltGrava WSRECEIVE oWSsgrProcMonitResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrProcMonit xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdproc", ::ncdproc, ncdproc , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtInicio", ::cdtInicio, cdtInicio , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtUltExec", ::cdtUltExec, cdtUltExec , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtUltReceb", ::cdtUltReceb, cdtUltReceb , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtUltGrava", ::cdtUltGrava, cdtUltGrava , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrProcMonit>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrProcMonit",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrProcMonitResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRPROCMONITRESPONSE:_SGRPROCMONITRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaUltimaPosicaoVeiculo of Service WSsgrOpentech

WSMETHOD sgrRetornaUltimaPosicaoVeiculo WSSEND cchaveacesso,ncdpas,ncdcliente,cnrplaca WSRECEIVE oWSsgrRetornaUltimaPosicaoVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaUltimaPosicaoVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaUltimaPosicaoVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaUltimaPosicaoVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaUltimaPosicaoVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAULTIMAPOSICAOVEICULORESPONSE:_SGRRETORNAULTIMAPOSICAOVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaPosicaoVeiculo of Service WSsgrOpentech

WSMETHOD sgrRetornaPosicaoVeiculo WSSEND cchaveacesso,ncdpas,ncdcliente,cdata,cnrplaca WSRECEIVE oWSsgrRetornaPosicaoVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaPosicaoVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("data", ::cdata, cdata , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaPosicaoVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaPosicaoVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaPosicaoVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAPOSICAOVEICULORESPONSE:_SGRRETORNAPOSICAOVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaAlvosClienteInstrucao of Service WSsgrOpentech

WSMETHOD sgrListaAlvosClienteInstrucao WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaAlvosClienteInstrucaoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaAlvosClienteInstrucao xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaAlvosClienteInstrucao>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaAlvosClienteInstrucao",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaAlvosClienteInstrucaoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAALVOSCLIENTEINSTRUCAORESPONSE:_SGRLISTAALVOSCLIENTEINSTRUCAORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaEntidadesMOPP of Service WSsgrOpentech

WSMETHOD sgrListaEntidadesMOPP WSSEND cchaveacesso WSRECEIVE oWSsgrListaEntidadesMOPPResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaEntidadesMOPP xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaEntidadesMOPP>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaEntidadesMOPP",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaEntidadesMOPPResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAENTIDADESMOPPRESPONSE:_SGRLISTAENTIDADESMOPPRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrIncluirDocumentosEntregas of Service WSsgrOpentech

WSMETHOD sgrIncluirDocumentosEntregas WSSEND cchaveacesso,ncdpas,ncdcliente,ncdtransp,cdtemissaodoc,oWSdocumentos WSRECEIVE oWSsgrIncluirDocumentosEntregasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrIncluirDocumentosEntregas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtemissaodoc", ::cdtemissaodoc, cdtemissaodoc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutosSeqV2", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrIncluirDocumentosEntregas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrIncluirDocumentosEntregas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrIncluirDocumentosEntregasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRINCLUIRDOCUMENTOSENTREGASRESPONSE:_SGRINCLUIRDOCUMENTOSENTREGASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaDocumentos of Service WSsgrOpentech

WSMETHOD sgrRetornaDocumentos WSSEND cchaveacesso,ncdpas,ncdcliente,ncdtransp,ncdsituacaodoc,cnrdoc,cnrcnpjcpf,cnrcontrolecliente1,cnrcontrolecliente2,cnrcontrolecliente3,cnrcontrolecliente4,cnrcontrolecliente5,cnrcontrolecliente6 WSRECEIVE oWSsgrRetornaDocumentosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaDocumentos xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdsituacaodoc", ::ncdsituacaodoc, ncdsituacaodoc , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdoc", ::cnrdoc, cnrdoc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcnpjcpf", ::cnrcnpjcpf, cnrcnpjcpf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecliente1", ::cnrcontrolecliente1, cnrcontrolecliente1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecliente2", ::cnrcontrolecliente2, cnrcontrolecliente2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecliente3", ::cnrcontrolecliente3, cnrcontrolecliente3 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecliente4", ::cnrcontrolecliente4, cnrcontrolecliente4 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecliente5", ::cnrcontrolecliente5, cnrcontrolecliente5 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecliente6", ::cnrcontrolecliente6, cnrcontrolecliente6 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaDocumentos>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaDocumentos",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaDocumentosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNADOCUMENTOSRESPONSE:_SGRRETORNADOCUMENTOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAlterarPrevisaoFimViagem of Service WSsgrOpentech

WSMETHOD sgrAlterarPrevisaoFimViagem WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,cdtprevisaofim WSRECEIVE oWSsgrAlterarPrevisaoFimViagemResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAlterarPrevisaoFimViagem xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevisaofim", ::cdtprevisaofim, cdtprevisaofim , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAlterarPrevisaoFimViagem>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAlterarPrevisaoFimViagem",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAlterarPrevisaoFimViagemResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRALTERARPREVISAOFIMVIAGEMRESPONSE:_SGRALTERARPREVISAOFIMVIAGEMRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaRegistrosTabelasAtualizados of Service WSsgrOpentech

WSMETHOD sgrListaRegistrosTabelasAtualizados WSSEND cchaveacesso,cdtBase WSRECEIVE oWSsgrListaRegistrosTabelasAtualizadosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaRegistrosTabelasAtualizados xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtBase", ::cdtBase, cdtBase , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaRegistrosTabelasAtualizados>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaRegistrosTabelasAtualizados",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaRegistrosTabelasAtualizadosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAREGISTROSTABELASATUALIZADOSRESPONSE:_SGRLISTAREGISTROSTABELASATUALIZADOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAmbevInsereLogErrosAE of Service WSsgrOpentech

WSMETHOD sgrAmbevInsereLogErrosAE WSSEND cchaveacesso,nid,ncderro,cdescricao WSRECEIVE oWSsgrAmbevInsereLogErrosAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAmbevInsereLogErrosAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("id", ::nid, nid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cderro", ::ncderro, ncderro , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("descricao", ::cdescricao, cdescricao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAmbevInsereLogErrosAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAmbevInsereLogErrosAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAmbevInsereLogErrosAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRAMBEVINSERELOGERROSAERESPONSE:_SGRAMBEVINSERELOGERROSAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAmbevAtualizarEntregasErros of Service WSsgrOpentech

WSMETHOD sgrAmbevAtualizarEntregasErros WSSEND cchaveacesso,nid,cdataremessa,cnrplaca WSRECEIVE oWSsgrAmbevAtualizarEntregasErrosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAmbevAtualizarEntregasErros xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("id", ::nid, nid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dataremessa", ::cdataremessa, cdataremessa , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAmbevAtualizarEntregasErros>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAmbevAtualizarEntregasErros",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAmbevAtualizarEntregasErrosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRAMBEVATUALIZARENTREGASERROSRESPONSE:_SGRAMBEVATUALIZARENTREGASERROSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAmbevAtualizarEntregasViagemGerada of Service WSsgrOpentech

WSMETHOD sgrAmbevAtualizarEntregasViagemGerada WSSEND cchaveacesso,nid,cdataremessa,cnrplaca,ncdviag WSRECEIVE oWSsgrAmbevAtualizarEntregasViagemGeradaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAmbevAtualizarEntregasViagemGerada xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("id", ::nid, nid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dataremessa", ::cdataremessa, cdataremessa , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviag", ::ncdviag, ncdviag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAmbevAtualizarEntregasViagemGerada>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAmbevAtualizarEntregasViagemGerada",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAmbevAtualizarEntregasViagemGeradaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRAMBEVATUALIZARENTREGASVIAGEMGERADARESPONSE:_SGRAMBEVATUALIZARENTREGASVIAGEMGERADARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAmbevRetornarMotorista of Service WSsgrOpentech

WSMETHOD sgrAmbevRetornarMotorista WSSEND cchaveacesso,cnrplaca WSRECEIVE oWSsgrAmbevRetornarMotoristaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAmbevRetornarMotorista xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAmbevRetornarMotorista>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAmbevRetornarMotorista",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAmbevRetornarMotoristaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRAMBEVRETORNARMOTORISTARESPONSE:_SGRAMBEVRETORNARMOTORISTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAmbevRetornarCDD of Service WSsgrOpentech

WSMETHOD sgrAmbevRetornarCDD WSSEND cchaveacesso WSRECEIVE oWSsgrAmbevRetornarCDDResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAmbevRetornarCDD xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAmbevRetornarCDD>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAmbevRetornarCDD",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAmbevRetornarCDDResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRAMBEVRETORNARCDDRESPONSE:_SGRAMBEVRETORNARCDDRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAmbevRetornarEntregas of Service WSsgrOpentech

WSMETHOD sgrAmbevRetornarEntregas WSSEND cchaveacesso,cdataremessa,ncdd,lsemae WSRECEIVE oWSsgrAmbevRetornarEntregasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAmbevRetornarEntregas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dataremessa", ::cdataremessa, cdataremessa , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdd", ::ncdd, ncdd , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("semae", ::lsemae, lsemae , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAmbevRetornarEntregas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAmbevRetornarEntregas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAmbevRetornarEntregasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRAMBEVRETORNARENTREGASRESPONSE:_SGRAMBEVRETORNARENTREGASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrHabilitarPesquisaExpressa of Service WSsgrOpentech

WSMETHOD sgrHabilitarPesquisaExpressa WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrHabilitarPesquisaExpressaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrHabilitarPesquisaExpressa xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrHabilitarPesquisaExpressa>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrHabilitarPesquisaExpressa",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrHabilitarPesquisaExpressaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRHABILITARPESQUISAEXPRESSARESPONSE:_SGRHABILITARPESQUISAEXPRESSARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaReservasCliente of Service WSsgrOpentech

WSMETHOD sgrRetornaReservasCliente WSSEND cdtInicial,cdtFinal,ncdCli,cchaveacesso WSRECEIVE oWSsgrRetornaReservasClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaReservasCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("dtInicial", ::cdtInicial, cdtInicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtFinal", ::cdtFinal, cdtFinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCli", ::ncdCli, ncdCli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaReservasCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaReservasCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaReservasClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNARESERVASCLIENTERESPONSE:_SGRRETORNARESERVASCLIENTERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaRotasAlteradas of Service WSsgrOpentech

WSMETHOD sgrRetornaRotasAlteradas WSSEND cchaveacesso,ncdpas,ncdcliente,cdtAlter WSRECEIVE oWSsgrRetornaRotasAlteradasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaRotasAlteradas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtAlter", ::cdtAlter, cdtAlter , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaRotasAlteradas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaRotasAlteradas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaRotasAlteradasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAROTASALTERADASRESPONSE:_SGRRETORNAROTASALTERADASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaRotaCliente of Service WSsgrOpentech

WSMETHOD sgrRetornaRotaCliente WSSEND cchaveacesso,ncdpas,ncdcliente,ccdrotacli WSRECEIVE oWSsgrRetornaRotaClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaRotaCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrotacli", ::ccdrotacli, ccdrotacli , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaRotaCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaRotaCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaRotaClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAROTACLIENTERESPONSE:_SGRRETORNAROTACLIENTERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAtualizarDocumentosEntregas of Service WSsgrOpentech

WSMETHOD sgrAtualizarDocumentosEntregas WSSEND cchaveAcesso,ncdPAS,ncdCli,ncdDoc,cnrControle1,cnrControle2,cnrControle3,cnrControle4,cnrControle5,cnrControle6,cvalorDoc,cpesoV,ccarga WSRECEIVE oWSsgrAtualizarDocumentosEntregasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAtualizarDocumentosEntregas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveAcesso", ::cchaveAcesso, cchaveAcesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPAS", ::ncdPAS, ncdPAS , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCli", ::ncdCli, ncdCli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdDoc", ::ncdDoc, ncdDoc , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle1", ::cnrControle1, cnrControle1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle2", ::cnrControle2, cnrControle2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle3", ::cnrControle3, cnrControle3 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle4", ::cnrControle4, cnrControle4 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle5", ::cnrControle5, cnrControle5 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle6", ::cnrControle6, cnrControle6 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("valorDoc", ::cvalorDoc, cvalorDoc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pesoV", ::cpesoV, cpesoV , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("carga", ::ccarga, ccarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAtualizarDocumentosEntregas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAtualizarDocumentosEntregas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAtualizarDocumentosEntregasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRATUALIZARDOCUMENTOSENTREGASRESPONSE:_SGRATUALIZARDOCUMENTOSENTREGASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrTrocarCarreta of Service WSsgrOpentech

WSMETHOD sgrTrocarCarreta WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,ncdPaisOrigemCarretaAtual,cnrPlacaCarretaAtual,ncdPaisOrigemCarretaNova,cnrPlacaCarretaNova,ncdalvo WSRECEIVE oWSsgrTrocarCarretaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrTrocarCarreta xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisOrigemCarretaAtual", ::ncdPaisOrigemCarretaAtual, ncdPaisOrigemCarretaAtual , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlacaCarretaAtual", ::cnrPlacaCarretaAtual, cnrPlacaCarretaAtual , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisOrigemCarretaNova", ::ncdPaisOrigemCarretaNova, ncdPaisOrigemCarretaNova , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlacaCarretaNova", ::cnrPlacaCarretaNova, cnrPlacaCarretaNova , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdalvo", ::ncdalvo, ncdalvo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrTrocarCarreta>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrTrocarCarreta",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrTrocarCarretaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRTROCARCARRETARESPONSE:_SGRTROCARCARRETARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrTrocarCarretaAE of Service WSsgrOpentech

WSMETHOD sgrTrocarCarretaAE WSSEND cchaveacesso,ncdpas,ncdclienteopentech,ncdviagem,cnrplacacarretaatual,cnrplacacarretanova,ncdalvoopentech WSRECEIVE oWSsgrTrocarCarretaAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrTrocarCarretaAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdclienteopentech", ::ncdclienteopentech, ncdclienteopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarretaatual", ::cnrplacacarretaatual, cnrplacacarretaatual , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarretanova", ::cnrplacacarretanova, cnrplacacarretanova , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdalvoopentech", ::ncdalvoopentech, ncdalvoopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrTrocarCarretaAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrTrocarCarretaAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrTrocarCarretaAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRTROCARCARRETAAERESPONSE:_SGRTROCARCARRETAAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaJornadaMotorista of Service WSsgrOpentech

WSMETHOD sgrRetornaJornadaMotorista WSSEND cchaveAcesso,ncdPAS,ncdCli,ncdViag,cnrdocMotorista,cnomeMotorista,ccdPaisorigemMot,cdtInicial,cdtFinal WSRECEIVE oWSsgrRetornaJornadaMotoristaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaJornadaMotorista xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveAcesso", ::cchaveAcesso, cchaveAcesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPAS", ::ncdPAS, ncdPAS , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCli", ::ncdCli, ncdCli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocMotorista", ::cnrdocMotorista, cnrdocMotorista , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomeMotorista", ::cnomeMotorista, cnomeMotorista , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisorigemMot", ::ccdPaisorigemMot, ccdPaisorigemMot , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtInicial", ::cdtInicial, cdtInicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtFinal", ::cdtFinal, cdtFinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaJornadaMotorista>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaJornadaMotorista",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaJornadaMotoristaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAJORNADAMOTORISTARESPONSE:_SGRRETORNAJORNADAMOTORISTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarVeiculoV5 of Service WSsgrOpentech

WSMETHOD sgrGerarVeiculoV5 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpComb,ncdTpVeic,ncdCor,nnrAnoFab,nnrAnoMod,ncdTipoCar,nvlCapVol,nvlCapPeso,nvlOdometro,ncdCidLicencia,cnrPlaca,cnrFrota,cnrChassi,cnrRenavam,cnrCert,cdtEmis,cdtTransf,ncdpaisorigemProp,ncdOrgaEmisRG,cdtExped,cnrCGCCPF,cnrIdent,ncdPaisNac,ncdNaturalidade,cdtNasc,cdsNome,cdsPai,cdsMae,cdsConjuge,cflSexo,ncdCid,cdsRua,cnrRua,cdsBairro,cdsComplRua,cnrCEP,cnrFone1,cnrFone2,cnrFax,cdsEmail,ncdEmpRastrea,ccdEnderRastr,ncdEmpRastrea2,ccdEnderRastr2,cdtVctoMapa,cdtVctoCapacitacao,cdtVctoCalibragem,nvlCapPallets,nvlTara,cflVinculo,nnrMetaFinanceiraKm,nnrMetaFinanceiraRs,cnrCNPJCPFAlienador,cdsNomeAlienador,oWSacessorios,cantt WSRECEIVE oWSsgrGerarVeiculoV5Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarVeiculoV5 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpComb", ::ncdTpComb, ncdTpComb , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoMod", ::nnrAnoMod, nnrAnoMod , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapVol", ::nvlCapVol, nvlCapVol , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPeso", ::nvlCapPeso, nvlCapPeso , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlOdometro", ::nvlOdometro, nvlOdometro , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrChassi", ::cnrChassi, cnrChassi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRenavam", ::cnrRenavam, cnrRenavam , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCert", ::cnrCert, cnrCert , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtEmis", ::cdtEmis, cdtEmis , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtTransf", ::cdtTransf, cdtTransf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemProp", ::ncdpaisorigemProp, ncdpaisorigemProp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOrgaEmisRG", ::ncdOrgaEmisRG, ncdOrgaEmisRG , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtExped", ::cdtExped, cdtExped , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCGCCPF", ::cnrCGCCPF, cnrCGCCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrIdent", ::cnrIdent, cnrIdent , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisNac", ::ncdPaisNac, ncdPaisNac , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdNaturalidade", ::ncdNaturalidade, ncdNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtNasc", ::cdtNasc, cdtNasc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNome", ::cdsNome, cdsNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsPai", ::cdsPai, cdsPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsMae", ::cdsMae, cdsMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsConjuge", ::cdsConjuge, cdsConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flSexo", ::cflSexo, cflSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCid", ::ncdCid, ncdCid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsRua", ::cdsRua, cdsRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRua", ::cnrRua, cnrRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsBairro", ::cdsBairro, cdsBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsComplRua", ::cdsComplRua, cdsComplRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCEP", ::cnrCEP, cnrCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone1", ::cnrFone1, cnrFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone2", ::cnrFone2, cnrFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFax", ::cnrFax, cnrFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsEmail", ::cdsEmail, cdsEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea2", ::ncdEmpRastrea2, ncdEmpRastrea2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr2", ::ccdEnderRastr2, ccdEnderRastr2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoMapa", ::cdtVctoMapa, cdtVctoMapa , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCapacitacao", ::cdtVctoCapacitacao, cdtVctoCapacitacao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCalibragem", ::cdtVctoCalibragem, cdtVctoCalibragem , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPallets", ::nvlCapPallets, nvlCapPallets , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlTara", ::nvlTara, nvlTara , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraKm", ::nnrMetaFinanceiraKm, nnrMetaFinanceiraKm , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraRs", ::nnrMetaFinanceiraRs, nnrMetaFinanceiraRs , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCNPJCPFAlienador", ::cnrCNPJCPFAlienador, cnrCNPJCPFAlienador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNomeAlienador", ::cdsNomeAlienador, cdsNomeAlienador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("antt", ::cantt, cantt , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarVeiculoV5>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarVeiculoV5",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarVeiculoV5Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARVEICULOV5RESPONSE:_SGRGERARVEICULOV5RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarVeiculoV6 of Service WSsgrOpentech

WSMETHOD sgrGerarVeiculoV6 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpComb,ncdTpVeic,ncdCor,nnrAnoFab,nnrAnoMod,ncdTipoCar,nvlCapVol,nvlCapPeso,nvlOdometro,ncdCidLicencia,cnrPlaca,cnrFrota,cnrChassi,cnrRenavam,cnrCert,cdtEmis,cdtTransf,ncdpaisorigemProp,ncdOrgaEmisRG,cdtExped,cnrCGCCPF,cnrIdent,ncdPaisNac,ncdNaturalidade,cdtNasc,cdsNome,cdsPai,cdsMae,cdsConjuge,cflSexo,ncdCid,cdsRua,cnrRua,cdsBairro,cdsComplRua,cnrCEP,cnrDDD1,cnrFone1,cnrDDD2,cnrFone2,cnrDDDFax,cnrFax,cdsEmail,ncdEmpRastrea,ccdEnderRastr,ncdEmpRastrea2,ccdEnderRastr2,cdtVctoMapa,cdtVctoCapacitacao,cdtVctoCalibragem,nvlCapPallets,nvlTara,cflVinculo,nnrMetaFinanceiraKm,nnrMetaFinanceiraRs,cnrCNPJCPFAlienador,cdsNomeAlienador,oWSacessorios,cantt WSRECEIVE oWSsgrGerarVeiculoV6Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarVeiculoV6 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpComb", ::ncdTpComb, ncdTpComb , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoMod", ::nnrAnoMod, nnrAnoMod , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapVol", ::nvlCapVol, nvlCapVol , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPeso", ::nvlCapPeso, nvlCapPeso , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlOdometro", ::nvlOdometro, nvlOdometro , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrChassi", ::cnrChassi, cnrChassi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRenavam", ::cnrRenavam, cnrRenavam , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCert", ::cnrCert, cnrCert , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtEmis", ::cdtEmis, cdtEmis , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtTransf", ::cdtTransf, cdtTransf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemProp", ::ncdpaisorigemProp, ncdpaisorigemProp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOrgaEmisRG", ::ncdOrgaEmisRG, ncdOrgaEmisRG , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtExped", ::cdtExped, cdtExped , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCGCCPF", ::cnrCGCCPF, cnrCGCCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrIdent", ::cnrIdent, cnrIdent , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisNac", ::ncdPaisNac, ncdPaisNac , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdNaturalidade", ::ncdNaturalidade, ncdNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtNasc", ::cdtNasc, cdtNasc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNome", ::cdsNome, cdsNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsPai", ::cdsPai, cdsPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsMae", ::cdsMae, cdsMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsConjuge", ::cdsConjuge, cdsConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flSexo", ::cflSexo, cflSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCid", ::ncdCid, ncdCid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsRua", ::cdsRua, cdsRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRua", ::cnrRua, cnrRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsBairro", ::cdsBairro, cdsBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsComplRua", ::cdsComplRua, cdsComplRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCEP", ::cnrCEP, cnrCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrDDD1", ::cnrDDD1, cnrDDD1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone1", ::cnrFone1, cnrFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrDDD2", ::cnrDDD2, cnrDDD2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone2", ::cnrFone2, cnrFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrDDDFax", ::cnrDDDFax, cnrDDDFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFax", ::cnrFax, cnrFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsEmail", ::cdsEmail, cdsEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea2", ::ncdEmpRastrea2, ncdEmpRastrea2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr2", ::ccdEnderRastr2, ccdEnderRastr2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoMapa", ::cdtVctoMapa, cdtVctoMapa , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCapacitacao", ::cdtVctoCapacitacao, cdtVctoCapacitacao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCalibragem", ::cdtVctoCalibragem, cdtVctoCalibragem , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPallets", ::nvlCapPallets, nvlCapPallets , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlTara", ::nvlTara, nvlTara , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraKm", ::nnrMetaFinanceiraKm, nnrMetaFinanceiraKm , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraRs", ::nnrMetaFinanceiraRs, nnrMetaFinanceiraRs , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCNPJCPFAlienador", ::cnrCNPJCPFAlienador, cnrCNPJCPFAlienador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNomeAlienador", ::cdsNomeAlienador, cdsNomeAlienador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("antt", ::cantt, cantt , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarVeiculoV6>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarVeiculoV6",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarVeiculoV6Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARVEICULOV6RESPONSE:_SGRGERARVEICULOV6RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAtualizarDocumentoAE of Service WSsgrOpentech

WSMETHOD sgrAtualizarDocumentoAE WSSEND cchaveacesso,ncdpas,ncdclienteopentech,ncdviagem,ntpdoc,cnrdoc,ncdcampo,cconteudo WSRECEIVE oWSsgrAtualizarDocumentoAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAtualizarDocumentoAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdclienteopentech", ::ncdclienteopentech, ncdclienteopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tpdoc", ::ntpdoc, ntpdoc , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdoc", ::cnrdoc, cnrdoc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcampo", ::ncdcampo, ncdcampo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("conteudo", ::cconteudo, cconteudo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAtualizarDocumentoAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAtualizarDocumentoAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAtualizarDocumentoAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRATUALIZARDOCUMENTOAERESPONSE:_SGRATUALIZARDOCUMENTOAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarHashCliente of Service WSsgrOpentech

WSMETHOD sgrGerarHashCliente WSSEND cchaveacesso,ncdpas,ncdclienteopentech,ncdviag WSRECEIVE csgrGerarHashClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarHashCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdclienteopentech", ::ncdclienteopentech, ncdclienteopentech , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviag", ::ncdviag, ncdviag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarHashCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarHashCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::csgrGerarHashClienteResult :=  WSAdvValue( oXmlRet,"_SGRGERARHASHCLIENTERESPONSE:_SGRGERARHASHCLIENTERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrEdicaoDocumentoV2 of Service WSsgrOpentech

WSMETHOD sgrEdicaoDocumentoV2 WSSEND ncdDoc,ncdViag,cpDocProdutoValor,cchaveAcesso,ncdOp,ncdPAS,ncdCli,cpViagProdutoValor WSRECEIVE oWSsgrEdicaoDocumentoV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrEdicaoDocumentoV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("cdDoc", ::ncdDoc, ncdDoc , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocProdutoValor", ::cpDocProdutoValor, cpDocProdutoValor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("chaveAcesso", ::cchaveAcesso, cchaveAcesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOp", ::ncdOp, ncdOp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPAS", ::ncdPAS, ncdPAS , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCli", ::ncdCli, ncdCli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pViagProdutoValor", ::cpViagProdutoValor, cpViagProdutoValor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrEdicaoDocumentoV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrEdicaoDocumentoV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrEdicaoDocumentoV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGREDICAODOCUMENTOV2RESPONSE:_SGREDICAODOCUMENTOV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrLogin of Service WSsgrOpentech

WSMETHOD sgrLogin WSSEND cusuario,csenha,cdominio WSRECEIVE oWSsgrLoginResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrLogin xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("usuario", ::cusuario, cusuario , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("senha", ::csenha, csenha , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dominio", ::cdominio, cdominio , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrLogin>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrLogin",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrLoginResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLOGINRESPONSE:_SGRLOGINRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaLogotipos of Service WSsgrOpentech

WSMETHOD sgrListaLogotipos WSSEND cchaveacesso,ncdpas,ncdoperacao WSRECEIVE oWSsgrListaLogotiposResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaLogotipos xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdoperacao", ::ncdoperacao, ncdoperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaLogotipos>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaLogotipos",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaLogotiposResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTALOGOTIPOSRESPONSE:_SGRLISTALOGOTIPOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaPASUsuario of Service WSsgrOpentech

WSMETHOD sgrListaPASUsuario WSSEND cchaveacesso WSRECEIVE oWSsgrListaPASUsuarioResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaPASUsuario xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaPASUsuario>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaPASUsuario",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaPASUsuarioResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAPASUSUARIORESPONSE:_SGRLISTAPASUSUARIORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaEmpresasPASUsuario of Service WSsgrOpentech

WSMETHOD sgrListaEmpresasPASUsuario WSSEND cchaveacesso,ncdpas WSRECEIVE oWSsgrListaEmpresasPASUsuarioResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaEmpresasPASUsuario xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaEmpresasPASUsuario>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaEmpresasPASUsuario",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaEmpresasPASUsuarioResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAEMPRESASPASUSUARIORESPONSE:_SGRLISTAEMPRESASPASUSUARIORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrVerificaPAS of Service WSsgrOpentech

WSMETHOD sgrVerificaPAS WSSEND cPAS WSRECEIVE oWSsgrVerificaPASResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrVerificaPAS xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("PAS", ::cPAS, cPAS , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrVerificaPAS>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrVerificaPAS",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrVerificaPASResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRVERIFICAPASRESPONSE:_SGRVERIFICAPASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrVerificaCombEsc of Service WSsgrOpentech

WSMETHOD sgrVerificaCombEsc WSSEND ncdViag WSRECEIVE oWSsgrVerificaCombEscResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrVerificaCombEsc xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrVerificaCombEsc>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrVerificaCombEsc",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrVerificaCombEscResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRVERIFICACOMBESCRESPONSE:_SGRVERIFICACOMBESCRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrVerificaHorarioParaRodar of Service WSsgrOpentech

WSMETHOD sgrVerificaHorarioParaRodar WSSEND ncdViag WSRECEIVE oWSsgrVerificaHorarioParaRodarResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrVerificaHorarioParaRodar xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrVerificaHorarioParaRodar>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrVerificaHorarioParaRodar",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrVerificaHorarioParaRodarResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRVERIFICAHORARIOPARARODARRESPONSE:_SGRVERIFICAHORARIOPARARODARRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaImagens of Service WSsgrOpentech

WSMETHOD sgrListaImagens WSSEND cPAS WSRECEIVE oWSsgrListaImagensResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaImagens xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("PAS", ::cPAS, cPAS , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaImagens>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaImagens",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaImagensResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAIMAGENSRESPONSE:_SGRLISTAIMAGENSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaPF of Service WSsgrOpentech

WSMETHOD sgrRetornaPF WSSEND cchaveacesso,ncdpas,ncdPaisOrigem,cnrDocumento,ncdcli WSRECEIVE oWSsgrRetornaPFResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaPF xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisOrigem", ::ncdPaisOrigem, ncdPaisOrigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrDocumento", ::cnrDocumento, cnrDocumento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcli", ::ncdcli, ncdcli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaPF>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaPF",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaPFResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAPFRESPONSE:_SGRRETORNAPFRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaUnidades of Service WSsgrOpentech

WSMETHOD sgrRetornaUnidades WSSEND cchaveacesso,ncdpas,ncdcliente,nqtregistros,cdsconteudo WSRECEIVE oWSsgrRetornaUnidadesResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaUnidades xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("qtregistros", ::nqtregistros, nqtregistros , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsconteudo", ::cdsconteudo, cdsconteudo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaUnidades>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaUnidades",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaUnidadesResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAUNIDADESRESPONSE:_SGRRETORNAUNIDADESRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaPJ of Service WSsgrOpentech

WSMETHOD sgrRetornaPJ WSSEND cchaveacesso,ncdpas,ncdPaisOrigem,cnrDocumento WSRECEIVE oWSsgrRetornaPJResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaPJ xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisOrigem", ::ncdPaisOrigem, ncdPaisOrigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrDocumento", ::cnrDocumento, cnrDocumento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaPJ>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaPJ",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaPJResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAPJRESPONSE:_SGRRETORNAPJRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposSensoresTemperatura of Service WSsgrOpentech

WSMETHOD sgrListaTiposSensoresTemperatura WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposSensoresTemperaturaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposSensoresTemperatura xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposSensoresTemperatura>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposSensoresTemperatura",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposSensoresTemperaturaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSSENSORESTEMPERATURARESPONSE:_SGRLISTATIPOSSENSORESTEMPERATURARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAtualizaSensoresTemperaturaVeiculo of Service WSsgrOpentech

WSMETHOD sgrAtualizaSensoresTemperaturaVeiculo WSSEND cchaveacesso,ncdpas,ncdpaisorigem,cnrplaca,oWSsensores WSRECEIVE oWSsgrAtualizaSensoresTemperaturaVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAtualizaSensoresTemperaturaVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sensores", ::oWSsensores, oWSsensores , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAtualizaSensoresTemperaturaVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAtualizaSensoresTemperaturaVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAtualizaSensoresTemperaturaVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRATUALIZASENSORESTEMPERATURAVEICULORESPONSE:_SGRATUALIZASENSORESTEMPERATURAVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaVeic of Service WSsgrOpentech

WSMETHOD sgrRetornaVeic WSSEND cchaveacesso,ncdpas,ncdPaisOrigem,cnrplaca WSRECEIVE oWSsgrRetornaVeicResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaVeic xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisOrigem", ::ncdPaisOrigem, ncdPaisOrigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaVeic>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaVeic",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaVeicResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAVEICRESPONSE:_SGRRETORNAVEICRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaVeicV2 of Service WSsgrOpentech

WSMETHOD sgrRetornaVeicV2 WSSEND cchaveacesso,ncdcliente,ncdpas,ncdPaisOrigem,cnrplaca WSRECEIVE oWSsgrRetornaVeicV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaVeicV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisOrigem", ::ncdPaisOrigem, ncdPaisOrigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaVeicV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaVeicV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaVeicV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAVEICV2RESPONSE:_SGRRETORNAVEICV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrEnviaPesquisaVeic of Service WSsgrOpentech

WSMETHOD sgrEnviaPesquisaVeic WSSEND cchaveacesso,ncdpas,ncdcliente,ncdveic WSRECEIVE oWSsgrEnviaPesquisaVeicResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrEnviaPesquisaVeic xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdveic", ::ncdveic, ncdveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrEnviaPesquisaVeic>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrEnviaPesquisaVeic",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrEnviaPesquisaVeicResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRENVIAPESQUISAVEICRESPONSE:_SGRENVIAPESQUISAVEICRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrEnviaPesquisaVeicV2 of Service WSsgrOpentech

WSMETHOD sgrEnviaPesquisaVeicV2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdveic,cemailretorno WSRECEIVE oWSsgrEnviaPesquisaVeicV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrEnviaPesquisaVeicV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdveic", ::ncdveic, ncdveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("emailretorno", ::cemailretorno, cemailretorno , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrEnviaPesquisaVeicV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrEnviaPesquisaVeicV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrEnviaPesquisaVeicV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRENVIAPESQUISAVEICV2RESPONSE:_SGRENVIAPESQUISAVEICV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrEnviaPesquisaExpressaVeic of Service WSsgrOpentech

WSMETHOD sgrEnviaPesquisaExpressaVeic WSSEND cchaveacesso,ncdpas,ncdcliente,ncdveic,cemailretorno WSRECEIVE oWSsgrEnviaPesquisaExpressaVeicResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrEnviaPesquisaExpressaVeic xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdveic", ::ncdveic, ncdveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("emailretorno", ::cemailretorno, cemailretorno , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrEnviaPesquisaExpressaVeic>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrEnviaPesquisaExpressaVeic",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrEnviaPesquisaExpressaVeicResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRENVIAPESQUISAEXPRESSAVEICRESPONSE:_SGRENVIAPESQUISAEXPRESSAVEICRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrEnviaPesquisaPF of Service WSsgrOpentech

WSMETHOD sgrEnviaPesquisaPF WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpessoa WSRECEIVE oWSsgrEnviaPesquisaPFResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrEnviaPesquisaPF xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpessoa", ::ncdpessoa, ncdpessoa , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrEnviaPesquisaPF>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrEnviaPesquisaPF",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrEnviaPesquisaPFResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRENVIAPESQUISAPFRESPONSE:_SGRENVIAPESQUISAPFRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrEnviaPesquisaPFV2 of Service WSsgrOpentech

WSMETHOD sgrEnviaPesquisaPFV2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpessoa,cemailretorno WSRECEIVE oWSsgrEnviaPesquisaPFV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrEnviaPesquisaPFV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpessoa", ::ncdpessoa, ncdpessoa , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("emailretorno", ::cemailretorno, cemailretorno , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrEnviaPesquisaPFV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrEnviaPesquisaPFV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrEnviaPesquisaPFV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRENVIAPESQUISAPFV2RESPONSE:_SGRENVIAPESQUISAPFV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrEnviaPesquisaExpressaPF of Service WSsgrOpentech

WSMETHOD sgrEnviaPesquisaExpressaPF WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpessoa,cemailretorno WSRECEIVE oWSsgrEnviaPesquisaExpressaPFResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrEnviaPesquisaExpressaPF xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpessoa", ::ncdpessoa, ncdpessoa , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("emailretorno", ::cemailretorno, cemailretorno , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrEnviaPesquisaExpressaPF>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrEnviaPesquisaExpressaPF",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrEnviaPesquisaExpressaPFResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRENVIAPESQUISAEXPRESSAPFRESPONSE:_SGRENVIAPESQUISAEXPRESSAPFRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrConsultaVeic of Service WSsgrOpentech

WSMETHOD sgrConsultaVeic WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,cnrplaca WSRECEIVE oWSsgrConsultaVeicResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrConsultaVeic xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrConsultaVeic>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrConsultaVeic",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrConsultaVeicResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCONSULTAVEICRESPONSE:_SGRCONSULTAVEICRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrConsultaPF of Service WSsgrOpentech

WSMETHOD sgrConsultaPF WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,cnrdocumento WSRECEIVE oWSsgrConsultaPFResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrConsultaPF xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocumento", ::cnrdocumento, cnrdocumento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrConsultaPF>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrConsultaPF",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrConsultaPFResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCONSULTAPFRESPONSE:_SGRCONSULTAPFRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaCidades of Service WSsgrOpentech

WSMETHOD sgrListaCidades WSSEND cchaveacesso WSRECEIVE oWSsgrListaCidadesResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaCidades xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaCidades>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaCidades",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaCidadesResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTACIDADESRESPONSE:_SGRLISTACIDADESRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaCidadesCliente of Service WSsgrOpentech

WSMETHOD sgrListaCidadesCliente WSSEND cchaveacesso,ncdpas,ncdcliente,ctipo WSRECEIVE oWSsgrListaCidadesClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaCidadesCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipo", ::ctipo, ctipo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaCidadesCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaCidadesCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaCidadesClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTACIDADESCLIENTERESPONSE:_SGRLISTACIDADESCLIENTERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionaPFPJDocsAE of Service WSsgrOpentech

WSMETHOD sgrAdicionaPFPJDocsAE WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,oWSdocumentos WSRECEIVE oWSsgrAdicionaPFPJDocsAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionaPFPJDocsAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumento", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionaPFPJDocsAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionaPFPJDocsAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionaPFPJDocsAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONAPFPJDOCSAERESPONSE:_SGRADICIONAPFPJDOCSAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionaDocsAE of Service WSsgrOpentech

WSMETHOD sgrAdicionaDocsAE WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,oWSdocumentos WSRECEIVE oWSsgrAdicionaDocsAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionaDocsAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumentoProdutos", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionaDocsAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionaDocsAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionaDocsAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONADOCSAERESPONSE:_SGRADICIONADOCSAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaRotas of Service WSsgrOpentech

WSMETHOD sgrListaRotas WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaRotasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaRotas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaRotas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaRotas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaRotasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAROTASRESPONSE:_SGRLISTAROTASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaAEporData of Service WSsgrOpentech

WSMETHOD sgrListaAEporData WSSEND cchaveacesso,ncdpas,ncdcliente,cdatainicial,cdatafinal,ntipo,cplaca,ncdDest WSRECEIVE oWSsgrListaAEporDataResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaAEporData xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("datainicial", ::cdatainicial, cdatainicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("datafinal", ::cdatafinal, cdatafinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipo", ::ntipo, ntipo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("placa", ::cplaca, cplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdDest", ::ncdDest, ncdDest , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaAEporData>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaAEporData",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaAEporDataResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAAEPORDATARESPONSE:_SGRLISTAAEPORDATARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaPontosRota of Service WSsgrOpentech

WSMETHOD sgrListaPontosRota WSSEND cchaveacesso,ncdpas,ncdcliente,ncdrota,ncdcidorigem,ncdciddestino WSRECEIVE oWSsgrListaPontosRotaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaPontosRota xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidorigem", ::ncdcidorigem, ncdcidorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaPontosRota>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaPontosRota",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaPontosRotaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAPONTOSROTARESPONSE:_SGRLISTAPONTOSROTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTrechosRota of Service WSsgrOpentech

WSMETHOD sgrListaTrechosRota WSSEND cchaveacesso,ncdpas,ncdcliente,ncdrota WSRECEIVE oWSsgrListaTrechosRotaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTrechosRota xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTrechosRota>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTrechosRota",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTrechosRotaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATRECHOSROTARESPONSE:_SGRLISTATRECHOSROTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaParametrosTemperatura of Service WSsgrOpentech

WSMETHOD sgrListaParametrosTemperatura WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaParametrosTemperaturaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaParametrosTemperatura xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaParametrosTemperatura>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaParametrosTemperatura",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaParametrosTemperaturaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAPARAMETROSTEMPERATURARESPONSE:_SGRLISTAPARAMETROSTEMPERATURARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAtualizaParametrosTemperatura of Service WSsgrOpentech

WSMETHOD sgrAtualizaParametrosTemperatura WSSEND cchaveacesso,ncdpas,ncdcliente,ncdtpsenstemp,nvltolerasup,nvlidealsup,nvlidealinf,nvltolerainf WSRECEIVE oWSsgrAtualizaParametrosTemperaturaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAtualizaParametrosTemperatura xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtpsenstemp", ::ncdtpsenstemp, ncdtpsenstemp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vltolerasup", ::nvltolerasup, nvltolerasup , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlidealsup", ::nvlidealsup, nvlidealsup , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlidealinf", ::nvlidealinf, nvlidealinf , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vltolerainf", ::nvltolerainf, nvltolerainf , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAtualizaParametrosTemperatura>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAtualizaParametrosTemperatura",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAtualizaParametrosTemperaturaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRATUALIZAPARAMETROSTEMPERATURARESPONSE:_SGRATUALIZAPARAMETROSTEMPERATURARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaCidadesRota of Service WSsgrOpentech

WSMETHOD sgrListaCidadesRota WSSEND cchaveacesso,ncdpas,ncdcliente,ncdrota WSRECEIVE oWSsgrListaCidadesRotaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaCidadesRota xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaCidadesRota>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaCidadesRota",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaCidadesRotaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTACIDADESROTARESPONSE:_SGRLISTACIDADESROTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaProdutos of Service WSsgrOpentech

WSMETHOD sgrListaProdutos WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaProdutosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaProdutos xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaProdutos>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaProdutos",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaProdutosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAPRODUTOSRESPONSE:_SGRLISTAPRODUTOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaPais of Service WSsgrOpentech

WSMETHOD sgrListaPais WSSEND cchaveacesso WSRECEIVE oWSsgrListaPaisResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaPais xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaPais>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaPais",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaPaisResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAPAISRESPONSE:_SGRLISTAPAISRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaCategoriaCNH of Service WSsgrOpentech

WSMETHOD sgrListaCategoriaCNH WSSEND cchaveacesso WSRECEIVE oWSsgrListaCategoriaCNHResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaCategoriaCNH xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaCategoriaCNH>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaCategoriaCNH",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaCategoriaCNHResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTACATEGORIACNHRESPONSE:_SGRLISTACATEGORIACNHRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTransportadoras of Service WSsgrOpentech

WSMETHOD sgrListaTransportadoras WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaTransportadorasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTransportadoras xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTransportadoras>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTransportadoras",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTransportadorasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTransportadorasTotal of Service WSsgrOpentech

WSMETHOD sgrListaTransportadorasTotal WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaTransportadorasTotalResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTransportadorasTotal xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTransportadorasTotal>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTransportadorasTotal",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTransportadorasTotalResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATRANSPORTADORASTOTALRESPONSE:_SGRLISTATRANSPORTADORASTOTALRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaDestinatarios of Service WSsgrOpentech

WSMETHOD sgrListaDestinatarios WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaDestinatariosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaDestinatarios xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaDestinatarios>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaDestinatarios",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaDestinatariosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTADESTINATARIOSRESPONSE:_SGRLISTADESTINATARIOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaUnidadesCliente of Service WSsgrOpentech

WSMETHOD sgrListaUnidadesCliente WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaUnidadesClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaUnidadesCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaUnidadesCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaUnidadesCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaUnidadesClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAUNIDADESCLIENTERESPONSE:_SGRLISTAUNIDADESCLIENTERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaOperacoesCliente of Service WSsgrOpentech

WSMETHOD sgrListaOperacoesCliente WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaOperacoesClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaOperacoesCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaOperacoesCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaOperacoesCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaOperacoesClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAOPERACOESCLIENTERESPONSE:_SGRLISTAOPERACOESCLIENTERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaBanco of Service WSsgrOpentech

WSMETHOD sgrListaBanco WSSEND cchaveacesso WSRECEIVE oWSsgrListaBancoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaBanco xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaBanco>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaBanco",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaBancoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTABANCORESPONSE:_SGRLISTABANCORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaEmbarcadores of Service WSsgrOpentech

WSMETHOD sgrListaEmbarcadores WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaEmbarcadoresResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaEmbarcadores xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaEmbarcadores>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaEmbarcadores",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaEmbarcadoresResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAEMBARCADORESRESPONSE:_SGRLISTAEMBARCADORESRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrProcuraCidade of Service WSsgrOpentech

WSMETHOD sgrProcuraCidade WSSEND cchaveacesso,ctipopesquisa,cparametro WSRECEIVE oWSsgrProcuraCidadeResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrProcuraCidade xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipopesquisa", ::ctipopesquisa, ctipopesquisa , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("parametro", ::cparametro, cparametro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrProcuraCidade>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrProcuraCidade",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrProcuraCidadeResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRPROCURACIDADERESPONSE:_SGRPROCURACIDADERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrProcuraRota of Service WSsgrOpentech

WSMETHOD sgrProcuraRota WSSEND cchaveacesso,ncdpas,ncdcliente,ctipopesquisa,cparametro WSRECEIVE oWSsgrProcuraRotaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrProcuraRota xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipopesquisa", ::ctipopesquisa, ctipopesquisa , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("parametro", ::cparametro, cparametro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrProcuraRota>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrProcuraRota",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrProcuraRotaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRPROCURAROTARESPONSE:_SGRPROCURAROTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaRotaOriDest of Service WSsgrOpentech

WSMETHOD sgrRetornaRotaOriDest WSSEND cchaveacesso,ncdpas,ncdcliente,ncdcidorigem,ncdciddestino WSRECEIVE oWSsgrRetornaRotaOriDestResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaRotaOriDest xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidorigem", ::ncdcidorigem, ncdcidorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaRotaOriDest>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaRotaOriDest",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaRotaOriDestResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAROTAORIDESTRESPONSE:_SGRRETORNAROTAORIDESTRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarAE of Service WSsgrOpentech

WSMETHOD sgrGerarAE WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigemcavalo,cnrplacacavalo,ncdpaisorigemcarreta1,cnrplacacarreta1,ncdpaisorigemcarreta2,cnrplacacarreta2,ncdpaisorigemmot1,cnrdocmotorista1,ncdpaisorigemmot2,cnrdocmotorista2,cnomemot1,cnomemot2,ccdvincmot1,ccdvincmot2,cdtprevini,cdtprevfim,crastreadorcavalo,ncdemprastrcavalo,crastreadorcarreta1,ncdemprastrcarreta1,ncdcidorigem,ncdciddestino,ncdrota,nvlcarga,ncdtransp,cnrfonecel,ncdtipooperacao,ncdembarcador,cnrcontrolecarga,oWSprodutos,oWSdocumentos,oWSparadas,oWSsensorestemperatura WSRECEIVE oWSsgrGerarAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcavalo", ::ncdpaisorigemcavalo, ncdpaisorigemcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacavalo", ::cnrplacacavalo, cnrplacacavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta1", ::ncdpaisorigemcarreta1, ncdpaisorigemcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta1", ::cnrplacacarreta1, cnrplacacarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemcarreta2", ::ncdpaisorigemcarreta2, ncdpaisorigemcarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplacacarreta2", ::cnrplacacarreta2, cnrplacacarreta2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot1", ::ncdpaisorigemmot1, ncdpaisorigemmot1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista1", ::cnrdocmotorista1, cnrdocmotorista1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemmot2", ::ncdpaisorigemmot2, ncdpaisorigemmot2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrdocmotorista2", ::cnrdocmotorista2, cnrdocmotorista2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot1", ::cnomemot1, cnomemot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nomemot2", ::cnomemot2, cnomemot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot1", ::ccdvincmot1, ccdvincmot1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdvincmot2", ::ccdvincmot2, ccdvincmot2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevini", ::cdtprevini, cdtprevini , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtprevfim", ::cdtprevfim, cdtprevfim , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcavalo", ::crastreadorcavalo, crastreadorcavalo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcavalo", ::ncdemprastrcavalo, ncdemprastrcavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("rastreadorcarreta1", ::crastreadorcarreta1, crastreadorcarreta1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdemprastrcarreta1", ::ncdemprastrcarreta1, ncdemprastrcarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcidorigem", ::ncdcidorigem, ncdcidorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdciddestino", ::ncdciddestino, ncdciddestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlcarga", ::nvlcarga, nvlcarga , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfonecel", ::cnrfonecel, cnrfonecel , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtipooperacao", ::ncdtipooperacao, ncdtipooperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdembarcador", ::ncdembarcador, ncdembarcador , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("produtos", ::oWSprodutos, oWSprodutos , "ArrayOfSgrProduto", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("documentos", ::oWSdocumentos, oWSdocumentos , "ArrayOfSgrDocumento", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("paradas", ::oWSparadas, oWSparadas , "ArrayOfSgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sensorestemperatura", ::oWSsensorestemperatura, oWSsensorestemperatura , "ArrayOfSgrSensorTemperatura", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARAERESPONSE:_SGRGERARAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaOrgaoEmissorRG of Service WSsgrOpentech

WSMETHOD sgrListaOrgaoEmissorRG WSSEND cchaveacesso WSRECEIVE oWSsgrListaOrgaoEmissorRGResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaOrgaoEmissorRG xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaOrgaoEmissorRG>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaOrgaoEmissorRG",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaOrgaoEmissorRGResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAORGAOEMISSORRGRESPONSE:_SGRLISTAORGAOEMISSORRGRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaMarcas of Service WSsgrOpentech

WSMETHOD sgrListaMarcas WSSEND cchaveacesso WSRECEIVE oWSsgrListaMarcasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaMarcas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaMarcas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaMarcas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaMarcasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAMARCASRESPONSE:_SGRLISTAMARCASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaModelos of Service WSsgrOpentech

WSMETHOD sgrListaModelos WSSEND cchaveacesso,ncdmarcaveic WSRECEIVE oWSsgrListaModelosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaModelos xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdmarcaveic", ::ncdmarcaveic, ncdmarcaveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaModelos>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaModelos",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaModelosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAMODELOSRESPONSE:_SGRLISTAMODELOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrColetaEntregaReservaContato of Service WSsgrOpentech

WSMETHOD sgrColetaEntregaReservaContato WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,ncdsolicitacont WSRECEIVE oWSsgrColetaEntregaReservaContatoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrColetaEntregaReservaContato xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdsolicitacont", ::ncdsolicitacont, ncdsolicitacont , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrColetaEntregaReservaContato>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrColetaEntregaReservaContato",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrColetaEntregaReservaContatoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCOLETAENTREGARESERVACONTATORESPONSE:_SGRCOLETAENTREGARESERVACONTATORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrColetaEntregaLiberaContato of Service WSsgrOpentech

WSMETHOD sgrColetaEntregaLiberaContato WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,ncdsolicitacont WSRECEIVE oWSsgrColetaEntregaLiberaContatoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrColetaEntregaLiberaContato xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdsolicitacont", ::ncdsolicitacont, ncdsolicitacont , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrColetaEntregaLiberaContato>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrColetaEntregaLiberaContato",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrColetaEntregaLiberaContatoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCOLETAENTREGALIBERACONTATORESPONSE:_SGRCOLETAENTREGALIBERACONTATORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaUF of Service WSsgrOpentech

WSMETHOD sgrListaUF WSSEND cchaveacesso WSRECEIVE oWSsgrListaUFResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaUF xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaUF>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaUF",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaUFResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAUFRESPONSE:_SGRLISTAUFRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaEstadoCivil of Service WSsgrOpentech

WSMETHOD sgrListaEstadoCivil WSSEND cchaveacesso WSRECEIVE oWSsgrListaEstadoCivilResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaEstadoCivil xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaEstadoCivil>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaEstadoCivil",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaEstadoCivilResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAESTADOCIVILRESPONSE:_SGRLISTAESTADOCIVILRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTipoRelacionamento of Service WSsgrOpentech

WSMETHOD sgrListaTipoRelacionamento WSSEND cchaveacesso WSRECEIVE oWSsgrListaTipoRelacionamentoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTipoRelacionamento xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTipoRelacionamento>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTipoRelacionamento",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTipoRelacionamentoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPORELACIONAMENTORESPONSE:_SGRLISTATIPORELACIONAMENTORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaNacionalidade of Service WSsgrOpentech

WSMETHOD sgrListaNacionalidade WSSEND cchaveacesso WSRECEIVE oWSsgrListaNacionalidadeResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaNacionalidade xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaNacionalidade>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaNacionalidade",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaNacionalidadeResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTANACIONALIDADERESPONSE:_SGRLISTANACIONALIDADERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrColetaEntregaAdicionaContato of Service WSsgrOpentech

WSMETHOD sgrColetaEntregaAdicionaContato WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem,ncdsolicitacont,cdtcontato,nsitcontato,cobservacao WSRECEIVE oWSsgrColetaEntregaAdicionaContatoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrColetaEntregaAdicionaContato xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdsolicitacont", ::ncdsolicitacont, ncdsolicitacont , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtcontato", ::cdtcontato, cdtcontato , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("sitcontato", ::nsitcontato, nsitcontato , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("observacao", ::cobservacao, cobservacao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrColetaEntregaAdicionaContato>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrColetaEntregaAdicionaContato",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrColetaEntregaAdicionaContatoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCOLETAENTREGAADICIONACONTATORESPONSE:_SGRCOLETAENTREGAADICIONACONTATORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrColetaEntregaListaObservacoes of Service WSsgrOpentech

WSMETHOD sgrColetaEntregaListaObservacoes WSSEND cchaveacesso,ncdpas,ncdcliente,ncdsolicitacont WSRECEIVE oWSsgrColetaEntregaListaObservacoesResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrColetaEntregaListaObservacoes xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdsolicitacont", ::ncdsolicitacont, ncdsolicitacont , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrColetaEntregaListaObservacoes>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrColetaEntregaListaObservacoes",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrColetaEntregaListaObservacoesResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCOLETAENTREGALISTAOBSERVACOESRESPONSE:_SGRCOLETAENTREGALISTAOBSERVACOESRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrColetaEntregaListaReservaContato of Service WSsgrOpentech

WSMETHOD sgrColetaEntregaListaReservaContato WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrColetaEntregaListaReservaContatoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrColetaEntregaListaReservaContato xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrColetaEntregaListaReservaContato>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrColetaEntregaListaReservaContato",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrColetaEntregaListaReservaContatoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCOLETAENTREGALISTARESERVACONTATORESPONSE:_SGRCOLETAENTREGALISTARESERVACONTATORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrColetaEntregaLista of Service WSsgrOpentech

WSMETHOD sgrColetaEntregaLista WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrColetaEntregaListaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrColetaEntregaLista xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrColetaEntregaLista>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrColetaEntregaLista",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrColetaEntregaListaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRCOLETAENTREGALISTARESPONSE:_SGRCOLETAENTREGALISTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposVeiculos of Service WSsgrOpentech

WSMETHOD sgrListaTiposVeiculos WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposVeiculosResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposVeiculos xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposVeiculos>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposVeiculos",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposVeiculosResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSVEICULOSRESPONSE:_SGRLISTATIPOSVEICULOSRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaAtualizacoesEntregas of Service WSsgrOpentech

WSMETHOD sgrRetornaAtualizacoesEntregas WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrRetornaAtualizacoesEntregasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaAtualizacoesEntregas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaAtualizacoesEntregas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaAtualizacoesEntregas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaAtualizacoesEntregasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAATUALIZACOESENTREGASRESPONSE:_SGRRETORNAATUALIZACOESENTREGASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaAtualizacoesEntregasPorData of Service WSsgrOpentech

WSMETHOD sgrRetornaAtualizacoesEntregasPorData WSSEND cchaveacesso,ncdpas,ncdcliente,cdatainicial,cdatafinal WSRECEIVE oWSsgrRetornaAtualizacoesEntregasPorDataResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaAtualizacoesEntregasPorData xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("datainicial", ::cdatainicial, cdatainicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("datafinal", ::cdatafinal, cdatafinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaAtualizacoesEntregasPorData>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaAtualizacoesEntregasPorData",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaAtualizacoesEntregasPorDataResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAATUALIZACOESENTREGASPORDATARESPONSE:_SGRRETORNAATUALIZACOESENTREGASPORDATARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaCores of Service WSsgrOpentech

WSMETHOD sgrListaCores WSSEND cchaveacesso WSRECEIVE oWSsgrListaCoresResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaCores xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaCores>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaCores",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaCoresResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTACORESRESPONSE:_SGRLISTACORESRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrEdicaoDocumento of Service WSsgrOpentech

WSMETHOD sgrEdicaoDocumento WSSEND ncdDoc,ncdViag,cnrControle1,cnrControle2,cnrControle3,cnrControle4,cnrControle5,cnrControle6,cvalorDoc,cpesoV,ccarga,ldocViagem,ncdCli,ncdOp,ncdPAS,cchaveAcesso WSRECEIVE oWSsgrEdicaoDocumentoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrEdicaoDocumento xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("cdDoc", ::ncdDoc, ncdDoc , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle1", ::cnrControle1, cnrControle1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle2", ::cnrControle2, cnrControle2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle3", ::cnrControle3, cnrControle3 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle4", ::cnrControle4, cnrControle4 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle5", ::cnrControle5, cnrControle5 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControle6", ::cnrControle6, cnrControle6 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("valorDoc", ::cvalorDoc, cvalorDoc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pesoV", ::cpesoV, cpesoV , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("carga", ::ccarga, ccarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("docViagem", ::ldocViagem, ldocViagem , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCli", ::ncdCli, ncdCli , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOp", ::ncdOp, ncdOp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPAS", ::ncdPAS, ncdPAS , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("chaveAcesso", ::cchaveAcesso, cchaveAcesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrEdicaoDocumento>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrEdicaoDocumento",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrEdicaoDocumentoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGREDICAODOCUMENTORESPONSE:_SGREDICAODOCUMENTORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposCarroceria of Service WSsgrOpentech

WSMETHOD sgrListaTiposCarroceria WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposCarroceriaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposCarroceria xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposCarroceria>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposCarroceria",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposCarroceriaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSCARROCERIARESPONSE:_SGRLISTATIPOSCARROCERIARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposVeiculosCarrocerias of Service WSsgrOpentech

WSMETHOD sgrListaTiposVeiculosCarrocerias WSSEND cchaveacesso,ncdtpveic WSRECEIVE oWSsgrListaTiposVeiculosCarroceriasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposVeiculosCarrocerias xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtpveic", ::ncdtpveic, ncdtpveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposVeiculosCarrocerias>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposVeiculosCarrocerias",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposVeiculosCarroceriasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSVEICULOSCARROCERIASRESPONSE:_SGRLISTATIPOSVEICULOSCARROCERIASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposAcessorio of Service WSsgrOpentech

WSMETHOD sgrListaTiposAcessorio WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposAcessorioResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposAcessorio xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposAcessorio>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposAcessorio",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposAcessorioResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSACESSORIORESPONSE:_SGRLISTATIPOSACESSORIORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposAcessorioVeiculosCarrocerias of Service WSsgrOpentech

WSMETHOD sgrListaTiposAcessorioVeiculosCarrocerias WSSEND cchaveacesso,ncdtpveic,ncdtpcar WSRECEIVE oWSsgrListaTiposAcessorioVeiculosCarroceriasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposAcessorioVeiculosCarrocerias xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtpveic", ::ncdtpveic, ncdtpveic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtpcar", ::ncdtpcar, ncdtpcar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposAcessorioVeiculosCarrocerias>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposAcessorioVeiculosCarrocerias",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposAcessorioVeiculosCarroceriasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSACESSORIOVEICULOSCARROCERIASRESPONSE:_SGRLISTATIPOSACESSORIOVEICULOSCARROCERIASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposCombustivel of Service WSsgrOpentech

WSMETHOD sgrListaTiposCombustivel WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposCombustivelResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposCombustivel xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposCombustivel>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposCombustivel",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposCombustivelResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSCOMBUSTIVELRESPONSE:_SGRLISTATIPOSCOMBUSTIVELRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaProfissao of Service WSsgrOpentech

WSMETHOD sgrListaProfissao WSSEND cchaveacesso WSRECEIVE oWSsgrListaProfissaoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaProfissao xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaProfissao>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaProfissao",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaProfissaoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAPROFISSAORESPONSE:_SGRLISTAPROFISSAORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposEstadoCivil of Service WSsgrOpentech

WSMETHOD sgrListaTiposEstadoCivil WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposEstadoCivilResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposEstadoCivil xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposEstadoCivil>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposEstadoCivil",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposEstadoCivilResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSESTADOCIVILRESPONSE:_SGRLISTATIPOSESTADOCIVILRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposSituacaoResidencia of Service WSsgrOpentech

WSMETHOD sgrListaTiposSituacaoResidencia WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposSituacaoResidenciaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposSituacaoResidencia xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposSituacaoResidencia>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposSituacaoResidencia",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposSituacaoResidenciaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSSITUACAORESIDENCIARESPONSE:_SGRLISTATIPOSSITUACAORESIDENCIARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposRelacionamento of Service WSsgrOpentech

WSMETHOD sgrListaTiposRelacionamento WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposRelacionamentoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposRelacionamento xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposRelacionamento>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposRelacionamento",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposRelacionamentoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSRELACIONAMENTORESPONSE:_SGRLISTATIPOSRELACIONAMENTORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposOperacao of Service WSsgrOpentech

WSMETHOD sgrListaTiposOperacao WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposOperacaoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposOperacao xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposOperacao>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposOperacao",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposOperacaoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSOPERACAORESPONSE:_SGRLISTATIPOSOPERACAORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposVinculoPF of Service WSsgrOpentech

WSMETHOD sgrListaTiposVinculoPF WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposVinculoPFResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposVinculoPF xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposVinculoPF>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposVinculoPF",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposVinculoPFResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSVINCULOPFRESPONSE:_SGRLISTATIPOSVINCULOPFRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTiposVinculoVeic of Service WSsgrOpentech

WSMETHOD sgrListaTiposVinculoVeic WSSEND cchaveacesso WSRECEIVE oWSsgrListaTiposVinculoVeicResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTiposVinculoVeic xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTiposVinculoVeic>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTiposVinculoVeic",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTiposVinculoVeicResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOSVINCULOVEICRESPONSE:_SGRLISTATIPOSVINCULOVEICRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaCamposOrdenacao of Service WSsgrOpentech

WSMETHOD sgrListaCamposOrdenacao WSSEND cchaveacesso WSRECEIVE oWSsgrListaCamposOrdenacaoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaCamposOrdenacao xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaCamposOrdenacao>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaCamposOrdenacao",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaCamposOrdenacaoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTACAMPOSORDENACAORESPONSE:_SGRLISTACAMPOSORDENACAORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTipoPessoaFisica of Service WSsgrOpentech

WSMETHOD sgrListaTipoPessoaFisica WSSEND cchaveacesso WSRECEIVE oWSsgrListaTipoPessoaFisicaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTipoPessoaFisica xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTipoPessoaFisica>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTipoPessoaFisica",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTipoPessoaFisicaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPOPESSOAFISICARESPONSE:_SGRLISTATIPOPESSOAFISICARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaEmpresasRastreamento of Service WSsgrOpentech

WSMETHOD sgrListaEmpresasRastreamento WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaEmpresasRastreamentoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaEmpresasRastreamento xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaEmpresasRastreamento>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaEmpresasRastreamento",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaEmpresasRastreamentoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAEMPRESASRASTREAMENTORESPONSE:_SGRLISTAEMPRESASRASTREAMENTORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaUltimaAEVeiculo of Service WSsgrOpentech

WSMETHOD sgrListaUltimaAEVeiculo WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,cnrplaca WSRECEIVE oWSsgrListaUltimaAEVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaUltimaAEVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaUltimaAEVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaUltimaAEVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaUltimaAEVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAULTIMAAEVEICULORESPONSE:_SGRLISTAULTIMAAEVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaUltimaAEControleCarga of Service WSsgrOpentech

WSMETHOD sgrListaUltimaAEControleCarga WSSEND cchaveacesso,ncdpas,ncdcliente,cnrcontrolecarga WSRECEIVE oWSsgrListaUltimaAEControleCargaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaUltimaAEControleCarga xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrcontrolecarga", ::cnrcontrolecarga, cnrcontrolecarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaUltimaAEControleCarga>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaUltimaAEControleCarga",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaUltimaAEControleCargaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTAULTIMAAECONTROLECARGARESPONSE:_SGRLISTAULTIMAAECONTROLECARGARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaPlacaVeiculo of Service WSsgrOpentech

WSMETHOD sgrRetornaPlacaVeiculo WSSEND cchaveacesso,ncdpas,ncdcliente,cnrfrota WSRECEIVE oWSsgrRetornaPlacaVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaPlacaVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrfrota", ::cnrfrota, cnrfrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaPlacaVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaPlacaVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaPlacaVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAPLACAVEICULORESPONSE:_SGRRETORNAPLACAVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaAE of Service WSsgrOpentech

WSMETHOD sgrRetornaAE WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviag WSRECEIVE oWSsgrRetornaAEResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaAE xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviag", ::ncdviag, ncdviag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaAE>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaAE",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaAEResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAAERESPONSE:_SGRRETORNAAERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRetornaAEV2 of Service WSsgrOpentech

WSMETHOD sgrRetornaAEV2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviag WSRECEIVE oWSsgrRetornaAEV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRetornaAEV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviag", ::ncdviag, ncdviag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRetornaAEV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRetornaAEV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRetornaAEV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionaRefPessoais of Service WSsgrOpentech

WSMETHOD sgrAdicionaRefPessoais WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpessoa,oWSReferencias WSRECEIVE oWSsgrAdicionaRefPessoaisResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionaRefPessoais xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpessoa", ::ncdpessoa, ncdpessoa , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Referencias", ::oWSReferencias, oWSReferencias , "ArrayOfSgrRefPessoais", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionaRefPessoais>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionaRefPessoais",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionaRefPessoaisResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONAREFPESSOAISRESPONSE:_SGRADICIONAREFPESSOAISRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAtualizaFotoPF of Service WSsgrOpentech

WSMETHOD sgrAtualizaFotoPF WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpessoa,cfoto WSRECEIVE oWSsgrAtualizaFotoPFResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAtualizaFotoPF xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpessoa", ::ncdpessoa, ncdpessoa , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("foto", ::cfoto, cfoto , "base64Binary", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAtualizaFotoPF>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAtualizaFotoPF",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAtualizaFotoPFResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRATUALIZAFOTOPFRESPONSE:_SGRATUALIZAFOTOPFRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelColetaEntregaTempoRespostaOperador of Service WSsgrOpentech

WSMETHOD sgrRelColetaEntregaTempoRespostaOperador WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicial,cdtfinal,ctiporelatorio WSRECEIVE oWSsgrRelColetaEntregaTempoRespostaOperadorResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelColetaEntregaTempoRespostaOperador xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicial", ::cdtinicial, cdtinicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfinal", ::cdtfinal, cdtfinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tiporelatorio", ::ctiporelatorio, ctiporelatorio , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelColetaEntregaTempoRespostaOperador>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelColetaEntregaTempoRespostaOperador",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelColetaEntregaTempoRespostaOperadorResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELCOLETAENTREGATEMPORESPOSTAOPERADORRESPONSE:_SGRRELCOLETAENTREGATEMPORESPOSTAOPERADORRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelRotaCliente of Service WSsgrOpentech

WSMETHOD sgrRelRotaCliente WSSEND cchaveacesso,ncdpas,ncdcliente,ctiporelatorio WSRECEIVE oWSsgrRelRotaClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelRotaCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tiporelatorio", ::ctiporelatorio, ctiporelatorio , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelRotaCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelRotaCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelRotaClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELROTACLIENTERESPONSE:_SGRRELROTACLIENTERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelPFCliente of Service WSsgrOpentech

WSMETHOD sgrRelPFCliente WSSEND cchaveacesso,ncdpas,ncdcliente,cflVinculo WSRECEIVE oWSsgrRelPFClienteResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelPFCliente xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelPFCliente>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelPFCliente",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelPFClienteResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELPFCLIENTERESPONSE:_SGRRELPFCLIENTERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelHistViagem of Service WSsgrOpentech

WSMETHOD sgrRelHistViagem WSSEND cchaveacesso,ncdpas,ncdcliente,ncdVeic,ncdCarreta1,ncdViag,cnrControleCarga,lCidade,lPtoApoio,lPtoRef,cDtInicial,cDtFinal,ncdtransp WSRECEIVE oWSsgrRelHistViagemResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelHistViagem xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdVeic", ::ncdVeic, ncdVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCarreta1", ::ncdCarreta1, ncdCarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrControleCarga", ::cnrControleCarga, cnrControleCarga , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Cidade", ::lCidade, lCidade , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoApoio", ::lPtoApoio, lPtoApoio , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoRef", ::lPtoRef, lPtoRef , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DtInicial", ::cDtInicial, cDtInicial , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DtFinal", ::cDtFinal, cDtFinal , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelHistViagem>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelHistViagem",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelHistViagemResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELHISTVIAGEMRESPONSE:_SGRRELHISTVIAGEMRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelInstRastreamento of Service WSsgrOpentech

WSMETHOD sgrRelInstRastreamento WSSEND cchaveacesso,ncdpas,ncdcliente,ncdViag,ncdOperacao,ncdVeic,cdtIni,cdtFim WSRECEIVE oWSsgrRelInstRastreamentoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelInstRastreamento xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOperacao", ::ncdOperacao, ncdOperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdVeic", ::ncdVeic, ncdVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtIni", ::cdtIni, cdtIni , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtFim", ::cdtFim, cdtFim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelInstRastreamento>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelInstRastreamento",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelInstRastreamentoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELINSTRASTREAMENTORESPONSE:_SGRRELINSTRASTREAMENTORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelProgramacao of Service WSsgrOpentech

WSMETHOD sgrRelProgramacao WSSEND cchaveacesso,ncdpas,ncdcliente,cdtIni,cdtFim,ctipo,nstatus,ccdalvo,cordem WSRECEIVE oWSsgrRelProgramacaoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelProgramacao xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtIni", ::cdtIni, cdtIni , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtFim", ::cdtFim, cdtFim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipo", ::ctipo, ctipo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("status", ::nstatus, nstatus , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdalvo", ::ccdalvo, ccdalvo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ordem", ::cordem, cordem , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelProgramacao>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelProgramacao",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelProgramacaoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELPROGRAMACAORESPONSE:_SGRRELPROGRAMACAORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelNaoConformidades of Service WSsgrOpentech

WSMETHOD sgrRelNaoConformidades WSSEND cchaveacesso,ncdpas,ncdcliente,ncdViag,ncdMot,ncdVeic,ncdTpNConf,cdtIni,cdtFim WSRECEIVE oWSsgrRelNaoConformidadesResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelNaoConformidades xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdViag", ::ncdViag, ncdViag , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdMot", ::ncdMot, ncdMot , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdVeic", ::ncdVeic, ncdVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpNConf", ::ncdTpNConf, ncdTpNConf , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtIni", ::cdtIni, cdtIni , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtFim", ::cdtFim, cdtFim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelNaoConformidades>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelNaoConformidades",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelNaoConformidadesResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELNAOCONFORMIDADESRESPONSE:_SGRRELNAOCONFORMIDADESRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrListaTipoNConf of Service WSsgrOpentech

WSMETHOD sgrListaTipoNConf WSSEND cchaveacesso,ncdpas,ncdcliente WSRECEIVE oWSsgrListaTipoNConfResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrListaTipoNConf xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrListaTipoNConf>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrListaTipoNConf",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrListaTipoNConfResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRLISTATIPONCONFRESPONSE:_SGRLISTATIPONCONFRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelRotasCli of Service WSsgrOpentech

WSMETHOD sgrRelRotasCli WSSEND cchaveacesso,ncdpas,ncdcliente,ncdrota,lTrechos,lPtoApoio,lRotaTrechoPonto WSRECEIVE oWSsgrRelRotasCliResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelRotasCli xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdrota", ::ncdrota, ncdrota , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Trechos", ::lTrechos, lTrechos , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PtoApoio", ::lPtoApoio, lPtoApoio , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("RotaTrechoPonto", ::lRotaTrechoPonto, lRotaTrechoPonto , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelRotasCli>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelRotasCli",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelRotasCliResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELROTASCLIRESPONSE:_SGRRELROTASCLIRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrSituacaoViagem of Service WSsgrOpentech

WSMETHOD sgrSituacaoViagem WSSEND cchaveacesso,ncdpas,ncdcliente,ncdviagem WSRECEIVE oWSsgrSituacaoViagemResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrSituacaoViagem xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrSituacaoViagem>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrSituacaoViagem",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrSituacaoViagemResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRSITUACAOVIAGEMRESPONSE:_SGRSITUACAOVIAGEMRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelSugestoesReclamacoes of Service WSsgrOpentech

WSMETHOD sgrRelSugestoesReclamacoes WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicio,cdtfim,ncdtransp WSRECEIVE oWSsgrRelSugestoesReclamacoesResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelSugestoesReclamacoes xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicio", ::cdtinicio, cdtinicio , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfim", ::cdtfim, cdtfim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelSugestoesReclamacoes>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelSugestoesReclamacoes",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelSugestoesReclamacoesResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELSUGESTOESRECLAMACOESRESPONSE:_SGRRELSUGESTOESRECLAMACOESRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelDesempenhoViagem of Service WSsgrOpentech

WSMETHOD sgrRelDesempenhoViagem WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicio,cdtfim,ncdviagem,ncdtransp,cnrplaca WSRECEIVE oWSsgrRelDesempenhoViagemResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelDesempenhoViagem xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicio", ::cdtinicio, cdtinicio , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfim", ::cdtfim, cdtfim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdviagem", ::ncdviagem, ncdviagem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrplaca", ::cnrplaca, cnrplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelDesempenhoViagem>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelDesempenhoViagem",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelDesempenhoViagemResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELDESEMPENHOVIAGEMRESPONSE:_SGRRELDESEMPENHOVIAGEMRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelColetaseEntregas of Service WSsgrOpentech

WSMETHOD sgrRelColetaseEntregas WSSEND cchaveacesso,ncdpas,ncdcliente,cdtinicio,cdtfim,cplaca,ctipo WSRECEIVE oWSsgrRelColetaseEntregasResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelColetaseEntregas xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtinicio", ::cdtinicio, cdtinicio , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtfim", ::cdtfim, cdtfim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("placa", ::cplaca, cplaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("tipo", ::ctipo, ctipo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelColetaseEntregas>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelColetaseEntregas",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelColetaseEntregasResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELCOLETASEENTREGASRESPONSE:_SGRRELCOLETASEENTREGASRESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelRelacaoAutorizacaoEmbarqueV2 of Service WSsgrOpentech

WSMETHOD sgrRelRelacaoAutorizacaoEmbarqueV2 WSSEND cchaveacesso,ncdpas,ncdcliente,nnrAE,ncdCidadeOrigem,ncdCidadeDestino,ncdMot1,ncdCavalo,ncdCarreta1,ncdCarreta2,lflAndamento,lflAguardandoIni,lflConcluida,lflCancelada,cdtPrevInicio,cdtPrevFim,cflVinculo WSRECEIVE oWSsgrRelRelacaoAutorizacaoEmbarqueV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelRelacaoAutorizacaoEmbarqueV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAE", ::nnrAE, nnrAE , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidadeOrigem", ::ncdCidadeOrigem, ncdCidadeOrigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidadeDestino", ::ncdCidadeDestino, ncdCidadeDestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdMot1", ::ncdMot1, ncdMot1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCavalo", ::ncdCavalo, ncdCavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCarreta1", ::ncdCarreta1, ncdCarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCarreta2", ::ncdCarreta2, ncdCarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flAndamento", ::lflAndamento, lflAndamento , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flAguardandoIni", ::lflAguardandoIni, lflAguardandoIni , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flConcluida", ::lflConcluida, lflConcluida , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flCancelada", ::lflCancelada, lflCancelada , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtPrevInicio", ::cdtPrevInicio, cdtPrevInicio , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtPrevFim", ::cdtPrevFim, cdtPrevFim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelRelacaoAutorizacaoEmbarqueV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelRelacaoAutorizacaoEmbarqueV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelRelacaoAutorizacaoEmbarqueV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELRELACAOAUTORIZACAOEMBARQUEV2RESPONSE:_SGRRELRELACAOAUTORIZACAOEMBARQUEV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelRelacaoAutorizacaoEmbarqueOrdenacao of Service WSsgrOpentech

WSMETHOD sgrRelRelacaoAutorizacaoEmbarqueOrdenacao WSSEND cchaveacesso,ncdpas,ncdcliente,nnrAE,ncdCidadeOrigem,ncdCidadeDestino,ncdMot1,ncdCavalo,ncdCarreta1,ncdCarreta2,lflAndamento,lflAguardandoIni,lflConcluida,lflCancelada,cdtPrevInicio,cdtPrevFim,cflVinculo,ccampoOrdem,ncdtransp WSRECEIVE oWSsgrRelRelacaoAutorizacaoEmbarqueOrdenacaoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelRelacaoAutorizacaoEmbarqueOrdenacao xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAE", ::nnrAE, nnrAE , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidadeOrigem", ::ncdCidadeOrigem, ncdCidadeOrigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidadeDestino", ::ncdCidadeDestino, ncdCidadeDestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdMot1", ::ncdMot1, ncdMot1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCavalo", ::ncdCavalo, ncdCavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCarreta1", ::ncdCarreta1, ncdCarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCarreta2", ::ncdCarreta2, ncdCarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flAndamento", ::lflAndamento, lflAndamento , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flAguardandoIni", ::lflAguardandoIni, lflAguardandoIni , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flConcluida", ::lflConcluida, lflConcluida , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flCancelada", ::lflCancelada, lflCancelada , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtPrevInicio", ::cdtPrevInicio, cdtPrevInicio , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtPrevFim", ::cdtPrevFim, cdtPrevFim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("campoOrdem", ::ccampoOrdem, ccampoOrdem , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdtransp", ::ncdtransp, ncdtransp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelRelacaoAutorizacaoEmbarqueOrdenacao>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelRelacaoAutorizacaoEmbarqueOrdenacao",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelRelacaoAutorizacaoEmbarqueOrdenacaoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELRELACAOAUTORIZACAOEMBARQUEORDENACAORESPONSE:_SGRRELRELACAOAUTORIZACAOEMBARQUEORDENACAORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrRelRelacaoAutorizacaoEmbarque of Service WSsgrOpentech

WSMETHOD sgrRelRelacaoAutorizacaoEmbarque WSSEND cchaveacesso,ncdpas,ncdcliente,nnrAE,ncdCidadeOrigem,ncdCidadeDestino,ncdMot1,ncdCavalo,ncdCarreta1,ncdCarreta2,lflAndamento,lflAguardandoIni,lflConcluida,lflCancelada,cdtPrevInicio,cdtPrevFim WSRECEIVE oWSsgrRelRelacaoAutorizacaoEmbarqueResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrRelRelacaoAutorizacaoEmbarque xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAE", ::nnrAE, nnrAE , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidadeOrigem", ::ncdCidadeOrigem, ncdCidadeOrigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidadeDestino", ::ncdCidadeDestino, ncdCidadeDestino , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdMot1", ::ncdMot1, ncdMot1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCavalo", ::ncdCavalo, ncdCavalo , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCarreta1", ::ncdCarreta1, ncdCarreta1 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCarreta2", ::ncdCarreta2, ncdCarreta2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flAndamento", ::lflAndamento, lflAndamento , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flAguardandoIni", ::lflAguardandoIni, lflAguardandoIni , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flConcluida", ::lflConcluida, lflConcluida , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flCancelada", ::lflCancelada, lflCancelada , "boolean", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtPrevInicio", ::cdtPrevInicio, cdtPrevInicio , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtPrevFim", ::cdtPrevFim, cdtPrevFim , "dateTime", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrRelRelacaoAutorizacaoEmbarque>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrRelRelacaoAutorizacaoEmbarque",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrRelRelacaoAutorizacaoEmbarqueResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRRELRELACAOAUTORIZACAOEMBARQUERESPONSE:_SGRRELRELACAOAUTORIZACAOEMBARQUERESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarPessoaFisica of Service WSsgrOpentech

WSMETHOD sgrGerarPessoaFisica WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,nnumDocOrgExp,nnumDocUF,cstrDocVinculo,cdtDocEmissao,cdtDocMOOP,cdtDocEmissaoCNH,cdtDocVencCNH,cstrDocCPF,cstrDocRG,cstrDocNrCNH,cstrDocCategoria,cstrDocNrRegistro,nnumDpProfissao,nnumDpEstCivil,nnumDpSitResidencia,nnumDpNrAno,nnumDpNrMeses,nnumDpNacionalidade,nnumDpNaturalidade,cdtDpNascimento,cstrDpNome,cstrDpPai,cstrDpMae,cstrDpConjuge,cstrDpSexo,nnumEndCidade,cstrEndRua,cstrEndBairro,cstrEndNumero,cstrEndComplemento,cstrEndCEP,cstrEndFone1,cstrEndFone2,cstrEndFax,cstrEndEmail,cstrTipoPF,oWSReferencias WSRECEIVE oWSsgrGerarPessoaFisicaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarPessoaFisica xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocOrgExp", ::nnumDocOrgExp, nnumDocOrgExp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocUF", ::nnumDocUF, nnumDocUF , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocVinculo", ::cstrDocVinculo, cstrDocVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissao", ::cdtDocEmissao, cdtDocEmissao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocMOOP", ::cdtDocMOOP, cdtDocMOOP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissaoCNH", ::cdtDocEmissaoCNH, cdtDocEmissaoCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencCNH", ::cdtDocVencCNH, cdtDocVencCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCPF", ::cstrDocCPF, cstrDocCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocRG", ::cstrDocRG, cstrDocRG , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrCNH", ::cstrDocNrCNH, cstrDocNrCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCategoria", ::cstrDocCategoria, cstrDocCategoria , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrRegistro", ::cstrDocNrRegistro, cstrDocNrRegistro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpProfissao", ::nnumDpProfissao, nnumDpProfissao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpEstCivil", ::nnumDpEstCivil, nnumDpEstCivil , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpSitResidencia", ::nnumDpSitResidencia, nnumDpSitResidencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNrAno", ::nnumDpNrAno, nnumDpNrAno , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNrMeses", ::nnumDpNrMeses, nnumDpNrMeses , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNacionalidade", ::nnumDpNacionalidade, nnumDpNacionalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNaturalidade", ::nnumDpNaturalidade, nnumDpNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDpNascimento", ::cdtDpNascimento, cdtDpNascimento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpNome", ::cstrDpNome, cstrDpNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpPai", ::cstrDpPai, cstrDpPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpMae", ::cstrDpMae, cstrDpMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpConjuge", ::cstrDpConjuge, cstrDpConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpSexo", ::cstrDpSexo, cstrDpSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numEndCidade", ::nnumEndCidade, nnumEndCidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndRua", ::cstrEndRua, cstrEndRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndBairro", ::cstrEndBairro, cstrEndBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndNumero", ::cstrEndNumero, cstrEndNumero , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndComplemento", ::cstrEndComplemento, cstrEndComplemento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndCEP", ::cstrEndCEP, cstrEndCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone1", ::cstrEndFone1, cstrEndFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone2", ::cstrEndFone2, cstrEndFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFax", ::cstrEndFax, cstrEndFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndEmail", ::cstrEndEmail, cstrEndEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strTipoPF", ::cstrTipoPF, cstrTipoPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Referencias", ::oWSReferencias, oWSReferencias , "ArrayOfSgrRefPessoais", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarPessoaFisica>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarPessoaFisica",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarPessoaFisicaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARPESSOAFISICARESPONSE:_SGRGERARPESSOAFISICARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarPessoaFisicaV2 of Service WSsgrOpentech

WSMETHOD sgrGerarPessoaFisicaV2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,nnumDocOrgExp,nnumDocUF,cstrDocVinculo,cdtDocEmissao,cdtDocMOOP,cdtDocEmissaoCNH,cdtDocVencCNH,cstrDocCPF,cstrDocRG,cstrDocNrCNH,cstrDocCategoria,cstrDocNrRegistro,nnumDpProfissao,nnumDpEstCivil,nnumDpSitResidencia,nnumDpNrAno,nnumDpNrMeses,nnumDpNacionalidade,nnumDpNaturalidade,cdtDpNascimento,cstrDpNome,cstrDpPai,cstrDpMae,cstrDpConjuge,cstrDpSexo,nnumEndCidade,cstrEndRua,cstrEndBairro,cstrEndNumero,cstrEndComplemento,cstrEndCEP,cstrEndFone1,cstrEndFone2,cstrEndFax,cstrEndEmail,cstrTipoPF,cnrMOPP,cnrMatriculaCliente,ncdEntidadeMOPP,cdtContratacaoCliente,cdtVctoAso,cdtVctoRec,cdtVctoPsi,oWSReferencias WSRECEIVE oWSsgrGerarPessoaFisicaV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarPessoaFisicaV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocOrgExp", ::nnumDocOrgExp, nnumDocOrgExp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocUF", ::nnumDocUF, nnumDocUF , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocVinculo", ::cstrDocVinculo, cstrDocVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissao", ::cdtDocEmissao, cdtDocEmissao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocMOOP", ::cdtDocMOOP, cdtDocMOOP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissaoCNH", ::cdtDocEmissaoCNH, cdtDocEmissaoCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencCNH", ::cdtDocVencCNH, cdtDocVencCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCPF", ::cstrDocCPF, cstrDocCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocRG", ::cstrDocRG, cstrDocRG , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrCNH", ::cstrDocNrCNH, cstrDocNrCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCategoria", ::cstrDocCategoria, cstrDocCategoria , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrRegistro", ::cstrDocNrRegistro, cstrDocNrRegistro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpProfissao", ::nnumDpProfissao, nnumDpProfissao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpEstCivil", ::nnumDpEstCivil, nnumDpEstCivil , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpSitResidencia", ::nnumDpSitResidencia, nnumDpSitResidencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNrAno", ::nnumDpNrAno, nnumDpNrAno , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNrMeses", ::nnumDpNrMeses, nnumDpNrMeses , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNacionalidade", ::nnumDpNacionalidade, nnumDpNacionalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNaturalidade", ::nnumDpNaturalidade, nnumDpNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDpNascimento", ::cdtDpNascimento, cdtDpNascimento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpNome", ::cstrDpNome, cstrDpNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpPai", ::cstrDpPai, cstrDpPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpMae", ::cstrDpMae, cstrDpMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpConjuge", ::cstrDpConjuge, cstrDpConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpSexo", ::cstrDpSexo, cstrDpSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numEndCidade", ::nnumEndCidade, nnumEndCidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndRua", ::cstrEndRua, cstrEndRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndBairro", ::cstrEndBairro, cstrEndBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndNumero", ::cstrEndNumero, cstrEndNumero , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndComplemento", ::cstrEndComplemento, cstrEndComplemento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndCEP", ::cstrEndCEP, cstrEndCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone1", ::cstrEndFone1, cstrEndFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone2", ::cstrEndFone2, cstrEndFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFax", ::cstrEndFax, cstrEndFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndEmail", ::cstrEndEmail, cstrEndEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strTipoPF", ::cstrTipoPF, cstrTipoPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMOPP", ::cnrMOPP, cnrMOPP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMatriculaCliente", ::cnrMatriculaCliente, cnrMatriculaCliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEntidadeMOPP", ::ncdEntidadeMOPP, ncdEntidadeMOPP , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtContratacaoCliente", ::cdtContratacaoCliente, cdtContratacaoCliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoAso", ::cdtVctoAso, cdtVctoAso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoRec", ::cdtVctoRec, cdtVctoRec , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoPsi", ::cdtVctoPsi, cdtVctoPsi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Referencias", ::oWSReferencias, oWSReferencias , "ArrayOfSgrRefPessoais", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarPessoaFisicaV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarPessoaFisicaV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarPessoaFisicaV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARPESSOAFISICAV2RESPONSE:_SGRGERARPESSOAFISICAV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarPessoaFisicaV3 of Service WSsgrOpentech

WSMETHOD sgrGerarPessoaFisicaV3 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,nnumDocOrgExp,nnumDocUF,cstrDocVinculo,cdtDocEmissao,cdtDocMOOP,cdtDocEmissaoCNH,cdtDocVencCNH,cstrDocCPF,cstrDocRG,cstrDocNrCNH,cstrDocCategoria,cstrDocNrRegistro,nnumDpProfissao,nnumDpEstCivil,nnumDpSitResidencia,nnumDpNrAno,nnumDpNrMeses,nnumDpNacionalidade,nnumDpNaturalidade,cdtDpNascimento,cstrDpNome,cstrDpApelido,cstrDpPai,cstrDpMae,cstrDpConjuge,cstrDpSexo,nnumEndCidade,cstrEndRua,cstrEndBairro,cstrEndNumero,cstrEndComplemento,cstrEndCEP,cstrEndFone1,cstrEndFone2,cstrEndFax,cstrEndEmail,cstrTipoPF,cnrMOPP,cnrMatriculaCliente,ncdEntidadeMOPP,cdtContratacaoCliente,cdtVctoAso,cdtVctoRec,cdtVctoPsi,oWSReferencias WSRECEIVE oWSsgrGerarPessoaFisicaV3Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarPessoaFisicaV3 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocOrgExp", ::nnumDocOrgExp, nnumDocOrgExp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocUF", ::nnumDocUF, nnumDocUF , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocVinculo", ::cstrDocVinculo, cstrDocVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissao", ::cdtDocEmissao, cdtDocEmissao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocMOOP", ::cdtDocMOOP, cdtDocMOOP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissaoCNH", ::cdtDocEmissaoCNH, cdtDocEmissaoCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencCNH", ::cdtDocVencCNH, cdtDocVencCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCPF", ::cstrDocCPF, cstrDocCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocRG", ::cstrDocRG, cstrDocRG , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrCNH", ::cstrDocNrCNH, cstrDocNrCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCategoria", ::cstrDocCategoria, cstrDocCategoria , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrRegistro", ::cstrDocNrRegistro, cstrDocNrRegistro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpProfissao", ::nnumDpProfissao, nnumDpProfissao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpEstCivil", ::nnumDpEstCivil, nnumDpEstCivil , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpSitResidencia", ::nnumDpSitResidencia, nnumDpSitResidencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNrAno", ::nnumDpNrAno, nnumDpNrAno , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNrMeses", ::nnumDpNrMeses, nnumDpNrMeses , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNacionalidade", ::nnumDpNacionalidade, nnumDpNacionalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNaturalidade", ::nnumDpNaturalidade, nnumDpNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDpNascimento", ::cdtDpNascimento, cdtDpNascimento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpNome", ::cstrDpNome, cstrDpNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpApelido", ::cstrDpApelido, cstrDpApelido , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpPai", ::cstrDpPai, cstrDpPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpMae", ::cstrDpMae, cstrDpMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpConjuge", ::cstrDpConjuge, cstrDpConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpSexo", ::cstrDpSexo, cstrDpSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numEndCidade", ::nnumEndCidade, nnumEndCidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndRua", ::cstrEndRua, cstrEndRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndBairro", ::cstrEndBairro, cstrEndBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndNumero", ::cstrEndNumero, cstrEndNumero , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndComplemento", ::cstrEndComplemento, cstrEndComplemento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndCEP", ::cstrEndCEP, cstrEndCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone1", ::cstrEndFone1, cstrEndFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone2", ::cstrEndFone2, cstrEndFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFax", ::cstrEndFax, cstrEndFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndEmail", ::cstrEndEmail, cstrEndEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strTipoPF", ::cstrTipoPF, cstrTipoPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMOPP", ::cnrMOPP, cnrMOPP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMatriculaCliente", ::cnrMatriculaCliente, cnrMatriculaCliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEntidadeMOPP", ::ncdEntidadeMOPP, ncdEntidadeMOPP , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtContratacaoCliente", ::cdtContratacaoCliente, cdtContratacaoCliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoAso", ::cdtVctoAso, cdtVctoAso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoRec", ::cdtVctoRec, cdtVctoRec , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoPsi", ::cdtVctoPsi, cdtVctoPsi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Referencias", ::oWSReferencias, oWSReferencias , "ArrayOfSgrRefPessoais", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarPessoaFisicaV3>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarPessoaFisicaV3",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarPessoaFisicaV3Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARPESSOAFISICAV3RESPONSE:_SGRGERARPESSOAFISICAV3RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarPessoaFisicaV4 of Service WSsgrOpentech

WSMETHOD sgrGerarPessoaFisicaV4 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,nnumDocOrgExp,nnumDocUF,cstrDocVinculo,cdtDocEmissao,cdtDocMOOP,cdtDocEmissaoCNH,cdtDocVencCNH,cstrDocCPF,cstrDocRG,cstrDocNrCNH,cstrDocCategoria,cstrDocNrRegistro,nnumDpProfissao,nnumDpEstCivil,nnumDpSitResidencia,nnumDpNrAno,nnumDpNrMeses,nnumDpNacionalidade,nnumDpNaturalidade,cdtDpNascimento,cstrDpNome,cstrDpApelido,cstrDpPai,cstrDpMae,cstrDpConjuge,cstrDpSexo,nnumEndCidade,cstrEndRua,cstrEndBairro,cstrEndNumero,cstrEndComplemento,cstrEndCEP,cstrEndDDD1,cstrEndFone1,cstrEndDDD2,cstrEndFone2,cstrEndDDDFax,cstrEndFax,cstrEndEmail,cstrTipoPF,cnrMOPP,cnrMatriculaCliente,ncdEntidadeMOPP,cdtContratacaoCliente,cdtVctoAso,cdtVctoRec,cdtVctoPsi,oWSReferencias WSRECEIVE oWSsgrGerarPessoaFisicaV4Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarPessoaFisicaV4 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocOrgExp", ::nnumDocOrgExp, nnumDocOrgExp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDocUF", ::nnumDocUF, nnumDocUF , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocVinculo", ::cstrDocVinculo, cstrDocVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissao", ::cdtDocEmissao, cdtDocEmissao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocMOOP", ::cdtDocMOOP, cdtDocMOOP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocEmissaoCNH", ::cdtDocEmissaoCNH, cdtDocEmissaoCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDocVencCNH", ::cdtDocVencCNH, cdtDocVencCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCPF", ::cstrDocCPF, cstrDocCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocRG", ::cstrDocRG, cstrDocRG , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrCNH", ::cstrDocNrCNH, cstrDocNrCNH , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocCategoria", ::cstrDocCategoria, cstrDocCategoria , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDocNrRegistro", ::cstrDocNrRegistro, cstrDocNrRegistro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpProfissao", ::nnumDpProfissao, nnumDpProfissao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpEstCivil", ::nnumDpEstCivil, nnumDpEstCivil , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpSitResidencia", ::nnumDpSitResidencia, nnumDpSitResidencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNrAno", ::nnumDpNrAno, nnumDpNrAno , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNrMeses", ::nnumDpNrMeses, nnumDpNrMeses , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNacionalidade", ::nnumDpNacionalidade, nnumDpNacionalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numDpNaturalidade", ::nnumDpNaturalidade, nnumDpNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtDpNascimento", ::cdtDpNascimento, cdtDpNascimento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpNome", ::cstrDpNome, cstrDpNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpApelido", ::cstrDpApelido, cstrDpApelido , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpPai", ::cstrDpPai, cstrDpPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpMae", ::cstrDpMae, cstrDpMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpConjuge", ::cstrDpConjuge, cstrDpConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strDpSexo", ::cstrDpSexo, cstrDpSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("numEndCidade", ::nnumEndCidade, nnumEndCidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndRua", ::cstrEndRua, cstrEndRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndBairro", ::cstrEndBairro, cstrEndBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndNumero", ::cstrEndNumero, cstrEndNumero , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndComplemento", ::cstrEndComplemento, cstrEndComplemento , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndCEP", ::cstrEndCEP, cstrEndCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndDDD1", ::cstrEndDDD1, cstrEndDDD1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone1", ::cstrEndFone1, cstrEndFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndDDD2", ::cstrEndDDD2, cstrEndDDD2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFone2", ::cstrEndFone2, cstrEndFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndDDDFax", ::cstrEndDDDFax, cstrEndDDDFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndFax", ::cstrEndFax, cstrEndFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strEndEmail", ::cstrEndEmail, cstrEndEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("strTipoPF", ::cstrTipoPF, cstrTipoPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMOPP", ::cnrMOPP, cnrMOPP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMatriculaCliente", ::cnrMatriculaCliente, cnrMatriculaCliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEntidadeMOPP", ::ncdEntidadeMOPP, ncdEntidadeMOPP , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtContratacaoCliente", ::cdtContratacaoCliente, cdtContratacaoCliente , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoAso", ::cdtVctoAso, cdtVctoAso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoRec", ::cdtVctoRec, cdtVctoRec , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoPsi", ::cdtVctoPsi, cdtVctoPsi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Referencias", ::oWSReferencias, oWSReferencias , "ArrayOfSgrRefPessoais", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarPessoaFisicaV4>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarPessoaFisicaV4",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarPessoaFisicaV4Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARPESSOAFISICAV4RESPONSE:_SGRGERARPESSOAFISICAV4RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarVeiculo of Service WSsgrOpentech

WSMETHOD sgrGerarVeiculo WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpComb,ncdTpVeic,ncdCor,nnrAnoFab,nnrAnoMod,ncdTipoCar,nvlCapVol,nvlCapPeso,nvlOdometro,ncdCidLicencia,cnrPlaca,cnrFrota,cnrChassi,cnrRenavam,cnrCert,cdtEmis,cdtTransf,ncdpaisorigemProp,ncdOrgaEmisRG,cdtExped,cnrCGCCPF,cnrIdent,ncdPaisNac,ncdNaturalidade,cdtNasc,cdsNome,cdsPai,cdsMae,cdsConjuge,cflSexo,ncdCid,cdsRua,cnrRua,cdsBairro,cdsComplRua,cnrCEP,cnrFone1,cnrFone2,cnrFax,cdsEmail,ncdEmpRastrea,ccdEnderRastr,oWSacessorios WSRECEIVE oWSsgrGerarVeiculoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarVeiculo xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpComb", ::ncdTpComb, ncdTpComb , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoMod", ::nnrAnoMod, nnrAnoMod , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapVol", ::nvlCapVol, nvlCapVol , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPeso", ::nvlCapPeso, nvlCapPeso , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlOdometro", ::nvlOdometro, nvlOdometro , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrChassi", ::cnrChassi, cnrChassi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRenavam", ::cnrRenavam, cnrRenavam , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCert", ::cnrCert, cnrCert , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtEmis", ::cdtEmis, cdtEmis , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtTransf", ::cdtTransf, cdtTransf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemProp", ::ncdpaisorigemProp, ncdpaisorigemProp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOrgaEmisRG", ::ncdOrgaEmisRG, ncdOrgaEmisRG , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtExped", ::cdtExped, cdtExped , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCGCCPF", ::cnrCGCCPF, cnrCGCCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrIdent", ::cnrIdent, cnrIdent , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisNac", ::ncdPaisNac, ncdPaisNac , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdNaturalidade", ::ncdNaturalidade, ncdNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtNasc", ::cdtNasc, cdtNasc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNome", ::cdsNome, cdsNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsPai", ::cdsPai, cdsPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsMae", ::cdsMae, cdsMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsConjuge", ::cdsConjuge, cdsConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flSexo", ::cflSexo, cflSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCid", ::ncdCid, ncdCid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsRua", ::cdsRua, cdsRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRua", ::cnrRua, cnrRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsBairro", ::cdsBairro, cdsBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsComplRua", ::cdsComplRua, cdsComplRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCEP", ::cnrCEP, cnrCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone1", ::cnrFone1, cnrFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone2", ::cnrFone2, cnrFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFax", ::cnrFax, cnrFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsEmail", ::cdsEmail, cdsEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarVeiculo>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarVeiculo",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarVeiculoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARVEICULORESPONSE:_SGRGERARVEICULORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarVeiculoV2 of Service WSsgrOpentech

WSMETHOD sgrGerarVeiculoV2 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpComb,ncdTpVeic,ncdCor,nnrAnoFab,nnrAnoMod,ncdTipoCar,nvlCapVol,nvlCapPeso,nvlOdometro,ncdCidLicencia,cnrPlaca,cnrFrota,cnrChassi,cnrRenavam,cnrCert,cdtEmis,cdtTransf,ncdpaisorigemProp,ncdOrgaEmisRG,cdtExped,cnrCGCCPF,cnrIdent,ncdPaisNac,ncdNaturalidade,cdtNasc,cdsNome,cdsPai,cdsMae,cdsConjuge,cflSexo,ncdCid,cdsRua,cnrRua,cdsBairro,cdsComplRua,cnrCEP,cnrFone1,cnrFone2,cnrFax,cdsEmail,ncdEmpRastrea,ccdEnderRastr,cdtVctoMapa,cdtVctoCapacitacao,cdtVctoCalibragem,nvlCapPallets,nvlTara,cflVinculo,nnrMetaFinanceiraKm,nnrMetaFinanceiraRs,oWSacessorios WSRECEIVE oWSsgrGerarVeiculoV2Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarVeiculoV2 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpComb", ::ncdTpComb, ncdTpComb , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoMod", ::nnrAnoMod, nnrAnoMod , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapVol", ::nvlCapVol, nvlCapVol , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPeso", ::nvlCapPeso, nvlCapPeso , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlOdometro", ::nvlOdometro, nvlOdometro , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrChassi", ::cnrChassi, cnrChassi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRenavam", ::cnrRenavam, cnrRenavam , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCert", ::cnrCert, cnrCert , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtEmis", ::cdtEmis, cdtEmis , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtTransf", ::cdtTransf, cdtTransf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemProp", ::ncdpaisorigemProp, ncdpaisorigemProp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOrgaEmisRG", ::ncdOrgaEmisRG, ncdOrgaEmisRG , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtExped", ::cdtExped, cdtExped , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCGCCPF", ::cnrCGCCPF, cnrCGCCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrIdent", ::cnrIdent, cnrIdent , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisNac", ::ncdPaisNac, ncdPaisNac , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdNaturalidade", ::ncdNaturalidade, ncdNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtNasc", ::cdtNasc, cdtNasc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNome", ::cdsNome, cdsNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsPai", ::cdsPai, cdsPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsMae", ::cdsMae, cdsMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsConjuge", ::cdsConjuge, cdsConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flSexo", ::cflSexo, cflSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCid", ::ncdCid, ncdCid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsRua", ::cdsRua, cdsRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRua", ::cnrRua, cnrRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsBairro", ::cdsBairro, cdsBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsComplRua", ::cdsComplRua, cdsComplRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCEP", ::cnrCEP, cnrCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone1", ::cnrFone1, cnrFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone2", ::cnrFone2, cnrFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFax", ::cnrFax, cnrFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsEmail", ::cdsEmail, cdsEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoMapa", ::cdtVctoMapa, cdtVctoMapa , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCapacitacao", ::cdtVctoCapacitacao, cdtVctoCapacitacao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCalibragem", ::cdtVctoCalibragem, cdtVctoCalibragem , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPallets", ::nvlCapPallets, nvlCapPallets , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlTara", ::nvlTara, nvlTara , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraKm", ::nnrMetaFinanceiraKm, nnrMetaFinanceiraKm , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraRs", ::nnrMetaFinanceiraRs, nnrMetaFinanceiraRs , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarVeiculoV2>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarVeiculoV2",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarVeiculoV2Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARVEICULOV2RESPONSE:_SGRGERARVEICULOV2RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarVeiculoV3 of Service WSsgrOpentech

WSMETHOD sgrGerarVeiculoV3 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpComb,ncdTpVeic,ncdCor,nnrAnoFab,nnrAnoMod,ncdTipoCar,nvlCapVol,nvlCapPeso,nvlOdometro,ncdCidLicencia,cnrPlaca,cnrFrota,cnrChassi,cnrRenavam,cnrCert,cdtEmis,cdtTransf,ncdpaisorigemProp,ncdOrgaEmisRG,cdtExped,cnrCGCCPF,cnrIdent,ncdPaisNac,ncdNaturalidade,cdtNasc,cdsNome,cdsPai,cdsMae,cdsConjuge,cflSexo,ncdCid,cdsRua,cnrRua,cdsBairro,cdsComplRua,cnrCEP,cnrFone1,cnrFone2,cnrFax,cdsEmail,ncdEmpRastrea,ccdEnderRastr,ncdEmpRastrea2,ccdEnderRastr2,cdtVctoMapa,cdtVctoCapacitacao,cdtVctoCalibragem,nvlCapPallets,nvlTara,cflVinculo,nnrMetaFinanceiraKm,nnrMetaFinanceiraRs,oWSacessorios WSRECEIVE oWSsgrGerarVeiculoV3Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarVeiculoV3 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpComb", ::ncdTpComb, ncdTpComb , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoMod", ::nnrAnoMod, nnrAnoMod , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapVol", ::nvlCapVol, nvlCapVol , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPeso", ::nvlCapPeso, nvlCapPeso , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlOdometro", ::nvlOdometro, nvlOdometro , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrChassi", ::cnrChassi, cnrChassi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRenavam", ::cnrRenavam, cnrRenavam , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCert", ::cnrCert, cnrCert , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtEmis", ::cdtEmis, cdtEmis , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtTransf", ::cdtTransf, cdtTransf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemProp", ::ncdpaisorigemProp, ncdpaisorigemProp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOrgaEmisRG", ::ncdOrgaEmisRG, ncdOrgaEmisRG , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtExped", ::cdtExped, cdtExped , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCGCCPF", ::cnrCGCCPF, cnrCGCCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrIdent", ::cnrIdent, cnrIdent , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisNac", ::ncdPaisNac, ncdPaisNac , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdNaturalidade", ::ncdNaturalidade, ncdNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtNasc", ::cdtNasc, cdtNasc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNome", ::cdsNome, cdsNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsPai", ::cdsPai, cdsPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsMae", ::cdsMae, cdsMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsConjuge", ::cdsConjuge, cdsConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flSexo", ::cflSexo, cflSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCid", ::ncdCid, ncdCid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsRua", ::cdsRua, cdsRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRua", ::cnrRua, cnrRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsBairro", ::cdsBairro, cdsBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsComplRua", ::cdsComplRua, cdsComplRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCEP", ::cnrCEP, cnrCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone1", ::cnrFone1, cnrFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone2", ::cnrFone2, cnrFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFax", ::cnrFax, cnrFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsEmail", ::cdsEmail, cdsEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea2", ::ncdEmpRastrea2, ncdEmpRastrea2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr2", ::ccdEnderRastr2, ccdEnderRastr2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoMapa", ::cdtVctoMapa, cdtVctoMapa , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCapacitacao", ::cdtVctoCapacitacao, cdtVctoCapacitacao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCalibragem", ::cdtVctoCalibragem, cdtVctoCalibragem , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPallets", ::nvlCapPallets, nvlCapPallets , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlTara", ::nvlTara, nvlTara , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraKm", ::nnrMetaFinanceiraKm, nnrMetaFinanceiraKm , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraRs", ::nnrMetaFinanceiraRs, nnrMetaFinanceiraRs , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarVeiculoV3>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarVeiculoV3",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarVeiculoV3Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARVEICULOV3RESPONSE:_SGRGERARVEICULOV3RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrGerarVeiculoV4 of Service WSsgrOpentech

WSMETHOD sgrGerarVeiculoV4 WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpComb,ncdTpVeic,ncdCor,nnrAnoFab,nnrAnoMod,ncdTipoCar,nvlCapVol,nvlCapPeso,nvlOdometro,ncdCidLicencia,cnrPlaca,cnrFrota,cnrChassi,cnrRenavam,cnrCert,cdtEmis,cdtTransf,ncdpaisorigemProp,ncdOrgaEmisRG,cdtExped,cnrCGCCPF,cnrIdent,ncdPaisNac,ncdNaturalidade,cdtNasc,cdsNome,cdsPai,cdsMae,cdsConjuge,cflSexo,ncdCid,cdsRua,cnrRua,cdsBairro,cdsComplRua,cnrCEP,cnrFone1,cnrFone2,cnrFax,cdsEmail,ncdEmpRastrea,ccdEnderRastr,ncdEmpRastrea2,ccdEnderRastr2,cdtVctoMapa,cdtVctoCapacitacao,cdtVctoCalibragem,nvlCapPallets,nvlTara,cflVinculo,nnrMetaFinanceiraKm,nnrMetaFinanceiraRs,cnrCNPJCPFAlienador,cdsNomeAlienador,oWSacessorios WSRECEIVE oWSsgrGerarVeiculoV4Result WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrGerarVeiculoV4 xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpComb", ::ncdTpComb, ncdTpComb , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoMod", ::nnrAnoMod, nnrAnoMod , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapVol", ::nvlCapVol, nvlCapVol , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPeso", ::nvlCapPeso, nvlCapPeso , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlOdometro", ::nvlOdometro, nvlOdometro , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFrota", ::cnrFrota, cnrFrota , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrChassi", ::cnrChassi, cnrChassi , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRenavam", ::cnrRenavam, cnrRenavam , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCert", ::cnrCert, cnrCert , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtEmis", ::cdtEmis, cdtEmis , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtTransf", ::cdtTransf, cdtTransf , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigemProp", ::ncdpaisorigemProp, ncdpaisorigemProp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdOrgaEmisRG", ::ncdOrgaEmisRG, ncdOrgaEmisRG , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtExped", ::cdtExped, cdtExped , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCGCCPF", ::cnrCGCCPF, cnrCGCCPF , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrIdent", ::cnrIdent, cnrIdent , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdPaisNac", ::ncdPaisNac, ncdPaisNac , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdNaturalidade", ::ncdNaturalidade, ncdNaturalidade , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtNasc", ::cdtNasc, cdtNasc , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNome", ::cdsNome, cdsNome , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsPai", ::cdsPai, cdsPai , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsMae", ::cdsMae, cdsMae , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsConjuge", ::cdsConjuge, cdsConjuge , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flSexo", ::cflSexo, cflSexo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCid", ::ncdCid, ncdCid , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsRua", ::cdsRua, cdsRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrRua", ::cnrRua, cnrRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsBairro", ::cdsBairro, cdsBairro , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsComplRua", ::cdsComplRua, cdsComplRua , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCEP", ::cnrCEP, cnrCEP , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone1", ::cnrFone1, cnrFone1 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFone2", ::cnrFone2, cnrFone2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrFax", ::cnrFax, cnrFax , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsEmail", ::cdsEmail, cdsEmail , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea2", ::ncdEmpRastrea2, ncdEmpRastrea2 , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr2", ::ccdEnderRastr2, ccdEnderRastr2 , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoMapa", ::cdtVctoMapa, cdtVctoMapa , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCapacitacao", ::cdtVctoCapacitacao, cdtVctoCapacitacao , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dtVctoCalibragem", ::cdtVctoCalibragem, cdtVctoCalibragem , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlCapPallets", ::nvlCapPallets, nvlCapPallets , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("vlTara", ::nvlTara, nvlTara , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flVinculo", ::cflVinculo, cflVinculo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraKm", ::nnrMetaFinanceiraKm, nnrMetaFinanceiraKm , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrMetaFinanceiraRs", ::nnrMetaFinanceiraRs, nnrMetaFinanceiraRs , "decimal", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrCNPJCPFAlienador", ::cnrCNPJCPFAlienador, cnrCNPJCPFAlienador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("dsNomeAlienador", ::cdsNomeAlienador, cdsNomeAlienador , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrGerarVeiculoV4>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrGerarVeiculoV4",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrGerarVeiculoV4Result:SoapRecv( WSAdvValue( oXmlRet,"_SGRGERARVEICULOV4RESPONSE:_SGRGERARVEICULOV4RESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAdicionarVeiculoRapido of Service WSsgrOpentech

WSMETHOD sgrAdicionarVeiculoRapido WSSEND cchaveacesso,ncdpas,ncdcliente,ncdpaisorigem,ncdModVeic,ncdTpVeic,ncdCor,nnrAnoFab,ncdTipoCar,ncdCidLicencia,cnrPlaca,ncdEmpRastrea,ccdEnderRastr,oWSacessorios WSRECEIVE oWSsgrAdicionarVeiculoRapidoResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAdicionarVeiculoRapido xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdModVeic", ::ncdModVeic, ncdModVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTpVeic", ::ncdTpVeic, ncdTpVeic , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCor", ::ncdCor, ncdCor , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrAnoFab", ::nnrAnoFab, nnrAnoFab , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdTipoCar", ::ncdTipoCar, ncdTipoCar , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdCidLicencia", ::ncdCidLicencia, ncdCidLicencia , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlaca", ::cnrPlaca, cnrPlaca , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEmpRastrea", ::ncdEmpRastrea, ncdEmpRastrea , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdEnderRastr", ::ccdEnderRastr, ccdEnderRastr , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("acessorios", ::oWSacessorios, oWSacessorios , "ArrayOfInt", .F. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAdicionarVeiculoRapido>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAdicionarVeiculoRapido",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAdicionarVeiculoRapidoResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRADICIONARVEICULORAPIDORESPONSE:_SGRADICIONARVEICULORAPIDORESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAtualizarOperacaoVeiculoMotorista of Service WSsgrOpentech

WSMETHOD sgrAtualizarOperacaoVeiculoMotorista WSSEND cchaveacesso,ncdpas,ncdcliente,cflTipo,ncdpaisorigem,cnrPlacanrDocMotorista,ncdoperacao WSRECEIVE oWSsgrAtualizarOperacaoVeiculoMotoristaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAtualizarOperacaoVeiculoMotorista xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flTipo", ::cflTipo, cflTipo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlacanrDocMotorista", ::cnrPlacanrDocMotorista, cnrPlacanrDocMotorista , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdoperacao", ::ncdoperacao, ncdoperacao , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAtualizarOperacaoVeiculoMotorista>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAtualizarOperacaoVeiculoMotorista",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAtualizarOperacaoVeiculoMotoristaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRATUALIZAROPERACAOVEICULOMOTORISTARESPONSE:_SGRATUALIZAROPERACAOVEICULOMOTORISTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method sgrAtualizarUnidadeRespVeiculoMotorista of Service WSsgrOpentech

WSMETHOD sgrAtualizarUnidadeRespVeiculoMotorista WSSEND cchaveacesso,ncdpas,ncdcliente,cflTipo,ncdpaisorigem,cnrPlacanrDocMotorista,ncdunidaderesp WSRECEIVE oWSsgrAtualizarUnidadeRespVeiculoMotoristaResult WSCLIENT WSsgrOpentech
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<sgrAtualizarUnidadeRespVeiculoMotorista xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("chaveacesso", ::cchaveacesso, cchaveacesso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpas", ::ncdpas, ncdpas , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdcliente", ::ncdcliente, ncdcliente , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("flTipo", ::cflTipo, cflTipo , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdpaisorigem", ::ncdpaisorigem, ncdpaisorigem , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("nrPlacanrDocMotorista", ::cnrPlacanrDocMotorista, cnrPlacanrDocMotorista , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("cdunidaderesp", ::ncdunidaderesp, ncdunidaderesp , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</sgrAtualizarUnidadeRespVeiculoMotorista>"

__cXML	 := cSoap
_oXmlRet := oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/sgrAtualizarUnidadeRespVeiculoMotorista",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	cUrl)

::Init()
::oWSsgrAtualizarUnidadeRespVeiculoMotoristaResult:SoapRecv( WSAdvValue( oXmlRet,"_SGRATUALIZARUNIDADERESPVEICULOMOTORISTARESPONSE:_SGRATUALIZARUNIDADERESPVEICULOMOTORISTARESULT","sgrData",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ArrayOfInt

WSSTRUCT sgrOpentech_ArrayOfInt
	WSDATA   nint                      AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfInt
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfInt
	::nint                 := {} // Array Of  0
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfInt
	Local oClone := sgrOpentech_ArrayOfInt():NEW()
	oClone:nint                 := IIf(::nint <> NIL , aClone(::nint) , NIL )
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfInt
	Local cSoap := ""
	aEval( ::nint , {|x| cSoap := cSoap  +  WSSoapValue("int", x , x , "int", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure sgrData

WSSTRUCT sgrOpentech_sgrData
	WSDATA   nReturnID                 AS int
	WSDATA   cReturnDescription        AS string OPTIONAL
	WSDATA   cReturnKey                AS string OPTIONAL
	WSDATA   oWSReturnDataset          AS SCHEMA OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_sgrData
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_sgrData
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_sgrData
	Local oClone := sgrOpentech_sgrData():NEW()
	oClone:nReturnID            := ::nReturnID
	oClone:cReturnDescription   := ::cReturnDescription
	oClone:cReturnKey           := ::cReturnKey
	oClone:oWSReturnDataset     := IIF(::oWSReturnDataset = NIL , NIL , ::oWSReturnDataset:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT sgrOpentech_sgrData
	Local oNode4
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nReturnID          :=  WSAdvValue( oResponse,"_RETURNID","int",NIL,"Property nReturnID as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cReturnDescription :=  WSAdvValue( oResponse,"_RETURNDESCRIPTION","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cReturnKey         :=  WSAdvValue( oResponse,"_RETURNKEY","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode4 :=  WSAdvValue( oResponse,"_RETURNDATASET","SCHEMA",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode4 != NIL
		::oWSReturnDataset := SCHEMA():New()
		::oWSReturnDataset:SoapRecv(oNode4)
	EndIf
Return

// WSDL Data Structure ArrayOfString

WSSTRUCT sgrOpentech_ArrayOfString
	WSDATA   cstring                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfString
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfString
	::cstring              := {} // Array Of  ""
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfString
	Local oClone := sgrOpentech_ArrayOfString():NEW()
	oClone:cstring              := IIf(::cstring <> NIL , aClone(::cstring) , NIL )
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfString
	Local cSoap := ""
	aEval( ::cstring , {|x| cSoap := cSoap  +  WSSoapValue("string", x , x , "string", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfSgrVeiculo

WSSTRUCT sgrOpentech_ArrayOfSgrVeiculo
	WSDATA   oWSsgrVeiculo             AS sgrOpentech_sgrVeiculo OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfSgrVeiculo
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfSgrVeiculo
	::oWSsgrVeiculo        := {} // Array Of  sgrOpentech_SGRVEICULO():New()
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfSgrVeiculo
	Local oClone := sgrOpentech_ArrayOfSgrVeiculo():NEW()
	oClone:oWSsgrVeiculo := NIL
	If ::oWSsgrVeiculo <> NIL 
		oClone:oWSsgrVeiculo := {}
		aEval( ::oWSsgrVeiculo , { |x| aadd( oClone:oWSsgrVeiculo , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfSgrVeiculo
	Local cSoap := ""
	aEval( ::oWSsgrVeiculo , {|x| cSoap := cSoap  +  WSSoapValue("sgrVeiculo", x , x , "sgrVeiculo", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfSgrDocumentoProduto

WSSTRUCT sgrOpentech_ArrayOfSgrDocumentoProduto
	WSDATA   oWSsgrDocumentoProduto    AS sgrOpentech_sgrDocumentoProduto OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfSgrDocumentoProduto
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfSgrDocumentoProduto
	::oWSsgrDocumentoProduto := {} // Array Of  sgrOpentech_SGRDOCUMENTOPRODUTO():New()
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfSgrDocumentoProduto
	Local oClone := sgrOpentech_ArrayOfSgrDocumentoProduto():NEW()
	oClone:oWSsgrDocumentoProduto := NIL
	If ::oWSsgrDocumentoProduto <> NIL 
		oClone:oWSsgrDocumentoProduto := {}
		aEval( ::oWSsgrDocumentoProduto , { |x| aadd( oClone:oWSsgrDocumentoProduto , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfSgrDocumentoProduto
	Local cSoap := ""
	aEval( ::oWSsgrDocumentoProduto , {|x| cSoap := cSoap  +  WSSoapValue("sgrDocumentoProduto", x , x , "sgrDocumentoProduto", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfSgrProduto

WSSTRUCT sgrOpentech_ArrayOfSgrProduto
	WSDATA   oWSsgrProduto             AS sgrOpentech_sgrProduto OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfSgrProduto
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfSgrProduto
	::oWSsgrProduto        := {} // Array Of  sgrOpentech_SGRPRODUTO():New()
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfSgrProduto
	Local oClone := sgrOpentech_ArrayOfSgrProduto():NEW()
	oClone:oWSsgrProduto := NIL
	If ::oWSsgrProduto <> NIL 
		oClone:oWSsgrProduto := {}
		aEval( ::oWSsgrProduto , { |x| aadd( oClone:oWSsgrProduto , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfSgrProduto
	Local cSoap := ""
	aEval( ::oWSsgrProduto , {|x| cSoap := cSoap  +  WSSoapValue("sgrProduto", x , x , "sgrProduto", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfSgrPontoApoioViagem

WSSTRUCT sgrOpentech_ArrayOfSgrPontoApoioViagem
	WSDATA   oWSsgrPontoApoioViagem    AS sgrOpentech_sgrPontoApoioViagem OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfSgrPontoApoioViagem
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfSgrPontoApoioViagem
	::oWSsgrPontoApoioViagem := {} // Array Of  sgrOpentech_SGRPONTOAPOIOVIAGEM():New()
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfSgrPontoApoioViagem
	Local oClone := sgrOpentech_ArrayOfSgrPontoApoioViagem():NEW()
	oClone:oWSsgrPontoApoioViagem := NIL
	If ::oWSsgrPontoApoioViagem <> NIL 
		oClone:oWSsgrPontoApoioViagem := {}
		aEval( ::oWSsgrPontoApoioViagem , { |x| aadd( oClone:oWSsgrPontoApoioViagem , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfSgrPontoApoioViagem
	Local cSoap := ""
	aEval( ::oWSsgrPontoApoioViagem , {|x| cSoap := cSoap  +  WSSoapValue("sgrPontoApoioViagem", x , x , "sgrPontoApoioViagem", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfSgrSensorTemperatura

WSSTRUCT sgrOpentech_ArrayOfSgrSensorTemperatura
	WSDATA   oWSsgrSensorTemperatura   AS sgrOpentech_sgrSensorTemperatura OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfSgrSensorTemperatura
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfSgrSensorTemperatura
	::oWSsgrSensorTemperatura := {} // Array Of  sgrOpentech_SGRSENSORTEMPERATURA():New()
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfSgrSensorTemperatura
	Local oClone := sgrOpentech_ArrayOfSgrSensorTemperatura():NEW()
	oClone:oWSsgrSensorTemperatura := NIL
	If ::oWSsgrSensorTemperatura <> NIL 
		oClone:oWSsgrSensorTemperatura := {}
		aEval( ::oWSsgrSensorTemperatura , { |x| aadd( oClone:oWSsgrSensorTemperatura , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfSgrSensorTemperatura
	Local cSoap := ""
	aEval( ::oWSsgrSensorTemperatura , {|x| cSoap := cSoap  +  WSSoapValue("sgrSensorTemperatura", x , x , "sgrSensorTemperatura", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfSgrDestinatariosCliente

WSSTRUCT sgrOpentech_ArrayOfSgrDestinatariosCliente
	WSDATA   oWSsgrDestinatariosCliente AS sgrOpentech_sgrDestinatariosCliente OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfSgrDestinatariosCliente
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfSgrDestinatariosCliente
	::oWSsgrDestinatariosCliente := {} // Array Of  sgrOpentech_SGRDESTINATARIOSCLIENTE():New()
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfSgrDestinatariosCliente
	Local oClone := sgrOpentech_ArrayOfSgrDestinatariosCliente():NEW()
	oClone:oWSsgrDestinatariosCliente := NIL
	If ::oWSsgrDestinatariosCliente <> NIL 
		oClone:oWSsgrDestinatariosCliente := {}
		aEval( ::oWSsgrDestinatariosCliente , { |x| aadd( oClone:oWSsgrDestinatariosCliente , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfSgrDestinatariosCliente
	Local cSoap := ""
	aEval( ::oWSsgrDestinatariosCliente , {|x| cSoap := cSoap  +  WSSoapValue("sgrDestinatariosCliente", x , x , "sgrDestinatariosCliente", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfSgrRefPessoais

WSSTRUCT sgrOpentech_ArrayOfSgrRefPessoais
	WSDATA   oWSsgrRefPessoais         AS sgrOpentech_sgrRefPessoais OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_ArrayOfSgrRefPessoais
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_ArrayOfSgrRefPessoais
	::oWSsgrRefPessoais    := {} // Array Of  sgrOpentech_SGRREFPESSOAIS():New()
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_ArrayOfSgrRefPessoais
	Local oClone := sgrOpentech_ArrayOfSgrRefPessoais():NEW()
	oClone:oWSsgrRefPessoais := NIL
	If ::oWSsgrRefPessoais <> NIL 
		oClone:oWSsgrRefPessoais := {}
		aEval( ::oWSsgrRefPessoais , { |x| aadd( oClone:oWSsgrRefPessoais , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_ArrayOfSgrRefPessoais
	Local cSoap := ""
	aEval( ::oWSsgrRefPessoais , {|x| cSoap := cSoap  +  WSSoapValue("sgrRefPessoais", x , x , "sgrRefPessoais", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure sgrVeiculo

WSSTRUCT sgrOpentech_sgrVeiculo
	WSDATA   ncdpais                   AS int
	WSDATA   cplaca                    AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_sgrVeiculo
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_sgrVeiculo
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_sgrVeiculo
	Local oClone := sgrOpentech_sgrVeiculo():NEW()
	oClone:ncdpais              := ::ncdpais
	oClone:cplaca               := ::cplaca
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_sgrVeiculo
	Local cSoap := ""
	cSoap += WSSoapValue("cdpais", ::ncdpais, ::ncdpais , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("placa", ::cplaca, ::cplaca , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure sgrDocumentoProduto

WSSTRUCT sgrOpentech_sgrDocumentoProduto
	WSDATA   cnrDoc                    AS string OPTIONAL
	WSDATA   ntpDoc                    AS int
	WSDATA   nvalorDoc                 AS decimal
	WSDATA   ntpOperacao               AS int
	WSDATA   cdtPrevista               AS dateTime
	WSDATA   cdtPrevistaSaida          AS string OPTIONAL
	WSDATA   ncdCid                    AS int
	WSDATA   cdsRua                    AS string OPTIONAL
	WSDATA   cnrRua                    AS string OPTIONAL
	WSDATA   ccomplementoRua           AS string OPTIONAL
	WSDATA   cdsBairro                 AS string OPTIONAL
	WSDATA   cnrCep                    AS string OPTIONAL
	WSDATA   cnrFone1                  AS string OPTIONAL
	WSDATA   cnrFone2                  AS string OPTIONAL
	WSDATA   ncdEmbarcador             AS int
	WSDATA   cnrCnpjCpfEmitente        AS string OPTIONAL
	WSDATA   nLatitude                 AS float
	WSDATA   nLongitude                AS float
	WSDATA   cdsNome                   AS string OPTIONAL
	WSDATA   nqtVolumes                AS int
	WSDATA   nqtPecas                  AS int
	WSDATA   ncdProd                   AS int
	WSDATA   cnrLacreSIF               AS string OPTIONAL
	WSDATA   cnrLacreArmador           AS string OPTIONAL
	WSDATA   cdsNavio                  AS string OPTIONAL
	WSDATA   cdsSiglaOrig              AS string OPTIONAL
	WSDATA   cdsSiglaDest              AS string OPTIONAL
	WSDATA   nflRegiao                 AS int
	WSDATA   cnrControleCliente1       AS string OPTIONAL
	WSDATA   cnrControleCliente2       AS string OPTIONAL
	WSDATA   cnrControleCliente3       AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_sgrDocumentoProduto
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_sgrDocumentoProduto
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_sgrDocumentoProduto
	Local oClone := sgrOpentech_sgrDocumentoProduto():NEW()
	oClone:cnrDoc               := ::cnrDoc
	oClone:ntpDoc               := ::ntpDoc
	oClone:nvalorDoc            := ::nvalorDoc
	oClone:ntpOperacao          := ::ntpOperacao
	oClone:cdtPrevista          := ::cdtPrevista
	oClone:cdtPrevistaSaida     := ::cdtPrevistaSaida
	oClone:ncdCid               := ::ncdCid
	oClone:cdsRua               := ::cdsRua
	oClone:cnrRua               := ::cnrRua
	oClone:ccomplementoRua      := ::ccomplementoRua
	oClone:cdsBairro            := ::cdsBairro
	oClone:cnrCep               := ::cnrCep
	oClone:cnrFone1             := ::cnrFone1
	oClone:cnrFone2             := ::cnrFone2
	oClone:ncdEmbarcador        := ::ncdEmbarcador
	oClone:cnrCnpjCpfEmitente   := ::cnrCnpjCpfEmitente
	oClone:nLatitude            := ::nLatitude
	oClone:nLongitude           := ::nLongitude
	oClone:cdsNome              := ::cdsNome
	oClone:nqtVolumes           := ::nqtVolumes
	oClone:nqtPecas             := ::nqtPecas
	oClone:ncdProd              := ::ncdProd
	oClone:cnrLacreSIF          := ::cnrLacreSIF
	oClone:cnrLacreArmador      := ::cnrLacreArmador
	oClone:cdsNavio             := ::cdsNavio
	oClone:cdsSiglaOrig         := ::cdsSiglaOrig
	oClone:cdsSiglaDest         := ::cdsSiglaDest
	oClone:nflRegiao            := ::nflRegiao
	oClone:cnrControleCliente1  := ::cnrControleCliente1
	oClone:cnrControleCliente2  := ::cnrControleCliente2
	oClone:cnrControleCliente3  := ::cnrControleCliente3
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_sgrDocumentoProduto
	Local cSoap := ""
	cSoap += WSSoapValue("nrDoc", ::cnrDoc, ::cnrDoc , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("tpDoc", ::ntpDoc, ::ntpDoc , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("valorDoc", ::nvalorDoc, ::nvalorDoc , "decimal", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("tpOperacao", ::ntpOperacao, ::ntpOperacao , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dtPrevista", ::cdtPrevista, ::cdtPrevista , "dateTime", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dtPrevistaSaida", ::cdtPrevistaSaida, ::cdtPrevistaSaida , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdCid", ::ncdCid, ::ncdCid , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dsRua", ::cdsRua, ::cdsRua , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrRua", ::cnrRua, ::cnrRua , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("complementoRua", ::ccomplementoRua, ::ccomplementoRua , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dsBairro", ::cdsBairro, ::cdsBairro , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrCep", ::cnrCep, ::cnrCep , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrFone1", ::cnrFone1, ::cnrFone1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrFone2", ::cnrFone2, ::cnrFone2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdEmbarcador", ::ncdEmbarcador, ::ncdEmbarcador , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrCnpjCpfEmitente", ::cnrCnpjCpfEmitente, ::cnrCnpjCpfEmitente , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Latitude", ::nLatitude, ::nLatitude , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Longitude", ::nLongitude, ::nLongitude , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dsNome", ::cdsNome, ::cdsNome , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("qtVolumes", ::nqtVolumes, ::nqtVolumes , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("qtPecas", ::nqtPecas, ::nqtPecas , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdProd", ::ncdProd, ::ncdProd , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrLacreSIF", ::cnrLacreSIF, ::cnrLacreSIF , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrLacreArmador", ::cnrLacreArmador, ::cnrLacreArmador , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dsNavio", ::cdsNavio, ::cdsNavio , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dsSiglaOrig", ::cdsSiglaOrig, ::cdsSiglaOrig , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dsSiglaDest", ::cdsSiglaDest, ::cdsSiglaDest , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("flRegiao", ::nflRegiao, ::nflRegiao , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrControleCliente1", ::cnrControleCliente1, ::cnrControleCliente1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrControleCliente2", ::cnrControleCliente2, ::cnrControleCliente2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("nrControleCliente3", ::cnrControleCliente3, ::cnrControleCliente3 , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure sgrProduto

WSSTRUCT sgrOpentech_sgrProduto
	WSDATA   ncdprod                   AS int
	WSDATA   nvalor                    AS decimal
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_sgrProduto
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_sgrProduto
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_sgrProduto
	Local oClone := sgrOpentech_sgrProduto():NEW()
	oClone:ncdprod              := ::ncdprod
	oClone:nvalor               := ::nvalor
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_sgrProduto
	Local cSoap := ""
	cSoap += WSSoapValue("cdprod", ::ncdprod, ::ncdprod , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("valor", ::nvalor, ::nvalor , "decimal", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure sgrPontoApoioViagem

WSSTRUCT sgrOpentech_sgrPontoApoioViagem
	WSDATA   ncdTrecho                 AS int
	WSDATA   ncdApoio                  AS int
	WSDATA   nvlDistancia              AS float
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_sgrPontoApoioViagem
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_sgrPontoApoioViagem
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_sgrPontoApoioViagem
	Local oClone := sgrOpentech_sgrPontoApoioViagem():NEW()
	oClone:ncdTrecho            := ::ncdTrecho
	oClone:ncdApoio             := ::ncdApoio
	oClone:nvlDistancia         := ::nvlDistancia
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_sgrPontoApoioViagem
	Local cSoap := ""
	cSoap += WSSoapValue("cdTrecho", ::ncdTrecho, ::ncdTrecho , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdApoio", ::ncdApoio, ::ncdApoio , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vlDistancia", ::nvlDistancia, ::nvlDistancia , "float", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure sgrSensorTemperatura

WSSTRUCT sgrOpentech_sgrSensorTemperatura
	WSDATA   nnrSensor                 AS int
	WSDATA   ncdTpSensTemp             AS int
	WSDATA   nvlToleraSup              AS int
	WSDATA   nvlIdealSup               AS int
	WSDATA   nvlIdealInf               AS int
	WSDATA   nvlToleraInf              AS int
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_sgrSensorTemperatura
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_sgrSensorTemperatura
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_sgrSensorTemperatura
	Local oClone := sgrOpentech_sgrSensorTemperatura():NEW()
	oClone:nnrSensor            := ::nnrSensor
	oClone:ncdTpSensTemp        := ::ncdTpSensTemp
	oClone:nvlToleraSup         := ::nvlToleraSup
	oClone:nvlIdealSup          := ::nvlIdealSup
	oClone:nvlIdealInf          := ::nvlIdealInf
	oClone:nvlToleraInf         := ::nvlToleraInf
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_sgrSensorTemperatura
	Local cSoap := ""
	cSoap += WSSoapValue("nrSensor", ::nnrSensor, ::nnrSensor , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdTpSensTemp", ::ncdTpSensTemp, ::ncdTpSensTemp , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vlToleraSup", ::nvlToleraSup, ::nvlToleraSup , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vlIdealSup", ::nvlIdealSup, ::nvlIdealSup , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vlIdealInf", ::nvlIdealInf, ::nvlIdealInf , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vlToleraInf", ::nvlToleraInf, ::nvlToleraInf , "int", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure sgrDestinatariosCliente

WSSTRUCT sgrOpentech_sgrDestinatariosCliente
	WSDATA   cstrFlTipoPessoa          AS string OPTIONAL
	WSDATA   cstrnrCGCCPF              AS string OPTIONAL
	WSDATA   cstrRazaoSocial           AS string OPTIONAL
	WSDATA   cstrNomeDestinatario      AS string OPTIONAL
	WSDATA   ncdCidade                 AS int
	WSDATA   cstrEndereco              AS string OPTIONAL
	WSDATA   ccdNrRua                  AS string OPTIONAL
	WSDATA   cstrComplementoEndereco   AS string OPTIONAL
	WSDATA   cstrBairro                AS string OPTIONAL
	WSDATA   cstrCEP                   AS string OPTIONAL
	WSDATA   cstrFone                  AS string OPTIONAL
	WSDATA   cstrEmail                 AS string OPTIONAL
	WSDATA   cstrObservacoes           AS string OPTIONAL
	WSDATA   nvlLat                    AS double
	WSDATA   nvlLong                   AS double
	WSDATA   ncdPais                   AS int
	WSDATA   cdtHoraInicioJanela       AS dateTime
	WSDATA   cdtHoraFimJanela          AS dateTime
	WSDATA   ncdTipoDestinatario       AS int
	WSDATA   cstrSigla                 AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_sgrDestinatariosCliente
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_sgrDestinatariosCliente
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_sgrDestinatariosCliente
	Local oClone := sgrOpentech_sgrDestinatariosCliente():NEW()
	oClone:cstrFlTipoPessoa     := ::cstrFlTipoPessoa
	oClone:cstrnrCGCCPF         := ::cstrnrCGCCPF
	oClone:cstrRazaoSocial      := ::cstrRazaoSocial
	oClone:cstrNomeDestinatario := ::cstrNomeDestinatario
	oClone:ncdCidade            := ::ncdCidade
	oClone:cstrEndereco         := ::cstrEndereco
	oClone:ccdNrRua             := ::ccdNrRua
	oClone:cstrComplementoEndereco := ::cstrComplementoEndereco
	oClone:cstrBairro           := ::cstrBairro
	oClone:cstrCEP              := ::cstrCEP
	oClone:cstrFone             := ::cstrFone
	oClone:cstrEmail            := ::cstrEmail
	oClone:cstrObservacoes      := ::cstrObservacoes
	oClone:nvlLat               := ::nvlLat
	oClone:nvlLong              := ::nvlLong
	oClone:ncdPais              := ::ncdPais
	oClone:cdtHoraInicioJanela  := ::cdtHoraInicioJanela
	oClone:cdtHoraFimJanela     := ::cdtHoraFimJanela
	oClone:ncdTipoDestinatario  := ::ncdTipoDestinatario
	oClone:cstrSigla            := ::cstrSigla
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_sgrDestinatariosCliente
	Local cSoap := ""
	cSoap += WSSoapValue("strFlTipoPessoa", ::cstrFlTipoPessoa, ::cstrFlTipoPessoa , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strnrCGCCPF", ::cstrnrCGCCPF, ::cstrnrCGCCPF , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strRazaoSocial", ::cstrRazaoSocial, ::cstrRazaoSocial , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strNomeDestinatario", ::cstrNomeDestinatario, ::cstrNomeDestinatario , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdCidade", ::ncdCidade, ::ncdCidade , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strEndereco", ::cstrEndereco, ::cstrEndereco , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdNrRua", ::ccdNrRua, ::ccdNrRua , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strComplementoEndereco", ::cstrComplementoEndereco, ::cstrComplementoEndereco , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strBairro", ::cstrBairro, ::cstrBairro , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strCEP", ::cstrCEP, ::cstrCEP , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strFone", ::cstrFone, ::cstrFone , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strEmail", ::cstrEmail, ::cstrEmail , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strObservacoes", ::cstrObservacoes, ::cstrObservacoes , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vlLat", ::nvlLat, ::nvlLat , "double", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vlLong", ::nvlLong, ::nvlLong , "double", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdPais", ::ncdPais, ::ncdPais , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dtHoraInicioJanela", ::cdtHoraInicioJanela, ::cdtHoraInicioJanela , "dateTime", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("dtHoraFimJanela", ::cdtHoraFimJanela, ::cdtHoraFimJanela , "dateTime", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("cdTipoDestinatario", ::ncdTipoDestinatario, ::ncdTipoDestinatario , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strSigla", ::cstrSigla, ::cstrSigla , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure sgrRefPessoais

WSSTRUCT sgrOpentech_sgrRefPessoais
	WSDATA   ncdRefPes                 AS int
	WSDATA   cstrNome                  AS string OPTIONAL
	WSDATA   nnumTpRelacionamento      AS int
	WSDATA   nnumEndCidade             AS int
	WSDATA   cstrEndRua                AS string OPTIONAL
	WSDATA   cstrEndNumero             AS string OPTIONAL
	WSDATA   cstrEndComplemento        AS string OPTIONAL
	WSDATA   cstrEndBairro             AS string OPTIONAL
	WSDATA   cstrEndCEP                AS string OPTIONAL
	WSDATA   cstrFone1                 AS string OPTIONAL
	WSDATA   cstrFone2                 AS string OPTIONAL
	WSDATA   cstrDDD1                  AS string OPTIONAL
	WSDATA   cstrDDD2                  AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT sgrOpentech_sgrRefPessoais
	::Init()
Return Self

WSMETHOD INIT WSCLIENT sgrOpentech_sgrRefPessoais
Return

WSMETHOD CLONE WSCLIENT sgrOpentech_sgrRefPessoais
	Local oClone := sgrOpentech_sgrRefPessoais():NEW()
	oClone:ncdRefPes            := ::ncdRefPes
	oClone:cstrNome             := ::cstrNome
	oClone:nnumTpRelacionamento := ::nnumTpRelacionamento
	oClone:nnumEndCidade        := ::nnumEndCidade
	oClone:cstrEndRua           := ::cstrEndRua
	oClone:cstrEndNumero        := ::cstrEndNumero
	oClone:cstrEndComplemento   := ::cstrEndComplemento
	oClone:cstrEndBairro        := ::cstrEndBairro
	oClone:cstrEndCEP           := ::cstrEndCEP
	oClone:cstrFone1            := ::cstrFone1
	oClone:cstrFone2            := ::cstrFone2
	oClone:cstrDDD1             := ::cstrDDD1
	oClone:cstrDDD2             := ::cstrDDD2
Return oClone

WSMETHOD SOAPSEND WSCLIENT sgrOpentech_sgrRefPessoais
	Local cSoap := ""
	cSoap += WSSoapValue("cdRefPes", ::ncdRefPes, ::ncdRefPes , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strNome", ::cstrNome, ::cstrNome , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("numTpRelacionamento", ::nnumTpRelacionamento, ::nnumTpRelacionamento , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("numEndCidade", ::nnumEndCidade, ::nnumEndCidade , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strEndRua", ::cstrEndRua, ::cstrEndRua , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strEndNumero", ::cstrEndNumero, ::cstrEndNumero , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strEndComplemento", ::cstrEndComplemento, ::cstrEndComplemento , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strEndBairro", ::cstrEndBairro, ::cstrEndBairro , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strEndCEP", ::cstrEndCEP, ::cstrEndCEP , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strFone1", ::cstrFone1, ::cstrFone1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strFone2", ::cstrFone2, ::cstrFone2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strDDD1", ::cstrDDD1, ::cstrDDD1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("strDDD2", ::cstrDDD2, ::cstrDDD2 , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap


