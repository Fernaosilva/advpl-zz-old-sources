#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmRestUnique(self, bJson, cSelect, cQuery, cOrderBy, lStatus, cTable)
Local cTmp
Local aStruct
Default lStatus := .T.

cTmp := SmSQlExec(cSelect + cQuery + cOrderBy, cTable)

If !(Eof())
	If Empty(bJson)
		aStruct := (cTmp)->(dbStruct())
		::SetResponse(SmReg2Json(cTmp, aStruct))
	Else
		FWEval(bJson)
	EndIf
	If lStatus
		HTTPSetStatus(200,"OK")
	EndIf
Else
	If lStatus
		SetRestFault(404, "Not found", .T.)
	EndIf
	cTmp := ""
EndIf

If !Empty(cTmp) .And. Select(cTmp) > 0
	(cTmp)->(dbCloseArea())
EndIf

Return cTmp

Function SmIntError(oErr, lRet, nType)
Local cRet
Default nType := 1
lRet := .F.

IF IsUserError(oErr)
	cRet := SmRestFault(400, SmTrtMsgErr(oErr), nType)
Else
	FWMailError(oErr)
	ConOut(SmTrtMsgErr(oErr))
	cRet := SmRestFault(500, "Internal Server Error", nType)
EndIf

Return cRet

Function SmRestSet(self, bJson, cSelect, cQuery, cOrderBy, nOffset, nTop, cAuxQry, lStatus, lJustArray, cCount, cTable)
Local cTmp
Local oErr

TRY
	cTmp := _doPesq(self, bJson, cSelect, cQuery, cOrderBy, nOffset, nTop, cAuxQry, lStatus, lJustArray, cCount, cTable)
CATCH TO oErr
	ConOut("Ocorreu erro no GET (será feita nova tentativa). Abaixo segue erro:")
	ConOut(oErr:ErrorStack)
	If !Empty(cTmp)
		If Select(cTmp) > 0
			(cTmp)->(dbCloseArea())
		EndIf
		cTmp := nil
	EndIf
ENDTRY

If cTmp == nil
	HTTPClearBody()
	cTmp := _doPesq(self, bJson, cSelect, cQuery, cOrderBy, nOffset, nTop, cAuxQry, lStatus, lJustArray, cCount, cTable)
EndIf

Return cTmp

Static Function _doPesq(self, bJson, cSelect, cQuery, cOrderBy, nOffset, nTop, cAuxQry, lStatus, lJustArray, cCount, cTable)
Local nCount
Local cTmp
Local lNotFirst := .F.
Local lNoSkip
Local aStruct
Local nPos
Default cAuxQry := ""
Default lJustArray := .F.

If lJustArray	
	::SetResponse('[')
	cTmp := SmSQlExec(SMSQLQuery(cSelect, cQuery, cOrderBy), cTable)	
	
	If !Empty(nOffset)
		dbSkip(nOffset)
	EndIf
Else
	//Jeito novo: com o auxílio de count(8) over(), o total de linhas é retornado no mesmo resultset
	cTmp := SmSQlExec(SMSQLQuery(cSelect, cQuery, cOrderBy, Empty(cCount)), cTable)
	//Obtem total de registros	
	nCount := IIF(SmHasResult(), QRYCOUNT, 0)
	If !Empty(nOffset)
		dbSkip(nOffset)
	EndIf

	::SetResponse(	'{"total":' + cValTochar(nCount) ;
				+ 	',"hasNext":' + IIF(!Empty(nTop) .And. nTop < nCount, 'true', 'false') ;
				+	',"syncing":' + IIF(SmIsImporting(), "true", "false") ;
				+	',"lines":[')
EndIf

If lJustArray .Or. (!Empty(cTmp) .And. Select(cTmp) > 0 .And. nCount > 0)
	If Empty(bJson)
		aStruct := (cTmp)->(dbStruct())
		nPos := aScan(aStruct, {|a| a[1] == "QRYCOUNT" })
		If nPos > 0
			aDel(aStruct, nPos)
			aSize(aStruct, Len(aStruct) - 1)
		EndIf
	EndIf
	While (cTmp)->(!Eof())
		If lNotFirst
			::SetResponse(',')
		EndIf
		If Empty(bJson)
			::SetResponse((cTmp)->(SmReg2Json(cTmp, aStruct)))
		Else
			lNoSkip := (cTmp)->(FWEval(bJson))
		EndIf
		lNotFirst := .T.
		If ValType(lNoSkip) != "L" .Or. !lNoSkip
			(cTmp)->(dbSkip())
		EndIf
	End
	(cTmp)->(dbCloseArea())
EndIf
If lJustArray
	::SetResponse(']')
Else
	::SetResponse(']}')
Endif

If lStatus
	HTTPSetStatus(200,"OK")
Endif

Return cTmp