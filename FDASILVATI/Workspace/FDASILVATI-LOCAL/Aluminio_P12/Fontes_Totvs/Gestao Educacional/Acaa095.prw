#INCLUDE "ACAA095.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA095  ³ Autor ³ Regiane Rocha Barreira³ Data ³20.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Disciplinas e Cursos para Monitoria                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA095()

Private cCadastro := STR0001 //'Disciplinas e Cursos para Monitoria'
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      ³
//³    2 - Simplesmente Mostra os Campos                                  ³
//³    3 - Inclui registros no Bancos de Dados                            ³
//³    4 - Altera o registro corrente                                     ³
//³    5 - Remove o registro corrente do Banco de Dados                   ³
//³    6 - Alteracao sem inclusao de registro                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := {	{STR0002 ,'AxPesqui'  ,0,1},;  //'Pesquisar'
						{STR0003 ,'ACAA095Mnt',0,2},;  //'Visualizar'
						{STR0004 ,'ACAA095Mnt',0,3},;  //'Incluir'
						{STR0005 ,'ACAA095Mnt',0,4},;  //'Alterar'
						{STR0006 ,'ACAA095Mnt',0,5} }  //'Excluir'

//-- Endereca a funcao de BROWSE
MBrowse( 6,1,22,75,'JEL' )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA095Mnt³ Autor ³ Regiane Rocha Barreira³ Data ³20.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao - Disciplinas e Cursos para Monitoria           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function ACAA095Mnt( cAlias, nReg, nOpcx )

//-- Controle de dimensoes de objetos
Local aSize	   := {}
Local aObjects := {}
Local aInfo	   := {}
Local aPosObj  := {}

//-- MSDialog
Local oDlgEsp

//-- EnchoiceBar
Local nOpca := 0

//-- Enchoice
Local aVisual := {}

//-- Controles Gerais
Local nA  := 0
Local lOk := .T.

//-- Enchoice
Private aAltera	:= {}
Private aTela[0][0]
Private aGets[0]
Private oEnch

//-- GetDados
Private aHeader	:= {}
Private aCols	:= {}
Private oGetD

//-- Se nao for inclusao executa o softlock
If nOpcx == 4 .or. nOpcx == 5
	If !SoftLock(cAlias)
		Return
	EndIf
EndIf

//-- Configura variaveis da Enchoice
RegToMemory( cAlias, nOpcx == 3 )

//-- Define campos da Enchoice que permitem alteracao
aAltera := {"JEL_QTDVAG","JEL_NOTMIN","JEL_MEDMIN"}

//-- Monta o Header
dbSelectArea("SX3")
dbSeek("JGP")
While !Eof() .And. (X3_ARQUIVO == "JGP") 
	If !(Alltrim(X3_CAMPO) $ "JGP_CODCON|JGP_DESCON|JGP_CODDIS|JGP_STATUS") .And. (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
		aAdd( aHeader, { Alltrim(X3Titulo()),AllTrim(X3_CAMPO),X3_PICTURE,X3_TAMANHO,X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,X3_ARQUIVO,X3_CONTEXT } )
	Endif
	dbSkip()
Enddo

//-- Monta o aCols
dbSelectArea('JGP')
JGP->( dbSetOrder( 4 ) )		//JGP_FILIAL+JGP_CODCON+JGP_CODDIS+JGP_ITEM
JGP->( MsSeek( xFilial("JGP") + M->JEL_CODCON + M->JEL_CODDIS ) )
While JGP->( !Eof() .And. JGP_FILIAL + JGP_CODCON + JGP_CODDIS == xFilial("JEL") + M->JEL_CODCON + M->JEL_CODDIS )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If	aHeader[nA,10] != "V"
			aCols[Len( aCols ), nA] := JGP->( FieldGet( FieldPos( aHeader[nA,2] ) ) )
		Else
			aCols[Len( aCols ), nA] := CriaVar( aHeader[nA,2])
		EndIf
	Next nA
	aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.

	JGP->( dbSkip() )
EndDo	

If	Empty( aCols )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If aHeader[nA,2] == "JGP_ITEM"
			aCols[1,nA] := "01"
		Else
			aCols[1,nA] := CriaVar( aHeader[nA,2] )
		EndIf
	Next nA
	aCols[1,Len(aHeader)+1] := .F.
EndIf

//-- Calcula as dimensoes dos objetos
aSize  := MsAdvSize(.T.)

AAdd( aObjects, { 100,30,.T.,.T. } )
AAdd( aObjects, { 100,70,.T.,.T. } )

aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
aPosObj:= MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
	//-- Monta a Enchoice.
	oEnch := MsMGet():New( cAlias, nReg,nOpcx,,,,,aPosObj[1],If( nOpcx == 4, aAltera, NIL ), 3, , , , , ,.T. )

	//-- Monta a Getdados JGP - Concurso x Disciplina x Curso
	//          MsGetDados(                nT ,               nL,             nB,               nR,                                          nOpc,    cLinhaOk,       cTudoOk,    cIniCpos,   lDeleta,    aAlter,nFreeze,lEmpty,                      nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
	oGetD	:= MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], Iif( nOpcx==5, 2,Iif( nOpcx==7, 2, nOpcx ) ),'ACAA095LOk()','AllWaysTrue','+JGP_ITEM', .T. )
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| Iif( Obrigatorio(aGets,aTela) .And. oGetD:TudoOk() .And. ACAA095TOk( nOpcx ),(nOpca:= 1, oDlgEsp:End()), nOpca:=0 ) }, {|| oDlgEsp:End() })

//-- Apos confirmar
If	nOpca == 1 .And. nOpcx != 2  	   
	Begin Transaction
		ACAA095Grv( nOpcx )
	End Transaction
EndIf

//-- Este unlock libera o softlock
(cAlias)->( MsUnLock() )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA095LOk³ Autor ³ Regiane Rocha Barreira³ Data ³20.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na troca de linha da GetDados.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function ACAA095LOk()

Local lRet	:= .T.
Local cCodCur := GDFieldGet( 'JGP_CODCUR' )
Local cPerLet := GDFieldGet( 'JGP_PERLET' )
Local cCodHab := GDFieldGet( 'JGP_CODHAB' )
Local nA		:= 0

If !GdDeleted( n )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida a obrigatoriedade dos Campos Curso e PerLet			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(GDFieldGet('JGP_CODCUR',n)) .or. Empty(GDFieldGet('JGP_PERLET',n))
		Help(" ",1,"OBRIGAT2")
		lRet := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Curso ja foi cadastrado						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aCols) > 1
		For nA := 1 To Len( aCols )
			If !GDDeleted(nA) .and. nA <> n
				If ((cCodCur + cPerLet + cCodHab) = (GDFieldGet('JGP_CODCUR', nA) + GDFieldGet('JGP_PERLET', nA) + GDFieldGet('JGP_CODHAB', nA)))
					Help(" ",1,"JAGRAVADO")			
					lRet := .F.
					Exit		
				EndIf
			EndIf			
		Next nA
	EndIf
EndIf

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA095Grv³ Autor ³ Regiane Rocha Barreira³ Data ³20.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Disciplinas e Cursos para Monitoria.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function ACAA095Grv( nOpcx )

Local nA		:= 0
Local nB		:= 0
Local nRegDEl	:= 0
Local lRet		:= .T.
Local lAtudados := .T.
Local nItem   	:= 0   // Sequenciador de itens 

If nOpcx <> 5	
	//-- Concurso x Disciplina para Monitoria.
	RecLock( "JEL", nOpcx== 3 )
	For nA := 1 TO JEL->( FCount() )
		If "FILIAL" $ Field(nA)
			JEL->( FieldPut( nA, xFilial("JEL") ) )
		Else
			If Type("M->"+FieldName(nA)) <> "U"
				JEL->( FieldPut( nA, M->&(FieldName(nA) ) ) )
			EndIf
		EndIf
	Next nA
	JEL->( MsUnLock() )
	
	//-- Concurso x Disciplina x Cursos para Monitoria.
	For nA := 1 To Len( aCols )

		lAtuDados := .F.

		If JGP->( MsSeek( xFilial("JGP") + JEL->JEL_CODCON + JEL->JEL_CODDIS + GDFieldGet( "JGP_ITEM", nA )))
			RecLock( "JGP", .F. )
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a linha do aCols estiver deletada 			³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If GDDeleted( nA )
				dbDelete()
				JGP->(MsUnLock())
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
			If !GDdeleted( nA )

				RecLock( "JGP", .T. )
					JGP->JGP_FILIAL := xFilial("JGP")
					JGP->JGP_CODCON := JEL->JEL_CODCON
					JGP->JGP_CODDIS := JEL->JEL_CODDIS

				lAtuDados := .T.

			EndIf
		EndIf

		If lAtuDados

			For nB := 1 To Len( aHeader )
				If Trim(aHeader[nB, 2] ) == "JGP_ITEM"
					nItem ++
					JGP->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), StrZero(nItem,2) ) )					
    			Else
					JGP->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), aCols[nA, nB] ) )
				EndIf
			Next nB                                                      
	
			JGP->(MsUnLock())
		EndIf
	Next nA
Else
	For nA := 1 To Len( aCols )
	
		dbSelectArea('JEO')
		JEO->( dbSetOrder( 1 ) )	//JEO_FILIAL + JEO_CODCON + JEO_CODCUR + JEO_PERLET + JEO_CODHAB +  JEO_CODDIS + JEO_TIPPRO + JEO_DTPRO
		If JEO->( MsSeek( xFilial("JEO") + JEL->JEL_CODCON + GDFieldGet( "JGP_CODCUR", nA ) + GDFieldGet( "JGP_PERLET", nA ) + GDFieldGet( "JGP_CODHAB", nA ) + JEL->JEL_CODDIS ) )
			MsgStop(STR0011 + Chr(13) + STR0012)	//"Exclusão não permitida." "Existem Provas que utilizam este Concurso para Monitoria."
			lRet := .F.
			Exit			
		EndIf	

		If lRet
			dbSelectArea('JEP')
			JEP->( dbSetOrder( 3 ) )	//JEP_FILIAL + JEP_CODCON + JEP_CODDIS + JEP_CODCUR + JEP_PERLET + JEP_CODHAB 
			If JEP->( MsSeek( xFilial("JEP") + JEL->JEL_CODCON + JEL->JEL_CODDIS + GDFieldGet( "JGP_CODCUR", nA ) + GDFieldGet( "JGP_PERLET", nA ) + GDFieldGet( "JGP_CODHAB", nA ) ) )
				MsgStop(STR0011 + Chr(13) + STR0013)	//"Exclusão não permitida." "Existem Alunos Inscritos para este Concurso para Monitoria."
				lRet := .F.
				Exit
			EndIf	
		EndIf

		If lRet
			dbSelectArea('JES')
			JES->( dbSetOrder( 2 ) )	//JES_FILIAL + JES_CODCUR + JES_PERLET + JES_CODHAB + JES_CODDIS
			If JES->( MsSeek( xFilial("JES") + GDFieldGet( "JGP_CODCUR", nA ) + GDFieldGet( "JGP_PERLET", nA ) + GDFieldGet( "JGP_CODHAB", nA ) + JEL->JEL_CODDIS ) )
				MsgStop(STR0011 + Chr(13) + STR0014)	//"Exclusão não permitida." "Existem Alunos Monitores para este Concurso para Monitoria."
				lRet := .F.
				Exit
			EndIf	
		EndIf

	Next nA		

	If lRet
		//-- Concurso x Disciplina para Monitoria.
		RecLock( "JEL", .F. )
			DbDelete()   
		MsUnLock()
	   
		//-- Concurso x Disciplina x Cursos para Monitoria.
		JGP->( dbSetOrder( 4 ) )	//JGP_FILIAL+JGP_CODCON+JGP_CODDIS+JGP_ITEM
		JGP->( MsSeek( xFilial("JGP") + JEL->JEL_CODCON + JEL->JEL_CODDIS ) )
		JGP->( DbEval( { ||	RecLock( "JGP", .F. ), DbDelete(), MsUnlock() },, { || 	!Eof() .And. JGP_FILIAL + JGP_CODCON + JGP_CODDIS = xFilial("JGP") + M->JEL_CODCON + M->JEL_CODDIS } ) )
	EndIf	
EndIf

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA095TOk³ Autor ³ Regiane Rocha Barreira³ Data ³20.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao do cadastro.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function ACAA095TOk( nOpcx, lCriterio )

Local lRet        := .T.
Local nA          := 0
Local nRegDEl     := 0
Default lCriterio := .F.

If nOpcx <> 5
	If !lCriterio
		lRet := ACAA095LOk()
	EndIf
	
	If lRet
		
		//-- Verifica se todos os itens foram marcados para exclusao.
		For nA := 1 To Len( aCols )
			If GDdeleted( nA )
				nRegDEl++
			EndIf
		Next nA
		   
		If nRegDel == Len( aCols )
		  	If nOpcx == 4
		   	MsgStop( STR0013 )  //"Para excluir todos os itens utilize a opção '###'."
		   	lRet  := .F.
		   EndIF
		EndIF
	EndIf
EndIf

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A095VldVag³ Autor ³ Regiane Rocha Barreira³ Data ³27.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do campo Quantidade de Vagas.		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function A095VldVag()

Local lRet	 := .T.
Local cQuery := ""       
Local aArea := GetArea()

cQuery := "SELECT COUNT(*) QUANT "
cQuery += "FROM " + RetSQLName("JEP") + " JEP, " + RetSQLName("JES") + " JES "

cQuery += "WHERE JEP.JEP_FILIAL = '"+xFilial("JEP")+"' "
cQuery += "AND JEP.JEP_CODCON   = '" + JEL->JEL_CODCON + "' "
cQuery += "AND JEP.JEP_CODDIS   = '" + JEL->JEL_CODDIS + "' "

cQuery += "AND JES.JES_FILIAL = '"+xFilial("JES")+"' "
cQuery += "AND JES.JES_NUMINS = JEP.JEP_NUMINS "

cQuery += "AND JEP.D_E_L_E_T_ =  ' ' "
cQuery += "AND JES.D_E_L_E_T_ =  ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQRY(,,cQuery), "TRB", .F., .F. )
TcSetField("TRB","QUANT","N",5,0)

If TRB->QUANT > 0
	If M->JEL_QTDVAG < TRB->QUANT
	   	MsgStop(STR0015)		//"A quantidade de vagas do concurso não pode ser inferior ao número de alunos inscritos para o mesmo!"
		lRet := .F.
	EndIf
EndIf

TRB->( dbCloseArea() )  
RestArea( aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA095Vld³ Autor ³ Cristiane Moreto      ³ Data ³29.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de campos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Function ACAA095Vld()

Local lRet := .T.
Local cCampo := ReadVar()

If cCampo == "M->JEL_MEDMIN" 
	If M->JEL_MEDMIN < M->JEL_NOTMIN
		MsgStop("A Média Mínima deve ser maior ou igual à Nota Mínima")
		lRet := .F.
	Endif           
Endif

Return(lRet)