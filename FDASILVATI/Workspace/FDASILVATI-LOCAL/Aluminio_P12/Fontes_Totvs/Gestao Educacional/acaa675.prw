#INCLUDE "PROTHEUS.CH"
#INCLUDE "ACAA675.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA675    ³Autor  ³ Eduardo de Souza     ³ Data ³ 05/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apontamento de Atividades do Aluno                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Componentes Curriculares                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAA675(aRotAuto,nOpc)

Private aRotina  := { {STR0002 ,"AxPesqui" 	,0 ,1 },; 			//Pesquisar
					  {STR0003 ,"Aca675Man"	,0 ,2 },; 			//Visualizar
					  {STR0004 ,"Aca675Man"	,0 ,3 },; 			//Incluir
					  {STR0005 ,"Aca675Man"	,0 ,4 }} 			//Alterar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis para rotina de inclusao automatica    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private l665Auto := ( aRotAuto <> NIL )
Private oGet


nOpc := Iif( nOpc == NIL, 3, nOpc )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for entrada automatica³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("JII")
DbSetOrder(1)

AcmBrowse(6,1,22,75,"JII",,,,,,)

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA675    ³Autor  ³ Eduardo de Souza     ³ Data ³ 05/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apontamentos de Atividades de Alunos                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675Man( aRotAuto, nOpc )  
Local aArea		:= GetArea()					 //Reserva a area de trabalho
Local nOpcA     := 0							 //Operacao do usuario
Local aSizeAut 	:= MsAdvSize()					 //Constante do Protheus para tamanhos de tela

Private oAluno									 //Objeto Aluno
Private oAluNome									 //Objeto Descricao Aluno
Private oCurso									 //Objeto Curso (Vigente)
Private oCurDesc									 //Objeto Descricao Curso (Vigente)
Private oPerLet									 //Objeto Periodo Letivo
Private oPlDesc									 //Objeto Descricao Periodo Letivo
Private oHabili									 //Objeto Habilitacao
Private oHabDesc									 //Objeto Descricao Habilitacao
Private oTurma									 //Objeto Turma
Private cAluno	:= Space(TamSX3("JA2_NUMRA")[1]) // Nome do Aluno
Private cCurso	:= Space(TamSX3("JAH_CODIGO")[1])// Descricao do Curso Vigente
Private cPerLet	:= Space(TamSX3("JAR_PERLET")[1])//Descricao do Periodo Letivo
Private cHabili	:= Space(TamSX3("JBE_HABILI")[1])//Conteudo do objeto oHabili (informado pelo usuario)
Private cTurma	:= Space(TamSX3("JII_TURMA")[1]) //Conteudo do objeto oTurma (informado pelo usuario)
Private _oDlg									 //Objeto Dialogo
Private aListBox := {}		//Array para armazenagem dos dados dos componentes curriculares      
Private oListBox			//Declara o objeto ListBox
Private aAtivid  := {}		//Armazena as alteracoes de atividades vinculadas a um determinado componente
Private aAtivBD	 := {}		//Armazena as informacoes do banco de dados
Private aCols	 := {}
Private aTELA[0][0],aGETS[0]

CursorWait()

// Montagem da Jenela
DEFINE MSDIALOG _oDlg TITLE OemtoAnsi(STR0001) FROM 0,0 to ACCalcTam(420),ACCalcTam(785) of oMainWnd PIXEL

// Cria os objetos da getdados
/******************************************************************************
* Numero do Ra */
@ C(020),C(010) Say ACVerSX3C("JA2_NUMRA") Size ACCalcTam(050), ACCalcTam(008) COLOR CLR_HBLUE PIXEL OF _oDlg
@ C(020),C(060) MsGet oAluno Var cAluno Size ACCalcTam(070),ACCalcTam(008) COLOR CLR_BLACK PIXEL F3 "JA2" OF _oDlg Valid ExistCpo( "JA2", cAluno, 1 ) WHEN .T.
@ C(020),C(140) Say ACVerSX3C("JA2_NOME") Size ACCalcTam(050), ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(020),C(190) MsGet oAluNome Var Posicione( "JA2", 1, xFilial("JII") + cAluno, "JA2_NOME" ) ;
	Size ACCalcTam(195),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F.
/******************************************************************************
* Curso Vigente */
@ C(035),C(010) Say ACVerSX3C("JAH_CODIGO") Size ACCalcTam(050), ACCalcTam(008) COLOR CLR_HBLUE PIXEL OF _oDlg
@ C(035),C(060) MsGet oCurso Var cCurso Size ACCalcTam(070),ACCalcTam(008) COLOR CLR_BLACK PIXEL F3 "JAH002" OF _oDlg Valid ExistCpo( "JAH", cCurso, 1 ) .And. ;
	ACA675Matr(cAluno, cCurso) WHEN .T.
@ C(035),C(140) Say ACVerSX3C("JAH_DCURSO") Size ACCalcTam(050), ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(035),C(190) MsGet oCurDesc Var Posicione( "JAH", 1, xFilial("JII") + cCurso, "JAH_DESC" ) ;
	 Size ACCalcTam(195),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg  WHEN .F.
/******************************************************************************
* Periodo Letivo */
@ C(050),C(010) Say ACVerSX3C("JBE_PERLET") Size ACCalcTam(050),ACCalcTam(008) COLOR CLR_HBLUE PIXEL OF _oDlg
@ C(050),C(060) MsGet oPerLet Var cPerLet Size ACCalcTam(030),ACCalcTam(008) COLOR CLR_BLACK PIXEL ;
	OF _oDlg Valid ACA675Matr( cAluno, cCurso, cPerLet )  WHEN .T.
@ C(050),C(140) Say ACVerSX3C("JAR_DPERLE") Size ACCalcTam(050), ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(050),C(190) MsGet oPlDesc Var Posicione( "JAR", 1, xFilial("JII")+cCurso+cPerLet, "JAR_DPERLE" ) ;
	 Size ACCalcTam(195),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg  WHEN .F.
/******************************************************************************
* Habilitacao */
@ C(065),C(010) Say ACVerSX3C("JBE_HABILI") Size ACCalcTam(050),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(065),C(060) MsGet oHabili Var cHabili Size ACCalcTam(070),ACCalcTam(008) COLOR CLR_BLACK PIXEL F3 "JDK" OF _oDlg ;
	 Valid Iif(Empty(cHabili),.T.,ExistCpo( "JDK", cHabili, 1 )) .And. ACA675Matr( cAluno, cCurso, cPerLet, cHabili ) WHEN .T.
@ C(065),C(140) Say ACVerSX3C("JDK_DESC") Size ACCalcTam(050), ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg
@ C(065),C(190) MsGet oHabDesc Var Iif(Empty(cHabili),"",Posicione( "JDK", 1, xFilial("JII")+cHabili, "JDK_DESC" )) ;
	 Size ACCalcTam(195),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg  WHEN .F.
/******************************************************************************
* Turma */
@ C(080),C(010) Say ACVerSX3C("JBE_TURMA") Size ACCalcTam(050),ACCalcTam(008) COLOR CLR_HBLUE PIXEL OF _oDlg
@ C(080),C(060) MsGet oTurma Var cTurma Size ACCalcTam(030),ACCalcTam(008) COLOR CLR_BLACK PIXEL ;
	OF _oDlg Valid ACA675Matr(cAluno, cCurso, cPerLet, cHabili, UPPER(cTurma) )   WHEN .T.

/****************************************************************************************************
* Cria a ListBox */
@ C(095),C(010) ListBox oListBox Fields HEADER ACVerSX3C("JI3_COMP"),ACVerSX3C("JI3_DESC"), ;
		ACVerSX3C("JI3_TIPO") Size C(375),C(050) ;
		ON CHANGE ACA675FlAtv( Iif( !Empty(oListBox:nAT), aListBox[oListBox:nAT,01], "" ) ) Of _oDlg Pixel

/**************************************************************************************************
* Chama rotina para criacao de cabecalho */
If !INCLUI		//Visualizacao / Alteracao / Exclusao: os dados devem ser carregados
	ACA675Info()
	ACA675Matr(cAluno, cCurso, cPerLet, cHabili, UPPER(cTurma) )	
Else
	ACA675List( .T. )	//Se for inclusao, o list deve ser carregado em branco. (.T.)
	ACA675GetD()
Endif	
CursorArrow()

ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg, ;	
				{||nOpcA:=1,aCols:=oGet:aCols,If(oGet:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA:=0,_oDlg:End()),nOpcA:=0)},;
				{||_oDlg:End()},,) CENTERED
				
If ( nOpca == 1 )
	/*********************************************************************************
	Realiza a gravacao dos itens */
	ACA675Grv()
EndIf

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACA675GetD  ³ Autor ³ Eduardo de Souza      ³ Data ³05/Jan/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da GetDados                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista   ³ Data/Bops/Ver ³Manutencao Efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³      ³                                              ³±±
±±³           ³        ³      ³                                              ³±±
±±³           ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA675GetD()
// Variaveis deste Form                                                                                                         
Local nX			:= 0  //Contador para laco
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis da MsNewGetDados()      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Vetor responsavel pela montagem da aHeader
Local aCpoGDa       	:= { "JII_CODGRP", "JII_ATIVID", "JII_DATIVI", "JII_CARGA", "JII_CREDIT", "JII_SITUAC" }                                                                                                 
Local nSuperior    	:= C(150)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(010)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(200)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(385)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia  
Local cLinhaOk     	:= "ACAA675Lok( oGet:aCols[oGet:nAt,1], oGet:aCols[oGet:nAt,2], oGet:nAt )"  // Funcao executada para validar o contexto da linha atual do aCols                  
Local cTudoOk      	:= "ACAA675TOk()"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)      
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico
Local aAlter       	:= { "JII_CODGRP", "JII_SITUAC" }	//// Vetor com os campos que poderao ser alterados
Local nFreeze      	:= 000              // Campos estaticos na GetDados
Local nMax         	:= 99              // Numero maximo de linhas permitidas. Valor padrao 99
Local cCampoOk     	:= "AllwaysTrue"    // Funcao executada na validacao do campo
Local cSuperApagar 	:= ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cApagaOk     	:= "ACA675AdAtv( aListBox[oListBox:nAT,01], oGet:nAt)"    // Funcao executada para validar a exclusao de uma linha do aCols
// Objeto no qual a MsNewGetDados sera criada                                      
Local oWnd          	:= _oDlg        //Objeto para refencia da GetDados
Local aHead        	:= {}               // Array a ser tratado internamente na MsNewGetDados como aHeader                    
                                                                                                                                
/*********************************************************************************************
Define a estrutura do aHeader*/
DbSelectArea("SX3")                                                                                                             
SX3->(DbSetOrder(2)) // Campo                                                                                                   
For nX := 1 to Len(aCpoGDa)                                                                                                     
	If SX3->(DbSeek(aCpoGDa[nX]))                                                                                                 
		Aadd(aHead,{ AllTrim(X3Titulo()),;                                                                                         
			SX3->X3_CAMPO	,;                                                                                                       
			SX3->X3_PICTURE,;                                                                                                       
			SX3->X3_TAMANHO,;                                                                                                       
			SX3->X3_DECIMAL,;                                                                                                       
			SX3->X3_VALID	,;                                                                                                       
			SX3->X3_USADO	,;                                                                                                       
			SX3->X3_TIPO	,;                                                                                                       
			SX3->X3_F3 		,;                                                                                                      
			SX3->X3_CONTEXT,;                                                                                                       
			SX3->X3_CBOX	,;                                                                                                       
			SX3->X3_RELACAO})                                                                                                       
	Endif                                                                                                                         
Next nX                                                                                                                         
/*************************************************************
Realiza a montagem do aCols*/
aAux := {}                                                                                                                      
For nX := 1 to Len(aCpoGDa)                                                                                                     
	If DbSeek(aCpoGDa[nX])                                                                                                        
		Aadd(aAux,CriaVar(SX3->X3_CAMPO))                                                                                          
	Endif                                                                                                                         
Next nX
                                                                                                                       
Aadd(aAux,.F.)    
/***************************************************************************************************************************
Se houver itens preenchidos (len(aAtivid) >0), preenche o aCols com esses dados; caso contrario, cria uma linha em branco*/      
If Len(aAtivid) > 0
	For nX := 1 to Len(aAtivid)
		If AllTrim(aAtivid[nX,1]) == AllTrim(aListBox[oListBox:nAT,01])
			Aadd( aCols, { aAtivid[nX, 2], ;
				aAtivid[nX, 3],;
				Posicione("JHY", 1 , xFilial("JII") + aAtivid[nX, 2] + aAtivid[nX, 3], "JHY_DESC" ), ;
				aAtivid[nX, 4],;
				aAtivid[nX, 5],;
				If(!Empty(aAtivid[nX, 6]), aAtivid[nX, 6], " "),;
				aAtivid[nX, 7] }  )	
		Endif
	Next nX
Else
	If Len(aCols) = 0
		Aadd(aCols,aAux)
	Endif
Endif

oGet:=MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,GD_INSERT+GD_DELETE+GD_UPDATE,cLinhaOk,cTudoOk,cIniCpos,;                               
                          aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHead,aCols)                                   
oGet:oBrowse:lDisablePaint := .F.
oGet:ForceRefresh()
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACA675List  ³ Autor ³ Eduardo de Souza      ³ Data ³05/Jan/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da ListBox                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA675List(lFirstExec)
Default lFirstExec := .F.	//Indica se o list deve ser criado ou nao

oListBox:SetArray(aListBox)
/*****************************************************************************
Se for a primeira execucao, cria a estrutura do listbox*/
If lFirstExec
	Aadd(aListBox,{ Space(TamSX3("JI3_COMP")[1]),;
	Space(TamSX3("JI3_DESC")[1]),;
	Space(TamSX3("JI6_SITUAC")[1]) })
Endif

oListBox:bLine := {|| {;
		aListBox[oListBox:nAT,01],;
		aListBox[oListBox:nAT,02],;
		aListBox[oListBox:nAT,03]}}

Return Nil                                       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()      ³ Autor ³ Norbert Waage Junior  ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolução horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         
Local nHRes	:=	GetScreenRes()[1]	//Resolucao horizontal do monitor            
Do Case                                                                         
	Case nHRes == 640	//Resolucao 640x480                                         
		nTam *= 0.8                                                                
	Case nHRes == 800	//Resolucao 800x600                                         
		nTam *= 1                                                                  
	OtherWise			//Resolucao 1024x768 e acima                                
		nTam *= 1.28                                                               
End Case                                                                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                 
//³Tratamento para tema "Flat"³                                                 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                 
If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()                            
   	nTam *= 0.90                                                               
EndIf                                                                           
Return Int(nTam)                                                                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACVerSX3C ºAutor  ³Denis D. Almeida    º Data ³  28/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pega Descrição do Campo Existente no SX3                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educaional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACVerSX3C( cCampo )

Local cDescri := ""

dbSelectArea( "SX3" )
dbSetOrder( 2 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega Valor existente na variavel cCampo para posterior Montagem de Tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek( cCampo ) )
	cDescri := SX3->X3_TITULO
endif

Return cDescri
          

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACCalcTam   ³ Autor ³ Denis D. Almeida      ³ Data ³25/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolução horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACCalcTam(nTam)

Local nHRes	:=	GetScreenRes()[1]	//Resolucao horizontal do monitor

Do Case
	Case nHRes == 640	//Resolucao 640x480
		nTam *= 0.8
	Case nHRes == 800	//Resolucao 800x600
		nTam *= 1
	OtherWise			//Resolucao 1024x768 e acima
		nTam *= 1.28
End Case
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()
	nTam *= 0.90
EndIf
	
Return Int(nTam)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA675Matr³Autor  ³ Eduardo de Souza     ³ Data ³ 05/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o aluno esta matriculado no curso informado    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675Matr( cAluno, cCurso, cPerLet, cHabili, cTurma )
Local lRet				//Retorna se encontrou o vinculo aluno x curso
Default cPerlet		:= ""
Default cHabili		:= ""
Default cTurma 		:= ""

/******************************************************************************
Seleciona a tabela de alocacao do aluno*/
DbSelectArea("JBE")                                                                                                             
JBE->(DbSetOrder(1))
lRet := JBE->( DbSeek(xFilial("JBE") + cAluno + cCurso + cPerLet + cHabili + cTurma ) )
/*****************************************************************************
Se nao encontrou, significa que o aluno nao esta cadastrado para o curso, 
periodo, habilitacao e turma informados*/
If !lRet 
	MsgAlert ( STR0007 ) //Não existe vínculo do aluno com o dado informado
Else
	If !Empty(cTurma)
		ACA675LsPr()				 //Preenche os componentes do aluno
		ACA675GetD()				 //Preenche a getdados de acordo com o componente selecionado no listbox
	Endif
Endif

Return lRet                                                    


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675LsPr ³Autor  ³ Eduardo de Souza     ³ Data ³ 05/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preenche o list com os componentes vinculados ao curso     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675LsPr()
Local aArea := GetArea()
Local cQuery := ""
aListBox := {}			//Limpa o list para novo preenchimento
ACA675List()			//Chama rotina para reestruturacao do list

CursorWait()

/********************************************************************************
Realiza a consulta de componentes que o aluno esta inscrito*/
cQuery := "SELECT DISTINCT JI3.JI3_COMP, JI3.JI3_DESC, JI6.JI6_SITUAC "
cQuery += "	FROM " + RetSQLName("JI3") + " JI3, " + RetSQLName("JI6") + " JI6 "
cQuery += "	WHERE JI3_FILIAL = '" + xFilial("JI3") + "' "
cQuery += "	AND JI6_FILIAL 	 = '" + xFilial("JI6") + "' "
cQuery += "	AND JI3_COMP = JI6_COMP
cQuery += "	AND JI3_CODCUR = JI6_CODCUR		
cQuery += "	AND JI6_NUMRA  = '" + cAluno + "' "
cQuery += "	AND JI6_CODCUR = '" + cCurso + "' "
cQuery += "	AND JI3_PERLET = '" + cPerlet + "' "
cQuery += "	AND JI3_HABILI = '" + cHabili + "' "
cQuery += "	AND JI3.D_E_L_E_T_ = ' ' "
cQuery += "	AND JI6.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "JI3TMP", .T., .T. )

While JI3TMP->( !eof() )
	Aadd( aListBox, { JI3TMP->JI3_COMP, JI3TMP->JI3_DESC, AcaX3Combo("JI6_SITUAC",JI3TMP->JI6_SITUAC) } )
	JI3TMP->( dbSkip() )
End
JI3TMP->(dbCloseArea()) // fecha area do arquivo de trabalho aberto para a query
oListBox:Refresh()     // atualiza o objeto para exibicao
CursorArrow()
RestArea( aArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA675Tok ³Autor  ³ Eduardo de Souza     ³ Data ³ 16/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida os campos do formulario                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAA675Tok

Return ACAA675Lok( oGet:aCols[oGet:nAt,1], oGet:aCols[oGet:nAt,2], oGet:nAt )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA675Lok ³Autor  ³ Eduardo de Souza     ³ Data ³ 13/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a getdados, nao permitindo repeticao de itens       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAA675Lok( cGrupo, cAtiv, nLinha )
Local lRet	:= .T.			//Retorna se a inclusao eh valida ou nao
Local nInd	:= 0			//Contador para laco

CursorWait()
/*************************************************************************************
Valida a linha do aCols*/
For nInd:=1 To Len(aCols) //Verifica todos os itens ja informados no aCols
	if !aCols[nInd][len(aHeader)+1] //Se nao estiver deletado
		If Empty(aCols[nInd][1])
			MsgAlert( STR0012 )//"Informe a atividade."
			lRet := .F.
			Exit
		ElseIf aCols[nInd][1] == cGrupo .And. aCols[nInd][2] == cAtiv .And. nInd > 1 .And. nInd <> nLinha
			MsgAlert( STR0008 + aCols[nInd][2] + "-" + aCols[nInd][3] )//"Atividade ja informada: # - ##""
			lRet := .F.
			Exit
		Elseif Empty(aCols[nInd][4]) .And. AC675TpVld( nInd, "JHW_CARGA" )
			MsgAlert( STR0009 )   //Informe a carga horária da atividade."
			lRet := .F.
			Exit
		Elseif Empty(aCols[nInd][5]) .And. AC675TpVld( nInd, "JHW_CREDIT" )
			MsgAlert( STR0010 )   //Informe o crédito da atividade."
			lRet := .F.
			Exit
		Elseif Empty(aCols[nInd][6])
			MsgAlert( STR0011 )   //"Informe a situação da atividade."
			lRet := .F.
			Exit
		Endif
	endif
Next nInd
/**************************************************************************
Se a validacao for verdadeira, adiciona o item no array para uso posterior*/
If lRet
	ACA675AdAtv( aListBox[oListBox:nAT,01], oGet:nAt )
Endif
CursorArrow()

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675AdAtv³Autor  ³ Eduardo de Souza     ³ Data ³ 16/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Adiciona a atividade no array de controle total            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675AdAtv( cComp, nLinGet )
Local nInd 	:= 0		//Contador para laco
Local nPos	:= 0        //Posicao do item no array geral de atividades

For nInd := 1 To len(aAtivid)
	If aAtivid[nInd,1] == cComp .And. aAtivid[nInd,2] == aCols[nLinGet][1] ;
		.And. aAtivid[nInd,3] == aCols[nLinGet][2]
		nPos := nInd
		Exit
	Endif	
Next nInd
/****************************************************************
Se nPos > 0, significa que encontrou o item; apenas atualiza-o */
If nPos > 0
	aAtivid[nPos,1] := cComp				  //Componente
	aAtivid[nPos,2] := aCols[nLinGet][1] //Codigo do grupo
	aAtivid[nPos,3] := aCols[nLinGet][2] //Atividade
	aAtivid[nPos,4] := aCols[nLinGet][4] //Carga
	aAtivid[nPos,5] := aCols[nLinGet][5] //Credito
	aAtivid[nPos,6] := aCols[nLinGet][6] //Situacao
	aAtivid[nPos,7] := aCols[nLinGet][7] //Deletado
Elseif nPos <= 0 .And. !Empty(aCols[nLinGet][1])
	aAdd( aAtivid, {; 
		cComp,;						//Componente
		aCols[nLinGet][1], ;	//Codigo Grupo
		aCols[nLinGet][2], ;	//Atividade
		aCols[nLinGet][4], ;	//Carga
		aCols[nLinGet][5], ;	//Creditos
		aCols[nLinGet][6], ;	//Situacao
		aCols[nLinGet][7] ;	//Situacao Linha
		})
Endif

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675FlAtv³Autor  ³ Eduardo de Souza     ³ Data ³ 13/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra as atividades cadastradas para apresenta-las na get ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675FlAtv( cComp )

If Empty(cComp) //Se nao trouxer nada, significa que carregou o list pela primeira vez
	Return
Endif

CursorWait()
/****************************************************************/
aCols := {}					//Limpa o conteudo do grid
ACA675CpAtv( cComp )		//Funcao para preenchimento de array a ser utilizado posteriormente na GetDados
ACA675GetD()				//Funcao para montar a getdados
If Len(aAtivBd) > 0			//Se o array possuir elementos, devera ativar propriedade da getdados que chamara a funcao quando a linha for alterada, a fim editar as formas corretas dos campos em runtime
	oGet:BChange := {||AC675EdBd(oGet:nAt) }
Endif
/****************************************************************
Atualiza a getdados*/
oGet:oBrowse:lDisablePaint := .F.
oGet:ForceRefresh()
/****************************************************************/
CursorArrow()

Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675CpAtv³Autor  ³ Eduardo de Souza     ³ Data ³ 13/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazena num array as alteracoes de atividades feitas para ³±±
±±³          ³ um componente.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675CpAtv( cComp )
Local nPos := Ascan( aAtivid, { | x | AllTrim(x[1]) == AllTrim(cComp) } ) //Verifica se algum valor para o componente ja foi incluido
Local nInd := 0 		//Contador para laco                                                                       

/*********************************************************************************
Se nPos > 0, significa que ja existe itens no array de trabalho; neste caso, serao
utilizados para alimentar o aCols */
If nPos > 0
	For nInd := 1 to Len( aAtivid )
		If AllTrim(aAtivid[nInd,1]) == AllTrim(cComp)
			Aadd( aCols, { aAtivid[nInd, 2], ;
				aAtivid[nInd, 3],;
				Posicione("JHY", 1 , xFilial("JII") + aAtivid[nInd, 2] + aAtivid[nInd, 3], "JHY_DESC" ), ;
				aAtivid[nInd, 4],;
				aAtivid[nInd, 5],;
				If(!Empty(aAtivid[nInd, 6]), aAtivid[nInd, 6], " "),;
				.F. }  )
		Endif
	Next nInd
Else
	/********************************************************************************************
	Nao foi informado nada no array; portanto, carrega do banco de dados*/
	DbSelectArea("JII")					//Seleciona a tabela de Apontamentos
	JII->( DbSetOrder(1) )				//Ajusta a ordem de Pesquisa
	JII->( DbSeek( xFilial("JII") + cAluno + cCurso + cPerlet + cHabili +  UPPER(cTurma) + cComp ) )
	While JII->( !eof() )  .And.;
	 JII->(JII_FILIAL+JII_NUMRA+JII_CODCUR+JII_PERLET+JII_HABILI+JII_TURMA+JII_COMP) == xFilial("JII") + cAluno + cCurso + cPerlet + cHabili +  UPPER(cTurma) + cComp
		Aadd( aCols, { ;
		JII->JII_CODGRP, ;
		JII->JII_ATIVID, ;
		Posicione( "JHY", 1 , xFilial("JII") + JII->JII_CODGRP + JII->JII_ATIVID, "JHY_DESC" ), ;
		JII->JII_CARGA, ;
		JII->JII_CREDIT, ;
		JII->JII_SITUAC,;
		.F. } )
		JII->( dbSkip() )
	End 
	/**************************************************************************************
	Chama a funcao para verificar se os itens ja foram incluidos no array de BD*/
	ACA675AtvBD( cComp )	
Endif
Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675Grv  ³Autor  ³ Eduardo de Souza     ³ Data ³ 17/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a gravacao dos dados na tabela de apontamentos de  ³±±
±±³          ³ atividades (JII)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675Grv()
Local aArea		:= GetArea()		//Salva a area de trabalho do Protheus
Local aAtivDif	:= {}				//Array que contem as diferencas dos itens trabalhados pelo usuario com os gravados no banco de dados
Local nInd		:= 0				//Contador para laco
Local nInd1		:= 0				//Contador para laco
Local nPos		:= 0				//Indica se houve diferenca das atividades do bd e as trabalhadas pelo usuario
Local lBusca	:= .F.				//Indica se encontrou o item no banco de dados
CursorWait()
/****************************************************************************
Varre todo o array de atividades e verifica as diferencas entre o do bd */
For nInd := 1 to Len( aAtivid )
	nPos :=	Ascan( aAtivBD, { |x| x[1]+x[2]+x[3]+Alltrim(str(x[4]))+Alltrim(Str(x[5]))+x[6] == ;
		aAtivid[nInd][1] + aAtivid[nInd][2] + aAtivid[nInd][3] + AllTrim(Str(aAtivid[nInd][4])) + ;
		AllTrim(Str(aAtivid[nInd][5])) + aAtivid[nInd][6] .And. x[7] == aAtivid[nInd][7] } )
	/**************************************************************************
	Se nPos = 0 significa que nao encontrou o item, o que significa que houve
		alteracao ou inclusao*/
    If nPos = 0                                                                      
		aAdd ( aAtivDif, { aAtivid[nInd][1], aAtivid[nInd][2], aAtivid[nInd][3], ;
		aAtivid[nInd][4], aAtivid[nInd][5], aAtivid[nInd][6], aAtivid[nInd][7] } )
    Endif
Next nInd
/**********************************************************************************
Realiza a gravacao no banco de dados*/
DbSelectArea("JII")					//Seleciona a tabela
JII->( DbSetOrder(1) )				//Ajusta o indice de trabalho
For nInd = 1 to Len( aAtivDif )		//Le todos os componentes vinculados ao aluno
	lBusca := JII->( DbSeek(xFilial("JII") + cAluno + cCurso + cPerlet + cHabili + cTurma + ;
			aAtivDif[nInd][1] + aAtivDif[nInd][2] + aAtivDif[nInd][3] ))
	if !lBusca .and. aAtivDif[nInd][7]//Nao Encontrou o item no Bd, e o usuario o marcou para delecao
		loop
	endif
	RecLock("JII", !lBusca )
	If lBusca .And. aAtivDif[nInd][7] //Encontrou o item no Bd, e o usuario o marcou para delecao
		JII->( DbDelete() )
	Else
		JII->JII_FILIAL	:= xFilial("JII")
		JII->JII_NUMRA 	:= cAluno
		JII->JII_CODCUR	:= cCurso
		JII->JII_PERLET	:= cPerlet
		JII->JII_HABILI	:= cHabili
		JII->JII_TURMA	:= UPPER(cTurma)
		JII->JII_COMP	:= aAtivDif[nInd][1]
		JII->JII_CODGRP	:= aAtivDif[nInd][2]
		JII->JII_ATIVID	:= aAtivDif[nInd][3]
		JII->JII_CARGA	:= aAtivDif[nInd][4]
		JII->JII_CREDIT	:= aAtivDif[nInd][5]
		JII->JII_SITUAC	:= aAtivDif[nInd][6]																				
	Endif
	JII->( MsUnLock() )
Next nInd

ACMedPai( cAluno, cCurso, cPerLet, cHabili, cTurma, "", "", "", "" ) 

RestArea( aArea )
CursorArrow()

Return 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675AtvBD³Autor  ³ Eduardo de Souza     ³ Data ³ 13/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazena num array as atividades ja gravadas no banco de   ³±±
±±³          ³ dados                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675AtvBD( cComp )
Local nPos := Ascan( aAtivBD, { | x | AllTrim(x[1]) == AllTrim(cComp) } ) //Verifica se algum valor para o componente ja foi incluido
Local nInd := 0 		//Contador para laco                                                                       

/****************************************************************
Se nPos = 0, as atividades ainda nao foram armazenadas no array */
If nPos = 0             
	For nInd := 1 to Len( aCols )
		aAdd( aAtivBD, { cComp, ;
			aCols[nInd][1],;
			aCols[nInd][2],;
			aCols[nInd][4],;
			aCols[nInd][5],;
			aCols[nInd][6],;
			aCols[nInd][7]} )												
	Next nInd
Endif

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675Info ³Autor  ³ Eduardo de Souza     ³ Data ³ 18/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega os valores dos campos de edicao na tela            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675Info()
Local aArea	:= GetArea()

/**********************************************************************************
Carrega os dados para memoria */
RegToMemory ("JII")
/**********************************************************************************
RA */
cAluno	:= M->JII_NUMRA
oAluno:bSetGet :=  {|u| If(PCount()>0,cAluno:=u,cAluno) }
oAluno:cVariable := "cAluno"
oAluno:Picture := PesqPict("JA2","JA2_NUMRA")
oAluno:bWhen := {|| .F. }
/**********************************************************************************
Curso */
cCurso	:= M->JII_CODCUR
oCurso:bSetGet :=  {|u| If(PCount()>0,cCurso:=u,cCurso) }
oCurso:cVariable := "cCurso"
oCurso:Picture := PesqPict("JAH","JAH_CODIGO")
oCurso:bWhen := {|| .F. }                                                                                                   
/**********************************************************************************
PerLet*/
cPerlet	:= M->JII_PERLET
oPerlet:bSetGet :=  {|u| If(PCount()>0,cPerLet:=u,cPerLet) }
oPerlet:cVariable := "cPerLet"
oPerlet:Picture := PesqPict("JBE","JBE_PERLET")
oPerlet:bWhen := {|| .F. }                                                                                                   
/**********************************************************************************
Habili*/
cHabili	:= M->JII_HABILI
oHabili:bSetGet :=  {|u| If(PCount()>0,cHabili:=u,cHabili) }
oHabili:cVariable := "cHabili"
oHabili:Picture := PesqPict("JBE","JBE_HABILI")
oHabili:bWhen := {|| .F. }                                                         
/**********************************************************************************
Turma*/
cTurma	:= M->JII_TURMA
oTurma:bSetGet :=  {|u| If(PCount()>0,cTurma :=u,cTurma ) }
oTurma:cVariable := "cTurma"
oTurma:Picture := PesqPict("JBE","JBE_TURMA")
oTurma:bWhen := {|| .F. }                                                         

RestArea(aArea)
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675TpApt³Autor  ³ Eduardo de Souza     ³ Data ³ 13/Jan/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna um array com os campos que podem ser alterados     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675TpApt()
Local aArea 	:= GetArea()					//Salva a area de trabalho
Local aRet		:= {}							//Array com os campos que poderao ser alterados
Local cCodMod  	:= Posicione( "JI3", 1, xFilial("JI3") + cCurso + cPerlet + cHabili + aListBox[oListBox:nAT,01], "JI3_CODMOD" ) //Codigo do Modelo
Local cItemMod  := Posicione( "JI5", 2, xFilial("JI5") + cCurso + cPerlet + cHabili + aListBox[oListBox:nAT,01] + JHY->JHY_CODGRP, "JI5_ITEMOD" ) //Codigo do Modelo
Local cCargaHor	:= Posicione( "JHW", 1, xFilial("JHW") + cCodMod + cItemMod, "JHW_CARGA" ) //Tipo Controle: Carga Horaria
Local cCredito	:= Posicione( "JHW", 1, xFilial("JHW") + cCodMod + cItemMod, "JHW_CREDIT" ) //Tipo Controle: Creditos

If Empty(cItemMod) //Nao encontrou o item.
	Return .F.
Endif
/*******************************************************************************************
* A partir do retorno, verifica se os campos CARGA HORARIA e CREDITOS poderao ser editados
Os tipos de controle podem ser:
	1 - Nao Controla (a edicao nao eh permitida)
	2 - Controla minimo
	3 - Controla maximo
	4 - Controla Ambos */
	
aRet := { "JII_CODGRP", Iif(cCargaHor $ "1|' '","","JII_CARGA"), Iif(cCredito $ "1|' '","","JII_CREDIT"), "JII_SITUAC" }
oGet:oBrowse:aAlter := aRet
oGet:oBrowse:lDisablePaint := .F.
oGet:ForceRefresh()

RestArea(aArea)

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675TpVld³Autor  ³ Eduardo de Souza     ³ Data ³ 21/Fev/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna se o campo precisa ser validado ou nao (c. hr/cred)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC675TpVld( nLinha, cCampo )
Local aArea 	:= GetArea()			//Salva a area de trabalho
Local cCodMod  	:= Posicione( "JI3", 1, xFilial("JI3") + cCurso + cPerlet + cHabili + aListBox[oListBox:nAT,01], "JI3_CODMOD" ) //Codigo do Modelo
Local cItemMod  := Posicione( "JI5", 2, xFilial("JI5") + cCurso + cPerlet + cHabili + aListBox[oListBox:nAT,01] + oGet:aCols[oGet:nAt,1], "JI5_ITEMOD" ) //Codigo do Modelo
Local cControle	:= Posicione( "JHW", 1, xFilial("JHW") + cCodMod + cItemMod, cCampo ) //Tipo Controle: Carga Horaria

RestArea( aArea )

Return Iif( Empty(cControle) .or. cControle == "1", .F., .T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675EdBd ³Autor  ³ Eduardo de Souza     ³ Data ³ 21/Fev/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a edicao do campo ja gravado no banco de dados     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function AC675EdBd(nLinha)
Local nPos		:= 0			//Verifica se o item esta cadastrado no banco de dados, para permitir a edicao ou nao de campos 
CursorWait()
/****************************************************************************
Varre todo o array de atividades e verifica as diferencas entre o do bd */
nPos :=	Ascan( aAtivBD, { |x| x[1]+x[2]+x[3]+Alltrim(str(x[4]))+Alltrim(Str(x[5]))+x[6] == ;
	aListBox[oListBox:nAT,01] + aCols[nLinha][1] + aCols[nLinha][2] + AllTrim(Str(aCols[nLinha][4])) + ;
	AllTrim(Str(aCols[nLinha][5])) + aCols[nLinha][6] .And. x[7] == aCols[nLinha][7] } )
/*******************************************************************************************
Se nPos == 1 significa que o item esta no bd, portanto, chama rotina para edicao de campos*/
If nPos == 1
	ACA675TpApt()
Endif
CursorArrow()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675Grp  ³Autor  ³ Eduardo de Souza     ³ Data ³ 21/Fev/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra as atividades do aluno, de acordo com o componente  ³±±
±±³          ³ selecionado                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function ACA675Grp()
Local aArea	:= GetArea()
Local cFiltro 	:= ""
Local cQuery 	:= ""

cQuery := "	SELECT DISTINCT JHY_CODGRP FROM "
cQuery += RetSQLName("JHY") + " JHY, " + RetSQLName("JI5") + " JI5 "
cQuery += "	WHERE JHY.JHY_FILIAL = '" + xFilial("JHY") + "' "
cQuery += "	AND JI5.JI5_FILIAL = '" + xFilial("JI5") + "' "
cQuery += "	AND JHY.JHY_CODGRP = JI5.JI5_CODGRP
cQuery += "	AND JI5.JI5_CODCUR = '" + cCurso + "' "
cQuery += "	AND JI5.JI5_COMP = '" + aListBox[oListBox:nAT,01] + "' "
cQuery += "	AND JHY.D_E_L_E_T_ = ' ' "
cQuery += "	AND JI5.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "JHYTMP", .T., .T. )

/******************************************************************************************************
Monta a restricao dos grupos de atividades que poderao ser listados para o componente e curso vigente*/
While !JHYTMP->(Eof())
	cFiltro := Iif(Empty(cFiltro), JHYTMP->JHY_CODGRP, cFiltro + "|" + JHYTMP->JHY_CODGRP ) 
	JHYTMP->(dbSkip())
End                
JHYTMP->(dbCloseArea())
RestArea( aArea )
Return cFiltro
              



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675CrVig³Autor  ³ Eduardo de Souza     ³ Data ³ 21/Fev/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra as atividades do aluno, de acordo com o componente  ³±±
±±³          ³ selecionado                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function ACA675CrVig()
Local aArea	:= GetArea()
Local cFiltro := ""
Local cQuery := ""

cQuery := "SELECT DISTINCT JAH.JAH_CODIGO, JAH.JAH_DESC FROM  "
cQuery += RetSQLName("JAH") + " JAH, " + RetSQLName("JBE") + " JBE "
cQuery += "	WHERE JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
cQuery += "	AND JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += "	AND JBE.JBE_CODCUR = JAH.JAH_CODIGO
cQuery += "	AND JBE.JBE_NUMRA = '" + cAluno + "' "
cQuery += "	AND JAH.D_E_L_E_T_ = ' '"
cQuery += "	AND JBE.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "JAHTMP", .T., .T. )
/******************************************************************************************************
Monta a restricao dos grupos de atividades que poderao ser listados para o componente e curso vigente*/
While !JAHTMP->(Eof())
	cFiltro := Iif(Empty(cFiltro), JAHTMP->JAH_CODIGO, cFiltro + "|" + JAHTMP->JAH_CODIGO ) 
	JAHTMP->(dbSkip())
End                
JAHTMP->(dbCloseArea())
RestArea( aArea )
Return cFiltro

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA675VlAti³Autor  ³ Alberto Deviciente   ³ Data ³ 20/Jul/07³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a atividade informada                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA675VlAti()
Local lRet := .T.
Local nPosGrp := Ascan( aHeader, { | x | AllTrim(x[2]) == "JII_CODGRP" } )
Local nPosAtv := Ascan( aHeader, { | x | AllTrim(x[2]) == "JII_ATIVID" } )
Local nPosDAt := Ascan( aHeader, { | x | AllTrim(x[2]) == "JII_DATIVI" } )
Local cGrpAtv := &(ReadVar()) 		//Cod. do Grupo de atividade
Local cAtivid := JHY->JHY_ITEGRP 	//Atividade
Local nX

//Varre aCols para verificar se o grupo de atividade e a atividade já foram informadas
for nX:=1 to len(aCols)
	if aCols[nX][nPosGrp] == cGrpAtv .and. aCols[nX][nPosAtv] == cAtivid .and. n <> nX
		Aviso(STR0013, STR0014, {"Ok"})//"Atenção"###"Esta atividade já foi informada. Altere a atividade existente."
		lRet := .F.
		Exit
	endif
next nY

if lRet
	aCols[n][nPosAtv] := JHY->JHY_ITEGRP
	aCols[n][nPosDAt] := JHY->JHY_DESC
endif

Return lRet