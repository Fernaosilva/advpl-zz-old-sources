#INCLUDE "ACAA105.ch"
#include 'Protheus.ch'  
//PHOENIX
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA105  ³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calendario de Provas para Monitoria.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA105()
Local aCores	:= {	{ "!Empty( JGP_STATUS )", "BR_AMARELO"  },;	//-- Provas Cadastradas.
						   { " Empty( JGP_STATUS )", "BR_VERMELHO" } } 	//-- Sem Provas Cadastradas.

Private cCadastro	:= STR0001 //'Calendario de Provas para Monitoria'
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
Private aRotina:= {	{OemToAnsi(STR0002)  ,'AxPesqui'  ,0,1},;   //'Pesquisar'
							{OemToAnsi(STR0003) ,'ACAA105Mnt',0,2},;   //'Visualizar'
							{OemToAnsi(STR0004)      ,'ACAA105Mnt',0,3},;   //'Gerar'
							{OemToAnsi(STR0005)    ,'ACAA105Mnt',0,4},;   //'Alterar'
							{OemToAnsi(STR0006)    ,'ACAA105Mnt',0,5},;   //'Excluir'
						   {OemToAnsi(STR0007)    ,"ACAA105Leg",0,6 }} //"Legenda"
							

//-- Endereca a funcao de BROWSE
MBrowse( 6,1,22,75,'JGP',,,,,,aCores )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA105Mnt³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao - Calendario de Provas para Monitoria           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA105Mnt( cAlias, nReg, nOpcx )
//-- Controle de dimensoes de objetos
Local aSize			:= {}
Local aObjects		:= {}
Local aInfo			:= {}
Local aPosObj		:= {}
//-- MSDialog
Local oDlg
//-- EnchoiceBar
Local aButtons		:= {}
Local nOpca			:= 0
//-- Enchoice
Local aVisual		:= {}
//-- Controles Gerais
Local nA          := 0
Local lOk         := .T.
Local cIteFields  := ""
Local cSeekJEO    := ""
Local cPerg       := "ACA105"
//-- Enchoice
Private aAltera	:= {}
Private aTela[0][0]
Private aGets[0]
Private oEnch
//-- GetDados
Private aHeader	:= {}
Private aCols		:= {}
Private oGetD

If nOpcx == 3
	
	//-- Cria as perguntas.
	PutSx1( cPerg, "01", "Concurso ?"            , "", "", "mv_ch1", "C",  6                       ,0,0,"G","ExistCpo('JEH')"                                     ,"JEH"     ,"","","mv_par01","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "02", "Curso Vigente De ?"    , "", "", "mv_ch2", "C",  TamSx3("JAH_CODIGO")[1],0,0,"G","Vazio() .Or. ExistCpo('JAH')"                        ,"JAH","015","","mv_par02","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "03", "Curso Vigente Ate ?"   , "", "", "mv_ch3", "C",  TamSx3("JAH_CODIGO")[1],0,0,"G","'Z' $ mv_par03 .Or. ExistCpo('JAH')"                 ,"JAH","015","","mv_par03","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "04", "Periodo Letivo De ?"   , "", "", "mv_ch4", "C",  2                       ,0,0,"G",""                                                    ,""        ,"","","mv_par04","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "05", "Periodo Letivo Ate ?"  , "", "", "mv_ch5", "C",  2                       ,0,0,"G",""                                                    ,""        ,"","","mv_par05","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "06", "Disciplina De ?"       , "", "", "mv_ch6", "C", 15                       ,0,0,"G","Vazio() .Or. ExistCpo('JAE')"                        ,"JAE"     ,"","","mv_par06","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "07", "Disciplina Ate ?"      , "", "", "mv_ch7", "C", 15                       ,0,0,"G","'Z' $ mv_par07 .Or. ExistCpo('JAE')"                 ,"JAE"     ,"","","mv_par07","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "08", "Habilitacao De ?"      , "", "", "mv_ch8", "C",  6                       ,0,0,"G","Vazio() .Or. ExistCpo('JDK')"                        ,"J50"     ,"","","mv_par08","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "09", "Habilitacao Ate ?"     , "", "", "mv_ch9", "C",  6                       ,0,0,"G","'Z' $ mv_par09 .Or. ExistCpo('JDK')"                 ,"J50"     ,"","","mv_par09","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "10", "Tipo da Prova ?"       , "", "", "mv_cha", "N",  1                       ,0,0,"C",""                                                    ,""        ,"","","mv_par10","Objetiva","","","","Discursiva","","","Entrevista","","","","","","","","" )
	PutSx1( cPerg, "11", "Data da Prova ?"       , "", "", "mv_chb", "D",  8                       ,0,0,"G","ACAA105Vld(mv_par01,mv_par11)"                       ,""        ,"","","mv_par11","","","","","","","","","","","","","","","","" )
	PutSx1( cPerg, "12", "Proficiente ?"         , "", "", "mv_chc", "N",  1                       ,0,0,"C",""                                                    ,""        ,"","","mv_par12","Sim","","","","Nao","","","","","","","","","","","" )
	
	If Pergunte( cPerg, .T. )
		CursorWait()
		MsgRun( OemToAnsi( STR0008 ),, { || ACAA105Ger() } ) //"Aguarde, gerando Calendário de Provas..."
		CursorArrow()
	EndIf
Else

	If nOpcx == 4 .or. nOpcx == 5
		If !SoftLock(cAlias)
			Return
		EndIf
    EndIf
    
	RegToMemory( "JGP", .F. )

	cIteFields := "JEO_TIPPRO|JEO_DTPRO|JEO_PROFIC"
	
	SX3->( DbSetOrder(1) )
	SX3->( MsSeek('JEO') )
	While SX3->( ! Eof() .And. SX3->X3_ARQUIVO == 'JEO' )
		If	X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. AllTrim( SX3->X3_CAMPO ) $ cIteFields
			Aadd(	aHeader, { AllTrim( X3Titulo() ), AllTrim( SX3->X3_CAMPO ), SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT } )
		EndIf

		SX3->( DbSkip() )
	EndDo
	
	dbSelectArea('JEO')
	JEO->( dbSetOrder( 1 ) )
	JEO->( MsSeek( cSeekJEO := xFilial("JEO") + M->( JGP_CODCON + JGP_CODCUR + JGP_PERLET + JGP_CODHAB + JGP_CODDIS ) ) )
	While JEO->( !Eof() .And. JEO_FILIAL + JEO_CODCON + JEO_CODCUR + JEO_PERLET + JEO_CODHAB + JEO_CODDIS ==  cSeekJEO )
		Aadd( aCols, Array( Len( aHeader ) + 1 ) )
		For nA := 1 To Len( aHeader )
			If	aHeader[nA,10] != "V"
				aCols[Len( aCols ), nA] := JEO->( FieldGet( FieldPos( aHeader[nA,2] ) ) )
			Else
				aCols[Len( aCols ), nA] := CriaVar( aHeader[nA,2] )
			EndIf
		Next nA
		aCols[Len( aCols ),Len( aHeader ) + 1] :=.F.
	
		JEO->( dbSkip() )
	EndDo	
	
	If	Empty( aCols ) .Or. ( nOpcx == 5 .And. Empty( JGP->JGP_STATUS ) )
		MsgStop( OemToAnsi( STR0009 ) ) //"Não foi gerado o Calendário de Provas para Monitoria."
		Return Nil
	EndIf
	
	//-- Calcula as dimensoes dos objetos
	aSize  := MsAdvSize(.T.)
	
	AAdd( aObjects, { 100,30,.T.,.T. } )
	AAdd( aObjects, { 100,70,.T.,.T. } )
	
	aInfo   := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
	aPosObj := MsObjSize( aInfo, aObjects, .T. )
	
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
		oEnch := MsMGet():New( cAlias, nReg,2,,,,, aPosObj[1],, 3, , , , , ,.T. )
		//          MsGetDados(                nT ,               nL,             nB,               nR,                                          nOpc,    cLinhaOk,       cTudoOk,    cIniCpos  ,lDeleta , aAlter,nFreeze,lEmpty,                      nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
		oGetD	:= MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], Iif( nOpcx==5, 4,Iif( nOpcx==7, 2, nOpcx ) ),'AllWaysTrue','AllWaysTrue','+JEJ_NUMCHA', .T.,,,, Len( aCols ) )
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| Iif( Obrigatorio(aGets,aTela) .And. oGetD:TudoOk() .And. ACAA105TOk( nOpcx ),(nOpca:= 1, oDlg:End()), nOpca:=0 ) }, {|| oDlg:End() },, aButtons )
	
	//-- Apos confirmar
	If	nOpca == 1 .And. nOpcx != 2  	   
		Begin Transaction
			ACAA105Grv( nOpcx )
		End Transaction
	EndIf
EndIf

//-- Este unlock libera o softlock
(cAlias)->( MsUnLock() )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA105Ger³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Calendario de Provas para Monitoria.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ACAA105Ger()
Local cQuery   := ""
Local cAlias   := GetNextAlias()
Local aAreaJGP := JGP->( GetArea() )

cQuery := "SELECT DISTINCT JGP.JGP_CODCON, JGP.JGP_CODDIS, JGP.JGP_CODCUR, JGP.JGP_PERLET, JGP.JGP_CODHAB"
cQuery += " FROM " + RetSqlName("JGP") + " JGP, " + RetSqlName("JAH") + " JAH, " + RetSqlName("JAF") + " JAF, "
cQuery += RetSqlName("JAR") + " JAR, " + RetSqlName("JAS") + " JAS"

cQuery += " WHERE JGP.JGP_FILIAL = '" + xFilial("JGP") + "' AND"
cQuery += " JGP.JGP_CODCON = '"  + mv_par01 + "' AND"   //-- Concurso
cQuery += " JGP.JGP_PERLET >= '" + mv_par04 + "' AND"   //-- Periodo Letivo De
cQuery += " JGP.JGP_PERLET <= '" + mv_par05 + "' AND"   //-- Periodo Letivo Ate
cQuery += " JGP.JGP_CODDIS >= '" + mv_par06 + "' AND"   //-- Disciplina De
cQuery += " JGP.JGP_CODDIS <= '" + mv_par07 + "' AND"   //-- Disciplina Ate
cQuery += " JGP.JGP_CODHAB >= '" + mv_par08 + "' AND"   //-- Habilitacao De
cQuery += " JGP.JGP_CODHAB <= '" + mv_par09 + "' AND"   //-- Habilitacao Ate

cQuery += " JAH.JAH_FILIAL = '"  + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_CODIGO = JGP.JGP_CODCUR AND"

cQuery += " JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND"
cQuery += " JAF.JAF_COD = JAH.JAH_CURSO AND"
cQuery += " JGP.JGP_CODCUR >= '"  + mv_par02 + "' AND"    //-- Curso vigente De
cQuery += " JGP.JGP_CODCUR <= '"  + mv_par03 + "' AND"    //-- Curso vigente Ate

cQuery += " JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND"
cQuery += " JAR.JAR_CODCUR = JAH.JAH_CODIGO AND"
cQuery += " JAR.JAR_PERLET = JGP.JGP_PERLET AND"
cQuery += " JAR.JAR_HABILI = JGP.JGP_CODHAB AND"

cQuery += " JAS.JAS_FILIAL = '" + xFilial("JAS") + "' AND"
cQuery += " JAS.JAS_CODCUR = JAR.JAR_CODCUR AND"
cQuery += " JAS.JAS_PERLET = JAR.JAR_PERLET AND"
cQuery += " JAS.JAS_HABILI = JAR.JAR_HABILI AND"
cQuery += " JAS.JAS_CODDIS = JGP.JGP_CODDIS AND"

cQuery += " JGP.D_E_L_E_T_ = ' ' AND"
cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
cQuery += " JAF.D_E_L_E_T_ = ' ' AND"
cQuery += " JAR.D_E_L_E_T_ = ' ' AND"
cQuery += " JAS.D_E_L_E_T_ = ' '"

cQuery += " ORDER BY JGP.JGP_CODCON, JGP.JGP_CODDIS, JGP.JGP_CODCUR, JGP.JGP_PERLET, JGP.JGP_CODHAB"

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )

If (cAlias)->( Eof() )
	MsgStop( STR0010 ) //"Não existem dados para geração do Calendário de Provas."
EndIf

JEO->( dbSetOrder( 1 ) )
JGP->( dbSetOrder( 1 ) )

While (cAlias)->( !Eof() )
	
	If JEO->( MsSeek( xFilial("JEO") + (cAlias)->( JGP_CODCON + JGP_CODCUR + JGP_PERLET + JGP_CODHAB + JGP_CODDIS + StrZero( mv_par10, Len( JEO->JEO_TIPPRO ) )  ) ) )
		RecLock( "JEO", .F. )
	Else
		RecLock( "JEO", .T. )
	EndIf
	
	JEO->JEO_FILIAL := xFilial("JEO")
	JEO->JEO_CODCON := (cAlias)->JGP_CODCON
	JEO->JEO_CODCUR := (cAlias)->JGP_CODCUR
	JEO->JEO_PERLET := (cAlias)->JGP_PERLET
	JEO->JEO_CODHAB := (cAlias)->JGP_CODHAB
	JEO->JEO_CODDIS := (cAlias)->JGP_CODDIS
	JEO->JEO_TIPPRO := StrZero( mv_par10, Len( JEO->JEO_TIPPRO ) )
	JEO->JEO_DTPRO  := mv_par11
	JEO->JEO_PROFIC := StrZero( mv_par12, Len( JEO->JEO_PROFIC ) )
	
	JEO->( MsUnLock() )
	
	//-- Atualiza o status da tabela JGP - Concursos X Disciplinas X Curso.
	If JGP->( MsSeek( xFilial("JGP") + (cAlias)->( JGP_CODCON + JGP_CODDIS + JGP_CODCUR + JGP_PERLET + JGP_CODHAB ) ) )
		RecLock( "JGP", .F. )
		JGP->JGP_STATUS := "1"
		JGP->( MsUnLock() )
	EndIf

	(cAlias)->( dbSkip() )
EndDo

(cAlias)->( dbCloseArea() )

RestArea( aAreaJGP )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA105Grv³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o Calendario de Provas.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ACAA105Grv( nOpcx )
Local nA       := 0
Local nB       := 0
Local cSeekJEO := ""

If nOpcx <> 5
	//-- Calendario de Provas.
	For nA := 1 To Len( aCols )
		If !GDdeleted( nA )
		   If JEO->( MsSeek( xFilial("JEO") + M->( JGP_CODCON + JGP_CODCUR + JGP_PERLET + JGP_CODHAB + JGP_CODDIS + GdFieldGet( "JEO_TIPPRO", nA ) ) ) )
				RecLock( "JEO", .F. )		                                          

			   For nB := 1 To Len( aHeader )
			    	If aHeader[nB, 10] <>"V"
			    		JEO->( FieldPut( FieldPos( Trim(aHeader[nB, 2] ) ), aCols[nA, nB] ) )
			   	EndIf
			   Next nB                                                      
			   JEO->(MsUnLock())
			EndIf
		Else                
		   If JEO->( MsSeek( xFilial("JEO") + M->( JGP_CODCON + JGP_CODCUR + JGP_PERLET + JGP_CODHAB + JGP_CODDIS + GdFieldGet( "JEO_TIPPRO", nA ) ) ) )
				RecLock("JEO", .F.)		    
			   JEO->(dbDelete())
			   JEO->(MsUnLock())													  		    
			EndIf   
		EndIf    
	Next nA
Else                                                           
	//-- Calendario de Provas.
	JEO->( dbSetOrder( 1 ) )
	JEO->( MsSeek( cSeekJEO := xFilial("JEO") + M->( JGP_CODCON + JGP_CODCUR + JGP_PERLET + JGP_CODHAB + JGP_CODDIS ) ) )
	JEO->( DbEval( { ||	RecLock( "JEO", .F. ), DbDelete(), MsUnlock(), ACAA105Sta() },, { || 	!Eof() .And. JEO_FILIAL + JEO_CODCON + JEO_CODCUR + JEO_PERLET + JEO_CODHAB + JEO_CODDIS ==  cSeekJEO } ) )
EndIf

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA105TOk³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao do cadastro,                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA105TOk( nOpcx )
Local lRet        := .T.
Local nA          := 0
Local nRegDEl     := 0

If nOpcx <> 5
	//-- Verifica se todos os itens foram marcados para exclusao.
	For nA := 1 To Len( aCols )
		If GDdeleted( nA )
			nRegDEl++
		EndIf
	Next nA
		   
	If nRegDel == Len( aCols )
	  	If nOpcx == 4
	   	MsgStop( STR0011 ) //"Para excluir todos os itens utilize a opção - Excluir"
	   	lRet  := .F.
	   EndIf
	EndIF
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA105Sta³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o status inicial do JGP - Concursos X Disciplinas X³±±
±±³Descri‡„o ³Cursos na exclusao do Calendario de Provas.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ACAA105Sta()
Local aArea := GetArea()

JGP->( dbSetOrder( 1 ) )

//-- Retorna o status inicial da tabela JGP - Concursos X Disciplinas X Curso.
If JGP->( MsSeek( xFilial("JGP") + JEO->( JEO_CODCON + JEO_CODDIS + JEO_CODCUR + JEO_PERLET + JEO_CODHAB ) ) )
	RecLock( "JGP", .F. )
	JGP->JGP_STATUS := Space( Len( JGP->JGP_STATUS ) )
	JGP->( MsUnLock() )
EndIf

RestArea( aArea )

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA105Whe³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a edicao dos campos.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA105Whe( cCampo )
Local lRet     := .T.
Local cSeekJEP := ""

If cCampo == "JEO_PROFIC"
	//-- Verifica se as notas ja foram lancadas.
	JEP->( dbSetOrder( 2 ) ) //-- Alunos Inscritos
	JEQ->( dbSetOrder( 1 ) ) //-- Alunos X Provas
	
	JEP->( MsSeek( cSeekJEP := xFilial("JEP") + M->( JGP_CODCON + JGP_CODDIS + JGP_CODCUR ) ) )
	While JEP->( JEP_FILIAL + JEP_CODCON + JEP_CODDIS + JEP_CODCUR == cSeekJEP )
		If JEQ->( MsSeek( xFilial("JEQ") + JEP->JEP_NUMINS + GdFieldGet( "JEO_TIPPRO", n ) ) )
			lRet := .F.
			Exit
		EndIf
		JEP->( dbSkip() )
	EndDo
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA105Leg³ Autor ³ Robson Alves          ³ Data ³18.04.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a Legenda.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA105Leg() 
Local aLegenda	:= {	{ "BR_AMARELO" ,	STR0012      },; //"Provas Cadastradas"
                     { "BR_VERMELHO",	STR0013  } } //"Sem Provas Cadastradas"

BrwLegenda( cCadastro, STR0007, aLegenda ) //"Legenda"

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACAA105Vld³ Autor ³ Cristiane Moreto      ³ Data ³30.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a pergunta mv_par11 (Data da Prova)                 ³±±
±±³          ³ Verifica se a data informada e maior ou igual a data final ³±±
±±³          ³ de inscricao no Concurso.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function ACAA105Vld(cConcurso,dDataPerg)
Local lRet := .T.
Local aArea := GetArea()

If !Empty(dDataPerg)
	DbSelectArea("JEH")
	DbSetOrder(1) // JEH_FILIAL + JEH_CODCON
	If MsSeek(xFilial("JEH")+ cConcurso)
		If dDataPerg < JEH->JEH_DTINFI
			MsgStop(STR0014)//"A Data da Prova deve ser maior ou igual que a Data Final de Inscricao."
			lRet := .F. 
		Endif
	Endif
Endif

RestArea(aArea)
Return(lRet)