#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModProd()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}
	Local cMapHLS	:= ""

	// Tratamento diferenciado para fatos com mais de uma tabela no fluxo (SD1, SD2 e SD3)
	If !Empty(xFilial("SD1"))
		cMapHLS := "SD1"
	ElseIf !Empty(xFilial("SD2"))
		cMapHLS := "SD2" 
	ElseIf !Empty(xFilial("SD3"))
		cMapHLS := "SD3" 
	Else
		cMapHLS := "SD1" 
	EndIf
	
	//Fato Análise de Custo por Centro de Custo
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLS_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HLS_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HLS_CCUSTO"})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HLS_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HLS_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		, .T.	, "HLS_PLCCST"}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxArea,{"HLS" , "BIXAnlsCustoCC"     , STR0025, cMapHLS, Nil, aAuxDim}) //Fato Análise de Custo por Centro de Custo

	aAuxDim := {}

	//Fato GGF - Previsto
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HLT_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HLT_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HLT_FAMCOM"})		//Dimensão Familia Comercial
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HLT_FAMMAT"})		//Dimensão Familia Material
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	 	, "HLT_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	 	, "HLT_UNDNEG"})		//Dimensão Unidade Negócio
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	 	, "HLT_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HLT_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLT_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HLT_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HJY", "BIXGrpMaquina"		, STR0089, Nil		, .T.	, "HLT_GRPMAQ"})	//Dimensão Grupo Máquina
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HLT_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HLT_CCUSTO"})		//Dimensão Centro Custo
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HLT_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HLT_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"  	,		, "HLT_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HLT_LINHAP"})	//Dimensão Linha de Produção	
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HLT_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		, .T.	, "HLT_PLCCST"}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxArea,{"HLT" , "BIXGGFPrevisto"     , STR0026, Nil, .T., aAuxDim}) //Fato GGF - Previsto

	aAuxDim := {}

	//Fato GGF - Realizado
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HKY_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HKY_CLIENT"})	//Dimensão Cliente
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HKY_FAMCOM"})	//Dimensão Familia Comercial
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HKY_FAMMAT"})	//Dimensão Familia Material
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HKY_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HKY_UNDNEG"})	//Dimensão Unidade Negócio
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HKY_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})				//Dimensão Período
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HKY_GRPCLI"})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HKY_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HKY_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJY", "BIXGrpMaquina"		, STR0089, Nil		,		, "HKY_GRPMAQ"})	//Dimensão Grupo Máquina
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HKY_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HKY_CCUSTO"})	//Dimensão Centro Custo
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HKY_GRPEST"})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		, .T.	, "HKY_PLCCST"}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HKY_UNITEM"})	// Unid. Medida Item	
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HKY_LINHAP"})	//Dimensão Linha de Produção	
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HKY_REFER"})		//Dimensão Referência
	aAdd(aAuxArea,{"HKY" , "BIXGGFRealizado"    , STR0034, Nil, .T., aAuxDim}) //Fato GGF - Realizado

	aAuxDim := {}

	//Fato Custo Padrão por Item
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HKU_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HKU_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HKU_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HKU_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HKU_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HKU_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HKU_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HKU_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HKU_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HKU_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HKU_LINHAP"})	//Dimensão Linha de Produção
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HKU_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxArea,{"HKU" , "BIXCstPdrItem"      , STR0038, "SB1", Nil, aAuxDim}) //Fato Custo Padrão por Item

	aAuxDim := {}

	//Fato Custo por Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HKV_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HKV_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HKV_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HKV_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HKV_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HKV_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HKV_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HKV_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HKV_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HKV_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HKV_LINHAP"})	//Dimensão Linha de Produção
 	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HKV_UNITEM"})		// Unid. Medida Item	
	aAdd(aAuxArea,{"HKV" , "BIXCstItem"         , STR0037, "SB1", Nil, aAuxDim}) //Fato Custo por Item

	aAuxDim := {}

	//Fato Produção - Prevista
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HLU_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,		, "HLU_DEPOSI"})		//Dimensão Depósito
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HLU_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HLU_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HLU_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HLU_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLU_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HLU_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HLU_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HLU_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HLU_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HLU_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HLU_EMPRES"})		//Dimensão Empresa 
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HLU_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HLU_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HLU_LINHAP"})	//Dimensão Linha de Produção	
	aAdd(aAuxDim,{"HQU", "BIXTipoProducao"		, STR0126, "BIX"	,		, "HLU_TIPPRD"})		//Dimensão Tipo Produção
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HLU_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxArea,{"HLU" , "BIXPrevProducao"    , STR0027, "SC2" , Nil, aAuxDim}) //Fato Produção - Prevista

	aAuxDim := {}

	//Fato Produção - Carteira
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HLY_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HLY_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HLY_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HLY_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HLY_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HLY_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HLY_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,		, "HLY_DEPOSI"})		//Dimensão Depósito
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HLY_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HLY_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLY_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HLY_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HLY_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HLY_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HLY_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HLY_LINHAP"})	//Dimensão Linha de Produção	
	aAdd(aAuxDim,{"HQU", "BIXTipoProducao"		, STR0126, "BIX"	,		, "HLY_TIPPRD"})		//Dimensão Tipo Produção
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HLY_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxArea,{"HLY" , "BIXCartProducao"    , STR0031, "SC2", Nil, aAuxDim}) //Fato Produção - Carteira

	aAuxDim := {}

	//Fato Produção - Realizada
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HKW_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HKW_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HKW_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HKW_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HKW_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HKW_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,		, "HKW_DEPOSI"})		//Dimensão Depósito
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HKW_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HKW_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HKW_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HKW_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HKW_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HKW_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HKW_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HKW_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HKW_LINHAP"})	//Dimensão Linha de Produção	
	aAdd(aAuxDim,{"HQU", "BIXTipoProducao"		, STR0126, "BIX"	,		, "HKW_TIPPRD"})		//Dimensão Tipo Produção
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HKW_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxArea,{"HKW" , "BIXRealProducao"    , STR0035, "SD3", Nil, aAuxDim}) //Fato Produção - Realizada

	aAuxDim := {}

	//Fato Mão-de-Obra Prevista
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		, 		, "HLX_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HLX_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLX_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HLX_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HLX_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HLX_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HJY", "BIXGrpMaquina"		, STR0089, Nil		, .T.	, "HLX_GRPMAQ"})	//Dimensão Grupo Máquina
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HLX_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HLX_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HLX_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HLX_CCUSTO"})		//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HLX_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HLX_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HLX_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		, .T.	, "HLX_PLCCST"}) 	//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HLX_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HLX_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil   	, .T.	, "HLX_LINHAP"})	//Dimensão Linha de Produção
	aAdd(aAuxDim,{"HGH", "BIXTpMaoObra"			, STR0127, Nil		, .T.	, "HLX_MOBDIR"})	//Dimensão Tipo Mão de Obra
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HLX_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxArea,{"HLX" , "BIXMOBPrevista"     , STR0029, "SC2", Nil, aAuxDim}) //Fato Mão-de-Obra Prevista

	aAuxDim := {}

	//Fato GGF - Carteira
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HLW_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HLW_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HLW_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HLW_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HLW_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HLW_CCUSTO"})		//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HLW_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HLW_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HLW_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HLW_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HLW_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLW_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJY", "BIXGrpMaquina"		, STR0089, Nil		, .T.	, "HLW_GRPMAQ"})	//Dimensão Grupo Máquina
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HLW_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		, .T.	, "HLW_PLCCST"}) 	//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HLW_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HLW_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil 		, .T.	, "HLW_LINHAP"})	//Dimensão Linha de Produção		
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH" 	, 		, "HLW_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxArea,{"HLW" , "BIXGGFCarteira"     , STR0030, Nil, .T., aAuxDim}) //Fato GGF - Carteira

	aAuxDim := {}

	//Fato Matéria-Prima - Carteira
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HLZ_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HLZ_ITEM"})			//Dimensão Item
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HLZ_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HLZ_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HLZ_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})					//Dimensão Período
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLZ_MOEDA"})			//Dimensão Moeda
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HLZ_PLANEJ"})		//Dimensão Planejador
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,		, "HLZ_DEPOSI"})		//Dimensão Depósito
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HLZ_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HLZ_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HLZ_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HLZ_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HLZ_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HLZ_REFER"})			//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HLZ_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HLZ_LINHAP"})		//Dimensão Linha de Produção	
	aAdd(aAuxDim,{"HQC", "BIXOperacao"			, STR0124, "SG2"	,		, "HLZ_OPERA"})			//Dimensão Operação
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HLZ_UNITEM"})		// Unid. Medida Item	
	aAdd(aAuxArea,{"HLZ" , "BIXCartMatPrma"     , STR0032, "SD4", Nil, aAuxDim}) //Fato Matéria-Prima - Carteira

	aAuxDim := {}

	//Fato Mão-de-Obra - Realizada
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HKX_MOEDA"})			//Dimensão Moeda
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HKX_ITEM"})			//Dimensão Item
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HKX_PLANEJ"})		//Dimensão Planejador
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HKX_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJY", "BIXGrpMaquina"		, STR0089, Nil		, .T.	, "HKX_GRPMAQ"})		//Dimensão Grupo Máquina
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HKX_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HKX_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})					//Dimensão Período
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HKX_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HKX_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HKX_CCUSTO"})		//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HKX_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HKX_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HKX_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		, .T.	, "HKX_PLCCST"}) 		//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T. 	, "HKX_REFER"})			//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HKX_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HKX_LINHAP"})		//Dimensão Linha de Produção
	aAdd(aAuxDim,{"HGH", "BIXTpMaoObra"			, STR0127, Nil		, .T.	, "HKX_MOBDIR"})		//Dimensão Tipo Mão de Obra
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HKX_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HKX_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxArea,{"HKX" , "BIXMOBRealizado"    , STR0036, "SC2", Nil, aAuxDim}) //Fato Mão-de-Obra - Realizada

	aAuxDim := {}

	//Fato Mão-de-Obra - Carteira
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HKZ_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HKZ_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HKZ_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HKZ_CCUSTO"})		//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HKZ_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HKZ_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HKZ_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HKZ_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJY", "BIXGrpMaquina"		, STR0089, Nil		, .T.	, "HKZ_GRPMAQ"})	//Dimensão Grupo Máquina
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HKZ_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HKZ_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HKZ_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HKZ_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HKZ_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		, .T.	, "HKZ_PLCCST"}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HKZ_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HKZ_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HKZ_LINHAP"})	//Dimensão Linha de Produção
	aAdd(aAuxDim,{"HGH", "BIXTpMaoObra"			, STR0127, Nil		, .T.	, "HKZ_MOBDIR"})	//Dimensão Tipo Mão de Obra
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HKZ_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxArea,{"HKZ" , "BIXMOBCarteira"     , STR0033, "SC2" , Nil, aAuxDim}) //Fato Mão-de-Obra - Carteira

	aAuxDim := {}

	//Fato Matéria-Prima - Consumida
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HLR_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HLR_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HLR_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HLR_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HLR_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HLR_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HLR_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,		, "HLR_DEPOSI"})		//Dimensão Depósito
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HLR_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLR_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HLR_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HLR_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HLR_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HLR_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HLR_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T. 	, "HLR_LINHAP"})	//Dimensão Linha de Produção
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HLR_UNITEM"})		// Unid. Medida Item	
	aAdd(aAuxArea,{"HLR" , "BIXConsMatPrma"     , STR0024, "SD3", Nil, aAuxDim}) //Fato Matéria-Prima - Consumida  
	
	aAuxDim := {}

	//Fato Matéria-Prima - Prevista
	aAdd(aAuxDim,{"HJX", "BIXPlanejador"		, STR0102, Nil		, .T.	, "HLV_PLANEJ"})	//Dimensão Planejador
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,		, "HLV_DEPOSI"})		//Dimensão Depósito
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HLV_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HLV_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HLV_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,		, "HLV_REGIAO"})		//Dimensão Região
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HLV_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLV_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HLV_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HJ0", "BIXGrpCliente"		, STR0087, "BIX"	,		, "HLV_GRPCLI"})		//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil 		,		, "HLV_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HLV_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,		, "HLV_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HJH", "BIXReferencia"		, STR0122, Nil		, .T.	, "HLV_REFER"})	//Dimensão Referência
	aAdd(aAuxDim,{"HGC", "BIXTipoItem"			, STR0123, "BIX"	,		, "HLV_TIPITM"})		//Dimensão Tipo Item
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HLV_LINHAP"})	//Dimensão Linha de Produção	
	aAdd(aAuxDim,{"HQC", "BIXOperacao"			, STR0124, "SG2"	,		, "HLV_OPERA"})		//Dimensão Operação
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HLV_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxArea,{"HLV" , "BIXPrevMatPrma"     , STR0028, "SD4", Nil, aAuxDim}) //Fato Matéria-Prima - Prevista 
	
	aAuxDim := {} 

	//Fato Custo por Operação	
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,		, "HQB_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,		, "HQB_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HQB_ITEM"})		//Dimensão Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU"	,		, "HQB_FAMCOM"})		//Dimensão Família Comercial
	aAdd(aAuxDim,{"HG2", "BIXFamilMaterial"		, STR0084, "SX5"	,		, "HQB_FAMMAT"})		//Dimensão Família Material
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HQB_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,		, "HQB_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HQB_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil		, .T.	, "HQB_PLCCST"}) 	//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HQB_CCUSTO"})		//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HQC", "BIXOperacao"			, STR0124, "SG2"	,		, "HQB_OPERA"})		//Dimensão Operação
	aAdd(aAuxDim,{"HGG", "BIXLinProducao"		, STR0125, Nil		, .T.	, "HQB_LINHAP"})	//Dimensão Linha de Produção
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH"	,		, "HQB_UNITEM"})		// Unid. Medida Item
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxArea,{"HQB" , "BIXCstOper"       	, STR0054, "SD3", Nil, aAuxDim}) //Fato Custo por Operação	

	//Cria Área Produção
	aArea := {BIXRetCodArea("PROD"),aAuxArea, STR0181} //"Produção"

Return aArea    
