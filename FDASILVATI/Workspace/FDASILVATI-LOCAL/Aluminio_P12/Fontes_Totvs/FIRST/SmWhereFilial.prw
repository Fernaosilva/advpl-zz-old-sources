#Include 'Protheus.ch'

Function SmWhereFilial(cAlias, cFiliais, cSQlAlias, lFilOrig, aFilial)
Local cPrefix := FPrefix(cAlias)
Local nSelect := Select()
Local lFirst  := .T.
Local cFilCampo
Local aFilial
Local cRet
Local nI
Default cSQlAlias := cAlias
Default lFilOrig  := .F.

cFilCampo := IIF(lFilOrig, "_FILORIG", "_FILIAL")
cFilCampo := Left(cFilCampo, 10 - Len(cPrefix)) //Para garantir que o nome do campo não estoure

If !lFilOrig .And. (Empty(cFiliais) .Or. Len(Alltrim(xFilial(cAlias))) == 2) //Se for centralizada, ignora cFiliais
	cRet := " " + cSQlAlias + "." + cPrefix + cFilCampo + " = '" + xFilial(cAlias) + "'"
ElseIf Upper(cFiliais) == "ALL"
	dbSelectArea("XX2")
	dbSetOrder(1)
	If SMSeek(cEmpAnt)
		cRet := "("
		While !Eof() .and. XX2_GRUPO == cEmpAnt
			If lFirst
				lFirst := .F.
			Else
				cRet += ","
			EndIf
			cRet += "'" + cEmpAnt + XX2_CODFIL + "'"
			dbSkip()
		End
		cRet += ")"
		cRet := " " + cSQlAlias + "." + cPrefix + cFilCampo + " IN " + cRet
	Else
		cRet := " " + cSQlAlias + "." + cPrefix + cFilCampo + " = '" + cFilAnt + "'"
	EndIf
Else
	If !Empty(cFiliais)
		aFilial := Split(cFiliais, ",")
		If Len(aFilial) == 1
			cRet := " " + cSQlAlias + "." + cPrefix + cFilCampo + " = '" + cEmpAnt + aFilial[1] + "'"
		Else
			cRet := " " + cSQlAlias + "." + cPrefix + cFilCampo + " IN ("
			For nI := 1 To Len(aFilial)
				If lFirst
					lFirst := .F.
				Else
					cRet += ","
				EndIf
				cRet += cEmpAnt + SmVldSqlPar(aFilial[nI])
			Next
			cRet += ")"
		EndIf
		aSize(aFilial, 0)
	Else
		cRet := " " + cSQlAlias + "." + cPrefix + cFilCampo + " = '" + cFilAnt + "'"
	EndIf
EndIf

Select(nSelect)
Return cRet

Function SmJsonBranch(self, cJson)
Default cJson := ""
If !Empty(::branches) .And. !Empty(SUBSTR(branch, 3))
	cJson += '"branch":' + SmTrimJson(SUBSTR(branch, 3)) + ","
EndIf

Return cJson