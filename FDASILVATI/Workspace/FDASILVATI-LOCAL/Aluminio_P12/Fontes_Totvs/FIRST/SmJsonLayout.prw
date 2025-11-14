#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmJsonLayout(cModel, cType, lArrAssoc)

Return JsonLayout(cModel, cType, lArrAssoc)

Static Function JsonLayout(cModel, cType, lArrAssoc, cClass)
Local aArea
Local cFile       := Upper(cType + cModel) + ".JSON"
Local cCacheKey   := ""
Local lFromDb     := .F.
Local nLen
Local lCheckDb
Local cLayout
Local aLayout
Local aLay
Local cError
Local nI
Default lArrAssoc := .T.

cCacheKey := cFile

If Empty(aLayout) .And. lArrAssoc
	aLayout := FWGlbCache(cCacheKey)
Endif

If Empty(aLayout)
	//Só busca de tabela se não for array associativo, pois o mesmo trabalha com cache global
	lCheckDb := (!lArrAssoc .And. Type("cEmpAnt") == "C" .And. !Empty(cEmpAnt))
	If lCheckDb
		aArea       := GetArea()
		dbSelectArea("Z03")
		dbSetOrder(1)
		lFromDb := SMSeek(xFilial("Z03") + cFile)
	Endif
		
	If lFromDb
		cLayout := Z03_JSON
	Else
		cLayout := GetApoRes(cFile)
	
		If Empty(cLayout)
			SMTHROW TYPE "NOLAYOUT" ERROR "Layout " + cType + " '" + cModel + "' não encontrado!"
		EndIf
	Endif
	If lCheckDb
		RestArea(aArea)
	EndIf

	If lArrAssoc
		If !SmJson2As(cLayout, @aLayout, @cError)
			SMTHROW TYPE "INVALIDLAYOUT" ERROR cError
		EndIf
	Else
		If !SmJson2Obj(cLayout, @aLayout, @cError)
			SMTHROW TYPE "INVALIDLAYOUT" ERROR cError
		EndIf
	EndIf

	If (nLen := Len(aLayout)) == 0
		SMTHROW TYPE "NOLAYOUT" ERROR "Não há layout definido para esta operação"
	EndIf

	For nI := 1 To nLen
		aLay := aLayout[nI]
		If !Empty(cClass) .And. Upper(.aLay[#"class"]) != Upper(cClass)
			Loop
		EndIf
		aLayout[nI] := Inheritance(aLay, lArrAssoc)
	Next

	If Empty(cClass).And. lArrAssoc
		FWGlbCache(cCacheKey, @aLayout)
	EndIf
Else
	SmPrepAS(aLayout)
EndIf

Return aLayout

Static Function Inheritance(aLayout, lArrAssoc)
Local aInheritances := IIF(lArrAssoc, .aLayout[#"inherit"], aLayout[#"inherit"])
Local aInherit
Local aItem
Local aCurrent
Local aParent
Local cType
Local cLayout
Local cClass
Local nI
Local nJ
Local aKeys
Local aValues
Local nLen

If !Empty(aInheritances)
	For nJ := 1 To Len(aInheritances)
		aInherit := aInheritances[nJ]
		//Se o layout possui herança, o resultado será mesclado entre todos os layouts
		IF lArrAssoc
			cType := .aInherit[#"type"]
			cLayout := .aInherit[#"layout"]
			cClass := .aInherit[#"class"]
		Else
			cType := .aInherit[#"type"]
			cLayout := aInherit[#"layout"]
			cClass := aInherit[#"class"]
		EndIf
		Default cType := "ABS"
	
		aParent := JsonLayout(cLayout, cType, lArrAssoc, cClass)
		If Empty(cClass)
			nPos := 1
		Else
			cAux := Upper(cClass)
			If lArrAssoc
				nPos := aScan(aParent, {|aL| Upper(.aL[#"class"]) == cAux})
			Else
				nPos := aScan(aParent, {|aL| Upper(aL[#"class"]) == cAux})
			EndIf
		EndIf
	
		aParent := aParent[nPos]
		aParent := ProcSubJson(aParent, lArrAssoc)
		ProcChild(aParent, aLayout, lArrAssoc)
	Next
Else
	aParent := aLayout
EndIf

Return aParent

Static Function ProcSubJson(aParent, lArrAssoc)
Local aKeys
Local aValues
Local cKey
Local nI
Local nLen
Local aItem
Local aNew

IF lArrAssoc
	aNew := .Array(#)
	aKeys := .aParent:aKeys
	aValues := .aParent:aValues
Else
	aNew := Array(#)
	aKeys := aParent:aKeys
	aValues := aParent:aValues
EndIf

nLen := Len(aKeys)
For nI := 1 To nLen
	cKey := aKeys[nI]
	aItem := aValues[nI]
	IF lArrAssoc
		If SmIsAssocArray(aItem)
			.aNew[#cKey] := ProcSubJson(aItem, lArrAssoc)
		Else
			.aNew[#cKey] := aValues[nI]
		EndIf
	Else
		If ValType(aItem) == "O"
			aNew[#cKey] := ProcSubJson(aItem, lArrAssoc)
		Else
			aNew[#cKey] := aValues[nI]
		EndIf
	EndIf
Next

Return aNew

Static Function ProcChild(aNew, aLayout, lArrAssoc)
Local aKeys
Local aValues
Local nI
Local nLen
Local aItem
Local aCurrent

IF lArrAssoc
	aKeys := .aLayout:aKeys
	aValues := .aLayout:aValues
Else
	aKeys := aLayout:aKeys
	aValues := aLayout:aValues
EndIf

nLen := Len(aKeys)
For nI := 1 To nLen
	aItem := aValues[nI]
	aCurrent := IIF(lArrAssoc, .aNew[#aKeys[nI]], aNew[#aKeys[nI]])
	If Valtype(aCurrent) == Valtype(aItem) .And. ;
		(IIF(lArrAssoc, SmIsAssocArray(aItem), ValType(aItem) == "O"))
		//
		ProcChild(aCurrent, aItem, lArrAssoc)
	ElseIf lArrAssoc
		.aNew[#aKeys[nI]] := aValues[nI]
	Else
		.aNew[#aKeys[nI]] := aValues[nI]
	EndIf
Next

Return