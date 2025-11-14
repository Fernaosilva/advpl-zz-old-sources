#Include 'Protheus.ch'

Function SQLTES(aQuery)
Local cPerson := GetPerson(aQuery)
Local cState  := GetState(aQuery)
Local cNFType  := GetNFType(aQuery)
Local cSQL    := "SF4 " + SQLJoinFil("SF4")

If Empty(cPerson)
	cSQL += " CROSS APPLY (SELECT " + Any2DbStr(cState) + " UF, '' IE, " + Any2DbStr(cNFType) + " TIPONF) SF4C"
Elseif Empty(cState)
	cSQL += " CROSS APPLY (SELECT TOP 1 A1_EST UF, A1_INSCR IE, " + Any2DbStr(cNFType) + " TIPONF FROM SA1 WHERE "
	cSQL += SmSubRegFil("SA1",, "SF4") + " and A1_PESSOA = " + Any2DbStr(cPerson)
	cSQL += ") SF4C"
Else
	cSQL += " CROSS APPLY (SELECT TOP 1 " + Any2DbStr(cState)
	cSQL += " UF, A1_INSCR IE, " + Any2DbStr(cNFType) + " TIPONF FROM SA1 WHERE "
	cSQL += SmSubRegFil("SA1",, "SF4") + " and A1_PESSOA = " + Any2DbStr(cPerson)
	cSQL += ") SF4C"
EndIf

Return cSQL

Static Function GetPerson(aQuery)
Local cRet := ""
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "PERSONID" })

If nPos > 0
	cRet := Upper(StrTran(aQuery[nPos, 2], " ", ""))
Endif

Return cRet

Static Function GetState(aQuery)
Local cRet := ""
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "STATE" })

If nPos > 0
	cRet := Upper(StrTran(aQuery[nPos, 2], " ", ""))
Endif

Return cRet

Static Function GetNFType(aQuery)
Local cRet := ""
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "NFTYPE" })

If nPos > 0
	cRet := Upper(StrTran(aQuery[nPos, 2], " ", ""))
Endif

If Empty(cRet)
	cRet := "1"
EndIf

Return cRet