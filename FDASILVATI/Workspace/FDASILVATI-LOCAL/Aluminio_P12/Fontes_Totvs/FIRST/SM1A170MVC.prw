#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM1A170.CH"

//==============================================================================
/*/{Protheus.doc} SM1A170MVC
Cadastro de Regiões

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Function SM1A170MVC()

Local oBrowse := Nil

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("SA9")
oBrowse:SetDescription(STR0004) //"Cadastro de Regioes"
oBrowse:Activate()

Return Nil

//==============================================================================
/*/{Protheus.doc} MenuDef
Monta estrutura de funções do Browse

@return		aRotina, array, Array de Rotinas

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.SM1A170MVC" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.SM1A170MVC" OPERATION 3 ACCESS 0 //"Incluir" 
ADD OPTION aRotina TITLE STR0008 ACTION "VIEWDEF.SM1A170MVC" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0009 ACTION "VIEWDEF.SM1A170MVC" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0010 ACTION "VIEWDEF.SM1A170MVC" OPERATION 8 ACCESS 0 //"Imprimir" 

Return ( aRotina )

//==============================================================================
/*/{Protheus.doc} ModelDef
Modelo de dados do cadastro de regiões

@return		oModel, objeto, Estrutura do modelo de Dados	

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ModelDef()

Local oStructSA9:= FWFormStruct(1,"SA9",/*bAvalCampo*/,/*lViewUsado*/)
Local bActivate	:= { |oModel| M1A170Act( oModel ) }
Local oModel	:= Nil

oModel := MPFormModel():New("SM1A170MVC",/*bPreValid*/,/*bPosValid*/,/*bCommitMdl*/,/*bCancel*/)
oModel:AddFields("SA9MASTER",/*cOwner*/,oStructSA9,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)
oModel:SetVldActivate( bActivate )

oModel:SetDescription(STR0001)//"Regiões"

Return ( oModel )

//==============================================================================
/*/{Protheus.doc} ViewDef
Monta interface do cadastro de regiões

@return		oView, objeto, Estrtura da interface 

@author		Jonatas Martins
@since		04/12/2015
@version	12
/*/
//==============================================================================
Static Function ViewDef()

Local oStructSA9	:= FWFormStruct(2,"SA9",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel("SM1A170MVC")
Local oView	 		:= Nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_SA9",oStructSA9,"SA9MASTER")

oView:CreateHorizontalBox("PAINEL",100)
oView:SetOwnerView("VIEW_SA9","PAINEL") 

oView:SetCloseOnOk( {|| .T.} )

Return ( oView )

//==============================================================================
/*/{Protheus.doc} M1A170Act
Bloco de ativação do modelo de dados

@param		oModel	, objeto , Estrtura do modelo de dados 
@return		lRetVld	, logico , Verdadeiro/Falso 

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M1A170Act( oModel )

Local aArea			:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local lActive		:= .T.

//-----------------------------
// Validação de exclusão
//-----------------------------
If nOperation == MODEL_OPERATION_DELETE
	lActive := SmCanDel(.T.,{ {"SA1",1,.F.,{|| SA1->A1_REGIAO == SA9->A9_CODIGO }} },SA9->A9_CODIGO,"SA9")
EndIf

RestArea( aArea )

Return ( lActive )

//==============================================================================