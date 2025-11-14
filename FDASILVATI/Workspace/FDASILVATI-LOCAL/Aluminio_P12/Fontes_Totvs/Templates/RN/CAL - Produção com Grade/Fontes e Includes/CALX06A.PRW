#include "rwmake.ch"

/*....
Calx06a - Gatilho p/atualizar dados
....*/

Template Function Calx06a()

CHKTEMPLATE("CAL")

Sa1->(DbSeek( xFilial("SA1") + M->LAB_Cliente ) )
If Sa1->( Found() )
	If Empty(M->LAB_CondPag)
		M->LAB_CondPag := Sa1->A1_Cond
	End
//	If Empty(M->LAB_Distrib)
//		M->LAB_Distrib := Sa1->A1_Distrib
//	End
	If Empty(M->LAB_Comis1)
		M->LAB_Comis1 := Sa1->A1_Comis
	End
	If Empty(M->LAB_Transp)
		M->LAB_Transp := Sa1->A1_Transp
	End
	cCerto := .t.
Else
	Help("A1_CLIENTE")
	cCerto := .f.
End
Return(cCerto)
