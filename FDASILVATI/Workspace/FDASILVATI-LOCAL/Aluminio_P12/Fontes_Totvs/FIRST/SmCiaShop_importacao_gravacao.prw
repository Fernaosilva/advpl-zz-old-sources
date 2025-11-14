#Include 'Protheus.ch'
#include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"

Function SmImpPost(lInterface, lReproc, cContent)
Local oLogger := Logger():New()
Local lRet    := .T.
Default lInterface := .F.

lRet := ImpPost(lInterface, oLogger, cContent)

If lInterface
	oLogger:Show()
EndIf

Return lRet

Function SmImpPostGrv(lInterface, oLogger, lReproc, lShow)
Local cError
Local lLogOut := ValType(oLogger) == "O"
Local aMinUpdatedAt
Local aJson
Local bEval
Local cStatus
Default lInterface := .T.
Default oLogger := Logger():new("Importação")

If lReproc
	dbSelectArea("SZY")
	dbSetOrder(1)
	dbSeek(xFilial("SZY")+"9")

	Do  While SZY->(!Eof() .And. (ZY_FILIAL+ZY_STATUS == xFilial("SZY")+"9"))
		SoftLock("SZY")
		SZY->ZY_STATUS := "3"
		SZY->(MsUnlock())
		SmProcImp(SZY->ZY_LAYOUT, SmJson2Obj(SZY->ZY_CONTENT))		
				
		dbSeek(xFilial("SZY")+"9")
	EndDo
	
	dbSeek(xFilial("SZY")+"6")
	
	Do  While SZY->(!Eof() .And. (ZY_FILIAL+ZY_STATUS == xFilial("SZY")+"6"))
		SoftLock("SZY")
		SZY->ZY_STATUS := "7"
		SZY->(MsUnlock())
		SmProcImp(SZY->ZY_LAYOUT, SmJson2Obj(SZY->ZY_CONTENT))		
				
		dbSeek(xFilial("SZY")+"6")
	EndDo
EndIf

ChkFile("SZY")
DbSelectArea("SZY")
DbSetOrder(1) //ZY_FILIAL+ZY_STATUS
DbGoTop()

//Varre a tabela de importação e verifica os pendentes
Do  While SZY->(!Eof() .And. (ZY_FILIAL+ZY_STATUS == xFilial("SZY")+"1"))
	If SZY->(ImpPost(ZY_LAYOUT, ZY_TPOPER, ZY_CONTENT, @cError))
		cStatus := "2"
		
		If lInterface
			oLogger:Put("Loja virtual: Sucesso", "Registro " + SZY->ZY_CODIGO + " (" + Alltrim(SZY->ZY_CLASSE) + ")")
		EndIf
	Else
		cStatus := "9"		
		
		If lInterface
			oLogger:Put("Loja virtual: Erros", "Registro " + SZY->ZY_CODIGO  + " (" + Alltrim(SZY->ZY_CLASSE) + ")" + CRLF + "Motivo: " + cError)
		EndIf
	Endif

	RecLock("SZY", .F.)
	SZY->ZY_STATUS := cStatus
	SZY->ZY_ERRO   := cError
	SZY->(MsUnlock())

	SZY->(dbGoTop())
EndDo

If Empty(cError)
	DbSelectArea("SZY")
	DbSetOrder(1) //ZY_FILIAL+ZY_STATUS
	If dbSeek(xFilial("SZY") + "4") //Pós-Pendente
		aMinUpdatedAt := GetDateUpd()
		//Gravar o updatedAt na variável cMinUpdatedAt
		
		Do  While SZY->(!Eof() .And. (ZY_FILIAL+ZY_STATUS == xFilial("SZY")+"4"))
			cStatus := ""
			cError  := ""
			TRY
				If SmJson2Obj(SZY->ZY_CONTENT, @aJson, @cError)
					If !Empty(aMinUpdatedAt[2]) .And. aJson[#"minUpdatedAt"] >= aMinUpdatedAt[2]
						THROW "Registros anteriores que são necessários tiveram erro de importação"
					EndIf
					If Empty(aMinUpdatedAt[1]) .Or. aJson[#"minUpdatedAt"] < aMinUpdatedAt[1]
						bEval := "{|aContent| " + aJson[#"method"] + "(aContent)}"
						bEval := &(bEval)
						EVal(bEVal, aJson)
						aJson:Finalize()
						cStatus := "5"
					Endif
				Else
					THROW cError
				EndIf 
			CATCH TO oErr
				cStatus := "6"
				cError := SmTrtMsgErr(oErr)
				If lInterface
					oLogger:Put("Loja virtual: Erros", "Registro " + SZY->ZY_CODIGO  + " (" + Alltrim(SZY->ZY_CLASSE) + ")" + CRLF + "Motivo: " + cError)
				EndIf
			ENDTRY
			If !Empty(cStatus)
				RecLock("SZY", .F.)
				SZY->ZY_STATUS := cStatus
				SZY->ZY_ERRO   := cError
				SZY->(MSUnlock())
				SZY->(dbSeek(xFilial("SZY") + "4"))
			EndIf
		End
	EndIf
EndIf

If !Empty(lShow)
	oLogger:Show()
EndIf

If !lLogOut
	oLogger:Finalize()
EndIf

//Caso a importação tenha gerado necessidade de envio de estoque, enviar após o seu término
If SmLaterStock()
	//Envia em segundo plano caso lShow seja verdadeiro. Isso significa que tem interface
	//com o usuário, ie, foi executado síncrono e, por isso, não se deve atrasar o retorno
	SmIntegEst(,, !Empty(lShow))
	SmLaterStock(, .T.)
EndIf

Return

Function SmForceStock(aProduto)

dbSelectArea("SB2")
dbSetOrder(1)
dbGoTop()

If !dbSeek(xFilial("SB2")+aProduto[#"ErpId"])	
	SMSeekSB2(aProduto[#"ErpId"],aProduto[#"mvlocal"])	
EndIf

RecLock("SB2",.F.)
SB2->B2_QATU := SB2->B2_SALPV + aProduto[#"Quantity"]
MsUnlock()	

dbSelectArea("SB9")
RecLock("SB9",.T.)
SB9->B9_FILIAL := xFilial("SB9")
SB9->B9_CODPROD := aProduto[#"ErpId"]
SB9->B9_LOCAL := aProduto[#"mvlocal"]
SB9->B9_QINI := SB2->B2_QATU
SB9->B9_DATA := Date()
MsUnlock()

Return

Static Function GetSaldo(cCodProd)
Local nSaldo := XSELECT #SUM(B2_SALPV) ;
						FROM (TAB SB2 ;
								ORDER 1 ;
								WHERE B2_FILIAL == ?xFilial("SB2")? ;
									.And. B2_CODPROD == ?cCodProd? ;
							) ;
						PARAMS {{"cCodProd", cCodProd}}

Return nSaldo

Static Function GetDateUpd()
Local aArea := GetAreas({"SZY"})
Local aJson
Local cError
Local aMinUpdatedAt := {,}
//TODO - Obter o menor updatedAt dos registros pendentes (1) ou com erro (9)
dbSelectArea("SZY")
DbSetOrder(1)
DbGoTop()
dbSeek(xFilial("SZY") + "1")

While SZY->(!Eof() .And. (ZY_FILIAL+ZY_STATUS == xFilial("SZY")+"1"))
	If SmJson2Obj(SZY->ZY_CONTENT, @aJson, @cError)
	
		If Empty(aMinUpdatedAt[1]) .Or. aJson[#"minUpdatedAt"] < aMinUpdatedAt[1]
			aMinUpdatedAt[1] := aJson[#"minUpdatedAt"]
		EndIf
	EndIf
	SZY->(dbSkip())
End

dbSeek(xFilial("SZY") + "9")

While SZY->(!Eof() .And. (ZY_FILIAL+ZY_STATUS == xFilial("SZY")+"9"))
	If 	SmJson2Obj(SZY->ZY_CONTENT, @aJson, @cError)
	
		If Empty(aMinUpdatedAt[2]) .Or. aJson[#"minUpdatedAt"] < aMinUpdatedAt[2]
			aMinUpdatedAt[2] := aJson[#"minUpdatedAt"]
		EndIf
	EndIf
	SZY->(dbSkip())
End

RestAreas(aArea)
Return aMinUpdatedAt

Static Function ImpPost(nLayout, cOper, cContent, cError)
Local nI := nLayout
Local aContent
Local aLayout
Local oErr
Private ciashop_id
cError := ""
TRY
	aLayout :=	SmLayCiaShop(2)
CATCH TO oErr
	cError := SmTrtMsgErr(oErr)
ENDTRY

If !Empty(aLayout)
	cOper := Lower(Alltrim(cOper))
	cClass := aLayout[nI][#"class"]
	TRY
		If SmConTains(cOper, aLayout[nI][#"operation"], ",")
			If SmJson2Obj(cContent, @aContent, @cError)
				ImportPost(aLayout[nI], aContent, @cOper)
				ciashop_id := aContent[#"id"]
				If Empty(ciashop_id)
					THROW "Campo id não existe no retorno"
				EndIf
				Commit(aLayout[nI][#"commit"], cOper, nI)
				If Upper(cClass) == "PRODUCT" .And. Upper(cOper) == "POST"
					AfterImport(aLayout[nI], cOper, nI, aContent)
				EndIf
			EndIf
		Else
			THROW "Layout " + cValtoChar(nI) + " não atende operação esperada (" + cOper + ")"
		EndIf
	CATCH TO oErr
		cError := SmTrtMsgErr(oErr)
		SmSetImporting(.F.)
	ENDTRY
EndIf

Return Empty(cError)

Static Function ImportPost(oLayout, aContent, cOper)
Local cMethod    := oLayout[#"method"]
Local cTable     := oLayout[#"table"]
Local nIndex     := oLayout[#"index"]
Local cKey       := oLayout[#"key"]
Local cOperation := oLayout[#"operation"]
Local aInsert    := {}
Local lRet       := .T.
Local aOutput
LOcal nOper
Local lFound
Private true := .t.
private false := .f.

SmSetImporting(.T.)

If ValType(cMethod) != "C"
	THROW "Especifique o método de inserção para ser usado na importação, na propriedade insertFunction do layout!"
EndIf

If ValType(nIndex) != "N"
	THROW "Especifique o índice para ser usado na importação, na propriedade index do layout!"
EndIf

If ValType(cOperation) != "C"
	THROW "Especifique a operação para ser usada na importação, na propriedade operation do layout!"
EndIf

If ValType(cKey) != "C"
	THROW "Especifique a chave de busca a ser usada na importação, na propriedade key do layout!"
EndIf

dbSelectArea(cTable)
dbSetOrder(nIndex)
cKey := &("{|aContent| " + cKey + "}")
cKey := Eval(cKey, aContent)

lFound := dbSeek(cKey)

If lFound .And. cOper == "post"
	If Empty(oLayout[#"restrictInsert"]) //Inserção restrita. Caso não seja, inserção pode virar alteração
		cOper := "put"
	Else
		THROW "Recebida operação de inserção, mas já foi encontrado registro na tabela com a chave correspondente (" + (cTable)->(&(IndexKey(1))) + ")."
	EndIf
EndIf

If !lFound .And. cOper == "put"
	If Empty(oLayout[#"restrictUpdate"]) //Atualização restrita. Caso não seja, inserção pode virar alteração
		cOper := "post"
	Else
		THROW "Recebida operação de inserção, mas já foi encontrado registro na tabela com a chave correspondente (" + (cTable)->(&(IndexKey(1))) + ")."
	EndIf
Endif

If !lFound .And. cOper == "delete"
	If Empty(oLayout[#"restrictDelete"]) //Deleção restrita. Caso não seja, inserção pode virar alteração
		break
	Else
		THROW "Recebida operação de inserção, mas já foi encontrado registro na tabela com a chave correspondente (" + (cTable)->(&(IndexKey(1))) + ")."
	EndIf
Endif

If cOper == "post"
	nOper := MODEL_OPERATION_INSERT
ElseIf cOper == "put"
	nOper := MODEL_OPERATION_UPDATE
ElseIf cOper == "delete"
	nOper := MODEL_OPERATION_DELETE
Else
	THROW "Operação " + cOper + " não suportada"
EndIf

ProcJSON(oLayout[#"formModel"], aInsert, oLayout[#"model"], aContent, cOper)

Eval(&("{|aInPut, nOper, aContent| " + cMethod + "(aInPut, nOper, aContent)}"), aInsert, nOper, aContent)

SmLaterStock(cTable)

SmSetImporting(.F.)

Return lRet

Static Function ProcJSON(oLayout, aInsert, cModel, aContent, cOperation, nItem, cExecute)
Local nPos := aScan(aInsert, {|aMVC| IIF(ValType(aMVC[1]) == "A", aMVC[1,1], aMVC[1]) == cModel})
LOcal aMyInsert
Local aWork := {{}, {}}
Local nK

If nPos == 0
	aMyInsert := { aWork }
	If Empty(cExecute)
		aAdd(aInsert, { cModel, aMyInsert})
	Else
		aAdd(aInsert, { { cModel, cExecute }, aMyInsert})
	EndIf
Else
	aMyInsert := aInsert[nPos, 2]
	aAdd(aMyInsert, aWork)
EndIf

For nK := 1 To Len(oLayout:aKeys)
	ProcValue(oLayout:aKeys[nK], oLayout:aValues[nK], aWork, aContent, cOperation, nItem)
Next

Return

Static Function ProcField(cKey, oLayout, aWork, aContent, cOperation, nItem)
Local cOperAcpt  := oLayout[#"operation"]
Local bCondition := oLayout[#"condition"]
Local lRequired  := oLayout[#"required"]
Local oFields    := oLayout[#"fields"]
Local uValue     := oLayout[#"value"]
Local lForce     := oLayout[#"force"]
Local cExecute   := oLayout[#"execute"]
Local cProperty  := oLayout[#"property"]
Local nI
Default lRequired := .F.
Default bCondition := ".T."
Default lForce := .F.
bCondition := &("{|oItem, cOper| " + bCondition + "}")

If !Empty(cProperty)
	aContent := aContent[#cProperty]
EndIf

If ValType(aContent) == "A"
	For nI := 1 To Len(aContent)
		trtField(cKey, cOperation, bCondition, oFields, uValue, aWork, aContent[nI], lRequired, cOperAcpt, nI, lForce, cExecute, oLayout)
	Next
Else
	trtField(cKey, cOperation, bCondition, oFields, uValue, aWork, aContent, lRequired, cOperAcpt, nItem, lForce, cExecute, oLayout)
EndIf

Return

Static Function trtField(cKey, cOperation, bCondition, oFields, uValue, aWork, aContent, lRequired, cOperAcpt, nItem, lForce, cExecute, oLayout)
Local lCond
Local oErr
Local aItem
Local cVariable
Local uAux
Local nI
Local bWhile
Local bBefore
Local bAfter

If Empty(cOperAcpt) .Or. SmContains(cOperation, cOperAcpt, ",")
	TRY 
		lCond := Eval(bCondition, aContent, cOperation)
	CATCH TO oErr
		THROW "Condition da chave " + cKey + " apresentou o seguinte erro: " + oErr:ErrorStack
	ENDTRY

	If lCond
		If !Empty(oFields)
			//Processa os itens
			uAux := oLayout[#"variables"]
			If ValType(uAux) == "A"
				For nI := 1 To Len(uAux)
					Private &(uAux[nI, 1]) := Eval(&("{|aContent| " + uAux[nI, 2] + "}"), aContent)
				Next 
			EndIf
			bWhile := oLayout[#"while"]
			bWhile := IIf(ValType(bWhile) == "C", &("{|aContent|" + bWhile + "}"), nil)
			bBefore := oLayout[#"before"]
			bBefore := IIf(ValType(bAfter) == "C", &("{|aContent|" + bBefore + "}"), nil) 
			bAfter := oLayout[#"after"]
			bAfter := IIf(ValType(bAfter) == "C", &("{|aContent|" + bAfter + "}"), nil)

			While Empty(bWhile) .Or. Eval(bWhile, aContent)
				IF !Empty(bBefore);; Eval(bBefore, aContent) ;; EndIf

				ProcJSON(oFields, aWork[2], cKey, aContent, cOperation, nItem, cExecute)

				If !Empty(bAfter);; Eval(bAfter, aContent);; EndIf

				If Empty(bWhile)
					Exit
				EndIf
			End
		ElseIf !Empty(uValue)
			//Processa os itens
			ProcValue(cKey, uValue, aWork, aContent, cOperation, nItem, lForce, cExecute)
		Else
			THROW "Chave " + cKey + " é inválida. É necessário especificar a chave fields para uma lista de campo ou value para um valor único"
		EndIf
	ElseIf lRequired
		THROW "Chave " + cKey + " é obrigatória, mas não foi possível obter nenhum valor para ele a partir do conteúdo analisado"
	EndIf
EndIf

Return

Static Function ProcValue(cKey, uExpression, aWork, aContent, cOperation, nItem, lForce, cExecute)
Local cValType := Valtype(uExpression)
Local uValue
Local oErr

If cValType == "C"
	TRY
		uValue := Eval(&("{|aContent, nItem| " + uExpression + "}"), aContent, nItem)
		If ValType(uValue) != "U" //Ignora nulos
			If !Empty(cExecute)
				aAdd(aWork[1], { cKey, uValue, lForce, cExecute })
			ElseIf !Empty(lForce)
				aAdd(aWork[1], { cKey, uValue, lForce })
			Else
				aAdd(aWork[1], { cKey, uValue})
			EndIf
		EndIf
	CATCH TO oErr
		THROW "O valor da chave " + cKey + " gerou o seguinte erro: " + CRLF ;
					+ oErr:ERRORSTACK
	ENDTRY
ElseIf cValType == "O"
	lRet := ProcField(cKey, uExpression, aWork, aContent, cOperation, nItem)
Else
	THROW "Chave " + cKey + " com valor inválido"
EndIf

Return

Function SmArr2MVC(aArray, oModel, bGetLine, cErro)
Local nI, nF, nL
Local nFields
Local nLines
Local nLen       := Len(aArray)
Local nLinAnt
Local oMyModel
Local nPos       := 1
Local aArr
Local bExecute
Local bCabExec
Default bGetLine := {|oM, aLine, nLine| 0}

For nI := 1 To nLen
	aArr := aArray[nI]
	If ValType(aArr[1]) == "A"
		oMyModel := oModel:GetModel(aArr[1, 1])
		bCabExec := &("{|oMyModel, oModel|" + aArr[1, 2] + "}")
	Else
		oMyModel := oModel:GetModel(aArr[1])
		bCabExec := nil
	EndIf
	nLines := Len(aArr[2])
	For nL := 1 To nLines
		If TryMethod(oMyModel, "GetQTDLine()")
			If oModel:GetOperation() != 3 //Inserção
				nPos := Eval(bGetLine, oMyModel, aArr[2, nL, 1], nL)
			EndIf
			nLinAnt := oMyModel:GetLine()
			If (oModel:GetOperation() != 3 .And. nPos == 0) .Or. (oModel:GetOperation() == 3 .And. nL > 1)
				If oMyModel:AddLine() == nLinAnt
					THROW SMErrorMVC(oModel, cErro)
				EndIf
			ElseIf nLinAnt != nPos .And. oMyModel:SetLine(nPos) != nLinAnt
				THROW SMErrorMVC(oModel, cErro)
			ElseIf oMyModel:IsDeleted()
				oMyModel:UnDeleteLine()
			EndIf
		EndIf
		nFields := Len(aArr[2, nL, 1])
		For nF := 1 To nFields
			If ValType(oMyModel:GetValue(aArr[2, nL, 1, nF, 1])) == "U" ;
				.Or. CompMVC(oMyModel:GetValue(aArr[2, nL, 1, nF, 1]), aArr[2, nL, 1, nF, 2])
				//
				If Len(aArr[2, nL, 1, nF]) > 2 .And. aArr[2, nL, 1, nF, 3]
					oMyModel:LoadValue(aArr[2, nL, 1, nF, 1], aArr[2, nL, 1, nF, 2])
				ElseIf !oMyModel:SetValue(aArr[2, nL, 1, nF, 1], aArr[2, nL, 1, nF, 2])
					THROW SMErrorMVC(oModel, cErro)
				EndIf
				If Len(aArr[2, nL, 1, nF]) > 3 .And. !Empty(aArr[2, nL, 1, nF, 4])
					bExecute := &("{|oMyModel, oModel|" + aArr[2, nL, 1, nF, 4] + "}")
					Eval(bExecute, oMyModel, oModel)
				EndIf
			EndIf
		Next
		If Len(aArr[2, nL]) > 1 .And. Len(aArr[2, nL, 2]) > 0
			SmArr2MVC(aArr[2, nL, 2], oModel, bGetLine, cErro)
		EndIf
	Next
	If !Empty(bCabExec)
		Eval(bCabExec, oMyModel, oModel)
	EndIf
Next

Return

Static Function CompMVC(uValue1, uValue2)
Local lRet       := .T.

If ValType(uValue1) == "C"
	lRet :=	!(Alltrim(uValue1) == Alltrim(uValue2))
Else
	lRet :=	(uValue1 != uValue2)
EndIf

Return lRet

Static Function TryMethod(oObj, cMetodo)
Local lError := .F.
Local lRet := .T.
Local uVal := nil
Local berror := errorblock({|| lError := .T. })
Private pTry := oObj

uVal := &("pTry:" + cMetodo)

lRet := !lError

ErrorBlock(bError)

Return lRet

Static Function Commit(aCommit, cOperation, nLayout)
Local cTable
Local cClass
Local cMethod
Local aError
Local aQuery
Local aRet
Local aEqualize
Local nI
//

If !Empty(aCommit)
	For nI := 1 To Len(aCommit)
		If SmContains(cOperation, aCommit[nI][#"operation"], ",")
			oCiaShop := SmGetCiaShop()
			cTable := aCommit[nI][#"table"]
			cClass := aCommit[nI][#"class"]
			cMethod := aCommit[nI][#"method"]
			aQuery := SmPrJSNEE(aCommit[nI][#"parameters"], cTable, "")
			aRet := oCiaShop:PostObject(cClass, cMethod, aQuery, @aError)
			If !Empty(aError)
				THROW SmMsgError(aError)				
			EndIf
			aEqualize := aCommit[nI][#"equalize"]
			If !Empty(aEqualize)
				cMethod := aEqualize[#"method"]
				aQuery := SmPrJSNEE(aEqualize[#"parameters"], cTable, "")
				cType   := aEqualize[#"type"]
				Default ctype := "GETLIST"
				aRet := oCiaShop:PostObject(cClass, cMethod, aQuery, @aError, cType)
				If !Empty(aError)
					THROW SmMsgError(aError)					
				EndIf
				If Valtype(aRet) == "A"
					If Len(aRet) == 0
						THROW "Inconsistency on commit equalizer"
					EndIf
					aRet := aRet[1]
				EndIf
				If (cTable)->(&(FPrefix(cTable) + "_CSHPUTC")) < SmJSONDate(aRet[#"updatedAt"]) 
					RecLock(cTable, .F.)
					(cTable)->(&(FPrefix(cTable) + "_CSHPUTC")) := SmJSONDate(aRet[#"updatedAt"])
					MSUnlock()
				EndIf
			EndIf
		EndIf
	Next
EndIf

Return aRet

Static Function AfterImport(aLayout, cOper, nI, aContent0)
Local aArea  := GetAreas({"SZY"})
Local cTable := aLayout[#"table"]
Local aAfter := aLayout[#"afterImport"]
Local aJson
Local nLen
Local nK

//Para uso no layout de importação
Private aContent := aContent0

If !Empty(aAfter)
	nLen := Len(aAfter)
	For nK := 1 to nLen
		If SmContains(cOper, aAfter[nK][#"operation"], ",")
			aJson := SmCShopJson(aAfter[nK][#"parameters"], cTable, cOper)
			aJson[#"updatedAt"] := aContent[#"updatedAt"]
			aJson[#"method"] := aAfter[nK][#"method"]
			SmLogCSImp(aLayout[#"class"], cValtoChar(aContent[#"id"]), nI, SmObj2Json(aJson),,, "4")
			aJson:Finalize()
		EndIf
	Next
EndIf

RestAreas(aArea)
Return
