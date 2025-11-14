#Include 'Protheus.ch'

Function SM2M030MVC()
Local oModel := modeldef()
Local oCab   := oModel:GetModel("SC7MASTER")
Local oIte   := oModel:GetModel("SC8DETAIL")
PRIVATE aRelImp := MaFisRelImp("MT100",{"SC7","SC8"})

oModel:SetOperation(3)
oModel:Activate()
oCab:Activate()
oIte:Activate()

oCab:SetValue("C7_STATUS", "1")
oCab:SetValue("C7_PESSOA", "F00001")
oCab:SetValue("C7_COND", "001")
MaFisIni("F00001", "F", "N", Nil, aRelImp,,.T.)//lVisual

oIte:SetValue("C8_ITEM", "01")
oIte:SetValue("C8_CODPROD", "P00001")
oIte:SetValue("C8_QUANT", 1)
oIte:SetValue("C8_PRCUNI", 100)
oIte:SetValue("C8_TES", "001")
MaFisToCols(oIte:aHeader, oIte:aCols,,"MT100")

If oModel:VldData() .And. oModel:CommitData()
	MsgInfo("Ok")
EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author thiago.santos

@since 12/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'SC7')
Local oStr2:= FWFormStruct(1,'SC8')

oModel := MPFormModel():New('SM2M030')
oModel:addFields('SC7MASTER',,oStr1)
oModel:addGrid('SC8DETAIL','SC7MASTER',oStr2)

oModel:getModel('SC7MASTER'):SetDescription('Pedido de Compra')
oModel:getModel('SC8DETAIL'):SetDescription('Itens do pedido')
oModel:SetDescription('Pedido de compra')
oModel:SetRelation( "SC8DETAIL", { { "C8_FILIAL", "xFilial( 'SC8' )" }, { "C8_NUMPED", "C7_NUMPED" } }, SC8->( IndexKey( 1 ) ) )

Return oModel