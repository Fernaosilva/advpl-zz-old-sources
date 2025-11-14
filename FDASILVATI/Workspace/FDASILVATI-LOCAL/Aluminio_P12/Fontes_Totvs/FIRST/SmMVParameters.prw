#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

Function SmMVParameters()
Return

WSRESTFUL MVParameters DESCRIPTION "API para manipular os parâmetros do Sistema" PATH "/first/api/v1/mvparameters" MODULE "005"

WSDATA id AS STRING OPTIONAL
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna os parâmetros" ;
				WSSYNTAX "/MVParameters/* || /MVParameters?"

WSMETHOD DELETE DESCRIPTION "Exclui as linhas do parâmetro especificado (apenas para parâmetros array)" ;
				WSSYNTAX "/MVParameters"

WSMETHOD PUT DESCRIPTION "Altera os parâmetros especificados" ;
				WSSYNTAX "/MVParameters"


END WSRESTFUL

WSMETHOD GET WSRECEIVE id,order,max,page WSSERVICE MVParameters

Return ParGET(self)

Static Function ParGET(self)
Local lRet := .F.
Local nLen := Len(::AURLPARMS) //Os parâmetros de url
Local aIds
Local cTmp
Local cSelect
Local cOrderBy
Local nTop
Local nPage
Local nOffset
Local oErr
Local nI, nL2
Local oField
Local ctooltip

::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP

TRY
	SmRestVldBasic(self)

	CreateSX6()
	If nLen > 0 .And. ::AURLPARMS[1] == "SCOPE"
		lRet := .T.
		aIds := SmVldMVPar()
		HTTPSetStatus(200,"OK")
		::SetResponse('{"fields":[')
		mntFields(self, aIds[1], .T.)
		::SetResponse('],"GRIDS":[')
		nLen := Len(aIds[2]:aKeys)
		For nI := 1 To nLen
			If nI > 1
				::SetResponse(',')
			EndIf
			::SetResponse('{"NAME":' + SmTrimJson(aIds[2]:aKeys[nI]))
			oField := aIds[2]:aValues[nI]
			If Empty(ctooltip := oField[#"TOOLTIP"])
				ctooltip := SmMVTooltip(aIds[2]:aKeys[nI])
			Endif
			If !Empty(cTooltip)
				::SetResponse(',"TOOLTIP":' + SmTrimJson(cTooltip))
			EndIf
			::SetResponse(',"TITLE":' + SmTrimJson(oField[#"TITLE"]))
			::SetResponse(',"INSERT":' + SmTrimJson(Empty(oField[#"NOINSERT"])))
			::SetResponse(',"DELETE":' + SmTrimJson(Empty(oField[#"NODELETE"])))
			nL2 := Len(oField:aKeys)
			::SetResponse(',"COLUMNS":[')
			mntFields(self, oField)
			::SetResponse(']}')
		Next
		::SetResponse(']}')
		FWFreeObj(aIds)
	Else
		/*If !SmVldOrder(::order, {"BANK", "AGENCY", "DVAGENCY", "ACCOUNT", "NAME", "DVACCOUNT"}, .F.)
			UserException("Invalid order '" + ::order + "'")
		EndIf*/
		
		if nLen > 0
			If lRet := GetMV(::AURLPARMS[1], .T.) //Se o parâmetro existe
				prepJson(self, .T., ::AURLPARMS[1], GetMV(::AURLPARMS[1]))
			Else
				SetRestFault(404, "Not Found")
			EndIf
		Else
			cSelect  := "SELECT"
			cQuery   := ""
			cOrderBy := ""
			
			
			If !Empty(::page)
				nPage := Val(::page)
			EndIf
		
			If Empty(npage)
				nPage := 1
			Endif
		
			If !Empty(::max)
				nTop := Val(::max)
				nOffset := (nPage - 1) * nTop
				nTop := nTop +  nOffset
				cSelect += " TOP " + cvaltochar(nTop)
			Else
				nTop := 0
				nOffset := 0
			EndIf
			
			cQuery  += " X6_VAR AS id,"
			cQuery  += " X6_CONTEUD AS value"
			cQuery  += " FROM SX6"	
			cQuery  += 		" WHERE SX6.D_E_L_E_T_  = ' ' AND SX6.X6_FIL = '" + cFilAnt + "'"
			lRet := .T.
			If !Empty(::id)
				aIds := StrToKArr(::id, ",")
				nLen := Len(aIds)
				If nLen > 0
					cQuery += " AND ("
					For nI := 1 to nLen
						If nI > 1
							cQuery += " OR "
						Endif
						cQuery += "X6_VAR LIKE '%" + SmVldSqlPar(aIds[nI]) + "%'"
					Next
					cQuery += ")"
				EndIf
			EndIf
			
			If !(empty(::order))
				cOrderBy += " ORDER BY " + ::order
			endif
			
			cTmp := SmRestSet(self, {|| prepJson(self) }, cSelect, cQuery, cOrderBy, nOffset, nTop)
		EndIf
	EndIf
CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

If Select(cTmp) > 0
	(cTmp)->(dbCloseArea())
EndIf


#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
#ENDIF

Return lRet

Static Function prepJson(self, lOnlyValue, cMV, uValue)
Local cRet := '{"id":'
Local cType
Local nLen
Local nPos
Local aAux
Default lOnlyValue := .F.

Default cMV := alltrim(id)
Default uValue := Alltrim(value)
aF := aMVPar[2][#cMV]


If !Empty(aF) .And. ValType(uValue) == "C"
	uValue := Eval(aF[#"LOAD"], uValue)
	If Len(::AURLPARMS) > 1
		nPos := aScan(uValue, {|aL| aL[1] == ::AURLPARMS[2]})
		If nPos > 0
			uValue := uValue[nPos]
			nLen := Len(uValue)
			If nLen == 2
				uValue := uValue[2]
			ElseIf nLen > 2
				aAux := Array(nLen - 1)
				uValue := ACopy(uValue, aAux, 2, nLen)
			EndIf
		EndIf
	EndIf
ElseIf ValType(uValue) == "U"
	uValue := GetMV(cMV)
Else
	aF := aMVPar[1][#cMV]
	If !Empty(aF)
		cType := aF[#"TYPE"]
		If cType == "N"
			If ValType(uValue) == "C"
				uValue := Val(uValue)
			ElseIf ValType(uValue) != "N"
				SMTHROW TYPE "INVALIDREQUEST" ERROR cMV + " deve ser numérico!"
			EndIf
		ElseIf cType == "L"
			If ValType(uValue) == "C"
				uValue := (!Empty(uValue) .And. (uValue == ".T." .Or. Left(uValue, 1) $ "tTvVsS1"))
			ElseIf ValType(uValue) == "N"
				uValue := (uValue != 0)
			ElseIf ValType(uValue) != "L"
				SMTHROW TYPE "INVALIDREQUEST" ERROR cMV + " deve ser lógico!"
			EndIf
		EndIf
	EndIf
EndIF

uValue := SmObj2Json(uValue, .T.)

If lOnlyValue
	::SetResponse(uValue)
Else
	cRet += SmTrimJson(cMV)
	
	cRet += ',"value":'
	cRet += uValue
	cRet += "}"
	::SetResponse(cRet)
EndIf

Return

WSMETHOD PUT WSSERVICE MVParameters
Local lRet       := .F.
Local cJson      := AllTrim(::GetContent())
Local nParms     := Len(::AURLPARMS)
Local cValue
Local aJson
Local cError
Local nI
Local nLen
ChkFile("SX6")

TRY
	If SmJson2Obj(cJson, @aJson, @cError)
		lRet := .T.
		If nParms >= 2
			If ValType(aJson) != "C"
				UserException("Invalid content")
			EndIf
			cValue := TrtPar(::AURLPARMS[1], {{::AURLPARMS[2], aJson}})
			putMV(::AURLPARMS[1], cValue)
		ElseIf nParms >= 1
			cValue := TrtPar(::AURLPARMS[1], aJson)
			putMV(::AURLPARMS[1], cValue)
		Else
			nLen := Len(aJson)
			::id := ""
			For nI := 1 to nLen
				cValue := TrtPar(aJson[nI][#"id"], aJson[nI][#"value"])
				If ValType(cValue) != "U"
					putMV(aJson[nI][#"id"], cValue)
					If !Empty(::id)
						::id += ","
					EndIf
					::id += aJson[nI][#"id"]
				EndIf
			Next
		EndIf
		HTTPSetStatus(200,"OK")
		ParGET(self)
	Else
		UserException(cError)
	EndIf
CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

Return lRet

WSMETHOD DELETE WSSERVICE MVParameters
Local lRet       := .F.
Local cJson      := AllTrim(::GetContent())
Local nParms     := Len(::AURLPARMS)
Local cValue
Local aJson
Local cError
Local nI
Local nLen
ChkFile("SX6")

TRY
	lRet := .T.
	If nParms >= 2
		cValue := TrtPar(::AURLPARMS[1], {{::AURLPARMS[2], aJson}}, .T.)
		putMV(::AURLPARMS[1], cValue)
	ElseIf SmJson2Obj(cJson, @aJson, @cError)
		If nParms >= 1
			cValue := TrtPar(::AURLPARMS[1], aJson, .T.)
			putMV(::AURLPARMS[1], cValue)
		Else
			nLen := Len(aJson)
			For nI := 1 to nLen
				cValue := TrtPar(aJson[nI][#"id"], aJson[nI][#"value"], .T.)
				putMV(aJson[nLen][#"id"], cValue)
			Next
		Endif
	Else
		UserException(cError)
	EndIf
	HTTPSetStatus(200,"OK")
	::SetResponse('"OK"')
CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

Return lRet

Static Function mntFields(self, aIds, lTooltip)
Local nLen := Len(aIds:aKeys)
Local lComma := .F.
Local oField
Local nI, nK, nL2
Local cValue
Local ctooltip
Default ltooltip := .F.
For nI := 1 To nLen
	If ValType(aIds:aValues[nI]) == "O"
		If lComma
			::SetResponse(',')
		EndIf
		::SetResponse('{"NAME":' + SmTrimJson(aIds:aKeys[nI]))
		oField := aIds:aValues[nI]
		If lTooltip .And. Empty(oField[#"TOOLTIP"])
			ctooltip := SmMVTooltip(aIds:aKeys[nI])
			If !Empty(cTooltip)
				oField[#"TOOLTIP"] := cTooltip
			EndIf
		Endif
		nL2 := Len(oField:aKeys)
		For nK := 1 to nL2
			cValue := SmTrimJson(oField:aValues[nK])
			If !Empty(cValue)
				If oField:aKeys[nK] == "C" .And. !Empty(oField[#"COMBOVALUES"])
					::SetResponse(',"' + oField:aKeys[nK] + '":"CB"')
				Else
					::SetResponse(',"' + oField:aKeys[nK] + '":' + cValue)
				EndIf
			EndIf
		Next
		If lTooltip
			::SetResponse(',"VALUE":')
			prepJson(self, .T., aIds:aKeys[nI], GetMV(aIds:aKeys[nI]))
		EndIf 
		::SetResponse('}')
		lComma := .T.
	EndIf
Next

Return

Static aMVPar := SmVldMVPar()

Static Function TrtPar(cMV, uValue, lDel)
Local cT := ValType(uValue)
Local nFields := 0
Local aAnt
Local cRet
Local aF
Default lDel := .F.

If cT == "A"
	aF := aMVPar[2][#cMV]
	If Empty(aF)
		UserException("Parameter is not an array")
	EndIf
	AEval(aF:aValues, {|aPos| IIF(Valtype(aPos) = "O", nFields++, .t.)})
	If nFields > 1
		AEval(uValue, {|aPos, nI| ValidLine(aPos, nFields, nI) })
	EndIf
	aAnt := Eval(aF[#"LOAD"], GetMV(cMV))
	altGrid(aAnt, uValue, lDel)
	cRet := Eval(aF[#"COMMIT"], aAnt)
ElseIf lDel
	UserException("Invalid key")
Else
	aF := aMVPar[2][#cMV]
	If !Empty(aF)
		UserException("Invalid value")
	EndIf
	aF := aMVPar[1][#cMV]
	If !Empty(aF)
		If aF[#"TYPE"] == "N" .And. cT == "C"
			uValue := Val(uValue)
		ElseIf aF[#"TYPE"] == "L" .And. cT == "C"
			uValue := (Upper(Left(uValue, 1)) $ "TVS1")
		Endif
	EndIf
	cRet := uValue
EndIf

Return cRet

Static Function ValidLine(aPos, nFields, nI)

If Valtype(aPos) != "A"
	UserException("Invalid line: " + cValtochar(nI))
EndIf

If Len(aPos) != nFields
	UserException("Invalid lenght in line: " + cValtochar(nI))
Endif

Return

Static Function altGrid(aValue, aJson, lDel)
Local lRet       := .F.
Local nDel       := 0
Local nPos
Local nI
Local nLen

nLen := Len(aJson)
For nI := 1 to nLen
	nPos := aScan(aValue, {|aLine| aLine[1] == aJson[nI, 1]})
	If lDel
		If nPos > 0
			aDel(aValue, nPos)
			nDel++
		EndIf
	Else
		If nPos > 0
			aValue[nPos, 2] := aJson[nI, 2]
		Else
			aAdd(aValue, aJson[nI])
		EndIf
	EndIf
Next
aSize(aValue, Len(aValue) - nDel)

Return