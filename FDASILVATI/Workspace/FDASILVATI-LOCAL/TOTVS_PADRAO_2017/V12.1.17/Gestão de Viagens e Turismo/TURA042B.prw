#Include "Totvs.ch"
#Include "FWMVCDef.ch"

/*/{Protheus.doc} ModelDef
Modelo de dados para gravação do log da efetivação da conciliação terrestre (outros)
@type function
@author Anderson Toledo
@since 15/03/2016
@version 1.0
/*/
Static Function ModelDef()
	Local oModel   := Nil
	Local oStruG8Y := FWFormStruct(1, "G8Y", /*bAvalCampo*/, /*lViewUsado*/)	//Títulos Faturas
	
	oStruG8Y:SetProperty("*", MODEL_FIELD_OBRIGAT, .F.)
	
	oModel := MPFormModel():New("TURA042B", /*bPreValidacao*/, /*bPosValidacao*/,/*bCommit*/, /*bCancel*/)
	oModel:AddFields("G8Y_MASTER", /*cOwner*/, oStruG8Y)
Return oModel