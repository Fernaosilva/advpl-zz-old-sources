#Include 'Protheus.ch'
#Include 'SMBANDCARD.ch'

#DEFINE MVCMODEL "SMBANDCARD"
#DEFINE ENTITY "Z12"

/*/{Protheus.doc} SmBandCard
Rotina de bandeira de cartão

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmBandCard()

Return SmMVCBrw(ENTITY, STR0001, menudef())

Static Function modeldef()

Return SmModelDef(ENTITY, MVCMODEL, /*bPreValid*/, /*bPosValid*/, /*bCommit*/, /*bCancel*/, /*bActivate*/)

Static Function ViewDef()

Return SmViewDef(ENTITY, modeldef())

Static Function menudef()

Return SmMenuDef(MVCMODEL, .T., .F., .F.)