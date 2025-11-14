#include "gavm035.ch"
#include "Protheus.ch"

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³ GAVM035  ³ Autor ³ Ronald Piscioneri   ³ Data ³ 24/01/2007 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Rotina de alteracao de narrativas em despesas              ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³ GAVM035()						                          	³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso	   ³ SIGAGAV - Gestao Advocaticia                         		³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GAVM035()
Local aCores	:= {}			//Cores para mbrowse (vazio por nao haver legenda nesta rotina
Local cFiltro	:= ""			//Expressao de filtro a ser utilizada pela FilBrowse
Private aIndFSI	:= {}			//Parametro obrigatorio para FilBrowse
Private bFiltro	:= {|| }		//Bloco de Codigo a ser passado para FilBrowse, juntamente com a expressao cFiltro

Private cCadastro := STR0001 	//"Alterar Narrativa de Despesas"
Private aRotina	:= MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra a mBrowse, somente para despesas geradas pelo caixinha e que nao geraram pre-faturas/faturas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := 	"FSI->FSI_FILIAL == '" + xFilial("FSI") + "' .AND. FSI->FSI_IDPFAT == '" + Space( TamSx3("FSI_IDPFAT")[1] ) + "' .AND. FSI->FSI_ORIGEM = 'GAVM020" + Space(TamSx3("FSI_ORIGEM")[1] - 7) +"'"
bFiltro := 	{ || FilBrowse( "FSI", @aIndFSI, @cFiltro ) }
MsAguarde( 	{ || Eval(bFiltro) } , STR0006, STR0007 )	// "Aguarde","Filtrando as despesas geradas pelo caixinha"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a mBrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(06,01,22,75,"FSI",,,,,,aCores)
Return(Nil)



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³GVM035Pesq³ Autor ³Ronald Piscioneri      ³ Data ³24/01/2007³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³Pesquisa na tela de browse - necessário por causa do filtro ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³GVM035Pesq()                                                ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³GAVM035 - Alterar Narrativa de Despesa                      ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function GVM035Pesq(cAlias,nReg,nOpc)
Local nOrder := FSI->(IndexOrd())
Local nRecno := 0

AxPesqui(cAlias,nReg,nOpc)     

nRecno := FSI->(Recno())
FSI->(DbSetOrder(nOrder))
Eval(bFiltro)
FSI->(DbGoto(nRecno))
	
Return(Nil)



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ³GVM035ALT ³ Autor ³Ronald Piscioneri      ³ Data ³29/01/2007³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³Alteracao da Narrativa da Despesa                           ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Sintaxe   ³GVM035Alt()                                                 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³ Uso      ³GAVM035 - Alterar Narrativa de Despesa                      ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function Gvm035Alt()
Local oDlg													//Objeto Dialog
Local aAreaFSI		:= FSI->(GetArea())				//Guarda area atual da tabela FSI
Local nOpt 			:= 0									//Opcao ao se pressionar botao OK da EnchoiceBar
Local cDoc			:= FSI->FSI_CODDOC				//Nr. Documento exibido na Dialog
Local cContrato		:= FSI->FSI_CONTRA				//Nr. Contrato exibido na Dialog
Local cDtEmissao 	:= DTOC(FSI->FSI_DATA)			//Data de Emissao da Despesa
Local cMemoNar		:= MSMM(("FSI")->&("FSI_CODRAT"),,,,,,,,,"FTZ")	//Narrativa lida da despesa posicionada no mBrowse
Local cDescAssunt 	:= FSI->FSI_ASSUNT + " - " + Posicione("FSB",1,xFilial("FSB")+FSI->FSI_ASSUNT,"FSB_DESCRI")	//Descricao do Assunto
Local cCliente    	:= FSI->FSI_CODCLI + " - " + Alltrim(Posicione("SA1",1,xFilial("SA1")+FSI->FSI_CODCLI+FSI->FSI_LOJA,"A1_NREDUZ"))	//Cod. e Nome do Cliente
Local cTimek	   	:= FSI->FSI_TIMEK  + " - " + Alltrim(Posicione("FSA",1,xFilial("FSA")+FSI->FSI_TIMEK,"FSA_APELID"))	//Cod. e Nome do Timekeeper
Local cIdPai 		:= FSI->FSI_MSIDEN // ID do apontamento, para replicacao nos filohos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Dialog³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
Define Font oBold Name "Arial" SIZE 0,-12 Bold
Define msDialog oDlg Title STR0009 From 000,000 To 240,500 Pixel 		//"Alterar narrativa da despesa"

@ 014,004 Say STR0010 		Font oBold of oDlg Pixel						//"Detalhes da Despesa"
@ 025,005 Say STR0011 		of oDlg Pixel										//"Documento"
@ 024,035 Get cDoc 			When .F. Size 40,5 of oDlg Pixel
@ 025,100 Say STR0012 		of oDlg Pixel										//"Contrato"
@ 024,122 Get cContrato 	When .F. Size 40,5 of oDlg Pixel
@ 025,190 Say STR0013 		of oDlg Pixel										//"Emissão"
@ 024,213 Get cDtEmissao	When .F. Size 30,5 of oDlg Pixel
@ 036,005 Say STR0014 		of oDlg Pixel										//"Assunto"
@ 035,035 Get cDescAssunt 	When .F. Size 212,5 of oDlg Pixel
@ 047,005 Say STR0015 		of oDlg Pixel										//"Cliente"
@ 046,035 Get cCliente 		When .F. Size 212,5 of oDlg Pixel
@ 058,005 Say STR0016 		of oDlg Pixel										//"Timekeeper"
@ 057,035 Get cTimek 		When .F. Size 212,5 of oDlg Pixel
@ 070,004 Say STR0017 		Font oBold Color CLR_BLUE of oDlg Pixel	//"Narrativa"
@ 078,005 Get cMemoNar 		Of oDlg Memo hScroll Size 241,36 Pixel

Activate msDialog oDlg Center On Init EnchoiceBar(oDlg,{|| oDlg:End() , nOpt := 1 },{||oDlg:End()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procede 'a alteracao, se escolhido Ok  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpt == 1

	MsAguarde( 	{ ||MSMM("FSI->FSI_NARRAT",TamSX3("FSI_NARRAT")[1],,cMemoNar,1,,,"FSI","FSI_CODRAT","FTZ") },STR0006,STR0008 )	// "Aguarde","Gravando a narrativa..."
	// Atualiza filhos
	FSI->(DbOrderNickName("FSI_IDPAI"))
	If FSI->(DbSeek(xFilial("FSI")+cIdPai))

		While !FSI->(Eof()) .And. FSI->FSI_FILIAL == xFilial("FSI") .And. FSI->FSI_IDPAI == cIdPai
		
			If FSI->FSI_STATUS  == '2' // Rateado
			
				MsAguarde( 	{ ||MSMM("FSI->FSI_NARRAT",TamSX3("FSI_NARRAT")[1],,cMemoNar,1,,,"FSI","FSI_CODRAT","FTZ") },STR0006,STR0008 )	// "Aguarde","Gravando a narrativa..."

			EndIf

			FSI->(DbSkip())

		EndDo
		
	EndIf
	
EndIf

RestArea(aAreaFSI)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local aRotina := {	{STR0002	, "Gvm035Pesq" , 0, 1},;	//"Pesquisar"
					{STR0003	, "AxVisual" 	, 0, 2},;	//"Visualizar"
					{STR0004	, "Gvm035Alt"	, 0, 4} }	//"Alterar"

Return aRotina