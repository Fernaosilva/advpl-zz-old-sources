#INCLUDE "CALA34.ch"
#include "rwmake.ch"
/*/
Funcao:    CALA34
Autor:       Fernando Roquete
Data:        12.06.03
Descricao:Cadastro Ficha Auxiliar
/*/

Template Function CALA34()

cString   := "LAN"
cCadastro := STR0001 //"Ficha Auxiliar"
aRotina   := {  { STR0002     , "AXPESQUI"                        , 0 , 1},; //"Pesquisar"
{ STR0003 , 'ExecTemplate("CALA35",.f.,.f.,"V")', 0 , 2 },; //"Visualizar"
{ STR0004       , 'ExecTemplate("CALA35",.f.,.f.,"I")',  0 , 3},; //"Incluir"
{ STR0005      , 'ExecTemplate("CALA35",.f.,.f.,"A")', 0 , 2},; //"Alterar"
{ STR0006      , 'ExecTemplate("CALA35",.f.,.f.,"E")', 0 , 2}} //"Exclui"

CHKTEMPLATE("CAL")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MBrowSE(6,1,22,80,"LAN")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("LAN")

Return
