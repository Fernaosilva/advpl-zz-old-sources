#include "GAVM009A.ch"
#include "PROTHEUS.CH"

#define _EJUNCONTRA	"1" // Juncao de Contratos
#define _ECONTRATO	"2" // Contrato
#define _EJUNASSUN	"3" // Juncao de Assuntos
#define _EASSUNTO		"4" // Assunto

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GAVM009A  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de visualização de pre-faturas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV (Chamado pelo GAVM009)                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM009A(cAlias,nReg,nOpc,cFilBrow)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda (somente qdo chamada pelo browse)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {	{ "FSP_STATUS=='1'", "BR_AMARELO_OCEAN"	} , ;
						{ "FSP_STATUS=='2'", "BR_VERDE_OCEAN"		} , ;
						{ "FSP_STATUS=='3'", "BR_VERMELHO_OCEAN"	} , ;
						{ "FSP_STATUS=='4'", "BR_PRETO_OCEAN"		} , ;
						{ "FSP_STATUS=='5'", "BR_CINZA_OCEAN"		} , ;
						{ "FSP_STATUS=='6'", "BR_AZUL_OCEAN"		} }

DEFAULT cAlias		:= ""
DEFAULT nReg		:= 0
DEFAULT nOpc		:= 0
DEFAULT cFilBrow	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. )

// Private para filtro, quando chamado por outras rotinas
PRIVATE cFiltro := cFilBrow

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! AmIIn(65)
	Return .F.
EndIf

If Empty(cAlias)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Variaveis                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE aRotina := 	{ 	{ STR0037, "AxPesqui"	,	0,	1, 0 },; //"Pesquisar"
							{ STR0002, "GVM009APrc"	,	0,	2, 0 },; //"Visualizar"
							{ STR0054, "GVM009CON"	,	0,	2, 0 },; //"Consultar"
							{ STR0014, "GVM009Leg"	,   0,	8, 0 },; //"Legenda" --- Está no fonte GAVM009
							{ STR0055, "GVM009Exp"	,	0,  8, 0 } } //"Excel"
	
	PRIVATE cCadastro := STR0001   // "Visualização de Pré-Faturas"
	
	If !Empty(cFiltro)
	
		PRIVATE aIndFSP := {}
		PRIVATE bFiltro := { || MsAguarde({ || FilBrowse("FSP",@aIndFSP,@cFiltro)},"Aguarde. Filtrando Registros") }

		Eval(bFiltro)
		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse(,,,,"FSP",,,,,,aCores)
	
	If !Empty(cFiltro)
		
		EndFilBrw("FSP",aIndFSP)
		
	EndIf
	
Else

	GVM009APrc(cAlias,nReg,nOpc)
	
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009APrc³ Autor ³ Alexandre B. Silva    ³ Data ³ 27/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz o processamento para visualizacao da pre-fatura        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM009APrc(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GAVM009A                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM009APrc(cAlias,nReg,nOpc)

Local oExplorer
Local nPanelPFat	:= 0
Local nPanelCont	:= 0
Local nPanelAssu	:= 0
Local nPanelApon	:= 0
Local nPanelFatu	:= 0
Local nPanelEtap	:= 0

// Privates de contrato utilizadas em outras funções
Private oGetFSC
Private aRecsFSC	:= {}                            

// Privates de assunto utilizadas em outras funções
Private oGetFSB
Private aRecsFSB	:= {}

// Privates de faturas utilizadas em outras funções
Private oGetFTR
Private aRecsFTR	:= {}

// Privates de etapas utilizadas em outras funções
Private oGetFSU
Private aRecsFSU	:= {}

If !Empty(cFiltro)
	EndFilBrw("FSP",aIndFSP)
	FSP->(DbGoTo(nReg))
EndIf

RegToMemory("FSP",.F.)

FTP->(DbOrderNickName("FTP_IDPFAT"))

oExplorer := MsExplorer():New(STR0001,,,,,,.T.,.F.,.T.) //"Visualização de Pré-Faturas"

//oExplorer:AddSearchButton()
oExplorer:AddDefButton( "VERNOTA", STR0002, {|| GVM009AVis(oExplorer) },,,, STR0003 )  //"Visualizar"###"Visual"
oExplorer:AddDefButton( "FINAL", STR0004, {|| oExplorer:Deactivate() },,,, STR0005 )  //"Sair (Alt F4)"###"Sair"

MsAguarde({ || nPanelPFat 	:= GVM009APFa(oExplorer) } , STR0006) //"Aguarde. Carregando dados da Pré-Fatura."

MsAguarde({ || nPanelCont	:= GVM009ACto(oExplorer) }, STR0007) //"Aguarde. Carregando dados de Contratos."

MsAguarde({ || nPanelAssu	:= GVM009AAss(oExplorer) }, STR0008) //"Aguarde. Carregando dados de Assuntos."

MsAguarde({ || nPanelApon	:= GVM009AApo(oExplorer) }, STR0009) //"Aguarde. Carregando dados de Apontamentos."

MsAguarde({ || nPanelFatu	:= GVM009AFat(oExplorer) }, STR0010) //"Aguarde. Carregando dados de Faturas."

MsAguarde({ || nPanelEtap	:= GVM009AEtp(oExplorer) }, STR0044) //"Aguarde. Carregando dados de Etapas."

oExplorer:EndTree()

oExplorer:Activate(.T.,{|| .T. })
                                                  
If !Empty(cFiltro)
	Eval(bFiltro)
EndIf

Return Nil                                          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009APFa³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de pre-fatura                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM0009APfa(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GAVM009A                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GVM009APFa(oExplorer)

Local oPanel
Local nPanel	:= 0
Local aCoord 		:= {0,0,oExplorer:nPanelHeight,oExplorer:nPanelWidth}

nPanel := oExplorer:AddTree(PadR(STR0011+FSP->FSP_NUMPFA,150),"FOLDER5","FOLDER6",PadR("PREFAT",20)) //"Pré-Fatura "
oPanel := oExplorer:GetPanel(nPanel)

MsMGet():New("FSP", FSP->(Recno()), 2,,,,,aCoord,,,,,,oPanel,, .T.)

Return nPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009ACto³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de contratos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM009ACto(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009A                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GVM009ACto(oExplorer)
// aRecsFSC e oGetFSC são privates da rotina principal

Local cQuery		:= ""
Local aArea			:= GetArea()
Local aStruFTP	:= FTP->(DbStruct())

Local aHeadFSC		:= aClone(ApBuildHeader("FTP", {"FTP_IDPFAT","FTP_ASSUNT","FTP_STATUS"}))
Local aColsFSC		:= {}
Local nPosContra	:= GDFieldPos("FTP_CONTRA",aHeadFSC) + 1 // Acrescenta 1 porque posteriormente vai haver inclusão de um campo no início do acols

Local nLinCol
Local nPanel	:= 0
Local oPanel
Local oFolderFSC
Local oFolderSt

Local aTemp		:= {}

Local nRow		:= oExplorer:nPanelHeight
Local nCol		:= oExplorer:nPanelWidth

Local aCores	:= { 	LoadBitMap(GetResources(),"BR_AMARELO_OCEAN"), ;
							LoadBitMap(GetResources(),"BR_VERDE_OCEAN"), ;
							LoadBitMap(GetResources(),"BR_VERMELHO_OCEAN"),;
							LoadBitMap(GetResources(),"BR_PRETO_OCEAN") }

nPanel := oExplorer:AddItem(PadR(STR0012,150),"FOLDER5",PadR("CONTRATO",20)) //"Contrato(s)"

oPanel := oExplorer:GetPanel(nPanel)

oFolderFSC	:= TFolder():New(0,0,{STR0013},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.80) //"Contratos"

cQuery += "SELECT FTP.* "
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

AlignObject(oFolderFSC:aDialogs[1], { oGetFSC:oBrowse },1,1,{100})

oFolderSt	:= TFolder():New(nRow*0.81,0,{STR0014},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.19) //"Legenda"

@ 10,10 BITMAP RESOURCE "BR_AMARELO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,20 SAY STR0015 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL //"Minuta"

@ 20,10 BITMAP RESOURCE "BR_VERDE_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,20 SAY STR0016 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL //"Efetivo"
                                                               
@ 10,100 BITMAP RESOURCE "BR_VERMELHO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,110 SAY STR0017 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL //"Suspenso"

@ 20,100 BITMAP RESOURCE "BR_PRETO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,110 SAY STR0018 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL //"Encerrado"

FTPTMP->(DbCloseArea())

RestArea(aArea)

Return nPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009AAss³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de assuntos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM090AAss(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009A                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GVM009AAss(oExplorer)
// aRecsFSB e oGetFSB são privates da rotina principal

Local cQuery		:= ""
Local aArea			:= GetArea()
Local aStruFTP		:= FTP->(DbStruct())

Local aHeadFSB		:= aClone(ApBuildHeader("FTP", {"FTP_IDPFAT","FTP_STATUS"}))
Local aColsFSB		:= {}
Local nPosAssunt	:= GDFieldPos("FTP_ASSUNT",aHeadFSB) + 1 // Acrescenta 1 porque posteriormente vai haver inclusão de um campo no início do acols

Local nLinCol	:= 0
Local nLenCols	:= 0
Local nPanel	:= 0
Local oPanel
Local oFolderFSB
Local oFolderSt

Local aTemp		:= {}

Local nRow		:= oExplorer:nPanelHeight
Local nCol		:= oExplorer:nPanelWidth

Local aCores := {	LoadBitMap(GetResources(),"BR_VERDE_OCEAN") ,;
					 	LoadBitMap(GetResources(),"BR_BRANCO_OCEAN") ,;
					 	LoadBitMap(GetResources(),"BR_AMARELO_OCEAN") ,;
					 	LoadBitMap(GetResources(),"BR_VERMELHO_OCEAN") ,;
					 	LoadBitMap(GetResources(),"BR_CINZA_OCEAN") ,;
					 	LoadBitMap(GetResources(),"BR_PRETO_OCEAN")  }

nPanel := oExplorer:AddItem(PadR(STR0019,150),"FOLDER5",PadR("ASSUNTO",20)) //"Assunto(s)"

oPanel := oExplorer:GetPanel(nPanel)

oFolderFSB := TFolder():New(0,0,{STR0020},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.80) //"Assuntos"

cQuery 	:= "SELECT FTP.* "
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

AlignObject(oFolderFSB:aDialogs[1],{ oGetFSB:oBrowse },1,1,{100})	

oFolderFSB:aDialogs[1]:lActive := Len(aColsFSB) > 0

oFolderSt	:= TFolder():New(nRow*0.81,0,{STR0014},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.19) //"Legenda"

@ 10,10 BITMAP RESOURCE "BR_VERDE_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,20 SAY STR0021 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL //"Aberto para todos apontamentos."

@ 20,10 BITMAP RESOURCE "BR_BRANCO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,20 SAY STR0022 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL //"Aberto para apontamento de horas."
                                                               
@ 10,125 BITMAP RESOURCE "BR_AMARELO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,135 SAY STR0023 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL //"Aberto para apontamento de despesas."

@ 20,125 BITMAP RESOURCE "BR_VERMELHO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,135 SAY STR0024 SIZE 100,10 OF oFolderSt:aDialogs[1] PIXEL //"Liberado apenas para faturamento."

@ 10,240 BITMAP RESOURCE "BR_CINZA_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,250 SAY STR0025 SIZE 30,10 OF oFolderSt:aDialogs[1] PIXEL //"Encerrado."

@ 20,240 BITMAP RESOURCE "BR_PRETO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,250 SAY STR0026 SIZE 30,110 OF oFolderSt:aDialogs[1] PIXEL //"Transferido."

FTPTMP->(DbCloseArea())

RestArea(aArea)

Return nPanel
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009AApo³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de apontamentos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM009AApo(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009A                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GVM009AApo(oExplorer)

Local aArea			:= GetArea()

Local aHeadFSL		:= aClone(ApBuildHeader("FSL",{}))
Local aColsFSL		:= {}
Local aRecsFSL		:= {}

Local aHeadFSI		:= aClone(ApBuildHeader("FSI",{}))
Local aColsFSI		:= {}
Local aRecsFSI		:= {}

Local aHeadFSR		:= aClone(ApBuildHeader("FSR",{}))
Local aColsFSR		:= {}
Local aRecsFSR 	:= {}

Local aHeadFS8 	:= aClone(ApBuildHeader("FS8",{}))		// aHeader da tabela FS8
Local aColsFS8H	:= {}     	// aCols da tabela FS8
Local aColsFS8D	:= {}     	// aCols da tabela FS8
Local aRecsFS8H	:= {}			// Array com os Recnos da FS8 e chave de link dos apontamentos
Local aRecsFS8D	:= {}			// Array com os Recnos da FS8 e chave de link dos apontamentos

Local nPanel	:= 0
Local oPanel
Local oFolderApo
Local oFolderRtH
Local oFolderRtD

Local oGetFSL
Local oGetFSI
Local oGetFSR
Local oGetFS8H           		// Objeto GetDados do FS8
Local oGetFS8D

Local aTemp		:= {}
Local cChaveAux	:= ""
Local nIndCol		:= 0

Local nRow		:= oExplorer:nPanelHeight
Local nCol		:= oExplorer:nPanelWidth

nPanel := oExplorer:AddItem(PadR(STR0027,150),"FOLDER5",PadR("APONTAMENTO",20)) //"Apontamento(s)"
	
oPanel := oExplorer:GetPanel(nPanel)

oFolderApo := TFolder():New(0,0,{STR0028,STR0029,STR0030},{"HEADER","HEADER","HEADER"},oPanel,,,, .T., .F.,1,50) //"Honorários"###"Despesas"###"Eventos Contratuais"

aTemp := GAVMACOLS( "FSL", aHeadFSL, 2, "FSL_IDPFAT", xFilial("FSL") + FSP->FSP_IDPFAT,	;
					{ || FSL->FSL_FILIAL == xFilial("FSL") .and. ;
						 FSL->FSL_IDPFAT == FSP->FSP_IDPFAT} )

aColsFSL := aTemp[ 1 ]
aRecsFSL := aTemp[ 2 ]

oGetFSL	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderApo:aDialogs[1],aHeadFSL,aColsFSL)

oGetFSL:bChange := { || GVM009ARet(oGetFSL:oBrowse:nAt,aRecsFS8H,aColsFS8H,oGetFS8H) }

aTemp := GAVMACOLS( "FSI", aHeadFSI, 2, "FSI_IDPFAT", xFilial("FSI") + FSP->FSP_IDPFAT,	;
					{ || FSI->FSI_FILIAL == xFilial("FSI") .and. ;
						 FSI->FSI_IDPFAT == FSP->FSP_IDPFAT} )

aColsFSI := aTemp[ 1 ]
aRecsFSI := aTemp[ 2 ]

oGetFSI	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderApo:aDialogs[2],aHeadFSI,aColsFSI)

oGetFSI:bChange := { || GVM009ARet(oGetFSI:oBrowse:nAt,aRecsFS8D,aColsFS8D,oGetFS8D) }

aTemp := GAVMACOLS( "FSR", aHeadFSR, 2, "FSR_IDPFAT", xFilial("FSR") + FSP->FSP_IDPFAT,	;
					{ || FSR->FSR_FILIAL == xFilial("FSR") .and. ;
						 FSR->FSR_IDPFAT == FSP->FSP_IDPFAT} )

aColsFSR := aTemp[ 1 ]
aRecsFSR := aTemp[ 2 ]

oGetFSR	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderApo:aDialogs[3],aHeadFSR,aColsFSR)

oFolderRtH := TFolder():New(nRow*0.50,0,{STR0031},{"HEADER"},oFolderApo:aDialogs[1],,,, .T., .F.,1,50) //"Retificações"
oFolderRtD := TFolder():New(nRow*0.50,0,{STR0031},{"HEADER"},oFolderApo:aDialogs[2],,,, .T., .F.,1,50) //"Retificações"

// Carrega as retificações referentes aos apontamentos de honorários
aEval ( aRecsFSL, { |_nRec, _nInd| ;
							nIndCol	:= _nInd, ;
							FSL->(DbGoTo(_nRec)), ;
							cChaveAux	:= xFilial("FS8") + "FSL" + FSL->FSL_MSIDEN, ; // Monta Chave Auxiliar
							aTemp	:= GAVMACOLS( "FS8", aHeadFS8, 2, "FS8_IDPAI", cChaveAux ,	; // Gera aCols temporario para cada item
														{ || FS8->FS8_FILIAL + FS8->FS8_ALIAS + FS8->FS8_IDPAI == cChaveAux } ) , ;
							aEval ( aTemp[1] , { |_x| aAdd(aColsFS8H,aClone(_x)) } ), ; // Adiciona os itens ao acols real
							aEval	( aTemp[2] , { |_x| aAdd(aRecsFS8H,{_x,nIndCol}) } ) } ) // Adiciona os recnos ao arecs real

oGetFS8H	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderRtH:aDialogs[1],aHeadFS8,aColsFS8H)
												
// Carrega as retificações referentes aos apontamentos de despesas
aEval ( aRecsFSI, { |_nRec, _nInd| ;          
							nIndCol	:= _nInd, ;
							FSI->(DbGoTo(_nRec)), ;
							cChaveAux	:= xFilial("FS8") + "FSI" + FSI->FSI_MSIDEN, ; // Monta Chave Auxiliar
							aTemp	:= GAVMACOLS( "FS8", aHeadFS8, 2, "FS8_IDPAI", cChaveAux ,	; // Gera aCols temporario para cada item
														{ || FS8->FS8_FILIAL + FS8->FS8_ALIAS + FS8->FS8_IDPAI == cChaveAux } ) , ;
							aEval ( aTemp[1] , { |_x| aAdd(aColsFS8D,aClone(_x)) } ), ; // Adiciona os itens ao acols real
							aEval	( aTemp[2] , { |_x| aAdd(aRecsFS8D,{_x,nIndCol}) } ) } ) // Adiciona os recnos ao arecs real
							

oGetFS8D	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderRtD:aDialogs[1],aHeadFS8,aColsFS8D)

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

RestArea(aArea)

Return nPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009ARet³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza GetDados de retificações de apontamentos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM009ARet(nLin,aRecs,aCols,oGet)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009A                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVM009ARet(nLin,aRecs,aCols,oGet)

Local aColsGet	:= {}

aEval(aRecs, { | _aRec, _nInd | If(_aRec[2]==nLin,aAdd(aColsGet,aClone(aCols[_nInd])),Nil) } )
oGet:aCols := aColsGet
oGet:oBrowse:Refresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009AFat³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de faturas                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM009AFat(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009A                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/       
Static Function GVM009AFat(oExplorer)

// aRecsFTR e oGetFTR são privates da rotina principal
Local aHeadFTR		:= aClone(ApBuildHeader("FTR", {"FTR_IDFAT"}))
Local aColsFTR		:= {}

Local nPanel	:= 0
Local oPanel
Local oFolderFTR

Local cQuery := ""              
Local aStruFTR	:= FTR->(DbStruct())
Local aArea	:= GetArea()

If FSP->FSP_STATUS $ '3|5|6' // Faturada, Aglutinada ou Ant. Receb. - Só esses status possuem faturas

	cQuery := "SELECT * "
	cQuery += "FROM " + RetSqlName("FTR") + " FTR "
	cQuery += "WHERE FTR.FTR_FILIAL = '" + xFilial("FTR") + "' "
	cQuery += "  AND FTR.FTR_IDFAT IN ( SELECT FSX_IDFAT " 
	cQuery += "                         FROM " + RetSqlName("FSX") + " FSX "
	cQuery += "                         WHERE FSX.FSX_FILIAL = '" + xFilial("FSX") + "'  "	
	cQuery += "                         AND FSX.FSX_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
	cQuery += "                         AND FSX.D_E_L_E_T_ = ' ' ) "
	cQuery += "  AND FTR.D_E_L_E_T_ = ' ' "
	cQuery += "ORDER BY FTR.FTR_NUMFAT"
		
	cQuery := ChangeQuery(cQuery)
	
	If Select("FTRTMP") > 0
		
		FTRTMP->(DbCloseArea())
			
	EndIf
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FTRTMP', .F., .T.)	
	
	aEval(aStruFTR,{ | _Stru | If(_Stru[2] != "C",TcSetField("FTRTMP",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
	
	aTemp	:= GAVMACOLS("FTRTMP",aHeadFTR,2,1, , , ,.T.)
	
	aColsFTR := aTemp[1]
	aRecsFTR	:= aTemp[2]	
	
	If Len(aColsFTR) > 0
	
		nPanel := oExplorer:AddItem(PadR(STR0032,150),"FOLDER5",PadR("FATURA",20)) //"Fatura(s)"
		
		oPanel := oExplorer:GetPanel(nPanel)
		
		oFolderFTR := TFolder():New(0,0,{STR0033},{"HEADER"},oPanel,,,, .T., .F.,1,50)	 //"Faturas"
		
		oGetFTR	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
														, , , ,oFolderFTR:aDialogs[1],aHeadFTR,aColsFTR)
		
		AlignObject(oFolderFTR:aDialogs[1],{ oGetFTR:oBrowse },1,1,{100})
		AlignObject(oPanel,{oFolderFTR},1,1,{100})
	
	EndIf
	
	FTRTMP->(DbCloseArea())
	
	RestArea(aArea)
	
EndIf // FSP->STATUS $ '3|4|6'

Return nPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009AEtp³ Autor ³ Alexandre B. Silva    ³ Data ³ 22/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a carga da tela de etapas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM009AEtp(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009A                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GVM009AEtp(oExplorer)
// aRecsFSU e oGetFSU são privates da rotina principal

Local cQuery		:= ""
Local aArea			:= GetArea()
Local aStruFSU		:= FSU->(DbStruct())

Local aHeadFSU		:= aClone(ApBuildHeader("FSU"))
Local aColsFSU		:= {}
Local nPosContra	:= GDFieldPos("FSU_STATUS",aHeadFSU) + 1 // Acrescenta 1 porque posteriormente vai haver inclusão de um campo no início do acols

Local nLinCol
Local nPanel	:= 0
Local oPanel
Local oFolderFSC
Local oFolderSt

Local aTemp		:= {}

Local nRow		:= oExplorer:nPanelHeight
Local nCol		:= oExplorer:nPanelWidth

Local aCores	:= { 	LoadBitMap(GetResources(),"BR_VERDE_OCEAN"), ;
							LoadBitMap(GetResources(),"BR_AMARELO_OCEAN"), ;
							LoadBitMap(GetResources(),"BR_VERMELHO_OCEAN"),;
							LoadBitMap(GetResources(),"BR_PRETO_OCEAN") }

nPanel := oExplorer:AddItem(PadR(STR0045,150),"FOLDER5",PadR("ETAPA",20)) //"Etapa(s)"

oPanel := oExplorer:GetPanel(nPanel)

oFolderFSU	:= TFolder():New(0,0,{STR0046},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.80) //"Etapas"

cQuery := "SELECT * "
cQuery += "FROM " + RetSqlName("FSU") + " FSU "
cQuery += "WHERE FSU.FSU_FILIAL = '" + xFilial("FSU") + "' "
cQuery += "  AND FSU.FSU_PREFAT = '" + FSP->FSP_NUMPFA + "' "
cQuery += "  AND FSU.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY FSU.FSU_TIPENT, FSU.FSU_SEQETA "

cQuery := ChangeQuery(cQuery)

If Select("FSUTMP") > 0

	FSUTMP->(DbCloseArea())
	
EndIf

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FSUTMP', .F., .T.)	

aEval(aStruFSU,{ | _Stru | If(_Stru[2] != "C",TcSetField("FSUTMP",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
	
aTemp	:= GAVMACOLS("FSUTMP",aHeadFSU,2,1, , , ,.T.)

aColsFSU := aTemp[1]
aRecsFSU	:= aTemp[2]

BMKMarkCol(aHeadFSU,aColsFSU,aCores[1],1)

FSUTMP->(DbGoTop())

nLinCol := 0

FSUTMP->(DbEval( { ||	aColsFSU[++nLinCol][1] := aCores[Val(FSU->FSU_STATUS)]	 } ) )
											
oGetFSU	:= MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
												, , , ,oFolderFSU:aDialogs[1],aHeadFSU,aColsFSU)

AlignObject(oFolderFSU:aDialogs[1], { oGetFSU:oBrowse },1,1,{100})

oFolderSt	:= TFolder():New(nRow*0.81,0,{STR0014},{"HEADER"},oPanel,,,, .T., .F.,nCol,nRow*0.19) //"Legenda"

@ 10,10 BITMAP RESOURCE "BR_VERDE_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,20 SAY STR0047 SIZE 50,10 OF oFolderSt:aDialogs[1] PIXEL //"Etapa em aberto"

@ 20,10 BITMAP RESOURCE "BR_AMARELO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,20 SAY STR0048 SIZE 50,10 OF oFolderSt:aDialogs[1] PIXEL //"Etapa iniciada"
                                                               
@ 10,100 BITMAP RESOURCE "BR_VERMELHO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 10,110 SAY STR0049 SIZE 50,10 OF oFolderSt:aDialogs[1] PIXEL //"Etapa encerrada"

@ 20,100 BITMAP RESOURCE "BR_PRETO_OCEAN" SIZE 07,07 NOBORDER ADJUST OF oFolderSt:aDialogs[1] PIXEL
@ 20,110 SAY STR0050 SIZE 50,10 OF oFolderSt:aDialogs[1] PIXEL //"Etapa saltada"

FSUTMP->(DbCloseArea())

RestArea(aArea)

Return nPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009AVis³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualização detalhada de itens da pre-fatura              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM009AVis(oExplorer)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009A                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVM009AVis(oExplorer)

Local cCargo	:= AllTrim(oExplorer:oTree:GetCargo())
Local nRec		:= 0 

// Privates para Visualiação de contratos
Private aMemosGGAV	:= {} // Apenas para compatibilizacao com GVA009Vis
Private lG009Auto		:= .F.
Private cTitulo := STR0034 //"Consulta de Contratos"

Private cCadastro := ""
	
Do Case

	Case cCargo == "CONTRATO"
			
		If Len(aRecsFSC) > 0

			cCadastro := STR0034 //"Consulta de Contratos"
	
			nRec	:= aRecsFSC[oGetFSC:oBrowse:nAt]
			FTP->(DbGoTo(nRec))
			FSC->(DbGoTo(GavContrato(FTP->FTP_CONTRA,FTP->FTP_DATFIM)))
	
			GVA009Vis("FSC",nRec,2)
			
		Else 
		
			MsgStop(STR0053) // "Não há dados para visualizar."

		EndIf

	Case cCargo == "ASSUNTO"
	
		If Len(aRecsFSB) > 0

			Private lG008Auto := .F.
			
			cCadastro := STR0035 //"Consulta de Assuntos"
	
			nRec := aRecsFSB[oGetFSB:oBrowse:nAt]
			FTP->(DbGoTo(nRec))
			
			// aRecsFSB e oGetFSB são privates da rotina principal
			FSB->(DbOrderNickName("FSB_CONTRA"))
			FSB->(DbSeek(xFilial("FSB")+FTP->FTP_CONTRA+FTP->FTP_ASSUNT))
			GVA008Man("FSB",nRec,2)
			
		Else 
		
			MsgStop(STR0053) // "Não há dados para visualizar."

		EndIf

	Case cCargo == "FATURA"
	
		If Len(aRecsFTR) > 0

			cCadastro := STR0036 //"Consulta de Faturas"
			
			nRec := aRecsFTR[oGetFTR:oBrowse:nAt]
			FTR->(DbGoTo(nRec))
			
			axVisual("FTR",nRec,2)
			
		Else 
		
			MsgStop(STR0053) // "Não há dados para visualizar."

		EndIf
		
	Case cCargo == "ETAPA"
	
		If Len(aRecsFSU) > 0

			cCadastro := STR0051 //"Consulta de Etapas"
			
			nRec := aRecsFSU[oGetFSU:oBrowse:nAt]
			FSU->(DbGoTo(nRec))
			
			GVM014Manu(5)
			
		Else 
		
			MsgStop(STR0053) // "Não há dados para visualizar."

		EndIf

EndCase
			
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009ATot³ Autor ³ Alexandre B. Silva    ³ Data ³ 20/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o total bruto ou liquido da pre-fatura             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM009ATot(cIdPFat,nOpcao)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico e Inic.Padrão dos campo FSP_VLRBRU e FSP_VLRLIQ   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parâmetros: cIdPFat 	-> ID da Pré-Fatura
				nOpcao	-> Tipo de Retorno: 1=Vlr.Bruto, 2=Vlr Liquido
/*/
Function Gvm009ATot(cIdPFat,nOpcao)

Local nRet	:= 0.00
Local aArea	:= BmkArea("FSP")

Default nOpcao := 1

FSP->(DbOrderNickName("FSP_IDPFAT"))
If FSP->(DbSeek(xFilial("FSP")+cIdPFat))

	nRet	:= FSP->FSP_VLRHON + FSP->FSP_VLDESP + FSP->FSP_VLEVCO + FSP->FSP_VLEVDE + FSP->FSP_VLRCFI - FSP->FSP_ABATSU
	
	If nOpcao == 2 // Desconta Impostos
	
		nRet -= (FSP->FSP_IRRF + FSP->FSP_ISS + FSP->FSP_INSS + FSP->FSP_CSLL + FSP->FSP_PIS + FSP->FSP_COFINS)
		
	EndIf
	
EndIf

BmkArea(aArea)

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009LEG  | Autor ³ Alexandre B. Silva  ³ Data ³23/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status das pre-faturas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM009LEG()

Local aLegenda := { 	{"BR_AMARELO_OCEAN", 	STR0038 } ,; //"Pré-Fatura em Aberto"
							{"BR_VERDE_OCEAN", 		STR0039 } ,; // "Liberada para Faturamento."
							{"BR_VERMELHO_OCEAN", 	STR0040 } ,; // "Pré-Fatura já Faturada"
							{"BR_PRETO_OCEAN",		STR0041 } ,; // "Sem Valor Monetário".
							{"BR_CINZA_OCEAN",		STR0042 } ,;  // "Pré-Fatura Aglutinada."
							{"BR_AZUL_OCEAN",			STR0043 } }  // "Pré-Fatura de Adiantamento."

BrwLegenda( STR0052, STR0014, aLegenda )	 //"Status de Pré-Faturas"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM009EXP  | Autor ³ Alexandre B. Silva  ³ Data ³13/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exporta browse para Excel                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM009EXP()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM009EXP

Local aHeader := aClone(ApBuildHeader("FSP"))

DlgToExcel({ { "GETDB",cCadastro,aHeader,"FSP"} } )

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM009CON ³ Autor ³ Alexandre B. Silva    ³ Data ³ 27/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a consulta para visualizacao da pre-fatura impressa    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM009CON				                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GAVM009A	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM009CON()

Local aArea 		:= GetArea()
Local cFilePF 		:= "PF"+FSP->FSP_NUMPFA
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
    
	DEFINE MSDIALOG oDlg TITLE STR0056 FROM 400, 10 TO 660, 600 of oMainWnd PIXEL   //"Seleção de Pré-Faturas"
	    
		oPanel := TPanel():New(,,,oDlg, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	    
		@ 12,09 TO 93, 286  LABEL OF oDlg  	PIXEL
	    
		@ 20,15 SAY STR0057 SIZE 100,07 OF oDlg PIXEL //"Total de Pré-Faturas Impressas"
	    
	    @ 35,65 MSGET oTotalNF VAR nTotalNF SIZE 025,09 OF oDlg PIXEL	WHEN .F.
	    
		@ 20,120 SAY STR0058 SIZE 120,07 OF oDlg PIXEL //"Pré-Faturas em Ms-Word"
	    
	    oCombo := TComboBox():New(35,120,{ | U | If( PCount() == 0, cCombo, cCombo := U ) },aCombo,80,50,oDlg,,{|SELF|GVM09ACBOX(cQPathRelt,cCombo)},,,, .T. ,,, .F. ,{||  .T. }, .F. ,,,,"cCombo")
		
		DEFINE SBUTTON oBt1 FROM 105, 255 TYPE 1 ACTION (nOpca:=1,oDlg:End()) ENABLE OF oDlg PIXEL
	
	ACTIVATE MSDIALOG oDlg CENTERED
    
Else 
    
    MsgInfo(STR0059) //"Não há Pré-Faturas Impressas..."

EndIf

RestArea(aArea)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM09ACBOX³ Autor ³ Alexandre B. Silva    ³ Data ³ 23/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra a Pre-Fatura impressa no ComboBox                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM09ACBOX(cQPathRelt,cCombo)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVM009CON                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM09ACBOX(cQPathRelt,cCombo)

Local cFileWord :=  trim(cCombo)

If !(Empty(nTotalNF)).and.!(Empty(cFileWord))
    QA_OPENARQ(cQPathRelt+cFileWord)
Endif

Return 