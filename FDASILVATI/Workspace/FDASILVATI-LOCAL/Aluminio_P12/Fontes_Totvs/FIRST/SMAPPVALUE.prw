#Include 'Protheus.ch'
#Include 'SMFORMAPAG.ch'
#Include 'SMFORMAPAG.ch'
#INCLUDE "FWMVCDEF.CH"

#DEFINE MVCMODEL "SMAPPVALUE"
#DEFINE ENTITY "Z30"

/*/{Protheus.doc} SMAPPVALUE
Rotina de Chave/valor de apps

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SMAPPVALUE()

Return SmMVCBrw(ENTITY, STR0001, menudef())

Static Function modeldef()
Local oModel := SmModelDef(ENTITY, MVCMODEL)//, {|o| prevalid(o)}, {|o| posvalid(o)}, /*bCommit*/, /*bCancel*/, {|o| preactive(o) })

Return oModel

Static Function ViewDef()
Local oView := SmViewDef(ENTITY, modeldef())

Return oView

Static Function menudef()

Return SmMenuDef(MVCMODEL)