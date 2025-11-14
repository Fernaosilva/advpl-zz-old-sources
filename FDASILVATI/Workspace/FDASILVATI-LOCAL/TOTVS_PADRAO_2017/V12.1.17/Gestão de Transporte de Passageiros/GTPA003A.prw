#INCLUDE 'GTPA003.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "TBICONN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados

@sample  ModelDef()

@return  oModel - Objeto do Model

@author  Gislaine Sabino - Consultir
@since   21/03/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
		
Local oModel		:= Nil
Local oStruCab	:= FWFormStruct( 1,"GI3" )
Local oStruItem	:= FWFormStruct( 1,"GI4" )

Local bPosValid 	:= { || GTPA003Vld() }				//Validacao do Model

oModel := MPFormModel():New('GTPA003A',/*bPreValid*/, bPosValid)

oModel:AddFields('GI3MASTER',/*cPai*/,oStruCab)
oModel:AddGrid('GI4DETAIL','GI3MASTER', oStruItem)
oModel:SetRelation( 'GI4DETAIL', { { 'GI4_FILIAL', 'xFilial( "GI4" )' }, { 'GI4_LINHA', 'GI3_LINHA' }, { 'GI4_SEQ', 'GI3_SEQ' } }, GI4->(IndexKey(1))) // Adiciona Relacionamento
oModel:SetPrimaryKey({"GI3_FILIAL","GI3_LINHA", "GI3_SEQ"})
oModel:SetDescription(STR0003)//Linhas
oModel:GetModel('GI3MASTER'):SetDescription(STR0005) //Linha

oStruItem:SetProperty ( '*', MODEL_FIELD_WHEN, {||INCLUI})

	
Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface

@sample  ViewDef()

@return  oView - Objeto do View

@author  Gislaine Sabino - Consultir
@since   21/03/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		:= FWLoadModel('GTPA003A')
Local oStruCab	:= FWFormStruct(2,'GI3') 
Local oStruItem	:= FWFormStruct(2,'GI4')
Local oView


oView := FWFormView():New()

oView:SetModel(oModel)	
oView:SetDescription(STR0004) //Cabeçalho da Seção

oView:AddField('VIEW_GI3',oStruCab,'GI3MASTER')	
oView:AddGrid('VIEW_GI4',oStruItem,'GI4DETAIL')	

oView:AddIncrementField('VIEW_GI4','GI4_ITEM')
	
oView:CreateHorizontalBox('SUPERIOR',40)	
oView:CreateHorizontalBox('INFERIOR',60)

oView:SetOwnerView('VIEW_GI3','SUPERIOR')	
oView:SetOwnerView('VIEW_GI4','INFERIOR')
	
Return oView

