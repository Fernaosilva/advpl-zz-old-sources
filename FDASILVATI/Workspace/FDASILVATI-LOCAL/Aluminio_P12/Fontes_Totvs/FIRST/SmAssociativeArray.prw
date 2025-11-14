#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#DEFINE DEFASSOCARRAY "metastruct:AssociativeArray"
Static lHasHashMap := (GetBuild() >= "7.00.131227A")
Static lHasParser  := (GetBuild() >= "7.00.131227A-20140211")
Static oParser     := &("tJsonParser():New()")

Function SmAssocArray()

Return { DEFASSOCARRAY, {}, {}, 0, IIF(lHasHashMap, GetTHM(), nil)}

Function SmisAssocAray(aArr)

Return ValType(aArr) == "A" .And. Len(aArr) == 5 .And. ValType(aArr[1]) == "C" .And. aArr[1] == DEFASSOCARRAY

Static Function GetIndex(aStruct, uKey, cValue)
Local nRet
Local uComp := IIf(Valtype(uKey) == "C", Lower(uKey), uKey)

If _PrepAS(aStruct)
	If uComp == nil .Or. !aStruct[5]:Get(uComp, @nRet)
		nRet := 0
	EndIf
Else
	nRet := aScan(aStruct[2], {|uPos| IIF(ValType(uPos) == "C", Lower(uPos) == uComp, uPos == uComp)})
EndIf

Return nRet

Function SmPtAsocArr(aStruct, uKey, uValue)

If uKey != nil
	If (nPos := GetIndex(aStruct, uKey)) > 0
		aStruct[3][nPos] := uValue
		If uValue == nil
			aStruct[4]--
		EndIf
	Else
		If uValue != nil
			aStruct[4]++
		EndIf
		If (nPos := GetIndex(aStruct, nil)) > 0
			aStruct[2][nPos] := uKey
			aStruct[3][nPos] := uValue
		Else
			AddPair(aStruct, uKey, uValue)
		EndIf
	EndIf
EndIf

Static Function AddPair(aStruct, uKey, uValue)

aAdd(aStruct[2], uKey)
aAdd(aStruct[3], uValue)

If lHasHashMap
	aStruct[5]:Set(Lower(uKey), Len(aStruct[2]))
EndIf

Return

Function SmGtAsocArr(aStruct, uKey)
Local uRet       := nil
Local nPos

If uKey != nil .And. !Empty((nPos := GetIndex(aStruct, uKey)))
	uRet := GetFromArr(aStruct[3], nPos)
EndIf

Return uRet

/*/{Protheus.doc} SmSmAsocArr
Soma o valor informado ao valor correspondente a uKey

@param uKey, undefined, Chave a procurar
@param uValue, undefined, Valor a somar

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
Function SmSmAsocArr(aStruct, uKey, uValue)

Return SmPtAsocArr(aStruct, uKey, SmGtAsocArr(aStruct, uKey) + uValue)

/*/{Protheus.doc} SmMnAsocArr
Subtrai o valor informado do valor correspondente a uKey

@param uKey, undefined, Chave a procurar
@param uValue, undefined, Valor a subrair

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
Function SmMnAsocArr(aStruct, uKey, uValue)

Return SmPtAsocArr(aStruct, uKey, SmGtAsocArr(aStruct, uKey) - uValue)

/*/{Protheus.doc} SmMtAsocArr
Multiplica o valor informado com o valor correspondente a uKey

@param uKey, undefined, Chave a procurar
@param uValue, undefined, Valor a multiplicar

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
Function SmMtAsocArr(aStruct, uKey, uValue)

Return SmPtAsocArr(uKey, SmGtAsocArr(uKey) * uValue)

/*/{Protheus.doc} SmDvAsocArr
Divide o valor informado pelo correspondente a uKey

@param uKey, undefined, Chave a procurar
@param uValue, undefined, o divisor

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
Function SmDvtAsocArr(aStruct, uKey, uValue)

Return SmPtAsocArr(aStruct, uKey, SmGtAsocArr(aStruct, uKey) / uValue)

/*/{Protheus.doc} SmPwAsocArr
Eleva o correspondente a uKey pelo valor informado

@param uKey, undefined, Chave a procurar
@param uValue, undefined, a potência

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
Function SmPwAsocArr(uKey, uValue)

Return SmPtAsocArr(uKey, SmGtAsocArr(uKey) ^ uValue)

/* 51 chars - strings extras "x" e "y" para excessoes */
Static aInd      := {"a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"}
Static nDeslocar := 1

Function SmAS2JSON(aAs)

Return Jsonfy(aAs, ":", ",")

Static Function Jsonfy(aAs, cDiscrim, cComma)
Local cRet
Local bKey
Local bValue
Local aKeys
Local aValues
Local nI
Local cClassname
Local cKey
Local uValue
Local cType

If (cType := ValType(aAs)) == "A" .And. Len(aAs) > 0 .And. ValType(aAs[1]) == "C" .And. aAs[1] == DEFASSOCARRAY
	cRet := "{" 
	aKeys := .aAs:aKeys
	aValues := .aAs:aValues
	bKey := {|| aKeys[nI]}
	bValue := {|| aValues[nI]}
	
	For nI := 1 to Len(aKeys)
		If Valtype(cKey := Eval(bKey)) == "C"
			If nI > 1
				cRet += cComma
			EndIf
			cRet += '"' + cKey + '"' +cDiscrim+Jsonfy(Eval(bValue), cDiscrim, cComma)
		EndIf
	Next
	cRet += "}"
ElseIf cType == "C"
	cRet := SmDoScape(RTrim(aAs), .T.)
ElseIf cType == "A"
	If Len(aAs) == 2 ;
		.And. ValType(aAs[1]) == "D" .And. ValType(aAs[2]) == "C" ;
		.And. IsNumeric(aAs[2])
		//
		cRet := '"'+SmJSONDate(aAs)+'"'
	Else
	
		cRet := "["
		For nI := 1 to Len(aAs)
			If nI > 1
				cRet += cComma
			EndIf
			cRet += SmAS2JSON(aAs[nI])
		Next
		cRet += "]"
	EndIf
ElseIf cType == "D"
	cRet := '"'+SmJSONDate(aAs)+'"'
ElseIf cType == "U"
	cRet := "null"
ElseIf cType == "L"
	cRet := IIF(aAs, "true", "false")
Else
	cRet := cValtoChar(aAs)
EndIf

Return cRet

Function SmJSON2AS(cObject0, aAs, cError, lUTF8, lCaseSensitive)
Local cObject := Alltrim(cObject0)
Local bError

If Asc(Left(cObject, 1)) == 239 //Ignorar byte order mark (não tratar, por enquanto)
	cObject := SubStr(cObject, 4)
EndIf

If Left(cObject, 1) $ '{["0123456789.tTfFnN'
	If lhasParser
		aAs := Tecparse(cObject, lUTF8)
	EndIf
	
	If !lHasParser .Or. aAs == nil
		bError := ErrorBlock({|oError| DoError(oError, @cError) })
		cError := ""
		BEGIN SEQUENCE
			aAs := JsonParse(cObject, ":", ",",, lUTF8, lCaseSensitive)
		END SEQUENCE
		ErrorBlock(bError)
	EndIf
Else
	cError := "Json inválido!"
EndIf

Return Empty(cError)

Static Function DoError(oError, cError)

cError := oError:ErrorStack
break

Return


Static Function Tecparse(cObject)
Local cTrim   := Alltrim(cObject)
Local aParser := {}
Local nBytes  := 0
Local lUTF8   := .T.
Local cType
Local uRet

If oParser:Json_Parser(cTrim, Len(cTrim), @aParser, @nBytes)
	cType := ValType(aParser[1])
	If cType == "A"
		uRet := ParseJson(aParser[1], lUTF8)
	ElseIf cType == "C"
		uRet := SmDeserStr(aParser[1], lUTF8)
	Else
		uRet := aParser[1]
	Endif
EndIf

Return uRet

Static Function ParseJson(aJson, lUTF8)
Local nLen := Len(aJson)
Local uRet
Local cKey
Local uVal
Local cType
Local nI

If nLen == 2 .And. ValType(aJson[1]) == "C" .And. aJson[1] == "#_OBJECT_#"
	uRet := SmAssocArray()
	nLen := Len(aJson[2])
	For nI := 1 to nLen
		cKey := aJson[2, nI, 1]
		If Len(aJson[2, nI]) == 2
			uVal := aJson[2, nI, 2]
		Else
			uVal := aJson[2, nI+1]
			nI++
		EndiF
			
		If cType == "C"
			uVal := SmDeserStr(uVal, lUTF8)
		ElseIf cType == "A"
			uVal := ParseJson(uVal, lUTF8)
		EndIf
		AddPair(uRet, cKey, uVal)
	Next
Else
	For nI := 1 to nLen
		cType := ValType(aJson[nI])
		If cType == "C"
			aJson[nI] := SmDeserStr(aJson[nI], lUTF8)
		ElseIf cType == "A"
			uVal := ParseJson(aJson[nI], lUTF8)
			aJson[nI] := uVal
		EndIf
	Next
EndIf

Return

Static Function JsonParse(cObject, cDiscrim, cComma, nIni, lUTF8, lCaseSensitive)
	Static cBlank := " "+chr(13)+chr(10)+chr(9)+chr(8)
	Local nA, nI
	Local nState := 0
	Local lQuoted := .F.
	Local cName   := ""
	Local cError
	Local uValue
	Local uRet
	
	Default nIni := 1
	Default lUTF8 := .T.

	If Empty(cObject)
		cError := "Empty string!"
	ElseIf (cChar := SubStr(cObject, nIni, 1)) == "{"
		uRet := .Array(#)
		//uRet:lCaseSensitive := lCaseSensitive

		//0 - idle, 1 - naming, 2 - ending naming, 3 - initing valueing, 4 - ending value
		For nA := nIni+1 To Len(cObject)
			cChar := SubStr(cObject, nA, 1)
			If nState == 0
				If cChar == "}"
					Exit 
				ElseIf !(cChar $ cBlank)
					nState := 1
					If cChar == '"'
						lQuoted := .T.
					ElseIf !AcceptChar(cChar)
						cError := "Sintax error at "+SubStr(cObject, nA)
						Exit
					Else
						cName := cChar
					EndIf
				EndIf 
			ElseIf nState == 1
				If cChar == '"'
					If lQuoted
						lQuoted := .F.
						nState := 2
					Else
						cError := "Sintax error at "+SubStr(cObject, nA)
						Exit
					Endif
				ElseIf lQuoted
					cName += cChar
				ElseIf cChar $ cBlank
					nState := 2
				ElseIf cChar == cDiscrim
					nState := 3
				ElseIf !AcceptChar(cChar)
					cError := "Sintax error at "+SubStr(cObject, nA)
					Exit
				Else
					cName += cChar
				EndIf
			ElseIf nState == 2
				If cChar == cDiscrim
					nState := 3
				ElseIf !(cChar $ cBlank)
					 UserException("Sintax error at "+SubStr(cObject, nA))
				EndIf
			ElseIf nState == 3
				If !(cChar $ cBlank)
					uValue := JsonParse(cObject, cDiscrim, cComma, @nA, lUTF8, lCaseSensitive)
					.uRet:Put(cName, uValue)
					cName := ""
					If (cChar := SubStr(cObject, nA, 1)) == cComma
						nState := 0
					Else
						nState := 4
					EndIf
				EndIf
			ElseIf nState == 4
				If !(cChar $ cBlank)
					If cChar == "}"
						Exit
					ElseIf cChar == cComma
						nState := 0
					Else
						cError := "Sintax error at "+SubStr(cObject, nA)
						Exit
					EndIf
				EndIf
			EndIf
		Next
	ElseIf cChar == "["
		uRet := {}
		For nA := nIni+1 To Len(cObject)
			cChar := SubStr(cObject, nA, 1)
			//0 - idle, 1 - finishing valuing
			If cChar == "]"
				Exit
			ElseIf nState == 0
				If !(cChar $ cBlank)
					aAdd(uRet, JsonParse(cObject, cDiscrim, cComma, @nA, lUTF8, lCaseSensitive))
					nState := 1
				EndIf
			ElseIf nState == 1
				If !(cChar $ cBlank)
					If cChar == cComma
						nState := 0
					EndIf
				EndIf
			EndIf
		Next
	ElseIf cChar == '"'
		uRet := ""
		For nA := nIni+1 To Len(cObject)
			cChar := SubStr(cObject, nA, 1)
			If cChar == '"'
				Exit
			ElseIf cChar == "\"
				nA++
				cChar := SubStr(cObject, nA, 1)
				If cChar == "r"
					uRet += CHR(13) //Carriage Return
				ElseIf cChar == "n"
					uRet += CHR(10) //new line
				ElseIf cChar == "t"
					uRet += CHR(9) //Tab
				ElseIf cChar == "b"
					uRet += CHR(8) //backslash
				ElseIf cChar == "f"
					uRet += CHR(12) //formfeed
				ElseIf cChar == "u"
					nA++
					//cChar := HEX2Conv(SubStr(cObject, nA, 4), 2) //converte de hexa para utf8
					If SubStr(cObject, nA, 2) == "00"
						uRet += Chr(HEX2Conv(SubStr(cObject, nA+2, 2)))
					ElseIf lUTF8
						uRet += Chr(HEX2Conv(SubStr(cObject, nA, 2))) + Chr(HEX2Conv(SubStr(cObject, nA + 2, 2)))
					Else
						uRet += DecodeUTF8("\u" + SubStr(cObject, nA, 4))
					Endif
					nA += 3
				Else
					uRet += cChar
				EndIf
			Else
				uRet += cChar
			EndIf
		Next
		//Verifica se está no formato de data/hora próprio de json/xml
		uRet := SmDeserStr(uRet) 
	ElseIf cChar $ 'tTfFnN'
		uRet := ""
		For nA := nIni To Len(cObject)
			cChar := Upper(SubStr(cObject, nA, 1))
			If !(cChar $ cBlank)
				If cChar $ "TRUEFALSN" //Letras de true, false e null
					If Len(uRet) >= 5 //O maior match possível é 5 (false)
						cError := "Sintax error at "+SubStr(cObject, nIni)
						Exit
					Else
						uRet += cChar
					EndIf
				ElseIf cChar $ "]},"
					Exit
				Else
					cError := "Sintax error at "+SubStr(cObject, nIni)
					Exit
				EndIf
			ElseIf Len(uRet) > 0
				Exit
			EndIf
		Next
		If uRet == "TRUE"
			uRet := .T.
		ElseIf uRet == "FALSE"
			uRet := .F.
		ElseIf uRet == "NULL
			uRet := nil
		Else
			cError := "Sintax error at "+SubStr(cObject, nIni)
		Endif
		nA--
	ElseIf IsDigit(cChar) .Or. cChar = "." .Or. cChar == "-"
		uRet := ""
		IF cChar == "-"
			uRet := "-"
			nIni++
			cChar := SubStr(cObject, nIni, 1)
		EndIf
		IF cChar == "."
			uRet += "0"
		EndIf
		For nA := nIni To Len(cObject)
			cChar := Upper(SubStr(cObject, nA, 1))
			If IsDigit(cChar)
				uRet += cChar
			ElseIf cChar == "."
				If lQuoted
					cError := "Sintax error at "+SubStr(cObject, nIni)
					Exit
				Else
					uRet += cChar
					lQuoted := .T.
				Endif
			ElseIf cChar $ "]},"
				Exit
			ElseIf cChar $ cBlank
				Exit
			Else
				cError := "Sintax error at "+SubStr(cObject, nIni)
				Exit
			EndIf
		Next
		uRet := Val(uRet)
		nA--
	Else
		cError := "Sintax error at "+SubStr(cObject, nIni)
	EndIf
	If !Empty(cError)
		UserException(cError)
	EndIf
	nIni := nA
Return uRet

/*/{Protheus.doc} HEX2Conv
Executa uma conversão de hexadecimal para tratamento de caracteres de escape no estilo de parâmetros HTML

@author thiago.santos
@since 08/05/2014
@version 1.0

@param cHex, character, String hexadecimal
@param nType, numeric, tipo de conversão a efetuar (1 - Hexa para Dec, 3 - dec para hexa (2 caracares), 1 - dec para hexa, vários caracteres)

@return character, string binária correspondente
/*/
Static Function HEX2Conv( cHex, nType )
static cHexa := "123456789ABCDEF"
Local nL := Len( cHex )
Local nRes := 0
Local nExp := 0
Local nAux
Local uRet
Local ni
Default nType := 0

If nType == 0
	uRet := 0
	For ni := nL to 1 STEP -1
		uRet += At(Upper(SubStr(cHex, ni, 1)), cHexa) * (16^nExp)
		nExp++
	Next
ElseIf nType == 3
	uRet := ""
	For ni := nL to 1 step -1
		nRes := asc(SubStr(cHex, ni, 1))
		nAux := int(nRes / 16)
		uRet += IIF(nAux == 0, "0", SubStr(cHexa, nAux, 1))
		nAux := int(nRes % 16)
		uRet += IIF(nAux == 0, "0", SubStr(cHexa, nAux, 1))
	Next
Else
	uRet := ""
	For ni := 1 to nL step 2
		nRes := HEX2Conv(SubStr(cHex, ni, 2))
		If nType == 1 .or. nRes > 0
			uRet += chr(nRes) 
		EndIf
		nExp++
	Next
EndIf

Return uRet

/*/{Protheus.doc} SmAS2Http
Transforma um HashMap em parâmetros para HTTP (GET ou POST).

O primeiro nível de chaves é tratado como os parâmetros passados. O segundo nível, se for um objeto,
é assumido como um JSON ou como um XML e, portanto, é devidamente convertido a caracter e tem os
caracteres problemáticos tratados, para formar o valor dos parâmetros
	
@author thiago.santos
@since 08/05/2014
@version 1.0

@param oHM, object, HashMap que será serializado em parâmetros

@return character, a mensagem de expiração do Sistema
/*/
Function SmAS2Http(oHM, lFuso, nXmlJson)
Local cRet       := ""
Local cKey
Local nI
Default nXmlJson := 1

For nI := 1 To Len(oHM:aKeys)
	If !Empty(cKey := oHM:aKeys[nI])
		If !Empty(cRet)
			cRet += "&"
		EndIf
		cRet += cKey+'='
		If nXmlJson == 1
			UserException("Not Implemented")
			cRet += EscapeGet(SmObj2Xml(oHM:aValues[nI], lFuso))
		Else
			cRet += EscapeGet(SmAS2Json(oHM:aValues[nI], lFuso))
		EndIf
	EndIf
Next

Return cRet

Function SmaTrimJson(uInfo)
Local uRet

If ValType(uInfo) == "C"
	uRet := Alltrim(uInfo)
Else
	uRet := uInfo
EndIf

Return SmAS2Json(uRet)

/*/{Protheus.doc} SmPrepAS
Prepara um array associativo criando o tHashMap para otimizar a pesquisa
caso o mesmo não exista.

@param aArr, array, array associativo

@return array, array tratado

@author thiago.santos
@since 08/05/2014
@version 1.0

/*/
Function SmPrepAS(aArr)
Local nI
Local nLen

If SmisAssocAray(aArr)
	_PrepAS(aArr)
ElseIf ValType(aArr) != "A"
	VarInfo("aArr", aArr)
Else
	nLen := Len(aArr)
	For nI := 1 to nLen
		If ValType(aArr) == "A"
			SmPrepAs(aArr[nI])
		EndIf
	Next
EndIf

Return aArr

//Função auxiliar da SmPrepAS
Static Function _PrepAS(aArr)
Local lRet := lHasHashMap
Local nI
Local nLen

If lRet .And. aArr[5] == nil
	aArr[5] := GetTHM()
	If aArr[5] != nil
		nLen := Len(aArr[2])
		For nI := 1 to nLen
			If aArr[2, nI] != nil
				aArr[5]:Set(Lower(aArr[2, nI]), nI)
			EndIf
		Next
	EndIf
Endif

Return lret