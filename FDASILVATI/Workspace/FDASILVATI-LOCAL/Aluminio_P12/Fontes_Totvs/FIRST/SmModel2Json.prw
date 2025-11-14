#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmModel2Json(oModel, cMaster, cMVCLayout)
Local cRet
Local aFormModel := SmJsonLayout(cMVCLayout, "MVC")

aFormModel := aFormModel[1]
aFormModel := .aFormModel[#"formModel"]

oModel:VldData()
cRet := SmAS2Json(SmMVC2Json(oModel, aFormModel, cModel))
oModel:CancelData() //Cancela a operação

Return cRet