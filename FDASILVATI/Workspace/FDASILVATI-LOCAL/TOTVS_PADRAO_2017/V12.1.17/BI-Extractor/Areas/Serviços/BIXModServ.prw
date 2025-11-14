#INCLUDE "BIXModelagem.ch" 
#INCLUDE "BIXDefs.ch"

Function BIXModServ()
	Local aAuxDim 	:= {}
	Local aAuxArea 	:= {}
	Local aArea		:= {}

  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HOR_EMPRES"})	//Dimensão Empresa  	
  	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HOR_ESTABL"})	//Dimensão Estabelecimento  	
 	aAdd(aAuxDim,{"HJ5", "BIXCentroCusto"		, STR0067, "CTT"	,	, "HOR_CCUSTO"})	//Dimensão Centro de Custo 
	aAdd(aAuxDim,{"HJU", "BIXTurno"				, STR0119, "SR6"	,	, "HOR_TURNO"	})	//Dimensão Turno   	
   	aAdd(aAuxDim,{"HJP", "BIXCargo"				, STR0065, "SRJ"	,	, "HOR_CARGO"	})	//Dimensão Cargo  
  	aAdd(aAuxDim,{"HOH", "BIXAtendente"		, STR0228, "AA1"	,	, "HOR_ATENDE"})	//Dimensão Atendente
   	aAdd(aAuxDim,{"HOM", "BIXSitAtendente"		, STR0233, "BIX"	,	, "HOR_SITATE"})	//Dimensão Situação do Atendente  
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período 
	aAdd(aAuxArea,{"HOR" , "BIXAlocacao" 		, STR0237, "AA1", Nil, aAuxDim}) //Fato Alocação de Atendente      
	
	aAuxDim 	:= {}	
	
  	aAdd(aAuxDim,{"HJ4", "BIXEmpresa"			, STR0076, Nil	,	, "HOQ_EMPRES"})	//Dimensão Empresa  	
  	aAdd(aAuxDim,{"HKK", "BIXEstabelecimento"	, STR0078, Nil	,	, "HOQ_ESTABL"})	//Dimensão Estabelecimento  
  	aAdd(aAuxDim,{"HOI", "BIXPosto"				, STR0229, "ABS"	,	, "HOQ_POSTO"	})	//Dimensão Posto
   	aAdd(aAuxDim,{"HOJ", "BIXContrato"			, STR0230, "CN9"	,	, "HOQ_CONTRA"})	//Dimensão Contrato
	aAdd(aAuxDim,{"HOL", "BIXSituContato"		, STR0232, "BIX"	,	, "HOQ_SITCON"})	//Dimensão Situação do Contrato
	aAdd(aAuxDim,{"HON", "BIXTpContrato"		, STR0234, "CN1"	,	, "HOQ_TPCONT"})	//Dimensão Tipo Contrato
	aAdd(aAuxDim,{"HOO", "BIXSttPosto"			, STR0235, "BIX"	,	, "HOQ_STTPOS"})	//Dimensão Status do Posto
	aAdd(aAuxDim,{"HOP", "BIXTpRecurso"		, STR0236, "BIX"	,	, "HOQ_TIPREC"})	//Dimensão Tipo de Recurso da Prestação de Serviço	
  	aAdd(aAuxDim,{"HJ6" , "BIXMoeda"			, STR0095, "BIX"	,	, "HOQ_MOEDA"	})	//Dimensão Moeda
	aAdd(aAuxDim,{"HJ7", "BIXCliente"			, STR0069, "SA1"	,	, "HOQ_CLIENT"})	//Dimensão Cliente   	
   	aAdd(aAuxDim,{"HJ8", "BIXItem"				, STR0092, "SB1"	,	, "HOQ_ITEM"	})	//Dimensão Item  
  	aAdd(aAuxDim,{"HHW", "BIXUnMedItem"		, STR0203, "SAH"	,	, "HOQ_UNITEM"})	//Dimensão Unidade de Medida do Item
   	aAdd(aAuxDim,{"HJU", "BIXTurno"				, STR0119, "SR6"	,	, "HOQ_TURNO"	})	//Dimensão Turno
   	aAdd(aAuxDim,{"HJP", "BIXCargo"				, STR0065, "SRJ"	,	, "HOQ_CARGO"	})	//Dimensão Cargo
   	aAdd(aAuxDim,{"HK2", "BIXPeriodo"			, STR0101, "BIX"	,	, ""			})	//Dimensão Período 
	aAdd(aAuxArea,{"HOQ" , "BIXCumpriContrato", STR0239, "CN9", Nil, aAuxDim}) //Fato Cumprimento de Contrato de Alocação de Recurso
	
	//Cria Área Serviços
	aArea := { BIXRetCodArea("SERV"), aAuxArea, STR0238 }  //"Serviços"   
	
Return aArea    
