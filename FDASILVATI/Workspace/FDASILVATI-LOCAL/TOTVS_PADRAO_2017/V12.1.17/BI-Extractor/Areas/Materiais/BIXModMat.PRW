#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModMat()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}

	//Fato Compras Carteira
	aAdd(aAuxDim,{"HJZ", "BIXComprador"			, STR0071, "SY1"	,	, "HKQ_CMPRDR"})	//Dimensão Comprador
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HKQ_FAMMAT"})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ2", "BIXTransportadora"	, STR0118, "SA4"	,	, "HKQ_TRANSP"})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HKQ_GRPEST"})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HKQ_FAMCOM"})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HKQ_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJA", "BIXCondicaoPagto"		, STR0072, "SE4"	,	, "HKQ_CONDPG"})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HKQ_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HKQ_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HKQ_FORNEC"})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil 		,.T., "HKQ_PLCCST"}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HQH", "BIXNatCompra"			, STR0153, Nil 		,.T., "HKQ_NATCMP"}) 	//Dimensão Natureza Compra
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil 		,.T., "HKQ_REFER"}) 	//Dimensão Referencia
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HKQ_GRPFOR"}) 	//Dimensão Grupo Fornecedor
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HKQ_UNITEM"})	//Unid. Medida Item
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HKQ_CCUSTO"})	//Dimensão Centro Custo
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HKQ_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HKQ_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HKQ_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})				//Dimensão Período
	aAdd(aAuxDim,{"HQG", "BIXSitCompra"			, STR0154, "BIX"	,	, "HKQ_SITCMP"}) 	//Dimensão Situação Compra
	aAdd(aAuxArea,{"HKQ" , "BIXCompCart"		, STR0041, "SC7"	, Nil, aAuxDim}) //Fato Compras Carteira


	aAuxDim := {}

	//Fato Qualidade Carteira
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088	, "SBM"	,	, "HKP_GRPEST"})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084	, "SX5"	,	, "HKP_FAMMAT"})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106	, "SX5"	,	, "HKP_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092	, "SB1"	,	, "HKP_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085	, "SA2"	,	, "HKP_FORNEC"})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083	, "ACU"	,	, "HKP_FAMCOM"})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095	, "BIX"	,	, "HKP_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128	, "SX5"	,	, "HKP_GRPFOR"})	//Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,{"HGF", "BIXCriticidade"		, STR0152	, Nil 	,.T., "HKP_CRITIC"})	//Dimensão Criticidade
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122	, Nil 	,.T., "HKP_REFER"})		//Dimensão Referencia
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203	, "SAH"	,	, "HKP_UNITEM"})	//Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076	, Nil	,	, "HKP_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078	, Nil	,	, "HKP_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120	, Nil	,	, "HKP_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101	, "BIX"	,	, ""})				//Dimensão Período
	aAdd(aAuxArea,{"HKP" , "BIXCartQualidade"  , STR0042	, "SD7", Nil, aAuxDim}) //Fato Qualidade Carteira


	aAuxDim := {}

	//Fato Recebimento das Compras
	aAdd(aAuxDim,{"HJ2", "BIXTransportadora"	, STR0118, "SA4"	,	, "HKM_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HKM_CCUSTO"	})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJZ", "BIXComprador"			, STR0071, "SY1"	,	, "HKM_CMPRDR"	})	//Dimensão Comprador
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HKM_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HKM_FORNEC"	})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HKM_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HKM_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HKM_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HKM_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HKM_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJA", "BIXCondicaoPagto"		, STR0072, "SE4"	,	, "HKM_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil 	,.T.	, "HKM_PLCCST"	}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HG0", "BIXCFOP"				, STR0068, "SX5"	,	, "HKM_CFOP"	})	//Dimensão CFOP		
	aAdd(aAuxDim,{"HJ9", "BIXNatOperacao"		, STR0098, "SF4"	,	, "HKM_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil	,.T.	, "HKM_REFER"	}) 	//Dimensão Referencia
	aAdd(aAuxDim,{"HQH", "BIXNatCompra"			, STR0153, Nil 	,.T.	, "HKM_NATCMP"	}) 	//Dimensão Natureza Compra
	aAdd(aAuxDim,{"HQG", "BIXSitCompra"			, STR0154, "BIX"	,	, "HKM_SITCMP"	}) 	//Dimensão Situação Compra
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HKM_GRPFOR"	}) 	//Dimensão Grupo Fornecedor
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HKM_UNITEM"	})	//Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HKM_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HKM_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HKM_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HKM" , "BIXCompRecebimento" , STR0044, "SD1" , Nil, aAuxDim}) //Fato Recebimento das Compras

	aAuxDim := {}

	//Fato Qualidade
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HKN_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HKN_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HKN_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1" 	,	, "HKN_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HK0", "BIXMotivoRejeicao"	, STR0097, "EY1"	,	, "HKN_MOTREJ"	})	//Dimensão Motivo Rejeição
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HKN_FORNEC"	})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HKN_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HKN_MOEDA"	})	//Dimensão Moeda           
	aAdd(aAuxDim,{"HGF", "BIXCriticidade"		, STR0152, Nil 		,.T., "HKN_CRITIC"	})	//Dimensão Criticidade
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil 		,.T., "HKN_REFER"	})	//Dimensão Referencia     
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HKN_GRPFOR"	})	//Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HKN_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HKN_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HKN_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HKN_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HKN" , "BIXQualidade"    	, STR0043, "SD7", Nil, aAuxDim}) //Fato Qualidade

	aAuxDim := {}

	//Fato Devolução de Compras
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HKL_CCUSTO"	})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HKL_FORNEC"	})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HKL_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HKL_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HKL_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJA", "BIXCondicaoPagto"		, STR0072, "SE4"	,	, "HKL_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJ2", "BIXTransportadora"	, STR0118, "SA4"	,	, "HKL_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HKL_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HJZ", "BIXComprador"			, STR0071, "SY1"	,	, "HKL_CMPRDR"	})	//Dimensão Comprador
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HKL_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HKL_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		,.T., "HKL_PLCCST"	}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HJ9", "BIXNatOperacao"		, STR0098, "SF4"	,	, "HKL_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HG0", "BIXCFOP"				, STR0068, "SX5"	,	, "HKL_CFOP"	})	//Dimensão CFOP			
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil 		,.T., "HKL_REFER"	})	//Dimensão Referencia
	aAdd(aAuxDim,{"HQH", "BIXNatCompra"			, STR0153, Nil		,.T., "HKL_NATCMP"	}) 	//Dimensão Natureza Compra
	aAdd(aAuxDim,{"HQG", "BIXSitCompra"			, STR0154, "BIX"	,	, "HKL_SITCMP"	})	//Dimensão Situação Compra
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HKL_GRPFOR"	})	//Dimensão Grupo Fornecedor
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HKL_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HKL_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HKL_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HKL_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HKL" , "BIXCompDev"       , STR0045, "SD2", Nil, aAuxDim}) //Fato Devolução de Compras

	aAuxDim := {}

	//Fato Compras
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HKO_CCUSTO"	})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJA", "BIXCondicaoPagto"		, STR0072, "SE4"	,	, "HKO_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJ2", "BIXTransportadora"	, STR0118, "SA4"	,	, "HKO_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HKO_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HKO_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HKO_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HKO_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJZ", "BIXComprador"			, STR0071, "SY1"	,	, "HKO_CMPRDR"	})	//Dimensão Comprador
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HKO_FORNEC"	})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HKO_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HKO_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		,.T., "HKO_PLCCST"	}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		,.T., "HKO_REFER"	}) 	//Dimensão Referencia
	aAdd(aAuxDim,{"HQH", "BIXNatCompra"			, STR0153, Nil		,.T., "HKO_NATCMP"	}) 	//Dimensão Natureza Compra
	aAdd(aAuxDim,{"HQG", "BIXSitCompra"			, STR0154, "BIX"	,	, "HKO_SITCMP"	})	//Dimensão Situação Compra
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HKO_GRPFOR"	})	//Dimensão Grupo Fornecedor
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HKO_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HKO_ESMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HKO_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HKO_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HKO" , "BIXCompras"      	, STR0046, "SC7", Nil, aAuxDim}) //Fato Compras

	aAuxDim := {}

	//Fato Estoque Mensal
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HKR_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HKR_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HKR_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HKR_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HKR_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HKR_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HKR_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HKR_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HKR_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HKR" , "BIXMensalEstoque" , STR0040, "SB2", Nil, aAuxDim}) //Fato Estoque Mensal

	aAuxDim := {}

	//Fato Estoque Diário
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HKS_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HKS_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HKS_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HKS_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HKS_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HKS_CCUSTO"	})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,	, "HKS_DEPOSI"	})	//Dimensão Depósito
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		,.T., "HKS_PLCCST"	}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil 		,.T., "HKS_REFER"	}) 	//Dimensão Referencia
	aAdd(aAuxDim,{"HG0", "BIXCFOP"				, STR0068, "SX5"	,	, "HKS_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HKS_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HJ9", "BIXNatOperacao"		, STR0098, "SF4"	,	, "HKS_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HKS_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HKS_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HKS_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HKS" , "BIXDiarioEstoque"	, STR0058, "SB2", Nil, aAuxDim}) //Fato Estoque Diário

	aAuxDim := {}

	//Fato Saldo do Estoque Diário
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"		, STR0083, "ACU"	,	, "HKT_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"					, STR0095, "BIX"	,	, "HKT_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJD", "BIXDeposito"				, STR0075, "SB2"	,	, "HKT_DEPOSI"	})	//Dimensão Depósito
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"			, STR0088, "SBM"	,	, "HKT_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ8", "BIXItem"					, STR0092, "SB1"	,	, "HKT_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"			, STR0084, "SX5"	,	, "HKT_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJH", "BIXReferencia"			, STR0122, Nil		,.T., "HKT_REFER"	})	//Dimensão Referencia
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"				, STR0203, "SAH"	,	, "HKT_UNITEM"	})	//Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"				, STR0076, Nil		,	, "HKT_EMPRES"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"		, STR0078, Nil		,	, "HKT_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"		, STR0120, Nil		,	, "HKT_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"				, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HKT" , "BIXSaldoDiarioEstoque", STR0039, "SB2", Nil, aAuxDim}) //Fato Saldo do Estoque Diário
	
	aAuxDim := {}

	//Fato Importação - Compras
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HQI_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ9", "BIXNatOperacao"		, STR0098, "SF4"	,	, "HQI_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HG0", "BIXCFOP"				, STR0068, "SX5"	,	, "HQI_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HQI_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HQI_FAMCOM"	})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HQI_FAMMAT"	})	//Dimensão Família Material
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HQI_GRPEST"	})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HQI_CCUSTO"	})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJZ", "BIXComprador"			, STR0071, "SY1"	,	, "HQI_CMPRDR"	})	//Dimensão Comprador
	aAdd(aAuxDim,{"HJA", "BIXCondicaoPagto"		, STR0072, "SE4"	,	, "HQI_CONDPG"	})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HQI_REGIAO"	})	//Dimensão Região
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		,.T., "HQI_PLCCST"	}) 	//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HJ2", "BIXTransportadora"	, STR0118, "SA4"	,	, "HQI_TRANSP"	})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HQI_FORNEC"	})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		,.T., "HQI_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGK", "BIXBco"				, STR0156, "SA6"	,	, "HQI_BCO"		})	//Dimensão Banco
	aAdd(aAuxDim,{"HGM", "BIXIncoterm"			, STR0145, "SYJ"	,	, "HQI_INCOTR"	})	//Dimensão Incoterm
	aAdd(aAuxDim,{"HQL", "BIXPaisOrigem"		, STR0157, "SYA"	,	, "HQI_PAIS"	})	//Dimensão País Origem
	aAdd(aAuxDim,{"HQM", "BIXSitImportacao"		, STR0159, "BIX"	,	, "HQI_SITIMP"	})	//Dimensão Situação Importação
	aAdd(aAuxDim,{"HGR", "BIXViaTransporte"		, STR0144, "SX5"	,	, "HQI_VIATRA"	})	//Dimensão Via Transporte
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HQI_GRPFOR"	})	//Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,{"HGQ", "BIXItinerario"		, STR0147, Nil		,.T., "HQI_ITINER"	}) 	//Dimensão Itinerário   
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HQI_UNITEM"	})	// Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HQI_EMPRESA"	})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HQI_ESTABL"	})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HQI_UNDNEG"	})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HQI" , "BIXImpCompras"    , STR0051, "SD1", Nil, aAuxDim}) //Fato Importação - Compras

	aAuxDim := {}
	
	//Fato Importação - Despesas
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HQJ_MOEDA"	})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJ9" ,"BIXNatOperacao"		, STR0098, "SF4"	,	, "HQJ_NATOPR"	})		//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HG0", "BIXCFOP"				, STR0068, "SX5"	,	, "HQJ_CFOP"	})		//Dimensão CFOP
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HQJ_ITEM"	})		//Dimensão Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HQJ_FAMCOM"	})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HQJ_FAMMAT"	})		//Dimensão Família Material
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HQJ_GRPEST"	})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HQJ_CCUSTO"	})		//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJZ", "BIXComprador"			, STR0071, "SY1"	,	, "HQJ_CMPRDR"	})		//Dimensão Comprador
	aAdd(aAuxDim,{"HJA", "BIXCondicaoPagto"		, STR0072, "SE4"	,	, "HQJ_CONDPG"	})		//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HQJ_REGIAO"	})		//Dimensão Região
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		,.T., "HQJ_PLCCST"	}) 		//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HJ2", "BIXTransportadora"	, STR0118, "SA4"	,	, "HQJ_TRANSP"	}) 		//Dimensão Transportadora
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HQJ_FORNEC"	}) 		//Dimensão Fornecedor
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		,.T., "HQJ_REFER"	}) 		//Dimensão Referência
	aAdd(aAuxDim,{"HGK", "BIXBco"				, STR0156, "SA6"	,	, "HQJ_BCO"		}) 		//Dimensão Banco
	aAdd(aAuxDim,{"HGM", "BIXIncoterm"			, STR0145, "SYJ"	,	, "HQJ_INCOTR"	}) 		//Dimensão Incoterm
	aAdd(aAuxDim,{"HQL", "BIXPaisOrigem"		, STR0157, "SYA"	,	, "HQJ_PAIS"	}) 		//Dimensão País Origem
	aAdd(aAuxDim,{"HQM", "BIXSitImportacao"		, STR0159, "BIX"	,	, "HQJ_SITIMP"	}) 		//Dimensão Situação Importação
	aAdd(aAuxDim,{"HGR", "BIXViaTransporte"		, STR0144, "SX5"	,	, "HQJ_VIATRA"	}) 		//Dimensão Via Transporte
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HQJ_GRPFOR"	}) 		//Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,{"HGQ", "BIXItinerario"		, STR0147, Nil		,.T., "HQJ_ITINER"	}) 		//Dimensão Itinerário
	aAdd(aAuxDim,{"HGS", "BIXPontoControle"		, STR0148, Nil		,.T., "HQJ_PTOCTR"	}) 		//Dimensão Ponto Controle
	aAdd(aAuxDim,{"HGL", "BIXDespesa"			, STR0151, "SYB"	,	, "HQJ_DESPES"	}) 		//Dimensão Despesa    
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HQJ_UNITEM"	})		// Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HQJ_EMPRES"	})		//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HQJ_ESTABL"	})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HQJ_UNDNEG"	})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})		//Dimensão Período
	aAdd(aAuxArea,{"HQJ" , "BIXImpDespesas"   , STR0052, "SWW", Nil, aAuxDim}) //Fato Importação - Despesas     
	
	aAuxDim := {}

	//Fato Estoque - Poder Terceiro        
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HQZ_MOEDA"})			//Dimensão Moeda
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,	, "HQZ_DEPOSI"})		//Dimensão Depósito
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,	, "HQZ_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HQZ_ITEM"})			//Dimensão Item
	aAdd(aAuxDim,{"HK6", "BIXTpMov"				, STR0117, "BIX"	,	, "HQZ_TIPMOV"})		//Dimensão Tipo Movimento
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HQZ_GRPEST"})		//Dimensão Grupo de Estoque   
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HQZ_FAMMAT"})		//Dimensão Família Material 
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HQZ_FAMCOM"})		//Dimensão Família Comercial  
	aAdd(aAuxDim,{"HQX", "BIXTipoPoder3"		, STR0155, "BIX"	,	, "HQZ_TPODER"})		//Dimensão Tipo Poder Terceiro
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HQZ_GRPFOR"}) 		//Dimensão Grupo Fornecedor 
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HQZ_FORNEC"})		//Dimensão Fornecedor       
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,	, "HQZ_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,	, "HQZ_GRPCLI"})		//Dimensão Grupo de Cliente
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HQZ_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HQZ_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HQZ_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HQZ_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""		  })		//Dimensão Período
	aAdd(aAuxArea,{"HQZ" , "BIXPoder3"      	, STR0059, "SB6", Nil, aAuxDim}) //Fato Estoque - Poder Terceiro  

	aAuxDim := {}
	
	//Fato Importação - Acompanhamento
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HQK_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HQK_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HQK_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ9" ,"BIXNatOperacao"		, STR0098, "SF4"	,	, "HQK_NATOPR"})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HG0", "BIXCFOP"				, STR0068, "SX5"	,	, "HQK_CFOP"})		//Dimensão CFOP
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HQK_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,	, "HQK_FAMCOM"})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,	, "HQK_FAMMAT"})	//Dimensão Família Material
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HQK_GRPEST"})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HQK_CCUSTO"})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJZ", "BIXComprador"			, STR0071, "SY1"	,	, "HQK_ CMPRDR"})	//Dimensão Comprador
	aAdd(aAuxDim,{"HJA", "BIXCondicaoPagto"		, STR0072, "SE4"	,	, "HQK_CONDPG"})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HQK_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		,.T., "HQK_PLCCST"})	//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HJ2", "BIXTransportadora"	, STR0118, "SA4"	,	, "HQK_TRANSP"})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"		, STR0085, "SA2"	,	, "HQK_FORNEC"})	//Dimensão Fornecedor
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		,.T., "HQK_REFER"})		//Dimensão Referência
	aAdd(aAuxDim,{"HGK", "BIXBco"				, STR0156, "SA6"	,	, "HQK_BANCO"})		//Dimensão Banco
	aAdd(aAuxDim,{"HGM", "BIXIncoterm"			, STR0145, "SYJ"	,	, "HQK_ICOTER"})	//Dimensão Incoterm
	aAdd(aAuxDim,{"HQL", "BIXPaisOrigem"		, STR0157, "SYA"	,	, "HQK_PAIS"})		//Dimensão País Origem
	aAdd(aAuxDim,{"HQM", "BIXSitImportacao"		, STR0159, "BIX"	,	, "HQK_SITIMP"})	//Dimensão Situação Importação
	aAdd(aAuxDim,{"HGR", "BIXViaTransporte"		, STR0144, "SX5"	,	, "HQK_VIATRA"})	//Dimensão Via Transporte
	aAdd(aAuxDim,{"HGE", "BIXGrpFornecedor"		, STR0128, "SX5"	,	, "HQK_GRPFOR"})	//Dimensão Grupo de Fornecedor
	aAdd(aAuxDim,{"HGQ", "BIXItinerario"		, STR0147, Nil		,.T., "HQK_ITINER"})	//Dimensão Itinerário
	aAdd(aAuxDim,{"HGS", "BIXPontoControle"		, STR0148, Nil		,.T., "HQK_PTOCTR"})	//Dimensão Ponto Controle
	aAdd(aAuxDim,{"HQN", "BIXTipoEvento"		, STR0158, Nil		,.T., "HQK_TIPEVE"})	//Dimensão Tipo de Evento
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,	, "HQK_UNITEM"})	// Unid. Medida Item
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})				//Dimensão Período
	aAdd(aAuxArea,{"HQK" , "BIXImpAcompanhamento"  	, STR0053, Nil, .T., aAuxDim}) //Fato Importação - Acompanhamento
	
	//Cria Área Materiais
	aArea := {BIXRetCodArea("MAT"),aAuxArea, STR0182} //"Materiais"

Return aArea    
