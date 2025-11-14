#INCLUDE "ACAA500.ch" 
#INCLUDE "PROTHEUS.CH"

/*                                              
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAA500  บ Autor ณ Gustavo Henrique   บ Data ณ  01/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Importacao de historico de alunos para a base de dados do  บฑฑ
ฑฑบ          ณ GE.                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObjetivo  ณ Permitir que sejam digitados os dados dos alunos, curso,   บฑฑ
ฑฑบ          ณ disciplinas, grade de aulas e apontamento de notas para    บฑฑ
ฑฑบ          ณ posteriormente ser gerado no sistema o historico do aluno  บฑฑ
ฑฑบ          ณ no curso.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA500()

Local aCores 	  :={;
{ "JGL_STATUS == '1'", "BR_VERMELHO" },;		// Pendente
{ "JGL_STATUS == '2'", "BR_VERDE"    } }		// Processado

Private lExistJGN := TCCanOpen(RetSqlName("JGN"))
Private lCodCur   := (JGL->(FieldPos("JGL_CODCUR")) > 0)  // verifica se existe o campo criado na base
Private lSitFim   := (JGL->(FieldPos("JGL_SITFIM")) > 0)  // verifica se existe o campo criado na base

PRIVATE aMedFi		:= {}
Private cCadastro := OemToAnsi( STR0001 )
Private lAvaliac	:= getnewpar("MV_HISAVA",.F.)
Private aRotina   := MenuDef(lExistJGN)
Private lGAvaAutom:= .f.
Private cTipomens := "" 
Private nQtdMax   := 0 

SX2->( dbSetOrder( 1 ) )
SX3->( dbSetOrder( 1 ) )

If SX2->( !dbSeek( "JGL" ) ) .Or. SX3->( !dbSeek( "JGL" ) )
	// Atencao ### As tabelas JGL e JGM sใo necessแrias para a utiliza็ใo desta rotina. O dicionแrio de dados deve ser atualizado com a estrutura destas tabelas.
	Aviso( STR0011, STR0018, { "Ok" } )
	Return NIL
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjusta o dicionario de dados.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX()

ACmBrowse( 6, 1,22,75,"JGL",,,,,,aCores )

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA500Inc บ Autor ณ Gustavo Henrique   บ Data ณ  01/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณManutencao da Digitacao de Historicos                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณACA500Inc( ExpC1, ExpN1, ExpN2 )                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1: Alias do cabecalho  								  บฑฑ
ฑฑบ          ณEXPN1: Recno do cabecalho 								  บฑฑ
ฑฑบ          ณEXPN2: Opcao do arotina                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA500                                                     บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA500Inc( cAlias, nReg, nOpc )

Local oMainWnd
Local oDlg

Local aSize		:= MsAdvSize(, .F., 430 )
Local aInfo		:= {}
Local aObjects	:= {}
Local aUser		:= {}
Local aPosObj	:= {}
Local aButtons  := {}
Local cCampo	:= ""
Local cUserID	:= ""
Local cNumDig   := ""
Local nCont		:= 0
Local nUsado	:= 0
Local nOpcA		:= 0
Local nSaveSX8  := GetSX8Len()

Private oGetdados
Private oMsMGet

Private aHeader	:= {}
Private aCols	:= {}
Private aTela[0][0]
Private aGets[0]
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se pode excluir o departamento ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If JGL->JGL_STATUS == "2" .And. nOpc # 2 .And. nOpc # 3 .And. nOpc # 6
	// Atencao ### Esta digitacao de historico ja foi processada e nao pode ser alterada ou excluida.
	Aviso( STR0011, STR0013, { "Ok" } )
	Return .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa variaveis da a MsMGet para cadastro de departamentos ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JGL")
While ( !Eof() .And. SX3->X3_ARQUIVO == "JGL" )
	If x3uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
		cCampo := SX3->X3_CAMPO
		If ( SX3->X3_CONTEXT == "V"  .Or. (nOpc == 3) )
			M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
		ElseIf AllTrim( cCampo ) == "JGL_NUM"
			If nOpc == 6		// Replicar
				M->&(cCampo) := GetSX8Num( "JGL", "JGL_NUM" )
			Else
				M->&(cCampo) := JGL->(FieldGet(FieldPos(SX3->X3_CAMPO)))
			EndIf
		Else
			M->&(cCampo) := JGL->(FieldGet(FieldPos(SX3->X3_CAMPO)))
		EndIf
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta o aCols e aHeader para os usuarios do departamento ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JGM")

While !Eof() .and. SX3->X3_ARQUIVO == "JGM"
	If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
		nUsado++
		Aadd(aHeader,{Trim(X3Titulo()),;
		SX3->X3_CAMPO		,;
		SX3->X3_PICTURE	,;
		SX3->X3_TAMANHO	,;
		SX3->X3_DECIMAL	,;
		SX3->X3_VALID		,;
		SX3->X3_USADO		,;
		SX3->X3_TIPO		,;
		SX3->X3_ARQUIVO	,;
		SX3->X3_CONTEXT 	} )
	EndIf
	dbSkip()
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta o aCols.                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea( "JGM" )
dbSetOrder( 1 )

cNumDig := If( nOpc == 6, JGL->JGL_NUM, M->JGL_NUM )

If dbSeek( xFilial( "JGM" ) + cNumDig )
	Do While !EoF() .and. JGM_NUM == cNumDig
		Aadd(aCols,Array(nUsado+1))
		For nCont := 1 To nUsado
			cCampo := Alltrim(aHeader[nCont,2])
			If aHeader[nCont,10] # "V"
				aCols[Len(aCols)][nCont] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols)][nCont] := CriaVar(cCampo)
			EndIf
		Next nCont
		aCols[Len(aCols)][nUsado+1] := .F.
		dbSkip()
	EndDo
Else
	Aadd(aCols,Array(nUsado+1))
	n := len(aCols)
	For nCont := 1 To nUsado
		If Upper(Alltrim(aHeader[nCont][2])) == "JGM_ITEM"
			aCols[1][nCont] := StrZero( 1, TamSX3("JGM_ITEM")[1] )
		Else
			aCols[1][nCont] := CriaVar(aHeader[nCont][2])
		Endif
	Next nCont
	aCols[1][nUsado+1] := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Divide a tela horizontalmente para os objetos enchoice e area para getdados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aObjects, { 200, 200, .T., .T. } ) // Enchoice
aAdd( aObjects, { 130, 130, .T., .T. } ) // GetDados

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[4], 1, 1 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

Aadd(aButtons, { 'NOTE', { || Ac500Disp(1) }, STR0015 } ) // "Alterar dados da Dispensa"
// Digitacao de Historico
DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0001 ) FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL

oMsMGet   := MsMGet():New( cAlias, nReg, If( nOpc == 7, 2, nOpc ), , , , , aPosObj[1], , 3, , , ,oDlg, , .T. )

oGetDados := MsGetDados():New( aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], If( nOpc == 6, 4, nOpc ),"ACA500LOk","ACA500TOk","+JGM_ITEM" , If(nOpc == 2,.F.,.T.) )
ACTIVATE MSDIALOG oDlg ON INIT ;
EnchoiceBar( oDlg, { || Iif(Obrigatorio(aGets,aTela) .And. oGetDados:TudoOk(),(nOpcA:=1,oDlg:End()),nOpcA:=0) },{|| oDlg:End() },, aButtons )

If nOpcA == 1
	Begin Transaction
	ACA500Grava( nOpc, nSaveSX8 )
	End Transaction
Else
	While GetSX8Len() > nSaveSX8
		IF lExistJGN .AND. (nOpc == 3 .or. nOpc == 5)  // so exclui a jgn quando for inclusใo e exclusใo
			DESGRVJDN()
		ENDIF
		RollBackSX8()
	End
EndIf

dbSelectArea( cAlias )

Return NIL

/*
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ ACA500Grava ณ Autor ณ Gustavo Henrique     ณ Data ณ 02/12/04 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Efetua gravacao ou exclui dados referentes ao cadastro da    |ฑฑ
ฑฑณ          ณ digitacao de historicos.                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ ACA500Grava(nOpc)					    				    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao,6-Replicar          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ ACAA500	        										    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACA500Grava( nOpc, nSaveSX8 )

Local lAtuDados  := .F.	// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local nInd       := 0		// Indexador de laco For/Next
Local nPosCpo	 := 0		// Posicao do campo no aCols
Local nCpo       := 0		// Indexador de laco For/Next para gravacao de campos
Local nExc		 := 0		// Numero de itens excluidos
Local nCposJGL   := JGL->( FCount() )
Local nCposJGM   := JGM->( FCount() )

If nOpc == 2 // Na visualizacao retorna
	Return .T.
EndIf

If nOpc <> 5
	
	JGL->( dbSetOrder( 1 ) )
	
	If JGL->( dbSeek( xFilial( "JGL" ) + M->JGL_NUM ) )
		RecLock( "JGL", .F. )
	Else
		RecLock( "JGL", .T. )
	EndIf
	
	If nOpc == 3 .Or. nOpc == 6 // Inclusao
		
		JGL->JGL_FILIAL := xFilial( "JGL" )
		JGL->JGL_STATUS := "1" // Pendente
		JGL->JGL_NUM    := M->JGL_NUM
		
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
		
	EndIf
	
	For nInd := 1 To nCposJGL
		If !AllTrim( JGL->( Field(nInd) ) ) $ "JGL_FILIAL|JGL_NUM|JGL_STATUS"
			JGL->( FieldPut( nInd, &("M->"+ JGL->( Field(nInd) )) ) )
		EndIf
	Next nInd
	
	JGL->(MsUnlock())
	
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inclusao/alteracao dos itens da digitacao de historico ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JGM->( dbSetOrder(1) )   		// Ordem: Numero + Item

If !Empty( aCols[ 1, GDFieldPos("JGM_PERLET") ] )
	
	For nInd := 1 To Len(aCols)
		
		if JGM->( dbSeek( xFilial("JGM") + M->JGL_NUM + GDFieldGet("JGM_ITEM", nInd) ) )
			
			RecLock("JGM",.F.)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSe o processamento for de Exclusao ou a linha do aCols estiver deletada ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If (nOpc == 5) .or. GDDeleted(nInd)
				JGM->( dbDelete() )
				nExc ++
			Else
				lAtuDados := .T.
			EndIf
			
		Else
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณInclui se a linha do aCols nao estiver deletada ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If !GDDeleted(nInd)
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณInclusao de registros e atualizacao de campos chaves ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				RecLock("JGM",.T.)
				
				JGM->JGM_FILIAL := xFilial("JGM")
				JGM->JGM_NUM    := M->JGL_NUM
				JGM->JGM_ITEM   := GDFieldGet("JGM_ITEM",nInd)
				
				lAtuDados := .T.
				
			EndIf
			
		EndIf
		
		If lAtuDados
			
			For nCpo := 1 To nCposJGM
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณGrava somente se o campo da estrutura existe no aColsณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If AllTrim(JGM->(Field(nCpo)))=="JGM_ITEM"
					JGM->(FieldPut(nCpo,StrZero(nInd-nExc,tamsx3("jgm_item")[1])))
				Else
					nPosCpo := GDFieldPos(JGM->(Field(nCpo)))
					If nPosCpo > 0
						JGM->(FieldPut(nCpo,aCols[nInd][nPosCpo]))
					EndIf
				Endif
				
			Next nCpo
			
			lAtuDados := .F.
			
			JGM->( MsUnLock() )
			
		EndIf
		
	Next nInd
	
EndIf

If nOpc == 5
	
	JGL->( dbSetOrder( 1 ) )
	
	If JGL->( dbSeek( xFilial( "JGL" ) + M->JGL_NUM ) )
		RecLock("JGL",.F.)
		JGL->( dbDelete() )
		JGL->( MsUnLock() )
	EndIf
	
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ ACA500Leg ณ Autor ณ Gustavo Henrique     ณ Data ณ 02/12/04  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Legenda                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA500                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACA500Leg()

// Digitacao de Historico ### Legenda
BrwLegenda( STR0001, STR0007, { { 'DISABLE', STR0008 },;  	// Pendente
{ 'ENABLE' , STR0009 } } )	// Processado

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ A500GerHis บ Autor ณ Gustavo Henrique  บ Data ณ  03/12/04  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Chama a rotina de gravacao do historico digitado           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA500                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500GerHis()

If JGL->JGL_STATUS == '2'	// Processado
	// Atencao ### Esta digitacao de historico ja foi processada. Selecione uma digitacao que esteja pendente.
	Aviso( STR0011, STR0012, { "Ok" } )
	Return
Endif

Processa( { || ACA500Proc(1) } )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ ACA500Proc บ Autor ณ Gustavo Henrique  บ Data ณ  03/12/04  บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Grava o historico digitado nas tabelas da base de dados    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA500                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA500Proc(nLoc)
Local dData1     := CtoD("")
Local dData2     := CtoD("")
Local dDtMat1    := CtoD("")
Local dDtMat2    := CtoD("")
Local cNumDig    := ""
Local cPerLet    := ""
Local cHabili    := ""
Local cCurso     := ""
Local cCodCur    := ""
Local cCodCalAca := ""
Local cDiscip	 := ""
Local cMes	     := "" 	// Variavel para calculo dos meses das datas
Local cTurma     := PadR("A",TamSX3("JBO_TURMA")[1])// Busca a informacao correta do tamanho do campo
Local nItem      := 0
Local nCargaJAY  := 0	// Carga horaria do periodo letivo
Local nCargaJAS  := 0	// Carga horaria do periodo letivo
Local nTCargaJAY := 0	// Carga horaria total do curso^
Local nTCargaJAS := 0	// Carga horaria total do curso^
Local nTotReg    := 0	// Total de linhas a serem processadas
Local nRegJGM    := 0	// Linha posicionada na tabela JGM
Local nItemJBL   := 0	// Itens da tabela da grade de aulas
Local nPosSituac := 0	// Indica a situacao de equivalencia correta para gravar no campo JC7_SITUAC
Local cQuery	 := ""
Local aPerLets	 := {}
Local nInd		 := 0
Local cCurVig    := "" // variavel que serแ utilizada para testar a informa็ใo digitada no campo codcur
Local lMvAltCur	 := GetNewPar("MV_ACDGHIS", .T. ) //Indica se pode alterar a grade do curso vigente
Local lAtuGrade	 := .T.	//Semaforo de controle
Local lOutCur    := .F.	//Flag de disciplina de outra grade
Local lNovoCur	 := .F.	//Indica a criacao ou nao de um curso vigente
Local aOutCur	 := {} 	//Armazena informacoes de outros cursos,
Local aDadosCur	 := {}
Local cChavPesq	 := ""	//Chave para pesquisa em tabelas de amarracao (JAS, JAY, JBQ, etc)
Local cChveSTur	 := ""	//Chave para pesquisa em tabelas de amarracao (JGN)
Local cChaveJC7	 := ""	//Chave para pesquisa na alocacao do aluno
Local nAvisoRsp	 := 0	//Resposta do usuario na caixa de dialogo
Local cDiaSem1	 := ""  // Verifica o dia da semana para a data de inicio do periodo do curso na tela "Digitacao do Historico"
Local cDiaSem2	 := ""  // Verifica o dia da semana para a data de termino do periodo do curso na tela "Digitacao do Historico"
Local cCodAva	 := Space(tamsx3("JBQ_CODAVA")[1])
Local lSeek		 := .t. // serve para achar o rfegistro de notas do aluno no sistema
Local lCadAva	 := .f.
Local lTipGrd	 := JAF->(FieldPos("JAF_TIPGRD")) > 0      
local nRecnoAt 
local cPerletAt  := ""
local cHabiliAt  := ""
local cTurmaAt   := ""
local cCodLocAt  := ""
local cCodPreAt  := ""
local cAndarAt   := ""
local cCodSalAt  := ""
local cDiaSemAt  := ""
local cHora1At   := "" 
Local nRecno1    := 0 
// Vetor de equivalencia entre os campos JBE_ATIVO e JGL_SITFIM
Local aAtivo    :=	{;
{ "1", "4" },;	// Trancado
{ "2", "5" },;	// Formado
{ "3", "6" },;	// Cancelado
{ "4", "7" },;	// Desistencia
{ "5", "8" },;	// Obito
{ "6", "9" },;	// Debitos Financeiros
{ "7", "A" },; 	// Integralizado
{ "8", "1" },; 	// Cursando
{ "9", "2" }}	// Ativo Nใo

// Indica o status de equivalencia correta para gravar no campo JBE_ATIVO
Local nPosAtivo := iif(lSitFim,aScan( aAtivo, { |x| x[1] == JGL->JGL_SITFIM } ),1)
Local cTipAval	:= '1'	// parametro default para deixar o tipo de avalia็ใo regular
Local lJCGItem	 	:= JCG->( FieldPos( "JCG_ITEM" ) > 0 ) //Verifica se existe o campo na base [Apont. de faltas por aula/professor]
Local lJCGMatprf 	:= JCG->( FieldPos( "JCG_MATPRF" ) > 0 ) //Verifica se existe o campo na base [Apont. de faltas por aula/professor]
Local cItemJCG 	 	:= if(lJCGItem, PadR("", TamSx3("JCG_ITEM")[1]), "")
Local lComponent:= TCCanOpen(RetSqlName("JHZ"))//Verifica se existe a implementacao de Componentes Curriculares
Local lJAE_PESO := JAE->( FieldPos("JAE_PESO") ) > 0 //Verifica se existe o campo JAE_PESO na base de dados

// Vetor de equivalencia entre os campos JC7_SITUAC e JGM_SITUAC
Private aSituac   :=	{;
{ "1", "2" },;	// 2=Aprovado
{ "2", "3" },;	// 3=Reprov.Nota
{ "3", "4" },;	// 4=Reprov.Falta
{ "4", "5" },;	// 5=Reprov.Exame
{ "5", "7" },;	// 7=Trancado
{ "6", "8" },;	// 8=Dispensado
{ "7", "9" },; // 9=Cancelado
{ "8", "1" },; // 1=Cursando
{ "9", "6" },; // 6=Exame
{ "A", "A" },;	// A=A Cursar
{ " ", " " }}
if lCodCur // se existir o campo armazena o valor do campo na variavel
	cCurVig := JGL->JGL_CODCUR
endif

JAF->( dbSetOrder( 1 ) )

JGM->( dbSetOrder( 1 ) )
JGM->( dbSeek( xFilial("JGM") + JGL->JGL_NUM ) )
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcurando por quantidade de registros na tabela JGM ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTotReg := A500TotJGM(jgl->jgl_num)

Begin Transaction
if nLoc == 1
	ProcRegua( nTotReg + 1 )
	IncProc()
else
	oProcess:SetRegua2(nTotReg + 1)
	oProcess:IncRegua2(STR0054+posicione("JA2",1,xfilial("JA2")+JGL->JGL_NUMRA,"JA2_NOME"))
endif

//Caso tenha o campo na base e tenha sido digitado um valor no codigo do curso vigente nใo cria o curso padrao
if !lCodCur .Or. (lCodCur .and. Empty( JGL->JGL_CODCUR ))
	
	// Cria um novo curso padrใo
	If !JAF->( dbSeek( xFilial("JAF") + JGL->( JGL_CURSO + JGL_VERSAO ) ) ) .Or. Empty( JGL->JGL_CURSO )
		
		cCurso := GetSXENum( "JAF", "JAF_COD" )
		
		RecLock( "JAF", .T. )
		
		JAF->JAF_FILIAL := xFilial( "JAF" )
		JAF->JAF_COD    := If( Empty( JGL->JGL_CURSO ), cCurso, JGL->JGL_CURSO )
		JAF->JAF_DESC   := JGL->JGL_DCURSO
		JAF->JAF_DESMEC := JGL->JGL_DCURSO
		JAF->JAF_AREA   := JGL->JGL_AREA
		JAF->JAF_CRIAVA := JGL->JGL_CRIAVA
		JAF->JAF_REGIME := JGL->JGL_REGIME
		JAF->JAF_ATIVO  := "1"
		JAF->JAF_VERSAO := "001"
		
		JAF->( MsUnlock() )
		
		ConfirmSX8()
	Endif
	
	//
	// Seleciona todos os cursos vigentes candidatos
	//
	cQuery := "select JAH_CODIGO "
	cQuery += "  from "+RetSQLName("JAH")
	cQuery += " where JAH_FILIAL = '"+xFilial("JAH")+"' "
	cQuery += "   and JAH_CURSO  = '"+JGL->JGL_CURSO+"' "
	cQuery += "   and JAH_VERSAO = '"+JGL->JGL_VERSAO+"' "
	if !Empty( JGL->JGL_UNIDAD )
		cQuery += "   and JAH_UNIDAD = '"+JGL->JGL_UNIDAD+"' "
	endif
	if !Empty( JGL->JGL_TURNO )
		cQuery += "   and JAH_TURNO  = '"+JGL->JGL_TURNO+"' "
	endif
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJAH", .T., .T. )
	
	//
	// Acumula todas as datas de periodos letivos da JGM numa matriz
	//
	JGM->( dbSeek( xFilial("JGM") + JGL->JGL_NUM ) )
	While JGM->( !EoF() .And. JGM_FILIAL+JGM_NUM == xFilial("JGM")+JGL->JGL_NUM )
		if aScan( aPerLets, {|x| x[1]+x[2]+dtos(x[3])+dtos(x[4]) == JGM->( JGM_PERLET+JGM_HABILI+dtos(JGM_DATA1)+dtos(JGM_DATA2) ) } ) == 0
			aAdd( aPerLets, { JGM->JGM_PERLET, JGM->JGM_HABILI, JGM->JGM_DATA1, JGM->JGM_DATA2 } )
		endif
		JGM->( dbSkip() )
	End
	
	//
	// Compara datas de duracao dos periodos para eleger um candidato
	//
	JAR->( dbSetOrder(1) )
	cCodCur := ""
	While Empty( cCodCur ) .and. QRYJAH->( !eof() )
		
		cCodCur := QRYJAH->JAH_CODIGO
		
		for nInd := 1 to len( aPerLets )
			if JAR->( dbSeek( xFilial("JAR")+cCodCur+aPerLets[nInd,1]+aPerLets[nInd,2] ) .and. ( JAR_DATA1 <> aPerLets[nInd,3]  .or. JAR_DATA2 <> aPerLets[nInd,4] ) )
				cCodCur := ""
				exit
			endif
		next nInd
		
		QRYJAH->( dbSkip() )
	end
	
	QRYJAH->( dbCloseArea() )
	dbSelectArea( "JGM" )		// Sempre apos um dbCloseArea, ative outro alias qualquer
	
	if Empty( cCodCur )
		
		cCodCur := GetSXENum( "JAH", "JAH_CODIGO" )
		lNovoCur := .T.
		
		RecLock( "JAH", .T. )
		
		JAH->JAH_FILIAL := xFilial("JAH")
		JAH->JAH_CODIGO := cCodCur
		JAH->JAH_CURSO  := JAF->JAF_COD
		JAH->JAH_VERSAO := If( Empty( JGL->JGL_CURSO ), "001", JGL->JGL_VERSAO )
		JAH->JAH_DESC   := JGL->JGL_DCURSO
		JAH->JAH_UNIDAD := JGL->JGL_UNIDAD
		JAH->JAH_TURNO  := JGL->JGL_TURNO
		JAH->JAH_GRUPO  := "001"	//
		JAH->JAH_TIPO   := "001"	// Normal
		JAH->JAH_STATUS := "2"	// Encerrado
		JAH->JAH_PRCSEL := "2"	// Nao
		JAH->JAH_MATSEQ := "1"  // Sim
		JAH->JAH_CCOMIT := "1"  // Sim
		JAH->JAH_HABOBR := "2"	// Nao
		JAH->JAH_AMG_   := "2"  // Nao
		JAH->JAH_VALOR  := "2"	// Nao
		
		JAH->( MsUnlock() )
		
		ConfirmSX8()
		
	Else
		JAH->( dbSeek( xFilial("JAH")+cCodCur ) )
	EndIf
	
endif


// caso o curso vigente tenha sido informado na digita็ใo do historico posiciona a jah
if lCodCur .and. !Empty(JGL->JGL_CODCUR)
	JAH->( dbSeek(xFilial("JAH") + cCurVig ) )
	JAF->( dbSeek(xFilial("JAF") + JAH->( JAH_CURSO + JAH_VERSAO ) ) )
endif

aPerlets := {}

JGM->( dbSeek( xFilial("JGM") + JGL->JGL_NUM ) )

While JGM->( !EoF() .And. JGM_FILIAL + JGM_NUM == xFilial("JGM") + JGL->JGL_NUM )
	if lCodCur
		cTurma		:= IIF(EMPTY(POSICIONE("JBO",1,XFILIAL("JBO")+ JGL->JGL_CODCUR + JGM->( JGM_PERLET + JGM_HABILI ),"JBO_TURMA")),PadR("A",TamSX3("JBO_TURMA")[1]),POSICIONE("JBO",1,XFILIAL("JBO")+ JGL->JGL_CODCUR + JGM->( JGM_PERLET + JGM_HABILI ),"JBO_TURMA"))
	else
		cTurma		:= PADR('A',TAMSX3("JBO_TURMA")[1])
	endif
	
	JA2->( dbSetOrder( 1 ) )
	JAY->( dbSetOrder( 1 ) )
	JAS->( dbSetOrder( 2 ) )
	JAE->( dbSetOrder( 1 ) )
	JAR->( dbSetOrder( 1 ) )
	JBC->( dbSetOrder( 3 ) )
	JBD->( dbSetOrder( 1 ) )
	JBE->( dbSetOrder( 1 ) )
	JBV->( dbSetOrder( 3 ) )
	JBQ->( dbSetOrder( 1 ) )
	JBL->( dbSetOrder( 1 ) )
	JD2->( dbSetOrder( 1 ) )
	if lExistJGN
	JGN->( dbSetOrder( 1 ) )
	endif
	JBS->( dbSetOrder( 1 ) )
	
	lAtuGrade	:= .T.
	lOutCur		:= .F.
	
	//Dados para gravacao - JBR, JBS, JCG, JCH
	aDadosCur := {}
	aAdd(aDadosCur, { JAH->JAH_CODIGO, JGM->JGM_PERLET, JGM->JGM_HABILI, cTurma })
	
	//Chaves para pesquisa
	cChavePesq := JAH->JAH_CODIGO + JGM->JGM_PERLET + JGM->JGM_HABILI + cTurma
	cChaveJC7  := cChavePesq
	
	//Chaves para pesquisa SEM A TURMA PARA AS AVALIAวีES
	cChveSTur := JAH->JAH_CODIGO + JGM->JGM_PERLET + JGM->JGM_HABILI
	lCadAva	  := lExistJGN .AND. lAvaliac
	
	if 	lCadAva .and. lExistJGN
		JGN->(DbSetOrder(1))
		JGN->(DBSEEK(xFilial("JGN")+JGL->JGL_NUM))
		JGN->(DbSetOrder(2))
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Caso as datas do perํodo letivo nใo estejam preenchidas, gera automaticamente um perํodo especํfico ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Empty( JGM->JGM_DATA1 )
		dData1  := DataValida( If( JGM->JGM_PERIOD == "01", CtoD( "01/02/" + JGM->JGM_ANOLET ), CtoD( "10/08/" + JGM->JGM_ANOLET ) ), .T. )
		dData2  := DataValida( If( JGM->JGM_PERIOD == "01", CtoD( "30/05/" + JGM->JGM_ANOLET ), CtoD( "30/11/" + JGM->JGM_ANOLET ) ), .T. )
	Else
		dData1  := JGM->JGM_DATA1
		dData2  := JGM->JGM_DATA2
	EndIf
	
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se devera gerar novos registros para itens nao encontradosณ
	//ณou procurar em outras turmas                                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If !lNovoCur .And. JAS->( !dbSeek( xFilial("JAS")+JAH->JAH_CODIGO+JGM->(JGM_PERLET+JGM_HABILI+JGM_CODDIS) ) ) .And. !lMvAltCur
		A500OutCur(JGL->JGL_NUMRA, JAH->JAH_CODIGO, JGM->JGM_CODDIS,JGM->JGM_ANOLET, JGM->JGM_PERIOD, @aOutCur)
		
		lAtuGrade := .F.
		
		If Len(aOutCur) == 0 //Nao encontrou a disciplina em outras grades
			// Gera uma disciplina externa para o aluno
			JAE->( dbSetOrder(1) )
			JAE->( dbSeek( xFilial("JAE")+JGM->JGM_CODDIS ) )
			
			nPosSituac	:= aScan( aSituac, { |x| x[1] == JGM->JGM_SITUAC } )
			cJD1Item	:= GetJD1Item( JGL->JGL_NUMRA, JAH->JAH_CODIGO, JGM->JGM_PERLET, JGM->JGM_HABILI )
			
			JD1->( dbSetOrder(2) )
			if JD1->( dbSeek( xFilial("JD1")+JGL->JGL_NUMRA+JAH->JAH_CODIGO+JGM->JGM_PERLET+JGM->JGM_HABILI+JGM->JGM_CODDIS ) )
				RecLock("JD1", .F.)
			else
				RecLock("JD1", .T.)
				JD1->JD1_FILIAL	:= xFilial("JD1")
				JD1->JD1_NUMRA	:= JGL->JGL_NUMRA
				JD1->JD1_CODCUR	:= JAH->JAH_CODIGO
				JD1->JD1_PERLET	:= JGM->JGM_PERLET
				JD1->JD1_HABILI	:= JGM->JGM_HABILI
				JD1->JD1_DISCIP	:= JGM->JGM_CODDIS
				JD1->JD1_DISEXT	:= JAE->JAE_DESC
				JD1->JD1_ITEM	:= cJD1Item
			endif
			JD1->JD1_CARGA	:= JAE->JAE_CARGA
			JD1->JD1_CODINS	:= JGM->JGM_CODINS
			JD1->JD1_TOTFAL	:= JGM->JGM_TOTFAL
			JD1->JD1_SITUAC := aSituac[ nPosSituac, 2 ]
			JD1->JD1_NOTA	:= JGM->JGM_MEDFIM
			JD1->JD1_CONCEI	:= JGM->JGM_MEDCON
			JD1->JD1_ANOMED	:= JGM->JGM_ANOLET
			JD1->JD1_CODINS	:= JGM->JGM_CODINS
			JD1->JD1_ANOINS	:= JGM->JGM_ANOINS
			JD1->JD1_TIPCUR	:= JGM->JGM_TIPCUR
			JD1->( MsUnlock() )
			
			if ExistBlock("AC500JD1")
				ExecBlock("AC500JD1",.F.,.F.)
			endif
		Else
			lOutCur	:= .T.
			
			aDadosCur := {}
			aAdd(aDadosCur, { aOutCur[1,1], aOutCur[1,2], aOutCur[1,3], aOutCur[1,4]  })
			cChavePesq := aOutCur[1,1] + aOutCur[1,2] + aOutCur[1,3] + aOutCur[1,4] //CodCur+Perlet+habili+Turma
			if !aOutCur[2,1] == Nil
				cChaveJC7  := JGL->JGL_NUMRA + aOutCur[2,1] + aOutCur[2,2] + aOutCur[2,3] + aOutCur[2,4] //CodCur+Perlet+habili+Turma
			endif
		Endif
	Endif
	
	//Atualizador de carga horaria. Esta nessa posicao
	nPosPerlet := aScan( aPerlets, { |x| x[1]+ x[2] == JGM->(JGM_PERLET+JGM_HABILI) } )
	If nPosPerLet == 0
		aAdd(aPerlets, { JGM->JGM_PERLET, JGM->JGM_HABILI, 0, 0 }) //PERLET, CARGA JAY, CARGA JAS
		nPosPerLet := Len(aPerlets)
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava a habilitacao na tabela JDK caso nao exista ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JDK->( !dbSeek( xFilial("JDK") + JGM->JGM_HABILI ) ) .AND. !EMPTY(JGM->JGM_HABILI)
		RecLock( "JDK", .T. )
		JDK->JDK_FILIAL := xFilial("JDK")
		JDK->JDK_CODIGO := JGM->JGM_HABILI
		JDK->JDK_DESC   := JGM->JGM_DHABIL
		JDK->( MsUnlock() )
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava periodos letivos do curso ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JAW->( !dbSeek( xFilial("JAW") + JAF->JAF_COD + JAF->JAF_VERSAO + JGM->JGM_PERLET + JGM->JGM_HABILI ) )
		RecLock( "JAW", .T. )
		JAW->JAW_FILIAL := xFilial("JAW")
		JAW->JAW_CURSO  := JAF->JAF_COD
		JAW->JAW_VERSAO := JAF->JAF_VERSAO
		JAW->JAW_ITEM   := JGM->JGM_PERLET
		JAW->JAW_PERLET := JGM->JGM_PERLET
		JAW->JAW_DPERLE := STR0024 + JGM->JGM_PERLET
		JAW->JAW_HABILI := JGM->JGM_HABILI
		JAW->( MsUnlock() )
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Cria calendario academico caso o mesmo nao exista na tabela JBV ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBV->( dbSetOrder( 3 ) )
	
	If ! JBV->( dbSeek( xFilial("JBV") + JGM->( JGM_ANOLET + JGM_PERIOD ) ) )
		
		cCodCalAca := GetSXENum( "JBV", "JBV_COD" )
		
		RecLock( "JBV", .T. )
		JBV->JBV_FILIAL := xFilial("JBV")
		JBV->JBV_COD    := cCodCalAca
		JBV->JBV_DESC   := STR0025 + "/" + JGM->( JGM_ANOLET + JGM_PERIOD )
		JBV->JBV_ANOLET := JGM->JGM_ANOLET
		JBV->JBV_PERLET := JGM->JGM_PERIOD
		JBV->JBV_ITEM   := "01"
		JBV->JBV_DTINI  := CtoD( "01/01/" + JGM->JGM_ANOLET )
		JBV->JBV_DTFIM  := CtoD( "01/01/" + JGM->JGM_ANOLET )
		JBV->JBV_TIPO   := "001"	// Ferias
		JBV->( MsUnlock() )
		
		ConfirmSX8()
		
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava periodos letivos do curso vigente ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JAR->( !dbSeek( xFilial("JAR") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI ) ) )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Calcula datas de matricula a partir das datas inicial e final do periodo letivo ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cMes := If( Month(dData1)-1 < 1, "12", StrZero( Month(dData1)-1, 2 ) )
		
		dDtMat1 := DataValida( CtoD( "10/" + cMes + "/" + If( Month(dData1)=1, StrZero(Val(JGM->JGM_ANOLET)-1,4), JGM->JGM_ANOLET ) ), .T. )
		dDtMat2	:= dData1
		
		JBV->( dbSeek( xFilial("JBV") + JGM->( JGM_ANOLET + JGM_PERIOD ) ) )
		
		RecLock( "JAR", .T. )
		
		JAR->JAR_FILIAL := xFilial("JAR")
		JAR->JAR_CODCUR := JAH->JAH_CODIGO
		JAR->JAR_PERLET := JGM->JGM_PERLET
		JAR->JAR_DPERLE := "PERIODO LETIVO " + JGM->JGM_PERLET
		JAR->JAR_HABILI := JGM->JGM_HABILI
		JAR->JAR_ANOLET := JGM->JGM_ANOLET
		JAR->JAR_PERIOD := JGM->JGM_PERIOD
		JAR->JAR_DATA1  := dData1
		JAR->JAR_DATA2  := dData2
		JAR->JAR_DTMAT1 := dDtMat1
		JAR->JAR_DTMAT2 := dDtMat2
		JAR->JAR_AULA1  := "2"
		JAR->JAR_AULA2  := "1"
		JAR->JAR_AULA3  := "2"
		JAR->JAR_AULA4  := "2"
		JAR->JAR_AULA5  := "2"
		JAR->JAR_AULA6  := "2"
		JAR->JAR_AULA7  := "2"
		JAR->JAR_DEPREP := "1"
		JAR->JAR_PERPRE := "1"
		JAR->JAR_APFALT := "3"
		JAR->JAR_FALTAS := "1"
		JAR->JAR_CALACA := JBV->JBV_COD
		JAR->JAR_CRIAVA := JGL->JGL_CRIAVA
		JAR->JAR_QTDVAG := 1000
		JAR->JAR_QTDLIV := 1000
		JAR->JAR_ALTGRA := "2"
		JAR->JAR_EXAME  := "2"
		JAR->JAR_COBMAT := "1"	// Sim
		JAR->( MsUnlock() )
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava a avaliacao do curso vigente como nota unicaou por avalia็ใo caso for digitadas as avalia็๕es ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JBQ->( !dbSeek( xFilial("JBQ") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI ) ) ) .and. !lCadAva 
		RecLock( "JBQ", .T. )
		JBQ->JBQ_FILIAL := xFilial("JBQ")
		JBQ->JBQ_CODCUR := JAH->JAH_CODIGO
		JBQ->JBQ_PERLET := JGM->JGM_PERLET
		JBQ->JBQ_HABILI := JGM->JGM_HABILI
		JBQ->JBQ_ITEM   := JGM->JGM_PERLET
		JBQ->JBQ_DATA   := DataValida( dData2 - If( dData2 - dData1 > 60, 40, 20 ), .T. )
		JBQ->JBQ_DATA2  := DataValida( dData2 - If( dData2 - dData1 > 60, 30, 10 ), .T. )
		JBQ->JBQ_CODAVA := "01"
		JBQ->JBQ_DESC   := "NOTA UNICA"
		JBQ->JBQ_TIPO   := "4"
		JBQ->JBQ_PESO   := 1
		JBQ->JBQ_CHAMAD := "2"
		JBQ->JBQ_EXASUB := "2"
		JBQ->JBQ_ATIVID := "2"
		JBQ->JBQ_DTAPON := DataValida( dData2, .T. )
		JBQ->( MsUnlock() )
	ELSEIF lExistJGN
		if JBQ->( !dbSeek( xFilial("JBQ") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI ) ) ) .and. lCadAva .AND. JGN->( dbSeek( xFilial("JGN") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI ) ) )
			cCodAva		:= JBQ->JBQ_CODAVA
			cDiscip		:= JGN->JGN_CODDIS
			WHILE JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI ) == JGN->(JGN_CODCUR + JGN_PERLET + JGN_HABILI) .AND. cDiscip	== JGN->JGN_CODDIS
				IF JBQ->JBQ_CODAVA != JGN->JGN_CODAVA
					RecLock( "JBQ", .T. )
					JBQ->JBQ_FILIAL := xFilial("JBQ")
					JBQ->JBQ_CODCUR := JAH->JAH_CODIGO
					JBQ->JBQ_PERLET := JGM->JGM_PERLET
					JBQ->JBQ_HABILI := JGM->JGM_HABILI
					JBQ->JBQ_ITEM   := JGN->JGN_ITEM
					JBQ->JBQ_DATA   := JGN->JGN_DATA1
					JBQ->JBQ_DATA2  := JGN->JGN_DATA2
					JBQ->JBQ_CODAVA := JGN->JGN_CODAVA
					JBQ->JBQ_DESC   := JGN->JGN_DESCAV
					JBQ->JBQ_TIPO   := JGN->JGN_TIPO
					JBQ->JBQ_PESO   := JGN->JGN_PESO
					JBQ->JBQ_CHAMAD := JGN->JGN_CHAMAD
					JBQ->JBQ_EXASUB := JGN->JGN_EXASUB
					JBQ->JBQ_ATIVID := JGN->JGN_ATIVID
					JBQ->JBQ_DTAPON := JGN->JGN_DTAPON
					JBQ->JBQ_CONSNC := JGN->JGN_CONSNC
					JBQ->( MsUnlock() )
					cCodAva		:= JBQ->JBQ_CODAVA
				ENDIF
				JGN->(DBSKIP())
			END
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณO Sistema deve obrigatoriamente gerar a Avalia็ใo nos casosณ
		//ณonde a JGN (Avalia็๕es Hist๓rico), nใo tenha sido digitada.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		elseif JBQ->( !dbSeek( xFilial("JBQ") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI ) ) ) .and. lCadAva
			cCodAva		:= JBQ->JBQ_CODAVA
			cDiscip		:= JGN->JGN_CODDIS			
			RecLock( "JBQ", .T. )
			JBQ->JBQ_FILIAL := xFilial("JBQ")
			JBQ->JBQ_CODCUR := JAH->JAH_CODIGO
			JBQ->JBQ_PERLET := JGM->JGM_PERLET
			JBQ->JBQ_HABILI := JGM->JGM_HABILI
			JBQ->JBQ_ITEM   := JGM->JGM_PERLET
			JBQ->JBQ_DATA   := DataValida( dData2 - If( dData2 - dData1 > 60, 40, 20 ), .T. )
			JBQ->JBQ_DATA2  := DataValida( dData2 - If( dData2 - dData1 > 60, 30, 10 ), .T. )
			JBQ->JBQ_CODAVA := "01"
			JBQ->JBQ_DESC   := "NOTA UNICA"
			JBQ->JBQ_TIPO   := "4"
			JBQ->JBQ_PESO   := 1
			JBQ->JBQ_CHAMAD := "2"
			JBQ->JBQ_EXASUB := "2"
			JBQ->JBQ_ATIVID := "2"
			JBQ->JBQ_DTAPON := DataValida( dData2, .T. ) 
			JBQ->JBQ_CONSNC := "2"
			JBQ->( MsUnlock() )	
			//Altera o tipo de Nota compatibilizando o lan็amento por Nota Unica na tabela JAS
			jas->( dbsetorder(2) )
			if jas->( dbSeek( xFilial("JAS")+jah->jah_codigo+jgm->(jgm_perlet+jgm_habili+jgm_coddis) ) ) 
				RecLock("jas", .f.)
				jas->jas_tipnot := "1" //Nota Unica	
				jas->( MsUnlock() )					
			endif			
		endif
	ELSEif !lCadAva .AND. JBQ->( !dbSeek( xFilial("JBQ") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI ) ) )
		RecLock( "JBQ", .T. )
		JBQ->JBQ_FILIAL := xFilial("JBQ")
		JBQ->JBQ_CODCUR := JAH->JAH_CODIGO
		JBQ->JBQ_PERLET := JGM->JGM_PERLET
		JBQ->JBQ_HABILI := JGM->JGM_HABILI
		JBQ->JBQ_ITEM   := JGM->JGM_PERLET
		JBQ->JBQ_DATA   := DataValida( dData2 - If( dData2 - dData1 > 60, 40, 20 ), .T. )
		JBQ->JBQ_DATA2  := DataValida( dData2 - If( dData2 - dData1 > 60, 30, 10 ), .T. )
		JBQ->JBQ_CODAVA := "01"
		JBQ->JBQ_DESC   := "NOTA UNICA"
		JBQ->JBQ_TIPO   := "4"
		JBQ->JBQ_PESO   := 1
		JBQ->JBQ_CHAMAD := "2"
		JBQ->JBQ_EXASUB := "2"
		JBQ->JBQ_ATIVID := "2"
		JBQ->JBQ_DTAPON := DataValida( dData2, .T. )
		JBQ->( MsUnlock() ) 
		//Altera o tipo de Nota compatibilizando o lan็amento por Nota Unica na tabela JAS
		jas->( dbsetorder(2) )
		if jas->( dbSeek( xFilial("JAS")+jah->jah_codigo+jgm->(jgm_perlet+jgm_habili+jgm_coddis) ) ) 
			RecLock("jas", .f.)
			jas->jas_tipnot := "1" //Nota Unica	
			jas->( MsUnlock() )					
		endif			
	EndIf
	if ExistBlock("AC500JBQ")
		ExecBlock("AC500JBQ",.F.,.F.)
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava cabecalho e itens das informacoes de turma x local do curso ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JBN->( !dbSeek(xFilial("JBN")+JAH->JAH_CODIGO+JGM->JGM_PERLET+JGM->JGM_HABILI) )
		RecLock( "JBN", .T. )
		JBN->JBN_FILIAL := xFilial("JBN")
		JBN->JBN_CODCUR := JAH->JAH_CODIGO
		JBN->JBN_PERLET := JGM->JGM_PERLET
		JBN->JBN_HABILI := JGM->JGM_HABILI
		JBN->( MsUnlock() )
	EndIf
	
	If JBO->( !dbSeek(xFilial("JBO")+JAH->JAH_CODIGO+JGM->(JGM_PERLET+JGM_HABILI)+cTurma) )
		
		JA5->( dbSeek( xFilial("JA5")+JGL->JGL_UNIDAD) )
		
		RecLock( "JBO", .T. )
		JBO->JBO_FILIAL := xFilial("JBO")
		JBO->JBO_CODCUR := JAH->JAH_CODIGO
		JBO->JBO_PERLET := JGM->JGM_PERLET
		JBO->JBO_HABILI := JGM->JGM_HABILI
		JBO->JBO_TURMA  := cTurma
		JBO->JBO_CODLOC := JGL->JGL_UNIDAD
		JBO->JBO_CODPRE := JA5->JA5_CODPRE
		JBO->JBO_ANDAR  := JA5->JA5_ANDAR
		JBO->JBO_CODSAL := JA5->JA5_CODSAL
		JBO->( MsUnlock() )
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava cabecalho da grade de aulas ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JBK->( !dbSeek(xFilial("JBK")+JAH->JAH_CODIGO+JGM->JGM_PERLET) )
		RecLock( "JBK", .T. )
		JBK->JBK_FILIAL := xFilial("JBK")
		JBK->JBK_CODCUR := JAH->JAH_CODIGO
		JBK->JBK_PERLET := JGM->JGM_PERLET
		JBK->JBK_HABILI := JGM->JGM_HABILI
		JBK->JBK_TURMA  := cTurma
		JBK->JBK_ATIVO  := "2"
		JBK->( MsUnlock() )
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava cabecalho da alocacao do aluno no curso, periodo letivo e habilitacao ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JBE->( !dbSeek( xFilial("JBE")+JGL->JGL_NUMRA+JAH->JAH_CODIGO+JGM->(JGM_PERLET+JGM_HABILI)+cTurma) )
		
		cMes := If(Month(dData1)-1 < 1, "12", StrZero( Month(dData1)-1, 2 ) )
		
		RecLock( "JBE", .T. )
		JBE->JBE_FILIAL := xFilial("JBE")
		JBE->JBE_NUMRA  := JGL->JGL_NUMRA
		JBE->JBE_CODCUR := JAH->JAH_CODIGO
		JBE->JBE_PERLET := JGM->JGM_PERLET
		JBE->JBE_HABILI := JGM->JGM_HABILI
		JBE->JBE_TURMA  := cTurma
		JBE->JBE_TIPO   := "1"	// Regular
		JBE->JBE_ATIVO  := "2"	// Nao
		JBE->JBE_SITUAC := "2"	// Matricula
		JBE->JBE_KITMAT := "1"	// Entregue
		JBE->JBE_BOLETO := StrTran( JBE->JBE_BOLETO, " ", "X" )
		JBE->JBE_ANOLET := JGM->JGM_ANOLET
		JBE->JBE_PERIOD := JGM->JGM_PERIOD
		JBE->JBE_DTMATR := dData1
     	if JBE->(FieldPos("JBE_SEQ")) > 0
		    JBE->JBE_SEQ    := ACSequence(JGL->JGL_NUMRA, JAH->JAH_CODIGO, JGM->JGM_PERLET, cTurma, JGM->JGM_HABILI)
    	endif 

		JBE->( MsUnlock() )
		
		if ExistBlock("AC500JBE")
			ExecBlock("AC500JBE",.F.,.F.)
		endif
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava as disciplinas dos periodos letivos e habilitacao definidos na JAW ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cNumDig  := JGM->JGM_NUM
	cPerLet  := JGM->JGM_PERLET
	cHabili  := JGM->JGM_HABILI
	nItem    := 0
	
	if nLoc == 1
		IncProc()
	else
		oProcess:IncRegua2(STR0054+posicione("JA2",1,xfilial("JA2")+JGL->JGL_NUMRA,"JA2_NOME"))
	endif
	nItem ++
	
	if lAtuGrade .and. JAY->( !dbSeek( xFilial("JAY") + JAF->JAF_COD + JAF->JAF_VERSAO + JGM->( JGM_PERLET + JGM_HABILI + JGM_CODDIS ) ) )
		
		JAE->( dbSeek( xFilial("JAE") + JGM->JGM_CODDIS ) )
		
		aPerlets[nPosPerlet, 3] += JAE->JAE_CARGA
		
		RecLock( "JAY", .T. )
		JAY->JAY_FILIAL := xFilial("JAY")
		JAY->JAY_CURSO  := JAF->JAF_COD
		JAY->JAY_VERSAO := JAF->JAF_VERSAO
		if !lComponent
			JAY->JAY_ITEM   := StrZero( nItem, 2 )
		endif
		JAY->JAY_PERLET := JGM->JGM_PERLET
		JAY->JAY_HABILI := JGM->JGM_HABILI
		JAY->JAY_CODDIS := JGM->JGM_CODDIS
		JAY->JAY_CARGA  := JAE->JAE_CARGA
		JAY->JAY_TIPO   := "2"  // Optativo
		JAY->JAY_CONSDP := "1"	// Sim
		JAY->JAY_STATUS := "2"	// Optativo
		if !lComponent
			JAY->JAY_ITEJAW := JGM->JGM_PERLET
		endif
		
		if lComponent //Tratamento para a melhoria de Componentes Curriculares
			
			//Retorna o numero do Componente e inclui os dados das disciplinas e componentes no cur. padrao e cur. vigente
			cComp := Ac500Comp(JGL->JGL_NUMRA,JAH->JAH_CODIGO,JAF->JAF_COD,JAF->JAF_VERSAO,JGM->JGM_PERLET,JGM->JGM_HABILI,JGM->JGM_CODDIS,JGM->JGM_DISCOM,JGM->JGM_CODMOD,JGM->JGM_ITEMOD,.F.)
			
			JAY->JAY_COMP   := cComp
			JAY->JAY_ITEMOD := JGM->JGM_ITEMOD
			JAY->JAY_PESO 	:= Iif(lJAE_PESO .And. JAE->JAE_PESO > 0, JAE->JAE_PESO, 1)
		endif
		
		JAY->( MsUnlock() )
		
	ElseIf lComponent .and. JAY->( dbSeek( xFilial("JAY") + JAF->JAF_COD + JAF->JAF_VERSAO + JGM->( JGM_PERLET + JGM_HABILI + JGM_CODDIS ) ) )
		//Inclui os componentes para o aluno na tabela JI6
		Ac500Comp(JGL->JGL_NUMRA,JAH->JAH_CODIGO,JAF->JAF_COD,JAF->JAF_VERSAO,JGM->JGM_PERLET,JGM->JGM_HABILI,JGM->JGM_CODDIS,JGM->JGM_DISCOM,JGM->JGM_CODMOD,JGM->JGM_ITEMOD,.T.)
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava disciplinas dos periodo letivos do curso vigente ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAtuGrade .and. JAS->( !dbSeek( xFilial("JAS") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI + JGM_CODDIS ) ) )
		aPerlets[nPosPerlet, 4] += JAE->JAE_CARGA
		
		RecLock( "JAS", .T. )
		JAS->JAS_FILIAL := xFilial("JAS")
		JAS->JAS_CODCUR := JAH->JAH_CODIGO
		if !lComponent
			JAS->JAS_ITEM   := StrZero( nItem, 2 )
		endif
		JAS->JAS_PERLET := JGM->JGM_PERLET
		JAS->JAS_HABILI := JGM->JGM_HABILI
		JAS->JAS_CODDIS := JGM->JGM_CODDIS
		JAS->JAS_CARGA  := JAE->JAE_CARGA
		JAS->JAS_TIPO   := "2"	// Optativo
		JAS->JAS_TIPNOT := "1"	// Nota Unica
		JAS->JAS_ESCDIA := "2"	// Nao
		JAS->JAS_DATA1  := dData1
		JAS->JAS_DATA2  := dData2
		JAS->JAS_AMG_   := "2"	// Nao
		
		if lComponent //Tratamento para a melhoria de Componentes Curriculares
			JAS->JAS_COMP   := cComp
			JAS->JAS_ITEMOD := JGM->JGM_ITEMOD
			JAS->JAS_PESO 	:= Iif(lJAE_PESO .And. JAE->JAE_PESO > 0, JAE->JAE_PESO, 1)
		endif
		
		JAS->( MsUnlock() )
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava grade de aulas por perํodo letivo e habilitacao ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAtuGrade .and. JBL->( !dbSeek( xFilial("JBL") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI + cTurma + JGM_CODDIS ) ) )
		
		cQuery := "Select Max( JBL_ITEM ) JBL_ITEM "
		cQuery += "  From "+RetSQLName("JBL")+" JBL "
		cQuery += " Where JBL_FILIAL = '"+xFilial("JBL")+"' "
		cQuery += "   and JBL_CODCUR = '"+JAH->JAH_CODIGO+"' "
		cQuery += "   and JBL_PERLET = '"+JGM->JGM_PERLET+"' "
		cQuery += "   and JBL_HABILI = '"+JGM->JGM_HABILI+"' "
		cQuery += "   and JBL_TURMA  = '"+cTurma+"' "
		cQuery += "   and JBL_DIASEM = '2' "
		cQuery += "   and D_E_L_E_T_ = ' ' "
		
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJBL", .T., .T. )
		
		if QRYJBL->( !eof() )
			nItemJBL := Val( QRYJBL->JBL_ITEM )+1
		else
			nItemJBL := 1
		endif
		
		QRYJBL->( dbCloseArea() )
		dbSelectArea("JGM")			// Depois de um dbCloseArea, sempre selecione outra area qualquer.
		
		JAR->( dbSeek( xFilial("JAR") + JAH->JAH_CODIGO + JGM->( JGM_PERLET + JGM_HABILI ) ) )
		JA5->( dbSeek( xFilial("JA5") + JGL->JGL_UNIDAD ) )
		JBC->( dbSeek( xFilial("JBC") + JGL->JGL_TURNO ) )
		JBD->( dbSeek( xFilial("JBD") + JBC->JBC_CODIGO ) )
		
		cDiaSem1 := Str(Dow(JAR->JAR_DATA1),1)
		cDiaSem2 := Str(Dow(JAR->JAR_DATA2),1)
		
		RecLock( "JBL", .T. )
		JBL->JBL_FILIAL := xFilial("JBL")
		JBL->JBL_CODCUR := JAH->JAH_CODIGO
		JBL->JBL_PERLET := JGM->JGM_PERLET
		JBL->JBL_HABILI := JGM->JGM_HABILI
		JBL->JBL_TURMA  := cTurma
		JBL->JBL_CODDIS := JGM->JGM_CODDIS
		JBL->JBL_ITEM   := StrZero( nItemJBL, 2 )
		JBL->JBL_DIASEM := "2"
		JBL->JBL_CODLOC := JA5->JA5_CODLOC
		JBL->JBL_CODPRE := JA5->JA5_CODPRE
		JBL->JBL_ANDAR  := JA5->JA5_ANDAR
		JBL->JBL_CODSAL := JA5->JA5_CODSAL
		JBL->JBL_CODHOR := JBC->JBC_CODIGO
		JBL->JBL_HORA1  := JBD->JBD_HORA1
		JBL->JBL_HORA2  := JBD->JBD_HORA2
		
		/* As duas linhas abaixo verificam se a data inicial e final do curso vigente caem numa segunda-feira.
		Se verdadeira as datas permanecem inalteradas, caso contrario na tabela JBL e calculado para a data
		inicial a primeira segunda-feira apos esta data, e para a data final a ultima segunda-feira antes da
		data final
		*/
		
		JBL->JBL_DATA1  := Iif(cDiaSem1 == "2", JAR->JAR_DATA1, JAR->JAR_DATA1 + (Iif(cDiaSem1 == "1", 1, 7 - Val(cDiaSem1) + 2)))
		JBL->JBL_DATA2  := Iif(cDiaSem2 == "2", JAR->JAR_DATA2, JAR->JAR_DATA2 - (Iif(cDiaSem2 == "1", 6, Val(cDiaSem2) - 2)))
		
		// Fim da alteracao
		
		JBL->JBL_REMUNE := "2"
		JBL->( MsUnlock() )
		if ExistBlock("AC500JBL")
			ExecBlock("AC500JBL",.F.,.F.)
		endif
		// Gravacao dos dados da grade diaria na grade de aulas, o que so acontecia quando a grade era semanal
		
		If lTipGrd .And. JAF->JAF_TIPGRD == "2" .And. JD2->(!DbSeek(xFilial("JD2") + JAH->JAH_CODIGO+JGM->JGM_PERLET+ JGM->JGM_HABILI+cTurma+"2"+StrZero(nItemJBL,2)))
			Reclock("JD2", .T.)
			JD2->JD2_FILIAL := xFilial("JD2")
			JD2->JD2_CODCUR := JAH->JAH_CODIGO
			JD2->JD2_PERLET := JGM->JGM_PERLET
			JD2->JD2_HABILI := JGM->JGM_HABILI
			JD2->JD2_TURMA  := cTurma
			JD2->JD2_CODDIS := JGM->JGM_CODDIS
			JD2->JD2_ITEM   := StrZero( nItemJBL, 2 )
			JD2->JD2_DIASEM := "2"
			JD2->JD2_CODLOC := JA5->JA5_CODLOC
			JD2->JD2_CODPRE := JA5->JA5_CODPRE
			JD2->JD2_ANDAR  := JA5->JA5_ANDAR
			JD2->JD2_CODSAL := JA5->JA5_CODSAL
			JD2->JD2_CODHOR := JBC->JBC_CODIGO
			JD2->JD2_HORA1  := JBD->JBD_HORA1
			JD2->JD2_HORA2  := JBD->JBD_HORA2
			JD2->JD2_REMUNE := "2"
			JD2->JD2_DATA   := JBL->JBL_DATA1
			JD2->( MsUnlock() )
			
			// Fim alteracao
			
		Endif
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava dispensa do aluno na disciplina caso exista ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JGM->JGM_SITDIS == "003"
		
		RecLock( "JCO", .T. )
		
		JCO->JCO_FILIAL := xFilial("JCO")
		JCO->JCO_NUMRA  := JGL->JGL_NUMRA
		JCO->JCO_CODCUR := JAH->JAH_CODIGO
		JCO->JCO_PERLET := JGM->JGM_PERLET
		JCO->JCO_HABILI := JGM->JGM_HABILI
		JCO->JCO_DISCIP := JGM->JGM_CODDIS
		JCO->JCO_CODINS := JGM->JGM_CODINS
		JCO->JCO_ANOINS := JGM->JGM_ANOINS
		
		If JCO->( FieldPos("JCO_TIPCUR") ) # 0
			JCO->JCO_TIPCUR := JGM->JGM_TIPCUR
		EndIf
		
		If JGL->JGL_CRIAVA == "1"
			JCO->JCO_MEDFIM := JGM->JGM_MEDFIM
		Else
			JCO->JCO_MEDCON := JGM->JGM_MEDCON
		EndIf
		
		JCO->( MsUnlock() )
		if ExistBlock("AC500JCO")
			ExecBlock("AC500JCO",.F.,.F.)
		endif
		
	ElseIf lAtuGrade
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava cabecalho de apontamento de notas para o curso, periodo letivo e habilitacao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IF lCadAva
			//JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI+JBQ_ITEM+DTOS(JBQ_DATA)
			JBQ->(DBSETORDER(1))
			IF JBQ->( dbSeek( xFilial("JBQ") + cChveSTur + "01" ) )
				WHILE cChveSTur == JBQ->(JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI)
					If ! JBR->( dbSeek( xFilial("JBR") + cChavePesq + JGM->JGM_CODDIS + JBQ->JBQ_CODAVA ) )
						RecLock( "JBR", .T. )
						
						JBR->JBR_FILIAL := xFilial("JBR")
						JBR->JBR_CODCUR := aDadosCur[1,1]
						JBR->JBR_PERLET := aDadosCur[1,2]
						JBR->JBR_HABILI := aDadosCur[1,3]
						JBR->JBR_TURMA  := aDadosCur[1,4]
						JBR->JBR_CODDIS := JGM->JGM_CODDIS
						JBR->JBR_CODAVA := JBQ->JBQ_CODAVA
						JBR->JBR_MATPRF	:= POSICIONE("JBL",1,XFILIAL("JBL")+cChavePesq+JGM->JGM_CODDIS,"JBL_MATPRF")
						JBR->( MsUnlock() )
						
					EndIf
					JBQ->(DBSKIP())
				ENDDO
			ENDIF
		ELSEIf ! JBR->( dbSeek( xFilial("JBR") + cChavePesq + JGM->JGM_CODDIS + '01' ) )
			RecLock( "JBR", .T. )
			
			JBR->JBR_FILIAL := xFilial("JBR")
			JBR->JBR_CODCUR := aDadosCur[1,1]
			JBR->JBR_PERLET := aDadosCur[1,2]
			JBR->JBR_HABILI := aDadosCur[1,3]
			JBR->JBR_TURMA  := aDadosCur[1,4]
			JBR->JBR_CODDIS := JGM->JGM_CODDIS
			JBR->JBR_CODAVA := "01"
			
			JBR->( MsUnlock() )
			
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava itens de apontamento de notas para as disciplinas do aluno no curso, periodo letivo e habilitacao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IF lCadAva .and. lExistJGN
				
			JBQ->( dbsetorder(1) )
			IF JBQ->( dbSeek( xFilial("JBQ") + cChveSTur) )				
			    while jbq->( !eof() .and. jbq_filial+jbq_codcur+jbq_perlet+jbq_habili == xFilial("JBQ") + cChveSTur )
					if jgn->( dbSeek( xFilial("JGN")+cChveSTur+jgm->jgm_coddis+jbq->jbq_codava+jgl->jgl_num ) )                                 
						while jgn->( !eof() .and. jgn_filial+jgn_codcur+jgn_perlet+jgn_habili+jgn_coddis+jgn_codava+jgn_num == xFilial("JGN")+cChveSTur+jgm->jgm_coddis+jbq->jbq_codava+jgl->jgl_num )
							lSeek	:= ! JBS->( dbSeek( xFilial("JBS")+cChavePesq+jgm->jgm_coddis+jbq->jbq_codava+jgl->jgl_numra ) )
							RecLock( "JBS", lSeek )
							JBS->JBS_FILIAL := xFilial("JBS")
							JBS->JBS_CODCUR := aDadosCur[1,1]
							JBS->JBS_PERLET := aDadosCur[1,2]
							JBS->JBS_HABILI := aDadosCur[1,3]
							JBS->JBS_TURMA  := aDadosCur[1,4]
							JBS->JBS_CODDIS := JGM->JGM_CODDIS
							JBS->JBS_CODAVA := JBQ->JBQ_CODAVA
							JBS->JBS_NUMRA  := JGL->JGL_NUMRA
							JBS->JBS_COMPAR := JGN->JGN_COMPAR
							JBS->JBS_DTAPON := JGN->JGN_DATA2
							JBS->JBS_OUTRAT := "2"
							If JGL->JGL_CRIAVA == "1"
								JBS->JBS_NOTA   := if(empty(JGN->JGN_NOTA),JGM->JGM_MEDFIM,JGN->JGN_NOTA)
							Else
								JBS->JBS_CONCEI := JGN->JGN_CONCEI
							EndIf
							JBS->( MsUnlock() )
							jgn->( dbskip() )
						end 
					elseif !jbs->( dbSeek( xFilial("JBS")+cChavePesq+jgm->jgm_coddis+JBQ->JBQ_CODAVA+jgl->jgl_numra ) )
						RecLock( "JBS", .T. )
						JBS->JBS_FILIAL := xFilial("JBS")
						JBS->JBS_CODCUR := aDadosCur[1,1]
						JBS->JBS_PERLET := aDadosCur[1,2]
						JBS->JBS_HABILI := aDadosCur[1,3]
						JBS->JBS_TURMA  := aDadosCur[1,4]
						JBS->JBS_CODDIS := JGM->JGM_CODDIS
						JBS->JBS_CODAVA := JBQ->JBQ_CODAVA
						JBS->JBS_NUMRA  := JGL->JGL_NUMRA
						JBS->JBS_COMPAR := "1"
						JBS->JBS_DTAPON := dData2
						JBS->JBS_OUTRAT := "2"						
						If JGL->JGL_CRIAVA == "1"
							JBS->JBS_NOTA   := JGM->JGM_MEDFIM
						Else
							JBS->JBS_CONCEI := JGM->JGM_MEDCON
						EndIf						
						JBS->( MsUnlock() )                    
					endif
					jbq->( dbskip() )
				end
			ELSEIf ! JBS->( dbSeek( xFilial("JBS") + cChavePesq +  JGM->JGM_CODDIS + "01"  + JGL->JGL_NUMRA ) )
				
				RecLock( "JBS", .T. )
				JBS->JBS_FILIAL := xFilial("JBS")
				JBS->JBS_CODCUR := aDadosCur[1,1]
				JBS->JBS_PERLET := aDadosCur[1,2]
				JBS->JBS_HABILI := aDadosCur[1,3]
				JBS->JBS_TURMA  := aDadosCur[1,4]
				JBS->JBS_CODDIS := JGM->JGM_CODDIS
				JBS->JBS_CODAVA := "01"
				JBS->JBS_NUMRA  := JGL->JGL_NUMRA
				JBS->JBS_COMPAR := "1"
				JBS->JBS_DTAPON := dData2
				JBS->JBS_OUTRAT := "2"
				
				If JGL->JGL_CRIAVA == "1"
					JBS->JBS_NOTA   := JGM->JGM_MEDFIM
				Else
					JBS->JBS_CONCEI := JGM->JGM_MEDCON
				EndIf
				
				JBS->( MsUnlock() )
			ENDIF
		ELSEIf ! JBS->( dbSeek( xFilial("JBS") + cChavePesq +  JGM->JGM_CODDIS + "01"  + JGL->JGL_NUMRA ) )
			
			RecLock( "JBS", .T. )
			JBS->JBS_FILIAL := xFilial("JBS")
			JBS->JBS_CODCUR := aDadosCur[1,1]
			JBS->JBS_PERLET := aDadosCur[1,2]
			JBS->JBS_HABILI := aDadosCur[1,3]
			JBS->JBS_TURMA  := aDadosCur[1,4]
			JBS->JBS_CODDIS := JGM->JGM_CODDIS
			JBS->JBS_CODAVA := "01"
			JBS->JBS_NUMRA  := JGL->JGL_NUMRA
			JBS->JBS_COMPAR := "1"
			JBS->JBS_DTAPON := dData2
			JBS->JBS_OUTRAT := "2"
			
			If JGL->JGL_CRIAVA == "1"
				JBS->JBS_NOTA   := JGM->JGM_MEDFIM
			Else
				JBS->JBS_CONCEI := JGM->JGM_MEDCON
			EndIf
			
			JBS->( MsUnlock() )
		ENDIF
		if ExistBlock("AC500JBS")
			ExecBlock("AC500JBS",.F.,.F.)
		endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava cabecalho de apontamento de faltas para o curso, periodo letivo e habilitacao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 		JCG->(dbSetOrder(1))
 		        
		If ! JCG->( dbSeek( xFilial("JCG") + cChavePesq +  DtoS( dData2 ) + IIf(JCG->(FieldPos("JCG_ITEM"))>0,Space(TamSX3("JCG_ITEM")[1]),"") + JGM->JGM_CODDIS  + "01" ) )
			
			RecLock( "JCG", .T. )
			JCG->JCG_FILIAL := xFilial("JCG")
			JCG->JCG_CODCUR := aDadosCur[1,1]
			JCG->JCG_PERLET := aDadosCur[1,2]
			JCG->JCG_HABILI := aDadosCur[1,3]
			JCG->JCG_TURMA  := aDadosCur[1,4]
			JCG->JCG_DATA   := dData2
			JCG->JCG_DISCIP := JGM->JGM_CODDIS
			JCG->JCG_CODAVA := "01"
			JCG->JCG_TIPO   := "3"
			JCG->( MsUnlock() )
			
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava itens de apontamento de faltas para o curso, periodo letivo e habilitacao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JBC->( dbSeek( xFilial("JBC") + JGL->JGL_TURNO  ) )
		JBD->( dbSeek( xFilial("JBD") + JBC->JBC_CODIGO ) )
		JCH->( dbSetOrder(3) )
		If ! JCH->( dbSeek( xFilial("JCH") + cChavePesq + JGM->JGM_CODDIS + "01" + JGL->JGL_NUMRA ) )
			RecLock( "JCH", .T. )
			JCH->JCH_FILIAL := xFilial("JCH")
			JCH->JCH_NUMRA  := JGL->JGL_NUMRA
			JCH->JCH_CODCUR := aDadosCur[1,1]
			JCH->JCH_PERLET := aDadosCur[1,2]
			JCH->JCH_HABILI := aDadosCur[1,3]
			JCH->JCH_TURMA  := aDadosCur[1,4]
			JCH->JCH_DATA   := dData2
			JCH->JCH_DISCIP := JGM->JGM_CODDIS
			JCH->JCH_HORA1  := JBD->JBD_HORA1
			JCH->JCH_TIPO   := "1"
			JCH->JCH_QTD    := JGM->JGM_TOTFAL
			JCH->JCH_CODAVA := "01"
			JCH->( MsUnlock() )
			
		Else
			
			RecLock( "JCH", .F. )
			JCH->JCH_QTD    := JGM->JGM_TOTFAL
			JCH->(MsUnlock())
			
		EndIf
		if ExistBlock("AC500JCH")
			ExecBlock("AC500JCH",.F.,.F.)
		endif
	EndIf
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava disciplinas em que o aluno estah alocado no curso ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lAtuGrade .and. JC7->( !dbSeek( xFilial("JC7") + cChaveJC7 + JGM->JGM_CODDIS ) )
				
		nPosSituac := aScan( aSituac, { |x| x[1] == JGM->JGM_SITUAC } )
		
		JBC->( dbSeek( xFilial("JBC") + JGL->JGL_TURNO  ) )
		JBD->( dbSeek( xFilial("JBD") + JBC->JBC_CODIGO ) )
		JA5->( dbSeek( xFilial("JA5") + JGL->JGL_UNIDAD ) )
		
		nRecnoAt  := jc7->( recno() ) //Salva o recno em questใo para posterior retomada - Evita o disposicionamento de registro
		cPerletAt := if(!lOutCur,JGM->JGM_PERLET,aOutCur[2,2] )
		cHabiliAt := if(!lOutCur,JGM->JGM_HABILI,aOutCur[2,3] )
		cTurmaAt  := if(!lOutCur,cTurma,aOutCur[2,4] )
		cCodLocAt := if(!lOutCur,JA5->JA5_CODLOC,aOutCur[1,5] ) 
		cCodPreAt := if(!lOutCur,JA5->JA5_CODPRE,aOutCur[1,6] )
		cAndarAt  := if(!lOutCur,JA5->JA5_ANDAR,aOutCur[1,7] ) 
		cCodSalAt := if(!lOutCur,JA5->JA5_CODSAL,aOutCur[1,8] )
		cDiaSemAt := if(!lOutCur,"2",aOutCur[1,9] )
		cHora1At  := if(!lOutCur,JBD->JBD_HORA1,aOutCur[1,11] )    
		if !lOutCur
			jc7->( dbsetorder(1) ) //Grade Ativa do Aluno  
			if jc7->(fieldpos("JC7_SEQ")) > 0
				lSeek := jc7->( dbseek( xfilial("JC7")+jgl->jgl_numra+jah->jah_codigo+jgm->jgm_perlet+jgm->jgm_habili+cTurma+jgm->jgm_coddis+cCodLocAt+cCodPreAt+cAndarAt+cCodSalAt+cDiaSemAt+cHora1At+jbe->jbe_seq ) )
			else                                                                                                                                                                                                       
				lSeek := jc7->( dbseek( xfilial("JC7")+jgl->jgl_numra+jah->jah_codigo+jgm->jgm_perlet+jgm->jgm_habili+cTurma+jgm->jgm_coddis+cCodLocAt+cCodPreAt+cAndarAt+cCodSalAt+cDiaSemAt+cHora1At ) )
			endif	
		else
			jc7->( dbsetorder(8) ) //Outras Grades Curriculares  
			lSeek := jc7->( dbseek( xfilial("JC7")+jgl->jgl_numra+jah->jah_codigo+jgm->jgm_perlet+jgm->jgm_habili+cTurma+jgm->jgm_coddis ) )
		endif
		
		RecLock( "JC7", !lSeek )
		
		JC7->JC7_FILIAL := xFilial("JC7")
		JC7->JC7_NUMRA  := JGL->JGL_NUMRA
		JC7->JC7_CODCUR := JAH->JAH_CODIGO
		JC7->JC7_PERLET := cPerletAt
		JC7->JC7_HABILI := cHabiliAt
		JC7->JC7_TURMA  := cTurmaAt
		JC7->JC7_DISCIP := JGM->JGM_CODDIS
		JC7->JC7_CODLOC := cCodLocAt
		JC7->JC7_CODPRE := cCodPreAt
		JC7->JC7_ANDAR  := cAndarAt
		JC7->JC7_CODSAL := cCodSalAt
		JC7->JC7_DIASEM := cDiaSemAt
		JC7->JC7_SITDIS := JGM->JGM_SITDIS
		JC7->JC7_SITUAC := aSituac[ nPosSituac, 2 ]
		JC7->JC7_CODHOR := if(!lOutCur, JBC->JBC_CODIGO, aOutCur[1,10] )
		JC7->JC7_HORA1  := cHora1At
		JC7->JC7_HORA2  := if(!lOutCur, JBD->JBD_HORA2, 	aOutCur[1,12] )
		
		If JC7->( FieldPos( "JGM_TIPCUR" ) ) # 0
			JC7->JC7_TIPCUR := JGM->JGM_TIPCUR
		EndIf                                      
  		If JC7->(FieldPos("JC7_SEQ")) > 0
		   JC7->JC7_SEQ    := JBE->JBE_SEQ
	    EndIf

		If Len(aOutCur) > 0
			JC7->JC7_OUTCUR := aOutCur[1,1]
			JC7->JC7_OUTPER := aOutCur[1,2]
			JC7->JC7_OUTHAB := aOutCur[1,3]
			JC7->JC7_OUTTUR := aOutCur[1,4]
		Endif
		IF lCadAva
			JC7->( MsUnlock() ) 
			if !aSituac[nPosSituac,2] $ "1/7/9/A"
				 cTipAval	:= ultimJBQ(cChveSTur,JC7->JC7_DISCIP)
				 AADD(aMedFi,{JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, {{JC7->JC7_NUMRA,'2'}}, cTipAval, .F., 4, JGM->(JGM_FILIAL+JGM_NUM+JGM_ITEM+JGM_PERLET+JGM_HABILI),JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP)})
			endif
		else
			If JGL->JGL_CRIAVA == "1"
				JC7->JC7_MEDFIM := JGM->JGM_MEDFIM
			Else
				JC7->JC7_MEDCON := JGM->JGM_MEDCON
			EndIf
			JC7->( MsUnlock() )
		endif
		if ExistBlock("AC500JC7")
			ExecBlock("AC500JC7",.F.,.F.)
		endif 	  
		//Altera o tipo de Nota compatibilizando o lan็amento por Nota Unica na tabela JAS  
		if cTipAval == "4"
			jas->( dbsetorder(2) )
			if jas->( dbSeek( xFilial("JAS")+jah->jah_codigo+jgm->(jgm_perlet+jgm_habili+jgm_coddis) ) ) 
				RecLock("jas", .f.)
				jas->jas_tipnot := "1" //Nota Unica	
				jas->( MsUnlock() )					
			endif			 
		endif				
		jc7->( dbgoto(nRecnoAt) ) //Retomando o posicionamento da grava็ใo
	ElseIf lAtuGrade
		
		nPosSituac := aScan( aSituac, { |x| x[1] == JGM->JGM_SITUAC } )
		
		RecLock( "JC7", .F. )
		
		JC7->JC7_SITDIS := JGM->JGM_SITDIS
		JC7->JC7_PERLET := JGM->JGM_PERLET
		JC7->JC7_HABILI := JGM->JGM_HABILI
		JC7->JC7_SITUAC := aSituac[ nPosSituac, 2 ]
		IF lCadAva
			JC7->( MsUnlock() )
			cTipAval	:= ultimJBQ(cChveSTur,JC7->JC7_DISCIP)
			AADD(aMedFi,{JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, {{JC7->JC7_NUMRA,'2'}}, cTipAval, .F., 4, JGM->(JGM_FILIAL+JGM_NUM+JGM_ITEM+JGM_PERLET+JGM_HABILI),JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP)})
		else
			If JGL->JGL_CRIAVA == "1"
				JC7->JC7_MEDANT	:= JC7->JC7_MEDFIM
				JC7->JC7_MEDFIM := JGM->JGM_MEDFIM
			Else
				JC7->JC7_MEDCON := JGM->JGM_MEDCON
			EndIf
			JC7->( MsUnlock() )
		endif
		if ExistBlock("AC500JC7")
			ExecBlock("AC500JC7",.F.,.F.)
		endif
		
	EndIf
	
	JGM->( dbSkip() )
	
EndDo
JA2->( dbSetOrder( 1 ) )
JAY->( dbSetOrder( 1 ) )
JAS->( dbSetOrder( 2 ) )
JAE->( dbSetOrder( 1 ) )
JAR->( dbSetOrder( 1 ) )
JBC->( dbSetOrder( 3 ) )
JBD->( dbSetOrder( 1 ) )
JBE->( dbSetOrder( 1 ) )
JBV->( dbSetOrder( 3 ) )
JBQ->( dbSetOrder( 1 ) )
JBL->( dbSetOrder( 1 ) )
JD2->( dbSetOrder( 1 ) )
if lExistJGN
JGN->( dbSetOrder( 1 ) )
endif
JBS->( dbSetOrder( 1 ) )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza carga horaria dos periodos letivos e acumula carga horaria total ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nInd := 1 to Len(aPerlets)
	//Itens curso padrao
	If aPerlets[nInd, 3] <> 0
		If JAW->(DbSeek(xFilial("JAW")+JAF->(JAF_COD + JAF_VERSAO) + aPerlets[nInd, 1] + aPerlets[nInd, 2])) .And. ;
			aPerlets[nInd, 3] <> JAW->JAW_CARGA
			RecLock("JAW", .F.)
			JAW->JAW_CARGA += aPerlets[nInd, 3]
			JAW->(MsUnlock())
		Endif
	Endif
	//Itens curso vigente
	If aPerlets[nInd, 4] <> 0
		If JAR->(DbSeek(xFilial("JAR")+JAH->JAH_CODIGO + aPerlets[nInd, 1] + aPerlets[nInd, 2])) .And. ;
			aPerlets[nInd, 4] <> JAR->JAR_CARGA
			RecLock("JAR", .F.)
			JAR->JAR_CARGA += aPerlets[nInd, 4]
			JAR->(MsUnlock())
		Endif
	Endif
Next Ind

cPerlet := ""
JAW->(DbSeek(xFilial("JAW")+JAF->(JAF_COD + JAF_VERSAO)))
While JAW->(!Eof()) .And. JAW->(JAW_FILIAL + JAW_CURSO + JAW_VERSAO) == xFilial("JAW")+JAF->(JAF_COD + JAF_VERSAO)
	If cPerlet <> JAW->JAW_PERLET
		cPerlet := JAW->JAW_PERLET
		nTCargaJAY += JAW->JAW_CARGA
	Endif
	JAW->(dbSkip())
End

cPerlet := ""
JAR->(DbSeek(xFilial("JAR")+JAH->JAH_CODIGO))
While JAR->(!Eof()) .And. JAR->(JAR_FILIAL+JAR_CODCUR) == xFilial("JAR") + JAH->JAH_CODIGO
	If cPerlet <> JAR->JAR_PERLET
		nTCargaJAS += JAR->JAR_CARGA
		cPerlet := JAR->JAR_PERLET
	Endif
	JAR->(DbSkip())
End
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza situacao do ultimo periodo letivo que o aluno cursou ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nRecno1 := A500Ultper(jgl->jgl_num)   

if !nRecno1 == 0         
	//Posiciona no recno para pegar o ultimo semestre cursado do Aluno
	jgm->( dbgoto(nRecno1) ) 
	cPerLet := JGM->JGM_PERLET
	cHabili := JGM->JGM_HABILI
endif

JBE->( dbSeek( xFilial("JBE") + JGL->JGL_NUMRA + JAH->JAH_CODIGO + cPerLet + cHabili + cTurma ) )

RecLock( "JBE", .F. )
JBE->JBE_ATIVO := Iif( Empty( nPosAtivo), StrZero( 2, Len( JBE->JBE_ATIVO ) ), aAtivo[ nPosAtivo, 2 ] )
JBE->( MsUnlock() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza status do aluno para efetivo ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
JA2->( dbSeek( xFilial("JA2") + JBE->JBE_NUMRA ) )

RecLock( "JA2", .F. )
JA2->JA2_STATUS := "1"
JA2->( MsUnlock() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza carga horaria total do curso padrao/vigente ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RecLock( "JAH", .F. )
JAH->JAH_CARGA := nTCargaJAS
JAH->( MsUnlock() )

RecLock( "JAF", .F. )
JAF->JAF_CARGA := nTCargaJAY
JAF->( MsUnlock() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza status da digitacao para processado ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RecLock( "JGL", .F. )
JGL->JGL_STATUS := "2"
JGL->( MsUnlock() )

if ExistBlock("AC500GRV")
	ExecBlock("AC500GRV",.F.,.F.,{JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA})
endif

End Transaction

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza status e as notas na tabela JGM  - Colocado fora do Transaction para gravar nas tabelas e o mesmo fazer o calculo    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
IF lCadAva
	MedFim500(aMedFi)
endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ AC500VlTur บ Autor ณ Gustavo Henrique บ Data ณ 08/12/04 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Valida se existe horario cadastrado para o turno        บฑฑ
ฑฑบ          ณ informado.                                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA500                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC500VlTur()

Local lRet := .T.

JBC->( dbSetOrder( 3 ) )

If ! JBC->( dbSeek( xFilial("JBC") + M->JGL_TURNO ) )
	
	// Atencao ### Nao foi encontrado nenhum horario para este turno. Atualize o cadastro de horarios para o turno informado.
	Aviso( STR0011, STR0014, { "Ok" } )
	lRet := .F.
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ f
ฑฑบ Programa  ณ AC500Disp บ Autor ณ Gustavo Henrique  บ Data ณ  09/12/04  บฑฑ
ฑฑฬอออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบ Descricao ณ Exibir a interface com os dados para dispensa da          บฑฑ
ฑฑบ           ณ disciplina.                                               บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Parametrosณ EXPC1 - Indica se estah sendo chamada do X3_VALID (0) ou  บฑฑ
ฑฑบ           ณ do botao na Enchoicebar (1)                               บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       ณ ACAA500                                                   บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac500Disp( nChamada )

Local aArea        := GetArea()
Local cSituacao    := ""
Local cDisciplina  := ""
Local cCodIns      := Space(6)
Local cConceito    := Space(TamSX3("JGM_MEDCON")[1])
Local cTipCur      := Space(3)
Local cDTipCu      := Space(30)
Local cAno         := Space(15)
Local cNomIns      := ""
Local lRet         := .T.
Local lConceito    := .T.
Local lNota        := .T.
Local nNota        := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Localiza os campos na GetDados.                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local nPosDisciplina := aScan(aHeader, { |x| x[2] == "JGM_CODDIS" })
Local nPosSitDis     := aScan(aHeader, { |x| x[2] == "JGM_SITDIS" })
Local nPosDesc       := aScan(aHeader, { |x| x[2] == "JGM_DSITDI" })
Local nPosMedCon     := aScan(aHeader, { |x| x[2] == "JGM_MEDCON" })
Local nPosTipCur     := aScan(aHeader, { |x| x[2] == "JGM_TIPCUR" })
Local nPosDTipCu     := aScan(aHeader, { |x| x[2] == "JGM_DTIPCU" })
Local nPosMedFim     := aScan(aHeader, { |x| x[2] == "JGM_MEDFIM" })
Local nPosSituac     := aScan(aHeader, { |x| x[2] == "JGM_SITUAC" })///
Local nPosCodIns     := aScan(aHeader, { |x| x[2] == "JGM_CODINS" })
Local nPosNomeIns    := aScan(aHeader, { |x| x[2] == "JGM_NOMINS" })
Local nPosAnoIns     := aScan(aHeader, { |x| x[2] == "JGM_ANOINS" })
Local cNomeDisciplina := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atribui um valor default para o parametro.                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Default nChamada := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Obtem a situacao da disciplina.                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cSituacao := Iif(nChamada == 0, &(ReadVar()), aCols[n][nPosSitDis])

If cSituacao == "003"
	
	nNota           := aCols[n][nPosMedFim]
	cConceito       := aCols[n][nPosMedCon]
	if nPosTipCur > 0
		cTipCur			:= aCols[n][nPosTipCur]
		cDTipCu			:= aCols[n][nPosDTipCu]
	endif
	cCodIns         := aCols[n][nPosCodIns]
	cNomIns         := aCols[n][nPosNomeIns]
	cAno            := aCols[n][nPosAnoIns]
	cDisciplina     := aCols[n][nPosDisciplina]
	cNomeDisciplina := Posicione("JAE",1,xFilial("JAE") + cDisciplina,"JAE_DESC")
	lNota           := Iif(Empty(cConceito), .T., .F.)
	lConceito       := Iif(Empty(cConceito), .F., .T.)
	nOper			:= 1
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Disponibiliza dialogo de dispensa de disciplina                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ACDlgDisp( @cCodIns, @cNomIns, @cConceito, @cAno, cNomeDisciplina, @nNota, lNota, lConceito, @lRet, .F., , @cTipCur, @cDTipCu, ,@nOper )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza os campos na GetDados.                                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet
		aCols[n][nPosMedFim]  := nNota
		aCols[n][nPosMedCon]  := cConceito
		aCols[n][nPosSituac]  := If ( nOper == 1, "6", aCols[n][nPosSituac] )
		if nPosTipCur > 0
			aCols[n][nPosTipCur]  := cTipCur
			aCols[n][nPosDTipCu]  := cDTipCu
		endif
		aCols[n][nPosCodIns]  := cCodIns
		aCols[n][nPosNomeIns] := cNomIns
		aCols[n][nPosAnoIns]  := cAno
		If nOper == 3
			aCols[n][nPosSitDis] := "010"
		Endif
		aCols[n][nPosDesc] := Tabela("F3", aCols[n][nPosSitDis], .F.)
	endif
	
ElseIf cSituacao == "010"
	
	//aCols[n][nPosSituac]  := "1"
	aCols[n][nPosTipCur]  := cTipCur
	aCols[n][nPosDTipCu]  := cDTipCu
	aCols[n][nPosCodIns]  := cCodIns
	aCols[n][nPosNomeIns] := cNomIns
	aCols[n][nPosAnoIns]  := cAno
	
ElseIf !Empty(nChamada)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ A disciplina nao foi dispensada.                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Help(" ",1,"ACAA670_01")
	
EndIf

RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบ Programa   ณ ACA500LOk บ Autor ณ Gustavo Henrique  บ Data ณ 10/12/04 บฑฑ
ฑฑฬออออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบ Descricao  ณ Valida mudanca de cada linha                            บฑฑ
ฑฑฬออออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Parametros ณ ExpN1 = Linha do aCols para validacao.                  บฑฑ
ฑฑฬออออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso        ณ ACAA500                                                 บฑฑ
ฑฑศออออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA500LOk( nLin )

Local lRet			:= .T.
Local nPosPerLet	:= GDFieldPos( "JGM_PERLET" )
Local nPosHabili	:= GDFieldPos( "JGM_HABILI" )
Local nPosAnolet	:= GDFieldPos( "JGM_ANOLET" )
Local nPosPeriod	:= GDFieldPos( "JGM_PERIOD" )
Local nPosCodDis	:= GDFieldPos( "JGM_CODDIS" )
Local nPosOutIes	:= GDFieldPos( "JGM_CODINS" )
Local nPosSitDis	:= GDFieldPos( "JGM_SITDIS" )
Local aObrigat		:= {"JGM_PERLET", "JGM_ANOLET", "JGM_PERIOD", "JGM_CODDIS", "JGM_SITDIS", "JGM_SITUAC"}
Local nInd, nVolt  
Local cDescSit      := ""
Local cDesVigen     := "" 

nLin := Iif( ValType( nLin ) == "N", nLin, n )

If !GDDeleted(nLin)
	IF lCodCur
		if aCols[ nLin, nPosCodDis ] != POSICIONE("JAS",2,XFILIAL("JAS")+M->JGL_CODCUR+aCols[ nLin, nPosPerLet ]+aCols[ nLin, nPosHabili ]+aCols[ nLin, nPosCodDis ],"JAS_CODDIS") .and. ;
			!EMPTY(aCols[ nLin, nPosOutIes ]) .and. aCols[ nLin, nPosSitDis ] == '010'
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณValida preenchimento de campos obrigat๓riosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			for nInd := 1 to len( aObrigat )
				if Empty( GDFieldGet(aObrigat[nInd],nLin) )
					Posicione("SX3",2, aObrigat[nInd],"X3_CAMPO")
					Help( "",1,"OBRIGAT",, X3Titulo() , 4, 0 )
					lRet := .F.
				endif
			next nInd
		else
			nVolt	:= 0
			aeval(acols,{|x| IIF(lCodCur,iif(x[9]== POSICIONE("JAS",2,XFILIAL("JAS")+M->JGL_CODCUR+x[2]+x[7]+x[9],"JAS_CODDIS"),nVolt++,nil),nVolt	:= N) })
			if nVolt == 0
				nVolt := n
			endif
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณValida preenchimento de campos obrigat๓riosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			for nInd := 1 to len( aObrigat )
				if Empty( GDFieldGet(aObrigat[nInd],nLin) )
					Posicione("SX3",2, aObrigat[nInd],"X3_CAMPO")
					Help( "",1,"OBRIGAT",, X3Titulo() , 4, 0 )
					lRet := .F.
				endif
			next nInd
			if lRet
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Valida periodo de datas do periodo letivo ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				lRet := AC500Data()
				If lRet .and. lCodCur .AND. validsit(M->JGL_CRIAVA,GDFieldGet("JGM_SITUAC", nLin),M->JGL_CODCUR,aCols[ nLin, nPosPerLet ],aCols[ nLin, nPosHabili ],aCols[ nLin, nPosCodDis ],GDFieldGet("JGM_TOTFAL",nLin),GDFieldGet("JGM_MEDFIM",nLin),GDFieldGet("JGM_MEDCON",nLin))
					if GDFieldGet("JGM_SITUAC", nLin) == '1'
						cDescSit  := STR0074  //"Aprovado"
						cDesVigen := STR0075					 //"Media Exame"
					elseif GDFieldGet("JGM_SITUAC", nLin) == '2' 
						cDescSit := STR0076    //"Reprovado Nota"
						cDesVigen := STR0077 //"Nota Reprov."
					elseif GDFieldGet("JGM_SITUAC", nLin) == '4'                                					
						cDescSit := STR0078  //"Reprovado Exame"
						cDesVigen := STR0075 //"Media Exame"
					endif										
					Aviso( STR0011, STR0079+TransForm(GDFieldGet("JGM_MEDFIM",nLin),PesqPict("JC7","JC7_MEDFIM"))+STR0080+cDescSit+STR0081+cDesVigen+STR0082, {"OK"} ) //"A m้dia digitada para a Disciplina selecionada ("###") ้ divertenge conforme a situa็ใo escolhida ("###") / configura็ใo do Curso Vigente campo ("###")."
					lRet	:= !lRet                                                                                                                                                                                                                                                                                                       					
				EndIf
				if lRet
					If GDFieldGet("JGM_ANOLET", nLin) # Str(Year(GDFieldGet("JGM_DATA1", nLin)),4)
						// Aten็ใo ### O ano letivo nใo pode ser diferente do ano da data inicial do perํodo letivo.
						Aviso( STR0011, STR0023, { "Ok" } )
						lRet := .F.
					Else
						lRet := !( aCols[nLin, nPosPerLet] == GDFieldGet("JGM_PERLET") .and. aCols[nLin, nPosAnolet] == GDFieldGet("JGM_ANOLET") .and. aCols[nLin, nPosPeriod] == GDFieldGet("JGM_PERIOD") .and. aCols[nLin, nPosHabili] # GDFieldGet("JGM_HABILI") .And. !GDDeleted(nLin) )
						
						If !lRet
							// Aten็ใo ### O aluno nใo pode ser matriculado em duas habilita็๕es diferentes no mesmo perํodo letivo do curso.
							Aviso( STR0011, STR0016, { "Ok" } )
							Return .F.
						Else
							
							lRet := !( ( aCols[ nLin, nPosPerLet ] == GDFieldGet("JGM_PERLET",nVolt) .And. aCols[ nLin, nPosAnoLet ] # GDFieldGet("JGM_ANOLET",nVolt) ) .Or.;
							( aCols[ nLin, nPosPerLet ] == GDFieldGet("JGM_PERLET",nVolt) .And. aCols[ nLin, nPosPeriod ] # GDFieldGet("JGM_PERIOD",nVolt) ) .And.;
							! GDDeleted( nLin ))
							
							If !lRet
								// Atencao ### O Ano/Periodo informado nao corresponde ao Ano/Periodo ja relacionado a este periodo letivo.
								Aviso( STR0011, STR0017, { "Ok" } )
							Else
								
								lRet := !(( aCols[ nLin, nPosPerLet ] # GDFieldGet("JGM_PERLET",nvolt) .And. aCols[ nLin, nPosAnoLet ] == GDFieldGet("JGM_ANOLET",nvolt) .And.;
								aCols[ nLin, nPosPeriod ] == GDFieldGet("JGM_PERIOD",nvolt) ) .And. ! GDDeleted( nLin ))
								
								If !lRet
									// Atencao ### Este periodo letivo nao pode ser vinculado ao mesmo Ano/Periodo ja cadastrado para um periodo letivo anterior.
									Aviso( STR0011, STR0019, { "Ok" } )
								EndIf
							EndIf
						Endif
					Endif
				EndIf
			EndIf
		EndIf
	else
		nVolt	:= 0
		aeval(acols,{|x| IIF(lCodCur,iif(x[9]== POSICIONE("JAS",2,XFILIAL("JAS")+M->JGL_CODCUR+x[2]+x[7]+x[9],"JAS_CODDIS"),nVolt++,nil),nVolt	:= N) })
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณValida preenchimento de campos obrigat๓riosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		for nInd := 1 to len( aObrigat )
			if Empty( GDFieldGet(aObrigat[nInd],nLin) )
				Posicione("SX3",2, aObrigat[nInd],"X3_CAMPO")
				Help( "",1,"OBRIGAT",, X3Titulo() , 4, 0 )
				lRet := .F.
			endif
		next nInd
		if lRet
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Valida periodo de datas do periodo letivo ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lRet := AC500Data()
			If lRet .and. lCodCur .AND. validsit(M->JGL_CRIAVA,GDFieldGet("JGM_SITUAC", nLin),M->JGL_CODCUR,aCols[ nLin, nPosPerLet ],aCols[ nLin, nPosHabili ],aCols[ nLin, nPosCodDis ],GDFieldGet("JGM_TOTFAL",nLin),GDFieldGet("JGM_MEDFIM",nLin),GDFieldGet("JGM_MEDCON",nLin))
				if GDFieldGet("JGM_SITUAC", nLin) == '1'
					cDescSit  := STR0074  //"Aprovado"
					cDesVigen := STR0075					 //"Media Exame"
				elseif GDFieldGet("JGM_SITUAC", nLin) == '2' 
					cDescSit := STR0076    //"Reprovado Nota"
					cDesVigen := STR0077 //"Nota Reprov."
				elseif GDFieldGet("JGM_SITUAC", nLin) == '4'                                					
					cDescSit := STR0078  //"Reprovado Exame"
					cDesVigen := STR0075 //"Media Exame"
				endif 			
				Aviso( STR0011, STR0079+TransForm(GDFieldGet("JGM_MEDFIM",nLin),PesqPict("JC7","JC7_MEDFIM"))+STR0080+cDescSit+STR0081+cDesVigen+STR0083, { "OK" } )			 //"A m้dia digitada para a Disciplina selecionada ("###") ้ divertenge conforme a situa็ใo escolhida ("###") / configura็ใo do Curso Vigente campo ("###").Deseja prosseguir com a valida็ใo?"
				lRet	:= !lRet  
			EndIf
			if lRet
				If GDFieldGet("JGM_ANOLET", nLin) # Str(Year(GDFieldGet("JGM_DATA1", nLin)),4)
					// Aten็ใo ### O ano letivo nใo pode ser diferente do ano da data inicial do perํodo letivo.
					Aviso( STR0011, STR0023, { "Ok" } )
					lRet := .F.
				Else
					lRet := !( aCols[nLin, nPosPerLet] == GDFieldGet("JGM_PERLET") .and. aCols[nLin, nPosAnolet] == GDFieldGet("JGM_ANOLET") .and. aCols[nLin, nPosPeriod] == GDFieldGet("JGM_PERIOD") .and. aCols[nLin, nPosHabili] # GDFieldGet("JGM_HABILI") .And. !GDDeleted(nLin) )
					
					If !lRet
						// Aten็ใo ### O aluno nใo pode ser matriculado em duas habilita็๕es diferentes no mesmo perํodo letivo do curso.
						Aviso( STR0011, STR0016, { "Ok" } )
						Return .F.
					Else
						
						lRet := !( ( aCols[ nLin, nPosPerLet ] == GDFieldGet("JGM_PERLET",nVolt) .And. aCols[ nLin, nPosAnoLet ] # GDFieldGet("JGM_ANOLET",nVolt) ) .Or.;
						( aCols[ nLin, nPosPerLet ] == GDFieldGet("JGM_PERLET",nVolt) .And. aCols[ nLin, nPosPeriod ] # GDFieldGet("JGM_PERIOD",nVolt) ) .And.;
						! GDDeleted( nLin ))
						
						If !lRet
							// Atencao ### O Ano/Periodo informado nao corresponde ao Ano/Periodo ja relacionado a este periodo letivo.
							Aviso( STR0011, STR0017, { "Ok" } )
						Else
							
							lRet := !(( aCols[ nLin, nPosPerLet ] # GDFieldGet("JGM_PERLET",nvolt) .And. aCols[ nLin, nPosAnoLet ] == GDFieldGet("JGM_ANOLET",nvolt) .And.;
							aCols[ nLin, nPosPeriod ] == GDFieldGet("JGM_PERIOD",nvolt) ) .And. ! GDDeleted( nLin ))
							
							If !lRet
								// Atencao ### Este periodo letivo nao pode ser vinculado ao mesmo Ano/Periodo ja cadastrado para um periodo letivo anterior.
								Aviso( STR0011, STR0019, { "Ok" } )
							EndIf
						EndIf
					Endif
				Endif
			EndIf
		EndIf
	EndIf
endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบ Programa   ณ ACA500TOk บ Autor ณ Gustavo Henrique  บ Data ณ 13/12/04 บฑฑ
ฑฑฬออออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบ Descricao  ณ Valida gravacao de todas as linhas do aCols             บฑฑ
ฑฑฬออออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso        ณ ACAA500                                                 บฑฑ
ฑฑศออออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA500TOk()

Local nA   		:= 0
Local nB   		:= 0
Local lRet 		:= .T.
Local lComponent:= TCCanOpen(RetSqlName("JHZ"))//Verifica se existe a implementacao de Componentes Curriculares
Local cDisComp 	:= ""
Local nDel 		:= 0
Local nPosCdDisC:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DISCOM"})
Local nPosCodDis:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_CODDIS"})
Local aDisUnica := {}
Local aDisComposta:= {}
Local nPos		:= 0

For nA := 1 To Len( aCols )
	If !ACA500LOk( nA )
		lRet := .F.
		Exit
	EndIf
Next nA

If lRet
	lRet := AC500VlTur()
EndIf

if lComponent .and. lRet //Verifica se existe a implementacao de Componentes Curriculares para efetuar as validacoes necessarias
	
	nDel := len(aCols[1])
	
	for nA:=1 to len(aCols)
		
		if !aCols[nA][nDel] //Se a linha nao estiver deletada
			
			cDisComp := aCols[nA][nPosCdDisC]
			
			//Se a disciplina do componente for igual a disciplina filha ou a disciplina do componente (disc. pai) 
			//nao foi informada, significa que este componente possui apenas uma disciplina filha que serah igual a disc. pai
			if cDisComp == aCols[nA][nPosCodDis] .or. empty(cDisComp)
				aAdd( aDisUnica, { cDisComp, aCols[nA][nPosCodDis] } )
			endif
			
			//Se a disciplina do componente for diferente da disciplina filha, significa que este componente deve possuir mais de uma disciplina filha
			if cDisComp <> aCols[nA][nPosCodDis]
				
				nPos := aScan(aDisComposta, {|x|  alltrim(x[1]) ==  AllTrim(cDisComp)})
				
				if nPos > 0
					aAdd(aDisComposta[nPos][2], aCols[nA][nPosCodDis] )
				else
					aAdd( aDisComposta, { cDisComp, {aCols[nA][nPosCodDis]} } )
				endif
				
			endif

		endif
	next nA
	
	for nA:=1 to len(aDisComposta)
		
		//Verifica se foi informada apenas uma disciplina filha qdo. as disciplinas pai e filha forem diferentes
		if len(aDisComposta[nA][2]) == 1
			Aviso(STR0046, STR0089 + aDisComposta[nA][1], {"Ok"})//"Aten็ใo"###"Ao informar apenas uma disciplina filha para uma disciplina do componente, esta deve ser igual a disciplina do componente. Disciplina do componente: "###
			lRet := .F.
			Exit
		endif
		
	next nA
	
	JAE->( dbSetOrder(1) )//JAE_FILIAL+JAE_CODIGO
	
	if lRet
		//Faz a verificacao da disciplina filha e pai infirmadas para depois atualizar o campo JAE_DISPAI
		//Verifica as disciplinas que sao unicas no componente (a mesma do componente) 
		for nA:=1 to len(aDisUnica)
			if JAE->( dbSeek( xFilial("JAE")+aDisUnica[nA][2] ) ) .and. !empty(JAE->JAE_DISPAI)
				Aviso(STR0046, STR0090 + AllTrim(aDisUnica[nA][2]) +STR0091+Alltrim(JAE->JAE_DISPAI) + STR0092,{"OK"})//"Aten็ใo"###"A disciplina "###" jแ foi cadastrada para uma disciplina pai com codigo "###", diferente da atual."
				lRet := .F.
				Exit
			endif
		next nA
    endif
    
    if lRet
		//Verifica as disciplinas que sao diferentes do componente (possui mais de uma disciplina atrelada ao componente))
		for nA:=1 to len(aDisComposta)
			for nB:=1 to len(aDisComposta[nA][2])
				if JAE->( dbSeek( xFilial("JAE")+aDisComposta[nA][2][nB] ) ) .and. !empty(JAE->JAE_DISPAI) .and. AllTrim(JAE->JAE_DISPAI) <> AllTrim(aDisComposta[nA][1])
					Aviso(STR0046, STR0090 + AllTrim(aDisComposta[nA][2][nB])+ STR0091 + Alltrim(JAE->JAE_DISPAI) + STR0092,{"OK"})//"Aten็ใo"###"A disciplina "###" jแ foi cadastrada para uma disciplina pai com codigo "###", diferente da atual."
					lRet := .F.
					Exit
				endif
			next nB
		next nA
	endif
	
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ AC500Data บAutor  ณ Gustavo Henrique   บ Data ณ  17/12/04  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Validar o periodo de datas informado no periodo letivo     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA500                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC500Data()

Local lRet   := .T.
Local dData1 := GDFieldGet( "JGM_DATA1" )
Local dData2 := GDFieldGet( "JGM_DATA2" )

If ! Empty(dData1) .And. Empty(dData2)
	
	// Atencao ### Ao informar a data inicial do perํodo letivo a data final tambem deve ser preenchida.
	Aviso( STR0011, STR0020, {"Ok"} )
	lRet := .F.
	
ElseIf Empty(dData1) .And. ! Empty(dData2)
	
	// Atencao ### Ao informar a data final do perํodo letivo a data inicial tambem deve ser preenchida.
	Aviso( STR0011, STR0021, {"Ok"} )
	lRet := .F.
	
ElseIf dData1 > dData2 .Or. dData2 < dData1
	
	// Atencao ### Perํodo entre as datas inicial e final do perํodo letivo estแ incorreto.
	Aviso( STR0011, STR0022, {"Ok"} )
	lRet := .F.
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ AC500DataPer บ Autor ณ Gustavo Henrique บ Data ณ  12/18/04 บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Atualizar os campos JGM_DATA1 e JGM_DATA2 caso o usuario   บฑฑ
ฑฑบ          ณ digite um periodo letivo jah cadastrado.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA500                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC500DataPer()

Local nPos       := 0
Local nPosPerLet := aScan( aHeader, { |x| AllTrim(x[2]) == "JGM_PERLET" } )
Local nPosData1  := aScan( aHeader, { |x| AllTrim(x[2]) == "JGM_DATA1"  } )
Local nPosData2  := aScan( aHeader, { |x| AllTrim(x[2]) == "JGM_DATA2"  } )

nPos := aScan( aCols, { |x| x[nPosPerLet] == M->JGM_PERLET } )

aCols[n,nPosData1] := If( nPos # 0, aCols[nPos,nPosData1], CtoD("") )
aCols[n,nPosData2] := If( nPos # 0, aCols[nPos,nPosData2], CtoD("") )

oMsMGet:Refresh()

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ AC500AtzIte  บ Autor ณ Robson Alves     บ Data ณ  06/04/05 บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza os itens do Historico, de acordo com preenchimen- บฑฑ
ฑฑบ          ณto dos campos Curso, Ra, Unidade e Turno.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA500                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC500AtzIte()
Local lRet     := .T.
Local cCampo   := ReadVar()
Local cAlias   := GetNextAlias()
Local cCurVig  := ""
Local cPerAtu  := ""
Local lAluMatr := .F.
Local lAtzCols := .F.
Local lFirst   := .T.
Local nA       := 0
Local nItem    := 1
Local aArea    := GetArea()

If AllTrim( cCampo ) $ "M->JGL_CURSO|M->JGL_NUMRA|M->JGL_UNIDAD|M->JGL_TURNO" .And. Inclui
	lAtzCols := !Empty( M->JGL_TURNO )
	aCols    := {}
	
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If Upper(Alltrim(aHeader[nA][2])) = "JGM_ITEM"
			aCols[Len( aCols )][nA] := StrZero( 1, TamSX3("JGM_ITEM")[1] )
		Else
			aCols[Len( aCols )][nA] := CriaVar(aHeader[nA][2])
		Endif
	Next nA
	aCols[Len( aCols )][Len( aHeader ) + 1] := .F.
	
	If lAtzCols
		//-- Verifica se existe Curso Vigente cadastrado e se o Aluno informado esta matriculado no Curso.
		cQuery := "SELECT JBE.JBE_CODCUR, JBE.JBE_PERLET"
		cQuery += " FROM " + RetSqlName("JAF") + " JAF, " + RetSqlName("JAH") + " JAH, " + RetSqlName("JBE") + " JBE"
		cQuery += " WHERE JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND"
		cQuery += " JAF.JAF_COD = '" + M->JGL_CURSO + "' AND"
		cQuery += " JAF.JAF_VERSAO = '" + M->JGL_VERSAO + "' AND"
		cQuery += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
		cQuery += " JAH.JAH_CURSO = JAF.JAF_COD AND"
		cQuery += " JAH.JAH_VERSAO = JAF.JAF_VERSAO AND"
		cQuery += " JAH.JAH_UNIDAD = '" + M->JGL_UNIDAD + "' AND"
		cQuery += " JAH.JAH_TURNO = '" + M->JGL_TURNO + "' AND"
		cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
		cQuery += " JBE.JBE_CODCUR = JAH.JAH_CODIGO AND
		cQuery += " JBE.JBE_NUMRA = '" + M->JGL_NUMRA + "' AND"
		cQuery += " JBE.JBE_ATIVO = '1' AND"
		cQuery += " JAF.D_E_L_E_T_ = ' ' AND"
		cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
		cQuery += " JBE.D_E_L_E_T_ = ' '"
		
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
		
		If (cAlias)->( !Eof() )
			cCurVig  := (cAlias)->JBE_CODCUR
			cPerAtu  := (cAlias)->JBE_PERLET
			lAluMatr := !Empty( cPerAtu )
		EndIf
		
		(cAlias)->( dbCloseArea() )
		
		cAlias := GetNextAlias()
		
		//-- Obtem a Grade Curricular do curso.
		cQuery := "SELECT JAF_COD, JAW.JAW_ITEM, JAW.JAW_PERLET, JAW.JAW_HABILI, JAY.JAY_CODDIS"
		cQuery += " FROM " + RetSqlName("JAF") + " JAF, " + RetSqlName("JAW") + " JAW, " + RetSqlName("JAY") + " JAY"
		cQuery += " WHERE JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND"
		cQuery += " JAF.JAF_COD = '" + M->JGL_CURSO + "' AND"
		cQuery += " JAF.JAF_VERSAO = '" + M->JGL_VERSAO + "' AND"
		cQuery += " JAW.JAW_FILIAL = '" + xFilial("JAW") + "' AND"
		cQuery += " JAW.JAW_CURSO = JAF.JAF_COD AND"
		cQuery += " JAW.JAW_VERSAO = JAF.JAF_VERSAO AND"
		cQuery += " JAY.JAY_FILIAL = '" + xFilial("JAY") + "' AND"
		cQuery += " JAY.JAY_CURSO = JAF.JAF_COD AND"
		cQuery += " JAY.JAY_VERSAO = JAF.JAF_VERSAO AND"
		cQuery += " JAY.JAY_PERLET = JAW.JAW_PERLET AND"
		cQuery += " JAY.JAY_HABILI = JAW.JAW_HABILI AND"
		cQuery += " JAF.D_E_L_E_T_ = ' ' AND"
		cQuery += " JAW.D_E_L_E_T_ = ' ' AND"
		cQuery += " JAY.D_E_L_E_T_ = ' '"
		
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
		
		JAR->( dbSetOrder( 1 ) )
		
		While (cAlias)->( !Eof() )
			
			//-- Se o Aluno estiver matriculado no Curso, carrega os itens do Historico ate o periodo anterior.
			If lAluMatr .And. (cAlias)->JAW_PERLET >= cPerAtu
				(cAlias)->( dbSkip() )
				Loop
			EndIf
			
			//-- Adiciona um item novo no aCols a partir da segunda linha da Query.
			If !lFirst
				Aadd( aCols, Array( Len( aHeader ) + 1 ) )
				For nA := 1 To Len( aHeader )
					If Upper(Alltrim(aHeader[nA][2])) = "JGM_ITEM"
						aCols[Len( aCols )][nA] := StrZero( 1, TamSX3("JGM_ITEM")[1] )
					Else
						aCols[Len( aCols )][nA] := CriaVar(aHeader[nA][2])
					Endif
				Next nA
				aCols[Len( aCols )][Len( aHeader ) + 1] := .F.
			EndIf
			
			//-- Carrega os itens do Historico do Aluno.
			
			GdFieldPut("JGM_ITEM"  , StrZero( nItem, TamSX3("JGM_ITEM")[1] )		, Len( aCols ) )
			GdFieldPut("JGM_PERLET", (cAlias)->JAW_PERLET	, Len( aCols ) )
			GdFieldPut("JGM_HABILI", (cAlias)->JAW_HABILI	, Len( aCols ) )
			GdFieldPut("JGM_DHABIL", Posicione( "JDK", 1, xFilial("JDK") + (cAlias)->JAW_HABILI, "JDK_DESC" ), Len( aCols ) )
			GdFieldPut("JGM_CODDIS", (cAlias)->JAY_CODDIS	, Len( aCols ) )
			GdFieldPut("JGM_DDISCI", Posicione( "JAE", 1, xFilial("JAE") + (cAlias)->JAY_CODDIS, "JAE_DESC" ), Len( aCols ) )
			//-- Atualiza somente se o campo existe na base.
			If GdFieldPos("JGM_CARGA" )  > 0
				GdFieldPut("JGM_CARGA" , Posicione( "JAE", 1, xFilial("JAE") + (cAlias)->JAY_CODDIS, "JAE_CARGA" ), Len( aCols ) )
			EndIf
			
			
			If lAluMatr
				//-- Obtem o as datas para cada periodo.
				If JAR->( MsSeek( xFilial("JAR") + cCurVig + (cAlias)->JAW_PERLET ) )
					GdFieldPut("JGM_DATA1" , JAR->JAR_DATA1 , Len( aCols ) )
					GdFieldPut("JGM_DATA2" , JAR->JAR_DATA2 , Len( aCols ) )
					GdFieldPut("JGM_ANOLET", JAR->JAR_ANOLET, Len( aCols ) )
					GdFieldPut("JGM_PERIOD", JAR->JAR_PERLET, Len( aCols ) )
				EndIf
			EndIf
			
			//-- Obtem o proximo item do Historico.
			nItem++
			
			If lFirst
				lFirst := .F.
			EndIf
			
			(cAlias)->( dbSkip() )
		EndDo
		
		(cAlias)->( dbCloseArea() )
	EndIf
	
	oGetDados:oBrowse:Refresh()
EndIf

RestArea( aArea )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutor  ณFabio Pereira       บ Data ณ 02/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o ajuste do X3_USADO no campo JGM_CODDIS            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA500                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()

Local cUsado 	:= ""  //Armazena conteudo do X3_USADO
Local cReserv 	:= ""	// Armazena conteudo do X3_RESERV
Local i    		:= 0
Local aAux 		:= {}    
Local cReserve1 := ""
Local cUsado1   := ""
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza X3_USADO dos campos JGM_CODDIS, JGM_DDISCI quando necessario.
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "JGM_HABILI" ) )
	cUsado := SX3->X3_USADO
	
	if SX3->( dbSeek( "JGM_CODDIS" ) ) .and. SX3->X3_USADO # cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO := cUsado
		SX3->(MsUnlock())
	endif
	
	if SX3->( dbSeek( "JGM_SITUAC" ) ) .and. SX3->X3_USADO # cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO := cUsado
		SX3->(MsUnlock())
	endif
	
	if SX3->( dbSeek( "JGM_CODINS" ) ) .and. !Empty(SX3->X3_VISUAL)
		RecLock("SX3",.F.)
		SX3->X3_VISUAL	:= ""
		SX3->X3_TRIGGER	:= "S"
		SX3->X3_F3		:= "JCL"
		SX3->(MsUnlock())
		
		RecLock("SX7",.T.)
		SX7->X7_CAMPO	:= "JGM_CODINS"
		SX7->X7_SEQUENC	:= "001"
		SX7->X7_REGRA	:= "JCL->JCL_NOME"
		SX7->X7_CDOMIN	:= "JGM_NOMINS"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "S"
		SX7->X7_ALIAS	:= "JCL"
		SX7->X7_ORDEM	:= 1
		SX7->X7_CHAVE	:= 'xFilial("JCL")+M->JGM_CODINS'
		SX7->X7_PROPRI	:= "S"
		SX7->(MsUnlock())
	endif
	
	if SX3->( dbSeek( "JGM_ANOINS" ) ) .and. !Empty(SX3->X3_VISUAL)
		RecLock("SX3",.F.)
		SX3->X3_VISUAL	:= ""
		SX3->(MsUnlock())
	endif
	
	if SX3->( dbSeek( "JGM_TIPCUR" ) ) .and. !Empty(SX3->X3_VISUAL)
		RecLock("SX3",.F.)
		SX3->X3_VISUAL	:= ""
		SX3->X3_TRIGGER	:= "S"
		SX3->X3_WHEN	:= ""
		SX3->(MsUnlock())
	endif
endif

if SX3->( dbSeek( "JGM_DHABILI" ) )
	cUsado := SX3->X3_USADO
	
	if SX3->( dbSeek( "JGM_DDISCI" ) ) .and. SX3->X3_USADO # cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO := cUsado
		SX3->(MsUnlock())
	endif
endif

if SX3->( dbSeek( "JGM_PERIOD" ) )
	cUsado := SX3->X3_USADO
	if SX3->( dbSeek( "JGM_ANOLET" ) ) .and. SX3->X3_USADO # cUsado
		RecLock("SX3",.F.)
		SX3->X3_USADO := cUsado
		SX3->(MsUnlock())
	endif
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza o X3_USADO e X3_OBRIGAT do campo JGL_NUMRA para obrigat๓rio, paraณ
//ณ evitar que o  RA seja gravado em branco nas tabelas JBE, JC7 e JA2.       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SX3->( dbSeek( "JAE_TIPO" ) )
	
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
	
	if SX3->( dbSeek( "JGL_NUMRA" ) ) .And. (SX3->X3_USADO # cUsado .Or. SX3->X3_RESERV # cReserv)
		RecLock( "SX3", .F. )
		SX3->X3_USADO 	:= cUsado
		SX3->X3_OBRIGAT	:= cReserv
		SX3->( MsUnlock() )
	endif
	
endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza X3_VISUAL para um campo alteravel e inclui valida็ใo do conteudo no X3_VALID ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SX3->( dbSeek( "JGL_VERSAO" ) ) .And. SX3->X3_VISUAL # "A" .And. ! ( "A500Versao" $ SX3->X3_VALID )
	RecLock( "SX3", .F. )
	SX3->X3_VISUAL	:= "A"
	SX3->X3_VALID	:= IIf( ! Empty( SX3->X3_VALID ), " .And. ", "" ) + "A500Versao()"
	SX3->( MsUnlock() )
endif

if SX3->( dbSeek( "JGM_DSITDI" ) ) .And. SX3->X3_Relacao <> 'Tabela("F3", Iif(Empty(JGM->JGM_SITDIS), "010",JGM->JGM_SITDIS), .F.)'
	RecLock( "SX3", .F. )
	SX3->X3_RELACAO := 'Tabela("F3", Iif(Empty(JGM->JGM_SITDIS), "010",JGM->JGM_SITDIS), .F.)'
	SX3->( MsUnlock() )
Endif

if SX3->( dbSeek( "JGM_DDISCI" ) ) .And. SX3->X3_Relacao <> 'Posicione("JAE",1,xFilial("JAE") + JGM->JGM_CODDIS,"JAE_DESC")'
	RecLock( "SX3", .F. )
	SX3->X3_RELACAO := 'Posicione("JAE",1,xFilial("JAE") + JGM->JGM_CODDIS,"JAE_DESC")'
	SX3->( MsUnlock() )
Endif  

if SX3->( dbSeek( "JGM_TOTFAL" ) ) .And. SX3->X3_VALID <> 'M->JGM_TOTFAL >= 0 .AND. A500VlFalt()'
	RecLock( "SX3", .F. )
	SX3->X3_VALID := 'M->JGM_TOTFAL >= 0 .AND. A500VlFalt()'
	SX3->( MsUnlock() )
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza o X3_USADO e X3_RESERV do campo JGM_ITEM para permitir edi็ใo
//| do tamanho do campo
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SX3->( dbSeek( "JA2_NUMRA" ) )
	                    
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
	
	if SX3->( dbSeek( "JGM_ITEM" ) ) .And. (SX3->X3_USADO # cUsado .Or. SX3->X3_RESERV # cReserv)
		RecLock( "SX3", .F. )
		SX3->X3_USADO 	:= cUsado
		SX3->X3_RESERV	:= cReserv
		SX3->( MsUnlock() )
	endif
	
endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria็ใo de Consulta JGL001 - Cursos Vigentes que realmenteณ
//ณt๊m vํnculo direto com o Curso Padrใo indicado no campo   ณ
//ณJGL_CURSO - Denis Dias.                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbselectarea("sxb")
dbSetOrder(1)           

if SXB->( !dbSeek( "JGL001" ) )
	SXB->( dbSeek( "JAH" ) )
	While SXB->( !Eof() .and. Alltrim(XB_ALIAS) == "JAH" )
		nRecno := SXB->( Recno() )
		
		aAux := {}
		for i := 1 to SXB->( FCount() )
			aAdd( aAux, SXB->( FieldGet(i) ) )
		next i
		
		RecLock( "SXB", .T. )
		for i := 1 to SXB->( FCount() )
			if Alltrim( SXB->( FieldName(i) ) ) == "XB_ALIAS"
				SXB->XB_ALIAS	:= "JGL001"
			else
				SXB->( FieldPut(i, aAux[i]) )
			endif
		next i
		SXB->( MsUnlock() )
		
		SXB->( dbGoTo( nRecno ) )
		SXB->( dbSkip() )
	end  
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณinclui novos retornos no SXB J51       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if SXB->( ! dbSeek("JGL001601") )
		RecLock("SXB",.T.)
		SXB->XB_ALIAS   := "JGL001"
		SXB->XB_TIPO	:= "6"
		SXB->XB_SEQ		:= "01"
		SXB->XB_CONTEM	:= "JAH->JAH_CURSO == M->JGL_CURSO"
		SXB->XB_WCONTEM	:= " "
		SXB->( msUnlock() )
	endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza X3_VISUAL para um campo alteravel e inclui valida็ใo do conteudo no X3_VALID ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if SX3->( dbSeek( "JGL_CODCUR" ) )
		RecLock( "SX3", .F. )
		SX3->X3_F3	:= "JGL001"	
		SX3->( MsUnlock() )
	endif
endif

if SX3->( dbSeek( "JGL_VERSAO" ) )
	cReserve1 := sx3->x3_reserv 
	cUsado1   := sx3->x3_usado
endif

if !empty(cReserve1) .and. !empty(cUsado1) 
	if SX3->( dbSeek( "JGL_CODCUR" ) ) .And. (SX3->X3_USADO # cUsado1 .Or. SX3->X3_RESERV # cReserve1)
		reclock("SX3", .f.)
		sx3->x3_reserv  := cReserve1
		sx3->x3_usado   := cUsado1   
		sx3->( MsUnlock() )
	endif 
	if SX3->( dbSeek( "JGL_SITFIM" ) ) .And. (SX3->X3_USADO # cUsado1 .Or. SX3->X3_RESERV # cReserve1)
		reclock("SX3", .f.)
		sx3->x3_reserv  := cReserve1
		sx3->x3_usado   := cUsado1   
		sx3->( MsUnlock() )
	endif
endif
//
Return( NIL )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC500When บAutor  ณRodrigo Fazan       บ Data ณ 22/Dez/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Desabilita os campos impedindo a digitacao apos a digitacaoบฑฑ
ฑฑบ          ณ apos ter sido informado o RA e o Curso Vigente             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA500                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC500When()
Return if(Inclui .and. Empty(M->JGL_CODCUR),.t.,.f.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC500Read บAutor  ณRodrigo Fazan       บ Data ณ 22/Dez/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega todas as disciplinas de todos os periodos letivos  บฑฑ
ฑฑบ          ณ do curso vigente informado pelo usuario                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA500                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC500Read()
Local nInd			:= 1  // contador para o para os lacos
Local i				:= 0
Local nCont			:= 0
Local cQuery		:= "" // variavel que tera o conteudo da query
Local nPosPerlet	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_PERLET"})
Local nPosData1 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DATA1" })
Local nPosData2 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DATA2" })
Local nPosAnoLet	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_ANOLET"})
Local nPosPeriod 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_PERIOD"})
Local nPosHabili 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_HABILI"})
Local nPosDHabil 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DHABIL"})
Local nPosCodDis 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_CODDIS"})
Local nPosDDisci 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DDISCI"})
Local nPosCdDisC 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DISCOM"})
Local nPosDDiscC 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DESDIS"})
Local nPosCodMod 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_CODMOD"})
Local nPosDesMod 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DESMOD"})
Local nPosIteMod 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_ITEMOD"})
Local nPosDItMod 	:= aScan(aHeader, {|x|  alltrim(x[2]) ==  "JGM_DITMOD"})

Local cCursoAnt		:= JGL->JGL_CODCUR
Local lComponent  	:= TCCanOpen(RetSqlName("JHZ"))//Verifica se existe a implementacao de Componentes Curriculares

if Len(aCols) > 1
	if Aviso(STR0011,STR0027,{STR0030,STR0031}) == 1 //##ATENCAO##"Os dados digitados serao perdidos, deseja continuar?"##SIM/NAO
		
		M->JGL_DESCUR 	:= ""
		M->JGL_CURSO  	:= ""
		M->JGL_DCURSO 	:= ""
		M->JGL_VERSAO 	:= ""
		M->JGL_UNIDAD 	:= ""
		M->JGL_DUNID  	:= ""
		M->JGL_TURNO  	:= ""
		M->JGL_DTURNO 	:= ""
		M->JGL_AREA		:= ""
		M->JGL_DAREA	:= ""
		M->JGL_REGIME 	:= ""
		M->JGL_DREGIM	:= ""
		M->JGL_CRIAVA   := ""
		M->JGL_SITFIM	:= ""
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Para inclusao cria um acols vazio                                       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		aCols := Array( 1, Len(aHeader)+1 )
		aCols[1][Len(aHeader)+1] := .F.
		n := len(aCols)
		For nCont := 1 To Len( aHeader )
			If aHeader[nCont][10] <> "V"
				If AllTrim(Upper(aHeader[nCont][2])) == "JGM_ITEM"
					aCols[1][nCont] := StrZero( 1, TamSX3("JGM_ITEM")[1] )
				Else
					aCols[1][nCont] := CriaVar(aHeader[nCont][2])
				EndIf
			EndIf
		Next nCont
	else
		M->JGL_CODCUR := cCursoAnt
		return .t.
	endif
endif

if JAH->( dbSeek(xFilial("JAH")+M->JGL_CODCUR) )
	
	cQuery := "select JAR_CODCUR, "
	cQuery += "		JAR_PERLET, "
	cQuery += "		JAR_DATA1, "
	cQuery += "		JAR_DATA2, "
	cQuery += "		JAR_HABILI, "
	cQuery += "		JAR_ANOLET, "
	cQuery += "		JAR_PERIOD, "
	cQuery += "		JAS_CODDIS "
	if lComponent //Se existe a implementacao de Componentes Curriculares
		cQuery += "    , JHZ_CODDIS DISCOMP, JHZ_CODMOD CODMOD, JAS_ITEMOD ITEMOD"
	endif
	cQuery += "	from "
	cQuery += 	RetSqlName("JAR")+" JAR, "
	cQuery +=  	RetSqlName("JAS")+" JAS "
	if lComponent //Se existe a implementacao de Componentes Curriculares
		cQuery +=  	" , "+ RetSqlName("JHZ")+" JHZ "
	endif
	cQuery += "	where JAR_FILIAL = '"+xFilial("JAR")+"' "
	cQuery += "		  and JAS_FILIAL = '"+xFilial("JAS")+"' "
	if lComponent //Se existe a implementacao de Componentes Curriculares
		cQuery += "   and JHZ_FILIAL = '"+xFilial("JHZ")+"' "
		cQuery += "   and JHZ_CURSO  = '"+JAH->JAH_CURSO+"' "
		cQuery += "   and JHZ_VERSAO = '"+JAH->JAH_VERSAO+"' "
		cQuery += "   and JHZ_PERLET = JAR_PERLET "
		cQuery += "   and JHZ_HABILI = JAR_HABILI "
		cQuery += "   and JHZ_COMP   = JAS_COMP "
		cQuery += "	  and JHZ.D_E_L_E_T_ = ' ' "
	endif
	cQuery += "		  and JAR.D_E_L_E_T_ = ' ' "
	cQuery += "		  and JAS.D_E_L_E_T_ = ' ' "
	cQuery += "		  and JAR_CODCUR = '"+M->JGL_CODCUR+"' "
	cQuery += "		  and JAR_CODCUR = JAS_CODCUR "
	cQuery += "		  and JAR_PERLET = JAS_PERLET " 
	cQuery += "		  and JAR_HABILI = JAS_HABILI " 
	cQuery += "		order by JAR_CODCUR, JAR_PERLET "
		
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TR1", .T., .T. )
	TCSetField("TR1", "JAR_DATA1", "D")
	TCSetField("TR1", "JAR_DATA2", "D")
	
	M->JGL_DESCUR 	:= JAH->JAH_DESC
	M->JGL_CURSO  	:= JAH->JAH_CURSO
	M->JGL_DCURSO 	:= Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO, "JAF_DESC")
	M->JGL_VERSAO 	:= JAH->JAH_VERSAO
	M->JGL_UNIDAD 	:= JAH->JAH_UNIDAD
	M->JGL_DUNID  	:= Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDADE, "JA3_DESLOC")
	M->JGL_TURNO    := JAH->JAH_TURNO
	M->JGL_DTURNO  	:= Tabela("F5",M->JGL_TURNO,.f.)
	M->JGL_AREA		:= Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO, "JAF_AREA")
	M->JGL_DAREA	:= Posicione("JAF",1,xFilial("JAF")+M->JGL_AREA, "JAF_AREA")
	M->JGL_REGIME 	:= Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO, "JAF_REGIME")
	M->JGL_DREGIM	:= Tabela("FI", M->JGL_REGIME, .F.)
	M->JGL_CRIAVA   := Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO, "JAF_CRIAVA")
	M->JGL_SITFIM	:= "8"
	
	while TR1->(!eof())  // carrega os dados do curso vigente digitado no acols
		
		if nInd > 1 //verifica se deve ser criada uma nova linha no acols
			aAdd( aCols, Array( Len(aHeader)+1 ) )
			aCols[Len(aCols), Len(aHeader)+1] := .f.
		endif
		n := Len(aCols) // verifica qual a linha que esta sendo preenchida
		
		aCols[nInd, 1] := StrZero(nInd,TamSX3("JGM_ITEM")[1])
		aCols[nInd, nPosPerLet] := TR1->JAR_PERLET
		aCols[nInd, nPosData1 ] := TR1->JAR_DATA1
		aCols[nInd, nPosData2 ] := TR1->JAR_DATA2
		aCols[nInd, nPosAnoLet] := TR1->JAR_ANOLET
		aCols[nInd, nPosPeriod] := TR1->JAR_PERIOD
		aCols[nInd, nPosHabili] := TR1->JAR_HABILI
		aCols[nInd, nPosDHabil] := Posicione("JDK",1,xFilial("JDK")+aCols[nInd, nPosHabili],"JDK_DESC")
		aCols[nInd, nPosCodDis] := TR1->JAS_CODDIS
		aCols[nInd, nPosDDisci] := Posicione("JAE",1,xFilial("JAE") + aCols[nInd, nPosCodDis],"JAE_DESC")
		
		if lComponent //Se existe a implementacao de Componentes Curriculares
			aCols[nInd, nPosCdDisC] := TR1->DISCOMP
			aCols[nInd, nPosDDiscC] := Posicione("JAE",1,xFilial("JAE") + aCols[nInd, nPosCdDisC],"JAE_DESC")
			aCols[nInd, nPosCodMod] := TR1->CODMOD
			aCols[nInd, nPosDesMod] := Posicione("JHV",1,xFilial("JHV") + aCols[nInd, nPosCodMod],"JHV_DESC")
			aCols[nInd, nPosIteMod] := TR1->ITEMOD
			aCols[nInd, nPosDItMod] := Posicione("JHW",1,xFilial("JHW") + aCols[nInd, nPosCodMod] + aCols[nInd, nPosIteMod],"JHW_DESC")
		endif
		
		for i := 1 to len( aHeader )
			if ValType( aCols[nInd, i] ) == "U"
				aCols[nInd, i] := CriaVar( aHeader[i,2] )
			endif
		next i
		
		nInd++
		TR1->( dbSkip() )
	end
	
	oGetDados:ForceRefresh() // atualiza o objeto
	
	TR1->( dbCloseArea() ) // encerra a utilizacao do alias temporario
	dbSelectArea("JA2")    // garante que existira uma tabela aberta
else
	Aviso(STR0029,STR0028,{"OK"}) //##Aviso## O curso vigente informado nao existe
endif

return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ AC500Versao บAutor  ณ Gustavo Henrique  บ Data ณ 24/04/06   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Validar o campo versao do curso padrao informado na enchoiceบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Digitacao de Historico                                      บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500Versao()
Local lRet := .T.

JAF->( dbSetOrder( 1 ) )

If JAF->( MsSeek( xFilial() + M->JGL_CURSO ) )
	lRet := JAF->( MsSeek( xFilial() + M->JGL_CURSO + M->JGL_VERSAO ) )
	If ! lRet
		Help(" ", 1, "REGNOIS")
	EndIf
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ A500OutCur  บAutor  ณEduardo de Souza   บ Data ณ20/Set/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Validar o campo versao do curso padrao informado na enchoiceบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Digitacao de Historico                                      บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500OutCur(cNumRa, cCodCur, cCodDis, cAnoLet, cPeriod, aRet)
Local cQuery := ""
aRet := {}

//Retorna algum curso vigente / turma que atenda aos filtros requeridos
cQuery := "SELECT JAR_CODCUR, JAR_PERLET, JAR_HABILI, JBL_TURMA, JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, "
cQuery += " JBL_CODSAL, JBL_DIASEM, JBL_CODHOR, JBL_HORA1, JBL_HORA2 FROM "

cQuery += RetSQLName("JAR") + " JAR, " + RetSQLName("JAS") + " JAS, " + RetSQLName("JBL") + " JBL, " + RetSQLName("JBQ") + " JBQ "

cQuery += "WHERE JAR_CODCUR = JAS_CODCUR "
cQuery += "  AND JAR_PERLET = JAS_PERLET "
cQuery += "  AND JAR_HABILI = JAS_HABILI "
cQuery += "  AND JAS_CODCUR = JBL_CODCUR "
cQuery += "  AND JAS_PERLET = JBL_PERLET "
cQuery += "  AND JAS_HABILI = JBL_HABILI "
cQuery += "  AND JAS_CODDIS = JBL_CODDIS "
cQuery += "  AND JAS_CODCUR = JBQ_CODCUR "
cQuery += "  AND JAS_PERLET = JBQ_PERLET "
cQuery += "  AND JAS_HABILI = JBQ_HABILI "

cQuery += "  AND JAR_FILIAL = '" + xFilial("JAR") + "' "
cQuery += "  AND JAS_FILIAL = '" + xFilial("JAS") + "' "
cQuery += "  AND JBL_FILIAL = '" + xFilial("JBL") + "' "
cQuery += "  AND JBQ_FILIAL = '" + xFilial("JBQ") + "' "

cQuery += "  AND JAR_ANOLET = '" + cAnoLet + "' "
cQuery += "  AND JAR_PERIOD = '" + cPeriod + "' "
cQuery += "  AND JAS_CODDIS = '" + cCodDis + "' "

cQuery += "  AND JBQ_TIPO   = '4' " //Nota Unica
cQuery += "  AND JBQ_PESO   = 1   "
cQuery += "  AND JBQ_CHAMAD = '2' "
cQuery += "  AND JBQ_EXASUB = '2' "
cQuery += "  AND JBQ_ATIVID = '2' "

cQuery += "  AND JAR.D_E_L_E_T_ = ' ' "
cQuery += "  AND JAS.D_E_L_E_T_ = ' ' "
cQuery += "  AND JBL.D_E_L_E_T_ = ' ' "
cQuery += "  AND JBQ.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJAR", .F., .F. )

If QRYJAR->(!Eof())
	aAdd(aRet, { QRYJAR->JAR_CODCUR, QRYJAR->JAR_PERLET, QRYJAR->JAR_HABILI, QRYJAR->JBL_TURMA, QRYJAR->JBL_CODLOC, ;
	QRYJAR->JBL_CODPRE, QRYJAR->JBL_ANDAR, QRYJAR->JBL_CODSAL, QRYJAR->JBL_DIASEM, QRYJAR->JBL_CODHOR, QRYJAR->JBL_HORA1, QRYJAR->JBL_HORA2 } )
	A500CurAtu(cNumRa, cCodCur, cAnoLet, cPeriod, @aRet)
Endif

QRYJAR->(DbCloseArea())

DbSelectArea("JA2")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ A500CurAtu  บAutor  ณEduardo de Souza   บ Data ณ20/Set/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Validar o campo versao do curso padrao informado na enchoiceบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Digitacao de Historico                                      บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500CurAtu(cNumRa, cCodCur, cAnoLet, cPeriod, aRet)
Local cQuery := ""

aAdd(aRet,{ , , , } )

cQuery := "SELECT JBE_PERLET, JBE_HABILI, JBE_TURMA "
cQuery += " FROM " + RetSQLName("JBE") + " JBE "
cQuery += " WHERE JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += "   AND JBE_NUMRA  = '" + cNumRa  + "' "
cQuery += "   AND JBE_CODCUR = '" + cCodCur + "' "
cQuery += "   AND JBE_ANOLET = '" + cAnoLet + "' "
cQuery += "   AND JBE_PERIOD = '" + cPeriod + "' "
cQuery += "   AND JBE.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYJBE", .F., .F. )

If QRYJBE->(!Eof())
	aRet[2,1] := cCodCur
	aRet[2,2] := QRYJBE->JBE_PERLET
	aRet[2,3] := QRYJBE->JBE_HABILI
	aRet[2,4] := QRYJBE->JBE_TURMA
Endif

QRYJBE->(DbCloseArea())

DbSelectArea("JA2")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetJD1ItemบAutor  ณRafael Rodrigues    บ Data ณ 26/Set/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณIdentifica qual o proximo numero de item a ser utilizado na บฑฑ
ฑฑบ          ณcriacao de registros na tabela JD1.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACA500Proc                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GetJD1Item( cNumRA, cCodCur, cPerLet, cHabili, cNumReq )
Local cRet		:= StrZero( 1, TamSX3("JD1_ITEM")[1] )
Local cQuery	:= ""
Local cAlias	:= GetNextAlias()

Default cNumReq := Space(Len(JD1->JD1_NUMREQ))

cQuery := "select max(JD1_ITEM) ITEM"
cQuery += "  from "+RetSQLName("JD1")
cQuery += " where JD1_FILIAL = '"+xFilial("JD1")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JD1_NUMRA  = '"+cNumRA+"'"
cQuery += "   and JD1_CODCUR = '"+cCodCur+"'"
cQuery += "   and JD1_PERLET = '"+cPerLet+"'"
cQuery += "   and JD1_HABILI = '"+cHabili+"'"
cQuery += "   and JD1_NUMREQ = '"+cNumReq+"'"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., 'TOPCONN', TCGenQry(,, cQuery), cAlias, .F., .F. )

if (cAlias)->( !eof() )
	cRet := Soma1( (cAlias)->ITEM )
endif

(cAlias)->( dbCloseArea() )
dbSelectArea("JGM")

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAvaTela   บAutor  ณLeandro Duarte      บ Data ณ  10/19/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณcria็ใo de tela para apresentar na constru็ใo de tela para  บฑฑ
ฑฑบ          ณavalia็ใo                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AvaTela()
Local nCnt     := 0
Local nOpcA    := 0
Local cVarTemp := ""
Local oDlq     := Nil
Local cCadastro := STR0043
Local cLetra	:= 'T'
Local CODCUR	:= M->JGL_CODCUR
Local PERLET	:= ACOLS[N][aScan(aHeader, { |x| x[2] == "JGM_PERLET" })]
Local HABILI	:= ACOLS[N][aScan(aHeader, { |x| x[2] == "JGM_HABILI" })]
Local CDISCI	:= ACOLS[N][aScan(aHeader, { |x| x[2] == "JGM_CODDIS" })]
Local SITDIS	:= ACOLS[N][aScan(aHeader, { |x| x[2] == "JGM_SITDIS" })]
Local NOTAANT	:= &(readvar())
Local nPosPerLet	:= GDFieldPos( "JGM_PERLET" )
Local nPosHabili	:= GDFieldPos( "JGM_HABILI" )
Local nPosCodDis	:= GDFieldPos( "JGM_CODDIS" )
Local cAvali	:= ""
Local nLinMax	:= 0
Local cAva      := ""
Local aCampos	:= {"JGN_CODAVA","JGN_DESCAV","JGN_COMPAR","JGN_NOTA","JGN_CONCEI","JGN_DATA1","JGN_DATA2","JGN_PESO","JGN_TIPO","JGN_CHAMAD","JGN_DTAPON","JGN_EXASUB","JGN_ATIVID","JGN_CONSNC"}
Private aHeaderV := {}
Private aCOLSAv  := {}
Private nUsado  := 0
Private nOpcX	:= 4
Private oGetAV     := Nil
Private	nAval,lExstAva
if lExistJGN
if lAvaliac .AND. CDISCI == POSICIONE("JAS",2,XFILIAL("JAS")+M->JGL_CODCUR+aCols[ n, nPosPerLet ]+aCols[ n, nPosHabili ]+aCols[ n, nPosCodDis ],"JAS_CODDIS") .AND. SITDIS != '003'
	nAval		:= N
	aHeaderV	:= aHeader
	aCOLSAv		:= aCOLS
	aCOLS		:= {}
	aHeader		:= {}
	N			:= 1
	JBQ->(DBSETORDER(1))
	JGN->(DBSETORDER(2))//JGN_FILIAL+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODDIS+JGN_CODAVA
	IF JBQ->(dbSeek( XFILIAL("JBQ")+CODCUR+PERLET+HABILI)) .OR. JGN->(DBSEEK(XFILIAL("JGN")+CODCUR +PERLET + HABILI))
		// ESSE SEEK A BAIXO DEVE EXISTIR PELO MOTIVO DE EXISTIR A AVALIAวรO DO CADASTRO DO CURSO VIGENTE E NรO DA TABELA JGN
		JGN->(DBSEEK(XFILIAL("JGN")+CODCUR +PERLET + HABILI))
		dbSelectArea("SX3")
		dbSeek("JGN")
		While SX3->(!EOF()) .And. SX3->X3_ARQUIVO == 'JGN'
			IF X3USO(X3_USADO) .AND. cNivel >= X3_NIVEL
				nUsado++
				IF !(alltrim(SX3->X3_CAMPO) $ 'JGN_CODCUR,JGN_PERLET,JGN_HABILI,JGN_CODDIS,JGN_DATA1,JGN_DATA2,JGN_PESO,JGN_TIPO,JGN_CHAMAD,JGN_DTAPON,JGN_EXASUB,JGN_ATIVID,JGN_CONSNC')
					AADD(aHeader,{ AllTrim(X3Titulo()),;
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
				ENDIF
			Endif
			SX3->(dbSkip())
		End
		nCnt 		:= 1
		lExstAva 	:=	POSICIONE("JGN",3,XFILIAL("JGN")+M->JGL_NUM+CODCUR +PERLET + HABILI + CDISCI,"JGN_NUM+JGN_PERLET+JGN_CODDIS") ==  M->JGL_NUM+PERLET+CDISCI
		JGN->(DBSETORDER(2))
		IF !JGN->(DBSEEK(XFILIAL("JGN")+CODCUR +PERLET + HABILI + CDISCI ))
			JGN->(DBSETORDER(1))
			JGN->(DBSEEK(XFILIAL("JGN")+M->JGL_NUM+'01'+CODCUR +PERLET  + HABILI ))
			JGN->(DBSETORDER(2))
		ENDIF
		
		While (JBQ->(!EOF()) .And. JBQ->JBQ_FILIAL + JBQ->JBQ_CODCUR + JBQ->JBQ_PERLET + JBQ->JBQ_HABILI == xfilial("JGL") +CODCUR +PERLET + HABILI) .or.;
			(JGN->(!EOF()) .and. xfilial("JGL") +CODCUR +PERLET + HABILI == JGN->JGN_FILIAL+JGN->JGN_CODCUR+JGN->JGN_PERLET+JGN->JGN_HABILI)
			cAvali	:= JGN->JGN_CODAVA
			aAdd( aCOLS, Array(Len(aHeader)+1))
			nUsado:=0
			SX3->(DBSETORDER(1))
			SX3->(dbSeek('JGN'))
			While SX3->(!EOF()) .And. SX3->X3_ARQUIVO == 'JGN'
				IF X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .AND. !(alltrim(SX3->X3_CAMPO) $ 'JGN_CODCUR,JGN_PERLET,JGN_HABILI,JGN_CODDIS,JGN_DATA1,JGN_DATA2,JGN_PESO,JGN_TIPO,JGN_CHAMAD,JGN_DTAPON,JGN_EXASUB,JGN_ATIVID,JGN_CONSNC')
					nUsado++
					cVarTemp := "JGN->"+(SX3->X3_CAMPO)
					If SX3->X3_CONTEXT # "V"
						IF ALLTRIM(SX3->X3_CAMPO) == 'JGN_NUM'
							aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),M->JGL_NUM,&cVarTemp)
						ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_ITEM'
							aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),STRZERO(nCnt,2),&cVarTemp)
						ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_CODAVA'
							aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),JBQ->JBQ_CODAVA,&cVarTemp)
						ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_DESCAV'
							aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),JBQ->JBQ_DESC,&cVarTemp)
						ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_COMPAR'
							if !lExstAva
								aCOLS[nCnt][nUsado] := '1'
							else
								aCOLS[nCnt][nUsado] := POSICIONE("JGN",3,XFILIAL("JGN")+M->JGL_NUM+CODCUR +PERLET + HABILI + CDISCI + cAvali,"JGN_COMPAR")
							endif
						ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_NOTA'
							if !lExstAva
								aCOLS[nCnt][nUsado] := 0
							else
								aCOLS[nCnt][nUsado] := POSICIONE("JGN",3,XFILIAL("JGN")+M->JGL_NUM+CODCUR +PERLET + HABILI + CDISCI + cAvali,"JGN_NOTA")
							endif
						ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_CONCEI'
							if !lExstAva
								aCOLS[nCnt][nUsado] := SPACE(TAMSX3("JGN_CONCEI")[1])
							else
								aCOLS[nCnt][nUsado] := POSICIONE("JGN",3,XFILIAL("JGN")+M->JGL_NUM+CODCUR +PERLET + HABILI + CDISCI + cAvali,"JGN_CONCEI")
							endif
						ELSE
							aCOLS[nCnt][nUsado] := &cVarTemp
						ENDIF
					ElseIF X3_CONTEXT == "V"
						aCOLS[nCnt][nUsado] := CriaVar(AllTrim(X3_CAMPO))
					Endif
				Endif
				SX3->(dbSkip())
			End
			aCOLS[nCnt][nUsado+1] := .F.
			JBQ->(dbSkip())
			nCnt++
			lExstAva 	:=	POSICIONE("JGN",3,XFILIAL("JGN")+M->JGL_NUM+CODCUR +PERLET + HABILI + CDISCI,"JGN_NUM+JGN_PERLET+JGN_CODDIS") ==  M->JGL_NUM+PERLET+CDISCI
			JGN->(DBSETORDER(4))
			IF !JGN->(DBSEEK(XFILIAL("JGN")+STRZERO(nCnt,2) + CODCUR +PERLET + HABILI + CDISCI))
				JGN->(DBSETORDER(1))
				IF !JGN->(DBSEEK(XFILIAL("JGN")+M->JGL_NUM+STRZERO(nCnt,2)+CODCUR +PERLET + HABILI +CDISCI))
					JGN->(DBSEEK(XFILIAL("JGN")+M->JGL_NUM+STRZERO(nCnt,2)+CODCUR +PERLET + HABILI))
				ENDIF
				JGN->(DBSETORDER(2))
			ENDIF
		End
		nLinMax	:= len(aCols)
		DEFINE MSDIALOG oDlq TITLE cCadastro From 8,0 To 28,80 OF oMainWnd
		
		@ 15, 2 TO 42,315 LABEL "" OF oDlq PIXEL
		
		@ 24, 004 SAY STR0055  SIZE 70,7 PIXEL OF oDlq
		@ 24, 062 SAY STR0056    SIZE 70,7 PIXEL OF oDlq
		@ 24, 166 SAY STR0057 SIZE 70,7 PIXEL OF oDlq
		
		@ 23, 012 MSGET M->JGL_NUMRA When .F. SIZE 50,7 PIXEL OF oDlq
		@ 23, 080 MSGET POSICIONE("JA2",1,XFILIAL('JA2')+M->JGL_NUMRA,"ALLTRIM(JA2_NOME)")   When .F. SIZE 78,7 PIXEL OF oDlq
		@ 23, 192 MSGET ALLTRIM(POSICIONE("JAE",1,XFILIAL("JAE")+CDISCI,"JAE_DESC"))   When .F. SIZE 120,7 PIXEL OF oDlq
		oGetAv := MSNewGetDados():New(41,2,130,315,GD_DELETE+GD_UPDATE,"ac500AvOk('I')","ac500OkAv('I')",'+JGN_ITEM',{"JGN_COMPAR","JGN_NOTA","JGN_CONCEI"},,nLinMax,,,,,aHeader,aCols)
		oGetAv:obrowse:aarray:= acols
		oGetAv:obrowse:REFRESH()
		oGetAv:REFRESH()
		oDlq:REFRESH()
		cLetra	:= 'I'
	ELSE
		
		dbSelectArea("SX3")
		dbSeek("JGN")
		While SX3->(!EOF()) .And. SX3->X3_ARQUIVO == 'JGN'
			IF X3USO(X3_USADO) .AND. cNivel >= X3_NIVEL
				nUsado++
				IF !(SX3->X3_CAMPO $ 'JGN_CODCUR,JGN_PERLET,JGN_HABILI,JGN_CODDIS')
					AADD(aHeader,{ AllTrim(X3Titulo()),;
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
				ENDIF
			Endif
			SX3->(dbSkip())
		End
		
		JGN->(DBSETORDER(2))//JGN_FILIAL+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODDIS+JGN_CODAVA
		JGN->(DBSEEK(XFILIAL("JGN")+CODCUR +PERLET + HABILI ))
		nCnt := 0
		
		aAdd( aCOLS, Array(Len(aHeader)+1))
		
		nCnt++
		nUsado:=0
		SX3->(DBSETORDER(1))
		SX3->(dbSeek('JGN'))
		While SX3->(!EOF()) .And. SX3->X3_ARQUIVO == 'JGN'
			IF X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .AND. !(SX3->X3_CAMPO $ 'JGN_CODCUR,JGN_PERLET,JGN_HABILI,JGN_CODDIS')
				nUsado++
				cVarTemp := "JGN->"+(SX3->X3_CAMPO)
				If SX3->X3_CONTEXT # "V"
					IF ALLTRIM(SX3->X3_CAMPO) == 'JGN_NUM'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),M->JGL_NUM,&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_ITEM'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),STRZERO(nCnt,2),&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_CODAVA'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),GetSx8Num("JBQ","JBQ_CODAVA"),&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_DESCAV'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),space(tamsx3('JBQ_DESC')[1]),&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_COMPAR'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),'1',&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_NOTA'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),0,&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_CONCEI'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),SPACE(TAMSX3("JGN_CONCEI")[1]),&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_DESCAV'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),SPACE(TAMSX3("JBQ_DESC")[1]),&cVarTemp)
					elseif ALLTRIM(SX3->X3_CAMPO) == 'JGN_DATA1'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),STOD(' '),&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_DATA2'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),STOD(' '),&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_PESO'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),1,&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_TIPO'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),'1',&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_CHAMAD'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),'2',&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_DTAPON'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),STOD(' '),&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_EXASUB'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),'2',&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_ATIVID'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),'2',&cVarTemp)
					ELSEIF ALLTRIM(SX3->X3_CAMPO) == 'JGN_CONSNC'
						aCOLS[nCnt][nUsado] := IIF(EMPTY(&cVarTemp),'1',&cVarTemp)
					ELSE
						aCOLS[nCnt][nUsado] := &cVarTemp
					ENDIF
				ElseIF X3_CONTEXT == "V"
					aCOLS[nCnt][nUsado] := CriaVar(AllTrim(X3_CAMPO))
				Endif
			Endif
			SX3->(dbSkip())
		End
		aCOLS[nCnt][nUsado+1] := .F.
		DEFINE MSDIALOG oDlq TITLE cCadastro From 8,0 To 28,120 OF oMainWnd
		
		@ 15, 2 TO 42,475 LABEL "" OF oDlq PIXEL
		
		@ 24, 004 SAY STR0055  SIZE 70,7 PIXEL OF oDlq
		@ 24, 082 SAY STR0056    SIZE 70,7 PIXEL OF oDlq
		@ 24, 210 SAY STR0057 SIZE 70,7 PIXEL OF oDlq
		
		@ 23, 022 MSGET M->JGL_NUMRA When .F. SIZE 50,7 PIXEL OF oDlq
		@ 23, 100 MSGET POSICIONE("JA2",1,XFILIAL('JA2')+M->JGL_NUMRA,"ALLTRIM(JA2_NOME)")   When .F. SIZE 98,7 PIXEL OF oDlq
		@ 23, 234 MSGET ALLTRIM(POSICIONE("JAE",1,XFILIAL("JAE")+CDISCI,"JAE_DESC"))   When .F. SIZE 160,7 PIXEL OF oDlq
		oGetAv := MSNewGetDados():New(41,2,130,475,GD_INSERT+GD_DELETE+GD_UPDATE,"ac500AvOk('T')","ac500OkAv('T')",'+JGN_ITEM',aCampos,,,,,,,aHeader,aCols)
		oGetAv:obrowse:aarray:= acols
		oGetAv:obrowse:REFRESH()
		oGetAv:REFRESH()
		oDlq:REFRESH()
		cLetra	:= 'T'
	ENDIF
	n	:= len(acols)
	ACTIVATE MSDIALOG oDlq ON INIT EnchoiceBar(oDlq,{||nOpcA:=1,Iif(ac500OkAv(cLetra,codcur,perlet,habili),oDlq:End(),nOpcA:=0)},{|| nOpcA:=1,Iif(ac500OkAv(cLetra,codcur,perlet,habili),oDlq:End(),nOpcA:=0)})
	
	If nOpcA == 1
		Begin Transaction
			JGNGRV(CODCUR,PERLET,HABILI,CDISCI,oGetAv:aCols,NOTAANT)
		End Transaction
		aCOLS		:= aCOLSav
		aCOLSav		:= {}
		aHeader    	:= aHeaderV
		aHeaderV	:= {}
		n			:= nAval
		//ACOLS[oGetDados:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGM_MEDFIM" })] :=  AC500MDFI()
		//M->JGM_MEDFIM := AC500MDFI()
		oGetDados:obrowse:Refresh()
		oGetDados:Refresh()
	else
		//Nos casos onde nใo existirem avalia็๕es
		if !jbq->(dbseek( xfilial("JBQ")+codcur+perlet+habili))
			cAva := aCols[oGetAv:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DESCAV" })]
			if empty(cAva)
				Aviso(STR0029,STR0070,{"OK"})			
			endif 			
		endif     
		Begin Transaction
			JGNGRV(CODCUR,PERLET,HABILI,CDISCI,oGetAv:aCols,NOTAANT)
		End Transaction
		aCOLS		:= aCOLSav
		aCOLSav		:= {}
		aHeader    	:= aHeaderV
		aHeaderV	:= {}
		n			:= nAval
	Endif
endif
endif
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณac500AvOk บAutor  ณLeandro Duarte      บ Data ณ  10/23/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAvalinha a linha digitada                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
function ac500AvOk(cInfo)
Local lRet		:= .T.
Local cAva	:= oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CODAVA" })]
Local cAvad	:= oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DESCAV" })]
Local cNota	:= oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_NOTA" })]
Local cConc	:= oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CONCEI" })]
Local cCoMp	:= oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_COMPAR" })]
Local cDt1	:= iif(cInfo == 'T',oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })],"")
Local cDt2	:= iif(cInfo == 'T',oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })],"")
Local cTipo	:= iif(cInfo == 'T',oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })],"")
Local cCham	:= iif(cInfo == 'T',oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CHAMAD" })],"")
Local cDtAp	:= iif(cInfo == 'T',oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DTAPON" })],"")
Local cExSb	:= iif(cInfo == 'T',oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_EXASUB" })],"")
Local cAtv	:= iif(cInfo == 'T',oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_ATIVID" })],"")
Local cNC	:= iif(cInfo == 'T',oGetAv:aCols[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CONSNC" })],"")
default cInfo	:= 'I'

if cInfo == 'T'
	IF 	EMPTY(cAva)	.or. ;
		EMPTY(cAvad) .or.;
		(ACA500Ct() .and. EMPTY(cConc)) .or.;
		EMPTY(DTOS(cDt1))	 .or.;
		EMPTY(DTOS(cDt2))	 .or.;
		EMPTY(cAva)	 .or.;
		EMPTY(cTipo)  .or.;
		EMPTY(cCham)  .or.;
		EMPTY(cExSb)  .or.;
		EMPTY(cAtv)  .or.;
		EMPTY(cNC)
		ALERT(STR0058)
		lRet	:= .f.
		return(lRet)
	ELSEIF oGetAv:obrowse:nAt > 1
		nLL		:= oGetAv:obrowse:nAt
		if oGetAv:aCols[nLL-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })] >  oGetAv:aCols[nLL][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })] .or.;
			oGetAv:aCols[nLL][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })] <  oGetAv:aCols[nLL-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })] .and. ;
			oGetAv:aCols[nLL][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })] >  oGetAv:aCols[nLL-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })]
			if	oGetAv:aCols[nLL-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })] $ '1,2,3' .and. ;
				oGetAv:aCols[nLL][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })]   $ '1,2,3'
				ALERT(STR0044)
				lRet	:= .f.
				return(lRet)
			elseif oGetAv:aCols[nLL-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })] == oGetAv:aCols[nLL][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })]
				ALERT(STR0044)
				lRet	:= .f.
				return(lRet)
			elseif oGetAv:aCols[nLL][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })] >  oGetAv:aCols[nLL][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })]
				ALERT(STR0044)
				lRet	:= .f.
				return(lRet)
			endif
		endif
	ENDIF
elseif cInfo == 'I'
	IF 	EMPTY(cAva)	.or. ;
		EMPTY(cAvad) .or.;
		(ACA500Ct() .and. EMPTY(cConc))
		ALERT(STR0058)
		lRet	:= .f.
		return(lRet)
	ENDIF
endif

return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณac500OkAv บAutor  ณLeandro Duarte      บ Data ณ  10/23/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณavalia se tudo o que foi digitado esta correto.             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
function ac500OkAv(cInfo,codcur,perlet,habili)
Local lRet		:= .T.
Local cAva,cAvad,cNota,cConc,cDt1,cDt2,cTipo,cCham,cDtAp,cExSb,cAtv,cNC,cCoMp
Local nVolt		:= 0  
local aNotas    := {}

default cInfo	:= 'I'

for nVolt := 1 to len(acols)
	
	cAva	:= oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CODAVA" })]
	cAvad	:= oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DESCAV" })]
	cNota	:= oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_NOTA" })]
	cConc	:= oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CONCEI" })]
	cCoMp	:= oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_COMPAR" })]
	cDt1	:= iif(cInfo == 'T',oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })],"")
	cDt2	:= iif(cInfo == 'T',oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })],"")
	cTipo	:= iif(cInfo == 'T',oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })],"")
	cCham	:= iif(cInfo == 'T',oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CHAMAD" })],"")
	cDtAp	:= iif(cInfo == 'T',oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DTAPON" })],"")
	cExSb	:= iif(cInfo == 'T',oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_EXASUB" })],"")
	cAtv	:= iif(cInfo == 'T',oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_ATIVID" })],"")
	cNC		:= iif(cInfo == 'T',oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CONSNC" })],"")
	
	if cInfo == 'T'
		IF 	EMPTY(cAva)	.or. ;
			EMPTY(cAvad) .or.;
			(ACA500Ct() .and. EMPTY(cConc)) .or.;
			EMPTY(DTOS(cDt1))	 .or.;
			EMPTY(DTOS(cDt2))	 .or.;
			EMPTY(cAva)	 .or.;
			EMPTY(cTipo)  .or.;
			EMPTY(cCham)  .or.;
			EMPTY(cExSb)  .or.;
			EMPTY(cAtv)  .or.;
			EMPTY(cNC)
			ALERT(STR0058)
			lRet	:= .f.
			return(lRet)
		elseif nVolt > 1
			if oGetAv:aCols[nVolt-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })] >  oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })] .or.;
				oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })] <  oGetAv:aCols[nVolt-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })] .and.;
				oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })] >  oGetAv:aCols[nVolt-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })]
				if oGetAv:aCols[nVolt-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })] $ '1,2,3' .and. ;
					oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })]   $ '1,2,3' .and. ;
					ALERT(STR0044)
					lRet	:= .f.
					return(lRet)
				elseif oGetAv:aCols[nVolt-1][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })] == oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })]
					ALERT(STR0044)
					lRet	:= .f.
					return(lRet)
				elseif oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })] >  oGetAv:aCols[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })]
					ALERT(STR0044)
					lRet	:= .f.
					return(lRet)
				endif
			endif
		ENDIF
	elseif cInfo == 'I'
		IF 	EMPTY(cAva)	.or. ;
			EMPTY(cAvad) .or.;
			(ACA500Ct() .and. EMPTY(cConc))
			ALERT(STR0058)
			lRet	:= .f.
			return(lRet)
		ENDIF
	endif
	//Nos casos onde foram incluํdas Notas em Branco no aCols relativo a Avalia็๕es
	if empty(cNota)
		aadd( aNotas, cNota )
	endif
	
next nVolt    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida a consist๊ncia relativa a exist๊ncia de avalia็๕es para ณ
//ณposterior Aviso ao usuแrio.                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู       
nRecno := jbq->( recno() )
if len(aNotas) > 0
	jbq->( dbsetorder(1) )
	if jbq->(dbseek( xfilial("JBQ")+codcur+perlet+habili))
		if Aviso(STR0029,STR0071,{STR0072,STR0073}) == 1
			lRet := .t.
		else
			lRet := .f.
		endif
	endif
endif        
jbq->( dbgoto( nRecno ) )

return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA500Nt  บAutor  ณLeandro Duarte      บ Data ณ  10/23/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida็ใo para habilitar o apontamento por nota             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
function ACA500Nt()
Local lRet	:= .t.
Local cCodcur	:= M->JGL_CODCUR
Local cPerlet	:= ACOLSav[Naval][aScan(aHeaderV, { |x| x[2] == "JGM_PERLET" })]
Local cHabili	:= ACOLSav[Naval][aScan(aHeaderV, { |x| x[2] == "JGM_HABILI" })]
Local cDisci	:= ACOLSav[Naval][aScan(aHeaderV, { |x| x[2] == "JGM_CODDIS" })]
Local aAreaJAR	:= JAR->(Getarea())
JAR->(DBSETORDER(1))
JAR->(DBSEEK(XFILIAL("JAR")+cCodCur+cPerlet+cHabili))
if JAR->JAR_CRIAVA != '1' .or. M->JGL_CRIAVA != '1'
	lRet	:= .F.
ENDIF
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA500Ct  บAutor  ณLeandro Duarte      บ Data ณ  10/23/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida็ใo para habilitar o apontamento por Conceito         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
function ACA500Ct()
Local lRet	:= .t.
Local cCodcur	:= M->JGL_CODCUR
Local cPerlet	:= ACOLSav[Naval][aScan(aHeaderV, { |x| x[2] == "JGM_PERLET" })]
Local cHabili	:= ACOLSav[Naval][aScan(aHeaderV, { |x| x[2] == "JGM_HABILI" })]
Local cDisci	:= ACOLSav[Naval][aScan(aHeaderV, { |x| x[2] == "JGM_CODDIS" })]
Local aAreaJAR	:= JAR->(Getarea())
JAR->(DBSETORDER(1))
JAR->(DBSEEK(XFILIAL("JAR")+cCodCur+cPerlet+cHabili))
if JAR->JAR_CRIAVA != '2'  .or. M->JGL_CRIAVA != '2'
	lRet	:= .F.
ENDIF
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณJGNGRV    บAutor  ณLeandro Duarte      บ Data ณ  10/23/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณgrava a tabela de avalia็ใo                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION JGNGRV(CODCUR,PERLET,HABILI,CDISCI,aRet,cNotaAnt)
Local lSeek1	:= .t.
Local lSeek2	:= .t.
Local cAva		:= ""
Local nVolt 	:= 0
Local d1,d2,ps,tp,cd,dp,es,tv,nc
for nVolt := 1 to len(aRet)
	IF !aRet[nVolt][LEN(AHEADER)+1]
		cAva	:= aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CODAVA" })]
		JBQ->(DBSETORDER(1))
		JBQ->(dbSeek( XFILIAL("JBQ")+CODCUR+PERLET+HABILI))
		JGN->(DBSETORDER(1))//JGN_FILIAL+JGN_NUM+JGN_ITEM+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODAVA+JGN_CODDIS
		lSeek1		:= JGN->(DBSEEK(XFILIAL("JGN")+ M->JGL_NUM + STRZERO(nVolt,2) + CODCUR + PERLET + HABILI ))
		IF lSeek1
			d1	:= JGN->JGN_DATA1
			d2	:= JGN->JGN_DATA2
			ps	:= JGN->JGN_PESO
			tp	:= JGN->JGN_TIPO
			cd	:= JGN->JGN_CHAMAD
			dp	:= JGN->JGN_DTAPON
			es	:= JGN->JGN_EXASUB
			tv	:= JGN->JGN_ATIVID
			nc	:= JGN->JGN_CONSNC
		ENDIF
		JGN->(DBSETORDER(3))//JGN_FILIAL+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODAVA+JGN_CODDIS
		lSeek2		:= JGN->(DBSEEK(XFILIAL("JGN")+IIF(INCLUI,M->JGL_NUM,JGL->JGL_NUM)+CODCUR +PERLET + HABILI + CDISCI + cAva ))
		Reclock("JGN",!lSeek2)
		JGN->JGN_FILIAL		:= XFILIAL("JGN")
		JGN->JGN_NUM		:= IIF(INCLUI,M->JGL_NUM,JGL->JGL_NUM)
		JGN->JGN_ITEM		:= aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_ITEM" })]
		JGN->JGN_CODAVA		:= cAva
		JGN->JGN_DESCAV		:= aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DESCAV" })]
		JGN->JGN_COMPAR		:= IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_COMPAR" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_COMPAR" })],JBQ->JBQ_COMPAR)
		JGN->JGN_NOTA		:= iif(empty(aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_NOTA" })]),cNotaAnt,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_NOTA" })])
		JGN->JGN_CONCEI		:= aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CONCEI" })]
		JGN->JGN_CODCUR		:= CODCUR
		JGN->JGN_PERLET		:= PERLET
		JGN->JGN_HABILI		:= HABILI
		JGN->JGN_CODDIS		:= CDISCI
		JGN->JGN_DATA1		:= iif(lSeek1 ,d1,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })],JBQ->JBQ_DATA))
		JGN->JGN_DATA2		:= iif(lSeek1 ,d2,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })],JBQ->JBQ_DATA2))
		JGN->JGN_PESO		:= iif(lSeek1 ,ps,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_PESO" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_PESO" })],JBQ->JBQ_PESO))
		JGN->JGN_TIPO		:= iif(lSeek1 ,tp,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_TIPO" })],JBQ->JBQ_TIPO))
		JGN->JGN_CHAMAD		:= iif(lSeek1 ,cd,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CHAMAD" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CHAMAD" })],JBQ->JBQ_CHAMAD))
		JGN->JGN_DTAPON		:= iif(lSeek1 ,dp,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DTAPON" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DTAPON" })],JBQ->JBQ_DTAPON))
		JGN->JGN_EXASUB		:= iif(lSeek1 ,es,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_EXASUB" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_EXASUB" })],JBQ->JBQ_EXASUB))
		JGN->JGN_ATIVID		:= iif(lSeek1 ,tv,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_ATIVID" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_ATIVID" })],JBQ->JBQ_ATIVID))
		JGN->JGN_CONSNC		:= iif(lSeek1 ,nc,IIF(aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CONSNC" })>0,aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CONSNC" })],JBQ->JBQ_CONSNC))
		MsUnlock()
	ELSE
		cAva	:= aRet[nVolt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_CODAVA" })]
		JGN->(DBSETORDER(2))//JGN_FILIAL+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODAVA+JGN_CODDIS
		lSeek2		:= JGN->(DBSEEK(XFILIAL("JGN")+CODCUR +PERLET + HABILI + CDISCI + cAva ))
		IF lSeek2
			RECLOCK("JGN",.F.)
			JGN->(DBDELETE())
			MSUNLOCK()
		ENDIF
	ENDIF
next nVolt
return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDESGRVJDN บAutor  ณLeandro Duarte      บ Data ณ  10/23/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณdeleta o registro da avalia็ใo                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function DESGRVJDN()
JGN->(DBSETORDER(3))//JGN_FILIAL+JGN_NUM+JGN_CODCUR+JGN_PERLET+JGN_HABILI+JGN_CODDIS+JGN_AVALIA
while JGN->(DBSEEK(XFILIAL("JGN")+M->JGL_NUM + M->JGL_CODCUR))
	Reclock("JGN",.f.)
	JGN->(dbdelete())
	MsUnlock()
end
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC500DT1  บAutor  ณLEANDRO DUARTE      บ Data ณ  10/24/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo da data de inicio da avalia็ใo dentro do periodo บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
FUNCTION AC500DT1()
Local lRet	:= .F.
Local Dt1	:= ACOLSav[oGetDados:obrowse:nAt][aScan(aHeaderV, { |x| alltrim(x[2]) == "JGM_DATA1" })]
Local Dt2	:= ACOLSav[oGetDados:obrowse:nAt][aScan(aHeaderV, { |x| alltrim(x[2]) == "JGM_DATA2" })]
Local DtAtu	:= M->JGN_DATA1
IF (Dt1 <= DtAtu .and. Dt2 >= DtAtu)
	lRet	:= .t.
else
	Alert(STR0045)
endif
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC500DT2  บAutor  ณLEANDRO DUARTE      บ Data ณ  10/24/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo da data de termino da avalia็ใo dentro do periodoบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
FUNCTION AC500DT2()
Local lRet	:= .F.
Local Dt1	:= ACOLSav[oGetDados:obrowse:nAt][aScan(aHeaderV, { |x| alltrim(x[2]) == "JGM_DATA1" })]
Local Dt2	:= ACOLSav[oGetDados:obrowse:nAt][aScan(aHeaderV, { |x| alltrim(x[2]) == "JGM_DATA2" })]
Local DtAtu	:= M->JGN_DATA2
Local DtAt1	:= ACOLS[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA1" })]

IF (Dt1 <= DtAtu .and. Dt2 >= DtAtu) .and. (DtAt1 <= DtAtu)
	lRet	:= .t.
else
	Alert(STR0045)
endif
return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC500DT3  บAutor  ณLEANDRO DUARTE      บ Data ณ  10/24/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo da data de limite de apontamento dentro do periodoฑฑ
ฑฑบ          ณ do curso                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
FUNCTION AC500DT3()
Local lRet	:= .F.
Local Dt1	:= ACOLSav[oGetDados:obrowse:nAt][aScan(aHeaderV, { |x| alltrim(x[2]) == "JGM_DATA1" })]
Local Dt2	:= ACOLSav[oGetDados:obrowse:nAt][aScan(aHeaderV, { |x| alltrim(x[2]) == "JGM_DATA2" })]
Local DtAtu	:= M->JGN_DTAPON
Local DtAt2	:= ACOLS[oGetAv:obrowse:nAt][aScan(aHeader, { |x| alltrim(x[2]) == "JGN_DATA2" })]
IF (Dt1 <= DtAtu .and. Dt2 >= DtAtu) .and. (DtAt2<=DtAtu)
	lRet	:= .t.
else
	Alert(STR0045)
endif
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMedFim500 บAutor  ณLeandro Duarte      บ Data ณ  10/31/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ busca a rotina que faz o calculo final do aluno na disci-  บฑฑ
ฑฑบ          ณplina                                                       บฑฑ
ฑฑบ          ณcTipo parametro que informa qual ้ o tipo de avalia็ใo      บฑฑ
ฑฑบ          ณ1=Regular;2=Exame;3=Integrada;4=Nota Unica                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
function MedFim500(aTipo)
Local nVoly  := 0
local lSeek	 := .F. 
                  
jgm->( Dbsetorder(1) )
for nVoly := 1 to len(aTipo)
	Processa( { || AC290CalcM(aTipo[nVoly][1], aTipo[nVoly][2], aTipo[nVoly][3], aTipo[nVoly][4], aTipo[nVoly][5], aTipo[nVoly][6], aTipo[nVoly][7], aTipo[nVoly][8], aTipo[nVoly][9] ) }, STR0040)
	lSeek	:= JGM->(DbSeek(aTipo[nVoly][10]))
	IF lSeek
		RECLOCK("JGM",!lSeek)
		JGM->JGM_MEDFIM	:= POSICIONE("JC7",1,xFilial("JC7")+aTipo[nVoly][11],"JC7_MEDFIM")//aTipo[nVoly][11] = JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP
		JGM->JGM_MEDCON	:= POSICIONE("JC7",1,xFilial("JC7")+aTipo[nVoly][11],"JC7_MEDCON")
		JGM->JGM_SITUAC	:= aSituac[ASCAN(aSituac,{|x| x[2]==JC7->JC7_SITUAC})][1]
		MSUNLOCK()
	ENDIF
next nVoly 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณultimJBQ  บAutor  ณLeandro Duarte      บ Data ณ  10/31/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ cria็ใo de busca na tabela jgn para saber qual ้ o ultimo  บฑฑ
ฑฑบ          ณ tipo de apontamento de nota da avalia็ใo                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function ultimJBQ(cChveSTur,DISCIP)
Local cRet		:= ""
Local aAreJGN	:= JGN->(GETAREA())
Local nRecno
JGN->(DBSETORDER(2))
IF JGN->(Dbseek(xFilial("JGN")+cChveSTur+DISCIP))
	While xFilial("JGN")+cChveSTur+DISCIP == JGN->(JGN_FILIAL + JGN_CODCUR + JGN_PERLET + JGN_HABILI + JGN_CODDIS)
		cRet		:= JGN->JGN_TIPO
		JGN->(DbSkip())
	END
ELSE                   
	nRecno := jbq->( recno() )
	jbq->( dbsetorder(1) )    
	if jbq->( dbseek( xfilial("JBQ")+cChveSTur ) )
		while jbq->( !eof() .and. jbq_filial+jbq_codcur+jbq_perlet+jbq_habili == xfilial("JBQ")+cChveSTur ) 
			if jbq->jbq_tipo $ "4"	//Nota Unica	
				cRet := jbq->jbq_tipo  
				exit				        			
			else
				cRet := "1" //Avalia็ใo Regular
				exit
			endif
			jbq->( dbskip() )
		end
	endif    
	jbq->( dbgoto(nRecno) )
ENDIF
RESTAREA(aAreJGN)
return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA500EstHisบAutor  ณLeandro Duarte      บ Data ณ  11/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria็ใo de Estorno de processamento para os casos de erro  บฑฑ
ฑฑบ          ณdo digitador                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500EstHis()

If JGL->JGL_STATUS == '1'	// Processado
	IF AVISO(STR0046,STR0047,{STR0048,STR0049})==2
		// Atencao ### Esta digitacao de historico nใo foi processada. Selecione uma digitacao que esteja Processada.
		Aviso( STR0011, STR0041, { "Ok" } )
		Return
	endif
Endif
begin transaction
Processa( { || ACA500EstP(JGL->(RECNO())) } )
Reclock("JGL",.F.)
JGL->JGL_STATUS  := '1'
MSUNLOCK()
JBE->( dbSetOrder( 1 ) )	// ordem de estorno	14
IF !JBE->(DBSEEK(xFilial("JBE")+JGL->JGL_NUMRA))
	Reclock("JA2",.F.)
	JA2->JA2_STATUS  := '2'
	MSUNLOCK()
ENDIF
End Transaction
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA500EstPบAutor  ณLeandro Duarte      บ Data ณ  11/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de estorno, lista todas as tabelas e deleta o regis-บฑฑ
ฑฑบ          ณtro do aluno ja processado                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
function ACA500EstP(nRecJGL)
Local	cNumra		:=	""
Local	cCodCur		:=	""
Local	cPerlet		:=	""
Local	cHabili		:=	""
Local	cTurma		:=	""
Local	cDiscip		:=	""
Local	ChavCompl	:=	""
Local   lComponent  := TCCanOpen(RetSqlName("JHZ"))//Verifica se existe a implementacao de Componentes Curriculares

JGL->( DbGoto(nRecJgl))
JGM->( dbSetOrder( 1 ) )
JGM->( dbSeek( xFilial("JGM") + JGL->JGL_NUM ) )

cNumra		:=	JGL->JGL_NUMRA
cCodCur		:=	JGL->JGL_CODCUR
cPerlet		:=	JGM->JGM_PERLET
cHabili		:=	JGM->JGM_HABILI
cTurma		:=	posicione("JBE",1,xFilial("JBE")+cNumra	+cCodCur+cPerlet+cHabili,"JBE_TURMA")
cDiscip		:= 	JGM->JGM_CODDIS
ChavCompl	:=	cNumra	+	cCodCur		+	cPerlet		+	cHabili		+	cTurma

While JGM->(!EOF()) .AND. JGM->JGM_NUM == JGL->JGL_NUM
	cNumra		:=	JGL->JGL_NUMRA
	cCodCur		:=	JGL->JGL_CODCUR
	cPerlet		:=	JGM->JGM_PERLET
	cHabili		:=	JGM->JGM_HABILI
	cTurma		:=	posicione("JBE",1,xFilial("JBE")+cNumra	+cCodCur+cPerlet+cHabili,"JBE_TURMA")
	cDiscip		:= 	JGM->JGM_CODDIS
	ChavCompl	:=	cNumra	+	cCodCur		+	cPerlet		+	cHabili		+	cTurma
	ChavComdS	:=	cNumra	+	cCodCur		+	cPerlet		+	cHabili		+	cDiscip
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUSรO DE DADOS FINANCEIRO DO ALUNOณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SE1->( dbSetOrder( 18 ) )	// ordem de estorno	02
	SE1->(DBSEEK(xFilial("SE1")+cNumra))
	WHILE cNumra == SE1->E1_NUMRA
		IF ALLTRIM(SE1->E1_NRDOC) == ALLTRIM(cCodCur+cPerlet) .OR. ALLTRIM(cCodCur+cPerlet+cDiscip) == ALLTRIM(SE1->E1_NRDOC)
			SE5->( dbSetOrder( 7 ) )	// ordem de estorno	01
			WHILE SE5->(DBSEEK(xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
				RECLOCK("SE5",.F.)
				SE5->(DBDELETE())
				MSUNLOCK()
				SE5->(DBSKIP())
			END
			RECLOCK("SE1",.F.)
			SE1->(DBDELETE())
			MSUNLOCK()
		ENDIF
		SE1->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUSรO DE OCORRENCIASณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBU->( dbSetOrder( 1 ) )	// ordem de estorno	03
	WHILE JBU->(DBSEEK(xFilial("JBU")+ cNumra + cCodCur + cPerlet + cHabili))
		RECLOCK("JBU",.F.)
		JBU->(DBDELETE())
		MSUNLOCK()
		JBU->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR OS REGISTROS DO ALUNO X DOCUMENTOSณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JC6->( dbSetOrder( 1 ) )	// ordem de estorno	05
	WHILE JC6->(DBSEEK(xFilial("JC6")+cNumra))
		RECLOCK("JC6",.F.)
		JC6->(DBDELETE())
		MSUNLOCK()
		JC6->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR O HISTORICO DE NOTAS ALTERADASณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JD7->( dbSetOrder( 1 ) )	// ordem de estorno	06
	IF JD7->(DBSEEK(xFilial("JD7")+cCodCur+cPerlet+cHabili+cTurma))
		WHILE cCodCur+cPerlet+cHabili+cTurma+cDiscip == JD7->(JD7_CODCUR+JD7_PERLET+JD7_HABILI+JD7_TURMA+JD7_CODDIS)
			IF JD7->JD7_NUMRA == cNumra
				RECLOCK("JD7",.F.)
				JD7->(DBDELETE())
				MSUNLOCK()
			ENDIF
			JD7->(DBSKIP())
		END
	ENDIF
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR O HISTORICO DE FALTAS ALTERADASณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JD8->( dbSetOrder( 1 ) )	// ordem de estorno	07
	WHILE JD8->(DBSEEK(xFilial("JD7")+ChavCompl))
		RECLOCK("JD7",.F.)
		JD7->(DBDELETE())
		MSUNLOCK()
		JD8->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR O APONTAMENTO DE FALTA DO ALUNO ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JCH->( dbSetOrder( 2 ) )	// ordem de estorno	09
	WHILE JCH->(DBSEEK(xFilial("JCH")+ChavCompl))
		RECLOCK("JCH",.F.)
		JCH->(DBDELETE())
		MSUNLOCK()
		JCH->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR O APONTAMENTO DE NOTAS DO ALUNO ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBS->( dbSetOrder( 2 ) )	// ordem de estorno	10
	WHILE JBS->(DBSEEK(xFilial("JBS")+ChavCompl))
		RECLOCK("JBS",.F.)
		JBS->(DBDELETE())
		MSUNLOCK()
		JBS->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR O APONTAMENTO DE DISCIPLINAS DISPENSADAS PARA O ALUNO ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JCO->( dbSetOrder( 1 ) )	// ordem de estorno	12
	WHILE JCO->(DBSEEK(xFilial("JCO")+ChavComdS))
		RECLOCK("JCO",.F.)
		JCO->(DBDELETE())
		MSUNLOCK()
		JCO->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR A MATRICULA DO ALUNO ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JC7->( dbSetOrder( 1 ) )	// ordem de estorno	13
	WHILE JC7->(DBSEEK(xFilial("JC7")+ChavCompl))
		RECLOCK("JC7",.F.)
		JC7->(DBDELETE())
		MSUNLOCK()
		JC7->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR A DISCIPLINAS EXTRA CURRICULAR DO ALUNO ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JD1->( dbSetOrder( 2 ) )	// ordem de estorno	13
	WHILE JD1->(DBSEEK(xFilial("JC7")+ChavComdS))
		RECLOCK("JD1",.F.)
		JD1->(DBDELETE())
		MSUNLOCK()
		JD1->(DBSKIP())
	END
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEXCLUIR A MATRICULA DO ALUNO ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBE->( dbSetOrder( 1 ) )	// ordem de estorno	14
	WHILE JBE->(DBSEEK(xFilial("JBE")+cNumra+cCodCur+cPerlet+cHabili+cTurma))
		RECLOCK("JBE",.F.)
		JBE->(DBDELETE())
		MSUNLOCK()
		JBE->(DBSKIP())
	END
	
	if lComponent //Se existe a implementacao de Componentes Curriculares	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEXCLUIR OS COMPONENTES DO ALUNOณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JI6->( dbSetOrder( 1 ) ) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
		WHILE JI6->(DBSEEK(xFilial("JI6")+cNumra+cCodCur))
			RECLOCK("JI6",.F.)
			JI6->(DBDELETE())
			MSUNLOCK()
			JI6->(DBSKIP())
		END
	endif
	
	JGM->(DBSKIP())
END

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc500Abil บAutor  ณLeandro Duarte      บ Data ณ  11/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ fun็ใo para analisar se deve editar os campos de avalia็ใo บฑฑ
ฑฑบ          ณ quando ja existe a avalia็ใo cadastrada.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac500Abil()
Local lRet		:= .T.
Local cCodCur	:= M->JGL_CODCUR
Local cPerlet	:= ACOLSAV[nAval][aScan(aHeaderV, { |x| alltrim(x[2]) == "JGM_PERLET" })]
Local cHabili	:= ACOLSAV[nAval][aScan(aHeaderV, { |x| alltrim(x[2]) == "JGM_HABILI" })]
JGN->(DBSETORDER(2))
JBQ->(DBSETORDER(1))
IF JBQ->(dbSeek( XFILIAL("JBQ")+cCODCUR+cPERLET+cHABILI)) .OR. JGN->(DBSEEK(XFILIAL("JGN")+cCODCUR +cPERLET + cHABILI))
	lRet		:= .F.
ENDIF
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA500GrHsLtบAutor  ณLeandro Duarte      บ Data ณ  11/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria um processamento em lote isso fara que o sistema procesบฑฑ
ฑฑบ          ณse mais de um historico simultaneo                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
function A500GrHsLt()
Local cPerg		:= 'ACA500'
Local cTitulo := STR0050
Local cDesc1  := STR0051
Local cDesc2  := STR0052
Local cDesc3  := STR0053
Local cDesc4  := " "
Local cDesc5  := " "
Local nOpc    := 0
Local nOpca	  := 0
Local aButton := {}
Local aSay	  := {}
Private oProcess	:= NIL

ValidPerg(cPerg)
Pergunte(cPerg,.F.)

aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
aAdd( aSay, cDesc4 )
aAdd( aSay, cDesc5 )

aAdd( aButton, { 5, .T., {|| Pergunte(cPerg,.T. ) , nOpca	:= 1   }} )
aAdd( aButton, { 1, .T., {|| iif(nOpca==1,(nOpc := 1, FechaBatch()),(nOpc := 1, iif(Pergunte(cPerg,.T. ),nOpc := 1,nOpc := 0),FechaBatch())) }} )
aAdd( aButton, { 2, .T., {|| FechaBatch()            }} )

FormBatch( cTitulo, aSay, aButton )
	
If nOpc <> 1
	Return Nil
Endif

oProcess := MsNewProcess():New({|lEnd| RodHstLot(lEnd,mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,mv_par07,mv_par08,mv_par09,mv_par10,oProcess)},"Listando ...","",.T.)
oProcess:Activate()
Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidPerg บAutor  ณLeandro Silva Duarteบ Data ณ   08/11/06  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria os parametros da sx1 para a pergunta de sele็ใo de    บฑฑ
ฑฑบ          ณ alunos formados                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ValidPerg(cPerg)
Local nx,ny
Local aRegs  	:= {}
Local nSX1Order	:= SX1->(IndexOrd())
Local nTam      := 0

cPerg		:= Left(cPerg,6)

SX1->(dbSetOrder(1))
nTam:=Len(SX1->X1_GRUPO)

Aadd(aRegs,{cPerg,"01","Reg. Academico de   ",	"",	"",	"mv_ch1",	"C",	tamsx3("JA2_NUMRA")[1]	,	0,	0,	"G",	"",	"mv_par01",	"",  		"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"JA2",		""	})
Aadd(aRegs,{cPerg,"02","Reg. Academico at้  ",	"",	"",	"mv_ch2",	"C",	tamsx3("JA2_NUMRA")[1]	,	0,	0,	"G",	"",	"mv_par02",	"",  		"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"JA2",		""	})
Aadd(aRegs,{cPerg,"03","Situa็ใo de         ",	"",	"",	"mv_ch3",	"C",	tamsx3("JBE_SITUAC")[1]	,	0,	0,	"G",	"",	"mv_par03",	"",  		"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",		""	})
Aadd(aRegs,{cPerg,"04","Situa็ใo at้        ",	"",	"",	"mv_ch4",	"C",	tamsx3("JBE_SITUAC")[1]	,	0,	0,	"G",	"",	"mv_par04",	"",  		"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",		""	})
Aadd(aRegs,{cPerg,"05","Curso Vigente de    ",	"",	"",	"mv_ch5",	"C",	tamsx3("JBE_CODCUR")[1]	,	0,	0,	"G",	"",	"mv_par05",	"",			"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"JAH",		""	})
Aadd(aRegs,{cPerg,"06","Curso Vigente at้   ",	"",	"",	"mv_ch6",	"C",	tamsx3("JBE_CODCUR")[1]	,	0,	0,	"G",	"",	"mv_par06",	"",			"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"JAH",		""	})
Aadd(aRegs,{cPerg,"07","Curso Padrใo de     ",	"",	"",	"mv_ch7",	"C",	tamsx3("JAH_CURSO")[1]	,	0,	0,	"G",	"",	"mv_par07",	"",			"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"JAF",		""	})
Aadd(aRegs,{cPerg,"08","Curso Padrใo at้    ",	"",	"",	"mv_ch8",	"C",	tamsx3("JAH_CURSO")[1]	,	0,	0,	"G",	"",	"mv_par08",	"",			"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"JAF",		""	})
Aadd(aRegs,{cPerg,"09","Num. do Historico de",	"",	"",	"mv_ch9",	"C",	tamsx3("JGL_NUM")[1]	,	0,	0,	"G",	"",	"mv_par09",	"",			"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",		""	})
Aadd(aRegs,{cPerg,"10","Num. do Historico at้",	"",	"",	"mv_chA",	"C",	tamsx3("JGL_NUM")[1]	,	0,	0,	"G",	"",	"mv_par10",	"",			"",	"",	"",	"",				"",  					"",	"",	"",	"",  		"",  					"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",	"",		""	})

For nX := 1 to Len(aRegs)
	If !SX1->(dbSeek(Padr(cPerg,nTam)+aRegs[nX,2]))
		RecLock('SX1',.T.)
		For nY:=1 to FCount()
			If nY <= Len(aRegs[nX])
				SX1->(FieldPut(nY,aRegs[nX,nY]))
			Endif
		Next nY
		MsUnlock()
	Endif
Next nX

SX1->(dbSetOrder(nSX1Order))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC_h       บAutor  ณLeandro Duarte      บ Data ณ  11/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ captura qual ้ a configura็ใo que o usuario esta utilizandoบฑฑ
ฑฑบ          ณ no monitor e configura a tela para nใo estourar os limites บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function C_H(nTam)

Local nHRes	:= GetScreenRes()[1] //Resolucao horizontal do monitor

Do Case
	Case nHRes == 640	//Resolucao 640x480
		nTam *= 0.5
	Case nHRes == 800	//Resolucao 800x600
		nTam *= 0.8     //chtx 0.8
	Case nHRes == 1024	//Resolucao 1024x768
		nTam *= 1.05	// 1.05
	OtherWise			// acima
		nTam *= 1.3
EndCase

Return Int(nTam)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณC_V       บAutor  ณLeandro Duarte      บ Data ณ  11/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ captura qual ้ a configura็ใo que o usuario esta utilizandoบฑฑ
ฑฑบ          ณ no monitor e configura a tela para nใo estourar os limites บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function C_V(nTam)

Local nHRes := GetScreenRes()[1] //Resolucao horizontal do monitor

Do Case
	Case nHRes == 640	//Resolucao 640x480
		nTam *= 0.5
	Case nHRes == 800	//Resolucao 800x600
		nTam *= 0.67	//chtx 0.65
	Case nHRes == 1024	//Resolucao 1024x768
		nTam *= 0.95	//0.9
	OtherWise			// acima
		nTam *= 1.4
EndCase

Return Int(nTam)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRodHstLot บAutor  ณLeandro da Silva Duarte                         บ Data ณ  11/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Apresenta a tela de Markbrowse para selecionar os historico desejavel                  บฑฑ
ฑฑบ          ณ                                                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบMarckBrow( cAlias, cCampo, cCpo, aCampos, lInverte, cMarca, cCtrlM, uPar, cExpIni, cExpFim, cAval) บฑฑ
ฑฑบcAlias...: Alias do arquivo a ser exibido no browse                                                บฑฑ
ฑฑบcCampo...: Campo do arquivo onde serแ feito o controle (grava็ใo) da marca                         บฑฑ
ฑฑบcCpo.....: Campo onde serแ feita a valida็ใo para marca็ใo e exibi็ใo do bitmap de status          บฑฑ
ฑฑบaCampos..: Colunas a serem exibidas                                                                บฑฑ
ฑฑบlInverte.: Inverte a marca็ใo                                                                      บฑฑ
ฑฑบcMarca...: String a ser gravada no campo especificado para marca็ใo                                บฑฑ
ฑฑบcCtrlM...: Fun็ใo a ser executada caso deseje marcar todos elementos                               บฑฑ
ฑฑบuPar.....: Parโmetro reservado                                                                     บฑฑ
ฑฑบcExpIni..: Fun็ใo que retorna o conte๚do inicial do filtro baseada na chave de ํndice selecionada  บฑฑ
ฑฑบcExpFim..: Fun็ใo que retorna o conte๚do final do filtro baseada na chave de ํndice selecionada    บฑฑ
ฑฑบcAval....: Fun็ใo a ser executada no duplo clique em um elemento no browse                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function RodHstLot(lEnd,cRade,cRaate,cSitfde,sSitfAte,cCodcurde,cCodCurAte,cCursoDe,cCursoAte,cNumDe,cNumAte,oProcess)
Local aSalvAmb 		:= {}
Local cVar     		:= Nil
Local oDlg     		:= Nil
Local cTitulo  		:= STR0059
Local lMark    		:= .F.
Local oOk      		:= LoadBitmap(GetResources(), "LBOK")
Local oNo      		:= LoadBitmap(GetResources(), "LBNO")
Local oChk1    		:= Nil
Local oChk2    		:= Nil
Local aButtons		:= {}
Local nValro		:= 0
Private aObj		:= {}
Private oLbx 		:= Nil
Private aVetor 		:= {}
Private aEstruc		:= {" ",;
Posicione("SX3", 02, "JGL_NUM"		, "X3Titulo()"),;
Posicione("SX3", 02, "JGL_NUMRA"	, "X3Titulo()"),;
Posicione("SX3", 02, "JA2_NOME"		, "X3Titulo()"),;
Posicione("SX3", 02, "JGL_CODCUR"	, "X3Titulo()"),;
Posicione("SX3", 02, "JAH_DESC"		, "X3Titulo()"),;
Posicione("SX3", 02, "JGL_SITFIM"	, "X3Titulo()")}
Aadd(aButtons,{"AUTOM", {|| Marca()},STR0060, STR0061})
aSalvAmb := GetArea()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณalimenta a matriz com a informa็ใo da tabela   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aVetor	:= aLimQuery(cRade,cRaate,cSitfde,sSitfAte,cCodcurde,cCodCurAte,cCursoDe,cCursoAte,cNumDe,cNumAte,oProcess)
oProcess:SetRegua1(len(aVetor)/3)
oProcess:IncRegua1(STR0062)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a tela para usuario visualizar consulta ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aVetor) == 0
	Aviso(cTitulo, STR0063, {STR0064})
	Return()
EndIf
Define MsDialog oDlg Title cTitulo From 00, 00 To c_v(400), c_h(700) Pixel
oProcess:IncRegua1(STR0065)
oProcess:IncRegua1(STR0065)
oProcess:IncRegua1(STR0065)
oProcess:IncRegua1(STR0065)
//Grid
@ c_v(15), c_h(03) ListBox oLbx Var cVar Fields Header " " Size c_h(345), c_v(180) Of oDlg Pixel On dblClick(aVetor[oLbx:nAt, 01] := ! aVetor[oLbx:nAt, 01], oLbx:Refresh())
oProcess:IncRegua1(STR0065)
oLbx:aHeaders := aEstruc
oProcess:IncRegua1(STR0065)
oLbx:SetArray(aVetor)
oProcess:IncRegua1(STR0065)
oLbx:bLine := {||{	Iif(aVetor[oLbx:nAt, 01], oOk, oNo),;
aVetor[oLbx:nAt, 02],;
aVetor[oLbx:nAt, 03],;
aVetor[oLbx:nAt, 04],;
aVetor[oLbx:nAt, 05],;
aVetor[oLbx:nAt, 06],;
aVetor[oLbx:nAt, 07]}}
oProcess:IncRegua1(STR0065)
Activate MsDialog oDlg Center ON INIT EnchoiceBar(oDlg, {||nValro := 1,aeval(olbx:aarray,{|x| iif(x[1],aadd(aObj,x),nil)}),oDlg:End()},{||oDlg:End()},,aButtons)
RestArea(aSalvAmb)
if nValro == 1 .and. len(aObj) > 0
	ACAA500LOT(aObj)
endif
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณaLimQuery บAutor  ณLeandro Duarte      บ Data ณ  11/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณcria a query para alimentar o vetor para apresentar na tela บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function aLimQuery(cRade,cRaate,cSitfde,sSitfAte,cCodcurde,cCodCurAte,cCursoDe,cCursoAte,cNumDe,cNumAte)
Local aRet		:= {}
Local cQuery	:= ""
Local nQtd		:= 0
Local aSx3Box	:= 	RetSx3Box( Posicione("SX3", 2, "JGL_SITFIM", "X3CBox()" ),,, 1 )

cQuery := " SELECT DISTINCT JGL_NUM, JGL_NUMRA, JA2_NOME, JGL_CODCUR, JAH_DESC, JGL_SITFIM 	"
cQuery += "   FROM "+RETSQLNAME("JGL")+" A,  "+RETSQLNAME("JA2")+" C,  "+RETSQLNAME("JAH")+" D 	"
cQuery += "  WHERE A.JGL_FILIAL = '"+XFILIAL("JGL")+"' 	"
cQuery += "    AND A.D_E_L_E_T_ <> '*' 	"
cQuery += "    AND C.JA2_FILIAL = '"+XFILIAL("JA2")+"' 	"
cQuery += "    AND C.D_E_L_E_T_ <> '*' 	"
cQuery += "    AND D.JAH_FILIAL = '"+XFILIAL("JAH")+"' 	"
cQuery += "    AND D.D_E_L_E_T_ <> '*' 	"
cQuery += "    AND A.JGL_NUMRA = JA2_NUMRA 	"
cQuery += "    AND A.JGL_CODCUR = JAH_CODIGO 	"
cQuery += "    AND A.JGL_NUMRA  BETWEEN '"+cRade+"' AND '"+cRaate+"' 	"
cQuery += "    AND A.JGL_SITFIM BETWEEN '"+cSitfde+"' AND '"+sSitfAte+"' 	"
cQuery += "    AND A.JGL_CODCUR BETWEEN '"+cCodcurde+"' AND '"+cCodCurAte+"' 	"
cQuery += "    AND A.JGL_CURSO  BETWEEN '"+cCursoDe+"' AND '"+cCursoAte+"' 	"
cQuery += "    AND A.JGL_NUM    BETWEEN '"+cNumDe+"' AND '"+cNumAte+"' 	"
cQuery += "    AND A.JGL_STATUS = '1' "

IIF(SELECT("TCHM")>0,TCHM->(DBCLOSEAREA()),NIL)

dbUseArea(.T.,"TOPCONN",TcGenQry(,, ChangeQuery(cQuery)), "TCHM", .T., .F.)

dbSelectArea("TCHM")
TCHM->( dbEval( {|| nQtd++ } ) )
TCHM->(dbGoTop())
oProcess:SetRegua2(nQtd)
While TCHM->(!eof())
	TCHM->(aadd(aRet,{.F.,JGL_NUM, JGL_NUMRA, JA2_NOME, JGL_CODCUR, JAH_DESC, aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = JGL_SITFIM } )][3]}))
	oProcess:IncRegua2(STR0066)
	TCHM->(Dbskip())
end
Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMarca     บAutor  ณLeandro Duarte      บ Data ณ  11/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca como selecionado                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Marca()
Local i := 0
For i := 1 To Len(aVetor)
	aVetor[i][1] := !aVetor[i][1]
Next i
oLbx:Refresh()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA5JOB01 บAutor  ณLeandro Duarte      บ Data ณ  11/08/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLista quais sใo os historicos para processar                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA500LOT(aDados)
Local aRet		:= {}
Local nVolt		:= 0
oProcess:SetRegua1(len(aRet)*2)
oProcess:IncRegua1(STR0067)
aRet := aSort( aDados,,, {|x,y| x[5] < y[5]} )// ordeando por ordem de curso Vigente
// Estartando o Processo
FOR nVolt := 1 to len(aRet)
	oProcess:IncRegua1(STR0068+aRet[nVolt][2])
	JGL->(DBSEEK(XFILIAL("JGL")+aRet[nVolt][2]))
	ACA500Proc(0)
Next nVolt
MsgInfo(STR0042)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณvalidsit  บAutor  ณLeandro Duarte      บ Data ณ  12/20/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณcria็ใo de valida็ใo no campo nota, conceito e situa็ใo da  บฑฑ
ฑฑบ          ณDisciplina                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ mp8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function validsit(TipNot,cSitDis,cCodCur,cPerlet,cHabili,cDiscip,nFalt,nMed,nConc)

Local lRet := .T.  

cTipomens := ""

if TipNot == '1'
	if posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_MEDEXA") != 0 .and. posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_NOTMIN") != 0
		do case
			Case cSitDis == '1'//Aprovado
				lRet 	  	:=  posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_MEDEXA")<=nMed
			Case cSitDis == '2'//Reprovado Nota
				lRet 		:=  posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_NOTMIN")>=nMed
			Case cSitDis == '4'//Reprovado Exame
				lRet 		:=  posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_MEDEXA")>=nMed
		EndCase
	endif
endif

Return(!lRet)// o erro deve retornar true       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA500VlFaltบAutor  ณDenis D. Almeida    บ Data ณ  30/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a validacao relativa ao numero de Faltas no periodo  บฑฑ
ฑฑบ          ณletivo                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500VlFalt()

local cTipoFlt 	:= ""
local aColsFlt 	:= aClone(aCols) 
local nPosFlt  	:= aScan(aHeader, { |x| x[2] == "JGM_TOTFAL" }) //Total de Faltas digitadas no perํodo letivo para a Disciplina
local nPosPer  	:= aScan(aHeader, { |x| x[2] == "JGM_PERLET" }) //Perlet
local nPosHab  	:= aScan(aHeader, { |x| x[2] == "JGM_HABILI" }) //Habilitacao
local nPosDt1  	:= aScan(aHeader, { |x| alltrim(x[2]) == "JGM_DATA1" })  //Data Inicio
local nPosDt2  	:= aScan(aHeader, { |x| alltrim(x[2]) == "JGM_DATA2" })  //Data Fim
local nPosDis  	:= aScan(aHeader, { |x| x[2] == "JGM_CODDIS" }) //Data Fim
local cCursoVg 	:= m->jgl_codcur
local cPerlet   := ""
local cHabili	:= ""
local cTurma	:= ""
local cDiscipli	:= ""
local cDataI	:= ""
local cDataF	:= ""
local nTotFal   := 0
local cTurmaVl  := "" 
local aAulas    := {} 
local lRet      := .t.

nQtdMax := 0  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida็ใo relativa a existencia realmente dos campos na ณ
//ณMsGetDados                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nPosPer > 0 .and. nPosHab > 0 .and. nPosFlt > 0  	
	cPerlet   := aColsFlt[n,nPosPer]
	cHabili   := aColsFlt[n,nPosHab]	
	cDiscipli := aColsFlt[n,nPosDis]
	cDataI 	  := DtoS(aColsFlt[n,nPosDt1])
	cDataF 	  := DtoS(aColsFlt[n,nPosDt2]) 
	nTotFal	  := &( ReadVar() )                                             
	cTurmaVl  := iif(empty(posicione("JBO",1,xfilial("JBO")+cCursoVg+cPerlet+cHabili,"JBO_TURMA")),padr("A",tamsx3("JBO_TURMA")[1]),posicione("JBO",1,xfilial("JBO")+cCursoVg+cPerlet+cHabili,"JBO_TURMA")) 	
	cTurma 	  := cTurmaVl  
	cTipoFlt  := posicione("JAR",1,xfilial("JAR")+cCursoVg+cPerlet+cHabili,"JAR_APFALT")
endif

if !empty(cCursoVg) .and. !empty(cPerlet) .and. !empty(cTurma) .and. !empty(cDiscipli) .and. !empty(cDataI) .and. !empty(cDataF)
	if cTipoFlt == "1"			// Diario
		nQtdMax := Len(ACAulas( cCursoVg, cPerlet, cTurma, cHabili, cDiscipli, Stod(cDataI), StoD(cDataF) ) )
		if nTotFal > nQtdMax 
				if Aviso(STR0029,STR0084+alltrim(Str(nTotFal))+STR0085+alltrim(str(nQtdMax))+STR0086,{STR0087,STR0088}) == 1
				lRet := .t.
			else
				lRet := .f.
			endif
		endif
	elseif cTipoFlt == "2"		// Mensal 
		aAulas := ACAulas( cCursoVg, cPerlet, cTurma, cHabili, cDiscipli, FirstDay(STod(cDataI)), LastDay(SToD(cDataI)) )
		aEval( aAulas, {|x| nQtdMax += x[3] } )
				
		if nTotFal > nQtdMax 
			if Aviso(STR0029,STR0084+alltrim(Str(nTotFal))+STR0085+alltrim(str(nQtdMax))+STR0086,{STR0087,STR0088}) == 1
				lRet := .t.
			else
				lRet := .f.
			endif
		endif
	else						// Periodo letivo e Avaliacao
		aAulas := ACAulas( cCursoVg, cPerlet, cTurma, cHabili, cDiscipli, StoD(cDataI), StoD(cDataF) )
		aEval( aAulas, {|x| nQtdMax += x[3] } ) 
		if nTotFal > nQtdMax
			if Aviso(STR0029,STR0084+alltrim(Str(nTotFal))+STR0085+alltrim(str(nQtdMax))+STR0086,{STR0087,STR0088}) == 1
				lRet := .t.
			else
				lRet := .f.
			endif
		endif
	endif
endif

return lRet           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA500TotJGMบAutor  ณDenis D. Almeida    บ Data ณ  04/08/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessando totalizadores relativos a tabela JGM            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500TotJGM(cCodGer) 

local cQuery  := ""
local cAlias1 := GetNextAlias()
local nCount  := 0

cQuery := " select  count(*) qtd "
cQuery += "    from "+retsqlname("JGM")+" jgm "
cQuery += "   where jgm.jgm_filial='"+xfilial("JGM")+"' "
cQuery += "     and jgm.d_e_l_e_t_=' ' "
cQuery += "     and jgm.jgm_num='"+cCodGer+"' "    
cQuery := ChangeQuery(cQuery) 
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .F., .F. )
(cAlias1)->( dbgotop() )                                          
if (cAlias1)->( !eof() )
	nCount := (cAlias1)->qtd
endif
(cAlias1)->( dbCloseArea() )

return nCount     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA500UltperบAutor  ณDenis D. Almeida    บ Data ณ  06/09/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPegando o ultimo periodo letivo                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500Ultper(cNum)                                                 

local cQuery  := ""
local cAlias1 := GetNextAlias()
local nRecno  := 0

cQuery := " SELECT max(JGM.R_E_C_N_O_) RECNO1"
cQuery += "   FROM "+retsqlname("JGM")+" JGM "
cQuery += "  WHERE JGM.JGM_FILIAL='"+xfilial("JGM")+"' "
cQuery += "    AND JGM.D_E_L_E_T_=' ' " 
cQuery += "    AND JGM.JGM_NUM='"+cNum+"' "   
cQuery := ChangeQuery(cQuery) 
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .F., .F. )
(cAlias1)->( dbgotop() )                                          
if (cAlias1)->( !eof() )  
	nRecno := (cAlias1)->RECNO1
endif
(cAlias1)->( dbCloseArea() )

return nRecno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA500VlMod บAutor  ณAlberto Deviciente  บ Data ณ 12/Set/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua valida็ใo do campo JGM_CODMOD (Cod. do Modelo)       บฑฑ
ฑฑบ          ณpara nใo permitir selecionar modelo curricular indisponivel บฑฑ
ฑฑบ          |Chamada do campo SX3_VALID 								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Componentes Curriculares               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500VlMod(cCodMod)
Local cQuery 	:= ""
Local cAlias 	:= GetNextAlias()
Local lRet   	:= .T.
Local cModAnter	:= GDFieldGet( "JGM_CODMOD" )
Local cModAtual := &(ReadVar())

if cModAnter <> cModAtual //Valida somente se o cod. do modelo curricular foi alterado

	cQuery := " SELECT JHV_STATUS "
	cQuery += " FROM "+RetSqlName("JHV")+" JHV "
	cQuery += " WHERE JHV_FILIAL ='"+xFilial("JHV")+"' "
	cQuery += "   AND JHV_CODMOD='"+cCodMod+"' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	If (cAlias)->JHV_STATUS <> "1" 
	   Aviso( STR0046,STR0093,{"OK"} ) //"Aten็ใo"###"Modelo curricular indisponํvel!"
	   lRet := .F.
	Endif
	
	(cAlias)->( dbCloseArea() )
	
	//Limpa o campo ITEM DO MODELO e DESCR. DO MODELO
   	GDFieldPut("JGM_ITEMOD", Space(TamSX3("JGM_ITEMOD")[1]))
   	GDFieldPut("JGM_DITMOD", Space(TamSX3("JGM_DITMOD")[1]))
	
	DbSelectArea("JGM")
	
endif
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc500Comp บAutor  ณAlberto Deviciente  บ Data ณ 14/Set/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o codigo do Componente a ser utilizado              บฑฑ
ฑฑบ          |                                          				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Componentes Curriculares               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ac500Comp(cNumRa,cCurVig,cCurPad,cVersao,cPerLet,cHabili,cDiscip,cDisComp,cCodMod,cItemMod,lIncJI6)
Local aAreaAnt  := GetArea()
Local cComp		:= ""
Local cDisPesq 	:= "" //Disciplina do componente a ser pesquisada

if Empty(cDisComp)
	cDisPesq := cDiscip
else
	cDisPesq := cDisComp
endif

dbSelectArea("JHZ")
JHZ->( dbSetOrder(2) ) //JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_CODDIS

//Verifica na tabela JHZ, se o componente jah existe para a disciplina
if JHZ->( dbSeek( xFilial("JHZ")+cCurPad+cVersao+cPerLet+cHabili+cDisPesq ) )
	cComp := JHZ->JHZ_COMP

	if lIncJI6 //Se serah feita apenas a inclusao na tebela JI6
		A500IncComp(cNumRa,cCurVig,cCurPad,cVersao,cPerLet,cHabili,cDisPesq,cDiscip,cCodMod,cComp,.T.)
	else
		//Inclui dados na tabela JI1 (Enchoice das folders) para o curso Padrao
		A500JI1JI4(cCurVig,cCurPad,cVersao,cPerLet,cHabili,cComp,cItemMod)
		
		//Inclui componente curricular somente para o aluno (tabela JI6)
		A500IncComp(cNumRa,cCurVig,cCurPad,cVersao,cPerLet,cHabili,cDisPesq,cDiscip,cCodMod,cComp,.T.)
	endif
	
else
	
	JHZ->( dbSetOrder(1) )//JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_COMP
	//Verifica se existe algum componente cadastrado para o curso, para pegar o cod. do proximo componente a ser criado
	if JHZ->( dbSeek( xFilial("JHZ")+cCurPad+cVersao ) )
		while JHZ->( !EoF() .and. xFilial("JHZ")+cCurPad+cVersao == JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO )
			cComp := JHZ->JHZ_COMP
			JHZ->( dbSkip() )
		end
	endif
	
	if !Empty(cComp)
		cComp := SOMA1(cComp)
	else
		cComp := StrZero( 1, TamSX3("JHZ_COMP")[1] )
	endif
	
	//Inclui componente curricular para cur. padrao, cur. vigente e para o aluno (tabelas JHZ, JI3 e JI6)
	A500IncComp(cNumRa,cCurVig,cCurPad,cVersao,cPerLet,cHabili,cDisPesq,cDiscip,cCodMod,cComp,.F.)
	
	//Inclui dados (das Enchoices das folders do modelo curricular do componente) para o cur. Padrao e Cur. Vigente (tabelas JI1 e JI4)
	A500JI1JI4(cCurVig,cCurPad,cVersao,cPerLet,cHabili,cComp,cItemMod)
	
endif

RestArea(aAreaAnt)

Return cComp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma ณA500IncCompบAutor  ณAlberto Deviciente  บ Data ณ 14/Set/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria componente curricular para cur. padrao, cur. vigente e บฑฑ
ฑฑบ          |para o aluno nas tabelas JHZ, JI3 e JI6			          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Componentes Curriculares               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A500IncComp(cNumRa,cCurVig,cCurPad,cVersao,cPerLet,cHabili,cDisPesq,cDiscip,cCodMod,cComp,lIncJI6)
Local aAreaAnt  := GetArea()
Local aAreaJAE  := JAE->(GETAREA())

if lIncJI6 //Se serah feita apenas a inclusao na tebela JI6

	JI6->( dbSetOrder(1) ) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
	if !JI6->( dbSeek( xFilial("JI6")+cNumRa+cCurVig+cComp ) )
		//Adiciona o componente para o aluno - tabela JI6	
		RecLock("JI6", .T.)
		JI6->JI6_FILIAL := xFilial("JI6")
		JI6->JI6_NUMRA  := cNumRa
		JI6->JI6_CODCUR := cCurVig
		JI6->JI6_COMP	:= cComp
		JI6->JI6_SITUAC := "A" 	//A-A Cursar
		JI6->(MsUnLock())
	endif
	
else //Efetua a inclusao de dados nas tabelas JHZ, JI3 e JI6

	//Cria componente curricular para o cur. padrao 
	dbSelectArea("JHZ")
	RecLock("JHZ", .T.)
	JHZ->JHZ_FILIAL := xFilial("JHZ")
	JHZ->JHZ_CURSO  := cCurPad
	JHZ->JHZ_VERSAO := cVersao
	JHZ->JHZ_PERLET := cPerLet
	JHZ->JHZ_HABILI := cHabili
	JHZ->JHZ_COMP   := cComp
	JHZ->JHZ_CODDIS := cDisPesq
	JHZ->JHZ_DESC   := Posicione("JAE",1,xFilial("JAE")+cDisPesq, "JAE_DESC")
	JHZ->JHZ_TIPCOM := "2" //Optativo
	JHZ->JHZ_TIPAPR := "1" //Por Componente
	JHZ->JHZ_TIPREP := "1" //Por Componente
	JHZ->JHZ_CODMOD := cCodMod
	JHZ->( MsUnlock() )
	
	//Cria componente curricular para o cur. vigente
	dbSelectArea("JI3")
	RecLock("JI3", .T.)
	JI3->JI3_FILIAL := xFilial("JI3")
	JI3->JI3_CODCUR := cCurVig
	JI3->JI3_PERLET := cPerLet
	JI3->JI3_HABILI := cHabili
	JI3->JI3_COMP   := cComp
	JI3->JI3_DESC   := Posicione("JAE",1,xFilial("JAE")+cDisPesq, "JAE_DESC")
	JI3->JI3_TIPO   := "2" //Optativo
	JI3->JI3_TIPAPR := "1" //Por Componente
	JI3->JI3_TIPREP := "1" //Por Componente
	JI3->JI3_CODMOD := cCodMod
	JI3->( MsUnlock() )
	
	//Adiciona o componente para o aluno - tabela JI6	
	RecLock("JI6", .T.)
	JI6->JI6_FILIAL := xFilial("JI6")
	JI6->JI6_NUMRA  := cNumRa
	JI6->JI6_CODCUR := cCurVig
	JI6->JI6_COMP	:= cComp
	JI6->JI6_SITUAC := "A" 	//A-A Cursar
	JI6->(MsUnLock())
	
	//Alimenta o campo JAE_DISPAI
	if cDisPesq <> cDiscip
		JAE->( dbSetOrder(1) )//JAE_FILIAL+JAE_CODIGO
		if JAE->( dbSeek( xFilial("JAE")+cDiscip ) ) .and. Empty(JAE->JAE_DISPAI)
			RecLock("JAE", .F.)
			JAE->JAE_DISPAI := cDisPesq
			JAE->( MsUnLock )
		endif
	endif
	
	
endif
	
JAE->( RestArea( aAreaJAE ) )
RestArea(aAreaAnt)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA500JI1JI4บAutor  ณAlberto Deviciente  บ Data ณ 14/Set/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclui dados para o curso Padrao e cur Vigente              บฑฑ
ฑฑบ          | nas tabelas JI1 e JI4                        			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Componentes Curriculares               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A500JI1JI4(cCurVig,cCurPad,cVersao,cPerLet,cHabili,cComp,cItemMod)
Local aAreaAnt  := GetArea()

dbSelectArea("JI1")
JI1->( dbSetOrder(1) ) //JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP+JI1_ITEMOD
if !JI1->( dbSeek( xFilial("JI1")+cCurPad+cVersao+cPerLet+cHabili+cComp+cItemMod ) )
	RecLock("JI1", .T.)
	JI1->JI1_FILIAL := xFilial("JI1")
	JI1->JI1_CURSO  := cCurPad
	JI1->JI1_VERSAO := cVersao
	JI1->JI1_PERLET := cPerLet
	JI1->JI1_HABILI := cHabili
	JI1->JI1_COMP   := cComp
	JI1->JI1_ITEMOD := cItemMod
	JI1->( MsUnlock() )
endif

dbSelectArea("JI4")
JI4->( dbSetOrder(1) ) //JI4_FILIAL+JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP+JI4_ITEMOD
if !JI4->( dbSeek( xFilial("JI1")+cCurVig+cPerLet+cHabili+cComp+cItemMod ) )
	RecLock("JI4", .T.)
	JI4->JI4_FILIAL := xFilial("JI4")
	JI4->JI4_CODCUR := cCurVig
	JI4->JI4_PERLET := cPerLet
	JI4->JI4_HABILI := cHabili
	JI4->JI4_COMP   := cComp
	JI4->JI4_ITEMOD := cItemMod
	JI4->( MsUnlock() )
endif

RestArea(aAreaAnt)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA500VlItMoบAutor  ณAlberto Deviciente  บ Data ณ 17/Set/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua valida็ใo do campo JGM_ITEMOD (Item do Modelo)       บฑฑ
ฑฑบ          |Chamada do campo SX3_VALID 								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - Componentes Curriculares               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A500VlItMo(cIteMod)
Local lRet   	:= .T.
Local cCodMod	:= GDFieldGet( "JGM_CODMOD" ) //Cod. do modelo curricular
Local cDesMod   := GDFieldGet( "JGM_DESMOD" ) //Desc. do modelo curricular

dbSelectArea("JHW")
JHW->( dbSetOrder(1) )//JHW_FILIAL+JHW_CODMOD+JHW_ITEMOD
lRet := JHW->( dbSeek( xFilial("JHW")+cCodMod+cIteMod ) )
if !lRet
	Aviso( STR0046,STR0094+cCodMod+" - "+AllTrim(cDesMod),{"OK"} ) //"Aten็ใo"###"Este item nใo existe para o modelo curricular "###
else
	if JHW->JHW_TPCONT <> "1" //Se o tipo de Controle nao for "por disciplina"
		lRet := .F.
		Aviso( STR0046,STR0095,{"OK"} ) //"Aten็ใo"###"Nใo ้ permitido selecionar este item, pois o controle deste item nใo ้ por disciplina."
	endif
endif
	
if lRet
	GDFieldPut("JGM_DITMOD", PadR(JHW->JHW_DESC,TamSX3("JGM_DITMOD")[1]))
endif
	
Return lRet
                  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDEF  บ Autor ณKaren Honda         บ Data ณ05/05/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef(lExistJGN)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa      ณ
//ณ ----------- Elementos contidos por dimensao ------------     ณ
//ณ 1. Nome a aparecer no cabecalho                              ณ
//ณ 2. Nome da Rotina associada                                  ณ
//ณ 3. Usado pela rotina                                         ณ
//ณ 4. Tipo de Transao a ser efetuada                          ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados             ณ
//ณ    2 - Simplesmente Mostra os Campos                         ณ
//ณ    3 - Inclui registros no Bancos de Dados                   ณ
//ณ    4 - Altera o registro corrente                            ณ
//ณ    5 - Remove o registro corrente do Banco de Dados          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local aRotina := {}

If lExistJGN 
	aRotina		:= {;
	{ STR0002, "AXPESQUI"  , 0, 1 },;		// Pesquisar
	{ STR0003, "ACA500Inc" , 0, 2 },;		// Visualizar
	{ STR0004, "ACA500Inc" , 0, 3, 81 },;	// Incluir
	{ STR0005, "ACA500Inc" , 0, 4, 82 },;	// Alterar
	{ STR0006, "ACA500Inc" , 0, 5, 3 },;	// Excluir
	{ STR0026, "ACA500Inc" , 0, 4 },;		// Replicar
	{ STR0010, "A500GerHis", 0, 2 },;		// Processar
	{ STR0038, "A500GrHsLt", 0, 2 },;		// Processar em Lote
	{ STR0039, "A500EstHis", 0, 2 },;      // Estorno de Processamento
	{ STR0007, "ACA500Leg" , 0, 2 } }		// Legenda
Else
	aRotina		:= {;
	{ STR0002, "AXPESQUI"  , 0, 1 },;		// Pesquisar
	{ STR0003, "ACA500Inc" , 0, 2 },;		// Visualizar
	{ STR0004, "ACA500Inc" , 0, 3, 81 },;	// Incluir
	{ STR0005, "ACA500Inc" , 0, 4, 82 },;	// Alterar
	{ STR0006, "ACA500Inc" , 0, 5, 3 },;	// Excluir
	{ STR0026, "ACA500Inc" , 0, 4 },;		// Replicar
	{ STR0010, "A500GerHis", 0, 2 },;		// Processar
	{ STR0007, "ACA500Leg" , 0, 2 } }		// Legenda
EndIf	

Return aRotina