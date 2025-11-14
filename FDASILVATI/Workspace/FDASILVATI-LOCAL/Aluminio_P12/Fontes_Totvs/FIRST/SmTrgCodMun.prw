#Include 'Protheus.ch'

Function SmTrgCodMun(cMun, cUF, cCodMun, lEst)
Local cRet := POSICIONE("CC2",2, Padr(cMun, TamSX3("CC2_MUN")[1]) + cUF,"CC2_CODMUN")

If Empty(cRet)
	cRet := cCodMun
ElseIf !Empty(lEst)
	cRet := cCodEst(cUF) + Alltrim(cRet)
EndIf

Return cRet