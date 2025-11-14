#Include "Protheus.ch"    
#Include "Acaa290.ch"                                                                              
#INCLUDE "TBICONN.CH"                                                                 
#INCLUDE "APWEBEX.CH"                                                                                 

#DEFINE	 NRO_AULAS		4
#DEFINE DIS_PAI    		1                                                        
#DEFINE	 DIS_MEDIA		3
#DEFINE	 DIS_FALTA		4
#DEFINE	 DIS_AULAS		5
                        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA290  ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 04/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apontamento de Notas 		                              ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite informar as notas de todos os alunos para          ³±±
±±³          ³ um determinado professor + disciplina.                     ³±±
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
/*/
Function ACAA290()
               
Private nTamNota 	:= TamSX3("JBS_NOTA")[1]
Private nDecNota 	:= TamSX3("JBS_NOTA")[2]
Private lExistJHU 	:= TCCanOpen(RetSqlName("JHU"))
Private lExistJHT 	:= TCCanOpen(RetSqlName("JHT"))
Private lTempro  	:= JAF->( FieldPos("JAF_TEMPRO") ) > 0
Private lExaSub 		:= JDA->( FieldPos("JDA_EXASUB") ) > 0

Private aRotina   := MenuDef() //Implementa menu Funcional
Private cCadastro := STR0006				//"Apontamento de Notas"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() 			//"devolve o tamanho da tela atualmente no micro do usuario"

Private	aDiscJBR := {} // Array auxiliar para filtro da tabela JBR a ser apresentada na MBrowse

Private aMemos 	  := 	{{ "JBS_CODMOT", "JBS_MOTALT" }}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

AAdd( aObjects, {  50,  70, .T., .F. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta o dicionario SX3 para nao permitir editar os campos chave na alteracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JBR")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA290Man ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 20/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao do apontamento de notas.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA290Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA290Man(cAlias,nReg,nOpc)
Local oDlg                        										// Janela de dados
Local cCampo 	   := ""               									// Auxiliar para criacao das colunas do aCols
Local cKeyJBS      := ""												// Chave de pesquisa para preenchimento do aCols
Local lLinJBSVazia := ""               									// Linha vazia no aCols do arquivo JBS quando .T.
Local nInd         := 0  												// Contador de laco For/Next
Local nOpca        := 0  												// Recebe o valor de saida da DIALOG - Quando "1" // operacao foi confirmada
Local nIndexJC7    := 0
Local cSitAlu      := ""
Local cQuery       := ""
Local nQuant       := 0
Local cArqTrb	   := CriaTrab( nil, .f. )
Local bChave
Local aButtons	   := {	{ 'BRANCO' , { || ACA590Leg() }, STR0036 } } 								// Legenda
Local cSituacao	   := If(Posicione("SX3",2,"JBS_FLGSIT","X3_CAMPO" )=="JBS_FLGSIT","A","7/8/9/A")	// Valida a existência do campo para exibir ou não o flag de alunos trancados
Local lOutCur

cKeyJBS := xFilial("JBS")+JBR->(JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS+JBR_CODAVA)

Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private aColsOri
Private oGetd
Private nGDItens
Private cEqvCon
Private lConceito
Private lSubTurma  := JBR->( FieldPos( "JBR_SUBTUR" ) ) > 0


if nOpc == 4 .Or. nOpc == 5

	If ExistBlock("AC290ALT")
		If !ExecBlock("AC290ALT")
			Return
		Endif
	EndIf

	if !SoftLock("JBR") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif
	
	if !ACExcApo(JBR->JBR_CODCUR,JBR->JBR_PERLET,JBR->JBR_HABILI,JBR->JBR_TURMA)   // verifica se e permitido alterar/excluir apontamentos
		Return
	endif
	
	if ! ACNivSec( , JBR->JBR_CODCUR )
		Return
	endif
	If nOpc == 5 .and. Posicione("JBQ",3,xFilial("JBQ")+JBR->(JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_CODAVA),"JBQ_TIPO") <> "2"
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From "
		cQuery += RetSQLName("JBR") + " JBR, "
		cQuery += RetSQLName("JBQ") + " JBQ "
		cQuery += " Where JBR.D_E_L_E_T_ <> '*' and JBQ.D_E_L_E_T_ <> '*' "
		cQuery += "   and JBR_FILIAL  = '" + xFilial("JBR")  + "' "
		cQuery += "   and JBQ_FILIAL  = '" + xFilial("JBQ")  + "' "
		cQuery += "   and JBR_CODCUR  = '" + JBR->JBR_CODCUR + "' "
		cQuery += "   and JBR_PERLET  = '" + JBR->JBR_PERLET + "' "
		cQuery += "   and JBR_HABILI  = '" + JBR->JBR_HABILI + "' "
		cQuery += "   and JBR_TURMA   = '" + JBR->JBR_TURMA  + "' "
		cQuery += "   and JBR_CODDIS  = '" + JBR->JBR_CODDIS + "' "
		cQuery += "   and JBQ_CODCUR  = JBR_CODCUR "
		cQuery += "   and JBQ_PERLET  = JBR_PERLET "
		cQuery += "   and JBQ_HABILI  = JBR_HABILI "
		cQuery += "   and JBQ_CODAVA  = JBR_CODAVA "
		cQuery += "   and JBQ_TIPO    = '2' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
		TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
		nQuant := ( cArqTrb )->QUANT
		( cArqTrb )->( dbCloseArea() )
		dbSelectArea("JA2")
		
		If  nQuant > 0
			// Exclusao ### Nao e possivel excluir este lancamento porque ja existe lancamento de exame. E necessario excluir o lancamento de exame primeiro.
			Aviso( STR0029, STR0030 , { "Ok" } )
			Return
		Endif
	Endif
endif

If Posicione("JBQ",3,xFilial("JBQ")+JBR->(JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_CODAVA),"JBQ_ATIVID") == "1" .and. Posicione("JAS",2,xFilial("JAS")+JBR->(JBR_CODCUR+JBR_PERLET+JBR_CODDIS),"JAS_TIPNOT") == "3"
	if nOpc == 4
		Aviso( STR0031, STR0032, {"Ok"} ) //"Alteração"###"A avaliação e a disciplina estão configuradas como lançamento por atividade. Utilize a rotina de Apontamento de Notas / Atividades para alterar este lançamento."
		Return
	endif
	if nOpc == 5
		Aviso( STR0023, STR0033, {"Ok"} ) //"Exclusão"###"A avaliação e a disciplina estão configuradas como lançamento por atividade. Utilize a rotina de Apontamento de Notas / Atividades para excluir este lançamento."
		Return
	endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria do Header de Horarios (JBR)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory(cAlias,INCLUI)

dbSelectArea("JBS")		// Itens de aluno x notas
dbSetOrder(1)   		// Ordem: JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA

lLinJBSVazia := !MsSeek(cKeyJBS)

dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("JBS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == "JBS")
	
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		
		If AllTrim(X3_CAMPO) <> "JBS_CHAMAD" .or. GetNewPar( "MV_ACNCHAM", .T. )
			
			Aadd(aHeader,{ If(AllTrim(SX3->X3_CAMPO) == "JBS_FLGSIT", " " , alltrim( X3Titulo() ) )	,;
			AllTrim(X3_CAMPO)	,;
			iif(Upper(Substr(X3_PICTVAR,1,2))=="U_",Eval({||&X3_PICTVAR}),X3_PICTURE)	,;
			X3_TAMANHO	,;
			X3_DECIMAL	,;
			X3_VALID	,;
			X3_USADO	,;
			X3_TIPO	,;
			X3_ARQUIVO	,;
			X3_CONTEXT } )
			
		Endif
		
	EndIf
	
	SX3 -> ( dbSkip() )
	
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLinJBSVazia .Or. nOpc == 3
	
	nTamAcols := 1
	aCols     := Array( 1, Len(aHeader) +  1 )
	
	dbSelectArea("SX3")
	MsSeek("JBS")
	
	nUsado := 0
	
	While !Eof() .And. (X3_ARQUIVO == "JBS")
		
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
			
			nUsado++
			
			if AllTrim(X3_CAMPO) # "JBS_CHAMAD" .Or. (AllTrim(X3_CAMPO) == "JBS_CHAMAD" .And. GetNewPar( "MV_ACNCHAM", .T. ))
				if AllTrim(X3_CAMPO) == "JBS_FLGSIT"
					aCols[1][nUsado] := "BR_BRANCO"
				else
					aCols[1][nUsado] := CriaVar(AllTrim(X3_CAMPO))
				endif
			else
				nUsado--
			endif
			
		Endif
		
		SX3 -> ( dbSkip() )
		
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[1][nUsado+1] := .F.
	
ElseIf !lLinJBSVazia
	
	Private aCols := {}
	Private aAreaJBE 
	Private cSeq 
	Private lSeq := JBE->(FieldPos("JBE_SEQ") > 0)
	dbSelectArea("JBS")		// Itens de aluno x notas
	dbSetOrder(1)   		// Ordem: JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
	
	While cKeyJBS == JBS->(JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA)
		
		if JBS->JBS_OUTRAT == "1"
			JC7->( dbSetOrder(8) )
			bChave := {|| JC7->( JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP ) == xFilial("JC7")+JBS->( JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS ) }
			lOutCur := .T.
		else
			JC7->( dbSetOrder(1) )
			bChave := {|| JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) == xFilial("JC7")+JBS->( JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS ) }
			lOutCur := .F.
		endif
		
		JC7->( dbSeek( xFilial("JC7")+JBS->(JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS) ) )
		
		//Busca o SEQ da JC7 a ser considerado para o aluno em questao
		cSeq := ACSeqJC7(JBS->JBS_NUMRA, JBS->JBS_CODCUR, JBS->JBS_PERLET, JBS->JBS_TURMA, JBS->JBS_HABILI, JBS->JBS_CODDIS, lOutCur)
		
		lAlunoOk := .F.
		while !lAlunoOk .and. JC7->(!eof()) .and. Eval( bChave )
			
			if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
				JC7->( dbSkip() )
				Loop
			endif
			
			aAreaJBE := JBE->( GetArea() )
			JBE->(dbSetOrder(1))
			JBE->(dbSeek(xFilial() + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA+Iif(lSeq, cSeq, "")))

			lAlunoOk := !(JC7->JC7_SITUAC $ cSituacao) .And. Empty(JC7->JC7_NUMPRO) .and. If(lSubTurma,(( !ACSubTurma( M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI, M->JBR_TURMA, M->JBR_CODDIS, , 2, .F. ) .or. JC7->JC7_SUBTUR == M->JBR_SUBTUR)),.T.)
			if lAlunoOk .and. JBE->JBE_ATIVO $ "1|2|4|5" 
				cSitAlu := JC7->JC7_SITUAC
			Else 	
				cSitAlu := "9"			
			endif
			JC7->( dbSkip() ) 
			JBE->(RestArea(aAreaJBE))
		end
		
		if !lAlunoOk 
			JBS->( dbSkip() )
			loop
		endif
		
		AADD(aCols,Array(Len(aHeader)+1))
		
		For nInd:=1 To Len(aHeader)
			
			cCampo := Alltrim(aHeader[nInd,2])
			
			If aHeader[nInd,10] # "V"
				aCols[Len(aCols)][nInd] := FieldGet(FieldPos(cCampo))
			Else
				If cCampo == "JBS_NOMALU"
					aCols[Len(aCols)][nInd] := Posicione("JA2",1,xFilial("JA2")+JBS->JBS_NUMRA,"JA2_NOME")
				ElseIf cCampo == "JBS_SITUAC"
					nIndexJC7 := Iif(JBS->JBS_OUTRAT <> "1", 1, 8)
					aCols[Len(aCols)][nInd] := cSitAlu
				ElseIf cCampo == "JBS_FLGSIT"
					ACA590SetC(Len(aCols),cSitAlu,"JBS_FLGSIT")
				Elseif cCampo == "JBS_CHAMAD"
					aCols[Len(aCols)][nInd] := Ac290NrCh(aCols[Len(aCols),2],M->JBR_CODCUR,M->JBR_PERLET,M->JBR_TURMA,M->JBR_HABILI)
				Else                                        
					aCols[Len(aCols)][nInd] := CriaVar(cCampo)
				EndIf
			Endif
			
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		
		dbSelectArea("JBS")		// Itens de aluno x notas
		dbSkip()
		
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama rotina para incluir algum aluno novo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACA290Alu(.f.)
	
	nTamAcols := Len(aCols)
	
EndIf

nGdItens := Len(aCols)

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, nReg,nOpc,,,,, aPosObj[1],, , , , , , ,.T. )

// Gera copia do aCols para mapear alteracoes e abrir o campo memo de motivo para edicao
aColsOri := aClone(aCols)

oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA290LOk","ACA290TOk",,.T. , , , ,nGDItens)
oGetd:oBrowse:bGotFocus := {||A290Concei()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| Iif(Obrigatorio(aGets,aTela) .And. Iif(GdFieldPos("JBS_FLGSIT")>0,ACA590LGrv("JBS_FLGSIT",nOpc),.T.) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,If(GdFieldPos("JBS_FLGSIT")>0,aButtons,NIL))

if ( nOpcA == 1 ) .and. ( nOpc # 2 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACA290Grava(nOpc)
	
elseif nOpcA <> 1 .and. ExistBlock("AC290Can")
	
	ExecBlock("AC290Can", .F. , .F. )
	
endif

JBR->( msUnlock() )

dbSelectArea(cAlias)

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA290Grava³ Autor ³ Elizabeth A.E.Tamaoki ³ Data ³ 20/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes ao cadastro de     ³±±
±±³          ³horarios (JBS)                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA290Grava(nOpc, bWhile, cSeekJC7)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc     = 3-Inclusao,4-Alteracao,5-Exclusao                 ³±±
±±³          ³ bWhile   = Condicao para ler os registro do JC7-Alocacao Alu ³±±
±±³          ³ cSeekJC7 = Chave para posicionar o JC7 - Alocacao Alunos.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA290                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Sz  ³25/07/06³103892³Adicionado parametro que define se as notas ³±±
±±³            ³        ³      ³nao apontadas para os alunos sera lancada   ³±±
±±³            ³        ³      ³como zero ou nao sera gravada               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA290Grava(nOpc, bWhile, cSeekJC7)
Local nInd      	:= 0	// Indexador de laco For/Next
Local nCpo      	:= 0	// Indexador de laco For/Next para gravacao de campos
Local nPosCpo   	:= 0	// Posicao de um determinado campo no aCols
Local lAtuDados 	:= .f.	// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local nPosRA    	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NUMRA"} )		// Posicao do campo RA no aCols
Local nPosSituacao 	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_SITUAC"} )  	// Posicao do campo Situacao
Local nPosOutTurma 	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_OUTRAT"} )  	// Posicao do campo Outra Turma
Local nPosCODDIS 	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_CODDIS"} )  	// Posicao do campo Cod.Discip.
Local nPosNotAux 	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NOTAUX"} )  	// Posicao do campo Cod.Discip.
Local lAppend   	:= If(nOpc == 3,.T.,.F.)  // Se for inclusao o append = .T.
Local nNota
Local bCampo
Local aAlunos   	:= {}
Local lAC290Alu		:= ExistBlock( "AC290Alu" )
Local lNovo
Local lNotaIgual 	:= .t.
Local nLenSX8
Local cQuery
Local cArqTrb
Local nInd1         := 0
Local lGrvZero		:= GetNewPar( "MV_ACAPTZR", .T. )
Local aAreaJBS		:= JBS->( GetArea() )
Local lSeq 			:= JBE->(FieldPos("JBE_SEQ") > 0)
Local cChaveAnt 	:= ""
Local lTemJBS       := .F.
Local lProc 		:= .T.
Local cConcei		:= "" 
Local cEqvCon		:= ""

Default bWhile    	:= ""
Default cSeekJC7  	:= ""

dbSelectArea("JBE")
dbSetOrder(1)
dbSelectArea("JBR")
bCampo := { | x | FieldName(x) }

If M->JBR_TIPO != "3"  // Avaliacao por disciplina, nao integrada.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procede inclusao, alteracao ou exclusao do Header do Curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBS->( dbSetOrder(1) )   		// Ordem: JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
	JBR->( dbSetOrder(1) ) 			// Ordem: JBS_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS+JBR_CODAVA)
	
	Begin Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos campos do JBR - Header de Aluno x Notas                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lAppend := JBR->( !dbSeek(xFilial("JBR")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS+M->JBR_CODAVA+if( lSubTurma, M->JBR_SUBTUR, "" )) )
	If nOpc != 5
		RecLock("JBR",lAppend)
		For nCpo := 1 To JBR->( FCount() )
			If "FILIAL" $ JBR->( Field(nCpo) )
				JBR->( FieldPut(nCpo,xFilial("JBR")) )
			Else
				JBR->( FieldPut(nCpo,M->&(Field(nCpo))) )
			EndIf
		Next
		JBR->( MsUnLock() )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza dados referentes aos Itens do Curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd:=1 To Len(aCols)
		If aCols[nInd][nPosSituacao] $ "7/8/9/A" 
			lNovo := JBS->( !dbSeek( xFilial("JBS")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS+M->JBR_CODAVA+aCols[nInd][nPosRA] ) )
		    If !lNovo
		       lTemJBS:= .T.
		    EndIf
		 EndIf
	Next
    If lTemJBS  .and. nOpc == 5
    	lProc:= MsgYesNo("Há alunos que possuem notas, mas atualmente estão com Status Trancado/Cancelado. Deseja realmente exlcuir estes apontamentos?")
    endif       
    If lProc
		For nInd:=1 To Len(aCols)
			
			If (aCols[nInd][nPosSituacao] $ "7/8/9/A" .AND. (nOpc <> 5)) .OR. (Iif(!lGrvZero,If(!GDDeleted(nInd),aCols[nInd][nPosNotAux] == "2", .F.), .F.) .And. nOpc <> 5)
				Loop
			EndIf
			
			lNovo := JBS->( !dbSeek( xFilial("JBS")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS+M->JBR_CODAVA+aCols[nInd][nPosRA] ) )
			
			If !lNovo
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (nOpc == 5) .or. GDDeleted(nInd)
					
					RecLock("JBS",.F.)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³deleta o historico da nota - integridade referencial³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					while JD7->( dbSeek(xFilial("JD7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS+M->JBR_MATPRF+aCols[nInd][nPosRA] ) )
						JD7->(RecLock("JD7",.F.))
						JD7->( dbDelete() )
						JD7->( msUnlock() )
					end
					
					If Type("aMemos") == "A"
						For nInd1 := 1 To Len(aMemos)
							JBS->( MSMM(&(aMemos[nInd1,1]),,,,2) )
						Next
					EndIf
					
					JBS->( dbDelete() )
					JBS->( MsUnLock() )
					Aadd(aAlunos, { aCols[nInd][nPosRA], aCols[nInd][nPosOutTurma] })
				Else
					lAtuDados := .t.
				EndIf
				
			Elseif ! nOpc == 5
				                      
				//Busca o SEQ da JC7 a ser considerado para o aluno em questao
				cSeq := ACSequence(aCols[nInd,nPosRA], M->JBR_CODCUR, M->JBR_PERLET, M->JBR_TURMA, M->JBR_HABILI, .F.)

				JBE->( dbSetOrder(1) )
				JBE->( dbSeek( xFilial("JBE") + aCols[nInd,nPosRA] + M->JBR_CODCUR + M->JBR_PERLET + M->JBR_HABILI + M->JBR_TURMA +Iif(lSeq, cSeq, "")  ) )
				If !GDDeleted(nInd) .and. alltrim(JBE->JBE_ATIVO) != '3'   //Caso aluno tenha sido transferido de turno, entao nao grava novo apontamento.
					RecLock("JBS",.T.)
					JBS->JBS_DTAPON := dDatabase
					JBS->JBS_FILIAL := xFilial("JBS")
					JBS->JBS_CODCUR := M->JBR_CODCUR
					JBS->JBS_PERLET := M->JBR_PERLET
					JBS->JBS_HABILI := M->JBR_HABILI
					JBS->JBS_TURMA  := M->JBR_TURMA
					JBS->JBS_CODDIS := M->JBR_CODDIS
					JBS->JBS_MATPRF := M->JBR_MATPRF
					JBS->JBS_CODAVA := M->JBR_CODAVA
					JBS->( MsUnLock() )
					lAtuDados := .t.
				EndIf
				
			EndIf
			
			If lAtuDados
				Aadd(aAlunos, { aCols[nInd][nPosRA], aCols[nInd][nPosOutTurma] })
				lNotaIgual := .t.
				
				RecLock("JBS",.F.)
				
				For nCpo := 1 To JBS->( FCount() )

					nPosCpo := Ascan(aHeader, { |x| x[2] == AllTrim(JBS->(FieldName(nCpo))) })
					If nPosCpo > 0
						If "JBS_NOTA" $ JBS->( Field(nCpo) )
							nNota := aCols[nInd][nPosCpo]
							If ExistBlock("ACAA290A")
								nNota := U_ACAA290A(nNota) // Criterios de arredondamento
							EndIf
							lNotaIgual := ( nNota == JBS_NOTA )
							JBS->( FieldPut(nCpo,nNota) )
						Else
							JBS->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
						EndIf
					EndIf
				Next nCpo 
				cEqvCon   := Posicione("JAR",1,xFilial("JAR")+M->JBR_CODCURr+M->JBR_PERLET+M->JBR_HABILI,"JAR_EQVCON")
				If lGrvZero .And. lConceito .And. JBS->JBS_NOTA == 0 .AND. aCols[nInd][nPosNotAux] == "2"
					JBS->JBS_COMPAR := "2"
										
					JDF->(dbSetOrder(1))
					JDF->(dbSeek(xFilial("JDF") + cEqvCon))
					While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon .and. ! JDF->(Eof())
						If (JBS->JBS_NOTA >= JDF->JDF_NOTINI) .and. (JBS->JBS_NOTA <= JDF->JDF_NOTFIN)
							cConcei := JDF->JDF_CONCEI
							nNota   := JDF->JDF_NOTAPO
							Exit
						EndIf
						JDF->(dbSkip())
					EndDo
					JBS->JBS_CONCEI := cConcei
					JBS->JBS_NOTA   := nNota 
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza campos Memo durante alteração de Notas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Type("aMemos") == "A"
					/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Para garantir o lock do registro da JBS, salva a area antes de chamar outra funcao³
					//³de gravacao de Memo                                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
					aAreaJBS := JBS->( GetArea() )
					For nInd1 := 1 To Len(aMemos)
						cMemo := aCols[nInd][GDFieldPos("JBS_MOTALT")]
						If	nOpc == 3		//Inclusao
							MSMM(,TamSx3(aMemos[nInd1][2])[1],,cMemo,1,,,"JBS",aMemos[nInd1][1])
						Else
							MSMM(&(aMemos[nInd1,1]),TamSx3(aMemos[nInd1,2])[1],,cMemo,1,,,"JBS",aMemos[nInd1][1])
						EndIf
					Next
					JBS->( RestArea( aAreaJBS ) )
				EndIf		
				JBS->( MsUnLock() )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nos casos onde existam as tabelas de Log grava Nota Apontada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if lExistJHT .and. lExistJHU
					if !( lNotaIgual )
						nLenSX8 := GetSX8Len()
						
						JBE->( dbSetOrder(1) )
						JBE->( dbSeek( xFilial("JBE") + aCols[nInd,nPosRA] + M->JBR_CODCUR + M->JBR_PERLET + M->JBR_HABILI + M->JBR_TURMA + IIf(lSeq , cSeq, "")) )
						
						RecLock( "JHT", .T. )
						JHT->JHT_FILIAL	:= xFilial("JHT")
						JHT->JHT_NUM	:= GetSXENum( "JHT", "JHT_NUM" )
						JHT->JHT_TIPO	:= "309"
						JHT->JHT_NUMRA	:= aCols[nInd,nPosRA]
						JHT->JHT_CODCUR	:= M->JBR_CODCUR
						JHT->JHT_PERLET	:= M->JBR_PERLET
						JHT->JHT_HABILI	:= M->JBR_HABILI
						JHT->JHT_TURMA	:= M->JBR_TURMA
						JHT->JHT_DATA	:= Date()
						JHT->JHT_HORA	:= Time()
						JHT->JHT_USER	:= cUserName
						JHT->JHT_NUMREQ	:= Space(Tamsx3("JBH_NUM")[1])
						JHT->JHT_CURDES	:= Space(Tamsx3("JBE_CODCUR")[1])
						JHT->JHT_PERDES	:= Space(Tamsx3("JBE_PERLET")[1])
						JHT->JHT_HABDES	:= Space(Tamsx3("JBE_HABILI")[1])
						JHT->JHT_TURDES	:= Space(Tamsx3("JBE_TURMA")[1])
						
						if JBE->( Found() )
							JHT->JHT_SEQ	:= if(JBE->( FieldPos("JBE_SEQ") ) > 0,JBE->JBE_SEQ,"")
							JHT->JHT_BEATIV	:= JBE->JBE_ATIVO
							JHT->JHT_BESITU	:= JBE->JBE_SITUAC
							JHT->JHT_BETIPO	:= JBE->JBE_TIPO
						endif
						
						JHT->( MSUnlock() )
						
						while GetSX8Len() > nLenSX8
							ConfirmSX8()
						end
						
						cQuery := "Select Min( JHU_SEQDIS ) SEQ "
						cQuery += "  from "
						cQuery += RetSQLName("JHT") + " JHT, "
						cQuery += RetSQLName("JHU") + " JHU "
						cQuery += " where JHT_FILIAL = '" + xFilial("JHT") + "' and JHT.D_E_L_E_T_ = ' '"
						cQuery += "   and JHU_FILIAL = '" + xFilial("JHU") + "' and JHU.D_E_L_E_T_ = ' '"
						cQuery += "   and JHT_NUM    = JHU_NUM "
						cQuery += "   and JHT_NUMRA  = '" + aCols[nInd,nPosRA] + "' "
						cQuery += "   and JHT_CODCUR = '" + M->JBR_CODCUR + "' "
						cQuery += "   and JHT_PERLET = '" + M->JBR_PERLET + "' "
						cQuery += "   and JHT_HABILI = '" + M->JBR_HABILI + "' "
						cQuery += "   and JHT_TURMA  = '" + M->JBR_TURMA + "' "
						cQuery += "   and JHU_CODDIS = '" + M->JBR_CODDIS + "' "
						cArqTrb	:= CriaTrab(,.F.)
						dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
						
						if (cArqTrb)->( !eof() .and. !Empty( SEQ ) )
							cSeq := StrZero( Val( (cArqTrb)->SEQ ) - 1, TamSX3("JHU_SEQDIS")[1] )
						else
							cSeq := Repl( "9", TamSX3("JHU_SEQDIS")[1] )
						endif
						
						(cArqTrb)->( dbCloseArea() )
						
						RecLock( "JHU", .T. )
						JHU->JHU_FILIAL	 := xFilial("JHU")
						JHU->JHU_NUM	 := JHT->JHT_NUM
						JHU->JHU_CODDIS	 := M->JBR_CODDIS
						JHU->JHU_SEQDIS	 := cSeq
						JHU->JHU_C7SITD	 := Posicione("JC7",4,xFilial("JC7")+aCols[nInd,nPosRA]+M->JBR_CODCUR+M->JBR_CODDIS,"JC7_SITDIS")
						JHU->JHU_C7SITU	 := Posicione("JC7",4,xFilial("JC7")+aCols[nInd,nPosRA]+M->JBR_CODCUR+M->JBR_CODDIS,"JC7_SITUAC")
						if JHU->( FieldPos("JHU_NOTANT") ) > 0
							JHU->JHU_NOTANT  := nNota
						endif
						if JHU->( FieldPos("JHU_TPNOTA") ) > 0
							JHU->JHU_TPNOTA  := iif(nOpc == 3,"Inclusao","Alteração")
						endif
						JHU->( msUnlock() )
					endif
				endif
				
				lAtuDados := .f.
			EndIf
			
			if lAC290Alu
			  	ExecBlock( "AC290Alu", .F., .F., lNovo )
			endif
			
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Apenas executa gravacao do Log se selecionou a opcao ³
		//³"Alterar", "Exclusao" ou Inclusão da ACmBrowse       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc == 4 .or. nOpc == 5 .or. nOpc == 3
			A290HistNotas( nOpc )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclusao JBR - Header de Aluno x Notas                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc == 5
			RecLock("JBR", lAppend)
			JBR->( dbDelete() )
			JBR->( MsUnLock() )
		EndIf
	EndIf
	End Transaction
	
Else    // Avaliacao integrada, mesma nota para todas as disciplinas.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procede inclusao, alteracao ou exclusao do Header do Curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBR->( dbSetOrder(1) ) // Ordem: JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JC7_DISCIP+JBR_CODAVA
	JBS->( dbSetOrder(1) ) // Ordem: JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
	JAS->( dbSetOrder(2) ) // Ordem: JAS_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JC7->JC7_DISCIP
	
	Begin Transaction
	
	For nInd:=1 To Len(aCols)
		If aCols[nInd][nPosSituacao] $ "7/8/9/A" 
			lNovo := JBS->( !dbSeek( xFilial("JBS")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS+M->JBR_CODAVA+aCols[nInd][nPosRA] ) )
		    If !lNovo
		       lTemJBS:= .T.
		    EndIf
		 EndIf
	Next
    If lTemJBS
    	lProc:= MsgYesNo("Há alunos que possuem notas, mas atualmente estão com Status Trancado/Cancelado. Deseja realmente exlcuir estes apontamentos?")
    endif       
    If lProc
		For nInd:=1 To Len(aCols)
			
			If (aCols[nInd][nPosSituacao] $ "7/8/9/A" .AND. (nOpc <> 5)) .OR. (Iif(!lGrvZero, aCols[nInd][nPosNotAux] == "2", .F.) .And. nOpc <> 5)
				Loop
			EndIf
			
			nIndexJC7 := Iif(aCols[nInd][nPosOutTurma] == "2", 1, 8)
			If nIndexJC7 == 1
				bWhile := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) == xFilial("JC7")+aCols[nInd][nPosRA]+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA }
			Else
				bWhile := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR) == xFilial("JC7")+aCols[nInd][nPosRA]+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA}
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa as disciplinas do aluno.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC7->( dbSetOrder(nIndexJC7) )   // Ordem: JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7->JC7_DISCIP
			If nIndexJC7 == 1
				//-- Verifica se chave do JC7 foi recebido por parametro.
				If !Empty( cSeekJC7 )
					JC7->( dbSeek( cSeekJC7 ) )
				Else
					JC7->( dbSeek( xFilial("JC7")+aCols[nInd,nPosRA]+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA ) )
				EndIf
			Else
				JC7->( dbSeek( xFilial("JC7")+aCols[nInd,nPosRA]+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA) )
			EndIf
			
			While Eval( bWhile ) .and. JC7->( !Eof() )
				
				//Busca o SEQ da JC7 a ser considerado para o aluno em questao
				if JC7->JC7_NUMRA+JC7->JC7_DISCIP <> cChaveAnt
					if nIndexJC7 == 1
						cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, JC7->JC7_DISCIP, .F.)
					elseif nIndexJC7 == 8
						cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTTUR, JC7->JC7_OUTHAB, JC7->JC7_DISCIP, .T.)
					endif
					cChaveAnt := JC7->JC7_NUMRA+JC7->JC7_DISCIP
				endif
				
				if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
					JC7->( dbSkip() )
					Loop
				endif
	
				If JC7->JC7_SITUAC $ "7/8/9/A"   // Ignora os dispensados, trancados, cancelados e A cursar
					JC7->( dbSkip() )
					Loop
				EndIF
			
				JAS->( dbSeek(xFilial("JAS")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+JC7->JC7_DISCIP) ) 
				
				If ( JAS->( Found() ) .And. JAS->JAS_TIPNOT == "1" .And. M->JBR_TIPO <> "4") .Or. ;
					( JAS->( Found() ) .And. JAS->JAS_TIPNOT <> "1" .And. M->JBR_TIPO == "4")
					JC7->( dbSkip() )
					Loop
				EndIf 
			
				JBL->( dbSeek( xFilial("JBL")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+JC7->JC7_DISCIP ) )
				
				If Empty( JBL->(JBL_MATPRF+JBL_MATPR2+JBL_MATPR3+JBL_MATPR4+JBL_MATPR5+JBL_MATPR6+JBL_MATPR7+JBL_MATPR8) )
					JC7->( dbSkip() )
					Loop
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravação do Header Alunos x Notas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAppend := JBR->( !dbSeek(xFilial("JBR")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+JC7->JC7_DISCIP+M->JBR_CODAVA) )
				If nOpc != 5
					RecLock("JBR",lAppend)
					For nCpo := 1 To JBR->( FCount() )
						If "FILIAL" $ JBR->( Field(nCpo) )
							JBR->( FieldPut(nCpo,xFilial("JBR")) )
						Else
							JBR->( FieldPut(nCpo,M->&(Field(nCpo))) )
						EndIf
					Next
					JBR->JBR_CODDIS := JC7->JC7_DISCIP
					JBR->JBR_MATPRF := JBL->JBL_MATPRF
					JBR->( MsUnLock() )
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualização dos Itens Alunos x Notas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If JBS->( dbSeek(xFilial("JBS")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+JC7->JC7_DISCIP+M->JBR_CODAVA+JC7->JC7_NUMRA) )
					If (nOpc == 5) .or. GDDeleted(nInd)
						
						RecLock("JBS",.F.)
						while JD7->( dbSeek(xFilial("JD7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+JC7->JC7_DISCIP+JC7->JC7_CODPRF+JC7->JC7_NUMRA ) )
							JD7->(RecLock("JD7",.F.))
							JD7->( dbDelete() )
							JD7->( msUnlock() )
						end
						
						JBS->( dbDelete() )
						JBS->( MsUnLock() )
						If Empty(Ascan(aAlunos, { |x| x[1] == aCols[nInd][nPosRA] }))
							Aadd(aAlunos, { aCols[nInd][nPosRA], aCols[nInd][nPosOutTurma] })
						EndIf
					Else
						lAtuDados := .t.
					EndIf
				Else
					If !GDDeleted(nInd) .And. nOpc <> 5
						RecLock("JBS",.T.)
						JBS->JBS_DTAPON := dDatabase
						JBS->JBS_FILIAL := xFilial("JBS")
						JBS->JBS_CODCUR := M->JBR_CODCUR
						JBS->JBS_PERLET := M->JBR_PERLET
						JBS->JBS_HABILI := M->JBR_HABILI
						JBS->JBS_TURMA  := M->JBR_TURMA
						JBS->JBS_CODDIS := JC7->JC7_DISCIP
						JBS->JBS_MATPRF := JBL->JBL_MATPRF
						JBS->JBS_CODAVA := M->JBR_CODAVA
						JBS->( MsUnLock() )
						lAtuDados := .t.
					EndIf
				EndIf
				
				If lAtuDados
					If Empty(Ascan(aAlunos, { |x| x[1] == aCols[nInd][nPosRA] }))
						Aadd(aAlunos, { aCols[nInd][nPosRA], aCols[nInd][nPosOutTurma] })
					EndIf
					
					RecLock("JBS", .F.)
					For nCpo:=1 To JBS->( FCount() )
						nPosCpo := Ascan(aHeader, { |x| x[2] == AllTrim(JBS->( FieldName(nCpo) )) })
						If nPosCpo # 0
							If "JBS_NOTA" $ JBS->( Field(nCpo) )
								nNota := aCols[nInd][nPosCpo]
								If ExistBlock("ACAA290A")
									nNota := U_ACAA290A(nNota) // Criterios de arredondamento
								EndIf
								JBS->( FieldPut(nCpo,nNota) )
							Else
								JBS->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
							EndIf
						EndIf					
					Next nCpo 
					
					cEqvCon   := Posicione("JAR",1,xFilial("JAR")+M->JBR_CODCURr+M->JBR_PERLET+M->JBR_HABILI,"JAR_EQVCON")
			   		If lGrvZero .And. lConceito .And. JBS->JBS_NOTA == 0 .AND. aCols[nInd][nPosNotAux] == "2"
						JBS->JBS_COMPAR := "2"
											
						JDF->(dbSetOrder(1))
						JDF->(dbSeek(xFilial("JDF") + cEqvCon))
						While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon .and. ! JDF->(Eof())
							If (JBS->JBS_NOTA >= JDF->JDF_NOTINI) .and. (JBS->JBS_NOTA <= JDF->JDF_NOTFIN)
								cConcei := JDF->JDF_CONCEI
								nNota   := JDF->JDF_NOTAPO
								Exit
							EndIf
							JDF->(dbSkip())
						EndDo
						JBS->JBS_CONCEI := cConcei 
						JBS->JBS_NOTA   := nNota 
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza campos Memo durante alteração de Notas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Type("aMemos") == "A"
						For nInd1 := 1 To Len(aMemos)
							cMemo := aCols[nInd][GDFieldPos("JBS_MOTALT")]
							If	nOpc == 3		//Inclusao
								MSMM(,TamSx3(aMemos[nInd1][2])[1],,cMemo,1,,,"JBS",aMemos[nInd1][1])
							Else
								MSMM(&(aMemos[nInd1,1]),TamSx3(aMemos[nInd1,2])[1],,cMemo,1,,,"JBS",aMemos[nInd1][1])
							EndIf
						Next
					EndIf
					JBS->( MsUnLock() )
					lAtuDados := .f.
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Exclusão do Header Alunos x Notas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc == 5
					RecLock("JBR",lAppend)
					JBR->( dbDelete() )
					JBR->( MsUnLock() )
				Endif
				
				JC7->( dbSkip() )
			End
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Apenas executa gravacao do Log se selecionou a opcao ³
		//³"Alterar" ou "Exclusao" da ACmBrowse                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc == 4 .or. nOpc == 5 .or. nOpc == 3
			A290HistNotas( nOpc )
		EndIf
	EndIf
	
	End Transaction
	
EndIf

If !Empty(aAlunos)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula a Media por disciplina dos alunos.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->JBR_TIPO != "3" 
		Processa( { |lEnd| AcaCalcMedia(M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI, M->JBR_TURMA, M->JBR_CODDIS, aAlunos, M->JBR_TIPO,,nOpc) }, STR0015)  // "Apurando a media final"
	Else 
		JBR->(DBSetORder(3)) //JBR_FILIAL, JBR_CODCUR, JBR_PERLET, JBR_HABILI, JBR_TURMA, JBR_CODAVA, R_E_C_N_O_, D_E_L_E_T_
		If JBR->(DBSeek(xFilial("JBR") + M->JBR_CODCUR + M->JBR_PERLET + M->JBR_HABILI +  M->JBR_TURMA + M->JBR_CODAVA ))       
			While JBR->(!Eof()) .and. JBR->(JBR_FILIAL + JBR_CODCUR + JBR_PERLET + JBR_HABILI + JBR_TURMA + JBR_CODAVA) == xFilial("JBR") + M->JBR_CODCUR + M->JBR_PERLET + M->JBR_HABILI +  M->JBR_TURMA + M->JBR_CODAVA
				Processa( { |lEnd| AcaCalcMedia(JBR->JBR_CODCUR, JBR->JBR_PERLET, JBR->JBR_HABILI, JBR->JBR_TURMA, JBR->JBR_CODDIS, aAlunos, "",,nOpc) }, STR0015)  // "Apurando a media final"	
				JBR->(DBSkip())
			EndDo	
		ElseIf nOpc == 5
			Processa( { |lEnd| AcaCalcMedia(M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI, M->JBR_TURMA, M->JBR_CODDIS, aAlunos, M->JBR_TIPO,,nOpc) }, STR0015)  // "Apurando a media final"		
		EndIf	
	EndIf
	If lTempro
		JAH->(dbSetOrder(1))//JAH_FILIAL+JAH_CODIGO
		JAF->(dbSetOrder(1))//JAF_FILIAL+JAF_COD+JAF_VERSAO
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o status das disiplinas para cursos sem promocao.          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAH->(MsSeek(xFilial("JAH")+M->JBR_CODCUR))
		JAF->(MsSeek(xFilial("JAF")+JAH->(JAH_CURSO + JAH_VERSAO)))
		
		If JAF->JAF_TEMPRO == "2" // Curso sem promocao
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Liberas as disciplinas dependentes da disciplina apontada a media nos cursos EAD.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Processa( { |lEnd| ACA290Pro(aAlunos) }, STR0037)//"Apurando Pré-Requisitos"
			
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificar se o aluno pode ser formado ou nao.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
			JBE->(dbSetOrder(1))//JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			For nInd = 1 to len(aAlunos)
				If A350Formandos(aAlunos[nInd][1], M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI)
					If JBE->(MsSeek(xFilial("JBE")+aAlunos[nInd][1]+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI))
						RecLock("JBE",.F.)
						JBE->JBE_ATIVO := "5"
						JBE->(MsUnlock())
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
					Endif
				Endif
			Next nInd
		Endif
	Endif
EndIf

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA290Alu³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 05/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera o aCols com todos os alunos do curso                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA290Alu()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lDis = Determina que a rotina foi chamada a partir da     ³±±
±±³          ³        validacao do campo JBR_CODDIS                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA290                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA290Alu(lDis)
Local cQuery	 := ""
Local lRet       := .T.  // Conteudo de retorno
Local lIntegrada := .f.  // Determina se a Avaliacao e integrada
Local lCurEsp    := .f.  // Determina se o Curso eh especial de ferias
Local nInd       := 0
Local cChave     := ""
Local cMatPrf    := ""
Local bWhile     := {||.F.}
Local nPosRA     := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NUMRA" } )
Local nPosNome   := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NOMALU" } )
Local nPosCham   := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_CHAMAD" } )
Local aArea      := GetArea()
Local nLoop      := 0
Local cNotUni    := Posicione("JAS",2,xFilial("JAS")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODDIS,"JAS_TIPNOT")
Local lExisteJBE := .F.
Local lMVCham	 := GetMv( "MV_ACNCHAM", .F. )
Local lACNotFil	 := ExistBlock("ACNotFil")
Local lExistSubT := .F.
Local cSituacao	 := If(Posicione("SX3",2,"JBS_FLGSIT","X3_CAMPO" )=="JBS_FLGSIT","A","7/8/9/A")	// Valida a existência do campo para exibir ou não o flag de alunos trancados
Local lMVACPerAP := GetNewPar( "MV_ACPERAP", .F. )
Local cSeq   
Local lSeq := JBE->(FieldPos("JBE_SEQ") > 0)
Local cChaveAnt  := ""

If !Empty(M->JBR_CODCUR) .And. !Empty(M->JBR_CODAVA)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a Avaliacao nao for Integrada o campo Disciplina deve ser informado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBQ->( dbSetOrder( 3 ) )
	JBQ->( dbSeek( xFilial("JBQ")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA ) )
	
	lIntegrada := ( JBQ->JBQ_TIPO == "3" ) // Integrada
	If AllTrim( ReadVar() ) == "M->JBR_CODAVA" .And. !lIntegrada
		Return .T.
	Endif
	
	JA2->(dbSetOrder(1))
	
	If lDis .and. lIntegrada
		Help(" ",1,"ACAA290_03")	//	Nao se pode informar uma disciplina especifica quando a avaliacao for integrada		
		
		lRet := .f.
	Else
		
		If lIntegrada .and. Inclui .And. !lDis
			cChave  := xFilial("JC7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA
			cKeyJBR := xFilial("JBR")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODAVA
			
			JBR->(dbSetOrder(3))
		Else
			If !Empty(M->JBR_CODDIS) 
				JC7->(DbSetOrder(2))
				JC7->( dbSeek( xFilial("JC7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS))
			
			If lSubturma
				If !Empty(JC7->JC7_OUTCUR) .and. JC7->JC7_OUTCUR == M->JBR_CODCUR				
					cMatPrf := Posicione("JBL",16,xFilial("JBL")+JC7->JC7_OUTCUR+JC7->JC7_OUTPER +JC7->JC7_OUTHAB +JC7->JC7_OUTTUR+M->JBR_SUBTUR+M->JBR_CODDIS,"JBL_MATPRF")
				Else
					cMatPrf := Posicione("JBL",16,xFilial("JBL")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_SUBTUR+M->JBR_CODDIS,"JBL_MATPRF")
				Endif			
			
			Else
				IF !Empty(JC7->JC7_OUTCUR) .and. JC7->JC7_OUTCUR == M->JBR_CODCUR
					cQuery := " SELECT JBL_MATPRF MATPRF FROM " + retsqlname('JBL') + " JBL "
					cQuery += " WHERE JBL.JBL_FILIAL = '" + xFilial('JBL') + "'"
					cQuery += " 	AND JBL.JBL_CODCUR = '" + JC7->JC7_OUTCUR + "'"
					cQuery += " 	AND JBL.JBL_PERLET = '" + JC7->JC7_OUTPER + "'"
					cQuery += " 	AND JBL.JBL_HABILI = '" + JC7->JC7_OUTHAB + "'"
					cQuery += " 	AND JBL.JBL_TURMA = '" + JC7->JC7_OUTTUR + "'"
					cQuery += " 	AND JBL.JBL_CODDIS = '" + M->JBR_CODDIS + "'"
					cQuery += " 	AND JBL.D_E_L_E_T_ = ' ' "
					cQuery := ChangeQuery(cQuery)
					iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
					cMatPrf := TCQ->MATPRF
					iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)					
					//cMatPrf := Posicione("JBL",1,xFilial("JBL")+JC7->JC7_OUTCUR+JC7->JC7_OUTPER +JC7->JC7_OUTHAB +alltrim(JC7->JC7_OUTTUR)+M->JBR_CODDIS,"JBL_MATPRF")
				else
					cMatPrf := Posicione("JBL",1,xFilial("JBL")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS,"JBL_MATPRF")
				Endif
			Endif
					
			If lSubTurma
				If AllTrim( ReadVar() ) == "M->JBR_CODDIS"
					lExistSubT    := ACSubTurma( M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI, M->JBR_TURMA, M->JBR_CODDIS, , 2, .F.)
					M->JBR_SUBTUR := Space( Len( JBR->JBR_SUBTUR ) )
				EndIf
			EndIf
				
			If Empty(cMatPrf) .and. ! Empty(M->JBR_CODDIS) .and. !lExistSubT
				MsgStop(STR0020)	//"Não há professor para esta disciplina."
				Return .F.
			EndIf 
			JC7->(DbSetOrder(1))
		EndIf
			
			If ! Empty(M->JBR_CODDIS) .and. ( (cNotUni == "1") <> (JBQ->JBQ_TIPO == "4") )
				MsgStop(STR0021)		//"Esta disciplina possui avaliação única."
				lRet := .F.
			EndIf
			cChave  := xFilial("JC7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS
			cKeyJBR := xFilial("JBR")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS+M->JBR_CODAVA+if( lSubTurma, M->JBR_SUBTUR, "" )
			
			JBR->(dbSetOrder(1))
		EndIF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a chave nao existe no JBR - Header Notas          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !Empty(M->JBR_CODDIS) .or. lIntegrada
			If !Inclui .or. ( Inclui .and. !JBR->( dbSeek(cKeyJBR)) )
				
				If lIntegrada .or. lDis .or. !Inclui
					
					If lSubTurma
						If AllTrim( ReadVar() ) == "M->JBR_CODDIS"
							lExistSubT    := ACSubTurma( M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI, M->JBR_TURMA, M->JBR_CODDIS, , 2 )
							M->JBR_SUBTUR := Space( Len( JBR->JBR_SUBTUR ) )
						Else
							If ACSubTurma( M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI, M->JBR_TURMA, M->JBR_CODDIS, M->JBR_SUBTUR , 1 )
								Return( .F. )
							EndIf
						EndIf
					EndIf
					If Inclui
						aCols := {}
					EndIf
					
					If !lExistSubT
						For nLoop := 1 To 2
							If (nLoop == 1 .And. lIntegrada .And. lDis .And. Inclui)
								Loop
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Se for inclusao, atualiza o aCols com os dados do JC7.           ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							dbSelectArea("JC7")
							If nLoop == 1
								dbSetOrder(2)  // JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DISCIP
							Else
								dbSetOrder(6)  // JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTTUR+JC7_DISCIP
							EndIf
							
							If dbSeek( cChave )
								
								if nLoop == 1
									If lIntegrada .and. Inclui
										bWhile := {|| JC7->(JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) == xFilial("JC7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA }
									Else
										bWhile := {|| JC7->(JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP) == xFilial("JC7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS }
									EndIF
								ElseIf nLoop == 2 
									If lIntegrada .and. Inclui
										bWhile := {|| JC7->(JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR) == xFilial("JC7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA}
									Else
								   		bWhile := {|| JC7->(JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP) == xFilial("JC7")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS }
								 	Endif
								EndIf
								
								While Eval( bWhile ) .and. JC7->( !Eof() )
									
									//Busca o SEQ da JC7 a ser considerado para o aluno em questao
									if JC7->JC7_NUMRA+JC7->JC7_DISCIP <> cChaveAnt
										if nLoop == 1
											cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, JC7->JC7_DISCIP, .F.)
										elseif nLoop == 2
											cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTTUR, JC7->JC7_OUTHAB, JC7->JC7_DISCIP, .T.)
										endif
										cChaveAnt := JC7->JC7_NUMRA+JC7->JC7_DISCIP
									endif
									
									if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
										JC7->( dbSkip() )
										Loop
									endif
									
									If ! lMVACPerAP // verifica se permite apontar notas para alunos dispensados, trancados e cancelados
										If JC7->JC7_SITUAC $ "7|8|9|A"  //Ignora os dispensados, trancados, cancelados e a cursar//
											dbSelectArea("JC7")
											dbSkip()
											Loop
										EndIf
									Else
										If JC7->JC7_SITUAC $ "7|8|9|A" .And. !Empty(JC7->JC7_NUMPRO)
											dbSelectArea("JC7")
											dbSkip()
											Loop
										EndIf									
									Endif

									If lSubTurma .And. JC7->JC7_SUBTUR <> M->JBR_SUBTUR
										dbSelectArea("JC7")
										dbSkip()
										Loop
									EndIf
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Pesquisa o Arquivo JBE (Header da Alocacao do Aluno).           ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									JBE->(dbSetOrder(1))
									if JBE->(dbSeek(xFilial("JBE") + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA+If(lSeq, cSeq, ""))	)
										
										lExisteJBE := .F.
										While JBE->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA+If(Lseq, JBE_SEQ, "")) == xFilial("JBE") + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA +If(Lseq,JC7_SEQ, "") .and. ! JBE->(Eof())
										   	IF JBE->JBE_ATIVO $ "123457BA" // 1=Ativo;2=Inativo;3=Transf.Interno;5=Formado;B=Transf.Externo;A=jubilado;4=Trancado, 7=Desistência
												lExisteJBE := .T.
												Exit
											EndIf
											JBE->(dbSkip())
										EndDO
									EndIF
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Considera apenas os alunos nas seguintes condicoes:   ³
									//³ 1=Ativo; 2=Inativo; 5=Formado                         ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If lExisteJBE
										
										lCurEsp := .f.
										
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Permite apontamento para alunos matriculados ou pre-matriculados³
										//³ cujo curso da disciplina for um curso especial de ferias.       ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If	(JBE->JBE_SITUAC == "2" ) .or. (JBE->JBE_SITUAC == "1" .and. (lCurEsp := ACFerias(JC7->JC7_CODCUR,JC7->JC7_PERLET,JC7->JC7_HABILI,JC7->JC7_OUTCUR,JC7->JC7_OUTPER,JC7->JC7_OUTHAB)) )
											
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Verifica as seguintes situacoes:                                ³
											//³ . Para avaliacao normal ou exame a disciplina deve ser a mesma  ³
											//³ . Para avaliacao integral somente alunos no curso normal(sem DP)³
											//³ . Para avaliacao exame somente alunos em situacao de exame ou   |
											//³   com o tipo de exame configurado para 3=Substitutiva.          |
											//³ . Para avaliacao normal somente alunos cursando a disciplina    ³
											//³ . Para avaliacao integrada so para alunos cursando a disciplina ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											JAR->( dbSetOrder( 1 ) )
											If nLoop == 1
												JAR->( dbSeek( xFilial("JAR") + JC7->( JC7_CODCUR + JC7_PERLET + JC7_HABILI ) ) )
											ElseIf nLoop == 2
												JAR->( dbSeek( xFilial("JAR") + JC7->( JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB ) ) )
											EndIf
											
											JA2->(dbSeek(xFilial("JA2")+JC7->JC7_NUMRA))
											
											If (JBQ->JBQ_TIPO != "3" .And. (M->JBR_CODDIS) != JC7->JC7_DISCIP) .Or. (! JA2->JA2_STATUS == "1") .or. (JBQ->JBQ_TIPO == "2" .And. !JC7->JC7_SITUAC$"56" .And. JAR->JAR_EXAME # "3") .Or. (nLoop == 1 .and. ! Empty(JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB+JC7->JC7_OUTTUR) .and. !lCurEsp)
												JC7->( dbSkip() )
												Loop
											EndIf
											
											dbSelectArea("JBS")		// Itens de aluno x notas
											dbSetOrder(1)   		// Ordem: JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_MATPRF+JBS_NUMRA
											
											If Ascan( aCols, { | x | x[nPosRA] == JC7->JC7_NUMRA} ) == 0
												AADD(aCols,Array(Len(aHeader)+1))
												
												For nInd:=1 To Len(aHeader)
													
													cCampo := Alltrim(aHeader[nInd,2])
													
													If aHeader[nInd,10] # "V"
														If cCampo == "JBS_NUMRA"
															aCols[Len(aCols)][nInd] := JC7->JC7_NUMRA
														ElseIf cCampo == "JBS_OUTRAT"
															aCols[Len(aCols)][nInd] := Iif(nLoop == 1, "2", "1")
														Else
															aCols[Len(aCols)][nInd] := CriaVar(cCampo)
														EndIf
													Else
														If cCampo == "JBS_NOMALU"
															aCols[Len(aCols)][nInd] := JA2->JA2_NOME
														ElseIf cCampo == "JBS_SITUAC"
															aCols[Len(aCols)][nInd] := Iif(!(JBE->JBE_ATIVO $ "3"), JC7->JC7_SITUAC, "9")
														ElseIf cCampo == "JBS_FLGSIT"
															ACA590SetC(Len(aCols),Iif(JBE->JBE_ATIVO $"1|2|4|5", JC7->JC7_SITUAC, "9" ),"JBS_FLGSIT")
														Elseif cCampo == "JBS_CHAMAD"
															aCols[Len(aCols)][nInd] := alltrim(JBE->JBE_CHAMAD)
														Else
															aCols[Len(aCols)][nInd] := CriaVar(cCampo)
														EndIf
													Endif
													
												Next nInd
												
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												aCols[Len(aCols)][Len(aHeader)+1] := .F.
												
											EndIf
											
										EndIf
										
									EndIf
									
									JC7->( dbSkip() )
									
								Enddo
								
							EndIf
							
						Next nLoop
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inicializa aCols novamente caso nenhum aluno selecionado ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len(aCols) == 0
						
					   /*	If !lExistSubT
							Help(" ",1,"ACAA290_02")	//	Nenhum aluno encontrado para este curso nas condicoes
							//	da avaliacao.							
							lRet := .f.
						EndIf
						*/
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inicializa aCols ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aCols := Array( 1, Len(aHeader)+ 1 )
						
						For nInd := 1 To Len(aHeader)
							If Alltrim( aHeader[nInd,2] ) == "JCH_FLGSIT"
								aCols[1][nInd] := "BR_BRANCO"
							Else
								aCols[1][nInd] := CriaVar(AllTrim(aHeader[nInd,2]))
							EndIf
						Next nInd
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aCols[1][Len(aHeader)+1] := .F.
						
					Else
						nGdItens := Len(aCols)
					EndIf
					
				EndIf
				
			Else
				Help(" ",1,"EXISTCHAV")
				
				lRet := .F.
				
			EndIf
		endif
	EndIf
Else
	Help(" ",1,"ACAA290_01")	//	O codigo da avaliacao deve ser informado
	
	lRet := .f.
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama o ponto de entrada para filtrar os alunos que serão exibidos no aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lACNotFil
	AC290NotFil()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama rotina validar Critero de Avaliacao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A290Concei()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena o aCols por Nome do Aluno.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lMVCham
	aCols := Asort(aCols,,, { |x,y| x[nPosCham] < y[nPosCham] })
else
	aCols := Asort(aCols,,, { |x,y| x[nPosNome] < y[nPosNome] })
endif

dbSelectArea("JC7")
dbSetOrder(1)

If Inclui
	oGetD:Refresh()
EndIf

RestArea( aArea )

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA290LOk³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 07/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA290LOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA290                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA290LOk()
Local lRet		:= .T.  // Conteudo de retorno
Local nPosRA	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NUMRA"  } )
Local nPosNota	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NOTA"   } )
Local nPosComp	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_COMPAR" } )
Local nPosCham	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_DTCHAM" } )
Local nPosMot	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_MOTALT" } )




If  !GDDeleted(n) .And. Empty( aCols[n][nPosRA] )
	
	Help(" ",1,"OBRIGAT")
	lRet := .F.
	
EndIf

JBQ->( dbSetOrder( 3 ) )
JBQ->( dbSeek( xFilial("JBQ")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA ) )

If ! Empty(GDFieldGet("JBS_DTCHAM",n)) .and. ! JBQ->JBQ_CHAMAD == "1"
	// Essa disciplina não permite prova substitutiva.
	MsgStop(STR0018)
	lRet := .F.
EndIf

If Empty(GDFieldGet("JBS_DTCHAM",n)) .and. GDFieldGet("JBS_COMPAR",n) == "2" .and. ! Empty(GDFieldGet("JBS_NOTA",n))
	if !lConceito .or. (lConceito .and. JBQ->JBQ_CHAMAD == "1") //1=Sim (permite uma segunda chamada para a avaliacao)
		MsgStop(STR0019) // Informe a data da prova substitutiva.
	lRet := .F.
	endif
EndIf

If ! Inclui .and. lRet
	
	nPosAtu := aScan( aColsOri, { |x| x[nPosRA] = aCols[n][nPosRA] } )
	
	If	aColsOri[nPosAtu,nPosNota] # aCols[n,nPosNota] .or.;
		aColsOri[nPosAtu,nPosComp] # aCols[n,nPosComp] .or.;
		aColsOri[nPosAtu,nPosCham] # aCols[n,nPosCham]
		
		If Empty(aCols[n,nPosMot])
			// O motivo da alteração deve ser informado.
			MsgStop(STR0022)
			lRet := .F.
		EndIf
		
	EndIf
	
	If ExistBlock("AC290NOT") 
 										   //RA ,CODIGO CURSO,PERIODO LETIVO,HABILITAÇAO,TURMA,CODIGO DA AVALIAÇÃO,CODIGO DA DISCIPLINA                     
		lRet := ExecBlock("AC290NOT",.F.,.F.,{aColsOri[nPosAtu,nPosRA],M->JBR_CODCUR,M->JBR_PERLET,M->JBR_HABILI,M->JBR_TURMA,M->JBR_CODAVA,M->JBR_CODDIS})
     
	Endif
	
Endif



Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC290TOk  ºAutor  ³Denis e Rafael      º Data ³ 23/Mai/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a disciplina foi informada.                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de notas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC290TOk()
Local lRet := !Empty( M->JBR_CODDIS ) .or. M->JBR_TIPO == "3"

if !lRet
	Aviso( STR0026, STR0034, {"Ok"} ) // Problema # A disciplina deve ser informada sempre que a avaliacao não for do tipo integrada.
endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA290RA ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 07/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o RA ja foi informado.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA290RA()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA290                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA290RA()
Local lRet := .T.  // Conteudo de retorno
Local nPosRA := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NUMRA" } )
Local cNumRA := &(ReadVar())
Local nInd := 0

For nInd := 1 To Len(aCols)
	
	If  !GDDeleted(nInd) .And. aCols[nInd][nPosRA] == cNumRA .And. n != nInd
		
		MsgAlert(STR0007)   //"Este numero de RA ja foi informado."
		lRet := .F.
		
	EndIf
Next

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcaCalcMedia   ³ Autor ³ Marcos Cesar    ³ Data ³ 01/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula a media da disciplina.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AcaCalcMedia(ExpC1, ExpC2, ExpC3, ExpC4, ExpA1, ExpC5)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Curso                                    ³±±
±±³          ³ ExpC2 : Codigo do Periodo Letivo                           ³±±
±±³          ³ ExpC3 : Habilitacao                                        ³±±
±±³          ³ ExpC4 : Codigo da Turma                                    ³±±
±±³          ³ ExpC5 : Codigo da Disciplina                               ³±±
±±³          ³ ExpA6 : Array com o Numero do RA dos Alunos cujas notas so-³±±
±±³          ³         freram alteracao.                                  ³±±
±±³          ³ ExpC7 : Tipo da Avaliacao (Normal ou Exame)                ³±±
±±³          ³ ExpL8 : Indica se o calculo de media estah sendo chamado   ³±±
±±³          ³         da Web - Portais.                                  ³±±
±±³          ³ ExpN9 : Opcao da ACmBrowse                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaCalcMedia(cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, cTipoAval, lWeb, nOpc, lForce)

Local nA	  := 0									// Contador generico
Local nTotAlu := 0									// Total de alunos para calculo das medias
Local aMed	  := {}									// Array com os dados utilizados no novo calculo de media
local lNovoCM := GetNewPar( "MV_ACCALCM", .F. )	// Parametro para indicar que sera utilizado o novo calculo da media - funcao ACCalcMed()
Local lFrequencia	:= .F.

Default lWeb  := .F.
Default lForce:= .F.

lFrequencia := AcaIsFreq(cCurso, cPerlet, cHabilitacao)

if lFrequencia

	nTotAlu := len( aAlunos )
	
	for nA := 1 to nTotAlu
		AAdd( aMed, { aAlunos[nA,1], { { cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos[nA,2] == "1" } }, .F. } )
	next nA

	if ! lWeb
		ProcRegua( nTotAlu )
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o curso for avaliado apenas por frequencia chama funcao especifica para esse tipo de   ³
	//³ tratamento.                                   											  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACVerFreq( aMed, lWeb )

else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o parametro MV_ACCALCM estiver ativo, utiliza o novo calculo de media. Caso contrario, ³
	//³ utiliza a rotina de calculo de media padrao do sistema.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lNovoCM
		
		nTotAlu := len( aAlunos )
		
		for nA := 1 to nTotAlu
			AAdd( aMed, { aAlunos[nA,1], { { cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos[nA,2] == "1" } }, .F. } )
		next nA
		
		if ! lWeb
			ProcRegua( nTotAlu )
		endif
		
		ACCalcMed( aMed, lWeb )
		
	else
		
		if ! lWeb
			ProcRegua( len( aAlunos ) )
		endif
		
		AC290CalcM( cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, cTipoAval, lWeb, nOpc, lForce )
		                            
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se o aluno informado esta em um curso que promove cursando e o mesmo ja esta no periodo     ³
//³superior a que esta apontando a nota.                                                                ³
//³Se o mesmo estiver nessa condição devera ser verificado se se ele esta reprovado, caso esteja deverá ³
//³ser retirado ele do periodo superior a esse e reprovalo, ou coloca-lo como cursando somente DEP      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACRepCursa(cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC290CalcM º Autor ³ Gustavo Henrique   º Data ³  13/06/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para chamada do calculo de media padrao do sistema. º±±
±±º          ³ Esta eh executada quando o parametro MV_ACCALCM esta       º±±
±±º          ³ desligado (.F.)                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ AC290CalcM(ExpC1, ExpC2, ExpC3, ExpC4, ExpC5, ExpA6, ExpC7,º±±
±±º          ³            ExpL8, ExpN9 )                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 : Codigo do Curso                                    º±±
±±º          ³ ExpC2 : Codigo do Periodo Letivo                           º±±
±±º          ³ ExpC3 : Habilitacao                                        º±±
±±º          ³ ExpC4 : Codigo da Turma                                    º±±
±±º          ³ ExpC5 : Codigo da Disciplina                               º±±
±±º          ³ ExpA6 : Array com o Numero do RA dos Alunos cujas notas so-º±±
±±º          ³         freram alteracao.                                  º±±
±±º          ³ ExpC7 : Tipo da Avaliacao (Normal ou Exame)                º±±
±±º          ³ ExpL8 : Indica se o calculo de media estah sendo chamado   º±±
±±º          ³         da Web - Portais.                                  º±±
±±º          ³ ExpN9 : Opcao da ACmBrowse                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Calculo de Media                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC290CalcM( cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, cTipoAval, lWeb, nOpc, lForce )

Local aAreaAnt    := GetArea()
Local aMedias     := {}   									// Array com as disciplinas e medias calculadas do aluno.
Local aDiscPai    := {}   									// Array com as disciplinas pai
Local aNroAulas   := {}   									// Array com numero de aulas por disciplina.
Local aSituacao   := {}
Local aTipoProva  := {}
Local aDiscExame  := {}
Local aAtivids    := {}
Local cSituacao   := ""
Local cFeriado    := AllTrim(GetMv("MV_ACFERIA"))    		// Na tabela F9 (Calendario) - codigo do feriado
Local cDiscPai    := ""             
Local cChavePesq  := ""
Local cChaveComp  := ""
Local cPesqCurso  := ""
Local cPesqPerLet := ""
Local cPesqHabili := ""
Local cPesqTurma  := ""
Local lFaltaCur   := .F.
Local lConceito   := .F.
Local cEqvCon	  := ""
Local lExame      := .F.
Local nElem       := 0
Local nElemPai    := 0
Local nNota       := 0
Local nFaltas     := 0
Local nPeso       := 0
Local nFreq       := 0
Local nPercFreq   := 0
Local nMedia      := 0
Local nMediaAnt   := 0
Local nNroDisc    := 0
Local nInd        := 0
Local nA          := 0
Local nExame      := 0										// Nota do exame
Local cExame	  := ""										// Codigo da avaliacao Exame. utilizado quando MV_ACEXSUB = 3
Local nIndexJC7   := 0
Local nSubstitui  := 0
Local nAprovMedia := 0
Local nQtdExames  := 0
Local nB          := 0
Local nNotaCalc   := 99999  								// Indicar qual a menor nota para ser substituida pela nota da prova sub
Local nLenTProva  := 0										// Tamanho do vetor aTipoProva
Local nLenAtiv    := 0										// Tamanho do vetor aAtivids
Local nNotasAtv   := 0										// Notas das atividades
Local nPesosAtv   := 0										// Pesos das atividades
Local nPosAtiv    := 0										// Posicao no vetor aTipoProva correspondente a avaliacao com atividades
Local cCurAnt     := ""
Local cPerAnt     := ""
Local cHabAnt     := ""
Local cPerOri     := ""
Local cHabOri     := ""
Local cTurAnt     := ""
Local lAvisa	  := ExistBlock("AC290AVI")
Local lCalcMedia  := ExistBlock("A290CMED")
Local cTmpDis     := ""
Local cAvaEx      := ""
Local cAvaSub	  := ""										// Avaliacao que tera a nota da atividade substituida
Local nPosAlu 
Local nPosRA		
Local nPosComp		
Local nPosSituacao 	
Local cCodDis
Local cComparEx
Local cMVACEXSUB  := GetNewPar("MV_ACEXSUB","1")
Local bWhileJC7
Local lConsNC	  := JBQ->( FieldPos( "JBQ_CONSNC" ) # 0 )	// Indica se existe o campo "Considera Nao Compareceu ?" para avaliacao
Local lConsNCA    := JDA->( FieldPos( "JDA_CONSNC" ) # 0 )	// Indica se existe o campo "Considera Nao Compareceu ?" para atividade
Local nTotNota	  := 0
Local nTotAval	  := 0
Local lAC760VerAt := ExistBlock("AC760VerAt")
Local aSimul	  := {}
Local nSimul	  := 0
Local aMedSimul	  := {}
Local nFor1,nFor2 := 0										//Contadores de laço For
Local nMaiorPeso  := 0										//Verifica qual e o maior peso quando existirem notas repetidas
Local nPos		  := 0										//Posicao da nota que possui maior peso
Local lDiscip     := .F.
Local bChaveDis   := {|| .T.}
Local nMediaApr   := 0
Local lPool       := .F.
Local bChaveJBQ   := {|| .T. }
Local bChaveJDA   := {|| .T. }
Local cCurOriPool := ""
Local cPerOriPool := ""
Local cHabOriPool := ""
Local cTurOriPool := "" 
Local lAprovado   := .F.
Local cChvFtPsq   := ""
Local cChvFtCmp   := ""
Local lTemFalta	  := .F.
Local lTodosApos  := .F.
Local cCursoOri	  := cCurso
Local cPerleOri	  := cPerLet
Local cHabilOri	  := cHabilitacao
Local cTurmaOri	  := cTurma
Local lExit		  := .F.
local lCalMed	  := .F.
Local lNaoCic	  := JAH->( FieldPos("JAH_MANCIC") ) > 0   
Local aPeriod	  := {} // array contendo o periodo do ano anterior do aluno	
Local aAreaJAR    := {}
Local lSubTur     := JBR->( FieldPos( "JBR_SUBTUR" ) ) > 0
Local nFrqMin	  := 0
Local aFreq		  := {}
Local lSeq        := JBE->( FieldPos( "JBE_SEQ" ) ) > 0
Local cSeq   	  := ""
Local cChaveAnt   := ""   
Local lGrvZero	  := GetNewPar( "MV_ACAPTZR", .T. )
Local lExaSub 		:= JDA->( FieldPos("JDA_EXASUB") ) > 0

Default lWeb   	  := .F.
Default lForce    := .F. 

If !lWeb
	ProcRegua(Len(aAlunos))
EndIf                    

       
JAH->( dbSetOrder(1) )
JAR->( dbSetOrder(1) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o curso do apontamento eh um curso de pool de disciplinas   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPool := ( JAH->( MsSeek( xFilial("JAH") + cCurso ) ) .And. JAH->JAH_TIPO == "006" )

If lPool
	JC7->( dbSetOrder(6) )
	JC7->( MsSeek( xFilial("JC7") + cCurso + cPerLet + cHabilitacao + cTurma ) )
	cCurOriPool := JC7->JC7_CODCUR
	cPerOriPool := JC7->JC7_PERLET
	cHabOriPool := JC7->JC7_HABILI
	cTurOriPool := JC7->JC7_TURMA
EndIf

If lPool
	JAR->( dbSeek( xFilial("JAR") + cCurOriPool + cPerOriPool + cHabOriPool ) )
Else
	JAR->( dbSeek( xFilial("JAR") + cCurso + cPerLet + cHabilitacao ) )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica se a reprovacao por falta eh por disciplina (.F.) ou pela ³
//³ carga horaria total do curso (.T.)								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFaltaCur := ( JAR->JAR_FALTAS == "2" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o curso efetua apontamento por nota ou conceito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lConceito := ( JAR->JAR_CRIAVA == "2" )
cEqvCon	  := ( JAR->JAR_EQVCON )

if lCalcMedia 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para calculo da media sem utilizar o calculo padrao do sistema. Se este ponto de entrada   ³
	//³ for utilizado, nele deve ser feita toda a regra de cálculo da media e a gravacao da media na base de dados, ³
	//³ para todos os alunos do curso, periodo letivo e turma.                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ExecBlock( "A290CMED", .F., .F. ,{ cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos, cTipoAval, lWeb, nOpc, lFaltaCur } )
	
else
	
	For nA := 1 To Len(aAlunos)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o aluno tem apontamento de faltas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Atribui o codigo original, para garantir em caso de alteracoes pelo processo
		cCurso 			:= cCursoOri
		cPerLet			:= cPerleOri
		cHabilitacao	:= cHabilOri
		cTurma 			:= cTurmaOri
		
		lExit := .F.
		lTemFalta  := AcTemFalt(aAlunos[nA,1], cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina)
		lTodosApos := AC290CMA(aAlunos[nA,1], cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina)

		if !lTodosApos .and. !lTemFalta
			
			If aAlunos[na, 2] == "1"
				JC7->( dbSetOrder(8) )
				If cTipoAval <> "3"
					bWhileJC7 := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP) == xFilial("JC7")+aAlunos[nA,1]+cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina }
				Else
					bWhileJC7 := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR) == xFilial("JC7")+aAlunos[nA,1]+cCurso+cPerLet+cHabilitacao+cTurma}
				EndIf						
			Else
				JC7->( dbSetOrder(1) )
			   If cTipoAval <> "3"
			   		bWhileJC7 := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP) == xFilial("JC7")+aAlunos[nA,1]+cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina }
			   Else
			   		bWhileJC7 := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA ) == xFilial("JC7")+aAlunos[nA,1]+cCurso+cPerLet+cHabilitacao+cTurma }
			   EndIf
			Endif
			If cTipoAval <> "3"
				JC7->( dbSeek( xFilial("JC7")+aAlunos[nA,1]+cCurso+cPerLet+cHabilitacao+cTurma+cDisciplina ) )
			Else
		   		JC7->( dbSeek( xFilial("JC7")+aAlunos[nA,1]+cCurso+cPerLet+cHabilitacao+cTurma ) )
		 	Endif

			while JC7->( !eof() ) .and. Eval( bWhileJC7 ) 
				
				//Busca o SEQ da JC7 a ser considerado para o aluno em questao
				if JC7->JC7_NUMRA+JC7->JC7_DISCIP <> cChaveAnt
					if aAlunos[na,2]=="1"
						cSeq := ACSeqJC7(JC7->JC7_NUMRA, cCurso, cPerLet, cTurma, cHabilitacao, JC7->JC7_DISCIP, .T.)
					else
						cSeq := ACSeqJC7(JC7->JC7_NUMRA, cCurso, cPerLet, cTurma, cHabilitacao, JC7->JC7_DISCIP, .F.)
					endif
					cChaveAnt := JC7->JC7_NUMRA+JC7->JC7_DISCIP
				endif
			
				if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
					JC7->(dbSkip())
					Loop
				endif

				If (!Empty(JC7->JC7_OUTCUR) .AND. aAlunos[na, 2]<> "1" ) 
					JC7->(dbSkip())
					Loop
				EndIf				
				
				JBE->(dbSetOrder(1))
				JBE->(dbSeek(xFilial("JBE")+JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+Iif(lSeq,JC7_SEQ,""))))
				
				If ! (JC7->JC7_SITUAC $ "7|8|9|A" ) .and. (JBE->JBE_ATIVO $ "1|2|5")
					RecLock("JC7", .F.)
					JC7->JC7_SITUAC := "1"
					JC7->JC7_MEDFIM := 0
					JC7->JC7_MEDANT := 0
					If lConceito	
						JC7->JC7_MEDCON := " "
					EndIf
					JC7->( MsUnLock() )
				Endif
				JC7->(dbSkip())
			end
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de Entrada para alteracoes na Media.                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("AC290MED")
				U_AC290Med(aAlunos[nA][1], cCurso, cPerLet, cHabilitacao, cTurma, aAlunos[nA][2] <> "1", cTipoAval, cDisciplina)
			EndIf
			//Se for Exclusao, atualiza a situacao do aluno no Componente Curricular
			if nOpc == 5 .and. TCCanOpen( RetSqlName('JI6') ) // verificar se a tabela existe no banco [-componentes curriculares-]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula media para componentes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ACMedPai( aAlunos[nA][1], cCurso, cPerLet, cHabilitacao, cTurma, "", "", "", "" )
			endif

			Loop
		endif
		
		If !lWeb
			IncProc()
		EndIf
		
		aDiscExame := {}
		nQtdExames := 0
		nFaltas    := 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apura percentual de frequencia em aulas por carga horaria total do curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lFaltaCur
			JCH->(dbSetOrder(2))
			JCH->(dbSeek(xFilial("JCH")+aAlunos[nA][1]+cCurso+cPerLet+cHabilitacao+cTurma))
			
			While JCH->( !EoF() .and. xFilial("JCH")+ aAlunos[nA][1]+cCurso+cPerLet+cHabilitacao+cTurma == JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA)
				nFaltas += JCH->JCH_QTD
				JCH->(DbSkip())
			EndDo
			//Calcula o numero de aulas da disciplina.
			AcaNumAula(@aNroAulas, cFeriado, cCurso, cPerLet, cHabilitacao, cTurma,,,.F.,aAlunos[nA][1])

			nFreq     := aNroAulas[1][NRO_AULAS] - nFaltas 
			nPercFreq := Iif(Empty(aNroAulas[1][NRO_AULAS]), 100, (nFreq / aNroAulas[1][NRO_AULAS]) * 100)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta as chaves de pesquisa e comparacao.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChavePesq := aAlunos[nA][1] + cCurso + cPerLet + cHabilitacao + cTurma
		cChaveComp := "JC7->JC7_NUMRA  == '" + aAlunos[nA][1] + "' .And. "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aluno esta matriculado em outro curso e faz somente essa disciplina ³
		//³ nessa turma.                                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aAlunos[nA][2] <> "1"
			nIndexJC7  := 1
			cChaveComp := cChaveComp + "JC7->JC7_CODCUR == '" + cCurso  + "' .And. "
			cChaveComp := cChaveComp + "JC7->JC7_PERLET == '" + cPerLet + "' .And. "
			cChaveComp := cChaveComp + "JC7->JC7_HABILI == '" + cHabilitacao + "' .And. "
			cChaveComp := cChaveComp + "JC7->JC7_TURMA  == '" + cTurma  + "'"
		Else
			nIndexJC7  := 8
			cChaveComp := cChaveComp + "JC7->JC7_OUTCUR == '" + cCurso  + "' .And. "
			cChaveComp := cChaveComp + "JC7->JC7_OUTPER == '" + cPerLet + "' .And. "
			cChaveComp := cChaveComp + "JC7->JC7_OUTHAB == '" + cHabilitacao + "' .And. "
			cChaveComp := cChaveComp + "JC7->JC7_OUTTUR == '" + cTurma  + "'"
		EndIf
		
		If lFaltaCur
			cChvFtPsq := cChavePesq
			cChvFtCmp := cChaveComp
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Avaliacao diferente de Integrada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipoAval <> "3"
			cChavePesq := cChavePesq + cDisciplina
			cChaveComp := cChaveComp + ".And. JC7->JC7_DISCIP == '" + cDisciplina + "'"
			If !lFaltaCur
				lDiscip := .T.
			Endif
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula a media da disciplina.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC7->(dbSetOrder(nIndexJC7))
		JC7->(dbSeek(xFilial("JC7") + cChavePesq))			

		cCurAnt := JC7->JC7_CODCUR
		cPerAnt := StrZero(iif(Val(JC7->JC7_PERLET)-1 = 0,1,Val(JC7->JC7_PERLET)-1),2)
		cHabAnt := AcTrazHab(JC7->JC7_CODCUR, cPerAnt, cHabilitacao)
		cPerOri := JC7->JC7_PERLET
		cHabOri := JC7->JC7_HABILI
		cTurAnt := JC7->JC7_TURMA
                                                                    
		JAH->( dbsetorder(1) )
		JAH->( dbseek( xFilial("JAH")+  cCurAnt ) )

		If lNaoCic .and. JAH->JAH_MANCIC == "1"                             
			//Se for curso nao ciclico lozaliza o periodo do ano anterior
			aPeriod := AC682PerAnt( cCurAnt, JAR->JAR_ANOLET, JAR->JAR_PERIOD )
			cAnoAnt := aPeriod[1]
			cPerAnt := aPeriod[2]
			
			aAreaJAR := JAR->(GetArea())
			JAR->( dbSetOrder(2) ) //JAR_FILIAL, JAR_ANOLET, JAR_PERIOD, JAR_CODCUR, R_E_C_N_O_, D_E_L_E_T_
			JAR->( dbSeek(xFilial("JAR")+cAnoAnt+cPerAnt+cCurAnt ) ) 
			cPerAnt := JAR->JAR_PERLET
			JAR->(RestArea(aAreaJAR))			
		Else
			cPerAnt := StrZero(Val(JC7->JC7_PERLET)-1,2)
		EndIf		                                    
		
		While ! JC7->(Eof()) .And. JC7->JC7_FILIAL == xFilial("JC7") .And. &(cChaveComp) 
			
			//Busca o SEQ da JC7 a ser considerado para o aluno em questao
			if JC7->JC7_NUMRA+JC7->JC7_DISCIP <> cChaveAnt
				if nIndexJC7 == 1
					cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, JC7->JC7_DISCIP, .F.)
				elseif nIndexJC7 == 8
					cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTTUR, JC7->JC7_OUTHAB, JC7->JC7_DISCIP, .T.)
				endif
				cChaveAnt := JC7->JC7_NUMRA+JC7->JC7_DISCIP
			endif
			
			if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
				JC7->(dbSkip())
				Loop
			endif
			
			JBE->(dbSetOrder(1))
			JBE->(dbSeek(xFilial("JBE")+JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+Iif(lSeq,JC7_SEQ, "") )))			
			
			If JC7->JC7_SITUAC $ "7/8/9/A" .or. ( JC7->( IndexOrd() ) == 1 .and. !Empty( JC7->JC7_OUTCUR ) ) .or. !(JBE->JBE_ATIVO $ "1|2|5") .Or. (!Empty(JC7->JC7_OUTCUR) .AND. nIndexJC7 <> 8 )  // Ignora os dispensados, trancados, cancelados e a cursar
				JC7->(dbSkip())
				Loop
			EndIf
			                                    
			cPesqCurso  := Iif(aAlunos[nA][2] == "1", JC7->JC7_OUTCUR, JC7->JC7_CODCUR)
			cPesqPerLet := Iif(aAlunos[nA][2] == "1", JC7->JC7_OUTPER, JC7->JC7_PERLET)
			cPesqHabili := Iif(aAlunos[nA][2] == "1", JC7->JC7_OUTHAB, JC7->JC7_HABILI)
			cPesqTurma  := Iif(aAlunos[nA][2] == "1", JC7->JC7_OUTTUR, JC7->JC7_TURMA)
			cCodDis		:= JC7->JC7_DISCIP
			
			JAS->(dbSetOrder(2))
			If JAS->(dbSeek(xFilial("JAS")+cPesqCurso+cPesqPerLet+cPesqHabili+cCodDis)) .And. ((JAS->JAS_TIPNOT == "1" .And. cTipoAval <> "4") .Or. (JAS->JAS_TIPNOT <> "1" .And. cTipoAval == "4"))
				JC7->(dbSkip())
				Loop
			EndIf
			
			// Comeca o array de simulacoes com um item vazio, porque no calculo das simulacoes,
			// a primeira simulacao é sem substituir nota alguma. Isto também permite que o laco execute
			// o calculo uma vez quando nao estiver em uso a substituicao pelo resultado da media.
			aSimul := {""}
			aMedSimul := {}	// Este começa vazio mesmo.
			
			// Caso o curso trabalhe com substitutiva e o tipo de substituicao seja pela media final
			// prepara o array com as avaliações e atividades a simular.
			// Ignora também caso a avaliacao seja do tipo Nota Unica
			if JAR->JAR_EXAME == "3" .and. cMVACEXSUB == "3" .and. cTipoAval <> "4"
				
				// Verifica se exista apontamento de subs e só entra nas simulacoes
				// caso exista. Ja aproveita e define codava e nota da subs
				cQuery := "select JBS_CODAVA, JBS_NOTA, JBS_COMPAR "
				cQuery += "  from "+RetSQLName("JBQ")+" JBQ, "
				cQuery +=           RetSQLName("JBS")+" JBS "
				cQuery += " where JBQ_FILIAL = '"+xFilial("JBQ")+"' "
				cQuery += "   and JBS_FILIAL = '"+xFilial("JBS")+"' "
				cQuery += "   and JBQ_CODCUR = '"+cPesqCurso+"' "
				cQuery += "   and JBQ_PERLET = '"+cPesqPerLet+"' "
				cQuery += "   and JBQ_HABILI = '"+cPesqHabili+"' "
				cQuery += "   and JBS_CODCUR = '"+cPesqCurso+"' "
				cQuery += "   and JBS_PERLET = '"+cPesqPerLet+"' "
				cQuery += "   and JBS_HABILI = '"+cPesqHabili+"' "
				cQuery += "   and JBS_TURMA  = '"+cPesqTurma+"' " 
				cQuery += "   and JBS_COMPAR = '1' " 				
				cQuery += "   and JBS_CODDIS = '"+JC7->JC7_DISCIP+"' "
				cQuery += "   and JBS_CODCUR = JBQ_CODCUR "
				cQuery += "   and JBS_PERLET = JBQ_PERLET "
				cQuery += "   and JBS_CODAVA = JBQ_CODAVA "
				cQuery += "   and JBQ_TIPO   = '2' "
				cQuery += "   and JBQ.D_E_L_E_T_ = ' ' "
				cQuery += "   and JBS.D_E_L_E_T_ = ' ' "
				
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSUBS", .F., .F.)
				TCSetField( "QRYSUBS", "JBS_NOTA", "N", TamSX3("JBS_NOTA")[1], TamSX3("JBS_NOTA")[2] )
				
				if QRYSUBS->( !eof() )
					lExame		:= .T.
				endif
				
				QRYSUBS->( dbCloseArea() )
				dbSelectArea("JA2")
				
				if lExame
				
					if GetNewPar("MV_ACEXSS","2") == "1"
						aSimul := {}
					endif
				
					cQuery := "select JBQ_CODAVA CODAVA, '  ' ATIVID "
					cQuery += "  from "+RetSQLName("JBQ")+" JBQ "
					cQuery += " where JBQ_FILIAL = '"+xFilial("JBQ")+"' "
					cQuery += "   and JBQ_CODCUR = '"+cPesqCurso+"' "
					cQuery += "   and JBQ_PERLET = '"+cPesqPerLet+"' "
					cQuery += "   and JBQ_HABILI = '"+cPesqHabili+"' "
					cQuery += "   and JBQ_EXASUB = '1' "
					cQuery += "   and JBQ_TIPO  <> '2' "
					cQuery += "   and D_E_L_E_T_ = ' ' "
					cQuery += " union "
					cQuery += "select JDA_CODAVA CODAVA, JDA_ATIVID ATIVID "
					cQuery += "  from "+RetSQLName("JDA")+" JDA "
					cQuery += " where JDA_FILIAL = '"+xFilial("JDA")+"' "
					cQuery += "   and JDA_CODCUR = '"+cPesqCurso+"' "
					cQuery += "   and JDA_PERLET = '"+cPesqPerLet+"' "
					cQuery += "   and JDA_HABILI = '"+cPesqHabili+"' "
					cQuery += "   and JDA_TURMA  = '"+cPesqTurma+"' "
					cQuery += "   and JDA_CODDIS = '"+JC7->JC7_DISCIP+"' "
					If lExaSub
						cQuery += "   and JDA_EXASUB = '1' "
					EndIf	
					cQuery += "   and D_E_L_E_T_ = ' ' "
					
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSUBS", .F., .F.)
					
					while QRYSUBS->( !eof() )
						aAdd( aSimul, QRYSUBS->CODAVA+QRYSUBS->ATIVID )
						QRYSUBS->( dbSkip() )
					end
					QRYSUBS->( dbCloseArea() )
					dbSelectArea("JA2")
				endif
			endif
			
			for nSimul := 1 to len( aSimul )
				
				aTipoProva := {} //Conteudo: 1.JBQ_TIPO   2.JBS_COMPAR 3.JBQ_PESO 4.JBS_NOTA 5.JBS_DTCHAM  6.JBQ_EXASUB 7.JBQ_CODAVA 8.JBQ_ATIVID 9.F.(Se nota repetida .T.)
				aAtivids   := {} //Conteudo: 1.JDA_CODAVA 2.JDA_ATIVID 3.JDA_PESO 4.T.  	 5.NOTA		   6.F.(Se nota repetida .T.)
				lExame     := .F.
				nExame     := 0
				cComparEx  := "1"
				nPeso      := 0
				nSubstitui := 0
				nMedia     := 0
				nMediaAnt  := 0
				nFaltas    := 0
				
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se a falta for por curso, deve calcular de todas as disciplinas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				JCH->(dbSetOrder(2))
				JCH->(dbSeek(xFilial("JCH")+JC7->JC7_NUMRA+cPesqCurso+cPesqPerLet+cPesqHabili+cPesqTurma+Iif(lFaltaCur,"",JC7->JC7_DISCIP)))
				
				While xFilial("JCH")+JC7->JC7_NUMRA+cPesqCurso+cPesqPerLet+cPesqHabili+cPesqTurma+Iif(lFaltaCur,"",JC7->JC7_DISCIP) == JCH->JCH_FILIAL+JCH->JCH_NUMRA+JCH->JCH_CODCUR+JCH->JCH_PERLET+JCH->JCH_HABILI+JCH->JCH_TURMA+Iif(lFaltaCur,"",JCH->JCH_DISCIP) .and. ! JCH->(eof())
					nFaltas += JCH->JCH_QTD
					JCH->(DbSkip())
				EndDo
				
				nElem := Ascan(aNroAulas, { |x| x[1] + x[3] + x[5] == JC7->JC7_DISCIP + cPesqPerLet + cPesqHabili })
				
				If Empty(nElem)
					AcaNumAula(@aNroAulas, cFeriado, cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma,,,,aAlunos[nA][1])
					nElem := Len(aNroAulas)
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Soh calcula o percentual de frequencia se a apuracao de faltas for por disciplina ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lFaltaCur .and. nElem > 0

					// Obtem o percentual de frequencia do aluno na disciplina                    	
					// aRet[1] - Quantidade de aulas
					// aRet[2] - Frequencia minima exigida
					// aRet[3] - Quantidade de faltas do aluno
					// aRet[4] - Percentual de frequencia do aluno
					nFrqMin		:= Posicione("JAS",2,xFilial("JAS")+cPesqCurso+cPesqPerLet+cPesqHabili+JC7->JC7_DISCIP,"JAS_FRQMIN")
					aFreq		:= ACGetFreq( aAlunos[nA][1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, JC7->JC7_DISCIP, aAlunos[nA][2]=='1', !lFaltaCur, nFrqMin )
					nPercFreq	:= aFreq[4]
				EndIf
		
				// colocar tratamento para nao entrar quando nao tiver todos os apontamentos fazan
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se avaliacao e Nota Unica.                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
			If cTipoAval == "4"  // Avaliacao Unica
				JBS->(dbSetOrder(2))   // JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_TURMA+JBS_CODDIS
				IF JBS->( dbSeek(xFilial("JBS") + JC7->JC7_NUMRA + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + JC7->JC7_DISCIP ))
					nMedia := JBS->JBS_NOTA
					nMediaAnt := nMedia
				EndIf
			Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pesquisa o Arquivo JBQ (Curso Vigente x Avaliacoes).            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JBQ->(dbSetOrder(3))

					If lPool
						JBQ->( dbSeek(xFilial("JBQ") + cCurOriPool + cPerOriPool + cHabOriPool ))
						bChaveJBQ := { || JBQ->( JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI ) == xFilial("JBQ")+cCurOriPool+cPerOriPool+cHabOriPool }
    					Else
						JBQ->( dbSeek(xFilial("JBQ") + cPesqCurso + cPerLet + cHabilitacao ))
						bChaveJBQ := { || JBQ->( JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI ) == xFilial("JBQ")+cPesqCurso+cPerLet+cHabilitacao }
					EndIf	
				
					While ! JBQ->(Eof()) .And. Eval( bChaveJBQ )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pesquisa o Arquivo JBS (Itens do apontamento de notas).         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JBS->(dbSetOrder(2))   // JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA
					    JBS->(dbSeek(xFilial("JBS") + JC7->JC7_NUMRA + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + JC7->JC7_DISCIP + JBQ->JBQ_CODAVA))
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³  Verifica se deve considerar a avaliacao mesmo se o aluno nao tiver comparecido para prova      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ( JBS->JBS_COMPAR == "2" .And. (lConsNC .And. JBQ->JBQ_CONSNC == "2") )
							JBQ->(dbSkip())                   \
							Loop
						EndIf
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Soma o peso das avaliacoes, exceto Nota Unica e Exame.          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
						If JAS->JAS_TIPNOT == "2"
							nPeso := nPeso + Iif(!JBQ->JBQ_TIPO $ "24" .AND. JBQ->JBQ_ATIVID == "2", JBQ->JBQ_PESO, 0)
					    Else
					    	nPeso := nPeso + Iif(!JBQ->JBQ_TIPO $ "24" , JBQ->JBQ_PESO, 0) 
					    Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Armazena codigo da avaliacao de exame. ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cAvaEx := Iif(JBQ->JBQ_TIPO == "2", JBQ->JBQ_CODAVA, cAvaEx)
					
						If JBS->( Found() )
						
							If !JBQ->JBQ_TIPO $ "24"
							
								Aadd(aTipoProva, { JBQ->JBQ_TIPO, JBS->JBS_COMPAR, JBQ->JBQ_PESO, JBS->JBS_NOTA, JBS->JBS_DTCHAM, JBQ->JBQ_EXASUB, JBQ->JBQ_CODAVA, JBQ->JBQ_ATIVID, .F. })
							
								// Somente se for tipo "1" Exame, tipo "3" Substitutiva sera tratado logo abaixo
								If JAR->JAR_EXAME == "1"
									// Posicao do aTipProva que vai ser substituida pela nota do exame
									nSubstitui := Iif(Empty(nSubstitui) .And. JBS->JBS_COMPAR <> "1" .And. JBQ->JBQ_EXASUB == "1", Len(aTipoProva), nSubstitui)
								EndIf
							
							EndIf
						
							// Nota apontada na tela de apontamentos
							nExame 		:= Iif( JBQ->JBQ_TIPO == "2" .AND. JBS->JBS_COMPAR == "1", JBS->JBS_NOTA, nExame )
							lExame 		:= Iif( JBQ->JBQ_TIPO == "2",.T., lExame )
							cComparEx 	:= Iif( JBQ->JBQ_TIPO == "2", JBS->JBS_COMPAR, cComparEx )
						EndIf
					
						JBQ->(dbSkip())
					EndDo
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Guarda o tamanho do aTipoProva para usar abaixo ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nLenTProva := Len( aTipoProva )
				
					If !( cMVACEXSUB $ "23" )	// Substitui a menor nota antes de aplicar o peso
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Para os casos onde existirem notas de provas repetidas o sistema deverá³
						//³avaliar qual tem o maior peso para aplicar a substituição              ³
						//³lembrando que deve ser efetuada a verificacao se esta nota podera ser  |
						//³substituida                                                            |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nFor1 := 1 To nLenTProva
							If !aTipoProva[nFor1,9] .And. aTipoProva[nFor1,6] == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nFor1,7] )
								For nFor2 := nFor1+1 To nLenTProva
									If !aTipoProva[nFor2,9] .And. aTipoProva[nFor2,6] == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nFor2,7] ) .And. ;
										nFor1 <> nFor2 .And. aTipoProva[nFor1,4] == aTipoProva[nFor2,4]
										aTipoProva[nFor1,9] 	:= .T.
										aTipoProva[nFor2,9] 	:= .T.
									EndIf
								Next nFor2
							EndIf
						Next nFor1
					EndIf
				        
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso seja tipo "3-Substitutiva" e seja avaliacao de exame no periodo letivo, efetua regra de ³
					//³ substituicao antes e depois da aplicacao do peso             							     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lExame .And. JAR->JAR_EXAME == "3"
						If !AC290CMA( aAlunos[nA,1], cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina ) 
							lExit := .T.
							Exit
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Inicializa variavel para o calculo da nota que serah substituida ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nNotaCalc := 99999

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe pelo menos uma avaliação com atividades e se a disciplina tem atividades ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JAS->( dbSetOrder(2) )

  						If lPool
							JAS->( dbSeek( xFilial("JAS") + cCurOriPool + cPerOriPool + cHabOriPool + cCodDis ) )
						Else
							JAS->( dbSeek( xFilial("JAS") + cPesqCurso + cPesqPerLet + cPesqHabili + cCodDis ) )
						EndIf	
					
						nPosAtiv := aScan( aTipoProva, { |x| x[8] == "1" } )

						If JAS->JAS_TIPNOT == "3" .And. nPosAtiv # 0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Cria um vetor com as possiveis atividades a serem substituidas ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							JDC->( dbSetOrder(1) )
							JDA->( dbSetOrder(1) )
						
							If lPool
								JDA->( dbSeek( xFilial("JDA") + cCurOriPool + cPerOriPool + cHabOriPool + cTurOriPool + cCodDis ) )
								bChaveJDA := { || JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS ) == xFilial("JDA") + cCurOriPool + cPerOriPool + cHabOriPool + cTurOriPool + cCodDis }
							Else
								JDA->( dbSeek( xFilial("JDA") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis ) )
								bChaveJDA := { || JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS ) == xFilial("JDA") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis }
							EndIf	

							While JDA->( ! EoF() ) .And. Eval( bChaveJDA )
								If lSubTur
									If JDA->JDA_SUBTUR == JC7->JC7_SUBTUR
										JDC->( dbSeek( xFilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + JDA->JDA_CODAVA + JDA->JDA_ATIVID + aAlunos[nA,1] ) )
										If ! (JDC->( Found() ) .And. JDC->JDC_COMPAR == "2" .And. (lConsNCA .And. JDA->JDA_CONSNC == "2") )
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Verifica se a nota da avaliacao de exame substitui a nota da atividade e se existe alguma ocorrencia   ³
											//³ para a avaliacao, disciplina e atividade. Caso exista nao inclui a atividade no vetor de substituicao. ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											JDA->( aAdd( aAtivids, { JDA_CODAVA, JDA_ATIVID, JDA_PESO, lExaSub .and. JDA_EXASUB == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, JDA_CODAVA, JDA_ATIVID ) , 0 , .F. } ) )
										EndIf
									EndIf
								Else
									JDC->( dbSeek( xFilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + JDA->JDA_CODAVA + JDA->JDA_ATIVID + aAlunos[nA,1] ) )
									If ! (JDC->( Found() ) .And. JDC->JDC_COMPAR == "2" .And. (lConsNCA .And. JDA->JDA_CONSNC == "2") )
										JDA->( aAdd( aAtivids, { JDA_CODAVA, JDA_ATIVID, JDA_PESO, lExaSub .and. JDA_EXASUB == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, JDA_CODAVA, JDA_ATIVID ) , 0 , .F. } ) )
									EndIf
								Endif
								JDA->( dbSkip() )
							EndDo
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Inicializa acumuladores das notas e pesos das atividades ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nNotasAtv := 0
							nPesosAtv := 0
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Verifica a nota de qual atividade deve ser substituida ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							nLenAtiv := Len( aAtivids )

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Efetuar a atualização da array com as notas das atividades             ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nFor1 := 1 To nLenAtiv
								If aAtivids[nFor1,4]
									If JDC->( dbSeek( xFilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + aAtivids[nFor1,1] + aAtivids[nFor1,2] + aAlunos[nA,1] ) )
										aAtivids[nFor1,5] := JDC->JDC_NOTA
									EndIf
								EndIf
							Next nFor1
						
							If !( cMVACEXSUB $ "23" )	// Substitui a menor nota antes de aplicar o peso
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Para os casos onde existirem notas de ativ. repetidas o sistema deverá ³
								//³avaliar qual tem o maior peso para aplicar a substituição, para estes  |
								//³casos ja estamos avaliando se esta nota repetida pode ser substituida  ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								For nFor1 := 1 To nLenAtiv
									If aAtivids[nFor1,4]
										If !aAtivids[nFor1,6]
											For nFor2 := nFor1+1 To nLenAtiv
												If aAtivids[nFor2,4] .And. nFor1 <> nFor2 .And. aAtivids[nFor1,5] == aAtivids[nFor2,5]
													aAtivids[nFor1,6] 	:= .T.
													aAtivids[nFor2,6] 	:= .T.
												EndIf
											Next nFor2
										EndIf
									EndIf
								Next nFor1
							EndIf
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica os parametros para efetuar as substituicoes ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nB := 1 To nLenAtiv
								If aAtivids[nB,4]

									If !( cMVACEXSUB $ "23" )	// Substitui a menor nota antes de aplicar o peso
										If aAtivids[nB,5] < nNotaCalc .and. ( aAtivids[nB,5] < nExame .or. GetNewPar("MV_ACEXSS","2") == "1" ) 
											//Verifica se existe repetição desta nota
											If aAtivids[nB,6]
												nMaiorPeso 	:= aAtivids[nB,3]
												nPos  		:= nB
												//Quando encontradas notas repetidas ira procurar dentre elas qual possui o maior peso
												For nFor1 := 1 To nLenAtiv
													If aAtivids[nFor1,6] .And. aAtivids[nFor1,5] == aAtivids[nB,5] .And. aAtivids[nFor1,3] > nMaiorPeso
														nPos  		:= nFor1
														nMaiorPeso 	:= aAtivids[nFor1,3]
													EndIf
												Next nFor1
												cAvaSub    := aAtivids[nPos,1]
												nSubstitui := nPos
												nNotaCalc  := aAtivids[nPos,5]
											Else
												cAvaSub    := aAtivids[nB,1]
												nSubstitui := nB
												nNotaCalc  := aAtivids[nB,5]
											EndIf
										EndIf
									
									ElseIf cMVACEXSUB == "2"	// Substitui a menor nota depois de aplicar o peso
										If aAtivids[nB,5] * aAtivids[nB,3] < nNotaCalc .and. ( ( aAtivids[nB,5] * aAtivids[nB,3] ) < ( nExame * aAtivids[nB,3] ) .or. GetNewPar("MV_ACEXSS","2") == "1" )  
											cAvaSub    := aAtivids[nB,1]
											nSubstitui := nB
											nNotaCalc  := aAtivids[nB,5] * aAtivids[nB,3]
										EndIf

									ElseIf cMVACEXSUB == "3"	// Substitui a menor nota depois de calcular a média final
										JDC->( dbSeek( xFilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + aAtivids[nB,1] + aAtivids[nB,2] + aAlunos[nA,1] ) )
										If aAtivids[nB,1]+aAtivids[nB,2] == aSimul[nSimul]
											cAvaSub    := aAtivids[nB,1]
											nSubstitui := nB
										Endif
									EndIf
								EndIf
							Next nB
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se for necessario substituir alguma nota de avaliacao, recalcula a media da ³
							//³	atividade com a nota substitutiva, e substitui a nota da JBS no aTipoProva  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							JDA->( dbSetOrder(1) )

							If lPool
								JDA->( dbSeek( xFilial("JDA") + cCurOriPool+ cPerOriPool + cHabOriPool + cTurOriPool + cCodDis + cAvaSub ) )
							Else							
								JDA->( dbSeek( xFilial("JDA") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub ) )
							EndIf	
						
							JDB->( dbSetOrder(1) )
							JDB->( dbSeek( xFilial("JDB") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub ) )

							If nSubstitui > 0
								nTotNota := 0
								nTotAval := 0

								For nB := 1 To nLenAtiv
									If aAtivids[nB,1] == cAvaSub
										If lPool
											JDA->( dbSeek( xFilial("JDA") + cCurOriPool+ cPerOriPool + cHabOriPool + cTurOriPool + cCodDis + cAvaSub + aAtivids[nB,2] ) )
                            	        Else
											JDA->( dbSeek( xFilial("JDA") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub + aAtivids[nB,2] ) )
										EndIf
										JDB->( dbSeek( xFilial("JDB") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub + aAtivids[nB,2] ) )
										JDC->( dbSeek( xFilial("JDC") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cCodDis + cAvaSub + aAtivids[nB,2] + aAlunos[nA,1] ) )

										If !lAC760VerAt .or. U_Ac760VerAt(aAtivids[nB,2], @nTotnota, @nTotaval, if( nB == nSubstitui, nExame, JDC->JDC_NOTA ))
											If nB == nSubstitui
												nNotasAtv += ( nExame * aAtivids[nB,3] )
											Else
												nNotasAtv += ( JDC->JDC_NOTA * aAtivids[nB,3] )
											EndIf
											nPesosAtv += aAtivids[nB,3]
										EndIf
									EndIf
								Next nB
							
								nNotaCalc := Iif(ExistBlock("AC760Calcm"), U_AC760Calcm(nNotasAtv, nPesosAtv, @nTotnota, @nTotaval), nNotasAtv / nPesosAtv)
							
								// Arredonda a nova nota da atividade
								If ExistBlock("ACAA760N")
									nNotaCalc := U_ACAA760N( nNotaCalc )
								EndIf
							
								nSubstitui		 := 0
								nB				 := aScan( aTipoProva, { |x| x[7] == cAvaSub } )
								aTipoProva[nB,4] := nNotaCalc
							EndIf

							nExame := 0
							lExame := .F.
						Else
							If !( cMVACEXSUB $ "23" )	// Substitui a nota antes de aplicar o peso
								For nB := 1 To nLenTProva

									// Verifica campo exame igual a Sim (1) e se existe ocorrencia para o aluno na disciplina/avaliacao
									If aTipoProva[nB,6] == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nB,7] )

										// Substitui somente a menor nota quando MV_ACEXSS = "2" ou substitui a menor nota independente de quando o aluno 
										// tirou no exame, quando MV_ACEXSS = "1"										
										If aTipoProva[nB,4] < nNotaCalc .and. ( aTipoProva[nB,4] < nExame .or. GetNewPar("MV_ACEXSS","2") == "1" )
											//Verifica se existe repetição desta nota, neste momento a validação se esta pode ser alterada ja foi efetuada
											If aTipoProva[nB,9]
												nMaiorPeso 	:= aTipoProva[nB,3]
												nPos  		:= nB
												//Quando encontradas notas repetidas ira procurar dentre elas qual possui o maior peso
												For nFor1 := 1 To nLenTProva
													If aTipoProva[nFor1,9] .And. aTipoProva[nFor1,4] == aTipoProva[nB,4] .And. aTipoProva[nFor1,3] > nMaiorPeso
														nPos  		:= nFor1
														nMaiorPeso 	:= aTipoProva[nFor1,3]
													EndIf
												Next nFor1
												nSubstitui := nPos
												nNotaCalc  := aTipoProva[nPos,4]
											Else
												nSubstitui := nB
												nNotaCalc  := aTipoProva[nB,4]
											EndIf
										EndIf
									EndIf
								Next nB
							ElseIf cMVACEXSUB == "2"			// Substitui a menor nota depois de aplicar o peso
								For nB := 1 To nLenTProva
									// Verifica campo exame igual a Sim (1) e se existe ocorrencia para o aluno na disciplina/avaliacao
									If aTipoProva[nB,6] == "1" .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nB,7] )
										If aTipoProva[nB,4] * aTipoProva[nB,3] < nNotaCalc .and. ( ( aTipoProva[nB,4] * aTipoProva[nB,3] ) < ( nExame * aTipoProva[nB,3] ) .or. GetNewPar("MV_ACEXSS","2") == "1" )
											nSubstitui := nB
											nNotaCalc  := aTipoProva[nB,4] * aTipoProva[nB,3]
										EndIf
									EndIf
								Next nB
							ElseIf cMVACEXSUB == "3"	// Substitui a menor nota depois de calcular a média final
								For nB := 1 To nLenTProva
									if Alltrim(aTipoProva[nB,7]) == Alltrim(aSimul[nSimul])  .And. AC290VerOco( aAlunos[nA,1], cPesqCurso, cPesqPerLet, cPesqHabili, cPesqTurma, cCodDis, aTipoProva[nB,7] )
										nSubstitui := nB
										nNotaCalc  := aTipoProva[nB,4] * aTipoProva[nB,3]
									endif
								Next nB
							EndIf
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se nao encontrou nota para substituir, nao considera o apontamento de substitutiva como nota de exame ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If nSubstitui == 0
								lExame := .F.
								nExame := 0
							EndIf
						EndIf
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calcula a Media antes do exame.                                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//JC7->( dbSetOrder(1) )
					//JC7->( dbSeek( xFilial("JC7") + cChavePesq ) )// JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP
					nNota := 0
					For nB := 1 To nLenTProva
						nNota := nNota + (aTipoProva[nB][4] * aTipoProva[nB][3])
					Next nB
					nMediaAnt := nNota / nPeso
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existe Criterio de Arredondamento.                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock("ACAA290A")
						nMediaAnt := U_ACAA290A(nMediaAnt, cCurso, cPerLet, cHabilitacao, .T.) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media, e nao de nota.
					EndIf
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o aluno não precisa do exame³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lPool
						nMediaApr := Posicione("JAR",1,xFilial("JAR") + cCurOriPool + cPerOriPool + cHabOriPool,"JAR_MEDAPR")
						lAprovado := ( AcaSitDis(cCurOriPool,cPerOriPool,cHabOriPool,nMediaAnt,nPercFreq,.T.,nMediaApr,lFaltaCur,cTipoAval)[1] $ '2' )
					Else
						nMediaApr := Posicione("JAR",1,xFilial("JAR") + cPesqCurso + cPesqPerLet + cPesqHabili,"JAR_MEDAPR")
						lAprovado := ( AcaSitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMediaAnt,nPercFreq,.T.,nMediaApr,lFaltaCur,cTipoAval)[1] $ '2' )
					EndIf	

					If	lExame .And. JAR->JAR_EXAME == "1" .And. lAprovado
					
						JBS->( dbSetOrder( 2 ) )
						if JBS->( dbSeek( xFilial("JBS") + aAlunos[nA,1] + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + JC7->JC7_DISCIP + cAvaEx ) )
							RecLock( "JBS", .F. )
							JBS->( dbDelete() )
							JBS->( MsUnlock() )
							// Se apagou o exame, zera a nota de exame para calculo da media.
							nExame := 0
							lExame := .F.
						endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Caso nao exista apontamento para nenhum aluno, exclui o header do apontamento tambem ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JBS->( dbSetOrder( 1 ) )
						if ! JBS->( dbSeek( xFilial("JBS") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + JC7->JC7_DISCIP + cAvaEx ) )
							JBR->( dbSetOrder( 1 ) )
							if JBR->( dbSeek( xFilial("JBR") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + JC7->JC7_DISCIP + cAvaEx ) )
								RecLock( "JBR", .F. )
								JBR->( dbDelete() )
								JBR->( MsUnlock() )
							endif
						endif
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Calcula a Media se o aluno não foi aprovado sem exame.          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					if nSubstitui > 0
						nNota := 0
						For nB := 1 To nLenTProva
							nNota := nNota + ( If( nSubstitui == nB .And. lExame, nExame, aTipoProva[nB][4] ) * aTipoProva[nB][3] )
						Next nB
					endif
						lCalMed := AC290CMA(aAlunos[nA,1], cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina)
       					If lCalMed .OR. (valtype(cTipoAval) == 'C' .and. cTipoAval == '3')
							nMedia := nNota / nPeso
				  	    Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existe Criterio de Arredondamento.                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock("ACAA290A")
						nMedia := U_ACAA290A(nMedia, cCurso, cPerLet, cHabilitacao, .T.) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media, e nao de nota.
					EndIf
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existe a nota do Exame.                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty(nSubstitui) .and. lExame .and. cComparEx <> "2"
						nMedia := (nMedia + nExame) / 2
					EndIf
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existe Criterio de Arredondamento.                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock("ACAA290A")
						nMedia := U_ACAA290A(nMedia, cCurso, cPerLet, cHabilitacao, .T.) // Criterios de arredondamento. Quarto parametro indica que eh arredondamento de media, e nao de nota.
					EndIf
				endif 
				aAdd( aMedSimul, { nMedia, nMediaAnt } )
			Next nSimul	// cMVACEXSUB == "3"
			
				If lExit
				   Exit
				Endif
			// Media anterior sera sempre com a simulacao sem o apontamento do exame
			nMediaAnt := aMedSimul[1,2]
			
			// Ordena o array de simulacoes e pega a maior media final calculada
			aSort( aMedSimul,,, {|x,y| x[1] < y[1] } )
			nMedia    := aMedSimul[len(aMedSimul),1]
			nMedia	  := round( nMedia, tamSX3("JC7_MEDFIM")[2] )			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica qual a media de aprovacao que sera usada.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lExame .And. Empty(nSubstitui) .and. cComparEx <> "2"
				If lPool
					nAprovMedia := Posicione("JAR",1,xFilial("JAR") + cCurOriPool+ cPerOriPool + cHabOriPool,"JAR_MEDEXA")
				Else
					nAprovMedia := Posicione("JAR",1,xFilial("JAR") + cPesqCurso + cPesqPerLet + cPesqHabili,"JAR_MEDEXA")
				EndIf
			Else
				If lPool
					nAprovMedia := Posicione("JAR",1,xFilial("JAR") + cCurOriPool+ cPerOriPool + cHabOriPool,"JAR_MEDAPR")
				Else
					nAprovMedia := Posicione("JAR",1,xFilial("JAR") + cPesqCurso + cPesqPerLet + cPesqHabili,"JAR_MEDAPR")
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe uma disciplina pai.                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAE->( dbSetOrder(1) )
			JAE->( dbSeek(xFilial("JAE") + JC7->JC7_DISCIP) )
			
			If !Empty(JAE->JAE_DISPAI)
				nElemPai := Ascan(aDiscPai, { |x| x[1] + x[2] == JAE->JAE_DISPAI + JC7->JC7_DISCIP } )
				
				If Empty(nElemPai)
					Aadd(aDiscPai, { JAE->JAE_DISPAI, JC7->JC7_DISCIP, 0, 0, 0, 1 } )
					
					nElemPai := Len(aDiscPai)
				EndIf
				
				aDiscPai[nElemPai][DIS_MEDIA] += nMedia
				aDiscPai[nElemPai][DIS_FALTA] += nFaltas
				aDiscPai[nElemPai][DIS_AULAS] += aNroAulas[nElem][NRO_AULAS]
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Define a situacao do aluno.                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lExame
				If lPool
					aSituacao := AcaSitDis(cCurOriPool,cPerOriPool,cHabOriPool,nMedia,nPercFreq,.T.,nAprovMedia,lFaltaCur,cTipoAval)
				Else
					aSituacao := AcaSitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMedia,nPercFreq,.T.,nAprovMedia,lFaltaCur,cTipoAval)				
				EndIf	
				Aadd(aMedias, { JC7->JC7_DISCIP, JAE->JAE_DESC, STR0017, nMedia, 0, aSituacao[2] } )   //"Exame"
			Else
				If lPool
					aSituacao := AcaSitDis(cCurOriPool,cPerOriPool,cHabOriPool,nMedia,nPercFreq,.F.,,lFaltaCur,cTipoAval)
				Else
					aSituacao := AcaSitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMedia,nPercFreq,.F.,,lFaltaCur,cTipoAval)
				EndIf	
				Aadd(aMedias, { JC7->JC7_DISCIP, JAE->JAE_DESC, STR0016, nMedia, nPercFreq, aSituacao[2] } )   //"Normal"
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso Criterio de Avaliacao for por conceito grava media da tabela de equivalencia ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lConceito
				JDF->(dbSetOrder(1))
				JDF->(dbSeek(xFilial("JDF") + cEqvCon))
				While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon .and. ! JDF->(Eof())
					If (nMedia >= JDF->JDF_NOTINI) .and. (nMedia <= JDF->JDF_NOTFIN)
						If !lGrvZero .Or. ( lGrvZero .And. nMedia > 0 )
							nMedia := JDF->JDF_NOTAPO
						EndIf	
						Exit
					EndIf
					JDF->(dbSkip())
				EndDo
			EndIf
    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso o aluno nao tenha todos os apontamentos de notas³
			//³e tenha faltas apontadas verifica a situação do aluno³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if !lTodosApos .and. lTemFalta 
				JAS->( dbSetOrder(2) )
				JAR->( dbsetorder(1) )

				if lPool // verifica configuracoes dos cursos pool
					nFreqMin := If(lFaltaCur, Posicione("JAR",1,xFilial("JAR")+cCurOriPool+cPerOriPool+cHabOriPool, "JAR_FRQMIN"), Posicione("JAS",2,xFilial("JAS")+cCurOriPool+cPerOriPool+cHabOriPool+JC7->JC7_DISCIP, "JAS_FRQMIN"))
				else	 
					nFreqMin := If(lFaltaCur, Posicione("JAR",1,xFilial("JAR")+cPesqCurso+cPesqPerLet+cPesqHabili, "JAR_FRQMIN"), Posicione("JAS",2,xFilial("JAS")+cPesqCurso+cPesqPerLet+cPesqHabili+JC7->JC7_DISCIP, "JAS_FRQMIN"))
				endif	
                
                //zera o array com a situacao
				aSituacao := {}

				if nPercFreq < nFreqMin
					cSituacao := "4" //Reprovado por falta.
				else
					cSituacao := "1" //Cursando
				endif
				aAdd(aSituacao, cSituacao) // alimenta o array com a situacao do aluno para os tratamentos abaixo!
				aAdd(aSituacao, "")
			endif    
			
			// Se a média ou a situação for alterada chama ponto de entrada onde o cliente
			// pode customizar algum tipo de aviso para a secretaria ou para o aluno.
			cSituacao  := If( (cTipoAval == "4" .and. nOpc <> 5) .or. cTipoAval <> "4", aSituacao[1], "1" )
			
			If lAvisa .and. (JC7->JC7_SITUAC <> cSituacao .or. JC7->JC7_MEDFIM <> nMedia)
				ExecBlock( "AC290AVI", .F., .F. ,{JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_SITUAC, cSituacao, JC7->JC7_MEDFIM, nMedia})
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula a media da disciplina.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if nIndexJC7 == 8
				JC7->(dbSetOrder(8))
			else
				JC7->(dbSetOrder(1))
			endif
						
			if !lDiscip  .And. cTipoAval <> "3"
				bChaveDis := {|| JC7->JC7_DISCIP == cDisciplina }
			endif
			
			JC7->(dbSeek(xFilial("JC7")+cChavePesq))
			//JBE->(dbSetOrder(1))
			//JBE->(dbSeek(xFilial("JBE") + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se for Exame e o aluno nao compareceu, entao reprova por nota³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	   
			If alltrim(FunName()) == "ACAA290"

				nPosRA	   		:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NUMRA"  } ) 
				nPosComp		:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_COMPAR" } ) 
				nPosSituacao 	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_SITUAC"} )

				nPosAlu	:= Ascan(aCols, { |x| x[nPosRa] == aAlunos[nA,1] })
			EndIf				
			
			While JC7->( !eof() ) .And. JC7->JC7_FILIAL == xFilial("JC7") .And. &(cChaveComp) .and. Eval(bChaveDis)

				//Busca o SEQ da JC7 a ser considerado para o aluno em questao
				if JC7->JC7_NUMRA+JC7->JC7_DISCIP <> cChaveAnt
					if nIndexJC7 == 1
						cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, JC7->JC7_DISCIP, .F.)
					elseif nIndexJC7 == 8
						cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTTUR, JC7->JC7_OUTHAB, JC7->JC7_DISCIP, .T.)
					endif
					cChaveAnt := JC7->JC7_NUMRA+JC7->JC7_DISCIP
				endif
				
				if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
					JC7->(dbSkip())
					Loop
				endif

				if alltrim(FunName()) == "ACAA290"
					if (nOpc == 3) .AND. (aCols[nPosAlu,nPosSituacao] == '5' .OR. aCols[nPosAlu,nPosSituacao] == '6') ;  
					    .AND. (JC7->JC7_SITUAC == '6' .OR. JC7->JC7_SITUAC == '5')  ;
					    .AND. (aCols[nPosAlu,nPosComp] == '2')
						cSituacao := '3' //Reprovado por nota	
					elseif nOpc == 4 .and. aCols[nPosAlu,nPosComp] == '2' .and. M->JBR_TIPO = '2'
						cSituacao := '3' //Reprovado por nota	 	
					endif
				endif
				
				JBE->(dbSetOrder(1))
				JBE->(dbSeek(xFilial("JBE")+JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+Iif(lSeq,JC7_SEQ, "") )))			
				
				If (JC7->JC7_SITUAC $ "7/8/9/A") .or. !(JBE->JBE_ATIVO $ "1|2|5")   .Or. (!Empty(JC7->JC7_OUTCUR) .AND. nIndexJC7 <> 8 ) // Ignora os dispensados, trancados, cancelados e a cursar
					JC7->(dbSkip())
					Loop
				EndIf

				JC7->(RecLock("JC7", .F.))
			   
				JC7->JC7_SITUAC := cSituacao 
				
				if lTodosApos .AND. JC7->JC7_SITUAC <> "1"  
					JC7->JC7_MEDFIM := nMedia
					JC7->JC7_MEDANT := nMediaAnt
				Else
					JC7->JC7_MEDFIM := 0
					JC7->JC7_MEDANT := 0
				endif
				If lConceito
					JC7->JC7_MEDCON := Iif(cSituacao <> "1",JDF->JDF_CONCEI,Space(TamSx3("JC7_MEDCON")[1]) )
				EndIf
				JC7->(MsUnLock())
				
				JC7->(dbSkip())
			EndDo
			
			/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se reprovacao de falta for por Curso e o aluno reprovou,³
			//³atualiza as demais disciplinas.                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If lFaltaCur .And. cSituacao == "4"
				JC7->(dbSeek(xFilial("JC7")+cChvFtPsq))
				//JBE->(dbSetOrder(1))
				//JBE->(dbSeek(xFilial("JBE") + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA))

				While JC7->( !eof() ) .And. JC7->JC7_FILIAL == xFilial("JC7") .And. &(cChvFtCmp)
					
					//Busca o SEQ da JC7 a ser considerado para o aluno em questao
					if JC7->JC7_NUMRA+JC7->JC7_DISCIP <> cChaveAnt
						if nIndexJC7 == 1
							cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, JC7->JC7_DISCIP, .F.)
						elseif nIndexJC7 == 8
							cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTTUR, JC7->JC7_OUTHAB, JC7->JC7_DISCIP, .T.)
						endif
						cChaveAnt := JC7->JC7_NUMRA+JC7->JC7_DISCIP
					endif
					
					if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
						JC7->(dbSkip())
						Loop
					endif
					
					JBE->(dbSetOrder(1))
					JBE->(dbSeek(xFilial("JBE")+JC7->(JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+Iif(lSeq,JC7_SEQ, "") )))			
					If AC290CMA( aAlunos[nA,1], cCurso, cPerLet, cHabilitacao, cTurma, JC7->JC7_DISCIP )
						If JC7->JC7_SITUAC $ "7/8/9/A"  .Or. Eval(bChaveDis) .or. !(JBE->JBE_ATIVO $ "1|2|5") // Ignora os dispensados, trancados, cancelados e a cursar
							JC7->(dbSkip())
							Loop
						EndIf
						JC7->(RecLock("JC7", .F.))
						JC7->JC7_SITUAC := cSituacao
						JC7->(MsUnLock())
					Endif
					JC7->(dbSkip())
				EndDo
			Endif						
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para alteracoes na Media.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("AC290MED")
			U_AC290Med(aAlunos[nA][1], cCurso, cPerLet, cHabilitacao, cTurma, aAlunos[nA][2] <> "1", cTipoAval, cDisciplina)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava a situacao da disciplina PAI.                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aDiscPai)
			Asort(aDiscPai,,, { |x,y| x[1] + x[2] < y[1] + y[2] } )
			
			cDiscPai := aDiscPai[1][DIS_PAI]
			nMedia   := 0
			nFaltas  := 0
			nNoAulas := 0
			nNroDisc := 0
			
			For nInd := 1 To Len(aDiscPai)
				If cDiscPai != aDiscPai[nInd][DIS_PAI]
					
					JC7->(dbSetOrder(nIndexJC7))
					IF JC7->(dbSeek( xFilial("JC7") + aAlunos[nA][1] + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cDiscPai ))
						
						nMediaPai := Iif(nNroDisc==0,0,nMedia / nNroDisc)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Caso Criterio de Avaliacao for por conceito grava media da tabela de equivalencia ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lConceito
							JDF->(dbSetOrder(1))
							JDF->(dbSeek(xFilial("JDF") + cEqvCon))
							While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon .and. ! JDF->(Eof())
								If (nMediaPai >= JDF->JDF_NOTINI) .and. (nMediaPai <= JDF->JDF_NOTFIN)
									nMediaPai := JDF->JDF_NOTAPO
									Exit
								EndIf
								JDF->(dbSkip())
							Enddo
						EndIf
						
						If ! lFaltaCur
							nPercFreq := Iif(nNoAulas==0,0,(nFaltas / nNoAulas)*100)
						EndIf
						
						if lTodosApos
							If lPool
								aSituacao := AcaSitDis(cCurOriPool,cPerOriPool,cHabOriPool,nMediaPai,nPercFreq,cTipoAval == "2",nAprovMedia,lFaltaCur, cTipoAval)
							Else
								aSituacao := AcaSitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMediaPai,nPercFreq,cTipoAval == "2",nAprovMedia,lFaltaCur, cTipoAval)
							EndIf
						elseif !lTodosApos .and. lTemFalta
		   					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Caso o aluno nao tenha todos os apontamentos de notas³
							//³e tenha faltas apontadas verifica a situação do aluno³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							JAS->( dbSetOrder(2) )
							JAR->( dbsetorder(1) )

							if lPool // verifica configuracoes dos cursos pool
								nFreqMin := If(lFaltaCur, Posicione("JAR",1,xFilial("JAR")+cCurOriPool+cPerOriPool+cHabOriPool, "JAR_FRQMIN"), Posicione("JAS",2,xFilial("JAS")+cCurOriPool+cPerOriPool+cHabOriPool+JC7->JC7_DISCIP, "JAS_FRQMIN"))
							else	 
								nFreqMin := If(lFaltaCur, Posicione("JAR",1,xFilial("JAR")+cPesqCurso+cPesqPerLet+cPesqHabili, "JAR_FRQMIN"), Posicione("JAS",2,xFilial("JAS")+cPesqCurso+cPesqPerLet+cPesqHabili+JC7->JC7_DISCIP, "JAS_FRQMIN"))
							endif	
                
			                //zera o array com a situacao
							aSituacao := {}

							if nPercFreq < nFreqMin
								cSituacao := "4" //Reprovado por falta.
							else
								cSituacao := "1" //Cursando
							endif
							aAdd(aSituacao, cSituacao) // alimenta o array com a situacao do aluno para os tratamentos abaixo!
							aAdd(aSituacao, "")
						endif    

						cSituacao  := If( (cTipoAval == "4" .and. nOpc <> 5) .or. cTipoAval <> "4", aSituacao[1], "1" )
						
						If lAvisa .and. (JC7->JC7_SITUAC <> cSituacao .or. JC7->JC7_MEDFIM <> nMediaPai)
							ExecBlock( "AC290AVI", .F., .F. ,{JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_SITUAC, cSituacao, JC7->JC7_MEDFIM, nMediaPai})
						EndIf

						JC7->(RecLock("JC7", .F.))
						JC7->JC7_SITUAC := cSituacao
						if lTodosApos .AND.	JC7->JC7_SITUAC <> "1" 
							JC7->JC7_MEDFIM := nMediaPai  
						Else
							JC7->JC7_MEDFIM := 0
						endif
						If lConceito
							JC7->JC7_MEDCON := Iif(cSituacao <> "1",JDF->JDF_CONCEI,Space(TamSx3("JC7_MEDCON")[1]) )
						EndIf
						JC7->(MsUnLock())
						
					EndIf
					
					cDiscPai := aDiscPai[nInd,DIS_PAI]
					nMedia   := 0
					nFaltas  := 0
					nNoAulas := 0
					nNroDisc := 0
				EndIf
				
				nMedia  += aDiscPai[nInd,DIS_MEDIA]
				nNroDisc++
				nFaltas += aDiscPai[nInd,DIS_FALTA]
				nNoAulas+= aDiscPai[nInd,DIS_AULAS]
			Next
			
			JC7->(dbSetOrder(nIndexJC7))
			IF JC7->(dbSeek( xFilial("JC7") + aAlunos[nA][1] + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cDiscPai ))
				
				nMediaPai := Iif(nNroDisc==0,0,nMedia / nNroDisc)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso Criterio de Avaliacao for por conceito grava media da tabela de equivalencia ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lConceito
					JDF->(dbSetOrder(1))
					JDF->(dbSeek(xFilial("JDF") + cEqvCon))
					
					While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon .and. ! JDF->(Eof())
						If (nMediaPai >= JDF->JDF_NOTINI) .and. (nMediaPai <= JDF->JDF_NOTFIN)
							nMediaPai := JDF->JDF_NOTAPO
							Exit
						EndIf
						JDF->(dbSkip())
					Enddo
				EndIf
				
				If ! lFaltaCur
					nPercFreq := Iif(nNoAulas==0,0,(nFaltas / nNoAulas)*100)
				EndIf
				
				if lTodosAPos
					If lPool
						aSituacao := AcaSitDis(cCurOriPool,cPerOriPool,cHabOriPool,nMediaPai,nPercFreq,cTipoAval == "2",nAprovMedia,lFaltaCur,cTipoAval)
					Else
						aSituacao := AcaSitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMediaPai,nPercFreq,cTipoAval == "2",nAprovMedia,lFaltaCur,cTipoAval)
					EndIf
				elseif !lTodosApos .and. lTemFalta
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso o aluno nao tenha todos os apontamentos de notas³
					//³e tenha faltas apontadas verifica a situação do aluno³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JAS->( dbSetOrder(2) )
					JAR->( dbsetorder(1) )
	
					if lPool // verifica configuracoes dos cursos pool
						nFreqMin := If(lFaltaCur, Posicione("JAR",1,xFilial("JAR")+cCurOriPool+cPerOriPool+cHabOriPool, "JAR_FRQMIN"), Posicione("JAS",2,xFilial("JAS")+cCurOriPool+cPerOriPool+cHabOriPool+JC7->JC7_DISCIP, "JAS_FRQMIN"))
					else	 
						nFreqMin := If(lFaltaCur, Posicione("JAR",1,xFilial("JAR")+cPesqCurso+cPesqPerLet+cPesqHabili, "JAR_FRQMIN"), Posicione("JAS",2,xFilial("JAS")+cPesqCurso+cPesqPerLet+cPesqHabili+JC7->JC7_DISCIP, "JAS_FRQMIN"))
					endif	
                
               		aSituacao := {} //zera o array com a situacao

					if nPercFreq < nFreqMin
						cSituacao := "4" //Reprovado por falta.
					else
						cSituacao := "1" //Cursando
					endif
					aAdd(aSituacao, cSituacao) // alimenta o array com a situacao do aluno para os tratamentos abaixo!
					aAdd(aSituacao, "")
				endif    	

				cSituacao := If( (cTipoAval == "4" .and. nOpc <> 5) .or. cTipoAval <> "4", aSituacao[1], "1" )
				
				If lAvisa .and. (JC7->JC7_SITUAC <> cSituacao .or. JC7->JC7_MEDFIM <> nMediaPai)
					ExecBlock( "AC290AVI", .F., .F. ,{JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_SITUAC, cSituacao, JC7->JC7_MEDFIM, nMediaPai})
				EndIf

				JC7->(RecLock("JC7", .F.))
				JC7->JC7_SITUAC := cSituacao
				if lTodosApos .AND. JC7->JC7_SITUAC <> "1"
					JC7->JC7_MEDFIM := nMediaPai   
				Else
					JC7->JC7_MEDFIM :=0
				endif
				If lConceito
					JC7->JC7_MEDCON := Iif(cSituacao <> "1",JDF->JDF_CONCEI,Space(TamSx3("JC7_MEDCON")[1]) )
				EndIf
				JC7->(MsUnLock())
				
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aluno ultrapassou o numero maximo de exames.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( JAR->JAR_MAXDIS )
			JC7->(dbSetOrder(nIndexJC7))
			JC7->(dbSeek( xFilial("JC7") + aAlunos[nA][1] + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma ))
			cCurso       := JC7->JC7_CODCUR
			cPerLet      := JC7->JC7_PERLET
			cHabilitacao := JC7->JC7_HABILI
			cTurma       := JC7->JC7_TURMA
			cQuery := "select count( distinct JC7_DISCIP) TOTEXAME "
			cQuery += "  from " + RetSQLName("JC7") + " JC7 "
			cQuery += " Where JC7_FILIAL = '" + xFilial("JC7") +"' "
			cQuery += "   and JC7_NUMRA  = '" + aAlunos[nA][1] + "' "
			cQuery += "   and JC7_CODCUR = '" + cCurso + "' "
			cQuery += "   and JC7_PERLET = '" + cPerLet + "' "
			cQuery += "   and JC7_HABILI = '" + cHabilitacao + "' "
			cQuery += "   and JC7_TURMA  = '" + cTurma + "' "
			cQuery += "   and JC7_SITUAC in ('5','6') "
			cQuery += "   and D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMPEXAME", .F., .T.)
			nQtdExames := TMPEXAME->TOTEXAME
			
			TMPEXAME->( dbCloseArea() )
			dbSelectArea("JA2")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a situacao das disciplinas, caso o aluno tenha ul- ³
			//³ trapassado o numero maximo de disciplinas em exame.         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nQtdExames > JAR->JAR_MAXDIS
				JC7->( dbSetOrder(1) )
				JC7->( dbSeek( xFilial("JC7") + aAlunos[nA][1] + cCurso + cPerLet + cHabilitacao + cTurma) )
				
				While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial("JC7")+aAlunos[nA,1]+cCurso+cPerLet+cHabilitacao+cTurma )
					
					//Busca o SEQ da JC7 a ser considerado para o aluno em questao
					if JC7->JC7_NUMRA+JC7->JC7_DISCIP <> cChaveAnt
						cSeq := ACSeqJC7(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, JC7->JC7_DISCIP, .F.)
						cChaveAnt := JC7->JC7_NUMRA+JC7->JC7_DISCIP
					endif
					
					if lSeq .and. alltrim(JC7->JC7_SEQ) <> alltrim(cSeq)
						JC7->(dbSkip())
						Loop
					endif
					
					If JC7->JC7_SITUAC $ "7/8/9/A"   // Ignora os dispensados, trancados, cancelados e a cursar
						JC7->(dbSkip())
						Loop
					EndIf
					
					If lAvisa .and. JC7->JC7_SITUAC <> "5"
						ExecBlock( "AC290AVI", .F., .F. ,{JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_SITUAC, "5", JC7->JC7_MEDFIM, JC7->JC7_MEDFIM })
					EndIf
					
					cTmpDis := JC7->JC7_DISCIP
					While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+aAlunos[nA,1]+cCurso+cPerLet+cHabilitacao+cTurma+cTmpDis )
						If JC7->JC7_SITUAC $ "7/8/9/A"   // Ignora os dispensados, trancados, cancelados e a cursar
							JC7->(dbSkip())
							Loop
						EndIf
						JC7->(RecLock("JC7", .F.))
						JC7->JC7_SITUAC := "5"
						JC7->(MsUnLock())
						JC7->(dbSkip())
					End
				End
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula media para componentes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if TCCanOpen( RetSqlName('JI6') ) // verificar se a tabela existe no banco [-componentes curriculares-]
			ACMedPai( aAlunos[nA][1], cCurso, cPerLet, cHabilitacao, cTurma, "", "", "", "" )
		endif
		
	Next nA
endif

RestArea(aAreaAnt)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A290FilJC7 ³ Autor ³ Marcos Cesar       ³ Data ³ 17/12/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o numero de disciplinas em exame do aluno.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := A290FilJC7(ExpC1,ExpC2,ExpC3,ExpC4,ExpA1)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                      ³±±
±±³          ³ ExpC2 : Codigo do Curso Vigente                           ³±±
±±³          ³ ExpC3 : Periodo Letivo                                    ³±±
±±³          ³ ExpC4 : Habilitacao                                       ³±±
±±³          ³ ExpC5 : Turma                                             ³±±
±±³          ³ ExpA1 : Array p/ armazenar as disciplinas em exame        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : Registro valido (.T.) ou nao (.F.)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa290                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A290FilJC7(cNumRA, cCurso, cPerLet, cHabilitacao, cTurma, aDiscExame)

Local lRet  := .F.

If JC7->JC7_NUMRA == cNumRA   .And.;
	JC7->JC7_CODCUR == cCurso  .And.;
	JC7->JC7_PERLET == cPerLet .And.;
	JC7->JC7_HABILI == cHabilitacao .And.;
	JC7->JC7_TURMA == cTurma   .And.;
	JC7->JC7_SITUAC $ "56"     .And.;
	Empty(Ascan(aDiscExame, JC7->JC7_DISCIP))
	Aadd(aDiscExame, JC7->JC7_DISCIP)
	
	lRet := .T.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AcaNumAula³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 08/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Calcula o numero de aulas da disciplina.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AcaNumAula( ExpA1, ExpC1 )                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - array com as disciplinas e seu numero de aulas     ³±±
±±³          ³         [1] - codigo da disciplina                         ³±±
±±³          ³         [2] - codigo do professor                          ³±±
±±³          ³         [3] - serie do curso                               ³±±
±±³          ³         [4] - numero de aulas da disciplina                ³±±
±±³          ³ ExpC1 - codigo do feriado na tabela F9 - Calendario        ³±±
±±³          ³ ExpC2 - codigo do curso                                    ³±±
±±³          ³ ExpC3 - codigo do periodo letivo                           ³±±
±±³          ³ ExpC4 - codigo da habilitacao                              ³±±
±±³          ³ ExpC5 - codigo do turma                                    ³±±
±±³          ³ ExpC6 - codigo do disciplina                               ³±±
±±³          ³ ExpC7 - codigo do professor                                ³±±
±±³          ³ ExpL7 - Apura nro. de aulas por disciplina ou curso        ³±±
±±³          ³ ExpC8 - RA do aluno para conferir matricula na JC7         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaNumAula(aNroAulas,cFeriado,cPesqCurso,cPesqPerLet,cPesqHabili,cPesqTurma,cPesqDiscip,cPesqProf,lDiscip,cPesqRA,dDataInicio,dDataFim)
Local nNAulas 		:= 0   	// Numero de aulas
Local dData1
Local dData2
Local nCarga
Local cGrade 		:= "1" // Variável que guarda o tipo da grade (1=Semanal; 2=Diária)
local lSubTurma 	:= JD2->( FieldPos( "JD2_SUBTUR" ) ) > 0
local cSubTur       := ""
Local aAulas 		:={}            
Local lAcnumau		// Variável para indicar se o parâmetro MV_ACNUMAU está sendo utilizado
Local aArea         := GetArea()

cPesqCurso  := Iif(cPesqCurso  	== Nil, JC7->JC7_CODCUR, cPesqCurso)
cPesqPerLet := Iif(cPesqPerLet 	== Nil, JC7->JC7_PERLET, cPesqPerLet)
cPesqHabili := Iif(cPesqHabili 	== Nil, JC7->JC7_HABILI, cPesqHabili)
cPesqTurma  := Iif(cPesqTurma  	== Nil, JC7->JC7_TURMA , cPesqTurma)
cPesqDiscip := Iif(cPesqDiscip 	== Nil, JC7->JC7_DISCIP, cPesqDiscip)
cPesqRA     := Iif(cPesqRA		== Nil, JC7->JC7_NUMRA , cPesqRA)
cPesqProf	:= Iif(cPesqProf	== Nil, JC7->JC7_CODPRF, cPesqProf)
lDiscip		:= Iif(lDiscip 		== Nil, .T., lDiscip)
cSubTur     := Iif(lSubTurma .and. cSubTur == Nil, JC7->JC7_SUBTUR, "")

if JAF->( FieldPos( "JAF_TIPGRD") ) > 0
	dbSelectArea("JAH")
	JAH->( dbSelectArea(1) )
	JAH->( dbSeek(xFilial("JAH")+cPesqCurso) )
	cGrade := Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO, "JAF_TIPGRD")
endif

dbSelectArea("JBL")
dbSetOrder(1)    // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_MATPRF+JBL_DIASEM+JBL_CODHOR

dbSelectArea("JBV") // Feriado Academico
dbSetOrder(1)       // Codigo

dbSelectArea("JAR")
dbSetOrder(1)    // JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI

If dbSeek( xFilial("JAR") + cPesqCurso + cPesqPerLet + cPesqHabili)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define se o cálculo do número de aulas do aluno será pela ³
	//³Carga Horária ou pela Grade de Aula.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	if	(existblock("AC290FRQ"))
		nNAulas := Execblock("AC290FRQ", .F. , .F., {cPesqCurso,cPesqPerLet,cPesqHabili,cPesqTurma,cPesqDiscip} )
		Aadd( aNroAulas, { cPesqDiscip, cPesqProf, cPesqPerLet, nNAulas, cPesqHabili } )
		
	elseif GetMV( "MV_ACNUMAU" ) == 1
		
		if lDiscip
			
			JAS->( dbSetOrder(2) )	// JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_CODDIS
			JAS->( dbSeek( xFilial("JAS") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqDiscip ) )
			
			nCarga := JAS->JAS_CARGA
			
		else
			
			nCarga := JAR->JAR_CARGA
			
		endif
		
		Aadd( aNroAulas, { cPesqDiscip, cPesqProf, cPesqPerLet, nCarga, cPesqHabili } )
		
	else
		
		if lDiscip
			
			JBL->( dbSeek( xFilial("JBL") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqTurma + cPesqDiscip))
			
			if !Empty( JBL->JBL_DATA1 )
				dData1	:= JBL->JBL_DATA1
				dData2	:= JBL->JBL_DATA2
			else
				dData1	:= JAR->JAR_DATA1
				dData2	:= JAR->JAR_DATA2
			endif
		else
			dData1	:= JAR->JAR_DATA1
			dData2	:= JAR->JAR_DATA2
		endif
		
		If !Empty(dDataInicio) .And. !Empty(dDataFim)
			dData1 := dDataInicio
			dData2 := dDataFim
		EndIf
		
		aAulas := ACAulas( cPesqCurso, cPesqPerLet, cPesqTurma, cPesqHabili, cPesqDiscip, dData1, dData2, iif(lSubTurma, cSubTur, "")        , cPesqProf, cGrade, .T.)
		aEval( aAulas, {|x| nNAulas += x[3] } )

		Aadd( aNroAulas, { cPesqDiscip, cPesqProf, cPesqPerLet, nNAulas, cPesqHabili } )
		
	endif
	
EndIf

RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AcaSitDis³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 18/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica a situacao da disciplina.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := AcaSitDis(ExpC1,ExpC2,ExpC3,ExpN1,ExpN2,ExpL1,    ³±±
±±³          ³          ExpN3,ExpL2,ExpC4,ExpL3)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC2 : Periodo Letivo                                     ³±±
±±³          ³ ExpC3 : Habilitacao                                        ³±±
±±³          ³ ExpN1 : Media final do aluno na disciplina                 ³±±
±±³          ³ ExpN2 : Percentual de frequencia do aluno na disciplina    ³±±
±±³          ³ ExpL1 : Tipo de Avaliacao Exame (.T.) ou nao (.F.)         ³±±
±±³          ³ ExpN3 : Media necessaria para aprovacao no Exame           ³±±
±±³          ³ ExpL2 : Apuracao de faltas por curso (.T.) ou apuracao de  ³±±
±±³          ³         faltas por disciplina (.F.).                       ³±±
±±³          ³ ExpC4 : Tipo da Avaliacao (Integrada, Normal, Exame, etc.) ³±±
±±³          ³ ExpL3 : Reprova por acumulo de exames (.T.) ou nao (.F.)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 := Array com a situacao da disciplina.               ³±±
±±³          ³          [1] - Codigo da situacao                          ³±±
±±³          ³          [2] - Descricao da situacao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaSitDis(cPesqCurso,cPesqPerLet,cPesqHabili,nMedia,nPercFreq,lExame,nAprovExame,lFaltaCur,cTipoAval,lReprExame)

Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local cSituacao := ""
Local cDescSit  := ""
Local nFreqMin  := 0

Default cPesqCurso  := JC7->JC7_CODCUR
Default cPesqPerLet := JC7->JC7_PERLET
Default cPesqHabili := JC7->JC7_HABILI
Default lExame      := .F.
Default lFaltaCur   := .F.
Default lReprExame  := .F.
Default nAprovExame := JAR->JAR_MEDEXA

JAS->( dbSetOrder(2) )
JAS->( dbSeek( xFilial("JAS") + cPesqCurso + cPesqPerLet + cPesqHabili + JC7->JC7_DISCIP ) )

nFreqMin := If( lFaltaCur, JAR->JAR_FRQMIN, JAS->JAS_FRQMIN )

If !lExame // Avaliacao normal
	
	// posicionar jar
	JAR->( dbsetorder(1) )
	JAR->( dbseek(xFilial("JAR")+cPesqCurso+cPesqPerLet+cPesqHabili) )
	
	if nPercFreq < nFreqMin
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Reprovado por falta.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSituacao := "4"
		
	elseif nMedia >= JAR->JAR_MEDAPR
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aprovado por nota e frequencia.                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSituacao := "2"
	
	elseif JAR->JAR_EXAME == "1" .and. cTipoAval <> "4" .and. nMedia >= JAR->JAR_NOTMIN
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Em exame.                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSituacao := "6"
		
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Reprovado por nota.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSituacao := "3"
		
	endif
Else  // Avaliacao de exame
	If nPercFreq < nFreqMin
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Reprovado por falta.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSituacao := "4"
		
	ElseIf nMedia >= nAprovExame
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aprovado por nota no exame.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSituacao := "2"
		
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Reprovado por nota no exame.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSituacao := "5"
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem a descricao da situacao da disciplina.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDescSit := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cSituacao} )][3] ))

Return { cSituacao, cDescSit }

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A290VerSit     ³ Autor ³ Marcos Cesar    ³ Data ³ 02/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a situacao do aluno para permitir que se informe a³±±
±±³          ³ a nota.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A290VerSit(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : 1 = Indica se deve verificar se e alteracao ou nao.³±±
±±³          ³         2 = Verifica se a avaliacao permite 2. chamada.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A290VerSit(nTipo)

Local aAreaAnt     := GetArea()
Local cTemChamada  := ""
Local lRet         := .T.
Local nPosSituacao := Ascan(aHeader, { |x| x[2] == "JBS_SITUAC" })

If "JBS_NOTA" $ ReadVar()
	
	If Posicione("JAR",1,xFilial("JAR")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI,"JAR_CRIAVA") == "2"
		lRet := .f.
	EndIf
	
EndIf

If lRet
	
	nTipo := Iif(ValType(nTipo) == Nil, 0, nTipo)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite informar os dados de alunos trancados ou dispensados. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCols[n][nPosSituacao] $ "7/8"
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite informar o dado caso a opcao escolhida nao tenha sido ³
	//³ Alterar.                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. nTipo == 1 .And. !Altera
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite informar a Data da prova de 2. chamada caso a Avalia- ³
	//³ cao nao permita.                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. nTipo == 2
		cTemChamada := Posicione("JBQ",3,xFilial() + M->JBR_CODCUR + M->JBR_PERLET + M->JBR_HABILI + M->JBR_CODAVA,"JBQ_CHAMAD")
		
		lRet := Iif(cTemChamada == "2", .F., lRet)
	EndIf
	
EndIf
RestArea(aAreaAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebNotGRV   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava arquivo Temporario de Notas e gera matriz para enviar ³±±
±±³          ³ e-mail ao professor e efetiva confirmacao do lote com chama-³±±
±±³          ³ da funcao do academico para gravacao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cConf 1-inclusao 2-alteracao 3-confirmacao                  ³±±
±±³          ³       4-reinvio  5- job de gravacao                         ³±±
±±³          ³ cMatProf - Matricola do professor                           ³±±
±±³          ³ cCurso   - Codigo do Curso                                  ³±±
±±³          ³ cPeriodo - Codigo do Periodo do Curso                       ³±±
±±³          ³ cTurma   - Turma do Curso                                   ³±±
±±³          ³ cDisp    - Diciplina do Curso                               ³±±
±±³          ³ Informacaoe para montagem do aGrava                         ³±±
±±³          ³       aDados:=[n][1] NUMERO DO REGISTRO ALUNO               ³±±
±±³          ³       aDados:=[n][2] CODIGO DO AVALIACAO                    ³±±
±±³          ³       aDados:=[n][3] NOTA DA AVALIACAO}                     ³±±
±±³          ³ lConf    - Para cConf tipo 3 (confirmacao), indica se deve  ³±±
±±³          ³            gravar a confirmacao (.T.) ou apenas retotnar o  ³±±
±±³          ³            status do lote (.F.).                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³aReturn[n,1 ]  Status da Operecao                            ³±±
±±³          ³                   1A - Gravacao do Registro Ok              ³±±
±±³          ³                   2A - Gravacao da Alteracao   Ok           ³±±
±±³          ³                   3A - Confirmacao do Registro Ok           ³±±
±±³          ³                   3B - Lote ja confirmado                   ³±±
±±³          ³                   3C - Lote nao localizado                  ³±±
±±³          ³aReturn[n,2 ]  NUMERO DO LOTE                                ³±±
±±³          ³aReturn[n,3 ]  MATRICOA DO PROFESSOR                         ³±±
±±³          ³aReturn[n,4 ]  NUMERO DO REGISTRO ALUNO                      ³±±
±±³          ³aReturn[n,5 ]  CODIGO DO CURSO                               ³±±
±±³          ³aReturn[n,6 ]  CODIGO DO PERIODO                             ³±±
±±³          ³aReturn[n,7 ]  CODIGO DA TURMA                               ³±±
±±³          ³aReturn[n,8 ]  CODIGO DA DICIPLIA                            ³±±
±±³          ³aReturn[n,9 ]  CODIGO DA AVALIACAO                           ³±±
±±³          ³aReturn[n,10]  NOTA DA AVALIACAO                             ³±±
±±³          ³aReturn[n,11]  DATA DA DIGITACAO                             ³±±
±±³          ³aReturn[n,12]  DATA DA CONFIRMACAO                           ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Luis Ricardo Cinalli - 28/06/2006 						   ³±±
±±³          ³ 		Inclusao da SubTurma no aReturn para apontamento de    ³±±
±±³          ³ 		de notas com subturmas pelo portal do professor - web. ³±±
±±³          ³-------------------------------------------------------------³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WebNotaGRV(cConf,Lote,cMatProf,aDados,cTexto,lWeb,lConf, dDataSub, lLocal)

Local   aReturn    := {}
Local   cLOTE      := ""
Local   cChave     := ""
Local   G          := 0
Local   cDCurso    := ""
Local   cDiciplina := ""
Local   cHabili    := ""
Local   cTipo      := ""
Local   cAnoLet    := ""
Local   lInclui    := .T.
Local   lGrava     := .T.
Local   cNota      := ""
Local   cCompar    := ""
Local 	cDescrAti  := ""
Local	cCodAti    := ""
Local	nSaveSX8   := GetSX8Len()
Local   nTMOTALT := TamSx3("JCX_MOTALT")[1]
Local   nTCODCUR := TamSx3("JDA_CODCUR")[1]
Local   nTPERLET := TamSx3("JDA_PERLET")[1]
Local   nTTURMA  := TamSx3("JDA_TURMA" )[1]
Local   nTCODDIS := TamSx3("JDA_CODDIS")[1]
Local   nTCODAVA := TamSx3("JDA_CODAVA")[1]
Local   nTCODATI := TamSx3("JDA_ATIVID")[1]
Local   nTCODHAB := TamSx3("JDA_HABILI")[1]
Local  lSubTurma := JCX->( FieldPos( 'JCX_SUBTUR' ) ) > 0
Local  lConceito := .F.
Local  lGrvZero  := GetNewPar( "MV_ACAPTZR", .T. )
Local  cTipNota  := ""
Default lWeb	 	:= .F.
Default lConf		:= .T.
Default dDataSub    := SPACE(8)
Default lLocal      := .F. // o apontamento foi feito POR LOCAL

dbSelectArea("JCX")

If lWeb
	If cConf == "1" .or. cConf == "2" .or. cConf == "S" // Inclusao .or. Alteracao .or. substitutiva
		//		begin transaction
		
		cLote   := GetSxeNum( "JCX", "JCX_LOTE" ) // NUMERO DO LOTE
		JCX->( dbSetOrder(2) )	//JCX_FILIAL+JCX_LOTE
		while JCX->( dbSeek( xFilial("JCX")+cLote ) )
			While (GetSX8Len() > nSaveSX8)
				ConfirmSX8()
			End
			cLote := GetSxeNum( "JCX", "JCX_LOTE" ) // NUMERO DO LOTE
		end
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
		
		lInclui :=.T.
		For G := 1 to Len(aDados)
			If lInclui
				dbSelectArea("JCY")
				dbSetOrder(1)
				JCY->(RecLock("JCY",.T.))
				JCY->JCY_FILIAL := xFilial("JCY")
				JCY->JCY_LOTE   := " "
				JCY->JCY_MATPRF := cMatProf
				JCY->JCY_LOTE   := cLote
				if ! lLocal
					JCY->JCY_CODCUR := aDados[G][5]
					JCY->JCY_PERLET := aDados[G][6]
					JCY->JCY_TURMA  := aDados[G][7]
					JCY->JCY_HABILI := aDados[G][10]
				else
					JCY->JCY_CODCUR := ""
					JCY->JCY_PERLET := ""
					JCY->JCY_TURMA  := ""
					JCY->JCY_HABILI := ""
				endif
				JCY->JCY_CODDIS := aDados[G][8]
				JCY->JCY_DATA	:= date()
				JCY->JCY_HORA	:= Substr(Time(),1,5)
				
				// caso nao envia email para o professor, confirmar direto o apontamento
				if HttpSession->lSendMail <> nil .and. !HttpSession->lSendMail
					JCY->JCY_CONF  := "1"
				endif
				
				JCY->(MSunlock())
				lInclui := .F.
			EndIf
			cAnoLet   :=Posicione("JBE",2,xFilial("JBE")+aDados[G][5]+aDados[G][6]+aDados[G][10]+aDados[G][7],"JBE_ANOLET")
			cDCurso   :=Posicione("JAH",1,xFilial("JAH")+aDados[G][5],"JAH_DESC")
			cDiciplina:=Posicione("JAE",1,xFilial("JAE")+aDados[G][8],"JAE_DESC")
			cHabili   :=aDados[G][10]
			cDCurso   :=Alltrim(cDCurso)
			cDiciplina:=Alltrim(cDiciplina)
			cTipNota  := Posicione("JAS",2,xFilial("JAS") + aDados[G][5] + aDados[G][6] + aDados[G][10] + aDados[G][8],"JAS_TIPNOT")
			
			dbSelectArea("JCX")
			dbSetOrder(1)  // PROFESSOR+ALUNO+CURSO+PERIODO+TURMA+DICIPLINA+AVALIACAO
			If (cTipNota == "1" .And. lGrvZero) .or. (aDados[G][3] <> "-" .and. !Empty(aDados[G][3]))
				If cConf == "1"
					cStatus := "1A"
				ElseIF cConf == "2"
					cStatus := "2A"
				ElseIF cConf == "S"
					cStatus := "SB"
				EndIf
				cChave:=aDados[G][5]+aDados[G][6]+aDados[G][10]+aDados[G][2]
				cNome   :=Posicione( "JA2",1,xFilial("JA2")+aDados[G][1],"JA2_NOME")
				cAval   :=Posicione( "JBQ",3,xFilial("JBQ")+cChave,"JBQ_DESC")
				If cConf == "2" .and. Empty(cTexto)
					lGrava := .F.
				Else
					lGrava := .T.
				EndIf
				If lGrava
					lConceito := AcaIsConce(aDados[G][5], aDados[G][6], aDados[G][10])
					If lConceito
						cCompar:= Iif(Alltrim(aDados[G][3])=="*" ,"2","1")
						if cCompar == "2" //Nao compareceu
							cNota := Ac290Con(aDados[G][5], aDados[G][6], aDados[G][10], cCompar, lWeb)
					Else
							cNota := aDados[G][3]						
						endif
					Else
						cNota  := Iif(Alltrim(aDados[G][3])== "*"," ",aDados[G][3])	
						cCompar:= Iif(Alltrim(aDados[G][3])== "*","2","1")
					Endif
					JCX->(RecLock("JCX",.T.))
					JCX->JCX_FILIAL := xFilial("JCX")
					JCX->JCX_MATPRF := cMatProf
					JCX->JCX_NUMRA  := aDados[G][1]
					JCX->JCX_CODCUR := aDados[G][5]
					JCX->JCX_PERLET := aDados[G][6]
					JCX->JCX_HABILI := aDados[G][10]
					JCX->JCX_TURMA  := aDados[G][7]
					JCX->JCX_CODDIS := aDados[G][8]
					JCX->JCX_CODAVA := aDados[G][2]
					JCX->JCX_NOTA   := cNota
					JCX->JCX_LOTE   := cLOTE
					JCX->JCX_DATA   := date()
					JCX->JCX_RETOP  := cStatus
					JCX->JCX_HORAGR := Substr(Time(),1,5)
					JCX->JCX_OUTCUR := aDados[G][9]
					cCodAti			:= ""
					cDescrAti		:= ""
					cTipo			:= "1"
					
					// O 11º elemento só vem preenchido se o apontamento de nota for por atividade
					If Len(aDados[G]) >= 11
						cCodAti := aDados[G][11]
						JCX->JCX_CODATI := cCodAti
						cChave := xFilial("JDA")
						cChave += PadR(aDados[G][5], nTCODCUR)
						cChave += PadR(aDados[G][6], nTPERLET)
						cChave += PadR(aDados[G][10],nTCODHAB)
						cChave += PadR(aDados[G][7], nTTURMA)
						cChave += PadR(aDados[G][8], nTCODDIS)
						cChave += PadR(aDados[G][2], nTCODAVA)
						cChave += PadR(cCodAti		, nTCODATI)
						DbSelectArea("JDA")
						DbSetOrder(1)
						If DbSeek(cChave)
							cDescrAti	:= JDA->JDA_DESC
							If JDA->JDA_TIPO == "2"
								cTipo	:= "3" // integrada
							Endif
						Endif
					Else
						cTipo   :=JBQ->JBQ_TIPO
					Endif
					
					JCX->JCX_TIPO   := cTipo
					JCX->JCX_COMPAR := cCompar // criar campo novo e confirmar o retorno nesta posicao
					If alltrim(cConf) == "S"
						JCX->JCX_DTCHAM := StoD(aDados[G][4])
					EndIf
					if !Empty(dDataSub)
						JCX->JCX_DTCHAM :=  dDataSub
					Endif
					
					If Len(aDados[G]) >= 12 .And. lSubTurma
						JCX->JCX_SUBTUR := aDados[G][12]
					EndIf
					If cConf == "2"
						MSMM(,nTMOTALT,,cTexto,1,,,"JCX","JCX_MOTALT")
					EndIf
					
					JCX->(MSunlock())
				EndIf
				cNome      :=Alltrim(cNome)
				cAval      :=Alltrim(cAval)
				// Inclusao da Subturma no 22o. Elemento no aReturn por LRC - 28/06/2006.
				aadd(aReturn,{	cStatus			,;
				JCX->JCX_LOTE	,;
				JCX->JCX_MATPRF	,;
				JCX->JCX_NUMRA	,;
				cNome			,;
				JCX->JCX_CODCUR	,;
				JCX->JCX_PERLET	,;
				JCX->JCX_TURMA	,;
				JCX->JCX_CODDIS	,;
				JCX->JCX_CODAVA	,;
				JCX->JCX_NOTA	,;
				JCX->JCX_DATA	,;
				JCX->JCX_OUTCUR	,;
				cDCurso			,;
				cDiciplina		,;
				cAval			,;
				cAnoLet			,;
				JCX->JCX_COMPAR	,;
				cDescrAti		,;
				cCodAti			,;
								JCX->JCX_HABILI	,;
								if( lSubTurma, JCX->JCX_SUBTUR, "" ) })
			EndIf
		Next G
		
		//		end transaction
	ElseIf cConf == "3"  // Confirmacao
		dbSelectArea("JCY")
		dbSetOrder(1)
		if dbSeek(xFilial("JCY")+Lote)
			If  Empty(JCY->JCY_CONF)
				if lConf
					//					begin transaction
					
					RecLock("JCY",.F.)
					JCY->JCY_CONF  := "1"
					JCY->JCY_DATA   := dDataBase
					JCY->JCY_HORA   := Substr(Time(),1,5)
					JCY->(MSunlock())
					
					//					end transaction
				endif
				cStatus := "3A"
			Else
				cStatus := "3B"
			EndIf //Empty(JCY_CONF)
			
		Else
			cStatus := "3C"
		EndIf // eof()
		// Busca da Sub-turma na tabela JCX pelo Lote. A JCY nao tem o campo referente a Sub-turma.
		// E inclusao da Subturma no aReturn por LRC - 28/06/2006.
		aadd(aReturn,{	cStatus		,;
		JCY_LOTE	,;
		JCY_MATPRF	,;
		JCY_DATA	,;
		JCY_HORA	,;
		JCY_CODCUR	,;
		JCY_PERLET	,;
		JCY_TURMA	,;
		JCY_CODDIS	,;
						JCY_HABILI	,;
						if( lSubTurma, Posicione( "JCX",2,xFilial("JCX")+JCY->JCY_LOTE,"JCX_SUBTUR"), "" ) })
	ElseIf cConf == "4"  // Reenvio da confirmacao
		dbSelectArea("JCY")
		dbSetOrder(1)
		dbSeek(xFilial("JCY")+Lote)
		If !Eof()
			cAnoLet   :=Posicione("JBE",2,xFilial("JBE")+JCY_CODCUR+JCY_PERLET+JCY_HABILI+JCY_TURMA,"JBE_ANOLET")
			cDCurso   :=Posicione("JAH",1,xFilial("JAH")+JCY_CODCUR,"JAH_DESC")
			cDiciplina:=Posicione("JAE",1,xFilial("JAE")+JCY_CODDIS,"JAE_DESC")
			cDCurso   :=Alltrim(cDCurso)
			cDiciplina:=Alltrim(cDiciplina)
			cHabili   :=Alltrim(JCY_HABILI)
			dbSelectArea("JCX")
			dbSetOrder(2) // dbSetOrder(7)
			dbSeek(xFilial("JCX")+Lote)
			While !Eof().and. JCX_LOTE == LOTE
				cNome   := Posicione( "JA2",1,xFilial("JA2")+JCX_NUMRA,"JA2_NOME")
				cAval   := Posicione( "JBQ",3,xFilial("JBQ")+JCX_CODCUR+JCX_PERLET+JCX_HABILI+JCX_CODAVA,"JBQ_DESC")
				cTipo   := JBQ->JBQ_TIPO
				cNome   := Alltrim(cNome)
				cAval   := Alltrim(cAval)
				cStatus := "4A"
				cCodAti := ""
				cDescrAti := ""
				
				If !Empty(JCX->JCX_CODATI)
					// Busca descrição da atividade
					cCodAti := JCX->JCX_CODATI
					cChave := xFilial("JDA")
					cChave += PadR(JCX->JCX_CODCUR, TamSx3("JDA_CODCUR")[1])
					cChave += PadR(JCX->JCX_PERLET, TamSx3("JDA_PERLET")[1])
					cChave += PadR(JCX->JCX_HABILI, TamSx3("JDA_HABILI")[1])
					cChave += PadR(JCX->JCX_TURMA, TamSx3("JDA_TURMA")[1])
					cChave += PadR(JCX->JCX_CODDIS, TamSx3("JDA_CODDIS")[1])
					cChave += PadR(JCX->JCX_CODAVA, TamSx3("JDA_CODAVA")[1])
					cChave += PadR(JCX->JCX_CODATI, TamSx3("JDA_ATIVID")[1])
					cDescrAti := Posicione("JDA", 1, cChave, "JDA_DESC")
				Endif
				
				// Inclusao da Subturma no 22o. Elemento no aReturn por LRC - 28/06/2006.
				aadd(aReturn,{	cStatus			,;
				JCX->JCX_LOTE	,;
				JCX->JCX_MATPRF	,;
				JCX->JCX_NUMRA	,;
				cNome			,;
				JCX->JCX_CODCUR	,;
				JCX->JCX_PERLET	,;
				JCX->JCX_TURMA	,;
				JCX->JCX_CODDIS	,;
				JCX->JCX_CODAVA	,;
				JCX->JCX_NOTA	,;
				JCX->JCX_DATA	,;
				JCX->JCX_OUTCUR	,;
				cDCurso			,;
				cDiciplina		,;
				cAval			,;
				cAnoLet			,;
				JCX->JCX_COMPAR	,;
				cDescrAti		,;
				cCodAti			,;
								JCX->JCX_HABILI	,;
								if( lSubTurma, JCX->JCX_SUBTUR, "" ) })
				dbSkip()
			Enddo
		EndIf
	EndIf // cConf
EndIf
Return aReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WEBNGACAD   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava informacoes de notas do arquivo temporario nas tabelas³±±
±±³          ³ do Academico JBR e JBS. Esta rotina deve ser revista, para  ³±±
±±³          ³ se incorporada na funcao padrao do ERP.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Harley C   ³20/11/02³      ³Otimizacao                                 ³±±
±±³ Harley C   ³04/12/02³      ³Suporte a lancamente de notas x atividade  ³±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WEBNGACAD(aEmpTrb)

Local cTipo  	:= ""
Local cQuery 	:= ""
Local cLoteAtu 	:= ""
Local cLoteAnt  := ""
Local cAvaAtu 	:= ""
Local cAtiAtu 	:= ""
Local cCodCur 	:= ""
Local cPerlet	:= ""
Local cHabili 	:= ""
Local cTurma 	:= ""
Local cCodDis 	:= ""
Local cCodAva 	:= ""
Local cCodAti 	:= ""
Local cMatPrf 	:= ""
Local cNumRa 	:= ""
Local cMotAlt 	:= ""
Local cRetop 	:= ""
Local cOutCur 	:= ""
Local cCompar 	:= ""
Local cNota  	:= ""
Local nNota  	:= 0
Local nContLote := 0
Local nConta 	:= 0
Local dDtCham 	:= MsDate()
Local lConceito := .F.
Local aAluno 	:= {}
Local _aDataEsp	:= {"JBR", "JBS", "JCY", "JCX", "JC7", "JAE", "JBL", "JAR"}
Local nLotes 	:= 0
Local nHdlLock

if select("SX6") == 0
	RPCSetType(3)
	
	// Prepara o ambiente NO ERP, já abrindo as tabelas
	RpcSetEnv ( aEmpTrb[1], aEmpTrb[2],,,,,_aDataEsp)
	
	// PREPARE ENVIRONMENT EMPRESA aEmpTrb[1] FILIAL aEmpTrb[2] TABLES "JBR", "JBS", "JCY", "JCX", "JC7","JAE","JBL"
endif

dbSelectArea("JBR")
dbSetOrder(1)

dbSelectArea("JBS") // Ordem:      JBS_FILIAL  +JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
dbSetOrder(1)

dbSelectArea("JCX")
dbSetOrder(1)

// Query APENAS para contas os itens de lote
cQuery := "SELECT COUNT(JCY.JCY_LOTE) CONTA "
cQuery += " FROM " + RetSqlName("JCY") + " JCY, " + RetSqlName("JCX") + " JCX "
cQuery += " WHERE JCY.JCY_CONF = '1' " // Apenas os lotes confirmados por e-mail
cQuery += " AND JCX.JCX_CONF = ' ' " // Apenas os itens não confirmados
cQuery += " AND JCY.JCY_FILIAL = '" + xFilial("JCY") + "' AND JCY.D_E_L_E_T_ <> '*' "
cQuery += " AND JCX.JCX_FILIAL = '" + xFilial("JCX") + "' AND JCX.D_E_L_E_T_ <> '*' "
cQuery += " AND JCX.JCX_LOTE = JCY.JCY_LOTE "
Open Query cQuery Alias "CurCLote"
nContLote := CurCLote->Conta
Close Query "CurCLote"

cQuery := "SELECT JCY.JCY_LOTE, JCX.JCX_TIPO, JCX.JCX_OUTCUR, JCX.JCX_NUMRA, JCX.JCX_CODCUR, JCX.JCX_TURMA, "
cQuery += " JCX.JCX_PERLET, JCX.JCX_HABILI, JCX.JCX_CODDIS, JCX.JCX_CODAVA, JCX.JCX_MATPRF, JCX.JCX_COMPAR, JCX.JCX_NOTA, "
cQuery += " JCX.JCX_MOTALT, JCX_RETOP, JCX_DTCHAM, JCX.JCX_CODATI "
cQuery += " FROM " + RetSqlName("JCY") + " JCY, " + RetSqlName("JCX") + " JCX "
cQuery += " WHERE JCY.JCY_CONF = '1' " // Apenas os lotes confirmados por e-mail
cQuery += " AND JCX.JCX_CONF = ' ' " // Apenas os itens não confirmados
cQuery += " AND JCY.JCY_FILIAL = '" + xFilial("JCY") + "' AND JCY.D_E_L_E_T_ <> '*' "
cQuery += " AND JCX.JCX_FILIAL = '" + xFilial("JCX") + "' AND JCX.D_E_L_E_T_ <> '*' "
cQuery += " AND JCX.JCX_LOTE = JCY.JCY_LOTE "
cQuery += " ORDER BY JCY.JCY_LOTE, JCX.JCX_CODAVA, JCX.JCX_CODATI "

Open Query cQuery Alias "CurLote"

JCY->( dbSetOrder(1) )

While !CurLote->( Eof() ) .and. nLotes++ <= 10
	
	If JCY->( !dbSeek(xFilial("JCY") + CurLote->JCY_LOTE + "1" ) ) .or. ( nHdlLock := msFCreate("NT"+Alltrim(CurLote->JCY_LOTE)+".L"+aEmpTrb[1]) ) < 0
		CurLote->( dbSkip() )
		loop
	EndIf
	
	cLoteAtu := CurLote->JCY_LOTE
	if ExistBlock( "AC290Lot" ) .and. !ExecBlock( "AC290Lot", .F., .F., CurLote->JCY_LOTE )
		while !CurLote->( Eof() ) .and. cLoteAtu == CurLote->JCY_LOTE
			CurLote->( dbSkip() )
		end
	else
		while !CurLote->( Eof() ) .and. cLoteAtu == CurLote->JCY_LOTE
			
			nConta ++
			if !Empty( CurLote->JCX_CODATI )
				//JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_TURMA+JDA_CODDIS+JDA_CODAVA+JDA_ATIVID
				cTipo := if( Posicione( "JDA", 1, xFilial("JBQ")+CurLote->( JCX_CODCUR+JCX_PERLET+JCX_HABILI+JCX_TURMA+JCX_CODDIS+JCX_CODAVA+JCX_CODATI ), "JDA_TIPO" ) == "2", "3", "1" )
			else
				cTipo := Posicione( "JBQ", 3, xFilial("JBQ")+CurLote->( JCX_CODCUR+JCX_PERLET+JCX_HABILI+JCX_CODAVA ), "JBQ_TIPO" )
			endif
			cCodCur := CurLote->JCX_CODCUR
			cPerlet := CurLote->JCX_PERLET
			cHabili := CurLote->JCX_HABILI
			cTurma  := CurLote->JCX_TURMA
			cCodDis := CurLote->JCX_CODDIS
			cCodAva := CurLote->JCX_CODAVA
			cCodAti := CurLote->JCX_CODATI
			cMatPrf := CurLote->JCX_MATPRF
			cNumRa := CurLote->JCX_NUMRA
			cMotAlt := CurLote->JCX_MOTALT
			cRetop := CurLote->JCX_RETOP
			cOutCur := CurLote->JCX_OUTCUR
			cCompar := CurLote->JCX_COMPAR
			cNota := CurLote->JCX_NOTA
			
			lConceito := AcaIsConce(cCodCur, cPerlet, cHabili)
			
			If lConceito
				nNota := Val(cNota)
			Else
				nNota := Val(cNota)
			Endif
			
			dDtCham := Stod(CurLote->JCX_DTCHAM)
			
			// se o aluno for de DP não permite lançar nota integrada (lança como regular)
			If cTipo == "3" .AND. cOutCur == "2"
				cTipo := "1"
			EndIf
			
			/**************************************************************/
			If cTipo != "3"  // Avaliacao por disciplina, nao integrada.
				/**************************************************************/
				
				// Soh grava o cabecario se mudou de avaliacao ou atividade ou chegou no fim do lote
				If cAvaAtu <> cCodAva .or. cAtiAtu <> cCodAti .or. nConta == nContLote .or. cLoteAnt <> cLoteAtu
					// *** GRAVANDO CABEÇARIO DA NOTA (JBR / JDB)
					AcaGrvCNot(cCodCur, cPerlet, cTurma, cCodDis, cCodAva, cCodAti, cMatPrf, cHabili )
				Endif
				
				// ** GRAVANDO ITEM DE NOTA (JBS / JDC)
				AcaGrvINot( cCodCur, cPerlet, cTurma, cCodDis, cCodAva, cCodAti, cNumRa, cMatPrf, cOutCur, dDtCham, cMotAlt, nNota, cCompar, cRetop, cHabili)
				
				// Se for lançamento de notas por atividade
				If !Empty(cCodAti)
					AcaLanJBS(cCodCur, cPerlet, cTurma, cCodDis, cCodAva, cMatPrf, cNumRa, IIf(cOutCur == "1","2","1"), cOutCur, cHabili)
				Endif
				
				/**************************************************************/
			Else  // Avaliacao integrada, mesma nota para todas as disciplinas.
				/**************************************************************/
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa as disciplinas do aluno.          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				cQuery := "SELECT DISTINCT JC7_DISCIP "
				cQuery += " FROM " + RetSqlName("JC7") + " JC7 "
				cQuery += " WHERE JC7_FILIAL = '" + xFilial("JC7") + "' AND D_E_L_E_T_ <> '*' "
				cQuery += " AND JC7_NUMRA  = '" + cNumRa + "'"
				cQuery += " AND JC7_CODCUR = '" + cCodCur + "'"
				cQuery += " AND JC7_PERLET = '" + cPerlet + "'"
				cQuery += " AND JC7_HABILI = '" + cHabili + "'"
				cQuery += " AND JC7_TURMA  = '" + cTurma + "'"
				cQuery += " AND JC7_OUTCUR = '' "
				cQuery += " AND JC7_OUTPER = '' "
				cQuery += " AND JC7_OUTHAB = '' "
				cQuery += " AND JC7_OUTTUR = '' "
				cQuery += " AND JC7_SITUAC IN ('1','2','3','4','5','6') "
				cQuery += " AND JC7_SITDIS IN ('001','002','006','010') "
				
				OPEN QUERY cQuery ALIAS "CurDiscip"
				While CurDiscip->( !Eof() )
					
					// Soh grava o cabecario se mudou de avaliacao ou atividade
					If cAvaAtu <> cCodAva .or. cAtiAtu <> cCodAti .or. nConta == nContLote
						// *** GRAVANDO CABEÇARIO DA NOTA (JBR / JDB)
						AcaGrvCNot(cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cCodAva, cCodAti, cMatPrf, cHabili )
					Endif
					
					// ** GRAVANDO ITEM DE NOTA (JBS / JDC)
					AcaGrvINot(cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cCodAva, cCodAti, cNumRa, cMatPrf, cOutCur, dDtCham, cMotAlt, nNota, cCompar, cRetop, cHabili)
					
					// Se for lançamento de notas por atividade
					If !Empty(cCodAti)
						AcaLanJBS(cCodCur, cPerlet, cTurma, CurDiscip->JC7_DISCIP, cCodAva, cMatPrf, cNumRa, IIf(cOutCur == "1","2","1"), cOutCur, cHabili)
					Endif
					
					// Calculo a media
					AcaCalcMedia(cCodCur, cPerlet, cHabili, cTurma, CurDiscip->JC7_DISCIP, {{cNumRa,"1","2"}}, cTipo, .T., 3)
					
					CurDiscip->(DbSkip())
				End
				
				CLOSE QUERY "CurDiscip"
				
				
				/**************************************************************/
			EndIf
			/**************************************************************/
			
			// Confirmo o ítem do Lote
			dbSelectArea("JCX")
			dbSetOrder(1) // JCX_FILIAL+JCX_MATPRF+JCX_LOTE+JCX_CODCUR+JCX_PERLET+JCX_TURMA+JCX_CODDIS+JCX_CODAVA+JCX_NUMRA
			dbSeek( xFilial("JCX")+cMatPrf+cLoteAtu+cCodCur+cPerlet+cHabili+cTurma+cCodDis+cCodAva+cNumRa )
			while JCX->( !eof() ) .and. JCX->( JCX_FILIAL+JCX_MATPRF+JCX_LOTE+JCX_CODCUR+JCX_PERLET+JCX_HABILI+JCX_TURMA+JCX_CODDIS+JCX_CODAVA+JCX_NUMRA ) == xFilial("JCX")+cMatPrf+cLoteAtu+cCodCur+cPerlet+cHabili+cTurma+cCodDis+cCodAva+cNumRa
				if JCX->JCX_CODATI == cCodAti
					RecLock("JCX", .F.)
					JCX->JCX_CONF := "1"
					JCX->JCX_DATCOF := MsDate()
					JCX->( MsUnlock() )
					
					// Adiciono aluno para calculo da media
					aadd(aAluno,{cNumRa, IIf(cOutCur == "1","2","1"), cOutCur })
					
					exit
				endif
				JCX->( dbSkip() )
			End
			
			cAvaAtu  := CurLote->JCX_CODAVA
			cAtiAtu  := CurLote->JCX_CODATI
			cLoteAnt    := cLoteAtu
			
			CurLote->( dbSkip() )
			
		end
		
		// Confirmo o Cabeçalho do Lote
		RecLock("JCY",.F.)
		JCY->JCY_CONF := "2"
		JCY->JCY_DATA := MsDate()
		JCY->JCY_HORA := Time()
		JCY->( MsUnlock() )
		
		lConfirma:= .F.
		
		// Calculo a media
		If cTipo <> "3"
			AcaCalcMedia(cCodCur, cPerlet, cHabili, cTurma, cCodDis, aAluno, cTipo, .T., 3)
		EndIf
	endif
	
	FClose(nHdlLock)
	Ferase("NT"+Alltrim(cLoteAtu)+".L"+aEmpTrb[1])
	
	// Limpo array de alunos para calculo da media
	aAluno:={}
	
EndDo // While CurLote

Close Query "CurLote"

//
// Verifica lotes de apontamentos que ja tiveram todas as notas (JCX) gravadas mas nao foram finalizados
//
cQuery := "SELECT DISTINCT JCY_LOTE, JCX_TIPO, JCX_OUTCUR, JCX_NUMRA, JCX_CODCUR, JCX_TURMA, JCX_PERLET, JCX_HABILI, JCX_CODDIS "
cQuery += " FROM " + RetSqlName("JCY") + " JCY, " + RetSqlName("JCX") + " JCX "
cQuery += " WHERE JCY_CONF = '1' " // Apenas os lotes confirmados por e-mail
cQuery += " AND JCX_CONF = '1' " // Apenas os itens confirmados
cQuery += " AND JCY_FILIAL = '" + xFilial("JCY") + "' AND JCY.D_E_L_E_T_ <> '*' "
cQuery += " AND JCX_FILIAL = '" + xFilial("JCX") + "' AND JCX.D_E_L_E_T_ <> '*' "
cQuery += " AND JCX_LOTE = JCY_LOTE "
cQuery += " AND JCY_LOTE not in ( "
cQuery += 	" SELECT DISTINCT JCX_LOTE "
cQuery += 	" FROM " + RetSqlName("JCX") + " JCX2 "
cQuery += 	" WHERE JCX_CONF = ' ' " // Apenas os itens confirmados
cQuery += 	" AND JCX_FILIAL = '" + xFilial("JCX") + "' AND D_E_L_E_T_ <> '*' "
cQuery += 	" AND JCX_LOTE = JCY_LOTE ) "
cQuery += " ORDER BY JCY_LOTE "

Open Query cQuery Alias "CurLote"

JCY->( dbSetOrder(1) )

while !CurLote->( eof() )
	cLoteAtu	:= CurLote->JCY_LOTE
	cCodCur		:= CurLote->JCX_CODCUR
	cPerlet		:= CurLote->JCX_PERLET
	cHabili		:= CurLote->JCX_HABILI
	cTurma		:= CurLote->JCX_TURMA
	cCodDis		:= CurLote->JCX_CODDIS
	cTipo		:= CurLote->JCX_TIPO
	
	If JCY->( !dbSeek(xFilial("JCY") + CurLote->JCY_LOTE + "1" ) ) .or. ( nHdlLock := msFCreate("NT"+Alltrim(CurLote->JCY_LOTE)+".L"+aEmpTrb[1]) ) < 0
		CurLote->( dbSkip() )
		loop
	EndIf
	
	while !CurLote->( eof() ) .and. cLoteAtu == CurLote->JCY_LOTE
		aAdd( aAluno, { CurLote->JCX_NUMRA, if( CurLote->JCX_OUTCUR == "1", "2", "1" ), CurLote->JCX_OUTCUR } )
		CurLote->( dbSkip() )
	end
	
	RecLock("JCY",.F.)
	JCY->JCY_CONF := "2"
	JCY->JCY_DATA := MsDate()
	JCY->JCY_HORA := Time()
	JCY->( MsUnlock() )
	
	FClose(nHdlLock)
	Ferase("NT"+Alltrim(cLoteAtu)+".L"+aEmpTrb[1])
	
	AcaCalcMedia( cCodCur, cPerlet, cHabili, cTurma, cCodDis, aAluno, cTipo, .T., 3)
end

Close Query "CurLote"

RpcClearEnv() // Libera o Environment

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WEBRENOTA   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Lista de lote para reenvio do e-mail para aprovacao        s³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WEBRENOTA(cMatProf,lWeb,lLocal,dDataFil)

Local   cQuery     := ""
Local   cDisciplina := ""
Local   aReturn    := {}
Local   dData
Local   cDescricao  := ""
Local   dDataLim	

Default lWeb := .F.
Default lLocal      := .F.
Default dDataFil	:= ctod(space(8))

If lWeb
	cQuery:= " SELECT "
	cQuery+= " JCY.JCY_MATPRF, JCY.JCY_LOTE, JCY.JCY_DATA, JCY.JCY_HORA, JCY.JCY_CODCUR, "
	cQuery+= " JCY.JCY_PERLET, JCY.JCY_HABILI, JCY.JCY_TURMA, JCY.JCY_CODDIS "
	cQuery+= " FROM  "
	cQuery+= " "+RETSQLNAME("JCY")+' JCY '
	cQuery+= " WHERE "
	cQuery+= " JCY.JCY_MATPRF = '"+cMatProf+"' and "
	
	if HttpSession->lSendMail == nil .or. HttpSession->lSendMail
		cQuery+= " JCY.JCY_CONF = ' ' and"
	endif
	
	// se o parametro data <> nil, entao filtrar por data
	if ! Empty( dDataFil )
		cQuery+= " JCY.JCY_DATA = "+valtosql( dtos(dDataFil) )+" and "
	endif
	//
	
	if lLocal // separar os lotes que foram lancados por lote
		cQuery+= " JCY.JCY_CODCUR = ' ' and"
	else
		cQuery+= " JCY.JCY_CODCUR <> ' ' and"
	endif
	
	cQuery+= " JCY.JCY_FILIAL = '"+xFilial("JCY")+"' and"
	cQuery+= " JCY.D_E_L_E_T_ <> '*' "
	cQuery+= " ORDER BY JCY.JCY_MATPRF,JCY.JCY_CODCUR, "
	cQuery+= " JCY.JCY_PERLET,JCY.JCY_HABILI,JCY.JCY_TURMA,JCY.JCY_CODDIS "
	
	CLOSE QUERY "WEBRENOTA"
	OPEN QUERY cQuery ALIAS "WEBRENOTA"
	
	dbSelectArea("WEBRENOTA")
	dbGotop()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o lancamento foi feito por LOCAL nao enviar definicoes de curso/periodo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof()
		
		if ! lLocal
			
			cDCurso   := Alltrim(Posicione("JAH",1,xFilial("JAH")+WEBRENOTA->JCY_CODCUR,"JAH_DESC"))
			
		endif
		
		
		cDisciplina:=Alltrim(Posicione("JAE",1,xFilial("JAE")+WEBRENOTA->JCY_CODDIS,"JAE_DESC"))
		dData     :=Posicione("JCX",2,xFilial("JCX")+WEBRENOTA->JCY_LOTE  ,"JCX_DATA")
		
		
		if ! lLocal
			
			cDescricao := cDCurso+" - Per: "+JCY_PERLET+" - Turma: "+JCY_TURMA+" - "+cDisciplina
			
		else
			cDescricao := cDisciplina
			
		endif
		//Verifica data limite de apontamento
		JBQ->(DBSetOrder(3)) //JBQ_FILIAL, JBQ_CODCUR, JBQ_PERLET, JBQ_HABILI, JBQ_CODAVA, R_E_C_N_O_, D_E_L_E_T_
		JBQ->(DBSeek( xFilial("JBQ")+  WEBRENOTA->(JCY_CODCUR + JCY_PERLET + JCY_HABILI) ))
		While JBQ->( !Eof() ) .and. JBQ->(JBQ_FILIAL + JBQ_CODCUR + JBQ_PERLET + JBQ_HABILI) == xFilial("JBQ")+  WEBRENOTA->(JCY_CODCUR + JCY_PERLET + JCY_HABILI)
		    dDataLim := JBQ->JBQ_DTAPON
			JBQ->(DBSkip())
		EndDo
		
		If Empty(dDataLim)
			// data limite será do periodo letivo
			dDataLim := Posicione("JAR",1,xFilial("JAR")+WEBRENOTA->JCY_CODCUR+WEBRENOTA->JCY_PERLET +WEBRENOTA->JCY_HABILI,"JAR_DATA2") 
		EndIf
		If dDataBase <= dDataLim
		
			aadd(aReturn,{cDescricao,;//1
			JCY_MATPRF,;//2
			JCY_LOTE,;// 3
			dData,; //4
			JCY_CODCUR,;
			JCY_PERLET,;
			JCY_TURMA,;
			JCY_CODDIS,;
			JCY_HABILI})
		EndIf	
		WEBRENOTA->(dbSkip())
	EndDo
	
EndIf

Asort(aReturn,,, { |x,y| x[1]  < y[1] } )
Return aReturn
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³WEBNGACADJOB ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chamada do job para gravacao de notas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WEBNGACADJOB(cEmpTrb, cFilTrb)

RPCSetType(3)
WFScheduler({cEmpTrb, cFilTrb})

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ACAW290Exc  ³ Autor ³ Wilker Valadares    ³ Data ³19/Jun/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exclui um Lote de Apontamento de notas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ . ExpC01 : Lote                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String: Status da operacao, podendo ser:                    ³±±
±±³          ³ 5A: Sucesso                                                 ³±±
±±³          ³ 5B: Lote ja confirmado nao pode ser excluido                ³±±
±±³          ³ 5C: Lote nao encontrado                                     ³±±
±±³          ³ 5D: Erro (outros)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional - Hypersite                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³L.E.Fael    ³21/06/02³      ³ Alteracao da logica de lotes              ³±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAW290Exc(cLote)

local aArea := GetArea()
local cReturn := '5D'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige o comprimento dos parametros ³
//³Necessario para acrescentar espacos em branco ao final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLote := Padr(cLote, TamSX3('JCX_LOTE')[1])

dbSelectArea('JCY') // Lotes de Apontamento de Faltas
dbSetOrder(1) // Filial + Lote + Conf
if !dbSeek(xFilial("JCY")+cLote)
	
	cReturn := '5C'
	
elseif ALLTRIM(JCY_CONF) == '1'
	
	cReturn := '5B'
	
else
	dbSelectArea('JCX') // Itens de Lotes de Apontamentos NOTAS
	dbSetOrder(2) // Filial + Lote + RA
	while dbSeek(xFilial()+JCY->JCY_LOTE)
		RecLock('JCX', .F.)
		MSMM(, TamSX3('JCX_MOTALT')[1],,, 2,,, 'JCX', 'JCX_MOTALT')
		JCX->( dbDelete() )
		JCX->( msUnlock() )
	End
	dbSelectArea('JCY')
	RecLock('JCY', .F.)
	JCY->( dbDelete() )
	JCY->( msUnlock() )
	
	cReturn := '5A'
endif

RestArea(aArea)
Return cReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAW290LIMºAutor  ³Edney S. Souza      º Data ³  06/25/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o Limite de Faltas de uma disciplina               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Inicialmente projetada para web pode ser usada no ERP      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACAW290Lim(cPesqCurso,cPesqPerLet,cPesqHabili,cPesqTurma,cPesqDiscip,cPesqProf,cRA)

Local aNroAulas := {}

AcaNumAula(@aNroAulas,AllTrim(GetMv("MV_ACFERIA")),cPesqCurso,cPesqPerLet,cPesqHabili,cPesqTurma,cPesqDiscip,cPesqProf,.T.,cRA)

If Empty(aNroAulas)
	Return 0
EndIf

JAS->( dbSetOrder(2) )
JAS->( dbSeek( xFilial("JAS") + cPesqCurso + cPesqPerLet + cPesqHabili + cPesqDiscip ) )

Return ((100-JAS->JAS_FRQMIN)/100)*aNroAulas[1][NRO_AULAS]

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ACAWNOTA    ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grade de alunos para lacameto de nota  do professor         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aNotas                                                      ³±±
±±³          ³   [1] = "L1" CASO EXISTAM LOTES PENDENTES                   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAWNOTA(cCodProf, cNumRa, cCodLoc, cCodCur, cPeriodo, cTurma, cDicip, cCodAva, lCoord, cHabili, lLocal,  cMatPrf, cDiaSem, cSubTur)

Local   aSx3Box   	:= RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local   aNotas		:= {}
Local   aGrade		:= {}
Local   aAlunos		:= {}
Local   cQuery		:= ""
Local   nPos		:= 0
Local   cMedia		:= ""
Local   cMedAnt		:= ""
Local   x			:= 0
Local   cDescSit	:= ""
Local   cDomici		:= "2"
Local	cHabSubs	:= "2"
Local   dData		:= Date()
Local   aItemLote   := {}
Local	lConceito	:= AcaIsConce(cCodCur, cPeriodo, cHabili)
Local	lDepende	:= .T.
Local	lAtivid		:= .F.
Local   i           := 0
Local   cSub        := ""
Local   lViewConc   := GetNewPar("MV_ACWVSCO", .F. )
Local	aDtSub		:= {}
Local	aArea_JBQ	:= {}
Local	aArea_JBS	:= {} 
Local nTamNota 	:= TamSX3("JBS_NOTA")[1]
Local nDecNota 	:= TamSX3("JBS_NOTA")[2]


Default	lCoord		:= .F.
Default cCodAva		:= ""
Default lLocal      := .F. // lancamento por local ( apontamento de nota )
Default cHabili     := 	PadR(cHabili, TamSx3("JC7_HABILI")[1])
Default cMatPrf		:= Space(TamSX3("JBL_MATPRF")[1])
Default cDiaSem		:= " "
Default cSubTur      := ""

// Query para saber se existem lotes pendentes para notas
cQuery := " SELECT JCY_LOTE, JCY_CONF, JCX_NUMRA, JCX_CONF, JCX_MATPRF "
cQuery += " FROM " + RetSqlName("JCY")+" JCY, " + RetSqlName("JCX")+" JCX "
cQuery += " WHERE JCY_FILIAL = '" + xFilial("JCY") + "'"
cQuery += " AND JCX_FILIAL = '" + xFilial("JCX")+ "'"
cQuery += " AND JCX.D_E_L_E_T_ <> '*' "
cQuery += " AND JCY.D_E_L_E_T_ <> '*' "
cQuery += " AND   JCY.JCY_LOTE = JCX.JCX_LOTE  "
if ! lLocal
	cQuery += " AND JCY_CODCUR = '" + Alltrim(cCodCur) + "' "
	cQuery += " AND JCY_PERLET = '" + Alltrim(cPeriodo) + "' "
	cQuery += " AND JCY_HABILI = '" + Alltrim(cHabili) + "' "
	cQuery += " AND JCY_TURMA = '" + Alltrim(cTurma) + "' "
endif
cQuery += " AND JCY_CODDIS = '" + Alltrim(cDicip) + "' "
cQuery += " AND JCY_MATPRF = '" + Alltrim(cCodProf) + "' "
cQuery += " AND JCY_CONF <> '2' "
//Considera o codigo da avaliacao escolhida no combo box
if !Empty(cCodAva)
	cQuery += " AND JCX_CODAVA = '"+cCodAva+"' "
endif

OPEN QUERY cQuery ALIAS "WEBNFLOTE"

// verifica as ocorrencias onde há apontamento de notas
// a descricao do texto em asterisco (*) indica ao aph q esta eh uma mensagem especial e devera
// portanto ter um tratamento específico
cSufixo := if( WEBNFLOTE->JCX_MATPRF <> cCodProf, "( Professor "+WEBNFLOTE->JCX_MATPRF+" )", "" )
While ! WEBNFLOTE->( Eof() )
	If Empty(WEBNFLOTE->JCY_CONF)
		AADD(aItemLote,{WEBNFLOTE->JCX_NUMRA,"***Bloqueado, a nota não foi confirmada via EMAIL "+cSufixo })
	Else
		AADD(aItemLote,{WEBNFLOTE->JCX_NUMRA,"***Bloqueado, aguardando que o sistema disponibilize a nota "+cSufixo})
	Endif
	
	WEBNFLOTE->(dbskip())
End

lDepende := .T. // Trazer alunos dependentes ?
aAlunos := AcRetAluDi(cCodCur, cPeriodo, cTurma, cDicip, cNumRa, lDepende, cHabili, cMatPrf , cDiaSem,,cSubTur )

// refresh do banco
TCREFRESH( RetSqlName("JCM") )
TCREFRESH( RetSqlName("JAR") )
TCREFRESH( RetSqlName("JBS") )
TCREFRESH( RetSqlName("JDC") )

dbSelectArea("JCM")
dbSetOrder(1)  // JCM_FILIAL+JCM_NUMRA+DTOS(JCM_DATA1)

dbSelectArea("JAR")
dbSetOrder(1)   // JAR_FILIAL+JAR_CODCUR+JAR_PERLET

dbSelectArea("JBS")
dbSetOrder(3) // FILIAL+CURSO+PERIODO+TURMA+DICIPLINA+RA+AVALIACAO

dbSelectArea("JDC")
dbSetOrder(1) // FILIAL+CURSO+PERIODO+TURMA+DICIPLINA+AVALIACAO+ATIVIDADE+RA

For x := 1 to Len(aAlunos)
	
	cHabSubs := "2" // nao habilita substitutiva
	
	nPos   := 16
	
	If x == 1
		aGrade := WebNFCab( aAlunos[x,3], aAlunos[x,4], aAlunos[x,13], .t., aAlunos[x,6], "1", aAlunos[x,5], cCodAva,,, cSubTur )
	Endif
	
	aadd(aNotas,Array( ( Len(aGrade) * 2) + 19))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³processo para identificar se existe a data de substituição para cada avaliação³
	//³Ass Leandro Duarte                                                            ³
	//³Bops 000135420                                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aArea_JBS	:= JBS->(GETAREA())
	aArea_JBQ	:= JBQ->(GETAREA())
	JBQ->(DbSetOrder(1))
	JBS->(DbSetOrder(1)) //JBS_FILIAL, JBS_CODCUR, JBS_PERLET, JBS_HABILI, JBS_TURMA, JBS_CODDIS, JBS_CODAVA, JBS_NUMRA, R_E_C_N_O_, D_E_L_E_T_
	aDtSub	:= {}
	IF JBQ->(DbSeek(xFilial("JBQ")+aAlunos[x,3]+aAlunos[x,4]+aAlunos[x,13]))
		WHILE xFilial("JBQ")+aAlunos[x,3]+aAlunos[x,4]+aAlunos[x,13] == JBQ->(JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI)
			//JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
			IF JBS->(DbSeek(xFilial("JBS")+aAlunos[x,3]+aAlunos[x,4]+aAlunos[x,13]+aAlunos[x,5]+aAlunos[x,6]+JBQ->JBQ_CODAVA+aAlunos[x,1]))
				whilE JBS->(!EOF()) .AND. xFilial("JBS")+aAlunos[x,3]+aAlunos[x,4]+aAlunos[x,13]+aAlunos[x,5]+aAlunos[x,6]+JBQ->JBQ_CODAVA+aAlunos[x,1] == JBS->(JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA)
					aadd(aDtSub,{JBS->JBS_CODAVA,JBS->JBS_DTCHAM})
					JBS->(DbSkip())
				End
			ENDIF
			JBQ->(DbSkip())
		END
	ENDIF
	Restarea(aArea_JBS)
	Restarea(aArea_JBQ)

	aNotas[Len(aNotas)][20]:= aDtSub // array com a informação de avaliação e a data de segunda chamada
	For I:= 1 To Len(aGrade)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao permite informar os dados de alunos trancados ou dispensados. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Val(aAlunos[x,8]) < 7
			
			// *** APONTAMENTO DE NOTA POR AVALIAÇÃO
			If Empty(cCodAva)
				lAtivid := .F.
			Else
				lAtivid := AcIsAtivid(cCodCur, cPeriodo, cCodAva, cHabili)
			Endif
			If !lAtivid
				
				If Empty(aAlunos[x, 10])
					cMedia := "-"
				Else
					If lConceito
						if ! lViewConc
							cMedia := Transform(aAlunos[x, 10],ACPicture("JBS_NOTA") )
						else
							cMedia := aAlunos[x, 10]
						endif
					Else
						cMedia := Transform(aAlunos[x, 10],ACPicture("JBS_NOTA") ) 
					Endif
				Endif
				If Empty(aAlunos[x, 11])
					cMedAnt := "-"
				Else
					If Empty(cCodAva)
						If lConceito
							if ! lViewConc
								cMedAnt := Transform(aAlunos[x, 11],ACPicture("JBS_NOTA") ) 
							else
								cMedAnt := aAlunos[x, 11]
							endif
						Else
							cMedAnt := Transform(aAlunos[x, 11],ACPicture("JBS_NOTA") )
						Endif
					Else
						cMedAnt := ""
					Endif
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³posiciona arquivo de notas verifica se existe apontamento para o ra³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JBS")
				dbSeek(xFilial("JBS")+aAlunos[x,3]+aAlunos[x,4]+aAlunos[x,13]+aAlunos[x,5]+aAlunos[x,6]+aAlunos[x,1]+aGrade[I][1])
				
				If JBS->( !Eof() ) .and. JBS->JBS_COMPAR <> "1" .and. aGrade[I][8] == "1"
					cHabSubs := "1"
				EndIf
				
				If JBS->( !Eof() ) .and. !Empty(JBS->JBS_DTCHAM) .and. aGrade[I][8] == "1"
					cSub := JBS->JBS_DTCHAM
				EndIf
				
				If JBS->( Eof() )  // NAO EXISTE APONTAMENTO DE NOTAS
					If aGrade[I][5] == "1" // PERMITE EDICAO DA NOTA
						aNotas[Len(aNotas)][nPos]:=aGrade[I][1]
						nPos ++
						
						//Verifica se habilita a coluna da avaliacao de Exame ou Substitutiva
						If aGrade[I][7] == "2" .and. Posicione("JAR",1,xFilial("JAR")+cCodCur+cPeriodo,"JAR_EXAME") $ "13" //1=Exame; 3=Substitutiva
							
							//Se o aluno nao estiver reprov. por falta e (estiver de exame ou o exame eh do tipo 3=Substitutiva)
							If aAlunos[x,8] <> "4" .and. ( aAlunos[x,8] == "6" .or. Posicione("JAR",1,xFilial("JAR")+cCodCur+cPeriodo,"JAR_EXAME") $ "3" )
								aNotas[Len(aNotas)][nPos]:=" " // permite apontar para aluno de exame ou substitutiva 
						   
							ElseIf ExistBlock( "AC290APSub" )
						      	aNotas[Len(aNotas)][nPos] := ExecBlock( "AC290APSub", .F., .F., aNotas[Len(aNotas)][nPos] )
							Else
								aNotas[Len(aNotas)][nPos]:="-" //manda - // bloqueia
							EndIf	
							nPos ++
													
						elseif aGrade[I][7] == "2" .and. aAlunos[x,8] <> "6" .And. aAlunos[x,8] == "4" // se o aluno nao estiver em exame ou estiver reprovado por faltas
							aNotas[Len(aNotas)][nPos]:="-" // manda - // bloqueia
							nPos ++
						Else
							// 1 - regular, 2 - exame, 3 - integrada, 4 - nota unica
							If aGrade[I][7] == "3" // Se for avaliacao integrada (JBQ_TIPO)
								// Habilita se for coordenador ou se o aluno for de outro curso
								If lCoord .or. aAlunos[x,7] == "2"
									aNotas[Len(aNotas)][nPos]:=" " // manda branco // branco = input na pagina
									nPos ++
								Else
									aNotas[Len(aNotas)][nPos]:="-" // manda - // bloqueia
									nPos ++
								Endif
							Else
								If lCoord
									aNotas[Len(aNotas)][nPos]:=" " // manda - // bloqueia
									nPos ++
								Else
									aNotas[Len(aNotas)][nPos]:=" " // manda branco // branco = input na pagina
									nPos ++
								Endif
							Endif
						Endif
					Else
						aNotas[Len(aNotas)][nPos]:=aGrade[I][1]
						nPos ++
						aNotas[Len(aNotas)][nPos]:="-"// recebe "-" e nao habilita input no site
						nPos ++
					EndIf
				Else
					aNotas[Len(aNotas)][nPos]:=aGrade[I][1]
					nPos ++
					
					// 1 - regular, 2 - integrada
					If aGrade[I][9] == "2"  .and. !lCoord
						If EMPTY(STR(JBS->JBS_NOTA, nTamNota,nDecNota))
							aNotas[Len(aNotas)][nPos]:="-"
						Else
							If lConceito
								if ! lViewConc
									cMedAnt := Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") )
								else
									cMedAnt := alltrim(JBS->JBS_CONCEI)
								endif
								
								If !Empty(cCodAva)
									if ! lViewConc
										cMedAnt := Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") ) 
									else
										cMedAnt := STR(JBS->JBS_CONCEI)
									endif
								Endif
							Else
								aNotas[Len(aNotas)][nPos] := Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") )
								If !Empty(cCodAva)
									cMedAnt :=Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") )
								Endif
							Endif
						EndIf
						nPos ++
					Else
						If lConceito
							if ! lViewConc
								aNotas[Len(aNotas)][nPos]:= Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") )
							else
								aNotas[Len(aNotas)][nPos]:= alltrim(JBS->JBS_CONCEI)
							endif
							
							If !Empty(cCodAva)
								if ! lViewConc
									cMedAnt := Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") )
								else
									cMedAnt := alltrim(JBS->JBS_CONCEI)
								endif
								
							Endif
						Else
							aNotas[Len(aNotas)][nPos]:= Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") ) 
							If !Empty(cCodAva)
								cMedAnt := Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") )
							Endif
						Endif
						nPos ++
					Endif
				EndIf
				
				// *** APONTAMENTO DE NOTA POR ATIVIDADE
			Else
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³posiciona arquivo de notas para pegar a media da avaliacao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JBS")
				dbSeek(xFilial("JBS")+aAlunos[x,3]+aAlunos[x,4]+aAlunos[x,13]+aAlunos[x,5]+aAlunos[x,6]+aAlunos[x,1]+cCodAva)
				
				// Em lancamento de notas por atividade, o cMedAnt é utilizado para a media das Atividades
				If JBS->(EOF())
					cMedAnt := "-"
				Else
					If lConceito
						if ! lViewConc
							cMedAnt := Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") )
						else
							cMedAnt := alltrim(JBS->JBS_CONCEI)
						endif
					Else
						cMedAnt := Transform(JBS->JBS_NOTA,ACPicture("JBS_NOTA") )
					Endif
				Endif
				
				If Empty(aAlunos[x, 10])
					cMedia := "-"
				Else
					If lConceito
						if ! lViewConc
							cMedia := Transform(aAlunos[x, 10],ACPicture("JBS_NOTA") )
						else
							cMedia := alltrim(aAlunos[x, 10])
						endif
					Else
						cMedia := Transform(aAlunos[x, 10],ACPicture("JBS_NOTA") ) 
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³posiciona arquivo de notas verifica se existe apontamento para o ra³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JDC")
				//				    FILIAL+CURSO+PERIODO+HABILITACAO+TURMA+DICIPLINA+AVALIACAO+ATIVIDADE+RA
				dbSeek(xFilial("JDC")+aAlunos[x,3]+aAlunos[x,4]+aAlunos[x,13]+aAlunos[x,5]+aAlunos[x,6]+PadR(cCodAva, TamSx3("JDC_CODAVA")[1])+aGrade[I][1]+aAlunos[x,1])
				
				If JDC->( !Eof() ) .and. JDC->JDC_COMPAR <> "1" .and. aGrade[I][8] == "1"
					cHabSubs := "1"
				EndIf
				
				If JDC->( !Eof() ) .and. !Empty(JDC->JDC_DTCHAM) .and. aGrade[I][8] == "1"
					cSub := JDC->JDC_DTCHAM
				EndIf
				If JDC->( Eof() )  // NAO EXISTE APONTAMENTO DE NOTAS
					If aGrade[I][5] == "1" // PERMITE EDICAO DA NOTA
						aNotas[Len(aNotas)][nPos]:=aGrade[I][1]
						nPos ++
						
						// verifica se esta em exame , caso verdadeiro habilitar coluna exame
						if aGrade[I][7] == "2" .AND. aAlunos[x,8] <> "6" // HABILITA PARA EXAME
							aNotas[Len(aNotas)][nPos]:="-" // coloca caracter do parametro na prof_nota.aph
							nPos ++
						else
							// 1 - regular, 2 - integrada
							If aGrade[I][9] == "2"  // Se for atividade integrada (JDA_TIPO)
								// Habilita se for coordenador ou se o aluno for de outro curso
								If lCoord .And. aAlunos[x,7] <> "2"
									aNotas[Len(aNotas)][nPos]:=" " // manda branco // branco = input na pagina
									nPos ++
								Else
									aNotas[Len(aNotas)][nPos]:="-" // manda - // bloqueia
									nPos ++
								Endif
							Else
								aNotas[Len(aNotas)][nPos]:=" " // manda branco // branco = input na pagina
								nPos ++
							Endif
						endif
					Else
					 	If aGrade[I][7] == "2" .and. Posicione("JAR",1,xFilial("JAR")+cCodCur+cPeriodo,"JAR_EXAME") $ "3" //Apontamento do tipo exame com tipo de exame substitutivo
								
							    aNotas[Len(aNotas)][nPos]:=aGrade[I][1] 
							  	nPos++
							  	aNotas[Len(aNotas)][nPos]:=" " //recebe  " " e  habilita input no site
					  							
								nPos++
						Else // Se exame nao for do tipo substitutivo  
					 					 
						aNotas[Len(aNotas)][nPos]:=aGrade[I][1]
						nPos ++
						aNotas[Len(aNotas)][nPos]:="-" // recebe "-" e nao habilita input no site
						nPos ++
					  Endif
					EndIf
				Else
					aNotas[Len(aNotas)][nPos]:=aGrade[I][1]
					nPos ++
					
					// 1 - regular, 2 - integrada
					If aGrade[I][9] == "2"  .and. !lCoord
						IF EMPTY(STR(JDC->JDC_NOTA,6,2))
							aNotas[Len(aNotas)][nPos]:="-"
						Else
							If lConceito
								if ! lViewConc
									aNotas[Len(aNotas)][nPos] := Transform(JDC->JDC_NOTA,ACPicture("JDC_NOTA") ) 
								else
									aNotas[Len(aNotas)][nPos] := alltrim(JDC->JDC_CONCEI)
								endif
							Else
								aNotas[Len(aNotas)][nPos] := Transform(JDC->JDC_NOTA,ACPicture("JDC_NOTA") )
							Endif
						EndIf
						nPos ++
					Else
						If lConceito
							if ! lViewConc
								aNotas[Len(aNotas)][nPos] := Transform(JDC->JDC_NOTA,ACPicture("JDC_NOTA") ) 
							else
								aNotas[Len(aNotas)][nPos] := alltrim(JDC->JDC_CONCEI)
							endif
						Else
							aNotas[Len(aNotas)][nPos] := Transform(JDC->JDC_NOTA,ACPicture("JDC_NOTA") )
						Endif
						nPos ++
					Endif
				EndIf
				
			Endif
		EndIf
	Next I
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite informar os dados de alunos trancados ou dispensados. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// agora exibe os trancados mas bloqueia o lancamento de notas
	If Val(aAlunos[x,8]) < 8 //7
		
		cDomici:="2"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o aluno esta em regime domiciliar³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JCM")
		If dbSeek(xFilial("JCM")+aAlunos[x,1])
			While JCM_NUMRA == aAlunos[x,1]
				If dData >= JCM_DATA1 .and. dData <=JCM_DATA2
					cDomici:="1"
				EndIf
				dbSkip()
			EndDo
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem a descricao da situacao da disciplina.            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDescSit := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = aAlunos[x,8] } )][3] ))
		nPosLote := 0
		
		Do Case
			Case aAlunos[x,8] == "2"
				cDescSit :=  "<font color='#0000FF'>"+cDescSit+"</font>" // "Aprovado"
			Case aAlunos[x,8] == "3"
				cDescSit :=  "<font color='#FF0000'>"+cDescSit+"</font>" // "Reprovado por Nota"
			Case aAlunos[x,8] == "4"
				cDescSit :=  "<font color='#FF0000'>"+cDescSit+"</font>" // "Reprovado por Falta"
			Case aAlunos[x,8] == "5"
				cDescSit :=  "<font color='#FF0000'>"+cDescSit+"</font>" // "Reprovado por Exame"
			Case aAlunos[x,8] == "6"
				cDescSit :=  "<font color='#0000FF'>"+cDescSit+"</font>" // "Exame"
			Case aAlunos[x,8] == "7"
				cDescSit :=  "***<font color='#FF0000'>Aluno na situação "+cDescSit+"</font>" // "Trancado"
		EndCase
		
		// verifica se o aluno corrente ( cursor ) esta aguardando confirmacao do email ou do sistema
		nPosLote := aScan( aItemLote, { |y| y[1] == aAlunos[x, 1] } )
		
		// carrega a descricao da situacao com a descricao do
		if nPosLote > 0 // existe o RA do aluno no array do aItemLote - Aguardando Confirmaçao
			cDescSit := aItemLote[nPosLote][2]
		endif                                
		// fim da verificacao da situacao da atualizacao de nota por aluno
		
		aNotas[Len(aNotas)][1] := aAlunos[x,9]		// sitdis
		aNotas[Len(aNotas)][2] := aAlunos[x,1]		// ra do aluno
		aNotas[Len(aNotas)][3] := aAlunos[x,2]		// cod do curso
		aNotas[Len(aNotas)][4] := cMedia			// media final do aluno na disciplina
		aNotas[Len(aNotas)][5] := Alltrim(cDescSit)	// descricao da situacao do aluno na diciplina
		aNotas[Len(aNotas)][6] := aAlunos[x,7]		// curso normal? (nao DP) (1=sim, 2=nao)
		aNotas[Len(aNotas)][7] := aAlunos[x,3]		// curso
		aNotas[Len(aNotas)][8] := aAlunos[x,4]		// periodo
		aNotas[Len(aNotas)][9] := aAlunos[x,5]		// turma
		aNotas[Len(aNotas)][10]:= aAlunos[x,6]		// disciplina
		aNotas[Len(aNotas)][11]:= cHabSubs		// Hablita Substitutiva? (1 sim, 2 nao)
		aNotas[Len(aNotas)][12]:= cMedAnt		// media do aluno antes do exame   ser
		aNotas[Len(aNotas)][13]:= cSub			// velrifica se foi preenchido a data de prova substitutiva.
		aNotas[Len(aNotas)][14]:= cHabili // habilitacao
		if len(aAlunos)>=14
			iif (aAlunos[x,14] <> Nil, aNotas[Len(aNotas)][15]:= Transform(aAlunos[x,14],ACPicture("JBS_NOTA") ), aNotas[Len(aNotas)][15]:= "")
		else
			aNotas[Len(aNotas)][15]:= ""
		endif
	Endif
	
Next

Return aNotas


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACAWHisNotas³ Autor ³ Gustavo Henrique    ³ Data ³ 25/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna array com o historico de alteracoes de notas para    ³±±
±±³          ³ o site da Web.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACAWHisNotas                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo do Curso     									³±±
±±³          ³ EXPC2 - Periodo Letivo      									³±±
±±³          ³ EXPC3 - Turma               									³±±
±±³          ³ EXPC4 - Disciplina          									³±±
±±³          ³ EXPC5 - Matricula do Professor								³±±
±±³          ³ EXPC6 - Numero do RA            								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet[ 01 ] - Data da Alteracao 								³±±
±±³          ³ aRet[ 02 ] - Numero do RA									³±±
±±³          ³ aRet[ 03 ] - Nome do Aluno									³±±
±±³          ³ aRet[ 04 ] - Nota         									³±±
±±³          ³ aRet[ 05 ] - Situacao     									³±±
±±³          ³ aRet[ 06 ] - Compareceu ? 									³±±
±±³          ³ aRet[ 07 ] - Descricao do Motivo								³±±
±±³          ³ aRet[ 08 ] - Data 2a. Chamada								³±±
±±³          ³ aRet[ 09 ] - Outra Turma   									³±±
±±³          ³ aRet[ 10 ] - Descricao da avaliacao							³±±
±±³          ³ aRet[ 11 ] - Descricao da atividade							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGAC - Apontamento de Notas                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAWHisNotas( cCurso, cPerLet, cTurma, cCodDis, cMatPrf, cRA, lAtivid, cHabili )

Local aRet 		:= {}
Local cCompar	:= ""
Local cMotivo	:= ""
Local cDescSit  := ""
Local cQuery	:= ""
Local cConceito	:= ""
Local dDtCham	:= MsDate()
Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )

Default lAtivid := .F.
Default cHabili := ""

SET DATE FORMAT "dd/mm/yyyy"

cQuery := "SELECT JD7.JD7_DTALTE, JD7.JD7_NUMRA, JA2.JA2_NOME, JD7.JD7_NOTA, JD7.JD7_SITUAC, JD7.JD7_COMPAR, "
cQuery += " JD7.JD7_CODMOT, JD7.JD7_DTCHAM, JD7.JD7_OUTRAT, JBQ.JBQ_DESC "
cQuery += Iif(lAtivid, ", JDA.JDA_DESC", "") // Para descricao da atividade
cQuery += " FROM " + RetSqlName("JD7") + " JD7," + RetSqlName("JA2") + " JA2," + RetSqlName("JBQ") + " JBQ "
cQuery += Iif(lAtivid, ", " + RetSqlName("JDA") + " JDA", "") // Para descricao da atividade
cQuery += " WHERE JD7.JD7_FILIAL = '" + xFilial("JD7") + "' "
cQuery += " AND JD7.JD7_CODCUR = '" + cCurso + "' "
cQuery += " AND JD7.JD7_PERLET = '" + cPerlet + "' "
cQuery += " AND JD7.JD7_HABILI = '" + cHabili + "' "
cQuery += " AND JD7.JD7_TURMA  = '" + cTurma + "' "
cQuery += " AND JD7.JD7_CODDIS = '" + cCodDis + "' "
cQuery += " AND JD7.JD7_MATPRF = '" + cMatPrf + "' "
cQuery += " AND JD7.JD7_NUMRA  = '" + cRa + "' "
cQuery += " AND JD7.D_E_L_E_T_ <> '*' "
cQuery += " AND JA2.JA2_FILIAL = '" + xFilial("JA2") + "' "
cQuery += " AND JA2.JA2_NUMRA = JD7.JD7_NUMRA "
cQuery += " AND JA2.D_E_L_E_T_ <> '*' "
cQuery += " AND JBQ.JBQ_FILIAL = '" + xFilial("JBQ") + "' "
cQuery += " AND JBQ.JBQ_CODCUR = JD7.JD7_CODCUR "
cQuery += " AND JBQ.JBQ_PERLET = JD7.JD7_PERLET "
cQuery += " AND JBQ.JBQ_HABILI = JD7.JD7_HABILI "
cQuery += " AND JBQ.JBQ_CODAVA = JD7.JD7_CODAVA "
cQuery += " AND JBQ.D_E_L_E_T_ <> '*' "
// Para descricao da atividade
If lAtivid
	cQuery += " AND JDA.JDA_FILIAL = '" + xFilial("JBQ") + "' "
	cQuery += " AND JDA.JDA_CODCUR = JD7.JD7_CODCUR "
	cQuery += " AND JDA.JDA_PERLET = JD7.JD7_PERLET "
	cQuery += " AND JDA.JDA_HABILI = JD7.JD7_HABILI "
	cQuery += " AND JDA.JDA_TURMA  = JD7.JD7_TURMA "
	cQuery += " AND JDA.JDA_CODDIS = JD7.JD7_CODDIS"
	cQuery += " AND JDA.JDA_CODAVA = JD7.JD7_CODAVA "
	cQuery += " AND JDA.JDA_ATIVID = JD7.JD7_ATIVID "
	cQuery += " AND JDA.D_E_L_E_T_ <> '*' "
Endif

OPEN QUERY cQuery ALIAS "CurHist"

Do While CurHist->( !EoF() )
	
	dbselectarea( "SYP")
	cMotivo	:= MSMM( CurHist->JD7_CODMOT )
	cCompar := Iif( CurHist->JD7_COMPAR == "1", "S", "N" )
	dDtCham := StoD(CurHist->JD7_DTCHAM)
	
	cDescSit := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = CurHist->JD7_SITUAC } )][3] ))	// descricao da situacao
	
	cConceito := AcaNot2Con(CurHist->JD7_NOTA, cCurso, cPerlet, cHabili)
	AAdd( aRet, { DTOC(STOD(CurHist->JD7_DTALTE)), CurHist->JD7_NUMRA, CurHist->JA2_NOME, CurHist->JD7_NOTA, cDescSit, cCompar, cMotivo, dDtCham, CurHist->JD7_OUTRAT, CurHist->JBQ_DESC, Iif(lAtivid, CurHist->JDA_DESC, "") } )
	
	CurHist->(DbSkip())
EndDo

CLOSE QUERY "CurHist"
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A290HisNotas³ Autor ³ Gustavo Henrique    ³ Data ³ 25/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava tabela de historico de notas (JD7) quando houver       ³±±
±±³          ³ exclusao ou alteracao de nota, compareceu ou data de 2a. 	³±±
±±³			 ³ chamada        												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A290HisNotas                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 - Opcao da ACmBrowse    								³±±
±±³          ³ EXPL1 - Se esta sendo chamada da rotina de gravacao da Web   ³±±
±±³          ³ EXPC1 - Situacao do aluno na disciplina utilizada na         ³±±
±±³          ³         gravacao a partir da Web.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGAC - Apontamento de Notas                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A290HistNotas( nOpc, lWeb, cSit, cMotivo, nNotaAtual, bOpcao, cCodAti, cMatPrf)

Local nCont			:= 0
Local nNota			:= 0
Local cMemo			:= ""
Local lGrava		:= (nOpc == 5 .or. nOpc == 3)		// Sempre .T. quando exclusao / inclusao
Local cQuery        := ""
Local cArqTrb  		:= CriaTrab(,.F.) 
Local cJBESeq		:= ""
Local lSeq          := JBE->(FieldPos("JBE_SEQ") > 0)
Local lExistJHU 	:= TCCanOpen(RetSqlName("JHU"))
Local lExistJHT 	:= TCCanOpen(RetSqlName("JHT"))


Default lWeb	   	:= .F.
Default cMotivo    	:= ""
Default nNotaAtual 	:= 0
Default bOpcao     	:= .F.
Default cCodAti		:= ""
Default cMatPrf		:= ""

If !lWeb
	
	For nCont := 1 to Len(aCols)
		
		// Caso seja alteracao soh grava quando alterar a nota, compareceu ou data 2a. chamada
		If nOpc == 4
			lGrava :=	aColsOri[nCont,GDFieldPos("JBS_NOTA")]   # aCols[nCont,GDFieldPos("JBS_NOTA")]   .or.;
			aColsOri[nCont,GDFieldPos("JBS_COMPAR")] # aCols[nCont,GDFieldPos("JBS_COMPAR")] .or.;
			aColsOri[nCont,GDFieldPos("JBS_DTCHAM")] # aCols[nCont,GDFieldPos("JBS_DTCHAM")]
		EndIf
		
		// Na exclusao sempre grava com movito igual a 'Exclusao'
		If lGrava
			
			// Criterios de arredondamento
			nNota := aCols[nCont,GDFieldPos("JBS_NOTA")]
			If ExistBlock("ACAA290A")
				nNota := U_ACAA290A(nNota) // Criterios de arredondamento
			EndIf
			
			RecLock( "JD7", .T. )
			
			JD7->JD7_FILIAL := xFilial( "JD7" )
			JD7->JD7_CODCUR := M->JBR_CODCUR
			JD7->JD7_PERLET := M->JBR_PERLET
			JD7->JD7_HABILI := M->JBR_HABILI
			JD7->JD7_TURMA  := M->JBR_TURMA
			JD7->JD7_CODDIS := M->JBR_CODDIS
			JD7->JD7_CODAVA := M->JBR_CODAVA
			JD7->JD7_MATPRF := M->JBR_MATPRF
			JD7->JD7_NUMRA  := aCols[nCont,GDFieldPos("JBS_NUMRA"  )]
			JD7->JD7_DTALTE := MsDate()
			JD7->JD7_HORA   := Time()
			JD7->JD7_NOTA   := nNota
			JD7->JD7_SITUAC := aCols[nCont,GDFieldPos("JBS_SITUAC" )]
			JD7->JD7_COMPAR := aCols[nCont,GDFieldPos("JBS_COMPAR" )]
			JD7->JD7_DTCHAM := aCols[nCont,GDFieldPos("JBS_DTCHAM" )]
			JD7->JD7_OUTRAT := aCols[nCont,GDFieldPos("JBS_OUTRAT" )]
			JD7->JD7_USUA   := SubStr(cUsuario,7,15)
			JD7->JD7_ATIVID	:= cCodAti
			
			cMemo := aCols[nCont,GDFieldPos("JBS_MOTALT")]
			
			// Exclusao
			MSMM(,TamSx3("JD7_MOTALT")[1],,If( nOpc == 5, STR0023, If( nOpc == 3 , STR0025, cMemo) ),1,,,"JD7","JD7_CODMOT")
			
			JD7->( MsUnlock() )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nos casos de Exclusão efetua a gravação dos Logs para todos os³
			//³Alunos Da Turma Correspondente                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if nOpc == 5
				if lExistJHT .and. lExistJHU
					nLenSX8 := GetSX8Len()  
					cJBESeq := ACSequence(aCols[nCont,GDFieldPos("JBS_NUMRA")], M->JBR_CODCUR, M->JBR_PERLET, M->JBR_TURMA, M->JBR_HABILI, .F.)
					JBE->( dbSetOrder(1) )
					JBE->( dbSeek( xFilial("JBE")+aCols[nCont,GDFieldPos("JBS_NUMRA")]+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA + IIf(lSeq, cJBESeq, "") ) )
					
					RecLock( "JHT", .T. )
					JHT->JHT_FILIAL	:= xFilial("JHT")
					JHT->JHT_NUM	:= GetSXENum( "JHT", "JHT_NUM" )
					JHT->JHT_TIPO	:= "309"
					JHT->JHT_NUMRA	:= aCols[nCont,GDFieldPos("JBS_NUMRA")]
					JHT->JHT_CODCUR	:= M->JBR_CODCUR
					JHT->JHT_PERLET	:= M->JBR_PERLET
					JHT->JHT_HABILI	:= M->JBR_HABILI
					JHT->JHT_TURMA	:= M->JBR_TURMA
					JHT->JHT_DATA	:= Date()
					JHT->JHT_HORA	:= Time()
					JHT->JHT_USER	:= cUserName
					JHT->JHT_NUMREQ	:= Space(Tamsx3("JBH_NUM")[1])
					JHT->JHT_CURDES	:= Space(Tamsx3("JBE_CODCUR")[1])
					JHT->JHT_PERDES	:= Space(Tamsx3("JBE_PERLET")[1])
					JHT->JHT_HABDES	:= Space(Tamsx3("JBE_HABILI")[1])
					JHT->JHT_TURDES	:= Space(Tamsx3("JBE_TURMA")[1])
					if JBE->( Found() )
						JHT->JHT_BEATIV	:= JBE->JBE_ATIVO
						JHT->JHT_BESITU	:= JBE->JBE_SITUAC
						JHT->JHT_BETIPO	:= JBE->JBE_TIPO
					endif
					JHT->( MSUnlock() )
					
					while GetSX8Len() > nLenSX8
						ConfirmSX8()
					end
					
					cQuery := "Select Min( JHU_SEQDIS ) SEQ "
					cQuery += "  from "
					cQuery += RetSQLName("JHT") + " JHT, "
					cQuery += RetSQLName("JHU") + " JHU "
					cQuery += " where JHT_FILIAL = '" + xFilial("JHT") + "' and JHT.D_E_L_E_T_ = ' '"
					cQuery += "   and JHU_FILIAL = '" + xFilial("JHU") + "' and JHU.D_E_L_E_T_ = ' '"
					cQuery += "   and JHT_NUM    = JHU_NUM "
					cQuery += "   and JHT_NUMRA  = '" + aCols[nCont,GDFieldPos("JBS_NUMRA")] + "' "
					cQuery += "   and JHT_CODCUR = '" + M->JBR_CODCUR + "' "
					cQuery += "   and JHT_PERLET = '" + M->JBR_PERLET + "' "
					cQuery += "   and JHT_HABILI = '" + M->JBR_HABILI + "' "
					cQuery += "   and JHT_TURMA  = '" + M->JBR_TURMA + "' "
					cQuery += "   and JHU_CODDIS = '" + M->JBR_CODDIS + "' "
					cArqTrb	:= CriaTrab(,.F.)
					dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cArqTrb, .F., .F. )
					
					if (cArqTrb)->( !eof() .and. !Empty( SEQ ) )
						cSeq := StrZero( Val( (cArqTrb)->SEQ ) - 1, TamSX3("JHU_SEQDIS")[1] )
					else
						cSeq := Repl( "9", TamSX3("JHU_SEQDIS")[1] )
					endif
					
					(cArqTrb)->( dbCloseArea() )
					
					RecLock( "JHU", .T. )
					JHU->JHU_FILIAL	 := xFilial("JHU")
					JHU->JHU_NUM	 := JHT->JHT_NUM
					JHU->JHU_CODDIS	 := M->JBR_CODDIS
					JHU->JHU_SEQDIS	 := cSeq
					JHU->JHU_C7SITD	 := Posicione("JC7",4,xFilial("JC7")+aCols[nCont,GDFieldPos("JBS_NUMRA")]+M->JBR_CODCUR+M->JBR_CODDIS,"JC7_SITDIS")
					JHU->JHU_C7SITU	 := Posicione("JC7",4,xFilial("JC7")+aCols[nCont,GDFieldPos("JBS_NUMRA")]+M->JBR_CODCUR+M->JBR_CODDIS,"JC7_SITUAC")
					if JHU->( FieldPos("JHU_NOTANT") ) > 0
						JHU->JHU_NOTANT  := nNota
					endif
					if JHU->( FieldPos("JHU_TPNOTA") ) > 0
						JHU->JHU_TPNOTA  := "Exclusao"
					endif
					JHU->( msUnlock() )
				endif
			endif
			
		EndIf
		
	Next nCont
	
Else
	
	RecLock( "JD7", .T. )
	
	If Empty(cCodAti)
		// Criterios de arredondamento
		nNota := JBS->JBS_NOTA
		If ExistBlock("ACAA290A")
			nNota := U_ACAA290A(nNota, JBS->JBS_CODCUR, JBS->JBS_PERLET, JBS->JBS_HABILI)
		EndIf
		JD7->JD7_FILIAL := xFilial( "JD7" )
		JD7->JD7_CODCUR := JBS->JBS_CODCUR
		JD7->JD7_PERLET := JBS->JBS_PERLET
		JD7->JD7_HABILI := JBS->JBS_HABILI
		JD7->JD7_TURMA  := JBS->JBS_TURMA
		JD7->JD7_CODDIS := JBS->JBS_CODDIS
		JD7->JD7_CODAVA := JBS->JBS_CODAVA
		JD7->JD7_MATPRF := JBS->JBS_MATPRF
		JD7->JD7_NUMRA  := JBS->JBS_NUMRA
		JD7->JD7_DTALTE := MsDate()
		JD7->JD7_HORA   := Time()
		if ! bOpcao
			JD7->JD7_NOTA   := nNota
		else
			JD7->JD7_NOTA   := nNotaAtual
		endif
		JD7->JD7_SITUAC := cSit
		JD7->JD7_COMPAR := JBS->JBS_COMPAR
		JD7->JD7_DTCHAM := JBS->JBS_DTCHAM
		JD7->JD7_OUTRAT := JBS->JBS_OUTRAT
		JD7->JD7_USUA   := "" // SubStr(cUsuario,7,15)
		JD7->JD7_ATIVID	:= cCodAti
	Else
		
		// Criterios de arredondamento
		nNota := JDC->JDC_NOTA
		If ExistBlock("ACAA290A")
			nNota := U_ACAA290A(nNota, JDC->JDC_CODCUR, JDC->JDC_PERLET, JDC->JDC_HABILI)
		EndIf
		JD7->JD7_FILIAL := xFilial( "JD7" )
		JD7->JD7_CODCUR := JDC->JDC_CODCUR
		JD7->JD7_PERLET := JDC->JDC_PERLET
		JD7->JD7_HABILI := JDC->JDC_HABILI
		JD7->JD7_TURMA  := JDC->JDC_TURMA
		JD7->JD7_CODDIS := JDC->JDC_CODDIS
		JD7->JD7_CODAVA := JDC->JDC_CODAVA
		JD7->JD7_MATPRF := cMatPrf
		JD7->JD7_NUMRA  := JDC->JDC_NUMRA
		JD7->JD7_DTALTE := MsDate()
		JD7->JD7_HORA   := Time()
		if ! bOpcao
			JD7->JD7_NOTA   := nNota
		else
			JD7->JD7_NOTA   := nNotaAtual
		endif
		JD7->JD7_SITUAC := cSit
		JD7->JD7_COMPAR := JDC->JDC_COMPAR
		JD7->JD7_DTCHAM := JDC->JDC_DTCHAM
		JD7->JD7_OUTRAT := JDC->JDC_OUTRAT
		JD7->JD7_USUA   := "" // SubStr(cUsuario,7,15)
		JD7->JD7_ATIVID	:= cCodAti
	Endif
	
	MSMM(,TamSx3("JD7_MOTALT")[1],,If( nOpc == 5, STR0023, If( nOpc == 3 , STR0025, cMotivo) ),1,,,"JD7","JD7_CODMOT")
	
	JD7->( MsUnlock() )
	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A290VldData ³ Autor ³ Marco Aurelio       ³ Data ³ 08/08/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se a data informada como substitutiva nao e maior que ³±±
±±³          ³ a data final do periodo do curso vigente.                	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A290VldData                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                             									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGAC - Apontamento de Notas                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A290VldData()
Local lRet := .t.	// Conteudo de retorno

dbSelectArea("JAR")
dbSetOrder(1)    // JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI

If dbSeek( xFilial("JAR") +M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI)
	
	If  ( &(ReadVar())<JAR->JAR_DATA1 ) .or. ( &(ReadVar())>JAR->JAR_DATA2 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Esta data esta fora do periodo de aula deste curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA290_05")
		
		lRet := .f.
		
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA290Pes ³ Autor ³ Rafael Rodrigues      ³ Data ³ 22/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa personalizada de Apontamento de Notas             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA290Pes(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA290Pes                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA290Pes(cAlias,nReg,nOpc)
local nOpcA
local oDlg, oOrdem, oChave, oBtOk, oBtCan, oBtPar
local cOrdem
local cChave	:= Space(255)
local aOrdens	:= {}
local aBlocks	:= {}
local nOrder	:= 1

SIX->( dbSetOrder(1) )
SIX->( dbSeek(cAlias) )

while SIX->( !eof() .and. INDICE == cAlias )
	
	aAdd( aOrdens, Capital( SIXDescricao() ) )
	aAdd( aBlocks, &("{ || "+cAlias+"->(dbSetOrder("+Str(nOrder,2,0)+")), "+cAlias+"->(dbSeek(xFilial('"+cAlias+"')+Rtrim(cChave))) }") )
	
	nOrder++
	
	SIX->( dbSkip() )
end

aAdd( aOrdens, Capital( STR0024 ) )
aAdd( aBlocks, &("{ || "+cAlias+"->(dbSetOrder(1)), "+cAlias+"->(dbSeek(xFilial('"+cAlias+"')+Posicione('JAH',2,xFilial('JAH')+Rtrim(cChave),'JAH_CODIGO')))}") )

define msDialog oDlg title STR0001 from 00,00 TO 100,500 pixel

@ 005, 005 combobox oOrdem var cOrdem items aOrdens size 210,08 of oDlg pixel
@ 020, 005 msget oChave var cChave size 210,08 of oDlg pixel

define sButton oBtOk  from 05,218 type 1 action (nOpcA := 1, oDlg:End()) enable of oDlg pixel
define sButton oBtCan from 20,218 type 2 action (nOpcA := 0, oDlg:End()) enable of oDlg pixel
define sButton oBtPar from 35,218 type 5 when .F. of oDlg pixel

activate msdialog oDlg center

if nOpcA == 1
	
	for nOrder := 1 to len(aOrdens)
		if aOrdens[ nOrder ] == cOrdem
			Eval( aBlocks[ nOrder ] )
		endif
	next i
	
endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A290VerCon     ³ Autor ³ Marco Aurelio   ³ Data ³ 11/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o campo JBS_CONCEI pode ser editado conforme   ³±±
±±³          ³ criterio de avaliacao determinado no periodo do curso.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A290VerCon()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Academico - Chamado a partir do X3_WHEN do campo JBR_CONCEI³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A290VerCon()
Local lRet := .f.

If lConceito // Se nao for conceito
	lRet := .t.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca290Filtro ³ Autor ³ Marcos Aurelio    ³ Data ³ 13/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz um filtro no F3 usado no codigo de avaliacao no        ³±±
±±³          ³ Apontamento de Notas.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca290Filtro()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca290Filtro()
Local cRet := xFilial("JBQ")

if FunName() == "ACAA750"
	cRet += M->JD9_CODCUR+M->JD9_PERLET+M->JD9_HABILI
elseif FunName() == "ACAA760"
	cRet += M->JDB_CODCUR+M->JDB_PERLET+M->JDB_HABILI
elseif FunName() == "ACAA590"
	cRet += M->JCG_CODCUR+M->JCG_PERLET+M->JCG_HABILI
elseif FunName() == "ACAA540" .or. FunName() == "ACAA241"
	cRet += M->JBU_CODCUR+M->JBU_PERLET+M->JBU_HABILI
elseif Type("M->JBR_CODCUR+M->JBR_PERLET") == "C"
	cRet += M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI
endif

Return cRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA290TOk³ Autor ³ Marco Aurelio         ³ Data ³ 17/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida todas as linhas da Getdados                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA290TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA290                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA290TOk()
Local lRet	    := .T.  // Conteudo de retorno
Local nInd	    := 0    // Incremental de laco For/Next
Local lGrvZero	:= GetNewPar( "MV_ACAPTZR", .T. )
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpEsp	:= {}
Local nPosCon 	:= 0

JBQ->( dbSetOrder( 3 ) )
JBQ->( dbSeek( xFilial("JBQ")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA ) )

if JBQ->JBQ_ATIVID = "1"
	Aviso( STR0026, STR0035, {"Ok"} )	//"A avaliação têm atividade(s) e seu lançamento ou alterações devem ser efetuados pela rotina de Apontamento de Notas por Atividade !"
	lRet := .F.
endif

//Se o parametro MV_ACAPTZR for .F., deve-se validar as notas de conceito digitadas se estão preenchidas.
If lRet .And. !lGrvZero .And. lConceito
	nPosCon	:= Ascan( aHeader, {|x| AllTrim(x[2]) == "JBS_CONCEI"})
	For nInd:=1 To Len(aCols)
		If  !GDDeleted(nInd) .and. !(aCols[nInd][GDFieldPos("JBS_SITUAC")] $ "7/8/9/A") .And. Empty(aCols[nInd][nPosCon])
			// Espanhol
			Aadd(aHelpEsp,"")
			// Portugues
			Aadd(aHelpPor,"Nota Conceito deve ser informada ")
			Aadd(aHelpPor,"para todos os alunos.")
			// Ingles    
			Aadd(aHelpEng,"")
			PutHelp("P"+"ACAA290_06",aHelpPor,aHelpEng,aHelpEsp,.T.)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nota Conceito deve ser informada para todos os alunos. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Help(" ",1,"ACAA290_06")	
			lRet := .F.			
			Exit
		EndIf
	Next
EndIf

Return lRet


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A290Concei³ Autor ³ Marco Aurelio         ³ Data ³ 17/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o criterio de avaliacao do curso eh conceito    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A290Concei()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A290Concei()
Local lRet := .T.  // Conteudo de retorno

If Posicione("JAR",1,xFilial("JAR")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI,"JAR_CRIAVA") == "2" // Se for conceito
	lConceito := .t.
	cEqvCon   := Posicione("JAR",1,xFilial("JAR")+M->JBR_CODCURr+M->JBR_PERLET+M->JBR_HABILI,"JAR_EQVCON")
Else
	lConceito := .f.
EndIf

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³AcaGrvINot³ Autor ³ Harley Cabral         ³ Data ³ 04/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Executa a gravaçao do item de nota verificando se esta deve ³±±
±±³          ³ser gravada no JBS (item de nota por avaliacao) ou na JCS   ³±±
±±³          ³(item de nota por atividade)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³AcaGrvINot( cCodCur, cPerlet, cTurma, cCodDis, cCodAva,     ³±±
±±³          ³cCodAti, cNumRa,cMatPrf, cOutCur, dDtCham, cMotAlt, nNota,  ³±±
±±³          ³ cCompar)³                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodcur  - Codigo do Curso Vigente                         ³±±
±±³          ³ cPerlet  - Codigo do Periodo Letivo                        ³±±
±±³          ³ cTurma   - Codigo da turma                                 ³±±
±±³          ³ cCodDis  - Código da Disciplina                            ³±±
±±³          ³ cCodAva  - Código da Avaliação                             ³±±
±±³          ³ cCodAti  - Código da Atividade                             ³±±
±±³          ³ cNumRa   - Código do RA do aluno                           ³±±
±±³          ³ cMatPrf  - Código da Matricula do professor                ³±±
±±³          ³ cOutCur  - 1=regular, 2=outro curso                        ³±±
±±³          ³ dDtCham  - Data da segunda chamada                         ³±±
±±³          ³ cMotAlt  - Código do motivo da alteracao                   ³±±
±±³          ³ nNota    - Nota do aluno                                   ³±±
±±³          ³ cCompar  - 1=compareceu, 2=nao compareceu                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaGrvINot( cCodCur, cPerlet, cTurma, cCodDis, cCodAva, cCodAti, cNumRa, cMatPrf, cOutCur, dDtCham, cMotAlt, nNota, cCompar, cRetop, cHabili)
Local lRet := .F.
Local cSit := ""
Local cTexto := ""
Default cHabili := ""

If ExistBlock("ACAA290A")
	// Criterios de arredondamento
	nNota := U_ACAA290A(nNota, cCodCur, cPerlet, cHabili)
EndIf

// Lançamento de nota por avaliação
If Empty(cCodAti)
	DbSelectArea("JBS")
	DbSetOrder(1)
	If DbSeek(xFilial("JBS")+ PadR(cCodCur, TamSx3("JBS_CODCUR")[1])+ PadR(cPerlet, TamSx3("JBS_PERLET")[1])+ PadR(cHabili, TamSx3("JBS_HABILI")[1])+ PadR(cTurma, TamSx3("JBS_TURMA")[1])+ PadR(cCodDis, TamSx3("JBS_CODDIS")[1])+ PadR(cCodAva, TamSx3("JBS_CODAVA")[1])+ cNumRa)
		RecLock("JBS", .F.)
	Else
		RecLock("JBS", .T.)
		JBS->JBS_DTAPON := MsDate()
	Endif
	JBS->JBS_FILIAL := xFilial("JBS")
	JBS->JBS_NUMRA  := cNumRa
	JBS->JBS_CODCUR := cCodCur
	JBS->JBS_PERLET := cPerlet
	JBS->JBS_HABILI := cHabili
	JBS->JBS_TURMA  := cTurma
	JBS->JBS_CODDIS := cCodDis
	JBS->JBS_MATPRF := cMatPrf
	JBS->JBS_CODAVA := cCodAva
	JBS->JBS_OUTRAT := IIf(cOutCur == "1","2","1")
	JBS->JBS_COMPAR := cCompar
	
	JC7->( dbSetOrder( 4 ) )
	if ( JC7->( dbSeek( xFilial( "JC7" ) + cNumRA + cCodCur + cCodDis + cPerLet + cHabili ) ) )
		cSit := JC7->JC7_SITUAC
	endif
	
	if !Empty(dDtCham)
		JBS->JBS_DTCHAM := dDtCham
	else
		JBS->JBS_DTCHAM := IIf(valtype(dDtCham) == "D" , dDtCham, ctod( Space(8) ) )
	Endif
	
	JBS->JBS_NOTA	:= nNota
	JBS->JBS_CONCEI	:= AcaNot2Con(nNota, cCodCur, cPerlet, cHabili)
	
	If !Empty(cMotAlt)
		// Gravo o historico da nota (LOG JD7). Apenas se for alteração
		cTexto := MSMM(cMotAlt)  
		If JBS->(Found())
			MSMM(JBS->JBS_CODMOT,TamSx3("JBS_MOTALT")[1],,cTexto,1,,,"JBS","JBS_CODMOT")
		Else
			MSMM(,TamSx3("JBS_MOTALT")[1],,cTexto,1,,,"JBS","JBS_CODMOT")		
		EndIf	

		
		If cRetop $ "2A"
			// grava nota anterior
			A290HistNotas( 0, .T., cSit, cTexto, nNota,.T. )
		EndIf
	Else
		cTexto := " *** ALTERADO PARA ESTE VALOR *** "
		A290HistNotas( 3, .T., cSit, cTexto, nNota, .T. )
	EndIf
	
	JBS->( MsUnLock() )
	
	lRet := .t.
	
	// Lançamento de nota por atividade
Else
	
	JC7->( dbSetOrder( 4 ) )
	if ( JC7->( dbSeek( xFilial( "JC7" ) + cNumRA + cCodCur + cCodDis + cPerLet + cHabili ) ) )
		cSit := JC7->JC7_SITUAC
	endif
	
	DbSelectArea("JDC")
	DbSetOrder(1)
	RecLock("JDC", !DbSeek(xFilial("JDC")+PadR(cCodCur, TamSx3("JDC_CODCUR")[1])+PadR(cPerlet, TamSx3("JDC_PERLET")[1])+PadR(cHabili, TamSx3("JDC_HABILI")[1])+PadR(cTurma,  TamSx3("JDC_TURMA")[1])+PadR(cCodDis, TamSx3("JDC_CODDIS")[1])+PadR(cCodAva, TamSx3("JDC_CODAVA")[1])+PadR(cCodAti, TamSx3("JDC_ATIVID")[1])+PadR(cNumra, TamSx3("JDC_NUMRA")[1])))
	JDC->JDC_FILIAL := xFilial("JDC")
	JDC->JDC_NUMRA  := cNumRa
	JDC->JDC_CODCUR := cCodCur
	JDC->JDC_PERLET := cPerlet
	JDC->JDC_HABILI := cHabili
	JDC->JDC_TURMA  := cTurma
	JDC->JDC_CODDIS := cCodDis
	JDC->JDC_CODAVA := cCodAva
	JDC->JDC_ATIVID := cCodAti
	JDC->JDC_OUTRAT := IIf(cOutCur == "1","2","1")
	JDC->JDC_COMPAR := cCompar
	JDC->JDC_NOTA   := nNota
	JDC->JDC_CONCEI	:= AcaNot2Con(nNota, cCodCur, cPerlet, cHabili)
	
	If !Empty(cMotAlt)
		// JBS->JBS_DTCHAM := dDtCham
		// Gravo o historico da nota (LOG JD7). Apenas se for alteração
		cTexto := MSMM(cMotAlt)
		If JDC->(Found())
			MSMM(JDC->JDC_CODMOT,TamSx3("JDC_MOTALT")[1],,cTexto,1,,,"JDC","JDC_CODMOT")
		Else
			MSMM(,TamSx3("JDC_MOTALT")[1],,cTexto,1,,,"JDC","JDC_CODMOT")		
		EndIf	
		
		
		If cRetop $ "2A"
			// grava nota anterior
			A290HistNotas( 0, .T., cSit, cTexto, nNota, .T., cCodAti, cMatPrf)
		EndIf
	Else
		cTexto := " *** ALTERADO PARA ESTE VALOR *** "
		A290HistNotas( 3, .T., cSit, cTexto, nNota, .T., cCodAti, cMatPrf)
	EndIf
	
	JDC->( MsUnLock() )
	lRet := .t.
	
Endif

if ExistBlock( "AC290Job" )
	ExecBlock( "AC290Job", .F., .F., if( Empty(cCodAti), "JBS", "JDC" ) )
endif

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³AcaGrvCNot³ Autor ³ Harley Cabral         ³ Data ³ 04/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Executa a gravaçao do cabecalho de nota verificando se esta ³±±
±±³          ³deve ser gravada no JBR (cabecalho de nota por avaliacao) ou³±±
±±³          ³ na JDB( cabecalho de nota por atividade)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³AcaGrvCNot( cCodCur, cPerlet, cTurma, cCodDis, cCodAva,     ³±±
±±³          ³ cCodAti, cMatPrf )                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodcur  - Codigo do Curso Vigente                         ³±±
±±³          ³ cPerlet  - Codigo do Periodo Letivo                        ³±±
±±³          ³ cTurma   - Codigo da turma                                 ³±±
±±³          ³ cCodDis  - Código da Disciplina                            ³±±
±±³          ³ cCodAva  - Código da Avaliação                             ³±±
±±³          ³ cCodAti  - Código da Atividade                             ³±±
±±³          ³ cMatPrf  - Código da Matricula do professor                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaGrvCNot(cCodCur, cPerlet, cTurma, cCodDis, cCodAva, cCodAti, cMatPrf, cHabili, cSubTur )
Local lRet := .f.
Local lSubTur1  := JBR->( FieldPos( 'JBR_SUBTUR' ) ) > 0
Local lSubTur2  := JDB->( FieldPos( 'JDB_SUBTUR' ) ) > 0
Default cHabili := ""
Default cSubTur := ""

// Lançamento de nota por avaliação
If Empty(Alltrim(cCodAti))
	DbSelectArea("JBR")
	DbSetOrder(1)
	RecLock("JBR", !dbSeek(xFilial("JBR")+cCodCur+cPerlet+cHabili+cTurma+cCodDis+cCodAva + If( !Empty( cSubTur ), cSubTur, "" ) ) )
	JBR->JBR_FILIAL := xFilial("JBR")
	JBR->JBR_CODCUR := cCodCur
	JBR->JBR_PERLET := cPerlet
	JBR->JBR_HABILI := cHabili
	JBR->JBR_TURMA  := cTurma
	JBR->JBR_CODAVA := cCodAva
	JBR->JBR_CODDIS := cCodDis
	JBR->JBR_MATPRF := cMatPrf
	If lSubTur1
		JBR->JBR_SUBTUR := cSubTur
	EndIf
	JBR->( MSUnlock() )
	lRet := .t.
	
	// Lançamento de nota por atividade
Else
	DbSelectArea("JDB")
	DbSetOrder(1) // JDB_FILIAL+JDB_CODCUR+JDB_PERLET+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID
	RecLock("JDB", !dbSeek(xFilial("JDB")+cCodCur+cPerlet+cHabili+cTurma+cCodDis+cCodAva+cCodAti + If( !Empty( cSubTur ), cSubTur, "" ) ) )
	JDB->JDB_FILIAL := xFilial("JDB")
	JDB->JDB_CODCUR := cCodCur
	JDB->JDB_PERLET := cPerlet
	JDB->JDB_HABILI := cHabili
	JDB->JDB_TURMA  := cTurma
	JDB->JDB_CODAVA := cCodAva
	JDB->JDB_CODDIS := cCodDis
	JDB->JDB_ATIVID	:= cCodAti
	If lSubTur2
		JDB->JDB_SUBTUR := cSubTur
	EndIf
	JDB->( MSUnlock() )
	lRet := .t.
Endif
Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³AcaLanJBS ³ Autor ³ Harley Cabral         ³ Data ³ 05/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se o aluno ja recebeu nota para todas as atividades³±±
±±³          ³caso positivo calcula a media das atividades e lanca na ava ³±±
±±³          ³ liacao (JBR, JBS)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³AcaLanJBS( cCodCur, cPerlet, cTurma, cCodDis, cCodAva,      ³±±
±±³          ³ cMatPrf                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodcur  - Codigo do Curso Vigente                         ³±±
±±³          ³ cPerlet  - Codigo do Periodo Letivo                        ³±±
±±³          ³ cTurma   - Codigo da turma                                 ³±±
±±³          ³ cCodDis  - Código da Disciplina                            ³±±
±±³          ³ cCodAva  - Código da Avaliação                             ³±±
±±³          ³ cMatPrf  - Código da Matricula do professor                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando A. ³24/08/07³128229³Altera feita para caso o cliente utilizar ³±±
±±³            ³        ³      ³subturma filtrar pelo indice 6 da tabela  ³±±
±±³            ³        ³      ³JDA e caso não,filtrar pelo indice 1.     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaLanJBS(cCodCur, cPerlet, cTurma, cCodDis, cCodAva, cMatPrf, cNumRa, cOutTrat, cHabili, cSubTur)

Local aAtivids		:= {}
Local cEqvCon		:= ""
Local lFezTodas		:= .T.
Local nNota			:= 0
Local nNotas		:= 0
Local nPesos		:= 0
Local j         	:= 0
Local lConceito		:= .F.
Local lConsNCA  	:= JDA->( FieldPos( "JDA_CONSNC" ) # 0 )	// Indica se existe o campo "Considera Nao Compareceu ?" para atividade
Local lAC760VerAt	:= ExistBlock("AC760VerAt")
Local nTotnota		:= 0 //-- Variavel utilizada pelo P.E. AC760VERAT/AC760CALCM, responsavel pelo calculo de media aritmetica
Local nTotaval		:= 0 //-- Variavel utilizada pelo P.E. AC760VERAT/AC760CALCM, responsavel pelo calculo de media aritmetica
Local lSubTurma 	:= JDB->( FieldPos( "JDB_SUBTUR" ) ) > 0 .AND. JDA->( FieldPos( "JDA_SUBTUR" ) ) > 0 
Local cSeekJDA	 	:= ""	

Default cHabili 	:= ""
Default cSubTur 	:= ""

If Posicione("JAR",1,xFilial("JAR") + cCodCur + cPerlet + cHabili , "JAR_CRIAVA") == "2" // Se for conceito
	cEqvCon   := Posicione("JAR", 1 ,xFilial("JAR") + cCodCur + cPerlet + cHabili, "JAR_EQVCON")
	lConceito := .t.
Else
	lConceito := .f.
EndIf                 

If lSubTurma
	cSubtur := Padr(cSubtur,TamSX3("JDA_SUBTUR")[1])  
Endif

JDC->( dbSetOrder(1) )
If lSubturma
	JDA->( dbSetOrder(6) ) //JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA+JDA_SUBTUR+JDA_ATIVID
	cSeekJDA := xFilial("JDA") + cCodCur + cPerLet + cHabili + cTurma + cCodDis + cCodAva + cSubTur
Else
	JDA->( dbSetOrder(1) ) //JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA+JDA_ATIVID
	cSeekJDA :=  xFilial("JDA") + cCodCur + cPerLet + cHabili + cTurma + cCodDis + cCodAva    
EndIf	

JDA->( dbSeek( cSeekJDA ) )
While JDA->( !Eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA + IIf(lSubTurma, JDA_SUBTUR, "")) == xFilial("JDA") + cCodCur + cPerLet + cHabili + cTurma + cCodDis + cCodAva + if(lSubturma,cSubtur,"")

	JDC->( dbSeek( xFilial("JDC") + cCodCur + cPerLet + cHabili + cTurma + cCodDis + cCodAva + JDA->JDA_ATIVID + cNumRA ) )
	
	If ! (JDC->( Found() ) .And. JDC->JDC_COMPAR == "2" .And. ( lConsNCA .And. JDA->JDA_CONSNC == "2" ) )
		if JDA->JDA_TIPO != "2" .or. cOutTrat != "1"
			aAdd( aAtivids, {JDA->JDA_ATIVID, JDA->JDA_PESO, JDA->JDA_TIPO, If(lConsNCA,JDA->JDA_CONSNC,"1")} )
		endif
	EndIf
	
	JDA->( dbSkip() )
	
EndDo

// ************
//  trecho de fonte tirado de ACA760Grv, verificar possibilidade de integração
// ************
If !Empty( aAtivids )
	
	for j := 1 to len( aAtivids )
		lFezTodas := lFezTodas .and. JDC->( DbSeek( xFilial("JDC") + cCodCur + cPerlet + cHabili + cTurma + cCodDis + cCodAva + aAtivids[j,1] + cNumRa) )

		JDB->( dbSetOrder(1) )//JDB_FILIAL+JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID+JDB_SUBTUR
		JDB->( dbSeek( xFilial("JDB") + cCodCur + cPerLet + cHabili + cTurma +cCodDis+ cCodAva + aAtivids[j,1] + IIf(lSubTurma, cSubTur, "") ) )		
		if lFezTodas .And. ! (aAtivids[j,4] == "2" .And. JDC->JDC_COMPAR == "2") .And. If( lAC760VerAt, U_Ac760VerAt(aAtivids[j,1], @nTotnota, @nTotaval), .T. )
			nNotas += ( JDC->JDC_NOTA * aAtivids[j,2] )
			nPesos += aAtivids[j,2]
		endif
		
	next j
	
	if lFezTodas		// Grava o apontamento no JBS.
		
		// Verifica se ainda nao existe cabecalho para estes apontamentos no JBR e cria se necessario.
		JBR->( dbSetOrder(1) )
		if JBR->( !dbSeek(xFilial("JBR") + cCodCur + cPerLet + cHabili + cTurma + cCodDis + cCodAva + If( !Empty( cSubTur ), cSubTur, "" )) )
			RecLock("JBR", .T.)
			JBR->JBR_FILIAL	:= xFilial("JBR")
			JBR->JBR_CODCUR	:= cCodCur
			JBR->JBR_PERLET	:= cPerLet
			JBR->JBR_HABILI	:= cHabili
			JBR->JBR_TURMA	:= cTurma
			JBR->JBR_CODAVA	:= cCodAva
			JBR->JBR_CODDIS	:= cCodDis
			JBR->JBR_MATPRF	:= cMatPrf
			If lSubTurma
				JBR->JBR_SUBTUR := cSubTur
			EndIf
			JBR->( msUnlock() )
		Endif
		
		JBS->( dbSetOrder(1) )	// JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
		JBS->( dbSeek(xFilial("JBS") + cCodCur + cPerlet + cHabili + cTurma + cCodDis + cCodAva + cNumRa) )
		
		RecLock("JBS", JBS->( !Found() ))
		
		if JBS->( !Found() )
			JBS->JBS_FILIAL := xFilial("JBS")
			JBS->JBS_CODCUR := cCodCur
			JBS->JBS_PERLET := cPerlet
			JBS->JBS_HABILI := cHabili
			JBS->JBS_TURMA  := cTurma
			JBS->JBS_CODDIS := cCodDis
			JBS->JBS_MATPRF := cMatPrf
			JBS->JBS_CODAVA := cCodAva
			JBS->JBS_NUMRA	:= cNumRa
			JBS->JBS_DTAPON := MsDate()
		endif
		
		nNota := nNotas / nPesos
		
		If ExistBlock("ACAA290A")
			nNota := U_ACAA290A(nNota, cCodCur, cPerLet, cHabili) // Criterios de arredondamento
		EndIf

		nNota := IIf(ExistBlock("AC760Calcm"), U_AC760Calcm(nNotas, nPesos, @nTotnota, @nTotaval), nNota)
				
		If ExistBlock("ACAA760N")
			nNota := U_ACAA760N(nNota) // Criterios de arredondamento
		EndIf
		
		JBS->JBS_DTCHAM	:= ctod( Space(8) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso Criterio de Avaliacao for por conceito grava media da tabela de equivalencia ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lConceito
			
			JDF->( DbSetOrder(1) )
			JDF->( dbSeek(xFilial("JDF") + cEqvCon) )
			
			While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF") + cEqvCon .And. JDF->(!Eof())
			
				If (nNota >= JDF->JDF_NOTINI) .and. (nNota <= JDF->JDF_NOTFIN)
					nNota := JDF->JDF_NOTAPO
					Exit
				EndIf
				JDF->(dbSkip())
				
			Enddo
			
		EndIf
			
		If lConceito
			JBS->JBS_CONCEI := JDF->JDF_CONCEI
		EndIf
		
		JBS->JBS_NOTA	:= nNota
		JBS->JBS_COMPAR	:= "1"
		JBS->JBS_OUTRAT	:= cOutTrat
		
		JBS->( msUnlock() )
		
	Endif
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC290VldPrºAutor  ³Rafael Rodrigues    º Data ³  02/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o professor informado no apontamento de notas.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC290VldPr( cMatPrf )
Local lRet := .F.

Default cMatPrf := &( ReadVar() )

JBL->( dbSetOrder(1) )	//JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
JBL->( dbSeek( xFilial("JBL")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS ) )
while !lRet .and. JBL->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS ) == xFilial("JBL")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS
	lRet := JBL->JBL_MATPRF == cMatPrf
	JBL->( dbSkip() )
end

if !lRet
	Aviso( STR0026, STR0028, {"Ok"} )
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC290CMA  ºAutor  ³Rafael Rodrigues    º Data ³ 16/Fev/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ja existe todos os apontamentos para este aluno º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC290CMA( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cDiscip )
Local lRet	:= .F.
Local cTipo	:= Posicione("JAS", 2, xFilial("JAS")+cCodCur+cPerLet+cHabili+cDiscip, "JAS_TIPNOT" )
Local cTrb	:= CriaTrab(,.F.)
Local cQuery 
Local cTip  := Posicione("JBQ", 1, xFilial("JBQ")+cCodCur+cPerLet+cHabili, "JBQ_TIPO" )
cQuery := "select count(*) QUANT "
cQuery += "  from "+RetSQLName("JBQ")+" JBQ "
cQuery += " where JBQ_FILIAL = '"+xFilial("JBQ")+"' "
cQuery += "   and JBQ_CODCUR = '"+cCodCur+"' " 
cQuery += "   and JBQ_PERLET = '"+cPerLet+"' "
cQuery += "   and JBQ_HABILI = '"+cHabili+"' "
if cTipo == "1"
	cQuery += "   and JBQ_TIPO = '4' "
else
	cQuery += "   and JBQ_TIPO in ('1','3') "
endif 
If JAS->JAS_TIPNOT == "2"
	cQuery += "   and JBQ_ATIVID = '2' "  
Endif
cQuery += "   and JBQ_CODAVA not in "
cQuery += "     ( select JBS_CODAVA "
cQuery += "         from "+RetSQLName("JBS")+" JBS "
cQuery += "        where JBS_FILIAL = '"+xFilial("JBS")+"' "
cQuery += "          and JBS_NUMRA  = '"+cNumRA+"' "
cQuery += "          and JBS_CODCUR = JBQ_CODCUR "
cQuery += "          and JBS_PERLET = JBQ_PERLET "
cQuery += "          and JBS_HABILI = JBQ_HABILI "
cQuery += "          and JBS_TURMA  = '"+cTurma+"' " 
If cTip <> "3"
	cQuery += "          and JBS_CODDIS = '"+cDiscip+"' "
Endif
cQuery += "          and JBS_CODAVA = JBQ_CODAVA "
cQuery += "          and D_E_L_E_T_ != '*' ) "
cQuery += "   and D_E_L_E_T_ != '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cTrb, .F., .F. )
TCSetField( cTrb, "QUANT", "N", 10, 0 )

JBQ->(DbSetOrder(1))
lRet := (cTrb)->QUANT == 0 .And. JBQ->(DbSeek(xFilial("JBQ") + cCodCur + cPerLet + cHabili ))

(cTrb)->( dbCloseArea() )        

dbSelectArea("JA2")

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC290DAVALºAutor  ³Wilker              º Data ³ 09/AGO/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Descricao da avaliacao                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac290DAval()
Return Posicione("JBQ",3,xFilial("JBQ") + JBR->JBR_CODCUR + JBR->JBR_PERLET + JBR->JBR_HABILI + JBR->JBR_CODAVA,"JBQ_DESC")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC290NotFil ºAutor ³ Gustavo Henrique º Data ³  20/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Filtrar os RAs dos alunos do aCols de acordo com a regra   º±±
±±º          ³ definida no PE ACNotFil                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA290                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC290NotFil()

Local nPosRA 	 := aScan( aHeader, { |x| AllTrim(x[2]) == "JBS_NUMRA" } )	// Posicao no aCols do numero do RA
Local nPosOutTur := aScan( aHeader, { |x| AllTrim(x[2]) == "JBS_OUTRAT" } )	// Posicao no aCols do campo de outra turma
Local nLen	     := 0	// Tamanho do aCols
Local nInd       := 0	// Contador
Local nDel       := 0	// Numero de elementos excluidos do aCols
Local nCampos	 := 0 	// Campos usados da tabela JBS
Local aRAs		 := {}
Local aRetRAs	 := {}
Local nPosFlag	 := aScan( aHeader, { |x| AllTrim(x[2]) == "JBS_FLGSIT" } )	// Posicao no aCols do campo de flag para legenda
Local nPosSit	 := aScan( aHeader, { |x| AllTrim(x[2]) == "JBS_SITUAC" } )	// Posicao no aCols do campo de flag para legenda

aEval( aCols, { |x| AAdd( aRAs, { x[nPosRa], x[nPosOutTur] } ) } )

aRetRAs := ExecBlock( "ACNotFil", .F. , .F., { aRAs, M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI, M->JBR_TURMA, M->JBR_CODAVA, M->JBR_CODDIS, M->JBR_MATPRF } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o ACols ao verificar se todos os RA's do aCols estao no vetor de retorno do PE ACNotFil ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLen := Len(aCols)
nDel := nLen

For nInd := nLen To 1 Step -1
	
	If aScan(aRetRAs, aCols[nInd,nPosRA] ) == 0 .And. !Empty(aCols[nInd,nPosRA])
		ADel( aCols, nInd )
		nDel--
	EndIf
	
Next nInd

ASize( aCols, nDel )

If Len(aCols) == 0
	
	aCols := Array( 1, Len(aHeader)+1 )
	SX3->(dbSetOrder(1))
	SX3->( MsSeek("JBS") )
	
	While SX3->( !Eof() .And. X3_ARQUIVO == "JBS" )
		If SX3->(X3USO(X3_USADO)) .And. cNivel >= SX3->X3_NIVEL
			nCampos ++
			If AllTrim(SX3->X3_CAMPO) # "JBS_CHAMAD" .Or. (AllTrim(SX3->X3_CAMPO) == "JBS_CHAMAD" .And. GetNewPar( "MV_ACNCHAM", .T. ))
				If AllTrim(SX3->X3_CAMPO) == "JBS_FLGSIT"
					aCols[1][nCampos] := "BR_BRANCO"
				ElseIf AllTrim(SX3->X3_CAMPO) == "JBS_NOMALU"
					aCols[1][nCampos] := " "
				Else
					aCols[1][nCampos] := CriaVar(AllTrim(SX3->X3_CAMPO))
				EndIf
			Else
				nCampos--
			Endif
		Endif
		SX3->( dbSkip() )
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[1][nCampos+1] := .F.
	
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ³ AC290VerOco º Autor ³ Gustavo Henrique   º Data ³  01/04/05  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Verifica se existe ocorrencia para a disciplina da avaliacao º±±
±±º           ³ avaliacao/atividade.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ ACAA290                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC290VerOco( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cCodDis, cCodAva, cAtivid )

Local lRet     := .T.
Local cQuery   := ""
Local cACTpOco := GetNewPar("MV_ACTPOCO","")
Local aArea    := {}

If JBU->( FieldPos("JBU_CODDIS") # 0 .Or. FieldPos("JBU_CODAVA") # 0 .Or. FieldPos("JBU_ATIVID") # 0 )
	
	aArea := GetArea()
	
	cACTpOco := StrTran( cACTpOco, "/", "', '" )
	
	cQuery := "SELECT count( JBU.JBU_NUMRA ) QTDALU "
	cQuery += "FROM " + RetSqlName("JBU") + " JBU "
	cQuery += "WHERE "
	cQuery += "JBU.JBU_FILIAL = '" + xFilial("JBU") + "' AND "
	cQuery += "JBU.JBU_NUMRA = '" + cNumRA + "' AND "
	cQuery += "JBU.JBU_CODCUR = '" + cCodCur + "' AND "
	cQuery += "JBU.JBU_PERLET = '" + cPerLet + "' AND "
	cQuery += "JBU.JBU_HABILI = '" + cHabili + "' AND "
	cQuery += "JBU.JBU_TURMA = '" + cTurma + "' AND "
	
	If JBU->( FieldPos("JBU_CODDIS") ) # 0
		cQuery += "JBU.JBU_CODDIS = '" + cCodDis + "' AND "
	EndIf
	
	If JBU->( FieldPos("JBU_CODAVA") ) # 0
		cQuery += "JBU.JBU_CODAVA = '" + cCodAva + "' AND "
	EndIf
	
	If ! Empty( cAtivid ) .And. JBU->( FieldPos( "JBU_ATIVID" ) ) # 0
		cQuery += "JBU.JBU_ATIVID = '" + cAtivid + "' AND "
	EndIf
	
	cQuery += "JBU_TIPO IN ('" + cACTpOco + "') AND "
	cQuery += "JBU.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMPSQL", .F., .T.)
	TCSetField( "TMPSQL", "QTDALU", "N", 3, 0 )
	
	TMPSQL->( dbGoTop() )
	lRet := ( TMPSQL->QTDALU == 0 )
	TMPSQL->( dbCloseArea() )
	
	RestArea( aArea )
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX º Autor ³ Gustavo Henrique   º Data ³ 29/Mar/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Altera o conteudo dos campos X3_USADO e X3_RESERV para     º±±
±±º          ³ nao permitir a edicao dos campos chave na alteracao. Estes º±±
±±º          ³ devem ser editados apenas na inclusao.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Apontamento de Notas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()

local cUsado  := ""
local cReserv := ""
local nLen    := 0
local nInd    := 0
local aCpos   := { "JBR_PERLET", "JBR_TURMA", "JBR_CODAVA", "JBR_CODDIS" }
local lAchou  := .F.
local cSeq	  := ""

SX3->( dbSetOrder(2) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera o WHEN do campo JBR_HABILI para soh permitir edicao na inclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek( "JBR_HABILI" ) ) .And. ! ( "Inclui" $ SX3->X3_WHEN )
	RecLock("SX3", .F.)
	if Empty( SX3->X3_WHEN )
		SX3->X3_WHEN := "Inclui"
	else
		if Len( AllTrim( SX3->X3_WHEN ) + " .And. Inclui" ) <= 60
			SX3->X3_WHEN := AllTrim( SX3->X3_WHEN ) + " .And. Inclui"
		endif
	endif
	SX3->( msUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza periodo letivo, turma, avaliacao e disciplina para serem editados apenas na inclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSeek( "JBR_CODCUR" ) )
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
nLen	:= Len( aCpos )

for nInd := 1 to nLen
	if SX3->( dbSeek( aCpos[nInd] ) ) .And. (!SX3->X3_USADO == cUsado .Or. !SX3->X3_RESERV == cReserv)
		RecLock("SX3", .F.)
		SX3->X3_USADO  := cUsado
		SX3->X3_RESERV := cReserv
		SX3->( msUnlock() )
	endif
next nInd
if SX3->( dbSeek( "JBR_CODCUR" ) ) .AND. !UPPER(RTRIM(SX3->X3_VALID)) == 'GEEXISTCPO("JBL",,1) .AND. ACNIVSEC(,M->JBR_CODCUR)' 
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'GEEXISTCPO("JBL",,1) .AND. ACNIVSEC(,M->JBR_CODCUR)'
	SX3->( msUnlock() )
endif
/*
if SX3->( dbSeek( "JBR_CODAVA" ) ) .and. !Rtrim( UPPER( SX3->X3_RELACAO ) ) == 'EXISTCPO("JBQ",M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA,3)' ;
	.And. !RTRIM( UPPER( SX3->X3_VALID ) ) == 'EXISTCPO("JBQ",M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA,3) .and. ACA290ALU(.F.)'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ExistCpo("JBQ",M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA,3) .and. ACA290ALU(.F.)'
	SX3->( msUnlock() )
endif
*/
if SX3->( dbSeek( "JBR_CODAVA" ) ) .AND. !UPPER(RTRIM(SX3->X3_VALID)) == 'EXISTCPO("JBQ",M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA,3) .AND. ACA290ALU(.F.) .AND. AC290VLDAVA()' 
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'EXISTCPO("JBQ",M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA,3) .AND. ACA290ALU(.F.) .AND. AC290VLDAVA()'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JBR_DAVALI" ) ) .and. !Rtrim( SX3->X3_RELACAO ) == 'Iif(Inclui,"",Posicione("JBQ",3,xFilial("JBQ")+JBR->JBR_CODCUR+JBR->JBR_PERLET+JBR->JBR_HABILI+JBR->JBR_CODAVA,"JBQ_DESC"))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui,"",Posicione("JBQ",3,xFilial("JBQ")+JBR->JBR_CODCUR+JBR->JBR_PERLET+JBR->JBR_HABILI+JBR->JBR_CODAVA,"JBQ_DESC"))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JBR_TIPO" ) ) .and. !Rtrim( SX3->X3_RELACAO ) == 'Iif(Inclui,"",Posicione("JBQ",3,xFilial("JBQ")+JBR->JBR_CODCUR+JBR->JBR_PERLET+JBR->JBR_HABILI+JBR->JBR_CODAVA,"JBQ_TIPO"))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui,"",Posicione("JBQ",3,xFilial("JBQ")+JBR->JBR_CODCUR+JBR->JBR_PERLET+JBR->JBR_HABILI+JBR->JBR_CODAVA,"JBQ_TIPO"))'
	SX3->( msUnlock() )
endif

SX3->( dbSeek( "JBR_HABILI" ) )
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV

if SX3->( dbSeek( "JBR_CODDIS" ) ) .and. ( !SX3->X3_USADO == cUsado .or. !SX3->X3_RESERV == cReserv )
	RecLock("SX3",.F.)
	SX3->X3_USADO	:= cUsado
	SX3->X3_RESERV	:= cReserv
	SX3->X3_WHEN	:= 'Inclui'
	SX3->( msUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se existe o campo virtual e acrescento a clausula When para impedir a digitação da nota |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->( DbSeek( "JBS_FLGSIT" ) )
	If SX3->( DbSeek( "JBS_CONCEI" ) ) .And. !RTrim(Upper(SX3->X3_WHEN)) == "A290VERCON() .AND. ACA290WLEG()"
		RecLock("SX3", .F.)
		SX3->X3_WHEN := "A290VERCON() .AND. ACA290WLEG()"
		SX3->( msUnlock() )
	EndIf
	If SX3->( DbSeek( "JBS_NOTA  " ) ) .And. !RTrim(Upper(SX3->X3_WHEN)) == "A290VERSIT() .AND. ACA290WLEG()"
		RecLock("SX3", .F.)
		SX3->X3_WHEN := "A290VERSIT() .AND. ACA290WLEG()"
		SX3->( msUnlock() )
	EndIf
	If SX3->( DbSeek( "JBS_COMPAR" ) ) .And. !RTrim(Upper(SX3->X3_WHEN)) == "A290VERSIT() .AND. ACA290WLEG()"
		RecLock("SX3", .F.)
		SX3->X3_WHEN := "A290VERSIT() .AND. ACA290WLEG()"
		SX3->( msUnlock() )
	EndIf
	If SX3->( DbSeek( "JBS_MOTALT" ) ) .And. !RTrim(Upper(SX3->X3_WHEN)) == "A290VERSIT(1) .AND. ACA290WLEG()"
		RecLock("SX3", .F.)
		SX3->X3_WHEN := "A290VERSIT(1) .AND. ACA290WLEG()"
		SX3->( msUnlock() )
	EndIf
EndIf

If SX3->( DbSeek( "JBS_COMPAR" ) ) .And. !RTrim(Upper(SX3->X3_VALID)) == "AC290CON()"
	RecLock("SX3", .F.)
	SX3->X3_VALID := "AC290CON()"
	SX3->( msUnlock() )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incluido campos necessarios para apontamento via remote.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSeek( "JBS_NOTA" ) )
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV

If SX3->( !DbSeek( "JBS_NOTAUX" ) )
	RecLock("SX3", .T.) 
	SX3->X3_ARQUIVO	:= "JBS"
	SX3->X3_CAMPO	:= "JBS_NOTAUX"
	SX3->X3_ORDEM	:= "22"
	SX3->X3_TIPO	:= "C"
	SX3->X3_TAMANHO	:= 1
	SX3->X3_TITULO	:= "Inform. not?"
	SX3->X3_DESCRIC	:= "Informou a nota (Sim/Nao)"
	SX3->X3_BROWSE 	:= "N"
	SX3->X3_PYME   	:= "S"
	SX3->X3_RELACAO	:= "'2'"
	SX3->X3_CONTEXT	:= "V"
	SX3->X3_VISUAL  := "V"	
	SX3->X3_WHEN	:= ".F."
	SX3->X3_CBOX	:= "1=Sim;2=Nao"	
	SX3->X3_USADO	:= cUsado
	SX3->X3_RESERV	:= cReserv
	SX3->X3_NIVEL	:= 1
	SX3->(msUnlock())
EndIf

If SX3->( dbSeek( "JBS_NOTA" ) .And. !X3_VALID == "M->JBS_NOTA <= 10 .And. Iif(ExistBlock('ACAA290B'), U_ACAA290B(),.T.) .And. Positivo() .And. Ac290NotAux() .And. Ac290Apo()" )
	RecLock("SX3", .F.) 
	SX3->X3_VALID	:= "M->JBS_NOTA <= 10 .And. Iif(ExistBlock('ACAA290B'), U_ACAA290B(),.T.) .And. Positivo() .And. Ac290NotAux() .And. Ac290Apo()"
	SX3->(msUnlock())
EndIf

IF SX3->( dbSeek( "JBS_SITUAC" ) .And. !RTRIM(X3_CBOX) == "1=Cursando;2=Aprovado;3=Reprov.Nota;4=Reprov.Falta;5=Reprov.Exame;6=Exame;7=Trancado;8=Dispensado;9=Cancelado;A=A Cursar" )
	RecLock("SX3", .F.) 
	SX3->X3_CBOX	:= "1=Cursando;2=Aprovado;3=Reprov.Nota;4=Reprov.Falta;5=Reprov.Exame;6=Exame;7=Trancado;8=Dispensado;9=Cancelado;A=A Cursar"
	SX3->(msUnlock())
EndIf
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusao de gatilhos e SX3 para tratamento de apontamento de notas via remote³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
SX7->( dbSetOrder(1) )            
SX7->( dbSeek( "JBS_NOTA") )
While SX7->(!Eof()) .And. ALLTRIM(SX7->X7_CAMPO) == "JBS_NOTA" .And. !lAchou
	If ALLTRIM(SX7->X7_CDOMIN) == "JBS_NOTAUX"
		lAchou := .T.
	Endif
	cSeq := SX7->X7_SEQUENC
	SX7->(DbSkip())	
End
If !lAchou
	RecLock("SX7", .T. )
	SX7->X7_CAMPO 	:= "JBS_NOTA"
	SX7->X7_SEQUENC := Iif(cSeq == "", "001", STRZERO(Val(cSeq)+1,3))
	SX7->X7_REGRA	:= '"1"'
	SX7->X7_CDOMIN 	:= "JBS_NOTAUX"
	SX7->X7_TIPO 	:= "P"
	SX7->X7_SEEK 	:= "N"
	SX7->X7_ALIAS  	:= ""
	SX7->X7_ORDEM 	:= 0
	SX7->X7_CHAVE 	:= ""
	SX7->X7_PROPRI 	:= "S"
	SX7->X7_CONDIC  := ""
	SX7->( msUnlock() )
Endif
SX7->( dbSetOrder(1) )            
SX7->( dbSeek( "JBS_CONCEI")  )
lAchou	:= .F.
cSeq	:= ""
While SX7->(!Eof()) .And. ALLTRIM(SX7->X7_CAMPO) == "JBS_CONCEI"  .And. !lAchou
	If ALLTRIM(SX7->X7_CDOMIN) == "JBS_NOTAUX"
		lAchou := .T.
	Endif
	cSeq := SX7->X7_SEQUENC
	SX7->(DbSkip())
End
If !lAchou
	RecLock("SX7", .T. )
	SX7->X7_CAMPO 	:= "JBS_CONCEI"
	SX7->X7_SEQUENC := Iif(cSeq == "", "001", STRZERO(Val(cSeq)+1,3))
	SX7->X7_REGRA	:= '"1"'
	SX7->X7_CDOMIN 	:= "JBS_NOTAUX"
	SX7->X7_TIPO 	:= "P"
	SX7->X7_SEEK 	:= "N"
	SX7->X7_ALIAS  	:= ""
	SX7->X7_ORDEM 	:= 0
	SX7->X7_CHAVE 	:= ""
	SX7->X7_PROPRI 	:= "S"
	SX7->X7_CONDIC  := ""
	SX7->( msUnlock() )
Endif

SX6->(dbSetOrder(1))
if SX6->(!dbSeek(xFilial("SX6") + "MV_ACAPTZR"))
	RecLock("SX6", .T.)
	SX6->X6_FIL		:= xFilial("SX6")
	SX6->X6_VAR		:= "MV_ACAPTZR"
	SX6->X6_TIPO	:= "L"	
	SX6->X6_DESCRIC	:= "Indica se ao realizar apontamento de nota unica,"
	SX6->X6_DESC1	:= "o sistema devera lancar '0' para os alunos sem not"
	SX6->X6_DESC2	:= "as apontadas ou nao gravar estes alunos"
	SX6->X6_CONTEUD	:= ".T."
	SX6->X6_PROPRI	:= "S"
	SX6->X6_PYME	:= "S"	
	MsUnLock()
EndIf

SX3->( dbSeek( "JBR_CODCUR" ) )
cUsado  := SX3->X3_USADO
cReserv := SX3->X3_RESERV
IF SX3->( dbSeek( "JBR_MATPRF" ) .And. !RTRIM(X3_F3) == "SRA004" )
	RecLock("SX3", .F.) 
	SX3->X3_F3	   := "SRA004"
	SX3->X3_USADO  := cUsado  
	SX3->X3_RESERV := cReserv
	SX3->X3_VISUAL := "A" 
	SX3->(msUnlock())
EndIf
      

//Cria Nova consulta padrao Especifica (SRA002) - Filtro para selecao de professores para apontamento de faltas
if !SXB->( dbSeek("SRA004") )
    Reclock( "SXB", .T.)
    SXB->XB_ALIAS  	:= "SRA004"
    SXB->XB_TIPO	:= "1"
    SXB->XB_SEQ		:= "01"
    SXB->XB_COLUNA	:= "RE"
    SXB->XB_DESCRI	:= "Professor/Notas"
    SXB->XB_CONTEM	:= "SX5"
    SXB->( MsUnlock() )
    
    Reclock( "SXB", .T.)
    SXB->XB_ALIAS  	:= "SRA004"
    SXB->XB_TIPO	:= "2"
    SXB->XB_SEQ		:= "01"
    SXB->XB_COLUNA	:= "01"
    SXB->XB_DESCRI	:= ""
    SXB->XB_CONTEM	:= "A290MATPRF()"
    SXB->( MsUnlock() )
	    
    Reclock( "SXB", .T.)
    SXB->XB_ALIAS  	:= "SRA004"
    SXB->XB_TIPO	:= "5"
    SXB->XB_SEQ		:= "01"
    SXB->XB_COLUNA	:= ""
    SXB->XB_DESCRI	:= ""
    SXB->XB_CONTEM	:= "SRA->RA_MAT"
    SXB->( MsUnlock() )
	    
    Reclock( "SXB", .T.)
    SXB->XB_ALIAS  	:= "SRA004"
    SXB->XB_TIPO	:= "5"
    SXB->XB_SEQ		:= "02"
    SXB->XB_COLUNA	:= ""
    SXB->XB_DESCRI	:= ""
    SXB->XB_CONTEM	:= "SRA->RA_NOME"
    SXB->( MsUnlock() )
endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA290WLegºAutora ³Solange Zanardi     º Data ³ 03/Ago/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao utilizada na clausula when do campo JBS_NOTA para º±±
±±º          ³efetuar a troca de cores da legenda                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de faltas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA290WLeg()

Local lRet := .T.	//Controla se permite ou nao a edicao das faltas de acordo com a situacao do aluno

If Len(aCols) > 0 .And. GDFieldPos("JBS_FLGSIT") > 0 .And. GDFieldGet("JBS_FLGSIT") <> "BR_VERDE"
	lRet := .F.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA290Pro ºAutor  ³Alessandro Eric     º Data ³ 26/04/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Libera nos cursos EAD as disciplinas dependentes da disci-  º±±
±±º          ³plina pre-requisito caso o aluno esteja aprovado            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento de notas                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA290Pro(aAlunos)
Local nInd      := 0
Local cChave    := ""
Local bWhileJC7 := ""

ProcRegua( len( aAlunos ) )

JBZ->(dbSetOrder(1))//JBZ_FILIAL+JBZ_CURSO+JBZ_VERSAO+JBZ_PERLET+JBZ_HABILI+JBZ_CODDIS+JBZ_PREREQ
cChave := xFilial("JBZ")+JAH->(JAH_CURSO+JAH_VERSAO) //+M->(JBR_PERLET+JBR_HABILI)
JBZ->(MsSeek(cChave))
While !JBZ->(EOF()) .AND. cChave == JBZ->(JBZ_FILIAL+JBZ_CURSO+JBZ_VERSAO)
	If JBZ->JBZ_PREREQ == M->JBR_CODDIS // A disciplina e pre-requisito para alguma outra disciplina
		For nInd = 1 to len(aAlunos)
			If aAlunos[nInd, 2] == "1"
				JC7->( dbSetOrder(8) )
			Else
				JC7->( dbSetOrder(1) )
			Endif
			If JC7->( dbSeek( xFilial("JC7")+aAlunos[nInd,1]+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_TURMA+M->JBR_CODDIS ) )
				If JC7->(JC7->JC7_SITUAC) == "2"//Aprovado
					JC7->( dbSetOrder(4) )
					If aAlunos[nInd, 2] == "1"
						bWhileJC7 := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_DISCIP) == xFilial("JC7")+aAlunos[nInd,1]+M->JBR_CODCUR+JBZ->JBZ_CODDIS }
					Else
						bWhileJC7 := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP) == xFilial("JC7")+aAlunos[nInd,1]+M->JBR_CODCUR+JBZ->JBZ_CODDIS }
					Endif
					cChaveJC7 := xFilial("JC7")+aAlunos[nInd,1]+M->JBR_CODCUR+JBZ->JBZ_CODDIS
					JC7->(MsSeek(cChaveJC7))
					While !JC7->(EOF()) .and. Eval( bWhileJC7 )
						If JC7->JC7_SITUAC $ "A" //Disciplina a cursar
							RecLock("JC7",.F.)
							JC7->JC7_SITUAC = "1"
							JC7->(MsUnlock())
						Endif
						JC7->(dbSkip())
					End
				Endif
			EndIf
		Next nInd
	Endif
	JBZ->(dbSkip())
	IncProc()
End

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac290Con  ºAutor  ³Alberto Deviciente  º Data ³  19/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atribui a menor nota de conceito quando o aluno nao        º±±
±±º          ³ comparecer na prova. (Compareceu: 2=Nao)                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional / Portal GE                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac290Con(cCodCur, cPerLet, cHabili, cCompar, lWeb)
Local nPosCon
Local nPosNot
Local cCodCon 	:= ""
Local cQuery  	:= ""
Local aArea		:= GetArea()
Local cNotCon 	:= ""

Default cCodCur := M->JBR_CODCUR
Default cPerLet := M->JBR_PERLET
Default cHabili := M->JBR_HABILI
Default cCompar := M->JBS_COMPAR
Default lWeb	:= .F.

if !lWeb
	nPosCon 	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_CONCEI" } )
	nPosNot 	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NOTA" } )
endif

if (lWeb .and. cCompar == "2") .or. (!lWeb .and. lConceito .and. cCompar == "2") //2=Nao compareceu
	cCodCon := Posicione("JAR", 1, xFilial("JAR")+cCodCur+cPerLet+cHabili, "JAR_EQVCON")

	cQuery := "select JDF_1.JDF_CONCEI CONCEI, JDF_1.JDF_NOTAPO NOTA "
	cQuery += "  from " + RetSqlName("JDF") + " JDF_1 "
	cQuery += " where JDF_1.JDF_FILIAL = '"+ xFilial("JDF") +"' "
	cQuery += "   and JDF_1.JDF_CODIGO = '"+cCodCon+"' "
	cQuery += "   and JDF_1.D_E_L_E_T_ = ' ' "
	cQuery += "   and JDF_1.JDF_NOTAPO = 
	cQuery += "   (    select  MIN(JDF_2.JDF_NOTAPO) from " + RetSqlName("JDF") + " JDF_2 "
	cQuery += "			where JDF_2.JDF_FILIAL = '"+ xFilial("JDF") +"' "
	cQuery += "   		  and JDF_2.D_E_L_E_T_ = ' ' "
	cQuery += "   		  and JDF_2.JDF_CODIGO = '"+cCodCon+"' )"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYCON", .F., .F. )

	while QRYCON->( !eof() )
		if lWeb
			cNotCon := QRYCON->CONCEI		
		else
			Aviso(STR0038, STR0039, {"Ok"}) //"Aviso"###"Por não comparecer na avaliação, este aluno terá a nota mínima."
			acols[n][nPosCon] := QRYCON->CONCEI
			acols[n][nPosNot] := QRYCON->NOTA
		endif
		
		QRYCON->( dbskip() )
	end

	QRYCON->( dbCloseArea() )

endif

if lWeb
	cRet := cNotCon
else
	cRet := .T.
endif

RestArea( aArea )

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACVerFreq º Autor ³Bruno Lopes Malafaiaº Data º 25/09/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a aprovacao dos alunos com base na frequencia 	  º±±
±±º			 ³ dos alunos												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional / Portal GE                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACVerFreq(aDados, lWeb)
	
Local cAlias		:= Alias()		// Guarda a area de trabalho atual
Local n1,n2							// Controladores de laco
Local cNumRA						// RA do aluno, utilizado para facilitar a leitura e manutencao do fonte
Local cCodCur		:= ""			// Curso vigente, utilizado para facilitar a leitura e manutencao do fonte
Local cPerLet		:= ""			// Periodo letivo, utilizado para facilitar a leitura e manutencao do fonte
Local cTurma						// Turma, utilizado para facilitar a leitura e manutencao do fonte
Local cDiscip						// Disciplina, utilizado para facilitar a leitura e manutencao do fonte
Local lOutraT						// Aluno de outra turma? Utilizado para facilitar a leitura e manutencao do fonte
Local lAlter						// Flag para controlar se houve alguma alteracao de nota do aluno.
Local nPosReg						// Posicao de uma disciplina regular para calculo da AMG
Local cQuery						// Expressao das queries
Local aNotas						// Array das notas do aluno, utilizado para simular as substituicoes de nota pelo exame
Local aMedia						// Array para obtencao da media e situacao final da disciplina
Local cCodAva						// Controlador do codigo da avaliacao no laco de alimentacao do array aNotas
Local cAvaEx 						// Codigo da avaliacao de exame do curso e periodo letivo
Local lExaSub						// Flag para indicar se existe alguma avaliacao/atividade passivel de substituicao
Local lExame						// Flag para indicar se existe exame apontado
Local lCompEx						// Flag para indicar se o aluno compareceu no exame
Local lSubAva		:= .F.			// Flag para indicar se a rotina ACDefSub substituiu alguma avaliacao pela nota do exame
Local nExame						// Nota do Exame
Local cArqTrb		:= CriaTrab(,.F.)	// Nome para arquivo de trabalho usado em query
Local aCfgCur		:= {}			// Array para buffer de configu=racao de cursos
Local aCfgDis		:= {}			// Array para buffer de configuracao de disciplinas
Local nCfgCur						// Marcador para o array de configuracao de cursos
Local nCfgDis						// Marcador para o array de configuracao de disciplinas
Local aNumAulas		:= {}			// Array para buffer dos numeros de aulas das disciplinas
Local cSituac						// Situacao final da disciplina
Local nMediaExa		:= 0 			// Media de aprovacao no exame caso tenha comparecido no exame, caso contrario - media de aprovacao.
Local nTotAlu  		:= 0			// Total de alunos que deverao ser processados				
Local cTotAlu		:= ""			// String com o total de alunos que deverao ser processados para exibicao no gauge
Local nTamAtv		:= TamSX3("JDC_ATIVID")[1]		// Tamanho do campo de codigo da atividade
Local nTamPeso		:= TamSX3("JDA_PESO")[1]		// Tamanho do campo peso
Local nDecPeso		:= TamSX3("JDA_PESO")[2]		// Decimais do campo peso
Local nTamNota		:= TamSX3("JDC_NOTA")[1]		// Tamanho do campo nota
Local nDecNota		:= TamSX3("JDC_NOTA")[2]		// Decimais do campo nota
Local nTamComp		:= TamSX3("JDC_COMPAR")[1]		// Tamanho do flag de compareceu?
Local lExistJDA		:= JDA->( FieldPos( "JDA_EXASUB" ) # 0 )			// Flag para indicar se existe o campo Exame Substitui na atividade
Local nTamExSub   	:= if( lExistJDA, TamSX3("JDA_EXASUB")[1], 0 )		// Tamanho do campo Exame Substitui
Local nFrqMin		:= 0
Local cRet          := ""

Default lWeb    := .F.

nTotAlu := len( aDados )

if ! lWeb               
	ProcRegua( nTotAlu )
endif	

cTotAlu := AllTrim(Str(nTotAlu))

// Loop principal de alunos
for n1 := 1 to nTotAlu

	if ! lWeb
		// Calculando media do aluno
		IncProc( STR0005 + AllTrim(Str(n1)) + "/" + cTotAlu )
	endif	

	cNumRA		:= aDados[n1,1]		// Deixa o RA numa variavel mnemonica porque acessar do array dificulta a compreensao do fonte
	lForceAMG	:= if( len( aDados[n1] ) > 2, aDados[n1,3], .F. )
	nPosReg		:= 0
	lAlter		:= .F.
	lExaSub		:= .F.
	aMedia		:= {}
	nTotDis		:= len( aDados[n1,2] )
	cAvaEx		:= ""
	
	// Loop das disciplinas do aluno
	for n2 := 1 to nTotDis
		
		aNotas := {}
				
		// Deixa os dados em variaveis mnemonicas porque acessar do array dificulta a compreensao do fonte
		cCodCur		 := aDados[n1,2,n2,1]
		cPerLet		 := aDados[n1,2,n2,2]
		cHabilitacao := aDados[n1,2,n2,3]
		cTurma 	 	 := aDados[n1,2,n2,4]
		cDiscip		 := aDados[n1,2,n2,5]
		lOutraT		 := aDados[n1,2,n2,6]
		
		// Localiza ou atualiza buffer de configuracao dos cursos e disciplinas
		// Os dados em buffer sao utilizados em outras funcoes que participam do calculo da media.
		if ( nCfgCur := aScan( aCfgCur, {|x| x[1]+x[2]+x[3] == cCodCur+cPerLet+cHabilitacao } ) ) == 0
			JAR->( dbSetOrder(1) )
			JAR->( dbSeek( xFilial("JAR")+cCodCur+cPerLet+cHabilitacao ) )
			aAdd( aCfgCur, { cCodCur, cPerLet, cHabilitacao, JAR->JAR_EXAME, JAR->JAR_FALTAS, JAR->JAR_FRQMIN, JAR->JAR_MEDEXA, JAR->JAR_MEDAPR, JAR->JAR_NOTMIN } )
			nCfgCur := len( aCfgCur )
		endif
		
		if ( nCfgDis := aScan( aCfgDis, {|x| x[1]+x[2]+x[3]+x[4] == cCodCur+cPerLet+cHabilitacao+cDiscip } ) ) == 0
			JAS->( dbSetOrder(2) )
			JAS->( dbSeek( xFilial("JAS")+cCodCur+cPerLet+cHabilitacao+cDiscip ) )
			aAdd( aCfgDis, { cCodCur, cPerLet, cHabilitacao, cDiscip, JAS->JAS_FRQMIN, JAS->JAS_TIPNOT, JAS->JAS_AMG_ } )
			nCfgDis := len( aCfgDis )
		endif

		nFrqMin	:= if( aCfgCur[nCfgCur,5] == "1", aCfgDis[nCfgDis,5], aCfgCur[nCfgCur,6] )

		// Obtem o percentual de frequencia do aluno na disciplina                    	
		// ACGetFreq( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, lDiscip, nFrqMin, aAulas )
		// aRet[1] - Quantidade de aulas
		// aRet[2] - Frequencia minima exigida
		// aRet[3] - Quantidade de faltas do aluno
		// aRet[4] - Percentual de frequencia do aluno
		aFreq := ACGetFreq( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, aCfgCur[nCfgCur,5] == "1", nFrqMin, @aNumAulas )
		
		// Obtem a situacao final do aluno, a partir da media e frequencia calculados
		if aFreq[4] < nFrqMin
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reprovado por falta.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSituacao := "4"
		else
			if JAR->JAR_DATA2 >= dDataBase
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cursando.			                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cSituacao := "1"
			else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Aprovado por frequencia.			                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cSituacao := "2"
			endif
		EndIf

		// Atualiza media antes do exame, media final e situacao na JC7.
		lAlter := ( ACSetMed( cNumRA, cCodCur, cPerLet, cHabilitacao, cTurma, cDiscip, lOutraT, 0, 0, cSituacao, '0' ) .and. aCfgDis[nCfgDis,7] == "1" ) .or. lAlter		
	next n2
next n1	

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ±±
±±³Programa  ³Ac290NotAux³Autor  ³ Icaro Queiroz         ³ Data ³12/Jul/07 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ±±
±±³Descri‡ao ³ Auxiliara a utilizacao do parametro MV_ACAPTZR - quando    ³±±
±±³          ³ igual a .F. - para apontamento de notas substitutiva.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gestao Educacional - X3_VALID do campo JBS_NOTA			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC290NotAux()

M->JBS_NOTAUX	:= "1"
aCols[n,GdFieldPos("JBS_NOTAUX")] := "1"

Return( .T. )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AC290Apo    ³ Autor ³ Michelle Grecco     ³ Data ³ 03/08/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se todas as notas foram apontadas caso a avaliacao   ³±±
±±³          ³seja exame e substituiva                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ X3_VALID dos campos JBS_NOTA                                 ³±±
±±³          ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC290Apo()
Local lRet      := .T.
Local nPosRA	:= Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_NUMRA"  } )   
Local lTodApon   := .F.  
Local lVerApo   := .T. 

If ExistBlock("ACA290APO") 
	lVerApo := ExecBlock("ACA290APO") 
EndIf

If lVerApo 
	If !GDDeleted(n) 
		
		lTodApon := AC290CMA( aCols[n][nPosRA], M->JBR_CODCUR, M->JBR_PERLET, M->JBR_HABILI, M->JBR_TURMA, M->JBR_CODDIS )
	    
			If Posicione("JBQ",3,xFilial("JBQ")+M->(JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_CODAVA),"JBQ_TIPO") == "2" .and. !lTodApon 
		  		Aviso( STR0026, STR0040, {"Ok"} ) 
				lRet := .F.
			EndIf
	EndIf
EndIf                    

Return lRet     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA290   ºAutor  ³Cesar A. Bianchi    º Data ³  10/30/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se o apontamento das notas esta dentro do periodo   º±±
±±º          ³ definidas no parametro MV_ACFNOTA   						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_VALID do campo JBR_CODAVA                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC290VldAva()
Local lRet := .T.

dbSelectArea('JBQ')
JBQ->( dbSetOrder( 3 ) )
JBQ->( dbSeek( xFilial("JBQ")+M->JBR_CODCUR+M->JBR_PERLET+M->JBR_HABILI+M->JBR_CODAVA ) )

if !empty(getMv('MV_ACFNOTA'))
	if (dDataBase > getMv('MV_ACFNOTA'))
	    Aviso(STR0026,STR0041+DTOC(getMV('MV_ACFNOTA')),{'OK'})
	    lRet := .F.	      
	endif
/*else      
   //Se o parametro MV_ACFNOTA estiver em branco, verifica se o apontamento
   //esta dentro do periodo definido na avaliacao do curso vigente
   //Comentado pois a maioria dos clientes nao trabalha com esta validacao dentro do ERP - Somente portal
	if (dDataBase > JBQ->JBQ_DTAPON)    
        Aviso(STR0026,STR0041+DTOC(JBQ->JBQ_DTAPON),{'OK'})
	    lRet := .F.
	endif */
endif                 

Return(lRet)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac290NrCh ºAutor  ³Cesar A. Bianchi    º Data ³  12/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Coleta o nro de chamada do aluno conforme a JBE do perlet  º±±
±±º          ³ informado via parametro.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - SIGAGE                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Ac290NrCh(cNumRa,cCodCur,cPerlet,cTurma,cHabili)
Local aArea  := getArea()
Local cQuery := ''
Local lSeq   := .T.
Local cRet   := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se possui o campo JBE_SEQ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('JBE')
lSeq := iif(JBE->(FieldPos('JBE_SEQ')) > 0,.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se possui o JBE_SEQ, coleta qual o seq Maximo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lSeq
 	cQuery := "SELECT MAX(JBE_SEQ) SEQ FROM " + retsqlname('JBE') 
	cQuery += " WHERE JBE_FILIAL = '" + xFilial('JBE') + "' " 
	cQuery += " AND JBE_NUMRA = '" + alltrim(cNumRa) + "' " 
	cQuery += " AND JBE_CODCUR = '" + alltrim(cCodCur) + "' " 
	cQuery += " AND JBE_PERLET = '" + alltrim(cPerlet) + "' " 
	cQuery += " AND JBE_TURMA  = '" + alltrim(cTurma)  + "' " 
	cQuery += " AND JBE_HABILI = '" + alltrim(cHabili) + "' " 
	cQuery += " AND D_E_L_E_T_ <> '*' " 
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRYSEQ')>0,QRYSEQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYSEQ", .F., .F. )	
	cSeq := alltrim(QRYSEQ->SEQ)
	iif(Select('QRYSEQ')>0,QRYSEQ->(dbCloseArea()),Nil)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca qual o numero de chamada do aluno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT JBE_CHAMAD CHAMAD FROM " + retsqlname('JBE') 
cQuery += " WHERE JBE_FILIAL = '" + xFilial('JBE') + "' " 
cQuery += " AND JBE_NUMRA  = '" + alltrim(cNumRa)  + "' " 
cQuery += " AND JBE_CODCUR = '" + alltrim(cCodCur) + "' " 
cQuery += " AND JBE_PERLET = '" + alltrim(cPerlet) + "' " 
cQuery += " AND JBE_TURMA  = '" + alltrim(cTurma)  + "' " 
cQuery += " AND JBE_HABILI = '" + alltrim(cHabili) + "' " 
if lSeq
	cQuery += " AND JBE_SEQ = '" + alltrim(cSeq) + "' " 
endif
cQuery += " AND D_E_L_E_T_ <> '*' "      
cQuery := ChangeQuery(cQuery)         

iif(Select('QRYCHA')>0,QRYCHA->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYCHA", .F., .F. )	
cRet := alltrim(QRYCHA->CHAMAD)
iif(Select('QRYCHA')>0,QRYCHA->(dbCloseArea()),Nil)


RestArea(aArea)
Return(cRet)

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
Local   aRotina 	:= 	{ 	{ STR0001, "axPesqui" , 0, 1 },;	 	//"Pesquisar"
							{ STR0002, "ACA290Man", 0, 2 },;	 	//"Visualizar"
							{ STR0003, "ACA290Man", 0, 3, 81 },;	//"Incluir"
							{ STR0004, "ACA290Man", 0, 4, 82 },;	//"Alterar"
							{ STR0005, "ACA290Man", 0, 5, 3 } }	//"Excluir"


Return aRotina
                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A290MATPRFºAutor  ³Karen Honda         º Data ³  30/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta especifica para apontamento de notas, selecionar o º±±
±±º          ³professor atual qdo existir mais de um professor na grade   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Substitui a Consulta SXB J39                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A290MATPRF()
Local oDlgSXB, oCmbPesq, oGetSeek, oBtnSeek, oGridSel, oBtnOk, oBtnCancel
Local aArea 	:= GetArea()
Local aStru 	:= {}
Local aCpos 	:= {}
Local cTRBJBL   := ""
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nRecno	:= 0
Local lRet 		:= .T.


//Estrutura do Arquivo
AADD(aStru,{ "CODIGO",	"C", TamSx3("RA_MAT")[1], 0})
AADD(aStru,{ "NOME",	"C", TamSx3("RA_NOME")[1], 0})

//Campos
SX3->( dbSetOrder(2))
SX3->( dbSeek("RA_MAT") )
aAdd( aCpos, { "CODIGO"	,, Trim(SX3->(X3Titulo())), PesqPict("SRA","RA_MAT") } )

SX3->( dbSeek("RA_NOME") )
aAdd( aCpos, { "NOME"	,, Trim(SX3->(X3Titulo())), PesqPict("SRA","RA_NOME") } )


cTRBJBL := CriaTrab( aStru, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a area estiver aberta, fecha   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRBJBL") > 0
	TRBJBL->( dbCloseArea() )
EndIf

dbUseArea( .T., "DBFCDX", cTRBJBL, "TRBJBL", .F., .F. )
                  

cQuery := "SELECT DISTINCT RA_MAT, RA_NOME "
cQuery += "  FROM " 
cQuery += RetSQLName("JBL")+ " JBL, "
cQuery += RetSQLName("SRA")+ " SRA "
cQuery += " WHERE JBL_FILIAL = '"+xFilial("JBL")+"'"
cQuery += "   AND RA_FILIAL  = '"+xFilial("SRA")+"'"
cQuery += "   AND JBL_CODCUR = '"+M->JBR_CODCUR+"'"
cQuery += "   AND JBL_PERLET = '"+M->JBR_PERLET+"'"
cQuery += "   AND JBL_HABILI = '"+M->JBR_HABILI+"'"
cQuery += "   AND JBL_TURMA  = '"+M->JBR_TURMA+"'"
cQuery += "   AND JBL_CODDIS = '"+M->JBR_CODDIS+"'"
cQuery += "   AND JBL_MATPRF <> '"+Space(TamSx3("JBL_MATPRF")[1])+"'"
if lSubTurma
	cQuery += "   AND JBL_SUBTUR = '"+M->JBR_SUBTUR+"'"
endif
cQuery += "   AND JBL_MATPRF = RA_MAT"
cQuery += "   AND JBL.D_E_L_E_T_ = ' '"
cQuery += "   AND SRA.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY RA_MAT"

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )


//Adiciona registros na JBL
if (cAlias)->( Eof() ) //Se nao encontrar nenhum registro, adiciona uma linha em branco
	RecLock( "TRBJBL", .T. )
	TRBJBL->CODIGO 	:= Space(TamSX3("RA_MAT")[1])
	TRBJBL->NOME 	:= Space(TamSX3("RA_NOME")[1])
  	TRBJBL->( MsUnlock() )
else
	While (cAlias)->( !Eof() )
		RecLock( "TRBJBL", .T. )
		TRBJBL->CODIGO 	:= (cAlias)->RA_MAT
		TRBJBL->NOME 	:= (cAlias)->RA_NOME
	  	TRBJBL->( MsUnlock() )
	  	(cAlias)->( dbSkip() )
	Enddo
endif

(cAlias)->( dbCloseArea() )

TRBJBL->( dbGoTop() )

SX5->( DBSetOrder(1) )

oDlgSXB	:= MSDIALOG():Create()
oDlgSXB:cName := "oDlgSXB"
oDlgSXB:cCaption := STR0042 //"Professor x Disciplina"
oDlgSXB:nLeft := 0
oDlgSXB:nTop := 0
oDlgSXB:nWidth := 450
oDlgSXB:nHeight := 380
oDlgSXB:lShowHint := .F.
oDlgSXB:lCentered := .F.

@ 10,02 Say STR0043  Size 120,21 PIXEL OF oDlgSXB 

oGridSel := MsSelect():New( "TRBJBL", , , aCpos, , , { 020, 002, 150, 220 } ,,, oDlgSXB )
oGridSel:oBrowse:BLDBLCLICK := {|| lRet := .T.,SRA->(DBSeek(xFilial("SRA") +TRBJBL->CODIGO ) ) , oDlgSXB:End() } 

oBtnOk:= TButton():Create(oDlgSXB)
oBtnOk:cName := "oBtnOk"
oBtnOk:cCaption := "Ok"
oBtnOk:nLeft := 05
oBtnOk:nTop  := 315
oBtnOk:nHeight := 20
oBtnOk:nWidth := 90
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:bAction := {|| lRet := .T.,SRA->(DBSeek(xFilial("SRA") +TRBJBL->CODIGO ) ),oDlgSXB:End() } 

//Posiciona no TRB caso a matricula do professor ja tenha sido informado antes

if nRecno > 0
	TRBJBL->( dbGoTo(nRecno) )
else
	TRBJBL->( dbGoTop() )
endif

oBtnCancel := TButton():Create(oDlgSXB)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:cCaption := STR0044 //"Cancelar"
oBtnCancel:nLeft := 100
oBtnCancel:nTop  := 315
oBtnCancel:nHeight := 20
oBtnCancel:nWidth := 90
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:bAction := {|| lRet := .F., oDlgSXB:End() } 

oDlgSXB:lCentered := .T.
oDlgSXB:Activate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga o arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBJBL->( dbCloseArea() )
FErase( cTRBJBL + GetDBExtension() )

RestArea( aArea )

Return lRet
