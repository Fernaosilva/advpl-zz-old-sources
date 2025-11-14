#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"

Function SmSE1MVC(nOper, aContent, aFormModel)
Local oModel := FwLoadModel("SM1M010MVC")
Local uRet
Private lObsAlt := .F.

oModel:SetOperation(nOper)

If !oModel:Activate()
	If nOper != MODEL_OPERATION_UPDATE .Or. SmIsSimulation() .Or. Empty(aContent[#"note"])
		SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
	Else
		lObsAlt := .T.
		If !oModel:Activate()
			SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
		EndIf
		oModel:SetValue("SE1MASTER", "E1_OBSERV", aContent[#"note"])
		If !oModel:VldData()
			SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
		ENdIf
		oModel:CommitData()
	EndIf
Else
	uRet := SmJson2MVC(aContent, oModel,, aFormModel)
EndIf

Return uRet