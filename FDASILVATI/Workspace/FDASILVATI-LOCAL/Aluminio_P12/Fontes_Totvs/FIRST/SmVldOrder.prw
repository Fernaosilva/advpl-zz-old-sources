#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmVldOrder(cOrderBy, aAccept, lDesc)
Local aOrder
Local cField
Local lRet    := .T.
Local nI
Default lDesc := .T.

If !Empty(cOrderBy)
	aOrder := StrToKArr(upper(cOrderBy), ",")
	For nI := 1 To Len(aOrder)
		cField := Alltrim(aOrder[nI])
		If lDesc .And. Right(cField, 5) == " DESC"
			cField := Alltrim(Left(cField, Len(cField) - 5))
		Endif
		If aScan(aAccept, cField) == 0
			lRet := .F.
			Exit
		EndIf
	Next
EndIf

Return lRet

Function SmSqlPar(cValue)
If Empty(cValue)
	cValue := ""
EndIf 
Return StrTran(cValue, "'", "''")

Function SmVldSqlPar(cValue)
If Empty(cValue)
	cValue := ""
EndIf 
Return StrTran(cValue, "'", "''")

Function SmVldNumeric(cValue)

Return Empty(cValue) .Or. IsNumeric(cValue)

Function SmVldBoolean(cValue)

Return "," + Upper(cValue) + "," $ ",FALSE,TRUE,"

Function SmRestVldBasic(self, lParams, nMax)
Default lParams := .T.
Default nMax    := 50
//Validando licença uma vez ao dia
//SmGetLicense(.T.)

If Type("cEmpAnt") == "U" .Or. Type("cFilAnt") == "U" .Or. Empty(cEmpAnt) .Or. Empty(cFilAnt)
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Empresa/filial não identificada! Esta requisição exige tenantId"
EndIf

If lParams
	If !SmVldNumeric(::max)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Invalid max '" + ::max + "'"
	EndIf
	
	If Empty(::max) .Or. Empty(Val(::max))
		::max := "10"
	EndIf

	If !Empty(nMax) .And. Val(::max) > nMax
		SMTHROW TYPE "INVALIDREQUEST" ERROR "max inválido: o valor máximo permitido é " + cValToChar(nMax)
	EndIf
	
	If !SmVldNumeric(::page)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "page inválido: '" + ::page + "'"
	EndIf
EndIf
	
Return