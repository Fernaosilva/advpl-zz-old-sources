#INCLUDE "KEXA990.CH" 
#INCLUDE "FIVEWIN.CH"
#include "SIGA.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA990  บ Autor ณ Ronaldo Ricardo    บ Data ณ  22/02/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ ESTA FUNCAO CHAMA O MENU PRINCIPAL DA TABELA DE PREMIO POR บฑฑ
ฑฑบ          ณ META.                                   					     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA990()

Private cCadastro := OemToAnsi(STR0001)   //"Premio por Meta"

Private aRotina := { { OemToAnsi(STR0002),"AxPesqui"   	, 0, 1},;					//"Pesquisar"
                      { OemToAnsi(STR0003),"KEXA991" 	, 0, 2},;             	//"Visualizar"
                      { OemToAnsi(STR0004),"KEXA991" 	, 0, 3},;             	//"Incluir"
                      { OemToAnsi(STR0005),"KEXA991" 	, 0, 4},;					//"Alterar"
                      { OemToAnsi(STR0006),"KEXA991" 	, 0, 5},;             	//"Excluir"
							 { OemToAnsi(STR0007),"KEXA992"	, 0, 3}}           		//"Copia dos Premios"



dbSelectarea("PE7")
DbGoTop()

mBrowse( 6, 1,22,75,"PE7")

Return(.t.)