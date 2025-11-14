#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "AJSXGPE.CH"
#INCLUDE "SHELL.CH"

Static cVersEnvio:= ""
Main function GPELoad()

Local lRet := .T.
Local aHelpPor    := {}
Local aHelpEng    := {}
Local aHelpEsp    := {}
Local nS 		  := 0
Local aCmpSRJ	  := {}
Private aDadosSX1 := {}
Private aDadosSX3 := {}
Private aDadosSX7 := {}
Private aDadosSXA := {}
Private aDadosSXB := {}
Private aDadosSX5 := {}
Private lDicInDdb := MPDicInDB()
Private lRefTrab  := FindFunction("fRefTrab") .And. fRefTrab()

Iif( FindFunction("fVersEsoc"), fVersEsoc( "S2200", .F., /*aRetGPE*/, /*aRetTAF*/, @cVersEnvio ), .T.)
cVersEnvio := Iif( Empty(cVersEnvio), "2.4",cVersEnvio)
//Exibe a mensagem do aplicativo TOTVS Meu RH nos módulos SIGAGPE e SIGAPON
//GpeMsgRH() ## Issue DRHGCH-793, solicitada remoção da mensagem
	lRet := fChkConv12()
	If !lRet
		Return
	Endif

//SX1
	If FindFunction("ENGSX1117")
			
		EngSX1117( "GP180TAF" 	, "01" 		,"Filial De ?"			 	, "¿Sucursal De ?"		 			, "Branch From ?"	 		, "MV_CH1" , "C" 	, FWGETTAMFILIAL,0	, 0		, "G" 	, ""			, "XM0" 	, "" 		, "" 		, "MV_PAR01" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", "033"		, "S"   ,{},{},{}, ".RHFILDE."  )
		EngSX1117( "GP180TAF" 	, "02" 		,"Filial Até ?"			 	, "¿Sucursal Ate ?"		 			, "Branch To ?"		 		, "MV_CH2" , "C" 	, FWGETTAMFILIAL,0 	, 0		, "G" 	, "NaoVazio()"	, "XM0" 	, "" 		, "" 		, "MV_PAR02" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", "033"		, "S" 	,{},{},{}, ".RHFILAT."  )
		EngSX1117( "GP180TAF" 	, "03" 		,"Centro de Custo De ?"	 	, "¿Centro de Costo De ?" 			, "Cost center From?"		, "MV_CH3" , "C" 	, 9 			,0	, 0		, "G" 	, ""			, "CTT" 	, "" 		, "" 		, "MV_PAR03" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", "004"	 	, "S" 	,{},{},{}, ".RHCCDE."	)
		EngSX1117( "GP180TAF" 	, "04" 		,"Centro de Custo Até ?"	, "¿Centro de Costo Ate ?"			, "Cost center To ?" 		, "MV_CH4" , "C" 	, 9 			,0	, 0		, "G" 	, "NaoVazio()"	, "CTT" 	, "" 		, "" 		, "MV_PAR04" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", "004"	 	, "S"	,{},{},{}, ".RHCCAT."	  	)
		EngSX1117( "GP180TAF" 	, "05" 		,"Matrícula De ?"	 		, "¿Matricula De ?" 				, "Registration From?"		, "MV_CH5" , "C" 	, 6 			,0	, 0		, "G" 	, ""			, "SRA" 	, "" 		, "" 		, "MV_PAR05" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", ""			, "S" 	,{},{},{}, ".RHMATD."		)
		EngSX1117( "GP180TAF" 	, "06" 		,"Matrícula Até ?"			, "¿Matricula Ate ?"				, "Registration To ?" 		, "MV_CH6" , "C" 	, 6 			,0	, 0		, "G" 	, "NaoVazio()"	, "SRA" 	, "" 		, "" 		, "MV_PAR06" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", ""			, "S" 	,{},{},{}, ".RHMATA." 		)
		EngSX1117( "GP180TAF" 	, "07" 		,"Data Transf. De ?"	 	, "¿Data Transf. De ??" 			, "Data Transf. Até ?"		, "MV_CH7" , "D" 	, 8 			,0	, 0		, "G" 	, "NaoVazio()"	, "" 		, "" 		, "" 		, "MV_PAR07" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", ""			, "S" 	,{},{},{}, ""	 )
		EngSX1117( "GP180TAF" 	, "08" 		,"Data Transf. Até ?"		, "¿Data Transf. Até ?"				, "Data Transf. Até ?" 		, "MV_CH8" , "D" 	, 8 			,0	, 0		, "G" 	, "NaoVazio()"	, "" 		, "" 		, "" 		, "MV_PAR08" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", ""			, "S" 	,{},{},{}, ""  )
		
		EngSX1117( 'GPM035', '04', 'Matricula de ?'		, 'Matricula de ?'	, 'Matricula de ?'	, 'MV_CH0', 'C',  6, 	0, 0, 'G', ''				, 'SRA02A'	,  '', 'S', 'MV_PAR04'	,/*cDef01*/		,/*cDefSpa1*/			,/*cDefEng1*/		,	,/*cDef02*/			,/*cDefSpa2*/			,/*cDefEng2*/			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, /*aHelpPor*/	,/*aHelpEng*/	,/*aHelpSpa*/	,'.RHMATD.' )
		EngSX1117( 'GPM035', '05', 'Matricula ate ?'	, 'Matricula ate ?'	, 'Matricula ate ?'	, 'MV_CH0', 'C',  6, 	0, 0, 'G', ''				, 'SRA02A'	,  '', 'S', 'MV_PAR05'	,/*cDef01*/		,/*cDefSpa1*/			,/*cDefEng1*/		,	,/*cDef02*/			,/*cDefSpa2*/			,/*cDefEng2*/			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, /*aHelpPor*/	,/*aHelpEng*/	,/*aHelpSpa*/	,'.RHMATA.' )
		EngSX1117( 'GPM035', '06', 'Situações ?'	, '¿Situaciones ?'	, 'Status ?'	, 'MV_CH6', 'C',  5, 	0, 0, 'G', 'fSituacao()'				, ''	,  '', 'S', 'MV_PAR06'	," ADFT"		,/*cDefSpa1*/			,/*cDefEng1*/		,	,/*cDef02*/			,/*cDefSpa2*/			,/*cDefEng2*/			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, /*aHelpPor*/	,/*aHelpEng*/	,/*aHelpSpa*/	,'.RHSITUA.' )
		EngSX1117( "GPM370"	,"03", "Situações ?"		,"¿Situaciones ?"	,"Status ?"			,"mv_ch3" ,"C",   5,    0, 0, "G","fSituacao"		,''			, '' , 'S', "mv_par03"	," ADFT"		,""						,""					,"" ,""					,""						,""						,""					,""				,""				,""				,""				,""				,""				,""				,""				,""				,""				,""				,".RHSITUA.")
	
		EngSX1117( "GPM02300" 	, "01" 		,"Filial De ?"			 	, "¿Sucursal De ?"		 			, "Branch From ?"	 		, "MV_CH1" , "C" 	, FWGETTAMFILIAL,0	, 0 		, "G" 	, ""				, "XM0" , "" 		, "" 		, "MV_PAR01" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", "033"		, "S"   ,{},{},{}, ".RHFILDE."  )
		EngSX1117( "GPM02300" 	, "02" 		,"Filial Até ?"			 	, "¿Sucursal Ate ?"		 			, "Branch To ?"		 	, "MV_CH2" , "C" 	, FWGETTAMFILIAL,0 	, 0 		, "G" 	, "NaoVazio()"	, "XM0" , "" 		, "" 		, "MV_PAR02" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", "033"		, "S" 	,{},{},{}, ".RHFILAT."  )
		EngSX1117( "GPM02300" 	, "03" 		,"Centro de Custo De ?"	 	, "¿Centro de Costo De ?" 			, "Cost center From?"	, "MV_CH3" , "C" 	, 9 		, 0 		, 0 		, "G" 	, ""				, "CTT" , "" 		, "" 		, "MV_PAR03" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", "004"	 	, "S" 	,{},{},{}, ".RHCCDE."	)
		EngSX1117( "GPM02300" 	, "04" 		,"Centro de Custo Até ?"	, "¿Centro de Costo Ate ?"			, "Cost center To ?" 	, "MV_CH4" , "C" 	, 9 		, 0 		, 0 		, "G" 	, "NaoVazio()"	, "CTT" , "" 		, "" 		, "MV_PAR04" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", "004"	 	, "S"	,{},{},{}, ".RHCCAT."	  	)
		EngSX1117( "GPM02300" 	, "05" 		,"Matrícula De ?"	 		, "¿Matricula De ?" 				, "Registration From?"		, "MV_CH5" , "C" 	, 6 		, 0 		, 0 		, "G" 	, ""				, "SRA" , "" 		, "" 		, "MV_PAR05" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", ""		, "S" 	,{},{},{}, ".RHMATD."		)
		EngSX1117( "GPM02300" 	, "06" 		,"Matrícula Até ?"			, "¿Matricula Ate ?"				, "Registration To ?" 		, "MV_CH6" , "C" 	, 6 		, 0 		, 0 		, "G" 	, "NaoVazio()"	, "SRA" , "" 		, "" 		, "MV_PAR06" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", ""		, "S" 	,{},{},{}, ".RHMATA." 		)
		EngSX1117( "GPM02300" 	, "07" 		,"Nome De ?"	 			, "¿Matricula De ?" 				, "Registration From?"		, "MV_CH7" , "C" 	, 40 		, 0 		, 0 		, "G" 	, ""				, "SRA" , "" 		, "" 		, "MV_PAR07" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", ""		, "S" 	,{},{},{}, ".RHNOMED."	 )
		EngSX1117( "GPM02300" 	, "08" 		,"Nome Até ?"				, "¿Matricula Ate ?"				, "Registration To ?" 		, "MV_CH8" , "C" 	, 40 		, 0 		, 0 		, "G" 	, "NaoVazio()"	, "SRA" , "" 		, "" 		, "MV_PAR08" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , "", ""		, "S" 	,{},{},{}, ".RHNOMEA."  )
		EngSX1117( "GPM02300" 	, "09" 		,"Situações ?"		 		, "¿Situaciones ?"	 				, "Statuses ?"			, "MV_CH9" , "C" 	, 5 		, 0 		, 0 		, "G" 	, "fSituacao()"	, "" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , ""	, ""		, "S" 	,{},{},{}, ".RHSITUA."	 )
		EngSX1117( "GPM02300" 	, "10" 		,"Categ Esoc ?   "		 		, "¿Categ Esoc ?       "	 				, "Categ Esoc  ?               "			, "MV_CHA" , "C" 	, 30 		, 0 		, 0 		, "G" 	, "fCatEfd(nil,)"	, "" , "" 		, "" 		, "" 		, "" 		, "" 		, "" 			, "" 			, "" 		, ""		, "" 	 , "" 		, "" 			, "" 		, "" 	 , ""	  , ""	   , ""		  , "" 		 , ""	  , ""	   , "" 	, "" 		, "" 		, "" 	 , ""	, ""		, "S" 	,{},{},{}, "" )	
		
		//ATUALIZACAO SX1 JA EXISTENTE
		aADD(aDadosSX1,{ {"GPM02300","01"} ,{ {"X1_F3","SM0"} ,{"X1_VAR01","MV_PAR01"} ,{"X1_GRPSXG","033"} ,{"X1_HELP",".RHFILDE."}}})
		aADD(aDadosSX1,{ {"GPM02300","02"} ,{ {"X1_F3","SM0"} ,{"X1_VAR01","MV_PAR02"} ,{"X1_GRPSXG","033"} ,{"X1_HELP",".RHFILAT."}}})
		aADD(aDadosSX1,{ {"GPM02300","03"} ,{ {"X1_F3","CTT"} ,{"X1_VAR01","MV_PAR03"} ,{"X1_GRPSXG","004"} ,{"X1_HELP",".RHCCDE."}}})
		aADD(aDadosSX1,{ {"GPM02300","04"} ,{ {"X1_F3","CTT"} ,{"X1_VAR01","MV_PAR04"} ,{"X1_GRPSXG","004"} ,{"X1_HELP",".RHCCAT."}}})
		aADD(aDadosSX1,{ {"GPM02300","05"} ,{ {"X1_F3","SRA02A"} ,{"X1_VAR01","MV_PAR05"} ,{"X1_HELP",".RHMATD."}}})
		aADD(aDadosSX1,{ {"GPM02300","06"} ,{ {"X1_F3","SRA02A"} ,{"X1_VAR01","MV_PAR06"} ,{"X1_HELP",".RHMATA."}}})
		aADD(aDadosSX1,{ {"GPM02300","07"} ,{ {"X1_F3","SRA02A"} ,{"X1_VAR01","MV_PAR07"} ,{"X1_HELP",".RHNOMED."}}})
		aADD(aDadosSX1,{ {"GPM02300","08"} ,{ {"X1_F3","SRA02A"} ,{"X1_VAR01","MV_PAR08"} ,{"X1_HELP",".RHNOMEA."}}})
		aADD(aDadosSX1,{ {"GPM02300","09"} ,{ {"X1_VAR01","MV_PAR09"} ,{"X1_HELP",".RHSITUA."}}})
		aADD(aDadosSX1,{ {"GPM02300","10"} ,{ {"X1_VAR01","MV_PAR10"}}})

		EngSX1117( "GPE110D","02", "Tipo ?"				,"Tipo?"			,"Tipo?"			,"mv_ch2" ,"C",   1,    0, 0, "C",""        		,''			, '' , 'S', "mv_par02"	,"Folha"	,"Folha"			,"Folha"		,"" ,"13 salário"		,"13 salário"			,"13 salário"			,"Ambos"			,"Ambos"		,"Ambos"		,""				,""				,""				,""				,""				,""				,""				,""				,""				,)
		
		aHelpPor := {}
		Aadd(aHelpPor, "Informe se deseja imprimir o Relatório")
		Aadd(aHelpPor, "com o Número de Horas ou com os")
		Aadd(aHelpPor, "Valores.")
		EngSX1117( 'GPE103R   ', "18", 'Listar ?'	, '¿Listar ?'	, 'List ?'	, 'MV_CHI', 'C',  1, 	0, 1, 'C', 'NaoVazio()'				, ''	,  '', 'S', 'MV_PAR18'	,"Valores"		,"Valores"			,"Values"		,	,"Horas"			,"Horas"			,"Hours"			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, aHelpPor	,/*aHelpEng*/	,/*aHelpSpa*/ )

		aHelpPor := {}
		Aadd(aHelpPor, "Informe se deseja gerar uma página em ")
		Aadd(aHelpPor, "branco se a impressão da ficha do ")
		Aadd(aHelpPor, "funcionário terminar em uma página ímpar.")
		Aadd(aHelpPor, "Obs.: a página em branco será gerada para")
		Aadd(aHelpPor, "os casos em que ocorre impressão em frente")
		Aadd(aHelpPor, "e verso, para separar a ficha de outro")
		Aadd(aHelpPor, "funcionário.")
		EngSX1117( 'GPR460    ', "33", 'Quebrar Pagina?'	, 'Quebrar Pagina?'	, 'Quebrar Pagina?'	, 'MV_CHY', 'N',  1, 	0, 2, 'C', 'NaoVazio()'				, ''	,  '', 'S', 'MV_PAR33'	,"Sim"		,"Si"			,"Yes"		,	,"Não"			,"No"			,"No"			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, aHelpPor	,/*aHelpEng*/	,/*aHelpSpa*/ )

		EngSX1117( 'GP400RA   ', "16", 'Filtrar Período?'	, 'Filtrar Período?'	, 'Filtrar Período??'	, 'MV_CHG', 'N',  1, 	0, 2, 'C', 'NaoVazio()'				, ''	,  '', 'S', 'MV_PAR16'	,"Sim"		,"Si"			,"Yes"		,	,"Não"			,"No"			,"No"			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, {}	,/*aHelpEng*/	,/*aHelpSpa*/, ".GPR40017." )
		EngSX1117( 'GP400RA   ', "17", 'Filtrar Data?'	, 'Filtrar Data?'	, 'Filtrar Data?'	, 'MV_CHH', 'N',  1, 	0, 2, 'C', 'NaoVazio()'				, ''	,  '', 'S', 'MV_PAR17'	,"Sim"		,"Si"			,"Yes"		,	,"Não"			,"No"			,"No"			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, {}	,/*aHelpEng*/	,/*aHelpSpa*/, ".GPR40018." )
		EngSX1117( 'GP400RA   ', "18", 'Data de Referencia ?', 'Data de Referencia ?', 'Data de Referencia ?', 'MV_CH1', 'D', 8, 0, 0, 'G', 'NaoVazio()', /*cF3*/,  /*cGrpSxg*/, /*cPyme*/, 'MV_PAR18', /*cDef01*/, /*cDefSpa1*/, /*cDefEng1*/, /*cCnt01*/, /*cDef02*/, /*cDefSpa2*/, /*cDefEng2*/, /*cDef03*/, /*cDefSpa3*/, /*cDefEng3*/, /*cDef04*/, /*cDefSpa*/, /*cDefEng4*/, /*cDef05*/, /*cDefSpa5*/, /*cDefEng5*/, /*aHelpPor*/, /*aHelpEng*/, /*aHelpSpa*/, /*cHelp*/ )

		EngSX1117( "GP390R", "08", "Quebra de Página por Filial?", "¿Salta Pagina por Sucursal?", "Page Break per Branch?", "mv_ch8", "C", 1, 0, 1, "C", "NaoVazio()",/*cF3*/,/*cGrpSxg*/, "S", "mv_par08", "Sim", "Si", "Yes",/*cCnt01*/, "Nao", "No", "No",/*cDef03*/,/*cDefSpa3*/,/*cDefEng3*/,/*cDef04*/,/*cDefSpa4*/,/*cDefEng4*/,/*cDef05*/,/*cDefSpa5*/,/*cDefEng5*/,/*aHlpPor*/,/*aHlpEng*/,/*aHlpSpa*/, ".RHFILPG." )

	Endif

//ATUALIZACAO SX1 JA EXISTENTE
	aADD(aDadosSX1,{ {"GPEM023","01"} ,{ {"X1_TAMANHO",FWGETTAMFILIAL},{"X1_GRPSXG","033"} } })
	aADD(aDadosSX1,{ {"GPEM023","02"} ,{ {"X1_TAMANHO",FWGETTAMFILIAL},{"X1_GRPSXG","033"} } })
	aADD(aDadosSX1,{ {"GPEM023","05"} ,{ {"X1_F3","SRA02A"} } })
	aADD(aDadosSX1,{ {"GPEM023","06"} ,{ {"X1_F3","SRA02A"} } })
	aADD(aDadosSX1,{ {"GPEM023","07"} ,{ {"X1_F3","SRA02A"} } })
	aADD(aDadosSX1,{ {"GPEM023","08"} ,{ {"X1_F3","SRA02A"} } })
	aADD(aDadosSX1,{ {"GPM680","18"} ,{ {"X1_TAMANHO",60} } })
	aADD(aDadosSX1,{ {"GPM671","04"} ,{ {"X1_GSC","G"} } })
	
	aADD(aDadosSX1,{{"GPEM610A","37"},{{"X1_DEF04","Não Gerar"}}})
	aADD(aDadosSX1,{{"GPE103R","13"},{{"X1_TAMANHO",45}, {"X1_VALID","fVerbas(,,15)"}}})

	If cPaisLoc == "BRA"
		If FindFunction("fTpContra1")
			aADD(aDadosSX1,{{"GPR060","07"},{{"X1_VALID","fTpContra1(.F.,.T.) .And. NaoVazio()"},{"X1_TAMANHO",3}}})
			aADD(aDadosSX1,{{"GPR040","23"},{{"X1_DEF03","Intermitente"},{"X1_DEF04","Todos"}}})
			aADD(aDadosSX1,{{"GPER040","24"},{{"X1_DEF03","Intermitente"},{"X1_DEF04","Todos"}}})
			aADD(aDadosSX1,{{"GPE106R4","12"},{{"X1_DEF03","Intermitente"},{"X1_DEF04","Todos"}}})
			aADD(aDadosSX1,{{"GP055R","06"},{{"X1_VALID","fTpContra1(.F.,.T.) .And. NaoVazio()"},{"X1_TAMANHO",3}}})
			aADD(aDadosSX1,{{"GPR055","06"},{{"X1_VALID","fTpContra1(.F.,.T.) .And. NaoVazio()"},{"X1_TAMANHO",3}}})
			aADD(aDadosSX1,{{"GPR240","10"},{{"X1_VALID","fTpContra1(.F.,.T.) .And. NaoVazio()"},{"X1_TAMANHO",3}}})
			aADD(aDadosSX1,{{"GPR241","06"},{{"X1_VALID","fTpContra1(.F.,.T.) .And. NaoVazio()"},{"X1_TAMANHO",3}}})
			aADD(aDadosSX1,{{"GPM240","10"},{{"X1_VALID","fTpContra1(.F.,.T.) .And. NaoVazio()"},{"X1_TAMANHO",3}}})
			aADD(aDadosSX1,{{"GPEM610A","23"},{{"X1_VALID","fTpContra1(.F.,.T.) .And. NaoVazio()"},{"X1_TAMANHO",3},{"X1_GSC","G"},{"X1_TIPO","C"}}})
			aADD(aDadosSX1,{{"GPM610F4","23"},{{"X1_VALID","fTpContra1(.F.,.T.) .And. NaoVazio()"},{"X1_TAMANHO",3},{"X1_GSC","G"},{"X1_TIPO","C"}}})
			aADD(aDadosSX1,{{"GPER670","15"},{{"X1_DEF03","Intermitente"},{"X1_DEF04","Todos"}}})
		EndIf

		aADD(aDadosSX1,{{"GPM580","07"},{{"X1_PERGUNT","Tipo de impressão?"},{"X1_DEF01","Com IR retido"},{"X1_DEF02","Todos"},{"X1_DEF03","Sem IR retido"}}})
		aADD(aDadosSX1,{{"GPER040","22"},{ { "X1_DEF04","Dados Tomador" } } } )
		aADD(aDadosSX1,{{"GPE106R4","18"},{ { "X1_DEF04","Dados Tomador" } } } )
		aAdd(aDadosSX1,{{"GPE140R", "20"},{ { "X1_F3", "" } } } )
	EndIf

	aADD(aDadosSX1,{{"GPWORD","05"},{{"X1_F3","SRA02"}}})
	aADD(aDadosSX1,{{"GPWORD","06"},{{"X1_F3","SRA02"}}})
	
	aAdd(aDadosSX1,{{"GPE102R","09"},{{"X1_F3", "RCJ"}}} )
	aAdd(aDadosSX1,{{"GPE102R","11"},{{"X1_F3", "RCHAUS"}}} )
	aAdd(aDadosSX1,{{"GPE103R","09"},{{"X1_F3", "RCJ"}}} )
	aAdd(aDadosSX1,{{"GPE103R","11"},{{"X1_F3", "RCHAUS"}}} )

	If FindFunction("ENGSX1N117")
		EngSX1N117(aDadosSX1)
	EndIf

//Help
	If FindFunction("EngHLP117")
		aHelpPor := {}	
		AAdd( aHelpPor, "Inserir dado/valor/data,etc com    ")
		AAdd( aHelpPor, "que o mnemonico deve ser           ")
		AAdd( aHelpPor, "inicializado para utilização no    ")
		AAdd( aHelpPor, "Roteiro de Cálculo ou Fórmulas.    ")
		AAdd( aHelpPor, "Ex.: Tipo Logico -> .T.            ")
		AAdd( aHelpPor, "Tipo Caracter -> 'AB'              ")
		AAdd( aHelpPor, "Tipo Numerico -> 0                 ")
		EngHLP117( "P"+"RCA_CONTEU", aHelpPor, aHelpPor, aHelpPor )

		aHelpPor := {}
		AAdd( aHelpPor, " Essa data refere-se ao processamento    ")
		AAdd( aHelpPor, " que está sendo executado. Quando        ")
		AAdd( aHelpPor, " não preenchido, o sistema considera    ")
		AAdd( aHelpPor, " a Data Base.                            ")
		EngHLP117( "P"+".GPEM080R125.", aHelpPor, aHelpPor, aHelpPor )

		aHelpPor := {}
		AAdd( aHelpPor, "Informe intervalo de datas de    ")
		AAdd( aHelpPor, "nascimento dos funcionários que  ")
		AAdd( aHelpPor, "deseja considerar para impressão ") 
		AAdd( aHelpPor, "do relatório.                    ") 
		AAdd( aHelpPor, "Exemplo: 01/01/1942-31/05/2006.  ") 
		AAdd( aHelpPor, "Para preenchimento da data       ")
		AAdd( aHelpPor, "utilizando ano de 2 dígitos, o sistema ")
		AAdd( aHelpPor, "considera: ano 01 a 49 = século atual. ")
		AAdd( aHelpPor, "Exemplo: 01/01/49 = 01/01/2049 ;       ")
		AAdd( aHelpPor, "ano 50 a 99 = século anterior.         ")
		AAdd( aHelpPor, "Exemplo: 01/01/70 = 01/01/1970.       ")
		EngHLP117( "P"+".GP260R06.", aHelpPor, aHelpPor, aHelpPor )


		aHelpPor := {}
		AAdd( aHelpPor, "Informe intervalo de Períodos    ")
		AAdd( aHelpPor, "que deseja considerar para       ")
		AAdd( aHelpPor, "impressão do relatório.          ") 
		AAdd( aHelpPor, "Exemplo: 20180101-20181231       ") 
		EngHLP117( "P"+".TR030R09.", aHelpPor, aHelpPor, aHelpPor )

		aHelpPor := {}
		AAdd( aHelpPor, " Informe o numero do processo    ")
		EngHLP117( "P"+".RECSANT01.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o roteiro    ")
		EngHLP117( "P"+".RECSANT02.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o período.    ")
		EngHLP117( "P"+".RECSANT03.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o número de pagto.    ")
		EngHLP117( "P"+".RECSANT04.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe a Filial Inicial    ")
		EngHLP117( "P"+".RECSANT05.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe a Filial Final    ")
		EngHLP117( "P"+".RECSANT06.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o C.Custo Inicial    ")
		EngHLP117( "P"+".RECSANT07.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o C.Custo Final    ")
		EngHLP117( "P"+".RECSANT08.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe a Matrícula Inicial    ")
		EngHLP117( "P"+".RECSANT09.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe a Matrícula Inicial Final    ")
		EngHLP117( "P"+".RECSANT10.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o Nome Inicial    ")
		EngHLP117( "P"+".RECSANT11.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o Nome Final    ")
		EngHLP117( "P"+".RECSANT12.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe as situações.    ")
		EngHLP117( "P"+".RECSANT13.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe as categorias    ")
		EngHLP117( "P"+".RECSANT14.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o diretório e o nome do arquivo ")
		EngHLP117( "P"+".RECSANT15.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o tipo de operação    ")
		EngHLP117( "P"+".RECSANT16.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o numero do lote p/ substituicao")
		EngHLP117( "P"+".RECSANT17.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o departamento Inicial    ")
		EngHLP117( "P"+".RECSANT18.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o departamento Final    ")
		EngHLP117( "P"+".RECSANT19.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o CNPJ da Empresa    ")
		EngHLP117( "P"+".RECSANT20.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o Nome da Empresa    ")
		EngHLP117( "P"+".RECSANT21.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o número do convenio com o banco")
		EngHLP117( "P"+".RECSANT22.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o código do banco    ")
		EngHLP117( "P"+".RECSANT23.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe o código da agência da empresa  ")
		EngHLP117( "P"+".RECSANT24.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe a conta corrente da empresa  ")
		EngHLP117( "P"+".RECSANT25.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe a data de liberação/crédito    ")
		EngHLP117( "P"+".RECSANT26.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe se deseja exibir apenas o 1º   ")
		AAdd( aHelpPor, " período aquisitivo em aberto.			 ")
		EngHLP117( "P"+".GPR40017.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, " Informe se deseja exibir apenas as     ")
		AAdd( aHelpPor, " programações iniciadas dentro das datas")
		AAdd( aHelpPor, " parametrizadas nos parâmetros.		 ")
		EngHLP117( "P"+".GPR40018.", aHelpPor, aHelpPor, aHelpPor )
		aHelpPor := {}
		AAdd( aHelpPor, "Informe o tipo de desligamento utilizado " )
		AAdd( aHelpPor, " na transferência entre Grupo/Empresas, o" )
		AAdd( aHelpPor, " qual o Grupo/Empresa destino assumiu os " )
		AAdd( aHelpPor, "encargos trabalhistas sem que tenha havid" )
		AAdd( aHelpPor, "o a rescisão do contrato de trabalho. Val" )
		AAdd( aHelpPor, "ores aceitos: 11, 12 ou 13.              " )
		AAdd( aHelpPor, "11 - Para empresa do mesmo grupo empresar" )
		AAdd( aHelpPor, "ial;                                     " )
		AAdd( aHelpPor, "12 - Da empresa consorciada para o consór" )
		AAdd( aHelpPor, "cio;                                     " )
		AAdd( aHelpPor, "13 - Para outra empresa ou consórcio por " )
		AAdd( aHelpPor, "motivo de sucessão (fusão, cisão e incorp" )
		AAdd( aHelpPor, "oração)" )	
		EngHLP117( "P"+"RE_DESL", aHelpPor, aHelpPor, aHelpPor )
         //RAW
        If cVersEnvio == '2.4.02'
            aHelpPor:= {}
             AAdd( aHelpPor, "1-O declarante aplica a alíquota de descon")
             AAdd( aHelpPor, "to do segurado sobre a remuneração por ele")
             AAdd( aHelpPor, " informada (o percentual da alíquota será ")
             AAdd( aHelpPor, "obtido considerando a remuneração total do")
             AAdd( aHelpPor, " trabalhador);")
             AAdd( aHelpPor, "2 - O declarante aplica a alíquota de desc")
             AAdd( aHelpPor, "onto do segurado sobre a diferença entre o")
             AAdd( aHelpPor, " limite máximo do salário de contribuição ")
             AAdd( aHelpPor, "e a remuneração de outra(s) empresa(s) par")
             AAdd( aHelpPor, "a as quais o trabalhador informou que houv")
             AAdd( aHelpPOr, "e o desconto;")
             AAdd( aHelpPor, "3 - O declarante não realiza desconto do s")
             AAdd( aHelpPor, "egurado, uma vez que houve desconto sobre ")
             AAdd( aHelpPor, "o limite máximo de salário de contribuição")
             AAdd( aHelpPor, " em outra(s) empresa(s).")
             
             AAdd( aHelpEng, "1-The declarant applies the insured's disc")
             AAdd( aHelpEng, "ount rate on the remuneration he / she is ")
             AAdd( aHelpEng, "informed (the percentage of the rate will ")
             AAdd( aHelpEng, "be obtained considering the total remunera")
             AAdd( aHelpEng, "tion of the worker);") 
             AAdd( aHelpEng, "2 - The declarant applies the insured's di")
             AAdd( aHelpEng, "scount rate on the difference between  the")
             AAdd( aHelpEng, "maximum salary contribution limit and the ")
             AAdd( aHelpEng, "remuneration of another company (s) for wh")
             AAdd( aHelpEng, "ich the employee reported that the discoun")
             AAdd( aHelpEng, "t has occurred;")
             AAdd( aHelpEng, "3 - The declarant does not discount the in")
             AAdd( aHelpEng, "sured, since there was a discount on the m")
             AAdd( aHelpEng, "aximum salary limit of contribution in ano")
             AAdd( aHelpEng, "ther company (s).")
             
             AAdd( aHelpEsp, "1-El declarante aplica la alícuota de desc")
             AAdd( aHelpEsp, "uento del asegurado sobre la remuneración ")
             AAdd( aHelpEsp, "por él informada (el porcentaje de la alíc")
             AAdd( aHelpEsp, "uota será obtenido considerando la remuner")
             AAdd( aHelpEsp, "ación total del trabajador);")
             AAdd( aHelpEsp, "2-El declarante aplica la alícuota de desc")
             AAdd( aHelpEsp, "uento del asegurado sobre la diferencia en")
             AAdd( aHelpEsp, "tre el límite máximo del salario de contri")
             AAdd( aHelpEsp, "bución y la remuneración de otra (s) empre")
             AAdd( aHelpEsp, "sa (s) para las que el trabajador informó ")
             AAdd( aHelpEsp, "que hubo el descuento;")
             AAdd( aHelpEsp, "3-El declarante no realiza el descuento de")
             AAdd( aHelpEsp, "l asegurado, ya que hubo descuento sobre e")
             AAdd( aHelpEsp, "l límite máximo de salario de contribución")
             AAdd( aHelpEsp, " en otra (s) empresa (s).")
            EngHLP117( "P"+"RAW_TPREC", aHelpPor, aHelpEng, aHelpEsp )
        EndIf

		aHelpPor:= {}
		aAdd( aHelpPor, "Esta funcionalidade foi descontinuada na" )
		aAdd( aHelpPor, " localização Brasil por referir-se a um " )
		aAdd( aHelpPor, " documento legal." )
		EngHLP117( "P"+".GPER14020.", aHelpPor )

	endif

	//Ajuste no dicionário para inserção de consultas padrão do relatório GPER670
	DbSelectArea("SX1")
	DbSetOrder(1)
	If DbSeek("GPER670   " + "17")
		Reclock("SX1",.F.)
		SX1->X1_F3 = "SRY"
		MsUnlock()
	Endif
	If DbSeek("GPER670   " + "18")
		Reclock("SX1",.F.)
		SX1->X1_F3 = "RCJ"
		MsUnlock()
	Endif

	If(SX1->(dbSeek('GPR070    '+"01")))
		If Alltrim(SX1->X1_PERGUNT) <> "Data Ref.Cálc. ?"
			RecLock("SX1",.F.)
			SX1->X1_PERGUNT 		:= "Data Ref.Cálc. ?"
			SX1->(MsUnlock())
		EndIf
	EndIf

	If(SX1->(dbSeek('GPR090    '+"01")))
		If Alltrim(SX1->X1_PERGUNT) <> "Data Ref.Cálc. ?"
			RecLock("SX1",.F.)
			SX1->X1_PERGUNT 		:= "Data Ref.Cálc. ?"
			SX1->(MsUnlock())
		EndIf
	EndIf

	If(SX1->(dbSeek('GPM070    '+"02")))
		If Alltrim(SX1->X1_PERGUNT) <> "Data Ref.Cálc. ?"
			RecLock("SX1",.F.)
			SX1->X1_PERGUNT 		:= "Data Ref.Cálc. ?"
			SX1->(MsUnlock())
		EndIf
	EndIf

//SXA
	If FindFunction("ENGSXA117")
		aAdd( aDadosSXA, { { 'SRJ' , 'E' }, { { 'XA_DESCRIC', ' eSocial - Órgão Público ' }, { 'XA_DESCSPA', ' eSocial - Órgão Público ' } } } )

		EngSXA117( aDadosSXA ) 
	EndIf

//SXB
	If FindFunction("ENGSXB117")	//Apenas atualiza campos de conteúdo e descrição existentes; Função não cria novas linhas.

		aAdd( aDadosSXB, { {"RCA   ", "3", "01", "01"}, { {"XB_CONTEM", "01", "01#Gpea300Inc('RCA',,3)#Gpea300Vis('RCA',,2)"} } } )
		aAdd( aDadosSXB, { {"RCA02 ", "3", "01", "01"}, { {"XB_CONTEM", "01", "01#Gpea300Inc('RCA',,3)#Gpea300Vis('RCA',,2)"} } } )
		aAdd( aDadosSXB, { {"SRVSRF", "6", "01", "  "}, { {"XB_CONTEM", "FChkAcesso() .and.   @#PdFilAbsence()"				} } } )
		aAdd( aDadosSXB, { {"RCHSF ", "7", "01", "  "}, { {"XB_CONTEM", "Space(FwSizeFilial())"				} } } )
		aAdd( aDadosSXB, { {"RCHSF ", "7", "02", "  "}, { {"XB_CONTEM", 'Replicate("Z",FwSizeFilial())'				} } } )
		aAdd( aDadosSXB, { {"TM4"	, "3", "01", "01"}, { {"XB_CONTEM",  "01#MDTSXBSBI('TM4','MDTA020','MDT020SXB()')" , "01#MDTSXBSBI('TM4','MDTA020','MDTA020SXB()')"   } } } )
		aAdd( aDadosSXB, { {"CCHRGE", "4", "01", "02"}, { {"XB_CONTEM", "SUBSTR(CCH_CODIGO,2,3)", "CCH_CODIGO"} } } )
		aAdd( aDadosSXB, { {"CCHRGE", "4", "02", "02"}, { {"XB_CONTEM", "SUBSTR(CCH_CODIGO,2,3)", "CCH_CODIGO"} } } )
		aAdd( aDadosSXB, { {"CCHRGE", "9", "01", "AC"}, { {"XB_CONTEM", "" } } } )
		aAdd( aDadosSXB, { {"RCH   ", "7", "01", "  "}, { {"XB_CONTEM", "space(FwSizeFilial())" } } } )
		aAdd( aDadosSXB, { {"RCH   ", "7", "02", "  "}, { {"XB_CONTEM", "Replicate('Z',FwSizeFilial() )" } } } )
		aAdd( aDadosSXB, { {"RCH01 ", "7", "01", "  "}, { {"XB_CONTEM", "space(FwSizeFilial())" } } } )
		aAdd( aDadosSXB, { {"RCH01 ", "7", "02", "  "}, { {"XB_CONTEM", "Replicate('Z',FwSizeFilial() )" } } } )
		aAdd( aDadosSXB, { {"SV7   ", "5", "01", "  "}, { {"XB_CONTEM", "SV7->V7_COD", "V7_COD" } } } )
		aAdd( aDadosSXB, { {"RCHAUS", "7", "01", "  "}, { {"XB_CONTEM", "Space(FwSizeFilial())" } } } )
		aAdd( aDadosSXB, { {"RCHAUS", "7", "02", "  "}, { {"XB_CONTEM", "Replicate('Z',FwSizeFilial())" } } } )

		EngSXB117( aDadosSXB )
	EndIf

//SX3
	If FindFunction("ENGSX3117")

		If cPaisLoc == "MEX"
			aAdd( aDadosSX3, { { 'RG_PERIODO'}, { { 'X3_VALID', 'ExistCpo("RCH",M->RG_PROCES+M->RG_PERIODO)',  } } } )
		EndIf
		aAdd( aDadosSX3, { { 'RGB_CONVOC'}, { { 'X3_VALID', 'EXISTCPO("SV7",,2)',  } } } )
		AtualizaCamposCTT()

		Aadd ( aDadosSX3, { { 'RA_CODFUNC'}, { { 'X3_USADO', X3TreatUso("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  x      xxxxxxxxxxxxx x xxx   x  x    x  x      xx       x       x x     x     xxx       ") }, { 'X3_RESERV', "‡€"} } } )
		Aadd ( aDadosSX3, { { 'QB_DESCCC'	}, { { 'X3_RELACAO'	, 'iif(Inclui," ",fDesc("CTT",SQB->QB_CC,"CTT_DESC01") )'} } }  )
		Aadd ( aDadosSX3, { { 'RA_MEMOTCF' }, { { 'X3_RELACAO',  'If(inclui,"",   Iif( Empty(SRA->RA_TCFMSG), "" ,MSMM(SRA->RA_TCFMSG,80))  )' } } }  )
		//RT_TIPPROV versao 12 = '1=Fer.Venc.;2=Fer.Prop.;3=13o.Sal.;4=14o.Sal.;5=Mes Ferias;6=Mes 13o.;7=Rec.Venc.;8=Rec.Prop.;9=Plr;A=Mes PLR'
		Aadd ( aDadosSX3, { { 'RT_TIPPROV' }, { { 'X3_CBOX',  '1=Fer.Venc.;2=Fer.Prop.;3=13o.Sal.;4=14o.Sal.;5=Mes Ferias;6=Mes 13o.;7=Rec.Venc.;8=Rec.Prop.;9=Plr;A=Mes PLR' } , { 'X3_VALID',  'Pertence("123456789A")' }} }  )
		If lDicInDdb
			Aadd ( aDadosSX3, { { 'RH_SALMIN' }, { { 'X3_USADO',  X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ") }, { 'X3_RESERV', X3TreatUso("  x x           ") } } } )
			Aadd ( aDadosSX3, { { 'RH_SALMIND'}, { { 'X3_USADO',  X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ") }, { 'X3_RESERV', X3TreatUso("  x x           ") } } } )
		Else
			Aadd ( aDadosSX3, { { 'RH_SALMIN' }, { { 'X3_USADO', "€€€€€€€€€€€€€€ " }, { 'X3_RESERV', "”€" } } } )
			Aadd ( aDadosSX3, { { 'RH_SALMIND'}, { { 'X3_USADO', "€€€€€€€€€€€€€€ " }, { 'X3_RESERV', "”€" } } } )
		EndIf
		If lDicInDdb
			aAdd(aDadosSX3, {{ 'PA_TOLASAI'},	{{ 'X3_USADO'	,	"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     " } } } )
		Else
			aAdd(aDadosSX3, {{ 'PA_TOLASAI'},	{{ 'X3_USADO'	,	"€€€€€€€€€€€€€€ " } } } )
		Endif
		If lDicInDdb
			Aadd ( aDadosSX3, { { 'RGB_FILIAL' }, { { 'X3_USADO',  "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     " }, { 'X3_VISUAL', "A" } } } )
		Else
			Aadd ( aDadosSX3, { { 'RGB_FILIAL' }, { { 'X3_USADO',  "€€€€€€€€€€€€€€ " }, { 'X3_VISUAL', "A" } } } )
		Endif
		Aadd( aDadosSX3, { { 'RA_TPPREVI' }, { { 'X3_RESERV', X3TreatUso(" xxxx           ") } } } )
		Aadd( aDadosSX3, { { 'R3_ANTEAUM' }, { { 'X3_USADO'	, X3TreatUso("x      xx       x       x       x       x       x       x       x       x       x       x       x       x       x       ") } } } )
		If lDicInDdb
			aAdd(aDadosSX3, {{ 'RCU_MAT'},	{{ 'X3_USADO'	,	"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x  x    " } } } )
		Else
			aAdd(aDadosSX3, {{ 'RCU_MAT'},	{{ 'X3_USADO'	,	X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x  x    ") } } } )
		Endif

		//DEVIDO AOS CAMPOS ABAIXO NÃO ESTAREM COM AS SUAS INFORMAÇÕES DE USO DEVIDAMENTE CONFIGURADOS, FOI NECESSÁRIO INCLUIR A ESTE FONTE TODOS OS CAMPOS CRIADOS.
		Aadd ( aDadosSX3, { { 'RAW_PROCES' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_F3',  'RCJ' },{ 'X3_BROWSE',  'S' },;
												{ 'X3_VISUAL',  'A' },{ 'X3_CONTEXT',  'R' },  { 'X3_RESERV', IIF(lDicInDdb,"    x x         ",'…€') } } } )
		Aadd ( aDadosSX3, { { 'RAW_SEMANA' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") },	{ 'X3_RELACAO',  'RCNUMPGINIT()' }, ;
												{ 'X3_F3',  'RCH01' },{ 'X3_BROWSE',  'S' },{ 'X3_VISUAL',  'A' },{ 'X3_CONTEXT',  'R' },  { 'X3_RESERV', IIF(lDicInDdb,"    x x         ",'…€') } } }  )
		Aadd ( aDadosSX3, { { 'RAW_ROTEIR' }, { { 'X3_USADO',IIF(lDicInDdb,"x 	  x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_F3',  'SRY' }, { 'X3_BROWSE',  'S' } ,;
												{ 'X3_VISUAL',  'A' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',  IIF(lDicInDdb,"    x x         ",'…€') } } } )
		Aadd ( aDadosSX3, { { 'R3_INTGTAF' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_BROWSE',  'N' } ,;
												{ 'X3_VISUAL',  'A' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',  IIF(lDicInDdb,"  x x           ",'†€') } } } )
		Aadd ( aDadosSX3, { { 'R7_INTGTAF' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_BROWSE',  'N' } ,;
												{ 'X3_VISUAL',  'A' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',  IIF(lDicInDdb,"  x x           ",'†€') } } } )
		Aadd ( aDadosSX3, { { 'R8_INTGTAF' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_BROWSE',  'N' } ,;
												{ 'X3_VISUAL',  'A' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',  IIF(lDicInDdb,"  x x           ",'†€') } } } )
		Aadd ( aDadosSX3, { { 'R8_TPEFDAN' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_BROWSE',  'N' } ,;
												{ 'X3_VISUAL',  'V' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',  IIF(lDicInDdb,"  x x           ",'†€') } } } )
		If SR8->(ColumnPos( "R8_TPPROC")) > 0
			Aadd ( aDadosSX3, { { 'R8_EFDRETR' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€€") }, { 'X3_BROWSE',  'N' } ,;
													{ 'X3_VISUAL',  'A' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',  IIF(lDicInDdb,"    x           ",'€€') } } } )
		Else
			Aadd ( aDadosSX3, { { 'R8_EFDRETR' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_BROWSE',  'N' } ,;
													{ 'X3_VISUAL',  'A' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',  IIF(lDicInDdb,"  x x           ",'†€') } } } )
		Endif
		Aadd ( aDadosSX3, { { 'R8_ORIGALT' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_BROWSE',  'N' } ,;
												{ 'X3_VISUAL',  'A' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',  IIF(lDicInDdb,"  x x           ",'†€') } } } )
		Aadd ( aDadosSX3, { { 'R8_NRPRCJU' }, { { 'X3_USADO',IIF(lDicInDdb,"x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ","€€€€€€€€€€€€€€ ") }, { 'X3_BROWSE',  'N' } ,;
												{ 'X3_VISUAL',  'A' },  { 'X3_CONTEXT',  'R' },  { 'X3_RESERV',IIF(lDicInDdb,"  x x           ",'†€') } } } )

		dbSelectArea("SRJ")
		aCMPSRJ := {"RJ_ACUM","RJ_CTESP","RJ_DEDEXC","RJ_LEI","RJ_DTLEI","RJ_SIT"}
		For nS := 1 To Len(aCmpSRJ)
			If SRJ->(ColumnPos(aCmpSRJ[nS])) > 0
				If lDicInDdb
					Aadd ( aDadosSX3, { { aCmpSRJ[nS] }, { { 'X3_USADO',  X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ") } } } )
				Else
					Aadd ( aDadosSX3, { { aCmpSRJ[nS] }, { { 'X3_USADO', "€€€€€€€€€€€€€€ " } } } )
				EndIf
			Endif
		Next nS

		dbSelectArea("SR8")
		If SR8->(ColumnPos("R8_DNAPLIC")) > 0
			Aadd ( aDadosSX3, { { 'R8_PER' }, { { 'X3_F3', "RCHAUS" } } } )
		EndIf

		If SR8->(ColumnPos("R8_OBSAFAS")) > 0
			If lDicInDdb
				Aadd ( aDadosSX3, { { 'R8_OBSAFAS' }, { { 'X3_USADO',  X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ") } } } )
			Else
				Aadd ( aDadosSX3, { { 'R8_OBSAFAS' }, { { 'X3_USADO', "€€€€€€€€€€€€€€ " } } } )
			EndIf
		Endif

		If cPaisLoc == "BRA"  .And. ChkFile("RS9")
			dbSelectArea("RS9")
			If RS9->( ColumnPos( "RS9_SEG")) > 0 //Remover a obrigatoriedade do campo RS9_SEG
				If lDicInDdb
					Aadd ( aDadosSX3, { { 'RS9_SEG' }, { { 'X3_RESERV', X3TreatUso("x    x  x       ") } ,  { 'X3_WHEN', 'SRA->RA_TPPREVI == "2"   ' } } } )
				Else
					Aadd ( aDadosSX3, { { 'RS9_SEG   ' }, { { 'X3_RESERV', "„€" }, { 'X3_WHEN', 'SRA->RA_TPPREVI == "2"   ' } } } )
				EndIf
			EndIf
			If RS9->( ColumnPos( "RS9_PROES")) > 0
				Aadd ( aDadosSX3, { { 'RS9_PROES' }, { { 'X3_CBOX', "1=Normal;2=Decorrente de Decisão Judicial" }, { 'X3_CBOXSPA', "1=Normal;2=Resultante de decisión judicial" }, { 'X3_CBOXENG', "1=Normal;2=Due to legal decision" }, { 'X3_VALID', "PERTENCE('12')" } } } )
			EndIf
		EndIf

		dbSelectArea("SRG")
		If SRG->( ColumnPos( "RG_PDRESC")) > 0
			If lDicInDdb
				Aadd ( aDadosSX3, { { 'RG_PDRESC' }, { { 'X3_USADO',  X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ") },{ 'X3_RESERV', X3TreatUso("x    x  x       ") } } } )
			Else
				Aadd ( aDadosSX3, { { 'RG_PDRESC' }, { { 'X3_USADO', "€€€€€€€€€€€€€€ " } , { 'X3_RESERV', "„€" } } } )
			EndIf
		EndIf

		dbSelectArea("SRA")
		If SRA->( ColumnPos( "RA_TPJORNA")) > 0
			Aadd ( aDadosSX3, { { 'RA_TPJORNA' }, { { 'X3_RESERV',  X3TreatUso(" xxxx           ") }, { 'X3_CBOX', "1=Submetidos a Horario de Trabalho;2=Atividade Externa especificada;3=Funções especificadas;4=Tele Trabalho" }, { 'X3_VALID', "VAZIO() .OR. PERTENCE('1234')" } } } )
		EndIf

		dbSelectArea("SR6")
		If SR6->( ColumnPos( "R6_TPJORN")) > 0
			Aadd ( aDadosSX3, { { 'R6_TPJORN' }, { { 'X3_VALID', "VAZIO() .OR. Pertence('  0001020309')" }, { 'X3_CBOX', "00=Descontinuado;01=Horario diario e folga fixos;02=12 x 36;03=horario diario fixo e folga variavel;09=Demais tipos de jornada;" } , { 'X3_CBOXSPA', "00=descatalogados;01=Horario diario y descanso fijos;02=12 x 36;03=horario diario fijo y holgura variable;09=Otros tipos de jornada;" } ,  { 'X3_CBOXENG', "00=Discontinued;01=Daily schedule and day off;02=12 x 36;03=fixed daily schedule and variable play;09=Other types of workday;" } } } )
		EndIf

		Aadd ( aDadosSX3, { { 'RV_COD'		}, { { 'X3_VALID'	, 'NaoVazio() .and. ExistChav("SRV") .and. FreeForUse("SRV",M->RV_COD) .And. !Pertence("000")' } } }  )
		Aadd ( aDadosSX3, { { 'RV_HOMOLOG'	}, { { 'X3_WHEN'	, '' } } }  )
		Aadd ( aDadosSX3, { { 'RD_DATARQ'	}, { { 'X3_PICTURE'	, '@R 9999/99' } } }  )
		Aadd ( aDadosSX3, { { 'RCF_DUTEIS'	}, { { 'X3_VALID'	, 'POSITIVO() .AND. NAOVAZIO()' } } }  )
		Aadd ( aDadosSX3, { { 'RCF_DIADSR'	}, { { 'X3_VALID'	, 'VldHrsDia(GetMemVar("RCF_DIADSR")) .AND. POSITIVO() .AND. NAOVAZIO()' } } }  )
		Aadd ( aDadosSX3, { { 'RHT_DESVER'	}, { { 'X3_RELACAO'	, 'fDesc("SRV", RHT_VERBA, "RV_DESC", Nil, RHT->RHT_FILIAL)' } } }  )
		If lDicInDdb
			Aadd ( aDadosSX3, { { 'RFI_PAIS' }, {{ 'X3_RESERV', X3TreatUso("    xx          ") }  } } )  
			Aadd ( aDadosSX3, { { 'RFI_NIFEX' }, {{ 'X3_RESERV', X3TreatUso("    xx          ") }  } } )  
		Else
			Aadd ( aDadosSX3, { { 'RFI_PAIS' }, { { 'X3_RESERV', "†€" } } } )
			Aadd ( aDadosSX3, { { 'RFI_NIFEX' }, { { 'X3_RESERV', "†€" } } } )
		Endif

		If FindFunction('fValidFtPag')
			Aadd ( aDadosSX3, { { 'RL_CGCFONT' }, { { 'X3_VISUAL', "A" }, { 'X3_RELACAO', '' }, { 'X3_F3', 'EMCNPJ' }, { 'X3_WHEN', 'nOpc == 3'}, { 'X3_VALID', "fValidFtPag()"} } } )
		Endif

		If cPaisLoc == "BRA"
			Aadd( aDadosSX3, { { 'RM_VERBA' }, { { 'X3_WHEN'	, 'RmVerbaWhen()' } } } )
			Aadd( aDadosSX3, { { 'RA_GRINRAI' }, { { 'X3_USADO'	, X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     ") } } } )
			If lDicInDdb
				Aadd( aDadosSX3, { { 'RE_DESL' }, { { 'X3_VISUAL'	, "A" }, { 'X3_USADO',  "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x x     " } } } )
			Else
				Aadd( aDadosSX3, { { 'RE_DESL' }, { { 'X3_VISUAL'	, "A" }, { 'X3_USADO',  "€€€€€€€€€€€€€€ " } } } )
			Endif
			Aadd ( aDadosSX3, { { 'RA_DEPTO' }, { { 'X3_F3', "SQB" } } } )
			If lDicInDdb
				Aadd ( aDadosSX3, { { 'RG_OBITO' }, { { 'X3_RESERV',  X3TreatUso(" xxxx           ") } } } )
			Else
				Aadd ( aDadosSX3, { { 'RG_OBITO' }, { { 'X3_RESERV',  "ž€" } } } )
			EndIf
			
			dbSelectArea("RAW")
			If RAW->( ColumnPos( "RAW_TPREC")) > 0
				Aadd ( aDadosSX3, { { 'RAW_TPREC' }, {{ 'X3_CBOX', "1=Sobre remu. por ele informada;2=Sobre a dif. entre o l.Máx do sal e a rem. de outra empresa(s);3=Não realiza desc do segurado." } , { 'X3_CBOXSPA', "1=Sobre la remu. por él informada;2=Sobre la dif entre el l.Máx del sal. de la contrib de otra3=No real. el descuento del asegur." } ,  { 'X3_CBOXENG', "1=On the remu he is informed;2=On the diff. between the max sal and the remu of another company;3=Does not discount the insured." } } } )
			EndIf
		EndIf
        
        
        Aadd ( aDadosSX3, { { 'RK_QUITAR' }, { { 'X3_CBOX',  '1=Sim;2=Não;3=Banco' } } }  )
        Aadd ( aDadosSX3, { { 'RG1_ORDEM' }, { { 'X3_VALID', 'NaoVazio() .And. ExistChav("RG1",RG1->RG1_MAT+M->RG1_ORDEM,1) .AND. fSequencia(,M->RG1_ORDEM, .T.)' } } }  )

		EngSX3117(aDadosSX3)
	Endif

//SX5
	If FindFunction("ENGSX5117")
		//AJUSTE NA DESCRIÇÃO DOS CAMPOS NA TABELA GENÉRICA DE CAUSAS DE DESLIGAMENTO
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '10' }, { { 'X5_DESCRI', 'RESCISAO COM JUSTA CAUSA INICIATIVA DO EMPREGADOR' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '11' }, { { 'X5_DESCRI', 'RESCISAO SEM JUSTA CAUSA INICIATIVA DO EMPREGADOR' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '12' }, { { 'X5_DESCRI', 'EXTINCAO DO CONTRATO DE TRABALHO INICIATIVA EMPREGADOR' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '20' }, { { 'X5_DESCRI', 'RESCISAO COM JUSTA CAUSA INICIATIVA EMPREGADO' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '21' }, { { 'X5_DESCRI', 'RESCISAO SEM JUSTA CAUSA INICIATIVA EMPREGADO' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '30' }, { { 'X5_DESCRI', 'TRANSFERENCIA COM ONUS PARA A CEDENTE' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '31' }, { { 'X5_DESCRI', 'TRANSFERENCIA SEM ONUS PARA A CEDENTE' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '40' }, { { 'X5_DESCRI', 'MUDANÇA DE REGIME TRABALHISTA' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '50' }, { { 'X5_DESCRI', 'REFORMA DE MILITAR PARA A RESERVA REMUNERADA' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '60' }, { { 'X5_DESCRI', 'FALECIMENTO' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '62' }, { { 'X5_DESCRI', 'FALECIMENTO DECORRENTE DE ACIDENTE DE TRABALHO' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '63' }, { { 'X5_DESCRI', 'FALECIMENTO DECORRENTE DE ACIDENTE DO TRABALHO DE TRAJE' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '64' }, { { 'X5_DESCRI', 'FALECIMENTO DECORRENTE DE DOENÇA PROFISSIONAL' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '70' }, { { 'X5_DESCRI', 'APOSENTADORIA POR TEMPO DE SERVICO COM RESC. CONTRATUAL' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '71' }, { { 'X5_DESCRI', 'APOSENTADORIA POR TEMPO DE SERVICO SEM RESC. CONTRATUAL' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '72' }, { { 'X5_DESCRI', 'APOSENTADORIA POR IDADE' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '73' }, { { 'X5_DESCRI', 'APOSENTADORIA POR INVALIDEZ POR ACID. DO TRABALHO' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '74' }, { { 'X5_DESCRI', 'APOSENTADORIA POR INVALIDEZ POR DOENCA PROFISSIONAL' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '75' }, { { 'X5_DESCRI', 'APOSENTADORIA COMPULSORIA' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '76' }, { { 'X5_DESCRI', 'APOSENTADORIA POR INVALIDEZ, EXCETO DECORRENTE DOENCA' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '78' }, { { 'X5_DESCRI', 'APOSENTADORIA POR IDADE, SEM RESCISÇO CONTRATUAL' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '79' }, { { 'X5_DESCRI', 'APOSENTADORIA ESPECIAL' } } } )
		aAdd( aDadosSX5, { { SX5->( xFilial("SX5") ), '27' , '80' }, { { 'X5_DESCRI', 'APOSENTADORIA ESPECIAL, SEM RESCISAO CONTRATUAL' } } } )

		EngSX5117(aDadosSX5)
	Endif

//SX7
	If FindFunction("ENGSX7117")
		aAdd( aDadosSx7, { {'RA_CODFUNC', '003' }, { { 'X7_REGRA', 'Gpea010DCargo()' } } } )
		aAdd( aDadosSx7, { {'RA_CODFUNC', '004' }, { { 'X7_REGRA', 'Gpea010CCargo()' } } } )

		EngSX7117(aDadosSX7)
	Endif

Return .T.

/*/{Protheus.doc} AtualizaCamposCTT
Atualiza campos da tabela CTT
@author Rafael R.
@since 24/05/95
/*/
Function AtualizaCamposCTT()
	If lDicInDdb
		Aadd ( aDadosSX3, { { 'CTT_LOGRTP' }, { { 'X3_USADO',  "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       " } } } )
		Aadd ( aDadosSX3, { { 'CTT_LOGRTD' }, { { 'X3_USADO',  "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       " } } } )
		Aadd ( aDadosSX3, { { 'CTT_LOGRDS' }, { { 'X3_USADO',  "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       " } } } )
		Aadd ( aDadosSX3, { { 'CTT_LOGRNR' }, { { 'X3_USADO',  "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       " } } } )
		Aadd ( aDadosSX3, { { 'CTT_COMPL' }, { { 'X3_USADO',  "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       " } } } )
		Aadd ( aDadosSX3, { { 'CTT_DCODMU' }, { { 'X3_USADO',  "x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       " } } } )
	Else
		Aadd ( aDadosSX3, { { 'CTT_LOGRTP' }, { { 'X3_USADO',  "€€€€€€€€€€€€€€€" } } } )
		Aadd ( aDadosSX3, { { 'CTT_LOGRTD' }, { { 'X3_USADO',  "€€€€€€€€€€€€€€€" } } } )
		Aadd ( aDadosSX3, { { 'CTT_LOGRDS' }, { { 'X3_USADO',  "€€€€€€€€€€€€€€€" } } } )
		Aadd ( aDadosSX3, { { 'CTT_LOGRNR' }, { { 'X3_USADO',  "€€€€€€€€€€€€€€€" } } } )
		Aadd ( aDadosSX3, { { 'CTT_COMPL' }, { { 'X3_USADO',  "€€€€€€€€€€€€€€€" } } } )
		Aadd ( aDadosSX3, { { 'CTT_DCODMU' }, { { 'X3_USADO',  "€€€€€€€€€€€€€€€" } } } )
	Endif

	Aadd ( aDadosSX3, { { 'CTT_TPLOT' },	{ { 'X3_ORDEM',  '70' } } } )
	Aadd ( aDadosSX3, { { 'CTT_DTPLO' },	{ { 'X3_ORDEM',  '71' } } } )
	Aadd ( aDadosSX3, { { 'CTT_NOME' },	{ { 'X3_ORDEM',  '72' } } } )
	Aadd ( aDadosSX3, { { 'CTT_TIPO' },	{ { 'X3_ORDEM',  '73' } } } )
	Aadd ( aDadosSX3, { { 'CTT_CEI' }, 	{ { 'X3_ORDEM',  '74' } } } )
	Aadd ( aDadosSX3, { { 'CTT_TIPO2' }, 	{ { 'X3_ORDEM',  '75' } } } )
	Aadd ( aDadosSX3, { { 'CTT_CEI2' }, 	{ { 'X3_ORDEM',  '76' } } } )
	Aadd ( aDadosSX3, { { 'CTT_ENDER' },	{ { 'X3_ORDEM',  '77' } } } )
	Aadd ( aDadosSX3, { { 'CTT_BAIRRO' },	{ { 'X3_ORDEM',  '78' } } } )
	Aadd ( aDadosSX3, { { 'CTT_CEP' }, 	{ { 'X3_ORDEM',  '79' } } } )
	Aadd ( aDadosSX3, { { 'CTT_ESTADO' },	{ { 'X3_ORDEM',  '80' } } } )
	Aadd ( aDadosSX3, { { 'CTT_CODMUN' }, 	{ { 'X3_ORDEM',  '81' } } } )
	Aadd ( aDadosSX3, { { 'CTT_MUNIC' }, 	{ { 'X3_ORDEM',  '82' } } } )
	Aadd ( aDadosSX3, { { 'CTT_FPAS' }, 	{ { 'X3_ORDEM',  '83' } } } )
	Aadd ( aDadosSX3, { { 'CTT_CODTER' }, 	{ { 'X3_ORDEM',  '84' } } } )
	Aadd ( aDadosSX3, { { 'CTT_PEREMP' },	{ { 'X3_ORDEM',  '85' } } } )
	Aadd ( aDadosSX3, { { 'CTT_PERFPA' },	{ { 'X3_ORDEM',  '86' } } } )
	Aadd ( aDadosSX3, { { 'CTT_PERCAC' },	{ { 'X3_ORDEM',  '87' } } } )
	Aadd ( aDadosSX3, { { 'CTT_PERRAT' },	{ { 'X3_ORDEM',  '88' } } } )
	Aadd ( aDadosSX3, { { 'CTT_FAP' },		{ { 'X3_ORDEM',  '89' } } } )
	Aadd ( aDadosSX3, { { 'CTT_OCORRE' },	{ { 'X3_ORDEM',  '90' } } } )
	Aadd ( aDadosSX3, { { 'CTT_VALFAT' }, 	{ { 'X3_ORDEM',  '91' } } } )
	Aadd ( aDadosSX3, { { 'CTT_RETIDO' }, 	{ { 'X3_ORDEM',  '92' } } } )
	Aadd ( aDadosSX3, { { 'CTT_RECFAT' }, 	{ { 'X3_ORDEM',  '93' } } } )
	Aadd ( aDadosSX3, { { 'CTT_ICTPAT' }, 	{ { 'X3_ORDEM',  '94' } } } )
	Aadd ( aDadosSX3, { { 'CTT_CNAE' }, 	{ { 'X3_ORDEM',  '95' } } } )
	Aadd ( aDadosSX3, { { 'CTT_TPINCT' },	{ { 'X3_ORDEM',  '96' } } } )
	Aadd ( aDadosSX3, { { 'CTT_NRINCT' },	{ { 'X3_ORDEM',  '97' } } } )
	Aadd ( aDadosSX3, { { 'CTT_TPINPR' },	{ { 'X3_ORDEM',  '98' } } } )
	Aadd ( aDadosSX3, { { 'CTT_NRINPR' },	{ { 'X3_ORDEM',  '99' } } } )
Return()

/*/{Protheus.doc} fChkConv12
Checa preenchimento de campos P12 pelo GPECONV.
/*/
Function fChkConv12()
	Local lRet 		:= .T.
	Local aArea		:= GetArea()
	Local lTemSRA	:= .T.
	Local lTemSRD	:= .T.
	Local lRhConv := SuperGetMV("MV_RHCONV",,.F.)
	Local cOrder:= ''

	if(lRhConv)
		cOrder:= 'RA_FILIAL+RA_PROCES+RA_TNOTRAB+RA_SEQTURN+RA_REGRA+RA_MAT'		
		SRA->(dbSetOrder(RetOrder("SRA",cOrder)))	
		SRA->(dbGoTop())
		lTemSRA := (!SRA->(Eof()) .AND. Empty(SRA->RA_PROCES))	

		cOrder:= 'RD_FILIAL+RD_PROCES+RD_PERIODO+RD_SEMANA+RD_ROTEIR+RD_CC+RD_MAT'		
		SRD->(dbSetOrder(RetOrder("SRD",cOrder)))
		SRD->(dbGoTop())	
		lTemSRD := (!SRD->(Eof()) .AND. Empty(SRD->RD_PERIODO))

		if(lTemSRA .Or. lTemSRD)
			lRet := .F.
			Final("A base deve ser convertida para atender a P12. Verificar a documentação"," referente ao GPECONV disponivel no TDN no link: http://tdn.totvs.com/x/XMJhE")
		Endif
	endIf

	RestArea(aArea)
Return (lRet)


/*/{Protheus.doc} GpeMsgRH
Função para exibir a mensagem do aplicativo TOTVS Meu RH nos módulos SIGAGPE e SIGAPON 
@author jose.silveira
@since 08/03/2018
@version 12.1.17
/*/
Function GpeMsgRH()

Local oDlg
Local oChk1		:= .F.
Local lChk1		:= .F.
Local cTitulo	:= OemToAnsi(STR0001) //"NOVIDADE"
Local cLink 	:= 'http://tdn.totvs.com/pages/releaseview.action?pageId=285648322'
Local oFont1	:= TFont():New("Tahoma",,-12,.T.,.T.) 
Local cSession	:= GetPrinterSession()

//Verifica se o usuario marcou para nao visualizar a mensagem
lChkMsg := fwGetProfString(cSession,"MSG_RHOK_" + cUserName,'',.T.) == ""

If lChkMsg
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 250,760 PIXEL
	
	TSay():New( 010,010,{||OemToAnsi(STR0005)},oDlg,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK) //'O produto "Meu RH" trata-se de uma evolução dos nossos atuais portais de RH, herdando suas funcionalidades.'
	TSay():New( 025,010,{||OemToAnsi(STR0006)},oDlg,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK) //'Porém com uma melhor usabilidade e totalmente adaptável a qualquer dispositivo mobile como tablets e smartphones.'
	TSay():New( 055,010,{||OemToAnsi(STR0007)},oDlg,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK) //'Na página abaixo você encontra o passo-a-passo para instalação e configuração do aplicativo Meu RH:'
	TGet():New( 070,010,{||cLink },oDlg, 195, 09, "@!",,,,,,,.T.,,,,,,,.T.)
	
	@ 110,10 CHECKBOX oChk1 VAR lChk1 PROMPT OemToAnsi(STR0004) SIZE 100,7 PIXEL OF oDlg //"Não exibir novamente."
		
	TButton():New(070,210, OemToAnsi(STR0008), oDlg,{|| OpenMeuRH() },030,011,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Abrir Link"
	TButton():New(110,350, OemToAnsi(STR0009), oDlg,{|| oDlg:End() },26,11,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Ok"	
			
	ACTIVATE MSDIALOG oDlg CENTER 
	
	If lChk1
		fwWriteProfString(cSession,"MSG_RHOK_" + cUserName,'CHECKED',.T.)
	EndIf
	
EndIf
	
Return()

/*/{Protheus.doc} OpenTDN
Abre o navegador padrão com a página sobre o Meu RH
@author jose.silveira
@since 09/02/2018
@version 12.1.17
/*/
Static Function OpenMeuRH()
	
	cURL := "http://tdn.totvs.com/pages/releaseview.action?pageId=285648322" //Incluir o link para a pagina do Meu RH
	
	shellExecute("Open", cURL, "", "", SW_NORMAL)
	
Return