#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                 
±±ºPrograma    ³AjSXPON    ºAutor    ³Inovação - RH       º Data ³  29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ DATA      ³ Chamado     ³  MOTIVO DA ALTERACAO                ³±±
±±º            ³           ³             ³                                     ³±±
±±º            ³           ³             ³                                     ³±±
±±³            ³           ³             ³                                     ³±±
±±³Oswaldo L   ³27-04-17   ³DRHPONTP300  ³Entre os dias 24-04-17 e 26-04-17    ³±±
±±³            ³           ³             ³baixamos os fontes do TFS das pastas ³±±
±±³            ³           ³             ³MAIN, 12.1.14 e 12.1.16. Conforme    ³±±
±±³            ³           ³             ³solicitado fizemos merge delas,depois³±±
±±³            ³           ³             ³removemos alteracoes em SX           ³±±
±±³Oswaldo L   ³01-08-17   ³DRHPONTP-1415³Ajuste atributos campo R6_ABINTJ     ³±±
±±³Oswaldo L   ³15-08-17   ³DRHPONTP-1535³Ajuste novo atributos campo R6_ABINTJ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍ±±ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Main function PONLoad()
Local lRet   := .T.
Local aDadosSX3 := {}
Local lFase4 := (cPaisLoc $ "ANG*ARG*BOL*CHI*COL*COS*DOM*EQU*MEX*PER*VEN*PTG")
Local aHelpPor	 
Local aHelpEng	 
Local aHelpSpa

//Exibe a mensagem do aplicativo TOTVS Meu RH nos módulos SIGAGPE e SIGAPON
If FindFunction("GpeMsgRH")
	GpeMsgRH()
EndIf

lRet := fChkConv12()
If !lRet
 	Return
Endif

If FindFunction("ENGSX3117")

	dbSelectArea("SR6")
	If SR6->( ColumnPos("R6_ABINTJ") ) > 0
		aAdd( aDadosSX3, { { 'R6_ABINTJ'}, { { 'X3_USADO', '€€€€€€€€€€€€€€ ', NIL } , { 'X3_RESERV' , '„€', NIL }, { 'X3_RELACAO' , '', NIL }  } } )
	EndIf
	//Ajusta o combo do campo R6_TPJORN
	If SR6->( ColumnPos("R6_TPJORN") ) > 0
		Aadd ( aDadosSX3, { { 'R6_TPJORN' }, { { 'X3_VALID', "VAZIO() .OR. Pertence('  0001020309')" }, { 'X3_CBOX', "00=Descontinuado;01=Horario diario e folga fixos;02=12 x 36;03=horario diario fixo e folga variavel;09=Demais tipos de jornada;" } , { 'X3_CBOXSPA', "00=descatalogados;01=Horario diario y descanso fijos;02=12 x 36;03=horario diario fijo y holgura variable;09=Otros tipos de jornada;" } ,  { 'X3_CBOXENG', "00=Discontinued;01=Daily schedule and day off;02=12 x 36;03=fixed daily schedule and variable play;09=Other types of workday;" } } } )
	EndIf


	Aadd ( aDadosSX3, { { 'RF0_USUAR'	}, { { 'X3_VALID'	, '' } } }  )
	Aadd ( aDadosSX3, { { 'RF0_FLAG'	}, { { 'X3_VALID'	, '' } } }  )
	Aadd ( aDadosSX3, { { 'RF0_NATEST'	}, { { 'X3_VALID'	, '' } } }  )

	EngSX3117(aDadosSX3)
EndIf

If FindFunction("EngHLP117")
	aHelpPor := {}
	AAdd( aHelpPor, "Neste campo deverá ser informado se o " )
	AAdd( aHelpPor, "calculo será efetuado de forma "        )
	AAdd( aHelpPor, "aglutinada ou não, ou seja, caso a "    )
	AAdd( aHelpPor, "verba que esteja sendo calculada já "   )
	AAdd( aHelpPor, "tenha sido calculada anteriormente "    )
	AAdd( aHelpPor, "(em um outro período) as informações "  )
	AAdd( aHelpPor, "de valor e referencia poderão ser "     )
	AAdd( aHelpPor, "somadas as que foram previamente "		 )
	AAdd( aHelpPor, "calculadas (agrupados), se não o "      )
	AAdd( aHelpPor, "funcionário que já tenha sido calculado")
	AAdd( aHelpPor, " anteriormente será desprezado."		 )
	AAdd( aHelpPor, "1 = Sim 2 = Não")
	EngHLP117( "P"+".RHAGRUPEVENT.", aHelpPor, aHelpPor, aHelpPor )
EndIf

If FindFunction("ENGSX1117")
	If lFase4
		aHelpPor := { {"Informe se deve Gerar Marcacoes", "para Dias nao Trabalhados", "", "" } }
		aHelpSpa := { {"Informe si debe generar Registros", "para dias no trabajados.", "", "" } }	
		aHelpEng := { {"Enter if interval marks must be generated", "for non-worked", "days.", "" } }
	
		EngSX1117( 'PONM030', '19', 'Gera p/ Dias Nao Trab. ?' , '¿Gen. p/ dias no trab. ?' , 'Generate per Non-worked days?'	, 'MV_CHJ', 'C', 4, 0, 0, 'G', "Sr6When('"+"CDFN"+"')", '',  '', 'S', 'MV_PAR19', /*cDef01*/, /*cDefSpa1*/, /*cDefEng1*/,, /*cDef02*/, /*cDefSpa2*/, /*cDefEng2*/, /*cDef03*/, /*cDefSpa3*/, /*cDefEng3*/, /*cDef04*/, /*cDefSpa4*/, /*cDefEng4*/, /*cDef05*/, /*cDefSpa5*/, /*cDefEng5*/, aHelpPor, aHelpEng, aHelpSpa,'.RHMATD.' )
	EndIf

	aHelpPor := { {"Informe ou Selecione o Código de Regra", "Inicial para Filtro dos dados.", } }
	EngSX1117( 'PNR010    ', "31", 'Regra De ?'	, 'Regra De ?'	, 'Regra De ?'	, 'MV_CHV', 'C',  2, 	0, 0, 'G', ''				, 'SPA'	,  '', 'S', 'MV_PAR31'	,""		,""			,		,	,""			,""			,""			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, aHelpPor	,/*aHelpEng*/	,/*aHelpSpa*/ )
	aHelpPor := { {"Informe ou Selecione o Código de Regra", "Final para Filtro dos dados.", } }
	EngSX1117( 'PNR010    ', "32", 'Regra Até ?'	, 'Regra Até ?'	, 'Regra Até ?'	, 'MV_CHW', 'C',  2, 	0, 0, 'G', 'NaoVazio()'				, 'SPA'	,  '', 'S', 'MV_PAR32'	,""		,""			,""		,	,""			,""			,""			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, aHelpPor	,/*aHelpEng*/	,/*aHelpSpa*/ )
	EngSX1117( 'PNM070    ', "20", 'Agrupar eventos ?'	, 'Agrupar eventos ?'	, 'Agrupar eventos ?'	, 'MV_CHK', 'N',  1, 	0, 1, 'C', '', ''	,  '', 'S', 'MV_PAR20'	,"Sim"		,"Si"			,"Yes"		,	,"Não"			,"No"			,"No"			, /*cDef03*/		,/*cDefSpa3*/	,/*cDefEng3*/	, /*cDef04*/	,/*cDefSpa4*/	,/*cDefEng4*/	, /*cDef05*/	,/*cDefSpa5*/	,/*cDefEng5*/	, {}	,/*aHelpEng*/	,/*aHelpSpa*/ ,".RHAGRUPEVENT.")
EndIf

Return (.T.)