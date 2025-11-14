#INCLUDE "PROTHEUS.CH" 
#INCLUDE "Acaa370.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA370  ³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Conceito do MEC                                            ³±±
±±º          ³ Armazena o conceito do curso, de acordo com a              º±± 
±±º          ³ avaliacao do MEC.                                          º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA370                                                    ³±±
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
Function ACAA370()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O campo JBT_CONMED representa as alteracoes realizadas em    ³
//³ funcao do Projeto Universo. Caso o cliente tenha esse campo, ³
//³ significa que já possui as funcionalidades instaladas. Caso  ³
//³ contrário continuará trabalhando apenas com o AxCadastro.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( JBT->( FieldPos( "JBT_CONMED" ) ) )
	AxCadastro("JBT",STR0001) //"Curso x Conceito MEC"
Else
	Private cCadastro  := STR0007 //"Cadastro de Conceitos do MEC"
	Private aSize	   := MsAdvSize(,.F.,430)
	Private aObjects   := {}
	Private aPosObj    := {}
	Private aSizeAut   := MsAdvSize() 
	Private aCont      := {}
	Private aColsAnt   := {}
	Private aHeaderAnt := {}
	Private aColsB2    := {}
	Private aHeaderB2  := {}
	Private aRotina	:= MenuDef()	// Implementa Menu Funcional

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACAA999()
		
	AAdd( aObjects, { 100, 100, .T., .t. } )
	AAdd( aObjects, { 50, 100, .t., .F. } )

	aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACmBrowse( 6, 1,22,75,"JBT")
EndIf

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA370Man ³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDescricao ³Manutencao de Cadastro de Conceitos do MEC                  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA370Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºParametros³ExpC1: Alias do cabecalho do cadastro de Equivalencias      º±±
±±º          ³ExpN1: Recno do cabecalho do cadastro de Equivalencias      º±±
±±º          ³ExpN2: Opcao do arotina                                     º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA370                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370Man(cAlias,nReg,nOpc)
          	                                 
Local cCampo   := ""	                                 
Local cKeyJE5  := ""	                                 
Local cItem    := PadR("01", TamSX3("JE5_ITEM")[01])	   
Local nInd     := 0		                                
Local nOpca    := 0		                                
Local nSaveSX8 := GetSX8Len()
Local aButtons := {}
Local oDlg     

cKeyJE5 := xFilial("JE5")+JBT->JBT_ANOLET+JBT->JBT_UNIDAD+JBT->JBT_CODCUR+JBT->JBT_TIPO

Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private oGetd                          
Private oEnchoice
Private aCols := {}


if !SoftLock("JBT") // bloqueia o registro nas rotinas de alteracao e exclusao
	Return
endif

aColsB2   := {}
aHeaderB2 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria botoes da Enchoice                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Inclui .Or. Altera
	Aadd(aButtons,{"RESPONSA",{|| Aca370B1() },STR0008,STR0009})	 //"Alunos Ingressantes ou Formandos"###"Alunos"
Endif
Aadd(aButtons,{"SOLICITA",{|| Aca370B2(cAlias,nReg,nOpc) },STR0010,STR0011})	 //"Avaliação da Instituição/Curso"###"Avalia"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria do Header de Curso x Conceito do MEC (JBT).     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory(cAlias,INCLUI,.T.)

dbSelectArea("JE5")	// Itens - Conceito do MEC x Alunos
dbSetOrder(1)		// Ordem: Ano Letivo + Unidade + Curso + Tipo + Item

lLinJE5Vazia := !MsSeek(cKeyJE5)

dbSelectArea("SX3")
MsSeek("JE5")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == "JE5")
	
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		
		Aadd(aHeader,{ alltrim( X3Titulo() ),;
		AllTrim(X3_CAMPO),;
		X3_PICTURE	,;
		X3_TAMANHO	,;
		X3_DECIMAL	,;
		X3_VALID	,;
		X3_USADO	,;
		X3_TIPO		,;
		X3_ARQUIVO	,;
		X3_CONTEXT } )
		
	EndIf
	SX3 -> ( dbSkip() )
	
EndDo

If nOpc == 3
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta aCols com total de linhas                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		AADD(aCols,Array(Len(aHeader)+1))
		
		dbSelectArea("SX3")
		MsSeek("JE5")
		
		nUsado := 0
		
		While !Eof() .And. (X3_ARQUIVO == "JE5")
			
			If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
				
				nUsado++
				
				If AllTrim(SX3->X3_CAMPO) == "JE5_ITEM"

					aCols[Len(aCols)][nUsado] := cItem
					cItem := Soma1(cItem)
				Else
					aCols[Len(aCols)][nUsado] := CriaVar(AllTrim(X3_CAMPO))
				EndIf
				
			Endif
			
			SX3 -> ( dbSkip() )
			
		Enddo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols)][nUsado+1] :=  .F.
	
	
ElseIf !lLinJE5Vazia
	
	dbSelectArea("JE5")		// Itens de Conceito do MEC x Alunos
	dbSetOrder(1)   		// Ordem: Ano Letivo + Unidade + Curso + Tipo + Item
	
	While JE5->JE5_FILIAL+JE5->JE5_ANOLET+JE5->JE5_UNIDAD+JE5->JE5_CODCUR+JE5->JE5_TIPO == cKeyJE5
		
		AADD(aCols,Array(Len(aHeader)+1))
		
		For nInd:=1 To Len(aHeader)
			
			cCampo := Alltrim(aHeader[nInd,2])
			
			If aHeader[nInd,10] # "V"
				aCols[Len(aCols)][nInd] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols)][nInd] := CriaVar(cCampo)
			Endif
			
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols)][Len(aHeader)+1] :=  .F.                  
		
		dbSelectArea("JE5")
		dbSkip()
		
	EndDo
	
EndIf

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
oEnchoice:= MsMGet():New(cAlias, nReg, nOpc,,,,,aPosObj[1],,,,,,,,,.T.)

//Parametros GetDados( nT(1), nL(2), nB(3), nR(4), nOpc(5), cLinhaOk(6), cTudoOk(7), cIniCpos(8), lDeleta(9), aAlter(10), nFreeze(11), lEmpty(12), nMax(13), cFieldOk(14), cSuperDel(15), aTeclas(16), cDelOk(17), oWnd(18))
oGetd := MsGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4], nOpc, "ACA370LOk", "ACA370TOk", "+JE5_ITEM",.T.)

ACTIVATE MSDIALOG oDlg    ON INIT EnchoiceBar(oDlg,    { ||If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1, oDlg:End())  ,nOpca := 0)},{||   oDlg:End() },,aButtons)

IF ( nOpcA == 1 ) .and. ( nOpc # 2 )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACA370Grava(nOpc, nSaveSX8)
Else
	RollBackSX8()	
Endif

JBT->(msUnlock())
	
dbSelectArea(cAlias)
	
Return


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370Grava³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes ao cadastro de     ³±±
±±³          ³Conceito do MEC                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370Grava(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA370                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370Grava(nOpc,nSaveSX8)
Local nInd      := 0	
Local nInd2     := 0	
Local nPosCpo   := 0	
Local nA        := 0
Local lAtuDados := .t.	
Local cCpoJE5   := ""	
Local cCpoJGH   := ""	

cCpoJE5 := "JE5_ITEM|JE5_NUMRA|JE5_NOMALU|JE5_NOTA|JE5_CONCEI|JE5_CURORI|JE5_DCURSO|JE5_TURORI|JE5_DTURNO|JE5_UNIORI|JE5_DUNID"
cCpoJGH := "JGH_ITEM|JGH_CODTOP|JGH_CONCEI"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os dados da tabela JBT - header Conceito do MEC           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBT")	
dbSetOrder(1)	// Ordem: Curso + Ano Letivo + Unidade + Tipo

If INCLUI .And. DbSeek(xFilial("JBT")+M->JBT_CODCUR+M->JBT_ANOLET+M->JBT_UNIDAD+M->JBT_TIPO)
	MsgAlert(STR0012) //"Conceito já cadastrado. Essa inclusão não será realizada."
	Return .T.
Endif                                     

Begin Transaction

	If MsSeek(xFilial("JBT")+M->JBT_CODCUR+M->JBT_ANOLET+JBT_UNIDAD+JBT_TIPO)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5)
			lAtuDados := .f.
		Else
			RecLock("JBT",.f.)	
		EndIf	
		
	Else
	
		RecLock("JBT",.t.)
	
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
	
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados da tabela JBT - Curso x Conceito do MEC (Cabec)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lAtuDados
		For nInd := 1 To FCount()
			If "FILIAL"$Field(nInd)
				FieldPut(nInd,xFilial("JBT"))
			Else
				FieldPut(nInd,M->&(Field(nInd)))
			EndIf
		Next nInd
	EndIf
	JBT->(MsUnLock())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados da tabela JE5 - Conceito do MEC x Alunos (Item)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JE5")	// Itens Conceito do MEC x Alunos
	dbSetOrder(1)   	// Ordem: Ano Letivo + Unidade + Curso + Tipo + Item
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza dados referentes aos Itens         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd:=1 To Len(aCols)
		lAtuDados := .T.
		If Empty(aCols[nInd][2])
			lAtuDados := .F.	
		ElseIf MsSeek(xFilial("JE5")+M->JBT_ANOLET+M->JBT_UNIDAD+M->JBT_CODCUR+M->JBT_TIPO+GDFieldGet("JE5_ITEM",nInd))
	
			RecLock("JE5",.F.)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o processamento for de Exclusao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc == 5 .Or. aCols[nInd][Len(aHeader) + 1]
				JE5->(dbDelete())
				lAtuDados := .F.
			Endif
		Else
			If aCols[nInd][Len(aHeader) + 1]
				lAtuDados := .F.
			Else
				RecLock("JE5",.T.)
			EndIf
		EndIf
				
		If lAtuDados
			
			JE5->JE5_FILIAL := xFilial("JE5")
			JE5->JE5_ANOLET := M->JBT_ANOLET
			JE5->JE5_UNIDAD := M->JBT_UNIDAD
			JE5->JE5_CODCUR := M->JBT_CODCUR
			JE5->JE5_TIPO   := M->JBT_TIPO
		
			For nInd2:=1 To FCount()
				If AllTrim(Field(nInd2)) $ cCpoJE5
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³grava somente se o campo da estrutura existe no aCols³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosCpo := GDFieldPos(Field(nInd2))
					
					If nPosCpo > 0 
					 	FieldPut(nInd2, aCols[nInd][nPosCpo])
					EndIf
				EndIf
			Next nInd2
	
		EndIf
	
		MsUnLock()
	Next nInd
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados da tabela JGH - MEC x Avaliacao da Instituicao/Curso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsAnt   := aClone(aCols)
	aHeaderAnt := aClone(aHeaderAnt)
	aCols      := aClone(aColsB2)
	aHeader    := aClone(aHeaderB2)

	dbSelectArea("JGH")	// MEC x Avaliacao da Instituicao/Curso
	dbSetOrder(3)   	// Ordem: Unidade + Ano Letivo + Curso Padrao + Item
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for exclusao, exclui os registros da tabela JGH correspondentes    ³
	//³ mesmo sem acionar o botao que mostra os registros da tabela JGH       ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nopc == 5 
		If MsSeek(cSeekJGH:=xFilial("JGH")+M->JBT_UNIDAD+M->JBT_ANOLET+M->JBT_CODCUR)
			While !Eof() .And. cSeekJGH == xFilial("JGH")+JGH->JGH_UNIDAD+JGH->JGH_ANOLET+JGH->JGH_CURPAD
				RecLock("JGH",.F.)
				JGH->(dbDelete())
				DbSkip()
			EndDo
		Endif
	Endif

	For nInd := 1 To Len(aCols)
		If nOpc == 5 // Se for exclusao, nao passa por aqui, pois ja excluiu
			Loop
		Endif
		
		If MsSeek(xFilial("JGH")+M->JBT_UNIDAD+M->JBT_ANOLET+M->JBT_CODCUR+GDFieldGet("JGH_ITEM",nInd))
			RecLock("JGH",.F.)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se for Alteracao, e alguma linha for excluida, deleta o registro da tabela JGH ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc == 4 .And. aCols[nInd][Len(aHeader) + 1]
				JGH->(dbDelete())
			Endif
		
		Else
			RecLock("JGH",.T.)
			JGH->JGH_FILIAL := xFilial("JGH")
			JGH->JGH_UNIDAD := M->JBT_UNIDAD
			JGH->JGH_ANOLET := M->JBT_ANOLET
			JGH->JGH_CURPAD := M->JBT_CODCUR
		
			For nInd2:=1 To FCount()
				If AllTrim(Field(nInd2)) $ cCpoJGH
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³grava somente se o campo da estrutura existe no aCols³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosCpo := GDFieldPos(Field(nInd2))
					
					If nPosCpo > 0 
					 	FieldPut(nInd2, aCols[nInd][nPosCpo])
					EndIf
				EndIf
			Next nInd2				
		EndIf
				
		MsUnLock()

	Next nInd
	
	aCols 	:= aClone(aColsAnt)
	aHeader := aClone(aHeaderAnt)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for exclusao, apaga o cabecalho somente depois de excluir os itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 5       
		RecLock( "JBT", .F. )
		JBT->( dbDelete() )
		JBT->( MsUnlock() )
	Endif

End Transaction

Return .T.

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370LOk³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados (JE5)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370LOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA370                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370LOk(nLinha,lTudoOk)
Local lRet     := .T.	
Local nPosRA   := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_NUMRA" } )	
Local nPosConc := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_CONCEI"} )	
Local nPosNota := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_NOTA"  } )	
Local nInd     := 0
Local nLen     := Len( aCols )

nLinha  := If( ValType( nLinha ) == "N", nLinha, n )

DEFAULT lTudoOk := .f.

If Empty(M->JBT_UNIDAD)
	lRet := .T.
ElseIf Empty(aCols[n][nPosRA])
	MsgAlert( STR0017 )	//"Número do RA do aluno não informado"
	lRet := .F.
ElseIf !aCols[nLinha][Len(aHeader) + 1]

	For nInd := 1 to nLen
	
		If !GdDeleted(nInd) .And. aCols[nInd,nPosRA] == aCols[nLinha,nPosRA] .And. nLinha # nInd 
			lRet := .F.
			Exit
		Endif
		
	Next nInd
                
    If !lRet 
		MsgAlert( STR0013 )  //"Aluno duplicado."
	EndIf

EndIf

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370TOk³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida todas as linhas do aCols (JE5)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA370                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370TOk()
Local lRet := .t. 
Local nInd := 0   

For nInd:=1 To Len(aCols)
	If !Aca370LOk(nInd,.t.)
		lRet := .f.

		Exit
	EndIf	
Next nInd

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370B1 ³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Botao que carrega automaticamente os alunos ingressantes   ³±±
±±³          ³ou formados no Ano Letivo + Unidade + Curso Padrao.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370B1()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA370                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca370B1()
Local cQuery   := ""     
Local aAreaAnt := GetArea()
Local nInd     := 0
Local cItem    :="01"
If Empty(M->JBT_UNIDAD)
	MsgAlert(STR0020)//"Para carregar automaticamento os alunos é necessário informar uma unidade."
	Return
Endif
 
cQuery := "SELECT JBE.JBE_NUMRA RA,JA2.JA2_NOME NOME,JBE.JBE_CODCUR CURSO,JAH.JAH_DESC DESCUR,JAH.JAH_TURNO TURNO,SX5.X5_DESCRI DESTUR,JAH.JAH_UNIDAD UNIDADE,JA3.JA3_DESLOC DESUNID "
cQuery += " FROM " + RetSqlName("JBE") + " JBE, " + RetSqlName("JA2") + " JA2, " 
cQuery += RetSqlName("JAH") + " JAH, " + RetSqlName("SX5") + " SX5, " 
cQuery += RetSqlName("JA3") + " JA3 " 
cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial("JBE") + "'"
cQuery += " AND JA2.JA2_FILIAL = '" + xFilial("JA2") + "'"
cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "'"
cQuery += " AND SX5.X5_FILIAL = '" + xFilial("SX5") + "'"
cQuery += " AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "'"
If M->JBT_TIPO = '1' //Se aluno Ingressante
	cQuery += " AND JBE.JBE_PERLET = '01'"
	cQuery += " AND JBE.JBE_ATIVO = '1'"    
Else // Se aluno Formado
	cQuery += " AND JBE.JBE_ATIVO = '5'"
Endif
cQuery += " AND JBE.JBE_NUMRA = JA2.JA2_NUMRA"
cQuery += " AND JBE.JBE_CODCUR = JAH.JAH_CODIGO"
cQuery += " AND	SX5.X5_TABELA = 'F5'"
cQuery += " AND	SX5.X5_CHAVE = JAH.JAH_TURNO"
IF !Empty( M->JBT_UNIDAD )	//Se a unidade nao estiver preenchida desconsidera-la.
	cQuery += " AND JA3.JA3_CODLOC = JAH.JAH_UNIDAD"
EndIF
cQuery += " AND JBE.JBE_ANOLET = '" + M->JBT_ANOLET + "'"
IF !Empty( M->JBT_UNIDAD )	//Se a unidade nao estiver preenchida desconsidera-la.
	cQuery += " AND JAH.JAH_UNIDAD = '" + M->JBT_UNIDAD + "'"
EndIF
cQuery += " AND JAH.JAH_CURSO  = '" + M->JBT_CODCUR + "'"

//INCLUSO POR ALESSANDRO EM 03/08
cQuery += " AND JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
// FIM DA INCLUSAO
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB",.F.,.T.)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega itens no aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGoTop()

	If Eof()
		MsgAlert(STR0014) //"Não existe alocação de alunos para esse período."
	ELse          
		aCont := {}
		aadd(aCont,{"M->JBT_ANOLET",M->JBT_ANOLET})
		aadd(aCont,{"M->JBT_CODCUR",M->JBT_CODCUR})
		aadd(aCont,{"M->JBT_UNIDAD",M->JBT_UNIDAD})
		aadd(aCont,{"M->JBT_TIPO",M->JBT_TIPO})						
	Endif
	While !Eof()
    	If ACA370Ver(TRB->RA)
			If !Empty( GdFieldGet("JE5_NUMRA",len(aCols)) )
				cItem := Soma1(GdFieldGet("JE5_ITEM",Len(aCols)))
				AADD(aCols,Array(Len(aHeader)+1))		
				For nInd:=1 To Len(aHeader)
					aCols[Len(aCols)][nInd] := CriaVar(aHeader[nInd,2])
				Next nInd
			ElseIf Empty( GdFieldGet("JE5_NUMRA",len(aCols)) )
				cItem := GdFieldGet("JE5_ITEM",Len(aCols))
			Endif
			GdFieldPut("JE5_ITEM"  ,cItem       ,len(aCols))
			GdFieldPut("JE5_NUMRA" ,TRB->RA     ,len(aCols))
			GdFieldPut("JE5_NOMALU",TRB->NOME   ,len(aCols))
			GdFieldPut("JE5_CURORI",TRB->CURSO  ,len(aCols))
			GdFieldPut("JE5_DCURSO",TRB->DESCUR ,len(aCols))
			GdFieldPut("JE5_TURORI",TRB->TURNO  ,len(aCols))
			GdFieldPut("JE5_DTURNO",TRB->DESTUR ,len(aCols))
			GdFieldPut("JE5_UNIORI",TRB->UNIDADE,len(aCols))
			GdFieldPut("JE5_DUNID" ,TRB->DESUNID,len(aCols))

			aCols[len(aCols),len(aHeader)+1] := .F.
		Endif
		DbSkip()
	EndDo

oGetd:oBrowse:Refresh()            

TRB->(DbCloseArea())

RestArea(aAreaAnt)

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370B2 ³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Botao que abre tela de Avaliacao da Instituicao/Curso      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370B2()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA370                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca370B2(cAlias,nReg,nOpc)

Local nA       := 0
Local nOpca    := 0
Local cItem    := PadR("01", TamSX3("JE5_ITEM")[01])	   
Local aAreaAnt := GetArea()
Local oDlg       
Local aAltera := {} //Campos a serem alterados na Enchoice

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos que devem ser mostrados na Enchoice (JGH). ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aCpoEnch2 := { "JBT_UNIDAD", "JBT_DUNID","JBT_ANOLET", "JBT_CODCUR", "JBT_DCURSO" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva Objetos anteriores          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SaveInter()
aCols   := {}
aHeader := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aColsB2)
	dbSelectArea("SX3")
	MsSeek("JGH")

	While !Eof() .And. SX3->X3_ARQUIVO == "JGH"
		nExibe := Ascan(aCpoEnch2, SX3->X3_CAMPO)

		If X3Uso(X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. Empty(nExibe)

			Aadd(aHeader, { alltrim( X3Titulo() ),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
		EndIf

		dbSelectArea("SX3")
		dbSkip()
	EndDo

	DbSelectArea("JGH")
	DbSetOrder(1) // Unidade + Ano Letivo + Curso Padrao + Topico
	
	cSeekJGH := xFilial("JGH")+M->JBT_UNIDAD+M->JBT_ANOLET+M->JBT_CODCUR

	dbSeek(xFilial("JGH")+M->JBT_UNIDAD+M->JBT_ANOLET+M->JBT_CODCUR)

	If Found()
    	 While !Eof() .And. cSeekJGH == JGH->JGH_FILIAL+JGH->JGH_UNIDAD+JGH->JGH_ANOLET+JGH->JGH_CURPAD
     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta o aCols com 1 linha vazia para Inclusao. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aadd(aCols, Array(len(aHeader) + 1))          
		
		
			For nA := 1 To Len(aHeader)
				If aHeader[nA][10] <> 'V'
					aCols[len(aCols)][nA] := FieldGet(FieldPos(aHeader[nA][2]))
				Else
					aCols[len(aCols)][nA] := CriaVar(aHeader[nA][2])
				Endif

			Next nA                      
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atribui .F. p/ a coluna que determina se a linha do aCols esta deletada.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols[Len(aCols)][len(aHeader)+1] :=  .F.     
		
			DbSkip()
    	 EndDo
	Endif

	If Empty(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o aCols com 1 linha vazia para Inclusao. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(aCols, Array(len(aHeader) + 1))          
	
	
		For nA := 1 To Len(aHeader)
			aCols[1][nA] := CriaVar(aHeader[nA][2])
	
			If aHeader[nA][2] == "JGH_ITEM  "
				aCols[1][nA] := cItem
			EndIf
		Next nA                      
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atribui .F. p/ a coluna que determina se a linha do aCols esta deletada.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols)][len(aHeader)+1] :=  .F.
	Endif	                                                           
Else
	aHeader := aClone(aHeaderB2)
	aCols   := aClone(aColsB2)
End

DEFINE MSDIALOG oDlg2 TITLE STR0015 From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL //"Avaliacao da Intituicao de Ensino/Curso"
EnChoice( cAlias, nReg, nOpc,,,,aCpoEnch2, aPosObj[1], aAltera, , , , , , , .T.)
oGetd2	:=MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"A370B2LOk","A370B2TOk","+JGH_ITEM",.T.)
ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2, { ||Iif(oGetd2:TudoOk(), (nOpca:=1, oDlg2:End()),nOpca := 0)},{||nopca:= 0, oDlg2:End() },,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se usuario confirmar a inclusao na tela de Avaliacao da Instituicao/Curso³
//³Grava conteudo do aCols e aHeader pra gravar tabela JGH somente se usua- ³
//³rio confirmar a inclusao/alteracao na tela principal.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nOpcA == 1
	aHeaderB2 := aClone(aHeader)
	aColsB2   := aClone(aCols)
EndIf

RestArea(aAreaAnt)
RestInter()

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A370B2LOk³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados (JGH)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A370B2LOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACA370B2                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A370B2Lok(nLinha,lTudoOk)
Local lRet     := .T.	
Local nPosRA   := aScan( aHeader, { |x| Alltrim(x[2])=="JGH_CODTOP" } )	
Local nInd     := 0
Local nLen     := Len( aCols )

nLinha  := If( ValType( nLinha ) == "N", nLinha, n )

DEFAULT lTudoOk := .f.

If !aCols[nLinha][Len(aHeader) + 1]

	For nInd := 1 to nLen
	
		If !GdDeleted(nInd) .And. aCols[nInd,nPosRA] == aCols[nLinha,nPosRA] .And. nLinha # nInd 
			lRet := .F.
			Exit
		Endif
		
	Next nInd
                
    If !lRet 
		MsgAlert( STR0016 )  //"Tópico duplicado."
	EndIf

EndIf
Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A370B2TOk³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida todas as linhas do aCols (JGH)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A370B2TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACA370B2                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A370B2Tok()
Local lRet := .T. 
Local nInd := 0   

For nInd:=1 To Len(aCols)
	If !A370B2lOk(nInd,.t.)
		lRet := .f.
		Exit
	EndIf	
Next nInd

If lRet
	lRet := MaCheckCols(aHeader,aCols,n)
Endif
Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370Ver³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o aluno ja esta no acols. Se estiver, nao in-  ³±±
±±³          ³clui novamente atraves do Botao.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370Ver(Numero do RA)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Aca370B1                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370Ver(cRA)
Local lRet  := .T.
Local nCols := 0

For nCols := 1 to Len(aCols)
	If !GdDeleted(nCols) .And. GdFieldGet("JE5_NUMRA",nCols ) == cRA
		lRet := .F.
		Exit
	Endif
Next

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A370Par  ³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se os campos chave do cabecalho foram alterados.  ³±±
±±³          ³Em caso afirmativo, limpa o aCols                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A370Par()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Acaa370 - Valid de campos da tabela JBT                   ³±±
±±³    		 ³ JBT_CODCUR, JBT_UNIDAD e JBT_TIPO                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A370Par()
Local nInd     := 0 
Local nSeek    := 0
Local cCampo   := ReadVar()
Local lControl := .F.                                                 

If(nSeek:=Ascan(aCont,{|x| x[1]== Alltrim(cCampo)})) > 0
	 lControl := aCont[nSeek,2] <> &(cCampo)
Endif

If lControl
	aCols := {}
	AADD(aCols,Array(Len(aHeader)+1))		
	For nInd:=1 To Len(aHeader)
		If AllTrim(aHeader[nInd][2]) == "JE5_ITEM"
			aCols[Len(aCols)][nInd] := PadR("01", TamSX3("JE5_ITEM")[01])
    	Else
			aCols[Len(aCols)][nInd] := CriaVar(aHeader[nInd,2])
		EndIf
	Next nInd                              
	aCols[len(aCols),len(aHeader)+1]:= .F.
	oGetD:oBrowse:Refresh()
Endif

Return .T.

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370Fil³ Autor ³ Alessandro Eric       ³ Data ³ 28/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Filtro para a consulta padrao.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370Fil()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370Fil()
Local lRet := .T.
Local cChave := ""

cChave := M->JBT_ANOLET

If JBE_ANOLET == cChave

	JAH->(dbSetOrder(1))//JAH_FILIAL+JAH_CODIGO
	JAH->(MsSeek(xFilial("JAH")+JBE->JBE_CODCUR))
	If JAH->JAH_CURSO <> M->JBT_CODCUR //CURSO PADRO NAO E O MESMO QUE O CURSO PADRAO DA ENCHOICE
		lRet := .F.	
	Else
		IF !Empty( M->JBT_UNIDAD )	//Se a unidade nao estiver preenchida desconsidera-la.
	    	If JAH->JAH_UNIDAD == M->JBT_UNIDAD
				If M->JBT_TIPO == "1"
					If JBE->JBE_ATIVO == "1" .AND. JBE_PERLET == "01"
						lRet := .T.
					Else
						lRet := .F.
					Endif
				ElseIf M->JBT_TIPO == "2"
					If JBE->JBE_ATIVO == "5"
						lRet := .T.
					Else
						lRet := .F.
					Endif
				Endif
			Else
				lRet := .F.
			Endif
		Else
			If M->JBT_TIPO == "1"
				If JBE->JBE_ATIVO == "1" .AND. JBE_PERLET == "01"
					lRet := .T.
				Else
					lRet := .F.
				Endif
			ElseIf M->JBT_TIPO == "2"
				If JBE->JBE_ATIVO == "5"
					lRet := .T.
				Else
					lRet := .F.
				Endif
			Endif
		Endif
	Endif
Else
	lRet := .F.
Endif
Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370Gat³ Autor ³ Alessandro Eric       ³ Data ³ 28/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gatilho do campo JE5_NUMRA.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370GAT()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370GAT()
Local cAux   := ""
Local cQuery := ""
Local nPosRA := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_NUMRA"  } )
Local aArea  := GetArea()

cQuery := "SELECT JBE.JBE_NUMRA, JA2.JA2_NOME, JBE.JBE_CODCUR, JAH.JAH_DESC, JAH.JAH_TURNO, SX5.X5_DESCRI, JAH.JAH_UNIDAD, JA3.JA3_DESLOC "
cQuery += " FROM " + RetSqlName("JBE") + " JBE, " + RetSqlName("JA2") + " JA2, " 
cQuery += RetSqlName("JAH") + " JAH, " + RetSqlName("SX5") + " SX5, " 
cQuery += RetSqlName("JA3") + " JA3 " 
cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial("JBE") + "'"
cQuery += "   AND JA2.JA2_FILIAL = '" + xFilial("JA2") + "'"
cQuery += "   AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "'"
cQuery += "   AND SX5.X5_FILIAL  = '" + xFilial("SX5") + "'"
cQuery += "   AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "'"
If M->JBT_TIPO = '1' //Se aluno Ingressante
	cQuery += " AND JBE.JBE_PERLET = '01'"
	cQuery += " AND JBE.JBE_ATIVO = '1'"    
Else // Se aluno Formado
	cQuery += " AND JBE.JBE_ATIVO = '5'"
Endif
cQuery += " AND JBE.JBE_NUMRA  = JA2.JA2_NUMRA"
cQuery += " AND JBE.JBE_CODCUR = JAH.JAH_CODIGO"
cQuery += " AND	SX5.X5_TABELA  = 'F5'"
cQuery += " AND	SX5.X5_CHAVE   = JAH.JAH_TURNO"
IF !Empty( M->JBT_UNIDAD )	//Se a unidade nao estiver preenchida desconsidera-la.
	cQuery += " AND JA3.JA3_CODLOC = JAH.JAH_UNIDAD"
EndIF
cQuery += " AND JBE.JBE_ANOLET = '" + M->JBT_ANOLET + "'"
IF !Empty( M->JBT_UNIDAD )	//Se a unidade nao estiver preenchida desconsidera-la.
	cQuery += " AND JAH.JAH_UNIDAD = '" + M->JBT_UNIDAD + "'"
EndIF
cQuery += " AND JAH.JAH_CURSO  = '" + M->JBT_CODCUR + "'"

cQuery += " AND JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
cQuery += " AND JBE.JBE_NUMRA  = '" + M->JE5_NUMRA + "'
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB",.F.,.T.)

cAux := TRB->JA2_NOME
GdFieldPut("JE5_NOMALU",TRB->JA2_NOME  ,n)
GdFieldPut("JE5_CURORI",TRB->JBE_CODCUR,n)
GdFieldPut("JE5_DCURSO",TRB->JAH_DESC  ,n)
GdFieldPut("JE5_TURORI",TRB->JAH_TURNO ,n)
GdFieldPut("JE5_DTURNO",TRB->X5_DESCRI ,n)
GdFieldPut("JE5_UNIORI",TRB->JAH_UNIDAD,n)
GdFieldPut("JE5_DUNID" ,TRB->JA3_DESLOC,n)

TRB->(dbCloseArea())

RestArea(aArea)

Return cAux

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA370RA ³ Autor ³ Alessandro Eric       ³ Data ³ 28/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o campo JE5_NUMRA.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA370GAT()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370RA()
Local lRet := .F.
Local cChave := ""

cChave := M->JBT_ANOLET

JBE->(MsSeek(xFilial("JBE")+M->JE5_NUMRA))

While JBE->(!EOF()) .and. JBE->(JBE_FILIAL+JBE_NUMRA) == xFilial("JBE")+M->JE5_NUMRA .AND. !lRet
	If JBE->JBE_ANOLET == cChave
	
		JAH->(dbSetOrder(1))//JAH_FILIAL+JAH_CODIGO
		JAH->(MsSeek(xFilial("JAH")+JBE->JBE_CODCUR))
		If JAH->JAH_CURSO <> M->JBT_CODCUR //CURSO PADRO NAO E O MESMO QUE O CURSO PADRAO DA ENCHOICE
			lRet := .F.	
		Else
			If M->JBT_TIPO == "1"
				If JBE->JBE_ATIVO == "1" .AND. JBE->JBE_PERLET == "01"
					lRet := .T.
				Else
					lRet := .F.
				Endif
			ElseIf M->JBT_TIPO == "2"
				If JBE->JBE_ATIVO == "5"
					lRet := .T.
				Else
					lRet := .F.
				Endif
			Endif		
		Endif
	Else
		lRet := .F.
	Endif
	JBE->(DbSkip())
End	
If !lRet 
	MsgAlert( STR0018 )	//"Aluno não corresponde ao curso e período letivo informado."
Endif

Return lRet


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A370Chav ³ Autor ³ Regiane Rocha Barreira³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida se ja existe registro com a chave informada.		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A370Chav()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Acaa370 - Valid do campo JBT_CODCUR                 		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A370Chav()
Local lRet := .T.

If !Empty(JBT->JBT_CODCUR) .AND. !Empty(JBT->JBT_TIPO) .AND. !Empty(JBT->JBT_ANOLET)
	If FreeForUse( "JBT", M->( JBT_CODCUR+JBT_ANOLET+JBT_UNIDAD+JBT_TIPO) )
		lRet := ExistChav( "JBT", M->( JBT_CODCUR+JBT_ANOLET+JBT_UNIDAD+JBT_TIPO) )
	EndIf
Endif

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A370When ³ Autor ³ Regiane Rocha Barreira³ Data ³ 12/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna o When dos campos JE5_NOTA e JE5_CONCEI			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A370When()      	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Acaa370-Chamada do X3_WHEN dos campos JE5_NOTA e JE5_CONCEI³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A370When()

Local lRet := .F.

If !Empty(M->JBT_UNIDAD)
	If ReadVar() == "M->JE5_NOTA"
		If (n = 1 .AND. Empty(GdFieldGet("JE5_CONCEI",1))) .OR. (n > 1 .AND. !Empty(GdFieldGet("JE5_NOTA",1)))
			lRet := .T.
		EndIf
	ElseIf ReadVar() == "M->JE5_CONCEI"
		If (n = 1 .AND. Empty(GdFieldGet("JE5_NOTA",1))) .OR. (n > 1 .AND. !Empty(GdFieldGet("JE5_CONCEI",1)))
			lRet := .T.
		EndIf
	Else
		lRet := .T.
	EndIf
Endif
Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Aca370Rel³ Autor ³ Alessandro Eric       ³ Data ³ 20/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna o X3_RELAC da tabela JE5							 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACA370REL(CAMPO) 	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Acaa370-Chamada do X3_VALID da tabela JE5                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370Rel(cCampo)
Local cTexto   := ""
Local nPosCur  := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_CURORI"  } )
Local nPosUnid := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_UNIORI"  } )
Local nPosTurn := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_TURORI"  } )

IF Inclui .OR. Empty(GdFieldGet("JE5_NUMRA",LEN(ACOLS)))
	cTexto := ""
Else
	If cCampo == "JE5_UNIORI"
		cTexto := POSICIONE("JAH",1,xFilial("JAH")+aCols[LEN(ACOLS)][nPosCur],"JAH_UNIDAD")
	ElseIf cCampo == "JE5_DUNID"
		cTexto := POSICIONE("JA3",1,xFilial("JA3")+aCols[LEN(aCols)][nPosUnid],"JA3_DESLOC")
	ElseIf cCampo == "JE5_DTURNO"
		cTexto := POSICIONE("SX5",1,xFilial("SX5")+"F5"+aCols[LEN(aCols)][nPosTurn],"X5_DESCRI")
	ElseIf cCampo == "JE5_TURORI"
		cTexto := POSICIONE("JAH",1,xFilial("JAH")+aCols[LEN(ACOLS)][nPosCur],"JAH_TURNO")
	ElseIf cCampo == "JE5_DCURSO"
		cTexto := Posicione("JAH",1,xFilial("JAH")+aCols[LEN(ACOLS)][nPosCur],"JAH_DESC")
	ElseIf cCampo == "JE5_CURORI"
		cTexto := Posicione("JBE",1,xFilial("JBE")+JE5->JE5_NUMRA,"JBE_CODCUR")
	ElseIf cCampo == "JE5_NOMALU"
		cTexto := Posicione("JA2",1,xFilial("JA2")+JE5->JE5_NUMRA,"JA2_NOME")
	Endif
Endif
Return cTexto

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Aca370Rel³ Autor ³ Alessandro Eric       ³ Data ³ 20/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna o X3_RELAC da tabela JE5							 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACA370REL(CAMPO) 	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Acaa370-Chamada do X3_VALID da tabela JE5                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA370Val()
Local cCampo := ReadVar()
Local nPosNota := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_NOTA"   } )
Local nPosConc := aScan( aHeader, { |x| Alltrim(x[2])=="JE5_CONCEI" } )
Local i := 0

If AllTrim(cCampo) == "M->JE5_NOTA"
	If n == 1
		For i := 1 to Len(aCols)
			aCols[i][nPosConc] := Space(Len(JE5->JE5_CONCEI))
		Next i
	Endif
ElseIf AllTrim(cCampo) == "M->JE5_CONCEI"
	If n == 1
		For i := 1 to Len(aCols)
			aCols[i][nPosNota] := 0
		Next i
	Endif
Endif

Return .T.    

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
	Local aRotina 	:= 	{ 	{ STR0002 ,"AxPesqui" , 0, 1},;  //"Pesquisar"
							{ STR0003 ,"ACA370Man", 0, 2},;	  //"Visualizar"
							{ STR0004 ,"ACA370Man", 0, 3},;	  //"Incluir"
							{ STR0005 ,"ACA370Man", 0, 4},;	  //"Alterar"
							{ STR0006 ,"ACA370Man", 0, 5}}	  //"Excluir"
	
Return aRotina