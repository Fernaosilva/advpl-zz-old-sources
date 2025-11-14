#Include 'Protheus.ch'

Function SmAllMenu()

Return FWIsAllMenu() .Or. !Empty(SmRestContent())

Function SmExMenu(cAlias, nReg, nOpc, cAction, cTitle)
Local uRet

Default cTitle := ""
If Left(cAction, 8) == "VIEWDEF."
	uRet := FWExecView(cTitle, SubStr(cAction, 9), nOpc)
Else
	uRet := cAction
	If At("(", uRet) == 0
		uRet += "(cAlias, nReg, nOpc)"
	Endif
	uRet := &("{||" + uRet + "}")
	uRet := Eval(uRet)
EndIf

Return uRet