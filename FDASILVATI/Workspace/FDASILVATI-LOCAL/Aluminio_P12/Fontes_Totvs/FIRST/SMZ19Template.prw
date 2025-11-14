#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmZ19Template()
#IFNDEF TOP
Return
#ELSE
If SmCanTemplate("Z19")
	SmArrTemplate("Z19", template())
EndIf

Return

//Monta o template baseado nas condições já existentes na Z14
Static Function template()
Local aRet       := {{"Z19_CODIGO", "Z19_OPERPG"}}
Local cSQL

SmZ13Template()

cSQL := "SELECT Z14_CODIGO"
cSQL += " FROM Z14 WHERE " + SmSubRegFil("Z14", xFilial("Z14"))
cSQL += 	" and Z14_TIPO = '3' or Z14_TIPO = '4'"

SmSQLExec(cSQL)
Scan
	aAdd(aRet, {Z14_CODIGO, "001"})
EndScan

dbCloseArea()

Return aRet
#ENDIF