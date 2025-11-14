#include "protheus.ch"     
#include "gavm001.ch"
#include "gavm001a.ch" // Include com defines

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM001      ³Autor ³  Alexandre B. Silva  ³Data³ 27/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela para visualizacao e retificacao de pre-faturas        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
//ATENCAO: A rotina GVM001Ret também é utilizada pela rotina GAVM029 (retificacao de apontamentos fora de pre-fatura)
//         Cuidado ao fazer alteracoes (fonte e gavm001a.ch)

Function GAVM001

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {	{ "FSP_STATUS=='1'", "BR_AMARELO" },;
						{ "FSP_STATUS=='2'", "BR_VERDE" } ,;
				 		{ "FSP_STATUS=='3'", "BR_VERMELHO" },;
				 		{ "FSP_STATUS=='4'", "BR_PRETO" },;
				 		{ "FSP_STATUS=='5'", "BR_CINZA" },;
						{ "FSP_STATUS=='6'", "BR_AZUL"	} }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := 	{ 	{ STR0075, "AxPesqui",		0,	1, 0 },;		// "Pesquisar"
						{ STR0038, "GVM001Ret",		0,	2, 0 },;		// "Retificar"
						{ STR0077, "GVM001Leg",   	0,	8, 0 } } 		// "Legenda"
						
PRIVATE cCadastro := STR0020   //"Retificação de Pré-Faturas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(,,,,"FSP",,,,,,aCores)

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM001RET    ³Autor ³  Alexandre B. Silva  ³Data³ 27/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela para visualizacao e retificacao de pre-faturas        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GVM001RET(cAlias,nReg,nOpc)

Local aArea			:= BMKArea("SA1,SU5,FSL,FSI,FSR,FSP,FTP,FTX,FSC,FSB") // Array com a posição atual das áreas utilizadas
Local nOpcA			:= 0			// Variável de controle de confirmação do Dialogo principal

Local oDlgApo                 // Dialog principal da consulta

Local oPanelPFat               // Panel com informações da pré-fatura                                 

// Cliente e contato só são carregados quando for retificação de pre-fatura
Local cCliente		:= ""
Local cContato		:= ""

Local aObjPFat		:= Array(_PFTAMARRAY) // Array de objetos do panel de informação de totais
Local aTotPFat		:= Array(_PFTAMARRAY)

Local oPanelGet				// Painel para alinhar lado a lado as getdados

Local oPanelApo					// Painel para o folder com os apontamentos

Local oBtnBarApo					// Painel para os botões para apontamentos
Local oBtApVis						// Botão para visualização dos apontamentos (geral)
Local abVisual		:= { ; // Array com os blocos para visualizacao de apontamentos
								{ || If(ValType(oGetFSL)=="O",;
									(cCadastro := STR0009, ; // "Visualização de Honorários" 
									FSL->(DbGoTo(aRecsFSL[ oGetFSL:oBrowse:nAt ])), ; // Posiciona FSL
									AxVisual("FSL",FSL->(Recno()),2)),Nil) } , ;// Chama AxVisual para consulta
								{ || If(ValType(oGetFSI)=="O",;
									(cCadastro := STR0010, ; // "Visualização de Despesas"
									FSI->(DbGoTo(aRecsFSI[ oGetFSI:oBrowse:nAt ])), ; // Posiciona FSI
									AxVisual("FSI",FSI->(Recno()),2)),Nil) }, ; // Chama AxVisual para consulta
								{ || If(ValType(oGetFSR)=="O",;
									(cCadastro := STR0011, ; // "Visualização de Eventos Contratuais"
									FSR->(DbGoTo(aRecsFSR[ oGetFSR:oBrowse:nAt ])), ; // Posiciona FSR
									AxVisual("FSR",FSR->(Recno()),2)),Nil) } }// Chama AxVisual para consulta													

Local oBtApMAll					// Botão para marcação de todos os apontamentos (retificacao)
Local abMarkAll	:= { 	{ || GVM001Mark("FSL",oGetFSL,aHeaderFSL,2,1,,oOk,oNo)} , ;
								{ || GVM001Mark("FSI",oGetFSI,aHeaderFSI,2,1,,oOk,oNo) } } // Array para chamada da funão de marcação

Local oBtApInv						// Botão para inversão de marcação (retificacao)
Local abInvMark	:= { 	{ || GVM001Mark("FSL",oGetFSL,aHeaderFSL,3,1,,oOk,oNo)} , ;
								{ || GVM001Mark("FSI",oGetFSI,aHeaderFSI,3,1,,oOk,oNo) } } // Array para chamada da funçaõ de inversão

Local oBtApRetif					// Botão para abrir a tela de retificação
Local abRetif		:= { 	{ || GVM001Reti("FSL",oGetFSL,aHeaderFSL,aRecsFSL,aHeaderFS8,aColsFS8,aTotPFat,oOk,oNo) } , ; // Chama retificação para honorários
								{ || GVM001Reti("FSI",oGetFSI,aHeaderFSI,aRecsFSI,aHeaderFS8,aColsFS8,aTotPFat,oOk,oNo) } } // Chama retificação para despesas

Local oBtApGlob					// Botão para retificação por valor no total da pré-fatura
Local abApGlob		:= { 	{ || GVM001ApGl("FSL",oGetFSL,aHeaderFSL,aHeaderFS8,aColsFS8,aTotPFat,oNo) } , ;
								{ || GVM001ApGl("FSI",oGetFSI,aHeaderFSI,aHeaderFS8,aColsFS8,aTotPFat,oNo) } }

Local oBtApAdia					// Botão para abrir a tela de adiamentos
Local abAdia		:= { 	{ || If(GVM001Adia("FSL",oGetFSL,aHeaderFSL,oOk,oNo)==1,; // Chama adiamento para honorários
											(Eval(bAtuRet),Eval(bGrava,.T.), Eval(bCarga), Eval(bAtuRet)),Nil) } , ; // Se for confirmado, faz recarga de apontamentos
								{ || If(GVM001Adia("FSI",oGetFSI,aHeaderFSI,oOk,oNo)==1,;  // Chama adiamento para despesas
											(Eval(bAtuRet),Eval(bGrava,.T.), Eval(bCarga), Eval(bAtuRet)),Nil) } } // Se for confirmado, faz recarga de apontamentos
											
Local oBtApNarra					// Botão para abrir a tela de edição de narrativas
Local abApNarra	:= { 	{ || GVM001Narr("FSL",oGetFSL,aHeaderFSL) },; // Honorarios
								{ || GVM001Narr("FSI",oGetFSI,aHeaderFSI) } } // Despesas
								
Local oBtApGrava					// Botão para gravar as retificações
Local oBtApPesq					// Botão para pesquisar apontamentos
Local oBtExcel						// Botão para exportar getdados de apontamentos para o Excel
Local bBtExcel	:= {|| If(oFolderApo:nOption==_POSGETFSL,DlgToExcel({ {"GETDADOS",STR0109,oGetFSL:aHeader,oGetFSL:aCols}}),; // "Apontamentos de Honorários"
									If(oFolderApo:nOption==_POSGETFSI,DlgToExcel({ {"GETDADOS",STR0110,oGetFSI:aHeader,oGetFSI:aCols}}),; // "Apontamentos de Despesas"
										DlgToExcel({ {"GETDADOS",STR0111,oGetFSR:aHeader,oGetFSR:aCols}})))} // "Apontamentos de Eventos"

Local oFolderApo         		// Folder com os apontamentos
Local aPages 		:= {"FSL","FSI","FSR"} 		// Array das Pastas do Folder
Local aTitles 		:= {STR0004,STR0006,STR0008}	// Array dos Títulos das pastas do Folder: "Honorários"/"Despesas"/"Eventos Contratuais"

Local aHeaderFSL 	:= {}			// aHeader da tabela FSL
Local aColsFSL		:= {}      	// aCols da tabela FSL
Local aRecsFSL		:= {}			// Array com os Recnos da FSL
Local oGetFSL						// Objeto GetDados do FSL

Local aHeaderFSI 	:= {}			// aHeader da tabela FSI
Local aColsFSI		:= {}     	// aCols da tabela FSI
Local aRecsFSI		:= {}			// Array com os Recnos da FSI
Local oGetFSI						// Objeto GetDados do FSI

Local aHeaderFSR 	:= {}			// aHeader da tabela FSR
Local aColsFSR		:= {}     	// aCols da tabela FSR
Local aRecsFSR		:= {}			// Array com os Recnos da FSR
Local oGetFSR           		// Objeto GetDados do FSR

Local oFolderRet         		// Folder com as retificações
Local oPanelRet					// Painel para a GetDados com as Retificações
Local oBtnBarRet					// Painel para os botões para retificações
Local oBtRetMAll					// Botão para marcação de todos as retificações
Local oBtRetInv					// Botão para inversão de marcação (retificacao)
Local oBtRevRet					// Botão para reversão de retificações
Local oBtCancAdi					// Botão para cancelamento de adiamento

Local aHeaderFS8 	:= {}			// aHeader da tabela FS8
Local aColsFS8		:= {}     	// aCols da tabela FS8
Local aRecsFS8		:= {}			// Array com os Recnos da FS8
Local oGetFS8           		// Objeto GetDados do FS8

Local abCancAdi		:= { 	{ || If(GVM001Cadi("FSL",oGetFS8,aHeaderFS8,oGetFSL,aHeaderFSL),; // Chama adiamento para honorários
											(Eval(bAtuRet),Eval(bGrava,.T.), Eval(bCarga), Eval(bAtuRet)),Nil) } , ; // Se for confirmado, faz recarga de apontamentos
									{ || If(GVM001Cadi("FSI",oGetFS8,aHeaderFS8,oGetFSI,aHeaderFSI),;  // Chama adiamento para despesas
											(Eval(bAtuRet),Eval(bGrava,.T.), Eval(bCarga), Eval(bAtuRet)),Nil) } } // Se for confirmado, faz recarga de apontamentos


Local bWhenGDFS8	:= { || ValType(oGetFS8:aCols[1][1])=="O" } // When para liberação de GetDados e Botões de Retificação

// Bloco que faz a chamada para gravação de apontamentos e retificações 
Local bGrava		:= { | _lAtu| GVM001Grv(	oGetFSL,aColsFSL,aHeaderFSL,aRecsFSL, ;
															oGetFSI,aColsFSI,aHeaderFSI,aRecsFSI, ;
															oGetFSR,aColsFSR,aHeaderFSR,aRecsFSR, ;								
															oGetFS8,aColsFS8,aHeaderFS8,aRecsFS8, _lAtu, ;
															aTotPFat, oNo) }

// Bloco que faz a chamada para recarga de apontamentos e retificações para a memória
Local bCarga		:= { || 	GVM001Carg (aHeaderFSL, aColsFSL, aRecsFSL, ;
									aHeaderFSI, aColsFSI, aRecsFSI, ;
									aHeaderFSR, aColsFSR, aRecsFSR, ;
									aColsFS8, aHeaderFS8, aRecsFS8, ;
									aTotPFat, oNo ) }

// Bloco que faz a chamada para atualização de tela de retificacao
Local bAtuRet 		:= { ||GVM001AtRt( aPages[oFolderApo:nOption], oFolderApo:nOption, oFolderApo, ; // Alias atual, aba atual, obj. folder
													If(oFolderApo:nOption==_POSGETFSL,oGetFSL,;
														If(oFolderApo:nOption==_POSGETFSI,oGetFSI,oGetFSR)),; // objeto get atual
													If(oFolderApo:nOption==_POSGETFSL,aHeaderFSL,;
														If(oFolderApo:nOption==_POSGETFSI,aHeaderFSI,aHeaderFSR)),; // aheader atual
													oGetFS8, aHeaderFS8, aColsFS8, aObjPFat) } // obj. get, aheader e acols de retificacoes

Local cTitulo 		:= STR0001  // "Retificação de Apontamentos" -- Título da janela
Local cCadAnt		:= cCadastro // Guarda valor anterior da variável PRIVATE cCadastro

Local aSize := MsAdvSize( .T. , SetMDIChild() ) // Definicao de coordenadas para apresentacao do Dialog

Local oOk    		:= LoadBitmap( GetResources(),"LBTIK" ) // Marcado
Local oNo    		:= LoadBitmap( GetResources(),"LBNO"  ) // Desmarcado

Local aImpostos		:= {} // Array utilizado para chamada da função de cálculo de impostos

Local nIndBtn		:= 0 // Variavel auxiliar para indicar posicoes dos botoes 

Local lGVM001RT		:= ExistBlock("GVM001RT") // Ponto de entrada para permitir retificacao da prefatura
Local lRetPE		:= .T. // Retorno padrao do ponto de entrada

Private lMemRetif	:= .F. // PRIVATE para definir se existem ou não apontamentos pendentes na memória

// Array que guarda o "Link" entre o aCols do Objeto GetDados e o aCols de retificação, para poder atualizar a base
Private aLinkRet	:= {}

// Private para indicar se é uma retificação de pre-faturas ou de apontamentos individuais
Private lRetPreFat	:= (cAlias == "FSP") 

If lRetPreFat 
                           	
	If !FSP->FSP_STATUS$"1|2|4"

		MsgStop(STR0105) // "Não é possível retificar a Pré-Fatura, pois a mesma não está em aberto."
		Return Nil
		
	ElseIf lGVM001RT // Existe ponto de entrada
	
		lRetPE := ExecBlock("GVM001RT",.F.,.F.)
		
		If ValType(lRetPE) == "L" .And. !lRetPE
		
			Return Nil
			
		EndIf
	
	EndIf
		
EndIf

DEFINE FONT oFont1 NAME "Arial" BOLD SIZE 15,0
DEFINE FONT oFont2 NAME "Arial" BOLD ITALIC SIZE 15,0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Dialog Principal                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlgApo TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL 

// Define nomes de cliente e contato, se for retificacao de pre-fatura
If lRetPreFat

	SA1->(DbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+FSP->FSP_CODCLI+FSP->FSP_LOJA))
	cCliente := SA1->A1_NREDUZ
	
	SU5->(DbSetOrder(1))
	SU5->(DbSeek(xFilial("SU5")+FSP->FSP_CONTAT))	
	cContato := SU5->U5_CONTAT
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Folder de Apresentação dos Apontamentos          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Panel que vai conter as GetDados
oPanelGet := TPanel():New(,,,oDlgApo, NIL, .T., .F., NIL, NIL, , , .T., .F. ) 

// Panel que vai conter os botões e o objeto tfolder
oPanelApo := TPanel():New(C(01),C(01),,oPanelGet, NIL, .T., .F., NIL, NIL,C(240) ,C(150) , .T., .F. ) 

// ToolBar para os botôes de apontamentos

oBtnBarApo := TBar():New( oPanelApo, 50, 45, .T., , , , )

nIndBtn := 0
// Botão para visualizar o apontamento selecionado
DEFINE BUTTON oBtApVis OF oBtnBarApo RESOURCE "vernota" ;
	ACTION Eval(abVisual[oFolderApo:nOption]) ADJUST  ;
	TOOLTIP STR0031 PROMPT STR0030 AT ++nIndBtn  // "Visualiza o apontamento selecionado"##"Visual"

// Botão para marcar/desmarcar todos os registros de apontamentos
DEFINE BUTTON oBtApMall OF oBtnBarApo RESOURCE "CHECKED" ;
	ACTION Eval(abMarkAll[oFolderApo:nOption]) ADJUST WHEN oFolderApo:nOption != _POSGETFSR;
	TOOLTIP STR0027 PROMPT STR0026 AT ++nIndBtn // "Marca / Desmarca Todos os Apontamentos"##"Todos"

// Botão para inverter a marcação dos registros de apontamentos
DEFINE BUTTON oBtApInv OF oBtnBarApo RESOURCE "DESTINOS" ;
	ACTION Eval(abInvMark[oFolderApo:nOption]) ADJUST WHEN oFolderApo:nOption != _POSGETFSR;
	TOOLTIP STR0029 PROMPT STR0028 AT ++nIndBtn // "Inverte a Marcação"##"Inverter"

// Botão para abrir a tela de retificacoes
DEFINE BUTTON oBtApRetif OF oBtnBarApo RESOURCE "LJPRECO" ;
	ACTION (Eval(abRetif[oFolderApo:nOption]), Eval(bAtuRet) ) ADJUST ;
	WHEN oFolderApo:nOption != _POSGETFSR ;
	TOOLTIP STR0039 PROMPT STR0038 AT ++nIndBtn // "Aplica Retificações."##"Retificar"

If lRetPreFat

// Botao de retificacao global temporariamente desabilitado
// para verificacao de funcionalidade real (necessidade ou nao de existir)
// devido a alteracao na retificacao normal, que ganhou a opcao de ser individual ou proporcional
// para os apontamentos selecionados
/*
	// Botão para abrir a tela de retificação global (sobre o total da pre-fatura)
	DEFINE BUTTON oBtApGlob OF oBtnBarApo RESOURCE "GEOROTA" ;
		ACTION (Eval(abApGlob[oFolderApo:nOption]), Eval(bAtuRet) ) ADJUST ;
		WHEN oFolderApo:nOption != _POSGETFSR ;
		TOOLTIP STR0092 PROMPT STR0093 AT ++nIndBtn // "Retificação Global"###"Global"
*/
	// Botão para abrir a tela de abatimento suplementar
	DEFINE BUTTON oBtApAbSup OF oBtnBarApo RESOURCE "BUDGETY" ;
		ACTION (GVM001AbSu(aTotPFat), Eval(bAtuRet) ) ADJUST ;
		TOOLTIP STR0094 PROMPT STR0095 AT ++nIndBtn // "Abatimento Suplementar"###"Ab.Supl."
		
EndIf

// Botão para abrir a tela de adiamentos
DEFINE BUTTON oBtApAdia OF oBtnBarApo RESOURCE "btcalend" ;
	ACTION Eval(abAdia[oFolderApo:nOption]) ADJUST ;
	WHEN oFolderApo:nOption != _POSGETFSR .and. !lMemRetif;
	TOOLTIP STR0060 PROMPT STR0114 AT ++nIndBtn // "Adia o(s) apontamento(s)."##"Adiar"

// Botão para abrir a tela de edição de narrativas
DEFINE BUTTON oBtApNarra OF oBtnBarApo RESOURCE "EDIT" ;
	ACTION Eval(abApNarra[oFolderApo:nOption]) ADJUST WHEN oFolderApo:nOption != _POSGETFSR ;
	TOOLTIP STR0034 PROMPT STR0033 AT ++nIndBtn // "Edita as Narrativas do Apontamento."##"Narrat."

// Botão para efetivar a gravação das retificações
DEFINE BUTTON oBtApGrava OF oBtnBarApo RESOURCE "SALVAR" ;
	ACTION (	Eval(bAtuRet), ;
				Eval(bGrava, .T.), ;
				Eval(bAtuRet) ) ;
	ADJUST WHEN lMemRetif TOOLTIP STR0069 PROMPT STR0068 AT ++nIndBtn // "Grava as retificações efetuadas."##"Salvar"

// Botão para pesquisar apontamentos
DEFINE BUTTON oBtApPesq OF oBtnBarApo RESOURCE "PESQUISA" ;
	ACTION GDSeek(	If(oFolderApo:nOption == _POSGETFSL, ;
							oGetFSL, ;
							If(oFolderApo:nOption == _POSGETFSI, ;
								oGetFSI,;
								oGetFSR) ), ;
						STR0075, ; // Pesquisar
						If(oFolderApo:nOption == _POSGETFSL,;
							aHeaderFSL, ;
							If(oFolderApo:nOption == _POSGETFSI, ;
								aHeaderFSI,;
								aHeaderFSR) ), ;
						If(oFolderApo:nOption == _POSGETFSL,;
							oGetFSL:aCols, ;
							If(oFolderApo:nOption == _POSGETFSI, ;
								oGetFSI:aCols,;
								oGetFSR:aCols) ) ) ;
	ADJUST TOOLTIP STR0076 PROMPT STR0075 AT ++nIndBtn // "Pesquisa apontamentos"##"Pesquisar"
		
// Botao de exportacao para Excel
DEFINE BUTTON oBtExcel OF oBtnBarApo RESOURCE "PMSEXCEL" ;
	ACTION Eval(bBtExcel) ADJUST TOOLTIP STR0112 PROMPT STR0113 AT ++nIndBtn // "Exportar para Excel"##"Excel"

// Folder com as abas de apontamentos
oFolderApo 	:= TFolder():New(,,aTitles,aPages,oPanelApo,,,, .T., .F.,1,316,)

// Seta atualizacao de tela quando muda de aba
//oFolderApo:bSetOption	:= { |_nAba|, GVM001AtRt( aPages[_nAba], _nAba, oFolderApo, ;
//																	If(_nAba==_POSGETFSL,oGetFSL,	If(_nAba==_POSGETFSI,oGetFSI,oGetFSR)),;
//																	If(_nAba==_POSGETFSL,aHeaderFSL,	If(_nAba==_POSGETFSI,aHeaderFSI,aHeaderFSR)),;
//																	oGetFS8, aHeaderFS8, aColsFS8, aObjPFat) }

// Faz o alinhamento dos paineis
AlignObject( oPanelApo, { oFolderApo }, 2, 1,{100,500})

// Chama a funçaõ para carregar aHeader e aCols de apontamentos e retificações
Eval(bCarga)

If Len(aColsFSL) > 0 // Se houver registros para a pré-fatura, atualiza dados para o folder

	oGetFSL	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
													, , , ,oFolderApo:aDialogs[_POSGETFSL],aHeaderFSL,aColsFSL)

	// Marca/desmarca item no double click
	oGetFSL:oBrowse:blDblClick	:= { || GVM001Mark("FSL",oGetFSL,aHeaderFSL,1,1,,oOk,oNo) }

	// Seta atualizaçao de retificacoes
	oGetFSL:oBrowse:bChange	:= { || oFolderApo:SetOption(_POSGETFSL) }

	// Faz o alinhamento da GetDados com a pasta do folder
	AlignObject( oFolderApo:aDialogs[_POSGETFSL]:oWnd ,{oGetFSL:oBrowse},1,,{100} )

Else // Se não houver registros, desativa a aba do folder

	oFolderApo:aDialogs[_POSGETFSL]:lActive := .F.

EndIf

If Len(aColsFSI) > 0 // Se houver registros para a pré-fatura, atualiza dados para o folder

	oGetFSI    := MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
													, , , ,oFolderApo:aDialogs[_POSGETFSI],aHeaderFSI,aColsFSI)          

	// Marca/desmarca item no double click
	oGetFSI:oBrowse:blDblClick	:= { || GVM001Mark("FSI",oGetFSI,aHeaderFSI,1,1,,oOk,oNo) }
	                                   
	// Seta atualizaçao de retificacoes	
	oGetFSI:oBrowse:bChange	:= { || oFolderApo:SetOption(_POSGETFSI) }

	// Faz o alinhamento da GetDados com a pasta do folder
	AlignObject( oFolderApo:aDialogs[_POSGETFSI]:oWnd ,{oGetFSI:oBrowse},1,,{100} )

Else // Se não houver registros, desativa a aba do folder

	oFolderApo:aDialogs[_POSGETFSI]:lActive := .F.

EndIf												

If Len(aColsFSR) > 0 // Se houver registros para a pré-fatura, atualiza dados para o folder

	oGetFSR    := MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
													, , , ,oFolderApo:aDialogs[_POSGETFSR],aHeaderFSR,aColsFSR)
													
	// Faz o alinhamento da GetDados com a pasta do folder
	AlignObject( oFolderApo:aDialogs[_POSGETFSR]:oWnd ,{oGetFSR:oBrowse},1,,{100}) 
	
Else// Se não houver registros, desativa a aba do folder

	oFolderApo:aDialogs[_POSGETFSR]:lActive := .F.

EndIf																								

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Painel de Apresentação das Retificações          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Panel que vai conter os botões e o objeto tfolder
oPanelRet := TPanel():New(C(01),C(240),,oPanelGet, NIL, .T., .F., NIL, NIL,C(148) ,C(150) , .T., .F. ) 

// ToolBar para os botôes de apontamentos
oBtnBarRet := TBar():New( oPanelRet, 50, 45, .T., , , , )

nIndBtn := 0
// Botão para marcar/desmarcar todos os registros de retificações
DEFINE BUTTON oBtRetMall OF oBtnBarRet RESOURCE "CHECKED" ;
	ACTION GVM001Mark("FS8",oGetFS8,aHeaderFS8,2,1,GDFieldPos("FS8_ORIGEM",aHeaderFS8),oOk,oNo) ADJUST ;
	WHEN Eval(bWhenGDFS8);
	TOOLTIP STR0027 PROMPT STR0026 AT ++nIndBtn // "Marca / Desmarca Todos os Registros"##"Todos"

// Botão para inverter a marcação das retificaões
DEFINE BUTTON oBtRetInv OF oBtnBarRet RESOURCE "DESTINOS" ;
	ACTION GVM001Mark("FS8",oGetFS8,aHeaderFS8,3,1,GDFieldPos("FS8_ORIGEM",aHeaderFS8),oOk,oNo) ADJUST ;
	WHEN Eval(bWhenGDFS8);
	TOOLTIP STR0029 PROMPT STR0028 AT ++nIndBtn // "Inverte a Marcação"##"Inverter"

DEFINE BUTTON oBtRevRet OF oBtnBarRet RESOURCE "ALT_CAD" ;
	ACTION ( GVM001RvRt(	aPages[oFolderApo:nOption],;
								oGetFS8,aHeaderFS8,;
								If(oFolderApo:nOption == _POSGETFSL,oGetFSL,oGetFSI),;
								If(oFolderApo:nOption == _POSGETFSL,aHeaderFSL,aHeaderFSI),;
								aTotPFat, oOk,oNo ), ;
				Eval(bAtuRet) ) ADJUST ;
	WHEN Eval(bWhenGDFS8)  ;
	TOOLTIP STR0053 PROMPT STR0052 AT ++nIndBtn // "Reverte a retificação" ## "Reverter"

DEFINE BUTTON oBtCancAdi OF oBtnBarRet RESOURCE "btcalend" ;
	ACTION Eval(abCancAdi[oFolderApo:nOption]) ADJUST ;
	WHEN Eval(bWhenGDFS8) .and. !lMemRetif;
	TOOLTIP STR0071 PROMPT STR0070 AT ++nIndBtn // "Cancela o adiamento" ## "Canc.Ad."
							
// Folder com as retificações
oFolderRet 	:= TFolder():New(,,{STR0115},{"HEADER"},oPanelRet,,,, .T., .F.,1,316,) // "Retificações"

AlignObject( oPanelRet, { oFolderRet }, 2, 1,{100,500})

// Cria GetDados de Retificações (sempre cria, depois faz a filtragem por apontamentos)
oGetFS8    := MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderRet:aDialogs[1],aHeaderFS8,aColsFS8)
													
// Seta atualizacao de tela quando muda de aba
oFolderApo:bSetOption	:= { |_nAba|, GVM001AtRt( aPages[_nAba], _nAba, oFolderApo, ;
																	If(_nAba==_POSGETFSL,oGetFSL,	If(_nAba==_POSGETFSI,oGetFSI,oGetFSR)),;
																	If(_nAba==_POSGETFSL,aHeaderFSL,	If(_nAba==_POSGETFSI,aHeaderFSI,aHeaderFSR)),;
																	oGetFS8, aHeaderFS8, aColsFS8, aObjPFat) }
// Marca/desmarca item no double click
oGetFS8:oBrowse:blDblClick	:= { || GVM001Mark("FS8",oGetFS8,aHeaderFS8,1,1,GDFieldPos("FS8_ORIGEM",aHeaderFS8),oOk,oNo) }

// Só libera a getdados se houver retificações para o apontamento selecionado
oGetFS8:oBrowse:bWhen	:= bWhenGDFS8

// Faz o alinhamento da GetDados com a pasta do folder
AlignObject( oFolderRet:aDialogs[1]:oWnd ,{oGetFS8:oBrowse},1,,{100})

// Faz o alinhamento das GetDados lado a lado
AlignObject( oPanelGet ,{oPanelApo,oPanelRet},2,1,{50,300})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Painel de Visualização dos Dados da Pre-Fatura   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oPanelPFat  := TPanel():New(,,,oDlgApo, NIL, .T., .F., NIL, NIL, , , .T., .F. )

If lRetPreFat

	@ 01,01 TO 15,380 OF oPanelPFat PIXEL // "Dados Principais"
	
	@ 05,005 SAY STR0017 FONT oFont1 SIZE 30,10 OF oPanelPFat PIXEL // "Pré-Fatura :"
	@ 05,040 SAY FSP->FSP_NUMPFA + " - " + dtoc(FSP->FSP_DATA) COLOR CLR_BLUE FONT oFont2 SIZE 50,10 OF oPanelPFat PIXEL
	
	@ 05,095 SAY STR0018 FONT oFont1 SIZE 30,10 OF oPanelPFat PIXEL // "Cliente :"
	@ 05,120 SAY FSP->FSP_CODCLI + " " + FSP->FSP_LOJA + " - " + cCliente COLOR CLR_BLUE FONT oFont2 SIZE 130,10 OF oPanelPFat PIXEL
	
	@ 05,255 SAY STR0019 FONT oFont1 SIZE 30,10 OF oPanelPFat PIXEL // "Contato :"
	@ 05,280 SAY FSP->FSP_CONTAT +  " - " + cContato COLOR CLR_BLUE FONT oFont2 SIZE 130,10 OF oPanelPFat PIXEL

EndIf

@ 17,001 TO 58,380 LABEL STR0021 COLOR CLR_RED OF oPanelPFat PIXEL // "Valores"

@ 22,005 SAY STR0012 FONT oFont1 SIZE 40,10 OF oPanelPFat PIXEL // "Saldo Atual    : "
aObjPFat[_PFTOTATU] := TSay():New(022,050,{ || aTotPFat[_PFTOTATU]},oPanelPFat,PesqPict("FSP","FSP_VLRHON"),;
								oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)

@ 32,005 SAY STR0013 FONT oFont1 SIZE 40,10 OF oPanelPFat PIXEL // "Saldo Previsto : "
aObjPFat[_PFTOTPREV] := TSay():New(032,050,{ || aTotPFat[_PFTOTPREV]},oPanelPFat,PesqPict("FSP","FSP_VLRHON"),;
								oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)
								
@ 21,110 SAY STR0022 FONT oFont1 SIZE 50,10 OF oPanelPFat PIXEL // "Apont. Honorários :"
aObjPFat[_PFTOTHONO] := TSay():New(021,165,{ || aTotPFat[_PFTOTHONO]},oPanelPFat,PesqPict("FSP","FSP_VLRHON"),;
								oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)
								
@ 31,110 SAY STR0023 FONT oFont1 SIZE 50,10 OF oPanelPFat PIXEL // "Apont. Despesas :"
aObjPFat[_PFTOTDESP] := TSay():New(031,165,{ || aTotPFat[_PFTOTDESP]},oPanelPFat,PesqPict("FSP","FSP_VLDESP"),;
								oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)

@ 41,110 SAY STR0024 FONT oFont1 SIZE 50,10 OF oPanelPFat PIXEL // "Ev. Contratuais :"
aObjPFat[_PFTOTEVEN] := TSay():New(041,165,{ || aTotPFat[_PFTOTEVEN]},oPanelPFat,PesqPict("FSP","FSP_VLEVCO"),;
								oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)
								
If lRetPreFat

	@ 51,110 SAY STR0025 FONT oFont1 SIZE 50,10 OF oPanelPFat PIXEL // "Calc. S/ Cond.Fin.:"
	aObjPFat[_PFTOTCFIN] := TSay():New(051,165,{ || aTotPFat[_PFTOTCFIN]},oPanelPFat,PesqPict("FSP","FSP_VLRCFI"),;
									oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)
									
EndIf

@ 21,215 SAY STR0014 FONT oFont1 SIZE 50,10 OF oPanelPFat PIXEL // "Acréscimos  : "
aObjPFat[_PFTOTACRE] := TSay():New(021,270,{ || aTotPFat[_PFTOTACRE]},oPanelPFat,PesqPict("FSP","FSP_VLRHON"),;
								oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)

@ 31,215 SAY STR0015 FONT oFont1 SIZE 50,10 OF oPanelPFat PIXEL  // "Decréscimos : "
aObjPFat[_PFTOTDECR] := TSay():New(031,270,{ || aTotPFat[_PFTOTDECR]},oPanelPFat,PesqPict("FSP","FSP_VLRHON"),;
								oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)

@ 41,215 SAY STR0016 FONT oFont1 SIZE 50,10 OF oPanelPFat PIXEL  // "Adiamentos  : "
aObjPFat[_PFTOTADIA] := TSay():New(041,270,{ || aTotPFat[_PFTOTADIA]},oPanelPFat,PesqPict("FSP","FSP_VLRHON"),;
								oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)

If lRetPreFat

	@ 51,215 SAY STR0097 FONT oFont1 SIZE 50,10 OF oPanelPFat PIXEL  // "Abat.Suplem.: "
	aObjPFat[_PFTOTABSU] := TSay():New(051,270,{ || aTotPFat[_PFTOTABSU]},oPanelPFat,PesqPict("FSP","FSP_VLRHON"),;
									oFont2,.F.,.T.,.F.,.T. ,CLR_BLUE ,	,40,10)
									
EndIf

// Faz o alinhamento do Painel e do Folder no Dialog principal
AlignObject( oDlgApo, {oPanelPFat, oPanelGet },1,2,{120,200})

// Atualiza tela de retificações com os dados iniciais
Eval(bAtuRet) 

ACTIVATE MSDIALOG oDlgApo ON INIT EnchoiceBar( oDlgApo, { || nOpcA := 1, Eval(bAtuRet), oDlgApo:End() }, ;
																			{ || If(lMemRetif,;// Verifica se há retificacoes pendentes
																						If(MsgYesNo(STR0067),oDlgApo:End(),; //"Existem retificações pendentes em memória. Confirma a saída sem gravação?"
																							Nil),;
																					oDlgApo:End()) },,)

If nOpcA == 1 .and. lMemRetif // Confirmou e há retificações pendentes de gravação

	Eval(bGrava,.F.)
			
EndIf

BMKArea(aArea) // Restaura áreas utilizadas
cCadastro := cCadAnt // Restaura variável PRIVATE cCadastro

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001Mark³ Autor ³ Alexandre B. Silva           ³ Data ³ 03/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Marca/desmarca/inverte marcação do acols                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001Mark(cAlias,oObjGet,aHeadGet,nTipo,nPos,nPosOrig,oOk,oNo)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAlias	=> Alias da GetDados
					oObjGet 	=> Objeto da GetDados       
					aHeadGet	=> aHeader da GetDados
					nTipo		=> 1=Marcação simples,2=Marca/Desmarca tudo,3=Inverte marcação
					nPos		=> Posicao do campo de marcaçao na getdados (default = 1)
					nPosOrig	=> Posicao do campo de origem na GetDados (apenas para FS8, default = 0)
					oOk		=> BitMap de marcação
					oNo		=> BitMap de não marcado
/*/                                                                              
Static Function GVM001Mark(cAlias,oObjGet,aHeadGet,nTipo,nPos,nPosOrig,oOk,oNo)

Local nPosDelete	:= Len(aHeadGet)+1
Local nPosSaldo		:= GDFieldPos(cAlias+"_SALDO",aHeadGet) // Posicao do saldo na GetDados
Local nLinha		:= oObjGet:oBrowse:nAt

DEFAULT nPos		:= 1                                                                  
DEFAULT nPosOrig	:= 0

Static lMarca		:= .F.            

If ValType(oObjGet) != "U"

	Do Case
	
		Case 	nTipo == 1 .and. ; // Marcaçao individual
				(nPosSaldo == 0 .or. oObjGet:aCols[nLinha][nPosSaldo] > 0.00) .and. ;// Tem saldo (FSL e FSI)
				(nPosOrig == 0 .or. Empty(oObjGet:aCols[nLinha][nPosOrig])) .and. ;// não tem origem (p/ FS8)
				!aTail(oObjGet:aCols[nLinha]) // Linha não deletada
	
			oObjGet:aCols[nLinha][nPos] := If(oObjGet:aCols[nLinha][nPos] == oOk, oNo, oOk)
		
		Case nTipo == 2 // Marca/desmarca todos
		
		   lMarca := !lMarca
		   
		   aEval(oObjGet:aCols, { |_x| _x[nPos] := If((nPosOrig==0 .or. Empty(_x[nPosOrig])) .and. ; // Não tem origem (FS8)
														   			(nPosSaldo == 0 .or. _x[nPosSaldo] > 0.00) .and. ; // Tem saldo (FSL e FSI)
														   			!aTail(_x), ; // Linha não deletada
		   																If(lMarca,oOk,oNo),oNo) } )
		
		Case nTipo == 3 // Inverte marcação
		
			aEval(oObjGet:aCols, { |_x| _x[nPos] := If((nPosOrig==0 .or. Empty(_x[nPosOrig])) .and. ; // Não tem origem (FS8)
																   	(nPosSaldo == 0 .or. _x[nPosSaldo] > 0.00) .and. ; // Tem saldo (FSL e FSI)
																   	!aTail(_x), ; // Linha não deletada
																			If(_x[nPos]==oOk,oNo,oOk),oNo ) } )
		
	EndCase
	
	oObjGet:oBrowse:Refresh()
	
EndIf

Return Nil                                                                       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001AtRt³ Autor ³ Alexandre B. Silva           ³ Data ³ 03/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza tela de retificações                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001AtRt(cAlias,nDest,oFolder,oGetApo,oGetRet,aHeadRet,aColsRet,aObjPFat) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAlias	=> Alias da aba (aPage)
					nDest		=> Número da Aba a ser ativada
					oFolder	=> Objeto Folder que contém as GetDados
					oGetApo 	=> Objeto da GetDados de Apontamentos
					aHeadApo	=> aHeader da GetDados de Apontamentos
					oGetRet	=> Objeto da GetDados de Retificações
					aHeadRet	=> aHeader da GetDados de Retificaões
					aColsRet	=> aCols original das retificações  
					aObjPFat	=> array de objetos de totalizaçao (apenas para refresh()
/*/                                                       
Static Function GVM001AtRt(cAlias, nDest, oFolder, oGetApo, aHeadApo, oGetRet, aHeadRet, aColsRet, aObjPFat)

Local lRet			:= .T.
Local nLenRet		:= Len(aHeadRet)+1
Local nPosAlias		:= GDFieldPos("FS8_ALIAS",aHeadRet)
Local nPosIdPai		:= GDFieldPos("FS8_IDPAI",aHeadRet)              
Local nPosMSIden	:= GDFieldPos(cAlias+"_MSIDEN",aHeadApo)
Local cMSIden		:= ""
Local aColsTmp		:= {}

If ValType(oGetApo)=="O"

	If cAlias != "FSR" // Não aplicavel para eventos

		cMSIden 	:= oGetApo:aCols[oGetApo:oBrowse:nAt][nPosMSIden]
		
		If Len(aLinkRet) > 0 // Se há registros anteriores
		
			// Atualiza aCols de retificação com os dados em tela
			aEval(aLinkRet, { | _x, _y | aColsRet[_x] := aClone(oGetRet:aCols[_y]) } )
			
			aLinkRet	:= {} // Esvazia Link
			
		EndIf
		
		aEval(aColsRet, { |_x,_y| If(_x[nPosAlias]+_x[nPosIdPai] == cAlias+cMSIden,; // Se a Retificação pertence ao apontamento atual
										(aAdd(aColsTmp,aClone(_x)), ; // Cria Novo elemento no array auxiliar
										 aAdd(aLinkRet,_y) ), ; // Adiciona posição ao array de "link"
										Nil) } ) // Se não pertencer, não faz nada
	
	EndIf

	If Len(aColsTmp) == 0 // Se não há retificações pre-existentes
	                     
		aAdd(aColsTmp,Array(nLenRet)) // Carrega um array vazio para apresentação
		aColsTmp[1][nLenRet] := .F. // Não marca como deletado
		aLinkRet := {}
	
	EndIf
	
	aEval(aObjPFat, { | _oObj | If(ValType(_oObj)=="O",_oObj:Refresh(),Nil) } ) // Refresh dos totais de pre-fatura
	
	oFolder:nOption := nDest // Atualiza número da aba atual do Folder
	
	oGetRet:aCols := aClone(aColsTmp) // Set aCols da GetDados de Retificação
	oGetRet:oBrowse:Refresh()	// Faz o refresh de tela
	oGetRet:oBrowse:SetFocus()
	
	oGetApo:oBrowse:Refresh()
	oGetApo:oBrowse:SetFocus() // Seta o foco para a GetDados de apontamentos
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001Narr³ Autor ³ Alexandre B. Silva           ³ Data ³ 03/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela para digitação das narrativas de apontamentos                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001Narr(oGetApo,aHeadApo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	oGetApo 	=> Objeto da GetDados de Apontamentos
					aHeadApo	=> aHeader da GetDados de Apontamentos
/*/                                                       
Static Function GVM001Narr(cAlias,oGetApo,aHeadApo)

Local lRet 			:= .T.
Local nPosNarrat	:= GDFieldPos(cAlias+"_NARRAT",aHeadApo) // Posicao da narrativa na getdados
Local oNarrat		// Objeto do memo de narrativa
Local cNarrat		:= ""
Local oDlgNarr		// Objeto do Dialog de Edição
Local oLbl1			// Objeto do Label de Narrativa
Local oLbl2			// Objeto do Label de Narrativa na Lingua
Local nOpcA			:= 0 // Variavel de controle da enchoicebar

If ValType(oGetApo) == "O"

	cNarrat := If(nPosNarrat!=0,oGetApo:aCols[oGetApo:oBrowse:nAt][nPosNarrat],"") // Carrega narrativa

	If nPosNarrat != 0 
	
		DEFINE MSDIALOG oDlgNarr TITLE STR0035 FROM  10, 10 TO 320,560 Of oMainWnd PIXEL //"Edição de Narrativas"
	
		If nPosNarrat != 0
		
			@ 020,005 SAY oLbl1 VAR STR0036 COLOR CLR_BLACK FONT oFont2 SIZE 100,50 Of oDlgNarr PIXEL //"Narrativa em Português: "
			@ 030,005 GET oNarrat VAR cNarrat Of oDlgNarr MEMO SIZE 250,050 HSCROLL PIXEL NO VSCROLL
			
		EndIf
		     
		ACTIVATE MSDIALOG oDlgNarr CENTERED ON INIT EnchoiceBar(oDlgNarr,	{ || nOpcA := 1, oDlgNarr:End() },;
		 						   									        	{ || nOpcA := 0, oDlgNarr:End() }) 	
	
		If nOpcA == 1
	
			If nPosNarrat != 0
			
				oGetApo:aCols[oGetApo:oBrowse:nAt][nPosNarrat] := cNarrat
			
			EndIf
			
			lMemRetif	:= .T.
				
		EndIf                                  
		
		oGetApo:oBrowse:Refresh()
	
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001Reti³ Autor ³ Alexandre B. Silva                       ³ Data ³ 03/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela para retificação dos apontamentos                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001Reti(cAlias,oGetApo,aHeadApo,aRecsApo,aHeadRet,aColsRet,aTotPFat,oOk,oNo)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAlias	=> Alias da aba (aPage)
					oGetApo 	=> Objeto da GetDados de Apontamentos
					aHeadApo	=> aHeader da GetDados de Apontamentos      
					aRecsApo => Recnos da GetDados de Apontamentos
					aHeadRet	=> aHeader da GetDados de Retificaões
					aColsRet	=> aCols original das retificações                          
					aTotPFat	=> array com os totalizadores de pre-fatura
					oOk		=> BitMap de Seleção (marcado)
					oNo		=> BitMap de Seleção (vazio) (para atualizar os Gets)
/*/                     
Static Function GVM001Reti(cAlias,oGetApo,aHeadApo,aRecsApo,aHeadRet,aColsRet,aTotPFat,oOk,oNo)

Local lRet			:= .T.
// Variáveis de tela
Local oDlgRet			// Objeto do Dialog de Retificacao
Local oLblCodCri 		// Objeto da Label do Critério de Retificação
Local oCodCri 			// Objeto do código do critério de retificação
Local cCodCri		:= Space(TamSx3("FSK_CODIGO")[1])	// Variável para armazenar o código do critério de retificação
Local oDescri			// Objeto da descrição do critério de retificação
Local cDescri		:= "" // Variável para armazenar a descrição do critério de retificação
Local oLblTipRet		// Objeto da Label do tipo de critério de retificação
Local oTipRet			// Objeto da descrição do tipo de critério de retificação ("FATURÁVEL/NÃO FATURÁVEL")
Local cTipRet		:= "" // Variável para armazenar a descrição do tipo de critério de retificação ("FATURÁVEL/NÃO FATURÁVEL")
Local oLblRet			// Objeto da Label de percentual a ser retificado
Local oPercRet			// Objeto do percentual a ser retificado
Local nPercRet		:= 0.00	// Variável para armazenar o percentual a ser retificado
Local oLblVlr			// Objeto da Label do valor a ser retificado   
Local oVlrRet			// Objeto do valor a ser retificao
Local nVlrRet		:= 0.00 // Variável para armazenar o valor a ser retificado
Local oLblQtdeH		// Objeto da Label da Qtde. de Horas a ser retificada (FSL)
Local cLblQtdeH		:= "" // Variável para armazenar o label de quantidade (horas ou não)
Local oQtdRet			// Objeto da Qtde. de Horas a ser retificada (FSL)
Local nQtdRet		:= 0.00 // Valor da Qtde. de Horas a ser retificada (FSL)
Local oLblGlob		// Objeto da label da combo box de retificacao individual/proporcional
Local oCbxGlob		// Objeto da combo box de retificacao individual/proporcional
Local cCbxGlob		:= "1" // Variavel de controle da combobox de retif. indiv./prop.
Local aCbxGlob		:= { STR0117,STR0116 } // Opções da combo de retif. indiv./prop. ##"Individualmente"//"Proporcionalmente"
Local oLblTot		// Objeto da label da combo box de retificacao individual/proporcional
Local oCbxTot		// Objeto da combo box de retificacao individual/proporcional
Local cCbxTot		:= "1" // Variavel de controle da combobox de retif. indiv./prop.
Local aCbxTot		:= { STR0046,STR0047 } // Opções da combo de retif. indiv./prop. ("Saldo","Total")

Local nQtdApo		:= 0 		// Quantidade de apontamentos selecionados
Local aApont		:= {}		// Array com as posições dos apontamentos selecionados
Local nValRet		:= 0.00 // Valor real da retificação (qtde.)
Local nValAux		:= 0.00 // Var. auxiliar para determinar qual valor será utilizado (vlr. total ou saldo)
Local nLenRet		:= Len(aHeadRet)+1
Local nLoop			:= 0		// Var. para laços

Local nPosVlrTot	:= GDFieldPos(cAlias+"_VLRTOT",aHeadApo)
Local nPosSaldo		:= GDFieldPos(cAlias+"_SALDO",aHeadApo)
Local nPosVlrUni	:= If(cAlias$"FSL/FSI",GDFieldPos(cAlias+"_VLRUNI",aHeadApo),0)
Local nPosMsIden	:= GDFieldPos(cAlias+"_MSIDEN",aHeadApo)
Local nPosTimek		:= GDFieldPos(cAlias+"_TIMEK",aHeadApo)
Local nPosData		:= GDFieldPos(cAlias+"_DATA",aHeadApo)

Local nInverte		:= 0 // variável de controle de soma/subtração do valor do apontamento
Local nOpcA			:= 0	// Variável de controle da confirmação da operação

Local cTimek		:= "" // Timekeeper para controle de numero de horas
Local dDataApo		:= ctod("  /  /  ") // Data para controle de numero de horas
Local nTotHorTmk	:= 0.00 // Variavel para controlar o numero de horas diarias do timekeeper

Local aErrosRet		:= {} // Array para descricao de erros na retificacao

Local lPontual		:= GetNewPar("MV_GAVAPPT","1") == "1" // Controle para retificacao pontual
Local nQtdSelect	:= 0.00 // Quantidade (
Local nTotSelect	:= 0.00 // Total dos apontamentos selecionados

Local nVlrPrev		:= 0.00 // valor final prevista a ser retificada
Local nVlrAcum		:= 0.00 // Quantidade acumulada apontamento a apontamento durante a retificacao, para controle de ajuste fino
Local aMaxSaldo		:= {0.00,0} // Maior valor e posição no array a ser utilizado para ajuste
Local nHrsRET   := 0, aHrsRET := {}
If ValType(oGetApo) == "O"

	aEval(oGetApo:aCols, { |_x,_y| If(_x[1] == oOk, aAdd(aApont,{_y,0.00}),Nil) } ) // Guarda as posicoes dos apontamentos marcados
		
	// Se não houver apontamento marcado e o apontamento atual possuir saldo, guarda a posicao atual
	If Len(aApont) == 0 .and. oGetApo:aCols[oGetApo:oBrowse:nAt][nPosSaldo] > 0.00
		
		If lPontual
		
			aAdd(aApont,{oGetApo:oBrowse:nAt,0.00})
			
		Else
		
			MsgStop(STR0106) // "Selecione ao menos um apontamento para retificar."
			Return .F.
			
		EndIf
			
	EndIf
		
	nQtdApo := Len(aApont)	
	
	If nQtdApo > 0 // Existem apontamentos a retificar
	
   	If nPosSaldo > 0 .And. nPosVlrUni > 0
   	
   		// Acumula quantidade e valor total dos apontamentos selecionados
	
			aEval(aApont, { | _aApo | nQtdSelect += oGetApo:aCols[_aApo[1]][nPosSaldo],;
												nTotSelect += oGetApo:aCols[_aApo[1]][nPosSaldo] * oGetApo:aCols[_aApo[1]][nPosVlrUni] } )
												
		EndIf
	
		cLblQtdeH := If(cAlias=="FSL",STR0045,STR0086) // "Qtde. Horas" // "Quantidade: "

		DEFINE MSDIALOG oDlgRet TITLE STR0040 FROM  10, 10 TO 220,560 Of oMainWnd PIXEL //"Parâmetros para Retificação"
		
		@ 020,005 TO 040,270 LABEL STR0118 OF oDlgRet PIXEL // "Totais Selecionados"
		
		@ 030,010 SAY STR0119 + TransForm(nQtdApo,"@E 999,999.99") COLOR CLR_BLACK FONT oFont1 SIZE 50,50 Of oDlgRet PIXEL  // "Itens : "
		@ 030,070 SAY cLblQtdeH + TransForm(nQtdSelect,"@E 999,999.99") COLOR CLR_BLACK FONT oFont1 SIZE 60,50 Of oDlgRet PIXEL 
		@ 030,150 SAY STR0120 + TransForm(nTotSelect,PesqPict("FSI","FSI_VLRORI")) COLOR CLR_BLACK FONT oFont1 SIZE 120,50 Of oDlgRet PIXEL // "Valor: "
		
		@ 050,005 SAY   oLblCodCri VAR STR0041 COLOR CLR_BLACK FONT oFont1 SIZE 060,50 Of oDlgRet PIXEL //"Critério de Retificação: "
		@ 048,065 MSGET oCodCri    VAR cCodCri SIZE 30,10 Of oDlgRet PIXEL Picture PesqPict("FSK","FSK_CODIGO") F3 "FSK" ;
					Valid( If(ExistCpo("FSK",cCodCri) .and. cCodCri > "020", ; // Valida chave existente e não permite utilizar retif. de sistema
									(	cDescri := Posicione("FSK",1,xFilial("FSK")+cCodCri,"FSK_DESCRI"),; // Atualiza descrição
										cTipRet := If(FSK->FSK_FATUR=="1",STR0048,STR0049), ; // "Faturável"###"Não Faturável" -- atualiza tipo  
										oDescri:Refresh(), oTipRet:Refresh(),.T.), ; // Faz refresh dos objetos de tela
									(	cDescri := "", cTipRet := "", oDescri:Refresh(),oTipRet:Refresh(),.F.) ) ) ; // Limpa descricao e tipo e faz refresh dos objetos
									FONT oFont1 COLOR CLR_BLACK
			
		@ 050,100 SAY oDesCri VAR cDesCri COLOR CLR_RED FONT oFont1 SIZE 100,50 Of oDlgRet PIXEL
			                                                                                                          
		@ 050,220 SAY oLblTipRet VAR STR0042 COLOR CLR_BLACK FONT oFont1 SIZE 060,50 Of oDlgRet PIXEL //"Tipo: "
		@ 050,240 SAY oTipRet VAR cTipRet COLOR CLR_RED FONT oFont2 SIZE 120,50 Of oDlgRet PIXEL 

		@ 070,005 SAY   oLblPerc VAR STR0043 COLOR CLR_BLACK FONT oFont1 SIZE 35,50 Of oDlgRet PIXEL //"Percentual: "
		@ 068,040 MSGET oPercRet VAR nPercRet SIZE 30,10 Of oDlgRet PIXEL Picture "@E 999.99" ;
					Valid( If(nPercRet>=0,(nVlrRet := 0, nQtdRet := 0, oVlrRet:Refresh(), oQtdRet:Refresh(),.T.),.F.) ) ;
					When (nVlrRet == 0 .And. nQtdRet == 0) FONT oFont1 COLOR CLR_BLACK


		// Esse tratamento so deve ocorrer para honorarios																
		@ 070,080 SAY   oLblQtdeH VAR cLblQtdeH COLOR CLR_BLACK FONT oFont1 SIZE 60,50 Of oDlgRet PIXEL //"Qtde. Horas: "
		@ 068,115 MSGET oQtdRet VAR nQtdRet SIZE 60,10 Of oDlgRet PIXEL Picture PesqPict("FSL","FSL_HRCENT") ;
					Valid( If(nQtdRet>=0,(nVlrRet := 0, nPercRet := 0, oVlrRet:Refresh(), oPercRet:Refresh(),.T.),.F.) ) ;
					When (nPercRet == 0 .And. nVlrRet == 0)  FONT oFont1 COLOR CLR_BLACK

		@ 070,180 SAY   oLblVlr VAR STR0044+GetMV("MV_SIMB1")+"): " COLOR CLR_BLACK FONT oFont1 SIZE 50,50 Of oDlgRet PIXEL //"Valor ("
		@ 068,215 MSGET oVlrRet VAR nVlrRet SIZE 60,10 Of oDlgRet PIXEL ;
					Picture PesqPict("FSI","FSI_VLRORI");//,TamSx3("FSI_VLRORI")[1],Val(FSP->FSP_MOEDA));
				 	Valid( If(nVlrRet>=0,(nPercRet := 0, nQtdRet := 0, oPercRet:Refresh(), oQtdRet:Refresh(),.T.),.F.) ) ;
				 	When (nPercRet == 0 .And. nQtdRet == 0)  FONT oFont1 COLOR CLR_BLACK


		If nQtdApo > 1 // So tem opcao de proporcional para mais de um apontamento

			@ 090,005 SAY oLblGlob VAR STR0121 COLOR CLR_BLACK FONT oFont1 SIZE 50,50 Of oDlgRet PIXEL // "Aplicar Retificações: "
			@ 088,060 MsComboBox oCbxGlob Var cCbxGlob Items aCbxGlob Size 059,010 PIXEL OF oDlgRet
			oCbxGlob:nAt := 1
			oCbxGlob:Refresh()
			cCbxGlob := "1"
			
			oCbxGlob:bChange := { || cCbxGlob := AllTrim(Str(oCbxGlob:nAt)) }
			
		EndIf
			
		If nPosVlrTot > 0 // Verifica se o campo de valor total está sendo utilizado na GetDados
		
			@ 090,130 SAY oLblTot VAR "Verificar Valor: " COLOR CLR_BLACK FONT oFont1 SIZE 50,50 Of oDlgRet PIXEL
			@ 088,195 MsComboBox oCbxTot Var cCbxTot Items aCbxTot Size 059,010 PIXEL OF oDlgRet
			
			oCbxTot:bChange := { || cCbxTot := AllTrim(Str(oCbxTot:nAt)) }

		EndIf 
					
		// Ativa o Diálogo
		ACTIVATE MSDIALOG oDlgRet CENTERED ON INIT EnchoiceBar(oDlgRet,	{ || If(	GVM001VRet(	nPercRet,nVlrRet,;
																															nQtdRet,FSK->FSK_FATUR,;
																															nQtdSelect,nTotSelect),;
																											(nOpcA := 1, oDlgRet:End()),;
																											nOpcA := 0) },;
			 						   									        			{ || oDlgRet:End() })
	
		If nOpcA == 1 // Confirmou retificação
				
			If MsgYesNo(STR0050+Transform(nQtdApo,"@E 9,999")+STR0051) // "Confirma a retificação para " #####  " apontamento(s) selecionado(s)?"
		
				If cCbxGlob == "1" .And. nQtdApo > 1 // Retificacao proporcional a todos os apontamentos selecionados
				
					If nVlrRet != 0 // Valor
					
						nVlrPrev	:= nVlrRet
						nPercRet := Round(nVlrRet / nTotSelect * 100,2)
						nVlrRet	:= 0.00
						
					ElseIf nQtdRet != 0 // Quantidade
					
						nPercRet := Round(nQtdRet / nQtdSelect * 100,2)
						nQtdRet	:= 0.00
						nVlrPrev	:= nTotSelect * nPercRet / 100
						
					Else // Percentual
					
						nVlrPrev	:= nTotSelect * nPercRet / 100

					EndIf
				
				EndIf

				FSK->(DbOrderNickName("FSK_CODIGO"))
				FSK->(DbSeek(xFilial("FSK")+cCodCri)) // Busca as informações de retificação		
				
				nInverte := If(FSK->FSK_FATUR=="1",1,-1) // Se for faturável, soma, senão subtrai

				For nLoop := 1 to nQtdApo // Atualiza array de apontamentos e desmarca a seleção
				
					If cCbxTot == "2" // Usuário solicitou corte sobre valor total ? 
					                                     
						// Calcula o valor em horas centesimais, se for honorário
						nValAux := If(cAlias=="FSL",	oGetApo:aCols[aApont[nLoop][1]][nPosVlrTot] / oGetApo:aCols[aApont[nLoop][1]][nPosVlrUni],;
																oGetApo:aCols[aApont[nLoop][1]][nPosVlrTot] 	)
						
					Else 
					
						nValAux := oGetApo:aCols[aApont[nLoop][1]][nPosSaldo]
					
					EndIf
					
					If nValAux > aMaxSaldo[1] // Maior saldo para ajuste
					
						aMaxSaldo[1] := nValAux
						aMaxSaldo[2] := nLoop
						
					EndIf
				
					Do Case 
					
						Case nPercRet != 0 // Retificação por percentual
						
							nValRet := NoRound( nValAux * nPercRet / 100, 4)
						
						Case nVlrRet != 0 // Retificação por valor
						
							// Transforma valor em $ para quantidade          
							
							nValRet := NoRound(nVlrRet / oGetApo:aCols[aApont[nLoop][1]][nPosVlrUni],4)
								
						Case nQtdRet != 0 // Retificação por quantidade
						
							nValRet	:= nQtdRet
												
					EndCase 
					
					nVlrAcum += nValRet * oGetApo:aCols[aApont[nLoop][1]][nPosVlrUni]
					                                                       
					// valida a retificacao
					
					If nInverte == 1 // Acrescimo
					
						nTotHorTmk := 0.00
					
						If cAlias == "FSL" // Verificacao de horas no dia
						
							If nPosTimek == 0 // Timekeeper na getdados
							
								(cAlias)->(DbGoTo(aRecsApo[aApont[nLoop][1]]))
								cTimek	:= (cAlias)->&(cAlias+"_TIMEK")
							
							Else
							
								cTimek	:= oGetApo:aCols[aApont[nLoop][1]][nPosTimek]
								
							EndIf
							
							If nPosData == 0 // Timekeeper na getdados
							
								(cAlias)->(DbGoTo(aRecsApo[aApont[nLoop][1]]))
								dDataApo	:= (cAlias)->&(cAlias+"_DATA")
							
							Else
							
								dDataApo	:= oGetApo:aCols[aApont[nLoop][1]][nPosData]
								
							EndIf
							
                            // Alterado em 30/09/2006 pelo analista Adilson Soeiro.							
                            //
                            // Esta posicao do vetor nao contempla a alteracao que estah em andamento
                            // A variável "nValRet" deverah ser considerada na soma para verificacao
                            // Contem a somatoria de horas alteradas no objeto "oGetApo" por timekeeper
                            // Somente apos a verificacao de horas, serah incluido no objeto "oGetApo"

                            nHrsRET       := 0
                            aHrsRET       := oGetApo:aCols
                            aeval( aHrsRET, { |x| nHrsRET := nHrsRET + iif( x[4] == cTimeK, x[6]-x[5], 0) } )
							nTotHorTmk    := GavHorTmk(cTimek,dDataApo) + nHrsRET + nValRet
							
						EndIf
							
						If nTotHorTmk <= 24.00 // ate 24 horas na data, pode retificar
						
							aApont[nLoop][2] := nValRet
							
						Else
						
							aApont[nLoop][2] := -1 // Marca como negativo para posterior validacao
							
						EndIf
						
					ElseIf nValRet <= oGetApo:aCols[aApont[nLoop][1]][nPosSaldo] // Decrescimo e possui saldo suficiente
					
						aApont[nLoop][2] := nValRet
						
					Else // Decrescimo e nao possui saldo suficiente
					
						aApont[nLoop][2] := -2
						
					EndIf
					
				Next nLoop
				
				// Alimenta array de erros, se houver

   			aErrosRet := {}
	
				aEval(aApont,{ | _aAp, _nLin | ;
									If(_aAp[2] == -1,aAdd(aErrosRet,StrZero(_nLin,6) + STR0122),; // " - Ultrapassou 24 horas"
										If(_aAp[2] == -2,aAdd(aErrosRet,StrZero(_nLin,6) + STR0123),; // " - Não possui saldo suficiente"
											NIL)) } ) // Acumula totais validos para ajuste fino
											
				If Len(aErrosRet) == 0 // Não houve erros
				
					If cCbxGlob == "1" .And. nQtdApo > 1 // Retificacao proporcional, faz ajuste fino no elemento de maior saldo

						aApont[aMaxSaldo[2]][2] += (nVlrPrev - nVlrAcum) / ;
															oGetApo:aCols[aApont[aMaxSaldo[2]][1]][nPosVlrUni]
						
					EndIf

					For nLoop := 1 To nQtdApo // Trata array de apontamentos
								
						aAdd(aColsRet,Array(nLenRet)) // Acrescenta elemento no array de retificações
		
						aColsRet[Len(aColsRet)][1] :=	oNo
						aColsRet[Len(aColsRet)][GDFieldPos("FS8_DATA",aHeadRet)] :=	dDataBase
						aColsRet[Len(aColsRet)][GDFieldPos("FS8_CODCRI",aHeadRet)] :=	cCodCri
						aColsRet[Len(aColsRet)][GDFieldPos("FS8_ALIAS",aHeadRet)] :=	cAlias 
						aColsRet[Len(aColsRet)][GDFieldPos("FS8_IDPAI",aHeadRet)] :=	oGetApo:aCols[aApont[nLoop][1]][nPosMsIden] 
						aColsRet[Len(aColsRet)][GDFieldPos("FS8_VLROP",aHeadRet)] :=	aApont[nLoop][2]
						aColsRet[Len(aColsRet)][GDFieldPos("FS8_FATUR",aHeadRet)] :=	FSK->FSK_FATUR
						aColsRet[Len(aColsRet)][GDFieldPos("FS8_ORIGEM",aHeadRet)] :=	""
						aColsRet[Len(aColsRet)][nLenRet] := .F.
																
						oGetApo:aCols[aApont[nLoop][1]][nPosSaldo] 	+= aApont[nLoop][2] * nInverte

						oGetApo:aCols[aApont[nLoop][1]][nPosVlrTot] := oGetApo:aCols[aApont[nLoop][1]][nPosSaldo] * ;
						 															oGetApo:aCols[aApont[nLoop][1]][nPosVlrUni]
						
						oGetApo:aCols[aApont[nLoop][1]][1] := oNo
						
						// Calculo do valor da operaçao em moeda, para atualizaçao dos totalizadores
						
						nValAux := aApont[nLoop][2] * oGetApo:aCols[aApont[nLoop][1]][nPosVlrUni]
						
						aTotPFat[_PFTOTPREV] += nValAux * nInverte // Soma ou subtrai no valor previsto
						
						aTotPFat[If(cAlias=="FSL",_PFTOTHONO,_PFTOTDESP)] += nValAux * nInverte // Soma ou subtrai dos apont.
						
						// Soma no tipo de retificação apropriado
						aTotPFat[If(FSK->FSK_FATUR=="1",_PFTOTACRE, ;
										If(FSK->FSK_FATUR=="2",_PFTOTDECR, ;
											_PFTOTADIA))] += nValAux
															
					Next nLoop
					
					lMemRetif	:= .T.
					lRet := .T.					
					
				Else
				
					BmkLogErr(aErrosRet,.F.)
					lRet := .F.

				EndIf
				
			EndIf		
		             
		EndIf
		
	EndIf // nQtdApo > 0
	
EndIf

Return lRet                                  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001VRet³ Autor ³ Alexandre B. Silva                       ³ Data ³ 20/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação da tela de retificação de apontamentos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001VRet(nPercRet,nVlrRet,nQtdRet)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	nPercRet => Percentual de retificação
					nVlrRet 	=> Valor de retificação
					nQtdRet 	=> Quantidade de retificação
					cTipoFat	=> Faturavel ("1") ou não ("2")
					nQtdSel => Quantidade total dos itens selecionados
					nTotSel => Valor total dos itens selecionados
/*/     
Static Function GVM001VRet(nPercRet,nVlrRet,nQtdRet,cTipoFat,nQtdSel,nTotSel)

Local lRet 		:= .T.
Local cMensagem	:= ""

If nPercRet == 0 .and. nVlrRet == 0 .and. nQtdRet == 0 // Todos os valores estão zerados

	cMensagem := STR0087 // "Deve ser informado Percentual, Valor ou Quantidade da retificação."
	
ElseIf nPercRet < 0

	cMensagem := STR0088 + STR0091 // "O Percentual "## "da retificação deve ser maior que zero."
	
ElseIf nPercRet > 100 .And. cTipoFat == "2"

	cMensagem := STR0088 + STR0124 // "O Percentual "## "não pode ser maior que 100% para retificações não faturáveis."
	
ElseIf nVlrRet < 0

	cMensagem := STR0089 + STR0091 // "O Valor "##"da retificação deve ser maior que zero."
	
ElseIf nVlrRet > nTotSel .and. cTipoFat == "2"

	cMensagem := STR0089 + STR0125 // "O Valor "##"não pode ser maior que o total dos apontamentos selecionados."

ElseIf nQtdRet < 0

	cMensagem := STR0090 + STR0091 // "A Quantidade "##"da retificação deve ser maior que zero."
	
ElseIf nQtdRet > nQtdSel .and. cTipoFat == "2"

	cMensagem := STR0090 + STR0125 // "A Quantidade "##"não pode ser maior que o total dos apontamentos selecionados."

EndIf

If !(lRet := Empty(cMensagem))

	MsgStop(cMensagem)
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001ApGl³ Autor ³ Alexandre B. Silva                       ³ Data ³ 02/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela para retificação global por total da pre-fatura                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001ApGl(cAlias,oGetApo,aHeadApo,aHeadRet,aColsRet,aTotPFat,oNo) 	         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAlias	=> Alias da aba (aPage)
					oGetApo 	=> Objeto da GetDados de Apontamentos
					aHeadApo	=> aHeader da GetDados de Apontamentos      
					aHeadRet	=> aHeader da GetDados de Retificaões
					aColsRet	=> aCols original das retificações                          
					aTotPFat	=> array com os totalizadores de pre-fatura
					oNo		=> Objeto bitmap de marcação vazia
/*/                     
Static Function GVM001ApGl(cAlias,oGetApo,aHeadApo,aHeadRet,aColsRet,aTotPFat,oNo)

Local lRet			:= .T.
// Variáveis de tela
Local oDlgRet			// Objeto do Dialog de Retificacao
Local oLblCodCri 		// Objeto da Label do Critério de Retificação
Local oCodCri 			// Objeto do código do critério de retificação
Local cCodCri		:= Space(TamSx3("FSK_CODIGO")[1])	// Variável para armazenar o código do critério de retificação
Local oDescri			// Objeto da descrição do critério de retificação
Local cDescri		:= "" // Variável para armazenar a descrição do critério de retificação
Local oLblTipRet		// Objeto da Label do tipo de critério de retificação
Local oTipRet			// Objeto da descrição do tipo de critério de retificação ("FATURÁVEL/NÃO FATURÁVEL")
Local cTipRet		:= "" // Variável para armazenar a descrição do tipo de critério de retificação ("FATURÁVEL/NÃO FATURÁVEL")

Local oLblVlr			// Objeto da Label do valor a ser retificado   
Local oVlrRet			// Objeto do valor a ser retificao
Local nVlrRet		:= 0.00 // Variável para armazenar o valor a ser retificado

Local nValRet		:= 0.00 // Valor real da retificação (qtde.)
Local nPercRet		:= 0.00 // Percentual a ser retificado (calculado proporcionalmente)
Local nLenRet		:= Len(aHeadRet)+1
Local nLoop			:= 0		// Var. para laços
// Variáveis para controle de arredondamento.
Local nDifCalc		:= 0.00
Local nValOri 		:= 0.00
Local nValNovo		:= 0.00
Local nTotalRet		:= 0.00

Local nPosVlrTot	:= GDFieldPos(cAlias+"_VLRTOT",aHeadApo)
Local nPosSaldo		:= GDFieldPos(cAlias+"_SALDO",aHeadApo)
Local nPosVlrUni	:= If(cAlias$"FSL/FSI",GDFieldPos(cAlias+"_VLRUNI",aHeadApo),0)
Local nPosMsIden	:= GDFieldPos(cAlias+"_MSIDEN",aHeadApo)
Local nInverte		:= 0 // variável de controle de soma/subtração do valor do apontamento
Local nOpcA			:= 0	// Variável de controle da confirmação da operação

Local nLenCols		:= 0
Local aLinhas		:= {}
Local nAux			:= 0

If ValType(oGetApo) == "O" // O objeto da GetDados é valido?

	DEFINE MSDIALOG oDlgRet TITLE STR0040 FROM  10, 10 TO 160,560 Of oMainWnd PIXEL //"Parâmetros para Retificação"
	
	@ 020,005 SAY   oLblCodCri VAR STR0041 COLOR CLR_BLACK FONT oFont1 SIZE 100,50 Of oDlgRet PIXEL //"Critério de Retificação: "
	@ 018,080 MSGET oCodCri    VAR cCodCri SIZE 30,10 Of oDlgRet PIXEL Picture "@!" F3 "FSK" ;
				Valid( If(ExistCpo("FSK",cCodCri) .and. cCodCri > "020", ; // Valida chave existente e não permite utilizar retif. de sistema
								(	cDescri := Posicione("FSK",1,xFilial("FSK")+cCodCri,"FSK_DESCRI"),; // Atualiza descrição
									cTipRet := If(FSK->FSK_FATUR=="1",STR0048,STR0049), ; // "Faturável"###"Não Faturável" -- atualiza tipo  
									oDescri:Refresh(), oTipRet:Refresh(),.T.), ; // Faz refresh dos objetos de tela
								(	cDescri := "", cTipRet := "", oDescri:Refresh(),oTipRet:Refresh(),.F.) ) ) ; // Limpa descricao e tipo e faz refresh dos objetos
								FONT oFont1 COLOR CLR_BLACK
		
	@ 020,115 SAY oDesCri VAR cDesCri COLOR CLR_RED FONT oFont1 SIZE 150,50 Of oDlgRet PIXEL
		                                                                                                          
	@ 035,005 SAY oLblTipRet VAR STR0042 COLOR CLR_BLACK FONT oFont1 SIZE 100,50 Of oDlgRet PIXEL //"Tipo de Retificação: "
	@ 035,080 SAY oTipRet VAR cTipRet COLOR CLR_RED FONT oFont2 SIZE 120,50 Of oDlgRet PIXEL 
		
	@ 050,05 SAY   oLblVlr VAR STR0044+GetMV("MV_SIMB1")+"): " COLOR CLR_BLACK FONT oFont1 SIZE 50,50 Of oDlgRet PIXEL //"Valor ("
	@ 048,080 MSGET oVlrRet VAR nVlrRet SIZE 80,10 Of oDlgRet PIXEL ;
				Picture PesqPict("FSI","FSI_VLRORI",TamSx3("FSI_VLRORI")[1],Val(FSP->FSP_MOEDA));
			   FONT oFont1 COLOR CLR_BLACK
		
	// Ativa o Diálogo
	ACTIVATE MSDIALOG oDlgRet CENTERED ON INIT EnchoiceBar(oDlgRet,	{ || If(	GVM001VRGl(cAlias,cCodCri,nVlrRet,aTotPFat), ;
																											(nOpcA := 1, oDlgRet:End()),;
																												nOpcA := 0) },;
		 						   									        			{ || oDlgRet:End() })

	If nOpcA == 1 // Confirmou retificação
			
		If MsgYesNo(STR0098) // "Confirma a retificação?"

			nLenCols := Len(oGetApo:aCols) // Número de linhas do acols de apontamentos
		
			FSK->(DbOrderNickName("FSK_CODIGO"))
			FSK->(DbSeek(xFilial("FSK")+cCodCri)) // Busca as informações de retificação

			nInverte := If(FSK->FSK_FATUR=="1",1,-1) // Se for faturável, soma, senão subtrai	

			nPercRet := 1 - (nVlrRet / aTotPFat[_PFTOTPREV])// Calcula o percentual proporcional

			For nLoop := 1 to nLenCols // Percorre o acols de apontamentos
	
				If !aTail(oGetApo:aCols[nLoop]) .and. ;// Se não estiver deletado
					(FSK->FSK_FATUR=="1" .or. oGetApo:aCols[nLoop][nPosSaldo] > 0.00 ) // Qdo. for corte, só atualiza registros que possuam saldo

					nValOri := oGetApo:aCols[nLoop][nPosSaldo]
					
					nValNovo := nDifCalc + (nValOri * nPercRet) // Guarda diferença anterior no novo valor
					nDifCalc := 0.00     // Zera diferença para novo cálculo
					nValNovo := NoRound(nValNovo,2,@nDifCalc,7) // Calcula novo valor, somando à diferença anterior					

					nValRet := If(nValOri >= nValNovo, nValOri - nValNovo, nValNovo - nValOri)

					aAdd(aColsRet,Array(nLenRet)) // Acrescenta elemento no array de retificações
		
					aColsRet[Len(aColsRet)][1] :=	oNo
					aColsRet[Len(aColsRet)][GDFieldPos("FS8_DATA",aHeadRet)] :=	dDataBase
					aColsRet[Len(aColsRet)][GDFieldPos("FS8_CODCRI",aHeadRet)] :=	cCodCri
					aColsRet[Len(aColsRet)][GDFieldPos("FS8_ALIAS",aHeadRet)] :=	cAlias 
					aColsRet[Len(aColsRet)][GDFieldPos("FS8_IDPAI",aHeadRet)] :=	oGetApo:aCols[nLoop][nPosMsIden] 
					aColsRet[Len(aColsRet)][GDFieldPos("FS8_VLROP",aHeadRet)] :=	nValRet 
					aColsRet[Len(aColsRet)][GDFieldPos("FS8_FATUR",aHeadRet)] :=	FSK->FSK_FATUR
					aColsRet[Len(aColsRet)][GDFieldPos("FS8_ORIGEM",aHeadRet)] :=	""
					aColsRet[Len(aColsRet)][nLenRet] := .F. 
															
					oGetApo:aCols[nLoop][nPosSaldo] 	+= nValRet * nInverte
					oGetApo:aCols[nLoop][nPosVlrTot] := oGetApo:aCols[nLoop][nPosSaldo] * ;
					 															oGetApo:aCols[nLoop][nPosVlrUni]
					oGetApo:aCols[nLoop][1] := oNo

					nTotalRet += nValRet * oGetApo:aCols[nLoop][nPosVlrUni] // Acumula total em $ para verificar se será necessário ajustar
					
					// Guarda linha para ajustar o arrendondamento no final
					aAdd(aLinhas,{	nLoop,; // Linha do acols
										oGetApo:aCols[nLoop][nPosSaldo],; // Saldo do Apontamento
										oGetApo:aCols[nLoop][nPosVlrUni], ; // Vlr. Unitário
										aColsRet[Len(aColsRet)][GDFieldPos("FS8_VLROP",aHeadRet)], ; // Vlr. retificação
										Len(aColsRet)}) // Linha da retificação
					
				EndIf // !aTail(oGetApo:aCols[nLoop])
				
			Next nLoop
			
			If nVlrRet != nTotalRet // Verifica se será necessário ajustar 
			
				nValNovo := nVlrRet - nTotalRet
			
				If nValNovo > 0 // Valor informado maior que o total de retificações

					If FSK->FSK_FATUR == "2" // é Corte
	
						nAux := aScan(aLinhas,{ | _aLin | (_aLin[2] * _aLin[3]) >= nValNovo })
	
					Else
					
						nAux := Len(aLinhas)
						
					EndIf
					
				Else // nValNovo > 0 -- Valor das retificações ultrapassou o valor informado
				
					nLoop := 0

					// Percorre linhas retificadas para verificar qual pode ser ajustada
					While nAux == 0 .and. ++nLoop <= Len(aLinhas)
					
						// Se for faturavel, verifica se há saldo no apontamento para receber o ajuste
						// Se não for faturável, verifica se o vlr. da retificação é suficiente para abater o ajuste
						If aLinhas[nLoop][If(FSK->FSK_FATUR=="1",2,4)] > (nValNovo / aLinhas[nLoop][3]) * -1
						
							nAux := nLoop
							
						EndIf
					
					EndDo
				
				EndIf
					
				If nAux > 0
				
					nValRet := Round(nValNovo / oGetApo:aCols[aLinhas[nAux][1]][nPosVlrUni],2)
					oGetApo:aCols[aLinhas[nAux][1]][nPosSaldo] -= nValRet
					oGetApo:aCols[aLinhas[nAux][1]][nPosVlrTot] := oGetApo:aCols[aLinhas[nAux][1]][nPosSaldo] * ;
					 																oGetApo:aCols[aLinhas[nAux][1]][nPosVlrUni]
					aColsRet[aLinhas[nAux][5]][GDFieldPos("FS8_VLROP",aHeadRet)] +=	nValRet 

				EndIf
			
			EndIf

			// Atualização dos totalizadores			
			aTotPFat[_PFTOTPREV] += nVlrRet * nInverte // Soma ou subtrai no valor previsto
			
			aTotPFat[If(cAlias=="FSL",_PFTOTHONO,_PFTOTDESP)] += nVlrRet * nInverte // Soma ou subtrai dos apont.
			
			// Soma no tipo de retificação apropriado
			aTotPFat[If(FSK->FSK_FATUR=="1",_PFTOTACRE, ;
							If(FSK->FSK_FATUR=="2",_PFTOTDECR, ;
								_PFTOTADIA))] += nVlrRet

			lMemRetif	:= .T.
											
		EndIf	// MsgYesNo("confirma")
	             
	EndIf // Confirmou enchoice
		
EndIf // ValType(oGetApo) == "O"

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001VRGl³ Autor ³ Alexandre B. Silva                       ³ Data ³ 02/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação da retificação global pelo total da pre-fatura                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001VRGl(cAlias,cCodCri,nVlrRet,aTotPFat)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAlias: Tabela que está sendo retificada (Honorários ou despesas)
					cCodCri: Código do tipo de retificação
					nVlrRet: Valor informado para retificação
					aTotPFat : Array com os totais da pre-fatura
/*/
Static Function GVM001VRGl(cAlias,cCodCri,nVlrRet,aTotPFat)

Local lRet 		:= .T.
Local cMensagem	:= ""

FSK->(DbOrderNickName("FSK_CODIGO"))
FSK->(DbSeek(xFilial("FSK")+cCodCri))

If FSK->FSK_FATUR=="2" // Só é necessária validação para retificação de decréscimo

	If nVlrRet == 0 // Sem valor de retificação?
	
		cMensagem := STR0099 // "Informe o valor da retificação."
		
	ElseIf nVlrRet > aTotPFat[If(cAlias=="FSL",_PFTOTHONO,_PFTOTDESP)] // Retificação maior que o total da pre-fatura
	
		cMensagem := STR0100 // "O Valor informado é superior ao total dos apontamentos. Utilize o Abatimento Suplementar para essa operação."
		
	EndIf

	If !Empty(cMensagem)
	
		MsgStop(cMensagem)
		lRet := .F.
		
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001AbSu³ Autor ³ Alexandre B. Silva                       ³ Data ³ 02/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela para retificação global por total da pre-fatura                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001AbSu(aTotPFat)                                               	         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	aTotPFat	=> array com os totalizadores de pre-fatura
/*/                     
Static Function GVM001AbSu(aTotPFat)

Local lRet			:= .T.
// Variáveis de tela
Local oDlgRet			// Objeto do Dialog de Retificacao

Local oLblVlr			// Objeto da Label do valor a ser retificado   
Local oVlrRet			// Objeto do valor a ser retificao
Local nVlrRet		:= aTotPFat[_PFTOTABSU] // Variável para armazenar o valor a ser retificado

Local nOpcA			:= 0	// Variável de controle da confirmação da operação

DEFINE MSDIALOG oDlgRet TITLE STR0094 FROM  10, 10 TO 90,380 Of oMainWnd PIXEL // "Abatimento Suplementar"

@ 020,010 SAY   oLblVlr VAR STR0044+GetMV("MV_SIMB1")+"): " COLOR CLR_BLACK FONT oFont1 SIZE 50,50 Of oDlgRet PIXEL //"Valor ("
@ 018,043 MSGET oVlrRet VAR nVlrRet SIZE 80,10 Of oDlgRet PIXEL ;
			Picture PesqPict("FSP","FSP_ABATSU",TamSx3("FSP_ABATSU")[1],Val(FSP->FSP_MOEDA));
		   FONT oFont1 COLOR CLR_BLACK
	
// Ativa o Diálogo
ACTIVATE MSDIALOG oDlgRet CENTERED ON INIT EnchoiceBar(oDlgRet,	{ || If(	GVM001VASu(nVlrRet,aTotPFat), ;
																										(nOpcA := 1, oDlgRet:End()),;
																										nOpcA := 0) },;
	 						   									        			{ || oDlgRet:End() })

If nOpcA == 1 // Confirmou retificação
		
	If MsgYesNo(STR0101) // "Confirma o Abatimento?"

		// Atualização do total previsto
		aTotPFat[_PFTOTPREV] -= (nVlrRet - aTotPFat[_PFTOTABSU])

      // Atualização do abatimento suplementar
		aTotPFat[_PFTOTABSU] := nVlrRet 

		lMemRetif	:= .T.
										
	EndIf	// MsgYesNo("confirma")
             
EndIf // Confirmou enchoice
	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001VASu³ Autor ³ Alexandre B. Silva                       ³ Data ³ 02/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação do abatimento suplementar da pre-fatura                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001VASu(nVlrRet,aTotPFat)                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	nVlrRet: Valor informado para retificação
					aTotPFat : Array com os totais da pre-fatura
/*/
Static Function GVM001VASu(nVlrRet,aTotPFat)

Local lRet 		:= .T.
Local cMensagem	:= ""

If nVlrRet != 0 // Só é necessário validar se houver valor de abatimento
	
	If nVlrRet > (aTotPFat[_PFTOTHONO] + aTotPFat[_PFTOTCFIN]) // Retificação maior que o total da pre-fatura
	
		cMensagem := STR0102 // "O Valor informado é superior ao total dos apontamentos e condição financeira."
		
	EndIf

	If !Empty(cMensagem)
	
		MsgStop(cMensagem)
		lRet := .F.
		
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001Adia³ Autor ³ Alexandre B. Silva                       ³ Data ³ 08/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela para adiamento / divide de apontamentos                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001Adia(cAlias,oGetApo,aHeadApo,oOk,oNo)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAlias	=> Alias da aba (aPage)
					oGetApo 	=> Objeto da GetDados de Apontamentos
					aHeadApo	=> aHeader da GetDados de Apontamentos      
					oOk		=> BitMap de Seleção (marcado)
					oNo		=> BitMap de Selecção (vazio)
/*/
Static Function GVM001Adia(cAlias,oGetApo,aHeadApo,oOk,oNo)

Local nPosMsIden	:= GDFieldPos(cAlias+"_MSIDEN",aHeadApo) // Posicao do MSIDEN no GetDados de Apontamentos
Local nPosSaldo		:= GDFieldPos(cAlias+"_SALDO",aHeadApo) // Posicao do saldo na getdados de apontamentos
Local nPosVlrUni	:= GDFieldPos(cAlias+"_VLRUNI",aHeadApo) // Posicao do valor unitario na getdados de apontamentos
Local nPosVlrTot	:= GDFieldPos(cAlias+"_VLRTOT",aHeadApo) // Posicao do valor total na getdados de apontamentos
Local nPosData		:= GDFieldPos(cAlias+"_DATA",aHeadApo) // Posicao da data na getdados de apontamentos
Local nRecAux		:= 0 // Variavel temporaria para guardar o recno da maior data de corte da pre-fatura
Local dDataAux		:= cTod("  /  /  ") // Variavel auxiliar para guardar maior data de corte

Local oDlgAdi			// Objeto do dialog

Local oPanelInf		// Objeto do panel informativo
Local oLblMsg			// Objeto da label de informações      
Local oLblPTot		// Objeto da label do total adiado

Local oFolderAdi 		// Objeto folder para getdados                
Local aPageAdi		:= {STR0057}			// Array aPages do folder - "Adiamentos"
Local aTitleAdi		:= {STR0057}		// Array aTitles do folder - "Adiamentos"

Local aHeaderAdi	:= {}		// Array do cabeçalho da GetDados de Adiamento
Local aColsAdi		:= {}			// Array para digitação dos adiamentos

Local nOpcA			:= 0 	// Variavel de controle da confirmacao do dialog
Local aApont		:= {} // Array com os apontamentos a adiar

Local aArea			:= BMKArea("FSL,FSI,FTP")
Local cIdPai		:= "" // MsIden do apontamento gerador do adiamento

Local oPercTot		// Objeto SAY do percentual total adiado
Local nPercTot		:= 0.00 // Percentual total adiado
Local oValTot		// Objeto SAY do valor total adiado
Local nValTot		:= 0.00 // valor total adiado

Local nLoopApo		:= 0 // Variável local para for dos apontamentos selecionados
Local dDataAdi		:= cTod("  /  /  ")
Local nValAdi		:= 0.00 // Variável para calculo do adiamento parcial
Local nTotAdi		:= 0.00 // Variável para acumular o total de adiamentos                  
Local cIdPFat		:= "" // Variável com o número da pré-fatura

// Bloco utilizado na gravação dos registros de adiamento
Local bBlocoGrv	:= { || 	(cAlias)->&(cAlias+"_SALDO") := nValAdi, ; // Saldo do apontamento
									If(cAlias=="FSL",FSL->FSL_HRCENT	:= FSL->FSL_SALDO,; // Horas centesimais (FSL)
															FSI->FSI_QUANT := FSI->FSI_SALDO), ; // Quantidade (FSI)
									(cAlias)->&(cAlias+"_IDPAI")	 	:=	cIdPai, ; // Id. do apontamento original
									(cAlias)->&(cAlias+"_STATUS") 	:= "3", ;   // 3 == Adiado
									(cAlias)->&(cAlias+"_IDPFAT")	:= cIdPfat , ; // Id Pré-Fatura
									(cAlias)->&(cAlias+"_DATA")		:= dDataAdi,; // Data de adiamento
									(cAlias)->&(cAlias+"_APPRIM")	:= "2" } // Apontamento primario (nao)
									
Local lPontual		:= GetNewPar("MV_GAVAPPT","1") == "1"
Local lGVM01Adi		:= ExistBlock("GVM01ADI")
Local cNarrPai		:= "" // Para guardar a narrativa do PAI
Local nRecPai		:= 0
											
Private dDataMin	:= cTod("  /  /  ") // Private para validação de data minima de adiamento
Private nQtdApo		:= 0	// Variavel com a quantidade de apontamentos a adiar
Private nTotApo		:= 0.00 // Variavel com o valor total de apontametos a adiar
Private oGetAdi			// GetDados Virtual para Receber os adiamentos

If ValType(oGetApo) == "O"

	If cAlias == "FSL" // Verifica se é apontamento de horas, para gravaçao dos campos memo
	
		Private aMemosGAV := {{"FSL_CODRAT","FSL_NARRAT","FTZ"},{"FSL_CODRLI","FSL_NARRLI","FTZ"}}
		
	EndIf
	
	// Guarda as posicoes dos apontamentos marcados e que sejam apontamentos normais
	aEval(oGetApo:aCols, { |_x,_y| If(_x[1] == oOk , aAdd(aApont,_y),Nil) } )
		
	// Se não houver apontamento marcado e o apontamento atual tiver saldo, guarda a posicao atual
	If Len(aApont) == 0 .and. oGetApo:aCols[oGetApo:oBrowse:nAt][nPosSaldo] > 0.00 
		
		If lPontual
		
			aAdd(aApont,oGetApo:oBrowse:nAt)
			
		Else
		
			MsgStop(STR0106) // "Selecione ao menos um apontamento para retificar."
			Return .F.
			
		EndIf

	EndIf
	
	nQtdApo := Len(aApont)
	
	If nQtdApo > 0 // Se houver apontamentos para adiar
	
		(cAlias)->(DbOrderNickName(cAlias+"_MSIDEN"))

		If lRetPreFat

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posicionamento do arquivo de controle        ³
			//³de pre-fatura para validaçao da data de corte³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
			FTP->(DbOrderNickName("FTP_IDPFAT"))
			
			aEval(aApont, { |_x|, ; // Percorre apontamentos selecionados
								nTotApo += oGetApo:aCols[_x][nPosVlrTot], ; // Totaliza apontamentos
								(cAlias)->(DbSeek(xFilial(cAlias)+oGetApo:aCols[_x][nPosMsIden])), ; // Posiciona no apontamento
								FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT+((cAlias)->&(cAlias+"_CONTRA")))), ; // Posiciona contr. pre-fatura
								If(FTP->FTP_DATFIM > dDataAux, ; // Se verifica se a data final do controle é maior que a dt. corte atual
									(dDataAux := FTP->FTP_DATFIM, nRecAux := FTP->(Recno())), ; // Se for, guarda recno e dt. corte
									Nil) } ) // Senão, ignora
								
			FTP->(DbGoTo(nRecAux)) // Posiciona no registro com a maior data de corte encontrada, para validação de campo
			
			dDataMin := FTP->FTP_DATFIM
			
		Else
		
			// Recupera maior data dos apontamentos
			aEval(aApont, { | _nLin | ;
									nTotApo += oGetApo:aCols[_nLin][nPosVlrTot], ; // Totaliza apontamentos
									dDataMin := If(!aTail(oGetApo:aCols[_nLin]) .and. oGetApo:aCols[_nLin][nPosData] > dDataMin,;
															oGetApo:aCols[_nLin][nPosData],dDataMin) } )
			
		EndIf
		
		DEFINE MSDIALOG oDlgAdi TITLE STR0056 FROM  10, 10 TO 360,460 Of oMainWnd PIXEL //"Parâmetros para Adiamento"
		
		// Panel que vai conter as informações              
		oPanelInf := TPanel():New(,,,oDlgAdi, NIL, .T., .F., NIL, NIL, , , .T. , .F. ) 
		
		@ 005,005 SAY  oLblMsg VAR STR0058 + Transform(nQtdApo,"@E 9,999") + STR0059 ; //"Dados para o adiamento de " #.### " apontamento(s)."
					COLOR CLR_BLUE FONT oFont2 SIZE 200,30 Of oPanelInf PIXEL 
					
		@ 015,005 SAY  oLblPTot VAR STR0064  ; //"Total adiado (%): "
					COLOR CLR_BLUE FONT oFont2 SIZE 100,30 Of oPanelInf PIXEL 			
		@ 015,115 SAY  oPercTot VAR nPercTot Picture("@E 999,999,999.99") COLOR CLR_RED FONT oFont2 SIZE 100,30 Of oPanelInf PIXEL
		
		If nQtdApo == 1
		
			@ 025,005 SAY STR0107 COLOR CLR_BLUE FONT oFont2 SIZE 100,30 OF oPanelInf PIXEL // "Valor adiado:"
			@ 025,115 SAY oValtot VAR nValTot Picture("@E 999,999,999.99") COLOR CLR_RED FONT oFont2 SIZE 100,30 OF oPanelInf PIXEL
		
		EndIf

		// Folder para a GetDados de Adiamentos
		oFolderAdi 	:= TFolder():New(,,aTitleAdi,aPageAdi,oDlgAdi,,,, .T., .F.,1,316,)
		
		// Definição do aHeader virtual para adiamentos
		
		// Campo "Adiar Para" - Data de adiamento
		aadd( aHeaderAdi, { STR0061, ; // Título - "Adiar Para"
									"dDataAdi", ; // Nome de variável de memória
									"@D", ; // Picture
									8 , ; // Tamanho
									0 , ; // Decimais
									"GVM001DtAd(dDataAdi,dDataMin)", ; // Valid
									"", ;
									"D", ;// Tipo (Data);
									"", ;
									"" } )  
				
		// Campo "% Adiam." - Percentual a adiar                                               
		aadd( aHeaderAdi, { STR0062, ; // Título - "Percentual a Adiar"
									"nPercAdi", ; // Nome de variável de memória
									"@E 999.99", ; // Picture
									6 , ; // Tamanho
									2 , ; // Decimais
									"", ; // Valid
									"", ;
									"N", ; // tipo (numérico)
									"", ;
									"" } ) 
									
		If nQtdApo == 1 //  Somente um apontamento, libera campo de valor a adiar

			// Campo "Vlr. Adiam." - Percentual a adiar                                               
			aadd( aHeaderAdi, { STR0108, ; // Título - "Valor a Adiar"
										"nValorAdi", ; // Nome de variável de memória
										"@E 999,999,999.99", ; // Picture
										14 , ; // Tamanho
										2 , ; // Decimais
										"", ; // Valid
										"", ;
										"N", ; // tipo (numérico)
										"", ;
										"" } ) 
										
		EndIf
				
		// Cria GetDados para edição do(s) adiamento(s)
		oGetAdi	:= MsNewGetDados():New( 1, 1, 1, 316, GD_INSERT + GD_UPDATE , , , ;
													, , ,9999, , , ,oFolderAdi:aDialogs[1],aHeaderAdi,aColsAdi)
		
		// Bloco para atualizar o percentual total adiado 
		oGetAdi:oBrowse:bSetGet := { ||	nPercTot := 0.00, If(nQtdApo==1,nValTot := 0.00,Nil), ;
													aEval(oGetAdi:aCols, { |_x| ;
																					nPercTot += _x[2], ;
																					If(nQtdApo==1,nValTot += _x[3],Nil) } ), ;
													oPercTot:Refresh(), If(nQtdApo==1,oValTot:Refresh(),Nil) }
													
		oGetAdi:oBrowse:bChange := oGetAdi:oBrowse:bSetGet

		oGetAdi:bLinhaOk 	:= { || GVM001VAdi(oGetAdi:oBrowse,nQtdApo,nTotApo) } // LinhaOK()
		oGetAdi:bTudoOk 	:= { || GVM001VAdi(oGetAdi:oBrowse,nQtdApo,nTotApo) } // TudoOk()
		oGetAdi:cFieldOk	:= "GVM001Perc()"
													
		// Faz o alinhamento da GetDados com a pasta do folder
		AlignObject( oFolderAdi:aDialogs[1]:oWnd ,{oGetAdi:oBrowse},1,,{100})
					                                                                                  			
		// Faz o alinhamento dos objetos na dialog principal
		AlignObject( oDlgAdi, { oPanelInf,oFolderAdi }, 1, 1,{50,250})
					
		// Ativa o Diálogo
		ACTIVATE MSDIALOG oDlgAdi CENTERED ON INIT EnchoiceBar(	oDlgAdi,	;
																					{ || If(oGetAdi:TudoOk(), ;
																								(nOpcA := 1, oDlgAdi:End()), ;
																								Nil) },; 
			 						   									  		{ || oDlgAdi:End() }) 	
		
		If nOpcA == 1 // Confirmou o adiamento
		
			Begin Transaction
			
				For nLoopApo	:= 1 to nQtdApo
				
					cIdPai	:= oGetApo:aCols[aApont[nLoopApo]][nPosMsIden]
					cIdPfat	:= ""
					nTotAdi	:= 0.00
		
					(cAlias)->(DbOrderNickName(cAlias+"_MSIDEN"))
					(cAlias)->(DbSeek(xFilial(cAlias)+oGetApo:aCols[aApont[nLoopApo]][nPosMsIden]))
					
					nRecPai	:= (cAlias)->(Recno())
					
					RegToMemory(cAlias)
					
					cNarrPai := M->&(cAlias+"_NARRAT")
					
					aEval(oGetAdi:aCols, { | _aCol |, ; // Percorre acols de adiamentos
					   							nValAdi	:= NoRound(M->&(cAlias+"_SALDO") * _aCol[2] / 100,4), ; // Calcular vlr. indiv.
					   							dDataAdi	:= _aCol[1], ; // Guarda data de adiamento
												   nTotAdi	+= nValAdi, ; // Acumula vlr. total
													M->&(cAlias+"_NARRAT") := cNarrPai + ;
															If(lGVM01ADI,;
																ExecBlock("GVM01ADI",.F.,.F.,{cAlias,_aCol[2]}),;
																""),;
													GavGrvEnc( cAlias, 3, bBlocoGrv ) } ) // Grava registro
					
					If nPercTot	== 100.00 .and. nTotAdi != M->&(cAlias+"_SALDO")
					
						nValAdi	:= M->&(cAlias+"_SALDO") - nTotAdi
						nTotAdi	:= M->&(cAlias+"_SALDO")
						
						(cAlias)->(RecLock(cAlias,.F.))
						(cAlias)->&(cAlias+"_SALDO")	+= nValAdi
						
						If cAlias == "FSL"
						
							FSL->FSL_HRCENT	:= FSL->FSL_SALDO 
							
						EndIf    
						
						(cAlias)->(MsUnlock())
						
					ElseIf nPercTot < 100.00 // Não adiou totalmente, será feito novo apontamento na mesma pré com o saldo
					
						nValAdi	:= M->&(cAlias+"_SALDO") - nTotAdi
						dDataAdi	:= M->&(cAlias+"_DATA")
						cIdPfat	:= M->&(cAlias+"_IDPFAT")
						
						GavGrvEnc( cAlias, 3, bBlocoGrv ) // Grava o novo apontamento
		
					EndIf     
					
					FS8->(RecLock("FS8",.T.))
					
					FS8->FS8_FILIAL 	:= xFilial("FS8")
					FS8->FS8_DATA		:= dDataBase
					FS8->FS8_CODCRI	:= "016" // Adiamento
					FS8->FS8_FATUR		:= "3"
					FS8->FS8_IDPAI		:= cIdPai
					FS8->FS8_VLROP		:= oGetApo:aCols[aApont[nLoopApo]][nPosSaldo]
					FS8->FS8_ALIAS		:= cAlias
					FS8->FS8_ORIGEM	:= ""
					
					FS8->(MsUnlock())
					
					(cAlias)->(DbGoTo(nRecPai))
					(cAlias)->(RecLock(cAlias,.F.))
					(cAlias)->&(cAlias+"_APPRIM") := "1" // Apontamento primario (sim)
					(cAlias)->(MsUnlock())

					oGetApo:aCols[aApont[nLoopApo]][nPosSaldo] 	:= 0.00
					oGetApo:aCols[aApont[nLoopApo]][nPosVlrTot] := 0.00
					
					oGetApo:aCols[aApont[nLoopApo]][1]	:= oNo
		
				Next nLoopApo
				                                                                 
			End Transaction
		
		EndIf
		
	EndIf // nQtdApo > 0
	
EndIf

BMKArea(aArea)

Return nOpcA

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001Perc³ Autor ³ Alexandre B. Silva                   ³ Data ³ 14/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao de campos do GetDados de Adiamento                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001Perc                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM001Perc

Local nDiff 	:= 0.00
Local cCampo	:= AllTrim(Upper(ReadVar()))

If nQtdApo == 1 // Somente um apontamento, vai atualizar percentuais e valores

	If cCampo == "M->NVALORADI" // Valor
			
		// Percorre array e recalcula percentuais
		oGetAdi:aCols[oGetAdi:oBrowse:nAt][3] := &cCampo
		
		aEval(oGetAdi:aCols, { | _aCol, _nLin | ;
										oGetAdi:aCols[_nLin,2] := ;
											NoRound( _aCol[3] / nTotApo * 100, 2, @nDiff),;
						  				If(nDiff >= 0.01,(oGetAdi:aCols[_nLin,2] += 0.01,;
																	nDiff -= 0.01), Nil) } )

	ElseIf cCampo == "M->NPERCADI" // Percentual

		oGetAdi:aCols[oGetAdi:oBrowse:nAt][2] := &cCampo

		// Percorre array e recalcula Valores
		aEval(oGetAdi:aCols, { | _aCol, _nLin | ;
										oGetAdi:aCols[_nLin][3] := ;
											NoRound( _aCol[2] * nTotApo / 100, 2, @nDiff),;
										If(nDiff >= 0.01,(oGetAdi:aCols[_nLin,3] += 0.01,;
																	nDiff -= 0.01), Nil) } )

	EndIf
	
EndIf

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001VAdi³ Autor ³ Alexandre B. Silva                   ³ Data ³ 08/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao de linha do GetDados de Adiamento                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001VAdi                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	oBrowAdi	=> Browse da GetDados de Adiamento (passado automaticamente pelo blinhaok da getdados)
/*/
Static Function GVM001VAdi(oBrowAdi,nQtdApo)

Local lRet 		:= .T.           
Local nPercTot	:= 0.00
Local nPercLin	:= oBrowAdi:oMother:aCols[oBrowAdi:nAt][2]
Local nValLin	:= If(nQtdApo==1,oBrowAdi:oMother:aCols[oBrowAdi:nAt][3],0.00)

If !(lRet := (nPercLin > 0.00 .or. nValLin > 0.00))

	MsgStop(STR0065) // "Informe o percentual ou o valor do adiamento."

Else

	aEval(oBrowAdi:oMother:aCols, { |_x|, nPercTot += _x[2] } )
	
	If !(lRet := nPercTot <= 100.00)
	
		MsgStop(STR0063) // "O total dos adiamentos não pode ser superior a 100%"
		
	EndIf
    
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001DtAd³ Autor ³ Alexandre B. Silva                   ³ Data ³ 08/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da dada de Adiamento de apontamentos (campo)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001DtAd(dDataAdi)                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	dDataAdi	=> data de adiamento
/*/
Function GVM001DtAd(dDataAdi,dDataMin)

Local lRet 	:= .T.           

If !(lRet := dDataAdi > dDataMin)

	If lRetPreFat

		MsgStop(STR0066) // "A Data de Adiamento não pode ser inferior à Data Final do Período da Pré-Fatura."
		
	Else
	
		MsgStop(STR0103) // "A Data de Adiamento não pode ser inferior à Data do Apontamento."
	
	EndIf
          
EndIf          
                             
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001RvRt³ Autor ³ Alexandre B. Silva                   ³ Data ³ 06/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Reversão de retificações                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001Reti(cAlias,oGetRet,aHeadRet,oGetApo,aHeadApo,aTotPFat,oOk,oNo)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAlias	=> Alias da aba (aPage)
					oGetRet	=> Objeto da GetDados de Retificações
					aHeadRet	=> aHeader da GetDados de Retificaões
					oGetApo 	=> Objeto da GetDados de Apontamentos
					aHeadApo	=> aHeader da GetDados de Apontamentos                     
					aTotPFat	=> array de totalizadores de pre-fatura       
					oOk		=> BitMap de Seleção (marcado) (para atualizar os Gets)             					
					oNo		=> BitMap de Seleção (vazio) (para atualizar os Gets)             
/*/                     
Static Function GVM001RvRt(cAlias, oGetRet, aHeadRet, oGetApo,aHeadApo, aTotPFat, oOk, oNo)
                             
Local nPosDelRet	:= Len(aHeadRet) + 1      
Local nPosSaldo		:= GDFieldPos(cAlias+"_SALDO",aHeadApo)         
Local nPosVlrUni	:= GDFieldPos(cAlias+"_VLRUNI",aHeadApo)
Local nPosVlrTot	:= GDFieldPos(cAlias+"_VLRTOT",aHeadApo)
Local nPosOper		:= GDFieldPos("FS8_VLROP",aHeadRet)
Local nPosFatu		:= GDFieldPos("FS8_FATUR",aHeadRet)
Local nPosOrigem	:= GDFieldPos("FS8_ORIGEM",aHeadRet)
Local nInverte		:= 0 // Variável de controle de soma/subtração do valor
Local aRetif		:= {} // Array com as retificações marcadas
Local nQtdRet		:= 0  // Quantidade de retificações marcadas
Local nLoop			:= 0  // Variável de controle de laços            
Local nValAux		:= 0.00 // Variável auxiliar para cálculos
Local nLinhaRet		:= oGetRet:oBrowse:nAt // Linha atual da retificação
Local nLinhaApo		:= oGetApo:oBrowse:nAt // Linha atual do apontamento

aEval(oGetRet:aCols, { |_x,_y| If(_x[1] == oOk .and. _x[nPosFatu]!= "3", ; // Verifica marcação e se não é adiamento
												aAdd(aRetif,_y), ;
												Nil) } ) // Guarda as posicoes das retificações marcadas


If Len(aRetif) == 0 .and. ; // Não há retificações marcadas
	Empty(oGetRet:aCols[nLinhaRet][nPosOrigem]) .and. ; // Não é retificação automática
	oGetRet:aCols[nLinhaRet][nPosFatu] != "3" .and. ;// Não é adiamento
	!aTail(oGetRet:aCols[nLinhaRet]) // Retificação não revertida (excluída)
	
	aAdd(aRetif,nLinhaRet)
		
EndIf
	
nQtdRet := Len(aRetif)

If nQtdRet > 0 .and. MsgYesNo(STR0054+Transform(nQtdRet,"@E 9,999")+STR0055) // "Confirma a reversão de" #### "retificação(ões)?"

	For nLoop := 1 to nQtdRet
		                        
		If oGetRet:aCols[aRetif[nLoop]][nPosFatu]=="1" // Retificação faturável (acréscimo)
		     
			nInverte := If(oGetRet:aCols[aRetif[nLoop]][nPosDelRet],1,-1) // Se estava deletada, soma, senão subtrai
		
		Else // Corte                                                                                       
		
			nInverte := If(oGetRet:aCols[aRetif[nLoop]][nPosDelRet],-1,1) // Se estava deletada, subtrai, senão soma
		
		EndIf
		
		oGetApo:aCols[nLinhaApo][nPosSaldo] += oGetRet:aCols[aRetif[nLoop]][nPosOper] * nInverte
		oGetApo:aCols[nLinhaApo][nPosVlrTot] := oGetApo:aCols[nLinhaApo][nPosVlrUni] * 	oGetApo:aCols[nLinhaApo][nPosSaldo]
		oGetRet:aCols[aRetif[nLoop]][nPosDelRet] := !oGetRet:aCols[aRetif[nLoop]][nPosDelRet]
		oGetRet:aCols[aRetif[nLoop]][1] := oNo

		// Calculo do valor da operaçao em moeda, para atualizaçao dos totalizadores
		
		nValAux := oGetRet:aCols[aRetif[nLoop]][nPosOper] * oGetApo:aCols[nLinhaApo][nPosVlrUni]
		
		aTotPFat[_PFTOTPREV] += nValAux * nInverte // Soma ou subtrai no valor previsto
		
		aTotPFat[If(cAlias=="FSL",_PFTOTHONO,_PFTOTDESP)] += nValAux * nInverte // Soma ou subtrai dos apont.
		
		// Atualiza tipo de retificação apropriado
		If oGetRet:aCols[aRetif[nLoop]][nPosFatu]=="1"
		
			aTotPFat[_PFTOTACRE] += nValAux * nInverte
			
		ElseIf oGetRet:aCols[aRetif[nLoop]][nPosFatu]=="2"
	
			aTotPFat[_PFTOTDECR] += nValAux * (nInverte * -1)
			
		Else
		
			aTotPFat[_PFTOTADIA] += nValAux * (nInverte * -1)
			
		EndIf
											
	Next nLoop           
	
	oGetApo:oBrowse:Refresh()

	lMemRetif	:= .T.

EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001CAdi³ Autor ³ Alexandre B. Silva                   ³ Data ³ 10/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cancelamento de adiamentos                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001CAdi(cAlias,oGetRet,aHeadRet,oGetApo,aHeadApo)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	cAlias	=> Alias da aba (aPage)
					oGetRet	=> Objeto da GetDados de Retificações
					aHeadRet	=> aHeader da GetDados de Retificaões
					oGetApo 	=> Objeto da GetDados de Apontamentos
					aHeadApo	=> aHeader da GetDados de Apontamentos
/*/                     
Static Function GVM001CAdi(cAlias, oGetRet, aHeadRet, oGetApo,aHeadApo)
                             
Local nPosDelRet	:= Len(aHeadRet) + 1      
Local nPosSaldo		:= GDFieldPos(cAlias+"_SALDO",aHeadApo)         
Local nPosIden		:= GDFieldPos(cAlias+"_MSIDEN",aHeadApo)
Local nPosOper		:= GDFieldPos("FS8_VLROP",aHeadRet)
Local nPosFatu		:= GDFieldPos("FS8_FATUR",aHeadRet)
Local nPosOrigem	:= GDFieldPos("FS8_ORIGEM",aHeadRet)
Local nLinApo		:= oGetApo:oBrowse:nAt
Local nLinRet		:= oGetRet:oBrowse:nAt
Local aArea			:= BMKArea("FSL,FSI")
Local aRecsApo		:= {}
Local lTemPFat		:= .F.
Local lTemMaisAd	:= .F.
Local lRet			:= .F.  
Local cIdPai		:= ""
Local nRecPai		:= 0

If oGetRet:aCols[nLinRet][nPosFatu] == "3"

	If	Empty(oGetRet:aCols[nLinRet][nPosOrigem]) // Não é retificação automática
		
		If !lRetPreFat //Chamada de apontamentos, tem filtro
		
			EndFilBrw("FSL",aIndFSL) 
			EndFilBrw("FSI",aIndFSI)
			EndFilBrw("FSR",aIndFSR)
			
		EndIf

		(cAlias)->(DbOrderNickName(cAlias+"_MSIDEN"))
		(cAlias)->(DbSeek(xFilial(cAlias)+oGetApo:aCols[nLinapo][nPosIden]))
		
		nRecPai := (cAlias)->(Recno())

		(cAlias)->(DbOrderNickName(cAlias+"_IDPAI"))
		(cAlias)->(DbSeek(xFilial(cAlias)+oGetApo:aCols[nLinapo][nPosIden]))
	
		(cAlias)->(DbEval( 	{ || 	aAdd(aRecsApo,(cAlias)->(Recno())),;
											If(	!Empty((cAlias)->&(cAlias+"_IDPFAT")) .and. ;
													(!lRetPreFat .Or. (cAlias)->&(cAlias+"_IDPFAT") != FSP->FSP_IDPFAT), ;
													lTemPFat := .T. , Nil ) }, ;
									Nil, ;
									{ || (cAlias)->&(cAlias+"_FILIAL")+(cAlias)->&(cAlias+"_IDPAI") == ;
											xFilial(cAlias)+oGetApo:aCols[nLinApo][nPosIden] }, ;
									Nil, Nil, .T. ) )
			
		If !lTemPFat        
		
			(cAlias)->(DbOrderNickName(cAlias+"_IDPAI"))
		
			aEval(aRecsApo, { | _nRec |, ;
									(cAlias)->(DbGoTo(_nRec)), ;
									cIdPai	:= (cAlias)->&(cAlias+"_MSIDEN"), ;
									If((cAlias)->(DbSeek(xFilial(cAlias)+cIdPai)),lTemMaisAd := .T., Nil) } )
					
		
			If !lTemMaisAd
	
				If MsgYesNo(STR0072) // "Confirma o cancelamento do adiamento?"
			
					Begin Transaction
				
						aEval(aRecsApo, { | _nRec | ;
												(cAlias)->(DbGoto(_nRec)), ;
												(cAlias)->(RecLock(cAlias,.F.)), ;
												(cAlias)->(DbDelete()), ;
												(cAlias)->(MsUnlock()) }	)
												
						(cAlias)->(FkCommit())
						
						(cAlias)->(DbGoTo(nRecPai))
						(cAlias)->(RecLock(cAlias,.F.))
						(cAlias)->&(cAlias+"_APPRIM") := "2" // Apontamento primario (nao)
						(cAlias)->(MsUnlock())
												
					End Transaction
				
					oGetApo:aCols[nLinApo][nPosSaldo] := oGetRet:aCols[nLinRet][nPosOper] 
					oGetRet:aCols[nLinRet][nPosDelRet] := .T.
				                        
					lRet	:= .T.
					
				EndIf
				
			Else
			
				MsgStop(STR0080,STR0074) // "Um ou mais apontamentos gerados por este adiamento foram adiados novamente."
												 // "Não é possível cancelar"
												 
			EndIf
		
		Else
			
			MsgStop(STR0073, STR0074) // "Um ou mais apontamentos gerados por este adiamento já fazem parte de pré-fatura."
												// "Não é possível cancelar"
				
		EndIf
		
		If !lRetPreFat //Chamada de apontamentos, tem filtro
		
			Eval(bFiltroFSL)
			Eval(bFiltroFSI)
			Eval(bFiltroFSR)

		EndIf
		
	EndIf
	
Else

	MsgStop(STR0079, STR0074) // "A retificação não é um adiamento." ## "Não é possível cancelar"
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001Grv ³ Autor ³ Alexandre B. Silva                   ³ Data ³ 09/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gravaçao de retificações                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001Grv(oGetFSL,aColsFSL,aHeaderFSL,aRecsFSL, ;                          ³±±
±±³          ³          oGetFSI,aColsFSI,aHeaderFSI,aRecsFSI, ;                          ³±±
±±³          ³          oGetFSR,aColsFSR,aHeaderFSR,aRecsFSR, ;                          ³±±
±±³          ³          oGetFS8,aColsFS8,aHeaderFS8,aRecsFS8, lRecarga, aTotPFat, oNo)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	oGetFSL		=> Objeto da GetDados de Apontamentos de Horas
					aColsFSL		=> aCols da GetDados de Apontamentos de Horas
					aHeaderFSL	=> aHeader da GetDados de Apontamentos de Horas
					aRecsFSL		=> array de Recnos de Apontamentos de Horas
					oGetFSI	 	=> Objeto da GetDados de Apontamentos de Despesas
					aColsFSI		=> aCols da GetDados de Apontamentos de Despesas
					aHeaderFSI	=> aHeader da GetDados de Apontamentos de Despesas
					aRecsFSI		=> array de Recnos de Apontamentos de Despesas
					oGetFSR	 	=> Objeto da GetDados de Eventos Contratuais
					aColsFSR		=> aCols da GetDados de Eventos Contratuais
					aHeaderFSR	=> aHeader da GetDados de Eventos Contratuais
					aRecsFSR		=> array de Recnos de Eventos Contratuais        
					oGetFS8	 	=> Objeto da GetDados de Retificações
					aColsFS8		=> aCols da GetDados de Retificaçoes
					aHeaderFS8	=> aHeader da GetDados de Retificações
					aRecsFS8		=> array de Recnos de Retificações
					lRecarga		=> Flag lógico que define se haverá ou não recarga das tabelas em memória
					aTotPFat		=> array de totalizadores de pre-fatura (utilizado qdo. for fazer recarga de memória
					oNo			=> Bitmap de marcação (vazio), p/ recarga da tela
/*/

Static Function GVM001Grv(	oGetFSL, aColsFSL, aHeaderFSL, aRecsFSL, ;
		 							oGetFSI, aColsFSI, aHeaderFSI, aRecsFSI, ;
									oGetFSR, aColsFSR, aHeaderFSR, aRecsFSR, ;							
									oGetFS8, aColsFS8, aHeaderFS8, aRecsFS8, ;
									lRecarga, aTotPFat, oNo	)     
							
Local nLenAntigo	:= 0			// Quantidade de registros de retificação pre-existentes
Local nLenCols		:= 0			// Var. auxiliar para quantidade de linhas dos aCols
Local nPosOrigem	:= 0			// Posição do campo de origem da retificação
Local nPosDelFS8	:= 0			// Posição do flag de deleção do aColsFS8
Local nPosCpoFS8	:= 0			// Variável auxiliar para gravação dos campos do FS8
Local nLoop			:= 0			// Variável de controle para laços FOR 
Local nPosSaldo		:= 0			// Var. auxiliar para conter a posição do campo SALDO nos apontamentos (FSL e FSI)
Local nPosNarrat	:= 0			// Posicao do campo FSL_NARRAT
Local aImpostos		:= {}			// Array para cálculo de impostos
Local nPosTotFSL	:= 0			// Posição do valor total de honorários
Local nValAbatSu	:= 0.00			// Valor auxiliar para abatimento suplementar
Local aTotRet		:= {}			// Array auxiliar para abatimento das retificacoes no FTP
Local nPosRet		:= 0			// Variavel de controle auxiliar para o array de retificacoes

Begin Transaction // Inicia Transação

	nLenAntigo	:= Len(aRecsFS8) // Quantidade de retificações originais
	
	nLenCols		:= Len(aColsFS8) // Quantidade de retificações atuais
	
	nPosOrigem	:= GDFieldPos("FS8_ORIGEM",aHeaderFS8) // Posição do campo de origem
	
	nPosDelFS8	:= Len(aHeaderFS8)+1 // Posição do flag de deleção
	
	For nLoop := 1 to nLenCols  //Percorre aCols
	
			If aColsFS8[nLoop][nPosDelFS8] // Registro excluído
			
				If nLoop <= nLenAntigo // Verifica se é retificação pre-existente
				
	            FS8->(DbGoTo(aRecsFS8[nLoop])) // Posiciona FS8
	            
	            FS8->(RecLock("FS8",.F.)) // Bloqueia registro para exclusão
	            FS8->(DbDelete()) // Exclui
	            FS8->(MsUnLock()) // Desbloqueia registro
	            
	   		EndIf
	   		
	   	ElseIf Empty(aColsFS8[nLoop][nPosOrigem]) // Registro não excluído e de origem manual
	   	
				If nLoop <= nLenAntigo // Retificação pre-existente
				
					FS8->(DbGoTo(aRecsFS8[nLoop])) // Posiciona registro
					
				EndIf
				
				FS8->(RecLock("FS8",nLoop>nLenAntigo)) // Bloqueia para inclusão ou alteração               
				
				aEval(aHeaderFS8, { | _x, _y | ; // Percorre aHeader para campos
											nPosCpoFS8	:= FS8->(FieldPos(_x[2])), ; // Verifica se o campo da GetDados faz parte da tabela
											If(nPosCpoFS8 > 0, ; // Se fizer parte da Tabela
                                    FS8->(FieldPut(nPosCpoFS8,aColsFS8[nLoop][_y])), ; // Atualiza campo
                                    Nil) } )// Se não fizer parte da tabela, não faz Nada                
                                    
				FS8->FS8_FILIAL := xFilial("FS8") // Atualiza Filial
				
				FS8->(MsUnlock()) // Desbloqueia registro
	   	
	   	EndIf                       
	   	   
   Next nLoop
   
	nLenCols	:= Len(aColsFSL) // Número de apontamentos de horas
	
	nPosSaldo	:= GDFieldPos("FSL_SALDO",aHeaderFSL) // Posição do saldo na GetDados
	nPosNarrat	:= GDFieldPos("FSL_NARRAT",aHeaderFSL) // Posicão da Narrativa

	aTotRet := {}

   For nLoop := 1 to nLenCols // Percorre aCols de honorários

  		FSL->(DbGoTo(aRecsFSL[nLoop])) // Posiciona tabela de apontamentos de horas
   		
		If lRetPreFat

			FTP->(DbOrderNickName("FTP_IDPFAT"))
	
			If FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT+FSL->FSL_CONTRA+FSL->FSL_ASSUNT))
			
				FTP->(RecLock("FTP",.F.))
				
				FTP->FTP_VLHONO := 	FTP->FTP_VLHONO - ;
											(FSL->FSL_SALDO * FSL->FSL_VLRUNI) + ;
											(oGetFSL:aCols[nLoop][nPosSaldo] * FSL->FSL_VLRUNI)
	
				FTP->(MsUnlock())
				
			EndIf
			
			If (nPosRet := aScan(aTotRet,{ | _aTot | _aTot[1] == FSL->FSL_CONTRA } ) ) > 0
			
				aTotRet[nPosRet][2] +=	(FSL->FSL_SALDO * FSL->FSL_VLRUNI) - ;
												(oGetFSL:aCols[nLoop][nPosSaldo] * FSL->FSL_VLRUNI)
												
			Else
			
				aAdd(aTotRet,{FSL->FSL_CONTRA, (FSL->FSL_SALDO * FSL->FSL_VLRUNI) - ;
															(oGetFSL:aCols[nLoop][nPosSaldo] * FSL->FSL_VLRUNI) } )
															
			EndIf

		EndIf

  		FSL->(RecLock("FSL",.F.)) // Bloqueia registro para alteração
  		FSL->FSL_SALDO := oGetFSL:aCols[nLoop][nPosSaldo]
   		
  		If nPosNarrat > 0 // Existe o campo FSL_NARRAT
   		
			If !Empty(oGetFSL:aCols[nLoop][nPosNarrat]) // Tem conteúdo, vai gravar

				MSMM(If(!Empty(FSL->FSL_CODRAT),FSL->FSL_CODRAT,Nil),TamSx3("FSL_NARRAT")[1],,;
						oGetFSL:aCols[nLoop][nPosNarrat],1,,,"FSL","FSL_CODRAT","FTZ")
						
			ElseIf !Empty(FSL->FSL_CODRAT) // Tem registro no FTZ, vai excluir
			     
				MSMM( FSL->FSL_CODRAT,,,,2,,,,,"FTZ" )				
			
			EndIf
   		
  		EndIf
   		
  		FSL->(MsUnlock()) // Desbloqueia tabela
      
	   	If Existblock("GVM001GR")
			ExecBlock("GVM001GR",.F.,.F.,)
		EndIf
   
   Next nLoop
   
	// Atualiza total de honorarios de contratos no FTP
   If lRetPreFat .And. Len(aTotRet) > 0
   
		For nLoop := 1 To Len(aTotRet)

	   	If FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT+aTotRet[nLoop][1]+Space(TamSX3("FTP_ASSUNT")[1]) ) )
	   	
	   		FTP->(RecLock("FTP",.F.))
	   		FTP->FTP_VLHONO -= aTotRet[nLoop][2]
	   		FTP->(MsUnlock())
	   		
	   	EndIf
	   	
		Next nLoop
   
   EndIf
   
	nLenCols	:= Len(aColsFSI) // Número de apontamentos de despesas
	
	nPosSaldo	:= GDFieldPos("FSI_SALDO",aHeaderFSI) // Posição do saldo na GetDados
	nPosNarrat	:= GDFieldPos("FSI_NARRAT",aHeaderFSI) // Posicão da Narrativa

	aTotRet := {}

   For nLoop := 1 to nLenCols // Percorre aCols de despesas

  		FSI->(DbGoTo(aRecsFSI[nLoop])) // Posiciona tabela de despesas
   		
		If lRetPreFat

			FTP->(DbOrderNickName("FTP_IDPFAT"))
	
			If FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT+FSI->FSI_CONTRA+FSI->FSI_ASSUNT))
			
				FTP->(RecLock("FTP",.F.))
				
				FTP->FTP_VLDESP := 	FTP->FTP_VLDESP - ;
											(FSI->FSI_SALDO * FSI->FSI_VLRUNI) + ;
											(oGetFSI:aCols[nLoop][nPosSaldo] * FSI->FSI_VLRUNI)
	
				FTP->(MsUnlock())
				
			EndIf
			
			If (nPosRet := aScan(aTotRet,{ | _aTot | _aTot[1] == FSI->FSI_CONTRA } ) ) > 0
			
				aTotRet[nPosRet][2] +=	(FSI->FSI_SALDO * FSI->FSI_VLRUNI) - ;
												(oGetFSI:aCols[nLoop][nPosSaldo] * FSI->FSI_VLRUNI)
												
			Else
			
				aAdd(aTotRet,{FSI->FSI_CONTRA, (FSI->FSI_SALDO * FSI->FSI_VLRUNI) - ;
															(oGetFSI:aCols[nLoop][nPosSaldo] * FSI->FSI_VLRUNI) } )
															
			EndIf

		EndIf

  		FSI->(RecLock("FSI",.F.)) // Bloqueia registro para alteração
  		FSI->FSI_SALDO 	:= oGetFSI:aCols[nLoop][nPosSaldo]
   		
  		If nPosNarrat > 0 // Existe o campo FSL_NARRAT
   		
			If !Empty(oGetFSI:aCols[nLoop][nPosNarrat]) // Tem conteúdo, vai gravar

				MSMM(If(!Empty(FSI->FSI_CODRAT),FSI->FSI_CODRAT,Nil),TamSx3("FSI_NARRAT")[1],,;
						oGetFSI:aCols[nLoop][nPosNarrat],1,,,"FSI","FSI_CODRAT","FTZ")
							
			ElseIf !Empty(FSI->FSI_CODRAT) // Tem registro no FTZ, vai excluir
				     
				MSMM( FSI->FSI_CODRAT,,,,2,,,,,"FTZ" )				
				
			EndIf
				
		EndIf
   		   		
  		FSI->(MsUnlock()) // Desbloqueia tabela
   
   	If Existblock("GVM001GR")
		ExecBlock("GVM001GR",.F.,.F.,)
	EndIf
   
   Next nLoop           
      
	// Atualiza total de honorarios de contratos no FTP
   If lRetPreFat .And. Len(aTotRet) > 0
   
		For nLoop := 1 To Len(aTotRet)

	   	If FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT+aTotRet[nLoop][1]+Space(TamSX3("FTP_ASSUNT")[1]) ) )
	   	
	   		FTP->(RecLock("FTP",.F.))
	   		FTP->FTP_VLDESP -= aTotRet[nLoop][2]
	   		FTP->(MsUnlock())
	   		
	   	EndIf
	   	
		Next nLoop
   
   EndIf

End Transaction // Finaliza transação

If lRetPreFat

	Begin Transaction

		nValAbatSu	:= aTotPFat[_PFTOTABSU] // Guarda abatimento suplementar, para nao ser sobreposto na carga

		// Chama a funçaõ para carregar aHeader e aCols de apontamentos e retificações
		GVM001Carg (aHeaderFSL,	aColsFSL,	aRecsFSL, ;
						aHeaderFSI,	aColsFSI,	aRecsFSI, ;
						aHeaderFSR,	aColsFSR,	aRecsFSR, ;
						aColsFS8,	aHeaderFS8,	aRecsFS8, ;
						aTotPfat,	oNo )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza pre-fatura³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FSP->(RecLock("FSP",.F.))
	
		FSP->FSP_VLREAL	:= VlrRealFSP(FSP->FSP_IDPFAT)
		FSP->FSP_VLRHON 	:= aTotPFat[_PFTOTHONO] // Atualiza honorários
		FSP->FSP_VLDESP	:= aTotPFat[_PFTOTDESP] // Atualiza despesas
		FSP->FSP_ABATSU	:= nValAbatSu // Atualiza abatimento suplementar
		
//		aTotPFat[_PFTOTABSU] := nValAbatSu // Atualiza variavel de tela
		
		// Cálculo de impostos
	
		FSP->FSP_IRRF		:= 0
		FSP->FSP_ISS		:= 0
		FSP->FSP_INSS		:= 0
		FSP->FSP_CSLL		:= 0
		FSP->FSP_PIS		:= 0
		FSP->FSP_COFINS	:= 0
	
		aAdd(aImpostos, aClone(GavCalcImp(FSP->FSP_VLRHON + FSP->FSP_VLEVCO + FSP->FSP_VLRCFI - ;
														FSP->FSP_ABATSU,FSP->FSP_NATHON,;
														FSP->FSP_CODCLI,FSP->FSP_LOJA,FSP->FSP_DATA)))
	
		aAdd(aImpostos, aClone(GavCalcImp(FSP->FSP_VLDESP + FSP->FSP_VLEVDE,FSP->FSP_NATDES,FSP->FSP_CODCLI,FSP->FSP_LOJA,FSP->FSP_DATA)))	
	
		For nLoop	:= 1 to 2
	
			FSP->FSP_IRRF		+= aImpostos[nLoop][_IIRRF]
			FSP->FSP_ISS		+= aImpostos[nLoop][_IISS]
			FSP->FSP_INSS		+= aImpostos[nLoop][_IINSS]
			FSP->FSP_CSLL		+= aImpostos[nLoop][_ICSLL]
			FSP->FSP_PIS		+= aImpostos[nLoop][_IPIS]
			FSP->FSP_COFINS	+= aImpostos[nLoop][_ICOFINS]
			
		Next nLoop
		
		If FSP->FSP_VLRHON + FSP->FSP_VLDESP + FSP->FSP_VLEVCO + FSP->FSP_VLEVDE + FSP->FSP_VLRCFI == 0 // Pre-Fatura ficou sem valor financeiro
		
			FSP->FSP_STATUS := "4"
			
		ElseIf FSP->FSP_STATUS == '4' // Sem valor financeiro anterior
		
			FSP->FSP_STATUS := '1'
			
		EndIf
		
		FSP->(MsUnlock())
		
	End Transaction
	
EndIf

If lRecarga // Faz a recarga de apontamentos e retificações para a memória
   

	// Chama a funçaõ para carregar aHeader e aCols de apontamentos e retificações
	GVM001Carg (aHeaderFSL,	aColsFSL,	aRecsFSL, ;
					aHeaderFSI,	aColsFSI,	aRecsFSI, ;
					aHeaderFSR,	aColsFSR,	aRecsFSR, ;
					aColsFS8,	aHeaderFS8,	aRecsFS8, ;
					aTotPfat,	oNo )

				
	If Len(aColsFSL) > 0 // Se houver honorários, atualiza GetDados
	
		oGetFSL:SetArray(aColsFSL)
		oGetFSL:Refresh()
		
	EndIf
	
	If Len(aColsFSI) > 0// Se houver despesas, atualiza GetDados
	
		oGetFSI:SetArray(aColsFSI)
		oGetFSI:Refresh()
		
	EndIf
	
	If Len(aColsFSR) > 0 // Se houver eventos contratuais, atualiza GetDados
	
		oGetFSR:SetArray(aColsFSR)
		oGetFSR:Refresh()
		
	EndIf

	oGetFS8:SetArray(aColsFS8)
	oGetFS8:Refresh()

EndIf

lMemRetif := .F.      

aLinkRet	:= {}
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM001Carg³ Autor ³ Alexandre B. Silva                   ³ Data ³ 09/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a carga de apontamentos e retificações para a memória                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM001Carg(aHeaderFSL,aColsFSL,aRecsFSL, ;  		                          ³±±
±±³          ³          aHeaderFSI,aColsFSI,aRecsFSI, ;                                  ³±±
±±³          ³          aHeaderFS8,aColsFS8,aRecsFS8, aTotPFat, oNo)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : 	aHeaderFSL	=> aHeader da GetDados de Apontamentos de Horas
					aColsFSL		=> aCols da GetDados de Apontamentos de Horas
					aRecsFSL		=> array de Recnos de Apontamentos de Horas
					aHeaderFSI	=> aHeader da GetDados de Apontamentos de Despesas
					aColsFSI		=> aCols da GetDados de Apontamentos de Despesas
					aRecsFSI		=> array de Recnos de Apontamentos de Despesas
					aHeaderFS8	=> aHeader da GetDados de Retificações
					aColsFS8		=> aCols da GetDados de Retificaçoes
					aRecsFS8		=> array de Recnos de Retificações
					aTotPFat		=> array com os totais da pre-fatura
					oNo			=> Objeto de marcação (bitmap)
/*/                     
Static Function GVM001Carg (aHeaderFSL, 	aColsFSL, 	aRecsFSL, ;
		 							aHeaderFSI, 	aColsFSI, 	aRecsFSI, ;
									aHeaderFSR, 	aColsFSR, 	aRecsFSR, ;
									aColsFS8, 		aHeaderFS8,	aRecsFS8, ;
									aTotPFat, 		oNo)
                 
Local aArea		 := BMKArea("FSL,FSI")

Local cAlias	 := ""
Local nVlrRet	 := 0.00

Local aTemp		 := {}			// Array temporário para carga de aHeader e aCols
Local nPosIDFSL	 := 0			// Posicao do campo FSL_MSIDEN
Local nPosIDFSI	 := 0			// Posicao do campo FSI_MSIDEN
Local cChaveAux	 := ""			// Variável para construção de chaves de procura

Local nPosTotFSL := 0 
Local nPosTotFSI := 0 
Local nPosTotFSR := 0 
Local nPosVlrFS8 := 0 
Local nPosFatFS8 := 0 
Local nPosAlias	 := 0
Local nPosIdPai	 := 0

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
								"FSL_NARRAT",;
								"FSL_MSIDEN" }

Local aCposFSI		:= {	"FSI_DATA",;
								"FSI_TIMEK",;
								"FSI_QUANT",;								
								"FSI_SALDO",;
								"FSI_VLRUNI",;
								"FSI_VLRTOT",;
								"FSI_CONTRA",;
								"FSI_ASSUNT",;
								"FSI_NARRAT",;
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta aHeader e Acols para GetDados de Honorarios (FSL)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeaderFSL := aClone(BMKHeader("FSL",aCposFSL))

If lRetPreFat

	MsAguarde( { || aTemp	:= GAVMACOLS( "FSL", aHeaderFSL, 2, "FSL_IDPFAT", xFilial("FSL") + FSP->FSP_IDPFAT ,	;
										{ || FSL->FSL_FILIAL + FSL->FSL_IDPFAT == xFilial("FSL") + FSP->FSP_IDPFAT } ) },;
					STR0002,STR0003) // Aguarde###Selecionando Apontamentos de Horas
					
Else

	MsAguarde( { || aTemp	:= GAVMACOLS( "FSL", aHeaderFSL, 2, "FSL_DTCONT", xFilial("FSL") ,	;
										{ || FSL->FSL_FILIAL == xFilial("FSL") } ) },;
					STR0002,STR0003) // Aguarde###Selecionando Apontamentos de Horas

EndIf

aColsFSL 	:= aTemp[ 1 ]                                 
aRecsFSL	:= aTemp[ 2 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta aHeader e Acols para GetDados de Despesas   (FSI)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aHeaderFSI := aClone(BMKHeader("FSI",aCposFSI))

If lRetPreFat

	MsAguarde( {|| aTemp	:= GAVMACOLS( "FSI", aHeaderFSI, 2, "FSI_IDPFAT", xFilial("FSI") + FSP->FSP_IDPFAT ,	;
									{ || FSI->FSI_FILIAL + FSI->FSI_IDPFAT == xFilial("FSI") + FSP->FSP_IDPFAT } ) }, ;
						STR0002,STR0005) // Aguarde###Selecionando Apontamentos de Despesas
Else

	MsAguarde( {|| aTemp	:= GAVMACOLS( "FSI", aHeaderFSI, 2, "FSI_DTCONT", xFilial("FSI") ,	;
									{ || FSI->FSI_FILIAL == xFilial("FSI") } ) }, ;
						STR0002,STR0005) // Aguarde###Selecionando Apontamentos de Despesas
								
EndIf

aColsFSI 	:= aTemp[ 1 ]
aRecsFSI	:= aTemp[ 2 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta aHeader e Acols para GetDados de Eventos    (FSR)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aHeaderFSR := aClone(BMKHeader("FSR",aCposFSR))
If lRetPreFat

	MsAguarde( {|| aTemp	:= GAVMACOLS( "FSR", aHeaderFSR, 2, "FSR_IDPFAT", xFilial("FSR") + FSP->FSP_IDPFAT ,	;
								{ || FSR->FSR_FILIAL + FSR->FSR_IDPFAT == xFilial("FSR") + FSP->FSP_IDPFAT } ) },;
					STR0002, STR0007 ) // Aguarde ### Selecionando Eventos Contratuais.

Else

	MsAguarde( {|| aTemp	:= GAVMACOLS( "FSR", aHeaderFSR, 2, "FSR_DTCONT", xFilial("FSR") ,	;
								{ || FSR->FSR_FILIAL == xFilial("FSR") } ) },;
					STR0002, STR0007 ) // Aguarde ### Selecionando Eventos Contratuais.
					
EndIf

aColsFSR 	:= aTemp[ 1 ]
aRecsFSR	:= aTemp[ 2 ]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta aHeader e Acols para GetDados de Retificacoes    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nPosIDFSL	:= GDFieldPos("FSL_MSIDEN",aHeaderFSL)
nPosIDFSI	:= GDFieldPos("FSI_MSIDEN",aHeaderFSI)

aHeaderFS8 := aClone(BMKHeader("FS8",aCposFS8))

aColsFS8	:= {}
aRecsFS8	:= {}

// Carrega os registros referentes aos apontamentos de honorários
MsAguarde( { || aEval ( aColsFSL, { |_Col| ;
								cChaveAux	:= xFilial("FS8") + "FSL" + _Col[nPosIDFSL], ; // Monta Chave Auxiliar
								aTemp	:= GAVMACOLS( "FS8", aHeaderFS8, 2, "FS8_IDPAI", cChaveAux ,	; // Gera aCols temporario para cada item
														{ || FS8->FS8_FILIAL + FS8->FS8_ALIAS + FS8->FS8_IDPAI == cChaveAux} ), ;
								aEval ( aTemp[1] , { |_x| aAdd(aColsFS8,aClone(_x)) } ), ; // Adiciona os itens ao acols real
								aEval	( aTemp[2] , { |_x| aAdd(aRecsFS8,_x) } ) } ),; // Adiciona os recnos ao arecs real
					 aEval ( aColsFSI, { |_Col| ;
								cChaveAux	:= xFilial("FS8") + "FSI" + _Col[nPosIDFSI], ;
								aTemp	:= GAVMACOLS( "FS8", aHeaderFS8, 2, "FS8_IDPAI", cChaveAux ,	;
													{ || FS8->FS8_FILIAL + FS8->FS8_ALIAS + FS8->FS8_IDPAI == cChaveAux } ), ;
								aEval ( aTemp[1] , { |_x| aAdd(aColsFS8,aClone(_x)) } ), ;
								aEval	( aTemp[2] , { |_x| aAdd(aRecsFS8,_x) } ) } ) },;
					STR0002,STR0032) // Aguarde###"Selecionando retificações"

BMKMarkCol(aHeaderFSL,aColsFSL,oNo,1) // Função para incluir elemento de mark no início do acols
BMKSeqCol(aHeaderFSL,aColsFSL,"Seq.",Nil,2) // Funcao para incluir numeracao no mark
BMKMarkCol(aHeaderFSI,aColsFSI,oNo,1) // Função para incluir elemento de mark no início do acols
BMKSeqCol(aHeaderFSI,aColsFSI,"Seq.",Nil,2) // Funcao para incluir numeracao no mark
BMKMarkCol(aHeaderFS8,aColsFS8,oNo,1) // Função para incluir elemento de mark no início do acols							


nPosTotFSL 	:= GDFieldPos("FSL_VLRTOT",aHeaderFSL) // Posição do valor total de honorários
nPosTotFSI 	:= GDFieldPos("FSI_VLRTOT",aHeaderFSI) // Posição do valor total de despesas
nPosTotFSR	:= GDFieldPos("FSR_VLREAL",aHeaderFSR) // Posicao do valor de eventos contratuais
nPosVlrFS8 	:= GDFieldPos("FS8_VLROP",aHeaderFS8) // Posição do valor de retificação
nPosFatFS8 	:= GDFieldPos("FS8_FATUR",aHeaderFS8) // Posição do tipo de retificação
nPosAlias	:= GDFieldPos("FS8_ALIAS",aHeaderFS8) // Posição do campo de alias
nPosIdPai	:= GDFieldPos("FS8_IDPAI",aHeaderFS8) // Posição do campo Id do apontamento ref. à retificação

// Inicializa array de totais da pre-fatura
//aFill(aTotPFat,0.00)

// Total de apont. de honorários
aTotPFat[_PFTOTHONO] := 0
aEval(aColsFSL, { | _aFSL | aTotPFat[_PFTOTHONO] += _aFSL[nPosTotFSL] } )

// Total de apont. de despeasas
aTotPFat[_PFTOTDESP] := 0
aEval(aColsFSI, { | _aFSI | aTotPFat[_PFTOTDESP] += _aFSI[nPosTotFSI] } )	

 // Vlr. dos ev. contratuais
aTotPFat[_PFTOTEVEN] := 0
aEval(aColsFSR, { | _aFSR | aTotPFat[_PFTOTEVEN] += _aFSR[nPosTotFSR] } )

// Valor total atual, baseado no que está efetivamente na pré-fatura
aTotPFat[_PFTOTATU] := aTotPFat[_PFTOTHONO] + aTotPFat[_PFTOTDESP] + aTotPFat[_PFTOTEVEN]

If lRetPreFat

	aTotPFat[_PFTOTCFIN] := FSP->FSP_VLRCFI // Vlr. da Cond. Financeira
	aTotPFat[_PFTOTABSU] := FSP->FSP_ABATSU
	
	aTotPFat[_PFTOTATU] += (FSP->FSP_VLRCFI - FSP->FSP_ABATSU)

EndIf

aTotPFat[_PFTOTPREV] := aTotPFat[_PFTOTATU]

aTotPFat[_PFTOTACRE]	:= 0
aTotPFat[_PFTOTDECR]	:= 0
aTotPFat[_PFTOTADIA]	:= 0

FSL->(DbOrderNickName("FSL_MSIDEN"))
FSI->(DbOrderNickName("FSI_MSIDEN"))

// Totalização de retificações em moeda
aEval(aColsFS8, { | _aFS8 | ; // Percorre retificações
							cAlias	:= _aFS8[nPosAlias], ; // Seleciona alias da retificação
							(cAlias)->(DbSeek(xFilial(cAlias)+_aFS8[nPosIdPai])), ; // Localiza apontamento referente
							nVlrRet := _aFS8[nPosVlrFS8] * (cAlias)->&(cAlias+"_VLRUNI"), ; // calcula vlr. da op. em moeda
							aTotPFat[If(_aFS8[nPosFatFS8]=="1",_PFTOTACRE,; // acréscimos
											If(_aFS8[nPosFatFS8]=="2", _PFTOTDECR,; // decréscimos
												_PFTOTADIA))] += nVlrRet }  ) // adiamentos

BMKArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM001LEG  | Autor ³ Alexandre B. Silva  ³ Data ³23/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status das pre-faturas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM001LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM001LEG()

Local aLegenda := { 	{"BR_AMARELO", 	STR0081 },; //"Pré-Fatura em Aberto"
							{"BR_VERDE", 		STR0082 },;	// "Liberada para Faturamento"
							{"BR_VERMELHO", 	STR0083 },;  // "Pré-Fatura já Faturada"
							{"BR_PRETO",		STR0084 },;  // "Sem Valor Monetário"
							{"BR_CINZA",		STR0085 },;  // "Pré-Fatura Aglutinada"
							{"BR_AZUL",			STR0104 } }  // "Pré-Fatura de Adiantamento."

BrwLegenda( STR0078, STR0077, aLegenda )	 //"Status de Pré-Faturas"###"Legenda"

Return .T.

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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VlrRealFSP | Autor ³ Alexandre B. Silva  ³ Data ³24/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o valor real de horas trabalhadas da pre-fatura    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VlrRealFSP(cIdPFat)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM001                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VlrRealFSP(cIdPFat)

Local nRet 	 := 0.00
Local aArea  := GetArea()
Local cQuery := ""

cQuery := " Select Isnull(Sum(FSL_HRCENT * FSL_VLRUNI),0) VLRTOT "
cQuery += "   From " + RetSqlName("FSL") + " "
cQuery += "  Where FSL_FILIAL = '" + xFilial("FSL") + "' "
cQuery += "    And FSL_IDPFAT = '" + cIdPFat + "' "
cQuery += "    And FSL_APPRIM = '2' "
cQuery += "    And D_E_L_E_T_ = ' ' "

If Select("TMPQRY") > 0
	TMPQRY->(DbCloseArea())
EndIf

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TMPQRY",.F.,.T.)
TcSetField("TMPQRY","VLRTOT","N",12,2)

TMPQRY->(DbGoTop())
nRet := TMPQRY->VLRTOT

TMPQRY->(DbCloseArea())

RestArea(aArea)

Return nRet
