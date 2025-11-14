#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmCustomCmb(cEntity0, cField0)
Local aRet
Local aLayout
Local cField
Local ctable
Local cTb

cEntity0 := Upper(cEntity0)
If !Empty(cField0)
	cField0 := Upper(cField0)
EndIf

If cEntity0 == "NFEPARAMETERS"
	aRet := SmCmbParNfe(cField0)
ElseIf cEntity0 == "ACCOUNTSPAYABLECNABPARAMETERS"
	aRet := SmCmbCnabP(cField0)
ElseIf !Empty(cField0)
	aLayout := SmJsonLayout(cEntity0, "GET")
	cField := aLayout[1]
	ctable := .cField[#"table"]
	cField := .cField[#"fields"]
	cField := .cField[#cField0]
	
	If ValType(cField) == "U"
		SMTHROW TYPE "NOTFOUND" ERROR "Campo não encontrado"
	EndIf
	
	If SmisAssocAray(cField)
		If !Empty(.cField[#"SQLAlias"])
			cField := .cField[#"SQLAlias"]
		Else
			cField := .cField[#"value"]
		EndIf
	EndIf

	If !Empty(cField)
		cTb  := FTable(cField)
	EndIf

	If Empty(cTable) .Or. Empty(cTb) .Or. Len(cTb) != 3
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Campo não possui valores de Sistema"
	EndIf

	TRY
		aRet := DicCombo(cField, cTb)
	CATCH
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Campo não possui valores de Sistema"
	ENDTRY
Else
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Entidade indicada inválida"
EndIf

Return aRet