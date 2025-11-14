#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "CRMA580C.CH"

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580C

Cadastro de Níveis do Agrupador em formado de field.

@sample		CRMA580C()

@param		Nenhum

@return		Nenhum

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580C()
Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Monta modelo de dados do Níveis do Agrupador no formato de field.

@sample		ModelDef()

@param		Nenhum

@return		ExpO - Modelo de Dados

@author		Jonatas Martins 
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()

Local oStructAOM := FWFormStruct(1,"AOM",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel	 := Nil

oModel := MPFormModel():New("CRMA580C",/*bPreValidacao*/,/*bPosVldMdl*/,/*bCommitMdl*/,/*bCancel*/)

oModel:AddFields("AOMMASTER",/*cOwner*/,oStructAOM,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)

oModel:GetModel("AOMMASTER"):SetOnlyQuery(.T.)

oModel:SetDescription(STR0001) //"Níveis do Agrupador"

Return oModel

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Monta interface do Níveis do Agrupador no formato de field.

@sample		ViewDef()

@param		Nenhum

@return		ExpO - Interface do Agrupador de Registros

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()

Local cCamposAOM	:= "AOM_FILIAL|AOM_DESCRI|AOM_MSBLQL|"
Local bAvCpoAOM  	:= {|cCampo| AllTrim(cCampo)+"|" $ cCamposAOM}
Local oStruAOL		:= FWFormStruct(2,"AOM",bAvCpoAOM,/*lViewUsado*/)
Local oModel		:= FWLoadModel("CRMA580C")
Local oView			:= Nil
Local aCampos		:= aClone(oStruAOL:GetFields())

oView := FWFormView():New()

oView:SetModel(oModel)

oView:AddField("VIEW_AOM",oStruAOL,"AOMMASTER")

oView:CreateHorizontalBox("SUPERIOR",100)

oView:SetOwnerView("VIEW_AOM","SUPERIOR")

oView:ShowUpdateMsg(.F.)  

Return oView