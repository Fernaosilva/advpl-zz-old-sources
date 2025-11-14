#INCLUDE "ACAA595.ch"
#include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA595  ³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Agenda do Professor.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA595()
Private cCadastro	:= STR0001 //'Agenda do Professor'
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
Private aRotina:= {	{OemToAnsi(STR0002) ,'AxPesqui'  ,0,1},;  //'Pesquisar'
							{OemToAnsi(STR0003) ,'ACAA595Mnt',0,2},;  //'Visualizar'
							{OemToAnsi(STR0004) ,'ACAA595Mnt',0,3},;  //'Incluir'
							{OemToAnsi(STR0005) ,'ACAA595Mnt',0,4},;  //'Alterar'
							{OemToAnsi(STR0006) ,'ACAA595Mnt',0,5} }  //'Excluir'

//-- Endereca a funcao de BROWSE
MBrowse( 6,1,22,75,'JEV' )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA595Mnt³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao - Agenda do Professor                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA595Mnt( cAlias, nReg, nOpcx )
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
Local aArea       := JEV->( GetArea() )
//-- Enchoice
Private aAltera	:= {}
Private aTela[0][0]
Private aGets[0]
Private oEnch
//-- GetDados
Private aHeader	:= {}
Private aCols		:= {}
Private oGetD

//-- Configura variaveis da Enchoice
RegToMemory( cAlias, nOpcx==3 )

SX3->( DbSetOrder(1) )
SX3->( MsSeek('JF2') )
While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == 'JF2' )
	If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		Aadd(	aHeader, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
	EndIf
	SX3->( DbSkip() )
EndDo

dbSelectArea('JF2')
JF2->( dbSetOrder( 1 ) )
JF2->( MsSeek( xFilial("JF2") + M->JEV_IDTAGE ) )
While JF2->( !Eof() .And. JF2_FILIAL + JF2_IDTAGE ==  xFilial("JF2") + M->JEV_IDTAGE )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If	aHeader[nA,10] != "V"
			aCols[Len( aCols ), nA] := JF2->( FieldGet( FieldPos( aHeader[nA,2] ) ) )
		Else
			aCols[Len( aCols ), nA] := CriaVar( aHeader[nA,2] )
		EndIf
	Next nA
	aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.

	JF2->( dbSkip() )
EndDo	

If	Empty( aCols )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If AllTrim( aHeader[nA,2] ) == 'JEC_PROVA'
			aCols[1,nA] := StrZero( 1, Len( JEC->JEC_PROVA ) )
		Else
			aCols[1,nA] := CriaVar( aHeader[nA,2] )
		EndIf
	Next nA
	aCols[1,Len(aHeader)+1] := .F.
EndIf

//-- Calcula as dimensoes dos objetos
aSize  := MsAdvSize(.T.)

AAdd( aObjects, { 100,50,.T.,.T. } )
AAdd( aObjects, { 100,50,.T.,.T. } )

aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
aPosObj:= MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
	//-- Monta a Enchoice JEV - Agenda do Professor
	oEnch := MsMGet():New( cAlias, nReg,nOpcx,,,,,aPosObj[1],, 3, , , , , ,.T. )
	//-- Monta a Getdados JF2 - Itens da Agenda do Professor
	//          MsGetDados(                nT ,               nL,             nB,               nR,                                          nOpc,    cLinhaOk,       cTudoOk,    cIniCpos,lDeleta,    aAlter,nFreeze,lEmpty,                      nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
	oGetD	:= MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], nOpcx, 'ACAA595LOk()','AllWaysTrue',, .T. )
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| Iif( Obrigatorio(aGets,aTela) .And. ACAA595TOk( nOpcx ),(nOpca:= 1, oDlgEsp:End()), nOpca:=0 ) }, {|| oDlgEsp:End() } )

//-- Apos confirmar
If	nOpca == 1 .And. nOpcx != 2  	   
	Begin Transaction
		ACAA595Grv( nOpcx )
	End Transaction
	If ( __lSX8 )
		ConfirmSX8()
	EndIf
Else
	If	__lSX8
		RollBackSX8()
	EndIf
EndIf

RestArea( aArea )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACA595LOk³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na alteracao de linha.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA595LOk( lTudOk )
Local lRet    := .T.
Local nMaxAlu := GetMV( "MV_ACNUSUP" )
Local nAluDig := 0
Local nA      := 0
Default lTudOk:= .F.

nMaxAlu := Iif( Empty( nMaxAlu ), 1, nMaxAlu )
		
//-- Verifico se existe duplicidade no aCols.
lRet := GdCheckKey( {"JF2_NUMRA"}, 4 )		

If lRet .And. !GdDeleted( n ) .And. Empty( GdFieldGet( "JF2_NUMRA", n ) )
	MsgStop(STR0007) //"Informe o RA do Aluno."
	lRet := .F.
EndIf

If !lTudOk .And. lRet
	//-- Soma os alunos agendados.
	For nA := 1 To Len( aCols )
		If !GdDeleted( nA )
			nAluDig++
		EndIf
	Next nA
		
	If n >= nMaxAlu .And. nAluDig == nMaxAlu
		MsgStop( OemToAnsi( STR0008) ) //"O número máximo de alunos agendados foi atingindo."
		oGetD:oBrowse:nAt := 1
		oGetD:Refresh()
		lRet := .F.
	EndIf	
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA595TOk³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao do cadastro,                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA595TOk( nOpcx )
Local lRet    := ACAA595LOk( .T. )
Local nRegDEl := 0
Local nA      := 0

If nOpcx <> 5 .And. lRet
	//-- Verifico se todos os itens foram marcados para exclusao.
	For nA := 1 To Len( aCols )
		If GDdeleted( nA )
			nRegDEl++
		EndIf
	Next nA
		   
	If nRegDel == Len( aCols )
	  	If nOpcx == 4
	   	MsgStop( STR0009 )  //"Para excluir todos os itens da Agenda do Professor utilize a opção 'Excluir'."
	   	lRet  := .F.
	   Else
		   MsgStop( STR0010 ) //"Informe pelo menos um Aluno."
		   lRet  := .F.
	   EndIF
	EndIF
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACA595Fil³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro SXB.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA595Vld()
Local lRet     := .T.
Local cCampo   := AllTrim( ReadVar() )
Local nHoraAux := 0

If cCampo == "M->JEV_HORAI"
	nHoraAux := Val( StrTran( Left( Time(), 5 ), ":", "" ) )
	lRet     := AtVldHora( M->JEV_HORAI )
	
	//-- Verifico se a hora informada e menor que a hora atual.
	If lRet .And. M->JEV_DATA == dDataBase .And. Val( StrTran( M->JEV_HORAI, ":", "" ) ) < nHoraAux
		MsgStop( OemToAnsi(STR0011) ) //"A hora inical não pode ser menor que a hora atual."
		lRet := .F.
	EndIf
	
	//-- Verifico se a hora informada e maior que a hora final.
	If lRet .And. !Empty(  M->JEV_HORAF ) .And. Val( StrTran( M->JEV_HORAI, ":", "" ) ) > Val( StrTran( M->JEV_HORAF, ":", "" ) )
		MsgStop( OemToAnsi(STR0012) ) //"A hora inical não pode ser maior que a hora final."
		lRet := .F.
	EndIf
	
	//-- Verifico se o horario esta disponivel na agenda do professor.
	If lRet 
		JEV->( dbSetOrder( 2 ) )
		JEV->( MsSeek( cSeekJEV := xFilial("JEV") + M->( JEV_PERLET + JEV_HABILI + JEV_CODDIS + JEV_MATORI + Dtos( JEV_DATA ) ) ) )
		
		While JEV->( !Eof() .And. JEV_FILIAL + JEV_PERLET + JEV_HABILI + JEV_CODDIS + JEV_MATORI + Dtos( JEV_DATA ) == cSeekJEV )
			If M->JEV_HORAI >= JEV->JEV_HORAI .And. M->JEV_HORAI <= JEV->JEV_HORAF
				lRet := .F.
				Exit
			EndIf
			
			JEV->( dbSkip() )
		EndDo
		
		If !lRet
			MsgStop( OemToAnsi( STR0013 + Transform( JEV->JEV_HORAI, PesqPict( "JEV", "JEV_HORAI" ) ) + STR0014 + Transform( JEV->JEV_HORAF, PesqPict( "JEV", "JEV_HORAF" ) ) ) ) //"Esse horário já está ocupado na agenda do professor. Das "###" as "
		EndIf
	EndIf
		
ElseIf cCampo == "M->JEV_HORAF"
	nHoraAux := Val( StrTran( M->JEV_HORAI, ":", "" ) )
	lRet     := AtVldHora( M->JEV_HORAF )
	
	//-- Verifico se a hora informada e menor que a hora inicial.
	If lRet .And. Val( StrTran( M->JEV_HORAF, ":", "" ) ) < nHoraAux
		MsgStop( OemToAnsi(STR0015) ) //"A hora final não pode ser menor que a hora inicial."
		lRet := .F.
	EndIf
	
	//-- Verifico se o horario esta disponivel na agenda do professor.
	If lRet 
		JEV->( dbSetOrder( 2 ) )
		JEV->( MsSeek( cSeekJEV := xFilial("JEV") + M->( JEV_PERLET + JEV_HABILI + JEV_CODDIS + JEV_MATORI + Dtos( JEV_DATA ) ) ) )
		
		While JEV->( !Eof() .And. JEV_FILIAL + JEV_PERLET + JEV_HABILI + JEV_CODDIS + JEV_MATORI + Dtos( JEV_DATA ) == cSeekJEV )
			If M->JEV_HORAF >= JEV->JEV_HORAI .And. M->JEV_HORAF <= JEV->JEV_HORAF
				lRet := .F.
				Exit
			EndIf
			
			JEV->( dbSkip() )
		EndDo
		
		If !lRet
			MsgStop( OemToAnsi( STR0013 + Transform( JEV->JEV_HORAI, PesqPict( "JEV", "JEV_HORAI" ) ) + STR0014 + Transform( JEV->JEV_HORAF, PesqPict( "JEV", "JEV_HORAF" ) ) ) ) //"Esse horário já está ocupado na agenda do professor. Das "###" as "
		EndIf
	EndIf

EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACA595Fil³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro SXB.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA595Fil()

Local cCurso     := ""
Local lFiltro    := .T.
Local cPredio    := ""
Local cCampo     := ReadVar()
Local nPosLocal  := 0
Local nPosPredio := 0

cCurso     := M->JEV_CODCUR
nPosLocal  := M->JEV_CODLOC
nPosPredio := M->JEV_CODPRE
cPredio    := M->JEV_CODPRE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Cadastro de Cursos Vigentes.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAH->( dbSetOrder(1) )
JAH->( Dbseek( xFilial( "JAH" ) + cCurso ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o filtro a ser usado.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCampo == "M->JEV_CODPRE"
	lFiltro := xFilial("JA4") + M->JEV_CODLOC
ElseIf cCampo == "M->JEV_ANDAR"
	lFiltro := xFilial("JA4") + M->JEV_CODLOC + cPredio
EndIf

Return( lFiltro )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA595Grv³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava a Agenda do Professor JEV / JF2.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ACAA595Grv( nOpcx )
Local nA      := 0
Local nB      := 0
Local nRegDEl := 0

JF2->( dbSetOrder( 1 ) )

If nOpcx <> 5
	RecLock( "JEV", nOpcx == 3 )

	For nA := 1 TO FCount()
		If "FILIAL" $ Field(nA)
			FieldPut( nA, xFilial("JEV") )
		Else
			If Type("M->"+FieldName(nA)) <> "U"
				FieldPut( nA, M->&(FieldName(nA) ) )
			EndIf
		EndIf
	Next nA
	JEV->( MsUnLock() )
	
	For nA := 1 To Len( aCols )
		If !GDdeleted( nA )
		   If JF2->( MsSeek( xFilial("JF2") + M->JEV_IDTAGE + GDFieldGet( "JF2_NUMRA", nA ) ) )
				RecLock( "JF2", .F. )		                                          
		   Else
				RecLock( "JF2", .T. )		                                          					  
		   EndIf

		   For nB := 1 To Len( aHeader )
		    	If aHeader[nB, 10] <>"V"
		    		JF2->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), aCols[nA, nB] ) )
		   	EndIf
		   Next nB                                                      
			JF2->JF2_FILIAL := xFilial("JF2")
			JF2->JF2_IDTAGE := M->JEV_IDTAGE
		   JF2->( MsUnLock() )
		Else                
		   If JF2->( MsSeek( xFilial("JF2") + M->JEV_IDTAGE + GDFieldGet( "JF2_NUMRA", nA ) ) )
				RecLock("JF2", .F.)		    
			   JF2->(dbDelete())
			   JF2->(MsUnLock())													  		    
			EndIf
		EndIf   
	Next nA
Else                                                           
	RecLock( "JEV", .F. )
	DbDelete()   
   MsUnLock()
   
	JF2->( MsSeek( xFilial("JF2") + M->JEV_IDTAGE ) )
	JF2->( DbEval( { ||	RecLock( "JF2", .F. ), DbDelete(), MsUnlock() },, { || 	!Eof() .And. JF2_FILIAL + JF2_IDTAGE == xFilial("JF2") + M->JEV_IDTAGE } ) )
EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACA595Ini³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializador de browse.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACA595Ini( cTipo )
Local cRet := ""

If cTipo == "1"
	cRet := Posicione( "JA5", 1, xFilial("JA5") + JEV->( JEV_CODLOC + JEV_CODPRE + JEV_ANDAR + JEV_CODSAL ), "JA5_DESCSA" )
EndIf

Return( cRet )