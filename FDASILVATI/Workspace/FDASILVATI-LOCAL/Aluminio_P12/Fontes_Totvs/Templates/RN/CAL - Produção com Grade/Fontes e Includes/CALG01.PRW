#include "rwmake.ch"
/***
*
* CALG01.PRW
* ßßßßßßßßßß
* Teste da validacao por grade
* 14 de Marco de 1997
*
* Responsavel: SIGASUL/Roberto
*
***/

Template Function Calg01()

CHKTEMPLATE("CAL")

DbSelectArea("SB4")
DbSetOrder(1)
vvar := ReadVar()
If !DbSeek( xFilial("SB4") + vvar,.T. )
	HELP()
	Return(".F.")
ElseIf Left( B4_COD , TamP) == vvar
	Return(".T.")
Else
	HELP()
	Return(".F.")
END
