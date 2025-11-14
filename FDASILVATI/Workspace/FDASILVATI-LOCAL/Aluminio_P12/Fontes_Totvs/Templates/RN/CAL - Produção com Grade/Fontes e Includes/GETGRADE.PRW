#include "rwmake.ch"

// funcao para inicializar os vetor aTQtd e aTCod segundo a grade inicializada
// nas var. cTqtd e cTCod

Template Function GetGrade()

CHKTEMPLATE("CAL")

While Len( cTCod) > 0
	If Empty(cTCod)
		exit
	End
	
	nc1   := At("/",cTCod )
	nc2   := At("/",cTQTd )
	
	cCod := AllTrim( Left(cTCod, nc1-1) )
	nQtd := Val(Left(cTQtd, nc2-1) )
	
	Aadd(aTCod,cCod)
	Aadd(aTQtd,nQtd)
	
	cTCod := Substr(cTCod,nc1+1)
	cTQtd := Substr(cTQtd,nc2+1)
End

Return(.t.)
