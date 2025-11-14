#INCLUDE "GAVA031.ch"
#include "PROTHEUS.CH"

#define _EJUNCONTRA	"1" // Juncao de Contratos
#define _ECONTRATO	"2" // Contrato
#define _EJUNASSUN	"3" // Juncao de Assuntos
#define _EASSUNTO	"4" // Assunto

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GAVA031   ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de visualização de faturas                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVA031(cAlias,nReg,nOpc,cFilBrow)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {	{ "FTR_STATUS == '1'", "BR_VERDE" }, ;
					 	{ "FTR_STATUS == '2'", "BR_PRETO" }, ;
					 	{ "FTR_STATUS == '3'", "BR_AZUL" }, ;
					 	{ "FTR_STATUS == '4'", "BR_VERMELHO" } }

DEFAULT cAlias		:= ""
DEFAULT nReg		:= 0
DEFAULT nOpc		:= 0
DEFAULT cFilBrow	:= ""

// Private para filtro, quando chamado por outras rotinas
PRIVATE cFiltro := cFilBrow

If Empty(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transacao a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := 	MenuDef()
							
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho da tela de atualizacoes                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private cCadastro := STR0004 //"Visualização de Faturas"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! AmIIn(65)
		Return NIL
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada - Adiciona rotinas ao aRotina       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRotina := BmkInsOpc( "GD031Rot", aRotina )
	
	// Filtro externo
	If !Empty(cFiltro)
	
		PRIVATE aIndFTR := {}
		PRIVATE bFiltro := { || MsAguarde({ || FilBrowse("FTR",@aIndFTR,@cFiltro)},STR0056) } // "Aguarde. Filtrando Registros"

		Eval(bFiltro)
		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereça a função de browse                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse(,,,,"FTR",,,,,,aCores)
	
	If !Empty(cFiltro)
		
		EndFilBrw("FTR",aIndFTR)
		
	EndIf
	
Else

	GVA031Vis(cAlias,nReg,nOpc)
	
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Vis ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de visualização de faturas                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA031Vis(cAlias,nReg,nOpc)

Private oExplorer
Private bWhenVis := { || .T. }

// Privates que guardarao as posicoes de get e recno do SE1
Private nObjGetSE1 := 0
Private nObjRecSE1 := 0

// Privates que guardarao as posicoes de get e recno de contrato
Private nObjGetFSC := 0
Private nObjAclFSC := 0
Private nObjRecFSC := 0

// Privates que guardarao as posicoes de get e recno de assunto
Private nObjGetFSB := 0
Private nObjAclFSB := 0
Private nObjRecFSB := 0

// Privates que guardarao as posicoes de get e recno de apontamentos e retificacoes
Private nObjGetFSL := 0
Private nObjAclFSL := 0
Private nObjAcFS8H := 0
Private nObjGtFS8H := 0
Private nObjRcFS8H := 0
Private nObjGetFSI := 0
Private nObjAclFSI := 0
Private nObjAcFS8D := 0
Private nObjGtFS8D := 0
Private nObjRcFS8D := 0
Private nObjGetFSR := 0
Private nObjAclFSR := 0
Private nObjFldApo := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. )

Private aFolders := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! AmIIn(65)
	Return .F.
EndIf

If !Empty(cFiltro)
	EndFilBrw("FTR",aIndFTR)
	FTR->(DbGoTo(nReg))
EndIf

//Carrega variaveis de memoria da tabela de faturas
RegToMemory("FTR",.F.)

//Carrega variaveis de memoria "vazias" de pre-fatura, para atualizacao dinamica nas abas
FSP->(DbGoBottom())
FSP->(DbSkip())
RegToMemory("FSP")

oExplorer := MsExplorer():New(STR0004,,,,,,.T.,.F.,.T.)  //"Visualização de Faturas"

// Botões do Explorer
oExplorer:AddDefButton( "BMPSXB",STR0001, {|| GVA031Pesq(oExplorer) },,,,"Pesq")  //"Pesquisar"
oExplorer:AddDefButton( "VERNOTA",STR0002, {|| GVA031VIte(oExplorer) },,bWhenVis,,"Visual") //"Visualizar"
oExplorer:AddDefButton( "PMSSETATOP",STR0005, {|| GVA031Ord(oExplorer,1) },,,,STR0006) //"Ordem Crescente"###"Ordenar"
oExplorer:AddDefButton( "PMSSETABOT",STR0007, {|| GVA031Ord(oExplorer,2) },,,,STR0006)  //"Ordem Decrescente"###"Ordenar"
oExplorer:AddDefButton( "FILTRO",STR0008, {|| GVA031Filt(oExplorer) },,,,STR0009)  //"Cria Filtro"###"Filtrar"
oExplorer:AddDefButton( "FINAL", STR0010, {|| oExplorer:Deactivate() },,,, STR0011 )  //"Sair (Alt F4)"###"Sair"

MsAguarde({ || GVA031Fat(oExplorer) }, STR0012)  //"Aguarde. Carregando dados da Fatura."

MsAguarde({ || GVA031PFa(oExplorer) } , STR0013) //"Aguarde. Carregando dados de Pré-Faturas."

oExplorer:EndTree()
                                                                                                           
// Utiliza o bValid da Tree para verificar e carregar troca de telas
oExplorer:oTree:bValid := { |cPromAtu,cCargAtu,cPromFut,cCargFut| GVA031MPFa(oExplorer,cCargAtu,cCargFut),.T. }

oExplorer:Activate(.T.,{|| .T. })

If !Empty(cFiltro)
	Eval(bFiltro)
EndIf

Return Nil                                          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Fat ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de fatura                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA031Fat(oExplorer)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GAVA031                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031Fat(oExplorer)

Local aArea			:= GetArea()

Local nPanel		:= 0
Local oPanel

Local oFolderFTR
Local oFolterSE1

Local aCoord 		:= {0,0,oExplorer:nPanelHeight,oExplorer:nPanelWidth}

//Campos do SE1 a serem apresentados no folder de titulos do contas a receber
Local aCposSE1	:= { 	"E1_PREFIXO",;
						"E1_NUM",;
						"E1_PARCELA",;
						"E1_TIPO",;
						"E1_VENCTO",;
						"E1_CLIENTE",;
						"E1_LOJA",;
						"E1_VENCREA",;
						"E1_VALOR",;
						"E1_NATUREZ" }

Local oPanelFTR
Local oGetSE1
Local aHeadSE1	:= {}
Local aColsSE1	:= {}
Local aRecsSE1	:= {}
Local cQuery	:= ""
Local aStruSE1  := SE1->(DbStruct())
Local aTemp		:= {}

Local nLinAux	:= 0

// Cores de Legenda para Titulos do Financeiro
Local aCores	:= { 	LoadBitMap(GetResources(),"BR_VERDE"), ;
							LoadBitMap(GetResources(),"BR_AMARELO"), ;
							LoadBitMap(GetResources(),"BR_VERMELHO"),;
							LoadBitMap(GetResources(),"BR_PRETO"),;
							LoadBitMap(GetResources(),"BR_LARANJA") }

// Cria nova pasta na arvore
nPanel := oExplorer:AddTree(PadR(STR0014+FTR->FTR_NUMFAT,150),"FOLDER5","FOLDER6",PadR("FATURA",20)) //"Fatura "
oPanel := oExplorer:GetPanel(nPanel)

//Tela de apresentacao dos dados da fatura
oFolderFTR:= TFolder():New(0,0,{STR0015},{"HEADER"},oPanel,,,, .T., .F.,1,50)  //"Dados Principais"

oPanelFTR := MsMGet():New("FTR", FTR->(Recno()), 2,,,,,aCoord,,,,,,oFolderFTR:aDialogs[1],, .T.)

// Folder para os titulos do contas a receber
oFolderSE1:= TFolder():New(0,0,{STR0016},{"HEADER"},oFolderFTR:aDialogs[1],,,, .T., .F.,1,50) //"Títulos do Contas a Receber"

aHeadSE1 := aClone(BMKHeader("SE1",aCposSE1))

// Seleciona dados do SE1
cQuery := "Select E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_NATUREZ, E1_CLIENTE, E1_LOJA, "
cquery += "       E1_VENCREA, E1_VALOR, E1_SALDO, E1_NUMBOR, E1_SITUACA, R_E_C_N_O_ "
cQuery += "  From " + RetSqlName("SE1") + " SE1 "
cQuery += " Where SE1.E1_FILIAL = '" + If(!Empty(FTR->FTR_FILFAT),FTR->FTR_FILFAT,xFilial("SE1")) + "' "
cQuery += "   And SE1.E1_PREFIXO = '" + FTR->FTR_PREFIX + "' "
cQuery += "   And SE1.E1_NUM = '" + FTR->FTR_NUMFAT + "' "
cQuery += "   And SE1.E1_TIPO = '" + FTR->FTR_TIPO + "' "
cQuery += "   And SE1.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select("SE1TMP") > 0

	SE1TMP->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'SE1TMP', .F., .T.)	

// Seta tipos dos campos da query
aEval(aStruSE1,{ | _Stru | If(_Stru[2] != "C",TcSetField("SE1TMP",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )

SE1TMP->(DbGoTop())

aTemp := GAVMACOLS("SE1TMP",aHeadSE1,2,1, , , ,.T.)

aColsSE1 := aTemp[1]
aRecsSE1 := aTemp[2]

// Chama rotina para adicionar coluna de bitmap no acols
BMKMarkCol(aHeadSE1,aColsSE1,aCores[1],1)

SE1TMP->(DbGoTop())

// Atualiza campo de bitmap de status do acols
SE1TMP->(DbEval( { | | aColsSE1[++nLinAux][1] := ;
													If(SE1TMP->E1_SITUACA == '6',aCores[5],;
														If(!Empty(SE1TMP->E1_NUMBOR),aCores[4],;
															If(Round(SE1TMP->E1_SALDO,2)==Round(SE1TMP->E1_VALOR,2),aCores[1],;
																If(Round(SE1TMP->E1_SALDO,2) == 0.00,aCores[3],aCores[4])))) } ) )

oGetSE1	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderSE1:aDialogs[1],aHeadSE1,aColsSE1)

// Adiciona GetDados e aRecnos no painel, para utilizacao nas rotinas
nObjGetSE1 := oExplorer:AddObject(nPanel,oGetSE1)
nObjRecSE1 := oExplorer:AddObject(nPanel,aRecsSE1)

// Cria folder de legenda parar os titulos do contas a receber
oFolderSt	:= TFolder():New(0,0,{STR0003},{"HEADER"},oFolderSE1:aDialogs[1],,,, .T., .F.,,)  //"Legenda"

@ 10,10 BITMAP RESOURCE "BR_VERDE" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,20 SAY STR0017 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Título em Aberto."

@ 20,10 BITMAP RESOURCE "BR_AZUL" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,20 SAY STR0018 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Baixado Parcialmente."
                                                               
@ 10,125 BITMAP RESOURCE "BR_VERMELHO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,135 SAY STR0019 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Título Baixado."

@ 20,125 BITMAP RESOURCE "BR_PRETO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,135 SAY STR0020 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Título em Borderô."

@ 10,240 BITMAP RESOURCE "BR_LARANJA" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,250 SAY STR0021 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Título Protestado."

// alinha os objetos no panel
AlignObject(oFolderSE1:aDialogs[1], { oGetSE1:oBrowse,oFolderSt },1,2,{150,20})
AlignObject(oFolderFTR:aDialogs[1], { oPanelFTR:oBox, oFolderSE1 },1,2,{330,25})
AlignObject(oPanel,{ oFolderFTR },1,1,{100})

SE1TMP->(DbCloseArea())

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031PFa ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de faturas                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Fat(oExplorer)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/       
Static Function GVA031PFa(oExplorer)

Local nPanel	:= 0
Local oPanel
Local cQuery	:= ""              
Local aStruFSP	:= FSP->(DbStruct())
Local nContPF	:= 0
Local aPanelPF	:= {}
Local aArea		:= GetArea()
Local nValDesc	:= 0

// Query para selecao das pre-faturas amarradas à fatura
cQuery := "SELECT FSP_NUMPFA,FSP_IDPFAT, R_E_C_N_O_ NUMREC "
cQuery += "FROM " + RetSqlName("FSP") + " FSP "
cQuery += "WHERE FSP.FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "  AND FSP.FSP_IDPFAT IN ( SELECT FSX_IDPFAT " 
cQuery += "                         FROM " + RetSqlName("FSX") + " FSX "
cQuery += "                         WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "'  "	
cQuery += "                         AND FSX.FSX_IDFAT = '" + FTR->FTR_IDFAT + "' "
cQuery += "                         AND FSX.D_E_L_E_T_ = ' ' ) "
cQuery += "  AND FSP.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY FSP.FSP_NUMPFA"
	
cQuery := ChangeQuery(cQuery)

If Select("FSPTMP") > 0
	
	FSPTMP->(DbCloseArea())
		
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FSPTMP', .F., .T.)	

// Seta tipos dos campos da query
aEval(aStruFSP,{ | _Stru | If(_Stru[2] != "C",TcSetField("FSPTMP",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )

FSPTMP->(DbGoTop())

While !FSPTMP->(Eof())

	// Adiciona pasta de pre-fatura na Arvore
	nPanel := oExplorer:AddTree(	PadR(STR0022+FSPTMP->FSP_NUMPFA,150),; //"Pré-Fatura "
											"FOLDER5","FOLDER6",PadR("PF"+StrZero(FSPTMP->NUMREC,10),20),.T.	)


	nValDesc += GVA031Dsc( FSPTMP->FSP_IDPFAT, FTR->FTR_VLCONV, FTR->FTR_DISTRI, FTR->FTR_DATA, FTR->FTR_CODCLI, FTR->FTR_LOJA )	
	
	oExplorer:EndTree()

	FSPTMP->(DbSkip())

EndDo

M->FTR_DESCON := nValDesc

FSPTMP->(DbCloseArea())

RestArea(aArea)

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031MPFa³ Autor ³ Alexandre B. Silva    ³ Data ³ 19/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de pre-faturas (dinamicamente)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031MPFa(oExplorer,cCargAtu,cCargFut)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031MPFa(oExplorer,cCargAtu,cCargFut)

Local oPanel
Local oPanelFSP
Local oFolderFSP  
Local cPFAtu		:= ""
Local cPFFut		:= ""

//-- Busca No Pré-Fatura Atual
If Left(cCargAtu,2) == "PF"
	cPFAtu := AllTrim(Substr(cCargAtu,3))
ElseIf Left(cCargAtu,8) == "CONTRATO" 
	cPFAtu := AllTrim(Substr(cCargAtu,9))
ElseIf Left(cCargAtu,7) == "ASSUNTO" 
	cPFAtu := AllTrim(Substr(cCargAtu,8))
ElseIf Left(cCargAtu,6) == "APONTA" 
	cPFAtu := AllTrim(Substr(cCargAtu,7))
EndIf

//-- Busca No Pré-Fatura Destino
If Left(cCargFut,2) == "PF"
	cPFFut := AllTrim(Substr(cCargFut,3))
ElseIf Left(cCargFut,8) == "CONTRATO" 
	cPFFut := AllTrim(Substr(cCargFut,9))
ElseIf Left(cCargFut,7) == "ASSUNTO" 
	cPFFut := AllTrim(Substr(cCargFut,8))
ElseIf Left(cCargFut,6) == "APONTA" 
	cPFFut := AllTrim(Substr(cCargFut,7))
EndIf

// Faz tratamento se esta entrando em pre-fatura
If (Left(cCargFut,2) == "PF" .Or. cPFFut != cPFAtu) .And. !Empty(cPFAtu)

	oExplorer:oTree:TreeSeek( PadR("CONTRATO"+cPFAtu,20) )
	oExplorer:oTree:DelItem()

	oExplorer:oTree:TreeSeek( PadR("ASSUNTO"+cPFAtu,20) )
	oExplorer:oTree:DelItem()

	oExplorer:oTree:TreeSeek( PadR("APONTA"+cPFAtu,20) )
	oExplorer:oTree:DelItem()


	oExplorer:oTree:TreeSeek( PadR("PF"+cPFAtu,20) )
	oExplorer:oTree:AddItem(STR0013,"DUMMY"+cPFAtu,"FOLDER5","FOLDER6",       ,       ,2) //"Aguarde. Carregando dados de Pré-Faturas."
EndIf

If Left(cCargFut,2) == "PF"

	// Vai para o recno da aba
	FSP->(DbGoTo(Val(AllTrim(Substr(cCargFut,3)))))
	
	// Utiliza X3 para atualizar as variaveis de memoria da enchoice a ser criada
	SX3->(DbSetOrder(1))
	SX3->(DbSeek("FSP"))
	SX3->(DbEval( { || &("M->"+Trim(SX3->X3_CAMPO)) := ;
									 If(SX3->X3_CONTEXT=="V",;
									 		CriaVar(Trim(SX3->X3_CAMPO),.T.),;
											&("FSP->"+SX3->X3_CAMPO) ) }, ;
						Nil, { || SX3->X3_ARQUIVO == "FSP" }, Nil, Nil, .T. ))

	//Obtem o Valor do Desconto Contratual
	
	M->FSP_DESCON := GVA031Dsc( FSP->FSP_IDPFAT )	

	// Obtem objeto Panel da aba
	oPanel := oExplorer:GetPanel(oExplorer:TreePanel(cCargFut))
	
	//Tela de apresentacao dos dados da pre-fatura
	oFolderFSP:= TFolder():New(0,0,{STR0015},{"HEADER"},oPanel,,,, .T., .F.,1,50)  //"Dados Principais"
	GVA031Fld(oExplorer:TreePanel(cCargFut),oFolderFSP)	
	
	// Cria enchoice da tabela de pre-faturas
	oPanelFSP := MsMGet():New("FSP", FSP->(Recno()), 2,,,,,,,,,,,oFolderFSP:aDialogs[1],, .T.)
	
	// Alinha os objetos no panel
	AlignObject(oFolderFSP:aDialogs[1], { oPanelFSP:oBox },1,1,{100})
	AlignObject(oPanel,{oFolderFSP},1,1,{100})

	// Deleta o Item DUMMY para inclusão dos itens corretos, com TPanel
	If oExplorer:oTree:TreeSeek( "DUMMY"+cPFFut )
		oExplorer:oTree:DelItem()
	EndIf

	oExplorer:oTree:TreeSeek( cCargFut )

	oExplorer:AddTItem(PadR(STR0026,150),PadR("CONTRATO"+StrZero(FSP->(Recno()),10),20),"FOLDER5","FOLDER6",,,2,.T.) //"Contrato(s)"
	oExplorer:AddTItem(PadR(STR0032,150),PadR("ASSUNTO"+StrZero(FSP->(Recno()),10),20),"FOLDER5","FOLDER6",,,2,.T.) //"Assunto(s)"
	oExplorer:AddTItem(PadR(STR0040,150),PadR("APONTA"+StrZero(FSP->(Recno()),10),20),"FOLDER5","FOLDER6",,,2,.T.)  //"Apontamento(s)"

ElseIf Left(cCargFut,8) == "CONTRATO"

	FSP->(DbGoTo(Val(AllTrim(Substr(cCargFut,9)))))
	MsAguarde({ || GVA031Cto(oExplorer) }, STR0023)  //"Aguarde. Carregando dados de Contratos."
	
ElseIf Left(cCargFut,7) == "ASSUNTO"

	FSP->(DbGoTo(Val(AllTrim(Substr(cCargFut,8)))))
	MsAguarde({ || GVA031Ass(oExplorer) }, STR0024)  //"Aguarde. Carregando dados de Assuntos."
	
ElseIf Left(cCargFut,6) == "APONTA"

	FSP->(DbGoTo(Val(AllTrim(Substr(cCargFut,7)))))
	GVA031Apo(oExplorer) //}, STR0025)  //"Aguarde. Carregando dados de Apontamentos."

EndIf

// Faz tratamento se está saindo de pre-fatura
If	 (Left(cCargAtu,2) == "PF" .Or.;
	  Left(cCargAtu,8) == "CONTRATO" .Or. ;
	  Left(cCargAtu,7) == "ASSUNTO" .Or.;
	  Left(cCargAtu,6) == "APONTA" )

	// Libera objetos do painel anterior
	aEval(aFolders[oExplorer:TreePanel(cCargAtu)],{|x| x:Destroy() })
	aFolders[oExplorer:TreePanel(cCargAtu)] := {}      
	
	oExplorer:GetPanel(oExplorer:TreePanel(cCargAtu)):FreeChildren()
	oExplorer:aObject[oExplorer:TreePanel(cCargAtu)] := {}

EndIf

// Mostra painel da pre-fatura
oExplorer:oTree:TreeSeek( cCargFut )
oExplorer:GetPanel(oExplorer:TreePanel(cCargFut)):Show()

Return Nil 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Cto ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de contratos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Cto(oExplorer)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031Cto(oExplorer)

Local cQuery		:= ""
Local aArea			:= GetArea()
Local aStruFTP		:= FTP->(DbStruct())

Local aHeadFSC		:= aClone(ApBuildHeader("FTP", {"FTP_IDPFAT","FTP_ASSUNT","FTP_STATUS" }))
Local aColsFSC		:= {}
Local aRecsFSC		:= {}
Local nPosContra	:= GDFieldPos("FTP_CONTRA",aHeadFSC) + 1 // Acrescenta 1 porque posteriormente vai haver inclusão de um campo no início do acols

Local nLinCol
Local nPanel		:= 0
Local oPanel
Local oGetFSC
Local oFolderFSC
Local oFolderSt

Local aTemp		:= {}

Local nRow		:= oExplorer:nPanelHeight
Local nCol		:= oExplorer:nPanelWidth

Local aCores	:= { 	LoadBitMap(GetResources(),"BR_AMARELO"), ;
							LoadBitMap(GetResources(),"BR_VERDE"), ;
							LoadBitMap(GetResources(),"BR_VERMELHO"),;
							LoadBitMap(GetResources(),"BR_PRETO") }

nPanel := oExplorer:TreePanel(PadR("CONTRATO"+StrZero(FSP->(Recno()),10),20))

oPanel := oExplorer:GetPanel(nPanel)

oFolderFSC	:= TFolder():New(0,0,{STR0027},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.80)  //"Contratos"
GVA031Fld(nPanel,oFolderFSC)	

cQuery := "SELECT * "
cQuery += "FROM " + RetSqlName("FTP") + " FTP "
cQuery += "WHERE FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "  AND FTP.FTP_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
cQuery += "  AND FTP.FTP_ASSUNT = ' ' "
cQuery += "  AND FTP.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY FTP.FTP_CONTRA"

cQuery := ChangeQuery(cQuery)

If Select("FTPTMP") > 0

	FTPTMP->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FTPTMP', .F., .T.)	

aEval(aStruFTP,{ | _Stru | If(_Stru[2] != "C",TcSetField("FTPTMP",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
	
aTemp	:= GAVMACOLS("FTPTMP",aHeadFSC,2,1, , , ,.T.)

aColsFSC := aTemp[1]
aRecsFSC	:= aTemp[2]

BMKMarkCol(aHeadFSC,aColsFSC,aCores[1],1)

FTPTMP->(DbGoTop())

FTPTMP->(DbEval( { ||	FTP->(DbGoTo(FTPTMP->R_E_C_N_O_)), ;
								nLinCol := aScan(aColsFSC, { | _aCol | _aCol[nPosContra] == FTP->FTP_CONTRA } ), ;
								aColsFSC[nLinCol][1] := aCores[Val(FTP->FTP_STATUS)]	 } ) )
											
oGetFSC	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderFSC:aDialogs[1],aHeadFSC,aColsFSC)

nObjGetFSC := oExplorer:AddObject(nPanel,oGetFSC)
nObjAclFSC := oExplorer:AddObject(nPanel,aColsFSC)
nObjRecFSC := oExplorer:AddObject(nPanel,aRecsFSC)

AlignObject(oFolderFSC:aDialogs[1], { oGetFSC:oBrowse },1,1,{100})

oFolderSt	:= TFolder():New(nRow*0.81,0,{STR0003},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.19)  //"Legenda"
GVA031Fld(nPanel,oFolderSt)	

@ 10,10 BITMAP RESOURCE "BR_AMARELO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,20 SAY STR0028 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL  //"Minuta"

@ 20,10 BITMAP RESOURCE "BR_VERDE" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,20 SAY STR0029 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL  //"Efetivo"
                                                               
@ 10,100 BITMAP RESOURCE "BR_VERMELHO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,110 SAY STR0030 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL  //"Suspenso"

@ 20,100 BITMAP RESOURCE "BR_PRETO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,110 SAY STR0031 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL  //"Encerrado"

FTPTMP->(DbCloseArea())

RestArea(aArea)

oGetFSC:Refresh(.T.)

Return nPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Ass ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de assuntos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Ass(oExplorer)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031Ass(oExplorer)

Local cQuery		:= ""
Local aArea			:= GetArea()
Local aStruFTP		:= FTP->(DbStruct())

Local aHeadFSB		:= aClone(ApBuildHeader("FTP", {"FTP_IDPFAT","FTP_STATUS" }))
Local aColsFSB		:= {}
Local aRecsFSB		:= {}
Local nPosAssunt	:= GDFieldPos("FTP_ASSUNT",aHeadFSB) + 1 // Acrescenta 1 porque posteriormente vai haver inclusão de um campo no início do acols

Local nLinCol	:= 0
Local nLenCols	:= 0
Local nPanel	:= 0
Local oPanel
Local oGetFSB	
Local oFolderFSB
Local oFolderSt

Local aTemp		:= {}

Local nRow		:= oExplorer:nPanelHeight
Local nCol		:= oExplorer:nPanelWidth

Local aCores := {	LoadBitMap(GetResources(),"BR_VERDE") ,;
				 	LoadBitMap(GetResources(),"BR_BRANCO") ,;
				 	LoadBitMap(GetResources(),"BR_AMARELO") ,;
				 	LoadBitMap(GetResources(),"BR_VERMELHO") ,;
				 	LoadBitMap(GetResources(),"BR_CINZA") ,;
				 	LoadBitMap(GetResources(),"BR_PRETO")  }


nPanel := oExplorer:TreePanel(PadR("ASSUNTO"+StrZero(FSP->(Recno()),10),20))

oPanel := oExplorer:GetPanel(nPanel)


oFolderFSB := TFolder():New(0,0,{STR0033},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.80)  //"Assuntos"
GVA031Fld(nPanel,oFolderFSB)	

cQuery 	:= "SELECT * "
cQuery 	+= "FROM " + RetSqlName("FTP") + " FTP "
cQuery	+= "WHERE FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery	+= "  AND FTP.FTP_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
cQuery	+= "  AND FTP.FTP_ASSUNT <> ' ' "
cQuery	+= "  AND FTP.D_E_L_E_T_ = ' ' "
cQuery	+= "ORDER BY FTP.FTP_ASSUNT"
	
cQuery	:= ChangeQuery(cQuery)

If Select("FTPTMP") > 0
	
	FTPTMP->(DbCloseArea())
		
EndIf
	
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FTPTMP', .F., .T.)
                                       
aEval(aStruFTP,{ | _Stru | If(_Stru[2] != "C",TcSetField("FTPTMP",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
	
aTemp	:= GAVMACOLS("FTPTMP",aHeadFSB,2,1, , , ,.T.)

aColsFSB := aTemp[1]
aRecsFSB	:= aTemp[2]
	
BMKMarkCol(aHeadFSB,aColsFSB,aCores[1],1)

nLenCols	:= Len(aColsFSB)

FTPTMP->(DbGoTop())

FTPTMP->(DbEval( { ||	FTP->(DbGoTo(FTPTMP->R_E_C_N_O_)), ;
								nLinCol := aScan(aColsFSB, { | _aCol | _aCol[nPosAssunt] == FTP->FTP_ASSUNT } ), ;
								aColsFSB[nLinCol][1] := aCores[Val(FTP->FTP_STATUS)]	 } ) )

oGetFSB	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderFSB:aDialogs[1],aHeadFSB,aColsFSB)

nObjGetFSB := oExplorer:AddObject(nPanel,oGetFSB)
nObjAclFSB := oExplorer:AddObject(nPanel,aColsFSB)
nObjRecFSB := oExplorer:AddObject(nPanel,aRecsFSB)

AlignObject(oFolderFSB:aDialogs[1],{ oGetFSB:oBrowse },1,1,{100})	

oFolderFSB:aDialogs[1]:lActive := Len(aColsFSB) > 0

oFolderSt	:= TFolder():New(nRow*0.81,0,{STR0003},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.19)  //"Legenda"
GVA031Fld(nPanel,oFolderSt)	

@ 10,10 BITMAP RESOURCE "BR_VERDE" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,20 SAY STR0034 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Aberto para todos apontamentos."

@ 20,10 BITMAP RESOURCE "BR_BRANCO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,20 SAY STR0035 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Aberto para apontamento de horas."
                                                               
@ 10,125 BITMAP RESOURCE "BR_AMARELO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,135 SAY STR0036 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Aberto para apontamento de despesas."

@ 20,125 BITMAP RESOURCE "BR_VERMELHO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,135 SAY STR0037 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL  //"Liberado apenas para faturamento."

@ 10,240 BITMAP RESOURCE "BR_CINZA" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,250 SAY STR0038 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL  //"Encerrado."

@ 20,240 BITMAP RESOURCE "BR_PRETO" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,250 SAY STR0039 SIZE 30,110 OF oFolderSt:aDialogs[1] PIXEL  //"Transferido."

FTPTMP->(DbCloseArea())

RestArea(aArea)

oGetFSB:Refresh(.T.)

Return nPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Apo ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de apontamentos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Apo(oExplorer)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031Apo(oExplorer)

Local aArea		:= GetArea()

Local aHeadFSL	:= {}
Local aColsFSL	:= {}
Local aRecsFSL	:= {}

Local aHeadFSI	:= {}
Local aColsFSI	:= {}
Local aRecsFSI	:= {}

Local aHeadFSR	:= {}
Local aColsFSR	:= {}
Local aRecsFSR 	:= {}

Local aHeadFS8 	:= {}
Local aColsFS8H	:= {}     	// aCols da tabela FS8
Local aColsFS8D	:= {}     	// aCols da tabela FS8
Local aRecsFS8H	:= {}		// Array com os Recnos da FS8 e chave de link dos apontamentos
Local aRecsFS8D	:= {}		// Array com os Recnos da FS8 e chave de link dos apontamentos

Local nPanel	:= 0
Local oPanel
Local oFolderApo
Local oFolderRtH
Local oFolderRtD

Local oGetFSL
Local oGetFSI
Local oGetFSR
Local oGetFS8H           	// Objeto GetDados do FS8
Local oGetFS8D

Local aTemp		:= {}

Local nRow		:= oExplorer:nPanelHeight
Local nCol		:= oExplorer:nPanelWidth

Local cQuery	:= ""
Local aStruFSL	:= FSL->(DbStruct())
Local aStruFSI	:= FSI->(DbStruct())
Local aStruFSR	:= FSR->(DbStruct())
Local aStruFS8	:= FS8->(DbStruct())

// Campos que constarão nas getdados
Local aCposFSL		:= {	"FSL_DATA",;
								"FSL_TIMEK",;
								"FSL_HRCENT",;
								"FSL_SALDO",;								
								"FSL_VLRUNI",;
								"FSL_VLRTOT",;
								"FSL_CONTRA",;
								"FSL_ASSUNT",;
								"FSL_CATEG",;
								"FSL_AREAPR",;
								"FSL_MSIDEN" }

Local aCposFSI		:= {	"FSI_DATA",;
								"FSI_TIMEK",;
								"FSI_QUANT",;								
								"FSI_SALDO",;
								"FSI_VLRUNI",;
								"FSI_VLRTOT",;
								"FSI_CONTRA",;
								"FSI_ASSUNT",;
								"FSI_MSIDEN" }	

Local aCposFSR		:= {	"FSR_DATA", ;
								"FSR_TIMEK",;
								"FSR_VLREAL",;
								"FSR_TIPEVC",;
								"FSR_CODCLI",;
								"FSR_LOJA",;
								"FSR_CONTRA",;
								"FSR_ASSUNT" }	

Local aCposFS8		:= {	"FS8_DATA",;
								"FS8_CODCRI",;
								"FS8_VLROP",;
								"FS8_FATUR",;
								"FS8_ALIAS",;
								"FS8_IDPAI",;
								"FS8_ORIGEM" }

aHeadFSI := aClone(BMKHeader("FSI",aCposFSI))
aHeadFSL := aClone(BMKHeader("FSL",aCposFSL))
aHeadFSR := aClone(BMKHeader("FSR",aCposFSR))
aHeadFS8 := aClone(BMKHeader("FS8",aCposFS8))


nPanel := oExplorer:TreePanel(PadR("APONTA"+StrZero(FSP->(Recno()),10),20))
	
oPanel := oExplorer:GetPanel(nPanel)

oFolderApo := TFolder():New(0,0,{STR0041,STR0042,STR0043},{"HEADER","HEADER","HEADER"},oPanel,,,, .T., .F.,1,50) //"Honorários"###"Despesas"###"Eventos Contratuais"
GVA031Fld(nPanel,oFolderApo)	

If Select("TMPFSL") > 0

	TMPFSL->(DbCloseArea())
	
EndIf

cQuery := "Select * "
cQuery += "  From " + RetSqlName("FSL") + " FSL "
cQuery += " Where FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   And FSL.FSL_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
cQuery += "   And FSL.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPFSL", .F., .T.)
                                       
aEval(aStruFSL,{ | _Stru | If(_Stru[2] != "C",TcSetField("TMPFSL",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
	
aTemp	:= GAVMACOLS("TMPFSL",aHeadFSL,2,1, , , ,.T.)

TMPFSL->(DbCloseArea())

aColsFSL := aTemp[ 1 ]
aRecsFSL := aTemp[ 2 ]

oGetFSL	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderApo:aDialogs[1],aHeadFSL,aColsFSL)

oGetFSL:bChange := { || GVA031Ret(oExplorer,"FSL") } 
oGetFSL:Refresh(.T.)

If Select("TMPFSI") > 0

	TMPFSI->(DbCloseArea())
	
EndIf

cQuery := "Select * "
cQuery += "  From " + RetSqlName("FSI") + " FSI "
cQuery += " Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   And FSI.FSI_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
cQuery += "   And FSI.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPFSI", .F., .T.)
                                       
aEval(aStruFSI,{ | _Stru | If(_Stru[2] != "C",TcSetField("TMPFSI",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
	
aTemp	:= GAVMACOLS("TMPFSI",aHeadFSI,2,1, , , ,.T.)

TMPFSI->(DbCloseArea())

aColsFSI := aTemp[ 1 ]
aRecsFSI := aTemp[ 2 ]

oGetFSI	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderApo:aDialogs[2],aHeadFSI,aColsFSI)

oGetFSI:bChange := { || GVA031Ret(oExplorer,"FSI") }
oGetFSI:Refresh(.T.)

If Select("TMPFSR") > 0

	TMPFSR->(DbCloseArea())
	
EndIf

cQuery := "Select * "
cQuery += "  From " + RetSqlName("FSR") + " FSR "
cQuery += " Where FSR.FSR_FILIAL = '" + xFilial("FSR") + "' "
cQuery += "   And FSR.FSR_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
cQuery += "   And FSR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPFSR", .F., .T.)
                                       
aEval(aStruFSR,{ | _Stru | If(_Stru[2] != "C",TcSetField("TMPFSR",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )

aTemp	:= GAVMACOLS("TMPFSR",aHeadFSR,2,1, , , ,.T.)

TMPFSR->(DbCloseArea())

aColsFSR := aTemp[ 1 ]
aRecsFSR := aTemp[ 2 ]

oGetFSR	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderApo:aDialogs[3],aHeadFSR,aColsFSR)
oGetFSR:Refresh(.T.)

oFolderRtH := TFolder():New(nRow*0.50,0,{STR0044},{"HEADER"},oFolderApo:aDialogs[1],,,, .T., .F.,1,50)  //"Retificações"
oFolderRtD := TFolder():New(nRow*0.50,0,{STR0044},{"HEADER"},oFolderApo:aDialogs[2],,,, .T., .F.,1,50)  //"Retificações"

// Carrega as retificações referentes aos apontamentos de honorários
If Select("TMPFS8") > 0

	TMPFS8->(DbCloseArea())

EndIf

cQuery := "Select * "
cQuery += "  From " + RetSqlName("FS8") + " FS8 "
cQuery += " Where FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   And FS8.FS8_ALIAS = 'FSL' "
cQuery += "   And FS8.FS8_IDPAI In (Select FSL_MSIDEN "
cQuery += "  								  From " + RetSqlName("FSL") + " FSL "
cQuery += " 								 Where FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   									And FSL.FSL_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
cQuery += "   									And FSL.D_E_L_E_T_ = ' ') "
cQuery += "   And FS8.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPFS8", .F., .T.)
                                       
aEval(aStruFS8,{ | _Stru | If(_Stru[2] != "C",TcSetField("TMPFS8",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )

aTemp	:= GAVMACOLS("TMPFS8",aHeadFS8,2,1, , , ,.T.)

TMPFS8->(DbCloseArea())

aColsFS8H := aTemp[1]
aRecsFS8H := aTemp[2]

oGetFS8H	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderRtH:aDialogs[1],aHeadFS8,aColsFS8H)
oGetFS8H:Refresh(.T.)
												
// Carrega as retificações referentes aos apontamentos de despesas
If Select("TMPFS8") > 0

	TMPFS8->(DbCloseArea())

EndIf

cQuery := "Select * "
cQuery += "  From " + RetSqlName("FS8") + " FS8 "
cQuery += " Where FS8.FS8_FILIAL = '" + xFilial("FS8") + "' "
cQuery += "   And FS8.FS8_ALIAS = 'FSI' "
cQuery += "   And FS8.FS8_IDPAI In (Select FSI_MSIDEN "
cQuery += "  								  From " + RetSqlName("FSI") + " FSI "
cQuery += " 								 Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   									And FSI.FSI_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
cQuery += "   									And FSI.D_E_L_E_T_ = ' ') "
cQuery += "   And FS8.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPFS8", .F., .T.)
                                       
aEval(aStruFS8,{ | _Stru | If(_Stru[2] != "C",TcSetField("TMPFS8",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )

aTemp	:= GAVMACOLS("TMPFS8",aHeadFS8,2,1, , , ,.T.)

TMPFS8->(DbCloseArea())

aColsFS8D := aTemp[1]
aRecsFS8D := aTemp[2]

oGetFS8D	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderRtD:aDialogs[1],aHeadFS8,aColsFS8D)
oGetFS8D:Refresh(.T.)

AlignObject(oFolderRtH:aDialogs[1],{ oGetFS8H:oBrowse },1,1,{100})
AlignObject(oFolderRtD:aDialogs[1],{ oGetFS8D:oBrowse },1,1,{100})

AlignObject(oFolderApo:aDialogs[1],{ oGetFSL:oBrowse,oFolderRtH },1,1,{100,250})
AlignObject(oFolderApo:aDialogs[2],{ oGetFSI:oBrowse,oFolderRtD },1,1,{100,250})
AlignObject(oFolderApo:aDialogs[3],{ oGetFSR:oBrowse },1,1,{100})

AlignObject(oPanel,{oFolderApo},1,1,{100})

oFolderApo:aDialogs[1]:lActive := Len(aColsFSL) > 0
oFolderApo:aDialogs[2]:lActive := Len(aColsFSI) > 0	
oFolderApo:aDialogs[3]:lActive := Len(aColsFSR) > 0

If oFolderApo:aDialogs[1]:lActive

	oFolderApo:SetOption(1)
	
ElseIf oFolderApo:aDialogs[2]:lActive

	oFolderApo:SetOption(2)
	
ElseIf oFolderApo:aDialogs[3]:lActive

	oFolderApo:SetOption(3)                                 
	
EndIf

// Adiciona os objetos no folder container, para posterior utilizacao
nObjGetFSL := oExplorer:AddObject(nPanel,oGetFSL)
nObjAclFSL := oExplorer:AddObject(nPanel,aColsFSL)
nObjAcFS8H := oExplorer:AddObject(nPanel,aColsFS8H)
nObjGtFS8H := oExplorer:AddObject(nPanel,oGetFS8H)
nObjRcFS8H := oExplorer:AddObject(nPanel,aRecsFS8H)
nObjGetFSI := oExplorer:AddObject(nPanel,oGetFSI)
nObjAclFSI := oExplorer:AddObject(nPanel,aColsFSI)
nObjAcFS8D := oExplorer:AddObject(nPanel,aColsFS8D)
nObjGtFS8D := oExplorer:AddObject(nPanel,oGetFS8D)
nObjRcFS8D := oExplorer:AddObject(nPanel,aRecsFS8D)
nObjGetFSR := oExplorer:AddObject(nPanel,oGetFSR)
nObjAclFSR := oExplorer:AddObject(nPanel,aColsFSR)
nObjFldApo := oExplorer:AddObject(nPanel,oFolderApo)

// Chama a funcao de atualizacao de retificacoes pela primeira vez
oGetFSL:oBrowse:nAt := 1
GVA031Ret(oExplorer,"FSL",nPanel)
oGetFSI:oBrowse:nAt := 1
GVA031Ret(oExplorer,"FSI",nPanel)

RestArea(aArea)

Return nPanel
	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Ret ³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza GetDados de retificações de apontamentos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Ret(nLin,aRecs,aCols,oGet)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
O parametro nPanel somente e utilizado na iniciliazacao das GetDados (carga inicial, reordenacao)
/*/
Static Function GVA031Ret(oExp,cAlias,nPanel)

Local aColsGet	:= {}

Local cCargo	:= oExp:oTree:GetCargo()
Local oGetApo
Local oGetRet
Local aColsRet	:= {}
Local nLin		:= 0

Local nPosMsIden := 0
Local nPosIdPai	 := 0
Local nPosAlias	 := 0

Default nPanel := 0

If nPanel != 0 .or. Left(cCargo,6) == "APONTA"

	If cAlias == "FSL"
	
		oGetApo	 := oExp:GetObject(If(nPanel==0,oExp:nPanel,nPanel),nObjGetFSL)
		aColsRet := oExp:GetObject(If(nPanel==0,oExp:nPanel,nPanel),nObjAcFS8H)
		oGetRet	 := oExp:GetObject(If(nPanel==0,oExp:nPanel,nPanel),nObjGtFS8H)

		nPosMsIden	:= GDFieldPos("FSL_MSIDEN",oGetApo:aHeader)
	
	Else
	
		oGetApo	 := oExp:GetObject(If(nPanel==0,oExp:nPanel,nPanel),nObjGetFSI)
		aColsRet := oExp:GetObject(If(nPanel==0,oExp:nPanel,nPanel),nObjAcFS8D)
		oGetRet	 := oExp:GetObject(If(nPanel==0,oExp:nPanel,nPanel),nObjGtFS8D)
	
		nPosMsIden	:= GDFieldPos("FSI_MSIDEN",oGetApo:aHeader)

	EndIf
	
	nPosIdPai := GDFieldPos("FS8_IDPAI",oGetRet:aHeader)
	nPosAlias := GDFieldPos("FS8_ALIAS",oGetRet:aHeader)
	
	If nPosMsIden > 0 .and. nPosIdPai > 0 .and. nPosAlias > 0

		nLin	:= oGetApo:oBrowse:nAt
		
		aEval(aColsRet, { | _aCols | If(_aCols[nPosAlias]==cAlias .and. ;
													_aCols[nPosIDPai]==oGetApo:aCols[nLin][nPosMsIden],;
													aAdd(aColsGet,aClone(_aCols)),;
													Nil) } )	
		
		oGetRet:aCols := aColsGet
		oGetRet:oBrowse:Refresh()
		
	EndIf

EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031VIte³ Autor ³ Alexandre B. Silva    ³ Data ³ 08/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualização detalhada de itens da fatura                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Vite(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031VIte(oExplorer)

Local cCargo	:= AllTrim(oExplorer:oTree:GetCargo())
Local nRec		:= 0 
Local oGet
Local aRecs		:= {}
Local aArea		:= GetArea()
Local cBckCad	:= cCadastro
Local cFilAtu   := ""
Local cFilSE1   := ""
Local lRetFil   := .F.

// Privates para Visualiação de contratos
Private aMemosGGAV	:= {} // Apenas para compatibilizacao com GVA009Vis
Private lG009Auto	:= .F.
Private cTitulo 	:= STR0045 //"Consulta de Contratos"

//Atualizacao de INCLUI E ALTERA
INCLUI := .F.
ALTERA := .F.

Do Case

	Case Left(cCargo,6) == "FATURA"

		cCadastro := STR0046 //"Consulta de Título"

		oGet := oExplorer:GetObject(oExplorer:nPanel,nObjGetSE1)
		aRecs := oExplorer:GetObject(oExplorer:nPanel,nObjRecSE1)
		
		nRec := aRecs[oGet:oBrowse:nAt]
		SE1->(DbGoTo(nRec))

		cFilAtu := FWCodFil()
		cFilSE1 := SE1->E1_FILIAL
		lRetFil := .F.
				
		//Verifica se a filial do SE1 é diferente da atual e está preenchida
		If cFilAtu <> cFilSE1 .And. !Empty(cFilSE1)
			lRetFil := .T.
			cFilAnt := cFilSE1
		Endif

		FA280Visua("SE1",nRec,2)
		
		//Verifica se retorna a filial correta
		If lRetFil
			cFilAnt := cFilAtu
		EndIf

	Case Left(cCargo,8) == "CONTRATO"
			

		oGet := oExplorer:GetObject(oExplorer:nPanel,nObjGetFSC)
		aRecs := oExplorer:GetObject(oExplorer:nPanel,nObjRecFSC)

		cCadastro := STR0045 //"Consulta de Contratos"

		nRec	:= aRecs[oGet:oBrowse:nAt]
		FTP->(DbGoTo(nRec))
		FSC->(DbGoTo(GavContrato(FTP->FTP_CONTRA,FTP->FTP_DATFIM)))

		GVA009Vis("FSC",nRec,2)
			

	Case Left(cCargo,7) == "ASSUNTO"
	
		Private lG008Auto := .F.
		cCadastro := STR0047 //"Consulta de Assuntos"

		oGet := oExplorer:GetObject(oExplorer:nPanel,nObjGetFSB)
		aRecs := oExplorer:GetObject(oExplorer:nPanel,nObjRecFSB)
		nRec := aRecs[oGet:oBrowse:nAt]

		FTP->(DbGoTo(nRec))
		
		FSB->(DbOrderNickName("FSB_CONTRA"))
		FSB->(DbSeek(xFilial("FSB")+FTP->FTP_CONTRA+FTP->FTP_ASSUNT))
		GVA008Man("FSB",nRec,2)
			
EndCase

cCadastro := cBckCad
			
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Pesq³ Autor ³ Alexandre B. Silva    ³ Data ³ 19/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa de itens da fatura                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Pesq(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031Pesq(oExplorer)

Local cCargo	:= AllTrim(oExplorer:oTree:GetCargo())
Local oGet
Local cTitulo	:= ""
Local cObjApo	:= ""
Local oFolder

Do Case

	Case Left(cCargo,8) == "CONTRATO"
			
		oGet := oExplorer:GetObject(oExplorer:nPanel,nObjGetFSC)
		cTitulo := STR0048		 //"Pesquisa de Contratos"

	Case Left(cCargo,7) == "ASSUNTO"
			
		oGet := oExplorer:GetObject(oExplorer:nPanel,nObjGetFSB)
		cTitulo := STR0049 //"Pesquisa de Assuntos"
		
	Case Left(cCargo,6) == "APONTA"
		
		oFolder := oExplorer:GetObject(oExplorer:nPanel,nObjFldApo)
		cObjApo := "nObjGet" + If(oFolder:nOption == 1,"FSL",;
											If(oFolder:nOption == 2,"FSI","FSR"))
		oGet	:= oExplorer:GetObject(oExplorer:nPanel,&cObjApo)
		cTitulo := STR0050 //"Pesquisa de Apontamentos"

EndCase

If !Empty(cTitulo)

	GDSeek(oGet,cTitulo,oGet:aHeader,oGet:aCols,.F.)

EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Ord ³ Autor ³ Alexandre B. Silva    ³ Data ³ 19/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ordena getdados                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Ord(oExplorer)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031Ord(oExplorer,nTipo)

Local cCargo	:= AllTrim(oExplorer:oTree:GetCargo())
Local oGetTmp	:= Nil
Local aColsTmp  := {}
Local nPosCol	:= 0
Local oFolder
Local cObjApo	:= ""

Do Case

	Case Left(cCargo,8) == "CONTRATO"
			
		oGetTmp := oExplorer:GetObject(oExplorer:nPanel,nObjGetFSC)
		
	Case Left(cCargo,7) == "ASSUNTO"
			
		oGetTmp := oExplorer:GetObject(oExplorer:nPanel,nObjGetFSB)
		
	Case Left(cCargo,6) == "APONTA"
	
		oFolder := oExplorer:GetObject(oExplorer:nPanel,nObjFldApo)
		
		cObjApo := "nObjGet" + If(oFolder:nOption == 1,"FSL",;
											If(oFolder:nOption == 2,"FSI","FSR"))
											
		oGetTmp	:= oExplorer:GetObject(oExplorer:nPanel,&cObjApo)
		
EndCase

If oGetTmp != Nil

	aColsTmp := oGetTmp:aCols
	nPosCol	:= oGetTmp:oBrowse:ColPos
	
	oGetTmp:aCols := aSort( aColsTmp,,,{ | _x, _y | If(nTipo==1,_x,_y)[nPosCol] < If(nTipo==1,_y,_x)[nPosCol] } )
	oGetTmp:Refresh()
	
	// Foi ordenacao em getdados de apontamentos, vai ter que reestruturar as retificacções
	// Só para honorarios e despesas
	If !Empty(cObjApo) .and. Right(cObjApo,3)$"FSL|FSI"
	
		GVA031Ret(oExplorer,Right(cObjApo,3),oExplorer:nPanel)
		
	EndIf

EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Filt³ Autor ³ Alexandre B. Silva    ³ Data ³ 20/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra getdados                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031Filt(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031Filt(oExplorer)

Local cFiltro	:= ""

Local cCargo	:= AllTrim(oExplorer:oTree:GetCargo())
Local oGetTmp	:= Nil
Local aColsTmp  := {}
Local nPosCol	:= 0
Local cObjApo	:= ""
Local oFolder
Local cAlias	:= ""
Local aCposFil	:= {}
Local nLoop		:= 0
Local nLenCols	:= 0
Local bFiltro	:= { || .T. }
Local nInicio	:= 0

Do Case

	Case Left(cCargo,8) == "CONTRATO"
			
		oGetTmp := oExplorer:GetObject(oExplorer:nPanel,nObjGetFSC)
		aColsTmp := oExplorer:GetObject(oExplorer:nPanel,nObjAclFSC)
		cAlias := "FTP"
		nInicio := 2
		
	Case Left(cCargo,7) == "ASSUNTO"
			
		oGetTmp := oExplorer:GetObject(oExplorer:nPanel,nObjGetFSB)
		aColsTmp := oExplorer:GetObject(oExplorer:nPanel,nObjAclFSB)
		cAlias := "FTP"
		nInicio := 2
		
	Case Left(cCargo,6) == "APONTA"
	
		oFolder := oExplorer:GetObject(oExplorer:nPanel,nObjFldApo)
		cAlias := If(oFolder:nOption == 1,"FSL",If(oFolder:nOption == 2,"FSI","FSR"))
		cObjApo := "nObjGet" + cAlias
		oGetTmp	:= oExplorer:GetObject(oExplorer:nPanel,&cObjApo)
		cObjApo := "nObjAcl" + cAlias
		aColsTmp	:= oExplorer:GetObject(oExplorer:nPanel,&cObjApo)
		nInicio := 1
		
EndCase

If oGetTmp != Nil

	aEval(oGetTmp:aHeader, { | _aH | aAdd(aCposFil,_aH[2]) },nInicio)

	cFiltro := BuildExpr(cAlias,,cFiltro,.F.,,,aCposFil)
	
	If !Empty(cFiltro)

		aEval(aCposFil,{ | _cCpo, _nInd | ;
								cFiltro := StrTran(cFiltro,AllTrim(_cCpo),"aColsTmp[nLoop]["+;
												AllTrim(Str(_nInd+(nInicio-1)))+"]") } )
		
		nLenCols := Len(aColsTmp)
		
		bFiltro := &("{ || " + cFiltro + " }")

		oGetTmp:aCols := {}

		For nLoop := 1 to nLenCols
		
			If Eval(bFiltro)
			
				aAdd(oGetTmp:aCols,aClone(aColsTmp[nLoop]))
				
			EndIf
		
		Next nLoop
		
	Else
	
		oGetTmp:aCols := aClone(aColsTmp)
	
	EndIf
	
	oGetTmp:Refresh()
	
	// Foi filtro em getdados de apontamentos, vai ter que reestruturar as retificacções
	// Só para honorarios e despesas
	If cAlias$"FSL|FSI"
	
		GVA031Ret(oExplorer,cAlias,oExplorer:nPanel)
		
	EndIf
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA031LEG  | Autor ³ Alexandre B. Silva  ³ Data ³22/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status das faturas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA031LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA031LEG  

Local aLegenda := { 	{"BR_VERDE", 	STR0051 },;  //"Fatura em Aberto"
						{"BR_PRETO", 	STR0052 },;  //"Fatura Cancelada"
						{"BR_AZUL", 	STR0053}, ;  //"Baixada Parcialmente"
						{"BR_VERMELHO",STR0054} }  //"Baixada Totalmente"

BrwLegenda( STR0055, STR0003, aLegenda )	  //"Status de Faturas"###"Legenda"

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVA031EXP  | Autor ³ Alexandre B. Silva  ³ Data ³13/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exporta browse para Excel                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVA031EXP()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVA031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVA031EXP

Local aHeader := aClone(ApBuildHeader("FTR"))

DlgToExcel({ { "GETDB",cCadastro,aHeader,"FTR"} } )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Cleiton A Souza     º Data ³ 31/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para que seja possível                    º±±
±±º          ³ identificar o menu funcional                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVA030                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Static Function MenuDef()

					
Local aRotina := 	{ 	{ STR0001 , "AxPesqui"  ,   0, 1, 0},; //"Pesquisar"
						{ STR0002 , "GVA031Vis"	,   0, 2, 0},; //"Visualizar"
						{ STR0057 , "GVA031CON"	,	0, 2, 0},; //"Consulta"
						{ STR0003 , "GVA031Leg"	,	0, 0, 0},; //"Legenda"
						{ STR0058 , "GVA031Exp"	,	0, 8, 0} } //"Excel"

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031CON ³ Autor ³ Alexandre B. Silva    ³ Data ³ 27/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a consulta para visualizacao da fatura impressa 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVA031CON() 				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GAVA031	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GVA031CON()

Local aArea 		:= GetArea()
Local cFilePF 		:= "FT"+FTR->FTR_NUMFAT
Local cQPathRelt 	:= GetMv("MV_GAVDOTP",,"")
Local aFiles 		:= {}
Local cCombo 		:=""
Local oCombo
Local oDlg
Local oPanel
Local aCombo 		:= {}
Local nCount 		:= 0
Local nOpca 		:= 1


aFiles := directory(cQPathRelt+ trim(cFilePF)+"*.DOC")

For nCount := 1 To  Len(aFiles) step 1
    If nCount==1
        aadd(aCombo,Space(20))
    EndIf
    aadd(aCombo,aFiles[nCount,1])
Next

If  len(aCombo)>0

    cCombo 		:= Space(20)
    nTotalNF 	:= Len(aCombo)-1
    
	DEFINE MSDIALOG oDlg TITLE STR0059 FROM 400, 10 TO 660, 600 of oMainWnd PIXEL //"Seleção de Faturas"
	    
		oPanel := TPanel():New(,,,oDlg, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	    
		@ 12,09 TO 93, 286  LABEL OF oDlg  	PIXEL
	    
		@ 20,15 SAY STR0060 SIZE 100,07 OF oDlg PIXEL //"Total de Faturas Impressas"
	    
	    @ 35,65 MSGET	oTotalNF VAR nTotalNF 	SIZE 025,09 OF oDlg PIXEL	WHEN .F.
	    
		@ 20,120 SAY STR0061 SIZE 120,07 OF oDlg PIXEL  //"Faturas em Ms-Word"
	    
	    oCombo := TComboBox():New(35,120,{ | U | If( PCount() == 0, cCombo, cCombo := U ) },aCombo,80,50,oDlg,,{|SELF|GVA031CBOX(cQPathRelt,cCombo)},,,, .T. ,,, .F. ,{||  .T. }, .F. ,,,,"cCombo")
		
		DEFINE SBUTTON oBt1 FROM 105, 255 TYPE 1 ACTION (nOpca:=1,oDlg:End()) ENABLE OF oDlg PIXEL
	
	ACTIVATE MSDIALOG oDlg CENTERED
    
Else 
    
    MsgInfo(STR0062) //"Não há Faturas Impressas..."

EndIf

RestArea(aArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031CBOX³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra a Fatura impressa no ComboBox 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVA031CBOX(cQPathRelt,cCombo)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVA031CON()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVA031CBOX(cQPathRelt,cCombo)

Local cFileWord :=  trim(cCombo)

If !(Empty(nTotalNF)).and.!(Empty(cFileWord))
    QA_OPENARQ(cQPathRelt+cFileWord)
Endif

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Fld ³ Autor ³ Daniel Leme           ³ Data ³ 10/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controle de Objetos Tipo Folder para liberação de objetos  ³±±
±±³          ³ da Tela                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVA031Vis                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVA031Fld(nPanel,oObj)
Local nPos := Len(aFolders)

Do While nPos < nPanel
	aAdd(aFolders,{})
	nPos++
EndDo	
aAdd(aFolders[nPanel],oObj)
Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVA031Dsc ³ Autor ³ Roberto Vagner Gomes  ³ Data ³ 23/08/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Valor referente ao Desconto Contratual           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVA031Dsc                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GVA031Dsc( cIdPfat, nTaxaConv, cDistrib, dDtFat, cCodCli, cLoja )

Local cQuery 	:= ""
Local aStruFSL	:= FSL->(DbStruct())
Local nValRet	:= 0
Local nHorRet	:= 0
Local aAreaFSP	:= FSP->(GetArea())
Local aArea		:= GetArea()
Local cDistSeq	:= ''

DEFAULT nTaxaConv := 0
DEFAULT cDistrib := ''
DEFAULT dDtFat := ctod('')
DEFAULT cCodCli := ''
DEFAULT cLoja 	:= ''

FSP->(DbOrderNickName('FSP_IDPFAT'))
FSP->(DbSeek(xFilial('FSP')+cIdPFat))

If nTaxaConv == 0
	nTaxaConv := FSP->FSP_VLCONV
EndIf

If Select("TMPFSL") > 0

	TMPFSL->(DbCloseArea())
	
EndIf

cQuery := "Select FSL_VLRUNI,FSL_MSIDEN, FSL_MOEDA "
cQuery += "  From " + RetSqlName("FSL") + " FSL "
cQuery += " Where FSL.FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "   And FSL.FSL_IDPFAT = '" + cIdPfat + "' "
cQuery += "   And FSL.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPFSL", .F., .T.)
                                       
aEval(aStruFSL,{ | _Stru | If(_Stru[2] != "C",TcSetField("TMPFSL",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )

While ! ('TMPFSL')->(EOF())
	
	nHorRet := ( VlrDscRet( 'FSL', ('TMPFSL')->FSL_MSIDEN)	* -1) //Apresentar o Valor de Desconto Contratual Positivo
	
	If !Empty(nTaxaConv /*FSP->FSP_VLCONV*/) .And. TMPFSL->FSL_MOEDA != FSP->FSP_MOEDA
	
		nValRet += (('TMPFSL')->FSL_VLRUNI * nHorRet) / nTaxaConv //FSP->FSP_VLCONV 
		
	Else
	
		nValRet += ('TMPFSL')->FSL_VLRUNI * nHorRet
	
	EndIf

	TMPFSL->(DbSkip())
	
Enddo

TMPFSL->(DbCloseArea())

If !Empty(cDistrib) //Fatura passa distribuição, se houver

	FTN->(DbSetOrder(1))
	
	// Faz a verificação de versão de distribuição de faturas válida para a data
	If FTN->(DbSeek(xFilial("FTN")+cDistrib))

		While !FTN->(Eof()) .and. FTN->FTN_FILIAL+FTN->FTN_CODIGO == xFilial("FTN")+cDistrib
		
			If FTN->FTN_VIGINI <= dDtFat .and. ;
				(Empty(FTN->FTN_VIGFIN) .or. FTN->FTN_VIGFIN >= dDtFat) .and. ;
				(Empty(FTN->FTN_VALIDA) .or. FTN->FTN_VALIDA >= dDtFat)
				
					cDistSeq := FTN->FTN_CODIGO + FTN->FTN_SEQUEN
					Exit
					
			EndIf
	
			FTN->(DbSkip())
			
		EndDo
		
		If !Empty(cDistSeq)
		
			FSN->(DbSetOrder(1))
			
			FSN->(DbSeek(xFilial('FSN')+cDistSeq))
			
			While !FSN->(Eof()) .And. FSN->FSN_FILIAL = xFilial('FSN') .And. FSN->(FSN_CODIGO+FSN_SEQUEN) == cDistSeq
			
				If FSN->FSN_CODCLI == cCodCli .And. FSN->FSN_LOJA == cLoja .And. FSN->FSN_TIPAPO $ '1|3'
				
					nValRet *= FSN->FSN_PERC / 100
					Exit
					
				EndIf
			
				FSN->(DbSkip())
				
			EndDo
		
		
		EndIf
		
	EndIf
	
EndIf

FSP->(RestArea(aAreaFSP))
RestArea(aArea)

Return nValRet