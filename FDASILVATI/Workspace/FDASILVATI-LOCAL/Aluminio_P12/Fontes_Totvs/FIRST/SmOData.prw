#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Static aRet
Static aChain

#DEFINE OPERATORS "MOD,EQ,NE,GT,GE,LT,LE"
#DEFINE UNARIES "NOT"
#DEFINE CONJUNTIONS "AND,OR"

/*/{Protheus.doc} TstOdata

Função para teste do parser de filter do oData

@author thiago.santos
@since 17/10/2016
@version 1.0
/*/
Main Function TstOdata()
//Local cExp := "not a"
Local cExp := "not a eq c and not (b mod x ne d or not (e ge f) gt u)"
Local nSecAnt := Seconds()
Local aRes := SmODataParse(cExp)
Local cResult

Conout("Tempo decorrido: " + cValToChar(FWDeltaSecs(nSecAnt)))
VarInfo("aRes", aRes)

cResult := SmODataApply(aRes, {|a, b, c| _transform(a, b, c)})

ConOut(cResult)
MsgInfo(cResult)

Return

Static function _transform(cLeft, cOp, cRight)
Local cRet := changeRadical(cLeft)
Local cOpU := Upper(cOp)
Local cAux

If Empty(cRight)
	If cOpU == "NOT"
		cRet := "!(" + cRet + ")"
	EndIf
Else
	If cOpU == "EQ"
		cRet += "="
	ElseIf cOpU == "NE"
		cRet += "!="
	ElseIf cOpU == "GT"
		cRet += ">"
	ElseIf cOpU == "GE"
		cRet += ">="
	ElseIf cOpU == "LT"
		cRet += "<"
	ElseIf cOpU == "LE"
		cRet += "<="
	ElseIf cOpU == "AND"
		cRet += " and "
	ElseIf cOpU == "OR"
		cRet += " or "
	ElseIf cOpU == "ADD"
		cRet += "+"
	ElseIf cOpU == "SUB"
		cRet += "-"
	ElseIf cOpU == "MUL"
		cRet += "*"
	ElseIf cOpU == "DIV"
		cRet += "/"
	ElseIf cOpU == "MOD"
		cRet += "%"
	Else
		ConOut("EITA!")
	EndIf
	cRet += changeRadical(cRight)
	cRet := "(" + cRet + ")"
EndIf

Return cRet

Static Function changeRadical(cRadical)
Local cRet

If cRadical == "a"
	cRet := "TESTE_A"
ElseIf cRadical == "c"
	cRet := "TESTE_C"
ElseIf cRadical == "b"
	cRet := "TESTE_B"
ElseIf cRadical == "x"
	cRet := "TESTE_X"
ElseIf cRadical == "d"
	cRet := "TESTE_D"
ElseIf cRadical == "e"
	cRet := "TESTE_E"
ElseIf cRadical == "f"
	cRet := "TESTE_F"
ElseIf cRadical == "u"
	cRet := "TESTE_U"
Else
	cRet := cRadical
EndIf

Return cRet

/*/{Protheus.doc} SmODataParse

Função para parseamento do filter do oData

@param cExpression, character, expressão a ser validada

@return array, resultado do parser

@author thiago.santos
@since 17/10/2016
@version 1.0
/*/
Function SmODataParse(cExpression, bTransform)
Local aInfo
aRet  := {}
aChain := {{{}}}
cResult := ""

aInfo := _Split(cExpression, .F., aRet, aChain, bTransform)

aAdd(aRet, aChain[1])

Return aRet

Static Function _proc(cPart, nLevel, aRet, aChain)
Local nChain   := Len(aChain)
Local aCurrent := aChain[nChain]
Local aAbove   := aRet
Local nLen     := Len(aCurrent) - 1
Local nAbove   := Len(aAbove)

If !Empty(cpart)
	If IsUnary(cPart)
		aAdd(aCurrent[1], cPart)
	ElseIf IsOperator(cPart)
		If (nLen % 2) = 0  //operador quando não é esperado
			SMTHROW TYPE "INVALIDREQUEST" ERROR "invalid Filter Expression"
		Else
			aAdd(aCurrent, cPart)
		Endif
	ElseIf IsConjuntion(cPart)
		addOperation(@aAbove, @aCurrent, @aChain, @nAbove, @nLen, nChain)
		//If nLen != 0 .Or. (nAbove % 2) = 0 .Or. !Empty(aCurrent[1]) //conjunção quando não é esperado
		If (nAbove % 2) = 0 //conjunção quando não é esperado
			SMTHROW TYPE "INVALIDREQUEST" ERROR "invalid Filter Expression"
		Else
			addAbove(aAbove, cPart)
		Endif
	ElseIf (nLen % 2) = 1 //expressão onde deveria haver operador
		SMTHROW TYPE "INVALIDREQUEST" ERROR "invalid Filter Expression"
	Else
		aAdd(aCurrent, {aCurrent[1], cPart})
		aCurrent[1] := {}
	EndIf
EndIf

If nLevel == 2 //Subir um nível
	nLen := Len(aCurrent) - 1
	addOperation(@aAbove, @aCurrent, @aChain, @nAbove, @nLen, nChain)
	If nLen > 1 //Não concluiu a expressão
		SMTHROW TYPE "INVALIDREQUEST" ERROR "invalid Filter Expression"
	EndIf
EndIf

Return

//Adiciona uma operação ou sequ~encia de operaçõesn no nível acima
Static Function addOperation(aAbove, aCurrent, aChain, nAbove, nLen, nChain)

If nLen >= 3 //Completom uma operação ou uma sequência
	If (nLen % 2) != 1 //A sequência de elementos tem que ser ímpar
		SMTHROW TYPE "INVALIDREQUEST" ERROR "invalid Filter Expression"
	EndIf
	addAbove(aAbove, aCurrent)
	aChain[nChain] := aCurrent := {{}}
	nAbove   := Len(aAbove)
	nLen     := Len(aCurrent) - 1
EndIf

Return

//Adiciona uma expressão completa no nó de cima
Static Function addAbove(aAbove, uPart)

aAdd(aAbove, uPart)

Return

//Checa se é operador binário
Static Function IsUnary(cPart)

return SmContains(Upper(cPart), UNARIES, ",")

//Checa se é operador binário
Static Function IsOperator(cPart)

return SmContains(Upper(cPart), OPERATORS, ",")

//Checa se é operador binário
Static Function IsConjuntion(cPart)

return SmContains(Upper(cPart), CONJUNTIONS, ",")


Static Function Precedence(aExp1, aExp2)

//Função para fazer o parser da expressão
Static Function _Split(cString, lSub, aRet, aChain, bTransform)
Local cProc       := cString
Local nI, nJ, nD
Local nDelim
Local aDelim := {" ", "(", ")"}
Local _aRet
Local _aChain

nDelim := Len(aDelim)

While !Empty(cProc)
	nI := nJ := 0
	If _FindDelim(cProc, aDelim, nDelim, @nI, @nJ)
		nD := at("'", cProc)
		If nD > 0 .And. nD < nI
			cProc := _procAnt(cProc, nD, 0, aRet, aChain)
			cProc := ParcStr(cProc, aRet, aChain)
		ElseIf nJ == 3
			If lSub
				cProc := _procAnt(cProc, nI, 2, aRet, aChain)
				//Terminou o parênteses
				Exit 
			Else
				SMTHROW TYPE "INVALIDREQUEST" ERROR "invalid Filter expression"
			Endif
		ElseIf nJ == 2
			cProc := _procAnt(cProc, nI, 1, aRet, aChain)
			_aRet  := {}
			_aChain := {{{}}}
			cProc := _Split(cProc, .T., _aRet, _aChain)
			aAdd(aChain[1], {aChain[1, 1], _aRet})
			aChain[1, 1] := {}
		Else
			cProc := _procAnt(cProc, nI, 0, aRet, aChain)
		EndIf
	ElseIf lSub
		SMTHROW TYPE "INVALIDREQUEST" ERROR "invalid Filter expression"
	Else
		_proc(cProc, 0, aRet, aChain)
		cProc := ""
	EndIf
End

Return cProc

//Encontrar delimitador que vem primeiro
Static Function _FindDelim(cProc, aDelim, nDelim, nI, nJ)
Local lRet       := .F.
Local nP
Local nK

For nK := 1 To nDelim
	 nP := At(aDelim[nK], cProc)
	 If nP > 0 .And. (Empty(nI) .Or. nI > nP)
	 	nI := nP
	 	nJ := nK
	 	lRet := .T.
	 EndIf
Next

Return lRet

//Processa qualquer info que havia antes
Static Function _procAnt(cProc, nD, nType, aRet, aChain)
Local cParc := Left(cProc, nD - 1)

If !Empty(cParc) .Or. nType != 0
	_proc(cParc, nType, aRet, aChain)
EndIf

Return SubStr(cProc, nD + 1)

//Processa a String, até ela ser fechada
Static Function ParcStr(cProc, aRet, aChain)
Local cStr       := ""
Local nD
Local nP

While !Empty(cProc)
	nD := At("\", cProc)
	nP := At("'", cProc)
	If nD > 0 .And. nD < nP
		cStr += Left(cProc, nD - 1)
		nD++
		cStr += SmTrtScape(cProc, @nD)
		cProc := SubStr(cProc, nD + 1)
	ElseIf nP > 0
		cStr += Left(cProc, nP)
		cProc += SubStr(cProc, nP + 1)
		Exit
	Else
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Invalid filter expression"
	EndIf
EndDo

cStr := "'" + cStr
_proc(cStr, 0, aRet, aChain)

Return cRet

Function SmODataApply(aRes, bBind)
Local cRet := _apply(aRes, bBind)

Return cRet

Static Function _apply(aRes, bBind)
Local cRet := ""
Local cA, cB, cOp
Local nLen
Local nI
Local nBase

If ValType(aRes) == "A"
	nLen := Len(aRes)
	nBase := IIF(ValType(aRes[1]) == "A" .And. Len(aRes[1]) <= 1, 2, 1)
	cA := _apply(aRes[nBase], bBind)
	If nLen > 2
		cOp := aRes[nBase + 1]
		cB := _apply(aRes[nBase + 2], bBind)
		cRet := FWEval(bBind, cA, cOp, cB)
		If nLen > 4
			For nI := nBase + 3 to nLen STEP 2
				cA := cRet
				cOp := aRes[nI]
				cB := _apply(aRes[nI + 1], bBind)
				cRet := FWEval(bBind, cA, cOp, cB)
			Next
		EndIf
	Else
		cRet := cA
	Endif
	If nBase > 1 .And. !Empty(aRes[1])
		cRet := FWEval(bBind, cRet, aRes[1][1])
	Endif
Else
	cRet := aRes
Endif

Return cRet