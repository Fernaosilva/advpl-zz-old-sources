#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmReg2Json(cAlias, aStruct, cFields)
Local cJson := "{"
Local nLen
Local nI
Default cAlias  := Alias()
Default aStruct := (cAlias)->(DbStruct())
Default cFields := ""

nLen := len(aStruct)

For nI := 1 To nLen
	If nI > 1
		cJson += ","
	Endif
	cJson += SmTrimJson(Lower(aStruct[nI, 1]))  + ":" + SmTrimJson((cAlias)->(&(aStruct[nI, 1])))
Next

If !Empty(cFields)
	cJson += ","
	cJson += cFields
EndIf

cJson += "}"

Return cJson