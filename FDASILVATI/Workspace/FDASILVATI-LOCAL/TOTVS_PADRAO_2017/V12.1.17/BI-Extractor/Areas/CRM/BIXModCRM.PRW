#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModCRM()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}

	//Fato Atividades
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,,"HSF_EMPRES"})		//Dimensão Empresa
  	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,,"HSF_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HSK", "BIXSttAtividade"		, STR0249, "BIX",,"HSF_STTATI"})		//Dimensão Status da Atividade   	
   	aAdd(aAuxDim,{"HSL", "BIXTpAtividade"		, STR0250, "BIX",,"HSF_TIPATI"})		//Dimensão Tipo de Atividade   
  	aAdd(aAuxDim,{"HJC", "BIXRepresentante"		, STR0108, "SA3",,"HSF_REPRES"})		//Dimensão Representante
	aAdd(aAuxDim,{"HSQ", "BIXUsuario"			, STR0255, "AO3",,"HSF_USUARI"})		//Dimensão Usuário
   	aAdd(aAuxDim,{"HSP", "BIXUniComercial"		, STR0254, "ADK",,"HSF_UNICOM"})		//Dimensão Unidade Comercial
   	aAdd(aAuxDim,{"HSO", "BIXEquipe"			, STR0253, "ACA",,"HSF_EQUVEN"})		//Dimensão Equipe de Venda
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})			//Dimensão Período 
   	aAdd(aAuxArea,{"HSF" , "BIXAtivUsuario" 	, STR0259, "AOF" , Nil, aAuxDim}) 		//Fato Atividades

    aAuxDim := {}   

	//Fato Desempenho de Vendas de Produto
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,,"HST_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,,"HST_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1",,"HST_ITEM"  })		//Dimensão Item
	aAdd(aAuxDim,{"HG1", "BIXFamilComercial"	, STR0083, "ACU",,"HST_FAMCOM"})		//Dimensão Familia Comercial
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM",,"HST_GRPEST"})		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HSI", "BIXSttPropComercial"	, STR0247, "BIX",,"HST_STTPRO"})		//Dimensão Status da Proposta Comercial  	
  	aAdd(aAuxDim,{"HSG", "BIXSttOportunidade"	, STR0245, "BIX",,"HST_STTOPO"})		//Dimensão Status da Oportunidade  	
  	aAdd(aAuxDim,{"HSH", "BIXProbabilidade" 	, STR0246, "BIX",,"HST_PROBAB"})		//Dimensão Probabilidade de Sucesso  	
  	aAdd(aAuxDim,{"HSM", "BIXOportunidade"		, STR0251, "AD1",,"HST_OPOVEN"})		//Dimensão Oportunidade de Venda   
   	aAdd(aAuxDim,{"HJC", "BIXRepresentante"		, STR0108, "SA3",,"HST_REPRES"})		//Dimensão Representante
	aAdd(aAuxDim,{"HSN", "BIXProVenda"			, STR0252, "AC2",,"HST_PROVEN"})		//Dimensão Processo de Venda  
   	aAdd(aAuxDim,{"HSP", "BIXUniComercial"		, STR0254, "ADK",,"HST_UNICOM"})		//Dimensão Unidade Comercial
   	aAdd(aAuxDim,{"HSO", "BIXEquipe"			, STR0253, "ACA",,"HST_EQUVEN"})		//Dimensão Equipe de Venda
   	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX",,"HST_MOEDA" })		//Dimensão Moeda
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1",,"HST_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HSR", "BIXProspect"			, STR0256, "SUS",,"HST_PROSPE"})		//Dimensão Prospect
   	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5",,"HST_REGIAO"})		//Dimensão Região Geográfica
  	aAdd(aAuxDim,{"HOK", "BIXAreaPosto"			, STR0231, "SX5",,"HST_AREA"  })		//Dimensão Area Posto
	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"			, STR0203, "SAH",,"HST_UNITEM"})		//Dimensão Unidade de Medida do Item
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})			//Dimensão Período 
   	aAdd(aAuxArea,{"HST" , "BIXDesVendaProduto" , STR0258, "ADZ", Nil, aAuxDim}) 		//Fato Desempenho de Vendas de Produto
   	
    aAuxDim := {}   

  	//Fato Desempenho do Time de Vendas
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,,"HSE_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,,"HSE_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HSG", "BIXSttOportunidade"	, STR0245, "BIX",,"HSE_STTOPO"})		//Dimensão Status da Oportunidade  	
  	aAdd(aAuxDim,{"HSH", "BIXProbabilidade" 	, STR0246, "BIX",,"HSE_PROBAB"})		//Dimensão Probabilidade de Sucesso  	
  	aAdd(aAuxDim,{"HSM", "BIXOportunidade"		, STR0251, "AD1",,"HSE_OPOVEN"})		//Dimensão Oportunidade de Venda   
   	aAdd(aAuxDim,{"HSN", "BIXProVenda"			, STR0252, "AC2",,"HSE_PROVEN"})		//Dimensão Processo de Venda
   	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX",,"HSE_MOEDA" })		//Dimensão Moeda
	aAdd(aAuxDim,{"HJC", "BIXRepresentante"		, STR0108, "SA3",,"HSE_REPRES"})		//Dimensão Representante
	aAdd(aAuxDim,{"HSP", "BIXUniComercial"		, STR0254, "ADK",,"HSE_UNICOM"})		//Dimensão Unidade Comercial
   	aAdd(aAuxDim,{"HSO", "BIXEquipe"			, STR0253, "ACA",,"HSE_EQUVEN"})		//Dimensão Equipe de Venda
   	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1",,"HSE_CLIENT"})		//Dimensão Cliente
	aAdd(aAuxDim,{"HSR", "BIXProspect"			, STR0256, "SUS",,"HSE_PROSPE"})		//Dimensão Prospect
   	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5",,"HSE_REGIAO"})		//Dimensão Região Geográfica
  	aAdd(aAuxDim,{"HOK", "BIXAreaPosto"			, STR0231, "SX5",,"HSE_AREA"  })		//Dimensão Area Posto
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})			//Dimensão Período 
   	aAdd(aAuxArea,{"HSE" , "BIXDesTimeVendas" 	, STR0260, "AD1", Nil, aAuxDim}) 		//Fato Desempenho do Time de Vendas

   	aAuxDim := {}   

	//Fato Evolução de Venda
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,,"HSS_EMPRES"})	//Dimensão Empresa
   	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,,"HSS_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HSG", "BIXSttOportunidade"	, STR0245, "BIX",,"HSS_STTOPO"})	//Dimensão Status da Oportunidade  	
  	aAdd(aAuxDim,{"HSJ", "BIXSttEstagio"		, STR0248, "BIX",,"HSS_STTEST"})	//Status do Estagio  	
  	aAdd(aAuxDim,{"HSM", "BIXOportunidade"		, STR0251, "AD1",,"HSS_OPOVEN"})	//Dimensão Oportunidade de Venda   
   	aAdd(aAuxDim,{"HSN", "BIXProVenda"			, STR0252, "AC2",,"HSS_PROVEN"})	//Dimensão Processo de Venda
   	aAdd(aAuxDim,{"HSP", "BIXUniComercial"		, STR0254, "ADK",,"HSS_UNICOM"})	//Dimensão Unidade Comercial
   	aAdd(aAuxDim,{"HSO", "BIXEquipe"			, STR0253, "ACA",,"HSS_EQUVEN"})	//Dimensão Equipe de Venda
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1",,"HSS_CLIENT"})	//Dimensão Cliente
	aAdd(aAuxDim,{"HSR", "BIXProspect"			, STR0256, "SUS",,"HSS_PROSPE"})	//Dimensão Prospect
   	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5",,"HSS_REGIAO"})	//Dimensão Região Geográfica
  	aAdd(aAuxDim,{"HOK", "BIXAreaPosto"			, STR0231, "SX5",,"HSS_AREA"})		//Dimensão Area Posto
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})		//Dimensão Período 
	aAdd(aAuxArea,{"HSS" , "BIXEvolucao" 		, STR0261, "AIJ", Nil, aAuxDim}) 	//Fato Evolucao de Venda

	aAuxDim := {}

	//Fato Cotas de Venda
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
	aAdd(aAuxArea,{"HL5" , "BIXCotasVendas"   	, STR0006, "SCT", Nil, aAuxDim})			//Fato Cotas de Vendas

	aArea := { BIXRetCodArea("CRM"), aAuxArea, STR0262 }  //"CRM"   
	
Return aArea    
