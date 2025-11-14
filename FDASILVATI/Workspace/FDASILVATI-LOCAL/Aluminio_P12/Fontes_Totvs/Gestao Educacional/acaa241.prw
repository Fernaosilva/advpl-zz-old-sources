#INCLUDE "acaa241.ch" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSMGADD.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "SIGAWIN.CH" 
#INCLUDE "ACADEF.CH"             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela com definições e permissões de acessos por Grupo / Usuarios³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Função para permissão de acessos relativos ao Dossiê do Aluno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static lAcessRot 	:= ExistBlock("AC242User")
Static lAcessTot    := GetNewPar("MV_ACESSP",.T.)  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acaa241() ºAutora ³Flavia Monzano      º Data ³  20/01/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Dossie do Aluno                                             º±±
±±º          ³				                                              º±±
±±º          ³Objetivo: Centralizar as manutencoes e consultas possiveis  º±±
±±º          ³        	relacionadas aum aluno, principla fonte de        º±±
±±º          ³			atendimento da Secretaria de Reguistros Academicosº±±
±±º          ³				                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Modulo de Gestao Educacional                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Acaa241()

Local aAreaAnt := GetArea()
Local cNomeTela										// Variavel recebe o Nome da Tela

Local aSize1 		:= MsAdvSize()					// Array contendo Tamanho da Tela
Local aInfo1		:= {}							// Array Auxiliar do Tamanho da Tela
Local aInfo2		:= {}							// Array Auxiliar do Tamanho da Tela
Local aPosObj1		:= {}							// Array Coordenadas da Janela
Local aObjects1		:= {} 							// Array Coordenadas dos Objetos
Local aObjects2		:= {} 							// Array Coordenadas dos Objetos

Local nX 			:= 0                           	// Variavel Auxiliar do For-Next
Local cAliasAluno	:= "JA2"						// Variavel contendo o Alias para montagem da Enchoice
Local cRelUNIDA		:= ""							// Variavel que recebera o X3_RELACAO do campo Unidade
Local cRelTURNO     := ""							// Variavel que recebera o X3_RELACAO do campo Turno
Local cRelHABILI    := ""							// Variavel que recebera o X3_RELACAO do campo Habilitacao
Local cRelCURSO     := ""							// Variavel que recebera o X3_RELACAO do campo Curso
Local cCampo		:= ""							// Variavel Auxiliar para preeenchimento do Array aCampos                      	// Array Auxiliar com as Informacoes dos campos da Enchoice

Local aBotoes		:= {}                       	// Array Auxiliar para armazenar Botoes
Local aBotoesUsr	:= {}                       	// Array Auxiliar para armazenar Botoes de Usuario via P.E.
Local nLinha 		:= 1                           	// Variavel Auxiliar para distribuir os Botoes
Local nColuna		:= 1							// Variavel Auxiliar para distribuir os Botoes
Local oBtnSair
Local nTdi          := 0
Local aGetDPL 		:= {}								// Array para armazenar os campos que serao exibidos na GetDados Periodos Letivos
Local aGetDDC 		:= {}								// Array para armazenar os campos que serao exibidos na GetDados Disciplinas
Local nCnt          := 0
Local aUser         := {}
Local aRetGrp       := {}
Local nPos          := 0
Local nInd          := 0
Local aUserAcess    := {}
Local lMovimenta    := .T.
Local lCurriculo    := .T.
Local lAlocacao     := .T.
Local aRotUser      := {}
Local nPosVal       := 0
Local lNoRepeat     := .F.
Local lVisualiza    := .F.

Default cNomeTela	:= STR0001			// O Nome da Tela default sera o contido na String //"Painel de Controle"
Private nTamPerlet   := TamSX3("JBE_PERLET")[1]
Private cReqTp      := ""
Private oDlgPnl										// Variavel Objeto da Tela        
Private oEnchAluno									// Objeto da Enchoice com os Dados do Aluno
Private aEnchAluno	:= {}							// Array com os Campos da Enchoice
Private cNumraNew   := ""
Private oCmbCursos                    				// Objeto ComboBOX
Private cItem 	   	:= ""    			    		// Item selecionado na ComboBOX de Cursos do Aluno
Private aCampos		:= {}  
Private aCamposUsr	:= {}                        	// Array Auxiliar com as Informacoes dos campos de usuario da Enchoice
Private aPosObj2		:= {}							// Array Coordenadas da Janela

Private oGetPL            							// Objeto GetDados para receber os Periodos Letivos do Curso selecionado
Private aHeaderPL	:= {}							// Array utilizado para montar o Header da GetDados de Periodos Letivos
Private aColsPL		:= {}							// Array utilizado para montar o aCols da GetDados de Periodos Letivos  

Private oGetDC            							// Objeto GetDados para receber as Disciplinas do Periodo Letivo
Private aHeaderDC	:= {}							// Array utilizado para montar o Header da GetDados de Disciplinas
Private aColsDC		:= {}							// Array utilizado para montar o aCols da GetDados de Disciplinas  
Private aCampMemo  := {}
Private cRAVal      := ""

//Variaveis para montagem da tela de Alocacao
Private cCurso       := ""
Private cPerLet   	 := ""
Private cHabilitacao := ""
Private cTurma    	 := ""
Private cCurAloc	 := ""
Private cPerAloc	 := ""
Private cHabAloc	 := ""
Private cTurAloc	 := ""
Private cJBETipo   	 := ""

Private aRotina := MenuDef()
                                                         
Private nUsado       := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Permissoes de Acesso aos usuarios do Painel dos Alunos ³
//³atraves da chamada do PE criado com esta finalidade.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aAcessosUsr  := {}
Private aAcessUser   := {}
//Utilizado na tela de Documentos
Private oGetDoc
Private aColsDoc		:= {}
Private aHeaderDoc     := {}
                                                         
//Utiliza o Select Area para forcar a criacao das tabelas
DbSelectArea("JAH")
DbSelectArea("JBO")
DbSelectArea("JAR")
DbSelectArea("JA2")   
DbSelectArea("JBE")   
DbSelectArea("JBU")
DbSelectArea("JD1")
DbSelectArea("JCS")
DbSelectArea("JCT")
DbSelectArea("JHT")
DbSelectArea("JHU") 
DbSelectArea("JHR") 
DbSelectArea("JHS") 

AjustaSXB()
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado da MsAdvSize()
//******************************************************************************************************************
aAdd( aObjects1, { 100, 100, .T., .T. } )     		// Objeto Central
aAdd( aObjects1, { 120, 100, .F., .T. } )			// Obejto Lateral		

aSize1[2]	:= aSize1[2] - 12						// Desconsidera a ToolBar Default do Protheus
aInfo1		:= { aSize1[ 1 ], aSize1[ 2 ], aSize1[ 3 ], aSize1[ 4 ], 2, 2 }
aPosObj1	:= MsObjSize( aInfo1, aObjects1,, .T. )

//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado do Objeto Central
//******************************************************************************************************************
aInfo2		:= { aPosObj1[1,2], aPosObj1[1,1], aPosObj1[1,4], aPosObj1[1,3], 0, 0 }
aAdd( aObjects2, { 100, 060, .T., .F. } )
aAdd( aObjects2, { 100, 018, .T., .F. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aPosObj2	:= MsObjSize( aInfo2, aObjects2, .T. )

//******************************************************************************************************************
// Definicao do Array para exibicao dos Dados do Aluno na Enchoice               
// [1] - Nome do Campo
// [2] - When do Campo
//******************************************************************************************************************
aEnchAluno := {}
aAdd( aEnchAluno, { "JA2_NUMRA", 	.T. } )
aAdd( aEnchAluno, { "JA2_NOME", 	.F. } )
aAdd( aEnchAluno, { "JA2_FRESID", 	.F. } )
aAdd( aEnchAluno, { "JA2_FCELUL",	.F. } )
aAdd( aEnchAluno, { "JA2_EMAIL",	.F. } )

//******************************************************************************************************************
// Ponto de Entrada para inclusao de Campos Adicionais na Enchoice 
// Os campos sao passados por parametro caso o usuario queira modificar sua ordem para exibicao
//******************************************************************************************************************
If ExistBlock( "Ac241Cpo" )
	aCamposUsr := ExecBlock( "Ac241Cpo", .F., .F., { aEnchAluno } )
	If Type( "aCamposUsr" ) == "A"                               
		If Alltrim( aCamposUsr[1][1] ) <> "JA2_NUMRA"
			MsgStop( STR0016 ) 
		Else
			aEnchAluno := aClone( aCamposUsr )
		Endif
	Endif
Endif
//******************************************************************************************************************
// Definicao da Enchoice para Exibicao dos Dados do Aluno
//******************************************************************************************************************
SX3->( dbSetOrder( 2 ) )
For nX := 1 to Len( aEnchAluno )	
	cCampo 	:= aEnchAluno[nX][1]	
	SX3->( MsSeek( PadR( cCampo, 10 ) ) )
	
	ADD FIELD aCampos ;
	TITULO X3TITULO() ;
	CAMPO SX3->X3_CAMPO ;
	TIPO SX3->X3_TIPO ;
	TAMANHO SX3->X3_TAMANHO ;
	DECIMAL SX3->X3_DECIMAL ;
	VALID ( If( "JA2_NUMRA" $ ReadVar(), ExistCPO("JA2") .and. Ac241Dados( aEnchAluno ) .and. Ac241CurVG(), Ac241Trigg() ) ) ;
	PICTURE PesqPict( SX3->X3_ARQUIVO, SX3->X3_CAMPO ) ;
	NIVEL 1 ;
	F3 If( Alltrim(SX3->X3_CAMPO) == "JA2_NUMRA", "J75", SX3->X3_F3 )
	aCampos [Len(aCampos)][12]:= &("{|| aEnchAluno["+str(nX)+"][2]}" )
	
	//**************************************************************************************************************
	// Inicializacao dos Campos
	//**************************************************************************************************************
	dbSelectArea( "JA2" )
	If Type( "M->" + SX3->X3_CAMPO ) == "U"
		If SX3->X3_TIPO = "C"
			M->&( SX3->X3_CAMPO ) := Space( TamSX3(SX3->X3_CAMPO)[1] )
		ElseIf SX3->X3_TIPO = "D"
			M->&( SX3->X3_CAMPO ) := CtoD( Space( TamSX3(SX3->X3_CAMPO)[1] ) )
		ElseIf SX3->X3_TIPO = "N"
			M->&( SX3->X3_CAMPO ) := 0
		Endif
	Endif
	
Next nX
//******************************************************************************************************************
// Preenchendo o Array com os campos para exibicao da GetDados de Periodos Letivos               
// [1] - Nome do Campo
//******************************************************************************************************************
aAdd( aGetDPL, { "JBE_ANOLET" } )
aAdd( aGetDPL, { "JBE_PERIOD" } )
aAdd( aGetDPL, { "JBE_ATIVO"  } )
aAdd( aGetDPL, { "JBE_SITUAC" } )
aAdd( aGetDPL, { "JBE_CODCUR" } )
aAdd( aGetDPL, { "JBE_DCURSO" } )
aAdd( aGetDPL, { "JBE_PERLET" } )
aAdd( aGetDPL, { "JAH_UNIDAD" } )
aAdd( aGetDPL, { "JAH_DUNID " } )
aAdd( aGetDPL, { "JAH_TURNO"  } )
aAdd( aGetDPL, { "JAH_DTURNO" } )
aAdd( aGetDPL, { "JBE_HABILI" } )
aAdd( aGetDPL, { "JBE_DHABIL" } )
aAdd( aGetDPL, { "JBE_TURMA"  } )
aAdd( aGetDPL, { "JBE_DTMATR" } )
//******************************************************************************************************************
// Alterando o X3_RELACAO dos campos Virtuais               
//******************************************************************************************************************
cRelUNIDA 	:= 'If(!Empty(cItem),Posicione("JA3",1,xFilial("JA3")+GdFieldGet("JAH_UNIDAD", Len(aColsPL), ,aHeaderPL, aColsPL),"JA3_DESLOC"),"")'
cRelTURNO 	:= 'If(!Empty(cItem),Left(Posicione("SX5",1,xFilial("SX5")+"F5"+GdFieldGet("JAH_TURNO", Len(aColsPL), ,aHeaderPL, acolsPL),"X5_DESCRI"),30),"")'
cRelHABILI 	:= 'If(!Empty(cItem),Posicione("JDK",1,xFilial("JDK")+GdFieldGet("JBE_HABILI", Len(aColsPL), ,aHeaderPL, aColsPL),"JDK_DESC"),"")'
cRelCURSO 	:= 'If(!Empty(cItem),Posicione("JAH",1,xFilial("JAH")+GdFieldGet("JBE_CODCUR", Len(aColsPL), ,aHeaderPL, aColsPL),"JAH_DESC"),"")'
//*****************************************************************************************************************
//Gera o aHeader para os campos da GetDados de Periodos Letivos
//*****************************************************************************************************************
SX3->( dbSetOrder(2) )
For nX := 1 to Len( aGetDPL )

	cCampo 	:= aGetDPL[nX][1]
	SX3->( MsSeek( PadR( cCampo, 10 ) ) )
		
	If SX3->( X3Uso(X3_USADO) .and. cNivel >= SX3->X3_NIVEL )
		nUsado++
		Aadd( aHeaderPL,	{ AllTrim( X3Titulo() )	,;
							SX3->X3_CAMPO	,;
							SX3->X3_PICTURE	,;
							SX3->X3_TAMANHO	,;
							SX3->X3_DECIMAL	,;
							SX3->X3_VALID	,;
							SX3->X3_USADO	,;
							SX3->X3_TIPO	,;
							SX3->X3_F3	,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX ,;
  							If (SX3->X3_CAMPO == "JAH_DUNID ", cRelUNIDA, If (SX3->X3_CAMPO == "JAH_DTURNO", cRelTURNO, If (SX3->X3_CAMPO == "JBE_DHABIL", cRelHABILI, If (SX3->X3_CAMPO == "JBE_DCURSO", cRelCURSO, SX3->X3_RELACAO))))} )	  								
	EndIf
	
Next nX

//******************************************************************************************************************
// Preenchendo o Array com os campos para exibicao da GetDados de Disciplinas               
// [1] - Nome do Campo
//******************************************************************************************************************
aAdd( aGetDDC, { "JC7_DISCIP" } )
aAdd( aGetDDC, { "JC7_DDISCI" } )
aAdd( aGetDDC, { "JC7_SITDIS" } )
aAdd( aGetDDC, { "JC7_DSITUA" } )
aAdd( aGetDDC, { "JC7_SITUAC" } )
aAdd( aGetDDC, { "JC7_MEDFIM" } )
aAdd( aGetDDC, { "JC7_OUTCUR" } )
aAdd( aGetDDC, { "JC7_OUTPER" } )
aAdd( aGetDDC, { "JC7_OUTHAB" } )
aAdd( aGetDDC, { "JC7_OUTTUR" } )
//******************************************************************************************************************
// Alterando o X3_RELACAO dos campos Virtuais               
//******************************************************************************************************************
cRelDISCIP := 'If(!Empty(cItem),Posicione("JAE",1,xFilial("JAE") + GdFieldGet("JC7_DISCIP", Len(aColsDC), ,aHeaderDC, aColsDC),"JAE_DESC"),"")'
cRelSITUAC := 'If(!Empty(cItem),Left(Tabela("F3",GdFieldGet("JC7_SITDIS", Len(aColsDC), ,aHeaderDC, aColsDC),.F.),40),"")'

//*****************************************************************************************************************
//Gera o aHeader para os campos da GetDados de Disciplinas
//*****************************************************************************************************************
SX3->( dbSetOrder(2) )
For nX := 1 to Len( aGetDDC )

	cCampo 	:= aGetDDC[nX][1]	
	
	SX3->( MsSeek( PadR( cCampo, 10 ) ) )
		
	If ( cNivel >= SX3->X3_NIVEL )

		Aadd( aHeaderDC,	{ AllTrim( X3Titulo() )	,;
							SX3->X3_CAMPO	,;
							SX3->X3_PICTURE	,;
							SX3->X3_TAMANHO	,;
							SX3->X3_DECIMAL	,;
							SX3->X3_VALID	,;
							SX3->X3_USADO	,;
							SX3->X3_TIPO	,;
							SX3->X3_F3	,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX ,;
							If (SX3->X3_CAMPO == "JC7_DDISCI", cRelDISCIP, If (SX3->X3_CAMPO == "JC7_DSITUA", cRelSITUAC, SX3->X3_RELACAO))} )	  
									
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona no aCols das Disciplinas os campos Descrição do OutCur e Descrição do OutHab³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if Alltrim(cCampo) == "JC7_OUTCUR"
		Aadd( aHeaderDC,	{ 	AllTrim( "Desc.Curso." )	,;
								"JC7_DCURSO"	,;
								"@!"	,;
								30	,;
								0	,;
								""	,;
								SX3->X3_USADO	,;
								"C"	,;
								""	,;
								"",;
								"" ,;
								"" } )
	elseif Alltrim(cCampo) == "JC7_OUTHAB"
	    Aadd( aHeaderDC,	{ 	AllTrim( "Desc.Habil." )	,;
								"JC7_DHABIL"	,;
								"@!"	,;
								30	,;
								0	,;
								""	,;
								SX3->X3_USADO	,;
								"C"	,;
								""	,;
								"",;
								"" ,;
								"" } )	
	endif
	
Next nX                                                                                                              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acessos - Permissões Dossiê dos Alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lAcessRot	
	aAcessUser := ExecBlock( "AC242User", .F., .F., { __cUserID } )	
endif
//******************************************************************************************************************
// Definicao do Array de Botoes                                        
// [01] - Nome do Botao                                                 
// [02] - Bloco de Codigo com a Funcao a ser Executada                  
// [03] - ToolTipText do Botao
//****************************************************************************************************************** 
aBotoes := {}
aAdd( aBotoes, { STR0037,{ || AC241Matr( AC241RA() ) }, STR0037, lAcessTot } ) //"Matricular"
//aAdd( aBotoes, { STR0038,{ || AC241AsTur( AC241RA() ) },STR0039 , .T. } ) //"Efetivação de Matr." / "Associar a turma para o aluno já matriculado"
aAdd( aBotoes, { STR0038,{ || AC241Fin(AC241RA(), AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma() ) },STR0039 , .T. } ) //"Efetivação de Matr." / "Associar a turma para o aluno já matriculado"
aAdd( aBotoes, { STR0017	 ,{ || AC520PosFn( AC241RA(), AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma() ) }, STR0017, lAcessTot } )
aAdd( aBotoes, { STR0018	 ,{ || ACA540Doss( AC241RA(), AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma()) }, STR0018, lAcessTot } )
aAdd( aBotoes, { STR0019	 ,{ || ACMontDos( AC241RA(), AC241CodCur(), AC241PerLet(),AC241Habili(), AC241Turma() ) }, STR0019, lAcessTot } )
aAdd( aBotoes, { STR0020	 ,{ || Ac241Popup() }, STR0020, lAcessTot } )
aAdd( aBotoes, { STR0022	 ,{ || AcGrdHoraAlu( AC241RA(), AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma() ) }, STR0022, lAcessTot } )
aAdd( aBotoes, { STR0023	 ,{ || ACC010Dis( AC241RA(), AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma() ) }, STR0023, lAcessTot } )
aAdd( aBotoes, { STR0024 ,{ || AC241LogT( AC241RA(), AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma() ) }, STR0024, lAcessTot } ) //"Logs de Operações"
aAdd( aBotoes, { STR0027	 ,{ || Ac241Foto(M->JA2_NOME) }, STR0027, lAcessTot } )
aAdd( aBotoes, { STR0028	 ,{ || Ac241DocAl() }, STR0028, lAcessTot } )  // "Documentos"
aAdd( aBotoes, { STR0040	 ,{ || iif(!Empty(AC241CodCur()) .and. !Empty(AC241RA()),MsgRun( STR0041,STR0042,{|| AC060Manut("JA2", JA2->(Recno()), 4, {}, .F., AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma(), "", .T. ) }),MsgAlert(STR0043)) }, STR0040, lAcessTot } )  //"Alocação"
aAdd( aBotoes, { STR0044,{ || ACAA411( AC241RA() ) }, STR0045, lAcessTot } ) //"Cons.Requerimento"
//******************************************************************************************************************
// Ponto de Entrada para considerar os Botoes de Usuario                
//******************************************************************************************************************
if ExistBlock("Ac241But")
	aBotoesUsr := ExecBlock( "Ac241But",.F.,.F.)
	for nX := 1 to len( aBotoesUsr ) 
		aAdd( aBotoesUsr[nX], lAcessTot )
		aAdd( aBotoes, aBotoesUsr[nX] )
	next nX
endif

//******************************************************************************************************************
// Adiciona uma coluna no Array aBotoes com o Nome de cada Objeto Botao
//******************************************************************************************************************
For nX := 1 to Len( aBotoes )
	aAdd( aBotoes[nX], "oBtn" + StrZero( nX, 3, 0 ) )
Next nX                           

//******************************************************************************************************************
// Ponto de Entrada para Modificar o Nome da Tela                
//******************************************************************************************************************
if ExistBlock("Ac241Nom")
	cNomeTela := ExecBlock("Ac241Nom",.F.,.F.)
endif

//******************************************************************************************************************
// Monta a Tela para Exibicao
//******************************************************************************************************************
DEFINE MSDIALOG oDlgPnl TITLE cNomeTela FROM aSize1[7],0 TO aSize1[6],aSize1[5] OF oMainWnd PIXEL	
	//**************************************************************************************************************
	// Enchoice com as Informacoes do Aluno                                                 
	//**************************************************************************************************************	
	oEnchAluno := MsMGet():New(		cAliasAluno,	Nil,	4,		Nil ,;
									Nil,			Nil,	Nil,	aPosObj2[1],;
									Nil,			Nil,	Nil,	Nil ,;
									Nil,			Nil,	Nil,	Nil ,;
									Nil,			Nil,	Nil,	.T. ,;
									aCampos, 		Nil )                                                     
	//**************************************************************************************************************
	// Grupo do ComboBOX - Curso Vigente                                                 
	//**************************************************************************************************************									     	
	@ aPosObj2[2,1], aPosObj2[2,2] GROUP TO aPosObj2[2,3], aPosObj2[2,4] + 0.5 OF oDlgPnl PIXEL
	
	//**************************************************************************************************************
	// Get Fixo com o Label do ComboBOX - Curso Vigente                                                 
	//**************************************************************************************************************									     	
   	@ aPosObj2[2,1] + 6, aPosObj2[2,2] + 2 SAY STR0046 SIZE 38,8 OF oDlgPnl PIXEL  //"Curso Padrão"    
	//**************************************************************************************************************
	// Objeto ComboBOX para exibir os Cursos do Aluno selecionado                                                
	//**************************************************************************************************************      	
	@aPosObj2[2,1]+4,aPosObj2[2,2]+40 COMBOBOX oCmbCursos VAR cItem PIXEL SIZE aPosObj2[2,4]-50,aPosObj2[2,3];
	ON CHANGE Ac241GetPL() FONT TFont():New("Courier New",6,0,.F.,.F.,,,,.F.,.F.,,,,,,) OF oDlgPnl
	oCmbCursos:lReadOnly := .T.
	
	//**************************************************************************************************************
	// GetDados com os Periodos Letivos do Cursos Selecionado
	//**************************************************************************************************************
	oGetPL:= MsNewGetDados():New(aPosObj2[3,1]+2,aPosObj2[3,2],aPosObj2[3,3],aPosObj2[3,4], Nil,,,,/*alteraveis*/,/*freeze*/,120,/*fieldok*/,/*superdel*/,,oDlgPnl,aHeaderPL,aColsPL)
	oGetPL:oBrowse:bChange := {|| If (!Empty(cItem),Ac241GetDC(), Nil) }   
	
	//**************************************************************************************************************
	// GetDados com as Disciplinas do Periodo Letivo Selecionado
	//**************************************************************************************************************
	oGetDC:= MsNewGetDados():New(aPosObj2[4,1]+2,aPosObj2[4,2],aPosObj2[4,3],aPosObj2[4,4], Nil,,,,/*alteraveis*/,/*freeze*/,120,/*fieldok*/,/*superdel*/,,oDlgPnl,aHeaderDC,aColsDC)
	
	//**************************************************************************************************************
	// Objeto Lateral - Montagem de Botoes
	//**************************************************************************************************************
	aPosObj1[2,1] := 4
	@ aPosObj1[2,1] - aPosObj1[2,1], aPosObj1[2,2] GROUP TO aPosObj1[2,3], aPosObj1[2,4] OF oDlgPnl PIXEL
	
	nLinha 	:= 1 		// Variavel Auxiliar para controle da Linha
	nContLin:= 1		// Variavel Auxiliar para controle da Linha
	nColuna	:= 1		// Variavel Auxiliar para controle da Coluna
	nTamXBtn:= 50		// Variavel que contem o Comprimento do Botao
	nTamYBtn:= 15		// Variavel que contem a Largura do Botao

	For nX := 1 To Max(Len( aBotoes )+1, 34)
		//**********************************************************************************************************
		// Identifica se eh a 1a ou a 2a Coluna para distribuicao dos Botoes
		//**********************************************************************************************************
		If Mod( nX, 2 ) <> 0
			nLinha 	:= 16 * ( nContLin - 1 ) + aPosObj1[2,1]
			nColuna	:= aPosObj1[2,2] + 5
		Else
			nColuna	:= aPosObj1[2,2] + nTamXBtn + nTamYBtn
			nContLin ++
		Endif				
		
		if nX <= len(aBotoes)			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Permissoes de acesso - Configurador do Painel dos Alunos³
			//³Inclusão / Alteração / Visualização / Exclusão.         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³1 - Visualizar     ³
			//³2 - Alterar        ³
			//³3 - Excluir        ³
			//³4 - Incluir        ³
			//³5 - Acesso Total   ³
			//³6 - Restrição Total³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			//|aAcessUser| - Array contendo todos os acessos de usuario Configurados quando é existente a rotina
			//de Configurador de Acessos (PE AC242User).
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Sintax de retorno do Array                                           ³
			//³aAcessUser[1][1] - Código do usuario passado pelo __cUserID          ³
			//³aAcessUser[2][1] - Acessos e permissões                              ³
			//³aAcessUser[2][1][1] - Descricao da rotina - Botão - Painel dos Alunos³
			//³aAcessUser[2][1][2] - Permissões de acesso no Painel dos Alunos      ³
			//³Exemplo:                                                             ³
			//³aAcessUser[1][1] - 000000 (Administrador)                            ³
			//³aAcessUser[2][1][1] - "Transf de Turma"                              ³
			//³aAcessUser[2][1][2] - 1 (Permissão - Visualizar)                     ³
			//³aAcessUser[2][1][3] - 2 (Permissão - Alterar)                        ³
			//³aAcessUser[2][1][4] - 3 (Permissão - Excluir)                        ³
			//³aAcessUser[2][1][5] - 4 (Permissão - Incluir)                        ³
			//³aAcessUser[2][1][6] - 5 (Permissão - Acesso Total)                   ³
			//³aAcessUser[2][1][7] - 6 (Permissão - Restrição Total)                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if Len(aAcessUser) > 0
				aAcessosUsr := AClone(aAcessUser[2])
				lNoRepeat   := .F.
				lVisualiza  := .F.
				if Len(aAcessosUsr) > 0 
					nPos := Ascan( aAcessosUsr,{ |x| Alltrim(x[1]) == Alltrim(aBotoes[nX][1]) } )
					if nPos > 0
						For nInd := 2 To Len(aAcessUser[2][nPos])
							//Rotinas onde so existe a possibilidade de Visualização
							if !Alltrim(aBotoes[nX][1]) $ STR0023+"/"+STR0018+"/"+STR0040+"/"+STR0044
								if aAcessUser[2][nPos][nInd] $ "6" 		//Restrição Total
									aBotoes[nX][4] := .F.
								else
									aBotoes[nX][4] := .T.            	//Outras situações
								endif
							elseif Alltrim(aBotoes[nX][1]) $ STR0023+"/"+STR0018+"/"+STR0040+"/"+STR0044
								//Rotinas onde existe a necessidade de Inclusão Alteração Exclusão Visualização 
								//Alocação Currículo e Ocorrências 
								if Len(aAcessUser[2][nPos]) == 2   //Nos casos onde existe uma permissão apenas																	              
									if !lNoRepeat                  //cadastrada para o usuário
										if aAcessUser[2][nPos][nInd] $ "6" 		//Restrição Total
											aBotoes[nX][4] 	:= .F. 
											lVisualiza      := .F.
											lNoRepeat 		:= .T.
										elseif aAcessUser[2][nPos][nInd] $ "1" 	//Visualizar
											aBotoes[nX][4] 	:= .T. 
											lVisualiza      := .T.
											lNoRepeat 		:= .T. 										
										else
											aBotoes[nX][4] 	:= .T.            	//Outras situações
											lVisualiza      := .F.
											lNoRepeat 		:= .F.
										endif
									endif
								else
									//Acesso irrestrito a rotina onde existam mais de uma permissão cadastrada
									//Exemplo: Visualização Exclusão Inclusao Alteração
									aBotoes[nX][4] 	:= .T. 
									lVisualiza      := .F.	
								endif
							endif
						Next nInd
					endif
				endif
			endif
			
			if lVisualiza 
				if Alltrim(aBotoes[nX][1]) $ STR0040 //"Alocação"
					aBotoes[nX][2] := {|| iif(!Empty(AC241CodCur()) .and. !Empty(AC241RA()),MsgRun( STR0047,STR0048,{|| AC060Manut("JA2", JA2->(Recno()), 2, {}, .F., AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma(), "", .T. ) }),MsgAlert(STR0043)) } //"Não será possível efetuar Manutenções na tela de Alocação, sem antes efetuar a seleção do Aluno e Curso Vigente ao qual o mesmo encontra-se Matriculado!" 
				elseif Alltrim(aBotoes[nX][1]) $ STR0023  //Curriculo
					aBotoes[nX][2] := { || ACC010Dis( AC241RA(), AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma(), .T. ) }
				elseif Alltrim(aBotoes[nX][1]) $ STR0018  //Ocorrências
					aBotoes[nX][2] := { || ACA540Doss( AC241RA(), AC241CodCur(), AC241PerLet(), AC241Habili(), AC241Turma(), .T.) }
				elseif Alltrim(aBotoes[nX][1]) $ STR0044 //"Cons.Requerimento" 
					aBotoes[nX][2] := { || ACAA411( AC241RA(),.T. ) }
				endif
			endif	
			
			@ nLinha, nColuna 	BUTTON aBotoes[nX][Len( aBotoes[nX] )] ;
								PROMPT aBotoes[nX][1] ;
								PIXEL ;
								SIZE nTamXBtn,nTamYBtn ;
								MESSAGE Capital( Alltrim ( aBotoes[nX][3] ) ) ;
								OF oDlgPnl 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua validação conforme permissão de usuário definida na tabela ZAB³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if !aBotoes[nX][4]
				aBotoes[nX][Len(aBotoes[nX])]:bAction := { || MsgAlert(STR0049) } //"Usuário sem permissão de acesso à funcionalidade selecionada !"
			else
				aBotoes[nX][Len(aBotoes[nX])]:bAction := aBotoes[nX][2]
			endif
		 										
			
		elseif nX == Max(Len( aBotoes )+1, 22)
			@ nLinha, nColuna 	BUTTON oBtnSair ;
								PROMPT STR0050 ; //"Sair"
								PIXEL ;
								SIZE nTamXBtn,nTamYBtn ;
								MESSAGE Capital( Alltrim ( STR0050 ) ) ;
								OF oDlgPnl
			oBtnSair:bAction := {|| oDlgPnl:End() }
		endif
	Next nX 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a chamada foi efetuada pela tela de Requerimento alimentando os campos do painel automaticamente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	if FunName() == "ACAA411" .and. !Empty(JBH->JBH_CODIDE)
		cReqTp := JBH->JBH_CODIDE 
		AC241Refr( 2 )
	endif    

ACTIVATE MSDIALOG oDlgPnl 

RestArea(aAreaAnt)

Return( .T. )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241AsTurºAutor  ³Marcos Cesar        º Data ³  28/06/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Permitir que o usuario associe em uma turma o aluno ja ma-  º±±
±±º          ³triculado, mas que ainda nao possui vinculo com a turma.    º±±
±±º          ³[01] - Array com os Campos da Enchoice                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241AsTur( aEnchAluno )

//Declaração de vari´veis Locais
Local aAreaAnt   := GetArea()
Local cTelaAsTur := STR0051 //"Confirmação da Matrícula"		// Variavel recebe o Nome da Tela
Local oBtnSair
Local nTamXBtn   := 50		// Variavel que contem o Comprimento do Botao
Local nTamYBtn   := 15		// Variavel que contem a Largura do Botao

//******************************************************************************************************************
// Dados do aluno e do Curso Vigente posicionado pelo usuario
//******************************************************************************************************************
Local cNumRA   := AC241RA()
Local cNomeAlu := AC241Nome()
Local cCodCur  := AC241CodCur()  
Local cPerLet  := AC241PerLet()
Local cHabili  := AC241Habili() 
Local cTurma   := AC241Turma()

//******************************************************************************************************************
// O Ano Letivo e o Periodo do Ano sao obtidos atraves de um parametro, onde o usuario informa o periodo corrente
//******************************************************************************************************************
Local cAnoLet := GetNewPar( "MV_ACANOCR", Space(4) )  //Parametro que controla o Ano Letivo corrente
Local cPerAno := GetNewPar( "MV_ACPERCR", Space(2) )  //Parametro que controla o Periodo do Ano corrente

Private oDlg										// Variavel Objeto da Tela        

Private oCmbGrupos                    				// Objeto ComboBOX do Grupo de Cursos
Private cItemGrupo 	:= ""    			    		// Item selecionado na ComboBOX do Grupo de Cursos
Private oCmbUnidad                    				// Objeto ComboBOX da Unidade
Private cItemUnid 	:= ""    			    		// Item selecionado na ComboBOX da Unidade
Private oCmbTurnos                    				// Objeto ComboBOX do Turno
Private cItemTurno 	:= ""    			    		// Item selecionado na ComboBOX do Turno
Private oCmbCurPad                    				// Objeto ComboBOX do Curso Padrao
Private cItemCurPad	:= ""    			    		// Item selecionado na ComboBOX do Curso Padrao
Private oCmbPerLet                    				// Objeto ComboBOX do Periodo Letivo
Private cItemPerLet	:= ""    			    		// Item selecionado na ComboBOX do Periodo Letivo
Private oCmbHabili                    				// Objeto ComboBOX da Habilitacao
Private cItemHabil	:= ""    			    		// Item selecionado na ComboBOX da Habilitacao
Private oCmbTurma                    				// Objeto ComboBOX da Turma
Private cItemTurma	:= ""    			    		// Item selecionado na ComboBOX da Turma

//******************************************************************************************************************
// Verifica se o Numero de RA foi informado pelo usuario na tela anterior.
//******************************************************************************************************************
If Empty(cNumRA)
	MsgAlert(STR0052) //"O Número do RA não foi informado."

	Return Nil
EndIf

//******************************************************************************************************************
// Verifica se o aluno esta sem associacao de turma no periodo letivo posicionado no cursor.
//******************************************************************************************************************
If !Empty(cTurma)
	MsgAlert(STR0053) //"O aluno já possui uma turma associada nesse Curso e Período Letivo."

	Return Nil
EndIf

//******************************************************************************************************************
// Verifica se o aluno tem alguma matricula definida.
//******************************************************************************************************************
If Empty(cCodCur)
	MsgAlert(STR0054) //"O aluno não possui matrícula."

	Return Nil
EndIf

//******************************************************************************************************************
// Monta a Tela de Confirmacao da Matricula, onde o usuario associara uma turma para o aluno.
//******************************************************************************************************************
DEFINE MSDIALOG oDlg TITLE cTelaAsTur FROM 0,0 TO 300,900 OF oMainWnd PIXEL
	//**************************************************************************************************************
	// Grupo do ComboBOX - Numero do RA e Nome do Aluno
	//**************************************************************************************************************
	@ 05, 05 GROUP TO 115, 447 OF oDlg PIXEL

	@ 13, 10 SAY STR0055 SIZE  55,9 OF oDlg PIXEL COLOR CLR_BLUE //"Número do RA"
	@ 25, 10 MSGET cNumRA       SIZE  53,9 OF oDlg PIXEL When .F.
	@ 13, 80 SAY  STR0056 SIZE  55,9 OF oDlg PIXEL COLOR CLR_BLUE   //"Nome"
	@ 25, 80 MSGET cNomeAlu     SIZE 153,9 OF oDlg PIXEL When .F.

	//**************************************************************************************************************
	// Grupo do ComboBOX - Ano Letivo e Periodo do Ano
	//**************************************************************************************************************
	@ 13, 250 SAY STR0057 SIZE 55,9 OF oDlg PIXEL COLOR CLR_BLUE  //"Ano Letivo"
	@ 25, 250 MSGET cAnoLet     SIZE 30,9 OF oDlg PIXEL When .F.
	@ 13, 300 SAY STR0058 SIZE 55,9 OF oDlg PIXEL COLOR CLR_BLUE  //"Período Ano"
	@ 25, 300 MSGET cPerAno     SIZE 20,9 OF oDlg PIXEL When .F.

	//**************************************************************************************************************
	// Get Fixo com o Label do ComboBOX - Grupo de Cursos
	//**************************************************************************************************************
	@ 48, 10 SAY STR0059 SIZE 55,9 OF oDlg PIXEL COLOR CLR_BLUE  //"Grupo de Cursos"

	//**************************************************************************************************************
	// Grupo do ComboBOX - Grupo de Cursos
	//**************************************************************************************************************
	@ 60, 10 COMBOBOX oCmbGrupos VAR cItemGrupo PIXEL SIZE 155,9 ON CHANGE Ac241GetUn() ;
	FONT TFont():New("Courier New",6,0,.F.,.F.,,,,.F.,.F.,,,,,,) OF oDlg
	oCmbGrupos:lReadOnly := .F.

	//**************************************************************************************************************
	// Get Fixo com o Label do ComboBOX - Unidade
	//**************************************************************************************************************
	@ 48, 180 SAY STR0060 SIZE 55,9 OF oDlg PIXEL COLOR CLR_BLUE    //"Unidade"

	//**************************************************************************************************************
	// Grupo do ComboBOX - Unidade
	//**************************************************************************************************************
	@ 60, 180 COMBOBOX oCmbUnidad VAR cItemUnid PIXEL SIZE 155,9 ON CHANGE Ac241GetTu() ;
	FONT TFont():New("Courier New",6,0,.F.,.F.,,,,.F.,.F.,,,,,,) OF oDlg
	oCmbUnidad:lReadOnly := .F.

	//**************************************************************************************************************
	// Get Fixo com o Label do ComboBOX - Turnos
	//**************************************************************************************************************
	@ 48, 350 SAY STR0061 SIZE 55,9 OF oDlg PIXEL COLOR CLR_BLUE  //"Turno"

	//**************************************************************************************************************
	// Grupo do ComboBOX - Turno
	//**************************************************************************************************************
	@ 60, 350 COMBOBOX oCmbTurnos VAR cItemTurno PIXEL SIZE 60,9 ON CHANGE Ac241GetCP() ;
	FONT TFont():New("Courier New",6,0,.F.,.F.,,,,.F.,.F.,,,,,,) OF oDlg
	oCmbTurnos:lReadOnly := .F.

	//**************************************************************************************************************
	// Get Fixo com o Label do ComboBOX - Curso Padrao
	//**************************************************************************************************************
   	@ 83, 10 SAY STR0046 SIZE 38,8 OF oDlg PIXEL COLOR CLR_BLUE    //"Curso Padrão"

	//**************************************************************************************************************
	// Objeto ComboBOX do Curso Padrao
	//**************************************************************************************************************
	@ 95, 10 COMBOBOX oCmbCurPad VAR cItemCurPad PIXEL SIZE 155,9 ON CHANGE Ac241GetPe() ;
	FONT TFont():New("Courier New",6,0,.F.,.F.,,,,.F.,.F.,,,,,,) OF oDlg
	oCmbCurPad:lReadOnly := .T.

	//**************************************************************************************************************
	// Get Fixo com o Label do ComboBOX - Periodo Letivo
	//**************************************************************************************************************
   	@ 83, 180 SAY STR0062 SIZE 38,8 OF oDlg PIXEL COLOR CLR_BLUE //"Período Letivo"

	//**************************************************************************************************************
	// Objeto ComboBOX do Periodo Letivo
	//**************************************************************************************************************
	@ 95, 180 COMBOBOX oCmbPerLet VAR cItemPerLet PIXEL SIZE 30,9 ON CHANGE Ac241GetHb() ;
	FONT TFont():New("Courier New",6,0,.F.,.F.,,,,.F.,.F.,,,,,,) OF oDlg
	oCmbPerLet:lReadOnly := .T.

	//**************************************************************************************************************
	// Get Fixo com o Label do ComboBOX - Habilitacao
	//**************************************************************************************************************
   	@ 83, 232 SAY STR0063 SIZE 38,8 OF oDlg PIXEL COLOR CLR_BLUE //"Habilitacao"

	//**************************************************************************************************************
	// Objeto ComboBOX do Habilitacao
	//**************************************************************************************************************
	@ 95, 232 COMBOBOX oCmbHabili VAR cItemHabil PIXEL SIZE 155,9 ON CHANGE Ac241GetTm() ;
	FONT TFont():New("Courier New",6,0,.F.,.F.,,,,.F.,.F.,,,,,,) OF oDlg
	oCmbHabili:lReadOnly := .T.

	//**************************************************************************************************************
	// Get Fixo com o Label do ComboBOX - Turma
	//**************************************************************************************************************
   	@ 83, 400 SAY STR0064 SIZE 38,8 OF oDlg PIXEL COLOR CLR_BLUE     //"Turma"

	//**************************************************************************************************************
	// Objeto ComboBOX da Turma
	//**************************************************************************************************************
	@ 95, 400 COMBOBOX oCmbTurma VAR cItemTurma PIXEL SIZE 40,9 ;
	FONT TFont():New("Courier New",6,0,.F.,.F.,,,,.F.,.F.,,,,,,) OF oDlg
	oCmbTurma:lReadOnly := .T.

	//**************************************************************************************************************
	// Botao para confirmar a tela de Associacao de Turma
	//**************************************************************************************************************
	@ 123, 10 BUTTON oBtnConf ;
				PROMPT STR0065 ; //"Confirmar"
				PIXEL ;
				SIZE nTamXBtn,nTamYBtn ;
				MESSAGE Capital( Alltrim ( STR0065 ) ) ;
				OF oDlg
	oBtnConf:bAction := {|| Iif(Ac241TurOk(), oDlg:End(), .F.) }

	//**************************************************************************************************************
	// Botao para sair da tela de Associacao de Turma
	//**************************************************************************************************************
	@ 123, 65 BUTTON oBtnSair ;
				PROMPT STR0050 ;   //"Sair"
				PIXEL ;
				SIZE nTamXBtn,nTamYBtn ;
				MESSAGE Capital( Alltrim ( STR0050 ) ) ;
				OF oDlg
	oBtnSair:bAction := {|| oDlg:End() }

	//**************************************************************************************************************
	// Alimenta o ComboBOX do Grupo de Cursos
	//**************************************************************************************************************
	Ac241GrpCP()

ACTIVATE MSDIALOG oDlg 

RestArea(aAreaAnt)

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GrpCPºAutora ³Marcos Cesar        º Data ³  30/06/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a combobox com os grupos de curso.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac241GrpCP()

Local aGrupos := {}		// Array para armazenar os Grupos de Cursos retornados pela Query

CursorWait()

SX5->(dbSetOrder(1))
SX5->(dbSeek(xFilial("SX5") + "FC"))

While SX5->( !Eof() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == "FC"
	//**************************************************************************************************************
	// Alimentando o Array com os Cursos do Aluno selecionado
	//**************************************************************************************************************	
	aAdd( aGrupos, SubStr(SX5->X5_CHAVE,1, TamSX3("JAH_GRUPO")[1]) + " - " + SX5->X5_DESCRI)

	SX5->( DbSkip() )
EndDo

If Empty(aGrupos)
	aAdd( aGrupos, STR0066 ) //"Não existem grupos de cursos cadastrados"
EndIf

//******************************************************************************************************************
// Habilita o ComboBOX e adiciona Itens com o retorno da Query
//******************************************************************************************************************
oCmbGrupos:lReadOnly := .F.
oCmbGrupos:aItems := aClone (aGrupos)
oCmbGrupos:Refresh()

//******************************************************************************************************************
// Chamada da Funcao para preenchimento do ComboBox de Unidades.
//******************************************************************************************************************
If (!Empty(cItemGrupo),Ac241GetUn(), Nil)

CursorArrow()

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GetUnºAutor  ³Marcos Cesar        º Data ³  30/06/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a GetDados das Unidades que existem para o Grupo de   º±±
±±º          ³cursos selecionado pelo usuario.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac241GetUn()

Local aUnidades := {}
Local cQuery    := ""		// Variavel para armazenar a Query utilizada para o Filtro  

//******************************************************************************************************************
// Query para selecionar as Unidades de cada Grupo de Curso selecionado
//******************************************************************************************************************
cQuery := "  select JA3_CODLOC, JA3_DESLOC"
cQuery += "  from "+RetSQLName("JA3") + " JA3 , " + RetSQLName("JAH") + " JAH "
cQuery += "  where JA3_FILIAL 	= '" + xFilial("JA3") + "' "
cQuery += "  and JAH_FILIAL 	= '" + xFilial("JAH") + "' "
cQuery += "  and JAH_GRUPO  	= '" + SubStr(cItemGrupo,1, TamSX3("JAH_GRUPO")[1]) + "' "
cQuery += "  and JAH_UNIDAD  	= JA3_CODLOC "
cQuery += "  and JA3.D_E_L_E_T_ <> '*' "
cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
cQuery += "  order by JA3_CODLOC, JA3_DESLOC "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

QRY->( DbGoTop() )

While QRY->( !Eof() )
	If Empty( Ascan(aUnidades, QRY->JA3_CODLOC + " - " + QRY->JA3_DESLOC) )
		Aadd(aUnidades, QRY->JA3_CODLOC + " - " + QRY->JA3_DESLOC )
	EndIf

	QRY->(dbSkip())
EndDo

If Empty(aUnidades)
	Aadd(aUnidades, " ")
EndIf

//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
dbSelectArea("JA2")

//******************************************************************************************************************
// Habilita o ComboBOX e adiciona Itens com o retorno da Query
//******************************************************************************************************************
oCmbUnidad:lReadOnly := .F.
oCmbUnidad:aItems := aClone(aUnidades)
oCmbUnidad:Refresh()

//******************************************************************************************************************
// Chamada da Funcao para preenchimento da ComboBox de Turnos
//******************************************************************************************************************
Ac241GetTu()

Return .T.          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GetTuºAutor  ³Marcos Cesar        º Data ³  03/07/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a GetDados dos Turnos que existem para o Grupo de Cur-º±±
±±º          ³sos e a Unidade selecionada pelo usuario.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac241GetTu()

Local aTurnos := {}
Local cQuery  := ""		// Variavel para armazenar a Query utilizada para o Filtro

//******************************************************************************************************************
// Query para selecionar os Turnos de cada Grupo de Curso e Unidade selecionada
//******************************************************************************************************************
cQuery := "  select JAH_TURNO, X5_DESCRI"
cQuery += "  from "+RetSQLName("SX5") + " SX5 , " + RetSQLName("JAH") + " JAH "
cQuery += "  where X5_FILIAL 	= '" + xFilial("SX5") + "' "
cQuery += "  and JAH_FILIAL 	= '" + xFilial("JAH") + "' "
cQuery += "  and JAH_GRUPO  	= '" + SubStr(cItemGrupo,1, TamSX3("JAH_GRUPO")[1]) + "' "
cQuery += "  and JAH_UNIDAD  	= '" + SubStr(cItemUnid ,1, TamSX3("JAH_UNIDAD")[1]) + "' "
cQuery += "  and X5_TABELA      = 'F5'"
cQuery += "  and JAH_TURNO      = X5_CHAVE"
cQuery += "  and SX5.D_E_L_E_T_ <> '*' "
cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
cQuery += "  order by JAH_TURNO, X5_DESCRI "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

QRY->( DbGoTop() )

While QRY->( !Eof() )
	If Empty( Ascan(aTurnos, QRY->JAH_TURNO + " - " + QRY->X5_DESCRI) )
		Aadd(aTurnos, QRY->JAH_TURNO + " - " + QRY->X5_DESCRI )
	EndIf

	QRY->(dbSkip())
EndDo

If Empty(aTurnos)
	Aadd(aTurnos, " ")
EndIf

//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
dbSelectArea("JA2")

//******************************************************************************************************************
// Habilita o ComboBOX e adiciona Itens com o retorno da Query
//******************************************************************************************************************
oCmbTurnos:lReadOnly := .F.
oCmbTurnos:aItems := aClone(aTurnos)
oCmbTurnos:Refresh()

//******************************************************************************************************************
// Chamada da Funcao para preenchimento do ComboBox do Curso Padrao
//******************************************************************************************************************
Ac241GetCP()

Return .T.          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GetCPºAutor  ³Marcos Cesar        º Data ³  03/07/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a GetDados dos Cursos Padroes que existem para o Grupoº±±
±±º          ³de Cursos, a Unidade e o Turno selecionado pelo usuario.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac241GetCP()

Local aCurPad := {}
Local cQuery  := ""		// Variavel para armazenar a Query utilizada para o Filtro

//******************************************************************************************************************
// Query para selecionar os Cursos Padroes de cada Grupo de Curso, Unidade e Turno selecionado
//******************************************************************************************************************
If FunName() == "ACAA241"
	cQuery := "  select JAH_CURSO, JAF_DESC"
	cQuery += "  from "+RetSQLName("JAF") + " JAF , " + RetSQLName("JAH") + " JAH "
	cQuery += "  where JAF_FILIAL 	= '" + xFilial("JAF") + "' "
	cQuery += "  and JAH_FILIAL 	= '" + xFilial("JAH") + "' "
	cQuery += "  and JAH_GRUPO  	= '" + SubStr(cItemGrupo,1, TamSX3("JAH_GRUPO")[1]) + "' "
	cQuery += "  and JAH_UNIDAD  	= '" + SubStr(cItemUnid ,1, TamSX3("JAH_UNIDAD")[1]) + "' "
	cQuery += "  and JAH_TURNO  	= '" + SubStr(cItemTurno,1, TamSX3("JAH_TURNO")[1]) + "' "
	cQuery += "  and JAH_CURSO  	= JAF_COD "
	cQuery += "  and JAF.D_E_L_E_T_ <> '*' "
	cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
	cQuery += "  order by JAH_CURSO, JAF_DESC "
Else
	cQuery := "  select JAH_CURSO, JAF_DESC"
	cQuery += "  from "+RetSQLName("JAF") + " JAF , "+RetSQLName("JAH") + " JAH , "+RetSQLName("JAR") + " JAR "
	cQuery += "  where JAF_FILIAL 	= '" + xFilial("JAF") + "' "
	cQuery += "  and JAH_FILIAL 	= '" + xFilial("JAH") + "' "
	cQuery += "  and JAR_FILIAL 	= '" + xFilial("JAR") + "' "
	cQuery += "  and JAH_GRUPO  	= '" + SubStr(cItemGrupo,1, TamSX3("JAH_GRUPO")[1]) + "' "
	cQuery += "  and JAH_UNIDAD  	= '" + SubStr(cItemUnid ,1, TamSX3("JAH_UNIDAD")[1]) + "' "
	cQuery += "  and JAH_TURNO  	= '" + SubStr(cItemTurno,1, TamSX3("JAH_TURNO")[1]) + "' "
	cQuery += "  and JAH_CURSO  	= JAF_COD "
	cQuery += "  and JAR_CODCUR		= JAH_CODIGO "
	cQuery += "  and JAR_ANOLET		= '" + cAnoLet + "' "
	cQuery += "  and JAR_PERIOD		= '" + cPerAno + "' "
	cQuery += "  and JAF.D_E_L_E_T_ <> '*' "
	cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
	cQuery += "  and JAR.D_E_L_E_T_ <> '*' "
	cQuery += "  order by JAH_CURSO, JAF_DESC "
EndIf

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

QRY->( DbGoTop() )

While QRY->( !Eof() )
	If Empty( Ascan(aCurPad, QRY->JAH_CURSO + " - " + QRY->JAF_DESC) )
		Aadd(aCurPad, QRY->JAH_CURSO + " - " + QRY->JAF_DESC )
	EndIf

	QRY->(dbSkip())
EndDo

If Empty(aCurPad)
	Aadd(aCurPad, " ")
EndIf

//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
dbSelectArea("JA2")

//******************************************************************************************************************
// Habilita o ComboBOX e adiciona Itens com o retorno da Query
//******************************************************************************************************************
oCmbCurPad:lReadOnly := .F.
oCmbCurPad:aItems := aClone(aCurPad)
oCmbCurPad:Refresh()

//******************************************************************************************************************
// Chamada da Funcao para preenchimento do ComboBox de Periodos Letivos
//******************************************************************************************************************
If FunName() == "ACAA241"
	Ac241GetPe()
Else
	Ac280GetPe()
EndIf

Return .T.          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GetPeºAutor  ³Marcos Cesar        º Data ³  03/07/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a GetDados dos Periodos Letivos que existem para o    º±±
±±º          ³Grupo de Cursos, a Unidade, o Turno e o Curso Padrao seleci-º±±
±±º          ³onado pelo usuario.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac241GetPe()

Local aPerLet := {}
Local cQuery  := ""		// Variavel para armazenar a Query utilizada para o Filtro

//******************************************************************************************************************
// O Ano Letivo e o Periodo do Ano sao obtidos atraves de um parametro, onde o usuario informa o periodo corrente
//******************************************************************************************************************
Local cAnoLet := GetNewPar( "MV_ACANOCR", Space(4) )  //Parametro que controla o Ano Letivo corrente
Local cPerAno := GetNewPar( "MV_ACPERCR", Space(2) )  //Parametro que controla o Periodo do Ano corrente

//******************************************************************************************************************
// Query para selecionar os Periodos Letivos de cada Grupo de Curso, Unidade, Turno e Curso Padrao selecionado
//******************************************************************************************************************
cQuery := "  select JAR_PERLET"
cQuery += "  from "+RetSQLName("JAR") + " JAR , " + RetSQLName("JAH") + " JAH "
cQuery += "  where JAR_FILIAL 	= '" + xFilial("JAR") + "' "
cQuery += "  and JAH_FILIAL 	= '" + xFilial("JAH") + "' "
cQuery += "  and JAH_GRUPO  	= '" + SubStr(cItemGrupo ,1, TamSX3("JAH_GRUPO")[1]) + "' "
cQuery += "  and JAH_UNIDAD  	= '" + SubStr(cItemUnid  ,1, TamSX3("JAH_UNIDAD")[1]) + "' "
cQuery += "  and JAH_TURNO  	= '" + SubStr(cItemTurno ,1, TamSX3("JAH_TURNO")[1]) + "' "
cQuery += "  and JAH_CURSO  	= '" + SubStr(cItemCurPad,1, TamSX3("JAH_CURSO")[1]) + "' "
cQuery += "  and JAH_CODIGO  	= JAR_CODCUR "
cQuery += "  and JAR_ANOLET  	= '" + cAnoLet + "' "
cQuery += "  and JAR_PERIOD  	= '" + cPerAno + "' "
cQuery += "  and JAR.D_E_L_E_T_ <> '*' "
cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
cQuery += "  order by JAR_PERLET "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

QRY->( DbGoTop() )

While QRY->( !Eof() )
	If Empty( Ascan(aPerLet, QRY->JAR_PERLET) )
		Aadd(aPerLet, QRY->JAR_PERLET )
	EndIf

	QRY->(dbSkip())
EndDo

If Empty(aPerLet)
	Aadd(aPerLet, " ")
EndIf

//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
dbSelectArea("JA2")

//******************************************************************************************************************
// Habilita o ComboBOX e adiciona Itens com o retorno da Query
//******************************************************************************************************************
oCmbPerLet:lReadOnly := .F.
oCmbPerLet:aItems := aClone(aPerLet)
oCmbPerLet:Refresh()

//******************************************************************************************************************
// Chamada da Funcao para preenchimento do ComboBox de Habilitacao
//******************************************************************************************************************
Ac241GetHb()

Return .T.          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GetHbºAutor  ³Marcos Cesar        º Data ³  03/07/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a GetDados das Habilitacoes que existem para o Grupo  º±±
±±º          ³de Cursos, a Unidade, o Turno, o Curso Padrao e o Periodo   º±±
±±º          ³Letivo selecionado pelo usuario.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac241GetHb()

Local aHabili := {}
Local cQuery  := ""		// Variavel para armazenar a Query utilizada para o Filtro

//******************************************************************************************************************
// Query para selecionar as Habilitacoes de cada Grupo de Curso, Unidade, Turno, Curso Padrao e Periodo Letivo 
// selecionado
//******************************************************************************************************************
cQuery := "  select JAR_HABILI, JDK_DESC"
cQuery += "  from "+RetSQLName("JAR") + " JAR , " + RetSQLName("JAH") + " JAH , " + RetSQLName("JDK") + " JDK "
cQuery += "  where JAR_FILIAL 	= '" + xFilial("JAR") + "' "
cQuery += "  and JAH_FILIAL 	= '" + xFilial("JAH") + "' "
cQuery += "  and JDK_FILIAL 	= '" + xFilial("JDK") + "' "
cQuery += "  and JAH_GRUPO  	= '" + SubStr(cItemGrupo ,1, TamSX3("JAH_GRUPO")[1]) + "' "
cQuery += "  and JAH_UNIDAD  	= '" + SubStr(cItemUnid  ,1, TamSX3("JAH_UNIDAD")[1]) + "' "
cQuery += "  and JAH_TURNO  	= '" + SubStr(cItemTurno ,1, TamSX3("JAH_TURNO")[1]) + "' "
cQuery += "  and JAH_CURSO  	= '" + SubStr(cItemCurPad,1, TamSX3("JAH_CURSO")[1]) + "' "
cQuery += "  and JAR_PERLET  	= '" + SubStr(cItemPerLet,1, TamSX3("JAR_PERLET")[1]) + "' "
cQuery += "  and JAH_CODIGO  	= JAR_CODCUR "
cQuery += "  and JAR_HABILI  	= JDK_CODIGO "
cQuery += "  and JAR.D_E_L_E_T_ <> '*' "
cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
cQuery += "  and JDK.D_E_L_E_T_ <> '*' "
cQuery += "  order by JAR_HABILI "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

QRY->( DbGoTop() )

While QRY->( !Eof() )
	If Empty( Ascan(aHabili, QRY->JAR_HABILI) )
		Aadd(aHabili, QRY->JAR_HABILI )
	EndIf

	QRY->(dbSkip())
EndDo

If Empty(aHabili)
	Aadd(aHabili, " ")
EndIf

//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
dbSelectArea("JA2")

//******************************************************************************************************************
// Habilita o ComboBOX e adiciona Itens com o retorno da Query
//******************************************************************************************************************
oCmbHabili:lReadOnly := .F.
oCmbHabili:aItems := aClone(aHabili)
oCmbHabili:Refresh()

//******************************************************************************************************************
// Chamada da Funcao para preenchimento do ComboBox de Turmas
//******************************************************************************************************************
If FunName() == "ACAA241"
	Ac241GetTm()
EndIf

Return .T.          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GetTmºAutor  ³Marcos Cesar        º Data ³  03/07/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a GetDados das Turmas que existem para o Grupo de Cur-º±±
±±º          ³sos, a Unidade, o Turno, o Curso Padrao, o Periodo Letivo e º±±
±±º          ³a Habilitacao selecionado pelo usuario.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241GetTm()

Local aTurmas := {}
Local cQuery  := ""		// Variavel para armazenar a Query utilizada para o Filtro

//******************************************************************************************************************
// O Ano Letivo e o Periodo do Ano sao obtidos atraves de um parametro, onde o usuario informa o periodo corrente
//******************************************************************************************************************
Local cAnoLet := GetNewPar( "MV_ACANOCR", Space(4) )  //Parametro que controla o Ano Letivo corrente
Local cPerAno := GetNewPar( "MV_ACPERCR", Space(2) )  //Parametro que controla o Periodo do Ano corrente

//******************************************************************************************************************
// Query para selecionar as Turmas de cada Grupo de Curso, Unidade, Turno, Curso Padrao, Periodo Letivo e
// Habilitacao selecionado
//******************************************************************************************************************
cQuery := "  select JBO_TURMA "
cQuery += "  from "+RetSQLName("JAH") + " JAH , " + RetSQLName("JBO") + " JBO , " +;
					RetSQLName("JBK") + " JBK , " + RetSQLName("JAR") + " JAR "
cQuery += "  where JAH_FILIAL 	= '" + xFilial("JAH") + "' "
cQuery += "  and JBO_FILIAL 	= '" + xFilial("JBO") + "' "
cQuery += "  and JBK_FILIAL 	= '" + xFilial("JBK") + "' "
cQuery += "  and JAR_FILIAL 	= '" + xFilial("JAR") + "' "
cQuery += "  and JAH_GRUPO  	= '" + SubStr(cItemGrupo ,1, TamSX3("JAH_GRUPO")[1]) + "' "
cQuery += "  and JAH_UNIDAD  	= '" + SubStr(cItemUnid  ,1, TamSX3("JAH_UNIDAD")[1]) + "' "
cQuery += "  and JAH_TURNO  	= '" + SubStr(cItemTurno ,1, TamSX3("JAH_TURNO")[1]) + "' "
cQuery += "  and JAH_CURSO  	= '" + SubStr(cItemCurPad,1, TamSX3("JAH_CURSO")[1]) + "' "

cQuery += "  and JAR_CODCUR		= JAH_CODIGO"
cQuery += "  and JAR_ANOLET  	= '" + cAnoLet + "' "
cQuery += "  and JAR_PERIOD  	= '" + cPerAno + "' "

cQuery += "  and JBO_CODCUR		= JAR_CODCUR"
cQuery += "  and JBO_PERLET  	= '" + SubStr(cItemPerLet,1, TamSX3("JBO_PERLET")[1]) + "' "
cQuery += "  and JBO_HABILI  	= '" + SubStr(cItemHabil ,1, TamSX3("JBO_HABILI")[1]) + "' "

If GetNewPar( "MV_ACMSVAG", "2" ) == "2" //Parametro que indica se a matricula para uma turma sem vagas pode ser realizada
	cQuery += "  and JBO_LIVRE > 0 "
EndIf

cQuery += "  and JBK_CODCUR		= JBO_CODCUR "
cQuery += "  and JBK_PERLET		= JBO_PERLET "
cQuery += "  and JBK_HABILI		= JBO_HABILI "
cQuery += "  and JBK_TURMA		= JBO_TURMA "
cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
cQuery += "  and JBO.D_E_L_E_T_ <> '*' "
cQuery += "  and JBK.D_E_L_E_T_ <> '*' "
cQuery += "  and JAR.D_E_L_E_T_ <> '*' "
cQuery += "  order by JBO_TURMA "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

QRY->( DbGoTop() )

While QRY->( !Eof() )
	If Empty( Ascan(aTurmas, QRY->JBO_TURMA) )
		Aadd(aTurmas, QRY->JBO_TURMA )
	EndIf

	QRY->(dbSkip())
EndDo

If Empty(aTurmas)
	Aadd(aTurmas, " ")
EndIf

//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
dbSelectArea("JA2")

//******************************************************************************************************************
// Habilita o ComboBOX e adiciona Itens com o retorno da Query
//******************************************************************************************************************
oCmbTurma:lReadOnly := .F.
oCmbTurma:aItems := aClone(aTurmas)
oCmbTurma:Refresh()

Return .T.          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241TurOkºAutor  ³Marcos Cesar        º Data ³  04/07/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Confirma a associacao da turma para o aluno no Curso Vigenteº±±
±±º          ³que esteja relacionado ao Grupo de Curso, Unidade, Turno,   º±±
±±º          ³Curso Padrao, Periodo Letivo, Habilitacao e Turma seleciona-º±±
±±º          ³do pelo usuario.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241TurOk()

Local aPreReq     := {}
Local cQuery      := ""		// Variavel para armazenar a Query utilizada para o Filtro
Local cTurmaConf  := SubStr(cItemTurma ,1, TamSX3("JBO_TURMA")[1])
Local cAtuCodCur  := ""
Local cAtuPerLet  := ""
Local cAtuHabili  := ""
Local cAtuTurma   := ""
Local lRet        := .T.
Local lDispensado := .F.
Local lOptativa   := .F.
Local lEscolDia   := .F.
Local aBolRet     := {}             
Local lAtiva	  := .T.	
Local nRecJBE     := 0
Local cPerAnt     := ""

//******************************************************************************************************************
// Dados do aluno e do Curso Vigente posicionado pelo usuario
//******************************************************************************************************************
Local cNumRA   := AC241RA()
Local cCodCur  := AC241CodCur()  
Local cPerLet  := AC241PerLet()
Local cHabili  := AC241Habili() 
             
CursorWait()

//******************************************************************************************************************
// Verifica se existe alguma turma
//******************************************************************************************************************
If Empty(cTurmaConf)
	MsgAlert(STR0067) //"A turma de associação do aluno não foi informada."

	lRet := .F.
Else
	//**************************************************************************************************************
	// Query para selecionar os Cursos Vigentes disponiveis para a associacao de turma do aluno e confirmacao da
	// matricula.
	//**************************************************************************************************************
	cQuery := "  select JAH_CODIGO "
	cQuery += "  from "+RetSQLName("JAH") + " JAH , " + RetSQLName("JBO") + " JBO , " +;
						RetSQLName("JBK") + " JBK "
	cQuery += "  where JAH_FILIAL 	= '" + xFilial("JAH") + "' "
	cQuery += "  and JBO_FILIAL 	= '" + xFilial("JBO") + "' "
	cQuery += "  and JBK_FILIAL 	= '" + xFilial("JBK") + "' "
	cQuery += "  and JAH_GRUPO  	= '" + SubStr(cItemGrupo ,1, TamSX3("JAH_GRUPO")[1]) + "' "
	cQuery += "  and JAH_UNIDAD  	= '" + SubStr(cItemUnid  ,1, TamSX3("JAH_UNIDAD")[1]) + "' "
	cQuery += "  and JAH_TURNO  	= '" + SubStr(cItemTurno ,1, TamSX3("JAH_TURNO")[1]) + "' "
	cQuery += "  and JAH_CURSO  	= '" + SubStr(cItemCurPad,1, TamSX3("JAH_CURSO")[1]) + "' "
	cQuery += "  and JBO_CODCUR		= JAH_CODIGO "
	cQuery += "  and JBO_PERLET  	= '" + SubStr(cItemPerLet,1, TamSX3("JBO_PERLET")[1]) + "' "
	cQuery += "  and JBO_HABILI  	= '" + SubStr(cItemHabil ,1, TamSX3("JBO_HABILI")[1]) + "' "
	cQuery += "  and JBO_TURMA  	= '" + cTurmaConf + "' "

	If GetNewPar( "MV_ACMSVAG", "2" ) == "2" //Parametro que indica se a matricula para uma turma sem vagas pode ser realizada
		cQuery += "  and JBO_LIVRE > 0 "
	EndIf

	cQuery += "  and JBK_CODCUR		= JBO_CODCUR "
	cQuery += "  and JBK_PERLET		= JBO_PERLET "
	cQuery += "  and JBK_HABILI		= JBO_HABILI "
	cQuery += "  and JBK_TURMA		= JBO_TURMA "
	cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
	cQuery += "  and JBO.D_E_L_E_T_ <> '*' "
	cQuery += "  and JBK.D_E_L_E_T_ <> '*' "
	cQuery += "  order by JAH_CODIGO "

	cQuery := ChangeQuery( cQuery )

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

	QRY->( DbGoTop() )

	//**************************************************************************************************************
	// Realiza a matricula do aluno, associando-o a uma turma.
	//**************************************************************************************************************
	If QRY->( !Eof() )
		//**********************************************************************************************************
		// Pesquisa o Curso Vigente no qual o aluno estava sem associacao de turma.
		//**********************************************************************************************************
		JBE->(dbSetOrder(1))
		JBE->(dbSeek(xFilial("JBE") + cNumRA + cCodCur + cPerLet + cHabili + Space(TamSX3("JBE_TURMA")[1])))

		If JBE->(Found())
			//********************************************************************************************************
			// Caso o aluno tenha boleto baixado neste momento, e estiver com a situacao de pré-matriculado, o sistema
			// deve deixar o aluno ativo. A funcao AC480BolPg verifica se existe titulo de rematricula para o aluno.
			// A posicao 5 do seu retorno indica o campo E1_SALDO do boleto
			//********************************************************************************************************
			lAtiva 	:= .F.
			aBolRet := AC480BolPg( JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI )    
			if len(aBolRet) > 0 .AND. aBolRet[1][5] == 0 .AND. JBE->JBE_SITUAC = "1" // esta com boleto baixado e situacao de pre matriculado
			   nRecJBE := JBE->( Recno() )
			   lAtiva 	:= .T. 
			   cPerAnt  := iif( Val( JBE->JBE_PERLET ) - 1  == 0, StrZero(1,nTamPerlet), StrZero( Val( JBE->JBE_PERLET ) - 1 ,nTamPerlet) )
			   //******************************************************************************************************
			   // Desativa o periodo anterior para que o proximo periodo seja ativadoma. Como o usuario pode alterar o
			   //******************************************************************************************************			
			  JBE->( dbsetorder(3) ) 
			   if JBE->(dbSeek(xFilial("JBE") + "1" + cNumRA + cCodCur + cPerAnt + cHabili ) )			
			      if Reclock("JBE",.F.)
			         JBE->JBE_ATIVO := "2"
			         JBE->( MsUnlock() )
			      endif  
			      
				   If TCCanOpen(RetSqlName("JJ2"))
						JJ2->( dbSetOrder( 1 ) )
				   		If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
				   			While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
					   			RecLock( "JJ2", .F. )	
								JJ2->JJ2_ATIVO  := "2"	
				   		   		JJ2->( MsUnlock() )
				   		   
				   				JJ2->(dbSkip())
				   			End
					    Endif
					Endif 
			      
			   endif
			   JBE->( dbgoto( nRecJBE ) )
			endif		  
			
			//******************************************************************************************************
			// Atualiza os dados no Header de Alocacao do aluno, associando-o a turma. Como o usuario pode alterar o
			// Curso Padrao, o Periodo Letivo e a Habilitacao na qual o aluno se encontra, gravaremos tambem a in-
			// formacao completa do curso (Curso Vigente, Periodo Letivo e Habilitacao).
			//******************************************************************************************************
			
			RecLock("JBE", .F.)
			JBE->JBE_CODCUR := QRY->JAH_CODIGO
			JBE->JBE_PERLET := SubStr(cItemPerLet,1, TamSX3("JBO_PERLET")[1])
			JBE->JBE_HABILI := SubStr(cItemHabil ,1, TamSX3("JBO_HABILI")[1])
			JBE->JBE_TURMA  := cTurmaConf
			if lAtiva
			   JBE->JBE_ATIVO 		    := "1" // sim
			   JBE->JBE_SITUAC 			:= "2" // matriculado
			endif
			JBE->(MsUnlock())

			//******************************************************************************************************
			// Armazena as variaveis que serao utilizadas para atualizar a GetDados do Periodo Letivo, da tela ante-
			// rior, com o Curso Vigente, Periodo Letivo, Habilitacao e Turma associado ao aluno na confirmacao da
			// matricula.
			//******************************************************************************************************
			cAtuCodCur := QRY->JAH_CODIGO
			cAtuPerLet := SubStr(cItemPerLet,1, TamSX3("JBO_PERLET")[1])
			cAtuHabili := SubStr(cItemHabil ,1, TamSX3("JBO_HABILI")[1])
			cAtuTurma  := cTurmaConf

			//******************************************************************************************************
			// Grava a grade de aulas do aluno.
			//******************************************************************************************************
			JBL->(dbSeek(xFilial("JBL") + JBE->JBE_CODCUR + JBE->JBE_PERLET + JBE->JBE_HABILI + JBE->JBE_TURMA))

			While   JBL->JBL_CODCUR == JBE->JBE_CODCUR .And. JBL->JBL_PERLET == JBE->JBE_PERLET .And. ;
					JBL->JBL_HABILI == JBE->JBE_HABILI .And. JBL->JBL_TURMA  == JBE->JBE_TURMA  .And. ;
					JBL->JBL_FILIAL == xFilial("JBL")
				aPreReq := {}

				//**************************************************************************************************
				// Verifica se o aluno ja foi dispensado na disciplina.
				//**************************************************************************************************
				JCO->( dbSetOrder(1) )	// RA + Curso + Perido Letivo + Disciplina
				lDispensado:= JCO->( dbSeek(xFilial("JCO")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBL->JBL_CODDIS ) )

				//**************************************************************************************************
				// Pesquisa o Cadastro de Curso Vigente x Grade Curricular para verificar se a disciplina esta con-
				// figurada como optativa e como Escolhe Dia igual a "Sim".
				//**************************************************************************************************
				JAS->(dbSetOrder(2))
				JAS->(dbSeek(xFilial("JAS") + JBE->JBE_CODCUR + JBE->JBE_PERLET + JBE->JBE_HABILI + JBL->JBL_CODDIS))

				lOptativa := Iif(JAS->(Found()) .And. JAS->JAS_TIPO == "2"  , .T., .F.)
				lEscolDia := Iif(JAS->(Found()) .And. JAS->JAS_ESCDIA == "1", .T., .F.)

				//**************************************************************************************************
				// Verifica se a disciplina possui pre-requisitos que ainda nao foram cursados.
				//**************************************************************************************************
				aPreReq := A350PreReq(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBL->JBL_CODDIS)

				//**************************************************************************************************
				// Grava a disciplina apenas se ela nao foi configurada como Optativa e Escolhe dia igual a "Sim".
				//**************************************************************************************************
				If !lOptativa .And. !lEscolDia
					RecLock("JC7", .T.)

					JC7->JC7_FILIAL := xFilial("JC7")
					JC7->JC7_NUMRA  := JBE->JBE_NUMRA
					JC7->JC7_CODCUR := JBE->JBE_CODCUR
					JC7->JC7_PERLET := JBE->JBE_PERLET
					JC7->JC7_HABILI := JBE->JBE_HABILI
					JC7->JC7_TURMA  := JBE->JBE_TURMA
					JC7->JC7_SITDIS := "010"
					JC7->JC7_SITUAC := Iif(Len(aPreReq) > 0, "A", "1")  // A=A cursar
					JC7->JC7_DIASEM := JBL->JBL_DIASEM
					JC7->JC7_HORA1  := JBL->JBL_HORA1
					JC7->JC7_HORA2  := JBL->JBL_HORA2
					JC7->JC7_DISCIP := JBL->JBL_CODDIS
					JC7->JC7_CODPRF := JBL->JBL_MATPRF
					JC7->JC7_CODLOC := JBL->JBL_CODLOC
					JC7->JC7_CODPRE := JBL->JBL_CODPRE
					JC7->JC7_ANDAR  := JBL->JBL_ANDAR
					JC7->JC7_CODSAL := JBL->JBL_CODSAL
					JC7->JC7_CODHOR := JBL->JBL_CODHOR
					JC7->JC7_CODPR2 := JBL->JBL_MATPR2
					JC7->JC7_CODPR3 := JBL->JBL_MATPR3
					JC7->JC7_CODPR4 := JBL->JBL_MATPR4
					JC7->JC7_CODPR5 := JBL->JBL_MATPR5
					JC7->JC7_CODPR6 := JBL->JBL_MATPR6
					JC7->JC7_CODPR7 := JBL->JBL_MATPR7
					JC7->JC7_CODPR8 := JBL->JBL_MATPR8
            
					If JC7->(FieldPos("JC7_SEQ")) > 0
						JC7->JC7_SEQ := ACSequence(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI)
					EndIf

					If lDispensado
						JC7->JC7_MEDFIM := JCO->JCO_MEDFIM
						JC7->JC7_MEDCON := JCO->JCO_MEDCON
						JC7->JC7_CODINS := JCO->JCO_CODINS
						JC7->JC7_ANOINS := JCO->JCO_ANOINS
					EndIf

					JC7->(MsUnLock())
        	    EndIf

				JBL->(dbSkip())
			EndDo

			//******************************************************************************************************
			// Recalcula as vagas do curso.
			//******************************************************************************************************
			ACM010Rec( JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI)

			//******************************************************************************************************
			// Chama a funcao que verificara a necessidade de gerar o titulo de matricula.
			//******************************************************************************************************
			AC680Bolet(,,JBE->JBE_NUMRA,JBE->JBE_NUMRA,JBE->JBE_CODCUR,JBE->JBE_CODCUR,,JBE->JBE_PERLET,JBE->JBE_TURMA,,,,,,,JBE->JBE_HABILI)
		EndIf

//		QRY->(dbSkip())
	EndIf

	//**************************************************************************************************************
	// Atualiza a GetDados dos Periodos Letivos, da tela anterior, com o Curso Vigente, Periodo Letivo, Habilitacao
	// e Turma associado ao aluno na confirmacao da matricula.
	//**************************************************************************************************************
	oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_CODCUR" })] := cAtuCodCur
	oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_PERLET" })] := cAtuPerLet
	oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_HABILI" })] := cAtuHabili
	oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_TURMA" })]  := cAtuTurma

	oGetPL:oBrowse:Refresh()

	//**************************************************************************************************************
	// Apaga a Query
	//**************************************************************************************************************
	QRY->( dbCloseArea() )
	dbSelectArea("JA2")

	//**************************************************************************************************************
	// Chamada da Funcao para preenchimento da GetDados de Disciplinas
	//**************************************************************************************************************
	Ac241GetDC(cAtuCodCur,cAtuPerLet,cAtuHabili,cAtuTurma)
EndIf

//**************************************************************************************************************
// Atualiza os dados dos alunos
//**************************************************************************************************************
Ac241CurVG()
CursorArrow()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241DadosºAutora ³Flavia Monzano      º Data ³  20/01/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Preenchimento das Variaveis da Enchoice                     º±±
±±º          ³[01] - Array com os Campos da Enchoice                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241Dados( aEnchAluno )
//Declaração de vari´veis Locais
Local nX := 0

CursorWait()
JA2->( dbSetOrder( 1 ) )
JA2->( dbSeek( xFilial( "JA2" ) + M->&( aEnchAluno[1][1] ) ) )
For nX := 1 to Len( aEnchAluno )
	M->&( aEnchAluno[nX][1] ) := &( "JA2->" + aEnchAluno[nX][1] )
Next nX
Aadd( aCampMemo,{ M->JA2_NUMRA,M->JA2_NOME,M->JA2_FRESID,M->JA2_FCELUL,M->JA2_EMAIL } ) 
aCampos := {}
aCampos := AClone(aCampMemo)
JA2->JA2_NUMRA 	:= JA2->JA2_NUMRA
JA2->JA2_NOME 	:= JA2->JA2_NOME
JA2->JA2_FRESID := JA2->JA2_FRESID
JA2->JA2_EMAIL 	:= JA2->JA2_EMAIL
JA2->JA2_FCELUL := JA2->JA2_FCELUL
CursorArrow()

Return( .T. )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241TriggºAutor  ³Flavia Monzano      º Data ³  22/01/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Dispara os Gatihos Trazidos do SX3                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241Trigg()
                 
If ExistTrigger( ReadVar() )
	RunTrigger( 1 )
Endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241CurVGºAutora ³Flavia Monzano      º Data ³  23/01/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra os Cursos Vigentes do Aluno selecionado              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241CurVG()

Local aSx3BoxA	:= RetSX3Box( Posicione( "SX3", 2, "JBE_ATIVO", "X3CBox()" ),,, 1 )	// Array para armazenar as variaveis do campo ATIVO
Local aSx3BoxS	:= RetSX3Box( Posicione( "SX3", 2, "JBE_SITUAC", "X3CBox()" ),,, 1 )	// Array para armazenar as variaveis do campo SITUACAO
Local cQuery  	:= ""		// Variavel para armazenar a Query utilizada para o Filtro
Local aCursos	:= {}		// Array para armazenar os Cursos retornados pela Query

CursorWait()

//******************************************************************************************************************
// Query para selecionar o ultimo Periodo Letivo de cada Curso do Aluno com sua Situacao
//******************************************************************************************************************
cQuery := "  select JBE_PERLET, JAH_CURSO, JAF_DESC,  JBE_ATIVO, JBE_SITUAC"
cQuery += "  from " +RetSQLName("JBE") + " JBE , " + RetSQLName("JAF") + " JAF , " + RetSQLName("JAH") + " JAH " 
cQuery += "  where JBE_FILIAL 	= '" + xFilial("JBE") + "' "
cQuery += "  and JAH_FILIAL 	= '" + xFilial("JAH") + "' "
cQuery += "  and JAF_FILIAL 	= '" + xFilial("JAF") + "' "
cQuery += "  and JBE_CODCUR 	= JAH_CODIGO "
cQuery += "  and JAF_COD 		= JAH_CURSO "
cQuery += "  and JBE_NUMRA  	= '" + M->JA2_NUMRA + "' "  
cQuery += "  and JBE.D_E_L_E_T_ <> '*' "
cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
cQuery += "  and JBE_PERLET in("
cQuery += "  select max(JBE_PERLET)"
cQuery += "  from "+RetSQLName("JBE") + " JBE " 
cQuery += "  where JBE_FILIAL 	= '" + xFilial("JBE") + "' "
cQuery += "  and JBE_NUMRA  	= '" + M->JA2_NUMRA + "' "  
cQuery += "  and JBE.D_E_L_E_T_ <> '*' "
cQuery += "  group by JBE_CODCUR) "
cQuery += "  GROUP BY "
cQuery += "          JBE_PERLET, "
cQuery += "          JAH_CURSO,  "
cQuery += "          JAF_DESC,   "
cQuery += "          JBE_ATIVO,  "
cQuery += "          JBE_SITUAC  "
cQuery += " ORDER BY
cQuery += "         JBE_ATIVO "
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

QRY->( DbGoTop() )
While QRY->( !Eof() )
	//**************************************************************************************************************
	// Tratamento da Situacao de cada Curso do Aluno
	//**************************************************************************************************************
	if aScan( aCursos, {|x| Left(x,Len(QRY->JAH_CURSO)) == QRY->JAH_CURSO } ) == 0
		cSituacao := If(Ascan( aSx3BoxS, { |aBox| aBox[2] = QRY->JBE_SITUAC } ) == 1, aSx3BoxS[Ascan( aSx3BoxS, { |aBox| aBox[2] = QRY->JBE_SITUAC } )][3], If (Ascan( aSx3BoxA, { |aBox| aBox[2] = QRY->JBE_ATIVO } ) == 1, aSx3BoxS[Ascan( aSx3BoxS, { |aBox| aBox[2] = QRY->JBE_SITUAC } )][3] ,aSx3BoxA[Ascan( aSx3BoxA, { |aBox| aBox[2] = QRY->JBE_ATIVO } )][3]))
		cSituacao := If( Upper(Alltrim(cSituacao)) == "NAO", "CURSADO", cSituacao )
		
		//**************************************************************************************************************
		// Alimentando o Array com os Cursos do Aluno selecionado
		//**************************************************************************************************************	
		aAdd( aCursos, QRY->JAH_CURSO + "-" + AllTrim(QRY->JAF_DESC) + " ( " + Upper(AllTrim(cSituacao)) + " ) ")
	endif
	
 	QRY->( DbSkip() )
End            

if Empty(aCursos)
	aAdd( aCursos, STR0068 ) //"Aluno sem matrícula"
endif

//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
dbSelectArea("JA2")

//******************************************************************************************************************
// Habilita o ComboBOX e adiciona Itens com o retorno da Query
//******************************************************************************************************************
oCmbCursos:lReadOnly := .F.
oCmbCursos:aItems := aClone (aCursos)  
oCmbCursos:Refresh()
//******************************************************************************************************************
// Chamada da Funcao para preenchimento da GetDados de Periodos Letivos
//******************************************************************************************************************
If (!Empty(cItem),Ac241GetPL(), Nil)

CursorArrow()
			             
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GetPLºAutora ³Flavia Monzano      º Data ³  24/01/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a GetDados dos Periodos Letivos do Curso selecionado  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241GetPL()
Local aGetDPL := {}
Local aCamposUsr:= {}      	// Array Auxiliar com as Informacoes dos campos de usuario da Enchoice
Local nX		:= 0       	// Variavel Auxiliar do For-Next                          
Local cQuery  	:= ""		// Variavel para armazenar a Query utilizada para o Filtro  
Local nCount  	:= 0		// Variavel contar os registros retornados pela Query  
Local aCurDPs   := {}       // Verifica e Lista Alocação de Cursos em DP para o Aluno
Local nInd
Local cAno      := ""
Local cPeriodo 	:= ""
Local cAtivo 	:= ""
Local cSituac 	:= ""
Local cCurso 	:= ""
Local cDescC 	:= ""
Local cPerlet 	:= ""
Local cUnidade 	:= ""
Local cTurno 	:= ""
Local cDescTur 	:= ""
Local cHabili 	:= ""
Local cDescHab 	:= ""
Local cTurma 	:= ""
Local cDtMatri 	:= ""  
Local cReplic   := ""

aColsPL	:= {}

//******************************************************************************************************************
// Query para selecionar os Periodos Letivos de cada Curso selecionado
//******************************************************************************************************************
cQuery := "  select JBE_ANOLET, JBE_PERIOD, JBE_PERLET, JBE_CODCUR, JBE_ATIVO, JBE_SITUAC, JAH_UNIDAD, JAH_TURNO, JBE_TURMA, JBE_HABILI,JBE_DTMATR"
cQuery += "  from "+RetSQLName("JBE") + " JBE , " + RetSQLName("JAH") + " JAH "
cQuery += "  where JBE_FILIAL 	= '" + xFilial("JBE") + "' "
cQuery += "  and JAH_FILIAL 	= '" + xFilial("JAH") + "' "
cQuery += "  and JBE_CODCUR 	= JAH_CODIGO "
cQuery += "  and JAH_CURSO  	= '" + SubStr(cItem,1, TamSX3("JAH_CURSO")[1]) + "' "
cQuery += "  and JBE_NUMRA  	= '" + M->JA2_NUMRA + "' "
cQuery += "  and JBE.D_E_L_E_T_ <> '*' "
cQuery += "  and JAH.D_E_L_E_T_ <> '*' "
cQuery += "  order by JBE_ANOLET desc, JBE_PERIOD desc, JBE_CODCUR desc, JBE_PERLET desc "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

JC7->( dbSetOrder(1) )
QRY->( DbGoTop() )
While QRY->( !Eof() )
	++nCount
	QRY->( DbSkip() )
End
QRY->( DbGoTop() )

If nCount > 0
	While QRY->( !Eof() )
		
		AADD(aColsPL,Array(Len(aHeaderPL)+1))
		
		For nX := 1 To Len(aHeaderPL)
			
			if aHeaderPL[nX,10] == "V"
				aColsPL [Len(aColsPL)][nX] := CriaVar( Alltrim(aHeaderPL[nX, 2]), .F. )
				If !Empty(aHeaderPL[nX,12])
					aColsPL[Len(aColsPL)][nX] := &(aHeaderPL[nX,12])
				EndIf
			else 
			   if Alltrim(aHeaderPL[nX, 2]) == "JBE_DTMATR" 
			        aColsPL[Len(aColsPL)][nX] := Substr(QRY->JBE_DTMATR,7,2)+"/"+Substr(QRY->JBE_DTMATR,5,2)+"/"+Substr(QRY->JBE_DTMATR,1,4)
			   else
					aColsPL[Len(aColsPL)][nX] := QRY->( FieldGet(FieldPos(Alltrim(aHeaderPL[nX,2]))) )
			   endif
			endif
			
		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definição de regra para criação de linha virtual nos Cursos onde³
		//³o Aluno cursa Dependências em outras Grades Curriculares.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/* 
		//Será retirado a exibição de OUTCUR na getdados dos períodos letivos, pois estava exibindo como se
		//aluno estivesse matriculado normal neste curso
		if QRY->JBE_ATIVO == "1" .and. QRY->JBE_SITUAC == "2"
			JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+QRY->JBE_CODCUR+QRY->JBE_PERLET+QRY->JBE_HABILI+QRY->JBE_TURMA ) )
			while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial("JC7")+M->JA2_NUMRA+QRY->JBE_CODCUR+QRY->JBE_PERLET+QRY->JBE_HABILI+QRY->JBE_TURMA )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³3=Cursando															    ³
				//³Esta Cursando a DP                                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if 	JC7->JC7_SITUAC $ "1" .and. !Empty(JC7->JC7_OUTCUR) .and. JC7->JC7_SITDIS == "002"
					//Verifica se realmente existe Grade Ativa no Semestre onde o Aluno Cursa a Dependencia
					if Posicione("JBK",1,xFilial("JBK")+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB+JC7->JC7_OUTTUR,"JBK_ATIVO") == "1"
						cAno     := Posicione("JAR",1,xFilial("JAR")+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB,"JAR_ANOLET")
						cPeriodo := Posicione("JAR",1,xFilial("JAR")+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB,"JAR_PERIOD")
						cAtivo   := "1"
						cSituac  := "2"
						cCurso   := JC7->JC7_OUTCUR
						cPerlet  := JC7->JC7_OUTPER
						cUnidade := Posicione("JAH",1,xFilial("JAH")+JC7->JC7_OUTCUR,"JAH_UNIDAD")
						cTurno   := Posicione("JAH",1,xFilial("JAH")+JC7->JC7_OUTCUR,"JAH_TURNO")
						cHabili  := JC7->JC7_OUTHAB
						cTurma   := JC7->JC7_OUTTUR
						cDtMatri := QRY->JBE_DTMATR
						//Cursos onde Existe a ocorrência de DP's para o Aluno
						nPosDep := AScan( aCurDPs, { |x| x[13]+x[14]+x[17]+x[18] == cAno+cPeriodo+cCurso+cPerlet } )
						if !nPosDep > 0
							if cReplic <> cAno+cPeriodo+cCurso+cPerlet
								Aadd( aCurDPs, { 	JC7->JC7_NUMRA,;
								JC7->JC7_OUTCUR,;
								JC7->JC7_OUTPER,;
								JC7->JC7_OUTHAB,;
								JC7->JC7_OUTTUR,;
								JC7->JC7_CURDP,;
								JC7->JC7_PERDP,;
								JC7->JC7_HABDP,;
								JC7->JC7_TURDP,;
								JC7->JC7_DISDP,;
								JC7->JC7_SITDP,;
								JC7->JC7_DPBAIX,;
								cAno,;
								cPeriodo,;
								cAtivo,;
								cSituac,;
								cCurso,;
								cPerlet,;
								cUnidade,;
								cTurno,;
								cHabili,;
								cTurma,;
								cDtMatri } )
								cReplic := cAno+cPeriodo+cCurso+cPerlet
							endif
						endif
					endif
				endif
				JC7->( dbSkip() )
			end
		endif
		*/
		//**********************************************************************************************************
		//Atribui .F. para a coluna que identifica a linha deletada.
		//**********************************************************************************************************
		aColsPL[Len(aColsPL)][Len(aHeaderPL)+1] := .F.
		
		QRY->( DbSkip() )
	End
Endif

nInd := 0
//Listando As Disciplinas que estão sendo cursadas em regime de Dependência em outros Cursos / Grades
For nInd := 1 To Len(aCurDPs)
	
	Aadd( aColsPL, { "","","","","","","","","","","","","","","",.F. } )
	
	For nX := 1 To Len(aHeaderPL)		
			if aHeaderPL[nX,10] == "V"
				aColsPL[Len(aColsPL)][nX] := CriaVar( Alltrim(aHeaderPL[nX, 2]), .F. )
				If !Empty(aHeaderPL[nX,12])
					aColsPL[Len(aColsPL)][nX] := &(aHeaderPL[nX,12])
				EndIf
			else
				if Alltrim(aHeaderPL[nX, 2]) == "JBE_DTMATR"
					aColsPL[Len(aColsPL)][nX] := Substr(aCurDPs[nInd,23],7,2)+"/"+Substr(aCurDPs[nInd,23],5,2)+"/"+Substr(aCurDPs[nInd,23],1,4)
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_ANOLET"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,13]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_PERIOD"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,14]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_ATIVO"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,15]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_SITUAC"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,16]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_CODCUR"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,17]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_PERLET"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,18]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_TURMA"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,22]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_DTMATR"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,23]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JBE_HABILI"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,4]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JAH_UNIDAD"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,19]
				elseif Alltrim(aHeaderPL[nX, 2]) == "JAH_TURNO"
					aColsPL[Len(aColsPL)][nX] := aCurDPs[nInd,20]
				endif
			endif
	Next nX
	aColsPL[Len(aColsPL)][Len(aHeaderPL)+1] := .F.
	
next nInd
aColsPL := aSort( aColsPL,,, { |x,y| x[1]+x[2]+x[5] > y[1]+y[2]+y[5] } )

if Empty( aColsPL )
	// gera a linha em branco
	aAdd( aColsPL, Array( Len(aHeaderPL)+1 ) )
	for nX := 1 to len( aHeaderPL )
		if aHeaderPL[nX,8] == "D"
			aColsPL[1,nX] := ctod("  /  /  ")
		elseif aHeaderPL[nX,8] == "N"
			aColsPL[1,nX] := 0
		else
			aColsPL[1,nX] := Space(aHeaderPL[nX,4])
		endif
	next nX
	aColsPL[1,len(aHeaderPL)+1] := .F.
endif
//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
dbSelectArea("JA2")
//******************************************************************************************************************
// Ponto de Entrada para inclusao / alteracao de Campos na GetDados
// O aHeader e o aCols sao passados por parametro
//******************************************************************************************************************
If ExistBlock( "Ac241GPL" )
	aCamposUsr	:= ExecBlock( "Ac241GPL", .F., .F., { aHeaderPL, aColsPL } )
	aHeaderPL 	:= aClone(aCamposUsr [1])
	aColsPL 	:= aClone(aCamposUsr [2])
Endif
//******************************************************************************************************************
// Atualiza a GetDados com o aCols preenchido pelo retorno da Query
//******************************************************************************************************************
oGetPL:aHeader 	:= aClone(aHeaderPL)
if Empty( aColsPL )
	oGetPL:aCols 	:= aClone(aGetDPL)
else
	oGetPL:aCols 	:= aClone(aColsPL)
endif
oGetPL:oBrowse:Refresh()
//******************************************************************************************************************
// Chamada da Funcao para preenchimento da GetDados de Disciplinas
//******************************************************************************************************************
If (!Empty(cItem),Ac241GetDC(), Nil)

Return .T.          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241GetDCºAutora ³Flavia Monzano      º Data ³  25/01/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a GetDados com as Disciplinas do Periodo Letivo       º±±
±±º          ³selecionado  												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa241()						                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241GetDC(cAtuCodCur,cAtuPerLet,cAtuHabili,cAtuTurma)

Local aCamposUsr:= {}      	// Array Auxiliar com as Informacoes dos campos de usuario da Enchoice
Local nX		:= 0       	// Variavel Auxiliar do For-Next
Local cQuery  	:= ""		// Variavel para armazenar a Query utilizada para o Filtro
Local nCount  	:= 0		// Variavel contar os registros retornados pela Query
Local cQuery2  	:= ""
Local nInd
Local nCount2  	:= 0
Local cSituac1  := ""
Local cSitDis1  := ""
Local lAchouJCO := .F.  
Local nNota     := 0

Default cAtuCodCur := GdFieldGet("JBE_CODCUR", oGetPL:nAt, , aHeaderPL, aColsPL)
Default cAtuPerLet := GdFieldGet("JBE_PERLET", oGetPL:nAt, , aHeaderPL, aColsPL)
Default cAtuHabili := GdFieldGet("JBE_HABILI", oGetPL:nAt, , aHeaderPL, aColsPL)
Default cAtuTurma  := GdFieldGet("JBE_TURMA" , oGetPL:nAt, , aHeaderPL, aColsPL)

aColsDC	:= {}
//******************************************************************************************************************
// Query para selecionar os Periodos Letivos de cada Curso selecionado
//******************************************************************************************************************
cQuery := "  select distinct JC7_DISCIP, JC7_SITDIS, JC7_SITUAC, JC7_MEDFIM, JC7_OUTCUR, JC7_OUTPER, JC7_OUTHAB, JC7_OUTTUR"
cQuery += "  from "+RetSQLName("JC7") + " JC7 "
cQuery += "  where JC7_FILIAL 	= '" + xFilial("JC7") + "' "
cQuery += "  and JC7_CODCUR  	= '" + cAtuCodCur + "' "
cQuery += "  and JC7_NUMRA  	= '" + M->JA2_NUMRA + "' "
cQuery += "  and JC7_PERLET  	= '" + cAtuPerLet + "' "
cQuery += "  and JC7_HABILI  	= '" + cAtuHabili + "' "
cQuery += "  and JC7_TURMA  	= '" + cAtuTurma + "' " 
cQuery += "  and JC7.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)

QRY->( DbGoTop() )
While QRY->( !Eof() )
	++nCount
	QRY->( DbSkip() )
End
QRY->( DbGoTop() )
	
If nCount > 0
	While QRY->( !Eof() )
		If !Empty(M->JA2_NUMRA)
			cQuery := "Select * "
			cQuery += "  from " + RetSqlName("JCO")
			cQuery += " where JCO_FILIAL = '" + xFilial("JCO") + "' "
			cQuery += "   and JCO_NUMRA  = '" + M->JA2_NUMRA + "' "
			cQuery += "   and JCO_DISCIP = '" + QRY->JC7_DISCIP	+ "' "
			cQuery += "   and JCO_PERLET = '" + cAtuPerLet + "' "
			cQuery += "   and D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJCO", .F., .F. )
			If QRYJCO->( !Eof() )
				cSitDis1  := "003"
				cSituac1  := "8"
				nNota     := QRYJCO->JCO_MEDFIM
				lAchouJCO := .T. 
			else
				lAchouJCO := .F. 
			Endif
			QRYJCO->( dbCloseArea() )
			dbSelectArea("JAS")
		EndIf
		
		if !lAchouJCO
			cSitDis1 := QRY->JC7_SITDIS
			cSituac1 := QRY->JC7_SITUAC 
			nNota    := QRY->JC7_MEDFIM
		endif
		
		AADD(aColsDC,Array(Len(aHeaderDC)+1))
		For nX := 1 To Len(aHeaderDC)
			if aHeaderDC[nX,10] == "V"
				aColsDC [Len(aColsDC)][nX] := CriaVar( Alltrim(aHeaderDC[nX, 2]), .F. )
				If !Empty(aHeaderDC[nX,12])
					aColsDC[Len(aColsDC)][nX] := &(aHeaderDC[nX,12])
				EndIf
			elseif Alltrim(aHeaderDC[nX,2]) == "JC7_DCURSO"
				aColsDC[Len(aColsDC)][nX] := Posicione("JAH",1,xFilial("JAH")+QRY->JC7_OUTCUR,"JAH_DESC")
			elseif Alltrim(aHeaderDC[nX,2]) == "JC7_DHABIL"
				aColsDC[Len(aColsDC)][nX] := Posicione("JDK",1,xFilial("JDK")+QRY->JC7_OUTCUR,"JDK_DESC")  
			elseif Alltrim(aHeaderDC[nX,2]) == "JC7_SITDIS"
				aColsDC[Len(aColsDC)][nX] := cSitDis1 
			elseif Alltrim(aHeaderDC[nX,2]) == "JC7_MEDFIM"
				aColsDC[Len(aColsDC)][nX] := nNota  
			elseif Alltrim(aHeaderDC[nX,2]) == "JC7_SITUAC"
				aColsDC[Len(aColsDC)][nX] := cSituac1
			else
				aColsDC[Len(aColsDC)][nX] := QRY->( FieldGet(FieldPos(Alltrim(aHeaderDC[nX,2]))) )
			endif
		Next nX
		//**********************************************************************************************************
		//Atribui .F. para a coluna que identifica a linha deletada.
		//**********************************************************************************************************
		aColsDC[Len(aColsDC)][Len(aHeaderDC)+1] := .F.
	 	QRY->( DbSkip() )
	End            	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição de regra para criação de linha virtual nos Cursos onde³
//³o Aluno cursa Dependências em outras Grades Curriculares.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if QRY->( Eof() )
	cQuery2 := "  select distinct JC7_DISCIP, JC7_SITDIS, JC7_SITUAC, JC7_MEDFIM, JC7_OUTCUR, JC7_OUTPER, JC7_OUTHAB, JC7_OUTTUR"
	cQuery2 += "  from "+RetSQLName("JC7") + " JC7 "
	cQuery2 += "  where JC7_FILIAL 	= '" + xFilial("JC7") + "' "
	cQuery2 += "  and JC7_OUTCUR  	= '" + cAtuCodCur + "' "
	cQuery2 += "  and JC7_NUMRA  	= '" + M->JA2_NUMRA + "' "
	cQuery2 += "  and JC7_OUTPER  	= '" + cAtuPerLet + "' "
	cQuery2 += "  and JC7_OUTHAB  	= '" + cAtuHabili + "' "
	//cQuery2 += "  and JC7_OUTTUR  	= '" + GdFieldGet("JBE_TURMA"	, oGetPL:nAt, , aHeaderPL, aColsPL) + "' " 
	cQuery2 += "  and JC7_SITDIS IN ('002','006') " //Tutoria ou Dependencia 
	cQuery2 += "  and JC7_SITUAC IN ('1') " //Cursando
	cQuery2 += "  and JC7.D_E_L_E_T_ <> '*' "
	cQuery2 := ChangeQuery( cQuery2 )
	//Verifica se ja nao existe alguma area de trabalho com o mesmo nome
	if Select("QRY2") > 0
		QRY2->( dbCloseArea() )
	endif
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery2),"QRY2", .F., .T.)
	
	QRY2->( DbGoTop() )
	While QRY2->( !Eof() )
		++nCount2
		QRY2->( DbSkip() )
	End
	QRY2->( DbGoTop() )
	
	If nCount2 > 0
		While QRY2->( !Eof() )
			AADD(aColsDC,Array(Len(aHeaderDC)+1))
			For nX := 1 To Len(aHeaderDC)
				if aHeaderDC[nX,10] == "V"
					aColsDC [Len(aColsDC)][nX] := CriaVar( Alltrim(aHeaderDC[nX, 2]), .F. )
					If !Empty(aHeaderDC[nX,12])
						aColsDC[Len(aColsDC)][nX] := &(aHeaderDC[nX,12])
					EndIf
				elseif Alltrim(aHeaderDC[nX,2]) == "JC7_DCURSO"
					aColsDC[Len(aColsDC)][nX] := Posicione("JAH",1,xFilial("JAH")+QRY2->JC7_OUTCUR,"JAH_DESC")
				elseif Alltrim(aHeaderDC[nX,2]) == "JC7_DHABIL"
					aColsDC[Len(aColsDC)][nX] := Posicione("JDK",1,xFilial("JDK")+QRY2->JC7_OUTCUR,"JDK_DESC")
				else
					aColsDC[Len(aColsDC)][nX] := QRY2->( FieldGet(FieldPos(Alltrim(aHeaderDC[nX,2]))) )
				endif
			Next nX
			//**********************************************************************************************************
			//Atribui .F. para a coluna que identifica a linha deletada.
			//**********************************************************************************************************
			aColsDC[Len(aColsDC)][Len(aHeaderDC)+1] := .F.
			QRY2->( DbSkip() )
		End
	Endif
	
endif

if Empty( aColsDC )
	// gera a linha em branco
	aAdd( aColsDC, Array( Len(aHeaderDC)+1 ) )
	for nX := 1 to len( aHeaderDC )
		if aHeaderDC[nX,8] == "D"
			aColsDC[1,nX] := ctod("  /  /  ")
		elseif aHeaderDC[nX,8] == "N"
			aColsDC[1,nX] := 0
		else
			aColsDC[1,nX] := Space(aHeaderDC[nX,4])
		endif
	next nX
	aColsDC[1,len(aHeaderDC)+1] := .F.
endif
//******************************************************************************************************************
// Apaga a Query
//******************************************************************************************************************
QRY->( dbCloseArea() )
QRY2->( dbCloseArea() )
dbSelectArea("JA2")
//******************************************************************************************************************
// Ponto de Entrada para inclusao / alteracao de Campos na GetDados
// O aHeader e o aCols sao passados por parametro
//******************************************************************************************************************
If ExistBlock( "Ac241GDC" )
	aCamposUsr	:= ExecBlock( "Ac241GDC", .F., .F., { aHeaderDC, aColsDC } )
	aHeaderDC 	:= aClone(aCamposUsr [1])
	aColsDC 	:= aClone(aCamposUsr [2])
Endif
//******************************************************************************************************************
// Atualiza a GetDados com o aCols preenchido pelo retorno da Query
//******************************************************************************************************************
oGetDC:aHeader 	:= aClone(aHeaderDC)
oGetDC:aCols 	:= aClone(aColsDC)
oGetDC:oBrowse:Refresh()

Return .T.    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA140   ºAutor  ³Microsiga           º Data ³  06/16/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
Local aCampos 	:= {} 	// Array para receber a Nova Estrutura da SXB
Local nX	 	:= 0			// Variavel auxiliar utilizada no For-Next 

SXB->( DbSetorder(1) )
If SXB->( ! dbSeek( "JA2   " + "2" + "01" + "03" ) )
	If SXB->( dbSeek( "JA2   " ) )	
		While !SXB->(Eof()) .and. SXB->XB_ALIAS == "JA2   "
			SXB->( RecLock("SXB", .F.) )
			SXB->( dbDelete() )
			SXB->( MsUnlock() )
			SXB->( DbSkip() )
		End 
	Endif

	//******************************************************************************************************************
	// Nova Estrutura da Consutla SXB JA2
	//******************************************************************************************************************
	aAdd( aCampos, {"JA2   ","1","01","DB","Alunos" 			,"Alumnos"				,"Students" 	,"JA2"				," "} )
	aAdd( aCampos, {"JA2   ","2","01","03","Nome do Aluno"    	,"Nombre del Alumno"	,"Student Name"	,"   "				," "} )
	aAdd( aCampos, {"JA2   ","2","02","01","R.A."           	,"R.A."          		,"R.A."         ,"   "				," "} )
	aAdd( aCampos, {"JA2   ","4","01","01","Nome do Aluno"    	,"Nombre del Alumno"	,"Student Name"	,"JA2->JA2_NOME"	," "} )
	aAdd( aCampos, {"JA2   ","4","01","02","R.A."    			,"R.A."					,"R.A."			,"JA2->JA2_NUMRA"	," "} )
	aAdd( aCampos, {"JA2   ","4","02","01","R.A."    			,"R.A."					,"R.A."			,"JA2->JA2_NUMRA"	," "} )
	aAdd( aCampos, {"JA2   ","4","02","02","Nome do Aluno"    	,"Nombre del Alumno"	,"Student Name"	,"JA2->JA2_NOME"	," "} )
	aAdd( aCampos, {"JA2   ","5","01","  ","R.A."      			,"R.A."               	,"R.A."			,"JA2->JA2_NUMRA"	," "} )
		
	For nX := 1 To Len( aCampos )
		SXB->( Reclock("SXB", .T.) )
		SXB->XB_ALIAS   := aCampos[nX, 1]
		SXB->XB_TIPO    := aCampos[nX, 2]
		SXB->XB_SEQ     := aCampos[nX, 3]
		SXB->XB_COLUNA  := aCampos[nX, 4]
		SXB->XB_DESCRI  := aCampos[nX, 5]
		SXB->XB_DESCSPA := aCampos[nX, 6]
		SXB->XB_DESCENG := aCampos[nX, 7]
		SXB->XB_CONTEM  := aCampos[nX, 8]
		SXB->XB_WCONTEM := aCampos[nX, 9]
		SXB->( MsUnlock() )
	Next nX	
endif

Return
                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac241PopUp ³Autora ³ Solange Zanardi      ³ Data ³ 27/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o menu PopUp										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ ACAA241 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac241PopUp()
Local oMenu
Local aMenu			:= {}
Local aUsrButons	:= {}
Local nFor			:= 0
Local bMenu         := {|| .T.}
Local nPos          := 0
Local nInd          := 0
Local lNoRepeat     := .F.
Local lVisualiza    := .F.
Local cFunction     := ""
Local i				:= 0
Local cTexto        := ""
Local nTamFunct     := 0
Local cValorAdd     := ""
Local nPosAt        := 0
Local lStop         := .F.

Aadd( aMenu , { STR0002   	, '{|| ACTransfT(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(), AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0003, lAcessTot	} ) //"Transf. Turma"###"Transferência de Turma"
Aadd( aMenu , { STR0004   	, '{|| ACTranTur(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(), AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0005, lAcessTot		} ) //"Transf. Turno"###"Transferência de Turno"
Aadd( aMenu , { STR0006 	, '{|| ACTransUn(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(), AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0007, lAcessTot	} ) //"Transf. Unidade"###"Transferência de Unidade"
Aadd( aMenu , { STR0008		, '{|| ACTransCur(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(), AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0009, lAcessTot		} )  //"Transf. Curso"###"Transferência de Curso"
Aadd( aMenu , { STR0029	    , '{|| ACAnalLog(AC241RA(),AC241CodCur(),AC241Perlet(), AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0029, lAcessTot	} )  //"Log Análise"###"Log Análise"
//Aadd( aMenu , { "Boletos"	, '{|| ACVBoletTr(AC241RA(),AC241CodCur(),AC241Perlet(), AC241Turma())}'	, "BMP_DOCUMENTOS" , "Boletos"	} )
Aadd( aMenu , { STR0010		, '{|| ACTranca(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(), AC241Turma()) 	}'	, "BMP_DOCUMENTOS" , STR0010, lAcessTot				} ) //"Trancamento"###"Trancamento"
Aadd( aMenu , { STR0011		, '{|| ACCancela(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(), AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0011, lAcessTot				} ) //"Cancelamento"###"Cancelamento"
Aadd( aMenu , { STR0012		, '{|| ACDesiste(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(), AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0012, lAcessTot				} ) //"Desistência"###"Desistência"
Aadd( aMenu , { STR0013		, '{|| ACObito(AC241RA()) }'	, "BMP_DOCUMENTOS" , STR0013, lAcessTot	} ) //"Óbito"###"Óbito"
Aadd( aMenu , { STR0030		, '{|| ACReabertM(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(), AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0030, lAcessTot				} ) //"Desistência"###"Desistência" //"Reabertura"###"Reabertura"
//Aadd( aMenu , { STR0031	    , '{|| ACAnaAceit(AC241RA(),AC241CodCur(),AC241Perlet(),AC241Habili(),AC241Turma()) }'	, "BMP_DOCUMENTOS" , STR0031, lAcessTot	} )  //"Manutenção Análise"###"Manutenção Análise"

If ExistBlock("AC241BMOV")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada utilizado para inclusao de botoes customizados        ³
	//³ Retorno    : Array contendo as rotinas a serem adicionados na planilha ³
	//³              [1] : Titulo                                              ³
	//³              [2] : Codeblock contendo a funcao do usuario              ³
	//³              [3] : Resource utilizado no bitmap                        ³
	//³              [4] : Tooltip do bitmap                                   ³
	//³              Exemplo :                                                 ³
	//³              User Function AC241BMOV                                   ³
	//³              Return {{"Titulo", {|| U_Botao() }, "BPMSDOC","Titulo" }} ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aUsrButons := ExecBlock("AC241BMOV",.F.,.F.)
	For nFor := 1 To Len(aUsrButons)
		aAdd(aMenu,{aUsrButons[nFor,1],aUsrButons[nFor,2],aUsrButons[nFor,3],aUsrButons[nFor,4],lAcessTot})
	Next
EndIf

MENU oMenu POPUP
For nFor:= 1 To Len(aMenu)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Permissoes de acesso - Configurador do Painel dos Alunos³
	//³Inclusão / Alteração / Visualização / Exclusão.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³1 - Visualizar     ³
	//³2 - Alterar        ³
	//³3 - Excluir        ³
	//³4 - Incluir        ³
	//³5 - Acesso Total   ³
	//³6 - Restrição Total³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//|aAcessUser| - Array contendo todos os acessos de usuario Configurados quando é existente a rotina
	//de Configurador de Acessos (PE AC242User).
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Sintax de retorno do Array                                           ³
	//³aAcessUser[1][1] - Código do usuario passado pelo __cUserID          ³
	//³aAcessUser[2][1] - Acessos e permissões                              ³
	//³aAcessUser[2][1][1] - Descricao da rotina - Botão - Painel dos Alunos³
	//³aAcessUser[2][1][2] - Permissões de acesso no Painel dos Alunos      ³
	//³Exemplo:                                                             ³
	//³aAcessUser[1][1] - 000000 (Administrador)                            ³
	//³aAcessUser[2][1][1] - "Transf de Turma"                              ³
	//³aAcessUser[2][1][2] - 1 (Permissão - Visualizar)                     ³
	//³aAcessUser[2][1][3] - 2 (Permissão - Alterar)                        ³
	//³aAcessUser[2][1][4] - 3 (Permissão - Excluir)                        ³
	//³aAcessUser[2][1][5] - 4 (Permissão - Incluir)                        ³
	//³aAcessUser[2][1][6] - 5 (Permissão - Acesso Total)                   ³
	//³aAcessUser[2][1][7] - 6 (Permissão - Restrição Total)                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if Len(aAcessUser) > 0
		aAcessosUsr := AClone(aAcessUser[2]) //Clonando somente 2 indice do Array referente as permissões de acesso
		if Len(aAcessosUsr) > 0
			lNoRepeat 	:= .F. //Evita repetição caso existam permissões cadastradas de forma incorreta
			//aMenu[nFor,1] = Descrição do Botão no Menu DropDown Exemplo: "Transf. Turma"
			nPos 		:= Ascan( aAcessosUsr,{ |x| Alltrim(x[1]) == Alltrim(aMenu[nFor,1]) } )
			if nPos > 0
				For nInd := 2 To Len(aAcessUser[2][nPos])
					if !lNoRepeat
						//Validação de Permissões conforme dados cadastrados no PE AC242User
						//Nos casos onde lVisualiza := .T. / Bloqueia edição por parte do usuario desabilitando todos os campos
						//relativos ao Form que possam sofrer alterações
						if aAcessUser[2][nPos][nInd] $ "6" 			//Restrição Total
							aMenu[nFor][5] 	:= .F.
							lVisualiza 		:= .F.
							lNoRepeat 		:= .T.
						elseif aAcessUser[2][nPos][nInd] $ "5" 		//Acesso Total
							aMenu[nFor][5] 	:= .T.
							lVisualiza 		:= .F.
							lNoRepeat 		:= .T.
						elseif aAcessUser[2][nPos][nInd] $ "1" 		//Visualização
							aMenu[nFor][5] 	:= .T.
							lVisualiza 		:= .T.
						else
							aMenu[nFor][5] 	:= .T.
							lVisualiza 		:= .F.
							lNoRepeat 		:= .F.
						endif
					endif
				Next nInd
			else
				aMenu[nFor][5] := .T.
				lVisualiza := .T.
			endif
		endif
	endif
	//Nos casos onde a permissão definida no Configurador de Acessos e Acesso Restrito
	//Não permite entrada na mesma, retornando o alert abaixo
	if !aMenu[nFor][5]
		bMenu := { || MsgAlert(STR0049) } //"Usuário sem permissão de acesso à funcionalidade selecionada !"
	else
		//Nos casos onde a permissão é de Visualização
		//adiciona ao final de cada (indice 2) ExecBlock do Array aMenu
		//o parametro .T., eliminando a possibilidade
		//de edição pelo usuario
		if nFor <= 11  //Rotinas Padrões no Painel dos Alunos
			if lVisualiza
				cTexto 	  := Alltrim(aMenu[nFor][2])
				cValorAdd := ""
				cFunction := ""
				nTamFunct := 0
				lStop     := .F.
				For i := len(cTexto) to 1 Step -1
					if lStop
						loop
					endif
					cFunction += Substr(cTexto,i,1)
					nPosAt := At(")",cFunction)
					if nPosAt > 0
						//Nos casos de Transferencia de Turma / Turno / Unidade / Curso / Reabertura
						if Alltrim(aMenu[nFor,1]) $ STR0002+"/"+STR0004+"/"+STR0006+"/"+STR0008+"/"+STR0030
							cValorAdd := ",,,,,.T."
						elseif Alltrim(aMenu[nFor,1]) $ STR0010+"/"+STR0011+"/"+STR0012
							//Trancamento / Desistencia / Cancelamento
							cValorAdd := ",,,,,,,.T."
						elseif Alltrim(aMenu[nFor,1]) $ STR0013  //Obito
							cValorAdd := ",,,,,.T."
						elseif Alltrim(aMenu[nFor,1]) $ STR0031  //Manutenção da Análise
							cValorAdd := ",.T."
						else //Rotinas customizadas pelo usuario
							cValorAdd := ",.T."
						endif
						nTamFunct := Len(cFunction)
						lStop := .T.
					endif
				Next i
				
				For i := len(cFunction) To 1 Step -1
					cValorAdd += Substr(cFunction,i,1)
				Next i
				cTexto := Substr(cTexto,1,Len(cTexto)-nTamFunct)
				cTexto += cValorAdd
				bMenu := &(cTexto)
			else
				bMenu := &(aMenu[nFor][2])
			endif
		else
			//Rotinas de usuario tratamento normal
			bMenu := aMenu[nFor][2]
		endif
	endif
	//Montagem do Menu DropDown
        MenuAddItem( aMenu[nFor,1] ,;
	   			 /*<cMsg>*/ , ;
 		       	 /*<.checked.>*/,;
 		       	 .T.,;
	             /*aMenu[nFor,2]*/,;
	             /*<cBmpFile>*/,;
	             aMenu[nFor,3],;
	             oMenu,;
	bMenu,;
	             /*<nState>*/,;
	             /*<nVirtKey>*/,;
	             /*<.help.>*/,;
	             /*<nHelpId>*/,;
	             /*[<{uWhen}>]*/,;
	             /*<.break.>*/ )
Next nFor
ENDMENU

ACTIVATE POPUP oMenu AT MouseX(), MouseY()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac241Foto  ³Autora ³ Solange Zanardi      ³ Data ³ 27/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua a chamada para a funcao de inclusao de fotos 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ ACAA241 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac241Foto(cTitulo)

If Empty(cTitulo)
	Aviso(STR0014,STR0015,{"Ok"},2) //"Atenção"###"Selecione um aluno para a inclusão da foto."
Else
	ACImgLoad("JA2","JA2_BITMAP",.T.,M->JA2_NOME)
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC241Doc  ºAutor  ³Rafael Rodrigues    º Data ³ 31/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Lista os documentos disponíveis para impressao.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac241Doc()
Local oMenu
Local aMenu			:= {}
Local nFor			:= 0
Local cQuery
Local cAlias		:= GetNextAlias()

cQuery := "Select JIY_CODDOC, JIY_DESDOC"
cQuery += "  from "+RetSQLName("JIY")
cQuery += " where JIY_FILIAL = '"+xFilial("JIY")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JIY_STATUS = '1'"
cQuery += " order by JIY_DESDOC"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

while (cAlias)->( !eof() )
	aAdd( aMenu, { Alltrim((cAlias)->JIY_DESDOC), &("{|| AC695Emite('"+(cAlias)->JIY_CODDOC+"') }") } ) 
	(cAlias)->( dbSkip() )
end
(cAlias)->( dbCloseArea() )
dbSelectArea("JA2")

MENU oMenu POPUP

For nFor:= 1 To Len(aMenu)

        MenuAddItem( aMenu[nFor,1] ,;
	   			 /*<cMsg>*/ , ;
 		       	 /*<.checked.>*/,;
 		       	 .T.,;
	             /*aMenu[nFor,2]*/,;
	             /*<cBmpFile>*/,;
	             /*<cResource>*/,;
	             oMenu,;
	             aMenu[nFor,2],;
	             /*<nState>*/,;
	             /*<nVirtKey>*/,;
	             /*<.help.>*/,;
	             /*<nHelpId>*/,;
	             /*[<{uWhen}>]*/,;
	             /*<.break.>*/ )
Next nFor

ENDMENU

ACTIVATE POPUP oMenu AT MouseX(), MouseY()

Return

Static Function MouseX()
Return oDlgPnl:oCtlFocus:nLeft+2

Static Function MouseY()
Return oDlgPnl:nTop+oDlgPnl:oCtlFocus:nTop+oDlgPnl:oCtlFocus:nHeight+100

//
// Funcoes para facilitar a busca de dados do painel do aluno
//
Function AC241RA() 
Return M->JA2_NUMRA

Function AC241Nome()
Return M->JA2_NOME

Function AC241CodCur()  
Return oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_CODCUR" })]

Function AC241PerLet()
Return oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_PERLET" })]

Function AC241Habili() 
Return oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_HABILI" })]

Function AC241Turma() 
Return oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_TURMA" })]    

Function AC241AnoLt() 
Return oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_ANOLET" })]

Function AC241PerAn() 
Return oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_PERIOD" })]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC241Refr ºAutor  ³Denis D. Almeida    º Data ³  21/02/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza aCols conforme chamada por rotinas Componentizadas º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC241Refr( nType, cNumraNew )

Local aSize1 		:= MsAdvSize()					// Array contendo Tamanho da Tela
Local aInfo1		:= {}							// Array Auxiliar do Tamanho da Tela
Local aInfo2		:= {}							// Array Auxiliar do Tamanho da Tela
Local aPosObj1		:= {}							// Array Coordenadas da Janela
Local aPosObj2		:= {}							// Array Coordenadas da Janela
Local aObjects1		:= {} 							// Array Coordenadas dos Objetos
Local aObjects2		:= {} 							// Array Coordenadas dos Objetos            

Default nType       := 1    
Default cNumraNew   := ""
//Se a chamada for efetuada pela rotina de Requerimentos
//efetua atualização automatica dos dados posicionando o
//aluno selecioando
if FunName() == "ACAA411" .and. !Empty(cReqTp)
   	M->JA2_NUMRA := cReqTp
   	JA2->( dbSetOrder(1) )
   	JA2->( dbSeek(xFilial("JA2")+M->JA2_NUMRA ) )
   	M->JA2_NOME   	:= JA2->JA2_NOME
	M->JA2_FRESID	:= JA2->JA2_FRESID
	M->JA2_FCELUL	:= JA2->JA2_FCELUL
	M->JA2_EMAIL	:= JA2->JA2_EMAIL
endif
//Se a chamada for efetuada pela rotina de Matricula - novos alunos
//efetua atualização automatica dos dados posicionando o
//aluno incluso
if FunName() == "ACAA241" .and. !Empty(cNumraNew)
    //Cria chamada de vari´vaeis de memoria    
    M->JA2_NUMRA := cNumraNew
   	JA2->( dbSetOrder(1) )
   	JA2->( dbSeek(xFilial("JA2")+M->JA2_NUMRA ) )
   	M->JA2_NOME   	:= JA2->JA2_NOME
	M->JA2_FRESID	:= JA2->JA2_FRESID
	M->JA2_FCELUL	:= JA2->JA2_FCELUL
	M->JA2_EMAIL	:= JA2->JA2_EMAIL
endif                                
INCLUI := .T.
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado da MsAdvSize()
//******************************************************************************************************************
aAdd( aObjects1, { 100, 100, .T., .T. } )     		// Objeto Central
aAdd( aObjects1, { 120, 100, .F., .T. } )			// Obejto Lateral		

aSize1[2]	:= aSize1[2] - 12						// Desconsidera a ToolBar Default do Protheus
aInfo1		:= { aSize1[ 1 ], aSize1[ 2 ], aSize1[ 3 ], aSize1[ 4 ], 2, 2 }
aPosObj1	:= MsObjSize( aInfo1, aObjects1,, .T. )
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado do Objeto Central
//******************************************************************************************************************
aInfo2		:= { aPosObj1[1,2], aPosObj1[1,1], aPosObj1[1,4], aPosObj1[1,3], 0, 0 }
aAdd( aObjects2, { 100, 060, .T., .F. } )
aAdd( aObjects2, { 100, 018, .T., .F. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aPosObj2	:= MsObjSize( aInfo2, aObjects2, .T. )  
//Atualiza valores relativos aos aCols relacionados
Ac241GetPL() 
//**************************************************************************************************************
// GetDados com os Periodos Letivos do Cursos Selecionado
//**************************************************************************************************************
oGetPL:= MsNewGetDados():New(aPosObj2[3,1]+2,aPosObj2[3,2],aPosObj2[3,3],aPosObj2[3,4], Nil,,,,/*alteraveis*/,/*freeze*/,120,/*fieldok*/,/*superdel*/,,oDlgPnl,aHeaderPL,aColsPL)
oGetPL:oBrowse:bChange := {|| If (!Empty(cItem),Ac241GetDC(), Nil) }  
oGetPL:oBrowse:lDisablePaint := .F.
oGetPL:ForceRefresh()
//**************************************************************************************************************
// GetDados com as Disciplinas do Periodo Letivo Selecionado
//**************************************************************************************************************
oGetDC:= MsNewGetDados():New(aPosObj2[4,1]+2,aPosObj2[4,2],aPosObj2[4,3],aPosObj2[4,4], Nil,,,,/*alteraveis*/,/*freeze*/,120,/*fieldok*/,/*superdel*/,,oDlgPnl,aHeaderDC,aColsDC)
oGetDC:oBrowse:lDisablePaint := .F.
oGetDC:ForceRefresh()  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lista Curso Vigente se a chamada for efetuada pelas Movimentações³
//³Transfrência de Turma, Turno, Unidade ou Curso.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
if nType == 2
    RegToMemory("JA2",.F.)   
   	Ac241CurVG()	
	oEnchAluno:Refresh()		
endif  

Return     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFilAnaliºAutor  ³Denis D. Almeida   º Data ³  21/02/06    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra Analise de Grade conforme RA Setado na rotina        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFilAnali()

Local cRetorno := ""

JCS->( dbSetOrder(4) )

if FunName() == "ACAA241"
	if Empty(M->JA2_NUMRA)
		cRetorno := ""
	else
		cRetorno := xFilial("JCS") + M->JA2_NUMRA
	endif
endif

Return (cRetorno) 




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC241Matr ºAutor  ³Rafael Rodrigues    º Data ³ 24/Fev/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Permite a matricula do aluno posicionado ou de um novo alunoº±±
±±º          ³de acordo com a opcao do usuario na combo                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Painel do aluno                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC241Matr( cNumRA )
Local oMenu
Local aMenu			:= {}
Local nFor
Local lRetAl        := .F.

Default cNumRA := ""

if !Empty(cNumRA)
	JA2->( dbSetOrder(1) )
	if JA2->( dbSeek( xFilial("JA2")+cNumRA ) )
		Aadd( aMenu , { STR0069, {|| AC060Manut("JA2", JA2->( Recno() ), 3), Ac241CurVG() } } )    //"Aluno"
		lRetAl := .T.
	endif
endif
Aadd( aMenu , { STR0032     , {|| ACAA240(),Ac241CurVG(),oEnchAluno:Refresh()} } )  //"Novo aluno"

/*
//Retirado a chamada para analise de grade de externo do painel do aluno
if !lRetAl
	aAdd( aMenu , { STR0033,{ || ACGrAnExt() } } )	 //"Analise Externo"
endif
*/
MENU oMenu POPUP

	For nFor := 1 To Len(aMenu)
		MenuAddItem( aMenu[nFor,1] ,;
					/*<cMsg>*/ , ;
					/*<.checked.>*/,;
					.T.,;
					/*aMenu[nFor,2]*/,;
					/*<cBmpFile>*/,;
					/*<cImage>*/,;
					oMenu,;
					aMenu[nFor,2],;
					/*<nState>*/,;
					/*<nVirtKey>*/,;
					/*<.help.>*/,;
					/*<nHelpId>*/,;
					/*[<{uWhen}>]*/,;
					/*<.break.>*/ )
	Next nFor

ENDMENU

ACTIVATE POPUP oMenu AT MouseX(), MouseY()+20

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC241ChAluºAutor  ³Rafael Rodrigues    º Data ³ 01/Mar/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Troca o aluno ativo no painel                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC241ChAlu( cNumRA )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe realmente aluno matriculado no Curso em questão³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if JA2->( eof() .or. JA2->(JA2_FILIAL+JA2_NUMRA) <> xFilial("JA2")+cNumRA )
	JA2->( dbSetOrder(1) )
	JA2->( dbSeek( xFilial("JA2")+cNumRA ) )
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso exista efetua regra de atualização de dados automaticamente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !Empty(cNumRA)
	AC241Refr( 2, JA2->JA2_NUMRA )
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFilExt  ºAutor  ³Denis D. Almeida    º Data ³  05/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra Analise de Grade de Externos                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFilExt()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de Varíaveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cRetorno := ""

JCS->( dbSetOrder(4) )

if FunName() == "ACAA241"
    if Empty(cCodExt)
		cRetorno := ""
	else
		cRetorno := xFilial("JCS") + cCodExt
	endif
endif
                          
Return (cRetorno)          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC241LogT ºAutor  ³Denis D. Almeida    º Data ³ 24/05/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de Tela de Logs de Operações 					  º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Painel do aluno                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC241LogT( cNumRA, cCurso, cPerlet, cHabili, cTurma )

Local oMenu
Local aMenu			:= {}
Local nFor
Local lRetAl        := .F.
Local lRet          := .T.
Local nInd          := 0
Local lNoRepeat     := .F.
Local nPos          := 0
Local lVisualiza    := .F.
Local cTexto 	  	:= ""
Local cValorAdd 	:= ""
Local cFunction 	:= ""
Local nTamFunct 	:= 0
Local lStop     	:= .F.
Local nPosAt        := 0
Local i				:= 0

Default cNumRA := ""

if Empty(cNumRA)
	Aviso(STR0034,STR0035,{"OK"}) //"Aviso"###"Para prosseguir é necessario a seleção da Identificação do Aluno !"
	lRet := .F.
endif

if lRet
	Aadd( aMenu , { STR0070     , '{|| AcEstorna( cNumRA, cCurso, cPerlet, cHabili, cTurma ) }',lAcessTot } )  //"Log Rotinas Padrões" //"Log de Operações"
	if !lRetAl
		aAdd( aMenu , { STR0036,  '{ || AcEstorna( cNumRA, cCurso, cPerlet, cHabili, cTurma, .T. ) }',lAcessTot } ) //"Log de Requerimento"
	endif	
	
	MENU oMenu POPUP	
	For nFor := 1 To Len(aMenu)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permissoes de acesso - Configurador do Painel dos Alunos³
		//³Inclusão / Alteração / Visualização / Exclusão.         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³1 - Visualizar     ³
		//³2 - Alterar        ³
		//³3 - Excluir        ³
		//³4 - Incluir        ³
		//³5 - Acesso Total   ³
		//³6 - Restrição Total³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//|aAcessUser| - Array contendo todos os acessos de usuario Configurados quando é existente a rotina
		//de Configurador de Acessos (PE AC242User).
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Sintax de retorno do Array                                           ³
		//³aAcessUser[1][1] - Código do usuario passado pelo __cUserID          ³
		//³aAcessUser[2][1] - Acessos e permissões                              ³
		//³aAcessUser[2][1][1] - Descricao da rotina - Botão - Painel dos Alunos³
		//³aAcessUser[2][1][2] - Permissões de acesso no Painel dos Alunos      ³
		//³Exemplo:                                                             ³
		//³aAcessUser[1][1] - 000000 (Administrador)                            ³
		//³aAcessUser[2][1][1] - "Transf de Turma"                              ³
		//³aAcessUser[2][1][2] - 1 (Permissão - Visualizar)                     ³
		//³aAcessUser[2][1][3] - 2 (Permissão - Alterar)                        ³
		//³aAcessUser[2][1][4] - 3 (Permissão - Excluir)                        ³
		//³aAcessUser[2][1][5] - 4 (Permissão - Incluir)                        ³
		//³aAcessUser[2][1][6] - 5 (Permissão - Acesso Total)                   ³
		//³aAcessUser[2][1][7] - 6 (Permissão - Restrição Total)                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if Len(aAcessUser) > 0
			aAcessosUsr := AClone(aAcessUser[2]) //Clonando somente 2 indice do Array referente as permissões de acesso
			if Len(aAcessosUsr) > 0
				lNoRepeat 	:= .F. //Evita repetição caso existam permissões cadastradas de forma incorreta
				//aMenu[nFor,1] = Descrição do Botão no Menu DropDown Exemplo: "Transf. Turma"
				nPos 		:= Ascan( aAcessosUsr,{ |x| Alltrim(x[1]) == Alltrim(aMenu[nFor,1]) } )
				if nPos > 0
					For nInd := 2 To Len(aAcessUser[2][nPos])
						if !lNoRepeat
							//Validação de Permissões conforme dados cadastrados no PE AC242User
							//Nos casos onde lVisualiza := .T. / Bloqueia edição por parte do usuario desabilitando todos os campos
							//relativos ao Form que possam sofrer alterações
							if aAcessUser[2][nPos][nInd] $ "6" 			//Restrição Total
								aMenu[nFor][3] 	:= .F.
								lVisualiza 		:= .F.
								lNoRepeat 		:= .T.
							elseif aAcessUser[2][nPos][nInd] $ "5" 		//Acesso Total
								aMenu[nFor][3] 	:= .T.
								lVisualiza 		:= .F.
								lNoRepeat 		:= .T.
							elseif aAcessUser[2][nPos][nInd] $ "1" 		//Visualização
								aMenu[nFor][3] 	:= .T.
								lVisualiza 		:= .T.
							else
								aMenu[nFor][3] 	:= .T.
								lVisualiza 		:= .F.
								lNoRepeat 		:= .F.
							endif
						endif
					Next nInd
				else
					aMenu[nFor][3] := .T.
					lVisualiza := .T.
				endif
			endif		
		endif
		//Nos casos onde a permissão definida no Configurador de Acessos e Acesso Restrito
		//Não permite entrada na mesma, retornando o alert abaixo
		if !aMenu[nFor][3]
			bMenu := { || MsgAlert(STR0049) } //"Usuário sem permissão de acesso à funcionalidade selecionada !"
		else
			//Nos casos onde a permissão é de Visualização
			//adiciona ao final de cada (indice 2) ExecBlock do Array aMenu
			//o parametro .T., eliminando a possibilidade
			//de edição pelo usuario
			if lVisualiza
				cTexto 	  := Alltrim(aMenu[nFor][2])
				cValorAdd := ""
				cFunction := ""
				nTamFunct := 0
				lStop     := .F.
				For i := len(cTexto) to 1 Step -1
					if lStop
						loop
					endif
					cFunction += Substr(cTexto,i,1)
					nPosAt := At(")",cFunction)
					if nPosAt > 0
						//Nos casos de Transferencia de Turma / Turno / Unidade / Curso / Reabertura
						if Alltrim(aMenu[nFor,1]) $ STR0070 //"Log Rotinas Padrões"     
							cValorAdd := ",.F.,.T."
						elseif Alltrim(aMenu[nFor,1]) $ STR0036 //Log de Requerimentos
							cValorAdd := ",.T."
						endif
						nTamFunct := Len(cFunction)
						lStop := .T.
					endif
				Next i
				
				For i := len(cFunction) To 1 Step -1
					cValorAdd += Substr(cFunction,i,1)
				Next i
				cTexto := Substr(cTexto,1,Len(cTexto)-nTamFunct)
				cTexto += cValorAdd
				bMenu := &(cTexto)
			else
				bMenu := &(aMenu[nFor][2])
			endif
		endif
		//Montagem do Menu DropDown
		MenuAddItem( aMenu[nFor,1] ,;
		/*<cMsg>*/ , ;
		/*<.checked.>*/,;
		.T.,;
		/*aMenu[nFor,2]*/,;
		/*<cBmpFile>*/,;
		/*<cImage>*/,;
		oMenu,;
		bMenu,;
		/*<nState>*/,;
		/*<nVirtKey>*/,;
		/*<.help.>*/,;
		/*<nHelpId>*/,;
		/*[<{uWhen}>]*/,;
		/*<.break.>*/ )
	Next nFor	
	ENDMENU	
	ACTIVATE POPUP oMenu AT MouseX(), MouseY()
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

Return nil
                                                          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac241DocAlºAutor  ³Karen Honda         º Data ³  21/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exibe os documentos do aluno, podendo alterar/incluir/      º±±
±±º          ³excluir os documentos (JC6)                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Portal do aluno                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ac241DocAl(cNumRa, cCodCur, cPerlet, cHabili, cTurma) 

Local aArea     := GetArea()
Local nOpca     := 0
Local nExibe    := 0
Local nA        := 0
Local nPosCampo := 0
 
Local cAlias    := "JA2"
Local nReg		:= 0
Local nOpc 		:= 4
Local nX := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos que devem ser mostrados na Enchoice. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCpoEnch := { "JA2_NUMRA", "JA2_NOME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos p/ criacao de variaveis de memoria.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCpoVar := "JA2_NUMRA|JA2_NOME"
Local aSize     := MsAdvSize(,.F.,430)
Local aPosObj   := {}  
Local aObjects  := {}
Local aSizeAut  :={} 
Local oDlg

Local aAltera := {"JC6_CODCUR","JC6_DOC","JC6_STATUS"}	// Campo editavel da GetDados()
        
Default cNumRa  := AC241RA()
Default cCodCur := AC241CodCur() 
Default cPerlet := AC241PerLet()
Default cHabili := AC241Habili()
Default cTurma  := AC241Turma()

JA2->( DBSetOrder(1) )
JA2->( DBSeek(xFilial("JA2") + cNumra ) )
nReg := JA2->( Recno() )
                   
aSizeAut := MsAdvSize()

Aadd(aObjects, { 100,  70, .T., .F. } )
Aadd(aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj := MsObjSize(aInfo, aObjects)

aColsDoc := {}
aHeaderDoc := {}

if Empty(cNumRa)
	MsgAlert(STR0052) //"O Número do RA não foi informado."
	
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao de variaveis Privates.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTela[0][0]
	Private aGets[0]
	INCLUI := .F.
	ALTERA := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rotina para geracao de variaveis de memoria.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AcaMemory(cAlias,cCpoVar)
	//Armazena na memoria as variaveis a serem utilizadas na gravacao dos dados.
	M->JA2_NUMRA  := cNumra
	M->JA2_NOME   := Posicione("JA2" ,1, xFilial("JA2") + cNumRA, "JA2_NOME" )
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o aHeader para os campos da GetDados. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	aHeaderDoc := aClone(APBuildHeader("JC6"))	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aCols.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JC6")
	dbSetOrder(1)
	JC6->( DbSeek(xFilial("JC6") + cNumRa ) )
	
	While JC6->(!Eof() ) .And. JC6->JC6_FILIAL == xFilial("JC6") .And.;
			JC6->JC6_NUMRA == cNumRa

		Aadd(aColsDoc, Array(Len(aHeaderDoc) + 1))
	
		For nA := 1 To Len(aHeaderDoc)
			If aHeaderDoc[nA][10] <> "V"
				nPosCampo := JC6->(FieldPos(aHeaderDoc[nA][2]))
	
				If !Empty(nPosCampo)
					aColsDoc[Len(aColsDoc)][nA] := JC6->(FieldGet(nPosCampo))
				EndIf
			Else
				aColsDoc[Len(aColsDoc)][nA] := CriaVar(aHeaderDoc[nA][2])
			EndIf                    
			
		Next nA
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atribui .F. p/ a coluna que determina se a linha do aCols esta deletada.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aColsDoc[Len(aColsDoc)][Len(aHeaderDoc) + 1] := .F.
	
		JC6->( dbSkip() )
	EndDo

	If Empty(aColsDoc)
		
		aColsDoc := Array(1,Len(aHeaderDoc)+1)	
		For nX:=1 to Len(aHeaderDoc)
			If AllTrim(aHeaderDoc[nX][2]) == "JC6_ITEM" 
				aColsDoc[1][nX] := "01"
			Else
				aColsDoc[1][nX] := CriaVar(aHeaderDoc[nX][2])
			EndIf
		Next nX
		aColsDoc[1][Len(aHeaderDoc)+1] := .F.
			
	Endif	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog.                                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE STR0028 From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL //"Documentos"
		EnChoice( cAlias, nReg, nOpc,,,,aCpoEnch, aPosObj[1], , , , , , , , .T.)
	
	oGetDoc	:= MsNewGetDados():New( aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], GD_INSERT+GD_UPDATE+GD_DELETE,"AllwaysTrue",{||aColsDoc := aClone(oGetDoc:aCols),.T.},"+JC6_ITEM",aAltera,,120,,,,oDlg, aHeaderDoc, aColsDoc) 	

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, { || Iif(Obrigatorio(aGets,aTela) .And. oGetDoc:TudoOk(), (nOpca := 1, oDlg:End()), nOpca := 0) }, { || oDlg:End() })
	//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o usuario confirmou a alteracao.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcA == 1
		Begin Transaction
			AC241DocGr(cNumRa,aHeaderDoc,aColsDoc)
		End Transaction
	EndIf

EndIf
	
RestArea(aArea)

Return Nil       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC241DocGrºAutor  ³Microsiga           º Data ³  09/22/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gravação dos documentos do aluno na JC6                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Painel do aluno - Documentos                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AC241DocGr(cNumRa,aHeaderAux, aColsAux)

Local nX
Local aHeader := {} 
Local aCols := {} 
Local nInd 
Local nCPo 
Local nPosDoc    := 0
Local nPosItem   := 0 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do JC6 - Aluno x Documentos                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JC6")
dbSetOrder(1)    // JC6_FILIAL+JC6_NUMRA+JC6_ITEM+JC6_CODCUR+JC6_DOC

aHeader := aClone(aHeaderAux)
aCols := aClone(aColsAux)
nX := 0            
nPosDoc := Ascan( aHeader, { |x| AllTrim(x[2]) == "JC6_DOC" } )
nPosItem := Ascan( aHeader, { |x| AllTrim(x[2]) == "JC6_ITEM" } )

For nInd := 1 To Len(aCols)

	If aCols[nInd][Len(aHeader) + 1] 
		//deleta
		If JC6->(DbSeek(xFilial("JC6")+M->JA2_NUMRA+ aCols[nInd][nPosItem] ))     
			JC6->(RecLock("JC6",.F.))
			JC6->(DbDelete())
			JC6->(MsUnlock())
        EndIf
	Elseif Empty(aCols[nInd][nPosDoc])
		Loop
	Else	
    
		If  !Empty(aCols[nInd][nPosDoc])
			If JC6->(DbSeek(xFilial("JC6")+M->JA2_NUMRA+STRZERO(nInd,TamSx3("JC6_ITEM")[1])))
				JC6->(RecLock("JC6",.F.))
		  	Else
				JC6->(RecLock("JC6",.T.))
		  		JC6->JC6_FILIAL := xFilial("JC6")
				JC6->JC6_NUMRA  := M->JA2_NUMRA
				JC6->JC6_ITEM   := STRZERO(nInd,TamSx3("JC6_ITEM")[1])
		    EndIf
		
			For nCPo := 1 To Len(aHeader)
				If aHeader[nCPo][10] != "V" .and. ! aHeader[nCPo][2] $ "JC6_FILIAL;JC6_NUMRA;JC6_ITEM"
					JC6->(FieldPut(FieldPos(aHeader[nCPo][2]), aCols[nInd][nCPo]))
				EndIf
			Next nCPo
			
			JC6->(MsUnlock())
		EndIf	
	EndIf	
Next nInd

nx := 0
JC6->( DbSetOrder(1) )
JC6->(DbSeek(xFilial("JC6")+M->JA2_NUMRA))
While xFilial("JC6")+M->JA2_NUMRA == JC6->(JC6_FILIAL+JC6_NUMRA) .and. JC6->(!Eof())
	nX++
	JC6->(RecLock("JC6",.F.))
	JC6->JC6_ITEM := StrZero(nX,TamSx3("JC6_ITEM")[1]) 
	JC6->(MsUnlock())
	JC6->(DbSkip())
EndDo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC241Fin  ºAutor  ³Karen Honda         º Data ³  19/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Botão Efetivação de matricula, chama a tela de baixas a     º±±
±±º          ³receber filtrando os boletos do aluno                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GE                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AC241Fin(cRA,cCurso, cPerlet, cHabili, cTurma)
Local lRet := .T.  
Local aPrefixo := ACPrefixo()

Private cFiltro := "E1_NUMRA = '"+cRA+"'"   // filtro utilizado no baixas a receber


JA2->( DBSetOrder(1) ) //JA2_FILIAL, JA2_NUMRA, R_E_C_N_O_, D_E_L_E_T_
JA2->( DBSeek(xFilial("JA2") + cRa ) )

JBE->( DBSetOrder(1) ) //JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_SEQ, R_E_C_N_O_, D_E_L_E_T_
If JBE->( DBSeek( xFilial("JBE") + cRA + cCurso + cPerlet + cHabili + cTurma  ) )
	If JBE->JBE_SITUAC == "1" .and. JBE->JBE_ATIVO == "2"
		SE1->(DBSetOrder(2)) //E1_FILIAL, E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_N_O_, D_E_L_E_T_
		If SE1->( DBSeek( xFilial("SE1") + JA2->JA2_CLIENT + JA2->JA2_LOJA + aPrefixo[__MAT]  ))
			FinA070(,,,, cFiltro)
		Else       
			lRet := .F.		
			MsgAlert(STR0071) //"Aluno não possui boleto de matrícula"
		EndIf	
	
	Else
		lRet := .F.
		MsgAlert(STR0072) //"Aluno não está pré-matriculado"
	EndIf
Else
	lRet := .F.
	MsgAlert(STR0054) //"O aluno não possui matrícula."
EndIf
//atualiza getdados com aluno matriculado         
Ac241CurVG()

Return lRet
