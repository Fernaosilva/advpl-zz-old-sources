#INCLUDE "CALA20.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
Programa  : CALA20    Autor: Manoel             Data:  23/11/01
Descricao : CADASTRO DE CORES
Uso       : TEMPLATE DE CALCADOS
/*/

Template Function CALA20()

CHKTEMPLATE("CAL")

Private cTab := "18"
Private cIndex
Private cKey
Private cCondicao
Private cAlias := "SX5"
Private cCadastro := STR0001 //"Cores"
Private nOpc    := 0
Private aRotina := {{OemToAnsi(STR0002) , "axPesqui"   , 0, 1}, ;  && Pesquisar // //"Pesquisar"
{OemToAnsi(STR0003), 'U_CALA20COR(2)', 0, 2}, ;       && Visualizar // //"Visualizar"
{OemToAnsi(STR0004)   , 'U_CALA20COR(3)', 0, 3}, ;       && Incluir // //"Incluir"
{OemToAnsi(STR0005)   , 'U_CALA20COR(4)', 0, 4, 2}, ;    && Alterar // //"Alterar"
{OemToAnsi(STR0006)   , 'U_CALA20COR(5)', 0, 5, 1}}      && Excluir // //"Excluir"

dbSelectArea(cAlias)
dbSetOrder(1)

cFiltro := 'X5_TABELA == "'+cTab+'"'
U_GRD_AtvFilt(cAlias,cFiltro)
mBrowse(06, 01, 22, 75, "SX5")
U_GRD_DtvFilt(cAlias)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CALA20COR³ Autor ³  Manoel               ³ Data ³ 23/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Inclusao/Alteracao/Visualizacao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CALA20COR(nOpc)

cSayCpo1 := STR0007 //"Codigo"
cSayCpo2 := STR0008 //"Descricao"
cSayCpo3 := STR0009 //"Descricao Espanhol"
cSayCpo4 := STR0010 //"Descricao Ingles"

U_GRD_TelSx5('U_GRD_Exc13()','U_COR_Check13()',nOpc)

Return

User Function COR_Check13()
If DbSeek(xFilial("SX5") + "18" + M->X5_CHAVE)
	MsgStop(STR0011) //"Ja existe esta Cor. Favor cadastrar outra!"
	Return(.f.)
EndIf
Return(.t.)


// Funcao de Exclusao
User Function GRD_Exc13()
Local lRet := .T.

If lRet
	nOpca := 1
	oDlg:End()
EndIf
Return lRet

User Function GRD_DtvFilt(cAlias)
Local cOldAlias := Alias()
DbSelectArea(cAlias)
Set Filter To
DbSelectArea(cOldAlias)
Return(Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³  COR_TelSX5   ³ Autor ³ Manoel           ³ Data ³21/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³  Funcao que monta Tela de Inclusao, alteracao e Exclusao   ³±±
±±³          ³  nas Tabelas do SX5                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³  Grade                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function  GRD_TelSx5(cFuncExc,cFuncCheck,nOpc)

If nOpc == 3
	M->X5_CHAVE   := Space(3)
	M->X5_DESCRI  := Space(40)
	M->X5_DESCSPA := Space(40)
	M->X5_DESCENG := Space(40)
Else
	M->X5_CHAVE   := X5_CHAVE
	M->X5_DESCRI  := X5_DESCRI
	M->X5_DESCSPA := X5_DESCSPA
	M->X5_DESCENG := X5_DESCENG
EndIf
nOpca := 0
DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 to 25,45	of oMainWnd
@ 17,004 SAY OemToAnsi(cSayCpo1) OF oDlg PIXEL COLOR CLR_BLUE
@ 27,004 MSGET oTipDes VAR M->X5_CHAVE PICTURE "@!" VALID &cFuncCheck SIZE 30,4 OF oDlg PIXEL COLOR CLR_BLUE when str(nopc,1) == "3"
@ 41,004 SAY OemToAnsi(cSayCpo2) OF oDlg PIXEL COLOR CLR_BLUE
@ 51,004 MSGET oDescri VAR M->X5_DESCRI PICTURE "@!" SIZE 160,4 OF oDlg PIXEL COLOR CLR_BLUE when str(nopc,1) $ "34"
@ 65,004 SAY OemToAnsi(cSayCpo3) OF oDlg PIXEL COLOR CLR_BLUE
@ 75,004 MSGET oDescri VAR M->X5_DESCSPA PICTURE "@!" SIZE 160,4 OF oDlg PIXEL COLOR CLR_BLUE when str(nopc,1) $ "34"
@ 89,004 SAY OemToAnsi(cSayCpo4) OF oDlg PIXEL COLOR CLR_BLUE
@ 99,004 MSGET oDescri VAR M->X5_DESCENG PICTURE "@!" SIZE 160,4 OF oDlg PIXEL COLOR CLR_BLUE when str(nopc,1) $ "34"
ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||if(nOpc==5,&(cFuncExc),(nOpca := 1,oDlg:End()))},{|| oDlg:End() })

If nOpca == 1
	GRD_GrvSX5(nOpc)
EndIf

U_GRD_AtvFilt(cAlias,cFiltro)

Return

Static Function GRD_GrvSX5(nOpc)

If  nOpc == 3 .or. nOpc == 4
	
	dbselectArea("SX5")
	dbSetorder(1)
	wProcura := DbSeek(xFilial("SX5") + cTab + M->X5_CHAVE)
	
	RecLock("SX5", If(wProcura, .F., .T.))
	SX5->X5_FILIAL   := xFilial("SX5")
	SX5->X5_TABELA   := cTab
	SX5->X5_CHAVE    := M->X5_CHAVE
	SX5->X5_DESCRI   := M->X5_DESCRI
	SX5->X5_DESCSPA  := M->X5_DESCRI
	SX5->X5_DESCENG  := M->X5_DESCRI
	MsUnlock()
ElseIf nOpc ==5
	RecLock("SX5",.F.,.T.)
	dbdelete()
	MsUnlock()
	WriteSx2("SX5")
	SX5->(DbSeek(xFilial("SX5")))
EndIf
Return

User Function GRD_ATVFILT(cAlias,cFiltro)
Local cOldAlias := Alias()
DbSelectArea(cAlias)
Set Filter to &(cFiltro)
DbSelectArea(cOldAlias)
return(nil)
