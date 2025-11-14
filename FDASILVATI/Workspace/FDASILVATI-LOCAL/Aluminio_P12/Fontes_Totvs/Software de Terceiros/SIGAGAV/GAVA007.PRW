#INCLUDE "GAVA007.CH"
#INCLUDE "PROTHEUS.CH"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVA007  ³ Autor ³ Alexandre B. Silva    ³ Data ³18/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de Etapas de Pre-Faturas           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GAVA007()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVA007

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro 	:= STR0001  //"Atualização de Etapas de Pré-Faturas"
Private cTitulo 	:= STR0001 // "Atualização de Etapas de Pré-Faturas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T., SetMDIChild() )  // Define e utilização de janela padrão Microsiga

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! AmIIn(65)
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(,,,,"FTT",,,,,)

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007Man ³ Autor ³ Alexandre B. Silva    ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Manutencao no Cadastro de Etapas de Pre-Faturas             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007Inc()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA007                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA007Man(cAlias,nReg,nOpc)

Local nOpca			:= 0
Local nSaveSx8 		:= GetSx8Len()
Local aTemp			:= {}
Local nPosFTSSeq	:= {}
Local lCanDel		:= nOpc != 2 .and. nOpc != 5
Local bBloco 		:= { ||	FST->FST_FILIAL := xFilial("FST"), FST->FST_CODIGO := M->FTT_CODETA }

Local bWhile    := ""  //cWhile - bloco contendo a expressão a ser comparada com cSeekKey na condição  do While.
Local cSeek     := "" //cSeek - chave utilizada no posicionamento da area para preencher o acols;
Local aNoFields := {"FST_CODIGO"} //array contendo os campos que não estarão no aHeader;
Local nPosRec   := 0  //Armazena o indice da posicao do Rec
Local cCampo    := "" //Para evitar resenva da tabela em caso de inclusao do primeiro Registro.
Local cCodeta   := "" //Para uso com  o cria var
Local nLoopRec	:=0   // Variavel do laco for Next
// Definição das variáveis para GetDados
Private aCols
Private aHeader
Private aRecnos

// Definição das variáveis objetos de tela
Private oDlgFTT
Private oEncFTT
Private oGetFST

Private aTela := {}
Private aGets := {}

// Declara variáveis de Destinatário e Desdobramento, a serem utilizadas na alteração (tudook() e gravação das amarrações)
Private cDestin	:= "1"
Private cCodDes	:= Space(6)
Private cDesdobra	:= "1"

// Defaults necessários para consulta analítica via SXB
Default cAlias := "FTT"
Default nReg	:= FTT->(Recno())
Default nOpc	:= 2

If nOpc == 5 // Exclusão, verifica se já existem amarrações

	FSW->(DbOrderNickName("FSW_JOGOET"))
	If FSW->(DbSeek(xFilial("FSW")+FTT->FTT_CODETA)) .and. ;
		!MsgNoYes(STR0011)//"Atenção. O jogo de etapas possui amarração em uma ou mais entidades. Continua com a exclusão?"

			Return Nil

	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o conteúdo dos campos em variáveis para Enchoice FTT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( "FTT",(nOpc==3))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Implementacao da FillGetDados para uso com Walk Thru          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
bWhile := "FST->FST_FILIAL+FST->FST_CODIGO"
cSeek  := xFilial("FST")+FTT->FTT_CODETA

If nOpc == 3   

	cCodeta := criavar("FTT_CODETA")
	cSeek   := xFilial("FST")+cCodeta   

EndIf
 
FillGetDados(nOpc,"FST",1,cSeek,{ || &bWhile },{|| .T.},aNoFields,/*aYesFields*/, /*lOnlyYes*/, /*cQuery*/, ;
					/*bMontAcols*/, nOpc == 3/*lEmpty*/,/*aHeaderAux*/, /*aColsAux*/, /*bAfterCols*/, /*bBeforeCols*/,;
					/*bAfterHeader*/, /*cAliasQry*/)
			

cCampo := aCols[1][1]                 
aRecnos := {}

If !Empty(cCampo) 
 
//Acrescenta a aRecnos o número do registro
	for nLoopRec := 1 to len(acols)
	            
	  nPosRec := GdFieldPos("FST_REC_WT",aHeader)
	  aadd(aRecnos,{acols[nLoopRec][nPosRec]})    
	
	next nLoopRec
	
EndIf	

If nOpc == 3

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializacao da sequencia de etapa na inclusao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosFTSSeq := aScan(aHeader, {|_x| AllTrim(_x[2])=="FST_SEQETA" } )
	
	If nPosFTSSeq > 0
		aCols[1][nPosFTSSeq] := "01"
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura dos Objetos                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFTT TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL

If SetMdiChild() //Tema MDIP10 montar a tela com os valores 13,1,120,250 	
	oEncFTT := Msmget():New( "FTT" , nReg, nOpc,,,,,{13,1,120,250},,,,, oDlgFTT )
Else	
	oEncFTT := Msmget():New( "FTT" , nReg, nOpc,,,,,,,,,, oDlgFTT )
EndIf	
	
	oGetFST := MsGetDados():New( 1, 1, 1, 316, nOpc, "gva007LOK(oGetFST)","GVA007TOK()" ,"+FST_SEQETA", lCanDel,,,,;
									 99,"GVA007FOK(oGetFST)","gva007SDEL( oGetFST )",,"gva007LDEL( oGetFST )",oDlgFTT)

AlignObject( oDlgFTT, { oEncFTT:oBox, oGetFST:oBrowse }, 1, 2, {60,150} )
                                                                            
oDlgFTT:lMaximized := .T.

ACTIVATE MSDIALOG oDlgFTT ON INIT EnchoiceBar( oDlgFTT, { || nOpcA := 1, BMKOrdCols(oGetFST,aHeader,aCols), If( oGetFST:TudoOk().and.Obrigatorio(aGets,aTela), oDlgFTT:End(), nOpcA := 0 ) },	;
					   									{ || oDlgFTT:End() } ) CENTERED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirmou a Gravação                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc != 2 .and. nOpca == 1 // Não faz gravação para visualização

	Begin Transaction

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava tabelas                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If nOpc == 5 // Exclusão
		
			GVA007XEta(FTT->FTT_CODETA)
			GAVGACOLS(aCols, aHeader, aRecnos, "FST",,, nOpc)
			GavGrvEnc( "FTT", nOpc )
		
		ElseIf nOpc == 3 // Inclusão

			GavGrvEnc( "FTT", nOpc )
			GAVGACOLS(aCols, aHeader, aRecnos, "FST",bBloco,,, nOpc)
			
		ElseIf nOpc == 4 // Alteração
		
			GavGrvEnc( "FTT", nOpc ) // Grava FTT

			FSW->(DbOrderNickName("FSW_JOGOET")) // Seleciona indice por jogo de etapas	
	
			If !FSW->(DbSeek(xFilial("FSW")+FTT->FTT_CODETA)) // Se não existe amarração para o jogo, faz a gravação normal
			
				GAVGACOLS(aCols, aHeader, aRecnos, "FST",bBloco,,, nOpc)
				
			Else // Existem amarrações, vai alterar
	
				GVA007Alt(aCols,aHeader)
				
			EndIf
			
		EndIf
		
		While GetSX8Len() > nSaveSx8

			ConfirmSX8()

		EndDo	

	End Transaction

Else

	While GetSX8Len() > nSaveSx8
		RollBackSx8()
	EndDo
	
EndIf	

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007FOk ³ Autor ³ Alexandre B. Silva    ³ Data ³ 19/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da digitação de campos do acols                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007FOk(oObjGet)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA007FOk(oGet)

Local lRet := .T.

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007LOk ³ Autor ³ Alexandre B. Silva    ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da digitação da linha do acols                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007LOk(oObjGet)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA007LOk(oObjGet)

Local lRet := .T.

BMKOrdCols(oObjGet,aHeader,aCols) // Faz a ordenação dos campos do aCols
	
Return lRet
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007TOk ³ Autor ³ Alexandre B. Silva    ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao de todas as linhas do acols                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007TOk(void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA007TOk(nOpc)

Local lRet 		:= .T.
Local nQtdDel	:= 0
Local nPosID	:= GDFieldPos("FST_MSIDEN",aHeader)

// Objetos de diálogo para dados adicionais, quando houver linhas incluídas
Local oDlgAdic
Local oDestin
Local oCodDes
Local oNomDes
Local oDesdobra
Local oBtnOK
Local aComboBx1	 := {STR0012,STR0013}//"Grupo"##"Usuário"
Local aComboBx2	 := {STR0014,STR0015,STR0016}//"Não"##"Por Assunto"##"Por Contrato"
Local cNomDes	 := ""
Local cCbxDest	 := ""
Local cCbxDesd	 := ""
Local nOpcx		 := 0
Local bAtuNomDes := { || cNomDes := GavRetUsu(cCodDes,cDestin=="2"),;
									oNomDes:Refresh(),;
									.T. }
Local nLoop			:= 0

aEval(aCols, { | _Col | If(aTail(_Col),nQtdDel++,Nil) } )

If nQtdDel == Len(aCols)

	MsgStop(STR0010) // "É necessário informar ao menos um código de etapa."
	lRet := .F.
	
ElseIf ALTERA .and. aScan(aCols,{ | _x | Empty(_x[nPosID]) .and. !aTail(_x) } ) > 0 // Há elementos novos (incluídos)

	DEFINE MSDIALOG oDlgAdic TITLE STR0017 FROM C(237),C(224) TO C(527),C(501) of oMainWnd PIXEL //"Dados Adicionais"
	
	// Cria as Groups do Sistema
	@ C(000),C(009) TO C(032),C(132) LABEL "" PIXEL OF oDlgAdic
	@ C(039),C(002) TO C(118),C(136) LABEL "" PIXEL OF oDlgAdic
	
	// Cria Componentes Padroes do Sistema
	@ C(006),C(012) Say STR0018; //"Informe os dados adicionais a serem gravados nos controles de etapas incluídos nas entidades do sistema."
							 Size C(117),C(023) COLOR CLR_BLACK PIXEL OF oDlgAdic
	@ C(040),C(010) Say STR0019 Size C(030),C(008) COLOR CLR_BLACK PIXEL OF oDlgAdic //"Destinatário"
	@ C(040),C(079) Say STR0020 Size C(018),C(008) COLOR CLR_BLACK PIXEL OF oDlgAdic //"Código"
	@ C(050),C(010) MsComboBox oDestin Var cCbxDest Items aComboBx1 Size C(059),C(010) PIXEL OF oDlgAdic
	@ C(050),C(078) MsGet oCodDes Var cCodDes F3 "GAVGOU" VALID Eval(bAtuNomDes) ;
							Size C(051),C(009) COLOR CLR_BLACK PIXEL OF oDlgAdic
	@ C(064),C(010) Say STR0021 Size C(016),C(008) COLOR CLR_BLACK PIXEL OF oDlgAdic //"Nome"
	@ C(073),C(010) MsGet oNomDes Var cNomDes Size C(118),C(009) COLOR CLR_BLACK WHEN .F. PIXEL OF oDlgAdic
	@ C(089),C(011) Say STR0022 Size C(042),C(008) COLOR CLR_BLACK PIXEL OF oDlgAdic // "Desdobramento?"
	@ C(099),C(011) MsComboBox oDesdobra Var cCbxDesd Items aComboBx2 Size C(072),C(010) PIXEL OF oDlgAdic
	
	DEFINE SBUTTON FROM C(127),C(030) TYPE 1 ENABLE ACTION If(.T. .or. ValidAdic(),oDlgAdic:End(),Nil) OF oDlgAdic 
	DEFINE SBUTTON FROM C(127),C(080) TYPE 2 ENABLE ACTION (lRet := .F.,oDlgAdic:End()) OF oDlgAdic 
							
	oDestin:bChange	:= { || cDestin := AllTrim(Str(oDestin:nAt)) }
	oDesdobra:bChange	:= { || cDesdobra := AllTrim(Str(oDesdobra:nAt)) }
	
	ACTIVATE MSDIALOG oDlgAdic CENTERED
	
EndIf

If lRet

	For nLoop := 1 to Len(aCols)
	
		oGetFST:oBrowse:nAt := nLoop
		If !(lRet := oGetFST:LinhaOk())
		
			oGetFST:oBrowse:SetFocus()
			Exit
			
		EndIf
		
	Next nLoop

EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007SDEL³ Autor ³ Alexandre B. Silva    ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Deleção de várias linhas do acols de uma só vez             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007SDEL(oObjGet) - Objeto da da Getdados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA007SDEL( oObjGet )

Local lRet := .T.

aEval( aCols, { |x| x[ len(aHeader) + 1 ] := !x[ len(aHeader) + 1] } )
oObjGet:Refresh()

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007LDEL³ Autor ³ Alexandre B. Silva    ³ Data ³ 18/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação da deleção da linha do acosl                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007LDEL(oObjGet) - Objeto da da Getdados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function gva007LDEL( oObjGet )

Local lRet := .T.        

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007Alt ³ Autor ³ Alexandre B. Silva    ³ Data ³ 12/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava alterações em cascata nas etapas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007Alt()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA007                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA007Alt(aCols,aHeader)

Local nLoop			:= 0
Local nLenCols		:= Len(aCols)
Local aArea			:= GetArea()
Local nPosID		:= GDFieldPos("FST_MSIDEN",aHeader)
Local nPosSeq		:= GDFieldPos("FST_SEQETA",aHeader)
Local nPosEspEta	:= GDFieldPos("FST_CODETA",aHeader)
Local nPosPrazo		:= GdFieldPos("FST_PRAZO",aHeader)
Local aRecFSW		:= {}
Local aAreaAux		:= {}

FST->(DbOrderNickName("FST_MSIDEN"))
FSW->(DbOrderNickName("FSW_IDPAI"))

For nLoop := 1 To nLenCols

	If !Empty(aCols[nLoop][nPosID]) // Etapa gravada anteriormente
	
		FST->(DbSeek(xFilial("FST")+aCols[nLoop][nPosID]))

		// Guarda recnos das amarracoes para alteracao ou exclusao
		aRecFSW := {}
		FSW->(DbSeek(xFilial("FSW")+FST->FST_MSIDEN))
		FSW->(DbEval( { || aAdd(aRecFSW,FSW->(Recno())) }, Nil,;
							{ || FSW->FSW_FILIAL + FSW->FSW_IDPAI == xFilial("FSW") + FST->FST_MSIDEN }, ;
							Nil, Nil, .T. ))

		If aTail(aCols[nLoop]) // Etapa deletada
		               
			// Exclui todas as amarracoes filhas
			aEval(aRecFSW, { | _nRec | ;
									FSW->(DbGoTo(_nRec)),;
									FSW->(RecLock("FSW",.F.)),;
									FSW->(DbDelete()),;
									FSW->(MsUnlock()) } )
			
			FSW->(FkCommit())
	
   		// Exclui a etapa de pre-fatura
			FST->(RecLock("FST",.F.))
			FST->(DbDelete())
			FST->(MsUnlock())
			FST->(FkCommit())
			
		Else // Etapa alterada
		
			FST->(RecLock("FST",.F.))
					
			aEval(aHeader, { | _aH, _nInd | If(_aH[2] != "FST_MSIDEN",;
									FST->(FieldPut(FieldPos(_aH[2]),aCols[nLoop][_nInd])),Nil) } )
									
			FST->(MsUnlock())
			FST->(FkCommit())
			
			// Faz as alteracoes possiveis
			aEval(aRecFSW, { | _nRec | ;
									FSW->(DbGoTo(_nRec)),;
									FSW->(RecLock("FSW",.F.)),;
									FSW->FSW_SEQETA := FST->FST_SEQETA,;
									FSW->FSW_CODETA := FST->FST_CODETA,;
									FSW->FSW_PRAZO  := FST->FST_PRAZO,;
									FSW->(MsUnlock()) } )
			
			FSW->(FkCommit())
			
		EndIf

	ElseIf !aTail(aCols[nLoop]) // Nova etapa incluida e não está deletada
	
		// Atualiza itens do jogo de etapas
		FST->(RecLock("FST",.T.))
		FST->FST_FILIAL := xFilial("FST")
		FST->FST_CODIGO := FTT->FTT_CODETA
				
		aEval(aHeader, { | _aH, _nInd | If(_aH[2] != "FST_MSIDEN",;
								FST->(FieldPut(FieldPos(_aH[2]),aCols[nLoop][_nInd])),Nil) } )
								
		FST->(MsUnlock())
		FST->(FkCommit())

		aAreaAux := GetArea()

		// Query para trazer o tipo e o codigo da entidade, para criacao de novos itens nas amarracoes
		cQuery := "SELECT '1' ENTIDA, FTH.FTH_CODIGO CODENT "
		cQuery += "  FROM " + RetSqlName("FTH") + " FTH "
		cQuery += " WHERE FTH.FTH_FILIAL = '" + xFilial("FTH") + "' "
		cQuery += "   AND FTH.FTH_CODETA = '" + FST->FST_CODIGO + "' "
		cQuery += "   AND FTH.D_E_L_E_T_ = ' ' "
		cQuery += " UNION "
		cQuery += "SELECT '2' ENTIDA, FSC.FSC_CODIGO CODENT "
		cQuery += "  FROM " + RetSqlName("FSC") + " FSC "
		cQuery += " WHERE FSC.FSC_FILIAL = '" + xFilial("FSC") + "' "
		cQuery += "   AND FSC.FSC_CODETA = '" + FST->FST_CODIGO + "' "
		cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
		cQuery += " UNION "
		cQuery += "SELECT '3' ENTIDA, FT7.FT7_CODIGO CODENT "
		cQuery += "  FROM " + RetSqlName("FT7") + " FT7 "
		cQuery += " WHERE FT7.FT7_FILIAL = '" + xFilial("FT7") + "' "
		cQuery += "   AND FT7.FT7_CODETA = '" + FST->FST_CODIGO + "' "
		cQuery += "   AND FT7.D_E_L_E_T_ = ' ' "
		cQuery += " UNION "
		cQuery += "SELECT '4' ENTIDA, FSB.FSB_CODIGO CODENT "
		cQuery += "  FROM " + RetSqlName("FSB") + " FSB "
		cQuery += " WHERE FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
		cQuery += "   AND FSB.FSB_CODETA = '" + FST->FST_CODIGO + "' "
		cQuery += "   AND FSB.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY 1, 2 "
		
		cQuery := ChangeQuery(cQuery)

		If Select("TMPETA") > 0
		
			TMPETA->(DbCloseArea())
			
		EndIf
		
		DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TMPETA",.F.,.T.)
		
		TMPETA->(DbGoTop())
		
		While !TMPETA->(Eof())
		
			// Cria novas amarracoes
			FSW->(RecLock("FSW",.T.))
			
			FSW->FSW_FILIAL	:= xFilial("FSW")
			FSW->FSW_ENTIDA	:= TMPETA->ENTIDA
			FSW->FSW_CODENT	:= TMPETA->CODENT
			FSW->FSW_JOGOET	:= FST->FST_CODIGO
			FSW->FSW_SEQETA	:= FST->FST_SEQETA
			FSW->FSW_CODETA	:= FST->FST_CODETA
			FSW->FSW_PRAZO	:= FST->FST_PRAZO
			FSW->FSW_DESTIN	:= cDestin
			FSW->FSW_CODDES	:= cCodDes
			FSW->FSW_DESDOB	:= cDesdobra
			FSW->FSW_IDPAI	:= FST->FST_MSIDEN
			
			FSW->(MsUnlock())

			TMPETA->(DbSkip())
			
		EndDo
		
		FSW->(FkCommit())
		
		TMPETA->(DbCloseArea())
		
		RestArea(aAreaAux)

	EndIf
	
Next nLoop
	
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007XEta³ Autor ³ Alexandre B. Silva    ³ Data ³ 14/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exclui amarracoes de etapas em cascata                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007XEta(cCodJogo)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA007                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA007XEta(cCodJogo)

Local cQuery	:= ""
Local aRecsFSW	:= {}
Local aArea		:= GetArea()

FSW->(DbOrderNickName("FSW_JOGOET"))
FSW->(DbSeek(xFilial("FSW")+cCodJogo))

// Armazena os recnos de todas as amarracoes para exclusao
FSW->(DbEval( { || aAdd(aRecsFSW,FSW->(Recno())) }, Nil, ;
					{ || FSW->FSW_FILIAL + FSW->FSW_JOGOET == xFilial("FSW")+cCodJogo }, ;
					Nil, Nil, .T. ) )
					
// Exclui as amarracoes do jogo de etapas
aEval(aRecsFSW, { | _nRec | ;
						FSW->(DbGoTo(_nRec)),;
						FSW->(RecLock("FSW",.F.)),;
						FSW->(DbDelete()),;
						FSW->(MsUnlock()) } )
						
FSW->(FkCommit())

// Query para retornar os alias e recnos de entidades onde exista amarracao com este jogo de etapas

cQuery := "SELECT 'FTH' ALIAS, FTH.R_E_C_N_O_ NUMREC "
cQuery += "  FROM " + RetSqlName("FTH") + " FTH "
cQuery += " WHERE FTH.FTH_FILIAL = '" + xFilial("FTH") + "' "
cQuery += "   AND FTH.FTH_CODETA = '" + cCodJogo + "' "
cQuery += "   AND FTH.D_E_L_E_T_ = ' ' "
cQuery += " UNION "
cQuery += "SELECT 'FSC' ALIAS, FSC.R_E_C_N_O_ NUMREC "
cQuery += "  FROM " + RetSqlName("FSC") + " FSC "
cQuery += " WHERE FSC.FSC_FILIAL = '" + xFilial("FSC") + "' "
cQuery += "   AND FSC.FSC_CODETA = '" + cCodJogo + "' "
cQuery += "   AND FSC.D_E_L_E_T_ = ' ' "
cQuery += " UNION "
cQuery += "SELECT 'FT7' ALIAS, FT7.R_E_C_N_O_ NUMREC "
cQuery += "  FROM " + RetSqlName("FT7") + " FT7 "
cQuery += " WHERE FT7.FT7_FILIAL = '" + xFilial("FT7") + "' "
cQuery += "   AND FT7.FT7_CODETA = '" + cCodJogo + "' "
cQuery += "   AND FT7.D_E_L_E_T_ = ' ' "
cQuery += " UNION "
cQuery += "SELECT 'FSB' ALIAS, FSB.R_E_C_N_O_ NUMREC "
cQuery += "  FROM " + RetSqlName("FSB") + " FSB "
cQuery += " WHERE FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
cQuery += "   AND FSB.FSB_CODETA = '" + cCodJogo + "' "
cQuery += "   AND FSB.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY 1, 2 "

cQuery := ChangeQuery(cQuery)

If Select("TMPETA") > 0

	TMPETA->(DbCloseArea())
	
EndIf

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TMPETA",.F.,.T.)

TMPETA->(DbGoTop())

While !TMPETA->(Eof())

	// Limpa o campo de etapas da entidade
	(TMPETA->ALIAS)->(DbGoTo(TMPETA->NUMREC))
	(TMPETA->ALIAS)->(RecLock(TMPETA->ALIAS,.F.))
	(TMPETA->ALIAS)->&(TMPETA->ALIAS+"_CODETA") := ""
	(TMPETA->ALIAS)->(MsUnlock())
	
	TMPETA->(DbSkip())
	
EndDo

// Faz um flush das transacoes para fins de integridade referencial

FTH->(FkCommit())
FSC->(FkCommit())
FT7->(FkCommit())
FSB->(FkCommit())

TMPETA->(DbCloseArea())

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA007APrz³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida alteração do prazo máximo da etapa                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA007Aprz()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Chamado pelo When  do SX3 (FST_PRAZO)                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA007APrz

Local lRet 	  := .F.              
Local cCodEta := GdFieldGet("FST_CODETA",n)

// Verifica se o retorno da gdfieldget é válido

If ValType(cCodEta) != "C"
	cCodEta := " "
EndIf

// Verifica no cadastro de espécies de etapas se é permitido alterar o prazo
FSS->(DbOrderNickName("FSS_CODIGO"))
If FSS->(DbSeek(xFilial("FSS")+cCodEta))
                                       
   lRet := FSS->FSS_ALTVCT == "1"
   
EndIf
   
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                               
	//³Tratamento para tema "Flat"³                                               
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                               
	If "MP8" $ oApp:cVersion                                                      
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
			nTam *= 0.90                                                            
		EndIf                                                                      
	EndIf                                                                         
Return Int(nTam)                                                                


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Joeudo Santana		 º Data ³ 31/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para que seja possível                    º±±
±±º          ³ identificar o menu funcional                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVA007                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Static Function MenuDef()

Local aRotina := 	{ 	{ STR0002, "AxPesqui",   0,  1, 0  },;		// "Pesquisar"
							{ STR0003, "GVA007Man",  0,	 2, 0  },;		// "Visualizar"
							{ STR0004, "GVA007Man",  0,	 3, 0  },;		// "Incluir"
							{ STR0005, "GVA007Man",  0,	 4, 0  },;		// "Alterar"
							{ STR0006, "GVA007Man",  0,	 5, 0  } }		// "Excluir"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina := BmkInsOpc( "GVA007MNU", aRotina )

Return aRotina	
