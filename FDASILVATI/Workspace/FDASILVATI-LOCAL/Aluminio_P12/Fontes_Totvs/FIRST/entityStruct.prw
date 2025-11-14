#INCLUDE "TOTVS.CH" 
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "SDIC.CH"

WSRESTFUL resourceStruct DESCRIPTION "first" PATH "/first/api/v1/resourceStruct" 
WSDATA model as string

WSMETHOD GET DESCRIPTION "get" PATH "{model}";
PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET PATHPARAM model WSREST resourceStruct
Local lRet := .T.
Local aRet
TRY
SmRestVldBasic(self, .F.)
CreateSX6()
aRet := CompFields(::model)
::SetResponse(SmAS2Json(aRet))
HTTPSetStatus(200, "OK")
CATCH TO oErr
SmRestError(self, @lRet, oErr)
ENDTRY

FWFreeObj(aRet)
Return lRet

Static Function CompFields(cModel, cClass)
	Local aRet := .Array(#)
	Local aField
	Local aFields
	Local cAlias
	Local aModelfields
	Local aModelgrids
	Local nLen
	Local nI
	Local aLayout := SmJsonLayout(cModel, "GET")

	If Empty(cClass)
		nI := 1
	Else
		nI := aScan(aLayout, {|aLay| Upper(.aLay[#"class"]) == Upper(cClass) })
		If nI == 0
			SMTHROW TYPE "INVALIDREQUEST" ERROR "classe não encontrada no layout"
		EndIf
	EndIf
	
	aLayout := aLayout[nI]
	cAlias  := .aLayout[#"table"]
	aFields := .aLayout[#"fields"]
	nLen := Len(.aFields:aKeys)

	.aRet[#"module"] := Module(cAlias, .aLayout[#"module"])
	.aRet[#"folders"] := FolderList(cAlias)
	.aRet[#"fields"] := aModelfields := {}
	.aRet[#"grids"] := aModelGrids := {}


	AddId(cAlias, aFields[2], aModelFields)

	For nI := 1 To nLen
		aField := .aFields:aValues[nI]
		If SmIsAssocArray(aField)
			If .aField[#"operation"] == "none"
				Loop
			EndIf
			If (!Empty(.aField[#"class"]) .Or. !Empty(.aField[#"layout"]))
				AddGrid(aModelGrids, .aFields:aKeys[nI], aField, cModel, cClass)
				Loop
			EndIf
		EndIf
		AddField(aModelFields, .aFields:aKeys[nI], aField, cAlias)
	Next

Return aRet

Static Function AddField(aModelFields, cKey, aValue, cAlias)
	Local aItem := .Array(#)
	Local lAssoc := SmIsAssocArray(aValue)
	Local aLStruct
	Local cField

	If lAssoc
		aLStruct := aValue
		cField := .aValue[#"SQLAlias"]
		If Empty(cField)
			cField := .aValue[#"value"]
		EndIf
	Else
		cField := aValue
	EndIf

	.aItem[#"Name"] := cKey
	LoadDict(aItem, cField, cAlias, aLStruct)

	aAdd(aModelFields, aItem)

Return

Static Function AddGrid(aModelGrids, cKey, aValue, cParModel, cParClass)
	Local aItem := .Array(#)
	Local cClass := .aValue[#"class"]
	Local clayout := .aValue[#"layout"]
	Local cUrl := .aValue[#"url"]

	If !Empty(cUrl)
		.aItem[#"Name"] := cKey
	
		.aItem[#"resource"] := Left(cUrl, at("?", cUrl) - 1)
		aAdd(aModelGrids, aItem)
	EndIf

Return

Static Function AddValue(aItem, cField, cProp, nPos, cAlias, uValue, uDefault)
	Default uValue := FieldDIC(cField, nPos, cAlias )

	If Empty(uValue)
		uValue := uDefault
	Endif

	.aItem[#cProp] := uValue
Return

Static Function LoadDict(aItem, cField, cTable, aLStruct)
	Local uAux, uAux2
	Local cAlias
	Local oC
	Local aArr
	Local cType
	Local nI
	Local nSize
	Local cName
	Local lOrderable
	Local lReadOnly

	SmSQLMeta(cField, @cName, @nSize)
	If !empty(cName)
		cField := cName
	EndIf
	If cTable != "SX6"
		cAlias := FTable(cField)
	EndIf
	If Empty(cAlias) .Or. Len(cAlias) != 3
		cAlias := cTable
	EndIf
	cType := FieldDIC(cField, SD_FTYPE, cAlias )
	lOrderable := !Empty(cType) .And. (cType != "M" .oR. !Empty(cName))
	lReadOnly := Empty(FieldDIC(cField, SD_FUSED, cAlias )) .Or. !Empty(FieldDIC(cField, SD_FVISUAL, cAlias ))
	If Empty(cType)
		cType := "C"
	EndIf
	
	AddValue(aItem, cField, "Type", SD_FTYPE, cAlias, cType)
	AddValue(aItem, cField, "Size", SD_FSIZE, cAlias, IIF(cType == "M", 0, nSize), 0)
	AddValue(aItem, cField, "Decimals", SD_FDECIMAL, cAlias, IIF(cType != "N", 0, nil), 0)
	AddValue(aItem, cField, "Title", SD_FTITLE, cAlias,, "")
	AddValue(aItem, cField, "Required",,, !Empty(FieldDIC(cField, SD_FREQUIRED, cAlias )) .And. !lReadOnly, .F.)
	If !Empty(cField)
		uAux := SmNewHelp(cField)
	EndIf
	If !Empty(uAux)
		.aItem[#"Tooltip"] := uAux
	ElseIf cTable == "SX6"
		AddValue(aItem, cField, "Tooltip", SD_FDESC, cAlias,, "") 
	Else
		.aItem[#"Tooltip"] := ""
	EndIf
	uAux := FieldDIC(cField, SD_FPICTURE, cAlias )
	If !Empty(uAux) .Or. !Empty(aLStruct)
		.aItem[#"InputMask"] := uAux2 := TranslatePict(uAux, aLStruct)
		If Empty(.uAux2[#"MaskType"]) .Or. .uAux2[#"MaskType"] == "none"
			.uAux2[#"MaskType"] := SmPictType(uAux)
		EndIf
	Else
		.aItem[#"InputMask"] := uAux := .Array(#)
		.uAux[#"Uppercase"] := .f.
		.uAux[#"InputMask"] := ""
		.uAux[#"MaskType"] := "none"
	EndIf
	uAux := DicCombo(cField, cAlias)
	.aItem[#"ComboValues"] := aArr := {}
	If !Empty(uAux)
		For nI := 1 To Len(uAux)
			oC := .Array(#)
			uAux[nI] := StrToKArr(uAux[nI], "=")
			.oC[#"Key"] := uAux[nI, 1]
			.oC[#"Value"] := uAux[nI, 2]
			aAdd(aArr, oC)
		Next
	EndIf
	AddValue(aItem, cField, "Folder", SD_FFOLDER, cAlias,, 1)

	AddValue(aItem, cField, "ReadOnly",,, lReadOnly, .F.)
	If !Empty(aLStruct)
		If !Empty(uAux := .aLStruct[#"lookup"])
			.aItem[#"LookUp"] := uAux
		EndIf

		If !Empty(uAux := .aLStruct[#"readOnly"])
			.aItem[#"ReadOnly"] := uAux
		EndIf
	EndIf
	If Empty(.aItem[#"LookUp"])
		.aItem[#"LookUp"] := SmRestLookUp(FieldDIC(cField,  SD_FCONPAD, cAlias ), cField, cAlias)
	Endif

	AddValue(aItem, cField, "ShowGrid", SD_FBROWSE, cAlias,, .F.)
	AddValue(aItem, cField, "Visible",,, !Empty(FieldDIC(cField, SD_FUSED, cAlias )))
	AddValue(aItem, cField, "Orderable",,, lOrderable)

Return

Static Function TranslatePict(cPict, aLStruct)
	Local aRet := .Array(#)
	Local uAux := PictGlobal(cPict, "!") 

	.aRet[#"Uppercase"] := .f.
	If !Empty(uAux)
		If Empty(aRet)
			aRet := .Array(#)
		EndIf
		.aRet[#"Uppercase"] := uAux
	EndIf

	.aRet[#"InputMask"] := ""
	uAux := _TransPict(cPict)
	If !Empty(uAux)
		If Empty(aRet)
			aRet := .Array(#)
		EndIf
		.aRet[#"InputMask"] := uAux
	Endif

	.aRet[#"MaskType"] := "none"
	If !Empty(aLStruct) .And. !Empty(uAux := .aLStruct[#"maskType"])
		If !Empty(uAux)
			If Empty(aRet)
				aRet := .Array(#)
			EndIf
			.aRet[#"MaskType"] := uAux
		Endif
	EndIf

Return aRet

Static Function PictGlobal(cPict, cRule)
	Local lRet       := .F.
	Local cChar
	Local nI

	If Left(cPict, 1) == "@"
		For nI := 2 To Len(cPict)
			cChar := SubStr(cPict, nI, 1)
			If cChar == " "
				Exit
			ElseIf cChar == cRule
				lRet := .T.
				Exit
			EndIf
		Next
	EndIf

Return lRet

Static Function _TransPict(cPict)
	Local cInputMask := cPict
	Local nI

	If Left(cInputMask, 1) == "@"
		nI := at(" ", cInputMask)
		cInputMask := IIf(nI == 0, "", SubStr(cInputMask, nI + 1))
	EndIf
	cInputMask := Alltrim(cInputMask)

	cInputMask := StrTran(cInputMask, "$", "") //Não retransmitir essa regra se houver
	cInputMask := StrTran(cInputMask, "*", "") //Não retransmitir essa regra se houver
	cInputMask := StrTran(cInputMask, "L", "") //Não retransmitir essa regra se houver
	cInputMask := StrTran(cInputMask, "Y", "") //Não retransmitir essa regra se houver

Return cInputMask

Static Function AddId(cAlias, aFields, aModelFields)
	Local aItem  := .Array(#)
	Local cField := 'Id'
	Local cIndex := ''

	cIndex := (cAlias)->(IndexKey(1))
	aIndex := StrtoKarr(cIndex, "+")
	nPos := aScan(aFields,  { |x| upper(x) == "ID" } )
	
	if nPos == 0
		aAdd(aModelFields, aItem)
		.aItem[#"Name"] := cField 
		.aItem[#"Type"] := "C"
		.aItem[#"Size"] := Len(cIndex)
		.aItem[#"Decimals"] := "0"
		.aItem[#"Title"] := cField		
		.aItem[#"Required"] := .F.
		.aItem[#"Tooltip"] := cField
		.aItem[#"InputMask"] := uAux := .Array(#)
		.uAux[#"Uppercase"] := .f.
		.uAux[#"InputMask"] := ""
		.uAux[#"MaskType"] := "none"
		.aItem[#"ComboValues"] := {}
		.aItem[#"Folder"] := 0
		.aItem[#"LookUp"] := nil
		.aItem[#"ReadOnly"] := .f.
		.aItem[#"ShowGrid"] := .f.
		.aItem[#"Visible"] := .T.
		.aItem[#"Queryable"] := .T.
	endif
Return

Static Function Module(cAlias, cRet)
Local aModules := GetAliasDic()
Local nPos

If Empty(cRet)
	nPos     := aScan(aModules, {|aL| cAlias $ aL[4] })
	
	If nPos == 0
		cRet := "000"
	Else
		cRet := aModules[nPos, 1]
	EndIf
EndIf

Return cRet