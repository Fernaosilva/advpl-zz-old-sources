#INCLUDE "CALA36.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
Programa:  CALA36     Autor: Manoel              Data:  23/11/01
Descricao: CADASTRO DE OPERACOES AUXILIARES
Uso:       TEMPLATE DE CALCADOS
/*/

Template Function CALA36()

CHKTEMPLATE("CAL")

Private cTab   := "IQ"
Private cIndex
Private cKey
Private cCondicao
Private cAlias    := "SX5"
Private cCadastro := STR0001 //"Operacoes Auxiliares"
Private nOpc      := 0
Private aRotina   := {{OemToAnsi(STR0002) , "axPesqui"   , 0, 1}, ;    && Pesquisar // //"Pesquisar"
{OemToAnsi(STR0003), 'U_CALA36TAM(2)', 0, 2}, ;    			&& Visualizar // //"Visualizar"
{OemToAnsi(STR0004)      , 'U_CALA36TAM(3)', 0, 3}, ;    			&& Incluir // //"Incluir"
{OemToAnsi(STR0005)     , 'U_CALA36TAM(4)', 0, 4, 2}, ; 		&& Alterar // //"Alterar"
{OemToAnsi(STR0006)     , 'U_CALA36TAM(5)', 0, 5, 1}}   		&& Excluir // //"Excluir"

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
±±³Fun‡„o    ³ CALA36TAM³ Autor ³  ADAUTO               ³ Data ³ 20/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Inclusao/Alteracao/Visualizacao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CALA36TAM(nOpc)

cSayCpo1 := STR0007 //"Codigo"
cSayCpo2 := STR0008 //"Descricao"
cSayCpo3 := STR0009 //"Descricao Espanhol"
cSayCpo4 := STR0010 //"Descricao Ingles"

U_GRD_TelSx5('U_GRD_Exc13()','U_TAOAA_Check13()',nOpc)

Return

User Function TAOAA_Check13()
If DbSeek(xFilial("SX5") + "IQ" + M->X5_CHAVE)
	MsgStop(STR0011) //"Ja existe esta Operacao. Favor cadastrar outra!"
	Return(.f.)
EndIf
Return(.t.)
