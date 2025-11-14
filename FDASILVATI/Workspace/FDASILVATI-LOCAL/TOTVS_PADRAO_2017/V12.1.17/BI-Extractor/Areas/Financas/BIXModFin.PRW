#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModFIN()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}
	Local lMovFin	:= BIXBEFindX3("HLE_CCUSTO")
	

	//Fato Contas a Receber - Vencimento
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLE_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HJF", "BIXModalCobranca"		, STR0094, "SX5"	,	, "HLE_MODALI"})	//Dimensão Modalidade
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,	, "HLE_CLIENT"})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLE_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJG", "BIXDocEspec"			, STR0077, "SX5"	,	, "HLE_ESPDOC"})	//Dimensão Espécie Documento
	aAdd(aAuxDim,{"HJC", "BIXRepresentante"		, STR0108, "SA3"	,	, "HLE_REPRES"})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLE_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HG4", "BIXPortador"			, STR0104, "SA6"	,	, "HLE_BANCO"})	//Dimensão Portador
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLE_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLE_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,	, "HLE_GRPCLI"})	//Dimensão Grupo Cliente
	//=======================================================
	// Identifica se as entidades do requisito de Movimentações
	// Financeiras podem ser utilizadas
	//=======================================================
	If lMovFin
		aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"	, STR0067, "CTT"	,	, "HLE_CCUSTO"})	//Dimensão Centro Custo
		aAdd(aAuxDim,{"HYE", "BIXNatFinanceira"	, STR0288, "SED"	,	, "HLE_NATFIN"})	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLE" , "BIXRecVenc"         , STR0014, "SE1", Nil, aAuxDim}) //Fato Contas a Receber - Vencimento

	aAuxDim := {}

	//Fato Contas a Receber - Recebimento
	aAdd(aAuxDim,{"HJG", "BIXDocEspec"			, STR0077, "SX5"	,	, "HLJ_ESPDOC"})	//Dimensão Espécie Documento
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLJ_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,	, "HLJ_CLIENT"})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLJ_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HJF", "BIXModalCobranca"		, STR0094, "SX5"	,	, "HLJ_MODALI"})	//Dimensão Modalidade
	aAdd(aAuxDim,{"HG4", "BIXPortador"			, STR0104, "SA6"	,	, "HLJ_BANCO"})	//Dimensão Portador
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLJ_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJC", "BIXRepresentante"		, STR0108, "SA3"	,	, "HLJ_REPRES"})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLJ_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLJ_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,	, "HLJ_GRPCLI"})	//Dimensão Grupo Cliente
	//=======================================================
	// Identifica se as entidades do requisito de Movimentações
	// Financeiras podem ser utilizadas
	//=======================================================
	If lMovFin
		aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"	, STR0067, "CTT"	,	, "HLJ_CCUSTO"})	//Dimensão Centro Custo
		aAdd(aAuxDim,{"HYE", "BIXNatFinanceira"	, STR0288, "SED"	,	, "HLJ_NATFIN"})	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLJ" , "BIXRecRec"          , STR0017, "SE5" , Nil, aAuxDim}) //Fato Contas a Receber - Recebimento

	aAuxDim := {}

	//Fato Contas a Receber - Carteira
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLL_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJG", "BIXDocEspec"			, STR0077, "SX5"	,	, "HLL_ESPDOC"})	//Dimensão Espécie Documento
	aAdd(aAuxDim,{"HG4", "BIXPortador"			, STR0104, "SA6"	,	, "HLL_BANCO"})	//Dimensão Portador
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLL_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJC", "BIXRepresentante"		, STR0108, "SA3"	,	, "HLL_REPRES"})	//Dimensão Representante
	aAdd(aAuxDim,{"HJF", "BIXModalCobranca"		, STR0094, "SX5"	,	, "HLL_MODALI"})	//Dimensão Modalidade
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLL_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLL_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,	, "HLL_CLIENT"})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLL_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,	, "HLL_GRPCLI"})	//Dimensão Grupo Cliente
	//=======================================================
	// Identifica se as entidades do requisito de Movimentações
	// Financeiras podem ser utilizadas
	//=======================================================
	If lMovFin
		aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"	, STR0067, "CTT"	,	, "HLL_CCUSTO"})	//Dimensão Centro Custo
		aAdd(aAuxDim,{"HYE", "BIXNatFinanceira"	, STR0288, "SED"	,	, "HLL_NATFIN"})	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLL" , "BIXRecCar"          , STR0019, "SE1", Nil, aAuxDim}) //Fato Contas a Receber - Carteira

	aAuxDim := {}

	//Fato Contas a Pagar - Vencimento
	aAdd(aAuxDim,{"HJF", "BIXModalCobranca"		, STR0094, "SX5"	,	, "HLD_MODALI"})	//Dimensão Modalidade
	aAdd(aAuxDim,{"HG4", "BIXPortador"			, STR0104, "SA6"	,	, "HLD_BANCO"})	//Dimensão Portador
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLD_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HLD_FORNEC"})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HJG", "BIXDocEspec"			, STR0077, "SX5"	,	, "HLD_ESPDOC"})	//Dimensão Espécie Documento
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLD_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLD_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLD_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLD_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"	, STR0128, "SX5"	,	, "HLD_GRPFOR"})	//Dimensão Grupo de Fornecedor
	//=======================================================
	// Identifica se as entidades do requisito de Movimentações
	// Financeiras podem ser utilizadas
	//=======================================================
	If lMovFin
		aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"	, STR0067, "CTT"	,	, "HLD_CCUSTO"})	//Dimensão Centro Custo
		aAdd(aAuxDim,{"HYE", "BIXNatFinanceira"	, STR0288, "SED"	,	, "HLD_NATFIN"})	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLD" , "BIXPagVenc"         , STR0013, "SE2" , Nil, aAuxDim}) //Fato Contas a Pagar - Vencimento

	aAuxDim := {}

	//Fato Contas a Pagar - Pagamento
	aAdd(aAuxDim,{"HJG", "BIXDocEspec"			, STR0077, "SX5"	,	, "HLI_ESPDOC"})	//Dimensão Espécie Documento
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLI_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLI_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HG4", "BIXPortador"			, STR0104, "SA6"	,	, "HLI_BANCO"})	//Dimensão Portador
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HLI_FORNEC"})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLI_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJF", "BIXModalCobranca"		, STR0094, "SX5"	,	, "HLI_MODALI"})	//Dimensão Modalidade
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLI_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLI_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HLI_GRPFOR"})	//Dimensão Grupo de Fornecedor
	//=======================================================
	// Identifica se as entidades do requisito de Movimentações
	// Financeiras podem ser utilizadas
	//=======================================================
	If lMovFin
		aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"	, STR0067, "CTT"	,	, "HLI_CCUSTO"})	//Dimensão Centro Custo
		aAdd(aAuxDim,{"HYE", "BIXNatFinanceira"	, STR0288, "SED"	,	, "HLI_NATFIN"})	//Dimensão Natureza Financeira
	EndIf
	aAdd(aAuxArea,{"HLI" , "BIXPagPag"          , STR0016, "SE5", Nil, aAuxDim}) //Fato Contas a Pagar - Pagamento

	aAuxDim := {}

	//Fato Contas a Pagar - Carteira
	aAdd(aAuxDim,{"HJG", "BIXDocEspec"			, STR0077, "SX5"	,	, "HLK_ESPDOC"})	//Dimensão Espécie Documento
	aAdd(aAuxDim,{"HG4", "BIXPortador"			, STR0104, "SA6"	,	, "HLK_BANCO"})	//Dimensão Portador
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLK_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJF", "BIXModalCobranca"		, STR0094, "SX5"	,	, "HLK_MODALI"})	//Dimensão Modalidade
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLK_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLK_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLK_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLK_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HLK_FORNEC"})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HLK_GRPFOR"})	//Dimensão Grupo de Fornecedor
	//=======================================================
	// Identifica se as entidades do requisito de Movimentações
	// Financeiras podem ser utilizadas
	//=======================================================
	If lMovFin
		aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"	, STR0067, "CTT"	,	, "HLK_CCUSTO"})	//Dimensão Centro Custo
		aAdd(aAuxDim,{"HYE", "BIXNatFinanceira"	, STR0288, "SED"	,	, "HLK_NATFIN"})	//Dimensão Natureza Financeira
	Endif
	aAdd(aAuxArea,{"HLK" , "BIXPagCar"          , STR0018, "SE2", Nil, aAuxDim}) //Fato Contas a Pagar - Carteira

	//=======================================================
	// Identifica se as entidades do requisito de Movimentações
	// Financeiras podem ser utilizadas
	//=======================================================
	If lMovFin
		aAuxDim := {}
	
		//Fato Saldos Bancários
		aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HYF_EMPRES"})	//Dimensão Empresa
		aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HYF_ESTABL"})	//Dimensão Estabelecimento
		aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HYF_UNDNEG"})	//Dimensão Unidade de Negócio
		aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HYF_MOEDA"})	//Dimensão Moeda
		aAdd(aAuxDim,{"HG4", "BIXPortador"			, STR0104, "SA6"	,	, "HYF_BCO"})	//Dimensão Portador
		aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})			//Dimensão Período
		aAdd(aAuxArea,{"HYF" , "BIXSaldosBan"     	, STR0289, "SE8" , Nil, aAuxDim}) //"Fato Saldos Bancários"
	
		aAuxDim := {}
	
		//Fato Movimentações Financeiras Orçadas
		aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HYG_EMPRES"})	//Dimensão Empresa
		aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HYG_ESTABL"})	//Dimensão Estabelecimento
		aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HYG_UNDNEG"})	//Dimensão Unidade de Negócio
		aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HYG_MOEDA"})	//Dimensão Moeda
		aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HYG_CCUSTO"})	//Dimensão Centro de Custo
		aAdd(aAuxDim,{"HYE", "BIXNatFinanceira"		, STR0288, "SED"	,	, "HYG_NATFIN"})	//Dimensão Natureza Financeira
		aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})				//Dimensão Período
		aAdd(aAuxArea,{"HYG" , "BIXMovOrcadas"    , STR0290, "SE7" , Nil, aAuxDim}) //"Fato Movimentações Financeiras Orçadas"
	EndIf
	
	aAuxDim := {}

	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HYY_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HYY_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HYY_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HYY_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HK7", "BIXOrigem"			, STR0293, "BIX"	,	, "HYY_ORIGEM"})	//Dimensão Origem
	aAdd(aAuxDim,{"HYX", "BIXTpCarteira"		, STR0294, "BIX"	,	, "HYY_TPCART"})	//Dimensão Tipo de Carteira
	aAdd(aAuxDim,{"HYE", "BIXNatFinanceira"		, STR0288, "SED"	,	, "HYY_NATFIN"})	//Dimensão Natureza Financeira
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HYY_CCUSTO"})	//Dimensão Centro Custo	
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período
	
	aAdd(aAuxArea,{"HYY" , "BIXFluxoCaixa"      , STR0295, "FIV", Nil, aAuxDim}) //Fato Fluxo de Caixa

	aArea := {BIXRetCodArea("FIN"),aAuxArea, STR0183} //"Finanças"
Return aArea    
