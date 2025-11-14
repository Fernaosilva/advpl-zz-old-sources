#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA439.CH'
                          
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA439
Cadastro de Operadoras de Planos de Saúde

@author Daniel Schimidt
@since 04/05/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA439()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Cadastro de Operadoras de Planos de Saúde
oBrw:SetAlias( 'T0W')
oBrw:SetMenuDef( 'TAFA439' )
oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Daniel Schimidt
@since 04/05/2016
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA439" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Daniel Schimidt
@since 04/05/2016
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruT0W := FWFormStruct( 1, 'T0W' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA439' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_T0W', /*cOwner*/, oStruT0W)
oModel:GetModel( 'MODEL_T0W' ):SetPrimaryKey( { 'T0W_FILIAL' , 'T0W_ID' } )

Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Daniel Schimidt
@since 04/05/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA439' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruT0W	:= FWFormStruct( 2, 'T0W' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_T0W', oStruT0W, 'MODEL_T0W' )

oView:EnableTitleView( 'VIEW_T0W',  STR0001 ) //Cadastro de Operadoras de Planos de Saúde

oView:CreateHorizontalBox( 'FIELDST0W', 100 )

oView:SetOwnerView( 'VIEW_T0W', 'FIELDST0W' )

Return oView