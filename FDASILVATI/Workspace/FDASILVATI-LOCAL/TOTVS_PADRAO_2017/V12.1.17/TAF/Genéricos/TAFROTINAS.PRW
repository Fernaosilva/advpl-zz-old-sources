#INCLUDE "PROTHEUS.CH"

//--------------------------------------------------------------------
/*/{Protheus.doc} TAFRotinas
Rotina contendo array com as definições de estruturas do TAF.

@Param		cScan	->	Resultado do array de rotinas TAF a ser buscado
			nScan	->	Posição do array de rotinas TAF a ser buscado
			lAll	->	Indica que deve ser retornado todo o array
			nOwner	->	Grupo de array ao qual será buscado a informação
							0-Todos
			 				1-Fiscal
			 				2-eSocial
			 				3-ECF
			 				4-Autocontidas

@Author	Felipe C. Seolin
@Since		16/04/2015

@Obs		16/06/2015 - Evandro do Santos - Realizado alteração da rotina
			dividindo o array aRotinas em 4 arrays, possibilitando a busca
			de acordo com o escopo ( Fiscal/eSocial/ECF/Autocontidas )
			utilizando o parâmetro nOwner

@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFRotinas( cScan, nScan, lAll, nOwner )

Local nPos			as numeric
Local nTamRot		as numeric
Local nTamFis		as numeric
Local nTamEcf		as numeric
Local nTameSc		as numeric
Local nTamGen		as numeric
Local nTamReinf 	as Numeric
Local nTamAut		as numeric
Local aRotinas		as array
Local aTafReinf		as array
Local aTafFis		as array
Local aTafEcf		as array
Local aTafeSc		as array
Local aTafGen		as array
Local aAutoCon		as array
Local aRet			as array

Default cScan		:=	""
Default nScan		:=	0
Default lAll		:= .T.
Default nOwner	:=	0

nTamReinf 	:=	0
nPos		:=	0
nTamRot	:=	0
nTamFis	:=	0
nTamEcf	:=	0
nTameSc	:=	0
nTamGen	:=	0
nTamAut	:=	0
aRotinas	:=	{}
aTafFis	:=	{}
aTafEcf	:=	{}
aTafeSc	:=	{}
aTafGen	:=	{}
aAutoCon	:=	{}
aRet		:=	{}
aTafReinf	:=	{}

/*
+-------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| aRotinas[x][01] - Nome da Rotina																																	|
| aRotinas[x][02] - Função de Validação																											                    |
| aRotinas[x][03] - Nome da Tabela																																	|
| aRotinas[x][04] - Layout Totvs																																	|
| aRotinas[x][05] - Owner da Tabela																																    |
| aRotinas[x][06] - Campo de período																																|
| aRotinas[x][07] - Função de integração																															|
| aRotinas[x][08] - Função de geração XML																															|
| aRotinas[x][09] - Tag do Evento eSocial																															|
| aRotinas[x][10] - Índice chave da aplicação (Filial + Código + Ativo)																								|
| aRotinas[x][11] - Id do Trabalhador (e-Social)																													|
| aRotinas[x][12] - Tipo do Evento (C-Carga Inicial,M-Mensal,E-Eventual,T-Totalizador)																				|
| aRotinas[x][13] - Índice chave do protocolo(recibo) (Filial + PROTUL + ATIVO)																						|
| aRotinas[x][14] - Campo de descrição do evento no monitor do e-Social. Deve ser um campo que identifique o registro ex: Nome do trabalhador, Desc. Rubrica etc..  |
| aRotinas[x][15] - Eventos Periodicos/Não Periodicos que não tem relação com o trabalhador. Marcar com S.                                                          |
| aRotinas[x][16] - Função de Apuração do evento.                                                                                                                   |
+-------------------------------------------------------------------------------------------------------------------------------------------------------------------+
*/

aTafFis := {	{ "TAFA050", "TAF050Vld", "C1E", "T001"  , "1", "" },;
				{ "TAFA051", "TAF051Vld", "C1G", "T001AB", "1", "" },;
				{ "TAFA026", "TAF026Vld", "C0Q", "T001AC", "1", "" },;
				{ "TAFA031", "TAF031Vld", "C0W", "T001AD", "1", ""  },;
				{ "TAFA027", "TAF027Vld", "C0R", "T001AE", "1", "C0R_PERIOD"  },;
				{ "TAFA109", "TAF109Vld", "C6Y", "T001AG", "1", ""  },;
				{ "TAFA159", "TAF159Vld", "C6O", "T001AH", "1", "C6O_PERIOD" },;
				{ "TAFA049", "TAF049Vld", "C1Z", "T001AI", "1", ""  },;
				{ "TAFA187", "TAF187Vld", "C6D", "T001AJ", "1", ""  },;
				{ "TAFA079", "TAF079Vld", "C3Q", "T001AK", "1", ""  },;
				{ "TAFA180", "TAF180Vld", "C3R", "T001AL", "1", ""  },;
				{ "TAFA052", "TAF052Vld", "C2J", "T002"  , "1", ""  },; //Também faz parte do escopo 3, mas por questão de índice do ID, deve ficar como escopo 1
				{ "TAFA053", "TAF053Vld", "C1H", "T003"  , "1", ""  },;
				{ "TAFA054", "TAF054Vld", "C2K", "T004"  , "1", ""  },;
				{ "TAFA055", "TAF055Vld", "C1J", "T005"  , "1", ""  },;
				{ "TAFA056", "TAF056Vld", "C1K", "T006"  , "1", ""  },;
				{ "TAFA057", "TAF057Vld", "C1L", "T007"  , "1", ""  },;
				{ "TAFA058", "TAF058Vld", "C2L", "T008"  , "1", ""  },;
				{ "TAFA059", "TAF059Vld", "C1N", "T009"  , "1", ""  },;
				{ "TAFA060", "TAF060Vld", "C1O", "T010"  , "1", ""  },; //Também faz parte do escopo 3, mas por questão de índice do ID, deve ficar como escopo 1
				{ "TAFA061", "TAF061Vld", "C1P", "T011"  , "1", ""  },;
				{ "TAFA029", "TAF029Vld", "C0T", "T012"  , "1", ""  },;
				{ "TAFA062", "TAF062Vld", "C20", "T013"  , "1", "C20_DTES"  },;
				{ "TAFA063", "TAF063Vld", "C2S", "T020"  , "1", "C2S_DTINI" },;
				{ "TAFA188", "TAF188Vld", "C3J", "T021"  , "1", "C3J_DTINI" },;
				{ "TAFA064", "TAF064Vld", "C2N", "T022"  , "1", "" },;
				{ "TAFA065", "TAF065Vld", "C49", "T023"  , "1", "C49_PERIOD" },;
				{ "TAFA066", "TAF066Vld", "C46", "T024"  , "1", "C46_PERIOD" },;
				{ "TAFA067", "TAF067Vld", "C3B", "T030"  , "1", "C3B_DTOPER" },;
				{ "TAFA068", "TAF068Vld", "C4I", "T031"  , "1", "C4I_PERIOD" },;
				{ "TAFA069", "TAF069Vld", "C4L", "T032"  , "1", "C4L_PERIOD" },;
				{ "TAFA070", "TAF070Vld", "C40", "T033"  , "1", "C40_DTO"    },;
				{ "TAFA071", "TAF071Vld", "C5I", "T034"  , "1", "C5I_DTRETE" },;
				{ "TAFA072", "TAF072Vld", "C4Q", "T035"  , "1", "C4Q_PERIOD" },;
				{ "TAFA073", "TAF073Vld", "C4B", "T036"  , "1", "C4B_DTEVEN" },;
				{ "TAFA074", "TAF074Vld", "C6M", "T037"  , "1", "C6M_PERIOD" },;
				{ "TAFA075", "TAF075Vld", "C4R", "T050"  , "1", "C4R_DTINI"  },;
				{ "TAFA076", "TAF076Vld", "C4E", "T060"  , "1", "C4E_DTMOV"  },;
				{ "TAFA077", "TAF077Vld", "C5E", "T061"  , "1", "C5E_PERIOD" },;
				{ "TAFA078", "TAF078Vld", "C58", "T062"  , "1", "C58_PERIOD" },;
				{ "TAFA081", "TAF081Vld", "C5F", "T065"  , "1", "C5F_PERIOD" },;
				{ "TAFA082", "TAF082Vld", "C4F", "T066"  , "1", "" },;
				{ "TAFA083", "TAF083Vld", "C50", "T067"  , "1", "C50_PERIOD" },;
				{ "TAFA084", "TAF084Vld", "C5J", "T068"  , "1", "C5J_PERMOV" },;
				{ "TAFA085", "TAF085Vld", "C4N", "T069"  , "1", "" },;
				{ "TAFA086", "TAF086Vld", "C55", "T070"  , "1", "" },;
				{ "TAFA087", "TAF087Vld", "C5Z", "T071"  , "1", "C5Z_PERIOD" },;
				{ "TAFA088", "TAF088Vld", "C4X", "T072"  , "1", "C4X_PERIOD" },;
				{ "TAFA089", "TAF089Vld", "C59", "T073"  , "1", "C59_PERIOD" },;
				{ "TAFA090", ""         , "C6A", ""      , "1", "" },;
				{ "TAFA091", "TAF091Vld", "C53", "T075"  , "1", "C53_PERIOD" },;
				{ "TAFA092", "TAF092Vld", "C5H", "T076"  , "1", "C5H_PERIOD" },;
				{ "TAFA093", "TAF093Vld", "C6F", "T078"  , "1", "" },;
				{ "TAFA094", "TAF094Vld", "C5A", "T079"  , "1", "C5A_DTINV"  },;
				{ "TAFA095", "TAF095Vld", "C5Q", "T080"  , "1", "" },;
				{ "TAFA096", "TAF096Vld", "C6N", "T081"  , "1", "C6N_PERIOD" },;
				{ "TAFA097", "TAF097Vld", "C5M", "T082"  , "1", "C5M_DTINI"  },;
				{ "TAFA098", "TAF098Vld", "C81", "T083"  , "1", "C81_DTMOV"  },;
				{ "TAFA209", "TAF209Vld", "C82", "T084"  , "1", "C82_PERIOD" },;
				{ "TAFA210", "TAF210Vld", "C85", "T085"  , "1", "C85_PERIOD" },;
				{ "TAFA307", "TAF307Vld", "CA2", "T086"  , "1", "CA2_PERIOD" },;
				{ "TAFA200", "TAF200Vld", "C7H", "T900"  , "1", "C7H_DTMOVI" },;
				{ "TAFA201", "TAF201Vld", "C7I", "T901"  , "1", "C7I_DTMOV"  },;
				{ "TAFA202", "TAF202Vld", "C7M", "T902"  , "1", "C7M_DTMOV"  },;
				{ "TAFA203", "TAF203Vld", "C7P", "T903"  , "1", "C7P_DTMOV"  },;
				{ "TAFA204", "TAF204Vld", "C7U", "T904"  , "1", "C7U_DTMOV"  },;
				{ "TAFA205", "TAF205Vld", "C7Z", "T905"  , "1", "C7Z_DTMOV"  },;
				{ "TAFA206", "TAF206Vld", "C71", "T906"  , "1", "C71_DTMOV"  },;
				{ "TAFA207", "TAF207Vld", "C73", "T907"  , "1", "C73_DTMOV"  },;
				{ "TAFA208", "TAF208Vld", "C77", "T908"  , "1", "" },;
				{ "TAFA397", "TAF397Vld", "T18", "T045"  , "1", "" },;
				{ "TAFA399", "TAF399Vld", "T32", "T150"  , "1", "" },;
				{ "TAFA398", "TAF398Vld", "T30", "T151"  , "1", "" },;
				{ "TAFA400", "TAF400Vld", "T39", "T152"  , "1", "" },;
				{ "TAFA450", "TAF450Vld", "CWY", "T052"  , "1", "CWY_MESREF" },;
				{ "TAFA472", "TAF472Vld", "T6L", "T133"  , "1", "T6L_DTLANC" },;
				{ "TAFA446", "TAF446Vld", "LEF", "T051"  , "1", "LEF_DTINI" },;
				{ "TAFA456", "TAF456Vld", "T56", "T131"  , "1", "" },;
				{ "TAFA452", "TAF452Vld", "LEZ", "T046"  , "1", "LEZ_DTINI" },;
				{ "TAFA320", ""         , "CEL", ""      , "2", ""}}

aTafeSc := { 	{ "TAFA050", "TAF050vld", "C1E", "S-1000"	, "2", "C1E_DTINI"	, "TAF050Grv"	, "TAF050Xml"	, "evtInfoEmpregador"	, 9	,""				 ,"C",   ,"C1E_FILTAF"		,""},;
				{ "TAFA253", "TAF253Vld", "C92", "S-1005"	, "2", "C92_DTINI"	, "TAF253Grv"	, "TAF253Xml"	, "evtTabEstab"			, 7	,""				 ,"C",   ,"C92_NRINSC"		,""},;
				{ "TAFA232", "TAF232Vld", "C8R", "S-1010"	, "2", "C8R_DTINI"	, "TAF232Grv"	, "TAF232Xml"	, "evtTabRubrica"			, 9	,""				 ,"C",   ,"C8R_DESRUB"		,""},;
				{ "TAFA246", "TAF246Vld", "C99", "S-1020"	, "2", "C99_DTINI"	, "TAF246Grv"	, "TAF246Xml"	, "evtTabLotacao"			, 6	,""				 ,"C",   ,"C99_DESCRI"		,""},;
				{ "TAFA235", "TAF235Vld", "C8V", "S-1030"	, "2", "C8V_DTINI"	, "TAF235Grv"	, "TAF235Xml"	, "evtTabCargo"			, 6	,""				 ,"C",   ,"C8V_DESCRI"		,""},;
				{ "TAFA467", "TAF467Vld", "T5K", "S-1035"	, "2", "T5K_DTINI"	, "TAF467Grv"	, "TAF467Xml"	, "evtTabCarreira"		, 6,""				 ,"C",   ,"T5K_DESCRI"		,""},;
				{ "TAFA236", "TAF236Vld", "C8X", "S-1040"	, "2", "C8X_DTINI"	, "TAF236Grv"	, "TAF236Xml"	, "evtTabFuncao"			, 5	,""				 ,"C",   ,"C8X_DESCRI"		,""},;
				{ "TAFA238", "TAF238Vld", "C90", "S-1050"	, "2", "C90_DTINI"	, "TAF238Grv"	, "TAF238Xml"	, "evtTabHorTur"			, 5	,""				 ,"C",   ,"C90_DESCRI"		,""},;
				{ "TAFA389", "TAF389Vld", "T04", "S-1060"	, "2", "T04_DTINI"	, "TAF389Grv"	, "TAF389Xml"	, "evtTabAmbiente"		, 5	,""				 ,"C",   ,""		  			,""},; //T04_DESCRI
				{ "TAFA051", "TAF051Vld", "C1G", "S-1070"	, "2", "C1G_DTINI"	, "TAF051Grv"	, "TAF051Xml"	, "evtTabProcesso"		,10	,""				 ,"C",   ,"C1G_NUMPRO"		,""},;
				{ "TAFA248", "TAF248Vld", "C8W", "S-1080"	, "2", "C8W_DTINI"	, "TAF248Grv"	, "TAF248Xml"	, "evtTabOperPort"		, 5	,""				 ,"C",   ,"C8W_CNPJOP"		,""},;
				{ "TAFA250", "TAF250Vld", "C91", "S-1200"	, "2", "C91_PERAPU" 	, "TAF250Grv"	, "TAF250Xml" , "evtRemun"				, 2	,"C91_TRABAL"	 ,"M", 5 ,"C91_TRABAL"		,""},;
				{ "TAFA413", "TAF413Vld", "C91", "S-1202"	, "2", "C91_PERAPU" 	, "TAF413Grv"	, "TAF413Xml"	, "evtRmnRPPS"			, 2 ,"C91_TRABAL"	 ,"M", 5 ,"C91_TRABAL"		,""},;
				{ "TAFA470", "TAF470Vld", "T62", "S-1207"	, "2", "T62_PERAPU" 	, "TAF470Grv"	, "TAF470Xml"	, "evtBenPrRP"			, 2 ,"T62_CPF" 	 ,"M", 4 ,"T62_CPF"	  		,"S"},;
				{ "TAFA407", "TAF407Vld", "T3P", "S-1210"	, "2", "T3P_PERAPU" 	, "TAF407Grv"	, "TAF407Xml"	, "evtPgtos"				, 4	,"T3P_BENEFI"	 ,"M", 3 ,"T3P_BENEFI"		,""},;
				{ "TAFA272", "TAF272Vld", "CMR", "S-1250"	, "2", "CMR_PERAPU" 	, "TAF272Grv" , "TAF272Xml"	, "evtAqProd"				, 3	,""				 ,"M", 4 ,""		  			,"S"},;	
				{ "TAFA414", "TAF414Vld", "T1M", "S-1260"	, "2", "T1M_PERAPU" 	, "TAF414Grv"	, "TAF414Xml"	, "evtComProd"			, 2	,""		 		 ,"M", 3 ,"T1M_NRINSC"		,"S"},;
				{ "TAFA408", "TAF408Vld", "T2A", "S-1270"	, "2", "T2A_PERAPU" 	, "TAF408Grv"	, "TAF408Xml"	, "evtContratAvNP"		, 2	,""				 ,"M", 3 ,"T2A_EVENTO"		,"S"},;	
				{ "TAFA410", "TAF410Vld", "T3V", "S-1280"	, "2", "T3V_PERAPU" 	, "TAF410Grv"	, "TAF410Xml"	, "evtInfoComplPer"	  	, 3	,""				 ,"M", 2 ,"T3V_PRCONT"		,"S"},;
				{ "TAFA477", "TAF477Vld", "T72", "S-1295"	, "2", "T72_PERAPU" 	, "TAF477Grv"	, "TAF477Xml"	, "evtTotConting"			, 2	,""	 			 ,"M", 3 ,"T72_NOME"	  		,"S"},;
				{ "TAFA416", "TAF416Vld", "T1S", "S-1298"	, "2", "T1S_PERAPU" 	, "TAF416Grv"	, "TAF416Xml"	, "evtReabreEvPer"		, 2	,""				 ,"M", 3 ,"T1S_PROTUL"		,"S"},;
				{ "TAFA303", "TAF303Vld", "CUO", "S-1299"	, "2", "CUO_PERAPU" 	, "TAF303Grv"	, "TAF303Xml"	, "evtFechaEvPer"			, 5	,""			 	 ,"M",   ,"CUO_REMUN"		,"S"},;
				{ "TAFA412", "TAF412Vld", "T3Z", "S-1300"	, "2", "T3Z_PERAPU" 	, "TAF412Grv"	, "TAF412Xml"	, "evtContrSindPatr"		, 4	,""		 		 ,"M", 3 ,""		  			,"S"},;
				{ "TAFA403", "TAF403Vld", "T3A", "S-2190"	, "2", "T3A_DTADMI" 	, "TAF403Grv"	, "TAF403Xml"	, "evtAdmPrelim"			, 3	,""				 ,"E", 4 ,"T3A_CPF"   		,"S"},;
				{ "TAFA278", "TAF278Vld", "C9V", "S-2200"	, "2", "" 		   		, "TAF278Grv"	, "TAF278Xml" , "evtAdmissao"			,10	,"C9V_ID"		 ,"E", 8 ,"C9V_NOME"  		,""},;
				{ "TAFA275", "TAF275Vld", "T1U", "S-2205"	, "2", "T1U_DTALT" 	, "TAF275Grv"	, "TAF275Xml" , "evtAltCadastral"		, 4	,"T1U_ID"		 ,"E", 5 ,"T1U_NOME"  		,""},;
				{ "TAFA276", "TAF276Vld", "T1V", "S-2206"	, "2", "T1V_DTALT" 	, "TAF276Grv"	, "TAF276Xml" , "evtAltContratual"		, 3	,"T1V_ID"		 ,"E", 5 ,"T1V_NOME"  		,""},;
				{ "TAFA257", "TAF257Vld", "CM0", "S-2210"	, "2", "CM0_DTACID" 	, "TAF257Grv"	, "TAF257Xml"	, "evtCAT"					, 4	,"CM0_TRABAL"	 ,"E", 6 ,""		  			,""},;
				{ "TAFA258", "TAF258Vld", "C8B", "S-2220"	, "2", "C8B_DTASO"  	, "TAF258Grv"	, "TAF258Xml"	, "evtMonit"				, 2 ,"C8B_FUNC"	 ,"E", 4 ,""		  			,""},;
				{ "TAFA261", "TAF261Vld", "CM6", "S-2230"	, "2", "" 				, "TAF261Grv"	, "TAF261Xml" , "evtAfastTemp"			, 6	,"CM6_FUNC"	 ,"E", 4 ,"CM6_FUNC"  		,""},;
				{ "TAFA264", "TAF264Vld", "CM9", "S-2240"	, "2", "CM9_DTINI"	, "TAF264Grv"	, "TAF264Xml"	, "evtExpRisco"			, 3	,"CM9_FUNC"	 ,"E", 4 ,""		  			,""},;
				{ "TAFA404", "TAF404Vld", "T3B", "S-2241"	, "2", "T3B_DTINI"	, "TAF404Grv"	, "TAF404Xml"	, "evtInsApo"				, 2	,"T3B_IDTRAB"	 ,"E", 4 ,"T3B_IDTRAB"		,""},;
				{ "TAFA263", "TAF263Vld", "CM8", "S-2250"	, "2", "CM8_DTAVIS" 	, "TAF263Grv"	, "TAF263Xml" , "evtAvPrevio"			, 2	,"CM8_TRABAL"	 ,"E", 5 ,"CM8_TRABAL"		,""},;
				{ "TAFA267", "TAF267Vld", "CMF", "S-2298"	, "2", "CMF_DTEFEI" 	, "TAF267Grv"	, "TAF267Xml"	, "evtReintegr"			, 5 ,"CMF_FUNC"	 ,"E", 4 ,""		  			,""},;
				{ "TAFA266", "TAF266Vld", "CMD", "S-2299"	, "2", "CMD_DTDESL" 	, "TAF266Grv"	, "TAF266Xml"	, "evtDeslig"				, 5	,"CMD_FUNC"	 ,"E", 4 ,""		  			,""},;
				{ "TAFA279", "TAF279Vld", "C9V", "S-2300"	, "2", "" 		   		, "TAF279Grv"	, "TAF279Xml"	, "evtTSVInicio"			, 17,"C9V_ID"	 	 ,"E", 8 ,"C9V_NOME"  		,""},;
				{ "TAFA277", "TAF277Vld", "T0F", "S-2306"	, "2", "T0F_DTALT"	, "TAF277Grv"	, "TAF277Xml"	, "evtTSVAltContr"		, 3	,"T0F_ID"		 ,"E", 5 ,"T0F_NOME"  		,""},;
				{ "TAFA280", "TAF280Vld", "T92", "S-2399"	, "2", "T92_DTERAV"		, "TAF280Grv"	, "TAF280Xml"	, "evtTSVTermino"			, 3,"T92_TRABAL"		 ,"E", 6 ,"T92_TRABAL"  		,""},;
				{ "TAFA469", "TAF469Vld", "T5T", "S-2400"	, "2", "T5T_DTINIB" 	, "TAF469Grv"	, "TAF469Xml"	, "evtCdBenPrRP"			, 2	,"T5T_CPF"	 	 ,"E", 4 ,"T5T_NOME"	  		,"S"},;
				{ "TAFA269", "TAF269Vld", "CMJ", "S-3000"	, "2", "CMJ_PERAPU" 	, "TAF269Grv"	, "TAF269Xml"	, "evtExclusao"		   	, 2 ,"CMJ_TRABAL"	 ,"E",   ,"CMJ_TPEVEN"		,"S"},;
				{ "TAFA423", ""			, "T2M", "S-5001"	, "2", "T2M_PERAPU" 	, "TAF423Grv"	, "TAF423Xml"	, "evtBasesTrab"			, 2	,""				 ,"T", 3 ,""		  			,""},;
				{ "TAFA422", ""			, "T2G", "S-5002"	, "2", "T2G_PERAPU" 	, "TAF422Grv"	, "TAF422Xml"	, "evtIrrfBenef"			, 3	,""				 ,"T", 2 ,""		  			,""},;
				{ "TAFA425", ""			, "T2V", "S-5011"	, "2", "T2V_PERAPU" 	, "TAF425Grv"	, "TAF425Xml" , "evtCS"					, 2	,"T2V_ID"		 ,"T", 3 ,""		  			,""},;
				{ "TAFA426", ""			, "T0G", "S-5012"	, "2", "T0G_PERAPU" 	, "TAF426Grv"	, "TAF426Xml" , ""						, 2	,""			 	 ,"T", 2 ,""		  			,""},;
				{ "TAFA420", ""			, "C9V", ""      	, "2", ""				, ""			, ""			, ""		          		, 10,"C9V_ID" 	 ,"E", 8 ,""		  			,""},;
				{ "TAFA421", ""			, "C9V", ""      	, "2", ""				, ""			, ""			, ""		         		, 10,"C9V_ID"    	 ,"E", 8 ,""		  			,""},;
				{ "TAFA484", "TAF484Vld" , "T87", "S-2260", "2", "T87_DTINIP" 	, "TAF484Grv"	, "TAF484Xml"	, "evtConvInterm"			, 2 ,"T87_TRABAL"	 ,"E", 3 ,""					,""},;
				{ "TAFA473", ""			, "C9V", "TAUTO"	, "2", "" 				, ""			, ""			, ""						, 3	,"C9V_CPF"	 	 ,"E",   ,"C9V_NOME"			,"S"}} //Cadastro do trabalhador autônomo, está como S-TAUTO por causa do campo C9V_NOMEVE
				
				//**Eventos Obsoletos
				//{ "TAFA259", "Taf259Vld", "CM4", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA274", "Taf274Vld", "CMX", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA298", "TAF298Vld", "CRS", ""      	, "2", ""  	  	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA252", "TAF252Vld", "C8Q", ""      	, "2", ""  	   	 	, ""			, ""			, ""						,	,""				 ,"" ,   ,""		  	,""},;
				//{ "TAFA239", "TAF239Vld", "CRR", ""      	, "2", ""  	  	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		  	,""},;
				//{ "TAFA292", "TAF292Vld", "CRV", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		 	,""},;
				//{ "TAFA262", ""         , "CM7", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA281", "TAF281Vld", "CRE", ""      	, "2", ""  	  	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA291", "TAF291Vld", "CRF", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA260", "TAF260Vld", "CM5", ""      	, "2", ""  	 	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA287", "TAF287Vld", "CRH", ""      	, "2", ""  	 	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA265", "Taf265Vld", "CMC", ""      	, "2", ""  	  	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA282", "TAF282Vld", "CRI", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA283", ""         , "CMW", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA263", "TAF263Vld", "CM8", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""	   	 	,""},;
				//{ "TAFA286", "TAF286Vld", "CRG", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,  	,""				 ,"" ,   ,""			,""},;
				//{ "TAFA285", "TAF285Vld", "CRW", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		  	,""},;
				//{ "TAFA271", "TAF271Vld", "CMN", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		  	,""},;
				//{ "TAFA288", "TAF288Vld", "CMN", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		  	,""},;
				//{ "TAFA289", "TAF289Vld", "CMN", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		  	,""},;
				//{ "TAFA290", "TAF290Vld", "CMN", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		  	,""},;
				//{ "TAFA290", "TAF290Vld", "CMN", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		  	,""},;
				//{ "TAFA251", ""         , "C9A", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,""					 ,"" ,   ,""		  		,""},;
				//{ "TAFA249", "TAF249Vld", "C8Y", ""      	, "2", ""  	   	 	, ""		  	, ""		 	, ""						,	,""				 ,"" ,   ,""		  		,""},;				
				//{ "TAFA254", ""         , "C9F", ""      	, "2", "" 		   	 , ""		  	, ""		 	, ""						,	,""				 ,"" ,   ,""		  		,""},;
				//{ "TAFA288", "TAF288Vld", "CMN", ""      	, "2", ""  	   	 	, ""			, ""		 	, ""						,	,""				 ,"" ,   ,""		  		,""},;
				//{ "TAFA249", "TAF249Vld", "C8Y","" ,"2", "","","","",,"","",,"",""},;
				//{ "TAFA268", "Taf268Vld", "CRK", "","2", "","","","",,"","",,"",""},;
				//{ "TAFA294", ""     	  , "C9Z", "" "2", "","","","",,"","",,"",""},;

aTafEcf := { 	{ "TAFA311", "TAF311Vld", "CAC", "T087"  , "3", "CAC_DTINI"  },;
				{ "TAFA361", "TAF361Vld", "CAP", "T088"  , "3", "CAP_DTINI"  },;
				{ "TAFA330", "TAF330Vld", "CFR", "T089"  , "3", "CFR_PERIOD" },;
				{ "TAFA322", "TAF322Vld", "CEN", "T090"  , "3", "CEN_DTINI"  },;
				{ "TAFA319", "TAF319Vld", "CEA", "T091"  , "3", "CEA_DTINI"  },;
				{ "TAFA321", "TAF321Vld", "CEG", "T092"  , "3", "CEG_DTINI"  },;
				{ "TAFA323", "TAF323Vld", "CEJ", "T093"  , "3", "CEJ_DTINI"  },;
				{ "TAFA324", "TAF324Vld", "CEY", "T094"  , "3", "CEY_DTINI"  },;
				{ "TAFA325", "TAF325Vld", "CFK", "T095"  , "3", "CFK_VIGINI" },;
				{ "TAFA332", "TAF332Vld", "CFT", "T096"  , "3", "CFT_PERIOD" },;
				{ "TAFA334", "TAF334Vld", "CAY", "T097"  , "3", "CAY_PERIOD" },;
				{ "TAFA335", "TAF335Vld", "CFV", "T098"  , "3", "CFV_PERIOD" },;
				{ "TAFA336", "TAF336Vld", "CFY", "T099"  , "3", "CFY_PERIOD" },;
				{ "TAFA337", "TAF337Vld", "CG0", "T100"  , "3", "CG0_PERIOD" },;
				{ "TAFA338", "TAF338Vld", "CG2", "T101"  , "3", "CG2_PERIOD" },;
				{ "TAFA339", "TAF339Vld", "CG3", "T102"  , "3", "CG3_PERIOD" },;
				{ "TAFA340", "TAF340Vld", "CG5", "T103"  , "3", "CG5_PERIOD" },;
				{ "TAFA329", "TAF329Vld", "CFQ", "T104"  , "3", "CFQ_PERIOD" },;
				{ "TAFA341", "TAF341Vld", "CGH", "T105"  , "3", "CGH_PERIOD" },;
				{ "TAFA342", "TAF342Vld", "CGI", "T106"  , "3", "CGI_PERIOD" },;
				{ "TAFA343", "TAF343Vld", "CGJ", "T107"  , "3", "CGJ_PERIOD" },;
				{ "TAFA350", "TAF350Vld", "CEX", "T108"  , "3", "CEX_PERIOD" },;
				{ "TAFA344", "TAF344Vld", "CGK", "T109"  , "3", "CGK_PERIOD" },;
				{ "TAFA345", "TAF345Vld", "CGL", "T110"  , "3", "CGL_PERIOD" },;
				{ "TAFA346", "TAF346Vld", "CGM", "T111"  , "3", "CGM_PERIOD" },;
				{ "TAFA349", "TAF349Vld", "CEM", "T112"  , "3", "CEM_PERIOD" },;
				{ "TAFA351", "TAF351Vld", "CGO", "T113"  , "3", "CGO_PERIOD" },;
				{ "TAFA352", "TAF352Vld", "CGP", "T114"  , "3", "CGP_PERIOD" },;
				{ "TAFA353", "TAF353Vld", "CGQ", "T115"  , "3", "CGQ_PERIOD" },;
				{ "TAFA354", "TAF354Vld", "CGR", "T116"  , "3", "CGR_PERIOD" },;
				{ "TAFA355", "TAF355Vld", "CGT", "T117"  , "3", "CGT_PERIOD" },;
				{ "TAFA356", "TAF356Vld", "CGU", "T118"  , "3", "CGU_PERIOD" },;
				{ "TAFA357", "TAF357Vld", "CGV", "T119"  , "3", "CGV_PERIOD" },;
				{ "TAFA358", "TAF358Vld", "CGW", "T120"  , "3", "CGW_PERIOD" },;
				{ "TAFA359", "TAF359Vld", "CGY", "T121"  , "3", "CGY_PERIOD" },;
				{ "TAFA360", "TAF360Vld", "CGZ", "T122"  , "3", "CGZ_PERIOD" },;
				{ "TAFA367", "TAF367Vld", "CH9", "T123"  , "3", "CH9_PERIOD" },;
				{ "TAFA331", "TAF331Vld", "CFS", "T124"  , "3", "CFS_DTLCTO" },;
				{ "TAFA371", "TAF371Vld", "CHC", "T125"  , "3", "" },;
				{ "TAFA373", "TAF373Vld", "CHF", "T126"  , "3", "CHF_PERIOD" },;
				{ "TAFA372", "TAF372Vld", "CHD", "T127"  , "3", "CHD_PERINI" },;
				{ "TAFA396", "TAF396Vld", "T27", "T128"  , "3", "T27_PERIOD" },;
				{ "TAFA394", "TAF394Vld", "T29", "T129"  , "3", "T29_PERIOD" },;
				{ "TAFA429", "TAF429Vld", "T0M", "T130"  , "3", "T0M_DATA" },;
				{ "TAFA471", "TAF471Vld", "T67", "T132"  , "3", "" },;
				{ "TAFA505", "TAF505Vld", "V1Q", "T134"  , "3", "" },;
				{ "TAFA506", "TAF506Vld", "V1R", "T135"  , "3", "" },;
				{ "TAFA507", "TAF507Vld", "V1S", "T136"  , "3", "V1S_DATA" }}

aAutoCon := { { "TAFA001", Nil        , "C01", Nil     , "4" },;
				{ "TAFA002", Nil        , "C02", Nil     , "4" },;
				{ "TAFA003", Nil        , "C03", Nil     , "4" },;
				{ "TAFA004", Nil        , "C04", Nil     , "4" },;
				{ "TAFA005", Nil        , "C05", Nil     , "4" },;
				{ "TAFA006", Nil        , "C06", Nil     , "4" },;
				{ "TAFA007", Nil        , "C07", Nil     , "4" },;
				{ "TAFA008", Nil        , "C08", Nil     , "4" },;
				{ "TAFA009", Nil        , "C09", Nil     , "4" },;
				{ "TAFA010", Nil        , "C0A", Nil     , "4" },;
				{ "TAFA011", Nil        , "C0B", Nil     , "4" },;
				{ "TAFA012", Nil        , "C0G", Nil     , "4" },;
				{ "TAFA013", Nil        , "C13", Nil     , "4" },;
				{ "TAFA014", Nil        , "C14", Nil     , "4" },;
				{ "TAFA015", Nil        , "C15", Nil     , "4" },;
				{ "TAFA016", Nil        , "C16", Nil     , "4" },;
				{ "TAFA017", Nil        , "C17", Nil     , "4" },;
				{ "TAFA018", Nil        , "C0H", Nil     , "4" },;
				{ "TAFA019", Nil        , "C0J", Nil     , "4" },;
				{ "TAFA020", Nil        , "C1A", Nil     , "4" },;
				{ "TAFA021", Nil        , "C0L", Nil     , "4" },;
				{ "TAFA022", Nil        , "C0M", Nil     , "4" },;
				{ "TAFA023", Nil        , "C0N", Nil     , "4" },;
				{ "TAFA024", Nil        , "C0K", Nil     , "4" },;
				{ "TAFA028", Nil        , "C0S", Nil     , "4" },;
				{ "TAFA030", Nil        , "C0U", Nil     , "4" },;
				{ "TAFA032", Nil        , "C0X", Nil     , "4" },;
				{ "TAFA033", Nil        , "C0Z", Nil     , "4" },;
				{ "TAFA034", Nil        , "C0Y", Nil     , "4" },;
				{ "TAFA035", Nil        , "C11", Nil     , "4" },;
				{ "TAFA036", Nil        , "C10", Nil     , "4" },;
				{ "TAFA037", Nil        , "C1Q", Nil     , "4" },;
				{ "TAFA038", Nil        , "C1S", Nil     , "4" },;
				{ "TAFA039", Nil        , "C12", Nil     , "4" },;
				{ "TAFA040", Nil        , "C1R", Nil     , "4" },;
				{ "TAFA041", Nil        , "C1T", Nil     , "4" },;
				{ "TAFA042", Nil        , "C0V", Nil     , "4" },;
				{ "TAFA043", Nil        , "C1U", Nil     , "4" },;
				{ "TAFA044", Nil        , "C18", Nil     , "4" },;
				{ "TAFA045", Nil        , "C19", Nil     , "4" },;
				{ "TAFA046", Nil        , "C1Y", Nil     , "4" },;
				{ "TAFA047", Nil        , "C1V", Nil     , "4" },;
				{ "TAFA048", Nil        , "C3P", Nil     , "4" },;
				{ "TAFA080", Nil        , "C3S", Nil     , "4" },;
				{ "TAFA150", Nil        , "C0C", Nil     , "4" },;
				{ "TAFA151", Nil        , "C0D", Nil     , "4" },;
				{ "TAFA152", Nil        , "C0E", Nil     , "4" },;
				{ "TAFA153", Nil        , "C0F", Nil     , "4" },;
				{ "TAFA154", Nil        , "C1B", Nil     , "4" },;
				{ "TAFA155", Nil        , "C1C", Nil     , "4" },;
				{ "TAFA156", Nil        , "C1D", Nil     , "4" },;
				{ "TAFA157", Nil        , "C0O", Nil     , "4" },;
				{ "TAFA158", Nil        , "C0I", Nil     , "4" },;
				{ "TAFA160", Nil        , "C1X", Nil     , "4" },;
				{ "TAFA161", Nil        , "C1W", Nil     , "4" },;
				{ "TAFA162", Nil        , "C2M", Nil     , "4" },;
				{ "TAFA163", Nil        , "C3Z", Nil     , "4" },;
				{ "TAFA164", Nil        , "C3V", Nil     , "4" },;
				{ "TAFA165", Nil        , "C3X", Nil     , "4" },;
				{ "TAFA166", Nil        , "C2Q", Nil     , "4" },;
				{ "TAFA167", Nil        , "C2R", Nil     , "4" },;
				{ "TAFA168", Nil        , "C3E", Nil     , "4" },;
				{ "TAFA169", Nil        , "C3D", Nil     , "4" },;
				{ "TAFA170", Nil        , "C41", Nil     , "4" },;
				{ "TAFA171", Nil        , "C42", Nil     , "4" },;
				{ "TAFA172", Nil        , "C4D", Nil     , "4" },;
				{ "TAFA176", Nil        , "C4K", Nil     , "4" },;
				{ "TAFA177", Nil        , "C4Z", Nil     , "4" },;
				{ "TAFA178", Nil        , "C52", Nil     , "4" },;
				{ "TAFA179", Nil        , "C5D", Nil     , "4" },;
				{ "TAFA181", Nil        , "C5P", Nil     , "4" },;
				{ "TAFA182", Nil        , "C5V", Nil     , "4" },;
				{ "TAFA183", Nil        , "C5X", Nil     , "4" },;
				{ "TAFA184", Nil        , "C3T", Nil     , "4" },;
				{ "TAFA185", Nil        , "C3U", Nil     , "4" },;
				{ "TAFA186", Nil        , "C6C", Nil     , "4" },;
				{ "TAFA189", Nil        , "C6R", Nil     , "4" },;
				{ "TAFA190", Nil        , "C6S", Nil     , "4" },;
				{ "TAFA191", Nil        , "C6T", Nil     , "4" },;
				{ "TAFA192", Nil        , "C6U", Nil     , "4" },;
				{ "TAFA211", Nil        , "C86", Nil     , "4" },;
				{ "TAFA212", Nil        , "C87", Nil     , "4" },;
				{ "TAFA213", Nil        , "C88", Nil     , "4" },;
				{ "TAFA214", Nil        , "C89", Nil     , "4" },;
				{ "TAFA215", Nil        , "C8A", Nil     , "4" },;
				{ "TAFA216", Nil        , "CMH", Nil     , "4" },;
				{ "TAFA217", Nil        , "C8C", Nil     , "4" },;
				{ "TAFA218", Nil        , "CMI", Nil     , "4" },;
				{ "TAFA219", Nil        , "C8D", Nil     , "4" },;
				{ "TAFA220", Nil        , "C8E", Nil     , "4" },;
				{ "TAFA221", Nil        , "C8F", Nil     , "4" },;
				{ "TAFA222", Nil        , "C8G", Nil     , "4" },;
				{ "TAFA223", Nil        , "C8H", Nil     , "4" },;
				{ "TAFA224", Nil        , "C8I", Nil     , "4" },;
				{ "TAFA225", Nil        , "C8J", Nil     , "4" },;
				{ "TAFA226", Nil        , "C8K", Nil     , "4" },;
				{ "TAFA227", Nil        , "C8L", Nil     , "4" },;
				{ "TAFA228", Nil        , "C8M", Nil     , "4" },;
				{ "TAFA229", Nil        , "C8N", Nil     , "4" },;
				{ "TAFA230", Nil        , "C8O", Nil     , "4" },;
				{ "TAFA231", Nil        , "C8P", Nil     , "4" },;
				{ "TAFA233", Nil        , "C8T", Nil     , "4" },;
				{ "TAFA234", Nil        , "C8U", Nil     , "4" },;
				{ "TAFA237", Nil        , "C8Z", Nil     , "4" },;
				{ "TAFA240", Nil        , "C94", Nil     , "4" },;
				{ "TAFA241", Nil        , "C95", Nil     , "4" },;
				{ "TAFA242", Nil        , "C96", Nil     , "4" },;
				{ "TAFA243", Nil        , "C97", Nil     , "4" },;
				{ "TAFA244", Nil        , "C98", Nil     , "4" },;
				{ "TAFA247", Nil        , "C8S", Nil     , "4" },;
				{ "TAFA270", Nil        , "CMM", Nil     , "4" },;
				{ "TAFA273", Nil        , "CML", Nil     , "4" },;
				{ "TAFA284", Nil        , "CMY", Nil     , "4" },;
				{ "TAFA293", Nil        , "CUA", Nil     , "4" },;
				{ "TAFA295", Nil        , "CUB", Nil     , "4" },;
				{ "TAFA296", Nil        , "CUC", Nil     , "4" },;
				{ "TAFA299", Nil        , "CUE", Nil     , "4" },;
				{ "TAFA300", Nil        , "CUF", Nil     , "4" },;
				{ "TAFA301", Nil        , "CUM", Nil     , "4" },;
				{ "TAFA302", Nil        , "CUN", Nil     , "4" },;
				{ "TAFA304", Nil        , "CUQ", Nil     , "4" },;
				{ "TAFA305", Nil        , "CUR", Nil     , "4" },;
				{ "TAFA306", Nil        , "CUV", Nil     , "4" },;
				{ "TAFA308", Nil        , "CA0", Nil     , "4" },;
				{ "TAFA309", Nil        , "CUY", Nil     , "4" },;
				{ "TAFA310", Nil        , "CUZ", Nil     , "4" },;
				{ "TAFA312", Nil        , "CAH", Nil     , "4" },;
				{ "TAFA313", Nil        , "CAJ", Nil     , "4" },;
				{ "TAFA314", Nil        , "CAK", Nil     , "4" },;
				{ "TAFA315", Nil        , "CAL", Nil     , "4" },;
				{ "TAFA316", Nil        , "CH0", Nil     , "4" },;
				{ "TAFA317", Nil        , "CW4", Nil     , "4" },;
				{ "TAFA318", Nil        , "CAX", Nil     , "4" },;
				{ "TAFA327", Nil        , "CFL", Nil     , "4" },;
				{ "TAFA328", Nil        , "CFM", Nil     , "4" },;
				{ "TAFA333", Nil        , "CFU", Nil     , "4" },;
				{ "TAFA347", Nil        , "CGN", Nil     , "4" },;
				{ "TAFA363", Nil        , "CW9", Nil     , "4" },;
				{ "TAFA364", Nil        , "CH6", Nil     , "4" },;
				{ "TAFA366", Nil        , "CH8", Nil     , "4" },;
				{ "TAFA368", Nil        , "CHA", Nil     , "4" },;
				{ "TAFA374", Nil        , "CHI", Nil     , "4" },;
				{ "TAFA375", Nil        , "CHJ", Nil     , "4" },;
				{ "TAFA376", Nil        , "CHK", Nil     , "4" },;
				{ "TAFA377", Nil        , "CHW", Nil     , "4" },;
				{ "TAFA378", Nil        , "CHY", Nil     , "4" },;
				{ "TAFA380", Nil        , "CW5", Nil     , "4" },;
				{ "TAFA383", Nil        , "CW6", Nil     , "4" },;
				{ "TAFA384", Nil        , "CZS", Nil     , "4" },;
				{ "TAFA385", Nil        , "CZT", Nil     , "4" },;
				{ "TAFA386", Nil        , "CZU", Nil     , "4" },;
				{ "TAFA387", Nil        , "CZV", Nil     , "4" },;
				{ "TAFA390", Nil        , "T12", Nil     , "4" },;
				{ "TAFA391", Nil        , "T13", Nil     , "4" },;
				{ "TAFA395", Nil        , "T26", Nil     , "4" },;
				{ "TAFA401", Nil        , "T34", Nil     , "4" },;
				{ "TAFA402", Nil        , "T37", Nil     , "4" },;
				{ "TAFA405", Nil        , "T3E", Nil     , "4" },;
				{ "TAFA417", Nil        , "T1T", Nil     , "4" },;
				{ "TAFA419", Nil        , "T2D", Nil     , "4" },;
				{ "TAFA427", Nil        , "T0I", Nil     , "4" },;
				{ "TAFA431", Nil        , "T0K", Nil     , "4" },;
				{ "TAFA432", Nil        , "T0L", Nil     , "4" },;
				{ "TAFA437", Nil        , "T0V", Nil     , "4" },;
				{ "TAFA440", Nil        , "LE7", Nil     , "4" },;
				{ "TAFA442", Nil        , "LE5", Nil     , "4" },;
				{ "TAFA445", Nil        , "LEE", Nil     , "4" },;
				{ "TAFA451", Nil        , "CWZ", Nil     , "4" },;
				{ "TAFA453", Nil        , "LF0", Nil     , "4" },;
				{ "TAFA457", Nil        , "T58", Nil     , "4" },;
				{ "TAFA458", Nil        , "T59", Nil     , "4" },;
				{ "TAFA459", Nil        , "T5A", Nil     , "4" },;
				{ "TAFA460", Nil        , "T5B", Nil     , "4" },;
				{ "TAFA461", Nil        , "T5C", Nil     , "4" },;
				{ "TAFA462", Nil        , "T5D", Nil     , "4" },;
				{ "TAFA463", Nil        , "T5E", Nil     , "4" },;
				{ "TAFA468", Nil        , "T5O", Nil     , "4" },;
				{ "TAFA464", Nil        , "T5F", Nil     , "4" },;
				{ "TAFA465", Nil        , "T5G", Nil     , "4" },;
				{ "TAFA454", Nil        , "T54", Nil     , "4" },;
				{ "TAFA455", Nil        , "T55", Nil     , "4" },;
				{ "TAFA466", Nil        , "T5H", Nil     , "4" },;
				{ "TAFA424", Nil        , "T2T", Nil     , "4" },;
				{ "TAFA475", Nil        , "T71", Nil     , "4" },;
				{ "TAFA479", Nil        , "T82", Nil     , "4" },;
				{ "TAFA480", Nil        , "T81", Nil     , "4" },;
				{ "TAFA481", Nil        , "T83", Nil     , "4" },;
				{ "TAFA482", Nil        , "T84", Nil     , "4" },;
				{ "TAFA483", Nil        , "T85", Nil     , "4" },;
				{ "TAFA487", Nil        , "T9A", Nil     , "4" },;
				{ "TAFA488", Nil        , "T9B", Nil     , "4" },;
				{ "TAFA504", Nil        , "V1P", Nil     , "4" } }

aTafReinf := {	{ "TAFA494", ""			, "T9U", "R-1000", "5", ""          , "", "TAF494Xml", "evtInfoContri"		, 2, "", "C", 4, ""          , "" , "TAFAPR1000"},;
				{ "TAFA495", ""			, "T9V", "R-1070", "5", ""          , "", "TAF495Xml", "evtTabProcesso"		, 2, "", "C", 4, ""          , "" , "TAFAPR1070"},;
				{ "TAFA486", ""			, "T95", "R-2010", "5", "T95_PERAPU", "", "TAF486Xml", "evtServTom"			, 2, "", "M", 5, "T95_PERAPU", "" , "TAFAPRCP"  },;
				{ "TAFA478", ""			, "CMN", "R-2020", "5", "CMN_PERAPU", "", "TAF478Xml", "evtServPrest"		, 2, "", "M", 5, "CMN_PERAPU", "" , "TAFAPRCP"  },;
				{ "TAFA490", ""			, "T9D", "R-9000", "5", ""			, "", "TAF490Xml", "evtExclusao"		, 2, "", "E", 4, "T9D_TPEVE" , "" , /*Apuração*/},; //aRotinas[x][06] - Campo de período - Não informado pois o cadastro possui 2 campos de Período
				{ "TAFA255", ""			, "C9B", "R-2030", "5", "C9B_PERAPU", "", "TAF255Xml", "evtAssocDespRec"	, 2, "", "M", 5, "C9B_PERAPU", "", "TAFAPRECAD" },;
				{ "TAFA491", ""			, "T9K", "R-2040", "5", "T9K_PERAPU", "", "TAF491Xml", "evtAssocDespRep"	, 2, "", "M", 5, "T9K_PERAPU", "", "TAFAPRECAD" },;
				{ "TAFA492", ""			, "V1D", "R-2050", "5", "V1D_PERAPU", "", "TAF492Xml", "evtComProd"			, 2, "", "M", 7, "V1D_PERAPU", "", "TAFAPR2050" },;
				{ "TAFA499", ""			, "V0S", "R-2060", "5", "V0S_PERAPU", "", "TAF499Xml", "evtinfocprb"		, 2, "", "M", 3, "V0S_PERAPU", "", "TAFAPR2060" },;
				{ "TAFA502", ""			, "V1A", "R-2098", "5", "V1A_PERAPU", "", "TAF502Xml", "evtReabreEvPer"  	, 2, "", "E", 4, "V1A_PERAPU", "", "TAFAPR2098" },;
				{ "TAFA496", ""			, "V0B", "R-2099", "5", "V0B_PERAPU", "", "TAF496Xml", "evtFechaEvPer"  	, 2, "", "E", 4, "V0B_PERAPU", "", "TAFAPR2099" },;
				{ "TAFA493", ""			, "V0L", "R-3010", "5", "V0L_PERAPU", "", "TAF493Xml", "evtEspDesportivo"	, 2, "", "E", 4, "V0L_PERAPU", "", "TAFAPR3010" },;
				{ "TAFA501", ""			, "V0W", "R-5001", "5", "V0W_PERAPU", "", "TAF501Xml", "evtTotalTribEvt"	, 2, "", "T", 5, "V0W_PERAPU", "", /*Apuração*/ },;
				{ "TAFA497", ""			, "V0C", "R-5011", "5", "V0C_PERAPU", "", "TAF497Xml", "evtTotalContrib"	, 2, "", "T", 5, "V0C_PERAPU", "", /*Apuração*/ } }

//Array de fontes genéricos
aTafGen   :=	{ 	{ "TAFA485", "", "T93", "T200" , "6"} ,;
					{ "TAFA448", "TAF448Vld", "LEM", "T154", "6" },;
					{ "TAFA298", "", "T9F", "T156" , "6"} ,; 
					{ "TAFA489", "", "T9C", "T157" , "6"} }

//Para Owner 0, deve-se criar um único array com todos os demais Owners
If nOwner == 0

	nTamFis := Len( aTafFis )
	nTameSc := Len( aTafeSc )
	nTamEcf := Len( aTafEcf )
	nTamAut := Len( aAutoCon )
	nTamReinf := Len(aTafReinf)
	nTamGen := Len(aTafGen)

	aRotinas := Array( ( nTamFis + nTameSc + nTamEcf + nTamAut + nTamReinf + nTamGen ), 6 )

	aCopy( aTafFis, aRotinas, 1, nTamFis, 1 )
	nTamRot += nTamFis

	aCopy( aTafeSc, aRotinas, 1, nTameSc, nTamRot + 1 )
	nTamRot += nTameSc

	aCopy( aTafEcf, aRotinas, 1, nTamEcf, nTamRot + 1 )
	nTamRot += nTamEcf

	aCopy( aAutoCon, aRotinas, 1, nTamAut, nTamRot + 1 )
	nTamRot += nTamAut

	aCopy( aTafGen, aRotinas, 1, nTamGen, nTamRot + 1 )
	nTamRot += nTamGen

	aCopy( aTafReinf, aRotinas, 1, nTamReinf, nTamRot + 1 )
	nTamRot += nTamReinf
//Para Owner 3, adiciono os fontes do Fiscal que também fazem parte do ECF
ElseIf nOwner == 3

	aAdd( aTafEcf, { "TAFA052", "TAF052Vld", "C2J", "T002", "1", "" } )
	aAdd( aTafEcf, { "TAFA060", "TAF060Vld", "C1O", "T010", "1", "" } )

EndIf

//Indica que deve ser retornado todo o array, de acordo com o Owner desejado
If lAll

	Do Case
		Case nOwner == 0
			aRet := aRotinas
		Case nOwner == 1
			aRet := aTafFis
		Case nOwner == 2
			aRet := aTafeSc
		Case nOwner == 3
			aRet := aTafEcf
		Case nOwner == 4
			aRet := aAutoCon
		Case nOwner == 5
			aRet := aTafReinf
		Case nOwner == 6
			aRet := aTafGen
	EndCase

//Indica que não deve ser retornado todo o array, ou seja, será realizado
//a busca de uma informação no array, de acordo com o Owner desejado
Else

	Do Case
		Case nOwner == 0
			If ( nPos := aScan( aRotinas, { |x| x[nScan] == cScan } ) ) > 0
				aRet := aRotinas[nPos]
			EndIf
		Case nOwner == 1
			If ( nPos := aScan( aTafFis, { |x| x[nScan] == cScan } ) ) > 0
				aRet := aTafFis[nPos]
			EndIf
		Case nOwner == 2
			If ( nPos := aScan( aTafeSc, { |x| x[nScan] == cScan } ) ) > 0
				aRet := aTafeSc[nPos]
			EndIf
		Case nOwner == 3
			If ( nPos := aScan( aTafEcf, { |x| x[nScan] == cScan } ) ) > 0
				aRet := aTafEcf[nPos]
			EndIf
		Case nOwner == 4
			If ( nPos := aScan( aAutoCon, { |x| x[nScan] == cScan } ) ) > 0
				aRet := aAutoCon[nPos]
			EndIf
		Case nOwner == 5
			If ( nPos := aScan( aTafReinf, { |x| x[nScan] == cScan } ) ) > 0
				aRet := aTafReinf[nPos]
			EndIf
		Case nOwner == 6
			If ( nPos := aScan( aTafGen, { |x| x[nScan] == cScan } ) ) > 0
				aRet := aTafGen[nPos]
			EndIf			
	EndCase

EndIf

Return( aRet )