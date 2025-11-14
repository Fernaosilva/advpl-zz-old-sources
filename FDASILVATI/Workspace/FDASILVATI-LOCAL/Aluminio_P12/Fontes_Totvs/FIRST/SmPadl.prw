#Include 'Protheus.ch'
#INCLUDE "ISAMQry.CH"

Function SmModelPadl(cModel, cSubModel, cField, cValue, nQuantity, cPad)
Local oModel
Local oSub
Local cValue_
Local cAux

If GetRemoteType() == -1
	cValue_ := Alltrim(cValue)
	If Len(cValue_) < nQuantity
		Default cPad := "0"
		oModel := FWModelActive()
		If ValType(oModel) == "O" .And. oModel:GetId() == cModel
			oSub := oModel:GetModel(cSubModel)
			cValue_ := Padl(cValue_, nQuantity, cPad)
			oSub:LoadValue(cField, cValue_)
			cAux := "M->" + cField
			&cAux := cValue_
		EndIf
	EndIf
EndIf

Return .T.

Function SmCGCPad(cValue, cDocTipo)
Local nQuantity

If cDocTipo == "J"
	nQuantity := 14
Else
	nQuantity := 11
EndIf

Return SmModelPadl("SM1A010MVC", "SA1MASTER", "A1_CGC", cValue, nQuantity)

//SmCGCPad(M->A1_CGC, M->A1_DOCTIPO)