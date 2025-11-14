#INCLUDE "ACAA780.CH" 
#INCLUDE "PROTHEUS.CH"

#DEFINE _CRLF	Chr(13) + Chr(10)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA780  ³ Autor ³ Gustavo Henrique      ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento de Locais x Faxa de Inscricao e Boleto.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz³22/08/07³128228³Ajustes no Fonte - Data Base e SX's      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function ACAA780()
AjustaSX3()

Private aRotina   := MenuDef() // Implementa menu funcional
Private cCadastro := STR0006 // Cadastro de Locais x Faixa de Inscricao e Boleto
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³Ajustes necessarios no Data Base e SX's³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaDBSX()

AAdd( aObjects, { 100, 100, .T., .F. } )
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"JA3")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACA780Man ³ Autor  ³ Gustavo Henrique    ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA780Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA780                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA780Man(cAlias,nReg,nOpc)

Local oDlg						// Janela de dados
Local cCampo		:= ""       // Auxiliar para criacao das colunas do aCols
Local cKeyJDI		:= ""		// Chave de pesquisa para preenchimento do aCols
Local lLinJDIVazia	:= ""       // Linha vazia no aCols do arquivo JDI quando .T.
Local nInd			:= 0  		// Contador de laco For/Next
Local nOpca			:= 0  		// Recebe o valor de saida da DIALOG - Quando "1"
Local nSaveSX8      := GetSX8Len()

Private nUsado 		:= 0
Private aCols		:= {}
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private oGetd

// bloqueia acesso simultaneos para a alteracao e exclusao
if nOpc == 4 .or. nOpc == 5
	if !SoftLock("JA3")
		Return
	endif
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria do Header de Horarios (JA3)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( cAlias, INCLUI )

cKeyJDI := xFilial( "JDI" ) + JA3->JA3_CODLOC

dbSelectArea("JDI")		// Itens de horarios
dbSetOrder(1)   		// Ordem: Local + Item

lLinJDIVazia := JDI->( !dbSeek( cKeyJDI ) )

dbSelectArea("SX3")
MsSeek("JDI")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Faixas de inscricao e boleto ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == "JDI")
	
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		
		Aadd(aHeader,{ alltrim( X3Titulo() )	,;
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
	SX3->( dbSkip() )
	
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLinJDIVazia .Or. nOpc == 3
	
	nTamAcols := 1
	aCols     := Array( 1, Len(aHeader) + 1 )
	
	dbSelectArea("SX3")
	MsSeek("JDI")
	
	nUsado := 0
	
	While !Eof() .And. (X3_ARQUIVO == "JDI")
		
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
			nUsado++
			If AllTrim(SX3->X3_CAMPO) == "JDI_ITEM"
				aCols[1][nUsado] := "01"
			Else
				aCols[1][nUsado] := CriaVar(AllTrim(X3_CAMPO))
			EndIf
		Endif
		
		SX3->( dbSkip() )
		
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[1][nUsado+1] := .F.
	
ElseIf !lLinJDIVazia

	aCols := {}

	JDI->(dbSetOrder(1))   		// Ordem: Codigo do Local + Item

	While JDI->( ! EoF() .and. JDI->JDI_FILIAL + JDI->JDI_CODLOC == cKeyJDI )
		
		AADD(aCols,Array(Len(aHeader)+1))
		
		For nInd := 1 To Len(aHeader)
			
			cCampo := AllTrim(aHeader[nInd,2])
			
			If aHeader[nInd,10] # "V"
				aCols[Len(aCols)][nInd] := JDI->(FieldGet(FieldPos(cCampo)))
			Else
				aCols[Len(aCols)][nInd] := CriaVar(cCampo)
			Endif
			
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		
		JDI->( dbSkip() )
		
	EndDo
	
	nTamAcols := Len(aCols)
	
EndIf

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, nReg,nOpc,,,,, aPosObj[1],, , , , , , ,.T. )

oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA780LOk","ACA780TOk","+JDI_ITEM",.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()})

If nOpcA == 1 .and. nOpc # 2

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ( nOpc # 5 ) .or. ( nOpc == 5 .And. A780VerExc() )
		ACA780Grava( nOpc, nSaveSX8 )
	endif

Else
	
	RollBackSX8()
	
Endif

JA3->( msUnlock())            

dbSelectArea(cAlias)

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA780Grava³ Autor ³ Gustavo Henrique      ³ Data ³ 08/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes ao cadastro de     ³±±
±±³          ³Locais x Faixa de Inscricao e Boleto                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA780Grava(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ ACAA780                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³REVISOES DO PROGRAMA		                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ´±±
±±³Autor			 ³ BOPS	 ³Alteracao							  ³Data		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo de Souza  ³ 89401 ³Alterado forma de pesquisa de vali- ³15/Dez/05³±±
±±³                  ³       ³dacao de n. coluna da getdados por  ³         ³±±
±±³                  ³       ³nome do campo.                      ³         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA780Grava( nOpc, nSaveSX8 )
Local nInd      := 0							// Indexador de laco For/Next
Local nCpo      := 0							// Indexador de laco For/Next para gravacao de campos
Local nPosCpo   := 0							// Posicao de um determinado campo no aCols
Local lAtuDados := .F.							// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local lAppend   := If( nOpc == 3, .T., .F. )  	// Se for inclusao o append = .T.
Local nA    := 0
Local bCampo   := {|nCpo| Field(nCpo)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procede inclusao, alteracao ou exclusao do Header do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o processamento nao for de Exclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nOpc != 5 )
	dbSelectArea("JA3")
	MsSeek( xFilial( "JA3" ) + M->JA3_CODLOC )
	
	RecLock( "JA3", lAppend )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos campos do JA3 - Header de Locais.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	For nA := 1 To FCount()     
	 cFilial  := xFilial( "JA3" )
	    If "FILIAL" $ Field(nA)
			FieldPut( nA, cFilial )
		ELSEIf Type( "M->"+Eval(bCampo, nA) ) <> "U"
			FieldPut(nA, M->&(Eval(bCampo, nA)))
		EndIf		
	Next nA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe ponto de entrada para a inclusao.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("AC780GRV")
		U_AC780GRV()
	EndIf
	
	If nOpc == 3
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
	EndIf
	JA3->( MsUnLock() )
	
EndIf

dbSelectArea("JDI")		// Itens do Cadastro de Horarios
dbSetOrder(1)   		// Ordem: Codigo do Horario + Item

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza dados referentes aos Itens do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd :=1 To Len(aCols)

	If JDI->( MsSeek( xFilial( "JDI" ) + M->JA3_CODLOC + aCols[nInd][GDFieldPos( "JDI_ITEM" )] ) )

		RecLock("JDI",.F.)
		JDI->JDI_CODLOC := M->JA3_CODLOC

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5) .or. GDDeleted(nInd)
			dbDelete()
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
		If !GDDeleted(nInd) .and. If( Len(aCols)==1, !Empty(aCols[nInd, GDFieldPos("JDI_INSINI")]) ;
			 .or. !Empty(aCols[nInd, GDFieldPos("JDI_BOLINI")]), .T.) 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros e atualizacao de campos chaves ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock( "JDI", .T. )
			
			JDI->JDI_FILIAL := xFilial( "JDI" )
			JDI->JDI_CODLOC := M->JA3_CODLOC
			
			lAtuDados := .T.
			
		EndIf
		
	EndIf
	
	If lAtuDados
		
		For nCpo :=1 To FCount()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := GDFieldPos(Field(nCpo))
			
			If nPosCpo > 0 .And. !Empty( aCols[nInd][nPosCpo] )
				FieldPut(nCpo,aCols[nInd][nPosCpo])
			EndIf
			
		Next nCpo
		
		lAtuDados := .F.

	EndIf
	
	MsUnLock()
	
Next nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc == 5)
	dbSelectArea("JA3")
	MsSeek(xFilial("JA3")+M->JA3_CODLOC)
	
	RecLock("JA3",lAppend)
	dbDelete()
	MsUnLock()
EndIf

End Transaction

Return(.T.)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA780LOk³ Autor ³ Gustavo Henrique      ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA780LOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA780                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA780LOk()

Local lRet		:= .T.
Local cInsIni	:= ""
Local cInsFim	:= ""
Local cBolIni	:= ""
Local cBolFim	:= ""

If	! GDDeleted(n) .and.;
	! Empty( aCols[n,GDFieldPos("JDI_INSINI")] ) .or. ! Empty( aCols[n,GDFieldPos("JDI_BOLINI")] ) .or.;
	! Empty( aCols[n,GDFieldPos("JDI_INSFIM")] ) .or. ! Empty( aCols[n,GDFieldPos("JDI_BOLFIM")] )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a numeracao inicial nao seja informada inicializa com zero ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( aCols[n,GDFieldPos("JDI_INSINI")] ) .and. ! Empty( aCols[n,GDFieldPos("JDI_INSFIM")] )
		aCols[n,GDFieldPos("JDI_INSINI")] := StrZero(Val(aCols[n,GDFieldPos("JDI_INSINI")]),TamSX3("JDI_INSINI")[1])
	EndIf
	
	If Empty( aCols[n,GDFieldPos("JDI_BOLINI")] ) .and. ! Empty( aCols[n,GDFieldPos("JDI_BOLFIM")] )
		aCols[n,GDFieldPos("JDI_BOLINI")] := StrZero(Val(aCols[n,GDFieldPos("JDI_BOLINI")]),TamSX3("JDI_BOLINI")[1])
	EndIf
	
	cInsIni	:= aCols[n,GDFieldPos("JDI_INSINI")]
	cInsFim	:= aCols[n,GDFieldPos("JDI_INSFIM")]
	cBolIni	:= aCols[n,GDFieldPos("JDI_BOLINI")]
	cBolFim	:= aCols[n,GDFieldPos("JDI_BOLFIM")]
	
	lRet := ! Empty( cInsIni ) .or. ! Empty( cInsFim ) .or. ! Empty( cBolIni ) .or. ! Empty( cBolFim )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica numeracoes iniciais e finais ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		lRet := If( !Empty(cInsIni), !Empty(cInsFim), .T. )
		If ! lRet
			// No. de incrição final em branco.
			MsgInfo( STR0009 )
		Else
			lRet := If( !Empty(cBolIni), !Empty(cBolFim), .T. )
			If ! lRet
				// No. de boleto final em branco.
				MsgInfo( STR0010 )
			Else
				lRet := Val(cInsFim) >= Val(cInsIni)
				If ! lRet
					// No. de inscrição final deve ser maior ou igual a inscrição inicial.
					MsgInfo( STR0007 )
				Else
					lRet := Val(cBolFim) >= Val(cBolIni)
					If ! lRet
						// No. de boleto final deve ser maior ou igual ao boleto inicial.
						MsgInfo( STR0008 )
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a quantidade de boletos informadas eh a mesma qtde. de inscricoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .and. ! Empty( cInsFim ) .and. ! Empty( cBolFim )
		nTotIns := Val(cInsFim) - Val(cInsIni)
		nTotBol := Val(cBolFim) - Val(cBolIni)
		
		lRet := nTotIns == nTotBol
		
		If ! lRet
			// Total de inscricoes diferente do total de boletos
			MsgInfo( STR0011 )
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe algum candidato ou unidade na numeração informada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .and. Inclui
		lRet := A780ValIns( cInsIni, cInsFim )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe algum boleto ou unidade na numeração informada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .and. Inclui
		lRet := A780ValBol( cBolIni, cBolFim )
	EndIf

	if Len(aCols)>1 .and. n>1
		if cInsIni <= aCols[n-1,GDFieldPos("JDI_INSFIM")] .or. cBolIni <= aCols[n-1,GDFieldPos("JDI_BOLFIM")]
			Aviso(STR0016,STR0017,{"OK"}) //"Aviso!"###"Existem conflitos entre os intervalos informados!"
			lRet:=.F.
		endif
	endif
		
EndIf
	
Return( lRet )
	
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA780TOk³ Autor ³ Gustavo Henrique      ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA780TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	 ,	 ³ ACAA780                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA780TOk()
Local lRet 		:= .T.
Local nCount :=1

if Len(aCols)>1
	For nCount := 2 to Len(aCols)
		if aCols[nCount,GDFieldPos("JDI_INSINI")] <= aCols[nCount-1,GDFieldPos("JDI_INSFIM")] .or.;
		   aCols[nCount,GDFieldPos("JDI_BOLINI")] <= aCols[nCount-1,GDFieldPos("JDI_BOLFIM")]
			Aviso(STR0016,STR0017,{"OK"}) //"Aviso!"###"Existem conflitos entre os intervalos informados!"
			lRet:=.F.
			Exit
		endif			
	Next nCount
endif

Return( lRet )
	
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A780ValBol³ Autor ³ Gustavo Henrique    ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida numeracao de boleto digitada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A780ValBol()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPC1 - Numero de boleto inicial                          ³±±
±±³          ³EXPC2 - Numero de boleto final                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ACAA780                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A780ValBol( cNumIni, cNumFim )
	
Local lRet := .T.
Local cPrefixo	:= &(GetMV( "MV_ACPRFPS" ))
Local cTipo		:= GetMV( "MV_ACTPTPS" )
Local cParcela	:= GetMV( "MV_1DUP" )

SE1->( dbSetOrder( 1 ) )
SE1->( dbSeek( xFilial( "SE1" ) + cPrefixo + cNumIni + cParcela + cTipo, .T. ) )

If SE1->(!Eof())
	lRet := Val( SE1->E1_NUM ) > Val( cNumIni )
Endif

SE1->( dbSetOrder( 1 ) )
SE1->( dbSeek( xFilial( "SE1" ) + cPrefixo + cNumFim + cParcela + cTipo, .T. ) )

If SE1->(!Eof())
	lRet := Val( SE1->E1_NUM ) > Val( cNumFim )
Endif
	
If lRet
	// Já existe boleto gerado nesta numeração:
	MsgInfo( STR0012 + allTrim( SE1->E1_NUM ) + " ( " +cPrefixo+"/"+cTipo+"/"+cParcela+" )" )
Else
	lRet := .T.
EndIf

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A780ValIns³ Autor ³ Gustavo Henrique    ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida numeracao de inscricao digitada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A780ValIns()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPC1 - Numero de inscricao inicial                       ³±±
±±³          ³EXPC2 - Numero de inscricao final                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ACAA780                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A780ValIns( cInsIni, cInsFim )

Local lRet := .T.

JA1->( dbSetOrder( 1 ) )
JA1->( dbSeek( xFilial( "JA1" ) + cInsIni, .T. ) )

If JA1->(!Eof())
	lRet := Val( JA1->JA1_CODINS ) > Val( cInsFim )
Endif
	
If ! lRet
	// Já existe candidato inscrito gerado nesta numeração:
	MsgInfo( STR0013 + RTrim( JA1->JA1_CODINS ) )
EndIf

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A780Insc  ³ Autor ³ Gustavo Henrique    ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se existe algum local com a inscricao informada  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±³Sintaxe	 ³A780Insc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPC1 - Numero de inscricao                               ³±±
±±³          ³EXPC1 - Indica se eh a numeracao inicial ou final         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ACAA780                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A780Insc( cCodIns, lIni )

Local lRet    := .T.
Local aArea   := GetArea()
Local cQuery  := ""
Local nInsIni := aScan( aHeader, { |x| x[2] == AllTrim("JDI_INSINI") } )

Default lIni := .T.

cQuery := "SELECT JA3.JA3_DESLOC DESLOC, JDI.JDI_INSINI INSINI, JDI.JDI_INSFIM INSFIM "
cQuery += "FROM " + RetSQLName("JDI") + " JDI, " + RetSQLName("JA3") + " JA3 "
cQuery += "WHERE "
cQuery += "    JDI.JDI_FILIAL = '" + xFilial("JDI") + "' "
cQuery += "AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
cQuery += "AND JA3.JA3_CODLOC = JDI.JDI_CODLOC "
cQuery += "AND JDI.JDI_CODLOC <> '" + M->JA3_CODLOC + "' "

If lIni
	cQuery += "AND (JDI.JDI_INSINI <= '" + M->JDI_INSINI + "' AND JDI.JDI_INSFIM >= '" + M->JDI_INSINI + "') "
Else
	cQuery += "AND ((JDI.JDI_INSINI BETWEEN '" + aCols[n,nInsIni] + "' AND '" + M->JDI_INSFIM + "') "
	cQuery += "OR   (JDI.JDI_INSFIM BETWEEN '" + aCols[n,nInsIni] + "' AND '" + M->JDI_INSFIM + "')) "
EndIf

cQuery += "AND JA3.D_E_L_E_T_ = ' '"
cQuery += "AND JDI.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T. )

TRB->( dbGoTop() )

If TRB->( ! EoF() )
	// Já existe local utilizando esta numeração de inscrição:
	MsgInfo( STR0014 + _CRLF + RTrim(TRB->DESLOC) + ", " + AllTrim(TRB->INSINI) + " - " + AllTrim(TRB->INSFIM) )
	lRet := .F.
EndIf

TRB->( dbCloseArea() )

RestArea( aArea )

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A780Boleto³ Autor ³ Gustavo Henrique    ³ Data ³ 08/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se existe algum local com o boleto informado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A780Boleto()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPC1 - Numero do boleto                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ACAA780                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A780Boleto( cNumBol, lIni )

Local aArea   := GetArea()
Local cQuery  := ""
Local nBolIni := aScan( aHeader, { |x| x[2] == AllTrim("JDI_BOLINI") } )
Local lRet    := .T.

Default lIni := .T.

cQuery := "SELECT JA3.JA3_DESLOC DESLOC, JDI.JDI_BOLINI BOLINI, JDI.JDI_BOLFIM BOLFIM "
cQuery += "FROM " + RetSQLName("JDI") + " JDI, " + RetSQLName("JA3") + " JA3 "
cQuery += "WHERE "
cQuery += "    JDI.JDI_FILIAL = '" + xFilial("JDI") + "' "
cQuery += "AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
cQuery += "AND JA3.JA3_CODLOC = JDI.JDI_CODLOC "
cQuery += "AND JDI.JDI_CODLOC <> '" + M->JA3_CODLOC + "' "

If lIni
	cQuery += "AND (JDI.JDI_BOLINI <= '" + M->JDI_BOLINI + "' AND JDI.JDI_BOLFIM >= '" + M->JDI_BOLINI + "') "
Else
	cQuery += "AND ((JDI.JDI_BOLINI BETWEEN '" + aCols[n,nBolIni] + "' AND '" + M->JDI_BOLFIM + "') "
	cQuery += "OR   (JDI.JDI_BOLFIM BETWEEN '" + aCols[n,nBolIni] + "' AND '" + M->JDI_BOLFIM + "')) "
EndIf

cQuery += "AND JA3.D_E_L_E_T_ = ' '"
cQuery += "AND JDI.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T. )

TRB->( dbGoTop() )

If TRB->( ! EoF() )
	// Já existe local utilizando esta numeração de boleto:
	MsgInfo( STR0015 + _CRLF + RTrim(TRB->DESLOC) + ", " + AllTrim(TRB->BOLINI) + " - " + AllTrim(TRB->BOLFIM) )
	lRet := .F.
EndIf

TRB->( dbCloseArea() )

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAA780  º Autor ³ Gustavo Henrique   º Data ³  09/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se o local estah sendo usado pelo sistema, e se   º±±
±±º          ³ pode ser excluido.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A780VerExc()

local lRet   := .T.
local aArea  := GetArea()
local cQuery := ""

JCK->( dbSetOrder( 1 ) )
JA4->( dbSetOrder( 1 ) )

lRet := ! JCK->( dbSeek( xFilial("JCK") + M->JA3_CODLOC ) )

if lRet
	lRet := ! JA4->( dbSeek( xFilial("JA4") + M->JA3_CODLOC ) )
endif

if lRet
	
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JDD") + " JDD "
	cQuery += " Where JDD_FILIAL = '" + xFilial("JDD")  + "' "
	cQuery += "   and JDD_UNIDAD = '" + M->JA3_CODLOC + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
	TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
	
	lRet := ( QRYEXC->QUANT == 0 )
	
	QRYEXC->( dbCloseArea() )
	
endif

if lRet
	
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JCW") + " JCW "
	cQuery += " Where JCW_FILIAL = '" + xFilial("JCW")  + "' "
	cQuery += "   and JCW_CODLOC = '" + M->JA3_CODLOC + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
	TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
	
	lRet := ( QRYEXC->QUANT == 0 )
	
	QRYEXC->( dbCloseArea() )
	
endif

if lRet
	
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JBJ") + " JBJ "
	cQuery += " Where JBJ_FILIAL = '" + xFilial("JBJ")  + "' "
	cQuery += "   and JBJ_UNIDAD = '" + M->JA3_CODLOC + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
	TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
	
	lRet := ( QRYEXC->QUANT == 0 )
	
	QRYEXC->( dbCloseArea() )
	
endif

if lRet
	
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JCV") + " JCV "
	cQuery += " Where JCV_FILIAL = '" + xFilial("JCV")  + "' "
	cQuery += "   and JCV_CODLOC = '" + M->JA3_CODLOC + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
	TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
	
	lRet := ( QRYEXC->QUANT == 0 )
	
	QRYEXC->( dbCloseArea() )
	
endif

if lRet
	
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JA1") + " JA1 "
	cQuery += " Where JA1_FILIAL = '" + xFilial("JA1")  + "' "
	cQuery += "   and ( JA1_CAMPUS = '" + M->JA3_CODLOC + "' or JA1_LOCINS = '" + M->JA3_CODLOC + "' or JA1_LOCAL = '" + M->JA3_CODLOC + "' ) "
	cQuery += "   and D_E_L_E_T_ != '*' "
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
	TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
	
	lRet := ( QRYEXC->QUANT == 0 )
	
	QRYEXC->( dbCloseArea() )
	
endif

if lRet
	
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JAH") + " JAH "
	cQuery += " Where JAH_FILIAL = '" + xFilial("JAH")  + "' "
	cQuery += "   and JAH_UNIDAD = '" + M->JA3_CODLOC + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
	TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
	
	lRet := ( QRYEXC->QUANT == 0 )
	
	QRYEXC->( dbCloseArea() )
	
endif

if lRet
	
	if JCF->( FieldPos("JCF_UNIDAD") ) > 0
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JCF") + " JCF "
		cQuery += " Where JCF_FILIAL = '" + xFilial("JCF")  + "' "
		cQuery += "   and JCF_UNIDAD = '" + M->JA3_CODLOC + "' "
		cQuery += "   and D_E_L_E_T_ != '*' "
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
		TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
		
		lRet := ( QRYEXC->QUANT == 0 )
		
		QRYEXC->( dbCloseArea() )
	endif
	
endif

if ! lRet
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao nao pode ser realizada. O local selecionado para exclusao esta em uso no sistema. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA780_01")
	
endif

RestArea( aArea )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaDBSXºAutor  ³ Icaro Queiroz      º Data ³ 21/Agosto/07 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Fara os ajustes necessarios nos SX's e tambem excluira o    º±±
±±º          ³ indice antigo no Banco de Dados, dando um <<REFRESH>> sem a º±±
±±º          ³ necessidade de baixar o <<TOP>> e reabrindo a tabela.       º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional - ACAA780                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaDBSX()
Local lSix      := .F.	//Verifica se houve atualizacao
Local aSix      := {}	//Array que armazenara os indices
Local aEstrut   := {}	//Array com a estrutura da tabela SiX
Local i         := 0 	//Contador para laco
Local j         := 0 	//Contador para laco
Local cAlias    := ''	//Alias para tabelas
Local lDelInd   := .F.	//Para controlar se deve apagar o indice do Banco
Local lAtual	:= .T.	//Verifica se eh necessario executar o AjustaSx
Local cModo		:= ""	//Modo - (C)Compartilhado ou (E)Exclusivo
Local lModo		:= ""

dbSelectArea("SIX")
SIX->( dbSetOrder(1) )
SX2->( dbSetOrder(1) )

If SIX->( dbSeek( "JDI1" ) ) .And. SX2->( dbSeek( "JDI" ) )
	cModo := SX2->X2_MODO
	If AllTrim( SIX->CHAVE ) == "JDI_FILIAL+JDI_CODLOC+JDI_ITEM" .And. AllTrim( SX2->X2_UNICO ) == "JDI_FILIAL+JDI_CODLOC+JDI_ITEM"
		lAtual := .F.
	EndIf
EndIf

If lAtual
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³Define estrutura do array³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEstrut:= { "INDICE", "ORDEM", "CHAVE", "DESCRICAO", "DESCSPA", "DESCENG", "PROPRI", "F3",;
			    "NICKNAME", "SHOWPESQ" }
	
	aAdd(aSIX,{ "JDI",;   										//Indice
				"1",;                 							//Ordem
				"JDI_FILIAL+JDI_CODLOC+JDI_ITEM",;  			//Chave
				"Locais X Codigo Local X No. de Inscricao",;    //Descicao Port.
				"Locais X Codigo Local X No. de Inscricao",;    //Descicao Port.
				"Locais X Codigo Local X No. de Inscricao",;	//Descicao Port.
				"S",; 											//Proprietario
				"",;  											//F3
				"",;  											//NickName
				"S"}) 											//ShowPesq  
	
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³Grava as informacoes do array na tabela six³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For i := 1 To Len( aSIX )
		If !Empty( aSIX[i,1] )
			If !dbSeek( aSIX[i,1] + aSIX[i,2] )
				RecLock( "SIX", .T. )
				lDelInd := .F.
			Else
				RecLock( "SIX", .F. )
				*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				*³Se for alteracao precisa apagar o indice do banco³
				*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lDelInd := .T.
			EndIf

			If UPPER( AllTrim( CHAVE ) ) != UPPER( Alltrim( aSIX[i,3] ) )
				lSix := .T.

				If !( aSIX[i,1] $ cAlias )
					cAlias += aSIX[i,1]+"/"
				EndIf

				For j := 1 To Len( aSIX[i] )
					If FieldPos( aEstrut[j] ) > 0
						FieldPut( FieldPos( aEstrut[j] ), aSIX[i,j] )
					EndIf
				Next j

				SIX->( MsUnLock() )
	
				If lDelInd
					*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					*³Exclui sem precisar baixar o TOP³
					*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TcInternal( 60, RetSqlName( aSix[i,1] ) + "|" + RetSqlName( aSix[i,1] ) + aSix[i,2] )
				Endif
			EndIf
		EndIf
	Next i

	If SX2->( dbSeek( "JDI" ) ) .And. AllTrim( SX2->X2_UNICO ) <> "JDI_FILIAL+JDI_CODLOC+JDI_ITEM"
		RecLock( "SX2", .F. )
		SX2->X2_UNICO := "JDI_FILIAL+JDI_CODLOC+JDI_ITEM"
		SX2->( MsUnLock() )
	EndIf

	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³Modo - (C)Compartilhado ou (E)Exclusivo³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lModo := Iif( Upper( AllTrim( cModo ) ) == Upper( "E" ), .T., .F. )

	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³Forca o <<REFRESH>> no BD e reabre a tabela no modo usado pelo cliente³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCRefresh( "JDI" )
	ChkFile( "JDI", lModo )

EndIf

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX3 ºAutor  ³Denis D. Almeida    º Data ³  18/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste de Base de Dados                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()

Local aArea     := GetArea()
Local cX3_CBOX  := "1=Acervo;2=Unidade de Ensino;3=Ambas Opcoes;"

dbSelectArea("SX3")
DBGOTOP()

sx3->( dbSetOrder(2) )
if SX3->( dbSeek("JA3_ACERVO") )
	Reclock( "SX3", .F.)
	SX3->X3_CBOX   := cX3_CBOX
	SX3->( MsUnlock() )
endif

RestArea(aArea)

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
Local   aRotina 	:= 	{{STR0001, "AxPesqui" , 0, 1},; 	 	// Pesquisar
						{ STR0002, "ACA780Man", 0, 2},;	 		// Visualizar
						{ STR0003, "ACA780Man", 0, 3, 81},;	 	// Incluir
						{ STR0004, "ACA780Man", 0, 4, 82},;	 	// Alterar
						{ STR0005, "ACA780Man", 0, 5, 3}}		// Excluir


Return aRotina