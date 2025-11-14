#INCLUDE "sm2a110.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

/*/{Protheus.doc} SM2A110MVC
Programa de manutenção de Cadastro de armazéns

@author bruno.videira
@since 30/07/2015
@version 1.0
/*/
Function SM2A110MVC()
Local oBrowse
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('SAG')
oBrowse:SetDescription('Cadastro de armazém')
oBrowse:Activate()
Return

/*
ModelDef
*/
Static Function ModelDef()
Local oStruSAG := FWFormStruct( 1, 'SAG')
Local oModel
oModel := MPFormModel():New('SM2A110MVC',/*bPreValid*/ , /*bPosValid*/, /*bCommit*/, /*bCancel*/ )
oModel:AddFields( 'SAGMASTER', /*cOwner*/, oStruSAG)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })
oModel:SetDescription('Armazém')
Return oModel

/*
ViewDef
*/
Static Function ViewDef()
Local oModel   := modeldef()
Local oStruSAG := FWFormStruct( 2, 'SAG' )
Local oView

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_SAG', oStruSAG, 'SAGMASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_SAG', 'TELA' )
oView:SetCloseOnOk({|| .T.})

Return oView
/*
MenuDef
*/
Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM2A110' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM2A110' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM2A110' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM2A110' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.SM2A110' OPERATION 8 ACCESS 0
Return aRotina

/*
Pré Validações
*/
Static Function preactivate(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet     := .T.

If nOpcx == MODEL_OPERATION_DELETE
	If SAG->AG_LOCAL != "01" .Or. SAG->AG_LOCAL != "CQ"
		SmHelp(2, "operationDenied", "Operação não permitida", "Não é permitido excluir os armzéns padrão")
		lRet := .F.
	EndIf

	lRet := lRet .And. SmCanDel(.T.,{	{"SB1",1,.F.,{|| SB1->B1_LOCAL == SAG->AG_LOCAL }},;
										{"SC1",1,.F.,{|| SC1->C1_LOCAL == SAG->AG_LOCAL}},;
										{"SC8",1,.F.,{|| SC8->C8_LOCAL == SAG->AG_LOCAL }},; 
										{"SB2",1,.F.,{|| SB2->B2_LOCAL == SAG->AG_LOCAL }},; 
										{"SB9",1,.F.,{|| SB9->B9_LOCAL == SAG->AG_LOCAL }},;
										{"SD1",1,.F.,{|| SD1->D1_LOCAL == SAG->AG_LOCAL }},; 
									   	{"SD3",1,.F.,{|| SD3->D3_LOCAL == SAG->AG_LOCAL }},;
										{"SC2",1,.F.,{|| SC2->C2_LOCAL == SAG->AG_LOCAL }},; 
										{"SC6",1,.F.,{|| SC6->C6_LOCAL == SAG->AG_LOCAL }},;
										{"SD4",1,.F.,{|| SD4->D4_LOCAL == SAG->AG_LOCAL }},;
										{"SD2",1,.F.,{|| SD2->D2_LOCAL == SAG->AG_LOCAL }} },SAG->AG_LOCAL,"SAG")

ElseIf nOpcx == MODEL_OPERATION_INSERT
	If SmGlobalPar("XZ_ARMAZEM") == "2"
		SmHelp(2, "operationDenied", "Controle de armazém desabilitado neste ambiente", "Habilite o controle de armazém nas configurações")
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
Pós Validações
*/
Static Function posvalid(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet     := .T.

If nOpcx == MODEL_OPERATION_DELETE .And. GetRemoteType() != -1 
	lRet = preactivate(oMdl)
ElseIf nOpcx == MODEL_OPERATION_UPDATE
	//....
ElseIf nOpcx == MODEL_OPERATION_INSERT
EndIf

Return lRet