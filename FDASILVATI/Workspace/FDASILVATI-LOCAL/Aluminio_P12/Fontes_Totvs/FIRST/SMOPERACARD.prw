#Include 'Protheus.ch'
#Include 'SMOPERACARD.ch'

#DEFINE MVCMODEL "SMOPERACARD"
#DEFINE ENTITY "Z13"

/*/{Protheus.doc} SMOPERACARD
Rotina de operadoras de pagamento

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SMOPERACARD()

Return SmMVCBrw(ENTITY, STR0001, menudef())

Static Function modeldef()

Return SmModelDef(ENTITY, MVCMODEL, /*bPreValid*/, /*bPosValid*/, /*bCommit*/, /*bCancel*/, /*bActivate*/)

Static Function ViewDef()

Return SmViewDef(ENTITY, modeldef())

Static Function menudef()

Return SmMenuDef(MVCMODEL)