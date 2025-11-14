#INCLUDE "CALX06B.ch"
#include "rwmake.ch"

/*....
Calx06b - Gatilho p/atualizar dados no LAC
....*/

Template Function Calx06b()

Local i1

CHKTEMPLATE("CAL")

For i1 := 1 to Len(aHeader)
	If alltrim(aHeader[i1,2])     == "LAC_ITEM"
		nLAC_ITEM    := i1
	Elseif alltrim(aHeader[i1,2]) == "LAC_PRODUT"
		nLAC_Produto := i1
	Elseif alltrim(aHeader[i1,2]) == "LAC_ENTREG"
		nLAC_ENTREG  := i1
	Endif
Next

aCols[ n , nLAC_Item] := StrZero(n,2)
aCols[ n , nLAC_Produto] := M->LAC_PRODUT
If Sb1->(DbSeek( xFilial("SB1") + Trim(aCols[ n , nLAC_Produto] )) )
	If Empty( aCols[ n , nLAC_Entreg] )
		aCols[ n , nLAC_Entreg] := m->LAB_Entreg
	End
	cCerto := .t.
Else
	MsgBox(STR0001,STR0002,"INFO") //"O Produto nao foi localizado,procure via f3 no cadastro de produtos"###"Informando"
	cCerto := .f.
End

Return(cCerto)
