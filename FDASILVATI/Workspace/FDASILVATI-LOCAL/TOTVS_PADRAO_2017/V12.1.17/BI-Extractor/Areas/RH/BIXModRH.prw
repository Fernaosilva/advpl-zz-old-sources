#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModRH()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}
	Local cMapHLM 	:= ""
	
	// Tratamento diferenciado para fatos com mais de uma tabela no fluxo (RA4 e RA3)
	If !Empty(xFilial("RA4"))
		cMapHLM := "RA4" 
	ElseIf !Empty(xFilial("RA3"))
		cMapHLM := "RA3"
	Else
		cMapHLM := "RA4"
	EndIf	

	//Fato Treinamentos Colaboradores
	aAdd(aAuxDim,{"HKE", "BIXEstadoCivil"		, STR0079, "SX5"	,	, "HLM_ESTCIV"})	//Dimensão Estado Civil
	aAdd(aAuxDim,{"HKG", "BIXFxaSalarial"		, STR0082, "BIX"	,	, "HLM_FXASAL"})	//Dimensão Faixa Salarial
	aAdd(aAuxDim,{"HJV", "BIXSindicato"		, STR0109, "RCE"	,	, "HLM_SINDIC"})	//Dimensão Sindicato
	aAdd(aAuxDim,{"HG5", "BIXNivelHierarquico", STR0099, Nil	,.T., "HLM_NIVHIE"})	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HLM_CCUSTO"})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HKD", "BIXRelTrabalho"		, STR0107, "SX5"	,	, "HLM_RELTRB"})	//Dimensão Relação Trabalho
	aAdd(aAuxDim,{"HJU", "BIXTurno"				, STR0119, "SR6"	,	, "HLM_TURNO"	})	//Dimensão Turno
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLM_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJP", "BIXCargo"				, STR0065, "SRJ"	,	, "HLM_CARGO"	})	//Dimensão Cargo
	aAdd(aAuxDim,{"HJM", "BIXColaborador"		, STR0070, "SRA"	,	, "HLM_COLABR"})	//Dimensão Colaborador
	aAdd(aAuxDim,{"HKH", "BIXFxTpCasa"			, STR0113, "BIX"	,	, "HLM_TPCASA"})	//Dimensão Tempo Casa
	aAdd(aAuxDim,{"HJT", "BIXCategSalarial"	, STR0066, "SX5"	,	, "HLM_CATSAL"})	//Dimensão Categoria Salarial
	aAdd(aAuxDim,{"HK9", "BIXGrauInstrucao"	, STR0086, "SX5"	,	, "HLM_GRAINS"})	//Dimensão Grau de Instrução
	aAdd(aAuxDim,{"HJL", "BIXCurso"				, STR0074, "RA1"	,	, "HLM_CURSO"	})	//Dimensão Curso
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLM_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJN", "BIXInstituicao"		, STR0090, "RA0"	,	, "HLM_INSTIT"})	//Dimensão Instituição
	aAdd(aAuxDim,{"HKI", "BIXFxTpCargo"		, STR0112, "BIX"	,	, "HLM_TPCARG"})	//Dimensão Tempo Cargo
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLM_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLM_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HK8", "BIXFxEtaria"			, STR0081, "BIX"	,	, "HLM_FXAETA"})	//Dimensão Faixa Etária
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HJO", "BIXInstrutor"		, STR0091, "RA7"	,	, "HLM_INSTRU"})	//Dimensão Instrutor
	aAdd(aAuxDim,{"HJQ", "BIXMaoObra"			, STR0093, "BIX"	,	, "HLM_TIPMOB"})	//Dimensão Mão-de-Obra
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLM_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HG6", "BIXTipoCurso"		, STR0114, "SQX"	,	, "HLM_TIPCUR"})	//Dimensão Tipo Curso
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto", STR0121, Nil	,.T., "HLM_PLCCST"})	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HQO", "BIXLocalidade"		, STR0160, Nil	,.T., "HLM_LOCALI"})	//Dimensão Localidade
	aAdd(aAuxDim,{"HQP", "BIXPlanLotacao"		, STR0161, Nil 	,.T., "HLM_PLOTAC"})	//Dimensão Plano Lotação
	aAdd(aAuxDim,{"HQT", "BIXULotacao"			, STR0162, Nil	,.T., "HLM_ULOTAC"})	//Dimensão Unidade Lotação
	aAdd(aAuxDim,{"HQ0", "BIXSecao"				, STR0163, "SQB"	,	, "HLM_SECAO"	})	//Dimensão Seção
	aAdd(aAuxDim,{"HQA", "BIXBolsaEstudo"		, STR0164, Nil	,.T., "HLM_BOLSA"	})	//Dimensão Bolsa de Estudo
	aAdd(aAuxDim,{"HQR", "BIXMotTreinamento"	, STR0165, Nil	,.T., "HLM_MOTTRE"})	//Dimensão Motivo Treinamento
	aAdd(aAuxArea,{"HLM" , "BIXTreinamento"	, STR0020, cMapHLM, .F.,  aAuxDim}) //Fato Treinamentos Colaboradores

	aAuxDim := {}

	//Fato Vida Profissional
	aAdd(aAuxDim,{"HG7", "BIXTipoMotivo"			, STR0116, Nil	,.T., "HLQ_TIPMOT"}) 	//Dimensão Tipo Motivo
	aAdd(aAuxDim,{"HK8", "BIXFxEtaria"				, STR0081, "BIX"	,	, "HLQ_FXAETA"}) 	//Dimensão Faixa Etária
	aAdd(aAuxDim,{"HKE", "BIXEstadoCivil"			, STR0079, "SX5"	,	, "HLQ_ESTCIV"})	//Dimensão Estado Civil
	aAdd(aAuxDim,{"HJP", "BIXCargo"					, STR0065, "SRJ"	,	, "HLQ_CARGO"}) 	//Dimensão Cargo
	aAdd(aAuxDim,{"HJQ", "BIXMaoObra"				, STR0093, "BIX"	,	, "HLQ_TIPMOB"}) 	//Dimensão Mão-de-Obra
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"					, STR0095, "BIX"	,	, "HLQ_MOEDA"}) 	//Dimensão Moeda
	aAdd(aAuxDim,{"HK9", "BIXGrauInstrucao"		, STR0086, "SX5"	,	, "HLQ_GRAINS"}) 	//Dimensão Grau de Instrução
	aAdd(aAuxDim,{"HG5", "BIXNivelHierarquico"	, STR0099, Nil	,.T., "HLQ_NIVHIE"}) 	//Dimensão Nível Hierarquico
	aAdd(aAuxDim,{"HJT", "BIXCategSalarial"		, STR0066, "SX5"	,	, "HLQ_CATSAL"}) 	//Dimensão Categoria Salarial
	aAdd(aAuxDim,{"HJB", "BIXRegiao"				, STR0106, "SX5"	,	, "HLQ_REGIAO"}) 	//Dimensão Região
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"			, STR0067, "CTT"	,	, "HLQ_CCUSTO"}) 	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HKA", "BIXSituaColaborador"	, STR0110, "SX5"	,	, "HLQ_SITCLB"}) 	//Dimensão Situação Colaborador
	aAdd(aAuxDim,{"HJS", "BIXMotivoAfastamento"	, STR0096, "SX5"	,	, "HLQ_MOTMOV"}) 	//Dimensão Motivo
	aAdd(aAuxDim,{"HKH", "BIXFxTpCasa"				, STR0113, "BIX"	,	, "HLQ_TPCASA"}) 	//Dimensão Tempo de Casa
	aAdd(aAuxDim,{"HJM", "BIXColaborador"			, STR0070, "SRA"	,	, "HLQ_COLABR"}) 	//Dimensão Colaborador
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"		, STR0120, Nil	,	, "HLQ_UNDNEG"}) 	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJV", "BIXSindicato"			, STR0109, "RCE"	,	, "HLQ_SINDIC"}) 	//Dimensão Sindicato
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"				, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"		, STR0078, Nil	,	, "HLQ_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HKG", "BIXFxaSalarial"			, STR0082, "BIX"	,	, "HLQ_FXASAL"})	//Dimensão Faixa Salarial
	aAdd(aAuxDim,{"HKD", "BIXRelTrabalho"			, STR0107, "SX5"	,	, "HLQ_RELTRB"}) 	//Dimensão Relação Trabalho
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"				, STR0076, Nil	,	, "HLQ_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HJU", "BIXTurno"					, STR0119, "SR6"	,	, "HLQ_TURNO"	}) 	//Dimensão Turno
	aAdd(aAuxDim,{"HKI", "BIXFxTpCargo"			, STR0112, "BIX"	,	, "HLQ_TPCARG"}) 	//Dimensão Tempo Cargo
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil	,.T., "HLQ_PLCCST"}) 	//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HQQ", "BIXPrestadorServico"	, STR0167, Nil	,.T., "HLQ_PRESRV"}) 	//Dimensão Prestador Serviço
	aAdd(aAuxDim,{"HQP", "BIXPlanLotacao"			, STR0161, Nil	,.T., "HLQ_PLOTAC"}) 	//Dimensão Plano Lotação
	aAdd(aAuxDim,{"HQT", "BIXULotacao"				, STR0162, Nil	,.T., "HLQ_ULOTAC"}) 	//Dimensão Unidade Lotação
	aAdd(aAuxDim,{"HQO", "BIXLocalidade"			, STR0160, Nil	,.T., "HLQ_LOCALI"}) 	//Dimensão Localidade
	aAdd(aAuxDim,{"HQ0", "BIXSecao"					, STR0163, "SQB"	,	, "HLQ_SECAO"	}) 	//Dimensão Seção		
	aAdd(aAuxArea,{"HLQ" , "BIXVidaProfissional"	, STR0023, "SRA", .F., aAuxDim}) //Fato Vida Profissional

	aAuxDim := {}

	//Fato Banco de Horas
	aAdd(aAuxDim,{"HJQ", "BIXMaoObra"			, STR0093, "BIX"	,	, "HLO_TIPMOB"}) 	//Dimensão Mão-de-Obra
	aAdd(aAuxDim,{"HG5", "BIXNivelHierarquico", STR0099, Nil	,.T., "HLO_NIVHIE"}) 	//Dimensão Nível Hierarquico
	aAdd(aAuxDim,{"HKH", "BIXFxTpCasa"			, STR0113, "BIX"	,	, "HLO_TPCASA"}) 	//Dimensão Tempo de Casa
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HLO_CCUSTO"}) 	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HKD", "BIXRelTrabalho"		, STR0107, "SX5"	,	, "HLO_RELTRB"}) 	//Dimensão Relação Trabalho
	aAdd(aAuxDim,{"HJI", "BIXTipoHoras"		, STR0115, "BIX"	,	, "HLO_TIPHRS"}) 	//Dimensão Tipo Horas
	aAdd(aAuxDim,{"HKI", "BIXFxTpCargo"		, STR0112, "BIX"	,	, "HLO_TPCARG"}) 	//Dimensão Tempo Cargo
	aAdd(aAuxDim,{"HJM", "BIXColaborador"		, STR0070, "SRA"	,	, "HLO_COLABR"}) 	//Dimensão Colaborador
	aAdd(aAuxDim,{"HK9", "BIXGrauInstrucao"	, STR0086, "SX5"	,	, "HLO_GRAINS"}) 	//Dimensão Grau de Instrução
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLO_REGIAO"}) 	//Dimensão Região
	aAdd(aAuxDim,{"HKE", "BIXEstadoCivil"		, STR0079, "SX5"	,	, "HLO_ESTCIV"}) 	//Dimensão Estado Civil
	aAdd(aAuxDim,{"HJT", "BIXCategSalarial"	, STR0066, "SX5"	,	, "HLO_CATSAL"}) 	//Dimensão Categoria Salarial
	aAdd(aAuxDim,{"HKG", "BIXFxaSalarial"		, STR0082, "BIX"	,	, "HLO_FXASAL"}) 	//Dimensão Faixa Salarial
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento", STR0078, Nil	,	, "HLO_ESTABL"}) 	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HK8", "BIXFxEtaria"			, STR0081, "BIX"	,	, "HLO_FXAETA"}) 	//Dimensão Faixa Etária
	aAdd(aAuxDim,{"HJU", "BIXTurno"				, STR0119, "SR6"	,	, "HLO_TURNO"	})	//Dimensão Turno
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLO_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLO_MOEDA"	}) 	//Dimensão Moeda
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLO_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HJV", "BIXSindicato"		, STR0109, "RCE"	,	, "HLO_SINDIC"}) 	//Dimensão Sindicato
	aAdd(aAuxDim,{"HJP", "BIXCargo"				, STR0065, "SRJ"	,	, "HLO_CARGO"	}) 	//Dimensão Cargo
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto", STR0121, Nil	,.T.	, "HLO_PLCCST"}) 	//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HQO", "BIXLocalidade"		, STR0160, Nil	,.T.	, "HLO_LOCALI"}) 	//Dimensão Localidade
	aAdd(aAuxDim,{"HQQ", "BIXPrestadorServico", STR0167, Nil	,.T.	, "HLO_PRESRV"}) 	//Dimensão Prestador Serviço
	aAdd(aAuxDim,{"HQP", "BIXPlanLotacao"		, STR0161, Nil	,.T.	, "HLO_PLOTAC"})	//Dimensão Plano Lotação
	aAdd(aAuxDim,{"HQT", "BIXULotacao"			, STR0162, Nil	,.T.	, "HLO_ULOTAC"}) 	//Dimensão Unidade Lotação
	aAdd(aAuxDim,{"HQ0", "BIXSecao"				, STR0163, "SQB"	,	, "HLO_SECAO"	}) 	//Dimensão Seção		
	aAdd(aAuxArea,{"HLO" , "BIXBancoHoras"		, STR0021, "SPI", .F., aAuxDim}) //Fato Banco de Horas

	aAuxDim := {}

	//Fato Folha de Pagamento
	aAdd(aAuxDim,{"HJQ", "BIXMaoObra"			, STR0093, "BIX"	,	, "HLP_TIPMOB"})	//Dimensão Mão-de-Obra
	aAdd(aAuxDim,{"HG5", "BIXNivelHierarquico", STR0099, Nil	,.T.	, "HLP_NIVHIE"})	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,{"HKE", "BIXEstadoCivil"		, STR0079, "SX5"	,	, "HLP_ESTCIV"}) 	//Dimensão Estado Civil
	aAdd(aAuxDim,{"HK8", "BIXFxEtaria"			, STR0081, "BIX"	,	, "HLP_FXAETA"})	//Dimensão Faixa Etária
	aAdd(aAuxDim,{"HKG", "BIXFxaSalarial"		, STR0082, "BIX"	,	, "HLP_FXASAL"}) 	//Dimensão Faixa Salarial
	aAdd(aAuxDim,{"HJT", "BIXCategSalarial"	, STR0066, "SX5"	,	, "HLP_CATSAL"})	//Dimensão Categoria Salarial
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HLP_CCUSTO"})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HK9", "BIXGrauInstrucao"	, STR0086, "SX5"	,	, "HLP_GRAINS"})	//Dimensão Grau de Instrução
	aAdd(aAuxDim,{"HJP", "BIXCargo"				, STR0065, "SRJ"	,	, "HLP_CARGO"	})	//Dimensão Cargo
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5"	,	, "HLP_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HKI", "BIXFxTpCargo"		, STR0112, "BIX"	,	, "HLP_TPCARG"})	//Dimensão Tempo Cargo
	aAdd(aAuxDim,{"HKH", "BIXFxTpCasa"			, STR0113, "BIX"	,	, "HLP_TPCASA"})	//Dimensão Tempo Casa
	aAdd(aAuxDim,{"HKA", "BIXSituaColaborador", STR0110, "SX5"	,	, "HLP_SITCLB"}) 	//Dimensão Situação Colaborador
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLP_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLP_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJR", "BIXEvento"			, STR0080, "SRV"	,	, "HLP_EVENTO"}) 	//Dimensão Evento
	aAdd(aAuxDim,{"HKD", "BIXRelTrabalho"		, STR0107, "SX5"	,	, "HLP_RELTRB"})	//Dimensão Relação Trabalho
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HLP_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJU", "BIXTurno"				, STR0119, "SR6"	,	, "HLP_TURNO"	})	//Dimensão Turno
	aAdd(aAuxDim,{"HJM", "BIXColaborador"		, STR0070, "SRA"	,	, "HLP_COLABR"})	//Dimensão Colaborador
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLP_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HJV", "BIXSindicato"		, STR0109, "RCE"	,	, "HLP_SINDIC"})		//Dimensão Sindicato
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto", STR0121, Nil	,.T.	, "HLP_PLCCST"}) 	//Dimensão Plano Centro Custo 
	aAdd(aAuxDim,{"HQO", "BIXLocalidade"		, STR0160, Nil	,.T.	, "HLP_LOCALI"}) 	//Dimensão Localidade
	aAdd(aAuxDim,{"HQQ", "BIXPrestadorServico", STR0167, Nil	,.T.	, "HLP_PRESRV"}) 	//Dimensão Prestador Serviço
	aAdd(aAuxDim,{"HQP", "BIXPlanLotacao"		, STR0161, Nil	,.T.	, "HLP_PLOTAC"}) 	//Dimensão Plano Lotação
	aAdd(aAuxDim,{"HQT", "BIXULotacao"			, STR0162, Nil	,.T.	, "HLP_ULOTAC"}) 	//Dimensão Unidade Lotação
	aAdd(aAuxDim,{"HQ0", "BIXSecao"				, STR0163, "SQB"	,	, "HLP_SECAO"	}) 		//Dimensão Seção		
	aAdd(aAuxArea,{"HLP" , "BIXFolhaPag"      , STR0022, "SRA", .F.,  aAuxDim}) //Fato Folha de Pagamento 
	
	aAuxDim := {}

	//Fato Treinamentos por Tipo de Custo
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil,			, "HQV_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil,			, "HQV_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HKG", "BIXFxaSalarial"		, STR0082, "BIX",		, "HQV_FXASAL"}) 	//Dimensão Faixa Salarial
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX",		, "HQV_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJT", "BIXCategSalarial"		, STR0066, "SX5",		, "HQV_CATSAL"})	//Dimensão Categoria Salarial
	aAdd(aAuxDim,{"HJV", "BIXSindicato"			, STR0109, "RCE",		, "HQV_SINDIC"})	//Dimensão Sindicato
	aAdd(aAuxDim,{"HJU", "BIXTurno"				, STR0119, "SR6",		, "HQV_TURNO"})		//Dimensão Turno
	aAdd(aAuxDim,{"HJQ", "BIXMaoObra"			, STR0093, "BIX",		, "HQV_TIPMOB"})	//Dimensão Mão-de-Obra
	aAdd(aAuxDim,{"HJM", "BIXColaborador"		, STR0070, "SRA",		, "HQV_COLABR"})	//Dimensão Colaborador
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto"	, STR0121, Nil, .T.		, "HQV_PLCCST"}) 	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT",		, "HQV_CCUSTO"})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil,			, "HQV_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJN", "BIXInstituicao"		, STR0090, "RA0",		, "HQV_INSTIT"})	//Dimensão Instituição
	aAdd(aAuxDim,{"HJO", "BIXInstrutor"			, STR0091, "RA7",		, "HQV_INSTRU"})	//Dimensão Instrutor
	aAdd(aAuxDim,{"HJL", "BIXCurso"				, STR0074, "RA1",		, "HQV_CURSO"})		//Dimensão Curso
	aAdd(aAuxDim,{"HG6", "BIXTipoCurso"			, STR0114, "SQX",		, "HQV_TIPCUR"})	//Dimensão Tipo de Curso
	aAdd(aAuxDim,{"HJB", "BIXRegiao"			, STR0106, "SX5",		, "HQV_REGIAO"})	//Dimensão Região
	aAdd(aAuxDim,{"HKE", "BIXEstadoCivil"		, STR0079, "SX5",		, "HQV_ESTCIV"}) 	//Dimensão Estado Civil
	aAdd(aAuxDim,{"HK8", "BIXFxEtaria"			, STR0081, "BIX",		, "HQV_FXAETA"})	//Dimensão Faixa Etária
	aAdd(aAuxDim,{"HK9", "BIXGrauInstrucao"		, STR0086, "SX5",		, "HQV_GRAINS"})	//Dimensão Grau de Instrução
	aAdd(aAuxDim,{"HG5", "BIXNivelHierarquico"	, STR0099, Nil, .T.		, "HQV_NIVHIE"})	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,{"HKD", "BIXRelTrabalho"		, STR0107, "SX5",		, "HQV_RELTRB"})	//Dimensão Relação Trabalho
	aAdd(aAuxDim,{"HKH", "BIXFxTpCasa"			, STR0113, "BIX",		, "HQV_TPCASA"})	//Dimensão Tempo Casa
	aAdd(aAuxDim,{"HJP", "BIXCargo"				, STR0065, "SRJ",		, "HQV_CARGO"})		//Dimensão Cargo
	aAdd(aAuxDim,{"HKI", "BIXFxTpCargo"			, STR0112, "BIX",		, "HQV_TPCARG"})	//Dimensão Tempo Cargo
	aAdd(aAuxDim,{"HQO", "BIXLocalidade"		, STR0160, Nil, .T.		, "HQV_LOCALI"}) 	//Dimensão Localidade
	aAdd(aAuxDim,{"HQP", "BIXPlanLotacao"		, STR0161, Nil, .T.		, "HQV_PLOTAC"}) 	//Dimensão Plano Lotação
	aAdd(aAuxDim,{"HQT", "BIXULotacao"			, STR0162, Nil, .T.		, "HQV_ULOTAC"}) 	//Dimensão Unidade Lotação
	aAdd(aAuxDim,{"HQ0", "BIXSecao"				, STR0163, "SQB",		, "HQV_SECAO"}) 	//Dimensão Seção
	aAdd(aAuxDim,{"HQA", "BIXBolsaEstudo"		, STR0164, Nil, .T.		, "HQV_BOLSA"}) 	//Dimensão Bolsa de Estudo
	aAdd(aAuxDim,{"HQS", "BIXTpCustoTreinamento", STR0166, Nil, .T.		, "HQV_TIPCST"}) 	//Dimensão Tipo Custo Treinamento	
	aAdd(aAuxDim,{"HQR", "BIXMotTreinamento"	, STR0165, Nil, .T.		, "HQV_MOTTRE"}) 	//Dimensão Motivo Treinamento
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX",		, ""})				//Dimensão Período
	aAdd(aAuxArea,{"HQV" , "BIXTreTC"           , STR0057, Nil, .T., aAuxDim}) //Fato Treinamentos por Tipo de Custo
	
	aAuxDim := {}

	//Fato Reclamações Trabalhistas
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLF_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLF_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJM", "BIXColaborador"		, STR0070, "SRA"	,	, "HLF_COLREC"})	//Dimensão Colaborador	
	aAdd(aAuxDim,{"HK9", "BIXGrauInstrucao"	, STR0086, "SX5"	,	, "HLF_GRAINS"})	//Dimensão Grau de Instrução
	aAdd(aAuxDim,{"HG5", "BIXNivelHierarquico", STR0099, Nil	,.T.	, "HLF_NIVHIE"})	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,{"HJV", "BIXSindicato"		, STR0109, "RCE"	,	, "HLF_SINDIC"})	//Dimensão Sindicato 
	aAdd(aAuxDim,{"HKA", "BIXSituaColaborador", STR0110, "SX5"	,	, "HLF_SITCLB"}) 	//Dimensão Situação Colaborador	
	aAdd(aAuxDim,{"HKH", "BIXFxTpCasa"			, STR0113, "BIX"	,	, "HLF_TPCASA"})	//Dimensão Tempo Casa
	aAdd(aAuxDim,{"HKI", "BIXFxTpCargo"		, STR0112, "BIX"	,	, "HLF_TPCARG"})	//Dimensão Tempo Cargo
 	aAdd(aAuxDim,{"HQ0", "BIXSecao"				, STR0163, "SQB"	,	, "HLF_SECAO"	}) 	//Dimensão Seção	
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX",		, ""})	//Dimensão Período
	aAdd(aAuxArea,{"HLF" , "BIXReclamacoes"	, STR0055, "RE0", .F., aAuxDim}) //Fato Reclamações Trabalhistas	 

	aAuxDim := {}

	//Fato Recrutamento
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HLG_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HLG_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HLG_MOEDA"	})	//Dimensão Moeda	
	aAdd(aAuxDim,{"HJM", "BIXColaborador"		, STR0070, "SRA"	,	, "HLG_COLABR"}) 	//Dimensão Colaborador
	aAdd(aAuxDim,{"HK9", "BIXGrauInstrucao"	, STR0086, "SX5"	,	, "HLG_GRAINS"})	//Dimensão Grau de Instrução
	aAdd(aAuxDim,{"HG5", "BIXNivelHierarquico", STR0099, Nil	,.T.	, "HLG_NIVHIE"})	//Dimensão Nível Hierárquico
	aAdd(aAuxDim,{"HJV", "BIXSindicato"		, STR0109, "RCE"	,	, "HLG_SINDIC"})	//Dimensão Sindicato 
	aAdd(aAuxDim,{"HQ0", "BIXSecao"				, STR0163, "SQB"	,	, "HLG_SECAO"	})	//Dimensão Seção	
	aAdd(aAuxDim,{"HQE", "BIXStatusRequisicao", STR0168, "BIX"	,	, "HLG_STAREQ"})	//Dimensão Status Requisição	
	aAdd(aAuxDim,{"HQD", "BIXTipoRequisicao"	, STR0169, Nil	,.T.	, "HLG_TIPREQ"}) 	//Dimensão Tipo Requisição		
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX",		, ""})	//Dimensão Período
	aAdd(aAuxArea,{"HLG" , "BIXRecrutamento"  , STR0056, "SRA", .F., aAuxDim}) //Fato Recrutamento

	//Cria Área RH
	aArea := {BIXRetCodArea("RH"),aAuxArea, STR0180} //'RH'
	
Return aArea