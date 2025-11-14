#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmFiltForm(cField, cValue, cSQLField)
Local nSelect := Select()
Local cTab := FTable(cField)
Local cRet := ""
Local cSQL := "SELECT " + cField + " FROM " + cTab + " WHERE "

cSQL += SmSubRegFil(cTab, xFilial(cTab))
cSQL += " and " + FPrefix(cTab) + "_CODIGO = " +  Any2DBStr(cValue)

SmSqlExec(cSQL)

If SmHasResult()
	Scan
		If !Empty(cRet)
			cRet += ","
		EndIf
		cRet += Any2DBStr(SmField(cField))
	EndScan
EndIf
dbCloseArea()
dbSelectArea(nSelect)

If Empty(cRet)
	cRet := "1 = 0" //Nunca iria encontrar nada
Else
	cRet := cSQLField + " IN (" + cRet + ")" 
EndIf

Return cRet