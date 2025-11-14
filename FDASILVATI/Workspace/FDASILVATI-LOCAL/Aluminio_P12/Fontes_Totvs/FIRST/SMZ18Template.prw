#Include 'Protheus.ch'
#Include 'IsamQry.ch'

Function SmZ18Template()

#IFNDEF TOP
Return
#ELSE
If SmCanTemplate("Z18")
	SmArrTemplate("Z18", template())
EndIf

Return

//Monta o template baseado nas condições já existentes na Z14
Static Function template()
Local aRet       := {{"Z18_CODIGO", "Z18_BANDCA"}}
Local aCards     := {}
Local cSQL
Local nPos
Local nLen
SmZ12Template()
SmZ14Template()

cSQL := "SELECT Z12_CODIGO, Z12_TIPO"
cSQL += " FROM Z12 WHERE D_E_L_E_T_ = ''"
cSQL +=	" ORDER BY Z12_TIPO, Z12_CODIGO"
SmSQLExec(cSQL, "Z12")
Scan
	aAdd(aCards, {Z12_TIPO, Z12_CODIGO})
EndScan
dbCloseArea()
nLen := Len(aCards)

cSQL := "SELECT Z14_CODIGO, Z14_TIPO"
cSQL += " FROM Z14 WHERE " + SmSubRegFil("Z14", xFilial("Z14"))
cSQL += 	" and (Z14_TIPO = '4' or Z14_TIPO = '3')"
cSQL +=	" ORDER BY Z14_CODIGO"

SmSQLExec(cSQL, "Z14")
Scan
	If Z14_TIPO == '3'
		nPos := aScan(aCards, {|a| a[1] != '1'})
	Else
		nPos := aScan(aCards, {|a| a[1] == '1'})
	EndIf
	If nPos > 0
		While nPos <= nLen .And. (Z14_TIPO == '3') == (aCards[nPos, 1] != '1') 
			aAdd(aRet, {Z14_CODIGO, aCards[nPos, 2]})
			nPos++
		EndDo
	EndIf
EndScan
dbCloseArea()

Return aRet
#ENDIF