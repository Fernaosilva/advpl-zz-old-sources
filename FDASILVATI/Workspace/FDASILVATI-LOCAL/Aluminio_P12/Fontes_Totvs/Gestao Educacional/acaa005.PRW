#INCLUDE "ACAA005.ch"
#include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA005  ³ Autor ³ Robson Alves          ³ Data ³14.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apontamento dos Resultados.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA005()
Private cCadastro	:= STR0001 //'Apontamento de Resultados'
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
Private aRotina:= {	{OemToAnsi(STR0002)  ,'AxPesqui'  ,0,1},;  //'Pesquisar'
							{OemToAnsi(STR0003) ,'ACAA005Mnt',0,2},;    //'Visualizar'
							{OemToAnsi(STR0004)    ,'ACAA005Mnt',0,3},;    //'Incluir'
							{OemToAnsi(STR0005)    ,'ACAA005Mnt',0,4},;    //'Alterar'
							{OemToAnsi(STR0006)    ,'ACAA005Mnt',0,5} } //'Excluir'


//-- Endereca a funcao de BROWSE
MBrowse( 6,1,22,75,'JEE' )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA005Mnt³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao de Simulados                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA005Mnt( cAlias, nReg, nOpcx )
//-- Controle de dimensoes de objetos
Local aSize			:= {}
Local aObjects		:= {}
Local aInfo			:= {}
Local aPosObj		:= {}
//-- MSDialog
Local oDlgEsp
//-- EnchoiceBar
Local aButtons		:= {}
Local nOpca			:= 0
//-- Enchoice
Local aVisual		:= {}
//-- Controles Gerais
Local nA          := 0
Local lOk         := .T.
Local cIteFields  := "JEE_CODQUE|JEE_RESPOS"
Local cSeekJEE    := ""
//-- Enchoice
Private aTela[0][0]
Private aGets[0]
Private oEnch
//-- GetDados
Private aHeader	:= {}
Private aCols		:= {}
Private oGetD

//-- Configura variaveis da Enchoice/aHeader
SX3->( DbSetOrder(1) )
SX3->( MsSeek('JEE') )
While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == 'JEE' )

	If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		If AllTrim( SX3->X3_CAMPO ) $ cIteFields
			Aadd(	aHeader, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
		Else
			If SX3->X3_CONTEXT == "V" .Or. Inclui
				M->&( SX3->X3_CAMPO ) := CriaVar( SX3->X3_CAMPO )
			Else
				M->&( SX3->X3_CAMPO ) := JEE->( FieldGet( FieldPos( SX3->X3_CAMPO ) ) )
			EndIf
			Aadd( aVisual, SX3->X3_CAMPO )
		EndIf
	EndIf

	SX3->( DbSkip() )
EndDo

If !Inclui
	dbSelectArea('JEE')
	JEE->( dbSetOrder( 1 ) )
	JEE->( MsSeek( cSeekJEE := xFilial("JEE") + M->JEE_CODSIM + M->JEE_NUMPRO + M->JEE_NUMRA ) )
	
	If JEE->(JEE_FILIAL+JEE_CODSIM+JEE_NUMPRO+JEE_NUMRA) == cSeekJEE //Achou o registro
		if !SoftLock("JEE")// bloqueia o registro nas rotinas de alteracao e exclusao
			Return
		endif
	Endif
Endif
	
While JEE->( !Eof() .And. JEE_FILIAL + JEE_CODSIM + JEE_NUMPRO + JEE_NUMRA == cSeekJEE )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If	aHeader[nA,10] != "V"
			aCols[Len( aCols ), nA] := JEE->( FieldGet( FieldPos( aHeader[nA,2] ) ) )
		Else
			aCols[Len( aCols ), nA] := CriaVar( aHeader[nA,2] )
		EndIf
	Next nA
	aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.

	JEE->( dbSkip() )
EndDo	

If	Empty( aCols )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		aCols[1,nA] := CriaVar( aHeader[nA,2] )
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
	//-- Monta a Enchoice JEB - Header do Sinulado
	oEnch := MsMGet():New( cAlias, nReg,nOpcx,,,, aVisual, aPosObj[1],, 3, , , , , ,.T. )
	//-- Monta a Getdados JEC - Simulados X Provas
	//          MsGetDados(                nT ,               nL,             nB,               nR,                                          nOpc,    cLinhaOk,       cTudoOk,    cIniCpos,lDeleta,    aAlter,nFreeze,lEmpty,                      nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
	oGetD	:= MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], Iif( nOpcx==5, 4,Iif( nOpcx==7, 2, nOpcx ) ), 'ACAA005LOk','AllwaysTrue',, .T.,,,,Len( aCols ),,,,"ACAA005Del()" )
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| Iif( Obrigatorio(aGets,aTela) .And. ACAA005TOk(),(nOpca:= 1, oDlgEsp:End()), nOpca:=0 ) }, {|| oDlgEsp:End() } )

//-- Apos confirmar
If	nOpca == 1 .And. nOpcx != 2  	   
	Begin Transaction
		ACAA005Grv( nOpcx )
	End Transaction
	If ( __lSX8 )
		ConfirmSX8()
	EndIf
Else
	If	__lSX8
		RollBackSX8()
	EndIf
EndIf
JEE->(MsUnlockall())
Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA005LOk³ Autor ³ Robson Alves          ³ Data ³14.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na linha da GetDados.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA005LOk()
Local lRet := .T.

If !GDDeleted(n) .And. Empty( GDFieldGet( "JEE_RESPOS", n ) )
	MsgStop( OemToAnsi( STR0010 ) ) // "Informe a resposta da questão"
	lRet := .F.
EndIf

Return( .T. )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA005TOk³ Autor ³ Robson Alves          ³ Data ³14.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao do cadastro.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA005TOk()
Local nA   := 0
Local lRet := .T.

For nA := 1 To Len( aCols )
	If !GdDeleted( nA ) .And. Empty( GDFieldGet( "JEE_RESPOS", nA ) )
		lRet := .F.
		Exit
	EndIf
Next nA

If !lRet
	MsgStop( OemToAnsi( STR0011 ) ) // "Informe as respostas para todas questões"
EndIf

Return( .T. )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA005Vld³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de campos.dos                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA005Vld()
Local lRet     := .T.
Local cCampo   := ReadVar()
Local cSeekJEA := ""
Local lFirst   := .T.
Local lFoundJEA:= .F.
Local nA       := 0

If AllTrim( cCampo ) == 'M->JEE_CODSIM' .Or. AllTrim( cCampo ) == 'M->JEE_NUMRA'
	aCols := {}

	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		aCols[1,nA] := CriaVar( aHeader[nA,2] )
	Next nA
	aCols[1,Len(aHeader)+1] := .F.
	
	M->JEE_NUMRA  := JED->JED_NUMRA
	M->JEE_NOMALU := Posicione( "JA2", 1, xFilial("JA2") + M->JEE_NUMRA, "JA2_NOME" )
	
	If !Empty( M->JEE_NUMRA )
		If !( lRet := ExistChav( "JEE", M->( JEE_CODSIM + JEE_NUMPRO + JEE_NUMRA ), 1 ) )
			Return( lRet )
		EndIf
		
		If !( lRet := ExistCpo( "JA2", M->JEE_NUMRA ) )
			Return( lRet )
		EndIf
		
		If !( lRet := ExistCpo( "JED", M->( JEE_CODSIM + JEE_NUMPRO + JEE_NUMRA ), 1 ) )
			Return( lRet )
		EndIf
	
		JED->( dbSetOrder( 1 ) )
		If JED->( MsSeek( xFilial("JED") + M->JEE_CODSIM + M->JEE_NUMPRO + M->JEE_NUMRA ) ) .And. JED->JED_FALTA == StrZero( 1, Len( JED->JED_FALTA ) )
			MsgStop( STR0007 ) //"O aluno informado não esteve presente para prova."
			Return( .F. )
		EndIf
		
		JEC->( dbSetOrder( 1 ) ) //-- Simulados X Provas
		JEA->( dbSetOrder( 2 ) ) //-- Gabarito X Respostas
		
		If JEC->( MsSeek( xFilial("JEC") + M->JEE_CODSIM + M->JEE_NUMPRO ) )
			lFoundJEA := JEA->( MsSeek( cSeekJEA := xFilial("JEA") + JEC->JEC_CODGAB ) )
			
			While JEA->( !Eof() .And. JEA_FILIAL + JEA_CODGAB == cSeekJEA )
				
				If Ascan( aCols, { |e| e[GDFieldPos("JEE_CODQUE")] == JEA->JEA_CODQUE } ) == 0
					//-- Adiciona uma linha em branco, apartir da segunda questao
					If !lFirst
						Aadd( aCols, Array( Len( aHeader ) + 1 ) )
					EndIf
					
					GdFieldPut("JEE_CODQUE", JEA->JEA_CODQUE, Len( aCols ) )
					GdFieldPut("JEE_RESPOS", CriaVar( "JEE_RESPOS" ), Len( aCols ) )
		
					If !lFirst
						aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.
					EndIf
					
					If lFirst
						lFirst := .F.
					EndIf
				EndIf
	
				JEA->( dbSkip() )
			EndDo
			
			If !lFoundJEA
				MsgStop( OemToAnsi( STR0008 ) ) //"Não existem respostas para o Simulado e Prova informados."
				lRet := .F.
			Else
				oGetD:oBrowse:Refresh()
			EndIf
		Else
			MsgStop( OemToAnsi( STR0009 ) ) //"Não existem provas para o Simulado informado."
			lRet := .F.
		EndIf
	EndIf
	
	ASort( aCols,,, { |x,y| x[GdFieldPos("JEE_CODQUE")] < y[GdFieldPos("JEE_CODQUE")] } )
	
	oGetD:oBrowse:Refresh()
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA005Grv³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Apontamento de Resultados.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ACAA005Grv( nOpcx )
Local nA      := 0
Local nB      := 0
Local nRegDEl := 0

For nA := 1 To Len( aCols )
	If !GDdeleted( nA )
	   If JEE->( MsSeek( xFilial("JEE") + M->JEE_CODSIM + M->JEE_NUMPRO + M->JEE_NUMRA + GDFieldGet( "JEE_CODQUE", nA ) ) )
			RecLock( "JEE", .F. )		                                          
	   Else
			RecLock( "JEE", .T. )		                                          					  
	   EndIf
		   
   	If nOpcx <> 5
	   	For nB := 1 TO JEE->( FCount() )
				If "FILIAL" $ Field(nB)
					FieldPut( nB, xFilial("JEE") )
				Else
					If Type("M->"+FieldName(nB)) <> "U"
						JEE->( FieldPut( nB, M->&(FieldName(nB) ) ) )
					EndIf
				EndIf
			Next nB

		   For nB := 1 To Len( aHeader )
		    	If aHeader[nB, 10] <>"V"
		    		JEE->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), aCols[nA, nB] ) )
		   	EndIf
		   Next nB
		Else
			DbDelete()
		EndIf
	   JEE->(MsUnLock())
	EndIf    
Next nA

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA005Del³ Autor ³ Robson Alves          ³ Data ³14.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Não permite a exclusao dos itens.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA005Del()
Return( .F. )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA005Ini³ Autor ³ Robson Alves          ³ Data ³14.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Não permite a exclusao dos itens.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA005Ini( cCampo )
Local cRet    := ""
Local aArea   := GetArea()
Local cCurVig := ""
Local cHabili := ""

//-- Obtem a Descricao do Simulado.
If !Inclui .And. AllTrim( cCampo ) == "JEE_DESSIM"
	cRet := Posicione( "JEB", 1, xFilial("JEB") + JEE->JEE_CODSIM, "JEB_DESSIM" )

//-- Obtem o Curso Vigente.
ElseIf !Inclui .And. AllTrim( cCampo ) == "JEE_CURVIG"
	cRet    := Posicione( "JEC", 1, xFilial("JEC") + JEE->JEE_CODSIM + JEE->JEE_NUMPRO, "JEC_CURVIG" )

//-- Obtem a Descricao do Curso Vigente.
ElseIf !Inclui .And. AllTrim( cCampo ) == "JEE_DESCUR"
	cCurVig := Posicione( "JEC", 1, xFilial("JEC") + JEE->JEE_CODSIM + JEE->JEE_NUMPRO, "JEC_CURVIG" )
	cRet    := Posicione( "JAH", 1, xFilial("JAH") + cCurVig, "JAH_DESC" )

//-- Obtem o Periodo Letivo.
ElseIf !Inclui .And. AllTrim( cCampo ) == "JEE_PERLET"
	cRet    := Posicione( "JEC", 1, xFilial("JEC") + JEE->JEE_CODSIM + JEE->JEE_NUMPRO, "JEC_PERLET" )

//-- Obtem a Habilitacao.
ElseIf !Inclui .And. AllTrim( cCampo ) == "JEE_HABILI"
	cRet    := Posicione( "JEC", 1, xFilial("JEC") + JEE->JEE_CODSIM + JEE->JEE_NUMPRO, "JEC_HABILI" )

//-- Obtem a Descricao da Habilitacao.
ElseIf !Inclui .And. AllTrim( cCampo ) == "JEE_DHABIL"
	cHabili := Posicione( "JEC", 1, xFilial("JEC") + JEE->JEE_CODSIM + JEE->JEE_NUMPRO, "JEC_HABILI" )
	cRet    := Posicione( "JDK", 1, xFilial("JDK") + cHabili, "JDK_DESC" )

//-- Obtem a Turma.
ElseIf !Inclui .And. AllTrim( cCampo ) == "JEE_TURMA"
	cRet    := Posicione( "JEC", 1, xFilial("JEC") + JEE->JEE_CODSIM + JEE->JEE_NUMPRO, "JEC_TURMA" )

//-- Obtem o Nome do Aluno.
ElseIf !Inclui .And. AllTrim( cCampo ) == "JEE_NOMALU"
	cRet    := Posicione( "JA2", 1, xFilial("JA2") + JEE->JEE_NUMRA, "JA2_NOME" )
	
ElseIf !Inclui .And. AllTrim( cCampo ) == "JEE_INSCRI"
	cRet    := Posicione( "JED", 1, xFilial("JED") + M->JEE_CODSIM + M->JEE_NUMPRO + M->JEE_NUMRA, "JED_INSCRI")
	
EndIf

RestArea( aArea )

Return( cRet )
