#include "Protheus.ch"
#include "APDM030.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ APDM030  ³ Autor ³ Eduardo Ju            ³ Data ³ 04.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geracao Automatica: PDP ou Plano de Metas                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APDM030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAAPD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³Data      ³BOPS       ³Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cecilia Car.³08/07/2014³TPZWF1     ³Incluido o fonte da 11 para a 12 e ³±± 
±±³            ³          ³           ³efetuada a limpeza.                ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function APDM030( cAlias , nReg , nOpc , lExecAuto , nTipo )

Local aArea 	:= GetArea()
Local aSays		:= {}
Local aButtons	:= {} 	//<== arrays locais de preferencia
Local nOpca 	:= 0
Local oDlg
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}
Local bSet15		:= { || NIL }
//Local bSet24		:= { || NIL }
Local lValid		:= .t.
Local cTipoIni 		:= AllTrim( SuperGetMV( "MV_APDCPDP", .F., "1") )

DEFAULT nTipo	:= 0	//Sem Filtro

Private cCadastro 	:= ""

If ( nTipo == 1 )   	//PDP (Plano de Desenvolvimento Pessoal)

	cCadastro	:= OemToAnsi( STR0001 )	//"Geração Automática do Plano de Desenvolvimento Pessoal"
	AADD(aSays,OemToAnsi(STR0003)+" "+OemToAnsi(STR0004)+" "+OemToAnsi(STR0006))	//"Este programa tem a finalidade de Gerar o Plano de"###"Desenvolvimento Pessoal"###"aos participantes, de acordo com o criterio estabelecido."

ElseIf ( nTipo == 2 )	//Plano de Metas

	cCadastro	:= OemToAnsi( STR0002 )	//"Geração Automática do Plano de Metas"
	AADD(aSays,OemToAnsi(STR0003)+" "+OemToAnsi(STR0005)+" "+OemToAnsi(STR0006))	//"Este programa tem a finalidade de Gerar o Plano de"###"Metas"###"aos participantes, de acordo com o criterio estabelecido."

EndIf

AADD(aSays,OemToAnsi(STR0035) )	//"Os avaliadores serão definidos pela hierarquia conforme a opção selecionada pelo usuário na pergunta 'Avaliadores'."
AADD(aSays,OemToAnsi(STR0036)+" '"+cTipoIni+"', "+OemToAnsi(STR0037)+(If(cTipoIni=='1',OemToAnsi(STR0039),OemToAnsi(STR0038))) ) //"O parâmetro MV_APDCPDP, atualmente com conteúdo"+" '" + cTipoIni + "', "+"define que a atribuição da manutenção ficará a cargo do " + "Avaliado." ou "Avaliador."

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]	:=	(aAdvSize[5]/100) * 70	//horizontal
aAdvSize[6]	:=  (aAdvSize[6]/100) * 50	//Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*50), (((aObjSize[1,4])/100)*62) }	//1,3 Vertical /1,4 Horizontal

Pergunte("APDM30",.F.)

//Retirar posteriormente, junto com a retirada do COLUMNPOS
If len(TamSX1("APDM30","04")) == 0
	mv_par04 := 3 //Mentor
EndIf

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg TITLE TITLE OemToAnsi( STR0001 ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF GetWndDefault() PIXEL //"Pesquisar"

	@ aGdCoord[1]+5 , aGdCoord[2]	GROUP oGroupCalc TO (aGdCoord[3]/1.5),aGdCoord[4]+10  LABEL "" OF oDlg PIXEL //"Selecione o Objeto da Pesquisa"
	oGroupCalc:oFont:=oFont

	@ aGdCoord[1]+20,aGdCoord[2]+4 Say OemToAnsi( aSays[1] ) Size 900,07 Pixel Font oFont Color CLR_BLUE
	@ aGdCoord[1]+32,aGdCoord[2]+4 Say OemToAnsi( aSays[2] ) Size 900,07 Pixel Font oFont Color CLR_BLUE
	@ aGdCoord[1]+44,aGdCoord[2]+4 Say OemToAnsi( aSays[3] ) Size 900,07 Pixel Font oFont Color CLR_BLUE

	aButtons	:=	{;
					{"Perguntas" ,{ || Pergunte("APDM30",.T. ) },STR0024,STR0024};
					}
		
	oDlg:bSet15 := { |o| nOpca := 1,IF(gpconfOK(),oDlg:End(),nOpca:=0) }
	bSvSet15 := SetKey( 15 , oDlg:bSet15 )
	
	bSvSet24 := SetKey( 24 , { || oDlg:End() } )

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg , oDlg:bSet15 , { || oDlg:End() } , NIL , aButtons )

If mv_par04 == 1
	If empty(mv_par05)
		Aviso( OemToAnsi(STR0009), OemToAnsi(STR0026), { "OK" } )	//"Atenção"#"O preenchimento do código da visão é obrigatório quando a pergunta Avaliadores for preenchida como Visão."		
		lValid := .f.	
	EndIf
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lValid .and. nOpca == 1
	If nTipo == 1
			APD030Processa(STR0001)//"Geração Automática do Plano de Desenvolvimento Pessoal"
		ElseIf nTipo == 2
			APD030Processa(STR0002)//"Geração Automática do Plano de Desenvolvimento Pessoal"
	Endif	
EndIf

dbSelectArea("RD0")	//Pessoas/Participantes
dbSelectArea(1)

dbSelectArea("RDI")	//Tipos de Objetivos 
dbSetOrder(1)
             
dbSelectArea("RDU")	//Periodos de Metas/Objetivos
dbSetOrder(1)

dbSelectArea("RDV")	//Cabecalho do Plano de Metas/PDP
dbSetOrder(1)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³APDM031   ³ Autor ³ Eduardo Ju            ³ Data ³ 04.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao Automatica do Plano de Desenvolvimento Pessoal     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APDM030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAPD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function APDM031( cAlias , nReg , nOpc )
Return( APDM030( cAlias , nReg , nOpc , NIL ,  1 ) )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³APDM032   ³ Autor ³ Eduardo Ju            ³ Data ³ 04.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao Automatica do Plano de Metas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APDM030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAPD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function APDM032( cAlias , nReg , nOpc )
Return( APDM030( cAlias , nReg , nOpc , NIL ,  2 ) )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³APD030Proc³ Autor ³ Eduardo Ju            ³ Data ³ 29.09.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento da Geracao Automatica                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APDM030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAPD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function APD030Processa(cTitulo)
	
	Local cCodAdo		:= ""
	Local cTipObj		:= ""
	Local cPeriodo		:= ""
	Local cCriterio		:= ""
	Local cCodVis		:= ""
	Local aRD0Crit		:={}
	Local aRD0Aux		:={}
	Local aLogCriterio 	:={}
	Local cRdtDescDet	:=""
	Local lSave			:=.T.
	Local lContinua		:= .T.
	Local nX
	Local cMsgRet		:= ""
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carregando as Perguntas 									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTipObj		:= mv_par01	//Codigo do Tipo de Objetivo a ser gerado aos Participantes
	cPeriodo	:= mv_par02	//Codigo do Periodo
	cCriterio	:= mv_par03	//Filtro por Criterio


	
	If mv_par04 == 1
		cMsgRet:= STR0031 //"NÃO ENCONTRADO O SUPERIOR NA VISÃO"
	Elseif mv_par04 == 2
		cMsgRet:= STR0032 //"NÃO ENCONTRADO O RESPONSÁVEL DO DEPARTAMENTO"
	Else
		cMsgRet:= STR0033 //"NÃO ENCONTRADO O MENTOR NO CADASTRO DESTE PARTICIPANTE"
	EndIf
	dbSelectArea("RDI")	//Tipo de Objetivos
	dbSelectArea(1)
	
	If RDI-> ( dbSeek(xFilial("RDI")+mv_par01) )
		cCodVis:=RDI->RDI_VISAO
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Avaliar todos os participantes(RD0)                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("RD0")
	dbSetorder(1)
	RD0->( dbGotop() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criterio                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Proc2BarGauge(;
		{ || aRD0Crit:=aClone(APDParCrit(cCriterio, cCodVis,@cRdtDescDet)) },;		//Acao a ser Executada
	STR0017,; //"Selecionando os registros"  									//Titulo do Dialogo
	NIL,;									   									//Mensagem para a 1a. BarGauge
	NIL,;
		.T.,;
		.T.,;
		.T.,;
		.T.;
		)
	
	For nX:= 1 to Len(aRD0Crit)
		
		aadd( aRD0Aux, { aRD0Crit[nX,1], aRD0Crit[nX,2], aRD0Crit[nX,3], aRD0Crit[nX,4],;
			aRD0Crit[nX,5], '', '', cMsgRet  } )
		APD030ADO(aRD0Aux[nX])
	Next nX
	
	
	aEval(aRD0Aux,{|x|	if ( !Empty(x[6]), x[7]:= Posicione("RD0",1,xFilial("RD0")+x[6],"RD0_NOME"), x[7]:= '' ),7,1})	

	aRD0Crit := {}
	For nX := 1 to len(aRD0Aux)
		If aRD0Aux[nX,6] <> '__ULTIMO__'
			aadd(aRD0Crit,aRD0Aux[nX])
		EndIf
	Next nX
	
	If !Empty(aRD0Crit).and.(ascan(aRD0Crit,{|X|!Empty(x[2])})<>0)
		aAdd( aLogCriterio , STR0034)// "Filial   Participante Nome                           Nome do Avaliador              Observações"
		aAdd( aLogCriterio ,            "-------- ------------ ------------------------------ ------------------------------ -----------------------------------------------------------" )
		
		RD0->(dbsetorder(1))
		
		For nX :=1 to Len(aRD0Crit)
			If Empty(aRD0Crit[nX,2])
				Loop
			Endif
			//Posiciona no registro do Avaliador
			RD0->( dbseek(xFilial("RD0")+aRD0Crit[nX,6]) )
			cNomeDor := RD0->RD0_NOME
			
			//Posiciona no registro do Avaliado
			RD0->( dbgoto(aRD0Crit[nX,4]) )
			
			/*/
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³Obtem as Informacoes do RD0            					   ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
			If Empty(aRD0Crit[nX,6])
				aAdd( aLogCriterio , PADR(RD0->RD0_FILIAL,8)+" "+PADR(RD0->RD0_CODIGO,12)+" "+PADR(RD0->RD0_NOME,30)+" "+PADR(cNomeDOR,30)+" "+aRD0Crit[nX,8] )
				lContinua	:= .F.
			Else
				aAdd( aLogCriterio , PADR(RD0->RD0_FILIAL,8)+" "+PADR(RD0->RD0_CODIGO,12)+" "+PADR(RD0->RD0_NOME,30)+" "+PADR(cNomeDOR,30) )
			EndIf
	

		Next nX
		
		if !lContinua
			Aviso( OemToAnsi(STR0028), OemToAnsi(STR0027), { "OK" } ) 
		Endif
		
		MsAguarde( { || fMakeLog( { aLogCriterio } , { STR0020 + cRdtDescDet} , NIL , .T. , FunName() , NIL , "G" , "L" , NIL , .F. ) } , STR0020 )    //"Registros selecionados pelo Criterio "
		
		If lContinua .And. MsgYesNo(STR0021 )//"Confirma gravaçao para os participantes"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravacao dos PDP para os participantes selecionado			  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Proc2BarGauge(;
				{ || APD030Save(aRD0Crit,cTipObj,cPeriodo) },;		//Acao a ser Executada
			STR0022,;//"Gravando os registros"	//Titulo do Dialogo
			NIL,;												//Mensagem para a 1a. BarGauge
			NIL,;
				.T.,;
				.T.,;
				.T.,;
				.T.;
				)
		EndIf
	Else
		MsgInfo(STR0023)//"Nenhum registro encontrado"
	EndIf
	MsgInfo(OemToAnsi(STR0008))		//Fim do Processamento
Return Nil


	
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³APD030Save³ Autor ³ Microsiga             ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao do Plano 				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APD030Save(void)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAPD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function APD030Save(aRD0Crit,cTipObj,cPeriodo)
	Local nX
	Local cCodAdo
	Local cCodDor
	Local cTipoIni 	:= AllTrim( SuperGetMV( "MV_APDCPDP", .F., "1") )
	Local cCodAval	:= ""
	Local lSave		:=.T.
	
	For nX :=1 to Len(aRD0Crit)
		If Empty(aRD0Crit[nX,2])
			Loop
		Endif
		RD0->( dbgoto(aRD0Crit[nX,4]) )
		
		cCodAdo	:=	aRD0Crit[nX,2] 	//Codigo do Participante/Avaliado
		cCodDor :=  aRD0Crit[nX,6] 	//Codigo do Avaliador

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Participante ja esta com Plano cadastrado       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("RDV")
		dbSetorder(1)
		lSave:=.T.
		If dbSeek(xFilial("RDV")+cCodado+cTipObj+cCodDor)
			While xFilial("RDV")+cCodado+cTipObj+cCodDor == RDV->RDV_FILIAL+RDV->RDV_CODPAR+RDV->RDV_CODOBJ+RDV->RDV_CODDOR
				If RDV_CODPER = cPeriodo
					lSave:=.F.
				EndIf
				RDV->(dbSkip())
			End
		EndIf
		If lSave
			RecLock("RDV",.T.)
			Replace RDV_FILIAL With xFilial("RDV")
			Replace RDV_CODPAR With cCodAdo
			Replace RDV_CODDOR With cCodDor
			Replace RDV_CODOBJ With cTipObj
			Replace RDV_CODPER With cPeriodo
			Replace RDV_STATUS With cTipoIni
			RDV->(MsUnlock())
		EndIf
	Next nX
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RdiSxbFilt³ Autor ³ Eduardo Ju            ³ Data ³ 05.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtro da Consulta Padrao Tipos de Objetivos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APDM030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAAPD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RdiSxbFilter()

Local cRet	:= "@#.T.@#"

If funname() == "APDM031"	// Plano de Desenvolvimento Pessoal
	cRet	:= "@#"
	cRet	+= "RDI->RDI_TIPO = '1'"
	cRet	+= "@#"
ElseIf funname() == "APDM032"	//Plano de Metas
	cRet	:= "@#"
	cRet	+= "RDI->RDI_TIPO = '2'"
	cRet	+= "@#"
EndIf

Return (cRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³APDM3001	³ Autor ³ Eduardo Ju            ³ Data ³ 05.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do Tipo de Objetivo informado SX1                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APDM030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SX1 - 'APDM30' - Ordem 01 - 'Tipo de Objetivo'             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
//Function APDM30Sx101Vld()	//Nomenclatura da Funcao: GrupoSX1OrdemVld()
Function APDM3001()
                                                    
Local lValid	:=	.T.
Local aSaveArea := GetArea()

dbSelectArea("RDI")	//Tipo de Objetivos
dbSelectArea(1)

If !RDI-> ( dbSeek(xFilial("RDI")+mv_par01) )
	Aviso( OemToAnsi(STR0009), OemToAnsi(STR0010), { "OK" } )//"Atenção"#"Tipo do Objetivo não cadastrado."		
	lValid	:= .F.
Else
	If funname() == "APDM031" .And. RDI->RDI_TIPO == "2"	// Plano de Desenvolvimento Pessoal
		Aviso( OemToAnsi(STR0009), OemToAnsi(STR0011) + " " + OemToAnsi(STR0012), { "OK" } )	//"Atenção"#"Tipo Objetivo Inválido. Informe somente Tipo de Objetivo"#"'Plano'"		
		lValid	:=	.F. 
	ElseIf funname() == "APDM032" .And. RDI->RDI_TIPO == "1" 	//Plano de Metas
		Aviso( OemToAnsi(STR0009), OemToAnsi(STR0011) + " " + OemToAnsi(STR0013), { "OK" } )	//"Atenção"#"Tipo Objetivo Inválido. Informe somente Tipo de Objetivo"#"'Meta'"	
		lValid	:=	.F. 
	EndIf 	
EndIF

RestArea(aSaveArea)

Return lValid  


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ APDM3002 ³ Autor ³ Emerson Grassi Rocha  ³ Data ³ 14/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do Periodo informado SX1                 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APDM030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SX1 - 'APDM30' - Ordem 01 - 'Tipo de Objetivo'             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function APDM3002()	//Nomenclatura da Funcao: GrupoSX1+Ordem()

Local lValid := .T.                                                    
Local aSaveArea := GetArea()

dbSelectArea("RDU")  	//Periodos
dbSelectArea(1)

If !RDU-> ( dbSeek(xFilial("RDU")+mv_par02) )

	Aviso( OemToAnsi(STR0009), OemToAnsi(STR0015), { "OK" } )	//"Atenção"#"Periodo não cadastrado."		
	lValid	:= .F.
Else
	If ( funname() == "APDM031" .And. RDU->RDU_TIPO != "2" .Or.;	//Plano de Desenvolvimento Pessoal
		funname() == "APDM032" .And. RDU->RDU_TIPO != "3" ) 		//Plano de Metas  
		
		Aviso( OemToAnsi(STR0009), OemToAnsi(STR0016), { "OK" } )	//"Atenção"#"Periodo não pertence ao Tipo de Objetivo selecionado."		
		lValid	:=	.F. 
	EndIf 	
EndIF

RestArea(aSaveArea)
Return( lValid )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ APD030ADO ³ Autor ³ Eduardo Ferreira  ³ Data ³ 01/06/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca do Superior do Avaliado	                		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ APDM030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ APD030ADO = aRD0Crit							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function APD030ADO(aRegAval)
	
	Local cMsgErro	:= ""
	Local cResp		:= "(RDE->RDE_RESP == '1')" //1-Sim
	Local aArea		:= GetArea()
	Local nX		:= 0
	Local aRet		:= {}
	Local aCodAval	:= {}
	Local aRdeCodRd0:= {}
	Local cSeek		:= ''
	
	aRegAval[7]	:= STRTRAN(aRegAval[7], '%avaliador%', 'aRegAval[6]')
	
	Do Case
	Case MV_PAR04 == 1
		dbSelectArea("RDE")
		RDE->(	dbSetOrder(3)	) //RDE_FILIAL+RDE_CODPAR+RDE_CODVIS+RDE_ITEVIS
		cSeek := xFilial("RDE")+aRegAval[2]+mv_par05
		If RDE->(dbSeek(cSeek))
			While RDE->(!eof()) .and. RDE->(RDE_FILIAL+RDE_CODPAR+RDE_CODVIS) == cSeek
				If RDE->RDE_STATUS = '1'
					aRegAval[6] := ApdaDorNivel( RDE->RDE_ITEVIS, xFilial("RDE"), MV_PAR05 , "2", 1 ,aRdeCodRd0,,cResp)
					If aRegAval[6]=="__NoExistItem__"
						aRegAval[6]:= "" 
						RD4->(dbsetorder(1))
						If RD4->(dbseek(xFilial("RD4")+MV_PAR05+RDE->RDE_ITEVIS)) .and. RD4->RD4_TREE == '000000'
							aRegAval[6]:= "__ULTIMO__" 
						EndIf
					EndIf
					exit
				EndIf
				RDE->(dbskip())
			EndDo
		Else
			aRegAval[6]:= ""
		EndIf
	Case mv_par04 == 2
		If 	Participant(aRegAval[2], aRet)
			If Len(aRet) == 10
				dbSelectArea("SQB")
				SQB->(DbSetOrder(1))//QB_FILIAL+QB_DEPTO
				dbSelectArea("RDZ")
				RDZ->(DbSetOrder(1))//RDZ_FILIAL+RDZ_EMPENT+RDZ_FILENT+RDZ_ENTIDA+RDZ_CODENT+RDZ_CODRD0
				If SQB->(dbSeek(xFilial("SQB")+aRet[8]))
					If RDZ->(DbSeek(xFilial("RDZ")+ cEmpAnt+SQB->QB_FILRESP+'SRA'+SQB->QB_FILRESP+SQB->QB_MATRESP))
						aRegAval[6]	:=	RDZ->RDZ_CODRD0
					EndIf
				EndIf
			Else
				aRegAval[8]	:= STR0029 + aRegAval[2] + STR0030 //"Participante:'"#"' possui duplo vinculo, ou será necessário buscar apenas os funcionários admitidos."
			EndIf
		EndIf
	OTHERWISE
		aRegAval[6]:= aRegAval[5]
	EndCase
	
	RestArea(aArea)
	
Return



