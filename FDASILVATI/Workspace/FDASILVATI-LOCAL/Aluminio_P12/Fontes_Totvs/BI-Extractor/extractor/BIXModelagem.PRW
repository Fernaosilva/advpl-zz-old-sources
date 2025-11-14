#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"
    
Static aDimensao 
Static aFato 	
Static aArea
Static aMap
Static lExistHHW := AliasInDic("HHW") 
Static lExistHYE := AliasInDic("HYE") 

//-----------------------------------------------------------------
/*/{Protheus.doc} BIXGetDimensao

Retornas lista com dimensões no formato {TABELA, FUNCAO, DESCRIÇÃO, ORIGEM, VISÍVEL?}

@protected
@author  BI TEAM
@version P11
/*/
//-----------------------------------------------------------------
function BIXGetDimensao()
	//-------------------------------------------------------------------
	// Mantém as dimensões em cache. 
	//-------------------------------------------------------------------
	If ( aDimensao == Nil )
		aDimensao := {} 	
	Else
		Return aDimensao
	EndIf 
	
	//-------------------------------------------------------------------
	// Lista as dimensões.  
	//-------------------------------------------------------------------                               	
	aAdd(aDimensao,{"HJP" , "BIXCargo"				, STR0065, "SRJ"})	// Cargo
	aAdd(aDimensao,{"HJT" , "BIXCategSalarial"	, STR0066, "SX5"}) // Categoria Salarial
	aAdd(aDimensao,{"HJ5" , "BIXCentroCusto"		, STR0067, "CTT"}) // Centro Custo
	aAdd(aDimensao,{"HG0" , "BIXCFOP"				, STR0068, "SX5"}) // CFOP
	aAdd(aDimensao,{"HJ7" , "BIXCliente"			, STR0069, "SA1"}) // Cliente
	aAdd(aDimensao,{"HJM" , "BIXColaborador"		, STR0070, "SRA"}) // Colaborador
	aAdd(aDimensao,{"HJZ" , "BIXComprador"			, STR0071, "SY1"}) // Comprador
	aAdd(aDimensao,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"}) // Condição de Pagamento
	aAdd(aDimensao,{"HJE" , "BIXCont"				, STR0073, "CT1"}) // Conta Contábil
	aAdd(aDimensao,{"HJL" , "BIXCurso"				, STR0074, "RA1"}) // Curso
	aAdd(aDimensao,{"HJD" , "BIXDeposito"			, STR0075, "SB2"}) // Depósito
	aAdd(aDimensao,{"HJ4" , "BIXEmpresa"			, STR0076, Nil}) // Empresa
	aAdd(aDimensao,{"HJG" , "BIXDocEspec"			, STR0077, "SX5"}) // Espécie Documento
	aAdd(aDimensao,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil}) // Estabelecimento
	aAdd(aDimensao,{"HKE" , "BIXEstadoCivil"		, STR0079, "SX5"}) // Estado Civil
	aAdd(aDimensao,{"HJR" , "BIXEvento"			, STR0080, "SRV"}) // Evento
	aAdd(aDimensao,{"HK8" , "BIXFxEtaria"			, STR0081, "BIX"}) // Faixa Etária
	aAdd(aDimensao,{"HKG" , "BIXFxaSalarial"		, STR0082, "BIX"}) // Faixa Salarial
	aAdd(aDimensao,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"}) // Familia Comercial
	aAdd(aDimensao,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"}) // Familia Material
	aAdd(aDimensao,{"HKJ" , "BIXFornecedor"		, STR0085, "SA2"}) // Fornecedor
	aAdd(aDimensao,{"HK9" , "BIXGrauInstrucao"	, STR0086, "SX5"}) // Grau de Instrução
	aAdd(aDimensao,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"}) // Grupo Cliente
	aAdd(aDimensao,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"}) // Grupo de Estoque
	aAdd(aDimensao,{"HJY" , "BIXGrpMaquina"		, STR0089, Nil}) // Grupo Máquina
	aAdd(aDimensao,{"HJN" , "BIXInstituicao"		, STR0090, "RA0"}) // Instituição
	aAdd(aDimensao,{"HJO" , "BIXInstrutor"			, STR0091, "RA7"}) // Instrutor
	aAdd(aDimensao,{"HJ8" , "BIXItem"				, STR0092, "SB1"}) // Item
	aAdd(aDimensao,{"HJQ" , "BIXMaoObra"			, STR0093, "BIX"}) // Mão-de-Obra
	aAdd(aDimensao,{"HJF" , "BIXModalCobranca"	, STR0094, "SX5"}) // Modalidade
	aAdd(aDimensao,{"HJ6" , "BIXMoeda"				, STR0095, "BIX"}) // Moeda
	aAdd(aDimensao,{"HJS" , "BIXMotivoAfastamento"	, STR0096, "SX5"}) // Motivo
	aAdd(aDimensao,{"HK0" , "BIXMotivoRejeicao"	, STR0097, "EY1"}) // Motivo Rejeição
	aAdd(aDimensao,{"HJ9" , "BIXNatOperacao"			, STR0098, "SF4"}) // Natureza de Operação
	aAdd(aDimensao,{"HG5" , "BIXNivelHierarquico"	, STR0099, "BIX"}) // Nivel Hierárquico
	//aAdd(aDimensao,{"HK7" , "BIXOrigem"			, STR0100}) // Origem
	aAdd(aDimensao,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"}) // Período
	aAdd(aDimensao,{"HJX" , "BIXPlanejador"		, STR0102, "BIX"}) // Planejador
	aAdd(aDimensao,{"HK5" , "BIXPlanoContas"		, STR0103, "BIX"}) // Plano de Contas
	aAdd(aDimensao,{"HG4" , "BIXPortador"			, STR0104, "SA6"}) // Portador
	aAdd(aDimensao,{"HJ3" , "BIXProduto"			, STR0105, "BIX"}) // Produto Comercial
	aAdd(aDimensao,{"HJB" , "BIXRegiao"			, STR0106, "SX5"}) // Região
	aAdd(aDimensao,{"HKD" , "BIXRelTrabalho"		, STR0107, "SX5"}) // Relação Trabalho
	aAdd(aDimensao,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"}) // Representante
	aAdd(aDimensao,{"HJV" , "BIXSindicato"			, STR0109, "RCE"}) // Sindicato
	aAdd(aDimensao,{"HKA" , "BIXSituaColaborador"	, STR0110, "SX5"}) // Situação Colaborador
	aAdd(aDimensao,{"HK1" , "BIXSitCredito"		, STR0111, "BIX"}) // Situação Crédito
	aAdd(aDimensao,{"HKI" , "BIXFxTpCargo"			, STR0112, "BIX"}) // Tempo Cargo
	aAdd(aDimensao,{"HKH" , "BIXFxTpCasa"			, STR0113, "BIX"}) // Tempo Casa
	aAdd(aDimensao,{"HG6" , "BIXTipoCurso"			, STR0114, "SQX"}) // Tipo Curso
	aAdd(aDimensao,{"HJI" , "BIXTipoHoras"			, STR0115, "BIX"}) // Tipo Horas
	aAdd(aDimensao,{"HG7" , "BIXTipoMotivo"		, STR0116, "BIX"}) // Tipo Motivo
	aAdd(aDimensao,{"HK6" , "BIXTpMov"				, STR0117, "BIX"}) // Tipo Movimento
	aAdd(aDimensao,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"}) // Transportadora
	aAdd(aDimensao,{"HJU" , "BIXTurno"				, STR0119, "SR6"}) // Turno
	aAdd(aDimensao,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil}) // Unidade Negócio
	aAdd(aDimensao,{"HKF" , "BIXPlanoCentroCusto"	, STR0121, "BIX"}) // Plano Centro Custo 
	aAdd(aDimensao,{"HJH" , "BIXReferencia"		, STR0122, "BIX"}) // Referência
	aAdd(aDimensao,{"HGC" , "BIXTipoItem"			, STR0123, "BIX"}) // Tipo de Item
	aAdd(aDimensao,{"HQC" , "BIXOperacao"			, STR0124, "SG2"}) // Operação
	aAdd(aDimensao,{"HGG" , "BIXLinProducao"		, STR0125, "BIX"}) // Linha de Produção
	aAdd(aDimensao,{"HQU" , "BIXTipoProducao"		, STR0126, "BIX"}) // Tipo Produção
	aAdd(aDimensao,{"HGH" , "BIXTpMaoObra"			, STR0127, "BIX"}) // Tipo Mão de Obra
	aAdd(aDimensao,{"HGE" , "BIXGrpFornecedor"	, STR0128, "SX5"}) // Grupo de Fornecedor
	aAdd(aDimensao,{"HQ9" , "BIXProjeto"			, STR0129, "BIX"}) // Projeto
	aAdd(aDimensao,{"HQ8" , "BIXUnOrganizacional"	, STR0130, Nil}) // Unidade Organizacional
	aAdd(aDimensao,{"HG9" , "BIXItemCont"			, STR0131, "CTD"}) // Item Contábil
	aAdd(aDimensao,{"HG8" , "BIXClasseVl"			, STR0132, "CTH"}) // Classe Valor
	aAdd(aDimensao,{"HGY" , "BIXCenContabil"		, STR0133, "BIX"}) // Cenário Contábil
	aAdd(aDimensao,{"HGZ" , "BIXCenOrcam"			, STR0134, "BIX"}) // Cenário Orçamentário
	aAdd(aDimensao,{"HQ1" , "BIXUnOrcam"			, STR0135, "BIX"}) // Unidade Orçamentária
	aAdd(aDimensao,{"HQ6" , "BIXSequenciaOrcam"	, STR0136, "BIX"}) // Sequência Orçamento
	aAdd(aDimensao,{"HQ7" , "BIXVersaoOrcam"		, STR0137, "BIX"}) // Versão Orçamento
	aAdd(aDimensao,{"HGN" , "BIXTabelaPreco"		, STR0138, "DA0"}) // Tabela de Preço
	aAdd(aDimensao,{"HGA" , "BIXCanalVenda"		, STR0139, "BIX"}) // Canal Venda
	aAdd(aDimensao,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"}) // Região Comercial
	aAdd(aDimensao,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"}) // Microrregião
	aAdd(aDimensao,{"HGI" , "BIXRota"				, STR0142, "BIX"}) // Rota
	aAdd(aDimensao,{"HGJ" , "BIXSitExportacao"	, STR0143, "SX5"}) // Situação Exportação
	aAdd(aDimensao,{"HGR" , "BIXViaTransporte"	, STR0144, "SX5"}) // Via Transporte
	aAdd(aDimensao,{"HGM" , "BIXIncoterm"			, STR0145, "SYJ"}) // Incoterm 
	aAdd(aDimensao,{"HGP" , "BIXNatExportacao"	, STR0146, "BIX"}) // Natureza Exportação
	aAdd(aDimensao,{"HGQ" , "BIXItinerario"		, STR0147, "BIX"}) // Itinerário
	aAdd(aDimensao,{"HGS" , "BIXPontoControle"	, STR0148, "BIX"}) // Ponto Controle
	aAdd(aDimensao,{"HGO" , "BIXClasDespesa"		, STR0149, "BIX"}) // Classificação Despesa
	aAdd(aDimensao,{"HGT" , "BIXTrechoControle"	, STR0150, "BIX"}) // Trecho Controle
	aAdd(aDimensao,{"HGL" , "BIXDespesa"			, STR0151, "SYB"}) // Despesa
	aAdd(aDimensao,{"HGF" , "BIXCriticidade"   	, STR0152, "BIX"}) // Criticidade
	aAdd(aDimensao,{"HQH" , "BIXNatCompra"	   		, STR0153, "BIX"}) // Natureza Compra
	aAdd(aDimensao,{"HQG" , "BIXSitCompra"	   		, STR0154, "BIX"}) // Situacao Compra
	aAdd(aDimensao,{"HQX" , "BIXTipoPoder3"	   	, STR0155, "BIX"}) // Tipo Poder Terceiro
	aAdd(aDimensao,{"HGK" , "BIXBco"				, STR0156, "SA6"}) // Banco
	aAdd(aDimensao,{"HQL" , "BIXPaisOrigem"	   	, STR0157, "SYA"}) // Pais Origem
	aAdd(aDimensao,{"HQN" , "BIXTipoEvento"		, STR0158, "BIX"}) // Tipo Evento
	aAdd(aDimensao,{"HQM" , "BIXSitImportacao"	, STR0159, "BIX"}) // Situação Importação
	aAdd(aDimensao,{"HQO" , "BIXLocalidade"		, STR0160, "BIX"}) // Localidade
	aAdd(aDimensao,{"HQP" , "BIXPlanLotacao"		, STR0161, "BIX"}) // Plano Lotação
	aAdd(aDimensao,{"HQT" , "BIXULotacao"			, STR0162, "BIX"}) // Unidade Lotação
	aAdd(aDimensao,{"HQ0" , "BIXSecao"				, STR0163, "SQB"}) // Seção
	aAdd(aDimensao,{"HQA" , "BIXBolsaEstudo"		, STR0164, "BIX"}) // Bolsa de Estudo
	aAdd(aDimensao,{"HQR" , "BIXMotTreinamento"		, STR0165, "BIX"}) // Motivo Treinamento
	aAdd(aDimensao,{"HQS" , "BIXTpCustoTreinamento"	, STR0166, "BIX"}) // Tipo Custo Treinamento
	aAdd(aDimensao,{"HQQ" , "BIXPrestadorServico"		, STR0167, "BIX"}) // Prestador Serviço	
	aAdd(aDimensao,{"HQE" , "BIXStatusRequisicao"		, STR0168, "BIX"}) // Status Requisição
	aAdd(aDimensao,{"HQD" , "BIXTipoRequisicao"		, STR0169, "BIX"}) // Tipo Requisição	
	aAdd(aDimensao,{"HH0" , "BIXAluno"               , STR0187, Nil, .F.}) // Aluno
	aAdd(aDimensao,{"HH4" , "BIXCampus"              , STR0188, Nil, .F.}) // Campus
	aAdd(aDimensao,{"HH5" , "BIXCEduc"               , STR0189, Nil, .F.}) // Curso Educacional
	aAdd(aDimensao,{"HH7" , "BIXDisciplina"          , STR0191, Nil, .F.}) // Disciplina
	aAdd(aDimensao,{"HH8" , "BIXGrdCurricular"       , STR0192, Nil, .F.}) // Grade Curricular
	aAdd(aDimensao,{"HHI" , "BIXInstEnsino"          , STR0193, Nil, .F.}) // Instituição de Ensino
	aAdd(aDimensao,{"HH2" , "BIXNvlEnsino"           , STR0194, Nil, .F.}) // Nível de Ensino
	aAdd(aDimensao,{"HH6" , "BIXPerLetivo"           , STR0195, Nil, .F.}) // Período Letivo
	aAdd(aDimensao,{"HH3" , "BIXProfessor"           , STR0197, Nil, .F.}) // Professor
	aAdd(aDimensao,{"HHD" , "BIXServico"             , STR0198, Nil, .F.}) // Serviço
	aAdd(aDimensao,{"HHH" , "BIXSitMatricula"        , STR0199, Nil, .F.}) // Situação de Matrícula
	aAdd(aDimensao,{"HH9" , "BIXTitulacao"           , STR0201, Nil, .F.}) // Titulação
	aAdd(aDimensao,{"HHC" , "BIXTAula"               , STR0202, Nil, .F.}) // Turno de Aula  
	aAdd(aDimensao,{"HHV" , "BIXHabilitacao"         , STR0206, Nil, .F.}) // Habilitação
	aAdd(aDimensao,{"HHL" , "BIXCtoOrcam"			, STR0170, "AK5"}) // Conta Orçamentária
	aAdd(aDimensao,{"HHN" , "BIXOperOrcam"			, STR0171, "AKF"}) // Operação Orçamentária
	aAdd(aDimensao,{"HHM" , "BIXClssOrcam"	   		, STR0172, "AK6"}) // Classe Orçamentária
	aAdd(aDimensao,{"HHT" , "BIXTpSaldo"			, STR0173, "AL2"}) // Tipo de Saldo
	aAdd(aDimensao,{"HHO" , "BIXEnt05"	   	   		, STR0174, "CV0"}) // Entidade Orçamentária 05 
	aAdd(aDimensao,{"HHP" , "BIXEnt06"	   	   		, STR0175, "CV0"}) // Entidade Orçamentária 06
	aAdd(aDimensao,{"HHQ" , "BIXEnt07"	   	   		, STR0176, "CV0"}) // Entidade Orçamentária 07
	aAdd(aDimensao,{"HHR" , "BIXEnt08"	   	   		, STR0177, "CV0"}) // Entidade Orçamentária 08
	aAdd(aDimensao,{"HHS" , "BIXEnt09"	   	   		, STR0178, "CV0"}) // Entidade Orçamentária 09
	aAdd(aDimensao,{"HHU" , "BIXVisaoGer"	   		, STR0179, "AKO"}) // Visão Gerencial
	
	//====================================================
	// Se a estrutura da tabela de Unidade de Medida 
	// do Item existir adiciona ao array
	//====================================================  
	If lExistHHW
		aAdd(aDimensao,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"}) // Unid. Medida Item	  
	EndIf
	
	//====================================================
	// Se a estrutura da tabela Natureza Financeira 
	// existir adiciona ao array
	//====================================================  
	If lExistHYE
		aAdd(aDimensao,{"HYE" , "BIXNatFinanceira"	, STR0288, "SED"}) // Natureza Financeira	  
	EndIf	
return aDimensao

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetFato

Retornas lista com fatos no formato {TABELA, FUNCAO, DESCRIÇÃO, VISÍVEL?}

@protected
@author  BI TEAM
@version P11
/*/
//-------------------------------------------------------------------
function BIXGetFato()
	//-------------------------------------------------------------------
	// Mantém as fatos em cache. 
	//-------------------------------------------------------------------
	If ( aFato == Nil )
		aFato := {} 	
	Else
		Return aFato
	EndIf 
	
	//-------------------------------------------------------------------
	// Lista as fatos.  
	//-------------------------------------------------------------------
	aAdd(aFato,{"HL0" , "BIXAvlCredito"         , STR0001}) // "Avaliação de Crédito"
	aAdd(aFato,{"HL1" , "BIXPrevisaoVendas"     , STR0003}) // "Previsão de Vendas"
	aAdd(aFato,{"HL2" , "BIXFaturamento"        , STR0002}) // "Faturamento"
	aAdd(aFato,{"HL3" , "BIXCartVendas"         , STR0004}) // "Carteira de Vendas"
	aAdd(aFato,{"HL4" , "BIXVendas"             , STR0005}) // "Vendas"
	aAdd(aFato,{"HL5" , "BIXCotasVendas"        , STR0006}) // "Cotas de Vendas"
	aAdd(aFato,{"HL6" , "BIXDevVendas"          , STR0007}) // "Devolução de Vendas"
	aAdd(aFato,{"HL7" , "BIXEntVendas"          , STR0008}) // "Entregas de Vendas"
	//aAdd(aFato,{"HL8" , "BIXCxReal"           , STR0009}) // "Fluxo de Caixa Realizado"
	aAdd(aFato,{"HL9" , "BIXContab"             , STR0010}) // "Contabilidade"
	aAdd(aFato,{"HLA" , "BIXIndGerencial"       , STR0011}) // "Indicadores Gerenciais"
	aAdd(aFato,{"HLC" , "BIXOrcam"              , STR0012}) // "Orçamento"
	aAdd(aFato,{"HLD" , "BIXPagVenc"            , STR0013}) // "Contas a Pagar - Vencimento"
	aAdd(aFato,{"HLE" , "BIXRecVenc"            , STR0014}) // "Contas a Receber - Vencimento"
	//aAdd(aFato,{"HLH" , "BIXCxPrev"           , STR0015}) // "Fluxo de Caixa Previsto"
	aAdd(aFato,{"HLI" , "BIXPagPag"             , STR0016}) // "Contas a Pagar - Pagamento"
	aAdd(aFato,{"HLJ" , "BIXRecRec"             , STR0017}) // "Contas a Receber - Recebimento"
	aAdd(aFato,{"HLK" , "BIXPagCar"             , STR0018}) // "Contas a Pagar - Carteira"
	aAdd(aFato,{"HLL" , "BIXRecCar"             , STR0019}) // "Contas a Receber - Carteira"
	aAdd(aFato,{"HLM" , "BIXTreinamento"        , STR0020}) // "Treinamentos Colaboradores"
	aAdd(aFato,{"HLO" , "BIXBancoHoras"         , STR0021}) // "Banco de Horas"
	aAdd(aFato,{"HLP" , "BIXFolhaPag"           , STR0022}) // "Folha de Pagamento"
	aAdd(aFato,{"HLQ" , "BIXVidaProfissional"   , STR0023}) // "Vida Profissional"
	aAdd(aFato,{"HLR" , "BIXConsMatPrma"        , STR0024}) // "Matéria-Prima - Consumida"
	aAdd(aFato,{"HLS" , "BIXAnlsCustoCC"        , STR0025}) // "Analise de Custo por Centro de Custo"
	aAdd(aFato,{"HLT" , "BIXGGFPrevisto"        , STR0026}) // "GGF - Previsto"
	aAdd(aFato,{"HLU" , "BIXPrevProducao"       , STR0027}) // "Produção - Prevista"
	aAdd(aFato,{"HLV" , "BIXPrevMatPrma"        , STR0028}) // "Matéria-Prima - Prevista"
	aAdd(aFato,{"HLX" , "BIXMOBPrevista"        , STR0029}) // "Mão-de-Obra - Prevista"
	aAdd(aFato,{"HLW" , "BIXGGFCarteira"        , STR0030}) // "GGF - Carteira"
	aAdd(aFato,{"HLY" , "BIXCartProducao"       , STR0031}) // "Produção - Carteira"
	aAdd(aFato,{"HLZ" , "BIXCartMatPrma"        , STR0032}) // "Matéria-Prima - Carteira"
	aAdd(aFato,{"HKZ" , "BIXMOBCarteira"        , STR0033}) // "Mão-de-Obra - Carteira"
	aAdd(aFato,{"HKY" , "BIXGGFRealizado"       , STR0034}) // "GGF - Realizado"
	aAdd(aFato,{"HKW" , "BIXRealProducao"       , STR0035}) // "Produção - Realizada"
	aAdd(aFato,{"HKX" , "BIXMOBRealizado"       , STR0036}) // "Mão-de-Obra - Realizada"
	aAdd(aFato,{"HKV" , "BIXCstItem"            , STR0037}) // "Custo por Item"
	aAdd(aFato,{"HKU" , "BIXCstPdrItem"         , STR0038}) // "Custo Padrão por Item"
	aAdd(aFato,{"HKT" , "BIXSaldoDiarioEstoque" , STR0039}) // "Saldo do Estoque Diário"
	aAdd(aFato,{"HKR" , "BIXMensalEstoque"      , STR0040}) // "Estoque Mensal"
	aAdd(aFato,{"HKQ" , "BIXCompCart"           , STR0041}) // "Compras Carteira"
	aAdd(aFato,{"HKP" , "BIXCartQualidade"      , STR0042}) // "Qualidade Carteira"
	aAdd(aFato,{"HKN" , "BIXQualidade"          , STR0043}) // "Qualidade"
	aAdd(aFato,{"HKM" , "BIXCompRecebimento"    , STR0044}) // "Recebimento das Compras"
	aAdd(aFato,{"HKL" , "BIXCompDev"            , STR0045}) // "Devolução de Compras"
	aAdd(aFato,{"HKO" , "BIXCompras"            , STR0046}) // "Compras"
	aAdd(aFato,{"HQ2" , "BIXExpFatur"           , STR0047}) // "Exportação - Faturamento"
	aAdd(aFato,{"HQ3" , "BIXExpDespesa"         , STR0048}) // "Exportação - Despesas"
	aAdd(aFato,{"HQ4" , "BIXExpLeadTime"        , STR0049}) // "Exportação - Lead Time"
	aAdd(aFato,{"HQI" , "BIXImpCompras"         , STR0051}) // "Importação - Compras"
	aAdd(aFato,{"HQJ" , "BIXImpDespesas"        , STR0052}) // "Importação - Despesas"	
	aAdd(aFato,{"HQK" , "BIXImpAcompanhamento"  , STR0053}) // "Importação - Acompanhamento"		
	aAdd(aFato,{"HQB" , "BIXCstOper"            , STR0054}) // "Custo por operação"
	aAdd(aFato,{"HLF" , "BIXReclamacoes"        , STR0055}) // "Reclamações Trabalhistas"
	aAdd(aFato,{"HLG" , "BIXRecrutamento"       , STR0056}) // "Recrutamento"	
	aAdd(aFato,{"HQV" , "BIXTreTC"              , STR0057}) // "Treinamentos por Tipo de Custo"
	aAdd(aFato,{"HKS" , "BIXDiarioEstoque"      , STR0058}) // "Estoque Diário"
	aAdd(aFato,{"HQZ" , "BIXPoder3"             , STR0059}) // "Poder de Terceiros"
	aAdd(aFato,{"HHE" , "BIXInadimplencia"      , STR0060, .F.}) // "Inadimplencia"
	aAdd(aFato,{"HHF" , "BIXMatricula"          , STR0061, .F.}) // "Matriculas"
	aAdd(aFato,{"HHG" , "BIXTurmaProf"          , STR0062, .F.}) // "Turmas e Professores"
	aAdd(aFato,{"HHJ" , "BIXLctOper"            , STR0063})	// "Lançamentos Operacionais"
	aAdd(aFato,{"HHK" , "BIXPCOVisao"           , STR0064})	// "Visão Gerencial"
	
	//====================================================
	// Se a estrutura da tabela de Unidade de Medida 
	// do Item existir adiciona os itens de Remito ao array
	//====================================================  
	If lExistHHW
		aAdd(aFato,{"HHA" , "BIXRemito"         , STR0204})// "Remito"
		aAdd(aFato,{"HHB" , "BIXDevRemito"      , STR0205})// "Devolução Remito"	
	EndIf

	//====================================================
	// Se a estrutura da tabela Natureza Financeira 
	// existir adiciona os itens de Mov. Financeiras ao array
	//====================================================  
	If lExistHYE
		aAdd(aFato,{"HYF" , "BIXSaldosBan"       , STR0289})// "Saldos Bancários"
		aAdd(aFato,{"HYG" , "BIXMovOrcadas"      , STR0290})// "Movimentações Financeiras Orçadas"
	EndIf
return aFato


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetAreas

Retornas relacionamento entre fatos e dimensões (por área)

@protected
@author  BI TEAM
@version P11                                          ?
/*/
//-------------------------------------------------------------------
function BIXGetAreas()
	Local aAuxArea	:= {}
	Local aAuxDim	:= {}
	
	//-------------------------------------------------------------------
	// Mantém o relacionamento entre fatos e dimensões em cache. 
	//-------------------------------------------------------------------
	If ( aArea == Nil )
		aArea := {} 	
	Else
		Return aArea
	EndIf 

//################################ INÍCIO ÁREA RH ################################ 

	//Fato Treinamentos Colaboradores
	aAdd(aAuxDim,"HKE") //Dimensão Estado Civil
	aAdd(aAuxDim,"HKG") //Dimensão Faixa Salarial
	aAdd(aAuxDim,"HJV")	//Dimensão Sindicato
	aAdd(aAuxDim,"HG5")	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HKD")	//Dimensão Relação Trabalho
	aAdd(aAuxDim,"HJU")	//Dimensão Turno
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJP")	//Dimensão Cargo
	aAdd(aAuxDim,"HJM")	//Dimensão Colaborador
	aAdd(aAuxDim,"HKH")	//Dimensão Tempo Casa
	aAdd(aAuxDim,"HJT")	//Dimensão Categoria Salarial
	aAdd(aAuxDim,"HK9")	//Dimensão Grau de Instrução
	aAdd(aAuxDim,"HJL")	//Dimensão Curso
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJN")	//Dimensão Instituição
	aAdd(aAuxDim,"HKI")	//Dimensão Tempo Cargo
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HK8")	//Dimensão Faixa Etária
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJO")	//Dimensão Instrutor
	aAdd(aAuxDim,"HJQ")	//Dimensão Mão-de-Obra
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HG6")	//Dimensão Tipo Curso
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HQO") //Dimensão Localidade
	aAdd(aAuxDim,"HQP") //Dimensão Plano Lotação
	aAdd(aAuxDim,"HQT") //Dimensão Unidade Lotação
	aAdd(aAuxDim,"HQ0") //Dimensão Seção
	aAdd(aAuxDim,"HQA") //Dimensão Bolsa de Estudo
	aAdd(aAuxDim,"HQR") //Dimensão Motivo Treinamento
	aAdd(aAuxArea,{"HLM", aAuxDim}) //Fato Treinamentos Colaboradores

	aAuxDim := {}

	//Fato Vida Profissional
	aAdd(aAuxDim,"HG7") //Dimensão Tipo Motivo
	aAdd(aAuxDim,"HK8") //Dimensão Faixa Etária
	aAdd(aAuxDim,"HKE") //Dimensão Estado Civil
	aAdd(aAuxDim,"HJP") //Dimensão Cargo
	aAdd(aAuxDim,"HJQ") //Dimensão Mão-de-Obra
	aAdd(aAuxDim,"HJ6") //Dimensão Moeda
	aAdd(aAuxDim,"HK9") //Dimensão Grau de Instrução
	aAdd(aAuxDim,"HG5") //Dimensão Nível Hierarquico
	aAdd(aAuxDim,"HJT") //Dimensão Categoria Salarial
	aAdd(aAuxDim,"HJB") //Dimensão Região
	aAdd(aAuxDim,"HJ5") //Dimensão Centro de Custo
	aAdd(aAuxDim,"HKA") //Dimensão Situação Colaborador
	aAdd(aAuxDim,"HJS") //Dimensão Motivo
	aAdd(aAuxDim,"HKH") //Dimensão Tempo de Casa
	aAdd(aAuxDim,"HJM") //Dimensão Colaborador
	aAdd(aAuxDim,"HJ1") //Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJV") //Dimensão Sindicato
	aAdd(aAuxDim,"HK2") //Dimensão Período
	aAdd(aAuxDim,"HKK") //Dimensão Estabelecimento
	aAdd(aAuxDim,"HKG") //Dimensão Faixa Salarial
	aAdd(aAuxDim,"HKD") //Dimensão Relação Trabalho
	aAdd(aAuxDim,"HJ4") //Dimensão Empresa
	aAdd(aAuxDim,"HJU") //Dimensão Turno
	aAdd(aAuxDim,"HKI") //Dimensão Tempo Cargo
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HQQ") //Dimensão Prestador Serviço
	aAdd(aAuxDim,"HQP") //Dimensão Plano Lotação
	aAdd(aAuxDim,"HQT") //Dimensão Unidade Lotação
	aAdd(aAuxDim,"HQO") //Dimensão Localidade
	aAdd(aAuxDim,"HQ0") //Dimensão Seção		
	aAdd(aAuxArea,{"HLQ", aAuxDim}) //Fato Vida Profissional

	aAuxDim := {}

	//Fato Banco de Horas
	aAdd(aAuxDim,"HJQ") //Dimensão Mão-de-Obra
	aAdd(aAuxDim,"HG5") //Dimensão Nível Hierarquico
	aAdd(aAuxDim,"HKH") //Dimensão Tempo de Casa
	aAdd(aAuxDim,"HJ5") //Dimensão Centro de Custo
	aAdd(aAuxDim,"HKD") //Dimensão Relação Trabalho
	aAdd(aAuxDim,"HJI") //Dimensão Tipo Horas
	aAdd(aAuxDim,"HKI") //Dimensão Tempo Cargo
	aAdd(aAuxDim,"HJM") //Dimensão Colaborador
	aAdd(aAuxDim,"HK9") //Dimensão Grau de Instrução
	aAdd(aAuxDim,"HJB") //Dimensão Região
	aAdd(aAuxDim,"HKE") //Dimensão Estado Civil
	aAdd(aAuxDim,"HJT") //Dimensão Categoria Salarial
	aAdd(aAuxDim,"HKG") //Dimensão Faixa Salarial
	aAdd(aAuxDim,"HKK") //Dimensão Estabelecimento
	aAdd(aAuxDim,"HK8") //Dimensão Faixa Etária
	aAdd(aAuxDim,"HJU") //Dimensão Turno
	aAdd(aAuxDim,"HJ1") //Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ6") //Dimensão Moeda
	aAdd(aAuxDim,"HK2") //Dimensão Período
	aAdd(aAuxDim,"HJ4") //Dimensão Empresa
	aAdd(aAuxDim,"HJV") //Dimensão Sindicato
	aAdd(aAuxDim,"HJP") //Dimensão Cargo
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HQO") //Dimensão Localidade
	aAdd(aAuxDim,"HQQ") //Dimensão Prestador Serviço
	aAdd(aAuxDim,"HQP") //Dimensão Plano Lotação
	aAdd(aAuxDim,"HQT") //Dimensão Unidade Lotação
	aAdd(aAuxDim,"HQ0") //Dimensão Seção		
	aAdd(aAuxArea,{"HLO", aAuxDim}) //Fato Banco de Horas

	aAuxDim := {}

	//Fato Folha de Pagamento
	aAdd(aAuxDim,"HJQ")	//Dimensão Mão-de-Obra
	aAdd(aAuxDim,"HG5")	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,"HKE") //Dimensão Estado Civil
	aAdd(aAuxDim,"HK8")	//Dimensão Faixa Etária
	aAdd(aAuxDim,"HKG") //Dimensão Faixa Salarial
	aAdd(aAuxDim,"HJT")	//Dimensão Categoria Salarial
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HK9")	//Dimensão Grau de Instrução
	aAdd(aAuxDim,"HJP")	//Dimensão Cargo
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HKI")	//Dimensão Tempo Cargo
	aAdd(aAuxDim,"HKH")	//Dimensão Tempo Casa
	aAdd(aAuxDim,"HKA") //Dimensão Situação Colaborador
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJR") //Dimensão Evento
	aAdd(aAuxDim,"HKD")	//Dimensão Relação Trabalho
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJU")	//Dimensão Turno
	aAdd(aAuxDim,"HJM")	//Dimensão Colaborador
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJV")	//Dimensão Sindicato
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo 
	aAdd(aAuxDim,"HQO") //Dimensão Localidade
	aAdd(aAuxDim,"HQQ") //Dimensão Prestador Serviço
	aAdd(aAuxDim,"HQP") //Dimensão Plano Lotação
	aAdd(aAuxDim,"HQT") //Dimensão Unidade Lotação
	aAdd(aAuxDim,"HQ0") //Dimensão Seção		
	aAdd(aAuxArea,{"HLP", aAuxDim}) //Fato Folha de Pagamento 
	
	aAuxDim := {}

	//Fato Treinamentos por Tipo de Custo
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HKG") //Dimensão Faixa Salarial
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJT")	//Dimensão Categoria Salarial
	aAdd(aAuxDim,"HJV")	//Dimensão Sindicato
	aAdd(aAuxDim,"HJU")	//Dimensão Turno
	aAdd(aAuxDim,"HJQ")	//Dimensão Mão-de-Obra
	aAdd(aAuxDim,"HJM")	//Dimensão Colaborador
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJN")	//Dimensão Instituição
	aAdd(aAuxDim,"HJO")	//Dimensão Instrutor
	aAdd(aAuxDim,"HJL")	//Dimensão Curso
	aAdd(aAuxDim,"HG6")	//Dimensão Tipo de Curso
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HKE") //Dimensão Estado Civil
	aAdd(aAuxDim,"HK8")	//Dimensão Faixa Etária
	aAdd(aAuxDim,"HK9")	//Dimensão Grau de Instrução
	aAdd(aAuxDim,"HG5")	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,"HKD")	//Dimensão Relação Trabalho
	aAdd(aAuxDim,"HKH")	//Dimensão Tempo Casa
	aAdd(aAuxDim,"HJP")	//Dimensão Cargo
	aAdd(aAuxDim,"HKI")	//Dimensão Tempo Cargo
	aAdd(aAuxDim,"HQO") //Dimensão Localidade
	aAdd(aAuxDim,"HQP") //Dimensão Plano Lotação
	aAdd(aAuxDim,"HQT") //Dimensão Unidade Lotação
	aAdd(aAuxDim,"HQ0") //Dimensão Seção
	aAdd(aAuxDim,"HQA") //Dimensão Bolsa de Estudo
	aAdd(aAuxDim,"HQS") //Dimensão Tipo Custo Treinamento	
	aAdd(aAuxDim,"HQR") //Dimensão Motivo Treinamento
	aAdd(aAuxArea,{"HQV", aAuxDim}) //Fato Treinamentos por Tipo de Custo
	
	aAuxDim := {}

	//Fato Reclamações Trabalhistas
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJM")	//Dimensão Colaborador	
	aAdd(aAuxDim,"HK9")	//Dimensão Grau de Instrução
	aAdd(aAuxDim,"HG5")	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,"HJV")	//Dimensão Sindicato 
	aAdd(aAuxDim,"HKA") //Dimensão Situação Colaborador	
	aAdd(aAuxDim,"HKH")	//Dimensão Tempo Casa
	aAdd(aAuxDim,"HKI")	//Dimensão Tempo Cargo
	aAdd(aAuxDim,"HQ0") //Dimensão Seção	
	aAdd(aAuxArea,{"HLF", aAuxDim}) //Fato Reclamações Trabalhistas	 

	aAuxDim := {}

	//Fato Recrutamento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda	
	aAdd(aAuxDim,"HJM") //Dimensão Colaborador
	aAdd(aAuxDim,"HK9")	//Dimensão Grau de Instrução
	aAdd(aAuxDim,"HG5")	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,"HJV")	//Dimensão Sindicato 
	aAdd(aAuxDim,"HQ0") //Dimensão Seção	
	aAdd(aAuxDim,"HQE") //Dimensão Status Requisição	
	aAdd(aAuxDim,"HQD") //Dimensão Tipo Requisição		
	aAdd(aAuxArea,{"HLG", aAuxDim}) //Fato Recrutamento

	//Cria Área RH
	aAdd(aArea,{AREA_RH,aAuxArea, STR0180}) //'RH'

//################################ FIM ÁREA RH ################################### 

	aAuxArea := {}
	aAuxDim := {}

//################################ INÍCIO ÁREA PRODUÇÃO ################################ 

	//Fato Análise de Custo por Centro de Custo
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxArea,{"HLS", aAuxDim}) //Fato Análise de Custo por Centro de Custo

	aAuxDim := {}

	//Fato GGF - Previsto
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HG1")	//Dimensão Familia Comercial
	aAdd(aAuxDim,"HG2")	//Dimensão Familia Material
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade Negócio
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJY")	//Dimensão Grupo Máquina
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro Custo
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção	
	aAdd(aAuxArea,{"HLT", aAuxDim}) //Fato GGF - Previsto

	aAuxDim := {}

	//Fato GGF - Realizado
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HG1")	//Dimensão Familia Comercial
	aAdd(aAuxDim,"HG2")	//Dimensão Familia Material
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade Negócio
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJY")	//Dimensão Grupo Máquina
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro Custo
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxArea,{"HKY", aAuxDim}) //Fato GGF - Realizado

	aAuxDim := {}

	//Fato Custo Padrão por Item
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção
	aAdd(aAuxArea,{"HKU", aAuxDim}) //Fato Custo Padrão por Item

	aAuxDim := {}

	//Fato Custo por Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção
	aAdd(aAuxArea,{"HKV", aAuxDim}) //Fato Custo por Item

	aAuxDim := {}

	//Fato Produção - Prevista
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa 
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção	
	aAdd(aAuxDim,"HQU")	//Dimensão Tipo Produção
	aAdd(aAuxArea,{"HLU", aAuxDim}) //Fato Produção - Prevista

	aAuxDim := {}

	//Fato Produção - Carteira
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção	
	aAdd(aAuxDim,"HQU")	//Dimensão Tipo Produção
	aAdd(aAuxArea,{"HLY", aAuxDim}) //Fato Produção - Carteira

	aAuxDim := {}

	//Fato Produção - Realizada
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção	
	aAdd(aAuxDim,"HQU")	//Dimensão Tipo Produção
	aAdd(aAuxArea,{"HKW", aAuxDim}) //Fato Produção - Realizada

	aAuxDim := {}

	//Fato Mão-de-Obra Prevista
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJY")	//Dimensão Grupo Máquina
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção
	aAdd(aAuxDim,"HGH")	//Dimensão Tipo Mão de Obra
	aAdd(aAuxArea,{"HLX", aAuxDim}) //Fato Mão-de-Obra Prevista

	aAuxDim := {}

	//Fato GGF - Carteira
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJY")	//Dimensão Grupo Máquina
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção		
	aAdd(aAuxArea,{"HLW", aAuxDim}) //Fato GGF - Carteira

	aAuxDim := {}

	//Fato Matéria-Prima - Carteira
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção	
	aAdd(aAuxDim,"HQU")	//Dimensão Tipo Produção
	aAdd(aAuxArea,{"HLZ", aAuxDim}) //Fato Matéria-Prima - Carteira

	aAuxDim := {}

	//Fato Mão-de-Obra - Realizada
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJY")	//Dimensão Grupo Máquina
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção
	aAdd(aAuxDim,"HGH")	//Dimensão Tipo Mão de Obra
	aAdd(aAuxArea,{"HKX", aAuxDim}) //Fato Mão-de-Obra - Realizada

	aAuxDim := {}

	//Fato Mão-de-Obra - Carteira
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJY")	//Dimensão Grupo Máquina
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção
	aAdd(aAuxDim,"HGH")	//Dimensão Tipo Mão de Obra
	aAdd(aAuxArea,{"HKZ", aAuxDim}) //Fato Mão-de-Obra - Carteira

	aAuxDim := {}

	//Fato Matéria-Prima - Consumida
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção
	aAdd(aAuxArea,{"HLR", aAuxDim}) //Fato Matéria-Prima - Consumida  
	
	aAuxDim := {}

	//Fato Matéria-Prima - Prevista
	aAdd(aAuxDim,"HJX")	//Dimensão Planejador
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção	
	aAdd(aAuxDim,"HQC")	//Dimensão Operação
	aAdd(aAuxArea,{"HLV", aAuxDim}) //Fato Matéria-Prima - Prevista 
	
	aAuxDim := {} 

	//Fato Custo por Operação	
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HQC")	//Dimensão Operação
	aAdd(aAuxDim,"HGG")	//Dimensão Linha de Produção
	aAdd(aAuxArea,{"HQB", aAuxDim}) //Fato Custo por Operação	

	//Cria Área Produção
	aAdd(aArea,{AREA_PROD,aAuxArea, STR0181}) //"Produção"

//################################ FIM ÁREA PRODUÇÃO ################################### 

	aAuxArea := {}
	aAuxDim := {}

//################################ INÍCIO ÁREA MATERIAIS ################################ 

	//Fato Compras Carteira
	aAdd(aAuxDim,"HJZ")	//Dimensão Comprador
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HQH") //Dimensão Natureza Compra
	aAdd(aAuxDim,"HJH") //Dimensão Referencia
	aAdd(aAuxDim,"HQG") //Dimensão Situacao Compra
	aAdd(aAuxDim,"HGE") //Dimensão Grupo Fornecedor
	aAdd(aAuxArea,{"HKQ", aAuxDim}) //Fato Compras Carteira

	aAuxDim := {}

	//Fato Qualidade Carteira
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HK0")	//Dimensão Motivo Rejeição
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HGE")	//Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,"HGF")	//Dimensão Criticidade
	aAdd(aAuxDim,"HJH")	//Dimensão Referencia
	aAdd(aAuxArea,{"HKP", aAuxDim}) //Fato Qualidade Carteira

	aAuxDim := {}

	//Fato Recebimento das Compras
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJZ")	//Dimensão Comprador
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HG0") //Dimensão CFOP		
	aAdd(aAuxDim,"HJ9") //Dimensão Natureza da Operação
	aAdd(aAuxDim,"HJH") //Dimensão Referencia
	aAdd(aAuxDim,"HQH") //Dimensão Natureza Compra
	aAdd(aAuxDim,"HQG") //Dimensão Situação Compra
	aAdd(aAuxDim,"HGE") //Dimensão Grupo Fornecedor
	aAdd(aAuxArea,{"HKM", aAuxDim}) //Fato Recebimento das Compras

	aAuxDim := {}

	//Fato Qualidade
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HK0")	//Dimensão Motivo Rejeição
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda           
	aAdd(aAuxDim,"HGF")	//Dimensão Criticidade
	aAdd(aAuxDim,"HJH")	//Dimensão Referencia     
	aAdd(aAuxDim,"HGE")	//Dimensão Grupo de Fornecedor
	aAdd(aAuxArea,{"HKN", aAuxDim}) //Fato Qualidade

	aAuxDim := {}

	//Fato Devolução de Compras
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJZ")	//Dimensão Comprador
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HJ9") //Dimensão Natureza da Operação	
	aAdd(aAuxDim,"HG0") //Dimensão CFOP			
	aAdd(aAuxDim,"HJH") //Dimensão Referencia
	aAdd(aAuxDim,"HQH") //Dimensão Natureza Compra
	aAdd(aAuxDim,"HQG") //Dimensão Situação Compra
	aAdd(aAuxDim,"HGE") //Dimensão Grupo Fornecedor
	aAdd(aAuxArea,{"HKL", aAuxDim}) //Fato Devolução de Compras

	aAuxDim := {}

	//Fato Compras
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJZ")	//Dimensão Comprador
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HJH") //Dimensão Referencia
	aAdd(aAuxDim,"HQH") //Dimensão Natureza Compra
	aAdd(aAuxDim,"HQG") //Dimensão Situação Compra
	aAdd(aAuxDim,"HGE") //Dimensão Grupo Fornecedor
	aAdd(aAuxArea,{"HKO", aAuxDim}) //Fato Compras

	aAuxDim := {}

	//Fato Estoque Mensal
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxArea,{"HKR", aAuxDim}) //Fato Estoque Mensal

	aAuxDim := {}

	//Fato Estoque Diário
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HJH") //Dimensão Referencia
	aAdd(aAuxDim,"HG0") //Dimensão CFOP
	aAdd(aAuxDim,"HJ9") //Dimensão Natureza da Operação
	aAdd(aAuxArea,{"HKS", aAuxDim}) //Fato Estoque Diário

	aAuxDim := {}

	//Fato Saldo do Estoque Diário
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJH")	//Dimensão Referencia
	aAdd(aAuxArea,{"HKT", aAuxDim}) //Fato Saldo do Estoque Diário
	
	aAuxDim := {}
	
	//Fato Importação - Compras
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJZ")	//Dimensão Comprador
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HJ2") //Dimensão Transportadora
	aAdd(aAuxDim,"HKJ") //Dimensão Fornecedor
	aAdd(aAuxDim,"HJH") //Dimensão Referência
	aAdd(aAuxDim,"HGK") //Dimensão Banco
	aAdd(aAuxDim,"HGM") //Dimensão Incoterm
	aAdd(aAuxDim,"HQL") //Dimensão País Origem
	aAdd(aAuxDim,"HQM") //Dimensão Situação Importação
	aAdd(aAuxDim,"HGR") //Dimensão Via Transporte
	aAdd(aAuxDim,"HGE") //Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,"HGQ") //Dimensão Itinerário   
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxArea,{"HQI", aAuxDim}) //Fato Importação - Compras
	
	aAuxDim := {}
	
	//Fato Importação - Despesas
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJZ")	//Dimensão Comprador
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HJ2") //Dimensão Transportadora
	aAdd(aAuxDim,"HKJ") //Dimensão Fornecedor
	aAdd(aAuxDim,"HJH") //Dimensão Referência
	aAdd(aAuxDim,"HGK") //Dimensão Banco
	aAdd(aAuxDim,"HGM") //Dimensão Incoterm
	aAdd(aAuxDim,"HQL") //Dimensão País Origem
	aAdd(aAuxDim,"HQM") //Dimensão Situação Importação
	aAdd(aAuxDim,"HGR") //Dimensão Via Transporte
	aAdd(aAuxDim,"HGE") //Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,"HGQ") //Dimensão Itinerário
	aAdd(aAuxDim,"HGS") //Dimensão Ponto Controle
	aAdd(aAuxDim,"HGL") //Dimensão Despesa    
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxArea,{"HQJ", aAuxDim}) //Fato Importação - Despesas     
	
	aAuxDim := {}

	//Fato Estoque - Poder Terceiro        
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento 
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio  
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJD")	//Dimensão Depósito
	aAdd(aAuxDim,"HGC")	//Dimensão Tipo Item
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HK6")	//Dimensão Tipo Movimento
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque   
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material 
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial  
	aAdd(aAuxDim,"HQX")	//Dimensão Tipo Poder Terceiro
	aAdd(aAuxDim,"HGE") //Dimensão Grupo Fornecedor 
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor       
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo de Cliente
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HK6") //Tipo Movimento
	aAdd(aAuxArea,{"HQZ", aAuxDim}) //Fato Estoque - Poder Terceiro  

	aAuxDim := {}
	
	//Fato Importação - Acompanhamento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJZ")	//Dimensão Comprador
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HJ2") //Dimensão Transportadora
	aAdd(aAuxDim,"HKJ") //Dimensão Fornecedor
	aAdd(aAuxDim,"HJH") //Dimensão Referência
	aAdd(aAuxDim,"HGK") //Dimensão Banco
	aAdd(aAuxDim,"HGM") //Dimensão Incoterm
	aAdd(aAuxDim,"HQL") //Dimensão País Origem
	aAdd(aAuxDim,"HQM") //Dimensão Situação Importação
	aAdd(aAuxDim,"HGR") //Dimensão Via Transporte
	aAdd(aAuxDim,"HGE") //Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,"HGQ") //Dimensão Itinerário
	aAdd(aAuxDim,"HGS") //Dimensão Ponto Controle
	aAdd(aAuxDim,"HQN") //Dimensão Tipo de Evento
	aAdd(aAuxArea,{"HQK", aAuxDim}) //Fato Importação - Acompanhamento
	

	//Cria Área Materiais
	aAdd(aArea,{AREA_MAT,aAuxArea, STR0182}) //"Materiais"

//################################ FIM ÁREA MATERIAIS ################################### 

	aAuxArea := {}
	aAuxDim := {}

//################################ INÍCIO ÁREA FINANÇAS ################################ 

	//Fato Contas a Receber - Vencimento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJF")	//Dimensão Modalidade
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJG")	//Dimensão Espécie Documento
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HG4")	//Dimensão Portador
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	If lExistHYE
		aAdd(aAuxDim,"HYE")	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLE", aAuxDim}) //Fato Contas a Receber - Vencimento

	aAuxDim := {}

	//Fato Contas a Receber - Recebimento
	aAdd(aAuxDim,"HJG")	//Dimensão Espécie Documento
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJF")	//Dimensão Modalidade
	aAdd(aAuxDim,"HG4")	//Dimensão Portador
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	If lExistHYE
		aAdd(aAuxDim,"HYE")	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLJ", aAuxDim}) //Fato Contas a Receber - Recebimento

	aAuxDim := {}

	//Fato Contas a Receber - Carteira
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJG")	//Dimensão Espécie Documento
	aAdd(aAuxDim,"HG4")	//Dimensão Portador
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJF")	//Dimensão Modalidade
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	If lExistHYE
		aAdd(aAuxDim,"HYE")	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLL", aAuxDim}) //Fato Contas a Receber - Carteira

	aAuxDim := {}

	//Fato Contas a Pagar - Vencimento
	aAdd(aAuxDim,"HJF")	//Dimensão Modalidade
	aAdd(aAuxDim,"HG4")	//Dimensão Portador
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HJG")	//Dimensão Espécie Documento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HGE")	//Dimensão Grupo de Fornecedor
	If lExistHYE
		aAdd(aAuxDim,"HYE")	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLD", aAuxDim}) //Fato Contas a Pagar - Vencimento

	aAuxDim := {}

	//Fato Contas a Pagar - Pagamento
	aAdd(aAuxDim,"HJG")	//Dimensão Espécie Documento
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HG4")	//Dimensão Portador
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJF")	//Dimensão Modalidade
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HGE")	//Dimensão Grupo de Fornecedor
	If lExistHYE
		aAdd(aAuxDim,"HYE")	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLI", aAuxDim}) //Fato Contas a Pagar - Pagamento

	aAuxDim := {}

	//Fato Contas a Pagar - Carteira
	aAdd(aAuxDim,"HJG")	//Dimensão Espécie Documento
	aAdd(aAuxDim,"HG4")	//Dimensão Portador
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJF")	//Dimensão Modalidade
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HGE")	//Dimensão Grupo de Fornecedor
	If lExistHYE
		aAdd(aAuxDim,"HYE")	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLK", aAuxDim}) //Fato Contas a Pagar - Carteira

	//====================================================
	// Se a estrutura da tabela Natureza Financeira 
	// existir adiciona os itens de Mov. Financeiras ao array
	//====================================================  
	If lExistHYE
		aAuxDim := {}

		//Fato Saldos Bancários
		aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
		aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
		aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
		aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
		aAdd(aAuxDim,"HG4")	//Dimensão Portador
		aAdd(aAuxArea,{"HYF", aAuxDim}) 
	
		aAuxDim := {}
	
		//Fato Movimentações Financeiras Orçadas
		aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
		aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
		aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
		aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
		aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
		aAdd(aAuxDim,"HYE")	//Dimensão Natureza Financeira
		aAdd(aAuxArea,{"HYG", aAuxDim}) 
	EndIf

/* Fluxo de caixa retirado momentaneamente conforme decisão de toda as linhas de Produto devido a dificuldade de apresentar indicadores realmente úteis.

	aAuxDim := {}

	//Fato Fluxo de Caixa Realizado
	aAdd(aAuxDim,"HJG")	//Dimensão Espécie Documento
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HK6")	//Dimensão Tipo Movimento
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HG4")	//Dimensão Portador
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HK7")	//Dimensão Origem
	aAdd(aAuxDim,"HJF")	//Dimensão Modalidade
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxArea,{"HL8", aAuxDim}) //Fato Fluxo de Caixa Realizado

	aAuxDim := {}

	//Fato Fluxo de Caixa Previsto
	aAdd(aAuxDim,"HJG")	//Dimensão Espécie Documento
	aAdd(aAuxDim,"HKJ")	//Dimensão Fornecedor
	aAdd(aAuxDim,"HK6")	//Dimensão Tipo Movimento
	aAdd(aAuxDim,"HK7")	//Dimensão Origem
	aAdd(aAuxDim,"HG4")	//Dimensão Portador
	aAdd(aAuxDim,"HJF")	//Dimensão Modalidade
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxArea,{"HLH", aAuxDim}) //Fato Fluxo de Caixa Previsto
*/
	//Cria Área Finanças
	aAdd(aArea,{AREA_FIN,aAuxArea, STR0183}) //"Finanças"

//################################ FIM ÁREA FINANÇAS ################################### 

	aAuxArea := {}
	aAuxDim := {}

//################################ INÍCIO ÁREA CONTROLADORIA ################################ 

	//Fato Contabilidade
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJE")	//Dimensão Conta Contábil
	aAdd(aAuxDim,"HK5")	//Dimensão Plano de Contas
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo
	aAdd(aAuxDim,"HQ8") //Dimensão Unidade Organizacional
	aAdd(aAuxDim,"HQ9") //Dimensão Projeto
	aAdd(aAuxDim,"HG8") //Dimensão Classe Valor
	aAdd(aAuxDim,"HG9") //Dimensão Item Contábil
	aAdd(aAuxDim,"HGY") //Dimensão Cenário Contábil					
	aAdd(aAuxArea,{"HL9", aAuxDim}) //Fato Contabilidade

	aAuxDim := {}

	//Fato Orçamento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HK5")	//Dimensão Plano de Contas
	aAdd(aAuxDim,"HJE")	//Dimensão Conta Contábil
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ5")	//Dimensão Centro de Custo
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKF") //Dimensão Plano Centro Custo	
	aAdd(aAuxDim,"HGZ") //Dimensão Cenário Orçamentário
	aAdd(aAuxDim,"HQ1") //Dimensão Unidade Orçamentária
	aAdd(aAuxDim,"HQ6") //Dimensão Sequência Orçamento
	aAdd(aAuxDim,"HQ7") //Dimensão Versão Orçamento
	aAdd(aAuxDim,"HG8") //Dimensão Classe Valor
	aAdd(aAuxDim,"HG9") //Dimensão Item Contábil
	aAdd(aAuxDim,"HQ8") //Dimensão Unidade Organizacional
	aAdd(aAuxDim,"HQ9") //Dimensão Projeto
	aAdd(aAuxDim,"HGY") //Dimensão Cenário Contábil
	aAdd(aAuxArea,{"HLC", aAuxDim}) //Fato Orçamento

	aAuxDim := {}

	//Fato Indicadores Gerenciais
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HK5")	//Dimensão Plano de Contas
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HQ8")	//Dimensão Unidade Organizacional
	aAdd(aAuxDim,"HGY")	//Dimensão Cenário Contábil					
	aAdd(aAuxDim,"HQ9")	//Dimensão Projeto
	aAdd(aAuxArea,{"HLA", aAuxDim}) //Fato Indicadores Gerenciais

	//Cria Área Controladoria
	aAdd(aArea,{AREA_CONTROL,aAuxArea, STR0184}) //"Controladoria"

//################################ FIM ÁREA CONTROLADORIA ################################### 

	aAuxArea := {}
	aAuxDim := {}

//################################ INÍCIO ÁREA COMERCIAL ################################ 

	//Fato Previsão de Vendas
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxArea,{"HL1", aAuxDim}) //Fato Previsão de Vendas

	aAuxDim := {}

	//Fato Faturamento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxDim,"HGI")	//Dimensão Rota
	aAdd(aAuxDim,"HGN")	//Dimensão Tabela de Preço
	aAdd(aAuxArea,{"HL2", aAuxDim}) //Fato Faturamento

	aAuxDim := {}

	//Fato Carteira de Vendas
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HK1")	//Dimensão Situação Crédito
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxDim,"HGI")	//Dimensão Rota
	aAdd(aAuxDim,"HGN")	//Dimensão Tabela de Preço
	aAdd(aAuxArea,{"HL3", aAuxDim}) //Fato Carteira de Vendas

	aAuxDim := {}

	//Fato Vendas
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HK1")	//Dimensão Situação Crédito
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxDim,"HGI")	//Dimensão Rota
	aAdd(aAuxDim,"HGN")	//Dimensão Tabela de Preço
	aAdd(aAuxArea,{"HL4", aAuxDim}) //Fato Vendas

	aAuxDim := {}

	//Fato Cotas de Vendas
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxArea,{"HL5", aAuxDim}) //Fato Cotas de Vendas

	aAuxDim := {}

	//Fato Devolução de Vendas
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxDim,"HGI")	//Dimensão Rota
	aAdd(aAuxArea,{"HL6", aAuxDim}) //Fato Devolução de Vendas

	aAuxDim := {}

	//Fato Avaliação de Crédito
	aAdd(aAuxDim,"HK1")	//Dimensão Situação Crédito
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxDim,"HGN")	//Dimensão Tabela de Preço
	aAdd(aAuxArea,{"HL0", aAuxDim}) //Fato Avaliação de Crédito

	aAuxDim := {}

	//Fato Entregas de Vendas
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxDim,"HGI")	//Dimensão Rota
	aAdd(aAuxArea,{"HL7", aAuxDim}) //Fato Entregas de Vendas  
	
	aAuxDim := {}

	//Fato Exportação - Faturamento   
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda       
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJC")	//Dimensão Representante
	aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
	aAdd(aAuxDim,"HG0")	//Dimensão CFOP
	aAdd(aAuxDim,"HJ8")	//Dimensão Item
	aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
	aAdd(aAuxDim,"HG2")	//Dimensão Família Material
	aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente								
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
	aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
	aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
	aAdd(aAuxDim,"HJH")	//Dimensão Referência
	aAdd(aAuxDim,"HGJ")	//Dimensão Situação Exportação	
	aAdd(aAuxDim,"HGR")	//Dimensão Via Transporte
	aAdd(aAuxDim,"HGM")	//Dimensão Incoterm
	aAdd(aAuxDim,"HGP")	//Dimensão Natureza Exportação
	aAdd(aAuxDim,"HGQ")	//Dimensão Itinerário	
	aAdd(aAuxDim,"HKJ")	//Dimensão Derivada
	aAdd(aAuxArea,{"HQ2", aAuxDim}) //Fato Exportação - Faturamento 
	
	aAuxDim := {}

	//Fato Exportação - Despesas 
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda       
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente		
	aAdd(aAuxDim,"HJB")	//Dimensão Região
	aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,"HGJ")	//Dimensão Situação Exportação	
	aAdd(aAuxDim,"HGM")	//Dimensão Incoterm
	aAdd(aAuxDim,"HGP")	//Dimensão Natureza Exportação
	aAdd(aAuxDim,"HGL")	//Dimensão Despesa
	aAdd(aAuxDim,"HGQ")	//Dimensão Itinerário	
	aAdd(aAuxDim,"HGS")	//Dimensão Ponto Controle
	aAdd(aAuxDim,"HGO")	//Dimensão Classificação Despesa
	aAdd(aAuxDim,"HGR")	//Dimensão Via Transporte
	aAdd(aAuxDim,"HKJ")	//Dimensão Derivada
	aAdd(aAuxArea,{"HQ3", aAuxDim}) //Fato Exportação - Despesas 
	
	aAuxDim := {}

	//Fato Exportação - Lead Time 
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa     
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento	
	aAdd(aAuxDim,"HJ7")	//Dimensão Cliente	
	aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
	aAdd(aAuxDim,"HJB")	//Dimensão Região 
	aAdd(aAuxDim,"HGT")	//Dimensão Trecho Controle	
	aAdd(aAuxDim,"HGJ")	//Dimensão Situação Exportação	
	aAdd(aAuxDim,"HGM")	//Dimensão Incoterm
	aAdd(aAuxDim,"HGP")	//Dimensão Natureza Exportação  
	aAdd(aAuxDim,"HGQ")	//Dimensão Itinerário	
	aAdd(aAuxDim,"HGR")	//Dimensão Via Transporte
	aAdd(aAuxDim,"HKJ")	//Dimensão Derivada
	aAdd(aAuxArea,{"HQ4", aAuxDim}) //Fato Exportação - Lead Time 

	If lExistHHW
		aAuxDim := {}
	
		//Fato Remito
		aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
		aAdd(aAuxDim,"HK2")	//Dimensão Período
		aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
		aAdd(aAuxDim,"HJ8")	//Dimensão Item
		aAdd(aAuxDim,"HG2")	//Dimensão Família Material
		aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
		aAdd(aAuxDim,"HG0")	//Dimensão CFOP
		aAdd(aAuxDim,"HJC")	//Dimensão Representante
		aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
		aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
		aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
		aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
		aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
		aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
		aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
		aAdd(aAuxDim,"HJB")	//Dimensão Região
		aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
		aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
		aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
		aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
		aAdd(aAuxDim,"HJH")	//Dimensão Referência
		aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
		aAdd(aAuxDim,"HGI")	//Dimensão Rota
		aAdd(aAuxDim,"HGN")	//Dimensão Tabela de Preço
		aAdd(aAuxDim,"HHW")// Unid. Medida Item
		aAdd(aAuxArea,{"HHA", aAuxDim}) //Fato Remito  
		
		//Fato Devolução de Remito
		aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
		aAdd(aAuxDim,"HJ9")	//Dimensão Natureza de Operação
		aAdd(aAuxDim,"HG3")	//Dimensão Grupo de Estoque
		aAdd(aAuxDim,"HJB")	//Dimensão Região
		aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio
		aAdd(aAuxDim,"HJ2")	//Dimensão Transportadora
		aAdd(aAuxDim,"HG0")	//Dimensão CFOP
		aAdd(aAuxDim,"HK2")	//Dimensão Período
		aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
		aAdd(aAuxDim,"HG1")	//Dimensão Família Comercial
		aAdd(aAuxDim,"HJ0")	//Dimensão Grupo Cliente
		aAdd(aAuxDim,"HJ7")	//Dimensão Cliente
		aAdd(aAuxDim,"HJC")	//Dimensão Representante
		aAdd(aAuxDim,"HJ3")	//Dimensão Produto Comercial
		aAdd(aAuxDim,"HJ8")	//Dimensão Item
		aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
		aAdd(aAuxDim,"HG2")	//Dimensão Família Material
		aAdd(aAuxDim,"HJA")	//Dimensão Condição de Pagamento
		aAdd(aAuxDim,"HGA")	//Dimensão Canal Venda
		aAdd(aAuxDim,"HGB")	//Dimensão Microrregião
		aAdd(aAuxDim,"HJH")	//Dimensão Referência
		aAdd(aAuxDim,"HGD")	//Dimensão Região Comercial
		aAdd(aAuxDim,"HGI")	//Dimensão Rota
		aAdd(aAuxDim,"HHW")// Unid. Medida Item
		aAdd(aAuxArea,{"HHB", aAuxDim}) //Fato Devolução de Remito	
	EndIf
	
	//Cria Área Comercial
	aAdd(aArea,{AREA_COM,aAuxArea, STR0185 }) //"Comercial"

//################################ FIM ÁREA COMERCIAL ###################################                                    

	aAuxArea := {}
	aAuxDim := {}

//################################## INÍCIO ÁREA PCO ####################################

	//Fato Lançamentos Operacionais
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ5") //Dimensão Centro de Custo
	aAdd(aAuxDim,"HG8") //Dimensão Classe de Valor
	aAdd(aAuxDim,"HHM") //Dimensão Classe Orçamentária 
	aAdd(aAuxDim,"HHL") //Dimensão Conta Orçamentária 
	aAdd(aAuxDim,"HHO") //Dimensão Entidade Orçamentária 05 
	aAdd(aAuxDim,"HHP") //Dimensão Entidade Orçamentária 06 
	aAdd(aAuxDim,"HHQ") //Dimensão Entidade Orçamentária 07 
	aAdd(aAuxDim,"HHR") //Dimensão Entidade Orçamentária 08 
	aAdd(aAuxDim,"HHS") //Dimensão Entidade Orçamentária 09 
	aAdd(aAuxDim,"HG9") //Dimensão Item Contábil
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HHN") //Dimensão Operação Orçamentária
	aAdd(aAuxDim,"HHT") //Dimensão Tipo de Saldo      
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio  
	aAdd(aAuxDim,"HK2")	//Dimensão Período
	aAdd(aAuxArea,{"HHJ", aAuxDim}) //Fato Lançamentos Operacionais  
		
	aAuxDim := {}
	
	//Fato Visão Gerencial
	aAdd(aAuxDim,"HJ4")	//Dimensão Empresa
	aAdd(aAuxDim,"HKK")	//Dimensão Estabelecimento
	aAdd(aAuxDim,"HJ5") //Dimensão Centro de Custo
	aAdd(aAuxDim,"HG8") //Dimensão Classe de Valor
	aAdd(aAuxDim,"HHM") //Dimensão Classe Orçamentária 
	aAdd(aAuxDim,"HHL") //Dimensão Conta Orçamentária    
	aAdd(aAuxDim,"HHO") //Dimensão Entidade Orçamentária 05 
	aAdd(aAuxDim,"HHP") //Dimensão Entidade Orçamentária 06 
	aAdd(aAuxDim,"HHQ") //Dimensão Entidade Orçamentária 07 
	aAdd(aAuxDim,"HHR") //Dimensão Entidade Orçamentária 08 
	aAdd(aAuxDim,"HHS") //Dimensão Entidade Orçamentária 09 
	aAdd(aAuxDim,"HG9") //Dimensão Item Contábil
	aAdd(aAuxDim,"HJ6")	//Dimensão Moeda
	aAdd(aAuxDim,"HHN") //Dimensão Operação Orçamentária
	aAdd(aAuxDim,"HHT") //Dimensão Tipo de Saldo      
	aAdd(aAuxDim,"HJ1")	//Dimensão Unidade de Negócio  
	aAdd(aAuxDim,"HHU")	//Dimensão Visão Gerencial     
	aAdd(aAuxDim,"HK2")	//Dimensão Período  
	aAdd(aAuxArea,{"HHK", aAuxDim}) //Fato Visão Gerencial      
	
	//Cria Área PCO
	aAdd(aArea,{AREA_PCO,aAuxArea, STR0186 }) //PCO

return aArea  


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetMap

Retornas relacionamento entre fatos tabelas Protheus (mapeamento)

@protected
@author  BI TEAM
@version P11                                          
/*/
//-------------------------------------------------------------------

Function BIXGetMap()
	//-------------------------------------------------------------------
	// Mantém o relacionamento entre fatos e tabelas em cache. 
	//-------------------------------------------------------------------
	If ( aMap == Nil )
		aMap := {} 	
	Else
		Return aMap
	EndIf 
	
	
	aAdd(aMap,{"HL0" , "SA1" , STR0001}) // "Avaliação de Crédito"
	aAdd(aMap,{"HL1" , "SC4" , STR0003}) // "Previsão de Vendas"
	aAdd(aMap,{"HL2" , "SD2" , STR0002}) // "Faturamento"
	aAdd(aMap,{"HL3" , "SC5" , STR0004}) // "Carteira de Vendas"
	aAdd(aMap,{"HL4" , "SC5" , STR0005}) // "Vendas"
	aAdd(aMap,{"HL5" , "SCT" , STR0006}) // "Cotas de Vendas"
	aAdd(aMap,{"HL6" , "SD1" , STR0007}) // "Devolução de Vendas"
	aAdd(aMap,{"HL7" , "SC9" , STR0008}) // "Entregas de Vendas"
	aAdd(aMap,{"HL9" , "CTI" , STR0010}) // "Contabilidade" - BIXContab
	aAdd(aMap,{"HLA" , "CTI" , STR0011}) // "Indicadores Gerenciais"
	aAdd(aMap,{"HLC" , "CTI" , STR0012}) // "Orçamento" - BIXOrcam
	aAdd(aMap,{"HLD" , "SE2" , STR0013}) // "Contas a Pagar - Vencimento"
	aAdd(aMap,{"HLE" , "SE1" , STR0014}) // "Contas a Receber - Vencimento"
	aAdd(aMap,{"HLI" , "SE5" , STR0016}) // "Contas a Pagar - Pagamento"
	aAdd(aMap,{"HLJ" , "SE5" , STR0017}) // "Contas a Receber - Recebimento"
	aAdd(aMap,{"HLK" , "SE2" , STR0018}) // "Contas a Pagar - Carteira"
	aAdd(aMap,{"HLL" , "SE1" , STR0019}) // "Contas a Receber - Carteira"
	If lExistHHW
		aAdd(aMap,{"HHA" , "SD2" , STR0204}) // "Remito"
		aAdd(aMap,{"HHB" , "SD1" , STR0205}) // "Devolução de Remito"
	Endif
	
	// Tratamento diferenciado para fatos com mais de uma tabela no fluxo (RA4 e RA3)
	If !Empty(xFilial("RA4"))
		aAdd(aMap,{"HLM" , "RA4" , STR0020}) // "Treinamentos Colaboradores"
	ElseIf !Empty(xFilial("RA3"))
		aAdd(aMap,{"HLM" , "RA3" , STR0020}) // "Treinamentos Colaboradores"
	Else
		aAdd(aMap,{"HLM" , "RA4" , STR0020}) // "Treinamentos Colaboradores"
	EndIf
	
	aAdd(aMap,{"HLO" , "SPI" , STR0021}) // "Banco de Horas"
	aAdd(aMap,{"HLP" , "SRA" , STR0022}) // "Folha de Pagamento"
	aAdd(aMap,{"HLQ" , "SRA" , STR0023}) // "Vida Profissional"
	aAdd(aMap,{"HLR" , "SD3" , STR0024}) // "Matéria-Prima - Consumida"
	
	// Tratamento diferenciado para fatos com mais de uma tabela no fluxo (SD1, SD2 e SD3)
	If !Empty(xFilial("SD1"))
		aAdd(aMap,{"HLS" , "SD1" , STR0025}) // "Analise de Custo por Centro de Custo"
	ElseIf !Empty(xFilial("SD2"))
		aAdd(aMap,{"HLS" , "SD2" , STR0025}) // "Analise de Custo por Centro de Custo"
	ElseIf !Empty(xFilial("SD3"))
		aAdd(aMap,{"HLS" , "SD3" , STR0025}) // "Analise de Custo por Centro de Custo"
	Else
		aAdd(aMap,{"HLS" , "SD1" , STR0025}) // "Analise de Custo por Centro de Custo"
	EndIf
	
	aAdd(aMap,{"HLU" , "SC2" , STR0027}) // "Produção - Prevista"
	aAdd(aMap,{"HLV" , "SD4" , STR0028}) // "Matéria-Prima - Prevista"
	aAdd(aMap,{"HLX" , "SC2" , STR0029}) // "Mão-de-Obra - Prevista"
	aAdd(aMap,{"HLY" , "SC2" , STR0031}) // "Produção - Carteira"
	aAdd(aMap,{"HLZ" , "SD4" , STR0032}) // "Matéria-Prima - Carteira"
	aAdd(aMap,{"HKZ" , "SC2" , STR0033}) // "Mão-de-Obra - Carteira"
	aAdd(aMap,{"HKW" , "SD3" , STR0035}) // "Produção - Realizada"
	aAdd(aMap,{"HKX" , "SC2" , STR0036}) // "Mão-de-Obra - Realizada"
	aAdd(aMap,{"HKV" , "SB1" , STR0037}) // "Custo por Item"
	aAdd(aMap,{"HKU" , "SB1" , STR0038}) // "Custo Padrão por Item"
	aAdd(aMap,{"HKT" , "SB2" , STR0039}) // "Saldo do Estoque Diário"
	aAdd(aMap,{"HKR" , "SB2" , STR0040}) // "Estoque Mensal"
	aAdd(aMap,{"HKQ" , "SC7" , STR0041}) // "Compras Carteira"
	aAdd(aMap,{"HKP" , "SD7" , STR0042}) // "Qualidade Carteira"
	aAdd(aMap,{"HKN" , "SD7" , STR0043}) // "Qualidade"
	aAdd(aMap,{"HKM" , "SD1" , STR0044}) // "Recebimento das Compras"
	aAdd(aMap,{"HKL" , "SD2" , STR0045}) // "Devolução de Compras"
	aAdd(aMap,{"HKO" , "SC7" , STR0046}) // "Compras"
	aAdd(aMap,{"HQ2" , "SD2" , STR0047}) // "Exportação - Faturamento"
	aAdd(aMap,{"HQ3" , "EET" , STR0048}) // "Exportação - Despesas"
	aAdd(aMap,{"HQI" , "SD1" , STR0051}) // "Importação - Compras"
	aAdd(aMap,{"HQJ" , "SWW" , STR0052}) // "Importação - Despesas"
	aAdd(aMap,{"HQB" , "SD3" , STR0054}) // "Custo por operação"
	aAdd(aMap,{"HLF" , "RE0" , STR0055}) // "Reclamações Trabalhistas"
	aAdd(aMap,{"HLG" , "SRA" , STR0056}) // "Recrutamento"
	aAdd(aMap,{"HKS" , "SB2" , STR0058}) // "Estoque Diário"
	aAdd(aMap,{"HQZ" , "SB6" , STR0059}) // "Poder de Terceiros"
	aAdd(aMap,{"HHJ" , "AKD" , STR0063}) // "Lançamentos Operacionais"
	aAdd(aMap,{"HHK" , "AKP" , STR0064}) // "Visão Gerencial"
	If lExistHYE
		aAdd(aMap,{"HYF" , "SE8" , STR0289}) // "Saldos Bancários"
		aAdd(aMap,{"HYG" , "SE7" , STR0290}) // "Movimentações Financeiras Orçadas"
	EndIf

Return aMap