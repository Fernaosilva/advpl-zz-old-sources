#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModPCO()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}

	//Fato Lançamentos Operacionais
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HHJ_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HHJ_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HHJ_CCUSTO"}) 	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HG8", "BIXClasseVl"			, STR0132, "CTH"	,	, "HHJ_CLVL"	}) 	//Dimensão Classe de Valor
	aAdd(aAuxDim,{"HHM", "BIXClssOrcam"		, STR0172, "AK6"	,	, "HHJ_CLORCT"}) 	//Dimensão Classe Orçamentária 
	aAdd(aAuxDim,{"HHL", "BIXCtoOrcam"			, STR0170, "AK5"	,	, "HHJ_CTORCT"}) 	//Dimensão Conta Orçamentária 
	aAdd(aAuxDim,{"HHO", "BIXEnt05"				, STR0174, "CV0"	,	, "HHJ_ENOR05"}) 	//Dimensão Entidade Orçamentária 05 
	aAdd(aAuxDim,{"HHP", "BIXEnt06"				, STR0175, "CV0"	,	, "HHJ_ENOR06"}) 	//Dimensão Entidade Orçamentária 06 
	aAdd(aAuxDim,{"HHQ", "BIXEnt07"				, STR0176, "CV0"	,	, "HHJ_ENOR07"}) 	//Dimensão Entidade Orçamentária 07 
	aAdd(aAuxDim,{"HHR", "BIXEnt08"				, STR0177, "CV0"	,	, "HHJ_ENOR08"}) 	//Dimensão Entidade Orçamentária 08 
	aAdd(aAuxDim,{"HHS", "BIXEnt09"				, STR0178, "CV0"	,	, "HHJ_ENOR09"}) 	//Dimensão Entidade Orçamentária 09 
	aAdd(aAuxDim,{"HG9", "BIXItemCont"			, STR0131, "CTD"	,	, "HHJ_ITMCTB"}) 	//Dimensão Item Contábil
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HHJ_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HHN", "BIXOperOrcam"		, STR0171, "AKF"	,	, "HHJ_OPORCT"}) 	//Dimensão Operação Orçamentária
	aAdd(aAuxDim,{"HHT", "BIXTpSaldo"			, STR0173, "AL2"	,	, "HHJ_TPSALD"}) 	//Dimensão Tipo de Saldo      
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil	,	, "HHJ_UNDNEG"})	//Dimensão Unidade de Negócio  
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período
	aAdd(aAuxArea,{"HHJ" , "BIXLctOper"       , STR0063, "AKD", Nil, aAuxDim}) //Fato Lançamentos Operacionais  
		
	aAuxDim := {}
	
	//Fato Visão Gerencial
	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HHK_EMPRES"})	//Dimensão Empresa
	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HHK_ESTABL"})	//Dimensão Estabelecimento
	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HHK_CCUSTO"}) 	//Dimensão Centro de Custo
	aAdd(aAuxDim,{"HG8", "BIXClasseVl"			, STR0132, "CTH"	,	, "HHK_CLVL"	}) 	//Dimensão Classe de Valor
	aAdd(aAuxDim,{"HHM", "BIXClssOrcam"			, STR0172, "AK6"	,	, "HHK_CLORCT"}) 	//Dimensão Classe Orçamentária 
	aAdd(aAuxDim,{"HHL", "BIXCtoOrcam"			, STR0170, "AK5"	,	, "HHK_CTORCT"}) 	//Dimensão Conta Orçamentária    
	aAdd(aAuxDim,{"HHO", "BIXEnt05"				, STR0174, "CV0"	,	, "HHK_ENOR05"}) 	//Dimensão Entidade Orçamentária 05 
	aAdd(aAuxDim,{"HHP", "BIXEnt06"				, STR0175, "CV0"	,	, "HHK_ENOR06"}) 	//Dimensão Entidade Orçamentária 06 
	aAdd(aAuxDim,{"HHQ", "BIXEnt07"				, STR0176, "CV0"	,	, "HHK_ENOR07"}) 	//Dimensão Entidade Orçamentária 07 
	aAdd(aAuxDim,{"HHR", "BIXEnt08"				, STR0177, "CV0"	,	, "HHK_ENOR08"}) 	//Dimensão Entidade Orçamentária 08 
	aAdd(aAuxDim,{"HHS", "BIXEnt09"				, STR0178, "CV0"	,	, "HHK_ENOR09"}) 	//Dimensão Entidade Orçamentária 09 
	aAdd(aAuxDim,{"HG9", "BIXItemCont"			, STR0131, "CTD"	,	, "HHK_ITMCTB"}) 	//Dimensão Item Contábil
	aAdd(aAuxDim,{"HJ6", "BIXMoeda"				, STR0095, "BIX"	,	, "HHK_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HHN", "BIXOperOrcam"			, STR0171, "AKF"	,	, "HHK_OPORCT"}) 	//Dimensão Operação Orçamentária
	aAdd(aAuxDim,{"HHT", "BIXTpSaldo"			, STR0173, "AL2"	,	, "HHK_TPSALD"}) 	//Dimensão Tipo de Saldo      
	aAdd(aAuxDim,{"HJ1", "BIXUnidadeNegocio"	, STR0120, Nil		,	, "HHK_UNDNEG"})	//Dimensão Unidade de Negócio  
	aAdd(aAuxDim,{"HHU", "BIXVisaoGer"			, STR0064, "AKO"	,	, "HHK_CTGER"})		//Dimensão Unidade de Negócio  
	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período  
	aAdd(aAuxArea,{"HHK" , "BIXPCOVisao"      , STR0064, "AKP", Nil , aAuxDim}) //Fato Visão Gerencial      
	
	//Cria Área PCO
	aArea := {BIXRetCodArea("PCO"),aAuxArea, STR0186 } //PCO   

Return aArea    
