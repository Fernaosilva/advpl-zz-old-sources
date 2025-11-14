#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmErrMVCREST(oModel, cErro, cKey, oMyModel, cMessage, cSolution)
Local aError := oModel:GetErrorMessage()
Local cAux

If !Empty(oMyModel) .And. Len(oMyModel:aUnique) > 0
	cAux := oMyModel:GetValue(oMyModel:aHeader[oMyModel:aUnique[1], 2])
EndIf
Default cMessage := aError[6]
Default cSolution := aError[7]

Return SmErrREST(cMessage, cSolution, cKey, cAux)

Function SmErrREST(cMessage, cSolution, cKey, cItem)
Local aHelp     := FWGetUltHlp()
Local cMensagem := ""

If ValType(cItem) != "U"
	If Empty(cItem)
		cItem := "novo"
	EndIf
	cMensagem += "Item: " + cValtoChar(cItem) + ". "
EndIf
If !Empty(cKey)
	If ValType(cKey) == "A" //Array de campos para substituição em mensagem
		ReplField(cKey, @cMessage)
	Else
		cMensagem += "Campo: " + cKey + ". "
	EndIf
EndIf

cMessage := SmAlltrim(cMessage)
cMensagem += cMessage
If !SmIsPunctuation(Right(cMessage, 1))
	cMensagem += "."
EndIf

cSolution := SmAllTrim(cSolution)
If !Empty(cSolution)
	cMensagem += " Solução: " + cSolution
	If !SmIsPunctuation(Right(cSolution, 1))
		cMensagem += "."
	EndIf
EndIf

If Empty(aHelp) .or. Len(aHelp) < 3
	//Caso o erro tenha sido gerado sem o uso da função help,
	//para que o retorno 400 seja satisfatório
	SmHelp(2, "operationDenied", cMessage, cSolution)
EndIf

Return cMensagem

Static Function ReplField(aInput, cMessage)
Local nLen := Len(.aInput:aKeys)
Local cValue
Local aAux
Local cAux
Local nI

For nI := 1 To nLen
	aAux := .aInput:aValues[nI]
	If ValType(aAux) == "C"
		cValue := GetKey2(aAux)
		If !Empty(cValue)
			cMessage := StrTran(cMessage, .aInput:aKeys[nI], cValue)
		EndIf
	ElseIf SmisAssocAray(aAux)
		cValue := .aAux[#"fields"]
		If !Empty(cValue)
			ReplField(cValue, @cMessage)
		EndIf
		cValue := .aAux[#"value"]
		If !Empty(cValue)
			cValue := GetKey2(cValue)
			If !Empty(cAux := .aAux[#"property"])
				cValue := IIF(Empty(cValue), cAux, cAux + "." + cValue)
			EndIf
			If !Empty(cValue)
				cMessage := StrTran(cMessage, .aInput:aKeys[nI], cValue)
			EndIf
		EndIF
		cValue := .aAux[#"property"]
		If !Empty(cValue)
			cMessage := StrTran(cMessage, .aInput:aKeys[nI], cValue)
		EndIF

	EndIf
Next

Return

Static Function GetKey2(cKey)
Local cRet
If ValType(cKey) == "C"
	cKey := cKey
Else
	cKey := .cKey[#"value"]
EndIf
nAt := at("ACONTENT:GET('", Upper(cKey))
If nAt > 0
	cKey := SubStr(cKey, nAt+14)
	nAt := at("'", cKey)
	If nAt > 0
		cRet := Left(cKey, nAt-1)
	Endif
EndIf

Return cRet
