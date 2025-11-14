#INCLUDE "CALA21.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
Programa  : CALA21     Autor: Manoel              Data:  23/11/01
Descricao : CADASTRO DE TAMANHOS
Uso       : TEMPLATE DE CALCADOS
/*/

Template Function CALA21()

CHKTEMPLATE("CAL")

Private cTab := "19"
Private cIndex
Private cKey
Private cCondicao
Private cAlias := "SX5"
Private cCadastro := STR0001 //"Tamanhos do PA"
Private nOpc    := 0
Private aRotina := {{OemToAnsi(STR0002) , "axPesqui"   , 0, 1}, ;    && Pesquisar // //"Pesquisar"
{OemToAnsi(STR0003), 'U_CALA21TAM(2)', 0, 2}, ;    && Visualizar // //"Visualizar"
{OemToAnsi(STR0004)   , 'U_CALA21TAM(3)', 0, 3}, ;    && Incluir // //"Incluir"
{OemToAnsi(STR0005)   , 'U_CALA21TAM(4)', 0, 4, 2}, ; && Alterar // //"Alterar"
{OemToAnsi(STR0006)   , 'U_CALA21TAM(5)', 0, 5, 1}}   && Excluir // //"Excluir"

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
±±³Fun‡„o    ³ CALA21TAM³ Autor ³  Manoel               ³ Data ³ 23/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Inclusao/Alteracao/Visualizacao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CALA21TAM(nOpc)

cSayCpo1 := STR0007 //"Codigo"
cSayCpo2 := STR0008 //"Descricao"
cSayCpo3 := STR0009 //"Descricao Espanhol"
cSayCpo4 := STR0010 //"Descricao Ingles"

U_GRD_TelSx5('U_GRD_Exc13()','U_TAM_Check13()',nOpc)

Return

User Function TAM_Check13()
If DbSeek(xFilial("SX5") + "19" + M->X5_CHAVE)
	MsgStop(STR0011) //"Ja existe este Tamanho. Favor cadastrar outro!"
	Return(.f.)
EndIf
Return(.t.)

