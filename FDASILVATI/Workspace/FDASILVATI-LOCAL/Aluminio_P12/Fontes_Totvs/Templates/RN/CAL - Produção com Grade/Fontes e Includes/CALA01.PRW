#INCLUDE "CALA01.ch"
#include "rwmake.ch"
/*
CALA01.PRW
Cadastramento da Ficha Tecnica dos produtos
*/

Template Function Cala01()
Local nn

CHKTEMPLATE("CAL")

Masc_Grade := GetMv("MV_MASCGRD")
n1         := AT(",",Masc_Grade)
TamP       := Val( Left(Masc_Grade,n1-1) )        //.. Tamanho da Referencia
n2         := AT(",",Substr(Masc_Grade,n1+1) )
Taml       := Val( Substr(Masc_Grade,n1+1,n2-1) ) //.. Tamanho das Linhas
TamC       := Val( Substr(Masc_Grade,n1+n2+1) )   //.. Tamanho das Colunas

ZeroLin := Replicate("0",TamL)
ZeroCol := Replicate("0",TamC)

aHeader := {}
DbSelectARea("LAL")
aAdd(aHeader, {"Cod.PI"        , "LAL_COMPON", ""            ,  6, 0, "EXISTCPO('LF0',M->LAL_COMPON)"          , " ",  "C",  "LAL"})
aAdd(aHeader, {STR0001  , "A_DESCPI"  , "@S40"        , 40, 0, ".F."                                         , " ",  "C",  "SB1"}) //"Descricao PI"
aAdd(aHeader, {STR0002      , "LAL_COD"   , "@S12"        , 15, 0, "IIF(Empty(T_LerVar()), .T., ExistCpo('SB1'))", " ",  "C",  "LAL"}) //"Material"
aAdd(aHeader, {STR0003            , "A_UM"      , ""            ,  3, 0, ".F."                                         , " ",  "C",  "SB1"}) //"UM"
aAdd(aHeader, {STR0004     , "A_DESC"    , "@S40"        , 40, 0, ".F."                                         , " ",  "C",  "SB1"}) //"Descricao"
aAdd(aHeader, {STR0005     , "A_CONS1"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-1"
aAdd(aHeader, {STR0006     , "A_CONS2"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-2"
aAdd(aHeader, {STR0007     , "A_CONS3"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-3"
aAdd(aHeader, {STR0008     , "A_CONS4"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-4"
aAdd(aHeader, {STR0009     , "A_CONS5"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-5"
aAdd(aHeader, {STR0010     , "A_CONS6"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-6"
aAdd(aHeader, {STR0011     , "A_CONS7"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-7"
aAdd(aHeader, {STR0012     , "A_CONS8"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-8"
aAdd(aHeader, {STR0013     , "A_CONS9"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-9"
aAdd(aHeader, {STR0014     , "A_CONS10"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-10"
aAdd(aHeader, {STR0015     , "A_CONS11"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-11"
aAdd(aHeader, {STR0016     , "A_CONS12"   , "@e 999.99999",  9, 5, ".T."                                         , " ",  "N",  "LAL"}) //"Consumo-12"
aAdd(aHeader, {STR0017     , "LAL_GERTAL", ""            ,  1, 0, ".T."                                         , " ",  "C",  "LAL"}) //"Fch Pal/Sol."
aAdd(aHeader, {STR0018     , "LAL_LOTPAD", "9999"        ,  4, 0, ".T."                                         , " ",  "N",  "LAL"}) //"Nro Ficha"
aAdd(aHeader, {STR0019    , "LAL_COMPLE", ""            , 40, 0, ".T."                                         , " ",  "C",  "LAL"}) //"Observacao"

aHComb := {}
aAdd(aHComb, {STR0020, "LAK_CARCAB", "@S10", 20, 0, ".F.", " ", "C", "LAK"}) //"COMBINACAO DE CORES"
For nn := 1 to 30
	aAdd(aHComb, {"*********", "LAK_CORCAB", "", 6, 0, ".F.", " ", "C", "LAK"})
Next

cTpAcaba := Trim(GetMv('MV_TPACABA'))

DbSelectARea("SB4")
DbSetOrder(1)
Set Filter to B4_Tipo $ cTpAcaba
DbGotop()
cCadastro := STR0021 //"FICHA TECNICA DAS REFERENCIAS"
aRotina   := {{STR0022,"AXPESQUI"   ,0,1},; //"Pesquisar  "
{STR0023,"AXVISUAL"   ,0,2},; //"Visualizar "
{STR0024,'T_CALA01C()',0,3},; //"Similiar   "
{STR0025,'T_CALA01D()',0,4},; //"Componentes"
{STR0026,'T_CALA01E()',0,5},; //"Comb.Cores "
{STR0027,'T_CALA01G()',0,6},; //"Imprimir   "
{STR0028,'T_CALA01F()',0,7} } //"Excluir    "

MBrowse(06,01,22,75,"SB4")
Return
