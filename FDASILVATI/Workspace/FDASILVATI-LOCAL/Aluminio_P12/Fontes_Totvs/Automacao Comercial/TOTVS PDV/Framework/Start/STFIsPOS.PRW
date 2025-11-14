#Include "Protheus.ch"

Function STFIsPOS(lFront)
Local nMod := 0

Default lFront := .F.

If lFront
	nMod := 23
Else
	nMod := 12
EndIf 

If Type("nModulo") == "N"
	nMod := nModulo
EndIf

Return nMod == 23 .AND. FindFunction("FWPosLight") .AND. FWPosLight()

