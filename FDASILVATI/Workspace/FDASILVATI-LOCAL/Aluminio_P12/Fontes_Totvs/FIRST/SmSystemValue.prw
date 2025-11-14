#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL SystemValue DESCRIPTION "Exemplo de rest de ação" PATH "/first/api/v1/SystemValue" MODULE "005" 
	WSDATA idUrlParam as string

	WSMETHOD GET DESCRIPTION "Exemplo" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET PATHPARAM idUrlParam WSREST SystemValue
Local lRet       := .T.
Local aId

TRY
	aId := StrToKArr(::idUrlparam, ".")
	If Len(aId) == 1
		lRet := AllCombos(self, aId[1])
	ElseIf Len(aId) == 2
		lRet := GetCombo(self, aId[1], aId[2])
	Else
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Parâmetro '" + ::idUrlparam + "' inválido! O parâmetro precisa estar no formato entidade.campo ou apenas o nome da entidade"
	Endif
CATCH TO oErr
	SmRestError(self, @lRet, oErr)
ENDTRY
	
Return lRet

Static Function AllCombos(self, cEntity)
Local aLayout
Local lCustom := .F.
Local oErr
Local uRet

TRY
	aLayout := SmJsonLayout(cEntity, "GET")
	uRet := _AllCombos(self, aLayout)
CATCH TO oErr
	lCustom := .T.
ENDTRY

If lCustom
	uRet := CustomList(self, cEntity)
EndIf

Return uRet

Static Function _AllCombos(self, aLayout)

Local cField := aLayout[1]
Local ctable := .cField[#"table"]
Local aFields := .cField[#"fields"]
Local lFirst  := .F.
Local cTb
Local cField0
Local aRet
Local nI

::SetResponse("[")
For nI := 1 To Len(.aFields:aKeys)
	cField0 := .aFields:aKeys[nI]
	cField := .aFields:aValues[nI]
	
	If SmisAssocAray(cField)
		If !Empty(.cField[#"SQLAlias"])
			cField := .cField[#"SQLAlias"]
		Else
			cField := .cField[#"value"]
		EndIf
	EndIf
	If Empty(cField)
		Loop
	EndIf

	cTb  := FTable(cField)
	If Empty(cTb) .Or. Len(cTb) != 3
		Loop
	EndIf
	TRY
		aRet := DicCombo(cField, cTb)
	CATCH
		aRet := nil
	ENDTRY

	If !Empty(aRet)
		If lFirst
			::SetResponse(",")
		Else
			lFirst := .t.
		EndIf
		::SetResponse('{"Name":' + SmTrimJson(cField0) + ',"Values":')		
		_GetCombo(self, aRet)
		::SetResponse('}')
		FWFreeObj(aRet)
	EndIf
Next
::SetResponse("]")
FWFreeObj(aLayout)

Return .T.

Static Function GetCombo(self, cEntity, cField)
Local aCombo := SmCustomCmb(cEntity, cField)

Return _GetCombo(self, aCombo)

Static Function _GetCombo(self, aCombo, lError)
Local nI
Default lError := .T.

If lError .And. Empty(aCombo)
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Campo não possui valores de Sistema"
EndIf

::SetResponse('[')
For nI := 1 To Len(aCombo)
	aItem := Split(aCombo[nI], "=")
	If nI > 1
		::SetResponse(',')
	EndIf
	::SetResponse('{"key":' + SmTrimJson(aItem[1]))
	::SetResponse(',"value":' + SmTrimJson(aItem[2]) + "}")
Next
::SetResponse(']')

Return .T.

Static Function CustomList(self, cEntity)
Local aCombos := SmCustomCmb(cEntity)
Local lFirst  := .F.
Local cField
Local aValues
Local nI

::SetResponse('[')

For nI := 1 To Len(aCombos)
	cField := aCombos[nI, 1]
	aValues := aCombos[nI, 2]
	
	If lFirst
		::SetResponse(",")
	Else
		lFirst := .t.
	EndIf

	::SetResponse('{"Name":' + SmTrimJson(cField) + ',"Values":')		
	_GetCombo(self, aValues, .F.)
	::SetResponse('}')
Next
::SetResponse(']')

FWFreeObj(aCombos)

Return .T.