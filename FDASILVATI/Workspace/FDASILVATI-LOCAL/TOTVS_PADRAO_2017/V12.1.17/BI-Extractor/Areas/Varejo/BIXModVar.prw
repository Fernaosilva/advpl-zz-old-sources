#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModVar()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}

	//Fato Faturamento
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HL2_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HJ2" , "BIXTransportadora"	, STR0118, "SA4"	,	, "HL2_TRANSP"})	//Dimensão Transportadora
	aAdd(aAuxDim,{"HJ8" , "BIXItem"				, STR0092, "SB1"	,	, "HL2_ITEM"	})	//Dimensão Item
	aAdd(aAuxDim,{"HG2" , "BIXFamilMaterial"	, STR0084, "SX5"	,	, "HL2_FAMMAT"})	//Dimensão Família Material
	aAdd(aAuxDim,{"HJ0" , "BIXGrpCliente"		, STR0087, "BIX"	,	, "HL2_GRPCLI"})	//Dimensão Grupo Cliente
	aAdd(aAuxDim,{"HG0" , "BIXCFOP"				, STR0068, "SX5"	,	, "HL2_CFOP"	})	//Dimensão CFOP
	aAdd(aAuxDim,{"HJC" , "BIXRepresentante"	, STR0108, "SA3"	,	, "HL2_REPRES"})	//Dimensão Representante
	aAdd(aAuxDim,{"HJ3" , "BIXProduto"			, STR0105, Nil	,.T., "HL2_PRDUTO"})	//Dimensão Produto Comercial
	aAdd(aAuxDim,{"HG3" , "BIXGrpEstoque"		, STR0088, "SBM"	,	, "HL2_GRPEST"})	//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJ9" , "BIXNatOperacao"		, STR0098, "SF4"	,	, "HL2_NATOPR"	})	//Dimensão Natureza de Operação
	aAdd(aAuxDim,{"HJ1" , "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HL2_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento", STR0078, Nil	,	, "HL2_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ7" , "BIXCliente"			, STR0069, "SA1"	,	, "HL2_CLIENT"})	//Dimensão Cliente
	aAdd(aAuxDim,{"HJA" , "BIXCondicaoPagto"	, STR0072, "SE4"	,	, "HL2_CONDPG"})	//Dimensão Condição de Pagamento
	aAdd(aAuxDim,{"HJB" , "BIXRegiao"			, STR0106, "SX5"	,	, "HL2_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJ4" , "BIXEmpresa"			, STR0076, Nil	,	, "HL2_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HG1" , "BIXFamilComercial"	, STR0083, "ACU"	,	, "HL2_FAMCOM"})	//Dimensão Família Comercial
	aAdd(aAuxDim,{"HGA" , "BIXCanalVenda"		, STR0139, Nil	,.T., "HL2_CANALV"})	//Dimensão Canal Venda
	aAdd(aAuxDim,{"HGB" , "BIXMicrorregiao"	, STR0141, "SA1"	,	, "HL2_MICREG"})	//Dimensão Microrregião
	aAdd(aAuxDim,{"HJH" , "BIXReferencia"		, STR0122, Nil	,.T., "HL2_REFER"	})	//Dimensão Referência
	aAdd(aAuxDim,{"HGD" , "BIXRegComercial"	, STR0140, "ACY"	,	, "HL2_REGCOM"})	//Dimensão Região Comercial
	aAdd(aAuxDim,{"HGI" , "BIXRota"				, STR0142, "BIX"	,	, "HL2_ROTA"	})	//Dimensão Rota
	aAdd(aAuxDim,{"HGN" , "BIXTabelaPreco"		, STR0138, "DA0"	,	, "HL2_TABPCO"})	//Dimensão Tabela de Preço
	aAdd(aAuxDim,{"HHW" , "BIXUnMedItem"		, STR0203, "SAH"	,	, "HL2_UNITEM"})	//Dimensão Unid. Medida Item   
	aAdd(aAuxDim,{"HO7" , "BIXViagem"			, STR0217, "DTQ"	,	, "HL2_VIAGEM"})	//Dimensão Viagem
	aAdd(aAuxDim,{"HO9" , "BIXFilialOrigem"	, STR0218, Nil	,	, "HL2_FILORI"})	// Dimensão Filial Origem   
	aAdd(aAuxDim,{"HO0" , "BIXRegTransOrigem"	, STR0211, "DUY"	,	, "HL2_REGTRA"})	//Dimensão Região Transporte Origem    
	aAdd(aAuxDim,{"HO1" , "BIXServTransporte"	, STR0212, "BIX"	,	, "HL2_SERTRA"})	//Dimensão Serviço de Transporte
	aAdd(aAuxDim,{"HO2" , "BIXTpDocTransporte", STR0220, "BIX"	,	, "HL2_TIPTRA"})	//Dimensão Tipo de Documento de Transporte
	aAdd(aAuxDim,{"HHX" , "BIXTpTransporte"	, STR0207, "BIX"	,	, "HL2_TIPTRA"})	//Dimensão Tipo de Transporte
	aAdd(aAuxDim,{"HS6" , "BIXMidia"			, STR0243, "SUH"	,	, "HL2_CANMID"})	//Dimensão Canal de Mídia 
	aAdd(aAuxDim,{"HS7" , "BIXOrigLcto"		, STR0242, "BIX"	,	, "HL2_ORILAN"})	//Dimensão Origem do Lançamento 
	aAdd(aAuxDim,{"HS8" , "BIXFxHora"			, STR0240, "BIX"	,	, "HL2_FXHORA"})	//Dimensão Faixa de Hora 
	aAdd(aAuxDim,{"HS9" , "BIXFormaPgto"		, STR0241, "BIX"	,	, "HL2_FORPAG"})	//Dimensão Forma de Pagamento
	aAdd(aAuxDim,{"HKJ" , "BIXFornecedor"		, STR0085, "SA2"	,	, "HL2_FORNEC"})	//Dimensão Fornecedor	
	aAdd(aAuxArea,{"HL2" , "BIXFaturamento"   , STR0002, "SD2" , Nil, aAuxDim}) //Fato Faturamento
	
	//Cria Área Varejo
	aArea := {BIXRetCodArea("VAR"),aAuxArea, STR0244 } //Varejo   

Return aArea    