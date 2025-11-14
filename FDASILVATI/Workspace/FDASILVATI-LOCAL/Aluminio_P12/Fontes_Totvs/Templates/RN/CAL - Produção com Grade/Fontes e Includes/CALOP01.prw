#INCLUDE "CALOP01.ch"
Template Function CALOP01()

/*/
Funcao:   CALOP01
Autor:    Fernando Roquete
Data:     21.03.03
Descricao:Geracao da Ordem de Producao
/*/

CHKTEMPLATE("CAL")

cString   := "SC2"
cCadastro := STR0001 //"ORDEM DE PRODUCAO"
aRotina   := {  { STR0002   , "AXPESQUI"                         , 0 , 1},; //"Pesquisar"
{ STR0003  , 'ExecTemplate("CALOP01A",.f.,.f.,"P")', 0 , 3},; //"Parametros"
{ STR0004     , 'ExecTemplate("CALOP01A",.f.,.f.,"G")', 0 , 3}} //"Selecao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MBrowSE(6,1,22,80,"SC2")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SC2")

Return
