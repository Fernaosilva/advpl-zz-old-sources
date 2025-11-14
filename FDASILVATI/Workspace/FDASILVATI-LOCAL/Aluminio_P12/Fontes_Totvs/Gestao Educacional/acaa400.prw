#Include "Protheus.ch"
#Include "Acaa400.ch"

Static b400Refresh := { || .T. }

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA400  ³ Autor ³ Priscila A. Prado     ³ Data ³ 21/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apontamento de Faltas do Professor						  ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite ao usuario informar as faltas dos professores em   ³±±
±±³          ³ um determinado dia.										  ³±±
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
*/
Function ACAA400()

Private aRotina := MenuDef() // Implementa menu funcional

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


AjustaSX() // fazer o tratamento para o valid do campo JCD_BANCO                                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JBW")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA400Man ³ Autora³ Priscila A. Prado     ³ Data ³ 21/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao do apontamento de faltas do professor.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA400Man(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA400Man(cAlias,nReg,nOpc)

Local nOpca         := 0  				// Recebe o valor de saida da DIALOG - Quando "1"
// operacao foi confirmada
LOCAL cMarca 	 := GetMark()
Local oDlgEsp
Local cTypeJs := "" // Tipo de Justificativa - Justificada / Não Justificada / Abonada
// Cria arquivo de Trabalho para a tabela JBY
Local aCampoTRB := { { "TRB_OK"    , "C",  2, 0 }  ,;
{ "TRB_CODHOR"  , "C"  , TamSX3( "JBY_CODHOR" )[1] , 0 },;
{ "TRB_HORA1"   , "C"  , TamSX3( "JBY_HORA1" )[1]  , 0 },;
{ "TRB_HORA2"   , "C"  , TamSX3( "JBY_HORA2" )[1]  , 0 },;
{ "TRB_MEMO1"   , "C"  , TamSX3( "JBY_MEMO1" )[1]  , 0 },;
{ "TRB_TIPO"    , "C"  , TamSX3( "JBY_TIPO" )[1]   , 0 },;
{ "TRB_DISCIP"  , "C"  , TamSX3( "JC7_DISCIP" )[1]   , 0 },;
{ "TRB_DDISCI"  , "C"  , TamSX3( "JAE_DESC" )[1]   , 0 },;
{ "TRB_CURSO"   , "C"  , TamSX3( "JBE_CODCUR" )[1] , 0 },;
{ "TRB_DCURSO"  , "C"  , TamSX3( "JAH_DESC" )[1]   , 0 },;
{ "TRB_PERLET"  , "C"  , TamSX3( "JBE_PERLET" )[1] , 0 },;
{ "TRB_TURMA"   , "C"  , TamSX3( "JBE_TURMA" )[1]  , 0 },;
{ "TRB_HABILI"  , "C"  , TamSX3( "JBE_HABILI" )[1] , 0 },; 
{ "TRB_DHABIL"  , "C"  , TamSX3( "JDK_DESC" )[1]    , 0 },;
{ "TRB_UNID"  , "C"  , TamSX3( "JA3_CODLOC" )[1]    , 0 },;
{ "TRB_UNIDAD"  , "C"  , TamSX3( "JA3_DESLOC" )[1]    , 0 },;
{ "TRB_MINATR"  , "C"  , iif( ( FieldPos("JBY_ATRREA") ) > 0,TamSX3( "JBY_MINATR" )[1],5) , 0 },;  
{ "TRB_HRAULA"  , "C"  , iif( ( FieldPos("JBY_ATRREA") ) > 0,TamSX3( "JBY_HRAULA" )[1],5) , 0 },;
{ "TRB_ATRREA"  , "C"  , iif( ( FieldPos("JBY_ATRREA") ) > 0,TamSX3( "JBY_ATRREA" )[1],5) , 0 }  }

Private cCadastro := OemtoAnsi(STR0006)		//"Apontamento de Faltas do Professor"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private nDiaSem   := DOW(JBW_DATA)
Private aTela[0][0],aGets[0] 
Private aCpoBrw   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria ou carrega as variaveis de memoria.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RegToMemory(cAlias,Inclui)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Arquivo de Trabalho que tera os horarios do professor.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := CriaTrab(aCampoTRB, .T.)

if Select("TRB") > 0
	TRB->( dbCloseArea() )
endif

dbUseArea(.T.,,cArqTRB,"TRB",.f.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice 1 do Arquivo de Trabalho com os horarios do professor.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cInd1TRB := CriaTrab(Nil, .F.)

IndRegua("TRB",cInd1TRB,"TRB_CODHOR + TRB_HORA1 + TRB_HORA2",,,OemtoAnsi(STR0007))  //"Indexando Arquivo de Trabalho"

dbClearIndex()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre os indices do Arquivo de Trabalho.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbSetIndex(cInd1TRB + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 100, 60,.T.,.T. } )
AAdd( aObjects, { 100,100,.T.,.T.,.T. } )
aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )
aPosGetD := { 90, 1, 190 , 500  }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos que serao mostrados na MsSelect dos horarios do         ³
//³ professor.                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
aCpoBrw := {{ "TRB_OK" ,, " "  , " " },;
{ "TRB_HORA1" ,, STR0011 , "99:99" },;
{ "TRB_HORA2" ,, STR0012 , "99:99" },;    
{ "(IF(TRB_TIPO=='1','"+STR0009+"', IF(TRB_TIPO=='2','"+STR0010+"',IF(TRB_TIPO=='3','"+STR0015+"',IF(TRB_TIPO=='4','Atraso',IF(Empty(TRB_TIPO),'','Devolucao Faltas')))) ) )"  ,, STR0013 , "@!" },;
{ "TRB_DISCIP" ,, "Disciplina"    , "  " },; 
{ "TRB_DDISCI" ,, "Descricao"    , "  " },;
{ "TRB_CURSO" ,, STR0016    , "  " },; //"Codigo"
{ "TRB_DCURSO" ,, STR0017 , "  " },; //"Descricao"
{ "TRB_PERLET" ,, STR0018 , "  " },;      //"Periodo Letivo"
{ "TRB_TURMA" ,, STR0019 , "  " },;    //"Turma"
{ "TRB_HABILI" ,, STR0020 , "  " },; //"Habilicao"
{ "TRB_DHABIL" ,, STR0017 , "  " },; //"Descricao" 
{ "TRB_UNID" ,, "Unidade"    , "  " },; 
{ "TRB_UNIDAD" ,, "Descricao"    , "  " },; 
{ "TRB_MINATR" ,, STR0021 , "  " },; //"Atraso Maximo"
{ "TRB_HRAULA" ,, STR0022 , "  " },; //"Qtd. Hora Aula"
{ "TRB_ATRREA" ,, STR0023 , "  " } } //"Atraso Real"

Private oMarkHorario

DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a Enchoice.                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//@ 021,005 Say "Semana" Size 055,007 COLOR CLR_HBLUE PIXEL OF oDlgEsp //"Identificação"

EnChoice( cAlias,nReg,nOpc,,,,,{15,1,80,500}, , nOpc, , , , , ,.T. )

If nOPc # 3
	ACA400ValHor(nOpc,cMarca)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com os horarios do professor.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oMarkHorario := MsSelect():New("TRB","TRB_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },,,)

oMarkHorario:oBrowse:Refresh()
oMarkHorario:bAval               := { || Ac400Marca(cMarca,nOpc,.F.) }
oMarkHorario:oBrowse:lhasMark    := .T.
oMarkHorario:oBrowse:lCanAllmark := .F.

b400Refresh := { || oMarkHorario:oBrowse:Refresh() }

ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp, { ||Iif(Obrigatorio(aGets,aTela),(nOpcA:=1,oDlgEsp:End()),nOpcA:=0) }, { || oDlgEsp:End() },,{{"PMSDOC",{ || Ac400Marca(cMarca,nOpc,.T.,.T.) },STR0008}})

b400Refresh := { || .T. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava as informacoes da tela de Movimentacao de Aluno.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 1
	A400Grava(cMarca,nOpc)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o Arquivo de Trabalho TRB e o Indice.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()

FErase(cArqTRB  + ".DBF")
FErase(cInd1TRB + OrdBagExt())


Return Nil


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Fun‡„o	 ³ACA400ValHor³ Autor ³ Priscila A. Prado    ³ Data ³ 21/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua montagem do TRB   com base no arquivo JBL			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA400ValHor        					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA400	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA400ValHor(nOpc,cMarca)
Local aArea   := GetArea()
Local nDiaSem := 0
Local nInd    := 0
Local cProfes := ""
Local cData   := ""
Local lDiaOk  := .F.

If Inclui
	nDiaSem := DOW(M->JBW_DATA)
	cProfes := M->JBW_MATPRF
	cData   := &(ReadVar())
	
	dbSelectArea( "TRB" )
	
	__dbZap()
	
Else
	nDiaSem := DOW(JBW->JBW_DATA)
	cProfes := JBW->JBW_MATPRF
	cData   := JBW->JBW_DATA
Endif

If !Empty(cProfes) .And. !Empty(cData)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera arquivo temporario com dados dos professores ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for nInd := 1 to 8
		if A400VerHor( nInd, nDiaSem, cProfes )
			lDiaOk := .T.
		endif	
	next nInd	
	
	If lDiaOk .and. ( TRB->(RecCount()) > 0 )
		
		dbSelectArea("JBY")	// Itens Professores X Faltas
		dbSetOrder(1) 		// Matricula + Data + Dia da Semana + Codigo do Horario
		
		MsSeek(xFilial('JBY') + cProfes + DTOS(cData) )
		
		While !JBY->(Eof()) .And. ( JBY->JBY_FILIAL+JBY->JBY_MATPRF+ DtoS(JBY->JBY_DATA) == xFilial("JBY")+cProfes+DTOS(cData) )
			
			DbSelectArea("TRB")
			
			If MsSeek(JBY->JBY_CODHOR+JBY->JBY_HORA1+JBY->JBY_HORA2)
				
				RecLock( "TRB",.F. )
				
				TRB->TRB_OK	:= cMarca
				TRB->TRB_MEMO1 := JBY->JBY_MEMO1
				TRB->TRB_TIPO := JBY->JBY_TIPO
				
				MsUnlock()
				
			Endif
			
			dbSelectArea("JBY")	// Itens Professores X Faltas
			DbSkip()
			
		Enddo
		
	EndIf
	
	If !lDiaOk .or. ( lDiaOk .and. ( TRB->(RecCount()) == 0 ))
		If ! Empty(Readvar())
			Help("",1,"ACAA400_01")	// Professor nao leciona neste dia
		EndIf
		
		dbSelectArea( "TRB" )
		
		__dbZap()
		
	EndIf
	
Else
	If ! Empty(Readvar())
		Help("",1,"ACAA400_02")	// Codigo do professor e data devem ser informados
	EndIf
	
EndIf

dbSelectArea("TRB")
dbGoTop()

RestArea(aArea)

Eval(b400Refresh)

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac400Marca      ³ Autor ³Priscila A. Prado Data  ³ 21/02/02³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca no Arquivo de Trabalho do MsSelect.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac400Marca(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac400Marca(cMarca,nOpc,lBotao,lJustf)

Local lMarca	:= Iif( TRB->TRB_OK <> cMarca, .T., .F.)
local cMemo 	:= MSMM(TRB->TRB_MEMO1,,,,3)
Local aJust 	:= {STR0009,STR0010,STR0015,STR0024,STR0025}  //"Atraso"###"Devolução Faltas"
Local cJust		:= " "   
Local cHrAl 	:= ""
Local cMinH 	:= ""
Local cAtrR     := ""
Local cHorario  := iif( JBY->( FieldPos("JBY_HRAULA") ) > 0, Space(Tamsx3("JBY_HRAULA")[1]),"")
Local oHrAula
Local oMinAtr
Local cMinAtr   := iif( JBY->( FieldPos("JBY_MINATR") ) > 0, Space(Tamsx3("JBY_MINATR")[1]),"")
Local lValue
Local lMinAtr 
Local cMV_Hor   := GetNewPar("MV_ACFHOR","")
Local nMV_Atr   := GetNewPar("MV_ACFATR",20)
Local oAtrReal  
Local cAtrReal  := iif( JBY->( FieldPos("JBY_ATRREA") ) > 0, Space(Tamsx3("JBY_ATRREA")[1]),"")
Local nValZ     := 0
Local cZeroInt  := 0
Local i         := 0
Local oJust
Local lValue1   := .F. 
Local nOpca     
Local lSair     := .T.

Default lJustf  := .F.

private lClick	:= .F.
private oDlg

If TRB->(EOF())
	Return Nil
EndIf  

if !lJustf
	if !TRB->TRB_OK <> cMarca
		if !MsgYesNo(STR0031,{"OK"}) //"Ao confirmar a operação a Falta respetivamente selecionada, será automaticamente eliminada do Grid, não sendo posteriormente gerada na Base de Dados ! Deseja prosseguir com a operação ?"
			lMarca  := .T.
			lValue1 := .T.
			lClick  := .T.
		else
			cMemo   := ""
			TRB->TRB_MEMO1 := ""
		endif
	endif  
else
	lValue1 := .F.
	lMarca  := .T.		
	lClick  := .T.
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica quantidades de Zeros a Esquerda que devem ser inclusos no campo Atraso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cZeroInt := StrZero(nMV_Atr,4)
cZeroInt := Substr(cZeroInt,1,2)+":"+Substr(cZeroInt,3,2)

If TRB->TRB_TIPO $ "12345"
	cJust := aJust[Val(TRB->TRB_TIPO)]
EndIf

If lMarca .or. ! Str(nOpc,1) $ "34"
	if !lValue1
		DEFINE MSDIALOG   oDlg  TITLE STR0008    FROM 15,1   TO 215,508    PIXEL OF oMainWnd
		if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
			@ 75,4   COMBOBOX oJust VAR   cJust      ITEMS aJust SIZE 80,10    PIXEL OF oDlg Valid (iif(!oJust:nAt==4,(lValue:=.F.,lMinAtr:=.F.,.T.),(lValue:=.T.,lMinAtr:=.F.,.T.)),oHrAula:Refresh())
			@ 6,4    GET 	  oMemo VAR   cMemo MEMO SIZE 240,60               PIXEL OF oDlg VALID ! Empty(cMemo) .and. (iif(!oJust:nAt==4,(lValue:=.F.,lMinAtr:=.F.,.T.),(lValue:=.T.,lMinAtr:=.F.,.T.)),oHrAula:Refresh())
		else
			@ 75,4   COMBOBOX oJust VAR   cJust      ITEMS aJust SIZE 80,10    PIXEL OF oDlg
			@ 6,4    GET 	  oMemo VAR   cMemo MEMO SIZE 240,60               PIXEL OF oDlg VALID ! Empty(cMemo)
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Parâmetros responsáveis por definição de Hora e Atraso mínimos automaticos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
			if !Empty(cMV_Hor) .and. !Empty(nMV_Atr)
				cHorario := Transform(cMV_Hor,PesqPict("JBY","JBY_HRAULA"))    //Qtd de Horas
				cMinAtr  := Transform(cZeroInt,PesqPict("JBY","JBY_MINATR"))   //Mínimo de Atraso
			else
				cHorario := TRB->TRB_HRAULA
				cMinAtr  := Transform(cZeroInt,PesqPict("JBY","JBY_MINATR"))//TRB->TRB_MINATR
				cAtrReal := TRB->TRB_ATRREA
			endif
		endif
		
		if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
			@ 75 ,085  SAY STR0026 SIZE  050,07 OF oDlg PIXEL        //"Qtd. Hor.Aula"
			@ 75 ,120  GET oHrAula VAR cHorario SIZE 009,007 PIXEL OF oDlg  Picture PesqPict("JBY","JBY_HRAULA") When lValue
			@ 75 ,150  SAY STR0027 SIZE  050,07 OF oDlg PIXEL  //"Max. Atraso"
			@ 75 ,180  GET oMinAtr VAR cMinAtr SIZE 009,007 PIXEL OF oDlg   VALID ACIsHora(cMinAtr,.T.)  Picture PesqPict("JBY","JBY_MINATR") When lMinAtr
			@ 88 ,085  SAY STR0023 SIZE  050,07 OF oDlg PIXEL  //"Atraso Real"
			@ 88 ,120  GET oAtrReal VAR cAtrReal SIZE 009,007 PIXEL OF oDlg VALID ACIsHora(cAtrReal,.T.) .and. ACAvalAtr(cAtrReal,cMinAtr) Picture PesqPict("JBY","JBY_ATRREA") When lValue
		endif
		
		DEFINE SBUTTON oBt1 FROM 75,220 TYPE 1 ACTION if( ClickOk(nOpc, cMemo, cJust, cMinAtr, cHorario, oDlg, @lValue1, @lSair), oDlg:End(), nil) ENABLE OF oDlg PIXEL
		If ! Str(nOpc,1) $ "34"
			oMemo:Disable()
			oJust:Disable()
		EndIf
		
		if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
			if !TRB->TRB_TIPO $ "4"
				oHrAula:Picture := PesqPict("JBY","JBY_HRAULA")
				oHrAula:Disable()
				oMinAtr:Picture := PesqPict("JBY","JBY_MINATR")
				oMinAtr:Disable()
				oAtrReal:Picture := PesqPict("JBY","JBY_ATRREA")
				oAtrReal:Disable()
			else
				oMinAtr:Picture := PesqPict("JBY","JBY_MINATR")
				oMinAtr:Disable()
			endif
		endif
		
		ACTIVATE MSDIALOG oDlg Centered 	
		//Verifica se quantidade de minutos de Atraso indicado é maior do que a qtd existente no parametro
		if cAtrReal > cZeroInt
			cJust := "1"   //Falta Injustificada
		else
			cJust := Str(Ascan(aJust,cJust),1)
		endif
		
		if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
			if !cJust $ "4" //Atraso
				cHrAl    := iif( JBY->( FieldPos("JBY_HRAULA") ) > 0, Space(Tamsx3("JBY_HRAULA")[1]),"  ")
				cMinH 	 := iif( JBY->( FieldPos("JBY_HRAULA") ) > 0, Space(Tamsx3("JBY_MINATR")[1]),"     ")
				cAtrReal := iif( JBY->( FieldPos("JBY_HRAULA") ) > 0, Space(Tamsx3("JBY_ATRREA")[1]),"     ")
			else
				cHrAl 	 := cHorario
				cMinH 	 := cMinAtr
				cAtrR    := cAtrReal
			endif
		endif
	endif
EndIf

if !lValue1
	If Str(nOpc,1) $ "34"
		DbSelectArea("TRB")
		nRecnoTRB := Recno()
		RecLock("TRB", .F.)
		
		If !lBotao
			TRB->TRB_OK := Iif(lMarca .and. lClick, cMarca, "  ")
		Endif
		
		if !lSair
			if lMarca
				TRB->TRB_TIPO   := cJust
			else
				TRB->TRB_TIPO   := " "
				MSMM(TRB->TRB_MEMO1,,,,2)
			endif
		else
			TRB->TRB_TIPO   := " "
			MSMM(TRB->TRB_MEMO1,,,,2)
		endif
		
		if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
			TRB->TRB_HRAULA := cHrAl
			TRB->TRB_MINATR := cMinH
			TRB->TRB_ATRREA := cAtrR
		endif
		
		If ! Empty(cMemo)
			If Empty(TRB->TRB_MEMO1)
				MSMM(,80,,cMemo,1,,,"TRB","TRB_MEMO1")
			Else
				MSMM(TRB->TRB_MEMO1,80,,cMemo,1,,,"TRB","TRB_MEMO1")
			EndIf
		Elseif ! Empty(TRB->TRB_MEMO1)
			MSMM(TRB->TRB_MEMO1,,,,2)
		EndIf
		MsUnlock()
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ClickOk   ³ Autor ³Rafael Rodrigues      ³ Data ³ 04/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia a confirmacao da tela de justificativa.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ClickOk( nOpc, cMemo, cJust, cMinAtr, cHrAula, oDlg, lValue1,lSair)  
              
Local lVal := .T.

if MsgYesNo(STR0032+cJust+STR0033) //"Confirma a inclusão do Tipo de Falta "###" para o Professor em questão ?"
	cJust := Str(Ascan({STR0009,STR0010,STR0015,STR0024,STR0025},cJust),1) //"Atraso"###"Devolução Faltas"
	lSair:= .F.
else
    lVal := .F.
endif 
if lVal
	lClick := !Str(nOpc,1)$"34" .or. cJust != "1" .or. !Empty(Alltrim(cMemo))
else
	lClick := .F.
	lValue1:= .T.  
	oDlg:End()
endif

Return lClick

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A400Grava      ³ Autor ³Priscila A. Prado³ Data ³ 21/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava os dados da tela de Professores x Faltas.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A400Grava(ExpC1,ExpN1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±³          ³ ExpN1 : Opcao selecionada pelo usuario na ACmBrowse        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A400Grava(cMarca, nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o aluno provisorio esta sendo matriculado.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGoTop()

If nOpc == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava a alteracao ou inclusao da disciplina da grade curricular.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If ! Eof()
		RecLock("JBW",.T.)
		JBW->JBW_FILIAL 	:= xFilial("JBW")
		JBW->JBW_MATPRF 	:= M->JBW_MATPRF
		JBW->JBW_DATA   	:= M->JBW_DATA	
		MsUnLock()
	Else
		MsgInfo(STR0014)
	EndIf
	
	While !EOF()
		If !Empty(TRB->TRB_OK)
			RecLock("JBY",.T.)
			JBY->JBY_FILIAL := xFilial("JBY")
			JBY->JBY_MATPRF := M->JBW_MATPRF
			JBY->JBY_DATA   := M->JBW_DATA
			JBY->JBY_DIASEM := Str(Dow(M->JBW_DATA),1)
			JBY->JBY_CODHOR := TRB->TRB_CODHOR
			JBY->JBY_HORA1  := TRB->TRB_HORA1
			JBY->JBY_HORA2  := TRB->TRB_HORA2
			JBY->JBY_TIPO   := TRB->TRB_TIPO 			
			JBY->JBY_MEMO1  := TRB->TRB_MEMO1  
			if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
				JBY->JBY_HRAULA := TRB->TRB_HRAULA
				JBY->JBY_MINATR := TRB->TRB_MINATR   
				JBY->JBY_ATRREA := TRB->TRB_ATRREA
			endif
			MsUnLock()
		Endif
		DbSelectArea("TRB")
		DbSkip()
	Enddo
ElseIF nOpc == 4	
	
	While !EOF()
		If Empty(TRB->TRB_OK)
			DbSelectArea("JBY")  
			DbSetorder(1)
		   	If DbSeek(xFilial("JBY") + M->JBW_MATPRF + DTOS(M->JBW_DATA) + Str(nDiaSem,1) + TRB->TRB_CODHOR + TRB->TRB_HORA1 + TRB->TRB_HORA2	)
				RecLock("JBY",.F.)
				DbDelete()
				MsUnLock()
			EnDif 
		Endif				
		
		If !Empty(TRB->TRB_OK)
			DbSelectArea("JBY")
			DbSetorder(1)
			If ! DbSeek(xFilial("JBY") + M->JBW_MATPRF + DTOS(M->JBW_DATA) + Str(nDiaSem,1) + TRB->TRB_CODHOR + TRB->TRB_HORA1 + TRB->TRB_HORA2)
				RecLock("JBY",.T.)
				JBY->JBY_FILIAL := xFilial("JBY")
				JBY->JBY_MATPRF := M->JBW_MATPRF
				JBY->JBY_DATA   := M->JBW_DATA
				JBY->JBY_DIASEM := Str(Dow(M->JBW_DATA),1)
				JBY->JBY_CODHOR := TRB->TRB_CODHOR
				JBY->JBY_HORA1  := TRB->TRB_HORA1
				JBY->JBY_HORA2  := TRB->TRB_HORA2
				if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
					JBY->JBY_HRAULA := TRB->TRB_HRAULA
					JBY->JBY_MINATR := TRB->TRB_MINATR
					JBY->JBY_ATRREA := TRB->TRB_ATRREA
				endif
			Else
				RecLock("JBY",.F.)
			Endif
			JBY->JBY_TIPO   := TRB->TRB_TIPO
			JBY->JBY_MEMO1  := TRB->TRB_MEMO1   
			if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0
				JBY->JBY_HRAULA := TRB->TRB_HRAULA
				JBY->JBY_MINATR := TRB->TRB_MINATR
				JBY->JBY_ATRREA := TRB->TRB_ATRREA
			endif
			MsUnLock()
		Endif
		
		DbSelectArea("TRB")
		DbSkip()
	Enddo
	
EndIf
If nOpc == 5
	JBY->(dbSetOrder(1))
	TRB->(DbGoTop())
	While !TRB->(EOF())
		If JBY->(DbSeek(xFilial("JBY") + M->JBW_MATPRF + DTOS(M->JBW_DATA) + Str(nDiaSem,1) + TRB->TRB_CODHOR + TRB->TRB_HORA1 + TRB->TRB_HORA2))
			JBY->(RecLock("JBY",.F.))
			JBY->(DbDelete())
			JBY->(MsUnLock())
		EnDif
		TRB->(DbSkip())
	Enddo
	JBW->(dbSetOrder(1))
	If JBW->(DbSeek(xFilial("JBW") + M->JBW_MATPRF + DTOS(M->JBW_DATA)))
		JBW->(RecLock("JBW",.F.))
		JBW->(DbDelete())
		JBW->(MsUnLock())
	EnDif
Endif

dbSelectArea("TRB")

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcDataCurso ³ Autor ³ Marcos Cesar       ³ Data ³ 14/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao verifica se a data informada como parametro es-³±±
±±³          ³ ta dentro do periodo inicial e final do curso.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AcDataCurso(ExpC1,ExpC2,ExpC3,ExpD1)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC2 : Periodo Letivo do Curso Vigente                    ³±±
±±³          ³ ExpC3 : Habilitacao do Curso Vigente                       ³±±
±±³          ³ ExpD1 : Data                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AcDataCurso                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcDataCurso(cCursoVig, cPerLet, cHabilitacao, dData)

Local aAreaAnt := GetArea()
Local lRet     := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JAR (Curso Vigente x Período Letivo). ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAR")
dbSetOrder(1)
dbSeek(xFilial("JAR") + cCursoVig + cPerLet + cHabilitacao)

lRet := Iif(dData >= JAR->JAR_DATA1 .And. dData <= JAR->JAR_DATA2, .T., .F.)

RestArea(aAreaAnt)

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A400VerHor º Autor ³ Gustavo Henrique   º Data ³  07/08/03 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera arquivo de trabalho com os horarios dos professores.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPN1 - Numero do professor da disciplina (2 a 8)          º±±
±±º          ³ EXPN2 - Dia da semana                                      º±±
±±º          ³ EXPC3 - Matricula do Professor                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Apontamento Faltas Professor          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A400VerHor( nProf, nDiaSem, cProfes )

local aProf  := { { || JBL->JBL_MATPRF }, { || JBL->JBL_MATPR2 },;
				  { || JBL->JBL_MATPR3 }, { || JBL->JBL_MATPR4 },;
				  { || JBL->JBL_MATPR5 }, { || JBL->JBL_MATPR6 },;
				  { || JBL->JBL_MATPR7 }, { || JBL->JBL_MATPR8 } } 

local lRet   := .F.

dbSelectArea("JBL") // Itens Grade de Aulas
dbSetOrder(iif(nProf == 1, nProf+1, iif( nProf < 4, nProf+3, nProf+6 ) ) )	// Ordem: JBL_FILIAL+JBL_MATPR*+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
	
if MsSeek( xFilial("JBL") + cProfes + Str(nDiaSem,1) )
	while !JBL->(Eof()) .And. ( JBL->JBL_FILIAL+ Eval(aProf[nProf])+JBL->JBL_DIASEM == xFilial("JBL")+cProfes+Str(nDiaSem,1) )
		if ACDiaValido(M->JBW_DATA,JBL->JBL_CODCUR,JBL->JBL_PERLET,JBL->JBL_HABILI) .And. AcDataCurso(JBL->JBL_CODCUR, JBL->JBL_PERLET, JBL->JBL_HABILI, M->JBW_DATA) .And. JBL->JBL_REMUNE == "1"
			If Posicione("JAH",1,xFilial("JAH")+JBL->JBL_CODCUR,"JAH_TIPO") <> "004" // EAD
			dbSelectArea( "TRB" )
			RecLock( "TRB",.T. )
			TRB->TRB_CODHOR	 := JBL->JBL_CODHOR
			TRB->TRB_HORA1	 := JBL->JBL_HORA1
			TRB->TRB_HORA2	 := JBL->JBL_HORA2  
			TRB->TRB_CURSO   := JBL->JBL_CODCUR 
			TRB->TRB_DCURSO  := Posicione("JAH",1,xFilial("JAH")+JBL->JBL_CODCUR,"JAH_DESC") 
			TRB->TRB_PERLET  := JBL->JBL_PERLET
			TRB->TRB_TURMA   := JBL->JBL_TURMA  
			TRB->TRB_HABILI  := JBL->JBL_HABILI
			TRB->TRB_DHABIL  := Posicione("JDK",1,xFilial("JDK")+JBL->JBL_HABILI,"JDK_DESC") 			
			TRB->TRB_DISCIP  := JBL->JBL_CODDIS 
			TRB->TRB_DDISCI  := Posicione("JAE",1,xFilial("JAE")+JBL->JBL_CODDIS,"JAE_DESC") 
			TRB->TRB_UNID	 := JBL->JBL_CODLOC
			TRB->TRB_UNIDAD	 := Posicione("JA3",1,xFilial("JA3")+JBL->JBL_CODLOC,"JA3_DESLOC") 		
			if JBY->( FieldPos("JBY_HRAULA") ) > 0 .and. JBY->( FieldPos("JBY_MINATR") ) > 0		
		    	TRB->TRB_MINATR	 := Posicione("JBY",1,xFilial("JBY")+cProfes+DTOS(M->JBW_DATA)+Str(nDiaSem,1)+JBL->JBL_CODHOR+JBL->JBL_HORA1+JBL->JBL_HORA2,"JBY_MINATR")	
				TRB->TRB_HRAULA	 := Posicione("JBY",1,xFilial("JBY")+cProfes+DTOS(M->JBW_DATA)+Str(nDiaSem,1)+JBL->JBL_CODHOR+JBL->JBL_HORA1+JBL->JBL_HORA2,"JBY_HRAULA")                                                            
				TRB->TRB_ATRREA	 := Posicione("JBY",1,xFilial("JBY")+cProfes+DTOS(M->JBW_DATA)+Str(nDiaSem,1)+JBL->JBL_CODHOR+JBL->JBL_HORA1+JBL->JBL_HORA2,"JBY_ATRREA")                                                            
			endif
			MsUnlock()
			lRet := .T.
		endIf	
		endIf
		JBL->( DbSkip() )
	enddo
endif

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³WILKER VALLADARES   º Data ³ 05/OUT/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza ajustes necessarios no dicionario de dados.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGA - Gestão Educacional                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX()
Local cUniqJBY := ""

// Verifica e atualiza se necessario os indices JBY_UNQ
SX2->( dbSetOrder(1) )
if SX2->( dbSeek("JBY") ) .AND. SX2->X2_UNICO <> 'JBY_FILIAL+JBY_MATPRF+JBY_DATA+JBY_DIASEM+JBY_CODHOR+JBY_HORA1+JBY_HORA2+JBY_MEMO1+JBY_TIPO'    
	Reclock("SX2",.F.)
	SX2->X2_UNICO := 'JBY_FILIAL+JBY_MATPRF+JBY_DATA+JBY_DIASEM+JBY_CODHOR+JBY_HORA1+JBY_HORA2+JBY_MEMO1+JBY_TIPO'
	SX2->( MSUnlock() )
	cUniqJBY := Alltrim(SX2->X2_UNICO)
endif

// Verifica e atualiza se necessario os indices JBY_UNQ
if Select( "JBY" ) > 0
	JBY->( dbCloseArea() )
endif

Return        



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAvalAtr ºAutor  ³Gestao Educacional  º Data ³  27/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se Quantidade de Atraso informado é maior do que   º±±
±±º          ³o indicado no Parametro MV_ACFATR                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAvalAtr(cAtrReal,cMinAtr)

Local lRet 		:= .T.
Local cZeroInt  := ""

if cAtrReal > cMinAtr
	MsgAlert(STR0028+cZeroInt+STR0029+cMinAtr+STR0030)	 //"O limite de atraso estipulado é de "###", o definido no campo Máximo de Atraso foi de "###", neste caso, como o valor digitado é superior ao do parametro, será considerado como Falta Injustificada ! "
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica quantidades de Zeros a Esquerda que devem ser inclusos no campo Atraso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cZeroInt := StrZero(GetMv("MV_ACHAULA"),4)
cZeroInt := Substr(cZeroInt,1,2)+":"+Substr(cZeroInt,3,2)

/*if cAtrReal >= cZeroInt
	MsgStop("Quantidade de Atraso indicada é superior ou igual a quantidade de minutos/Horas cadastrados para a Hora Aula, que neste caso é de "+cZeroInt+"min ! Favor retorne e digite novamente !")
	lRet := .F.
endif
*/
Return lRet    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC400DiS  ºAutor  ³Denis D. Almeida    º Data ³  14/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorno do Dia da Semana Startado no campo Virtual          º±±
±±º          ³JBY_DData                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC400DiS(cDiaSem)

Local cDiaSemana := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna o dia da semana cadastrado no momento das faltas serem³
//³lancadas.                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case cDiaSem == "1" 
		cDiaSemana := STR0034 //"Domingo"
	Case cDiaSem == "2"
		cDiaSemana := STR0035 //"Segunda"
	Case cDiaSem == "3"          
		cDiaSemana := STR0036 //"Terça"
	Case cDiaSem == "4"          
		cDiaSemana := STR0037 //"Quarta"
	Case cDiaSem == "5"          
		cDiaSemana := STR0038 //"Quinta"
	Case cDiaSem == "6"          
		cDiaSemana := STR0039 //"Sexta"
	Case cDiaSem == "7"          
		cDiaSemana := STR0040 //"Sábado"
EndCase
	
Return cDiaSemana
                                                                   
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
Local   aRotina 	:= 	{ 	{ STR0001, "AxPesqui" , 0, 1},;	 		 //"Pesquisar"
							{ STR0002, "ACA400Man", 0, 2},;	 		 //"Visualizar"
							{ STR0003, "ACA400Man", 0, 3, 81},;	 //"Incluir"
							{ STR0004, "ACA400Man", 0, 4, 82},;	 //"Alterar"
							{ STR0005, "ACA400Man", 0, 5, 3}}	 	 //"Excluir" 


Return aRotina