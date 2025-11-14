#INCLUDE "BIXMODELAGEM.CH" 
#INCLUDE "BIXDEFS.CH"

Function BIXModJur()
	Local aAuxDim  := {}
	Local aAuxArea := {}
	Local aArea    := {}

	//Fato Processos em Andamento - HYP
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"           , STR0076, Nil   ,, "HYP_EMPRES" }) //Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"   , STR0078, Nil   ,, "HYP_ESTABL" }) //Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"    , STR0120, Nil   ,, "HYP_UNDNEG" }) //Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HYO", "BIXAssuntoJuridico"   , STR0296, "NYB" ,, "HYP_ASSUNT" }) //Dimensão Assunto Jurídico
	aAdd(aAuxDim,{"HYJ", "BIXAreasJuridico"     , STR0297, "NRB" ,, "HYP_AREAJU" }) //Dimensão Área Jurídica
	aAdd(aAuxDim,{"HYH", "BIXComarca"           , STR0298, "NQ6" ,, "HYP_COMARC" }) //Dimensão Comarca
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"        , STR0299, "SA2" ,, "HYP_CREDEN" }) //Dimensão Credenciado - Fornecedor
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX" ,, ""})			//Dimensão Período 
	aAdd(aAuxArea,{"HYP", "BIXProcAndamento"    , STR0303, "NSZ" , Nil, aAuxDim})   //Fato Processos em Andamento
	
	aAuxDim := {}
	
	//Fato Analise Processos x Pedidos - HYS
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"           , STR0076, Nil   ,, "HYS_EMPRES" }) //Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"   , STR0078, Nil   ,, "HYS_ESTABL" }) //Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"    , STR0120, Nil   ,, "HYS_UNDNEG" }) //Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HYO", "BIXAssuntoJuridico"   , STR0296, "NYB" ,, "HYS_ASSUNT" }) //Dimensão Assunto Jurídico
	aAdd(aAuxDim,{"HYJ", "BIXAreasJuridico"     , STR0297, "NRB" ,, "HYS_AREAJU" }) //Dimensão Área Jurídica
	aAdd(aAuxDim,{"HYH", "BIXComarca"           , STR0298, "NQ6" ,, "HYS_COMARC" }) //Dimensão Comarca
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"        , STR0299, "SA2" ,, "HYS_CREDEN" }) //Dimensão Credenciado - Fornecedor
	aAdd(aAuxDim,{"HYL", "BIXPedidosJuridico"   , STR0300, "NSP" ,, "HYS_PEDJUR" }) //Dimensão Pedidos Jurídico
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX" ,, ""})			//Dimensão Período 
	aAdd(aAuxArea,{"HYS", "BIXProcXPedido"      , STR0304, "NSY" , Nil, aAuxDim})   //Fato Analise Processos x Pedidos
	
	aAuxDim := {}
	
	//Fato Provisão Consolidada - HYT
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"              , STR0076, Nil   ,, "HYT_EMPRES" }) //Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"      , STR0078, Nil   ,, "HYT_ESTABL" }) //Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"       , STR0120, Nil   ,, "HYT_UNDNEG" }) //Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HYO", "BIXAssuntoJuridico"      , STR0296, "NYB" ,, "HYT_ASSUNT" }) //Dimensão Assunto Jurídico
	aAdd(aAuxDim,{"HYH", "BIXComarca"              , STR0298, "NQ6" ,, "HYT_COMARC" }) //Dimensão Comarca
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"           , STR0299, "SA2" ,, "HYT_CREDEN" }) //Dimensão Credenciado - Fornecedor
	aAdd(aAuxDim,{"HYI", "BIXPrognostico"          , STR0301, "NQ7" ,, "HYT_PROGNO" }) //Dimensão Prognóstico
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"                , STR0095, "BIX" ,, "HYT_MOEDA" })  //Dimensão Moeda
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			   , STR0101, "BIX"	,	, ""})		   //Dimensão Período 
	aAdd(aAuxArea,{"HYT", "BIXProvisaoConsolidada" , STR0305, "NSZ" , Nil, aAuxDim})   //Fato Provisão Consolidada
	
	aAuxDim := {}
	
	//Fato Processos Abertos e Encerrados - HYQ
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"            , STR0076, Nil   ,, "HYQ_EMPRES" }) //Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"    , STR0078, Nil   ,, "HYQ_ESTABL" }) //Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"     , STR0120, Nil   ,, "HYQ_UNDNEG" }) //Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HYO", "BIXAssuntoJuridico"    , STR0296, "NYB" ,, "HYQ_ASSUNT" }) //Dimensão Assunto Jurídico
	aAdd(aAuxDim,{"HYH", "BIXComarca"            , STR0298, "NQ6" ,, "HYQ_COMARC" }) //Dimensão Comarca
	aAdd(aAuxDim,{"HYJ", "BIXAreasJuridico"      , STR0297, "NRB" ,, "HYQ_AREAJU" }) //Dimensão Área Jurídica
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"         , STR0299, "SA2" ,, "HYQ_CREDEN" }) //Dimensão Credenciado - Fornecedor
	aAdd(aAuxDim,{"HJ7", "BIXCliente"            , STR0069, "SA1" ,, "HYQ_CLIENT" }) //Dimensão Cliente
	aAdd(aAuxDim,{"HYK", "BIXMotivEncerramento"  , STR0302, "NQI" ,, "HYQ_MOTIVO" }) //Dimensão Motivo de Encerramento
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			 , STR0101, "BIX" ,, ""})			 //Dimensão Período 
	aAdd(aAuxArea,{"HYQ", "BIXProcAbertxEncerra" , STR0306, "NSZ" , Nil, aAuxDim})   //Fato Processos Abertos e Encerrados
	
	aAuxDim := {}
	
	//Fato Benefício Econômico Jurídico - HYR
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"           , STR0076, Nil   ,, "HYR_EMPRES" }) //Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"   , STR0078, Nil   ,, "HYR_ESTABL" }) //Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"    , STR0120, Nil   ,, "HYR_UNDNEG" }) //Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HYO", "BIXAssuntoJuridico"   , STR0296, "NYB" ,, "HYR_ASSUNT" }) //Dimensão Assunto Jurídico
	aAdd(aAuxDim,{"HYH", "BIXComarca"           , STR0298, "NQ6" ,, "HYR_COMARC" }) //Dimensão Comarca
	aAdd(aAuxDim,{"HKJ", "BIXFornecedor"        , STR0299, "SA2" ,, "HYR_CREDEN" }) //Dimensão Credenciado - Fornecedor
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"             , STR0095, "BIX" ,, "HYR_MOEDA" })  //Dimensão Moeda
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX" ,, ""})			//Dimensão Período 
	aAdd(aAuxArea,{"HYR", "BIXBeneficioEcon"    , STR0307, "NSZ" , Nil, aAuxDim})   //Fato Benefício Econômico Jurídico

	aAuxDim := {}

	//Cria Área Jurídica
	aArea := { BIXRetCodArea("JUR"), aAuxArea, STR0308 } //"Jurídico"
Return aArea