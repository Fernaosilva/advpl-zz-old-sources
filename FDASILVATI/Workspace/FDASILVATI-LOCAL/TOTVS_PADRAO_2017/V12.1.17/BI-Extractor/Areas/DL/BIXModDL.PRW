#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModDL()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}
	
	//Fato Aproveitamento de Viagem
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HOD_EMPRES"})	//Dimensão Empresa  	
  	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HOD_ESTABL"})	//Dimensão Estabelecimento  	
  	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HOD_UNDNEG"})	//Dimensão Unidade de Negócio  	
  	aAdd(aAuxDim,{"HO7", "BIXViagem"			, STR0217, "DTQ"	,	, "HOD_VIAGEM"})	//Dimensão Viagem  
	aAdd(aAuxDim,{"HGI", "BIXRota"				, STR0142, "BIX"	,	, "HOD_ROTA"})	//Dimensão Rota   	
   	aAdd(aAuxDim,{"HHX", "BIXTpTransporte"		, STR0207, "BIX"	,	, "HOD_TIPTRA"})	//Dimensão Tipo de Transporte   
  	aAdd(aAuxDim,{"HO1", "BIXServTransporte"	, STR0212, "BIX"	,	, "HOD_SERTRA"})	//Serviço de Transporte   
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período  
	aAdd(aAuxArea,{"HOD" , "BIXAprovViagem" 	, STR0222, "DTQ" , Nil, aAuxDim}) //Fato Aproveitamento de Viagem

    aAuxDim := {}   
    
	//Fato Entregas da Transportadora
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HOF_EMPRES"})	//Dimensão Empresa  	
  	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento", STR0078, Nil	,	, "HOF_ESTABL"})	//Dimensão Estabelecimento  	
  	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HOF_UNDNEG"})	//Dimensão Unidade de Negócio  
   	aAdd(aAuxDim,{"HHX", "BIXTpTransporte"		, STR0207, "BIX"	,	, "HOF_TIPTRA"})	//Dimensão Tipo de Transporte   	
  	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,	, "HOF_CLIREM"})	//Dimensão Cliente  	
  	aAdd(aAuxDim,{"HO0", "BIXRegTransOrigem"	, STR0211, "DUY"	,	, "HOF_REGTRA"})	//Dimensão Região Transporte Origem    	 	
  	aAdd(aAuxDim,{"HGI", "BIXRota"				, STR0142, "BIX"	,	, "HOF_ROTA"})	//Dimensão Rota 
  	aAdd(aAuxDim,{"HO9", "BIXFilialOrigem"		, STR0218, Nil	,	, "HOF_FILORI"})	//Dimensão Filial Origem 
  	aAdd(aAuxDim,{"HO7", "BIXViagem"			, STR0217, "DTQ"	,	, "HOF_VIAGEM"})	//Dimensão Viagem 
  	aAdd(aAuxDim,{"HOA", "BIXStatusEntrega"	, STR0219, "BIX"	,	, "HOF_STAENT"})	//Dimensão Status Entrega  
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período  	   	  	
	aAdd(aAuxArea,{"HOF" , "BIXEntregas"		, STR0223, "DT6", Nil, aAuxDim}) //Fato Entregas da Transportadora
    
    aAuxDim := {}  
    
	//Fato Recebimento de Notas Fiscais de Clientes
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HOG_EMPRES"})	//Dimensão Empresa  	
  	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HOG_ESTABL"})	//Dimensão Estabelecimento  	
  	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HOG_UNDNEG"})	//Dimensão Unidade de Negócio  
   	aAdd(aAuxDim,{"HHX", "BIXTpTransporte"		, STR0207, "BIX"	,	, "HOG_TIPTRA"})	//Dimensão Tipo de Transporte   	
  	aAdd(aAuxDim,{"HO1", "BIXServTransporte"	, STR0212, "BIX"	,	, "HOG_SERTRA"})	//Dimensão Serviço de Transporte 	
  	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,	, "HOG_CLIREM"})	//Dimensão Cliente  	 	
  	aAdd(aAuxDim,{"HO0", "BIXRegTransOrigem"	, STR0211, "DUY"	,	, "HOG_REGTRA"})	//Dimensão Região de Transporte de Origem 
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período  
	aAdd(aAuxArea,{"HOG" , "BIXRecNota" 		, STR0224, "DTC", Nil, aAuxDim}) //Fato Recebimento de Notas Fiscais de Clientes
    
    aAuxDim := {}  
	
	//Fato Performance de Entrega
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HOE_EMPRES"})	//Dimensão Empresa  	
  	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HOE_ESTABL"})	//Dimensão Estabelecimento  	
  	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HOE_UNDNEG"})	//Dimensão Unidade de Negócio  
   	aAdd(aAuxDim,{"HO9", "BIXFilialOrigem"		, STR0218, Nil	,	, "HOE_FILATV"})	//Dimensão Filial Origem	
  	aAdd(aAuxDim,{"HHX", "BIXTpTransporte"		, STR0207, "BIX"	,	, "HOE_TIPTRA"})	//Dimensão Tipo de Transporte	
  	aAdd(aAuxDim,{"HO1", "BIXServTransporte"	, STR0212, "BIX"	,	, "HOE_SERTRA"})	//Dimensão Serviço de Transporte	 	
  	aAdd(aAuxDim,{"HO3", "BIXServOperacional"	, STR0213, "SX5"	,	, "HOE_SEROPE"})	//Dimensão Serviço Operacional 
  	aAdd(aAuxDim,{"HO4", "BIXTarefa"			, STR0214, "SX5"	,	, "HOE_TAREFA"})	//Dimensão Tarefa
  	aAdd(aAuxDim,{"HO5", "BIXAtividade"		, STR0215, "SX5"	,	, "HOE_ATIVID"})	//Dimensão Atividade
  	aAdd(aAuxDim,{"HO6", "BIXTpOperacao"		, STR0216, "BIX"	,	, "HOE_TIPOPE"})	//Dimensão Tipo Operação
   	aAdd(aAuxDim,{"HO7", "BIXViagem"			, STR0217, "DTQ"	,	, "HOE_VIAGEM"})	//Dimensão Viagem
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período  
	aAdd(aAuxArea,{"HOE" , "BIXPerformance" 	, STR0225, "DTW", Nil, aAuxDim}) //Fato Performance de Entrega
    
    aAuxDim := {}   
	
	//Fato Ociosidade de Veículo
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil		,	, "HOB_EMPRES"})	//Dimensão Empresa  	
  	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil		,	, "HOB_ESTABL"})	//Dimensão Estabelecimento  	
  	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HOB_UNDNEG"})	//Dimensão Unidade de Negócio  
   	aAdd(aAuxDim,{"HO9", "BIXFilialOrigem"		, STR0218, Nil		,	, "HOB_FILBAS"})	//Dimensão Filial Origem	
  	aAdd(aAuxDim,{"HHZ", "BIXVeiculos"			, STR0210, "DA3"	,	, "HOB_VEICLO"})	//Dimensão Veículo
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período 
	aAdd(aAuxArea,{"HOB" , "BIXOciosidade" 		, STR0226, "DTW", Nil, aAuxDim}) //Fato Ociosidade de Veículo  
	
    aAuxDim := {}   
  
	//Fato Pendência
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HOC_EMPRES"})	//Dimensão Empresa  	
  	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HOC_ESTABL"})	//Dimensão Estabelecimento  	
  	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HOC_UNDNEG"})	//Dimensão Unidade de Negócio 
  	aAdd(aAuxDim,{"HHZ", "BIXVeiculos"			, STR0210, "DA3"	,	, "HOC_VEICLO"})	//Dimensão Veículo
  	aAdd(aAuxDim,{"HHY", "BIXTpPendencia"		, STR0209, "BIX"	,	, "HOC_TIPPEN"})	//Dimensão Tipo de Pendência
  	aAdd(aAuxDim,{"HHX", "BIXTpTransporte"		, STR0207, "BIX"	,	, "HOC_TIPTRA"})	//Dimensão Tipo de Transporte
  	aAdd(aAuxDim,{"HGI", "BIXRota"				, STR0142, "BIX"	,	, "HOC_ROTA"})	//Dimensão Rota   	
  	aAdd(aAuxDim,{"HO0", "BIXRegTransOrigem"	, STR0211, "DUY"	,	, "HOC_REGTRA"})	//Dimensão Região de Transporte de Origem   	
  	aAdd(aAuxDim,{"HO1", "BIXServTransporte"	, STR0212, "BIX"	,	, "HOC_SERTRA"})	//Dimensão Serviço de Transporte    	
	aAdd(aAuxDim,{"HO7", "BIXViagem"			, STR0217, "DTQ"	,	, "HOC_VIAGEM"})	//Dimensão Viagem
	aAdd(aAuxDim,{"HO8", "BIXTpOcorrencia"		, STR0208, "BIX"	,	, "HOC_TIPOCO"})	//Dimensão Tipo de Ocorrência 	  	 
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""})	//Dimensão Período 
	aAdd(aAuxArea,{"HOC" , "BIXPendencia" 		, STR0227, "DUA", Nil, aAuxDim}) //Fato Pendência   
	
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
   
   //Fato Movimento WMS
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,		, "HOS_EMPRES"}) 		//Dimensão Empresa	
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,		, "HOS_ESTABL"}) 		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,		, "HOS_ITEM"}) 		//Dimensão Item
	aAdd(aAuxDim,{"HG3", "BIXGrpEstoque"		, STR0088, "SBM"	,		, "HOS_GRPEST"}) 		//Dimensão Grupo de Estoque
	aAdd(aAuxDim,{"HJD", "BIXDeposito"			, STR0075, "SB2"	,		, "HOS_DEPOSI"}) 		//Dimensão Depósito
	aAdd(aAuxDim,{"HK6", "BIXTpMov"				, STR0117, "BIX"	,		, "HOS_TIPMOV"}) 		//Dimensão Tipo Movimento
	aAdd(aAuxDim,{"HK2" , "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HOS" , "BIXMovtoWMS" 		, STR0263, "DCF", Nil, aAuxDim}) //Fato Movimento WMS

	aArea := {BIXRetCodArea("DL"), aAuxArea, STR0221 }  //"Distribuição e Logística"   
	
Return aArea    
