#INCLUDE "CALA23.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
Programa  : CALA23     Autor: Manoel              Data:  23/11/01
Descricao : CADASTRO DE COMPONENTES OU PECAS
Uso       : TEMPLATE DE CALCADOS
/*/

Template Function CALA23()

CHKTEMPLATE("CAL")

Private cTab := "IP"
Private cIndex
Private cKey
Private cCondicao
Private cAlias := "SX5"
Private cCadastro := STR0001 //"Componentes ou Peças"
Private nOpc    := 0
Private aRotina := {{OemToAnsi(STR0002) , "axPesqui"   , 0, 1}, ;    && Pesquisar // //"Pesquisar"
{OemToAnsi(STR0003), 'U_CALA23EST(2)', 0, 2}, ;    && Visualizar // //"Visualizar"
{OemToAnsi(STR0004)   ,    'U_CALA23EST(3)', 0, 3}, ;    && Incluir // //"Incluir"
{OemToAnsi(STR0005)   ,   'U_CALA23EST(4)', 0, 4, 2}, ; && Alterar // //"Alterar"
{OemToAnsi(STR0006)   ,   'U_CALA23EST(5)', 0, 5, 1}}   && Excluir // //"Excluir"

dbSelectArea(cAlias)
dbSetOrder(1)

cFiltro := 'X5_TABELA == "'+cTab+'"'
U_GRD_AtvFilt(cAlias,cFiltro)
mBrowse(06, 01, 22, 75, "SX5")
U_GRD_DtvFilt(cAlias)

Return

/*
Funcao:    CALA23EST   Autor:  Manoel               Data:  23/11/01
Descricao: Funcao de Inclusao/Alteracao/Visualizacao
*/
User Function CALA23EST(nOpc)

cSayCpo1 := STR0007 //"Codigo"
cSayCpo2 := STR0008 //"Descricao"
cSayCpo3 := STR0009 //"Descricao Espanhol"
cSayCpo4 := STR0010 //"Descricao Ingles"

U_GRD_TelSx5('U_GRD_Exc13()','U_PROPI_Check13()',nOpc)

Return

User Function PROPI_Check13()
If DbSeek(xFilial("SX5") + "IP" + M->X5_CHAVE)
	MsgStop(STR0011) //"Ja existe este Componente ou Peça. Favor cadastrar outra!"
	Return(.f.)
EndIf
Return(.t.)
