#include "rwmake.ch"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXA480  |Autor  TI1469 - Paulo Felix | Data   21/09/2000  |
+----------+----------+----------------------------+--------------------|
|Funcao    | Geracao automatica de arquivos e envio de emails           |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/

FUNCTION KEXA480()

// Chama rotina de transferencia de filiais
// LOJA230()

// Chama rotina de transferencia de envelopes
KEXA210()

// Chama rotina de envio automatico de e-mails
KEXA440()

RETURN