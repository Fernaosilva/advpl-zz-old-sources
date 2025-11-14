#INCLUDE "ACAA085.ch"
#include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA085  ³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Concurso para Monitoria                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA085()
Private cCadastro	:= STR0001 //'Concurso para Monitoria'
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
							{OemToAnsi(STR0003) ,'ACAA085Mnt',0,2},;  //'Visualizar'
							{OemToAnsi(STR0004)    ,'ACAA085Mnt',0,3},;  //'Incluir'
							{OemToAnsi(STR0005)    ,'ACAA085Mnt',0,4},;  //'Alterar'
							{OemToAnsi(STR0006)    ,'ACAA085Mnt',0,5} } //'Excluir'
							


//-- Endereca a funcao de BROWSE
MBrowse( 6,1,22,75,'JEH' )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA085Mnt³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao - Concurso para Monitoria                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA085Mnt( cAlias, nReg, nOpcx )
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
Local lTemCriter  := .F.
//-- Enchoice
Private aAltera	:= {}
Private aTela[0][0]
Private aGets[0]
Private oEnch
//-- GetDados
Private aHeader	:= {}
Private aCols		:= {}
Private oGetD
Private aColsJEI  := {}
Private aHeadJEI  := {}

//-- Se nao for inclusao executa o softlock
If nOpcx == 4 .or. nOpcx == 5
	If !SoftLock(cAlias)
		Return
	EndIf		
EndIf

//-- Configura variaveis da Enchoice
RegToMemory( cAlias, nOpcx == 3 )

JEI->( dbSetOrder( 1 ) )

If JEI->( MsSeek( xFilial("JEI") + M->JEH_CODCON ) ) .Or. nOpcx == 3 .Or. nOpcx == 4
	//-- Configura variaveis da Enchoice - Botao
	RegToMemory( "JEI", nOpcx == 3 )

	AAdd( aButtons, { 'NOVACELULA', {|| SaveInter(), aCols := AClone( aColsJEI ), aHeader := AClone( aHeadJEI ), lTemCriter := ACAA085Crit( "JEI", JEI->( Recno() ), nOpcx ), RestInter()  }, OemToAnsi( STR0007 ) } ) //'Desemp.'
EndIf

SX3->( DbSetOrder(1) )
SX3->( MsSeek('JEI') )
While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == 'JEI' )
	If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		Aadd(	aHeader, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
	EndIf
	SX3->( DbSkip() )
EndDo

dbSelectArea('JEI')
JEI->( dbSetOrder( 1 ) )
JEI->( MsSeek( xFilial("JEI") + M->JEH_CODCON ) )
While JEI->( !Eof() .And. JEI_FILIAL + JEI_CODCON ==  xFilial("JEI") + M->JEH_CODCON )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If	aHeader[nA,10] != "V"
			aCols[Len( aCols ), nA] := JEI->( FieldGet( FieldPos( aHeader[nA,2] ) ) )
		Else
			aCols[Len( aCols ), nA] := CriaVar( aHeader[nA,2] )
		EndIf
	Next nA
	aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.

	JEI->( dbSkip() )
EndDo	

If	Empty( aCols )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		aCols[1,nA] := CriaVar( aHeader[nA,2] )
	Next nA
	aCols[1,Len(aHeader)+1] := .F.
EndIf

aColsJEI := AClone( aCols )
aHeadJEI := AClone( aHeader )
aCols    := {}
aHeader  := {}

SX3->( DbSetOrder(1) )
SX3->( MsSeek('JEJ') )
While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == 'JEJ' )
	If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		Aadd(	aHeader, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
	EndIf
	SX3->( DbSkip() )
EndDo

dbSelectArea('JEJ')
JEJ->( dbSetOrder( 1 ) )
JEJ->( MsSeek( xFilial("JEJ") + M->JEH_CODCON ) )
While JEJ->( !Eof() .And. JEJ_FILIAL + JEJ_CODCON ==  xFilial("JEJ") + M->JEH_CODCON )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If	aHeader[nA,10] != "V"
			aCols[Len( aCols ), nA] := JEJ->( FieldGet( FieldPos( aHeader[nA,2] ) ) )
		Else
			aCols[Len( aCols ), nA] := CriaVar( aHeader[nA,2] )
		EndIf
	Next nA
	aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.

	JEJ->( dbSkip() )
EndDo	

If	Empty( aCols )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If AllTrim( aHeader[nA,2] ) == 'JEJ_NUMCHA'
			aCols[1,nA] := StrZero( 1, Len( JEJ->JEJ_NUMCHA ) )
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
	oEnch := MsMGet():New( cAlias, nReg,nOpcx,,,,,aPosObj[1],, 3, , , , , ,.T. )
	//-- Monta a Getdados JEC - Simulados X Provas
	//          MsGetDados(                nT ,               nL,             nB,               nR,                                          nOpc,    cLinhaOk,       cTudoOk,    cIniCpos,lDeleta,    aAlter,nFreeze,lEmpty,                      nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
	oGetD	:= MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], Iif( nOpcx==5, 4,Iif( nOpcx==7, 2, nOpcx ) ),'ACAA085LOk()','AllWaysTrue','+JEJ_NUMCHA',    .T. )
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| Iif( Obrigatorio(aGets,aTela) .And. oGetD:TudoOk() .And. ACAA085TOk( nOpcx ),(nOpca:= 1, oDlgEsp:End()), nOpca:=0 ) }, {|| oDlgEsp:End() },, aButtons )

//-- Apos confirmar
If	nOpca == 1 .And. nOpcx != 2  	   
	Begin Transaction
		ACAA085Grv( nOpcx, lTemCriter )
	End Transaction
	If ( __lSX8 )
		ConfirmSX8()
	EndIf
Else
	If	__lSX8
		RollBackSX8()
	EndIf
EndIf

//-- Este unlock libera o softlock
(cAlias)->( MsUnLock() )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA085Vld³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de campos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA085Vld()
Local lRet   := .T.
Local cCampo := ReadVar()

If cCampo == "M->JEH_ANOLET" 
	lRet := .T.
	If M->JEH_ANOLET < "2000" 
		MsgStop("O ano deve ser superior a 2000.")
		lRet := .F.
	Endif           
	If lRet .And. M->JEH_ANOLET > StrZero(Year(dDataBase),4) 
		MsgStop("O ano informado é posterior ao ano atual.")
		lRet := .T.
	Endif
	
Endif
If     cCampo == "M->JEH_DTININ"
	lRet := M->JEH_DTININ >= dDataBase
	
	If lRet .And. StrZero( Year( M->JEH_DTININ ), 4 ) <> M->JEH_ANOLET
		MsgStop( STR0008 ) //'O ano da data inicial de inscrição não confere com o Ano Letivo informado.'
		lRet := .F.
	EndIf
	
	If lRet .And. !Empty( M->JEH_DTINFI ) .And. M->JEH_DTININ > M->JEH_DTINFI
		MsgStop( 'A data inicial não pode ser maior que a data final.' ) 
		lRet := .F.
	EndIf
	
	If M->JEH_DTININ < dDataBase
		MsgStop("Essa data não pode ser retroativa.")
	Endif
	
ElseIf cCampo == "M->JEH_DTINFI"
	lRet := M->JEH_DTINFI >= dDataBase

	If lRet .And. StrZero( Year( M->JEH_DTINFI ), 4 ) <> M->JEH_ANOLET
		MsgStop( STR0009 ) //'O ano da data final de inscrição não confere com o Ano Letivo informado.'
		lRet := .F.
	EndIf
	
	If lRet .And. M->JEH_DTINFI < M->JEH_DTININ
		MsgStop(STR0017)// "A data final de inscrição não pode ser inferior `a data inicial de  inscrição."  
		lRet := .F.
	Endif
	
ElseIf cCampo == "M->JEJ_DTCHA"
	If M->JEJ_DTCHA <= M->JEH_DTINFI
		MsgStop( STR0010 ) //'A data da chamada deve ser maior que data final de inscrição.'
		lRet := .F.
	EndIf
	
	GDFieldPut( 'JEJ_DTASS', Ctod( "" ), n )
ElseIf cCampo == "M->JEJ_DTASS"
	If M->JEJ_DTASS < GDFieldGet( 'JEJ_DTCHA' )
		MsgStop( OemToAnsi( STR0011 ) ) //"A data da assinatura deve ser maior que a data da chamanda."
		lRet := .F.
	EndIf
ElseIf cCampo == "M->JEI_CRIDE"
	If 	 M->JEI_CRIDE == StrZero( 1, Len( JEI->JEI_CRIDE ) )
		GDFieldPut( 'JEI_FUNCRI', 'U_CRIT001()', n )
	ElseIf M->JEI_CRIDE == StrZero( 2, Len( JEI->JEI_CRIDE ) )
		GDFieldPut( 'JEI_FUNCRI', 'U_CRIT002()', n )
	ElseIf M->JEI_CRIDE == StrZero( 3, Len( JEI->JEI_CRIDE ) )
		GDFieldPut( 'JEI_FUNCRI', 'U_CRIT003()', n )
	ElseIf M->JEI_CRIDE == StrZero( 4, Len( JEI->JEI_CRIDE ) )
		GDFieldPut( 'JEI_FUNCRI', 'U_CRIT004()', n )
	EndIf
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA085LOk³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na troca de linha da GetDados.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA085LOk()
Local lRet     := .T.
Local dDtaCham := GDFieldGet( 'JEJ_DTCHA' )
Local nA       := 0

If !GdDeleted( n )
	For nA := 1 To Len( aCols )
		If !GdDeleted( nA )
			If dDtaCham < GDFieldGet( 'JEJ_DTCHA', nA ) .And. nA < n
				MsgStop( OemToAnsi( STR0012 + StrZero( nA, Len( JEJ->JEJ_NUMCHA ) ) ) ) //"A data da chamanda atual não pode ser menor ou igual a data da chamanda anterior. Linha : "
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nA                                               
	
	If lRet .And. Empty( GDFieldGet( 'JEJ_DTCHA', n ) )
		MsgStop( STR0015 )
		lRet := .F.
	EndIF
	
	If lRet .And. Empty( GDFieldGet( 'JEJ_DTASS', n ) )
		MsgStop( STR0016 )
		lRet := .F.
	EndIf
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA085Grv³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Concurso para Monitoria.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ACAA085Grv( nOpcx, lTemCriter )
Local nA      := 0
Local nB      := 0
Local nRegDEl := 0
Local nItem   := 0

If nOpcx <> 5
	//-- Concurso para Monitoria.
	RecLock( "JEH", nOpcx== 3 )
	For nA := 1 TO JEH->( FCount() )
		If "FILIAL" $ Field(nA)
			JEH->( FieldPut( nA, xFilial("JEH") ) )
		Else
			If Type("M->"+FieldName(nA)) <> "U"
				JEH->( FieldPut( nA, M->&(FieldName(nA) ) ) )
			EndIf
		EndIf
	Next nA
	JEH->( MsUnLock() )
	
	//-- Chamadas.
	For nA := 1 To Len( aCols )
		If !GDdeleted( nA )
			
			nItem++
			
		   If JEJ->( MsSeek( xFilial("JEJ") + M->JEH_CODCON + GDFieldGet( "JEJ_NUMCHA", nA ) ) )
				RecLock( "JEJ", .F. )		                                          
		   Else
				RecLock( "JEJ", .T. )		                                          					  
		   EndIf

		   For nB := 1 To Len( aHeader )
		    	If aHeader[nB, 10] <>"V" 
			    	If AllTrim( aHeader[nB, 2] ) == "JEJ_NUMCHA" 
			    		JEJ->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), StrZero( nItem, Len( JEJ->JEJ_NUMCHA ) ) ) )
			    	Else
			    		JEJ->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), aCols[nA, nB] ) )
			    	EndIf
		   	EndIf
		   Next nB                                                      
			JEJ->JEJ_FILIAL := xFilial("JEJ")
			JEJ->JEJ_CODCON := M->JEH_CODCON
		   JEJ->(MsUnLock())
		Else                
		   If JEJ->( MsSeek( xFilial("JEJ") + M->JEH_CODCON + GDFieldGet( "JEJ_NUMCHA", nA ) ) )
				RecLock("JEJ", .F.)		    
			   JEJ->(dbDelete())
			   JEJ->(MsUnLock())													  		    
			EndIf   
		EndIf    
	Next nA

	If lTemCriter
		//-- Criterios de Desempate.
		
		aCols   := AClone( aColsJEI )
		aHeader := AClone( aHeadJEI )

		For nA := 1 To Len( aCols )
			If !GDdeleted( nA )
			   If JEI->( MsSeek( xFilial("JEI") + M->JEH_CODCON + GDFieldGet( "JEI_CRIDE", nA ) ) )
					RecLock( "JEI", .F. )		                                          
			   Else
					RecLock( "JEI", .T. )		                                          					  
			   EndIf
	
			   For nB := 1 To Len( aHeader )
			    	If aHeader[nB, 10] <>"V"
			    		JEI->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), aCols[nA, nB] ) )
			   	EndIf
			   Next nB                                                      
				JEI->JEI_FILIAL := xFilial("JEI")
				JEI->JEI_CODCON := M->JEH_CODCON
			   JEI->(MsUnLock())
			Else                
			   If JEI->( MsSeek( xFilial("JEI") + M->JEH_CODCON + GDFieldGet( "JEI_CRIDE", nA ) ) )
					RecLock("JEI", .F.)		    
				   JEI->(dbDelete())
				   JEI->(MsUnLock())													  		    
				EndIf   
			EndIf    
		Next nA
	EndIf
Else                                                           
	//-- Concurso para Monitoria.
	RecLock( "JEH", .F. )
	DbDelete()   
   MsUnLock()
   
	//-- Chamadas.
	JEJ->( dbSetOrder( 1 ) )
	JEJ->( MsSeek( xFilial("JEJ") + M->JEH_CODCON ) )
	JEJ->( DbEval( { ||	RecLock( "JEJ", .F. ), DbDelete(), MsUnlock() },, { || 	!Eof() .And. JEJ_FILIAL + JEJ_CODCON = xFilial("JEJ") + M->JEH_CODCON } ) )

	//-- Criterios de Desempate.
	JEI->( dbSetOrder( 1 ) )
	JEI->( MsSeek( xFilial("JEI") + M->JEH_CODCON ) )
	JEI->( DbEval( { ||	RecLock( "JEI", .F. ), DbDelete(), MsUnlock() },, { || 	!Eof() .And. JEI_FILIAL + JEI_CODCON = xFilial("JEI") + M->JEH_CODCON } ) )
EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA085TOk³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao do cadastro,                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA085TOk( nOpcx, lCriterio )
Local lRet        := .T.
Local nA          := 0
Local nRegDEl     := 0
Default lCriterio := .F.

If nOpcx <> 5
	If !lCriterio
		lRet := ACAA085LOk()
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
		   Else
			   MsgStop( STR0014 )  //"Informe pelo menos uma chamada."
			   lRet  := .F.
		   EndIF
		EndIF
	EndIf
ElseIf nOpcx == 5
	//-- Verifico se ja existe disciplina para o concurso.
	JEL->( dbSetOrder( 1 ) )
	If JEL->( MsSeek( xFilial("JEL") + JEH->JEH_CODCON ) )
		MsgStop( OemToAnsi( "Já existem disciplinas vinculadas a esse Concurso." ) )
		lRet := .F.
	EndIf
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA085Cri³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criterio de Desempate                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA085Crit( cAlias, nReg, nOpcx )
//-- Controle de dimensoes de objetos
Local aSizeEsp		:= {}
Local aObjectsEsp := {}
Local aInfoEsp		:= {}
Local aPosObjEsp	:= {}
//-- MSDialog
Local oDlg, oGetDEsp
Local nOpca			:= 0

//-- Calcula as dimensoes dos objetos
aSizeEsp  := MsAdvSize(.T.)

AAdd( aObjectsEsp, { 100,100,.T.,.T. } )

aInfoEsp  := { aSizeEsp[1],aSizeEsp[2],aSizeEsp[3],aSizeEsp[4], 0, 0 }
aPosObjEsp:= MsObjSize( aInfoEsp, aObjectsEsp, .T. )

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSizeEsp[7],00 TO aSizeEsp[6],aSizeEsp[5] PIXEL
	//-- Monta a Enchoice.
	oGetDEsp	:= MSGetDados():New(aPosObjEsp[ 1, 1 ], aPosObjEsp[ 1, 2 ],aPosObjEsp[ 1, 3 ], aPosObjEsp[ 1, 4 ], Iif( nOpcx==5, 4,Iif( nOpcx==7, 2, nOpcx ) ),'ACAA085LJEI()','AllWaysTrue',, .T. )
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| Iif( oGetDEsp:TudoOk() .And. ACAA085TOk( nOpcx, .T. ), (nOpca:= 1, oDlg:End()), nOpca:=0 ) }, {|| oDlg:End() } )

If nOpca == 1
	aColsJEI := AClone( aCols )
	aHeadJEI := AClone( aHeader )
EndIf

Return( nOpca == 1 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA085LJE³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na troca de linha da GetDados - Criterios.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA085LJEI()
Local lRet     := .T.
If !GdDeleted( n )
	lRet := GDCheckKey( { 'JEI_CRIDE' }, 4 )
EndIf
Return( lRet )