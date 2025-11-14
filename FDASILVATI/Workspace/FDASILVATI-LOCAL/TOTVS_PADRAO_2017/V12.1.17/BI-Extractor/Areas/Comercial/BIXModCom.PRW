#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModCom()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}

	//Fato Previsão de Vendas
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HL1_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HL1_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL1_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HL1_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HL1_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HL1_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL1_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HL1_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL1_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HL1_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HL1_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HL1_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HL1_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HL1_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HL1_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxArea,{"HL1" , "BIXPrevisaoVendas", STR0003, "SC4", .F., aAuxDim}) //Fato Previsão de Vendas

	aAuxDim := {}

	//Fato Faturamento
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL2_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HL2_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HL2_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HL2_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL2_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HL2_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL2_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HL2_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HL2_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HL2_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HL2_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HL2_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HL2_CLIENT"	})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HL2_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HL2_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HL2_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HL2_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HL2_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HL2_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HL2_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HL2_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HGI" , "BIXRota"				, STR0142, "BIX"	,	, "HL2_ROTA"	})	//Dimensão Rota
	aAdd(aAuxDim,{"HGN" , "BIXTabelaPreco"		, STR0138, "DA0"	,	, "HL2_TABPCO"	})	//Dimensão Tabela de Preço
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HL2_UNITEM"	}) 	//Dimensão Unid. Medida Item   
	aAdd(aAuxDim,{"HO7" , "BIXViagem"			, STR0217, "DTQ"	,	, "HL2_VIAGEM"	}) 	//Dimensão Viagem
	aAdd(aAuxDim,{"HO9" , "BIXFilialOrigem"		, STR0218, Nil		,	, "HL2_FILORI"	}) 	// Dimensão Filial Origem   
	aAdd(aAuxDim,{"HO0" , "BIXRegTransOrigem"	, STR0211, "DUY"	,	, "HL2_REGTRA"	}) 	//Dimensão Região Transporte Origem    
	aAdd(aAuxDim,{"HO1" , "BIXServTransporte"	, STR0212, "BIX"	,	, "HL2_SERTRA"	}) 	//Dimensão Serviço de Transporte
	aAdd(aAuxDim,{"HO2" , "BIXTpDocTransporte"	, STR0220, "BIX"	,	, "HL2_TIPDOC"	}) 	//Dimensão Tipo de Documento de Transporte
	aAdd(aAuxDim,{"HHX" , "BIXTpTransporte"		, STR0207, "BIX"	,	, "HL2_TIPTRA"	}) 	//Dimensão Tipo de Transporte
	aAdd(aAuxDim,{"HS6" , "BIXMidia"			, STR0243, "SUH"	,	, "HL2_CANALV"	})	//Dimensão Canal de Mídia 
	aAdd(aAuxDim,{"HS7" , "BIXOrigLcto"			, STR0242, "BIX"	,	, "HL2_ORILAN"	})	//Dimensão Origem do Lançamento 
	aAdd(aAuxDim,{"HS8" , "BIXFxHora"			, STR0240, "BIX"	,	, "HL2_FXHORA"	})	//Dimensão Faixa de Hora 
	aAdd(aAuxDim,{"HS9" , "BIXFormaPgto"		, STR0241, "BIX"	,	, "HL2_FORPAG"	})	//Dimensão Forma de Pagamento
	aAdd(aAuxDim,{"HKJ" , "BIXFornecedor"		, STR0085, "SA2"	,	, "HL2_FORNEC"	})	//Dimensão Fornecedor	
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HL2" , "BIXFaturamento"   	, STR0002, "SD2" , Nil, aAuxDim}) //Fato Faturamento

	aAuxDim := {}

	//Fato Carteira de Vendas
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HL3_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HK1" , "BIXSitCredito"		, STR0111, "BIX"	,	, "HL3_STCRED"	})	//Dimensão Situação Crédito
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HL3_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HL3_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HL3_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL3_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HL3_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HL3_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL3_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HL3_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HL3_CLIENT"	})	//Dimensão Cliente
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HL3_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HL3_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HL3_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL3_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HL3_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HL3_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HL3_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HL3_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HL3_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HL3_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HL3_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HGI" , "BIXRota"				, STR0142, "BIX"	,	, "HL3_ROTA"	})	//Dimensão Rota
	aAdd(aAuxDim,{"HGN" , "BIXTabelaPreco"		, STR0138, "DA0"	,	, "HL3_ROTA"	})	//Dimensão Tabela de Preço
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HL3_UNITEM"	})	// Unid. Medida Item	
	aAdd(aAuxArea,{"HL3" , "BIXCartVendas"		, STR0004, "SC5", Nil, aAuxDim}) //Fato Carteira de Vendas

	aAuxDim := {}

	//Fato Vendas
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HL4_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HL4_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HL4_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HL4_CLIENT"	})	//Dimensão Cliente
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL4_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HL4_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HL4_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HL4_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HL4_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HL4_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HK1" , "BIXSitCredito"		, STR0111, "BIX"	,	, "HL4_STCRED"	})	//Dimensão Situação Crédito
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL4_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HL4_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HL4_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL4_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HL4_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HL4_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HL4_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HL4_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HL4_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HL4_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HL4_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HGI" , "BIXRota"				, STR0142, "BIX"	,	, "HL4_ROTA"	})	//Dimensão Rota
	aAdd(aAuxDim,{"HGN" , "BIXTabelaPreco"		, STR0138, "DA0"	,	, "HL4_TABPCO"	})	//Dimensão Tabela de Preço
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HL4_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxArea,{"HL4" , "BIXVendas"			, STR0005, "SC5", Nil, aAuxDim}) //Fato Vendas

	aAuxDim := {}

	//Fato Cotas de Vendas
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL5_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL5_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HL5_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HL5_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL5_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HL5_CLIENT"	})	//Dimensão Cliente
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HL5_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HL5_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HL5_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HL5_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HL5_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HL5_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HL5_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HL5_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HL5_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HL5_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HL5_UNITEM"	})	// Unid. Medida Item	
	aAdd(aAuxArea,{"HL5" , "BIXCotasVendas"   	, STR0006, "SCT", Nil, aAuxDim}) //Fato Cotas de Vendas

	aAuxDim := {}

	//Fato Devolução de Vendas
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL6_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HL6_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HL6_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HL6_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HL6_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HL6_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HL6_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HL6_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HL6_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL6_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HL6_CLIENT"	})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL6_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HL6_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HL6_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HL6_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HL6_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HL6_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HL6_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HL6_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HL6_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HL6_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HGI" , "BIXRota"				, STR0142, "BIX"	,	, "HL6_ROTA"	})	//Dimensão Rota
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HL6_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HL6" , "BIXDevVendas"		, STR0007, "SD1", Nil, aAuxDim}) //Fato Devolução de Vendas

	aAuxDim := {}

	//Fato Avaliação de Crédito
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HL0_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HL0_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HL0_CLIENT"	})	//Dimensão Cliente	
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL0_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HL0_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HGN" , "BIXTabelaPreco"		, STR0138, "DA0"	,	, "HL0_TABPCO"	})	//Dimensão Tabela de Preço
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HL0_TRANSP"	})	//Dimensão Transportadora	
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HL0_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HL0_REGIAO"	})	//Dimensão Região	
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL0_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HL0_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL0_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HL0_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HK1" , "BIXSitCredito"		, STR0111, "BIX"	,	, "HL0_STCRED"	})	//Dimensão Situação Crédito
	aAdd(aAuxArea,{"HL0" , "BIXAvlCredito"		, STR0001, "SA1", Nil, aAuxDim}) //Fato Avaliação de Crédito

	aAuxDim := {}

	//Fato Entregas de Vendas
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HL7_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HL7_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL7_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HL7_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HL7_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HL7_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HL7_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HL7_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL7_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HL7_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HL7_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HL7_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HL7_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HL7_CLIENT"	})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL7_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HL7_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HL7_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HL7_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HL7_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HL7_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HL7_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HGI" , "BIXRota"				, STR0142, "BIX"	,	, "HL7_ROTA"	})	//Dimensão Rota
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HL7_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HL7" , "BIXEntVendas"		, STR0008, "SC9", Nil, aAuxDim}) //Fato Entregas de Vendas  
	
	aAuxDim := {}

	//Fato Exportação - Faturamento   
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HQ2_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HQ2_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HQ2_FAMCOM"	})	//Dimensão Família Comercial	
	aAdd(aAuxDim,{"HGR" , "BIXViaTransporte"	, STR0144, "SX5"	,	, "HQ2_VIATRA"	})	//Dimensão Via Transporte
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HQ2_CLIENT"	})	//Dimensão Cliente	
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HQ2_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HQ2_ITEM"	})	//Dimensão Item	
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HQ2_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HQ2_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HQ2_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HGM" , "BIXIncoterm"			, STR0145, "SYJ"	,	, "HQ2_INCOTR"	})	//Dimensão Incoterm	
	aAdd(aAuxDim,{"HGJ" , "BIXSitExportacao"	, STR0143, "SX5"	,	, "HQ2_SITEXP"	})	//Dimensão Situação Exportação	
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HQ2_TRANSP"	})	//Dimensão Transportadora		
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HQ2_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HQ2_REPRES"	})	//Dimensão Representante					
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HQ2_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HQ2_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HQ2_REGIAO"	})	//Dimensão Região	
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HQ2_MOEDA"	})	//Dimensão Moeda       
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HQ2_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HQ2_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HGQ" , "BIXItinerario"		, STR0147, Nil		,.T., "HQ2_ITINER"	})	//Dimensão Itinerário	
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HQ2_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HGP" , "BIXNatExportacao"	, STR0146, "BIX"	,	, "HQ2_NATEXP"	})	//Dimensão Natureza Exportação
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HQ2_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HQ2_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HQ2_UNDNEG"	})	//Dimensão Unidade de Negócio
	//Virual Agente de Carga, Despachante, Seguradora, Transportador Internacional,	
	aAdd(aAuxDim,{"HKJ" , "BIXFornecedor"		, STR0085, "SA2"	,	, "HQ2_FORNAC"	})	//Dimensão Fornecedor
	aAdd(aAuxArea,{"HQ2" , "BIXExpFatur"      	, STR0047, "SD2", Nil, aAuxDim}) //Fato Exportação - Faturamento 
	
	aAuxDim := {}

	//Fato Exportação - Despesas 
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HQ3_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HQ3_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HQ3_MOEDA"	})	//Dimensão Moeda       
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HQ3_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HQ3_CLIENT"	})	//Dimensão Cliente		
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HQ3_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HQ3_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HGJ" , "BIXSitExportacao"	, STR0143, "SX5"	,	, "HQ3_SITEXP"	})	//Dimensão Situação Exportação	
	aAdd(aAuxDim,{"HGM" , "BIXIncoterm"			, STR0145, "SYJ"	,	, "HQ3_INCOTR"	})	//Dimensão Incoterm
	aAdd(aAuxDim,{"HGP" , "BIXNatExportacao"	, STR0146, "BIX"	,	, "HQ3_NATEXP"	})	//Dimensão Natureza Exportação
	aAdd(aAuxDim,{"HGL" , "BIXDespesa"			, STR0151, "SYB"	,	, "HQ3_DESPES"	})	//Dimensão Despesa
	aAdd(aAuxDim,{"HGQ" , "BIXItinerario"		, STR0147, Nil		,.T., "HQ3_ITINER"	})	//Dimensão Itinerário	
	aAdd(aAuxDim,{"HGS" , "BIXPontoControle"	, STR0148, Nil		,.T., "HQ3_PTOCTR"	})	//Dimensão Ponto Controle
	aAdd(aAuxDim,{"HGO" , "BIXClasDespesa"		, STR0149, Nil		,.T., "HQ3_CLDESP"	})	//Dimensão Classificação Despesa
	aAdd(aAuxDim,{"HGR" , "BIXViaTransporte"	, STR0144, "SX5"	,	, "HQ3_VIATRA"	})	//Dimensão Via Transporte
	aAdd(aAuxDim,{"HKJ" , "BIXFornecedor"		, STR0085, "SA2"	,	, "HQ3_FORNDS"	})	//Dimensão Derivada
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HQ3" , "BIXExpDespesa"    	, STR0048, "EET", Nil, aAuxDim}) //Fato Exportação - Despesas 
	
	aAuxDim := {}

	//Fato Exportação - Lead Time 
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HQ4_EMPRES"	})	//Dimensão Empresa    
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HQ4_ESTABL"	})	//Dimensão Estabelecimento	
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HQ4_CLIENT"	})	//Dimensão Cliente	
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HQ4_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HQ4_REGIAO"	})	//Dimensão Região 
	aAdd(aAuxDim,{"HGT" , "BIXTrechoControle"	, STR0150, Nil		,.T., "HQ4_TRCHCT"	})	//Dimensão Trecho Controle	
	aAdd(aAuxDim,{"HGJ" , "BIXSitExportacao"	, STR0143, "SX5"	,	, "HQ4_NPREXP"	})	//Dimensão Situação Exportação	
	aAdd(aAuxDim,{"HGM" , "BIXIncoterm"			, STR0145, "SYJ"	,	, "HQ4_INCOTR"	})	//Dimensão Incoterm
	aAdd(aAuxDim,{"HGP" , "BIXNatExportacao"	, STR0146, "BIX"	,	, "HQ4_NATEXP"	})	//Dimensão Natureza Exportação  
	aAdd(aAuxDim,{"HGQ" , "BIXItinerario"		, STR0147, Nil		,.T., "HQ4_ITINER"	})	//Dimensão Itinerário	
	aAdd(aAuxDim,{"HGR" , "BIXViaTransporte"	, STR0144, "SX5"	,	, "HQ4_VIATRA"	})	//Dimensão Via Transporte
	aAdd(aAuxDim,{"HKJ" , "BIXFornecedor"		, STR0085, "SA2"	,	, "HQ4_FORNTI"	})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HQ4" , "BIXExpLeadTime"   	, STR0049, Nil, .T., aAuxDim}) //Fato Exportação - Lead Time 

	aAuxDim := {}

	//Fato Remito
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HHA_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HHA_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HHA_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HHA_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HHA_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HHA_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HHA_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HHA_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HHA_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HHA_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HHA_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HHA_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HHA_CLIENT"	})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HHA_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HHA_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HHA_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HHA_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HHA_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HHA_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HHA_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HHA_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HGI" , "BIXRota"				, STR0142, "BIX"	,	, "HHA_ROTA"	})	//Dimensão Rota
	aAdd(aAuxDim,{"HGN" , "BIXTabelaPreco"		, STR0138, "DA0"	,	, "HHA_TABPCO"	})	//Dimensão Tabela de Preço
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HHA_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HHA" , "BIXRemito"        	, STR0204, "SD2", Nil, aAuxDim}) //Fato Remito  
	
	//Fato Devolução de Remito
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HHB_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HHB_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HHB_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HHB_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HHB_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HHB_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HHB_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil		,	, "HHB_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HHB_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HHB_GRPCLI"	})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HHB_CLIENT"	})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HHB_REPRES"	})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil		,.T., "HHB_PRDUTO"	})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HHB_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento"	, STR0078, Nil		,	, "HHB_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HHB_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HHB_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil		,.T., "HHB_CANALV"	})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"		, STR0141, "SA1"	,	, "HHB_MICREG"	})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil		,.T., "HHB_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"		, STR0140, "ACY"	,	, "HHB_REGCOM"	})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HGI" , "BIXRota"				, STR0142, "BIX"	,	, "HHB_ROTA"	})	//Dimensão Rota
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HHB_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HHB" , "BIXDevRemito"     , STR0205, "SD1", Nil, aAuxDim}) //Fato Devolução de Remito

	//Cria Área Comercial
	aArea := { BIXRetCodArea("COM"), aAuxArea, STR0185 } //"Comercial"

Return aArea    
