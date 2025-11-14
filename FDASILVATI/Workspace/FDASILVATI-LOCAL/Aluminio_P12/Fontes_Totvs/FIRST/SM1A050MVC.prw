#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "SM1A050.CH"

//==============================================================================
/*/{Protheus.doc} SM1A050MVC
Cadastro de Moedas

@author		Jonatas Martins
@since		02/12/2015
@version	11.8
/*/
//==============================================================================
Function SM1A050MVC()

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("SM2")
oBrowse:SetDescription(STR0003) //"Cadastro de Moedas"

oBrowse:Activate()

Return ( oModel )

//==============================================================================
/*/{Protheus.doc} MenuDef
Monta estrutura de funções do Browse

@return		aRotina, array, Array de Rotinas

@author		Jonatas Martins
@since		02/12/2015
@version	11.8
/*/
//==============================================================================
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE "Visualizar"	ACTION "VIEWDEF.SM1A050MVC" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE "Incluir"		ACTION "VIEWDEF.SM1A050MVC" OPERATION 3 ACCESS 0 //"Incluir" 
ADD OPTION aRotina TITLE "Alterar"		ACTION "VIEWDEF.SM1A050MVC" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE "Excluir"		ACTION "VIEWDEF.SM1A050MVC" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE "Imprimir"		ACTION "VIEWDEF.SM1A050MVC" OPERATION 8 ACCESS 0 //"Imprimir"	 

Return ( aRotina )

//==============================================================================
/*/{Protheus.doc} ModelDef
Cadastro de Moedas

@return		oModel, objeto, Estrutura do modelo de Dados	

@author		Jonatas Martins
@since		02/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ModelDef()

Local oStructSM2	:= FWFormStruct(1,"SM2",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel		:= Nil

oModel := MPFormModel():New("SM1A050MVC",/*bPreValid*/,/*bPosValid*/,/*bCommitMdl*/,/*bCancel*/)
oModel:AddFields("SM2MASTER",/*cOwner*/,oStructSM2,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)

oModel:SetDescription(STR0001) //"Moedas"

Return ( oModel )

//==============================================================================
/*/{Protheus.doc} ViewDef
Monta interface do Cadastro de Moedas

@return		oView, objeto, Estrtura da interface 

@author		Jonatas Martins
@since		11/03/2015
@version	11.8
/*/
//==============================================================================
Static Function ViewDef()

Local oStructSM2	:= FWFormStruct(2,"SM2",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel("SM1A050MVC")
Local oView	 		:= Nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_SM2",oStructSM2,"SM2MASTER")

oView:CreateHorizontalBox("PAINEL",100)
oView:SetOwnerView("VIEW_SM2","PAINEL") 

oView:SetCloseOnOk( {|| .T.} )

Return ( oView )

//==============================================================================