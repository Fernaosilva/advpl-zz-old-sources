#Include 'Protheus.ch'

Function SMMVCSA2()

Return

Static Function modeldef()
Local oModel 
 
Local oStr1:= FWFormStruct(1,'SA2')
oModel := MPFormModel():New('SMMVCSA2')
oModel:SetDescription('Endereços alternativos')
oModel:addFields('SA2MASTER',,oStr1)

Return oModel