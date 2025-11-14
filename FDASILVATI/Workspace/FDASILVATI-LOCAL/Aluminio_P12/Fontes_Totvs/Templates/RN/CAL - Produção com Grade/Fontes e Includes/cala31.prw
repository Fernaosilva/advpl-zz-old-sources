#INCLUDE "cala31.ch"
/*/
Funcao:    CALA31
Autor:     Fernando Roquete
Data:      15.05.03
Descricao: Ajuste de empenho/Grade
/*/

Template function CALA31()

CHKTEMPLATE("CAL")

cString   := "SC2"
cCadastro := STR0001 //"AJUSTE  DE EMPENHO"
aRotina   := {  { STR0002, 'AXPESQUI', 0 , 1 } ,; //"Pesquisar"
{ STR0003    , 'ExecTemplate("CALA32",.f.,.f.,"I")', 0 , 1 } ,; //"Ajustar"
{ STR0004  , 'ExecTemplate("CALA32",.f.,.f.,"E")', 0 , 1} } //"Estornar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MBrowSE(6,1,22,80,"SC2")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SC2")

Return
