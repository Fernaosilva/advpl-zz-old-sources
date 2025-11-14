#Include 'Protheus.ch'

Function SmSplitPos(cInfo, nLen, bLine)
Local aRet := {}
Local nPos := 1
Local nStrLen := Len(cInfo)
Local uLine

While nStrLen >= nPos
	uLine := SubStr(cInfo, nPos, nLen)
	nPos += nLen
	If !Empty(bLine)
		uLine := Eval(bLine, uLine)
	EndIf
	aAdd(aRet, uLine)
End

Return aRet

Function SmSplit(cString, cDelim, cItemDelim, bProc)
Local aRet := {}

If Len(cString) > 0
	aRet := Split(cString, cDelim, cItemDelim, bProc)
EndIf

Return aRet