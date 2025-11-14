#INCLUDE "PROTHEUS.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "ICEA110.CH"
#DEFINE MAXGETDAD 4096
#DEFINE _PICTURE		16

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110    ³Autor  ³ Lucas				³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ CADASTRO DE QUESTOES                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef()

aRotina   := { 	{OemToAnsi(STR0002) ,"AXPESQUI"	 	,0 ,1},;   	//Pesquisar
				{OemToAnsi(STR0003) ,"ICEA110Man"	,0 ,2},;   	//Visualizar
				{OemToAnsi(STR0004) ,"ICEA110Man"	,0 ,3},;	//Incluir
				{OemToAnsi(STR0005) ,"ICEA110Man"	,0 ,4},;	//Alterar
				{OemToAnsi(STR0030) ,"ICEA110Pvw"	,0 ,5},;	//Preview
				{OemToAnsi(STR0006) ,"ICEA110Man"	,0 ,6}}		//Excluir
				
Return aRotina

Function ICEA110(aRotAuto,nOpc)

QA_TRAVAICE()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := OemtoAnsi(STR0001)    								//Cadastro de Questoes

Private aRotina := MenuDef()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis para rotina de inclusao automatica    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private l110Auto   := (aRotAuto <> NIL)
AjustaSX3()
nOpc := Iif(nOpc == Nil, 3, nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando Alias de Trabalho                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC9")
DbSetOrder(1)

If l110Auto
	MsRotAuto(nOpc,aRotAuto,"IC9")
Else
	mBrowse(6,1,22,75,"IC9")
EndIf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110Man³ Autor ³Lucas					³ Data ³ 29/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de manutencao das questoes e alternativas           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110Man(eXPc1,eXPn1,eXPn2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA110Man(cAlias,nReg,nOpc)

Local nOpca   	 := 0  										// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada
Local aCamposInc := {}                                  	// Campos utilizados na Enchoice
Local aTitles    := {}										// Títulos da Folder
Local lRet       := .T.                                		// Verifica se os dados podem ou não ser alterados, excluidos ou incluidos
Local cExibe     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis referentes ao tratamento das FOLDERS       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oDlg               	// Janela de dados
Private oFolder           	// Objeto da Folder
Private oGetdICA 			// Objeto das Alternativas
Private oGetdICB	  		// Objeto das Linhas ou Colunas
Private oPanel				// Painel para Exibição

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis privates do sistema referentes a GetDados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0]
Private aGets[0]
Private aHeader   := {}    	// aHeader
Private aCols     := {}    	// aCols
Private aHeadICA  := {} 	// aHeader das Alternativas
Private aHeadICB  := {} 	// aHeader das Linhas ou Colunas
Private aColsICA  := {}  	// aCols das Alternativas
Private aColsICB  := {}  	// aCols das Opçoes

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de definição da tela                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize	  := MsAdvSize()
Private aObjects  := {}
Private aPosObj   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel para trabalhar com campo memo no SYP        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aMemos    := {{"IC9_CODCOM","IC9_COMPLE"}} 	// Array resp. pela gravacao dos campos memo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selecionando Alias de Trabalho                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC9")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa desta forma para criar uma nova instancia de variaveis private ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( "IC9", IIf(nOpc == 3 , .T. , .F. ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verificar se este questionário já não possui respostas |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4 .Or. nOpc == 5 // Alteracao ou Exclusao
	lRet := ICExVldOpc(nOpc,IC9->IC9_CODQT,Nil)
	If !lRet
		Return(.F.)
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando o aHeader das Alternativas e das Op~ções       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeadICA	:= aClone( APBuildHeader( "ICA" ) )
aHeadICB	:= aClone( APBuildHeader( "ICB" ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando o aCols das Alternativas                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ICExCols("ICA",nOpc)
ICExCols("ICB",nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da array com os campos utilizados na enchoice, pois tenho um     |
//|campo que precisa ser usado na mbrowse e nao deve aparecer na enchoice   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCamposInc := {}
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cAlias)
While 	(!Eof()) 				.And. ;
	(X3_ARQUIVO == cAlias)
	If AllTrim(X3_CAMPO) == "IC9_DESC"
		SX3 -> ( DbSkip() )
		Loop
	Endif
	If 	X3USO(X3_USADO) .And. ;
		cNivel >= X3_NIVEL
		AADD(aCamposInc,X3_CAMPO)
	EndIf
	SX3 -> ( DbSkip() )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao da rotina automatica ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("l110Auto") == "U" .Or. !l110Auto
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aObjects, { 160, 160, .T., .T. } )
	AAdd( aObjects, { 100, 100, .T., .T. } )
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ] , 0 , 0 }
	aPosObj := MsObjSize( aInfo, aObjects , .T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo Tela                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo Enchoice                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EnChoice(cAlias,nReg,nOpc,,,,aCamposInc,aPosObj[1],, , , , , , ,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo Titulos da Folder                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTitles := {OemToAnsi(STR0015),OemToAnsi(STR0016)}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo Painel para Exibicao das Mensagens         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ aPosObj[2,1], aPosObj[2,2] MSPANEL oPanel PROMPT "" SIZE aPosObj[2,3],aPosObj[2,4] OF oDlg
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo as Folders                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,{"",""},oDlg,,,,.T.,.F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])
	oFolder:bSetOption:={|nAtu| ICA110Fld(nAtu,oFolder:nOption)}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Getdados - Alternativas                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetdICA := MsNewGetDados():New(2,2,aPosObj[2,3]-aPosObj[2,1]-15,aPosObj[2,4]-aPosObj[2,2]-5,;
	iif(Altera .Or. Inclui, GD_INSERT+GD_DELETE+GD_UPDATE, 0),;
	"ICA110LOK1()",;
	"ICA110TOK1()",;
	"+ICA_CODALT",,,MAXGETDAD,,,,oFolder:aDialogs[1],aHeadICA,aColsICA)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Getdados - Linhas ou Colunas                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetdICB := MsNewGetDados():New(2,2,aPosObj[2,3]-aPosObj[2,1]-15,aPosObj[2,4]-aPosObj[2,2]-5,;
	iif(Altera .Or. Inclui, GD_INSERT+GD_DELETE+GD_UPDATE, 0),;
	"ICA110LOK2()",;
	"ICA110TOK2()",;
	"+ICB_CODCOL",,,MAXGETDAD,,,,oFolder:aDialogs[2],aHeadICB,aColsICB)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Prepara a apresentação da tela de acordo com o Tipo de Questão    |
	//³ Esta função também é utilizada através do Gatilho...              |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cExibe := ICEA110EXI(nOpc)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativando a Tela                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA := 1,If(ICA110Ok(),If(!Obrigatorio(aGets,aTela),nOpcA:=0,oDlg:End()),nOpcA:=0)},{||oDlg:End()})
	 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a validacao dos dados foi efetuada com sucesso continuo o procedimento |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( nOpca == 1 )
		Do Case
			Case nOpc == 3 // INCLUSAO
				ICEA110Grv(nOpc)
			Case nOpc == 4 // ALTERACAO
				ICEA110Grv(nOpc)
			Case nOpc == 6 // EXCLUSAO
				ICEA110Exc(nOpc)
		EndCase
	EndIf
	
	DbSelectArea(cAlias)
EndIf

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110Grv³ Autor ³ Lucas                 ³ Data ³ 30/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua gravações nos casos de inclusao e alteracao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110Grv(nOpc)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExPN1 = Opcao selecionada pelo usuario                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ICEA110Grv(nOpc)

Local nInd       := 0  															// Indexador de laco For/Next
Local nCpo       := 0															// Indexador de laco For/Next para gravacao de campos
Local lAtuDados  := .f.															// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local lAppend    := If(nOpc == 3,.T.,.F.)  										// Se for inclusao o append = .T.
Local nPosAlt    := Ascan(aHeadICA, { |x| Alltrim(x[2]) == "ICA_CODALT" }) 		// Posicao da Alternativa
Local nPosCol    := Ascan(aHeadICB, { |x| Alltrim(x[2]) == "ICB_CODCOL" }) 		// Posicao da Coluna da Alternativa
Local cSeek      := ""      													// Variavel de Pesquisa
Local nTamaCols  := 0
Local lApagaAlt  := .F.															// Variavel utilizada para a consistencia da Base
Local lApagaCol  := .F.															// Variavel utilizada para a consistencia da Base
Local nPos		 := 0
Local aAcolsGrv  := {}															// Array de controle de grvacao do aCols
Local aRegICA	 := {}                                                          // Array de controle dos registro das alternativas da questào que estão no banco.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Antes de efetuar as gravaçoes vou verificar algumas consistencias  | 
//|para não gravarmos informações a mais                              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Do Case

   Case M->IC9_TIPQST == "1" 	// UNICA ESCOLHA

		// A permissão para repetição de alternativas só serve para as questões da múltipla escolha
  		If ValType(M->IC9_REPETE) <> "U"
	  		M->IC9_REPETE  := Space(TamSX3("IC9_REPETE")[1])
		EndIf	  		
		// Limite de seleção só serve para questões múltipla escolha
		If ValType(M->IC9_LIMSEL) <> "U"
			M->IC9_LIMSEL := 0								
		EndIf
		// Se a observação estiver branco zerar o limite de respostas
		If ValType(M->IC9_LIMRES) <> "U" .And. (ValType(M->IC9_OBSERV) <> "U" .And. Empty(M->IC9_OBSERV))
  			M->IC9_LIMRES := 0
  		EndIf

   Case M->IC9_TIPQST == "2" 	// MULTIPLA ESCOLHA

		// A permissão para repetição de alternativas só serve para as questões da múltipla escolha
		// desde que a mesma não seja exibidas em colunas, pois neste caso elas já não se repetem
		If ValType(M->IC9_LIMSEL) <> "U" .And. M->IC9_TIPEXI <> "1"
			M->IC9_LIMSEL := 0
		EndIf
		// Se a observação estiver branco zerar o limite de respostas
		If ValType(M->IC9_LIMRES) <> "U" .And. (ValType(M->IC9_OBSERV) <> "U" .And. Empty(M->IC9_OBSERV))
  			M->IC9_LIMRES := 0
  		EndIf
		  		
   OTherWise 					// DISSERTATIVA

		// Repetir Respostas qdo multipla escolha  		
		If ValType(M->IC9_REPETE) <> "U"
	  		M->IC9_REPETE  := Space(TamSX3("IC9_REPETE")[1])	
		EndIf	  		
		// Observação deve ficar em branco
		If ValType(M->IC9_OBSERV) <> "U"
  			M->IC9_OBSERV  := Space(TamSX3("IC9_OBSERV")[1])
		EndIf	  		
		// Limite de Complemento
		If ValType(M->IC9_LIMCOM) <> "U"
			M->IC9_LIMCOM := 0 								
		EndIf
		// Limite de seleção de alternativas		
		If ValType(M->IC9_LIMSEL) <> "U"
			M->IC9_LIMSEL := 0								
		EndIf

EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³INICIO DA TRANSACAO                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Begin Transaction

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³INICIO DE GRAVACAO NA TABELA PAI - IC9                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("IC9")
	DbSetOrder(1) // Ordem: Filial + Questionario + Processo + Questao
//	cSeek := xFilial("IC9") + M->IC9_CODQT + M->IC9_PROCES + M->IC9_CODQST
	cSeek := xFilial("IC9") + M->IC9_CODQT + M->IC9_CODQST
	If DbSeek( cSeek )
	   lAppend := .F.  // Se Existir algum problema na Base me certifico evitando duplicidade
	Endif	

	RecLock("IC9",lAppend)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Vou gravar o inicio da questao em funcao das visualizações do F3 e consultas quaisquer        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->IC9_DESC := If(Empty(Substr(M->IC9_COMPLE,77,4)),Substr(M->IC9_COMPLE,1,80),Substr(M->IC9_COMPLE,1,77)+"...")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos campos do IC9 - Header das Questoes    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCpo:=1 To FCount()
		FieldPut(nCpo,&("M->"+Field(nCpo)))
	Next nCpo
	IC9->IC9_FILIAL := xFilial("IC9")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza campo MEMO do arquivo de Questoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MSMM(IC9->IC9_CODCOM,,,M->IC9_COMPLE,1,,,"IC9","IC9_CODCOM")
	
	ConfirmSX8()
	
	MsUnlock()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³FIM DE GRAVACAO NA TABELA PAI                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³INICIO DE GRAVACAO NAS TABELAS FILHAS                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->IC9_TIPQST <> "3"
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Procede inclusao, alteracao ou exclusao das alternativas somente se ³
	    //³a mesma for unica ou multipla escolha, caso contrário esta e disser-|
	    //|tativa e não possui alternativas...                                 ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³VOU CRIAR UMA COPIA DAS ARRAYS PARA PODER USAR AS FUNCOES GENERICAS DO SISTEMA, QUE  |
		//³UTILIZAM COMO PADRÃO TAL NOMENCLATURA                                                |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader 	:= aClone( aHeadICA )
		aCols   	:= aClone( oGetDICA:aCols )
		nTamaCols 	:= Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta o array de controle de gravacao com o mesmo tamanho do aCols³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAcolsGrv	:= Array(Len(aCols))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Na rotina de alteracao sera reutilizado os registros das alternativas ja cadastradas, tera um   ³
		//³controle de gravacao de chave unica.                                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("ICA")		// Cadastro de Alternativas
		DbSetOrder(1)   		// Ordem: Questionario + Questao + Alternativa
		If DbSeek(xFilial("ICA") + M->IC9_CODQT + M->IC9_CODQST )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena o numero do registro e se o mesmo esta no aCols, evitar erro de³
			//³chave unica.                                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRegICA	:={}
            While !ICA->(Eof()) .AND. ICA->ICA_FILIAL == xFilial("ICA");
            		.AND. ICA->ICA_CODQT == M->IC9_CODQT ;
            		.AND. ICA->ICA_PROCES == M->IC9_PROCES ;
            		.AND. ICA->ICA_CODQST == M->IC9_CODQST
            		
            	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³se a alternativa estiver gravada no banco usar o mesmo registro, da base³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPos:=Ascan(aCols, {|x| x[nPosAlt] == ICA->ICA_CODALT })
	            aadd(aRegICA,	{nPos,;     //[1] Posicao no aCols 
	            				Recno()})   //[2] Registro onde na tabela
	            DbSkip()
	        End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ira posicionar no registro da alternativa, atraves do numero do registro   ³
			//³para evitar erro de posicionamento, pois o codigo da alternativa esta chave³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            nAcols  :=0
			For nPos:=1 To Len(aRegICA)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ira posicionar no registro da alternativa, atraves do numero do registro   ³
				//³para evitar erro de posicionamento, pois o codigo da alternativa esta chave³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbGoto(aRegICA[nPos][2])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Travando o Registro para Gravacao                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("ICA",.F.)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Define qual e o elemento do aCols que sera armazenada no registro das alternativa³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nInd:= If( aRegICA[nPos][1]=0,++nAcols,aRegICA[nPos][1])
				If nInd>Len(aCols) .OR. GDDeleted(nInd)	
				   dbDelete()
				Else
					For nCpo:=1 To FCount()
						nPosCpo := GDFieldPos(Field(nCpo))
						If nPosCpo>0
							FieldPut(nCpo,aCols[nInd][nPosCpo])
						EndIf
					Next nCpo
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza flag de controle de qual elemento o aCols foi gravado na tabela³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                aAcolsGrv[nInd]:="1"
	            EndIf   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Libero o Registro para Gravacao                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsUnLock()
	            DbSkip()
            End
        EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe algum elemento o aCols sem grava  ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		For nPos:=1 To Len(aAcolsGrv)
	        If aAcolsGrv[npos]<>"1" .AND. !GDDeleted(nPos)	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de registros e atualizacao de campos chaves ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("ICA",.T.)
				ICA->ICA_FILIAL := xFilial("ICA")
				ICA->ICA_CODQT  := M->IC9_CODQT
				ICA->ICA_PROCES := M->IC9_PROCES
				ICA->ICA_CODQST := M->IC9_CODQST
				ICA->ICA_MATQT  := M->IC9_MATQT 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Travando o Registro para Gravacao                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nCpo:=1 To FCount()
				    nPosCpo := GDFieldPos(Field(nCpo))
					If nPosCpo>0
						FieldPut(nCpo,aCols[nPos][nPosCpo])
					EndIf
				Next nCpo
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Libero o Registro para Gravacao                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsUnLock()
	            DbSkip()
            EndIf
        Next nPos
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Procede inclusao, alteracao ou exclusao das colunas das alternativas³
	    //³somente se a mesma for multipla escolha e a forma de exibicao for   |
	    //|diferente de convencional  (Coluna ou Linha)                        ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If M->IC9_TIPQST == "2" .And. M->IC9_TIPEXI <> "1"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³VOU CRIAR UMA COPIA DAS ARRAYS PARA PODER USAR AS FUNCOES GENERICAS DO SISTEMA, QUE  |
			//³UTILIZAM COMO PADRÃO TAL NOMENCLATURA                                                |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeader 	:= aClone( aHeadICB )
			aCols   	:= aClone( oGetDICB:aCols )
			nTamaCols 	:= Len(aCols)

			For nInd:=1 To nTamaCols
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Apaga todos os registros para a nova inclusao pois nao existe controle sobre o que foi alterado ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("ICB")		// Cadastro de Alternativas
				DbSetOrder(1)   		// Ordem: Questionario + Questao + Alternativa
				cSeek := xFilial("ICB") + M->IC9_CODQT + M->IC9_CODQST + aCols[nInd][nPosCol]
				If DbSeek( cSeek ) 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Travando o Registro para Gravacao                                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock("ICB",.F.)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se a linha do aCols estiver deletada                                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If GDDeleted(nInd)
						DbDelete()
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Quando Alteracao ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lAtuDados := .T.
					EndIf
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inclui se a linha do aCols nao estiver deletada ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !GDDeleted(nInd)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inclusao de registros e atualizacao de campos chaves ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock("ICB",.T.)						
						ICB->ICB_FILIAL := xFilial("ICB")
						ICB->ICB_CODQT  := M->IC9_CODQT
						ICB->ICB_PROCES := M->IC9_PROCES
						ICB->ICB_CODQST := M->IC9_CODQST
						ICB->ICB_MATQT	:= M->IC9_MATQT
						
						lAtuDados := .T.
					EndIf
				EndIf
				
				If lAtuDados // Inicia o processo de Gravação
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³grava somente se o campo da estrutura existe no aCols³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nCpo:=1 To FCount()
						nPosCpo := GDFieldPos(Field(nCpo))
						If nPosCpo>0
							FieldPut(nCpo,aCols[nInd][nPosCpo])
						EndIf
					Next nCpo
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza a variavel de gravacao de dados             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lAtuDados := .F.
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Libero o Registro para Gravacao                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsUnLock()                                
				
			Next nInd
		EndIf
		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³FIM DE GRAVACAO NAS TABELAS FILHAS                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³INICIO DE TRATAMENTO PARA MUDANCA DE TIPO DE QUESTAO NAS ALTERACOES |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If nOpc == 4 // Se for Alteração
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| PODE SER QUE O USUÁRIO TRANSFORME UMA QUESTÃO DE ALTERNATIVAS PARA DISSERTATIVAS, ENTAO DEVO        |
		//| TRATAR A DELECAO DAS TABELAS ICA E ICB                                                              |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If M->IC9_TIPQST == "1"
		   	lApagaCol := .T.                                   		// UNICA ESCOLHA
		ElseIf M->IC9_TIPQST == "2" .And. M->IC9_TIPEXI == "1"    	// MULTIPLA ESCOLHA COM EXIBICAO CONVENCIONAL
			lApagaCol := .T. 
		ElseIf M->IC9_TIPQST == "3"                               	// DISSERTATIVA
			lApagaAlt := .T.
			lApagaCol := .T.
		Else
			lApagaAlt := .F.
			lApagaCol := .F.
		EndIf
		
		// Apagando as Alternativas
		If lApagaAlt
			DbSelectArea("ICA")	// Cadastro de Alternativas
			DbSetOrder(1)   	// Ordem: Questionario + Questao + Alternativa
			cSeek := xFilial("ICA") + M->IC9_CODQT + M->IC9_PROCES +M->IC9_CODQST
			If DbSeek( cSeek )
				While !Eof() .and. ICA->ICA_FILIAL + ICA->ICA_CODQT + ICA->ICA_PROCES + ICA->ICA_CODQST == cSeek
					If RecLock("ICA",.F.)
						DbDelete()
						MsUnlock()
					EndIf
					DbSkip()
				EndDo
			EndIf
        EndIf
        
		// Apagando as Opçoes das Alternativas com Coluna ou linha
		If lApagaCol 
			DbSelectArea("ICB")
			DbSetOrder(1) // FILIAL - QUESTIONARIO - QUESTAO - COLUNA
			cSeek := xFilial("ICB") + M->IC9_CODQT + M->IC9_CODQST
			If DbSeek( cSeek )
				While  !Eof() .And. ICB->ICB_FILIAL + ICB->ICB_CODQT + ICB->ICB_CODQST == cSeek
					If RecLock("ICB")
						DbDelete()
						MsUnlock()
					Endif
					DbSkip()
				End
			EndIf
		EndIf	   	
		
	EndIf

End Transaction

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110Exc³ Autor ³ Lucas                 ³ Data ³ 30/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua exclusao dos dados do sistema                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110Exc(nOpc)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ICEA110Exc(nOpc)

Local lConfirma := .T. // Verifica se o usuario confirmou a Exclusão dos Dados
Local lDeletar  := .T. // Variavel para confirmacao da delecao
Local cSeek     := ""

lConfirma := MsgYesNo(STR0009) //Deseja realmente efetuar o processo de exclusão ?

If lConfirma
	
	// Vou me posicionar na tabela de questionarios para poder achar a pesquisa referente
	DbSelectArea("IC6")
	DbSetOrder(3)
	If DbSeek( xFilial("IC6") + M->IC9_CODQT )
		// Vou verificar se por acaso esta esta pesquisa esta disponivel na Web
		DbSelectArea("IC5")
		DbSetOrder(1)
		If DbSeek( xFilial("IC5") + IC6->IC6_CODPQ )
			If IC5->IC5_STATUS <> "2" // Significa que está inativo
				MsgStop( STR0010+" "+IC5->IC5_CODPQ+" - "+IC5->IC5_DESC ) // A exclusão não poderá ser efetuada, pois a pesquisa referente continua Ativa !
				lDeletar := .F.
			Else
				DbSelectArea("ICC") //Verificando se existem Respostas para a questão...
				DbSetOrder(1)
				If DbSeek( xFilial("ICC") + IC5->IC5_CODPQ )
					MsgYesNo(STR0011) // A exclusão não poderá ser efetuada pois existem respostas cadastradas !
					lDeletar := .F.
				Endif
			EndIf
		EndIf
	EndIf
	
	If lDeletar // Vou executar a exclusao dos dados, primeiramente da tabela filha
		
		Begin Transaction
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³No caso das Exclusoes devo Inicialmente Eliminar os dados das Tabelas Filhas                         |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			// Vou Apagar as Alternativas das Questões
			DbSelectArea("ICA")
			DbSetOrder(1)   	// Ordem: Questionario + Questao + Alternativa
			cSeek := xFilial("ICA") + M->IC9_CODQT + M->IC9_CODQST
			If DbSeek( cSeek )
				While !Eof() .And. (ICA->ICA_FILIAL + ICA->ICA_CODQT + ICA->ICA_CODQST) == cSeek
					If RecLock("ICA")
						DbDelete()
						MsUnlock()
					EndIf
					DbSkip()
				End
			EndIf
			
			// Vou Apagar as Colunas das Alternativas (Controle de Alternativa com Coluna)
			DbSelectArea("ICB")
			DbSetOrder(1) // FILIAL - QUESTIONARIO - PROCES - QUESTAO - COLUNA
			cSeek := xFilial("ICB") + M->IC9_CODQT + M->IC9_CODQST
			If DbSeek( cSeek )
				While  !Eof() .And. (ICB->ICB_FILIAL + ICB->ICB_CODQT + ICB->ICB_CODQST) == cSeek
					If RecLock("ICB")
						DbDelete()
						MsUnlock()
					Endif
					DbSkip()
				End
			EndIf
			
			DbSelectArea("IC9")	// Cadastro de Questoes
			DbSetOrder(1)   	// Ordem: Questionario + Questao 
			cSeek := xFilial("IC9") + M->IC9_CODQT + M->IC9_CODQST
			If DbSeek( cSeek )
				While !Eof() .And. (IC9->IC9_FILIAL + IC9->IC9_CODQT + IC9->IC9_CODQST) == cSeek
					If RecLock("IC9")
						DbDelete()
						MsUnlock()
					EndIf
					DbSkip()
				End
			EndIf
		
		End Transaction
		
	EndIf
	
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICA110LOK1³ Autor ³ Lucas                 ³ Data ³ 06/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criar validação para a cada linha da aCols                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICA110LOK1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAICE			               	 				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICA110LOK1()

Local lRet     := .T.                                                    	// Conteudo de retorno
Local nPosDesc := aScan( aHeadICA, { |x| Alltrim(x[2])=="ICA_DESC"} ) 		// Descricao da Alternativa
Local nPosComp := aScan( aHeadICA, { |x| Alltrim(x[2])=="ICA_POSCOM"} ) 	// Possui Complemento
Local nTamCols := Len(oGetDICA:aCols)  										// Quantidade de Registros - Filha
Local nUsado   := Len(aHeadICA)                                            	// Cabeçalho dos campos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificações antes da gravacao dos dados                                                             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !oGetDICA:aCols[n][nUsado+1] // Se o registro não estiver deletado

	If M->IC9_TIPQST <> '3' 

	    If Empty(oGetDICA:aCols[n][nPosDesc])

  		   Help("",1,"ICEA110_01") // HELP - Para as questoes de unica ou multipla escolha voce devera preencher a alternativa
		   lRet := .F.
		EndIf

	    If oGetDICA:aCols[n][nPosComp] == "1" // Questão com complemento
		   
		   If M->IC9_TIPQST == "1"  .And. M->IC9_TIPEXI == "3" // Unica escolha com exibição em colunas
  		      Help("",1,"ICAE110_02") // HELP - Nas questões unica escolha exibidas em linhas, não existe a possibilidade de utilizar complemento na alternativa
		      lRet := .F.
		   EndIf
		   
		   If M->IC9_TIPQST == "2"  .And. M->IC9_TIPEXI == "2" // Unica escolha com exibição em colunas
  		      Help("",1,"ICEA110_11") // HELP - Nas questões unica escolha exibidas em colunas, não existe a possibilidade de utilizar complemento na alternativa
		      lRet := .F.
		   EndIf		   
		   
		EndIf

	EndIf
	
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICA110TOK1³ Autor ³ Lucas                 ³ Data ³ 30/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criar validação para a aCols                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICA110TOK1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAICE                       	 				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICA110TOK1()

Local lRet     := .T.                                                    	// Conteudo de retorno
Local nPosDesc := aScan( aHeadICA, { |x| Alltrim(x[2])=="ICA_DESC"} ) 		// Descricao da Alternativa
Local nPosComp := aScan( aHeadICA, { |x| Alltrim(x[2])=="ICA_POSCOM"} ) 	// Possui Complemento
Local nInd     := 0	         											  	// Indexador de laco For/Next
Local nTamCols := Len(oGetDICA:aCols)                                      	// Qtde de linas da aCols
Local nUsado   := Len(aHeadICA)                                            	// Cabeçalho dos campos
Local lPosComp := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificações antes da gravacao dos dados                                                             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->IC9_TIPQST <> '3'
	For nInd:=1 To nTamCols
		If  !oGetDICA:aCols[nInd][nUsado+1] // Se o Registro nao estiver deletado
			If Empty(oGetDICA:aCols[nInd][nPosDesc]) // Se a descricao da alternativa ficou em branco
	  		   Help("",1,"ICEA110_01") // HELP - Para as questoes de unica ou multipla escolha voce devera preencher a alternativa
			   lRet := .F.
			   Exit
			EndIf
		    If oGetDICA:aCols[nInd][nPosComp] == "1"  // Alternativa com complemento
   		       lPosComp:= .T. 
			EndIf
		EndIf
	Next

	// Se a alternativa possuir complementos efetuar algumas consistencias, veja a descriçãop do help
	If lPosComp
	   If M->IC9_LIMCOM == 0
		   Help("",1,"ICEA110_08") // HELP - Defina um valor para o limite de caracteres do complemento da alternativa
		   M->IC9_LIMCOM := CriaVar("IC9_LIMCOM")
		   lRet := .F.
	   ElseIf (M->IC9_TIPQST == "1" .And. M->IC9_TIPEXI == "3")
		   Help("",1,"ICEA110_02") // HELP - Nas questões unica escolha exibidas em linhas, não existe a possibilidade de utilizar complemento na alternativa
		   lRet := .F.
	   ElseIf (M->IC9_TIPQST == "2" .And. M->IC9_TIPEXI $ "23")
		   Help("",1,"ICEA110_12") // HELP - Nas questões múltipla escolha, somente no tipo de exibição sequêncial é possível utilizar complemento nas alternativas
		   lRet := .F.
	   EndIf 
	Else
	   If M->IC9_LIMCOM > 0
		  Help("",1,"ICEA110_10") // HELP - Para alternativas sem complemento você não precisa definir limites de caracteres
		  M->IC9_LIMCOM := 0
		  lRet := .F.
	   EndIf
	EndIf
	
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICA110LOK2³ Autor ³ Lucas                 ³ Data ³ 06/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criar validação para a cada linha da aCols                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICA110LOK2()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAICE               							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICA110LOK2()

Local lRet     := .T.                                                      		// Conteudo de retorno
Local nPosDesc := aScan( aHeadICB, { |x| Alltrim(x[2])=="ICB_DESC"} ) 			// Descricao da opção
Local nUsado   := Len(aHeadICB)                                            		// Cabeçalho dos campos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a questao for Multipla Escolha e o Tipo de Exibição for diferente do convencional ele devera     |
//³ preencher as linhas ou colunas                                                                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->IC9_TIPQST == "2" .And. M->IC9_TIPEXI <> "1"

	If  !oGetDICB:aCols[n][nUsado+1] 				// Se o Registro nao estiver deletado
		If Empty(oGetDICB:aCols[n][nPosDesc]) 		// Se a descricao da opçao não ficou em branco
			Help("",1,"ICEA110_03") // HELP - Para as questoes exibidas em linhas e colunas voce deve preencher a descricao 
			lRet := .F.
		EndIf
	EndIf
	
EndIf

Return ( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICA110TOK2³ Autor ³ Lucas                 ³ Data ³ 30/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criar validação para a aCols                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICA110TOK2()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAICE               							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICA110TOK2()

Local lRet     := .T.                                                    	// Conteudo de retorno
Local nPosDesc := aScan( aHeadICB, { |x| Alltrim(x[2])=="ICB_DESC"} ) 		// Descricao da Coluna
Local nTamCols := Len(oGetDICB:aCols)  										// Quantidade de Registros - Filha
Local nUsado   := Len(aHeadICB)                                            	// Cabeçalho dos campos
Local nInd     := 0															// Contador de laço	
Local nQtdICA  := 0															// Qtde de alternativas
Local nQtdICB  := 0															// Qtde de linhas das alternativas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a questao for Multipla Escolha e o Tipo de Exibição for diferente do convencional ele devera     |
//³ preencher as linhas ou colunas                                                                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->IC9_TIPQST == "2" .And. M->IC9_TIPEXI <> "1"

	For nInd:=1 To nTamCols
		If  !oGetDICB:aCols[nInd][nUsado+1] 			// Se o Registro nao estiver deletado
			If Empty(oGetDICB:aCols[nInd][nPosDesc]) 	// Se a descricao da alternativa ficou em branco
			   lRet := .F.
			   Exit
			EndIf
		EndIf
	Next

	If !lRet
 	    
 	    Help("",1,"ICEA110_03") // HELP - Para as questoes exibidas em linhas e colunas voce deve preencher a descricao 	
 	    
	Else
		
		// Contando as linhas válidas das Alternativas e Linhas
		aEval( oGetDICA:aCols, { |x| nQtdICA += Iif( !x[Len(x)], 1, 0 ) } )
		aEval( oGetDICB:aCols, { |x| nQtdICB += Iif( !x[Len(x)], 1, 0 ) } )

		If M->IC9_TIPEXI == "3" .And. M->IC9_REPETE == "2" .And. nQtdICA > nQtdICB // Para questões múltipla escolha com exibicao em linhas e sem permissao de repeticao de resposta
		   lRet := .F.
		   Help("",1,"ICEA110_13")	// HELP - Para que as respostas não sejam repetidas você deve cadastrar um número de linhas igual ou superior ao das alternativas
		ElseIf M->IC9_TIPEXI == "2" .And. nQtdICB > 5 // Para questões exibidas em colunas alertar qunato ao número de colunas utilizadas pode atrapalhar o design
		   lRet := MsgYesNo(OemToAnsi(STR0017))		  // "Foi ultrapassado o limite de 05 colunas nesta questão, o que poderá prejudicar a visualização da mesma. Deseja continuar o processo ?"
		EndIf 
		
	EndIf
	
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEA110VLD³ Autor ³ Lucas                 ³ Data ³ 13/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua o controle de relacionamento entre o grupo e subgru-³±±
±±³          | po selecionado para a questao.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110VLD()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICEA110 - SX3                         	                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA110VLD()

Local lRet        := .T.
Local cVar        := Alltrim( ReadVar() )
Local cConteudo   := &cVar
Local nPosDesSub  := 0
Local nPosCodSub  := 0
Local nPosDesGrp  := 0

// Se o usuario alterar o codigo do questionario depois de ter escolhido o grupo ou subgrupo
// limpo os campos para redigitacao, para garantirmos a integridade de relacionamento
Do Case
	Case cVar == "M->IC9_CODQT"
		
		If !Empty(M->IC9_CODGRP) .Or. !Empty(M->IC9_CODSUB)
			M->IC9_CODGRP := Space(TamSX3("IC9_CODGRP")[1])
			M->IC9_DESGRP := Space(TamSX3("IC9_DESGRP")[1])
			M->IC9_CODSUB := Space(TamSX3("IC9_CODSUB")[1])
			M->IC9_DESSUB := Space(TamSX3("IC9_DESSUB")[1])
		EndIf
		
	Case cVar == "M->IC9_CODGRP"
		
		If !Empty(cConteudo)
			// Verifico se o grupo pertence ao questionario selecionado, caso a digitacao seja efetuada manualmente
			DbSelectArea("IC7")
			DbSetOrder(1)
			If !DbSeek(xFilial("IC7")+M->IC9_CODQT+M->IC9_CODGRP)
				lRet := .F.
				Help("",1,"ICEA110_04") // HELP - Grupo selecionado nao pertence a este questionario
			EndIf
		Else
			nPosDesGrp := TamSX3("IC9_DESGRP")[1]
			If nPosDesGrp > 0
				M->IC9_DESGRP := Space(nPosDesGrp)
			EndIf
			// Apagar o Subgrupo também
			nPosCodSub := TamSX3("IC9_CODSUB")[1]
			If nPosCodSub > 0
				M->IC9_CODSUB := Space(nPosCodSub)
			EndIf
			nPosDesSub := TamSX3("IC9_DESSUB")[1]
			If nPosDesSub > 0	
				M->IC9_DESSUB := Space(nPosDesSub)
			EndIf	
		EndIf
		
	Case cVar == "M->IC9_CODSUB"
		
		If !Empty(cConteudo)
			// Verifico se o grupo pertence ao questionario selecionado, caso a digitacao seja efetuada manualmente
			DbSelectArea("IC8")
			DbSetOrder(1)
			If !DbSeek(xFilial("IC8")+M->IC9_CODQT+M->IC9_CODGRP+M->IC9_CODSUB)
				lRet := .F.
				Help("",1,"ICEA110_05") // HELP - Subgrupo selecionado nao pertence a este questionario e grupo
			EndIf
		Else
			M->IC9_DESSUB := Space(TamSX3("IC9_DESSUB")[1])
		EndIf
		
	Case cVar == "M->IC9_TIPEXI"
		
		If (M->IC9_TIPQST == "3" .And. cConteudo <> "1") .Or. ; // Dissertativas so podem ser do Tipo Convencional			
 	       (M->IC9_TIPQST == "1" .And. cConteudo == "2")        //  Unica escolha pode ser convencional ou linha
			Help("",1,"ICEA110_06") // HELP - Exibicao invalida para o tipo de questao selecionado
			lRet := .F.
		Endif
		
		// Se a questao for multipla escolha exibida em linhas  
		If M->IC9_TIPQST == "2" .And. cConteudo == "3" .And. ValType(M->IC9_REPETE) <> "U"
		   // Se estiver em branco vou trazer o valor default como sendo sim
  		   M->IC9_REPETE  := Iif(Empty(M->IC9_REPETE),CriaVar("IC9_REPETE"),M->IC9_REPETE)
		Else
	  		If ValType(M->IC9_REPETE) <> "U"
		  		M->IC9_REPETE  := Space(TamSX3("IC9_REPETE")[1])
			EndIf	  		
		EndIf	

	OtherWise
		
		lRet := .T.
		
EndCase

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110QST ³Autor  ³ Lucas                ³ Data ³ 18/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o processo de associacao da questao a um questiona- ³±±
±±³          ³ rio pertencente a uma pesquisa ativa.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110QST()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110 - SX3                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA110QST()

Local aArea 	:= GetArea()
Local lRet  	:= .T. // Variavel para controle da existencia de Respostas
Local cSeekPai  := ""  // Variavel utilizada para o seek na tabela Pai, para otimizar o processo
Local cSeekFil  := ""  // Variavel utilizada para o seek na tabela Filha, para otimizar o processo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica duplicidade da Questao.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC9")
DbSetOrder(1)     // QUETIONARIO + QUESTAO
If DbSeek(xFilial("IC9")+M->IC9_CODQT+M->IC9_CODQST)
   Help(" ",1,"ICEA110_21")	// Pergunta ja cadastrada
   lRet := .F.
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia da Pesquisa e respostas ja processadas.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	DbSelectArea("IC6")
	DbSetOrder(3) // FILIAL - PESQUISA - QUESTIONARIO
	cSeekPai := xFilial("IC6") + M->IC9_CODQT
	If DbSeek( cSeekPai )
		// Tentando localizar alguma resposta para a pesquisa
		cSeekFil := xFilial("ICC") + IC6->IC6_CODPQ
		DbSelectArea("ICC")
		DbSetOrder(2) // FILIAL - PESQUISA
		If DbSeek( cSeekFil )
			// Se não foram encontradas respostas para o questionario e a Pesquisa estiver com o Status Ativa alertar o usuário
			DbSelectArea("ICD")
			DbSetOrder(1) // FILIAL - PESQPQ
			If DbSeek( xFilial("ICD") + ICC->ICC_RESPPQ )
				MsgStop(STR0012) // "Impossível vincular novas Questões a este Questionário, pois já existem respostas cadastradas."
				lRet := .F.
			EndIf
		Else
			// Vou verificar se a Pesquisa encontra-se ativa para alertar o usuario
			DbSelectArea("IC5")
			DbSetOrder(1)
			If DbSeek( xFilial("IC5") + IC6->IC6_CODPQ )
				If IC5->IC5_STATUS == "1"  // Se a pesquisa estiver Ativa
					MsgStop(STR0013+chr(13)+chr(10)+; 	// "A Pesquisa a qual pertence este Questionário encontra-se Ativa, porém sem respostas."
					STR0014) 				    		// "Faça a desativação da mesma antes de prosseguir com a operação."
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
If Len(aArea) > 0
	RestArea(aArea)
Endif
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110EXI ³ Autor ³ Lucas                ³ Data ³ 18/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Se o tipo de Questão for dissertativa o tipo de exibicao   ³±±
±±³          ³ so poderá ser o convencional "1"                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110EXI()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110 - GATILHO                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA110EXI(nRecOpc)

Local cTipo := ""                  					// Tipo da Questão para o Retorno
Local oFont	:= TFont():New( "Arial",15,20,,.T.)		// Fonte da resposta dissertativa

Default nRecOpc := 0 // Controle de quando a função é chamada pelo gatilho

Do Case

   Case M->IC9_TIPQST == "1" 	// UNICA ESCOLHA

   		cTipo := "1" 			// EXIBICAO TEM QUE SER CONVENCIONAL

		// Painel da Dissertativa
		oPanel:Hide()

		// Folder
   		oFolder:lVisible 			:= .T.
   		oFolder:lReadOnly 			:= .F.

		// GetDados das Alternativas
   		oGetdICA:Show()
   		oGetdICA:oBrowse:lReadOnly 	:= .F.
   		oGetdICA:Refresh()

		// Getdados das Linhas ou Colunas das Alternativas
   		oGetdICB:Show()
   		oGetdICB:oBrowse:lReadOnly 	:= .F.
  		oGetdICB:Refresh() 
  		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Só devo zerar as variáveis qdo estou trabalhando com gatilhos ou inclusão ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nRecOpc == 0 .Or. nRecOpc == 3 
			// A permissão para repetição de alternativas só serve para as questões da múltipla escolha
	  		If ValType(M->IC9_REPETE) <> "U"
		  		M->IC9_REPETE  := Space(TamSX3("IC9_REPETE")[1])
			EndIf	  		
			// Limite de seleção só serve para questões múltipla escolha
			If ValType(M->IC9_LIMSEL) <> "U"
				M->IC9_LIMSEL := 0								
			EndIf
			// Se a observação estiver branco zerar o limite de respostas
			If ValType(M->IC9_LIMRES) <> "U" .And. (ValType(M->IC9_OBSERV) <> "U" .And. Empty(M->IC9_OBSERV))
	  			M->IC9_LIMRES := 0
	  		EndIf
	  	Endif	
		
   Case M->IC9_TIPQST == "2" 	// MULTIPLA ESCOLHA

   		cTipo := M->IC9_TIPEXI 	// MANTENHO O SELECIONADO PELO USUARIO

		// Painel da Dissertativa
		oPanel:Hide()

		// Folder
   		oFolder:lVisible 			:= .T.
   		oFolder:lReadOnly 			:= .F.

		// GetDados das Alternativas
   		oGetdICA:Show()
   		oGetdICA:oBrowse:lReadOnly 	:= .F.
   		oGetdICA:Refresh()

		If cTipo == "1" // Se o Tipo de Exibição não For Padrão desabilitar a Folder Linhas ou Colunas 
			// Getdados das Linhas ou Colunas das Alternativas
	   		oGetdICB:Show()
	   		oGetdICB:oBrowse:lReadOnly 	:= .F.
	  		oGetdICB:Refresh()		
    	Else
			// Getdados das Linhas ou Colunas das Alternativas
	   		oGetdICB:Show()
	   		oGetdICB:oBrowse:lReadOnly 	:= .F.
	  		oGetdICB:Refresh()		
  		EndIf
  		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Só devo zerar as variáveis qdo estou trabalhando com gatilhos ou inclusão ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nRecOpc == 0 .Or. nRecOpc == 3
			// A permissão para repetição de alternativas só serve para as questões da múltipla escolha
			// desde que a mesma não seja exibidas em colunas, pois neste caso elas já não se repetem
			If ValType(M->IC9_REPETE) <> "U"
		  		M->IC9_REPETE  := Iif(Empty(M->IC9_REPETE) .And. M->IC9_TIPEXI=="3" , CriaVar("IC9_REPETE") , M->IC9_REPETE)
			EndIf	  		
			// Limite de seleção só serve para questões múltipla escolha exceto para as exibidas em colunas
			If ValType(M->IC9_LIMSEL) <> "U"
				M->IC9_LIMSEL := Iif(M->IC9_TIPEXI == "1" , M->IC9_LIMSEL, 0)
			EndIf
			// Se a observação estiver branco zerar o limite de respostas
			If ValType(M->IC9_LIMRES) <> "U" .And. (ValType(M->IC9_OBSERV) <> "U" .And. Empty(M->IC9_OBSERV))
				M->IC9_LIMRES := 0
			EndIf
		EndIf
		  		
   OTherWise 					// DISSERTATIVA

   		cTipo := "1" 			// EXIBICAO TEM QUE SER CONVENCIONAL

		// Folder
   		oFolder:lVisible 			:= .F.
   		oFolder:lReadOnly 			:= .T.

		// GetDados das Alternativas
   		oGetdICA:Hide()
   		oGetdICA:oBrowse:lReadOnly 	:= .T.
   		oGetdICA:Refresh()

		// Getdados das Linhas ou Colunas das Alternativas
   		oGetdICB:Hide()
   		oGetdICB:oBrowse:lReadOnly 	:= .T.
  		oGetdICB:Refresh()		

		// Painel da Dissertativa
		oPanel:Show()
		@ 2,2 SAY STR0008 FONT oFont COLOR CLR_LIGHTGRAY OF oPanel PIXEL // "Questão do tipo dissertativa" '

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Só devo zerar as variáveis qdo estou trabalhando com gatilhos ou inclusão ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  		If nRecOpc == 0 .Or. nRecOpc == 3
			// Repetir Respostas qdo multipla escolha  		
			If ValType(M->IC9_REPETE) <> "U"
		  		M->IC9_REPETE  := Space(TamSX3("IC9_REPETE")[1])	
			EndIf	  		
			// Observação deve ficar em branco
			If ValType(M->IC9_OBSERV) <> "U"
	  			M->IC9_OBSERV  := Space(TamSX3("IC9_OBSERV")[1])  
			EndIf	  		
			// Limite de Complemento
			If ValType(M->IC9_LIMCOM) <> "U"
				M->IC9_LIMCOM := 0 								
			EndIf
			// Limite de caracteres da resposta deve trazer o default
			If ValType(M->IC9_LIMRES) <> "U"
				M->IC9_LIMRES := CriaVar("IC9_LIMRES") 			
			EndIf	  			
			// Limite de seleção de alternativas		
			If ValType(M->IC9_LIMSEL) <> "U"
				M->IC9_LIMSEL := 0								
			EndIf
		EndIf

EndCase

Return(cTipo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICA110Fld ³Autor  ³Lucas                  ³ Data ³21.11.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Tratamento dos Folders                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ICA110Fld(nAtu,nOption)

Local lRet    := .F.

If nAtu == 2
    // Se a questao for multipla escolha com Coluna ou linha validar
   If M->IC9_TIPQST == "2" .And. M->IC9_TIPEXI <> "1"
   	  lRet :=  oGetdICA:TudoOk()
   Else
  	  Help("",1,"ICEA110_07") // As questoes do tipo convencional nao necessitam do preenchimento de linhas ou colunas
	  lRet := .F.
   EndIf	  
Else
   If nAtu == 1
      // Se a questao for multipla escolha com Coluna ou linha
      If M->IC9_TIPQST == "2" .And. M->IC9_TIPEXI <> "1"
	     lRet :=  oGetdICB:TudoOk()
 	  Else
 	     lRet :=  .T.
 	  EndIf
   Else
      lRet := .T.
   EndIf
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICA110Ok  ³Autor  ³Lucas					³ Data ³21.11.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao da Enchoicebar                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Lógico                                                      ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ICA110Ok()

Local lRet 		:= .T.	//Retorno da funcao
Local nI		:= 2	// Variavel do For/Next
Local nPosCod   := Ascan(oGetdICA:aHeader, { |x| Alltrim(x[2]) == "ICA_CODALT" }) // Posicao do codigo da Alternativa
Local nPosPont  := Ascan(oGetdICA:aHeader, { |x| Alltrim(x[2]) == "ICA_PONTO" })  // Posicao da pontuacao
Local nPontos  	:= 0	// Totalizador dos pontos

If M->IC9_TIPQST <> "3" // QUESTOES NAO DISSERTATIVAS
    lRet := oGetdICA:TudoOk()
    If M->IC9_TIPQST == "2" .And. M->IC9_TIPEXI <> "1"
		lRet := oGetdICB:TudoOk()
	EndIf
EndIf

If (M->IC9_TIPQST == "3" .Or. !Empty(M->IC9_OBSERV)) .And. M->IC9_LIMRES == 0
	Help("",1,"ICEA110_09") // HELP - Para as questões dissertativas ou com observações defina um valor para o limite de caracteres nas respostas
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe codigo de alternativa repetidos                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeq:=oGetDICA:aCols[1][1]
For nI:= 2 to Len(oGetDICA:aCols )
  If cSeq==oGetDICA:aCols[nI][nPosCod]
     Help("",1,"ICEA110_14") // HELP - Para não deixar que ocorra questoes com codigos repertidos.
     lRet:=.F.
     oGetDICA:nat:=nI
     oGetDICA:Refresh()
     Exit
  Else
    cSeq:=oGetDICA:aCols[nI][nPosCod]
  EndIf   
Next nI
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida habilitar somente uma alternativa para questoes, "Unica escolha"   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet:=IIf(lRet,ICEA110Hab("2"),lRet)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida a pontuacao proporciaonal da questoes                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. !Empty(M->IC9_PONTO)
    nPontos := 0
	For nI := 1 to Len(oGetDICA:aCols )
    	If oGetDICA:aCols[nI][nPosPont]>0
	    	nPontos+=oGetDICA:aCols[nI][nPosPont]
		EndIf	    
    Next nI
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O total de pontuacao devera ser igual ao valor da Questao.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->IC9_TIPQST $ "12" .AND. ( nPontos <> M->IC9_PONTO )  //Unica Escolha/ Multipla escolha
       lRet:=.F.
	   Help("",1,"ICEA110_16") // HELP - Para não deixar que ocorra questoes com codigos repertidos.
	EndIf
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao   ³ICEA110Hab³Autor  ³Marcos Alves           ³ Data ³ 13/07/04 ³±±
±±ÌÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ¹±±
±±³Desc.    ³Valida habilitar somente uma alternativa para questoes      ³±±
±±³         ³"Inica Escolha"                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe  ³ ICEA110Hab(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro³ ExpC1 = Origem da Chamada da rotina, sendo:                ³±±
±±³         ³ "1" - X3_VALID => KH_HABILIT                               ³±±
±±³         ³ "2" - GPRA030.PRW - Gp030Ok()                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºRetorno  ³Logico.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso      ³ SIGAGPR -                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA110Hab(cTipo)
Local lRet		:= .T.    			    									// Variavel de Retorno da funcao
Local nPosHab   := Ascan(aHeadICA, { |x| Alltrim(x[2]) == "ICA_HABILI" }) 	// Posicao do campo Habilita
Local nHab		:= 0
Local aColsAux	:=aClone(oGetDICA:aCols)

Default cTipo	:= "1"

Aeval(aColsAux, {|X| nHab+=IIF(X[nPosHab]="1",1,0) })
If cTipo="1"
   If M->ICA_HABILI=="2"
    	Return lRet
   Else	
		nHab+=IIf(aColsAux[n][nPosHab]<>"1",1,0)
   EndIf	
EndIf
If (M->IC9_TIPQST="1" .AND. nHab>1) .OR. (M->IC9_TIPQST="2" .AND. !Empty(M->IC9_LIMSEL) .AND.nHab>M->IC9_LIMSEL) 
	Help("",1,"ICEA110_15") // HELP - Valida as alternativa de unica escolha para habilitar apenas uma alternativa.
	lRet:=.F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So poderá habilitar somente uma das alternativas paras questoes do tipo   ³
//³ "Unica escolha" 														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->IC9_TIPQST="1"  // Unica Escola
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a funcao seja chamada do X3_VALID, verifica se esta alterando a mesma³
	//³ linha do aCols                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (M->IC9_TIPQST="1" .AND. nHab>1) .OR. (M->IC9_TIPQST="2" .AND. M->IC9_LIMSEL>nHab) 
		Help("",1,"ICEA110_15") // HELP - Valida as alternativa de unica escolha para habilitar apenas uma alternativa.
	  	lRet:=.F.
	EndIf
EndIf
If M->IC9_TIPQST=="2" // Multipla Escolha 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a funcao seja chamada do X3_VALID, verifica se esta alterando a mesma³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110WHEN³ Autor ³Lucas		    		³ Data ³ 23/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processando a clausual WHEN para os arquivos ICA e ICB.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA110WHEN()                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA110When()
Local lRet   := .F.
Local cCampo := ReadVar()
//Local cCond  := ""
//Local cVar   := &(cCampo)

If cCampo == "M->ICA_PONTO"
	If M->IC9_PONTO > 0 .AND. (M->IC9_TIPQST == "1" .OR. M->IC9_TIPQST == "2")
		lRet := .T.
	EndIf
EndIf
Return( lRet )	
	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110PRO ³Autor  ³ Lucas                ³ Data ³ 16/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar o codigo do Processo.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEA110PRO()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA110PRO()
Local lRet := .T.
Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110COP³ Autor ³Lucas					³ Data ³ 18/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Copiar perguntas baseando-se em grupo de perguntas Matriz. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110Cop(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA110Cop(cAlias,nReg,nOpc)

Local nOpca   	 := 0  						// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada
Local cCodQT     := CriaVar("IC6_CODQT")	// Codigo do Questionario
Local cNomeQT    := CriaVar("IC6_DESC")		// Nome do Questionario
Local cProcIni	 := CriaVar("IC4_PROCES")   // Codigo do Processo Inicial
Local cProcFim   := CriaVar("IC4_PROCES")	// Codigo do Processo Finbal
Local cMatQT     := CriaVar("ICF_MATQT")	// Codigo da Matriz de Perguntas
Local cNomeMT	 := CriaVar("ICF_DESCRI")	// Nome da Matriz
Local oMeter     
Local oFileMsg
Local oVerifyMsg
Local nMeter     := 1
Local nTotal     := 10
Local cFileMsg	 := ""
Local cVerifyMsg := ""
Local aArea      := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de definição da tela                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize	  := MsAdvSize()
Private aObjects  := {}
Private aPosObj   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 160, 160, .T., .T. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ] , 0 , 0 }
aPosObj := MsObjSize( aInfo, aObjects , .T. )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definindo Tela                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0020) From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL //"Copiar perguntas"
DEFINE MSDIALOG oDlg FROM  08,00 TO 26,72 TITLE OemToAnsi(STR0020) //"Copiar Perguntas"

 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita digitacao do codigo da Pesquisa.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 08, 05 SAY OemToAnsi(STR0021) OF oDlg PIXEL SIZE 031,006  // "Pesquisa"

	@ 08, 40 MSGET cCodQT	PICTURE PesqPict("IC6","IC6_CODQT") F3 "IC6" ;
							VALID ICEA110PQ()	WHEN .T. ;
							OF oDlg PIXEL SIZE 045,007

	@ 08, 95 MSGET cNomeQT	PICTURE PesqPict("IC6","IC6_DESC") ;
							WHEN .F. OF oDlg PIXEL SIZE 140,007
      
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita digitacao da Matriz a copiar.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 27, 05 SAY OemToAnsi(STR0024) OF oDlg PIXEL SIZE 031,006  // "Matriz"
	
	@ 27, 40 MSGET cMatQT	PICTURE PesqPict("ICF","ICF_MATQT") F3 "ICF" ;
							VALID ICEA110MT()	WHEN .T. ;
							OF oDlg PIXEL SIZE 045,007			

	@ 27, 95 MSGET cNomeMT	PICTURE PesqPict("ICF","ICF_DESCRI") ;
							WHEN .F. OF oDlg PIXEL SIZE 140,007

 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita digitacao dos Processos.   		           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 46, 05 SAY OemToAnsi(STR0022) OF oDlg PIXEL SIZE 031,006  // "Processo"
	@ 46, 95 SAY OemToAnsi(STR0023) OF oDlg PIXEL SIZE 020,006	// "Ate"
	
	@ 46, 40 MSGET cProcIni	PICTURE PesqPict("IC4","IC4_PROCES") F3 "IC4" ;
							VALID ICEA110PO()	WHEN .T. ;
							OF oDlg PIXEL SIZE 045,007
							
	@ 46,109 MSGET cProcFim	PICTURE PesqPict("IC4","IC4_PROCES") F3 "IC4" ;
							VALID ICEA110PO()	WHEN .T. ;
							OF oDlg PIXEL SIZE 045,007

	@ 68,15 SAY oFileMsg	VAR cFileMsg OF oDlg PIXEL SIZE 080,009  	// "Copiando perguntas..."
	@ 78,15 SAY oVerifyMsg	VAR cVerifyMsg OF oDlg PIXEL SIZE 080,009	// "Verficando registros..."
	
	@ 85,15 METER oMeter VAR nMeter TOTAL nTotal SIZE 252, 10 OF oDlg BARCOLOR GetSysColor(13),GetSysColor() PIXEL

	DEFINE SBUTTON FROM 105, 185 TYPE 1 ACTION ( nOpca := 1, oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 105, 223 TYPE 2 ACTION ( nOpca := 2, oDlg:End()) ENABLE OF oDlg
     
ACTIVATE MSDIALOG oDlg VALID ICEA110GPER(nOpca,cCodQT,cMatQT,cProcIni,cProcFim,oMeter,nMeter,nTotal,oFileMsg,oVerifyMsg)
		
RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110GPer³ Autor ³Lucas		    		³ Data ³ 18/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processando funcao para gerar perguntas.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110GPer(ExpN1,ExpC1,ExpC2,ExpC3,ExpC4,ExpO1,ExpN2,     ³±±
±±³          ³             ExpN3)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Conteudo da variavel nOpcA                         ³±±
±±³          ³ ExpC1 = Codigo do Questionario                             ³±±
±±³          ³ ExpC2 = Codigo da Matriz                                   ³±±
±±³          ³ ExpC3 = Codigo do Processo Inicial                         ³±±
±±³          ³ ExpC2 = Codigo do Processo Final                           ³±±
±±³          ³ ExpO1 = Objeto oMeter                                      ³±±
±±³          ³ ExpN2 = Variavel de controle nMeter                        ³±±
±±³          ³ ExpN3 = Variavel de controle nTotal (Meter)                ³±±
±±³          ³ ExpO2 = Objeto SAY oFileMsg                                ³±±
±±³          ³ ExpO3 = Objeto SAY oVerifyMsg                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA110GPer(nOpca,cCodQT,cMatQT,cProcIni,cProcFim,oMeter,nMeter,nTotal,oFileMsg,oVerifyMsg)

Local aArea := GetArea()
Local aDbIC9 := {}
Local aDbICA := {}
Local aDbICB := {}
Local nCpo := 0
Local nPosIC9Qst := 0		// Posicao da Questao em IC9
Local nPosICAQst := 0		// Posicao da Questao em ICA
Local nPosICBQst := 0		// Posicao da Questao em ICB
Local nPosAlt := 0			// Posicao da Alternativa da Questao
Local nPosCol := 0			// Posicao da Coluna da Questao
Local nI := 0
Local nY := 0
Local nJ := 0                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando o aHeader das Alternativas e das Op~ções       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aHeadIC9 := {}
Private aHeadICA := {}
Private aHeadICB := {}
Private aColsIC9 := {}
Private aColsICA := {}
Private aColsICB := {}

aHeadIC9 := IC9->(DbStruct())
aHeadICA := ICA->(DbStruct())
aHeadICB := ICB->(DbStruct())

nPosIC9Qst := Ascan(aHeadIC9, { |x| Alltrim(x[1]) == "IC9_CODQST" }) 
nPosICAQst := Ascan(aHeadICA, { |x| Alltrim(x[1]) == "ICA_CODQST" }) 
nPosICBQst := Ascan(aHeadICB, { |x| Alltrim(x[1]) == "ICB_CODQST" }) 

nPosAlt := Ascan(aHeadICA, { |x| Alltrim(x[1]) == "ICA_CODALT" }) 		
nPosCol := Ascan(aHeadICB, { |x| Alltrim(x[1]) == "ICB_CODCOL" }) 		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando o array de dados das Perguntas e Alternativas. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDbIC9 := ICExMatriz("IC9",cMatQT)
aDbICA := ICExMatriz("ICA",cMatQT)
aDbICB := ICExMatriz("ICB",cMatQT)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza valores do objeto oMeter.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMeter:nTotal := nTotal
nAtual := 0

DbSelectArea("IC4")
DbSetOrder(2)
If DbSeek(xFilial("IC4")+cCodQT+cProcIni)
	While ! Eof() .AND. IC4_FILIAL == xFilial("IC4");
		.AND. IC4_CODQT == cCodQT .AND. IC4_PROCES <= cProcFim
		
		cQuestion := IC4->IC4_CODQT
		cProcesso := IC4->IC4_PROCES

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza valores do objeto oMeter.                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oMeter:Set(++nAtual)
		oFileMsg:SetText(OemToAnsi(STR0025))
		oVerifyMsg:SetText(OemToAnsi(STR0028))
		SysRefresh()
				
		While ! Eof() .AND. IC4_FILIAL == xFilial("IC4");
			.AND. IC4_CODQT == cQuestion .AND. IC4_PROCES == cProcesso

			BEGIN TRANSACTION
						
			DbSelectArea("IC9")
			DbSetOrder(1)
			For nI := 1 To Len(aDbIC9)
				If ! DbSeek(xFilial("IC9")+cQuestion+aDbIC9[nI][nPosIC9Qst])
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gravacao dos campos do IC9 - Header das Questoes    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock("IC9",.T.)
					Replace IC9_FILIAL	With xFilial("IC9")
					For nCpo := 1 To Len(aHeadIC9)					
						FieldPut(nCpo,aDbIC9[nI][nCpo])
					Next nCpo
					Replace IC9_CODQT   With cQuestion
					Replace IC9_PROCES	With cProcesso
					Replace IC9_MATQT	With ""
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza campo MEMO do arquivo de Questoes ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cComplem := MSMM(IC9->IC9_CODCOM)
					MSMM(IC9->IC9_CODCOM,,,cComplem,1,,,"IC9","IC9_CODCOM")
					MsUnLock()
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gravacao dos campos do ICA, Alternativa das Questoes    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oFileMsg:SetText(OemToAnsi(STR0026))
					oVerifyMsg:SetText(OemToAnsi(STR0028))
					SysRefresh()
					
					DbSelectArea("ICA")
					DbSetOrder(1)
					For nY := 1 To Len(aDbICA)
						If ! DbSeek(xFilial("ICA")+cQuestion+aDbICA[nY][nPosICAQst]+aDbICA[nY][nPosAlt])						
							RecLock("ICA",.T.)
							Replace ICA_FILIAL	With xFilial("ICA")
							For nCpo := 1 To Len(aHeadICA)					
								FieldPut(nCpo,aDbICA[nY][nCpo])
							Next nCpo
							Replace ICA_CODQT   With cQuestion
							Replace ICA_PROCES	With cProcesso
							Replace ICA_CODQST	With aDbICA[nY][nPosICAQst]
							Replace ICA_MATQT	With ""
							MsUnLock()
						EndIf	 
					Next nY

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gravacao dos campos do ICB, Colunas das Questoes.       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
					oFileMsg:SetText(OemToAnsi(STR0027))
					oVerifyMsg:SetText(OemToAnsi(STR0028))
					SysRefresh()

					DbSelectArea("ICA")
					DbSetOrder(1)
					For nJ := 1 To Len(aDbICB)
//						If ! DbSeek(xFilial("ICB")+cQuestion+cProcesso+aDbICA[nJ][nPosICBQst]+aDbICA[nJ][nPosCol])
						If ! DbSeek(xFilial("ICB")+cQuestion+aDbICA[nJ][nPosICBQst]+aDbICA[nJ][nPosCol])
							RecLock("ICB",.T.)
							Replace ICB_FILIAL	With xFilial("ICB")
							For nCpo := 1 To Len(aHeadICB)					
								FieldPut(nCpo,aDbICB[nJ][nCpo])
							Next nCpo
							Replace ICB_CODQT   With cQuestion
							Replace ICB_PROCES	With cProcesso
							Replace ICB_CODQST	With aDbIC9[nJ][nPosQst]
							Replace ICB_MATQT	With ""
							MsUnLock()
						EndIf	 
					Next nJ						
		        EndIf
			Next nI

			END TRANSACTION
			
			DbSelectArea("IC4")
			DbSkip()
		End
	End		
EndIf
Return( .T. )


Function ICEA110PQ(nOpca)
Return( .T. )


Function ICEA110PO(nOpca)
Return( .T. )


Function ICEA110MT(nOpca)
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110PRX ³ Autor ³Lucas		    		³ Data ³ 18/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Sugerir proximo numero da pergunta...                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := ICEA110PRX()                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA110PRX(cCodQt,cProcesso)

Local aArea   := GetArea()
Local cCodQst := CriaVar("IC9_CODQST")
Local nCodQst := 0
Local nTam    := TamSX3("IC9_CODQST")[1]

DbSelectArea("IC9")
DbSetOrder(1)
DbSeek(xFilial("IC9")+cCodQT+"999999",.T.)
DbSkip(-1)
If ( IC9->IC9_CODQT == cCodQT .AND. IC9->IC9_PROCES == cProcesso )
	nCodQst := Val(IC9->IC9_CODQST)+1
Else
	nCodQst := 1
EndIf		
If nCodQst > 999999
	HELP("",1,"ICEA120_18")	// Limite de perguntas por Questionario e 999999
EndIf

cCodQst := StrZero(nCodQst,nTam)

RestArea( aArea )	
Return( cCodQst )			
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEA110QUE ³ Autor ³Lucas		    		³ Data ³ 18/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verificar existencia do Questionario...                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := ICEA110QUE()                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEA110QUE()
Local aArea := GetArea()
Local lRet := .T.

DbSelectArea("IC6")
DbSetOrder(1)
If !DbSeek(xFilial("IC6")+M->IC9_CODQT)
	HELP("",1,"ICEA120_22")	// Questionario nao existe!
	lRet := .F.
EndIf
RestArea( aArea )
Return( lRet )		



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICEA110ICCºAutor  ³Cicero              º Data ³  04/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Trata a criação do Cabecalho da Resposta quando a midia forº±±
±±º          ³ igual a interface                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ICEA110ICC()
Local cComite
Local cNextNum := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CRIA AS CABECALHO DAS RESPOSTAS PERTINENTES CASO O TIPO DE MIDIA FOR INTERFACE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cComite := ICEA110COM()
QAA->(DbSetOrder(1))
ICC->(DbSetOrder(2))
	
DbSelectArea("IC2")
DbSetOrder(1)
If DbSeek(xFilial("IC2")+cComite) 
	while !EOF() .AND. IC2_COMITE == cComite
		If IC2->IC2_NIVEL == "4"
			QAA->(DbSeek(xFilial("QAA")+IC2->IC2_MAT))
			cNextNum := GETSXENUM("ICC","ICC_RESPPQ",,1)
			DbSelectArea("ICC")                                   
			DbSetOrder(1)
			While DbSeek(xFilial("ICC")+cNextNum) 
				ConfirmSX8()
				cNextNum := GETSXENUM("ICC","ICC_RESPPQ",,1)
			EndDo
			DbSelectArea("ICC")                                   
			DbSetOrder(2)
			If !DbSeek(xFilial("ICC")+IC5->IC5_CODPQ+QAA->QAA_MAT)
				RecLock("ICC",.T.)
				ICC->ICC_FILIAL   := xFilial("ICC")
				ICC->ICC_RESPPQ   := cNextNum
				ICC->ICC_CODPQ    := IC5->IC5_CODPQ
				ICC->ICC_MAT      := IC2->IC2_MAT
				ICC->ICC_DATINI   := MSDate()
				ICC->ICC_HORINI   := SubStr(Time(),1,5)
				ICC->ICC_FINALI   := "2"
				ICC->ICC_ENTIDA   := "IC2"
				MsUnLock()
				ConfirmSX8()
			EndIf
			DbSelectArea("IC2")
		EndIf
		DBSkip()
	Enddo
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICEA110COMºAutor  ³Cicero              º Data ³  04/22/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Requisita ao usuario que escolha o comite  que  avaliara a º±±
±±º          ³ pesquisa                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ICEA110COM(oDlg1)
Local cComiteT := CriaVar("IC1_COMITE",.F.)
Local oComite
Local oDlgComit 
Local lFecha := .F.

IC2->(DbSetOrder(1))

DEFINE MSDIALOG oDlgComit TITLE OemToAnsi(STR0029) FROM 150,000 TO 230,280 OF oDlg1 PIXEL 

@ 005,005 MSGET oComite VAR cComiteT SIZE 130,010 F3 "IC1" VALID IC2->(DbSeek(xFilial("IC2")+cComiteT)) OF oDlgComit PIXEL

DEFINE SBUTTON FROM 021,075 TYPE 1 ENABLE OF oDlgComit;
ACTION  (If(NaoVazio(cComiteT),(lFecha:=.T.,oDlgComit:End()),));

ACTIVATE MSDIALOG oDlgComit CENTERED VALID lFecha

Return cComiteT

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICEA110Pvw   ³ Autor ³ Cicero Cruz    	³ Data ³ 01/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe um Preview da questao.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEA110Pvw(ExpA1,ExpA2,ExpN3,ExpO4)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com perguntas e respostas por processo.      ³±±
±±³          ³ ExpA2 = Array com dados do processo                        ³±±
±±³          ³ ExpN3 = Numero do processo                                 ³±±
±±³          ³ ExpN4 = Opcao no browse.                                   ³±±
±±³          ³ ExpO5 = Objeto                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA110Pvw(aPergs,aProcesso,nPosProces,nOpcx,oMarkPro)

Local aArea := GetArea()
Local nX := 0
Local nI := 0
Local nC := 0
Local cCompl := ""
Local nOpcA  := 0

Local aCombo  := {}
Local aRadio  := {}
Local aMemo   := {}
Local aLimite := {} 
Local aLimCom := {} 
Local aCompl  := {}
Local aVarCompl := {}

Local aComboLin := {}
Local aCheckBox := {}
Local aRadioCol := {}
Local aResposta := {"01","01"}    //Codigo da Alternativa, Codigo da Coluna
Local aProcess:= {}

Local oCombo
Local oRadio
Local oMemo 
Local oLimite
Local oLimCom

Local oComboLin
Local oCheckBox
Local oRadioCol

Local cCombo := ""
Local nRadio := 1
Local nLimite := 150
Local nLimCom := 80

Local cMemo := Space(nLimite)

Local cComboLin := ""
Local cCheckBox := ""
Local nRadioCol := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas na Folder								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aTitulos := {}
Local aPaginas := {}
Local cCodQT := CriaVar("IC6_CODQT")

PRIVATE lChange := .F.
PRIVATE nQtdClick := 0 
Private oDlg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Array de Perguntas e Respostas...	    		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aPergs := {}
   
aHeadPergs := {"IC9_CODQST","IC9_TIPQST","IC9_TIPEXI","IC9_REPETE",;
	           "IC9_CODCOM","IC9_OBSERV","IC9_LIMCOM","IC9_LIMSEL",;
	           "IC9_LIMRES","IC9_PONTO","ICD_CODALT","ICD_CODCOL",;
	           "ICD_COMALT","ICD_CODISS","ICD_DISSER","RESPOK"}

nPergs := 0
aPergs := {}
aCheck := {}

nPergs++

AADD(aRadio,{"","",{},{}})	
AADD(aCombo,{"","",{},{}})
AADD(aCheckBox,{{},"",{}})
AADD(aComboLin,{"","",{},{}})
AADD(aRadioCol,{"","",{},{}})
AADD(aMemo,{"",""})              
AADD(aLimite,{"",0})
AADD(aLimCom,{"",0})		    

cMemoPerg := MSMM(IC9->IC9_CODCOM)
AADD(aPergs,{IC9->IC9_CODQST,IC9->IC9_TIPQST,IC9->IC9_TIPEXI,IC9->IC9_REPETE,cMemo,;
              IC9->IC9_CODCOM,IC9->IC9_OBSERV,IC9->IC9_LIMCOM,IC9->IC9_LIMSEL,IC9->IC9_LIMRES,;
   	          IC9->IC9_PONTO,{},{},"","      ","",IC9->IC9_SHWCOM,.F.})

aLinhas  := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,3)
aComple  := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,1)
aColunas := ICEA120GCol(IC9->IC9_CODQT,IC9->IC9_CODQST,1)
aHabil   := ICEA120GAlt(IC9->IC9_CODQT,IC9->IC9_CODQST,2)

lChange := .F. 
nRadio  := 0
nCombo  := 0
cCompl  := If(IC9->IC9_LIMCOM>0,Space(IC9->IC9_LIMCOM),"")
cMemo   := ""
	          
aVarCompl := {}
For nC := 1 To Len(aComple)
	AADD(aVarCompl,cCompl)
Next nC	
AADD(aCompl,{AClone(aComple),AClone(aVarCompl)})
		
If IC9->IC9_TIPQST == "1"
	If IC9->IC9_TIPEXI == "1" .AND. Len(aLinhas) > 0
	    aRadio[nPergs] := {oRadio,nRadio,AClone(aLinhas),AClone(aColunas),AClone(aResposta)}
	ElseIf IC9->IC9_TIPEXI == "2" .AND. Len(aLinhas) > 0    
	    aRadio[nPergs] := {oRadio,nRadio,AClone(aLinhas),AClone(aColunas),AClone(aResposta)}		    
	ElseIf IC9->IC9_TIPEXI == "3" .AND. Len(aLinhas) > 0
	    aCombo[nPergs] := {oCombo,cCombo,AClone(aLinhas),{},AClone(aResposta)}
	EndIf
EndIf
		
If IC9->IC9_TIPQST == "2"			    
	If IC9->IC9_TIPEXI == "1" .AND. Len(aLinhas) > 0
		aCheck := {{},{},{},{}}
		For nC := 1 To Len(aLinhas)
			AADD(aCheck[1],oCheckBox)					//Objeto
			AADD(aCheck[2],If(aHabil[nC]=="1",.T.,.F.))	//Variavel
			AADD(aCheck[3],"  ")						//Alternativa
			AADD(aCheck[4],"  ")						//Colunas
		Next nC							
	    aCheckBox[nPergs] := {AClone(aCheck[1]),AClone(aCheck[2]),AClone(aLinhas),{},AClone(aCheck[3]),AClone(aCheck[4])}
	ElseIf IC9->IC9_TIPEXI == "2" .AND. Len(aLinhas) > 0
		aMRadio := {{},{},{},{}}
		For nC := 1 To Len(aLinhas)
			AADD(aMRadio[1],oRadioCol)			//Objeto
			AADD(aMRadio[2],aHabil[nC])			//Variavel
			AADD(aMRadio[3],StrZero(nC,2))		//Alternativa
			AADD(aMRadio[4],"01")				//Colunas
		Next nC						
	    aRadioCol[nPergs] := {AClone(aMRadio[1]),AClone(aMRadio[2]),AClone(aLinhas),AClone(aColunas),AClone(aMRadio[3]),AClone(aMRadio[4])}
	ElseIf IC9->IC9_TIPEXI == "3" .AND. Len(aLinhas) > 0 .AND. Len(aColunas) > 0    
		aMCombo := {{},{},{},{}}
		For nC := 1 To Len(aLinhas)
			AADD(aMCombo[1],oComboLin)					//Objeto
			AADD(aMCombo[2],If(aHabil[nC]=="1",aLinhas[nC],""))	//Variavel
			AADD(aMCombo[3],StrZero(nC,2))				//Alternativa
			AADD(aMCombo[4],"01")						//Colunas
		Next nC							
 	    aComboLin[nPergs] := {AClone(aMCombo[1]),AClone(aMCombo[2]),AClone(aLinhas),AClone(aColunas),AClone(aMCombo[3]),AClone(aMCombo[4])}
	EndIf
EndIf
		
If IC9->IC9_TIPQST == "3" .OR. !Empty(IC9->IC9_OBSERV)
	aMemo[nPergs]   := {oMemo,cMemo}             
	aLimite[nPergs] := {oLimite,IC9->IC9_LIMRES}
	aLimCom[nPergs] := {oLimite,IC9->IC9_LIMCOM}
EndIf
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso não existe perguntas encerra Dialogo...				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aPergs) == 0
	Help(" ",1,"ICEA120_03")	//Nao ha questoes para o processo ou questinario.
	Return
EndIf	             	

AADD(aTitulos,STR0031)		//"Preview Questao"

nFolder := 1                          
nI      := 1
nOption := 1 
nUsado  := 0

DEFINE FONT oFont NAME "Arial" SIZE 10,12 BOLD

DEFINE MSDIALOG oDlg TITLE cCadastro+" - "+STR0030 FROM 80,80 TO 480,714 PIXEL

                                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do Folder											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder := TFolder():New(28,03,aTitulos,aPaginas,oDlg,,,,.T., .T.,310,110,)
For nX := 1 to Len(oFolder:aDialogs)
   	DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
Next nX
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza o Scrool na tela das nao-conformidades				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oScrollBox         := TScrollBox():New(oFolder:aDialogs[1],.1,.1, 114,309.9,.T.,.T.,.T.)
oFolder:bSetOption := {|nDlg|nFolder:=nDlg,oDlg:CommitControls(),FolderChange(nFolder),oFolder:SetFocus()}                                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar em IC9...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IC9->(DbSetOrder(1))
IC9->(DbSeek(xFilial("IC9")+cCodQT+aPergs[nI][1]))	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe descricao da pergunta. [Folder 1].                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,05 SAY aPergs[nI][1]+". "+aPergs[nI][5] OF oFolder:aDialogs[1];
			PIXEL SIZE 300,18 FONT oFont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o Tipo da Pergunta.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aPergs[nI][2] == "1" 		//IC9_TIPQST == "1" Unica Escolha 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica forma de exibiçao da pergunta.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ RadioBox para definir forma de exibicao da pergunta.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aPergs[nI][3] == "1"		//Exibicao Sequencial
			RadioBox(aPergs,nI,aRadio,oRadio,oFolder,aCompl,oDlg)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Get do Complemento da Resposta.                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If aPergs[nI][17] == "1"
				GetCompl(aPergs,nI,aRadio,oRadio,oFolder,aCompl,"1")	
			EndIf
		
	Else 	//Exibicao em Linha
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ComboBox para definir forma de exibicao da pergunta.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 17,005 	COMBOBOX oCombo VAR aCombo[nI][2] ITEMS aCombo[nI][3] SIZE 71, 50 ;
					OF oFolder:aDialogs[1] PIXEL ON CHANGE ComboOk(aCombo,nFolder) WHEN .T.									
	EndIf
			
   	If !Empty(aPergs[nI][7])	//Verifica se existe Observacao para a resposta.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime titulo do complemento. 									  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 52,005	SAY aPergs[nI][7] OF oFolder:aDialogs[1] PIXEL SIZE 80,09 FONT oFont
		@ 60,005	GET oMemo VAR aMemo[nI][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()
			oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
		
    	//@ 85,05 SAY STR0019	OF oFolder:aDialogs[1] PIXEL SIZE 45, 09 COLOR CLR_HBLUE	//"Limite Caracter:"
		//@ 81,45 MSGET aLimite[nI][1] VAR aLimite[nI][2] OF oFolder:aDialogs[1] PIXEL SIZE 20,09 WHEN .F.
   	EndIf
	ElseIf aPergs[nI][2] == "2" //IC9_TIPQST == "2" Multipla Escolha
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica forma de exibiçao da pergunta.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aPergs[nI][3] == "1"	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CheckBox (Exibicao Sequencial).                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MultiCheckBox(aPergs,nI,aCheckBox,oCheckBox,oFolder)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Get do Complemento da Resposta.                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			GetCompl(aPergs,nI,aCheckBox,oCheckBox,oFolder,aCompl,"2")
		
		ElseIf aPergs[nI][3] == "2" 							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ RadioBox (Exibicao em Colunas).                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MultiRadioBox(aPergs,nI,aRadioCol,oRadioCol,oFolder)
		Else 							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ComboBox (Exibicao em Linhas).                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MultiComboBox(aPergs,nI,aComboLin,oComboLin,oFolder)		
		EndIf
	ElseIf aPergs[nI][2] == "3" //IC9_TIPQST == "3" Dissertativa
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre caixa para digitacao da pergunta dissertativa.  			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 17,005	GET oMemo VAR aMemo[nI][2] MEMO SIZE 250,30 PIXEL OF oFolder:aDialogs[1];
				    VALID oMemo:Refresh()

		oMemo:brClicked := {||AllwaysTrue()}	
		oMemo:bLostFocus:= {||oMemo:Refresh(.T.)}	
			
	EndIf

	oFolder:lreadonly:=.T.		
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativando a Tela                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA := 1,;
		If(ICEA120ROK(aPergs,aCombo,aComboLin,aRadio,aRadioCol,aCheckBox,aMemo,;
		aLimite,aCompl,nI),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICEA110   ºAutor  ³Renata Cavalcante   º Data ³  08/24/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste do X3_PICTVAR DA TABELA ICA                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()

Local aArea 	:= GetArea()
Local cAlias 	:= "SX3"

DBSelectArea(cAlias)
DBSetOrder(2)
IF DBSeek("ICA_SALTO")
	RecLock(cAlias, .F.)	
	SX3->X3_PICTVAR := "@!"
	MsUnlock()		
Endif

IF DBSeek("ICA_CANCQT")
		RecLock(cAlias, .F.)	
		SX3->X3_PICTVAR := "@!"
		MsUnlock()		
Endif

If dbSeek("IC9_CODQT")
	RecLock(cAlias, .F.)	
	SX3->X3_VALID := 'ExistCpo("IC6",M->IC9_CODQT,3)'
	MsUnlock()		
Endif
                  
RestArea(aArea)

Return NIL
