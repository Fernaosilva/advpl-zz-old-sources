#include 'totvs.ch'

CLASS SmWBrowse FROM TWBrowse
	DATA aMetaInfo
	DATA aEdit
	DATA aFColumn

	METHOD New() CONSTRUCTOR
	METHOD addCheck()
	METHOD addFColumn()
	METHOD EditCell()
	METHOD GetValue()
	METHOD LoadValue()
	METHOD GetColumn()

ENDCLASS

//-----------------------------------------------------------------
METHOD New(nRow, nCol, nWidth, nHeight, bLine, aHeaders, aColSizes, oDlg, cField, uValue1, uValue2, bChange, bLDblClick, bRClick, oFont, oCursor, nClrFore, nClrBack, cMsg, uParam20, cAlias, lPixel, bWhen, uParam24, bValid, lHScroll, lVScroll) CLASS SmWBrowse
:New(nRow, nCol, nWidth, nHeight, bLine, aHeaders, aColSizes, oDlg, cField, uValue1, uValue2, bChange, bLDblClick, bRClick, oFont, oCursor, nClrFore, nClrBack, cMsg, uParam20, cAlias, lPixel, bWhen, uParam24, bValid, lHScroll, lVScroll)

self:aMetaInfo := {}
self:aEdit := {}
self:aFColumn := {}

Return

METHOD addCheck(nPosition) CLASS SmWBrowse
Static oOk := LoadBitMap(GetResources(), "LBTIK")
Static oNo := LoadBitMap(GetResources(), "LBNO")
Default nPosition := 1

Return self:addColumn(TCColumn():New("", {|| IIF(self:aArray[self:nAt, nPosition],oOk,oNo) },,,,,,.T.))

METHOD addFColumn(cFieldTmpl, lEdit, bValid) CLASS SmWBrowse
Local aMetaInfo := AHeadUnic(cFieldTmpl)
Local nPosition := Len(self:aColumns)+1
Local oRet
Default lEdit := .F.

If Len(self:aMetaInfo) < nPosition
	aSize(self:aMetaInfo, nPosition)
EndIf
self:aMetaInfo[nPosition] := aMetaInfo
If Len(self:aEdit) < nPosition
	aSize(self:aEdit, nPosition)
EndIf
self:aEdit[nPosition] := lEdit

self:addColumn(oRet := TCColumn():New(aMetaInfo[1] ;
	,	{|uValue| Iif(self:nAt > 0 .And. self:nAt <= Len(self:aArray), IIF(pCount() == 0, self:aArray[self:nAt, nPosition], self:aArray[self:nAt, nPosition] := uValue), nil) } ;
	,	aMetaInfo[3],,,, aMetaInfo[4],,,, bValid))
self:bLDblClick := {|| self:EditCell() }

aAdd(self:aFColumn, {cFieldTmpl, Len(self:aColumns)})

Return oRet

METHOD EditCell() CLASS SmWBrowse
Local uEdit
Local cPicture
Local aMF
If self:nColPos > 0 .And. self:nAt > 0 .And. self:nAt <= Len(self:aArray)
	Private oTmpVldCols := self:aColumns[self:nColPos]
	Private uTmpValCmp
	If Len(self:aEdit) >= self:nColPos
		uEdit := self:aEdit[self:nColPos]
	EndIf
	If ValType(uEdit) == "B"
		oTmpVldCols:lEdit := Eval(uEdit)
	ElseIf ValType(uEdit) == "L"
		oTmpVldCols:lEdit := uEdit
	EndIf
	If oTmpVldCols:lEdit
		uTmpValCmp := Eval(oTmpVldCols:bData)
		aMF := self:aMetaInfo[self:nColPos]
		If aMF[8] == "N"
			cPicture := aMF[3]
			If Empty(cPicture)
				cPicture := Replicate("9", Len(aMF[4]) - IIF(aMF[5] > 0, aMF[5] + 1, 0))
				IF aMF[5] > 0
					cPicture += "." + Replicate("9", aMF[5])
				EndIf
			EndIf
		EndIf
		If MaFisEditCell(@uTmpValCmp, self, cPicture, self:nColPos, 'SmVldSmBrw()')
			Eval(oTmpVldCols:bData, uTmpValCmp)
		EndIf
	EndIf
EndIf

Return

METHOD GetValue(cField, nAt) CLASS SmWBrowse
Local nLen  := Len(self:aArray)
Local nAtAnt := self:nAt
Local uRet
Default nAt := self:nAt

If 0 < nAt .And. nAt <= nLen
	If ValType(uRet := self:GetColumn(cField)) == "O"
		self:nAt := nAt
		uRet := Eval(uRet:bData)
		self:nAt := nAtAnt
	EndIf
EndIf

Return uRet

METHOD LoadValue(cField, uNewValue, nAt) CLASS  SmWBrowse
Local nLen  := Len(self:aArray)
Local uRet
Default nAt := self:nAt

If 0 < nAt .And. nAt <= nLen
	If ValType(uRet := self:GetColumn(cField)) == "O"
		uRet := Eval(uRet:bData, uNewValue)
	EndIf
EndIf

Return uRet

METHOD GetColumn(cField) CLASS  SmWBrowse
Local nPos := aScan(self:aFColumn, {|aCol| aCol[1] == cField})
Local oRet

If nPos > 0
	oRet := self:aColumns[self:aFColumn[nPos, 2]]
EndIf

Return oRet

Function SmVldSmBrw
Local lRet       := .T.

If ValType(oTmpVldCols:bValid) == "B"
	lRet := Eval(oTmpVldCols:bValid, uTmpValCmp)
EndIf

Return lRet 