#INCLUDE "PROTHEUS.CH"
#INCLUDE "HEADERGD.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RSPA110.CH"     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RSPA110  ³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Fatores e Graduacao das Avaliacoes             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RSPA110()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rogerio	R. ³19/04/07³	   ³										  ³±±
±±³Pedro Eloy  ³31/08/07³126756³Feito o tratamento do percentual nao >100%³±±
±±³Pedro Eloy  ³31/08/07³      ³Incluida a funcao Rs110Pto no fonte.      ³±±
±±³Pedro Eloy  ³01/11/07³132446³Somente para a traducao.				  ³±±
±±³Eduardo Ju  ³10/01/08³137136³Permissao p/ Exclusao do Grau.  		  ³±±
±±³Leandro Dr  ³06/10/08³153424³Ajuste para correta gravacao do recno SQ2 ³±±
±±³Leandro Dr  ³28/10/08³153424³Ajuste para inclusao de fatores com qtd   ³±±
±±³            ³        ³      ³de graus diferentes.                      ³±±
±±³Leandro Dr  ³05/02/09³002790³Ajuste para correta gravacao do campo memo³±±
±±³Leandro Dr  ³13/03/09³005866³Ajuste na delecao dos dados da SQN e SQ2. ³±±
±±³Mauricio MR ³02/07/09³016350³Ajuste para nao causar error log por chave³±±
±±³            ³        ³2009  ³duplicada na inclusao de um fator.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programador  ³ Data     ³ FNC            ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³±±
±±³Rogerio R.   ³29/07/2009³00000018278/2009³Compatibilizacao dos fontes para aumento do³±±
±±³             ³          ³                ³campo filial e gestão corporativa.         ³±±
±±³Mauricio MR  ³03/09/2009³00000021551/2009³Inclusao do campo q1_filial no bloco de in-³±±
±±³             ³          ³                ³sercao de informacoes inexistentes no aHea-³±±
±±³             ³          ³                ³der da tabela SQ1.                         ³±±
±±³Jordan Laza. ³23/09/2010³00000021197/2010³Ajuste na validação de TudoOk para obrigat-³±±
±±³             ³          ³                ³oriedade do preenchimento do código fator. ³±±
±±³             ³          ³                ³Ajuste de TudoOk para não gerar error.log  ³±±
±±³             ³          ³                ³quando do "OK" sem inserção de informações.³±±
±±³Emerson Camp.³23/07/2011³00000018297/2011³Ajuste para nova interface 11. Com a apli- ³±±
±±³		        ³          ³                ³cação do parametro MV_ECMFTPP que afirma   ³±±
±±³		        ³          ³                ³ser a versão 11.5 do Protheus              ³±±
±±³Allyson M    ³08/04/2013³TGXVCU			³Ajuste na mensagem da validao de existencia³±±
±±³		        ³          ³                ³e na validacao da graduacao do fator.	    ³±±
±±³Fabio G.     ³10/07/2013³THIVN6      	³Ajuste na funcao Rs110Pto para não gerar   ³±±
±±³		        ³          ³                ³erro no inicializador padrao PMin e PMax.  ³±±
±±³Henrique V   ³05/08/2015³          TSWOWF³Ajuste para retirar limite de inclusão de r³±±
±±³             ³          ³                ³egistros por Fator na tabela SQ2           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RSPA110()
	Local cFiltra	:= ""	//Variavel para filtro
	Local aIndFil	:= {}	//Variavel Para Filtro
	
	Private bFiltraBrw := {|| Nil}		//Variavel para Filtro
	Private aRotina:= MenuDef()	
	Private cCadastro := OemToAnsi(STR0006) //"Fatores de Avaliacao e Graduacao dos Fatores"
	
	AjustaSx1()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE 						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SQ0")
	dbSetOrder(1)
	
	cFiltra 	:= CHKRH(FunName(),"SQ0","1")
	bFiltraBrw 	:= {|| FilBrowse("SQ0",@aIndFil,@cFiltra) }
	Eval(bFiltraBrw)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE						      	     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SQ0")
	dbGoTop()
	
	mBrowse(6, 1, 22, 75,"SQ0")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("SQ0",aIndFil)
	
	// Volta para 1a ordem dos Arquivos
	dbSelectArea("SQ1")
	dbSetOrder(1)
	
	dbSelectArea("SQ2")
	dbSetOrder(1)
	
	dbSelectArea("SQN")
	dbSetOrder(1)
	
	dbSelectArea("SQI")
	dbSetOrder(1)
	
	dbSelectArea("SQ4")
	dbSetOrder(1)
	
	dbSelectArea("SQ0")
	dbSetOrder(1)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RSP110Rot³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para controle dos fatores e graduacao avaliacao   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RSP110Rot(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo 								  ³±±
±±³ 		 ³ ExpN1 = Numero do registro							   	  ³±±
±±³ 		 ³ ExpN2 = Numero da opcao Selecionada					   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RSP110Rot(cAlias1, nReg, nOpcx)
	Local aSaveArea	:= GetArea()
	Local nGrava	:= 3	
	Local aSQ1Header:= {}
	Local aSQ1Cols	:= {}
	Local aSQ2Cols	:= {}
	Local lVerFat	:= .T.
	Local nCont
	Local nRegMaxSQ2:= ( 36 ^ GetSx3Cache("Q2_GRAU","X3_TAMANHO") )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis para Dimensionar Tela		                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aAdvSize		:= {}
	Local aInfoAdvSize	:= {}
	Local aObjSize		:= {}
	Local aObjCoords	:= {}		
	Local aAdv1Size		:= {}
	Local aInfo1AdvSize	:= {}
	Local aObj1Size		:= {}	
	Local aObj1Coords 	:= {}		
	Local aAdv2Size		:= {}
	Local aInfo2AdvSize	:= {}
	Local aObj2Size		:= {}	
	Local aObj2Coords 	:= {}
	
	Private aCols		:= {}
	Private aHeader 	:= {}
	Private nOpcao 		:= nOpcx
	Private lOk			:= .F.
	Private oSayCodGrupo, oGetCodGrupo, cCodGrupo	// Cod. Grupo
	Private oSayDesGrupo, oGetDesGrupo, cDesGrupo	// Desc. Grupo 
	Private oSayMinPontos, oGetMinPontos, cMinPontos // Pontos Minimo Grupo
	Private oSayMaxPontos, oGetMaxPontos, cMaxPontos // Pontos Maximo Grupo
	Private o1Get, o2Get
	Private oGrpFatores, oGrpGraduacao
	Private oDlgMain  	
	Private aSQ2All   := {}
	Private aSQ2Recno := {}
	//	aSQ2All[1] = Codigo Fator
	//	aSQ2All[2] = aCols do Fator
	
	// Verifica se existem todos os fatores de graduacao no SQV
	// Apenas quando for alteracao
	If	nOpcao == 4 
		Processa({||Rs110VerF(@lVerFat,SQ0->Q0_FILIAL,SQ0->Q0_GRUPO)},OemToAnsi(STR0012)) // "Aguarde... Verificando Fat. Avaliacao no Cad. Geral Avaliacao"
		If !lVerFat
			Help("",1,"Rs110SQ")		// Verifique os fatores de avaliacao no cadastro Geral	
			Return .F.
		EndIf	
	EndIf

	dbSelectArea("SQ1")
	dbSetOrder(1)
	dbSeek(cFilial+SQ0->Q0_GRUPO)
	
	If nOpcao == 3 		// Inclusao
		If Found()
			Help(" ",1,"A110JAEXIST")		// Neste grupo ja foi incluido alguns fatores.
			Return .F.						// selecione a opcao de alterar os fatores e incluia mais fatores neste grupo.
		EndIf
	Else
		If !Found()
			Help(" ",1,"A110NAOEXIST")		// Nao existem dados dos fatores de avaliacao para este grupo.
			Return .F.						// Selecione outro grupo.
		EndIf
	EndIf
	
	aSQ1Cols:= SQ1->(	GdMontaCols(	aSQ1Header,;
										NIL,;
										NIL,;
										NIL,;
										NIL,;
										{"Q1_GRUPO" , "Q1_DESCDET"},;
										NIL,;
										"SQ1",;
										xFilial("SQ1") + SQ0->Q0_GRUPO))

	cCodGrupo := SQ0->Q0_GRUPO		//cFator + " - " + cDescFat
	cDesGrupo := SQ0->Q0_DESCRIC	//SQ0->Q0_GRUPO+ " - " +SQ0->Q0_DESCRIC
	cMinPontos := Str(SQ0->Q0_PMIN,7,3)
	cMaxPontos := Str(SQ0->Q0_PMAX,7,3)
	
	aSQ2Cols:= GdMontaCols(	GetSQ2Header(),;
							NIL,;
							NIL,;
							NIL,;
							NIL,;
							{"Q2_GRUPO" , "Q2_DESC"},;
							NIL,;
							"SQ2",;
							xFilial("SQ2") + SQ0->Q0_GRUPO )	

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }					 
	aAdd( aObjCoords , { 000 , 010 , .T. , .F. } )					 
	aAdd( aObjCoords , { 000 , 010 , .T. , .F. } )					 
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )					 
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	aAdv1Size    := aClone(aObjSize[3])
	aInfo1AdvSize    := { aAdv1Size[2] , aAdv1Size[1] , aAdv1Size[4] , aAdv1Size[3] , 5 , 10 }
	aAdd( aObj1Coords , { 000 , 000 , .T. , .T. } )
	aObj1Size := MsObjSize( aInfo1AdvSize , aObj1Coords )

	aAdv2Size    := aClone(aObjSize[4])
	aInfo2AdvSize    := { aAdv2Size[2] , aAdv2Size[1] , aAdv2Size[4] , aAdv2Size[3] , 5 , 10 }
	aAdd( aObj2Coords , { 000 , 000 , .T. , .T. } )
	aObj2Size := MsObjSize( aInfo2AdvSize , aObj2Coords ) 
	
	DEFINE MSDIALOG oDlgMain FROM	aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE cCadastro OF oMainWnd  PIXEL
	
	@ aObjSize[1,1], aObjSize[1,2] 		SAY oSayCodGrupo PROMPT OemToAnsi(STR0009) SIZE 20,7 PIXEL	//"Grupo: "
	@ aObjSize[1,1], aObjSize[1,2]+25 	MSGET oGetCodGrupo VAR cCodGrupo SIZE 20,7	WHEN .F. PIXEL

	@ aObjSize[1,1], aObjSize[1,2]+60 	SAY oSayDesGrupo PROMPT OemToAnsi(STR0019) SIZE 30,7 PIXEL	//"Descrição: "
	@ aObjSize[1,1], aObjSize[1,2]+92 	MSGET oGetDesGrupo VAR cDesGrupo SIZE 150,7	WHEN .F. PIXEL
                                      
	@ aObjSize[2,1], aObjSize[2,2] 		SAY oSayMinPontos PROMPT OemToAnsi(STR0015) SIZE 150,7 PIXEL	//"Pontos Minimo: "
	@ aObjSize[2,1], aObjSize[2,2]+50 	MSGET oGetMinPontos VAR cMinPontos SIZE 30,7	WHEN .F. PIXEL

	@ aObjSize[2,1], aObjSize[2,2]+92 	SAY oSayMaxPontos PROMPT OemToAnsi(STR0016) SIZE 150,7 PIXEL	//"Pontos Maximo: "
	@ aObjSize[2,1], aObjSize[2,2]+145 	MSGET oGetMaxPontos VAR cMaxPontos SIZE 30,7	WHEN .F. PIXEL	
 	
	@ aObjSize[3,1], aObjSize[3,2] GROUP oGrpFatores TO aObjSize[3,3],aObjSize[3,4] LABEL OemtoAnsi(STR0007) OF oDlgMain  PIXEL	//" Fatores Avaliacao "
	
  	o1Get := MSNewGetDados():New(	aObj1Size[1,1],	;	//nTop
									aObj1Size[1,2],	;	//nLeft
									aObj1Size[1,3],	;	//nBottom
									aObj1Size[1,4],	;	//nRight
									IIF((nOpcx == 2 .OR. nOpcx == 5), 0, GD_INSERT + GD_UPDATE + GD_DELETE),;	//nStyle (nOpc)
									"GD1LinhaOk",	;	//LinhaOk
									"GD1TudoOk",	;	//TudoOk
									"",				;	//cIniCpos
									NIL,			;	//aAlter
									NIL,			;	//nFreeze
									300,			;	//nMax
									"GD1CampoOk",	;	//cFieldOk
									NIL,			;	//uSuperDel
									NIL,			;	//uDelOk
									@oDlgMain,		;	//oWnd
									aSQ1Header,		;	//aHeader
									aSQ1Cols 		;	//aCols   												
								)

	o1Get:bChange := 	{|| A110Principal(cCodGrupo, o1Get:aCols[o1Get:nAt, GdFieldPos("Q1_FATOR", o1Get:aHeader)])	}

	//" Graduacao Fatores "
	@ aObjSize[4,1], aObjSize[4,2] GROUP oGrpGraduacao TO aObjSize[4,3],aObjSize[4,4] LABEL OemtoAnsi(STR0008)	OF oDlgMain PIXEL
	
	o2Get := MSNewGetDados():New(	aObj2Size[1,1],		;	//nTop
									aObj2Size[1,2],		;	//nLeft
									aObj2Size[1,3],		;	//nBottom
									aObj2Size[1,4],		;	//nRight
									IIF((nOpcx == 2 .OR. nOpcx == 5), 0, GD_UPDATE),;	//nStyle (nOpc)
									"GD2LinhaOk",		;	//LinhaOk
									"GD2TudoOk",		;	//TudoOk
									"",					;	//cIniCpos
									NIL,				;	//aAlter
									NIL,				;	//nFreeze
									nRegMaxSQ2,			;	//nMax
									"GD2CampoOk",		;	//cFieldOk
									NIL,				;	//uSuperDel
									NIL,				;	//uDelOk
									@oDlgMain,			;	//oWnd
									GetSQ2Header(),		;	//aHeader
									aSQ2Cols	 		;	//aCols
								)							

	o2Get:oBrowse:Default()                                                      

	ACTIVATE DIALOG oDlgMain ON INIT (	EnchoiceBar(oDlgMain, {|| lOk:=.T.,If((o2Get:TudoOk() .And. o1Get:TudoOk()),(nGrava:= 1,(If(nOpcx<>5,,Rsp110Del())),oDlgMain:End()),.F.) }, {|| nGrava:=2, oDlgMain:End()} ) )
              
	If nGrava == 1	
		If nOpcx == 5
			For nCont:= 1 to Len(o1Get:aCols)
				ATail(o1Get:aCols[nCont]):= .T.
			Next nCont
		EndIf
		
		A110RsGrava()
	EndIf	
	
	RestArea(aSaveArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Rsp110Del³ Autor ³ Leandro Drumond       ³ Data ³ 13.03.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca todos os elementos da graduacao de fatores p/ delecao³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Rsp110Del()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Rsp110Del()
Local nX

For nX := 1 to Len(o1Get:aCols)
	A110Principal(cCodGrupo, o1Get:aCols[nX, GdFieldPos("Q1_FATOR", o1Get:aHeader)])
Next
				
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A110RsOk ³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha da getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110RsOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetSQ2Header()
	Local aSQ2Header
	Local aSQNHeader
	Local aTmpHeader
	
	aTmpHeader := GdMontaHeader(	NIL				,;	//01 -> Por Referencia contera o numero de campos em Uso
				   					NIL				,;	//02 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Virtuais
									NIL				,;	//03 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Visuais
									"SQV"			,;	//04 -> Opcional, Alias do Arquivo Para Montagem do aHeader
									{"QV_GRAU", "QV_DESCGRA"},;	//05 -> Opcional, Campos que nao Deverao constar no aHeader
									.F.				,;	//06 -> Opcional, Carregar Todos os Campos
									.F.			 	,;	//07 -> Nao Carrega os Campos Virtuais
									.F.				,;	//08 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
									.T.				,;	//09 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
									.T.				,;	//10 -> Verifica se Deve Checar se o campo eh usado
									.T.				,;	//11 -> Verifica se Deve Checar o nivel do usuario
									NIL				,;	//12 -> Utiliza Numeracao na GhostCol
									.F.)				//13 -> Carrega os Campos de Usuario
        
	ASIZE(aTmpHeader,Len(aTmpHeader)-2)

	aSQ2Header := GdMontaHeader(	NIL				,;	//01 -> Por Referencia contera o numero de campos em Uso
				   					NIL				,;	//02 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Virtuais
									NIL				,;	//03 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Visuais
									"SQ2"			,;	//04 -> Opcional, Alias do Arquivo Para Montagem do aHeader
									{"Q2_GRUPO", "Q2_FATOR", "Q2_GRAU", "Q2_DESC"},;	//05 -> Opcional, Campos que nao Deverao constar no aHeader
									.F.				,;	//06 -> Opcional, Carregar Todos os Campos
									.F.			 	,;	//07 -> Nao Carrega os Campos Virtuais
									.F.				,;	//08 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
									.F.				,;	//09 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
									.T.				,;	//10 -> Verifica se Deve Checar se o campo eh usado
									.T.				,;	//11 -> Verifica se Deve Checar o nivel do usuario
									NIL				,;	//12 -> Utiliza Numeracao na GhostCol
									.T.)				//13 -> Carrega os Campos de Usuario
	ASIZE(aSQ2Header,Len(aSQ2Header)-2)

	aSQNHeader := GdMontaHeader(	NIL				,;	//01 -> Por Referencia contera o numero de campos em Uso
				   					NIL				,;	//02 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Virtuais
									NIL				,;	//03 -> Por Referencia contera os Campos do Cabecalho da GetDados que sao Visuais
									"SQN"			,;	//04 -> Opcional, Alias do Arquivo Para Montagem do aHeader
									{"QN_GRUPO", "QN_FATOR", "QN_GRAU"},;	//05 -> Opcional, Campos que nao Deverao constar no aHeader
									.F.				,;	//06 -> Opcional, Carregar Todos os Campos
									.F.			 	,;	//07 -> Nao Carrega os Campos Virtuais
									.F.				,;	//08 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
									.F.				,;	//09 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
									.T.				,;	//10 -> Verifica se Deve Checar se o campo eh usado
									.T.				,;	//11 -> Verifica se Deve Checar o nivel do usuario
									NIL				,;	//12 -> Utiliza Numeracao na GhostCol
									.T.)				//13 -> Carrega os Campos de Usuario
									
	AEval(aSQ2Header, {|aItem|, AADD(aTmpHeader, aItem)})
	AEval(aSQNHeader, {|aItem|, AADD(aTmpHeader, aItem)})
	
	ADHeadRec("SQN", aTmpHeader)
Return aTmpHeader

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A110RsOk ³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha da getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110RsOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GD1LinhaOk()
	Local lEmpty 	:= .T.
    Local lRet      := .T.
	Local nPosFator	:= 0
	Local nPosDesc	:= 0
	Local nPos

	Local nPerct	:= 0
	Local nPosPerc	:= 0
	Local nCont		:= 0
	                    
	// Controle da 1a. linha em branco e qdo nao verificar os campos obrigatorios
	If Len(o1Get:aCols) == 1 .And. lOk
		For nPos:=1 To Len(o1Get:aCols)
			If !Empty(o1Get:aCols[o1Get:nAt][nPos])
				lEmpty := .F.
				Exit
			Else
				Aviso(STR0013, STR0021, {"Ok"})	//"Atencao"#"Codigo do Fator nao pode ser alterado."
				lRet := .F.
			EndIf
		Next nPos
	Else
		lEmpty := .F.
	EndIf
	
	If !lEmpty
		nPosFator	:= GdFieldPos("Q1_FATOR", o1Get:aHeader)
		nPosDesc	:= GdFieldPos("Q1_DESCSUM", o1Get:aHeader)
			
		If 	Empty(o1Get:aCols[o1Get:nAt, nPosDesc]) .And.;
			!o1Get:aCols[o1Get:nAt, Len(o1Get:aCols[o1Get:nAt])]
			 Help(" ",1,"A110VZ1")		// Verifique o campo de Descricao Sumaria
			 lRet := .F.				// nao pode estar vazio.
			 Return(lRet)				
		EndIf

		For nPos:= 1 to Len(o1Get:aCols)
			If	!o1Get:aCols[o1Get:nAt, Len(o1Get:aCols[o1Get:nAt])] .And.;
			 	!o1Get:aCols[nPos, Len(o1Get:aCols[nPos])] .And.;
				o1Get:aCols[o1Get:nAt, nPosFator] == o1Get:aCols[nPos, nPosFator] .And.;
				o1Get:nAt != nPos
				Help(" ",1,"A110IGUAL")		// Existem fatores com o mesmo codigo 
				lRet := .F.
				Return(lRet)
			EndIf	
		Next nPos
        
		If cModulo <> "RSP"	//Condicao abaixo verificada apenas no SIGACSA e SIGARSP
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para nao ultrapassar ao percentual de 100%³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPerct		:= 0
			nPosPerc	:= GdFieldPos("Q1_PERCFAT",o1Get:aHeader)
	        For nCont:= 1 to Len(o1Get:aCols)
	           nPerct	:=  nPerct + o1Get:aCols[nCont][nPosPerc]       
	        Next
			If nPerct > 100
			    MsgStop(STR0020)
				lRet := .F.
				Return(lRet)
			EndIf   
			
		EndIf

	EndIf
	
	nPos:= AScan(aSQ2All, {|aBusca| aBusca[1] == o1Get:aCols[o1Get:nAt, nPosFator]})
	
	If (nPos > 0)
		aSQ2All[nPos, 2]:= o2Get:aCols
	EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A110RsOk ³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha da getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110RsOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GD2LinhaOk()
	Local nPosDe:= GDFieldPos("QN_DE", o2Get:aHeader)
	Local nPosAte:= GDFieldPos("QN_ATE", o2Get:aHeader)
	Local nValorDe
	Local nValorAte

	If nPosDe > 0 .And. nPosAte > 0
		nValorDe:= Val(o2Get:aCols[o2Get:nAt, nPosDe])
		nValorAte:= Val(o2Get:aCols[o2Get:nAt, nPosAte])

		If nValorAte < nValorDe .And. nValorDe > 0
			Aviso(STR0013, STR0017, {"Ok"})		//"Atencao"###'O Campo "Ate" nao pode ser menor que o Campo "De"'
			Return .F.	
		Endif
	EndIf
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GD1CampoOk³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a alteração de um campo da getdados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GD1CampoOk()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³RSPA110	  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GD1CampoOk(o)
	Local cVar		:= Alltrim(ReadVar())
	
	If cVar == "M->Q1_FATOR"
		A110Principal(cCodGrupo, M->Q1_FATOR)
	Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GD1CampoOk³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a alteração de um campo da getdados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GD1CampoOk()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³RSPA110	  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GD2CampoOk(o)
	Local cVar		:= Alltrim(ReadVar())
	Local nValorDe
	Local nValorAte
	
	If cVar == "M->QN_DE" 
		nValorDe:= Val(M->QN_DE)
		
		If nValorDe > 0
			M->QN_DE:= StrZero(nValorDe, 4, 1)
		EndIf
	EndIf
	     
	If cVar == "M->QN_ATE"
		nValorAte:= Val(M->QN_ATE) 
		
		If nValorAte > 0
			M->QN_ATE:= StrZero(nValorAte, 4, 1)
		EndIf
	EndIf
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A110RsTOk³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida toda a getdados                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110RsTOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GD1TudoOk()
	Local lRet		:= .T.
	Local nPosFat	:= GDFieldPos("Q1_FATOR", o1Get:aHeader)
	Local nCont
	
	lRet := GD1LinhaOk()
	If lRet
		For nCont:= 1 to Len(o1Get:aCols)
			A110Principal(cCodGrupo, o1Get:aCols[nCont, nPosFat])
		Next nCont
	EndIf
Return lRet        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A110RsOk ³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha da getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110RsOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GD2TudoOk()
	Local lRet		:= .T.
Return lRet        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ A110Principal    ³ Autor ³Rogerio Ribeiro³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao principal que controla mudanca de arquivo           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA110       ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A110Principal(cGrupo, cFator)
	
	Local lInsert:= (o1Get:aCols[o1Get:nAt, GdFieldPos("Q1_REC_WT", o1Get:aHeader)] == 0)
	
	Default cGrupo:= cCodGrupo
	Default cFator:= o1Get:aCols[o1Get:nAt, GdFieldPos("Q1_FATOR", o1Get:aHeader)]
	
	//lInsert - para o controle em caso de exclusão do grau do fator
	If !Empty(cFator)
		o2Get:aCols	:= GetCollection(cGrupo, cFator, lInsert)
	EndIf

	o2Get:oBrowse:lDisablePaint := .F.
	o2Get:oBrowse:Refresh(.T.)
	o2Get:ForceRefresh()

	o1Get:Refresh()

	oDlgMain:Refresh()      
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A110RsOk ³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha da getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110RsOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetCollection(cGrupo, cFator, lInsert)
	Local aReturn
	Local nPos
	          
	nPos:= AScan(aSQ2All, {|aBusca| aBusca[1] == cFator})
	
	If (nPos > 0)
		aReturn:= aSQ2All[nPos, 2]
	Else
		aReturn:= BuildCollection(cGrupo, cFator, lInsert)
		
		aAdd(aSQ2All, {cFator, aReturn})
	EndIf	
Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A110RsOk ³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha da getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110RsOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function BuildCollection(cGrupo, cFator, lInsert)
	Local cTmpAlias
	Local aReturn:= {}
	Local aRecnoSQ2 := {}	
	Local aRow
	Local nCont
	Local nPosGrau:= GDFieldPos("QV_GRAU", o2Get:aHeader)
	Local nPosDesc:= GDFieldPos("QV_DESCGRA", o2Get:aHeader)
	Local nPosAlias:= GDFieldPos("QN_ALI_WT", o2Get:aHeader)
	Local nPosRecno:= GDFieldPos("QN_REC_WT", o2Get:aHeader)
	
	SQN->(dbSetOrder(1))
	SQ2->(dbSetOrder(1))	
	SQV->(dbSetOrder(1))
	
	SQV->(dbSeek(xFilial("SQV")+cFator))

	While	!SQV->(EOF()) .AND.;
			SQV->QV_FILIAL == xFilial("SQV") .AND.;
			SQV->QV_FATOR == cFator
		aRow:= Array(Len(o2Get:aHeader) + 1)
		
		SQN->(dbSeek(xFilial("SQN")+cGrupo+cFator+SQV->QV_GRAU))
		SQ2->(dbSeek(xFilial("SQ2")+cGrupo+cFator+SQV->QV_GRAU))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Somente carrega registros "Filhos" na Alteracao permitindo assim a exclusao dos graus do fator  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lInsert .And. (!SQN->(Found()) .Or. !SQ2->(Found()))
			SQV->(dbSkip())
			Loop
		EndIf
		
		aRow[nPosGrau]:= SQV->QV_GRAU
		aRow[nPosDesc]:= SQV->QV_DESCGRA
        
		aRow[nPosAlias]:= "SQN"
		aRow[nPosRecno]:= IIf(SQN->(Found()), SQN->(RecNo()), 0)
		AADD(aRecnoSQ2, IIf(SQ2->(Found()),SQ2->(Recno()),0))
		aRow[Len(aRow)]:= .F.
		
		For nCont:= 1 To Len(o2Get:aHeader)
			If AScan({nPosGrau, nPosDesc, nPosAlias, nPosRecno}, {|nValue| nValue == nCont}) > 0
				Loop
			EndIf
			
			cTmpAlias:= IIF(SubStr(o2Get:aHeader[nCont, __AHEADER_FIELD__], 1, 3) == "QN_", "SQN", "SQ2")
                                                                                    
			If (cTmpAlias)->(Found())
	            IF Upper((o2Get:aHeader[nCont, __AHEADER_CONTEXT__])) == "V"
					aRow[nCont]:= CriaVarRH(o2Get:aHeader[nCont, __AHEADER_FIELD__], .T., o2Get:aHeader)
				Else
					aRow[nCont]:= (cTmpAlias)->&(o2Get:aHeader[nCont, __AHEADER_FIELD__])
				EndIf
			Else
				aRow[nCont]:= CriaVarRH(o2Get:aHeader[nCont, __AHEADER_FIELD__], .F., o2Get:aHeader)
			EndIf
		Next nCont

		AADD(aReturn, aRow)
		SQV->(dbSkip())
	End
	AADD(aSQ2Recno,aRecnoSQ2)

Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MenuDef  ³ Autor ³ Rogerio Ribeiro       ³ Data ³ 17.04.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 								                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/	
Static Function MenuDef()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Array contendo as Rotinas a executar do programa 	 ³
	//³ ----------- Elementos contidos por dimensao ------------	 ³
	//³ 1. Nome a aparecer no cabecalho 							 ³
	//³ 2. Nome da Rotina associada 								 ³
	//³ 3. Usado pela rotina										 ³
	//³ 4. Tipo de Transa‡„o a ser efetuada 						 ³
	//³    1 - Pesquisa e Posiciona em um Banco de Dados			 ³
	//³    2 - Simplesmente Mostra os Campos						 ³
	//³    3 - Inclui registros no Bancos de Dados					 ³
	//³    4 - Altera o registro corrente							 ³
	//³    5 - Remove o registro corrente do Banco de Dados 		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aReturn:= {	{ STR0001, "PesqBrw",   0 , 1, NIL, .F.},;		//"Pesquisa"
	                    { STR0002, "RSP110Rot", 0 , 2, NIL, .T.},;		//"Visual"
	                    { STR0003, "RSP110Rot", 0 , 4, NIL, .T.},;		//"Inclui"
	                    { STR0004, "RSP110Rot", 0 , 4, NIL, .T.},;		//"Altera"
	                    { STR0005, "RSP110Rot", 0 , 5, NIL, .T.} }		//"Exclui"
Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun!o    ³ A110DeAte³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri!o ³ Valida os campo de QN_DE e QN_ATE                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110DeAte()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A110DeAte()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Rs110Desc        ³ Autor ³ Cristina Ogura³ Data ³ 04.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri!&o ³ Traz a descricao do fator                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Rs110Desc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA110       ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Rs110Desc(nQual)
	Local lRet 		:= .T.
	Local aSaveArea	:= GetArea()
	Local cVar 		:= &(ReadVar())
	Local nPosCod	:= GdFieldPos("Q1_FATOR", o1Get:aHeader)
	Local nPosDesc	:= GdFieldPos("Q1_DESCSUM", o1Get:aHeader)
	Local nPosRecno	:= AScan(o1Get:aHeader, {|aColumn| IsHeadRec(aColumn[2]) })

	dbSelectArea("SQV")
	dbSetOrder(1)
	
	If nQual == 1	
		If		nOpcao == 4 .And.;
				!Empty(o1Get:aCols[o1Get:nAt, nPosCod]) .And.;
				o1Get:aCols[o1Get:nAt, nPosCod] != cVar .And.;
				o1Get:aCols[o1Get:nAt, nPosRecno] != 0 
			// Nao deixa alterar codigo de Fator. (Devido Graduacoes Relacionadas)
			Aviso(STR0013, STR0014, {"Ok"})	//"Atencao"#"Codigo do Fator nao pode ser alterado."
			lRet := .F.	
		ElseIf 	dbSeek(xFilial("SQV") + cVar)	
			// Retorna Descricao do Fator
			o1Get:aCols[o1Get:nAt, nPosDesc] := SQV->QV_DESCFAT			
		EndIf
	EndIf		
	
	RestArea(aSaveArea)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Rs110VerF        ³ Autor ³ Cristina Ogura³ Data ³ 04.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri!&o ³ Verifica se todos os fatores estao no SQV.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Rs110VerF()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA110       ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Rs110VerF(lRet, cAuxFil, cAuxGrupo)
	Local aArea		:= GetArea()
	Local aSQ		:= {}
	Local cFilSQ1 	:= xFilial("SQ1")
	
	cAuxFil	:= xFilial("SQ1", cAuxFil)
	
	dbSelectArea("SQ1")
	dbSetOrder(1)
	
	If 	dbSeek(cFilSQ1+cAuxGrupo)
		ProcRegua(SQ1->(RecCount()))
		
		While !Eof() .And. cFilSQ1 + cAuxGrupo == SQ1->Q1_FILIAL + SQ1->Q1_GRUPO		
			IncProc()
		
			dbSelectArea("SQ2")
			dbSetOrder(1)
			
			If 	dbSeek(SQ1->Q1_FILIAL+SQ1->Q1_GRUPO+SQ1->Q1_FATOR)
				While	!Eof() .And. ;
						SQ2->(Q2_FILIAL+Q2_GRUPO+Q2_FATOR) == SQ1->(Q1_FILIAL+Q1_GRUPO+Q1_FATOR)

				 	Aadd(aSQ, {SQ2->Q2_FILIAL, SQ2->Q2_FATOR, SQ2->Q2_GRAU})	
				 	dbSelectArea("SQ2")
				 	dbSkip()
				EndDo
			EndIf
			
			dbSelectArea("SQ1")
			dbSkip()	
		EndDo
	EndIf	
	
	If !FVerFatG(aSQ)
		lRet	:= .F.
	EndIf	
	
	RestArea(aArea)
Return lRet


Static Function A110RsGrava
	Local nPosRecno:= AScan(o1Get:aHeader, {|aColumn| IsHeadRec(aColumn[__AHEADER_FIELD__]) })
	Local nPosFator:= GDFieldPos("Q1_FATOR", o1Get:aHeader)
	Local nCont
	Local nX
	Local nVerify
	Local lSave
	Local aMemo    := {}
    
	//Define campos do tipo memo
	aAdd( aMemo , { "Q1_MEMO1" , "Q1_DESCDET" } )
	
	Begin Transaction
		bInsert:=	{||	SQ1->(FieldPut(FieldPos("Q1_FILIAL"), xFilial("SQ1"))),;
						SQ1->(FieldPut(FieldPos("Q1_GRUPO"), cCodGrupo))}
				
		GDSaveRecords(	"SQ1",;  			//01 -> Alias da tabela onde serao salvos os registros
						o1Get:aHeader,;		//02 -> Array com os Campos do Cabecalho da GetDados
						o1Get:aCols,;		//03 -> Array com os registros a salvar.
						bInsert,;			//04 -> Bloco a ser executado apos o lock na tabela, ao incluir um registro.
						Nil,;				//05 -> Bloco a ser executado apos o lock no registro para alteração.
						Nil,;				//06 -> Bloco a ser executado apos o lock no registro para exclusao.
						aMemo,;             //07 -> Array com os Campos do tipo memo que deverao ser gravados.
						"SYP";				//08 -> Alias da tabela que serao gravados os campos do tipo memo.
					)
					
		For nCont:= 1 to Len(aSQ2All)
			lSave:= .F.
			
			For nVerify:= 1 to Len(o1Get:aCols)
				If 	(o1Get:aCols[nVerify, nPosFator] == aSQ2All[nCont, 1]) .AND.;
					(o1Get:aCols[nVerify, nPosRecno] > 0 .OR. ATail(o1Get:aCols[nVerify]) == .F.)
					lSave:= .T.
					Exit
				EndIf
			Next nVerify
					
			If lSave
				If ATail(o1Get:aCols[nVerify])
					For nX := 1 to Len(aSQ2All[nCont, 2])
						ATail(aSQ2All[nCont, 2, nX]):= .T.
					Next
				EndIf
				SaveSQN(aSQ2All[nCont, 1], aSQ2All[nCont, 2])	
				SaveSQ2(aSQ2All[nCont, 1], aSQ2All[nCont, 2], aSQ2Recno[nCont])				
			EndIf                
		Next
	End Transaction	
Return

Static Function SaveSQN(cCodFator, aRowsSQN)
	Local nPos
	Local aHeaderSQN:= AClone(o2Get:AHeader)
	Local bInsert:= {||	SQN->(FieldPut(FieldPos("QN_FILIAL"), xFilial("SQN"))),;
						SQN->(FieldPut(FieldPos("QN_GRUPO"), cCodGrupo)),;
						SQN->(FieldPut(FieldPos("QN_FATOR"), cCodFator)),;
					}

	For nPos:= 1 To Len(aHeaderSQN)
		If aHeaderSQN[nPos, __AHEADER_FIELD__] == "QV_GRAU"
			aHeaderSQN[nPos, __AHEADER_FIELD__]:= "QN_GRAU"
		EndIf					
	Next
					
	For nPos:= 1 To Len(aHeaderSQN)
		If SubStr(aHeaderSQN[nPos, __AHEADER_FIELD__], 1, 3) != "QN_"
			aHeaderSQN[nPos, __AHEADER_CONTEXT__]:= "V"
		EndIf					
	Next
	
	GDSaveRecords(	"SQN",;  			//01 -> Alias da tabela onde serao salvos os registros
					aHeaderSQN,;		//02 -> Array com os Campos do Cabecalho da GetDados
					aRowsSQN,;		//03 -> Array com os registros a salvar.
					bInsert;			//04 -> Bloco a ser executado apos o lock na tabela, ao incluir um registro.
				)
Return

Static Function SaveSQ2(cCodFator, aRowsSQ2, aRecno)
	Local nPos
	Local nX
	Local aHeaderSQ2:= AClone(o2Get:AHeader)
	Local nPosRecno:= AScan(aHeaderSQ2, {|aColumn| IsHeadRec(aColumn[__AHEADER_FIELD__]) })
	Local bInsert:= {||	SQ2->(FieldPut(FieldPos("Q2_FILIAL"), xFilial("SQ2"))),;
						SQ2->(FieldPut(FieldPos("Q2_GRUPO"), cCodGrupo)),;
						SQ2->(FieldPut(FieldPos("Q2_FATOR"), cCodFator)),;
					}

	For nPos:= 1 To Len(aHeaderSQ2)
		If aHeaderSQ2[nPos, __AHEADER_FIELD__] == "QV_GRAU"
			aHeaderSQ2[nPos, __AHEADER_FIELD__]:= "Q2_GRAU"
		ElseIf aHeaderSQ2[nPos, __AHEADER_FIELD__] == "QV_DESCGRA"
			aHeaderSQ2[nPos, __AHEADER_FIELD__	]:= "Q2_DESC"
			aHeaderSQ2[nPos, __AHEADER_VISUAL__	]:= "V"
		EndIf					
	Next
					
	For nPos:= 1 To Len(aHeaderSQ2)
		If SubStr(aHeaderSQ2[nPos, __AHEADER_FIELD__], 1, 3) != "Q2_"
			aHeaderSQ2[nPos, __AHEADER_CONTEXT__]:= "V"
		EndIf					
	Next
	
	For nX := 1 to Len(aRowsSQ2)
		aRowsSQ2[nX,nPosRecno] := aRecno[nX]
	Next
	
	GDSaveRecords(	"SQ2",;  			//01 -> Alias da tabela onde serao salvos os registros
					aHeaderSQ2,;		//02 -> Array com os Campos do Cabecalho da GetDados
					aRowsSQ2,;			//03 -> Array com os registros a salvar.
					bInsert;			//04 -> Bloco a ser executado apos o lock na tabela, ao incluir um registro.
				)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Rs110NPode       ³ Autor ³ Cristina Ogura³ Data ³ 04.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri!&o ³ Funcao que trata alteracao nos campos Q1_DESCSUM e Q2_DESC ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Rs110RetD()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA110       ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Rs110NPode()
	Help(" ", 1, "Rs110NPODE")
Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun!o    ³ A110Grau ³ Autor ³ Cristina Ogura        ³ Data ³ 13.11.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri!o ³ Valida o grau da avaliacao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A110Grau()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ RSPA110  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A110Grau()
Return .T.




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Rs110Pto         ³ Autor ³ Emerson Grassi³ Data ³ 06/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula Pontuacao Minima e Maxima do Fator.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Rs110Pto()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA110       ³ USADO NO VALIDADOR DE CAMPO                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Rs110Pto(nCampo)
               
Local nPtos		:= 0
Local nPosPMin
Local nPosPMax

If nCampo == 1    			//Q1_PERCFAT
	nPosPMin := GdFieldPos("Q1_PMIN")
	nPosPMax := GdFieldPos("Q1_PMAX")
	// Calcula Ponto Minimo
	If nPosPMin > 0
		aCols[n][nPosPMin] := SQ0->Q0_PMIN * (M->Q1_PERCFAT) / 100
	EndIf

	// Calcula Ponto Maximo
	If nPosPMax > 0
		aCols[n][nPosPMax] := SQ0->Q0_PMAX * (M->Q1_PERCFAT) / 100
	EndIf	       
	Return .T.
	     
ElseIf nCampo == 2			//Q1_PMIN   
	nPtos := SQ0->Q0_PMIN * SQ1->Q1_PERCFAT / 100
	Return( nPtos )
	
ElseIf nCampo == 3			//Q1_PMAX         
	nPtos := SQ0->Q0_PMAX * SQ1->Q1_PERCFAT / 100 
	Return( nPtos )
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ AjustaSx1        ³ Autor ³ Allyson M     ³ Data ³ 08/04/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta Help/SX1                							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RSPA110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSx1()

Local aArea    := GetArea()
Local aHelpEng := {}
Local aHelpPor := {}
Local aHelpSpa := {}

aAdd(aHelpPor,"Neste grupo já foi incluido alguns")
aAdd(aHelpPor,"fatores.")
aAdd(aHelpEng,"Some factors have been included in")	
aAdd(aHelpEng,"this group.")	
aAdd(aHelpSpa,"En este grupo ya fueron incluidos")
aAdd(aHelpSpa,"algunos factores.")

PutSX1Help("P"+"A110JAEXIST",aHelpPor,aHelpEng,aHelpSpa,.T.)	

RestArea(aArea)

Return