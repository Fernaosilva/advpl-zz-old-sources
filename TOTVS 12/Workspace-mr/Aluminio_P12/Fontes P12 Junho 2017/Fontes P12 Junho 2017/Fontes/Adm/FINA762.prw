#INCLUDE 'FINA762.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*{Protheus.doc} FINA762
Cadastro de Unidade Gestora 

@author Marylly Araújo Silva
@since 13/01/2015
@version P12.1.4
*/
//-------------------------------------------------------------------
Function FINA762()
Local oBrowse
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("FVO")
oBrowse:SetDescription(STR0001)//"Unidade Gestora Responsável"
oBrowse:Activate()
Return NIL

//-------------------------------------------------------------------
/*{Protheus.doc} Menu
Cadastro de Unidade Gestora Responsável

@author Marylly Araújo Silva
@since 13/01/2015
@version P12.1.4
*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0002	ACTION 'VIEWDEF.FINA762' OPERATION 2 ACCESS 0 //'Visualizar'
ADD OPTION aRotina TITLE STR0003	ACTION 'VIEWDEF.FINA762' OPERATION 3 ACCESS 0 //'Incluir'
ADD OPTION aRotina TITLE STR0004	ACTION 'VIEWDEF.FINA762' OPERATION 4 ACCESS 0 //'Alterar'
ADD OPTION aRotina TITLE STR0005	ACTION 'VIEWDEF.FINA762' OPERATION 5 ACCESS 0 //'Excluir'
ADD OPTION aRotina TITLE STR0006	ACTION 'VIEWDEF.FINA762' OPERATION 8 ACCESS 0 //'Imprimir'
ADD OPTION aRotina TITLE STR0007	ACTION 'VIEWDEF.FINA762' OPERATION 9 ACCESS 0 //'Copiar'
Return aRotina

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Cadastro de Unidade Gestora Responsável

@author Marylly Araújo Silva]
@since 15/01/2015
@version P12.1.4
*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruFVO	:= FWFormStruct(1,'FVO')
Local oModel	:= Nil

oStruFVO:AddTrigger('FVO_CODORG','FVO_ORGDSC',{ || .T.}/*bPre*/,{ |oModel| Posicione('CPA', 1, xFilial('CPA') + oModel:GetValue("FVO_CODORG"),'CPA_DESORG')})

oModel := MPFormModel():New('FINA762',/*bPreValid*/,/*bPosValid*/,/*bCommit*/,/*bCancel*/)
oModel:AddFields( 'FVOMASTER', /*cOwner*/, oStruFVO )
oModel:SetDescription( STR0001 )//'Unidade Gestora Responsável'
oModel:GetModel( 'FVOMASTER' ):SetDescription( STR0001 )//'Unidade Gestora Responsável'



Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Cadastro de Unidade Gestora Responsável

@author Marylly Araújo Silva
@since 15/01/2015
@version P12.1.4
*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel	:= FWLoadModel( 'FINA762' )
Local oStruFVO	:= FWFormStruct( 2, 'FVO' )
Local oView		:= Nil

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_FVO', oStruFVO, 'FVOMASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_FVO', 'TELA' )
Return oView