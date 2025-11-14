#Include 'Protheus.ch'
#Include 'SMBANDCARD.ch'
#Include 'FwMVCDef.ch'

#DEFINE MVCMODEL "SMSERIES"
#DEFINE ENTITY "Z20"

/*/{Protheus.doc} SmSeries
Rotina de bandeira de cartão

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmSeries()

Return SmMVCBrw(ENTITY, STR0001, menudef())

Static Function modeldef()

Return SmModelDef(ENTITY, MVCMODEL, /*bPreValid*/, /*bPosValid*/, /*bCommit*/, /*bCancel*/, {|o| preactivate(o)})

Static Function ViewDef()

Return SmViewDef(ENTITY, modeldef())

Static Function menudef()

Return SmMenuDef(MVCMODEL, .T., .T., .T.)

Static Function preactivate(oModel)
Local lRet := .T.


If oModel:GetOperation() == MODEL_OPERATION_DELETE .and. Z20->Z20_SERIE == "PDV"
	SmHelp(2, "OperationDenied", "A série PDV não pode ser deletada pois é usada em integrações com aplicativos de emissão de cupom fiscal")
	lRet := .F.
EndIf

Return lRet