#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author helena.amano

@since 22/01/2015
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'SA1')

oModel := MPFormModel():New('SMMVCCLI')
oModel:SetDescription('Cliente')
oModel:addFields('SA1MASTER',,oStr1)
oModel:getModel('SA1MASTER'):SetDescription('Cliente')

Return oModel