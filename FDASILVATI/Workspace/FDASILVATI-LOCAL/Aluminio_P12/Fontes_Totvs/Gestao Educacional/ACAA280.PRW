#INCLUDE "Acaa280.ch"
#INCLUDE "Protheus.ch"       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA280  ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 30/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento de Curso x Salas                             ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite o cadastramento de todas as salas de aulas para o  ³±±
±±³          ³ curso + periodo.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA280()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analisa se o campo virtual JBO_QTDOUT existe, e cria se necessário.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

Private aRotina	:= MenuDef() // implementa menu funcional
Private cCadastro := STR0006 //"Cadastro de Curso x Salas"
Private cCurso    := " "
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

AAdd( aObjects, {  50,  60, .T., .F. } )
AAdd( aObjects, { 100, 110, .t., .F. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AcmBrowse( 6, 1,22,75,"JBN")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA280Man ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 20/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao dos horarios.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA280Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA280                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA280Man(cAlias,nReg,nOpc,lDup)
Local oDlg                        		// Janela de dados
Local cCampo 	   := ""               	// Auxiliar para criacao das colunas do aCols
Local cKeyJBO      := ""				// Chave de pesquisa para preenchimento do aCols
Local lLinJBOVazia := ""               	// Linha vazia no aCols do arquivo JBO quando .T.
Local nInd         := 0  				// Contador de laco For/Next
Local nOpca        := 0  				// Recebe o valor de saida da DIALOG - Quando "1"
Local lManut       := .t.  				// Determina se executa rotina de manutencao      
Local lOutCur := JAH->( FieldPos("JAH_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTPER") ) > 0 .and. JAR->( FieldPos("JAR_OUTHAB") ) > 0

Private oQtdVgCur						// Objeto de vagas existentes no curso
Private oQtdAloca						// Objeto de vagas alocadas no curso
Private oQtdLivre						// Objeto de vagas livres no curso

cKeyJBO := xFilial("JBO")+JBN->JBN_CODCUR+JBN->JBN_PERLET+JBN->JBN_HABILI
lDup    := If(ValType(lDup)=="L",lDup,.f.) 		// Parametro recebido pela funcao

Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private oGetd
Private	lExecHelp := .t.

if nOpc == 4 .Or. nOpc == 5
	if !SoftLock("JBN") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif
	
	if ! ACNivSec( , JBN->JBN_CODCUR )
		Return
	endif
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria do Header de Curso x Sala (JBN).  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory(cAlias,INCLUI,.T.)

M->JBO_TURMA  := ""
M->JBO_CODSAL := ""

JAR -> ( dbSetOrder(1) )   		// JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
JAR -> ( dbSeek( xFilial("JAR") + M->JBN_CODCUR + M->JBN_PERLET + M->JBN_HABILI ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o cliente utilizar o compartilhamento de cursos nao permitir a manutenção de salas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOutCur .And. !Empty(JAR->JAR_OUTCUR)
	Aviso(STR0023, STR0024+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0025, {"Ok"}, 2 )	 //"Curso Compartilhado"###"Não será permitida manutenção pois esta turma está compartilhando a execução de outro curso."###"Para maiores detalhes, verifique o cadastro de curso vigente."
	Return .F.
EndIf

nQtdeVgCur := JAR->JAR_QTDVAG	// Qtde. de vagas no curso
nQtdeAloca := 0    				// Qtde. de vagas alocadas no curso
nQtdeLivre := 0    				// Qtde. de vagas livres

dbSelectArea("JBO")				// Itens de curso x salas
dbSetOrder(1)   				// JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JB0_HABILI+JBO_ITEM+JBO_TURMA

lLinJBOVazia := !MsSeek(cKeyJBO)

dbSelectArea("SX3")
MsSeek("JBO")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Curso x Salas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == "JBO")
	
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		
		Aadd(aHeader,{	alltrim( X3Titulo() )	,;
						AllTrim(X3_CAMPO)	,;
						X3_PICTURE	,;
						X3_TAMANHO	,;
						X3_DECIMAL	,;
						X3_VALID	,;
						X3_USADO	,;
						X3_TIPO	,;
						X3_ARQUIVO	,;
						X3_CONTEXT } )
		
	EndIf
	SX3 -> ( dbSkip() )
	
Endd

Private aCols := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lDup .and. (lLinJBOVazia .Or. nOpc == 3)
	
	nTamAcols := 1
	aCols     := Array( 1, Len(aHeader) +  1 )
	
	dbSelectArea("SX3")
	MsSeek("JBO")
	
	nUsado := 0
	
	While !Eof() .And. (X3_ARQUIVO == "JBO")
		
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
			nUsado++
			If AllTrim(SX3->X3_CAMPO) == "JBO_TURMA"
				aCols[1][nUsado] := PadR( GetMV("MV_TURMA"), TamSX3("JBO_TURMA")[1] )
			Else
				aCols[1][nUsado] := CriaVar(AllTrim(X3_CAMPO))
			EndIf
		Endif
		
		SX3 -> ( dbSkip() )
		
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[1][nUsado+1] :=  .F.
	
ElseIf !lLinJBOVazia
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Muda caracteristica da manutencao quando opcao Duplicar registro para ³
	//³inicializacao de variaveis como sendo alteracao						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDup
		INCLUI := .F.
	EndIf	

	dbSelectArea("JBO")		// Itens de horarios
	dbSetOrder(1)   		// JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_ITEM+JBO_TURMA
	
	While JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI == cKeyJBO
		
		If (nOpc == 5) .and. ( Ac280Grade() > 0 .or. JBO->JBO_LIVRE # JBO->JBO_LUGAR .or. Ac280Outra() > 0 )

			lManut := .f.
			
		Exit
			
		Else		
			
			AADD(aCols,Array(Len(aHeader)+1))
			
			For nInd:=1 To Len(aHeader)
				
				cCampo := Alltrim(aHeader[nInd,2])
				
				If aHeader[nInd,10] # "V"
					
					aCols[Len(aCols)][nInd] := FieldGet(FieldPos(cCampo))
					
					If AllTrim(aHeader[nInd,2]) $ "JBO_QTDRES;JBO_OCUPAD" .and. lDup
						aCols[Len(aCols)][nInd] := 0
					elseif AllTrim(aHeader[nInd,2]) == "JBO_LIVRE" .and. lDup
						aCols[Len(aCols)][nInd] := JBO->JBO_LUGAR
					elseIf AllTrim(aHeader[nInd,2]) == "JBO_LUGAR" .and. !lDup
						nQtdeAloca += JBO->JBO_LUGAR    // Qtde. de vagas alocadas no curso
					EndIf
					
				Else
					aCols[Len(aCols)][nInd] := CriaVar(cCampo)
				Endif
				
			Next nInd
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[Len(aCols)][Len(aHeader)+1] :=  .F.
			
		EndIf
		
		dbSelectArea("JBO")
		dbSkip()
		
	EndDo
	
	nTamAcols := Len(aCols)
	
EndIf

If lManut
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Muda caracteristica da manutencao quando opcao Duplicar registro para ³
	//³inicializacao de variaveis como sendo alteracao						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDup
		INCLUI := .F.
	EndIf	
	
	nQtdeLivre := nQtdeVgCur - nQtdeAloca
	
	nQtdeLivre := Iif(nQtdeLivre < 0,0,nQtdeLivre)
	nQtdeAloca := Iif(nQtdeAloca > nQtdeVgCur,nQtdeVgCur,nQtdeAloca)
	
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias, nReg,nOpc,,,,, aPosObj[1],, , , , , , ,.T. )
	
	//Parametros GetDados( nT(1), nL(2), nB(3), nR(4), nOpc(5), cLinhaOk(6), cTudoOk(7), cIniCpos(8), lDeleta(9), aAlter(10), nFreeze(11), lEmpty(12), nMax(13), cFieldOk(14), cSuperDel(15), aTeclas(16), cDelOk(17), oWnd(18))
	oGetd := MsGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], nOpc, "ACA280LOk", "ACA280TOk", "+JBO_TURMA",If(nOpc == 2,.F.,.T.),,,,,,,,"Aca280Rod(.F.)")
	If nOpc==3
		oGetd:oBrowse:lReadOnly := .t.
	EndIf
	
	@ 197,010 SAY STR0007 SIZE 050,07 OF oDlg PIXEL   //"Qtde. de vagas:"
	@ 197,050 MSGET oQtdVgCur VAR nQtdeVgCur PICTURE "@E 99,999" SIZE 030,07 OF oDlg PIXEL When .F.
	@ 197,140 SAY STR0008 SIZE 050,07 OF oDlg PIXEL   //"Qtde. alocada:"
	@ 197,183 MSGET oQtdAloca VAR nQtdeAloca PICTURE "@E 99,999" SIZE 030,07 OF oDlg PIXEL When .F.
	@ 197,270 SAY STR0009 SIZE 050,07 OF oDlg PIXEL   //"Qtde. nao alocada:"
	@ 197,320 MSGET oQtdLivre VAR nQtdeLivre PICTURE "@E 99,999" SIZE 030,07 OF oDlg PIXEL When .F.
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela).and. Iif(Str(nOpc,1)$"34",AcA280TOk(),.t.).and. Ac280Alo(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()})
	
	IF ( nOpcA == 1 ) .and. ( nOpc # 2 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua gravacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CursorWait()
		ACA280Grava(nOpc,lDup,nReg)
		CursorArrow()
		
	Endif
	
	dbSelectArea(cAlias)
	
Else
	
	Aviso( STR0018, STR0045, {"Ok"}) // Exclusão desta sala não pode ser efetuada, pois existem entidades relacionadas como, grade de aula/alunos cadastrados para mesma.
	
EndIf

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA280Grava³ Autor ³ Elizabeth A.E.Tamaoki ³ Data ³ 30/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes ao cadastro de     ³±±
±±³          ³curso x salas.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA280Grava(nOpc,lDup)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao                     ³±±
±±³          ³ lDup = Indica se o usuario selecionou a opcao Duplicar       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA280                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA280Grava(nOpc,lDup,nReg)

Local nA        := 0    // Contador do acols
Local nInd      := 0	// Indexador de laco For/Next
Local nCntFor   := 0    // Indexador de laco For/Next
Local nCpo      := 0	// Indexador de laco For/Next para gravacao de campos
Local nPosCpo   := 0	// Posicao de um determinado campo no aCols
Local lAtuDados := .f.	// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local nPosicao  := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_TURMA" } )   // Posicao do campo Turma no aCols
Local nPosLugar := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_LUGAR" } )   // Posicao do campo Lugar no aCols
Local nPosLocal := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODLOC" } )  // Posicao do campo Codigo do Local no aCols
Local nPosPredi := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODPRE" } )
Local nPosAndar := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_ANDAR"  } )
Local nPosCSala := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODSAL" } )
Local lAppend   := If(nOpc == 3,.T.,.F.)  	// Se for inclusao o append = .T.
Local cLocAnt   := ""                     	// Local anterior no caso de alteracao
Local xTurma    := PadR( GetMV("MV_TURMA"), TamSX3("JBO_TURMA")[1] )	// Sequenciador do codigo de turma
Local bCampo    := {|nCPO| Field(nCPO)} 
Local lSeekJCE  := .F.
Local lLocNovo  := .F.						// Indica se foi alterado o local 
Local aLocNovo  := {}
Local aLocAnt	:= {}  
Local aCurComp	:= {}						//Armazena quais sao os cursos compartilhados
Local lOutCur := JAH->( FieldPos("JAH_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTPER") ) > 0 .and. JAR->( FieldPos("JAR_OUTHAB") ) > 0
Local aArea		:= {}    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe compartilhamento de cursos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOutCur
	aCurComp := Ac280SComp(M->JBN_CODCUR,M->JBN_PERLET,M->JBN_HABILI)
EndIf

dbSelectArea("JBN")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procede inclusao, alteracao ou exclusao do Header do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

If (nOpc <> 5)
	
	dbSelectArea("JBN")
	dbSetOrder(1)
	MsSeek(xFilial("JBN")+M->JBN_CODCUR+M->JBN_PERLET+M->JBN_HABILI)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos campos do JBN - Header curso x salas.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("JBN",lAppend)
	
	For nCntFor := 1 TO FCount()
		
		If "FILIAL"$Field(nCntFor)
			FieldPut(nCntFor,xFilial("JBN"))
		Else
			FieldPut(nCntFor,M->&(EVAL(bCampo,nCntFor)))
		EndIf
		
	Next nCntFor
	
	MsUnLock()
	
	//Como a manutenção nao pode ser feita no curso que compartilha de outro criaremos os registros na manutenção do curso compartilhado
	If lOutCur .And. Len(aCurComp) > 0
		Ac280GvCur(nOpc,M->JBN_CODCUR,M->JBN_PERLET,M->JBN_HABILI,aCurComp)
	EndIf
	
EndIf

dbSelectArea("JBO")		// Itens do Cadastro de Horarios
dbSetOrder(1)   		// JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_ITEM+JBO_TURMA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza dados referentes aos Itens do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=1 To Len(aCols)
	
	If MsSeek(xFilial("JBO")+M->JBN_CODCUR+M->JBN_PERLET+M->JBN_HABILI+aCols[nInd][nPosicao])
		
		cLocAnt := JBO->JBO_CODLOC+JBO->JBO_CODPRE+JBO->JBO_ANDAR+JBO->JBO_CODSAL
		
		RecLock("JBO",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5) .or. GDDeleted(nInd)
			
			JCE->(dbSeek(xFilial() + M->JBN_CODCUR + M->JBN_PERLET + M->JBN_HABILI + aCols[nInd][nPosicao]))
			
			While JCE->JCE_FILIAL == xFilial() .And.;
				JCE->JCE_CODCUR == M->JBN_CODCUR .And.;
				JCE->JCE_PERLET == M->JBN_PERLET .And.;
				JCE->JCE_HABILI == M->JBN_HABILI .And.;
				JCE->JCE_TURMA  == aCols[nInd][nPosicao] .And. ! JCE->(Eof())
				
				JCE->(RecLock("JCE", .F.))
				JCE->(dbDelete())
				JCE->(MsUnLock())
				
				JCE->(dbSkip())
				
			EndDo
			
			dbSelectArea( "JBO" )
			dbDelete()
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando Alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lAtuDados := .t.
		EndIf
	Else

		cLocAnt := ""
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui se a linha do aCols nao estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !GDDeleted(nInd) .And. !Empty(aCols[nInd][nPosLocal])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros e atualizacao de campos chaves ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JBO",.T.)
			
			JBO->JBO_FILIAL := xFilial("JBO")
			JBO->JBO_CODCUR := M->JBN_CODCUR
			JBO->JBO_PERLET := M->JBN_PERLET
			JBO->JBO_HABILI := M->JBN_HABILI
			
			lAtuDados := .t.
		EndIf
	EndIf
	
	If lAtuDados
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se mudou alguma informacao de local, predio, andar e sala ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lLocNovo := ! Empty(cLocAnt) .And. aCols[nInd,nPosLocal] + aCols[nInd,nPosPredi] + aCols[nInd,nPosAndar] + aCols[nInd,nPosCSala] # cLocAnt
		if lLocNovo
			AAdd( aLocAnt , JBO->( { JBO_TURMA, JBO_CODLOC, JBO_CODPRE, JBO_ANDAR, JBO_CODSAL } ) )
			AAdd( aLocNovo, { GDFieldGet("JBO_TURMA",nInd), GDFieldGet("JBO_CODLOC",nInd), GDFieldGet("JBO_CODPRE",nInd), GDFieldGet("JBO_ANDAR",nInd), GDFieldGet("JBO_CODSAL",nInd) } )
		endif
		
		For nCpo:=1 To FCount()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := GDFieldPos(Field(nCpo))
			
			If nPosCpo > 0
				FieldPut(nCpo,aCols[nInd][nPosCpo])
			EndIf
			
		Next nCpo
		
		lAtuDados := .f.
	EndIf
	
	JBO->(MsUnLock())
	
	//Como a manutenção nao pode ser feita no curso que compartilha de outro criaremos os registros na manutenção do curso compartilhado
	If lOutCur .And. Len(aCurComp) > 0
		Ac280GvTur(nOpc,M->JBN_CODCUR,M->JBN_PERLET,M->JBN_HABILI,aCols[nInd][nPosicao],aCurComp)
	EndIf
	
	
	If ExistBlock( "AC280DUP" )    // Criado o PE AC280DUP para que se possa replicar campos que não estejam no aCols.
		If lDup	
			aArea	:= GetArea()        
		    dbSelectArea("JBN")
			dBGoTo(nReg)	   
    		ExecBlock( "AC280DUP",.F.,.F.,{xFilial("JBN"),JBN->JBN_CODCUR,JBN->JBN_PERLET,JBN->JBN_HABILI;
    			,GDFieldGet("JBO_TURMA",nInd),xFilial("JBO"),M->JBN_CODCUR,M->JBN_PERLET,M->JBN_HABILI,GDFieldGet("JBO_TURMA",nInd)})           	
    		RestArea(aArea)	
    	Endif
	Endif	
	
Next nInd
                                      
If nOpc == 5
	RecLock( "JBN", .f. )
	JBN->( dbDelete() )
	JBN->( msUnLock() )
	//Como a manutenção nao pode ser feita no curso que compartilha de outro criaremos os registros na manutenção do curso compartilhado
	If lOutCur .And. Len(aCurComp) > 0
		Ac280GvCur(nOpc,M->JBN_CODCUR,M->JBN_PERLET,M->JBN_HABILI,aCurComp)
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza grade de aulas e alocacao dos alunos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !Empty(aLocNovo)
	// Atualizando grade de aulas...
	Processa( { || A280AtuGrade( aLocAnt, aLocNovo ) },, STR0017 )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Arquivo JCE (Vagas por disciplina).      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACM010Rec( M->JBN_CODCUR, M->JBN_PERLET, ,M->JBN_HABILI )

JBN->( msUnlock() )

End Transaction

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA280LOk³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA280LOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA280                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA280LOk()
Local lRet      := .T.

if !GDDeleted()
	JA5->( dbSetOrder(1) )
	if JA5->( !dbSeek( xFilial("JA5")+GDFieldGet("JBO_CODLOC")+GDFieldGet("JBO_CODPRE")+GDFieldGet("JBO_ANDAR")+GDFieldGet("JBO_CODSAL") ) )
		// # Problema # A sala informada não existe no cadastro de locais.
		Aviso( STR0018, STR0019, {"Ok"} )
		lRet := .F.
	endif
	if lRet
		lRet	:= Ac280Alo()
	endif
EndIf

lRet := lRet .And. AC280VldTur(.T.)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA280Rod³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza o rodape da tela.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA280Rod()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA280                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA280Rod( lAltera , lDuplica)
Local lRet      := .T.
Local aAreaAnt  := GetArea()
Local nPosLocal := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODLOC" } )
Local nPosLivre := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_LIVRE"  } )
Local nPosAloca := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_LUGAR" } )
Local nPosOutra := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_QTDOUT" } )
Local nPosPredi := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODPRE" } )
Local nPosAndar := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_ANDAR"  } )
Local nPosCSala := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODSAL" } )
Local nLin		:= 0		// Numero da linha no acols
Local nx		:= 0

Default lDuplica := .F.

If lDuplica
	For nx := 1 to Len(aCols)
		aCols[nx][nPosOutra]	:= 0 		
	Next	
	oGetd :REFRESH()		
Endif


If ( aCols[n][nPosAloca] # aCols[n][nPosLivre] .or. aCols[n][nPosOutra] > 0 ).and. !lAltera
	If  lExecHelp
		Help(' ',1,'ACAA280_06') // Exclusao desta sala nao pode ser efetuada pois ja tem aluno alocado na mesma.
		lExecHelp := .f.
	Else
		lExecHelp := .t.
	EndIf	
	lRet := .f.
Else
	dbSelectArea("JAR")
	dbSetOrder(1)      // JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
	dbSeek( xFilial("JAR") + M->JBN_CODCUR + M->JBN_PERLET + M->JBN_HABILI)
	
	//nQtdeVgCur := JAR->JAR_QTDMAT	// Qtde. de vagas no curso
	nQtdeVgCur := JAR->JAR_QTDVAG	// Qtde. de vagas no curso
	nQtdeLivre := nQtdeVgCur      	// Qtde. de vagas livres
	nQtdeAloca := 0    				// Qtde. de vagas alocadas no curso
	
	For nLin := 1 To Len(aCols)
		
		If !GDDeleted(nLin)
			nQtdeAloca += aCols[nLin,nPosAloca]
			nQtdeLivre := nQtdeVgCur - nQtdeAloca
		EndIf
		
	Next nLin
	
	nQtdeLivre := Iif(nQtdeLivre < 0,0,nQtdeLivre)
	nQtdeAloca := Iif(nQtdeAloca > nQtdeVgCur,nQtdeVgCur,nQtdeAloca)
	
	oQtdVgCur:Refresh()
	oQtdLivre:Refresh()
	oQtdAloca:Refresh()
	
	RestArea(aAreaAnt)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A280VldChav  ³ Autor ³ Marco Aurelio       ³ Data ³ 14/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida chave na tabela JBN            						³±±
±±³          ³Chamada a partir do VALID dos campos JBN_CODCUR,  JBN_PERLET  ³±±
±±³          ³e JBN_HABILI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A280VldChav()		                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA280                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A280VldChav()
Local aAreaAnt := GetArea()
Local lRet     := .T.  // Conteudo de retorno
Local cChave   := M->JBN_CODCUR + M->JBN_PERLET + Iif(!Empty(M->JBN_HABILI), M->JBN_HABILI, "")

If 	!Empty(M->JBN_PERLET) .And.;
	!Empty(M->JBN_CODCUR)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa existencia do curso na tabela de curso x serie ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAR") // Itens de Curso X Serie
	dbSetOrder(1)		// Curso + Periodo Letivo
	
	If !MsSeek(xFilial("JAR") + cChave)
		Help(" ", 1, "ACAA280_01")	// 	Curso + Periodo Letivo informados nao encontrados na tabela de
		//	Itens de Curso x Serie
		lRet := .f.
		
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a curso ja foi cadastrado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JBN") // Header de Cursos X Salas
		dbSetOrder(1)		// Curso + Periodo Letivo
		
		If MsSeek(xFilial("JBN") + cChave)
			Help(' ',1,'ACAA280_02') // Curso x Sala ja cadastrado
			
			lRet := .F.
			
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a Grade Curricular foi cadastrada.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JAS")
			dbSetOrder(1)
			if dbSeek(xFilial() + cChave)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza rodape da tela ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ACA280Rod( .F.,.T. )
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³A Grade Curricular do Curso Vigente nao esta cadastrada.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(' ',1,'ACAA280_08')
				
				lRet := .F.
			EndIf
		EndIf
		
	EndIf
	
	oGetd:oBrowse:lReadOnly := !lRet
	
EndIf

RestArea(aAreaAnt)

Return lRet




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A280VldLoc   ³ Autor ³ Marco Aurelio       ³ Data ³ 14/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o codigo digitado ja foi informado na GetDados	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A280VldLoc()  		                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA280                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A280VldLoc()
Local lRet      := .T.	// Conteudo de retorno
Local nPosAloca := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_LUGAR" } )
Local nPosLivre := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_LIVRE" } )
Local nPosLocal := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODLOC" } )
Local nPosPredi := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODPRE" } )
Local nPosDPredi:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_DPREDI" } )
Local nPosAndar := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_ANDAR"  } )
Local nPosCSala := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODSAL" } )
Local nPosDSala := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_DSALA"  } )
Local nPosOcupa := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_OCUPAD" } )
Local nPosReser := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_QTDRES" } )
Local cLocal    := Iif(ReadVar() == "M->JBO_CODLOC", &(ReadVar()), aCols[n][nPosLocal])
Local cPredio   := Iif(ReadVar() == "M->JBO_CODPRE", &(ReadVar()), aCols[n][nPosPredi])
Local cAndar    := Iif(ReadVar() == "M->JBO_ANDAR" , &(ReadVar()), aCols[n][nPosAndar])
Local cSala     := Iif(ReadVar() == "M->JBO_CODSAL", &(ReadVar()), aCols[n][nPosCSala])
Local cKeyLoc   := cLocal + cPredio + cAndar + cSala
Local nCtReg    := 0
Local nInd      := 0 
Local lNaoPerm  := GetNewPar("MV_ACTURSL",.T.)

JA5->( dbSetOrder(1) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes do Local/Predio/Andar/Sala.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	if ReadVar() == "M->JBO_CODLOC"
		if aCols[n][nPosLocal] <> cLocal
			if JA5->( !dbSeek( xFilial("JA5")+cLocal+cPredio ) )
				aCols[n][nPosPredi] := Space( Len(aCols[n][nPosPredi]) )
				aCols[n][nPosDPredi] := Space( Len(aCols[n][nPosDPredi]) )
			endif
			cPredio	:= aCols[n][nPosPredi]
		
			if JA5->( !dbSeek( xFilial("JA5")+cLocal+cPredio+cAndar ) )
				aCols[n][nPosAndar] := Space( Len(aCols[n][nPosAndar]) )
			endif
			cAndar	:= aCols[n][nPosAndar]
		
			if JA5->( !dbSeek( xFilial("JA5")+cLocal+cPredio+cAndar+cSala ) )
				aCols[n][nPosCSala] := Space( Len(aCols[n][nPosCSala]) )
				aCols[n][nPosDSala] := Space( Len(aCols[n][nPosDSala]) )
			endif
			cSala	:= aCols[n][nPosCSala]
		endIf
		lRet := ExistCpo( "JA5", RTrim( cLocal+cPredio+cAndar+cSala ) )
	endif

If ReadVar() == "M->JBO_CODPRE"
	If aCols[n][nPosPredi] <> cPredio
		if JA5->( !dbSeek( xFilial("JA5")+cLocal+cPredio+cAndar ) )
			aCols[n][nPosAndar] := Space( Len(aCols[n][nPosAndar]) )
		endif
		cAndar	:= aCols[n][nPosAndar]
		
		if JA5->( !dbSeek( xFilial("JA5")+cLocal+cPredio+cAndar+cSala ) )
			aCols[n][nPosCSala] := Space( Len(aCols[n][nPosCSala]) )
			aCols[n][nPosDSala] := Space( Len(aCols[n][nPosDSala]) )
		endif
		cSala	:= aCols[n][nPosCSala]
	EndIf
	lRet := ExistCpo( "JA5", RTrim( cLocal+cPredio+cAndar+cSala ) )
endif

If lRet .and. ReadVar() == "M->JBO_ANDAR"
	If aCols[n][nPosAndar] <> cAndar
		if JA5->( !dbSeek( xFilial("JA5")+cLocal+cPredio+cAndar+cSala ) )
			aCols[n][nPosCSala] := Space( Len(aCols[n][nPosCSala]) )
		endif
		cSala	:= aCols[n][nPosCSala]
	EndIf
	lRet := ExistCpo( "JA5", RTrim( cLocal+cPredio+cAndar+cSala ) )
endif

If lRet .and. ReadVar() == "M->JBO_CODSAL"
	lRet := ExistCpo( "JA5", cLocal+cPredio+cAndar+cSala )
endif

if lRet
	For nInd:=1 To Len(aCols)
		If aCols[nInd][nPosLocal]+aCols[nInd][nPosPredi]+aCols[nInd][nPosAndar]+aCols[nInd][nPosCSala] == cKeyLoc
			If nInd # n .And. !GDDeleted(nInd)
				nCtReg++
			EndIf
		EndIf
	Next nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro verifica se e permitido alocar mais de uma turma por sala.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If nCtReg > 0 .And. lNaoPerm
	    lRet := Ac280Alo()		
		     
	Else
		aCols[n][nPosAloca] := JA5->JA5_LUGAR
		aCols[n][nPosLivre] := aCols[n][nPosAloca] - aCols[n][nPosOcupa] - aCols[n][nPosReser]
		ACA280Rod( .T. )
	EndIf
Endif
	
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca280Fil   ³ Autor ³ Priscila Prado     ³ Data ³ 20/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro para consulta do local, predio e andar.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  ExpC1 := Aca280Fil( )                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 -> String de filtro                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa280                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca280Fil()

Local cCurso := ""
Local cFiltro    := ""
Local cPredio    := ""
Local cCampo     := ReadVar()
Local nPosLocal  := 0
Local nPosPredio := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a rotina chamada (Curso x Salas ou Grade de Aulas). ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("M->JBN_CODCUR") == "C"
	cCurso     := M->JBN_CODCUR
	nPosLocal  := Ascan(aHeader, { |x| x[2] == "JBO_CODLOC" })
	nPosPredio := Ascan(aHeader, { |x| x[2] == "JBO_CODPRE" })
	cPredio    := Iif(cCampo == "M->JBO_CODPRE", &(ReadVar()), aCols[n][nPosPredio])
ElseIf Type("M->JBK_CODCUR") == "C"
	cCurso     := M->JBK_CODCUR
	If Type( "cTipGrd" ) == "C" .And. cTipGrd == "2" //Diaria
		nPosLocal  := Ascan(aHeader, { |x| x[2] == "JD2_CODLOC" })
		nPosPredio := Ascan(aHeader, { |x| x[2] == "JD2_CODPRE" })
		cPredio    := Iif(cCampo == "M->JD2_CODPRE", &(ReadVar()), aCols[n][nPosPredio])
	Else	
		nPosLocal  := Ascan(aHeader, { |x| x[2] == "JBL_CODLOC" })
		nPosPredio := Ascan(aHeader, { |x| x[2] == "JBL_CODPRE" })
		cPredio    := Iif(cCampo == "M->JBL_CODPRE", &(ReadVar()), aCols[n][nPosPredio])
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Cadastro de Cursos Vigentes.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAH->(dbSetOrder(1))
JAH->(Dbseek(xFilial( "JAH" )+ cCurso))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o filtro a ser usado.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCampo == "M->JBO_CODPRE" .Or. cCampo == "M->JBL_CODPRE" .Or. cCampo == "M->JD2_CODPRE"
	cFiltro := xFilial("JA4") + aCols[n][nPosLocal]
ElseIf cCampo == "M->JBO_ANDAR" .Or. cCampo == "M->JBL_ANDAR" .Or. cCampo == "M->JD2_ANDAR"
	cFiltro := xFilial("JA4") + aCols[n][nPosLocal] + cPredio
EndIf


Return cFiltro

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A280IniCpo ³ Autor ³ Marcos Cesar        ³ Data ³ 27/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa os campos virtuais.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A280IniCpo(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Nome do campo que sera atualizado.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa280                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A280IniCpo(cCampo)

Local aAreaAnt   := GetArea()
Local cCodigo    := ""
Local cDescricao := ""

If cCampo == "JBN_DUNID"
	cCodigo    := Posicione("JAH",1,xFilial("JAH") + JBN->JBN_CODCUR,"JAH_UNIDAD")
	cDescricao := Posicione("JA3",1,xFilial("JA3") + cCodigo        ,"JA3_DESLOC")
	
ElseIf cCampo == "JBN_DTURNO"
	cCodigo    := Posicione("JAH",1,xFilial("JAH") + JBN->JBN_CODCUR,"JAH_TURNO")
	cDescricao := Tabela("F5", cCodigo, .F.)
EndIf

RestArea(aAreaAnt)

Return cDescricao

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac280GatCpo³ Autor ³ Marcos Cesar        ³ Data ³ 27/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa os campos virtuais.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac280GatCpo()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa280                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac280GatCpo()

Local aAreaAnt := GetArea()
Local cPerLet  := &(ReadVar())
Local cHabili  := Iif(ReadVar() == "M->JBN_HABILI", &(ReadVar()), M->JBN_HABILI)

If Inclui
	M->JBN_ANOLET := Posicione("JAR",1,xFilial("JAR") + M->JBN_CODCUR + cPerLet + cHabili,"JAR_ANOLET")
	M->JBN_PERIOD := Posicione("JAR",1,xFilial("JAR") + M->JBN_CODCUR + cPerLet + cHabili,"JAR_PERIOD")
EndIf

RestArea(aAreaAnt)

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA280Dup ³ Autor ³ Marco Aurelio         ³ Data ³ 19/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Possibilita a inclusao de Curso x Salas a partir de um ja  ³±±
±±³          ³ existente                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA280Dup(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA280Dup(cAlias,nReg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a chamada da rotina de inclusao de Grade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACA280Man(cAlias,nReg,3,.T.)

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA280TOk³ Autora³ Marco Aurelio         ³ Data ³ 08/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida todas as linhas do aCols                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA280TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA280                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA280TOk(nOpc)
Local lRet		:= .T.	// Conteudo de retorno
Local nVagas	:= Posicione("JAR",1,xFilial("JAR")+M->JBN_CODCUR+M->JBN_PERLET+M->JBN_HABILI,"JAR_QTDVAG")
Local nPosLug	:= GDFieldPos( "JBO_LUGAR" )
Local nLugar	:= 0
Local nVasc     := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Denis Dias de Almeida Data:11/03/2005           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPLocal   := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODLOC" } )
Local nPPredi   := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODPRE" } )
Local nPAndar   := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_ANDAR"  } )
Local nPCSala   := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBO_CODSAL" } )
Local cLoc      := Alltrim(Iif(ReadVar() == "M->JBO_CODLOC", &(ReadVar()), aCols[n][nPLocal]))
Local cPre      := Alltrim(Iif(ReadVar() == "M->JBO_CODPRE", &(ReadVar()), aCols[n][nPPredi]))
Local cAnd      := Alltrim(Iif(ReadVar() == "M->JBO_ANDAR" , &(ReadVar()), aCols[n][nPAndar]))
Local cSal      := Alltrim(Iif(ReadVar() == "M->JBO_CODSAL", &(ReadVar()), aCols[n][nPCSala]))
Local cKeyGer   := cLoc + cPre + cAnd + cSal
Local nContLin  := 0
Local lNaoPerm  := GetNewPar("MV_ACTURSL",.T.)

For nVasc := 1 To Len(aCols)
	If Alltrim(aCols[nVasc][nPLocal])+Alltrim(aCols[nVasc][nPPredi])+Alltrim(aCols[nVasc][nPAndar])+Alltrim(aCols[nVasc][nPCSala]) == cKeyGer
		If nVasc # n .And. !GDDeleted(nVasc)
			nContLin++			
		   //Help(' ',1,'ACAA280_03') // Local ja informado		
		EndIf
	EndIf
Next nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro que permite alocar mais de uma turma por sala.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lNaoPerm 
	If nContLin >  0 
	lRet := Ac280Alo()
	Endif
EndIf	


// Fim Alteracao

If lRet
	
	if aScan( aCols, {|x| !x[len(x)] }) == 0
		Help(' ',1,'ACAA280_09') // Nenhuma turma informada."
		lRet := .F.
	else
		lRet := ACA280LOk(nOpc)
		
		if lRet
			aEval( aCols, {|x| nLugar += if( !x[len(x)], x[nPosLug], 0 ) } )
			
			if nLugar > nVagas
				Aviso(STR0011,STR0022+Alltrim(Str(nVagas))+STR0013, {"Ok"})	//"Problema"###"A capacidade total das turmas nao pode exceder o total de vagas oferecidas nesse periodo letivo do curso, que e de "###" vagas."
				lRet := .F.  			
			endif
		endif
	endif
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A280Capa  ºAutor  ³Rafael Rodrigues    º Data ³  27/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a alteração da capacidade da sala, para impedir que  º±±
±±º          ³seja informado um numero menor que as vagas ja ocupadas e   º±±
±±º          ³também um numero maior que a capacidade do curso no JAR.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A280Capa()
Local nLugarAux     := &(ReadVar())
Local nLugar		:= nLugarAux - GDFieldGet("JBO_LUGAR")
Local nPosLug		:= GDFieldPos("JBO_LUGAR")
Local nVagAux		:= 0
Local nVagAux1		:= 0
Local lRet			:= .T.
Local nQtdSala		:= 0

nVagAux := Posicione("JAR",1,xFilial("JAR")+M->JBN_CODCUR+M->JBN_PERLET+M->JBN_HABILI,"JAR_QTDVAG")
nVagAux1:= Posicione("JAR",1,xFilial("JAR")+M->JBN_CODCUR+M->JBN_PERLET+M->JBN_HABILI,"JAR_QTDVAG")
nQtdSala:= Posicione("JA5",1,xFilial("JA5")+GDFieldGet("JBO_CODLOC")+GDFieldGet("JBO_CODPRE")+GDFieldGet("JBO_ANDAR")+GDFieldGet("JBO_CODSAL"),"JA5_LUGAR")

aEval( aCols, {|x| nLugar += if( !x[len(x)],x[nPosLug], 0  ) } )

if nLugarAux > nQtdSala
	lRet := Aviso(STR0040, STR0041+Alltrim(Str(nQtdSala))+STR0042, {STR0043, STR0044}) == 1   //"A quantidade total das vagas informadas excede o total de "###" vagas oferecidas para esta sala."###"Confirmar"###"Voltar"
endif 

if lRet .AND. (nLugar > nVagAux)
	Aviso(STR0011,STR0022+Alltrim(Str(nVagAux))+STR0013, {"Ok"})	//"Problema"###"A capacidade total das turmas não pode exceder o total de vagas oferecidas nesse período letivo do curso, que é de "###" vagas."
	lRet := .F.
endif

if lRet 
	nVagAux := GDFieldGet("JBO_OCUPAD") + GDFieldGet("JBO_QTDRES")
	if &( ReadVar() ) < nVagAux
		Aviso(STR0011,STR0014+Alltrim(Str(nVagAux))+STR0013, {"Ok"})	//"Problema"###"A capacidade da turma não pode ser inferior ao total de vagas já ocupadas e reservadas que é de "###" vagas."
		lRet := .F.
	endif
endif

if lRet
	nQtdeAloca := nLugar
	
	if nVagAux1 > nQtdeAloca
	   nQtdeLivre := nVagAux1 - nQtdeAloca
	else
	   nQtdeLivre := nQtdeAloca - nVagAux1
    endif   
	
	oQtdAloca:Refresh()
	oQtdLivre:Refresh()
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ³ A280AtuGrade º Autor ³ Gustavo Henrique º Data ³ 11/02/04 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Atualiza a grade de aulas do curso e turma e a alocacao   º±±
±±º           ³ dos alunos, caso tenha ocorrido alteracao do local em     º±±
±±º           ³ alguma turma.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros³ EXPA1 - Vetor com os dados do local anterior              º±±
±±º           ³ EXPA2 - Vetor com os dados do novo local.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ Gestao Educacional - Cursos x Salas                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A280AtuGrade( aLocAnt, aLocNovo )

local cQuery  := ""
local aArea   := GetArea()
local i       := 0
Local nPos    := 0
Local aCpoJBL := {}
LocaL aJBLNew := {}
Local nLenJBL := JBL->( fCount() )

ProcRegua(5)

IncProc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho - JBL Itens da Grade de Aulas       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select distinct R_E_C_N_O_ REC, JBL_TURMA TURMA "
cQuery += "  from " + RetSQLName("JBL") + " JBL "
cQuery += " where JBL_FILIAL = '" + xFilial("JBL") + "'"
cQuery += "   and JBL_CODCUR = '" + M->JBN_CODCUR  + "' "
cQuery += "   and JBL_PERLET = '" + M->JBN_PERLET  + "' "
cQuery += "   and JBL_HABILI = '" + M->JBN_HABILI  + "' "
cQuery += "   and ( "

for i := 1 to len( aLocAnt )
    cQuery += "     ( JBL_TURMA    = '" + aLocAnt[i,1] + "' "
    cQuery += "     and JBL_CODLOC = '" + aLocAnt[i,2] + "' "
    cQuery += "     and JBL_CODPRE = '" + aLocAnt[i,3] + "' "
    cQuery += "     and JBL_ANDAR  = '" + aLocAnt[i,4] + "' "
    cQuery += "     and JBL_CODSAL = '" + aLocAnt[i,5] + "' ) "

    if i # len( aLocAnt )
        cQuery += " or "
	endif
next i

cQuery += "       ) "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRBJBL", .F., .T.)

IncProc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho - JC7 Itens Alocação do Aluno       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select distinct R_E_C_N_O_ REC, JC7_TURMA TURMA "
cQuery += "  from " + RetSQLName("JC7") + " JC7 "
cQuery += " where JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += "   and JC7_CODCUR = '"+M->JBN_CODCUR+"' "
cQuery += "   and JC7_PERLET = '"+M->JBN_PERLET+"' "     
cQuery += "   and JC7_HABILI = '"+M->JBN_HABILI+"' "
cQuery += "   and JC7_OUTCUR = '' "
cQuery += "   and ( "

for i := 1 to len( aLocAnt )
    cQuery += "     ( JC7_TURMA    = '"+aLocAnt[i,1]+"' "
    cQuery += "     and JC7_CODLOC = '"+aLocAnt[i,2]+"' "
    cQuery += "     and JC7_CODPRE = '"+aLocAnt[i,3]+"' "
    cQuery += "     and JC7_ANDAR  = '"+aLocAnt[i,4]+"' "
    cQuery += "     and JC7_CODSAL = '"+aLocAnt[i,5]+"' ) "
    if i != len( aLocAnt )
        cQuery += " or "
	endif
next i

cQuery += "       ) "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery += " union "

cQuery += "select distinct R_E_C_N_O_ REC, JC7_OUTTUR TURMA "
cQuery += "  from " + RetSQLName("JC7") + " JC7 "
cQuery += " where JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += "   and JC7_OUTCUR = '"+M->JBN_CODCUR+"' "
cQuery += "   and JC7_OUTPER = '"+M->JBN_PERLET+"' "
cQuery += "   and JC7_OUTHAB = '"+M->JBN_HABILI+"' "
cQuery += "   and ( "

for i := 1 to len( aLocAnt )
    cQuery += "     ( JC7_OUTTUR   = '"+aLocAnt[i,1]+"' "
    cQuery += "     and JC7_CODLOC = '"+aLocAnt[i,2]+"' "
    cQuery += "     and JC7_CODPRE = '"+aLocAnt[i,3]+"' "
    cQuery += "     and JC7_ANDAR  = '"+aLocAnt[i,4]+"' "
    cQuery += "     and JC7_CODSAL = '"+aLocAnt[i,5]+"' ) "
    if i != len( aLocAnt )
        cQuery += " or "
	endif
next i

cQuery += "       ) "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRBJC7", .F., .T.)

IncProc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava Itens da Grade de Aulas (JBL)                          ³
//³Devido a integridade referencial, mantem o registro atual da ³
//³JBL inalterado, gera outro registro na JBL com os novos      ³
//³valores, e apos a atualização da JC7 apaga o resgistro       ³
//³inalterado da JBL.                                           ³
//³No momento de gerar a nova JBL com os novos valores, o       ³
//³campo ITEM eh trocado para não ocorrer problema de           ³
//³chave unica, e após deleção da JBL inalterada eh retornado   ³
//³o valor original do campo ITEM.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBJBL->( dbGoTop() )
While TRBJBL->( ! EoF() )
	
	JBL->( dbGoTo( TRBJBL->REC ) )
	
	aCpoJBL := {}
	For i := 1 To nLenJBL
		aAdd( aCpoJBL, JBL->( FieldGet(i) ) )
	Next i
	
	nPos := aScan( aLocNovo, { |x| x[1] == TRBJBL->TURMA } )
	
	if nPos > 0
		RecLock( "JBL", .T. )
		For i := 1 To nLenJBL
			If JBL->( FieldName(i) ) == "JBL_ITEM"
				JBL->JBL_ITEM := AC280Troca(aCpoJBL[i], .T.)
			ElseIf JBL->( FieldName(i) ) == "JBL_CODLOC"
				JBL->JBL_CODLOC := aLocNovo[nPos,2]
			ElseIf JBL->( FieldName(i) ) == "JBL_CODPRE"
	    		JBL->JBL_CODPRE := aLocNovo[nPos,3]
			ElseIf JBL->( FieldName(i) ) == "JBL_ANDAR"
	        	JBL->JBL_ANDAR  := aLocNovo[nPos,4]
			ElseIf JBL->( FieldName(i) ) == "JBL_CODSAL"
		    	JBL->JBL_CODSAL := aLocNovo[nPos,5]
			Else
				JBL->( FieldPut( i, aCpoJBL[i] ) )
			Endif
		Next i
		JBL->( MsUnlock() )
		aAdd( aJBLNew, JBL->(RecNo()) )
	Endif
	
	FkCommit()
	
	TRBJBL->( dbSkip() )
End

IncProc()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava Itens da Alocação do Aluno (JC7)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBJC7->( dbGoTop() )
While TRBJC7->( ! EoF() )
	JC7->( dbGoTo( TRBJC7->REC ) )                           
	
	nPos := aScan( aLocNovo, { |x| x[1] == TRBJC7->TURMA } )
	RecLock( "JC7", .F. )
	JC7->JC7_CODLOC := aLocNovo[nPos,2]
	JC7->JC7_CODPRE := aLocNovo[nPos,3]
	JC7->JC7_ANDAR  := aLocNovo[nPos,4]
	JC7->JC7_CODSAL := aLocNovo[nPos,5]
	JC7->( MsUnlock() )
	
	FkCommit()
	
	TRBJC7->( dbSkip() )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga JBL Antigo                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBJBL->( dbGoTop() )
While TRBJBL->( !Eof() )
	JBL->( dbGoTo(TRBJBL->REC) )
	JBL->( RecLock("JBL",.F.) )
	JBL->( dbDelete() )	
	JBL->( MsUnLock() )
	TRBJBL->( dbSkip() )
End
FkCommit()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Volta valor do campo JBL_ITEM         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nJBLNew := Len(aJBLNew)
For i := 1 to nJBLNew
	JBL->( dbGoTo( aJBLNew[i] ) )
	JBL->( RecLock("JBL",.F.) )
	JBL->JBL_ITEM := AC280Troca(JBL->JBL_ITEM, .F.)
	JBL->( MsUnLock() )
Next i
FkCommit()

TRBJBL->( dbCloseArea() )
TRBJC7->( dbCloseArea() )

IncProc()
// Elimina da JCE as linhas sem uso na grade de aulas
for i := 1 to len( aLocAnt )
	ACM010Del( M->JBN_CODCUR, M->JBN_PERLET, M->JBN_HABILI, aLocAnt[i,1] )
next i
RestArea( aArea )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC280OutraºAutor  ³Rafael Rodrigues    º Data ³ 19/Fev/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Conta quandos alunos estao alocados na turma em situacoes   º±±
±±º          ³que nao ocupam vaga                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC280Outra()
Local nRet
Local cQuery
Local cTrb		:= CriaTrab( , .F. )
Local cAlias	:= Alias()

cQuery := "select count( distinct JBE_NUMRA ) QUANT "
cQuery += "  from "+RetSQLName("JBE")+" JBE "
cQuery += " where JBE_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JBE_CODCUR = '"+JBO->JBO_CODCUR+"' "
cQuery += "   and JBE_PERLET = '"+JBO->JBO_PERLET+"' "
cQuery += "   and JBE_HABILI = '"+JBO->JBO_HABILI+"' "
cQuery += "   and JBE_TURMA  = '"+JBO->JBO_TURMA+"' "
cQuery += "   and JBE_ATIVO not in ('1','2','5') "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cTrb, .F., .F. )
TCSetField( cTrb, "QUANT", "N", 10, 0 )

nRet := (cTrb)->QUANT

(cTrb)->( dbCloseArea() )
dbSelectArea( cAlias)

Return nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC280GradeºAutor  ³Cristiane Tuji      º Data ³ 05/Fev/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe Grade de Aulas cadastrada antes da       º±±
±±º          ³exclusão do Curso x Sala;                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC280Grade()
Local nRet
Local cQuery
Local cTrb		:= CriaTrab( , .F. )
Local cAlias	:= Alias()

cQuery := "select count( distinct JBK_CODCUR ) QUANT "
cQuery += "  from "+RetSQLName("JBK")+" JBK "
cQuery += " where JBK_FILIAL = '"+xFilial("JBO")+"' "
cQuery += "   and JBK_CODCUR = '"+JBO->JBO_CODCUR+"' "
cQuery += "   and JBK_PERLET = '"+JBO->JBO_PERLET+"' "
cQuery += "   and JBK_HABILI = '"+JBO->JBO_HABILI+"' "
cQuery += "   and JBK_TURMA  = '"+JBO->JBO_TURMA+"' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cTrb, .F., .F. )
TCSetField( cTrb, "QUANT", "N", 10, 0 )

nRet := (cTrb)->QUANT

(cTrb)->( dbCloseArea() )
dbSelectArea( cAlias)

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC280TrocaºAutor  ³Ivan Morelatto Tore º Data ³ 10/Mar/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera nova string com base em uma string passada em cText    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA280                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC280Troca(cText, lTroca)

Local nLenTxt := Len(Alltrim(cText))	// Tamanho da String
Local nCntFor := 0						// Controle do Laco For/Next
Local cReturn := ""						// Sring de Retorno

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exemplo Funcionamento                                   ³
//³cText = "01" e lTroca = .T.                             ³
//³Obtem ASC do 0 que resulta em 48                        ³
//³Soma 49 aos 48 que resulta em 97                        ³
//³Obtem o Chr de 97 que resulta em "a"                    ³
//³                                                        ³
//³Obtem ASC do 1 que resulta em 49                        ³
//³Soma 49 aos 49 que resulta em 98                        ³
//³Obtem o Chr de 98 que resulta em "b"                    ³
//³Soma ao resultado anterior que resulta em "ab"          ³
//³                                                        ³
//³Obs. Com o lTroca = .F. utilizamos o ab e subtraimos 49 ³
//³resultando assim em "01"                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCntFor := 1 To nLenTxt
	cReturn += Chr( Asc(Substr(cText,nCntFor,1)) + Iif( lTroca, 49, -49 ) ) 
Next nCntFor

Return cReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Rafael Rodrigues    º Data ³ 03/MAR/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o campo virtual JBO_QTDOUT existe no SX3, e criaº±±
±±º          ³se necessario.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local i		 := 0 	// Controle do laco For/Next
Local aCpos  := {}	// Array com o conteudo dos campos do SX3
local cUsado := ""                    

SX7->( dbSetOrder(1) )            
if SX7->( dbSeek( "JBO_CODSAL"+"001" ) )
		RecLock("SX7", .F. )
		SX7->X7_REGRA	 	:= "JA5->JA5_DESCSA"   
		SX7->X7_CDOMIN 		:="JBO_DSALA"
		SX7->X7_TIPO 		:= "P"
		SX7->X7_SEEK 		:= "S"
		SX7->X7_ALIAS  		:= "JA5"
		SX7->X7_ORDEM 		:= 1    
		SX7->X7_CHAVE 		:=  "xFilial('JA5')+M->JBO_CODLOC+M->JBO_CODPRE+M->JBO_ANDAR+GDFieldGet('JBO_CODSAL')"
		SX7->X7_PROPRI 		:= "S"
		SX7->X7_CONDIC     	:= ""
		SX7->( msUnlock() )
else
		RecLock("SX7", .T. )
		SX7->X7_CAMPO 		:= "JBO_CODSAL"
		SX7->X7_SEQUENC 	:= "001"
		SX7->X7_REGRA	 	:= "JA5->JA5_DESCSA"   
		SX7->X7_CDOMIN 		:="JBO_DSALA"
		SX7->X7_TIPO 		:= "P"
		SX7->X7_SEEK 		:= "S"
		SX7->X7_ALIAS  		:= "JA5"
		SX7->X7_ORDEM 		:= 1    
		SX7->X7_CHAVE 		:=  "xFilial('JA5')+M->JBO_CODLOC+M->JBO_CODPRE+M->JBO_ANDAR+GDFieldGet('JBO_CODSAL')"
		SX7->X7_PROPRI 		:= "S"
		SX7->X7_CONDIC     	:= ""
		SX7->( msUnlock() )
endif


SX7->( dbSetOrder(1) )            
if SX7->( dbSeek( "JBO_CODSAL"+"002" ) )
		RecLock("SX7", .F. )
		SX7->X7_REGRA	 	:= "JA5->JA5_LUGAR"   
		SX7->X7_CDOMIN 		:= "JBO_LUGAR"
		SX7->X7_TIPO 		:= "P"
		SX7->X7_SEEK 		:= "N"
		SX7->X7_ALIAS  		:= ""
		SX7->X7_ORDEM 		:= 0    
		SX7->X7_CHAVE 		:= ""
		SX7->X7_PROPRI 		:= "S"
		SX7->X7_CONDIC     	:= ""
		SX7->( msUnlock() )
else
		RecLock("SX7", .T. )
		SX7->X7_CAMPO 		:= "JBO_CODSAL"
		SX7->X7_SEQUENC 	:= "002"
		SX7->X7_REGRA	 	:= "JA5->JA5_LUGAR"   
		SX7->X7_CDOMIN 		:= "JBO_LUGAR"
		SX7->X7_TIPO 		:= "P"
		SX7->X7_SEEK 		:= "N"
		SX7->X7_ALIAS  		:= ""
		SX7->X7_ORDEM 		:= 0    
		SX7->X7_CHAVE 		:= ""
		SX7->X7_PROPRI 		:= "S"
		SX7->X7_CONDIC     	:= ""
		SX7->( msUnlock() )
endif

SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "JBO_QTDOUT" ) )
	if Alltrim( SX3->X3_RELACAO ) <> 'if(inclui.or.Empty(GDFieldGet("JBO_CODLOC",len(aCols))),0,AC280Outra())'
		RecLock("SX3", .F. )
		SX3->X3_RELACAO := 'if(inclui.or.Empty(GDFieldGet("JBO_CODLOC",len(aCols))),0,AC280Outra())'
		SX3->( msUnlock() )
	endif
else
	SX3->( dbSeek( "JBO_QTDRES" ) )
	for i := 1 to SX3->( FCount() )
		aAdd( aCpos, SX3->( FieldGet( i ) ) )
	next i
	
	RecLock("SX3", .T. )
	for i := 1 to SX3->( FCount() )
		SX3->( FieldPut( i, aCpos[i] ) )
	next i
	SX3->X3_ORDEM	:= "16"
	SX3->X3_CAMPO	:= "JBO_QTDOUT"
	SX3->X3_TITULO	:= STR0026 //"Outras Sit."
	SX3->X3_DESCRIC	:= STR0027 //"Outras Situacoes"
	SX3->X3_RELACAO	:= 'if(inclui.or.Empty(GDFieldGet("JBO_CODLOC",len(aCols))),0,AC280Outra())'
	SX3->X3_CONTEXT := "V"
	SX3->( msUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³liberar o campo codsal para digitacao e retirar o gatinho do campo jbo_andar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
if SX3->( dbSeek("JBO_ANDAR") ) .and. Alltrim(SX3->X3_TRIGGER) <> ''
	RecLock("SX3",.F.)
	SX3->X3_TRIGGER := ''
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBO_CODSAL") ) .and. ( Alltrim(SX3->X3_VISUAL) <> '' .OR. Alltrim(SX3->X3_TRIGGER) <> 'S' )
	RecLock("SX3",.F.)
	SX3->X3_VISUAL  := ''
	SX3->X3_TRIGGER := 'S'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBO_TURMA") ) .and. ! ( 'AC280VLDTUR()' $ Alltrim(SX3->X3_VALID) )
   RecLock("SX3",.F.)
   SX3->X3_VALID  := iif(!Empty(SX3->X3_VALID), ALLTRIM(SX3->X3_VALID) + ' .and. AC280VLDTUR()' ,'AC280VLDTUR()')
   SX3->( msUnlock() ) 
endif

if SX3->( dbSeek("JBN_PERLET") ) .and. SX3->X3_ORDEM <> '07'
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '07'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBN_DPERLE") ) .and. SX3->X3_ORDEM <> '08'
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '08'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBN_HABILI") ) .and. SX3->X3_ORDEM <> '05'
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '05'
	SX3->( msUnlock() )
endif 

if SX3->( dbSeek("JBN_DHABIL") ) .and. SX3->X3_ORDEM <> '06'
	RecLock("SX3",.F.)
	SX3->X3_ORDEM := '06'
	SX3->( msUnlock() )
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³inclui novos retornos no SXB J47       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SXB->( dbSetOrder(1) )
if SXB->( ! dbSeek("J47   502") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "J47"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "02"
	SXB->XB_CONTEM	:= "JA5->JA5_CODSAL"
	SXB->XB_WCONTEM	:= "JA5->JA5_CODSAL"
	SXB->( msUnlock() )
endif
if SXB->( ! dbSeek("J47   503") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "J47"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "03"
	SXB->XB_CONTEM	:= "JA5->JA5_DESCSA"
	SXB->XB_WCONTEM	:= "JA5->JA5_DESCSA"
	SXB->( msUnlock() )
endif
if SXB->( ! dbSeek("J47   504") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "J47"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "04"
	SXB->XB_CONTEM	:= "JA5->JA5_LUGAR"
	SXB->XB_WCONTEM	:= "JA5->JA5_LUGAR"
	SXB->( msUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza X3_USADO dos campos JBN_CODCUR e JBN_PERLET se necessario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSeek( "JAH_CURSO" ) )

cUsado := SX3->X3_USADO

if SX3->( dbSeek( "JBN_CODCUR" ) ) .and. SX3->X3_USADO # cUsado
	RecLock("SX3",.F.)
	SX3->X3_USADO := cUsado
	SX3->(MsUnlock())
endif	

if SX3->( dbSeek( "JBN_PERLET" ) ) .and. SX3->X3_USADO # cUsado
	RecLock("SX3",.F.)
	SX3->X3_USADO := cUsado
	SX3->(MsUnlock())
endif

//Cria a Consulta Padrão 'JBN' para ser utilizada no campo JBN_CODCUR
if SXB->( ! dbSeek("JBN") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "1"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "DB"
	SXB->XB_DESCRI  := STR0028 //"Cur. Vig. X Per. Let"
	SXB->XB_CONTEM	:= "JAR"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "01"
	SXB->XB_DESCRI  := STR0029 //"Codigo"
	SXB->XB_CONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "01"
	SXB->XB_DESCRI  := STR0030 //"Cod. Curso"
	SXB->XB_CONTEM	:= "JAR_CODCUR"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "02"
	SXB->XB_DESCRI  := STR0031 //"Desc. Curso"
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JAR_CODCUR,"JAH_DESC")'
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "03"
	SXB->XB_DESCRI  := STR0032 //"Cod. Habilitacao"
	SXB->XB_CONTEM	:= "JAR_HABILI"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "04"
	SXB->XB_DESCRI  := STR0033 //"Desc. Habilitacao"
	SXB->XB_CONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JAR->JAR_HABILI,"JDK_DESC")'
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "05"
	SXB->XB_DESCRI  := STR0034 //"Ano"
	SXB->XB_CONTEM	:= "JAR_ANOLET"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "06"
	SXB->XB_DESCRI  := STR0035 //"Per. Ano"
	SXB->XB_CONTEM	:= "JAR_PERIOD"
	SXB->( msUnlock() )  
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "07"
	SXB->XB_DESCRI  := STR0036 //"Cod. Per. Letivo"
	SXB->XB_CONTEM	:= "JAR_PERLET"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "08"
	SXB->XB_DESCRI  := STR0037 //"Desc. Per. Letivo"
	SXB->XB_CONTEM	:= "JAR_DPERLE"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "09"
	SXB->XB_DESCRI  := STR0038 //"Cod. Turno"
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JAR_CODCUR,"JAH_TURNO")'
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := "10"
	SXB->XB_DESCRI  := STR0039 //"Desc.. Turno"
	SXB->XB_CONTEM	:= 'Tabela("F5",JAH->JAH_TURNO,.F.)'
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM	:= "JAR->JAR_CODCUR"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JAR_CODCUR,"JAH_DESC")'
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "03"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM	:= "JAR->JAR_ANOLET"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "04"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM	:= "JAR->JAR_HABILI"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "05"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JAR_HABILI,"JDK_DESC")'
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "06"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM	:= "JAR->JAR_PERLET"
	SXB->( msUnlock() )
	
	RecLock("SXB",.T.)
	SXB->XB_ALIAS   := "JBN"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "07"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM	:= "JAR->JAR_DPERLE"
	SXB->( msUnlock() )
endif

//Altera o X3_F3 do campo JBN_CODCUR para a Consulta Padrão 'JBN'
SX3->( dbSeek( "JBN_CODCUR" ) )

if SX3->( dbSeek( "JBN_CODCUR" ) ) .and. SX3->X3_F3 <> "JBN"
	RecLock("SX3",.F.)
	SX3->X3_F3 := "JBN"
	SX3->(MsUnlock())
endif

SX6->(dbSetOrder(1))
if SX6->(dbSeek(xFilial("SX6") + "MV_ACTURSL"))
	RecLock("SX6", .F.)
	SX6->X6_DESCRIC	:= "Parametro que permite alocar mais de uma turma"
	SX6->X6_DESC1	:= "por sala. .T. não permite e .F. para permitir"
	MsUnLock()
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC280VLDTUR  ³ Autor ³ WILKER VALLADARES   ³ Data ³ 16/11/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida chave na tabela JBO            				        ³±±
±±³          ³Chamada a partir do VALID                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³EXPL1 - Indica se esta funcao esta sendo chamada da funcao de ³±±
±±³          ³validacao da linha (ACA280LOK)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA280                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC280VLDTUR( lLinOk ) 

Local lRet     := .T.           
Local nAchou   := 0

Default lLinOk := .F.

nAchou := aScan( aCols, { |x| x[1] == If( lLinOk, GDFieldGet("JBO_TURMA"), M->JBO_TURMA ) } )
        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se achou no aCols e nao eh a linha de edicao atual, nao permite incluir a turma ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nAchou # 0 .And. nAchou # n .And. !GDDeleted(nAchou) .And. !GDDeleted(n)
	// Problema ### Turma ja cadastrada
	Aviso( STR0018, STR0020, {"Ok"})
	lRet := .F.
EndIf      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se estiver digitando a turma e for diferente da turma anterior, nao permite alterar se jah existir na base de dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. ! lLinOk .And. GDFieldGet("JBO_TURMA") # M->JBO_TURMA 

	JBO->( dbSetOrder( 1 ) )
	If JBO->( MsSeek( xFilial("JBO") + M->( JBN_CODCUR + JBN_PERLET + JBN_HABILI ) + GDFieldGet("JBO_TURMA") ) ) 
		// Problema ### Esta turma nao pode ser alterada
		Aviso( STR0018, STR0021, {"Ok"})
		lRet := .F.
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac280SComp ³Autora ³ Solange Zanardi      ³ Data ³ 25/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Seleciona rocesso de compartilhamento do CV selecionado    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Chamado atraves de gatilho                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ac280SComp(cCursoV,cPerlet,cHabili)
Local aRet   := {}
Local cQuery := ""

cQuery := "SELECT JAR_FILIAL,JAR_CODCUR,JAR_PERLET,JAR_HABILI,JAR_OUTCUR,JAR_OUTPER,JAR_OUTHAB "
cQuery += "FROM " + RetSQLName("JAR") + " JAR "
cQuery += "WHERE "
cQuery += "JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND "
cQuery += "JAR.JAR_OUTCUR = '" + cCursoV 		+ "' AND "
cQuery += "JAR.JAR_OUTPER = '" + cPerLet 		+ "' AND "
cQuery += "JAR.JAR_OUTHAB = '" + cHabili 		+ "' AND "
cQuery += "D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY JAR_FILIAL,JAR_CODCUR,JAR_PERLET,JAR_HABILI "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

TRB->( DbGoTop() )
While TRB->( ! EoF() )
	Aadd( aRet, {TRB->JAR_FILIAL,TRB->JAR_CODCUR,TRB->JAR_PERLET,TRB->JAR_HABILI} )
	TRB->( DbSkip() )
enddo

TRB->( DbCloseArea() )

Return( aRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca280VOut ³Autora ³ Solange Zanardi      ³ Data ³ 27/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua validacao dos campos no compartilhamento de turmas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Chamado atraves de valid do SX3                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca280VOut(cConteudo,cCampo,nLinha)
Local aArea		:= GetArea()
Local lRet 		:= .T.
Local aHeadAux	:= aClone(aHeader)
Local aColsAux	:= aClone(aCols)       
Local nPosOutC	:= aScan( aHeadAux, { |x| Alltrim(x[2])=="JBO_OUTCUR" } )
Local nPosOutP	:= aScan( aHeadAux, { |x| Alltrim(x[2])=="JBO_OUTPER" } )
Local nPosOutH	:= aScan( aHeadAux, { |x| Alltrim(x[2])=="JBO_OUTHAB" } )
Local nPosOutT	:= aScan( aHeadAux, { |x| Alltrim(x[2])=="JBO_OUTTUR" } )

If !Empty(cConteudo)

	If cCampo == "JBO_OUTCUR" 
		cSeek := xFilial("JAR")+cConteudo
	ElseIf cCampo == "JBO_OUTPER"
		cSeek := xFilial("JAR")+aColsAux[nLinha,nPosOutC]+cConteudo
	ElseIf cCampo == "JBO_OUTHAB"
		cSeek := xFilial("JAR")+aColsAux[nLinha,nPosOutC]+aColsAux[nLinha,nPosOutP]+cConteudo
	ElseIf cCampo == "JBO_OUTTUR"
		cSeek := xFilial("JAR")+aColsAux[nLinha,nPosOutC]+aColsAux[nLinha,nPosOutP]+aColsAux[nLinha,nPosOutH]+cConteudo
	EndIf
	
	DbSelectArea("JBO")
	DbSetOrder(1) //JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_TURMA
	If !DbSeek(cSeek)
		Help(' ', 1, 'REGNOIS')
		lRet := .F.
	EndIf
	
EndIf

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac280GvCur ³Autora ³ Solange Zanardi      ³ Data ³ 25/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processo de gravação dos cursos compartilhados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ac280GvCur(nOpc,cCodCur,cPerlet,cHabili,aCurComp)
Local aArea		:= GetArea()
Local lRet 		:= .F.
Local nFor		:= 0
Local lExiste	:= .T.

DbSelectArea("JBN")
DbSetOrder(1)

For nFor := 1 To Len(aCurComp)
	
	lExiste := DbSeek(xFilial("JBN")+aCurComp[nFor,2]+aCurComp[nFor,3]+aCurComp[nFor,4])
	
	If nOpc <> 5	//Se nao for exclusao incluir/alterar todos os itens tambem nos cursos que estao compartilhando do mesmo
		RecLock("JBN", If(lExiste,.F.,.T.) )
		JBN_FILIAL := XFilial("JBN")
		JBN_CODCUR := aCurComp[nFor,2]
		JBN_PERLET := aCurComp[nFor,3]
		JBN_HABILI := aCurComp[nFor,4]
		JBN_OUTCUR := cCodCur
		JBN_OUTPER := cPerlet
		JBN_OUTHAB := cHabili
		MsUnLock()
		lRet := .T.
	Else
		If lExiste
			RecLock("JBN",.F.)
			JBN->(DbDelete())
			MsUnLock()
			lRet := .T.
		EndIf
	EndIf
	
Next nFor

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac280GvCur ³Autora ³ Solange Zanardi      ³ Data ³ 25/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processo de gravação dos cursos compartilhados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ac280GvTur(nOpc,cCodCur,cPerlet,cHabili,cTurma,aCurComp)
Local aArea		:= GetArea()
Local lRet 		:= .F.
Local nFor		:= 0
Local lExiste	:= .T.

DbSelectArea("JBO")
DbSetOrder(1)

For nFor := 1 To Len(aCurComp)
	
	lExiste := DbSeek(xFilial("JBO")+aCurComp[nFor,2]+aCurComp[nFor,3]+aCurComp[nFor,4]+cTurma)
	
	If nOpc <> 5	//Se nao for exclusao incluir/alterar todos os itens tambem nos cursos que estao compartilhando do mesmo
		RecLock("JBO", If(lExiste,.F.,.T.) )
		JBO_FILIAL := xFilial("JBO")
		JBO_CODCUR := aCurComp[nFor,2]
		JBO_PERLET := aCurComp[nFor,3]
		JBO_HABILI := aCurComp[nFor,4]
		JBO_TURMA  := cTurma
		JBO_OUTCUR := cCodCur
		JBO_OUTPER := cPerlet
		JBO_OUTHAB := cHabili
		JBO_OUTTUR := cTurma
		MsUnLock()
		lRet := .T.
	Else
		If lExiste
			RecLock("JBO",.F.)
			JBO->(DbDelete())
			MsUnLock()
			lRet := .T.
		EndIf
	EndIf
	
Next nFor

RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC280TrTurºAutor  ³Rafael Rodrigues    º Data ³ 28/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Transfere a alocacao de uma turma inteira                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC280TrTur( cCodCur, cPerLet, cHabili, cTurma, cCurOri, cPerOri, cHabOri, cTurOri, cCurDes, cPerDes, cHabDes, cTurDes )
Local cQuery

//
// Se a alocacao de origem for a turma original (sem outcur), limpa as variaveis ORI para que a query encontre os dados
//
cCurOri	:= if( cCurOri+cPerOri+cHabOri+cTurOri == cCodCur+cPerLet+cHabili+cTurma, Space(TamSX3("JBE_OUTCUR")[1]), cCurOri )
cPerOri	:= if( cCurOri+cPerOri+cHabOri+cTurOri == cCodCur+cPerLet+cHabili+cTurma, Space(TamSX3("JBE_OUTPER")[1]), cPerOri )
cHabOri	:= if( cCurOri+cPerOri+cHabOri+cTurOri == cCodCur+cPerLet+cHabili+cTurma, Space(TamSX3("JBE_OUTHAB")[1]), cHabOri )
cTurOri	:= if( cCurOri+cPerOri+cHabOri+cTurOri == cCodCur+cPerLet+cHabili+cTurma, Space(TamSX3("JBE_OUTTUR")[1]), cTurOri )

/*
//
// O mesmo para a alocacao de destino:
// Se a alocacao de destino for a turma original (sem outcur), limpa as variaveis DES para que a gravacao seja correta
//
cCurDes	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cCodCur+cPerLet+cHabili+cTurma, Space(TamSX3("JBE_OUTCUR")[1]), cCurDes )
cPerDes	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cCodCur+cPerLet+cHabili+cTurma, Space(TamSX3("JBE_OUTPER")[1]), cPerDes )
cHabDes	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cCodCur+cPerLet+cHabili+cTurma, Space(TamSX3("JBE_OUTHAB")[1]), cHabDes )
cTurDes	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cCodCur+cPerLet+cHabili+cTurma, Space(TamSX3("JBE_OUTTUR")[1]), cTurDes )
*/

cQuery := "select distinct JBE_NUMRA "
cQuery += "  from "+RetSQLName("JBE")+" JBE "
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JBE_CODCUR = '"+cCodCur+"'"
cQuery += "   and JBE_PERLET = '"+cPerLet+"'"
cQuery += "   and JBE_HABILI = '"+cHabili+"'"
cQuery += "   and JBE_TURMA  = '"+cTurma +"'"
cQuery += "   and JBE_OUTCUR = '"+cCurOri+"'"
cQuery += "   and JBE_OUTPER = '"+cPerOri+"'"
cQuery += "   and JBE_OUTHAB = '"+cHabOri+"'"
cQuery += "   and JBE_OUTTUR = '"+cTurOri+"'"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "OUTCUR", .F., .F. )

while OUTCUR->( !eof() )
	ACTranManu( OUTCUR->JBE_NUMRA, cCodCur, cPerLet, cHabili, cTurma, cCodCur, cPerLet, cHabili, cTurma, .F./*lTemGrade*/, /*cTpTrans*/, /*lPermuta*/, /*cNumReq*/, .T. /*lOnlyLoc*/, cCurDes, cPerDes, cHabDes, cTurDes )
	OUTCUR->( dbSkip() )
end

OUTCUR->( dbCloseArea() )
dbSelectAreA("JA2")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac280Alo  ºAutor  ³Leandro Duarte      º Data ³  11/15/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Procedimento de analisar se a sala informada ja possui uma  º±±
±±º          ³turma informada utilizando o paramento MV_ACTURSL == .T.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ mp8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac280Alo()
Local lRet	:= .T.
Local cCodCur	:= 	iif(!INCLUI,JBO->JBO_CODCUR,M->JBN_CODCUR)
Local cPerlet	:= 	iif(!INCLUI,JBO->JBO_PERLET,M->JBN_PERLET)
Local cHabili	:= 	iif(!INCLUI,JBO->JBO_HABILI,M->JBN_HABILI)
Local lACTurSL	:= GetNewPar('MV_ACTURSL',.T.)
Local cCodLoc	:= GDFieldGet("JBO_CODLOC")
Local cCodPre	:= GDFieldGet("JBO_CODPRE")
Local cCodAnd	:= GDFieldGet("JBO_ANDAR")
Local cCodSal	:= GDFieldGet("JBO_CODSAL")
Local aAreaJAR	:= JAR->(GetArea())
Local dDatOri1	:= Posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_DATA1")
Local dDatOri2	:= Posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_DATA2")
Local cQuery1	:= ""
Local nCont		:= 0

IF (lACTurSL .AND. INCLUI) .OR. (lACTurSL .AND. ALTERA)
	cQuery1 := " SELECT JBO_CODCUR, JBO_PERLET, JBO_HABILI  "+CRLF
	cQuery1 += "   FROM "+RETSQLNAME("JBO")+" A				"+CRLF
	cQuery1 += "  WHERE A.JBO_FILIAL = '"+xFilial("JBO")+"'	"+CRLF
	cQuery1 += "    AND A.D_E_L_E_T_ <> '*'					"+CRLF
	cQuery1 += "    AND A.JBO_CODLOC = '"+cCodLoc+"'		"+CRLF
	cQuery1 += "    AND A.JBO_CODPRE = '"+cCodPre+"'		"+CRLF
	cQuery1 += "    AND A.JBO_ANDAR  = '"+cCodAnd+"'		"+CRLF
	cQuery1 += "    AND A.JBO_CODSAL = '"+cCodSal+"'		"+CRLF
	cQuery1 := ChangeQuery(cQuery1)
	
	IIF(SELECT('TRB_ANALI1')>0,TRB_ANALI1->(DBCLOSEAREA()),NIL)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery1),"TRB_ANALI1", .F., .T.)
	
	TRB_ANALI1->(DbEval({|| nCont++ }))
	
	TRB_ANALI1->(DbGotop())
	
	Processa({|| lRet := Analisa(nCont,dDatOri1,dDatOri2) })
	
	TRB_ANALI1->(DbClosearea())
	
ENDIF
Restarea(aAreaJAR)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Analisa   ºAutor  ³Leandro Duarte      º Data ³  11/15/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Anaisa se existe algum curso do mesmo periodo de aula       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ mp8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Analisa(nCont,dOrig1,dOrig2)
Local dDat1		:= stod('')
Local dDat2		:= stod('')
Local lRet		:= .T. 


ProcRegua( nCont )

WHILE TRB_ANALI1->(!EOF())
	IncProc(STR0048)
	dDat1	:= Posicione("JAR",1,xFilial("JAR")+TRB_ANALI1->(JBO_CODCUR+JBO_PERLET+JBO_HABILI),"JAR_DATA1")
	dDat2	:= Posicione("JAR",1,xFilial("JAR")+TRB_ANALI1->(JBO_CODCUR+JBO_PERLET+JBO_HABILI),"JAR_DATA2")
	// analisa se a data de inicio do curso que esta sendo criado a turma estiver contido no curso ja criado.
	// Caso estiver  bloqueia o cadastro
	if (dDat2 <= dOrig2 .and. dDat2 >= dOrig1) .or. (dDat1 >= dOrig1 .and. dDat1 <= dOrig2)
		Aviso(STR0040,STR0046,{STR0047})
		lRet := .F.
		exit
	endif
	TRB_ANALI1->(DbSkip())
END
Return(lRet)
                                            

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
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRotina 	:= 	{ 	{ STR0001,"AxPesqui" , 0, 1},; 		//"Pesquisar"
							{ STR0002,"ACA280Man", 0, 2},;		//"Visualizar"
							{ STR0003,"ACA280Man", 0, 3, 81},;	//"Incluir"
					  		{ STR0004,"ACA280Man", 0, 4, 82},;	//"Alterar"
							{ STR0005,"ACA280Man", 0, 5, 3},;	//"Excluir"
					  	  	{ STR0010,"ACA280Dup", 0, 3}}		//"Duplicar"


Return aRotina
