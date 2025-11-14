#INCLUDE "sm2a020.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
/*/
Autor Bruno
Programa de manutenção de cadastro de grupos de produtos
*/
Function SM2A020MVC()
Local oBrowse
oBrowse=FWMBrowse():New()
oBrowse:setAlias('SBM')
oBrowse:setDescription('Cadastro de Grupo de Produtos')
oBrowse:Activate()
Return

Static Function ModelDef()
Local oStruSBM := FWFormStruct( 1, 'SBM')
Local oModel
oModel := MPFormModel():New('SM2A020MVC',/*bPreValid*/ , /*bPosValid*/, {|x| commit(x)}, /*bCancel*/ )
oModel:AddFields( 'SBMMASTER', /*cOwner*/, oStruSBM)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })
oModel:SetDescription('Grupo de produtos')
Return oModel

Static Function ViewDef()
Local oModel   := FWLoadModel( "SM2A020" )
Local oStruSBM := FWFormStruct( 2, 'SBM' )
Local oView
oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_SBM', oStruSBM, 'SBMMASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_SBM', 'TELA' )
oView:SetCloseOnOk({|| .T.})
Return oView

Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM2A020' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM2A020' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM2A020' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM2A020' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.SM2A020' OPERATION 8 ACCESS 0
Return aRotina


/*
Validações
*/
Static Function preactivate(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet     := .T.
If nOpcx == MODEL_OPERATION_DELETE
lRet = SmCanDel(.T.,{		{"SB1",1,.F.,{|| SB1->B1_CODGRP == SBM->BM_CODGRP }} },SBM->BM_CODGRP,"SBM")
EndIf
Return lRet

Return

Static Function commit(oMdl)
Local lRet      := .T.

If lRet := FWFormCommit( oMdl ) // Salva o Model
	Sm010Integra("SBM", {SA1->(Recno())}, .T.)
Endif

Return lRet