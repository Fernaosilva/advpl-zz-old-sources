#INCLUDE "ACAA960.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA960  ³ Autor ³ Marco Aurelio         ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento de Gabarito;                                 ³±±
±±³          ³                  Gabarito X Questoes						  ³±±
±±³          ³                  Gabarito X Questoes X Respostas           ³±±
±±³          ³                                                            ³±±
±±³          ³ Esta rotina permite o cadastramento dos Gabaritos para,    ³±±
±±³          ³ cada fase do processo seletivo, com isso o sistema pode    ³±±
±±³          ³ realizar o processo de selecao dos alunos. Esses gabaritos ³±±
±±³          ³ podem ser utilizados para qualquer tipo de avaliacao que a ³±±
±±³          ³ entidade realiza(Processo Seletivo, Provas, etc..)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Robson Alves³02/03/05³      ³  Melhorias no Cadastro.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA960()
Local aStruct  := {} // Array auxiliar para criacao de arquivos temporarios


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//³ 5. Verifica se a Senha tem acesso a esse tipo de transa‡Æo   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina 	:= 	{ 	{ STR0001, "AxPesqui"  , 0, 1},;	//"Pesquisar"
						  	{ STR0002, "ACA960Mnt" , 0, 2},;	//"Visualizar"
					  	  	{ STR0003, "ACA960Mnt" , 0, 3},;	//"Incluir"
					  	  	{ STR0004, "ACA960Mnt" , 0, 4},;	//"Alterar"
					  	  	{ STR0005, "ACA960Mnt" , 0, 5},;	//"Excluir"
							{ "Duplicar", "ACA960Dup" , 0, 6} }	//"Duplicar"
					  	  	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro   := STR0006	//"Cadastro de Gabaritos"
Private cArqJAM     := ""  		// Nome do arquivo temporario referente ao cadastro de Questoes
Private cArqJAN     := "" 		// Nome do arquivo temporario referente ao cadastro de Respostas
Private lPai        := .f.		// Define-se nivel referente ao Gabarito(Pai) ja foi criado
Private oBt960Adi                               // Objeto Botao Adiciona
Private oBt960Edi                               // Objeto Botao Edita
Private oBt960Exc                               // Objeto Botao Exclui
Private oTree   				// Objeto TREE


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria arquivo temporario para o cadastro de Questoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JEA") // Gabarito X Respostas      
DbSetOrder(3)

aStruct := dbStruct()

Aadd(aStruct, {"EXCLUIR","C",1,0})
Aadd(aStruct, {"CARGO"  ,"C",1,0})

cArqJEA  := CriaTrab(aStruct)
cIndJEA1 := CriaTrab(Nil, .F.)

dbUseArea(.T.,, cArqJEA, "TMPJEA", .F., .F. )
IndRegua("TMPJEA",cIndJEA1,"JEA_CODGAB+JEA_CODQUE",,,STR0007)  //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndJEA1 + OrdBagExt())

dbSelectArea("JE9") // Gabaritos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"JE9")

DbSelectArea("TMPJEA")
DbCloseArea()

FErase(cArqJEA+GetDBExtension())
FErase(cIndJEA1+OrdBagExt())

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA960Mnt  ³ Autor ³ Marco Aurelio        ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Manutencao de Gabaritos.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA960Mnt(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA960                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA960Mnt(cAlias,nReg,nOpc)
Local nSaveSX8  := GetSX8Len()
Local cCodigo   := GetSxeNum("JAL","JAL_CODIGO")	// Pega proxima sequencia do Codigo de Gabarito
Local lIncOK    := .F.								// Determina houve confirmacao de alguma inclusao efetuada quando .t.
Local lExcOK   := .F.				// Determina saida da janela de exclusao quando .t.
Local cA960Desc := Criavar("JAL->JAL_DESC")             // Incializa campo descricao conforme X3 
Local oDlg                                   		// Objeto janela de dados
Local oDesc   	                         			// Objeto Descricao do Gabarito
Local nOpca     := 0

Local aObjects	    := {}
Local aPosObj	    := {}
Local aInfo		    := {}
Local aSize		    := {}
Local lOk          := .T.
Private aTELA[0][0],aGETS[0]

lPai := .f.

RegToMemory( "JE9", nOpc == 3 )

If nOpc == 4 .OR. nOpc == 5
	if !SoftLock("JE9") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif	
Endif

//-- Exclusao de Gabarito Simulado.
If nOpc == 5 .And. M->JE9_TIPGAB == StrZero( 1, Len( JE9->JE9_TIPGAB ) )
	JEC->( dbSetOrder( 3 ) )
	If JEC->( MsSeek( xFilial("JEC") + M->JE9_CODGAB ) )
		MsgStop( "Já existem provas cadastradas para este gabarito." )
		lOk := .F.
	EndIf
EndIf

If lOk
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 50, .T., .T. } )
	AAdd( aObjects, { 100, 100, .T., .T.} )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)
	
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] OF oMainWnd PIXEL
		oEnchoice:= MsMGet():New("JE9", nReg, nOpc,,,,,aPosObj[1],,3,,,,,,.T. )
		DEFINE DBTREE oTree FROM aPosObj[2,1],aPosObj[2,2] TO aPosObj[2,3]-10,aPosObj[2,4] OF oDlg CARGO
		
		If nOpc == 3
			A960LimpaTmp()
		EndIf
	
	   If nOpc == 3 .Or. nOpc == 4
		   //-- Botao Adicionar.
		   DEFINE SBUTTON oBt960Adi FROM aPosObj[2,3]-5, aPosObj[2,4] - 139 TYPE 4 ENABLE OF oDlg ACTION A960Adiciona(M->JE9_CODGAB,M->JE9_DESGAB)
		   oBt960Adi:lReadOnly := .t.
		EndIf
	
	   If nOpc == 2
	  	   //-- Botao Edicao
		   DEFINE SBUTTON oBt960Edi FROM aPosObj[2,3]-5, aPosObj[2,4] - Iif( nOpc == 2, 55, Iif( nOpc == 5, 83, 111 ) ) TYPE 15 ENABLE OF oDlg ACTION A960Editar(M->JE9_CODGAB,M->JE9_DESGAB,nOpc)
		Else
		   //-- Botao Edicao
		   DEFINE SBUTTON oBt960Edi FROM aPosObj[2,3]-5, aPosObj[2,4] - Iif( nOpc == 2, 55, Iif( nOpc == 5, 83, 111 ) ) TYPE 11 ENABLE OF oDlg ACTION A960Editar(M->JE9_CODGAB,M->JE9_DESGAB,nOpc)
		EndIf
	
	   If nOpc == 3 .Or. nOpc == 4
		   oBt960Edi:lReadOnly := .t.
		EndIf
		
		If nOpc == 3 .Or. nOpc == 4
		   //-- Botao Exclusao
		   DEFINE SBUTTON oBt960Exc FROM aPosObj[2,3]-5, aPosObj[2,4] - 83 TYPE 3 ENABLE OF oDlg ACTION A960Editar(M->JE9_CODGAB,M->JE9_DESGAB,5,.T.)
		   oBt960Exc:lReadOnly := .t.
		EndIf
	
		If nOpc == 5
			//-- Botao Confirmacao
			DEFINE SBUTTON FROM aPosObj[2,3]-5, aPosObj[2,4] - 55 TYPE 1 ENABLE OF oDlg ACTION ( Iif(A960VerExc(nOpc,@lExcOK,cCodigo), (A960AtuDados(nOpc,M->JE9_CODGAB,M->JE9_DESGAB),oDlg:End()),))
	  	Else
			If nOpc <> 2
				//-- Botao Confirmacao
				DEFINE SBUTTON FROM	aPosObj[2,3]-5, aPosObj[2,4] - 55 TYPE 1 ENABLE OF oDlg ACTION Iif( Obrigatorio(aGets,aTela), A960Confirma(M->JE9_DESGAB,oDlg,nOpc,M->JE9_CODGAB,@nOpca,nSaveSX8), )
			EndIF
		EndIf
	
		If nOpc == 2 .Or. nOpc == 5
			//-- Botao - Cancelamento
			DEFINE SBUTTON FROM aPosObj[2,3]-5, aPosObj[2,4] - 27 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()
		Else
			//-- Botao - Cancelamento
			DEFINE SBUTTON FROM	aPosObj[2,3]-5, aPosObj[2,4] - 27 TYPE 2 ENABLE OF oDlg ACTION If(Empty(M->JE9_DESGAB) .or. A960VerCan(lIncOK),oDlg:End(),)
		EndIf
	
	If nOpc == 3
		ACTIVATE MSDIALOG oDlg CENTERED
	Else
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT Processa({|lEnd| A960MontaTree(M->JE9_DESGAB,M->JE9_CODGAB,nOpc)},STR0010,STR0011,.F.)  //"Aguarde"###"Montando Estrutura do Relacionamento"
	EndIf
	
	If nOpca == 0
		If ( __lSX8 )
			RollBackSX8()
		EndIf
		If nOpc == 4 .OR. nOpc == 5
			JE9->(MsUnlock())
		Endif
			
	EndIf
	
	If nOpc == 3
		MbrChgLoop()
	EndIf
	
	
EndIf

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960Adiciona³ Autor ³ Marco Aurelio             ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de inclusao de Questoes ou Respostas dependendendo de onde³±±
±±³          ³ estiver posicionado o prompt. Caso estiver sobre o item Pai      ³±±
±±³          ³ trata-se da inclusao de Questoes, caso contrario serao incluidas ³±±
±±³          ³ Respostas para a Questao em que estiver posicionado. 			     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A960Adiciona(cCodigo,cA960Desc)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodigo   = Codigo do Gabarito                                 	  ³±±
±±³          ³cA960Desc = Descricao do Gabarito                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A960Adiciona(cCodigo,cA960Desc)
Local oDlgEncho      	// DIALOG referente a Enchoice()
Local aAltera   := {}	// Campos exibidos na Enchoice()
Local lQuest    := .F.	// Define tipo de inclusao ( Questoes ou Respostas )
Local nOpcA     := 0	   // Conteudo de retorno da Enchoice()
Local cAlias    := ""	// Alias para edicao ( Questoes ou Respostas )
Local cTitulo   := "" 	// Titulo da janela
Local cCargo    := ""	// Chave atribuida como CARGO de cada nivel
Local nNivel    := ""	// Determina o nivel para insercao de itens
Local lExec     := .t. // Determina se Enchoice() pode ser executada quando Resposta
Local cPrompt   := .f. // Descricao exibida como titulo da TREE
Local cCurVig   := M->JE9_CURVIG
Local cPerlet   := M->JE9_PERLET
cAlias := "JEA"
INCLUI := .T. // Forca tratamento de inclusao mesmo quando alteracao

dbSelectArea(cAlias)
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias)
 
aAltera := {"JEA_CODQUE","JEA_CODDIS","JEA_QUEST","JEA_TIPO","JEA_PONTOS","JEA_PESO","JEA_RESPOS","JEA_ANULA"}
cTitulo := STR0012 //"Cadastro de Questoes"
M->JEA_CODGAB := cCodigo
M->JEA_CURVIG := cCurVig
M->JEA_PERLET := cPerlet

If lExec
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTELA[0][0],aGETS[0]
	
	DEFINE MSDIALOG oDlgEncho TITLE cTitulo FROM 9,0 TO TranslateBottom(.F.,28),80 OF oMainWnd
	
	aPosEnch := {,,(oDlgEncho:nClientHeight - 4)/2,}  // ocupa todo o  espaco da janela
	
	EnChoice(cAlias,Recno(),3,,,,, aPosEnch, aAltera, , , , , , ,.T. )
	
	ACTIVATE MSDIALOG oDlgEncho ON INIT EnchoiceBar(oDlgEncho,{|| nOpca := 1,If(Obrigatorio(aGets,aTela) .And. A960TudOk( 3 ),oDlgEncho:End(),(nOpca:=0,.f.))},{|| nOpca := 0,oDlgEncho:End()})
	
	If nOpcA == 1
		cCargo  :=  M->JEA_CODGAB+M->JEA_CODQUE+"Q"
		cPrompt :=  "QUESTAO - "+M->JEA_CODQUE
		nNivel  := Iif(Right(AllTrim(oTree:GetCargo()),1) # "Q",2,1)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera arquivo temporario de Questoes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("TMPJEA")
			
		RecLock("TMPJEA",.T.)	
		TMPJEA->JEA_CODGAB := M->JEA_CODGAB
		TMPJEA->JEA_CODQUE := M->JEA_CODQUE
		TMPJEA->JEA_CODDIS := M->JEA_CODDIS
		TMPJEA->JEA_TIPO   := M->JEA_TIPO
		TMPJEA->JEA_PONTOS := M->JEA_PONTOS
		TMPJEA->JEA_PESO   := M->JEA_PESO
		TMPJEA->JEA_RESPOS := M->JEA_RESPOS
		TMPJEA->JEA_ANULA  := M->JEA_ANULA
		TMPJEA->CARGO      := SubStr(cCargo, 1, 1)

		MsUnLock()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza campo MEMO do arquivo de Questoes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSMM(TMPJEA->JEA_MEMO1,,,M->JEA_QUEST,1,,,"TMPJEA","JEA_MEMO1")
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona Questao como item da TREE ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oTree:AddItem( cPrompt			,;	// Label a ser exibido em cada nivel
		 				cCargo		 	,; // Chave de representacao deste nivel
		 				"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
		 				"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta aberta
		 				nNivel)    				// Nivel da TREE para adicao de itens
		DBENDTREE oTree 
	EndIf
	
	If oTree:nTotal > 1
   	oBt960Edi:lReadOnly := .f.  
      oBt960Exc:lReadOnly := .f.  
	EndIf	
			
EndIf

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960Editar   ³ Autor ³ Marco Aurelio      ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria tela de Enchoice para edicao de dados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A9600Editar()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A960Editar(cCodigo,cA960Desc,nOpc, lExclui)
Local oDlgEncho         // DIALOG referente a Enchoice()
Local lQuest    := .F.	// Define tipo de inclusao ( Questoes ou Respostas )
Local cAliasTMP := ""	// Alias do arquivo temporario ( Questao ou Resposta )
Local aAltera   := {}	// Campos exibidos na Enchoice()
Local nOpcA     := 0	// Conteudo de retorno da Enchoice()
Local nInd	    := 0	// Indexador de laco For/Next
Local cTitulo   := "" 	// Titulo da janela
Local cKey      := "" 	// Chave para posicionamento do arquivo temporario ( Questao ou Resposta )
Local cAlias    := ""	// Alias usado para geracao de variaveis de memoria a partir do  SX3( Questao ou Resposta )
Local lFound    := .F.
Default lExclui := .F.

cAliasTMP := "TMPJEA"
cAlias    := "JEA"
cKey      := AllTrim(oTree:GetCargo())

If (nOpc # 5) .or. (nOpc == 5 .and. A960VerExc() )
	If ( Empty(Right(AllTrim(oTree:GetCargo()),1)) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³O prompt esta no item Pai³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Help( " ", 1, Iif(nOpc==5,"ACAA960_01","ACAA960_02"))
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona arquivo temporario de Questoes ou Respostas ³
		//³conforme item selecionado na TREE                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea(cAliasTMP) 
		dbSetOrder(1)
		
		MsSeek(cKey) 			
		While !Eof() .And. TMPJEA->JEA_CODGAB + TMPJEA->JEA_CODQUE == Left( cKey, Len( cKey ) - 1 )
			If TMPJEA->EXCLUIR <> "S" 
				lFound := .T.
				Exit
			EndIf
			TMPJEA->( dbSkip() )
		EndDo
		
		If lFound
			ALTERA := .T. // Forca tramento de alteracao mesmo quando alteracao
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama rotina para geracao de variaveis de memoria  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ACAMemory(cAlias)
		 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso exista respostas do gabarito na opcao de Candidatos x Respostas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAP->( dbSetOrder( 4 ) )
			//If JAP->( dbSeek( xFilial( "JAP" ) + TMPJAM->JAM_CODGAB ) )
			If JAP->( dbSeek( xFilial( "JAP" ) + TMPJEA->JEA_CODGAB ) )
				aAltera := {"JEA_QUEST","JEA_TIPO","JEA_PESO"}
			Else
				aAltera := {"JEA_QUEST","JEA_PONTOS","JEA_TIPO","JEA_PESO","JEA_RESPOS","JEA_ANULA"}
			EndIf	

			cKey := TMPJEA->JEA_CODGAB+TMPJEA->JEA_CODQUE
			cTitulo := STR0012 //"Cadastro de Questoes"
				
			M->JEA_CODGAB := cCodigo
			M->JEA_CODQUE := TMPJEA->JEA_CODQUE
			M->JEA_CODDIS := TMPJEA->JEA_CODDIS
			M->JEA_DESDIS := Posicione("JAE",1,XFILIAL("JAE")+M->JEA_CODDIS,"JAE_DESC")
			M->JEA_QUEST  := MSMM(TMPJEA->JEA_MEMO1)
			M->JEA_TIPO   := TMPJEA->JEA_TIPO
			M->JEA_PONTOS := TMPJEA->JEA_PONTOS
			M->JEA_PESO   := TMPJEA->JEA_PESO
			M->JEA_RESPOS := TMPJEA->JEA_RESPOS
			M->JEA_ANULA  := TMPJEA->JEA_ANULA
			M->EXCLUIR    := Iif(lExclui,"S","N")
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a entrada de dados do arquivo                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Private aTELA[0][0],aGETS[0]
		
		DEFINE MSDIALOG oDlgEncho TITLE cTitulo FROM 9,0 TO TranslateBottom(.F.,28),80 OF oMainWnd
		
		aPosEnch := {,,(oDlgEncho:nClientHeight - 4)/2,}  // ocupa todo o  espaço da janela
		
		EnChoice(cAlias,Recno(),nOpc,,,,, aPosEnch, aAltera, , , , , , ,.T. )
		
		ACTIVATE MSDIALOG oDlgEncho ON INIT EnchoiceBar(oDlgEncho,{|| nOpca := 1,If(Obrigatorio(aGets,aTela) .And. A960TudOk( nOpc ),oDlgEncho:End(),(nOpca:=0,.f.))},{|| nOpca := 0,oDlgEncho:End()})
		
		If nOpcA == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza arquivo temporario de Questoes/Respostas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea(cAliasTMP) // Arquivo temporario de Questoes ou Respostas
			dbSetOrder(1)
		
			lFound := .F.

			MsSeek(cKey) 			
			While !Eof() .And. TMPJEA->JEA_CODGAB + TMPJEA->JEA_CODQUE == cKey
				If TMPJEA->EXCLUIR <> "S"
					lFound := .T.
					Exit
				EndIf
				TMPJEA->( dbSkip() )
			EndDo

			If lFound
				RecLock(cAliasTMP,.F.)	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza campos do arquivo com variavel de memoria correspondente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nInd := 1 To (Fcount()-1)
					FieldPut(nInd,&("M->"+(Field(nInd))))
				Next nInd
			
				MsUnLock()
				
				If ( nOpc # 5 )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza campo MEMO do arquivo temporario de Questoes ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MSMM(TMPJEA->JEA_MEMO1,,,M->JEA_QUEST,1,,,"TMPJEA","JEA_MEMO1")
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Quando for exclusao de Questao deverao ser excluidas todas as Respostas  ³
					//³ relacionadas a esta			    									     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("TMPJEA") // Arquivo temporario de Respostas
						
					If MsSeek(cKey) .And. lExclui
					  While !Eof() .And. TMPJEA->JEA_CODGAB+TMPJEA->JEA_CODQUE == cKey
							RecLock("TMPJEA",.F.)	
							TMPJEA->EXCLUIR := "S"
		
                    	dbSkip()
						Enddo
		
					EndIf
				EndIf
			EndIf
			
			If M->EXCLUIR == "S"
				oTree:DelItem()
			EndIf	
		EndIf
			
		If oTree:nTotal <= 1
         oBt960Edi:lReadOnly := .t.  
         oBt960Exc:lReadOnly := .t.  
		EndIf	
		
		oTree:Refresh()
		oTree:SetFocus()
	EndIf
EndIf
	
Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960VerResp ³ Autor ³ Marco Aurelio       ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida entrada de Codigo da Resposta                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A960VerResp()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A960VerResp()
Local lRet     := .f. // Conteudo de rtorno desta rotina
Local lFindJAN := .f. // Determina se foi encontrada Resposta no arquivo principal
Local lFindTMP := .f. // Determina se foi encontrada Resposta no arquivo temporario                          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no cadastro de Respostas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAN")
dbSetOrder(1)

lFindJAN := dbSeek(xFilial("JAN")+M->JAN_CODGAB+M->JAN_CODQUE+M->JAN_CODRES)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no arquivo temporario de Respostas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TMPJAN")

lFindTMP := dbSeek(M->JAN_CODGAB+M->JAN_CODQUE+M->JAN_CODRES) 

If !lFindJAN .or. ( lFindJAN .and. lFindTMP )
	lRet := .t.                           
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o codigo ja existe no arquivo temporario de Respostas e ³
	//³se nao esta como excluido, nao permitindo duplicidade neste caso    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TMPJAN")
	
	If (lFindTMP) .and. (TMPJAN->EXCLUIR#"S")
	   lRet := .f.
	EndIf    
EndIf

If !lRet
	Help( " ", 1, "ACAA960_03" )
EndIf

Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960VerQues ³ Autor ³ Marco Aurelio       ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida entrada de Codigo do Questao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A960VerQues()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A960VerQues()
Local lRet     := .f.	// Conteudo de retorno desta rotina
Local lFindJAM := .f.	// Determina se foi encontrado Questao no arquivo principal
Local lFindTMP := .f.  // Determina se foi encontrado Questao no arquivo temporario                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no cadastro de Questao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAM")
dbSetOrder(1)

lFindJAM := dbSeek(xFilial("JAM")+M->JAM_CODGAB+M->JAM_CODQUE)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no arquivo temporario de Questao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TMPJAM")

lFindTMP := dbSeek(+M->JAM_CODGAB+M->JAM_CODQUE) 

If !lFindJAM .or. ( lFindJAM .and. lFindTMP )
	lRet := .t.                           
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o codigo ja existe no arquivo temporario de Questao e se esta como excluido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TMPJAM")
	
	If (lFindTMP) .and. (TMPJAM->EXCLUIR#"S")
	   lRet := .f.
	EndIf    
EndIf

If !lRet
        Help( " ", 1, "ACAA960_04" )
EndIf

Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960GeraPai ³ Autor ³ Marco Aurelio       ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria nivel pai na estrutura TREEE						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A960GeraPai(cCodigo,cA960Desc,lValid)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodigo  = Codigo do Gabarito                               ³±±
±±³          ³cA960Desc= Descricao do Gabarito                            ³±±
±±³          ³lValid   = Determina se a funcao esta sendo chamada do VALID³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A960GeraPai(cCodigo,cA960Desc,lValid)
Local aAreaAnt := GetArea()	// Guarda ambiente anterior
Local lRet     := .F.			// BitMap pasta aberta


oTree:TreeSeek(Space(30))
If !Empty(cA960Desc) 
	If !lPai .and. (INCLUI .or. !lValid)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona nivel pai da TREE - Unico³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      DBADDTREE oTree PROMPT cA960Desc RESOURCE "FOLDER5","FOLDER6" CARGO Space(30)
		DBENDTREE oTree                   
		lPai := .T.
		If INCLUI
         oBt960Adi:lReadOnly := .f.  
		EndIf   	
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Forca atualizacao do Prompt considerando possivel alteracao no campo Descricao do Local³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      oTree:ChangePrompt(cA960Desc) 
	EndIf
	lRet := .T.
EndIf
RestArea(aAreaAnt)

Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960MontaTree³ Autor ³ Marco Aurelio      ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Montagem da Tree para Visualizacao, Alteracao e Exclusao   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A9600MontaTree()                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A960MontaTree(cA960Desc,cCodigo,nOpc, lDuplic, cNewCod)
Local aAreaAnt := GetArea()	// Guarda ambiente anterior
Local cCargo   := Space(30)	// Chave atribuida como CARGO de cada nivel
Local cKeyJAN  := ""			// Chave de pesquisa do arquivo de Respostas
Local cPrompt  := .f. 			// Descricao exibida como titulo da TREE
Local nInd     := 0
Default lDuplic:= .F.
Default cNewCod:= ""

lPai := .f.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera nivel referente ao Gabarito(Pai)        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A960GeraPai(cCodigo,cA960Desc,.f.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para limpeza dos arquivos temporarios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A960LimpaTmp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo de Questoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("JEA") // Cadastro de Gabarito X Questoes
DbSetOrder(3)       // Ordem: Gabarito + Questao
DbSeek(xFilial("JEA")+cCodigo)

ProcRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Loop para selecionar todas as Questoes referentes ao Gabarito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ( !Eof()) .And. (JEA->JEA_FILIAL+JEA->JEA_CODGAB == xFilial("JEA")+cCodigo)

	IncProc() // Incrementa regua de processamento

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona TREE no nivel do item pai ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(oTree:cArqTree)
	dbSetOrder(4) // Ordem: Cargo

	oTree:TreeSeek(Space(30)) 
	
	If lDuplic
		cCargo  :=  cNewCod+JEA->JEA_CODQUE+"Q"
		cKeyJAN :=  cNewCod+JEA->JEA_CODQUE
	Else
		cCargo  :=  JEA->JEA_CODGAB+JEA->JEA_CODQUE+"Q"
		cKeyJAN :=  JEA->JEA_CODGAB+JEA->JEA_CODQUE
	EndIf
	cPrompt :=  "QUESTAO - "+JEA->JEA_CODQUE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona cada Questao como item da TREE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTree:AddItem( cPrompt			,;	// Label a ser exibido em cada nivel
	 				cCargo		 	,; // Chave de representacao deste nivel
	 				"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
	 				"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta aberta
	 				2)    				// Nivel da TREE para adicao de itens
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona TREE no nivel do item predo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(oTree:cArqTree)
	dbSetOrder(4) // Ordem: Cargo

	oTree:TreeSeek(cCargo)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera arquivo temporario de Questoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//DbSelectArea("TMPJAM") 	// Arquivo temporario de Questoes
	DbSelectArea("TMPJEA") 	// Arquivo temporario de Questoes

	RecLock("TMPJEA",.T.)	

	For nInd := 1 To Fcount()
		If AllTrim(Field(nInd))=="EXCLUIR"
			FieldPut(nInd,Iif(nOpc==5,"S"," "))
      ElseIf AllTrim(Field(nInd))=="CARGO"
			FieldPut(nInd,cCargo)
      Else
      	If lDuplic .And. AllTrim( Field(nInd) ) == "JEA_CODGAB
      		FieldPut(nInd, cNewCod)
      	Else
	      	FieldPut(nInd,JEA->(FieldGet(nInd)))
	      EndIf
		EndIf
	Next nInd

	MsUnLock()

	DbSelectArea("JEA")
	DbSkip()
EndDo
  
If (nOpc == 3) .or. (nOpc == 4)
	If oTree:nTotal == 1
   	oBt960Adi:lReadOnly := .f.  
	ElseIf oTree:nTotal > 1	
      oBt960Adi:lReadOnly := .f.  
      oBt960Edi:lReadOnly := .f.  
      oBt960Exc:lReadOnly := .f.  
	EndIf	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona TREE no nivel do item pai ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(oTree:cArqTree)
dbSetOrder(4) // Ordem: Cargo

oTree:TreeSeek(Space(30)) 

RestArea(aAreaAnt)

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960Confirma ³ Autor ³ Marco Aurelio      ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia se a operacao pode ser confirmada                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A960Confirma(oDlg,nOpcx)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oDlg  = Nome do objeto da Dialog principal                  ³±±
±±³          ³nOpcx = Valor retornado para Dialog                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A960Confirma(cA960Desc,oDlg,nOpc,cCodigo,nOpca,nSaveSX8)
Local lOk        := .T.
Local nPontos    := 0
DEFAULT nOpca    := 0

//-- Gabarito Simulado.
If M->JE9_TIPGAB == StrZero( 1, Len( JE9->JE9_TIPGAB ) ) .And.;
	Empty( M->JE9_CURPAD )
	
	MsgStop( "Informe o código do Curso Padrão." )
	lOk := .F.
EndIf

TMPJEA->( dbGoTop() )
While TMPJEA->( ! Eof() )
	If TMPJEA->EXCLUIR <> "S"
		nPontos += TMPJEA->JEA_PONTOS * TMPJEA->JEA_PESO
	EndIf

	TMPJEA->( dbSkip() )
EndDo

If M->JE9_PONGER <> nPontos
	MsgStop( "Divergências na pontuação do gabarito. A pontuação geral é: " + Transform( M->JE9_PONGER, PesqPict( "JE9", "JE9_PONGER" ) ) +;
	         " enquanto a soma da pontuação de todas as questões é: " + Transform( nPontos, PesqPict( "JEA", "JEA_PONTOS" ) ) )
	lOk := .F.
EndIf

If Empty(cA960Desc)          
	Help(' ',1,'ACAA960_05')
Else
	If lOk
		nOpca := 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama rotina para atualizacao dos dados  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      A960AtuDados(nOpc,cCodigo,cA960Desc,nSaveSX8)
		oDlg:End()	
	EndIf
EndIf

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960AtuDados ³ Autor ³ Marco Aurelio         ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza dados das tabelas de Gabaritos, Questoes e Respostas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A9600AtuDados(nOpc,cCodigo)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpc      = Numero da opcao(1=Inclusao,2=Alteracao,3=Exclusao) ³±±
±±³          ³cCodigo   = Codigo do Gabarito                                 ³±±
±±³          ³cA960Desc = Descricao do Gabarito                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A960AtuDados(nOpc,cCodigo,cA960Desc,nSaveSX8)
Local aAreaAnt := GetArea() // Guarda ambiente anterior
Local cKey     := ""		// Chave para refente 
Local nInd     := 0			// Indexador de laco For/Next
Local aDel     := {}		// Array contendo os registros que serão deletados
Local lSeek    := .F.		// Retorno do Seek nas tabelas, Utilizado no RecLock para tratar Inclusão/Alteracao
Local nLen     := 0			// Quantidade de linhas no array aDel
Local nA       := 0

JE9->( dbSetOrder(1) )
JEA->( dbSetOrder(2) )

Begin Transaction 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona arquivo de Gabarito para atualizacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JE9->( dbSeek(xFilial("JE9")+cCodigo) )
		If nOpc == 5
			RecLock("JE9", .F.)
			dbDelete()
			MsUnLock()
		Else
			JE9->( RecLock("JE9", .F.) )
			For nA := 1 TO JE9->( FCount() )
				If "FILIAL"$JE9->( Field(nA) )
					JE9->( FieldPut(nA,xFilial('JE9')) )
				Else
					cCampo :=  JE9->( FieldName(nA) )
					JE9->( FieldPut(nA,M->&(cCampo)) )
				EndIf
			Next nA
			JE9->( MsUnLock("JE9") )
		Endif
	Else
		RecLock( "JE9", .T.)
		For nA := 1 TO FCount()
			If "FILIAL"$Field(nA)
				FieldPut(nA,xFilial('JE9'))
			Else
				cCampo :=  FieldName(nA)
				If TYPE("M->"+cCampo) <> "U"
					FieldPut(nA,M->&(cCampo))
				EnDIf
			EndIf
		Next nA
		JE9->( MsUnLock("JE9") )
		
		If ( __lSX8 )
			ConfirmSX8()
		EndIf
		/*
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
		*/
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona arquivo temporario de Questoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TMPJEA->( dbGoTop() )
	While TMPJEA->( ! Eof() )
//		lSeek := JEA->( dbSeek(xFilial("JEA")+TMPJEA->JEA_CODGAB+TMPJEA->JEA_CODDIS+TMPJEA->JEA_CODQUE) )
		lSeek := JEA->( dbSeek(xFilial("JEA")+TMPJEA->JEA_CODGAB+TMPJEA->JEA_CODDIS+TMPJEA->JEA_CODQUE) )
		If TMPJEA->EXCLUIR == "S"
			If lSeek
				RecLock("JEA", .F.)
				dbDelete()
				MsUnLock()
			EndIf
		Else 
			dbSelectArea("JEA")
			RecLock("JEA", !lSeek )
			For nA := 1 To Fcount()
				If "FILIAL"$Field(nA)
					FieldPut(nA,xFilial('JEA'))
				Else
					cCampo :=  FieldName(nA)
					FieldPut(nA,TMPJEA->&(cCampo))
				EndIf
			Next nA
			MsUnLock("JEA")
			
		   //-- Grava Observacao da Viagem        
			If Type( "M->JEA_QUEST" ) <> "U"
				MSMM(JEA->JEA_MEMO1,,,M->JEA_QUEST,1,,,"JEA","JEA_MEMO1")
		   EndIf              
		Endif
		TMPJEA->( dbSkip() )
	End
End Transaction

RestArea(aAreaAnt)

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960LimpaTmp ³ Autor ³ Marco Aurelio      ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpa os arquivos temporarios                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A960LimpaTmp()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A960LimpaTmp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa arquivotemporario de Questoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TMPJEA") 
__DbZap()

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960VerExc   ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica possibilidade de exclusao de um Local considerando³±±
±±³          ³ amarracao com outros arquivos                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A960VerExc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpc   = Numero correspondente a opcao da MBrowe            ³±±
±±³          ³lExcOK = Referencia de retorno para rotina origem de chamada³±±
±±³          ³cCodigo= Codigo do gabarito.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A960VerExc(nOpc,lExcOK, cCodigo)
Local nLen	  := 0			// Tamanho dos campos para montar a chave
Local cKeyGab := Space(21) // Chave para pesquisa de Gabarito no arquivo JAP-Candidatos X Respostas
Local lRet    := .T.		// Conteudo de retorno
Local cTipo   := "" 		// Tipo de manutencao, Gabarito, Questao ou Resposta
Local cMens   := "" 		// Mensagem de alerta 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a chave para pesquisa em Candidatos X Respostas |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipo := Right(AllTrim(oTree:GetCargo()),1)

If nOpc # 5
	If Empty( cTipo )		// Primeiro Nivel - Gabarito
		cKeyGab	:= ""
		lRet 	:= .F.
		// O prompt esta no item Pai
      Help( " ", 1, "ACAA960_01" )
	ElseIf cTipo == "Q"		// Segundo Nivel - Questao
		nLen	:= TamSX3("JAP_CODGAB")[1] + TamSX3("JAP_CODQUE")[1]
		cKeyGab := xFilial( "JAP" ) + SubStr( AllTrim(oTree:GetCargo()), 1, nLen )
	ElseIf cTipo == "R"		// Terceiro Nivel - Resposta
		nLen	:= TamSX3("JAP_CODGAB")[1] + TamSX3("JAP_CODQUE")[1] + TamSX3("JAP_CODRES")[1]
		cKeyGab := xFilial( "JAP" ) + SubStr( AllTrim(oTree:GetCargo()), 1, nLen )
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se excolheu a opcao de exclusao na mBrowse passa soh  |
//³ codigo do gabarito pois nao importa qual eh a questao |
//³ ou resposta.                                          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else
	If ! Empty( cTipo )
		nLen	:= TamSX3("JAP_CODGAB")[1] 
		cKeyGab := xFilial( "JAP" ) + SubStr( AllTrim(oTree:GetCargo()), 1, nLen )
	Else
		cKeyGab := xFilial( "JAP" ) + cCodigo
	EndIf		
EndIf	
	
If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o item selecionado pode ser excluido ³ 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("JAP")	// Candidato X Resposta
	dbSetOrder(4)		// Ordem: Gabarito+Questao+Resposta
	
	If MsSeek(cKeyGab)
		// Este item nao pode ser excluido, encontrado relacao deste no 
		// cadastro de Candidato X Respostas	
      Help( " ", 1, "ACAA960_06") 
		lRet := .f.
	Else
		If nOpc == 5 // Opcao de Exclusao generica - MBrowse
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mostra tela de alerta a respeito da exclusao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMens := OemToAnsi(STR0014)+chr(13)  //"A confirmacao deste procedimento implicara na exclusao do Gabarito,"
			cMens += OemToAnsi(STR0015)+chr(13)  //"bem como de todos as Questoes e Respostas a este relacionadas."
			cMens += OemToAnsi(STR0016)+chr(13)  //"Verifique se este Gabarito pode ser realmente excluido."
		
			IF !MsgNoYes(cMens,OemToAnsi(STR0017))  //"ATEN€ŽO"
				lRet := .f.
			Else
				lExcOk := .t.
			Endif
		EndIf
	EndIf
EndIf
	
Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A960VerCan   ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se acao de cancelamento pode ser efetivada        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A960VerCan(lOK)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lOk   = Determina se houve confirmacao dos dados quando .t. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A960VerCan(lOK)
Local lRet  := .T.	// Conteudo de retorno
Local cMens := "" 	// Mensagem de alerta 

If !lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta mensagem a ser exibida para o usuario ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMens := OemToAnsi(STR0018)+chr(13)  //"Eventuais manutencoes efetuadas para este Gabarito ainda nao foram salvas e serao,"
	cMens += OemToAnsi(STR0019)+chr(13)  //"perdidas caso esta operacao for confirmada."
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra tela de alerta a respeito do cancelamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !MsgNoYes(cMens,OemToAnsi(STR0017))  //"ATEN€ŽO"
		lRet := .f.
	Endif
EndIf

Return( lRet )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FBBA020TOk Autor ³ Robson Alves          ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao da baixa.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FBBA020TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FRIGORIFICO B.B.                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A960Valid()
Local lRet   := .T.
Local cChave := ""

TMPJEA->( MsSeek( cChave := M->JEA_CODGAB + M->JEA_CODQUE ) )
While TMPJEA->( !Eof() .And. JEA_CODGAB + JEA_CODQUE == cChave )
	If TMPJEA->EXCLUIR <> "S"
		Help( "", 1, "EXISTCHAV" )
		lRet := .F.
		Exit
	EndIf
	TMPJEA->( dbSkip() )
EndDo

Return( lRet )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A960Dup  k Autor ³ Robson Alves          ³ Data ³ 02/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua uma copia do Gabarito de Origem.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA960Dup()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA960Dup( cAlias, nReg, nOpc )
Local nSaveSX8  := GetSX8Len()
Local cCodigo   := GetSxeNum( "JE9","JE9_CODGAB")
Local lIncOK    := .F.
Local lExcOK    := .F.
Local nOpca     := 0
Local aObjects	 := {}
Local aPosObj	 := {}
Local aInfo		 := {}
Local aSize		 := {}
Local cCodGab   := ""
Local cDesGab   := ""
Local oDlg
Local oDesc
lPai := .F.

aSize := MsAdvSize()

AAdd( aObjects, { 100, 50, .T., .T. } )
AAdd( aObjects, { 100, 100, .T., .T.} )

aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

RegToMemory( "JE9", .F. )

//-- Obtem o codigo e descricao do Gabarito de Origem.
cCodGab       := M->JE9_CODGAB
cDesGab       := M->JE9_DESGAB
//-- Carrega os campos para o novo Gabarito.
M->JE9_CODGAB := cCodigo
M->JE9_DESGAB := Space( Len( JE9->JE9_DESGAB ) )
M->JE9_DCURPA := Posicione( "JAF", 6, xFilial("JAF") + "1" + M->JE9_CURPAD, "JAF_DESC" )

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] OF oMainWnd PIXEL
	oEnchoice:= MsMGet():New("JE9", nReg, nOpc,,,,,aPosObj[1],,3,,,,,,.T. )
	DEFINE DBTREE oTree FROM aPosObj[2,1],aPosObj[2,2] TO aPosObj[2,3]-10,aPosObj[2,4] OF oDlg CARGO
	

	//-- Botao Adicionar 
   DEFINE SBUTTON oBt960Adi FROM aPosObj[2,3]-5, aPosObj[2,4] - 139 TYPE 4 ENABLE OF oDlg ACTION A960Adiciona(M->JE9_CODGAB,M->JE9_DESGAB)

   //-- Botao Edicao
   DEFINE SBUTTON  oBt960Edi FROM aPosObj[2,3]-5, aPosObj[2,4] - Iif( nOpc == 2, 55, Iif( nOpc == 5, 83, 111 ) ) TYPE 11 ENABLE OF oDlg ACTION A960Editar(M->JE9_CODGAB,M->JE9_DESGAB,nOpc)

   //-- Botao Exclusao
   DEFINE SBUTTON oBt960Exc FROM aPosObj[2,3]-5, aPosObj[2,4] - 83 TYPE 3 ENABLE OF oDlg ACTION A960Editar(M->JE9_CODGAB,M->JE9_DESGAB,5,.T.)
	
	//-- Botao - Confirmacao
	DEFINE SBUTTON FROM	aPosObj[2,3]-5, aPosObj[2,4] - 55 TYPE 1 ENABLE OF oDlg ACTION A960Confirma(M->JE9_DESGAB,oDlg,nOpc,M->JE9_CODGAB,@nOpca,nSaveSX8)

	//-- Botao - Cancelamento
	DEFINE SBUTTON FROM	aPosObj[2,3]-5, aPosObj[2,4] - 27 TYPE 2 ENABLE OF oDlg ACTION If(Empty(M->JE9_DESGAB) .or. A960VerCan(lIncOK),oDlg:End(),)
ACTIVATE MSDIALOG oDlg CENTERED ON INIT Processa({|lEnd| A960MontaTree(cDesGab,cCodGab,nOpc, .T., M->JE9_CODGAB)},STR0010,STR0011,.F.)  //"Aguarde"###"Montando Estrutura do Relacionamento"

If nOpca == 0
	If ( __lSX8 )
		RollBackSX8()
	EndIf
EndIf

If nOpc == 3
	MbrChgLoop()
EndIf

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A960TudOk  Autor ³ Robson Alves          ³ Data ³ 02/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao no "Ok" do Cadastro de Questoes.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA960TudOk()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A960TudOk( nOpc )
Local lRet := .T.

//-- Quando a questao for de Multipla Escolha deve ser informada a resposta correta.
If M->JEA_TIPO == StrZero( 1, Len( JEA->JEA_TIPO ) ) .And. Empty( M->JEA_RESPOS )
	MsgStop( "Informe a resposta correta para questão de Múltipla Escolha." )
	lRet := .F.
EndIF

Return( lRet )
