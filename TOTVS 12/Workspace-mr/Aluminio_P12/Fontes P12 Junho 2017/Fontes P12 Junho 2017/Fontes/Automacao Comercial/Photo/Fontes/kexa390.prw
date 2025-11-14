#INCLUDE "RwMake.ch"                       
#INCLUDE "KEXA390.CH"
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA270  |Autor  TI1601 - Marcio D.   | Data   01/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Configurador de impres. envelopes                          |
+----------+------------------------------------------------------------|
|Funcao    | Possibilitar ao ususario confirar impres. envelopes atraves|
|          | do informe de linha e coluna de cada parametro.            |
+----------+------------------------------------------------------------|
|Alteracao | Registros em branco estavam sendo gravados no PC8/PC9.     |
|          | Correcao efetuada (Sergio Morilo, 16/01/01).               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       :                                Data Solicit:             |
|Solicitante :                                                          |
|Alteracoes  :                                                          |
+-----------------------------------------------------------------------+
*/                     
Function KEXA390()
Private cCadastro
Private aRotina, aAmb
                     
aAmb := GetArea()

cCadastro   := STR006 
aRotina     := {	{ STR001 ,'AxPesqui'      , 0, 1},;	  // PESQUISAR
     		   	 	{ STR003 ,'KEXA391("V")', 0, 2},;	  // VISUALIZAR
 			   	 	{ STR004 ,'KEXA391("I")', 0, 3},;     // INCLUIR
  		       		{ STR002 ,'KEXA391("A")', 0, 4},;	  // ALTERAR
 			   	 	{ STR005 ,'KEXA391("X")', 0, 5}}      // EXCLUIR

DbSelectArea("PC8")
dbGoTop()
mBrowse( 6, 1,22,75,"PC8" )	

RestArea(aAmb)

Return
