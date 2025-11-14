Template Function CACMIA11()

/*/
Autor:     Fernando Roquete  
Data:      21/01/2004
Funcao:    CACMIA11
Descricao: Selecao do indice para desconto ref. umidade]
/*/

CHKTEMPLATE("COL")

// AXCADASTRO("LBW","Amarracao NFExRomaneio",.F.,.F.)
// AXCADASTRO("LEW","Amarracao NFExRomaneio",.F.,.F.) // mad 30/07/04

aRotina := { { "Pesquisa" , "AxPesqui" , 0, 1},;
             { "Visual"   , "AxVisual" , 0, 2}}

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴커
//� Define o cabecalho da tela �
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴켸

cCadastro := OemToAnsi("Amarracao NFExRomaneio" )

mBrowse(6, 1,22,75,"LEW") 

Return