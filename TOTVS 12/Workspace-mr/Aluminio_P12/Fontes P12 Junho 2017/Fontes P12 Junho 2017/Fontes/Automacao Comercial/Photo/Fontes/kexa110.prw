#include "rwmake.ch"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA110  |Autor  TI1469 - Paulo Felix | Data    17/jul/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Limpeza da base de dados do cliente                        |
+----------+------------------------------------------------------------|
|Funcao    | Limpar a base de dados do cliente, eliminando todos os     |
|          | registros com data anterior a informada.                   |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXA110()

//Alterado para chamar a nova rotina de archiving/limpeza. Nesta rotina sempre e
//feito o arquivamento e a limpeza dos dados, nao sendo possivel somente limpar ou
//somente arquivar
KEXA121()

/*
// Chama a rotina de archiving com opcao de limpeza
//
KEXA120(.T.)
*/

RETURN