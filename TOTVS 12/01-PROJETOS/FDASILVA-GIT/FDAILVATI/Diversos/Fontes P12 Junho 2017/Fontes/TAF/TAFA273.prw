#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA273.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA273
Cadastro MVC de Motivo de Desligamento do Diretor Sem Vínculo

@author Leandro Prado
@since 19/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA273()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Motivo de Desligamento do Diretor Sem Vínculo
oBrw:SetAlias( 'CML')
oBrw:SetMenuDef( 'TAFA273' )
oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 19/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA273" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 19/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruCML := FWFormStruct( 1, 'CML' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA273' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_CML', /*cOwner*/, oStruCML)
oModel:GetModel( 'MODEL_CML' ):SetPrimaryKey( { 'CML_FILIAL' , 'CML_ID' } )


Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 19/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA273' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruCML		:= FWFormStruct( 2, 'CML' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_CML', oStruCML, 'MODEL_CML' )

oView:EnableTitleView( 'VIEW_CML',  STR0001 ) //Motivo de Desligamento do Diretor Sem Vínculo

oView:CreateHorizontalBox( 'FIELDSCML', 100 )

oView:SetOwnerView( 'VIEW_CML', 'FIELDSCML' )

Return oView