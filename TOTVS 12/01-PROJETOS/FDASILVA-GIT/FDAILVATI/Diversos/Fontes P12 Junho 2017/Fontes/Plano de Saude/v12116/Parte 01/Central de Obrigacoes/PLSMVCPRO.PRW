#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#include 'PLSMVCPRO.CH'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCPRO

Manutencao de Produtos no nucleo de informacoes e obrigacoes

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCPRO()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B3J')
oBrowse:SetDescription(STR0001) //Produtos 
oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Private aRotina	:= {}

aAdd( aRotina, { STR0002	, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
aAdd( aRotina, { STR0003	, 'VIEWDEF.PLSMVCPRO'	, 0 , 2 , 0 , NIL } ) //Visualizar
aAdd( aRotina, { STR0006	, 'VIEWDEF.PLSMVCPRO'	, 0 , 5 , 0 , NIL } ) //Excluir 
aAdd( aRotina, { STR0007	, 'VIEWDEF.PLSMVCPRO'	, 0 , 8 , 0 , NIL } ) //Imprimir
aAdd( aRotina, { STR0008	, 'PLSCARPRO'			, 0 , 3 , 0 , NIL } ) //Imp. Produtos / Planos
aAdd( aRotina, { STR0009	, 'PLSVALSIP'			, 0 , 4 , 0 , NIL } ) //Val. Produtos / Planos
aAdd( aRotina, { "Cad. Segmentação"	, 'PLSMVCSEG'			, 0 , 2 , 0 , NIL } ) //Val. Produtos / Planos
aAdd( aRotina, { "Cad. Abrangência"	, 'PLSMVCABR'			, 0 , 2 , 0 , NIL } ) //Val. Produtos / Planos

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruB3J := FWFormStruct( 1, 'B3J', , )

oModel := MPFormModel():New( STR0001, /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ ) 
oModel:AddFields( 'B3JMASTER', NIL, oStruB3J )
oModel:GetModel( 'B3JMASTER' ):SetDescription( STR0001 ) 
oModel:SetDescription( STR0001 )

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B3J

@return oView	objeto view criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()  
Local oModel   := FWLoadModel( 'PLSMVCPRO' )
Local oStruB3J := FWFormStruct( 2, 'B3J' ) 
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_B3J' , oStruB3J, 'B3JMASTER' )     
oView:CreateHorizontalBox( 'GERAL', 100 )
oView:SetOwnerView( 'VIEW_B3J' , 'GERAL'  )

Return oView