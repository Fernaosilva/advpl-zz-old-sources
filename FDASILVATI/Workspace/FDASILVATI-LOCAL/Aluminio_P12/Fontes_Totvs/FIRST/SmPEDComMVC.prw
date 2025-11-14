#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SDIC.ch"

Function SmPEDComMVC(nOper, aContent, aFormModel)
Local oModel := FwLoadModel("SM2M030MV2")
Local oModelDES
Private __RSTFRETE
Private __RSTDESP

oModel:SetOperation(nOper)
If !oModel:Activate()
	SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
EndIf

If oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. !Empty(aContent[#"PurchaseOrderItems"])
	oModelDES := oModel:GetModel("SC7DESCON")
	//Frete e Despesas - Zerar para poder permitir alteração nos itens
	If Valtype(aContent[#"totalValueFreight"]) == "N"
		oModelDES:SetValue("DES_FRETE", 0)
	ElseIf !Empty(__RSTFRETE := oModelDES:GetValue("DES_FRETE"))
		oModelDES:SetValue("DES_FRETE", 0)
	Endif
	If Valtype(aContent[#"totalSpending"]) == "N"
		oModelDES:SetValue("DES_DESPES", 0)
	ElseIf !Empty(__RSTDESP := oModelDES:GetValue("DES_DESPES"))
		oModelDES:SetValue("DES_DESPES", 0)
	Endif
EndIf

Return SmJson2MVC(aContent, oModel,, aFormModel)