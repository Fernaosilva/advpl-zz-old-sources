#INCLUDE "ACAA650.CH" 
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAA650  ºAutora ³Solange Zanardi     º Data ³  23/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Transfere um professor de uma disciplina ou mais disciplinasº±±
±±º          ³nos casos de demissão ou troca de professores.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA650()
Local cPerg := "ACA650"
Local lRet	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


AJustaSX(cPerg)

While Pergunte(cPerg, .T.)

	If Empty(mv_par01) .Or. Empty(mv_par02)
		Aviso( STR0021, STR0016 , { STR0022 } )	//##Atenção##Informe os professores para efetuar a transferência.##OK

	ElseIf AllTrim(mv_par01) == AllTrim(mv_par02)
		Aviso( STR0021, STR0020 , { STR0022 } )	//##Atenção##"Os professores de origem e destino devem ser diferentes, verifique os parâmetros.##OK

	ElseIf AC560VldPr(mv_par01) .And. AC560VldPr(mv_par02)
		Processa( { || lRet := Ac650Gera() } )
		If !lRet
			Aviso( STR0021, STR0015 , { STR0022 } )	//##Atenção##Não foram encontrados dados com estas condições, verifique os parâmetros informados.##OK
		Else
			//Prepara a tela com os dados para a seleção
			Ac650Sele()
			//Fechando arquivo temporário
			TRB->( DbCloseArea() )
			Exit
		EndIf
		
	EndIf	
	
End

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC650Gera ºAutora ³Solange Zanardi     º Data ³  23/06/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua a geracao dos dados para efetuarmos as trocas       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA650                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC650Gera()
Local cQuery	:= ""		//Armazena Query a ser processada
Local lRet      := .F.		//Verifica se foram encontrados dados para selecao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_PAR01 -> Professor Origem  ³
//³MV_PAR02 -> Professor Destino ³
//³MV_PAR03 -> Ano Letivo de     ³
//³MV_PAR04 -> Ano Letivo ate    ³
//³MV_PAR05 -> Periodo do ano de ³
//³MV_PAR06 -> Periodo do ano ate³
//³MV_PAR07 -> Area de           ³
//³MV_PAR08 -> Area ate          ³
//³MV_PAR09 -> Curso padrao de   ³
//³MV_PAR10 -> Curso padrao ate  ³
//³MV_PAR11 -> Periodo Letivo de ³
//³MV_PAR12 -> Periodo Letivo ate³
//³MV_PAR13 -> Unidade de        ³
//³MV_PAR14 -> Unidade ate       ³
//³MV_PAR15 -> Turno de          ³
//³MV_PAR16 -> Turno ate         ³
//³MV_PAR17 -> Disciplina de     ³
//³MV_PAR18 -> Disciplina ate    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := " SELECT DISTINCT JAR_ANOLET, JAR_PERIOD, JBL_CODCUR, JAH_DESC, JBL_PERLET, JBL_HABILI, JAH_UNIDAD, JBL_TURMA, JBL_CODDIS, JAE_DESC "
cQuery += " FROM " 
cQuery += RetSQLName( "JAF" ) + " JAF , "
cQuery += RetSQLName( "JAH" ) + " JAH , "
cQuery += RetSQLName( "JAR" ) + " JAR , "
cQuery += RetSQLName( "JAE" ) + " JAE , "
cQuery += RetSQLName( "JBL" ) + " JBL   "
cQuery += " WHERE "
cQuery += " JAF_FILIAL = '" + xFilial( "JAF" ) + "' AND "
cQuery += " JAH_FILIAL = '" + xFilial( "JAH" ) + "' AND "
cQuery += " JAR_FILIAL = '" + xFilial( "JAR" ) + "' AND "
cQuery += " JAE_FILIAL = '" + xFilial( "JAE" ) + "' AND "
cQuery += " JBL_FILIAL = '" + xFilial( "JBL" ) + "' AND "
cQuery += " JAF_COD    = JAH_CURSO  AND "
cQuery += " JAF_VERSAO = JAH_VERSAO AND "
cQuery += " JAH_CODIGO = JAR_CODCUR AND "
cQuery += " JBL_CODCUR = JAR_CODCUR AND "
cQuery += " JBL_PERLET = JAR_PERLET AND "
cQuery += " JBL_HABILI = JAR_HABILI AND "
cQuery += " JBL_CODDIS = JAE_CODIGO AND "
cQuery += " '" + mv_par01 + "' IN ( JBL_MATPRF, JBL_MATPR2, JBL_MATPR3, JBL_MATPR4, JBL_MATPR5, JBL_MATPR6, JBL_MATPR7, JBL_MATPR8 ) AND "
cQuery += " JAR_ANOLET BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND " 
cQuery += " JAR_PERIOD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND " 
cQuery += " JAF_AREA   BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND " 
cQuery += " JAH_CURSO  BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND " 
cQuery += " JAR_PERLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND " 
cQuery += " JAH_UNIDAD BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' AND " 
cQuery += " JAH_TURNO  BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' AND " 
cQuery += " JBL_CODDIS BETWEEN '" + mv_par17 + "' AND '" + mv_par18 + "'"  
cQuery += " ORDER BY JAR_ANOLET, JAR_PERIOD, JBL_CODCUR, JAH_DESC, JBL_PERLET, JBL_HABILI, JAH_UNIDAD, JBL_TURMA, JBL_CODDIS, JAE_DESC "
	
cQuery := ChangeQuery( cQuery )
	
dbUseArea( .T. , "TOPCONN" , TCGENQRY(,,cQuery) , "TRBQRY" , .F. , .T. )

If TRBQRY->( Eof() )
	TRBQRY->( dbCloseArea() )
	lRet := .F.	
Else
    lRet := .T.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC650Sele ºAutora ³Solange Zanardi     º Data ³  23/06/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Exibe os dados para seleção no processo de transferencia   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA650                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC650Sele()
Local oMarkPrf                     				// Objeto da MarkBrowse
Local oDlg                     					// Janela de Dados
Local nOpca		:= 0  							// Recebe o valor de saida da DIALOG - Quando "1"
Local aSizeAut  := MsAdvSize() 
Local aSize     := MsAdvSize(,.F.,430)    
Local aObjects  := {}                           // Controle dos objetos da tela
Local aPosObj  	:= {}                           // Controle de posicionamento de tela
Local cArqTRB   := ""							// Nome do arquivo temporário	
Local aCampoTRB	:= {}							// Array com os dados do arquivo DBF
Local aCampoMKB	:= {}							// Array com o cabeçalho da MarkBrowse
Local cMarca    := GetMark()					//  

Private aTela[0][0],aGets[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do arquivo de trabalho com as disciplinas do professor  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampoTRB := {	{ "TRB_OK"    , "C", 2, 0					  }	,;
				{ "TRB_ANOLET", "C", TamSX3("JAR_ANOLET")[1],0}	,;
				{ "TRB_PERANO", "C", TamSX3("JAR_PERIOD")[1],0}	,;
				{ "TRB_CODCUR", "C", TamSX3("JBL_CODCUR")[1],0}	,;
				{ "TRB_DESCUR", "C", TamSX3("JAH_DESC")[1]	,0}	,;
				{ "TRB_PERLET", "C", TamSX3("JBL_PERLET")[1],0}	,;
				{ "TRB_HABILI", "C", TamSX3("JBL_HABILI")[1],0} ,;
				{ "TRB_UNIDAD", "C", TamSX3("JAH_UNIDAD")[1],0} ,;
				{ "TRB_TURMA" , "C", TamSX3("JBL_TURMA" )[1],0} ,;
				{ "TRB_CODDIS", "C", TamSX3("JBL_CODDIS")[1],0} ,;
				{ "TRB_DDISCI", "C", TamSX3("JAE_DESC")[1]	,0}  }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Arquivo de Trabalho que tera as Outras Grades Curriculares.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := CriaTrab(aCampoTRB,.T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

TRBQRY->( DbGoTop() )
While TRBQRY->( !Eof() )
	RecLock("TRB",.T.)
		TRB_OK	   	:= "  "		
		TRB_ANOLET	:= TRBQRY->JAR_ANOLET
		TRB_PERANO	:= TRBQRY->JAR_PERIOD
		TRB_CODCUR 	:= TRBQRY->JBL_CODCUR
		TRB_DESCUR 	:= TRBQRY->JAH_DESC 
		TRB_PERLET 	:= TRBQRY->JBL_PERLET
		TRB_HABILI 	:= TRBQRY->JBL_HABILI 
		TRB_UNIDAD 	:= TRBQRY->JAH_UNIDAD
		TRB_TURMA  	:= TRBQRY->JBL_TURMA
		TRB_CODDIS 	:= TRBQRY->JBL_CODDIS
		TRB_DDISCI 	:= TRBQRY->JAE_DESC 
	TRB->( MsUnlock() )
	TRBQRY->( dbSkip() )
End            

//Apagando a query pois meu TRB já está carregado
TRBQRY->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as colunas que serão exibidas na MarkBrowse                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampoMKB := {	{ "TRB_OK"     , , " "            			, " " 					    	 },;
				{ "TRB_ANOLET" , , Ac650TitX3("JAR_ANOLET") , PesqPict("JAR", "JAR_ANOLET"	)},;
				{ "TRB_PERANO" , , Ac650TitX3("JAR_PERIOD") , PesqPict("JAR", "JAR_PERIOD"	)},;
				{ "TRB_CODCUR" , , Ac650TitX3("JBL_CODCUR") , PesqPict("JBL", "JBL_CODCUR"	)},;
				{ "TRB_DESCUR" , , Ac650TitX3("JAH_DESC")   , PesqPict("JAH", "JAH_DESC"	)},;
				{ "TRB_PERLET" , , Ac650TitX3("JBL_PERLET") , PesqPict("JBL", "JBL_PERLET"	)},;
				{ "TRB_HABILI" , , Ac650TitX3("JBL_HABILI") , PesqPict("JBL", "JBL_HABILI"	)},;
				{ "TRB_UNIDAD" , , Ac650TitX3("JAH_UNIDAD") , PesqPict("JAH", "JAH_UNIDAD"	)},;
				{ "TRB_TURMA"  , , Ac650TitX3("JBL_TURMA")  , PesqPict("JBL", "JBL_TURMA"	)},;
				{ "TRB_CODDIS" , , Ac650TitX3("JBL_CODDIS") , PesqPict("JBL", "JBL_CODDIS"	)},;
				{ "TRB_DDISCI" , , Ac650TitX3("JAE_DESC")	, PesqPict("JAE", "JAE_DESC"	)} }

//Posicionando no início do arquivo
TRB->( dbGoTop() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 100, 100, .T., .T. } )
aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

DEFINE MSDIALOG oDlg TITLE STR0001 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL //Transferencia de Professores

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com as disciplinas para transferencia                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkPrf := MsSelect():New("TRB","TRB_OK",,aCampoMKB,,cMarca,{ aPosObj[1,1], aPosObj[1,2], aPosObj[1,3], aPosObj[1,4] },,,)

oMarkPrf:oBrowse:Refresh()
oMarkPrf:bAval               := { || Ac650Marca(cMarca,oMarkPrf) }
oMarkPrf:oBrowse:lHasMark    := .T.
oMarkPrf:oBrowse:lCanAllMark := .F.
oMarkPrf:oBrowse:nFreeze     := 1

b400Refresh := { || oMarkPrf:oBrowse:Refresh() }

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, { || iif( Obrigatorio( aGets, aTela ), (nOpcA:=1,If(Ac650OK(),oDlg:End(),)) , (nOpcA:=0) ) }, { || oDlg:End() } )

b400Refresh := { || .T. }

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac650OK        ³Autora ³Solange Zanardi  ³Data  ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua o processo de transferências                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA650                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac650OK()
Local lMarcou 	:= .F.  // Verifica se houve marcacao na MarkBrowse
Local lRet		:= .F.	// Verifica se o processamento foi efetuado com sucesso

TRB->( dbGoTop() )

While TRB->( !Eof() )
	If !Empty(TRB->TRB_OK)
		lMarcou := .T.
	EndIf
	TRB->( DbSkip() )
End

If lMarcou
	//Se houveram itens selecionados o sistema irá efetuar o processamento
	Processa( { || lRet := Ac650Proc() } )
	If lRet
		Aviso( STR0021, STR0019 +MV_PAR01+STR0023+MV_PAR02+"." , { STR0022 } )	//##Atenção##Efetuado o processo de transferência do professor "+MV_PAR01+" para o professor "+MV_PAR02+" !##OK
	Else
		Aviso( STR0021, STR0018 , { STR0022 } )	//##Atenção##Não foi localizada nenhuma alocação para o processamento da transferência do professor.##OK
	EndIf
Else
	//Mantenho a MarkBrowse Aberta e volto ao início do arquivo de trabalho
	Aviso( STR0021, STR0017 , { STR0022 } )		//##Atenção##Não foram selecionados itens para o processo de transferência.##OK
	TRB->( dbGoTop() )
EndIf		

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac650Proc      ³Autora ³Solange Zanardi  ³Data  ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua o processo de transferências                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA650                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac650Proc()
Local lAchou	:= .F.	// Verifica se foi encontrado ao menos um item para transferencia

//Ajusta as notas e faltas apontadas.
JBR->(DbSetOrder(1))
JBS->(DbSetOrder(1))
JCG->(DbSetOrder(1))
JCH->(DbSetOrder(3))
JD9->(DbSetOrder(1)) 
JDB->(DbSetOrder(1))

TRB->( dbGoTop() )

Begin Transaction

While TRB->( !Eof() )

	If !Empty(TRB->TRB_OK)
				
		JBL->( dbSetOrder(1) )	//JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_MATPRF	
	    While JBL->( dbSeek(xFilial("JBL")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS + mv_par01 ) ) ) 
			If mv_par01 $ JBL->(JBL_MATPRF+";"+JBL_MATPR2+";"+JBL_MATPR3+";"+JBL_MATPR4+";"+JBL_MATPR5+";"+JBL_MATPR6+";"+JBL_MATPR7+";"+JBL_MATPR8)
				
				lAchou := .T.

				//Verificando Itens da Grade de Aulas
				RecLock("JBL",.F.)
					Do Case
						Case JBL->JBL_MATPRF == mv_par01
							 JBL->JBL_MATPRF := mv_par02
						Case JBL->JBL_MATPR2 == mv_par01							
							 JBL->JBL_MATPR2 := mv_par02
						Case JBL->JBL_MATPR3 == mv_par01							
							 JBL->JBL_MATPR3 := mv_par02
						Case JBL->JBL_MATPR4 == mv_par01							
							 JBL->JBL_MATPR4 := mv_par02
						Case JBL->JBL_MATPR5 == mv_par01							
							 JBL->JBL_MATPR5 := mv_par02
						Case JBL->JBL_MATPR6 == mv_par01							
							 JBL->JBL_MATPR6 := mv_par02
						Case JBL->JBL_MATPR7 == mv_par01							
							 JBL->JBL_MATPR7 := mv_par02
						Case JBL->JBL_MATPR8 == mv_par01																												
							 JBL->JBL_MATPR8 := mv_par02
					EndCase
				JBL->(MsUnLock())
			   
				JD2->( dbSetOrder(1) ) 
				If JD2->( dbSeek(xFilial("JD2")+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) ) )
			    	While JD2->( !Eof() ) .And. ;
						JD2->(JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA) == ;
					    xFilial("JD2")+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA)
					 		If JD2->JD2_CODDIS == JBL->JBL_CODDIS
								RecLock("JD2",.F.)
								Do Case
									Case JD2->JD2_MATPRF == mv_par01
										 JD2->JD2_MATPRF := mv_par02
									Case JD2->JD2_MATPR2 == mv_par01							
										 JD2->JD2_MATPR2 := mv_par02
									Case JD2->JD2_MATPR3 == mv_par01							
										 JD2->JD2_MATPR3 := mv_par02
									Case JD2->JD2_MATPR4 == mv_par01							
										 JD2->JD2_MATPR4 := mv_par02
									Case JD2->JD2_MATPR5 == mv_par01							
									     JD2->JD2_MATPR5 := mv_par02
									Case JD2->JD2_MATPR6 == mv_par01							
										 JD2->JD2_MATPR6 := mv_par02
									Case JD2->JD2_MATPR7 == mv_par01							
										 JD2->JD2_MATPR7 := mv_par02
									Case JD2->JD2_MATPR8 == mv_par01																												
										 JD2->JD2_MATPR8 := mv_par02
								EndCase	
								JD2->(MsUnLock()) 
								  
						    Endif
							JD2->( DbSkip() )			
					End
				Endif	
				//Verificando Cursos Regulares
				JC7->( dbSetOrder(2) ) //JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP
				If JC7->( dbSeek(xFilial("JC7")+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS) ) )
												
					While JC7->( !Eof() ) .And. ;
						JC7->(JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP) == ;
					    xFilial("JC7")+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS)
					    
						//Verifico o dia da semana e hora que estao fora da chave de índice
					    If 	Empty(JC7->JC7_OUTCUR) .And. ;
					       	JC7->(JC7_DIASEM+JC7_CODHOR) == JBL->(JBL_DIASEM+JBL_CODHOR) .And. ;
					    	mv_par01 $ JC7->(JC7_CODPRF+";"+JC7_CODPR2+";"+JC7_CODPR3+";"+JC7_CODPR4+";"+JC7_CODPR5+";"+JC7_CODPR6+";"+JC7_CODPR7+";"+JC7_CODPR8)

							RecLock("JC7",.F.)
								Do Case
									Case JC7->JC7_CODPRF == mv_par01
										 JC7->JC7_CODPRF := mv_par02
									Case JC7->JC7_CODPR2 == mv_par01							
										 JC7->JC7_CODPR2 := mv_par02
									Case JC7->JC7_CODPR3 == mv_par01							
										 JC7->JC7_CODPR3 := mv_par02
									Case JC7->JC7_CODPR4 == mv_par01							
										 JC7->JC7_CODPR4 := mv_par02
									Case JC7->JC7_CODPR5 == mv_par01							
										 JC7->JC7_CODPR5 := mv_par02
									Case JC7->JC7_CODPR6 == mv_par01							
										 JC7->JC7_CODPR6 := mv_par02
									Case JC7->JC7_CODPR7 == mv_par01							
										 JC7->JC7_CODPR7 := mv_par02
									Case JC7->JC7_CODPR8 == mv_par01																												
										 JC7->JC7_CODPR8 := mv_par02
								EndCase	
							JC7->(MsUnLock())
							
						EndIf
						JC7->( DbSkip() )			
					End	
				EndIf	       
				
				//Verificando DP's ou Tutorias
				JC7->( dbSetOrder(6) ) //JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP
				If JC7->( dbSeek(xFilial("JC7")+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS) ) )
												
					While JC7->( !Eof() ) .And. ;
						  JC7->(JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP) == ;
     						  xFilial("JC7")+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS)
						                         
						//Verifico o dia da semana e hora que estao fora da chave de índice
					    If	!Empty(JC7->JC7_OUTCUR) .And. ;
					       	JC7->(JC7_DIASEM+JC7_CODHOR) == JBL->(JBL_DIASEM+JBL_CODHOR) .And. ;
					       	mv_par01 $ JC7->(JC7_CODPRF+";"+JC7_CODPR2+";"+JC7_CODPR3+";"+JC7_CODPR4+";"+JC7_CODPR5+";"+JC7_CODPR6+";"+JC7_CODPR7+";"+JC7_CODPR8)

						   	RecLock("JC7",.F.)
								Do Case
									Case JC7->JC7_CODPRF == mv_par01
										 JC7->JC7_CODPRF := mv_par02
									Case JC7->JC7_CODPR2 == mv_par01							
										 JC7->JC7_CODPR2 := mv_par02
									Case JC7->JC7_CODPR3 == mv_par01							
										 JC7->JC7_CODPR3 := mv_par02
									Case JC7->JC7_CODPR4 == mv_par01							
										 JC7->JC7_CODPR4 := mv_par02
									Case JC7->JC7_CODPR5 == mv_par01							
										 JC7->JC7_CODPR5 := mv_par02
									Case JC7->JC7_CODPR6 == mv_par01							
										 JC7->JC7_CODPR6 := mv_par02
									Case JC7->JC7_CODPR7 == mv_par01							
										 JC7->JC7_CODPR7 := mv_par02
									Case JC7->JC7_CODPR8 == mv_par01																												
										 JC7->JC7_CODPR8 := mv_par02
								EndCase	
						   	JC7->(MsUnLock())
							
						EndIf
						JC7->( DbSkip() )			
					End	
				EndIf
			EndIf
			
			JBL->( dbSkip() )
			                     
	    End				

	                //JBR_FILIAL, JBR_CODCUR, JBR_PERLET, JBR_HABILI, JBR_TURMA, JBR_CODDIS, JBR_CODAVA, JBR_SUBTUR, R_E_C_N_O_, D_E_L_E_T_
					If JBR->(DbSeek(xFilial("JBR")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS)))
				   		While JBR->( !Eof() ) .And. JBR->(JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS) == xFilial("JBR")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS)			
        	   
							If JBR->(FieldPos("JBR_MATPRF")) > 0 .And. JBR->JBR_MATPRF == mv_par01
								RecLock("JBR", .F.)
								JBR->JBR_MATPRF := mv_par02
								JBR->(MsUnlock())
							Endif
						
							JBR->( dbSkip())
						End
					Endif
					//JBS_FILIAL, JBS_CODCUR, JBS_PERLET, JBS_HABILI, JBS_TURMA, JBS_CODDIS, JBS_CODAVA, JBS_NUMRA, R_E_C_N_O_, D_E_L_E_T_
					If	JBS->(DbSeek(xFilial("JBS")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS))) 
						While JBS->( !Eof() ) .And. JBS->(JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS) == xFilial("JBS")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS)			
        	           		If JBS->JBS_MATPRF == mv_par01
								RecLock("JBS", .F.)
								JBS->JBS_MATPRF := mv_par02
								JBS->(MsUnlock())            
							EndIf
							JBS->( dbSkip() )
						End
				    EndIf
				
					//JCG_FILIAL, JCG_CODCUR, JCG_PERLET, JCG_HABILI, JCG_TURMA, JCG_DATA, JCG_ITEM, JCG_DISCIP, JCG_CODAVA, JCG_SUBTUR, JCG_MATPRF, R_E_C_N_O_, D_E_L_E_T_
					If JCG->(DbSeek(xFilial("JCG")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA)))
						While JCG->( !Eof() ) .And. JCG->(JCG_FILIAL+JCG_CODCUR+JCG_PERLET+JCG_HABILI+JCG_TURMA) == xFilial("JCG")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA)			
        	               	if JCG->JCG_DISCIP == TRB->TRB_CODDIS
								If JCG->(FieldPos("JCG_MATPRF")) > 0 .And. JCG->JCG_MATPRF == mv_par01
									RecLock("JCG", .F.)
									JCG->JCG_MATPRF := mv_par02
									JCG->(MsUnlock())
								Endif 
						    EndIf
						JCG->( dbSkip() )
						End
					Endif
		
			
			    //JCH_FILIAL, JCH_CODCUR, JCH_PERLET, JCH_HABILI, JCH_TURMA
				If JCH->(DbSeek(xFilial("JCH")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA))) 
					While JCH->( !Eof() ) .And. JCH->(JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA) == xFilial("JCH")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA)			
        	            If JCH->JCH_DISCIP == TRB->TRB_CODDIS
						   	If JCH->(FieldPos("JCH_MATPRF")) > 0 .And. JCH->JCH_MATPRF == mv_par01
									RecLock("JCH", .F.)
									JCH->JCH_MATPRF := mv_par02
									JCH->(MsUnlock())
						   	Endif
						EndIf	
					JCH->( dbSkip())
			        End
				Endif                         
		    //JD9_FILIAL, JD9_CODCUR, JD9_PERLET, JD9_HABILI, JD9_TURMA, JD9_CODDIS, JD9_CODAVA, JD9_SUBTUR, R_E_C_N_O_, D_E_L_E_T_
			If JD9->(DbSeek(xFilial("JD9")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS))) 
				While JD9->( !Eof() ) .And. JD9->(JD9_FILIAL+JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS) == xFilial("JD9")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS)			
        	
						If JD9->(FieldPos("JD9_MATPRF")) > 0 .And. JD9->JD9_MATPRF == mv_par01
							RecLock("JD9", .F.)
							JD9->JD9_MATPRF := mv_par02
							JD9->(MsUnlock())
						Endif
			         JD9->( dbSkip() )
			    End
			Endif  
        	//JDB_FILIAL, JDB_CODCUR, JDB_PERLET, JDB_HABILI, JDB_TURMA, JDB_CODDIS, JDB_CODAVA, JDB_ATIVID, JDB_SUBTUR, R_E_C_N_O_, D_E_L_E_T_    
        	If JDB->(DbSeek(xFilial("JDB")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS))) 
        		While JDB->( !Eof() ) .And. JDB->(JDB_FILIAL+JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS) == xFilial("JDB")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_CODDIS)			
        				If JDB->(FieldPos("JDB_MATPRF")) > 0 .And. JDB->JDB_MATPRF == mv_par01
								RecLock("JDB", .F.)
								JDB->JDB_MATPRF := mv_par02
								JDB->(MsUnlock())
						Endif
				
					JDB-> (dbSkip() )
				End
            EndIf
	EndIf						

	TRB->( DbSkip() )        

End    

End Transaction

Return(lAchou)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac650Marca     ³Autora ³Solange Zanardi  ³Data  ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca no Arquivo de Trabalho do MsSelect.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA650                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ac650Marca(cMarca,oMarkPrf)

Local lMarca := Iif( TRB->TRB_OK <> cMarca, .T. , .F. )
Local nRecno := TRB->( Recno() )
Local lRet   := .T.

If TRB->( !EoF() )

	TRB->( dbGoTo(nRecno) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Antes de confirmar a marcação verificar a existência do ponto de entrada³
	//³com a validação do cliente que permitirá ou não a marcação do item      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMarca .And. ExistBlock("AC650Trans")
		lRet := ExecBlock("AC650Trans", .F., .F., {TRB->TRB_ANOLET,TRB->TRB_PERANO,TRB_CODCUR,TRB_PERLET,TRB_HABILI,TRB_TURMA,TRB_CODDIS} )
	EndIf

	If lRet
		RecLock( "TRB", .F. )
		TRB->TRB_OK := Iif( lMarca, cMarca, "  " )
		TRB->( MsUnlock() )
	EndIf		
	
	oMarkPrf:oBrowse:Refresh(.T.)
	
Endif

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac650TitX3     ³Autora ³Solange Zanardi  ³Data  ³ 29/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o título utilizado para o campo no SX3            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA650                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ac650TitX3(cCampo)
Local cTituCampo 	:= " "		//Armazena o titulo do campo atraves de consulta ao SX3

Default cCampo 		:= " "		//Nome do campo a ser localizado

If !Empty(cCampo)
	SX3->( dbSetOrder(2) )
	If SX3->(dbSeek(AllTrim(cCampo)))
		cTituCampo := X3Titulo()
	EndIf
EndIf		

Return(AllTrim(cTituCampo))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX  ºAutora ³ Solange Zanardi   º Data ³ 23/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria as Perguntas para processamento das troca de prof.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA650                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX(cPerg)

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0
Local nTam   := 0
                  
Aadd(aPerg,{"01","Professor Origem   ?","C",06,0,"G","","","","","","","J2B"})
Aadd(aPerg,{"02","Professor Destino  ?","C",06,0,"G","","","","","","","J2B"})
Aadd(aPerg,{"03","Ano Letivo De      ?","C",04,0,"G","","","","","","",""})
Aadd(aPerg,{"04","Ano Letivo Ate     ?","C",04,0,"G","","","","","","",""})
Aadd(aPerg,{"05","Periodo do Ano De  ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"06","Periodo do Ano Ate ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"07","Area De            ?","C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"08","Area Ate           ?","C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"09","Curso Padrao De    ?","C",06,0,"G","","","","","","","J03"})
Aadd(aPerg,{"10","Curso Padrao Ate   ?","C",06,0,"G","","","","","","","J03"})
Aadd(aPerg,{"11","Periodo Letivo De  ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"12","Periodo Letivo Ate ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"13","Unidade De         ?","C",06,0,"G","","","","","","","JA5"})
Aadd(aPerg,{"14","Unidade Ate        ?","C",06,0,"G","","","","","","","JA5"})    
Aadd(aPerg,{"15","Turno De           ?","C",03,0,"G","","","","","","","F5"})
Aadd(aPerg,{"16","Turno Ate          ?","C",03,0,"G","","","","","","","F5"})
Aadd(aPerg,{"17","Disciplina De      ?","C",15,0,"G","","","","","","","JAE"})
Aadd(aPerg,{"18","Disciplina Ate     ?","C",15,0,"G","","","","","","","JAE"})

nLen := Len( aPerg )            

SX1->( dbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
For nInd := 1 To nLen        
	If SX1->(!dbSeek(Padr(cPerg,nTam)+aPerg[nInd,1]))
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_DEF01	:= aPerg[nInd,7]
		SX1->X1_CNT01	:= aPerg[nInd,8]
		SX1->X1_DEF02	:= aPerg[nInd,9]
		SX1->X1_DEF03	:= aPerg[nInd,10]
		SX1->X1_DEF04	:= aPerg[nInd,11]
		SX1->X1_DEF05	:= aPerg[nInd,12]
		SX1->X1_F3		:= aPerg[nInd,13]
		SX1->( msUnlock() )
	Endif
Next nInd

Return(.T.)
