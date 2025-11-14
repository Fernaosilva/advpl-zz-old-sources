#Include 'Protheus.ch'

Function SmGetMV(cMV)
Local cSvAlias	:= Alias()
Local nSvOrder	:= IndexOrd()
Local nVirg
Local nPont
Local uRet

uRet := Alltrim(Posicione("SX6", 1, Padr(cMV, Len(SX6->X6_VAR)), "X6_CONTEUD"))

If SX6->X6_TIPO == "N"
	nVirg := Rat(",", uRet)
	nPont := Rat(".", uRet)
	If nVirg > nPont //algo do tipo 99.999.999,99
		uRet := StrTran(uRet, ".", "")
		uRet := Strtran(uRet, ",", ".")
	Else //algo do tipo 99,999,999.99 ou 9999.99 ou 999
		uRet := Strtran(uRet, ",", "")
	EndIf
	uRet := Val(uRet)
ElseIf SX6->X6_TIPO == "L"
	uRet := StrTran(uRet, ".", "")
	uRet := (Left(uRet, 1) $ "tTVvSs")
ElseIf SX6->X6_TIPO == "D"
	If IsNumeric(uRet) .And. Len(uRet) == 8
		uRet := STOD(uRet)
	Else
		uRet := CTOD(uRet)
	ENDiF
EndIf

Return uRet

static aBuffMV := {}
Function bGetMV(cMV)
Local cUMV := Upper(cMV)
Local nPos := aScan(aBuffMV, {|aL| aL[1] == cUMV })
Local uRet

If nPos > 0
	uRet := aBuffMV[nPos, 2]
Else
	uRet := GetMV(cUMV)
	aAdd(aBuffMV, { cUMV, uRet})	
EndIf

Return uRet