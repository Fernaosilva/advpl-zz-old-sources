#include "rwmake.ch"

/*
CALA01I.PRW
Cadastramento da Ficha Tecnica dos produtos - Validacoes da Ficha Tecnica
Responsavel: Fernando Roquete
*/

Template Function CALA01I()

Local pA_DescPI := aScan(aHeader, {|aVet| Upper(aVet[2]) == "A_DESCPI"})
Local pA_UM     := aScan(aHeader, {|aVet| Upper(aVet[2]) == "A_UM"    })
Local pA_Desc   := aScan(aHeader, {|aVet| Upper(aVet[2]) == "A_DESC"  })
_lRet := .F.
_Var  := &(Readvar())

CHKTEMPLATE("CAL")

Do Case
	Case PARAMIXB == "1"
		DbSelectArea("LF0")
		Dbsetorder(1)
		DbSeek(xFilial("LF0") + _Var, .F.)
		If Found()
			_lRet :=.T.
			aCols[n, pA_DescPi] := LF0->LF0_DESCRI
		Endif
	Case PARAMIXB == "2"
		dbSelectArea("SB1")
		dbSetorder(1)
		dbseek(xFilial("SB1")+SubStr(_Var+Space(15),1,15),.F.)
		If Found()
			_lRet := .T.
			aCols[n, pA_UM  ] := SB1->B1_UM
			aCols[n, pA_Desc] := SB1->B1_DESC
		Endif
EndCase
Return(_lRet)
