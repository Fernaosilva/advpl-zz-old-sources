#INCLUDE "acaa055.ch"
#Include "PROTHEUS.ch"  
//PHOENIX
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAA055  บ Autor ณ	Carlos Queiroz   บ Data ณ  20/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Cadastro de Acoes criada para situacoes na qual  บฑฑ
ฑฑบ          ณ a Universo nao deseje que o aluno seje aprovado ou que an- บฑฑ
ฑฑบ          ณ tes ele compareca a secretaria ou faca qualquer outra acao.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Processo Seletivo                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA055()

Private aRotina := {{ STR0001    ,"AxPesqui",  0 , 1},;  //"Pesquisar"
					{ STR0002    ,"AxVisual", 0 , 2},;  //"Visualizar"
					{ STR0003    ,"AxInclui", 0 , 3},;  //"Incluir"
					{ STR0004    ,"AxAltera", 0 , 4 },;  //"Alterar"
					{ STR0005    ,"AxDeleta", 0 , 5 }}  //"Excluir"

Private cCadastro := STR0006 //"Cadastro de A็๕es"

Private aMemos := { { "JEM_CODOBS", "JEM_OBSERV" }	}

mBrowse(6, 1,22,75,"JEM",,,,,,)

Return(.T.)
