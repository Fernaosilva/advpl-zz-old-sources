#Include 'Protheus.ch'

Function SmVndEst(cUF, cPessoa)
Local cRet

IF Empty(cUF)
	cRet := Posicione("SA1", 1, cPessoa, "A1_EST")
Else
	cRet := cUF
EndIf

Return cRet