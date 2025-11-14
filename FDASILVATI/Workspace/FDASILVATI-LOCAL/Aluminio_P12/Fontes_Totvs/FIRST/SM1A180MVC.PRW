#INCLUDE "SM1A180.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

/*/{Protheus.doc} SM1A270
Programa de manutenção de cadastro de ramo de atividade
@author Mateus Boiani Barbosa
@since 17/12/2015
/*/

Function SM1A180MVC()
Local oBrowse := Nil
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('ST3')
oBrowse:SetDescription('Cadastro de ramo de atividade')
oBrowse:Activate()

Return Nil

Static Function ModelDef()
Local oStructST3	:= FWFormStruct(1,"ST3",/*bAvalCampo*/,/*lViewUsado*/)
Local bPreActive	:= { |oModel| M1A180PreAct( oModel ) }
Local oModel := Nil
oModel := MPFormModel():New("SM1A180MVC")
oModel:AddFields("ST3MASTER",,oStructST3)
oModel:SetVldActivate(bPreActive)
oModel:SetDescription("Ramo de atividade")
Return oModel 



Static Function M1A180PreAct( oModel )

Local lRetVld		:= .T.
Local nOperation	:= oModel:GetOperation()
	
If nOperation == MODEL_OPERATION_DELETE	
	//------------------------
	// Validação de exclusão 
	//------------------------
	lRetVld :=	M1A180Exlc()
EndIf	

Return ( lRetVld )


Function ViewDef()
Local oModel := FWLoadModel("SM1A180MVC")
Local oStructST3	:= FWFormStruct(2,"SED",,)
Local oView := nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_SED",oStructST3,"SEDMASTER")

oView:CreateHorizontalBox("PAINEL",100)
oView:SetOwnerView("VIEW_ST3","PAINEL")

oView:SetCloseOnOk( {|| .T.} )

Return oView

Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM1A180MVC' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM1A180MVC' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM1A180MVC' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM1A180MVC' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.SM1A180MVC' OPERATION 8 ACCESS 0

Return aRotina

Static Function M1A180Exlc()

Local lRet := SmCanDel(.T.,{{"SA1",1,.F.,{|| ST3->T3_CODIGO == SA1->A1_RAMOATV }}},ST3->T3_CODIGO,"ST3")

Return lRet