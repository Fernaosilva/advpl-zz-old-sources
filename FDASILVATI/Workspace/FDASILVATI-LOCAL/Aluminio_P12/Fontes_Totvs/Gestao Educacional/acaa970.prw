#INCLUDE "ACAA970.ch"
#include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA970  ³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Simulados                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA970()
Private cCadastro	:= STR0001 //'Cadastro de Simulados'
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
Private aRotina:= {	{OemToAnsi(STR0002) ,'AxPesqui'  ,0,1},; //'Pesquisar'
							{OemToAnsi(STR0003) ,'AC970Manut',0,2},;   //'Visualizar'
							{OemToAnsi(STR0004) ,'AC970Manut',0,3},;   //'Incluir'
							{OemToAnsi(STR0005) ,'AC970Manut',0,4},;   //'Alterar'
							{OemToAnsi(STR0006) ,'AC970Manut',0,5},; //'Excluir'
							{OemToAnsi(STR0007) ,'AC970Manut',0,6} } //'Duplicar'


//-- Endereca a funcao de BROWSE
MBrowse( 6,1,22,75,'JEB' )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC970Manut³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao de Simulados                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function AC970Manut( cAlias, nReg, nOpcx )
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
SX3->( MsSeek('JEC') )
While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == 'JEC' )
	If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		Aadd(	aHeader, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
	EndIf
	SX3->( DbSkip() )
EndDo

dbSelectArea('JEC')
JEC->( dbSetOrder( 1 ) )
JEC->( MsSeek( xFilial("JEC") + M->JEB_CODSIM ) )
While JEC->( !Eof() .And. JEC_FILIAL + JEC_CODSIM ==  xFilial("JEC") + M->JEB_CODSIM )
	Aadd( aCols, Array( Len( aHeader ) + 1 ) )
	For nA := 1 To Len( aHeader )
		If	aHeader[nA,10] != "V"
			aCols[Len( aCols ), nA] := JEC->( FieldGet( FieldPos( aHeader[nA,2] ) ) )
		Else
			aCols[Len( aCols ), nA] := CriaVar( aHeader[nA,2] )
		EndIf
	Next nA
	aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.

	JEC->( dbSkip() )
EndDo	

//-- Excluir
If nOpcx == 5
	JED->( dbSetOrder( 1 ) )
	If M->JEB_TIPO == StrZero( 1, Len( JEB->JEB_TIPO ) )
		If JED->( MsSeek( xFilial("JED") + M->JEB_CODSIM ) )
			MsgStop( STR0008 ) //"Já existem alunos selecionados para esse Simulado."
			lOk := .F.
		EndIf
	Else
		For nA := 1 To Len( aCols )
			If !GDdeleted( nA )
				If JED->( MsSeek( xFilial("JED") + M->JEB_CODSIM + GDFieldGet("JEC_PROVA", nA ) ) )
					MsgStop( STR0009 + GDFieldGet("JEC_PROVA", nA ) + "." ) //"Já existem alunos selecionados para prova : "
					lOk := .F.
					Exit
				EndIf
			EndIf
		Next nA
	EndIf
	
	If !lOk
		Return Nil
	EndIf
EndIf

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

//-- Duplicar.
If nOpcx == 6
	AC970Autom(M->JEB_ANOLET,M->JEB_PERIOD)
	M->JEB_DESSIM := Space( Len( JEB->JEB_DESSIM ) )
EndIf

//-- Calcula as dimensoes dos objetos
aSize  := MsAdvSize(.T.)

AAdd( aObjects, { 100,30,.T.,.T. } )
AAdd( aObjects, { 100,70,.T.,.T. } )

aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
aPosObj:= MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
	//-- Monta a Enchoice JEB - Header do Simulado
	oEnch := MsMGet():New( cAlias, nReg,nOpcx,,,,,aPosObj[1],, 3, , , , , ,.T. )
	//-- Monta a Getdados JEC - Simulados X Provas
	//          MsGetDados(                nT ,               nL,             nB,               nR,                                          nOpc,    cLinhaOk,       cTudoOk,    cIniCpos,lDeleta,    aAlter,nFreeze,lEmpty,                      nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
	oGetD	:= MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], Iif( nOpcx==5, 4,Iif( nOpcx==7, 2, nOpcx ) ),'ACAA970LOk()','AllWaysTrue','+JEC_PROVA',    .T. )
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| Iif( Obrigatorio(aGets,aTela) .And. ACAA970TOk( nOpcx ),(nOpca:= 1, oDlgEsp:End()), nOpca:=0 ) }, {|| oDlgEsp:End() } )

//-- Apos confirmar
If	nOpca == 1 .And. nOpcx != 2  	   
	Begin Transaction
		ACAA970Grv( nOpcx )
	End Transaction
	If ( __lSX8 )
		ConfirmSX8()
	EndIf
Else
	If	__lSX8
		RollBackSX8()
	EndIf
EndIf


Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA970Vld³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de campos.dos                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA970Vld()
Local lRet   := .T.
Local cCampo := ReadVar()
Local nA     := 0

If AllTrim( cCampo ) == 'M->JEB_PERIOD'
	If !Empty( M->JEB_PERIOD ) .And. Len( AllTrim( M->JEB_PERIOD ) ) < 2
		MsgStop( STR0010 ) //"Informe o Período Letivo com dois caracteres. Exemplo : 01."
		lRet := .F.
	EndIf
ElseIf AllTrim( cCampo ) == 'M->JEB_ANOLET'
	If !Empty( M->JEB_ANOLET ) .And. Len( AllTrim( M->JEB_ANOLET ) ) < 4
		MsgStop( STR0011 + StrZero( Year( dDataBase ), 4 ) + "." ) //"Informe o Ano Letivo com quatro caracteres. Exemplo : "
		lRet := .F.
	EndIf
ElseIf AllTrim( cCampo ) == 'M->JEB_TIPO'
	If M->JEB_TIPO == StrZero( 1, Len( JEB->JEB_TIPO ) )
		For nA := 1 To Len( aCols )
			If !GDdeleted( nA )
				//-- Zera os campos para garantir a integridade dos dados.
				GdFieldPut("JEC_CODAVA", Space( Len( JEC->JEC_CODAVA ) ) )
				GdFieldPut("JEC_DESAVA", "" )
				GdFieldPut("JEC_CODATI", Space( Len( JEC->JEC_CODATI ) ) )
				GdFieldPut("JEC_DESATI", "" )
				GdFieldPut("JEC_CODDIS", Space( Len( JEC->JEC_CODDIS ) ) )
				GdFieldPut("JEC_DESDIS", "" )
			EndIf
		Next nA
		oGetd:oBrowse:Refresh()
	EndIf
ElseIf AllTrim( cCampo ) == 'M->JEC_PERLET'
	JBO->( dbSetOrder( 1 ) )
	lRet := JBO->( MsSeek( xFilial("JBO") + GDFieldGet("JEC_CURVIG", n ) + M->JEC_PERLET ) )
	If !lRet
		MsgStop( STR0012 ) //"Curso Vigente e Periodo letivo não estão cadastrados - Cursos x Salas."
	EndIf
ElseIf AllTrim( cCampo ) == 'M->JEC_HABILI'
	JBO->( dbSetOrder( 1 ) )
	lRet := JBO->( MsSeek( xFilial("JBO") + GDFieldGet("JEC_CURVIG", n ) + GDFieldGet("JEC_PERLET", n ) + M->JEC_HABILI ) )
	If !lRet
		MsgStop( STR0013 ) //"Curso Vigente, Periodo letivo e Habilitação não estão cadastrados - Cursos x Salas."
		GdFieldPut("JEC_DHABIL", "", n)
	EndIf
ElseIf AllTrim( cCampo ) == 'M->JEC_TURMA'
	JBO->( dbSetOrder( 1 ) )
	lRet := JBO->( MsSeek( xFilial("JBO") + GDFieldGet("JEC_CURVIG", n ) + GDFieldGet("JEC_PERLET", n ) + GDFieldGet("JEC_HABILI", n ) + M->JEC_TURMA ) )
	If !lRet
		MsgStop( STR0014 ) //"Curso Vigente, Periodo letivo, Habilitação e Turma não estão cadastrados - Cursos x Salas."
	EndIf
ElseIf AllTrim( cCampo ) == 'M->JEC_CODGAB'
	JE9->( dbSetOrder( 1 ) )
	lRet := JE9->( MsSeek( xFilial("JE9") + M->JEC_CODGAB ) ) .And. JE9->JE9_TIPGAB == StrZero( 1, Len( JE9->JE9_TIPGAB ) )
	If !lRet
		MsgStop( STR0015 ) //"Informe um gabarito com o tipo 1 - Simulado."
	EndIf
	
	If lRet .And. JE9->JE9_CURPAD <> M->JEB_CURPAD
		MsgStop( STR0016 ) //"O Gabarito pertence à um Curso Padrão diferente do Curso Padrão informado no Simulado"
		lRet := .F.
	EndIf
ElseIf AllTrim( cCampo ) == 'M->JEC_CODAVA'
	JBQ->( dbSetOrder( 3 ) )
	If ( lRet := JBQ->( MsSeek( xFilial("JBQ") + GDFieldGet("JEC_CURVIG", n )+GDFieldGet("JEC_PERLET", n )+GDFieldGet("JEC_HABILI", n ) + M->JEC_CODAVA ) ) )
		If JBQ->JBQ_TIPO <> StrZero( 3, Len( JBQ->JBQ_TIPO ) ) //-- Avaliacao Integrada.
			MsgStop( STR0017 ) //"A avaliação informada não é do tipo 3 - Integrada."
			lRet := .F.
		Else
			GdFieldPut("JEC_DESAVA", JBQ->JBQ_DESC, n)
		EndIf
	Else
		Help( "  ", "1", "REGNOIS" )
	EndIf
ElseIf AllTrim( cCampo ) == 'M->JEC_CODATI'
	JDA->( dbSetOrder( 6 ) )
	If ( lRet := JDA->( MsSeek( xFilial("JDA")+GDFieldGet("JEC_CURVIG", n )+GDFieldGet("JEC_PERLET", n )+GDFieldGet("JEC_HABILI", n )+GDFieldGet("JEC_TURMA", n )+GDFieldGet("JEC_CODAVA", n )+M->JEC_CODATI ) ) )
		If JDA->JDA_TIPO <> StrZero( 2, Len( JDA->JDA_TIPO ) ) //-- Avaliacao Integrada.
			MsgStop( STR0018 ) //"A atividade informada não é do tipo 2 - Integrada."
			lRet := .F.
		Else
			GdFieldPut("JEC_DESATI", JDA->JDA_DESC, n)
			GdFieldPut("JEC_CODDIS", JDA->JDA_CODDIS, n)
			GdFieldPut("JEC_DESDIS", Posicione("JAE", 1, xFilial("JAE") + JDA->JDA_CODDIS, "JAE_DESC" ), n)
		EndIf
	Else
		Help( "  ", "1", "REGNOIS" )
	EndIf
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA970LOk³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na troca de linha da GetDados.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA970LOk()
Local lRet   := .T.

If !GDdeleted(n)
	lRet := GDCheckKey( { 'JEC_CURVIG', 'JEC_PERLET', 'JEC_HABILI', 'JEC_TURMA' }, 4 )
Else
	If JED->( MsSeek( xFilial("JED") + M->JEB_CODSIM + GDFieldGet("JEC_PROVA", n ) ) )
		MsgStop( "Já existem alunos selecionados para prova : " + GDFieldGet("JEC_PROVA", n ) + "." )
		lRet := .F.
	EndIf
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA970Grv³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Simulado JEB / JEC.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ACAA970Grv( nOpcx )
Local nA      := 0
Local nB      := 0
Local nRegDEl := 0

If nOpcx <> 5
	If nOpcx == 6 //-- Duplicar
		RecLock( "JEB", .T. )
	Else
		RecLock( "JEB", nOpcx== 3 )
	EndIf
	For nA := 1 TO FCount()
		If "FILIAL" $ Field(nA)
			FieldPut( nA, xFilial("JEB") )
		Else
			If Type("M->"+FieldName(nA)) <> "U"
				FieldPut( nA, M->&(FieldName(nA) ) )
			EndIf
		EndIf
	Next nA
	JEB->(MsUnLock())
	
	For nA := 1 To Len( aCols )
		If !GDdeleted( nA )
		   If JEC->( MsSeek( xFilial("JEC") + M->JEB_CODSIM + GDFieldGet( "JEC_PROVA", nA ) ) )
				RecLock( "JEC", .F. )		                                          
		   Else
				RecLock( "JEC", .T. )		                                          					  
		   EndIf

		   For nB := 1 To Len( aHeader )
		    	If aHeader[nB, 10] <>"V"
		    		JEC->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), aCols[nA, nB] ) )
		   	EndIf
		   Next nB                                                      
			JEC->JEC_FILIAL := xFilial("JEC")
			JEC->JEC_CODSIM := M->JEB_CODSIM
		   JEC->(MsUnLock())
		Else                
		   If JEC->( MsSeek( xFilial("JEC") + M->JEB_CODSIM + GDFieldGet( "JEC_PROVA", nA ) ) )
				RecLock("JEC", .F.)		    
			   JEC->(dbDelete())
			   JEC->(MsUnLock())													  		    
		EndIf   
		EndIf    
	Next nA
Else                                                           
	RecLock( "JEB", .F. )
	DbDelete()   
   MsUnLock()
   
	JEC->( dbSetOrder( 1 ) )
	JEC->( MsSeek( xFilial("JEC") + M->JEB_CODSIM ) )
	JEC->( DbEval( { ||	RecLock( "JEC", .F. ), DbDelete(), MsUnlock() },, { || 	!Eof() .And. JEC_FILIAL + JEC_CODSIM = xFilial("JEC") + M->JEB_CODSIM } ) )
EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA970TOk³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao do cadastro,                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA970TOk( nOpcx )
Local lRet    := .T.
Local nA      := 0
Local nRegDEl := 0

If nOpcx <> 5
	If ( lRet := ACAA970LOk() )
		
		//-- Verifica se todos os itens foram marcados para exclusao.
		For nA := 1 To Len( aCols )
			If GDdeleted( nA )
				nRegDEl++
			EndIf
		Next nA
		   
		If nRegDel == Len( aCols )
		  	If nOpcx == 4
		   	MsgStop( STR0019 ) //"Para excluir todos os itens do Simulado utilize a opção 'Excluir'."
		   	lRet  := .F.
		   Else
			   MsgStop( STR0020 ) //"Informe pelo menos um item do Simulado."
			   lRet  := .F.
		   EndIF
		EndIF
		lRet := ExistChav("JEB",M->JEB_CODSIM+M->JEB_ANOLET+M->JEB_PERIOD)
	EndIf
EndIf

If lRet .And. M->JEB_TIPO == StrZero( 2, Len( JEB->JEB_TIPO ) )
	For nA := 1 To Len( aCols )
		If !GDdeleted( nA )
			If Empty( GDFieldGet( "JEC_CODAVA", nA ) )
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nA
	
	If !lRet
		MsgStop( STR0021 ) //"Informe o código da Avaliação."
	EndIf
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA970Ini³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializador padrao de campos.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA970Ini( cParam )
Local cRet := ""

If cParam == "1"
	JDA->( dbSetOrder( 6 ) )
	If JDA->( MsSeek( xFilial("JDA")+JEC->( JEC_CURVIG + JEC_PERLET + JEC_HABILI + JEC_TURMA + JEC_CODAVA + JEC_CODATI ) ) )
		cRet := JDA->JDA_DESC
	EndIf
EndIf

Return( cRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA970JB0³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro utilizado pelo SXB( JBO ).                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA970JBO()
Local lRet := .F.
JAR->(dbSetOrder(1))//JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
JAH->(dbSetOrder(1))//JAH_FILIAL+JAH_CODIGO

If JAH->(MsSeek(xFilial("JAH")+JBO->JBO_CODCUR))
	If JAH->JAH_CURSO == M->JEB_CURPAD
		If JAR->(MsSeek(xFilial("JAR")+JBO->JBO_CODCUR))
		
			While !lRet .and. JAR->(!EOF()) .and. JAR->(JAR_FILIAL+JAR_CODCUR) == xFilial("JAR")+JBO->JBO_CODCUR
				If JAR->JAR_ANOLET + JAR->JAR_PERIOD == M->JEB_ANOLET + M->JEB_PERIOD
					lRet := .T.
				Else
					lRet := .F.
				Endif
				JAR->(dbSkip())
			End
		Else
			lRet := .F.
		Endif
	Else
		lRet := .F.
	Endif
Else
	lRet := .F.
Endif	

/*Local cCond := ""

//-- Posiciono o cadsatro de Cursos Vigentes.
JAR->( dbSetOrder( 2 ) )
If JAR->( MsSeek( xFilial("JAR") + M->JEB_ANOLET + M->JEB_PERIOD ) )
	cCond := "JAR->(JAR_PERIOD + JAR_ANOLET) == M->JEB_PERIOD + M->JEB_ANOLET"
Else
	cCond := ".F."
EndIf
Return( &cCond )*/
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA970JBQ³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro utilizado pelo SXB( JBQ ).                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA970JBQ()
Return( JBQ->(JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI+JBQ_TIPO) ==;
GDFieldGet("JEC_CURVIG", n )+GDFieldGet("JEC_PERLET", n )+GDFieldGet("JEC_HABILI", n )+StrZero( 3, Len( JBQ->JBQ_TIPO ) ) )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA970JDA³ Autor ³ Robson Alves          ³ Data ³04.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro utilizado pelo SXB( JDA ).                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA970JDA()
Return( JDA->(JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODAVA+JDA_TIPO) ==;
GDFieldGet("JEC_CURVIG", n )+GDFieldGet("JEC_PERLET", n )+GDFieldGet("JEC_HABILI", n )+GDFieldGet("JEC_TURMA", n )+GDFieldGet("JEC_CODAVA", n )+StrZero( 2, Len( JBQ->JBQ_TIPO ) ) )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AC970Autom³ Autor ³ Cristiane Moreto      ³ Data ³16.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Geracao automatica do Codigo do Simulado                   ³±±
±±³          ³ Essa rotina gera Codigos de Simulado sequenciais, dentro   ³±±
±±³          ³ do Ano e Periodo informados                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAnoLet - Ano Letivo (M->JEB_ANOLET)                       ³±±
±±³          ³ cPeriod  - Ano Letivo (M->JEB_ANOLET)                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function AC970Autom(cAnoLet,cPeriod)
        
Local cCodSim := " "
Local aArea := GetArea()

DbSelectArea("JEB")
DbSetOrder(5)
If DbSeek(xFilial("JEB")+cAnoLet+cPeriod)
	While !Eof() .And. JEB->JEB_FILIAL+JEB->JEB_ANOLET+JEB->JEB_PERIOD == xFilial("JEB")+cAnoLet+cPeriod
		JEB->(DbSkip())
	End            
	JEB->(DbSkip(-1))
	cCodSim := StrZero(Val(JEB->JEB_CODSIM)+1,Len(JEB_CODSIM))
Else
	cCodSim := StrZero(1,Len(JEB_CODSIM))
Endif
M->JEB_CODSIM := cCodSim
RestArea(aArea)
Return(.T.)
