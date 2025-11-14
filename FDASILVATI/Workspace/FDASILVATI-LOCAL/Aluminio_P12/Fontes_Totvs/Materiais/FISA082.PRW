#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FISA082.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} FISA082
Cadastro MVC para atender o cadastro de Tipo de Comprovante.

@author Leandro Prado
@since 17/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Function FISA082()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Tipo de Comprovante
oBrw:SetAlias( 'CFG')
oBrw:SetMenuDef( 'FISA082' )

oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 17/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Return FWMVCMenu( "FISA082" )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 17/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruCFG := FWFormStruct( 1, 'CFG' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('FISA082',,,)

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_CFG', /*cOwner*/, oStruCFG)
oModel:GetModel( 'MODEL_CFG' ):SetPrimaryKey( { 'CFG_FILIAL' , 'CFG_CODIGO'} )

Return oModel             
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 17/02/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'FISA082' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruCFG	:= FWFormStruct( 2, 'CFG' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CFG', oStruCFG, 'MODEL_CFG' )

oView:EnableTitleView( 'VIEW_CFG',  STR0001 ) //Tipo de Comprovante

oView:CreateHorizontalBox( 'FIELDSCFG', 100 )

oView:SetOwnerView( 'VIEW_CFG', 'FIELDSCFG' )

Return oView
