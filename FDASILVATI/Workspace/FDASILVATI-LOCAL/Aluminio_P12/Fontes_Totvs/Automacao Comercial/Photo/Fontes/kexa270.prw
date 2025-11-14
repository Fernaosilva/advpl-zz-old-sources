#include "rwmake.ch"
#include "KEXA270.CH"
/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA270  |Autor  TI1469 - Paulo Felix | Data   16/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Configurador de boletos bancarios                          |
+----------+------------------------------------------------------------|
|Funcao    | Possibilitar ao ususario confirar boletos bancarios atraves|
|          | do informe de linha e coluna de cada parametro.            |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : TI1469 - PAULO FELIX           Data Solicit: 22/09/2000  |
|Solicitante : ANDERSON GUSMON                                          |
|Alteracoes  : ADAPTACOES PARA 5.08 E MELHORIAS DE DESEMPENHO           |
|                                                                       |
|Autor       :                                Data Solicit:             |
|Solicitante :                                                          |
|Alteracoes  :                                                          |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA270()

LOCAL   aAreaSav
PRIVATE cCadastro
PRIVATE aRotina

aAreaSav := GetArea()

cCadastro   := STR006 
aRotina     := {{ STR001 ,'AxPesqui'      , 0, 1},;	  // PESQUISAR
     		   	 { STR003 ,'KEXA271("V")', 0, 2},;	  // VISUALIZAR
 			   	 { STR004 ,'KEXA271("I")', 0, 3},;     // INCLUIR
     		       { STR002 ,'KEXA271("A")', 0, 4},;	  // ALTERAR
 			   	 { STR005 ,'KEXA271("X")', 0, 5}}      // EXCLUIR

dbSelectArea("PC1")
dbGoTop()

//IF EOF()
   //
   // Se o arquivo de leiaute estiver vazio, ja inicia com inclusao de dados
   // 
//	KEXA271("I")
	mBrowse( 6, 1,22,75,"PC1" )	
// ELSE
//	mBrowse( 6, 1,22,75,"PC1" )
// ENDIF


RestArea(aAreaSav)

RETURN