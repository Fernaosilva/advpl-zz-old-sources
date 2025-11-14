#include "rwmake.ch"

/*....
LERVA - Funcao para retornar o valor da variavel digitada
Responsavel.. Sigasul/Roberto
Objetivo..... Retornar o valor da variavel digitada
....*/

Template Function LERVAR()

CHKTEMPLATE("CAL")

cVar := ReadVar()
Return( &cVar )
