#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModCtrl()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}
	
	//Fato Contabilidade
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})		//Dimensão Período
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HL9_CCUSTO"})		//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HL9_MOEDA"})		//Dimensão Moeda
	aAdd(aAuxDim,{"HJE", "BIXCont"				, STR0073, "CT1"	,		, "HL9_CNTCTB"})		//Dimensão Conta Contábil
	aAdd(aAuxDim,{"HK5", "BIXPlanoContas"		, STR0103, Nil	, .T.	, "HL9_PLCONT"})	//Dimensão Plano de Contas
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,		, "HL9_ESTABL"})		//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,		, "HL9_UNDNEG"})		//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,		, "HL9_EMPRES"})		//Dimensão Empresa
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto", STR0121, Nil	, .T.	, "HL9_PLCCST"}) 	//Dimensão Plano Centro Custo
	aAdd(aAuxDim,{"HQ8", "BIXUnOrganizacional", STR0130, Nil	,		, "HL9_UNIORG"}) 		//Dimensão Unidade Organizacional
	aAdd(aAuxDim,{"HQ9", "BIXProjeto"			, STR0129, Nil	, .T.	, "HL9_PROJET"}) 	//Dimensão Projeto
	aAdd(aAuxDim,{"HG8", "BIXClasseVl"			, STR0132, "CTH"	,		, "HL9_CLVL"}) 		//Dimensão Classe Valor
	aAdd(aAuxDim,{"HG9", "BIXItemCont"			, STR0131, "CTD"	,		, "HL9_ITMCTB"}) 		//Dimensão Item Contábil
	aAdd(aAuxDim,{"HGY", "BIXCenContabil"		, STR0133, Nil	, .T.	, "HL9_CNARIO"}) 	//Dimensão Cenário Contábil					
	aAdd(aAuxArea,{"HL9" , "BIXContab"          , STR0010, "CQ6", Nil, aAuxDim}) //Fato Contabilidade

	aAuxDim := {}

	//Fato Orçamento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,		, "HLC_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HK5" , "BIXPlanoContas"		, STR0103, Nil	, .T.	, "HLC_PLCONT"})	//Dimensão Plano de Contas
	aAdd(aAuxDim,{"HJE" , "BIXCont"				, STR0073, "CT1"	,		, "HLC_CNTCTB"})	//Dimensão Conta Contábil
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,		, "HLC_CCUSTO"})	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,		, "HLC_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,		, "HLC_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,		, "HLC_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKF", "BIXPlanoCentroCusto", STR0121, Nil	, .T.	, "HLC_PLCCST"})	//Dimensão Plano Centro Custo	
	aAdd(aAuxDim,{"HGZ", "BIXCenOrcam"			, STR0134, Nil	, .T.	, "HLC_CNARIO"})	//Dimensão Cenário Orçamentário
	aAdd(aAuxDim,{"HQ1", "BIXUnOrcam"			, STR0135, Nil	, .T.	, "HLC_UNORCA"})	//Dimensão Unidade Orçamentária
	aAdd(aAuxDim,{"HQ6", "BIXSequenciaOrcam"	, STR0136, Nil	, .T.	, "HLC_SQORCA"})	//Dimensão Sequência Orçamento
	aAdd(aAuxDim,{"HQ7", "BIXVersaoOrcam"		, STR0137, Nil	, .T.	, "HLC_VSORCA"})	//Dimensão Versão Orçamento
	aAdd(aAuxDim,{"HG8", "BIXClasseVl"			, STR0132, "CTH"	,		, "HLC_CLVL"})	//Dimensão Classe Valor
	aAdd(aAuxDim,{"HG9", "BIXItemCont"			, STR0131, "CTD"	,		, "HLC_ITMCTB"})	//Dimensão Item Contábil
	aAdd(aAuxDim,{"HQ8", "BIXUnOrganizacional", STR0130, Nil	,		, "HLC_UNIORG"})	//Dimensão Unidade Organizacional
	aAdd(aAuxDim,{"HQ9", "BIXProjeto"			, STR0129, Nil	, .T.	, "HLC_PROJET"})	//Dimensão Projeto
	aAdd(aAuxDim,{"HGY", "BIXCenContabil"		, STR0133, Nil	, .T.	, "HLC_CNORCA"})	//Dimensão Cenário Contábil
	aAdd(aAuxArea,{"HLC" , "BIXOrcam"           , STR0012, "CQ6", Nil, aAuxDim}) //Fato Orçamento

	aAuxDim := {}

	//Fato Indicadores Gerenciais
	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,		, "HLA_MOEDA"})	//Dimensão Moeda
	aAdd(aAuxDim,{"HK5" , "BIXPlanoContas"		, STR0103, Nil	, .T.	, "HLA_PLCONT"})	//Dimensão Plano de Contas
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,		, ""})	//Dimensão Período
	aAdd(aAuxDim,{"HKK" , "BIXEstabelecimento", STR0078, Nil	,		, "HLA_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,		, "HLA_UNDNEG"})	//Dimensão Unidade de Negócio
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,		, "HLA_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HQ8", "BIXUnOrganizacional", STR0130, Nil	,		, "HLA_UNIORG"})	//Dimensão Unidade Organizacional
	aAdd(aAuxDim,{"HGY", "BIXCenContabil"		, STR0133, Nil	, .T.	, "HLA_CNARIO"})	//Dimensão Cenário Contábil					
	aAdd(aAuxDim,{"HQ9", "BIXProjeto"			, STR0129, Nil	, .T.	, "HLA_PROJET"})	//Dimensão Projeto
	aAdd(aAuxArea,{"HLA" , "BIXIndGerencial"  , STR0011, "CQ6", Nil, aAuxDim}) //Fato Indicadores Gerenciais

	//Cria Área Controladoria
	aArea := {BIXRetCodArea("CTRL"),aAuxArea, STR0184} //"Controladoria"
	
Return aArea    
