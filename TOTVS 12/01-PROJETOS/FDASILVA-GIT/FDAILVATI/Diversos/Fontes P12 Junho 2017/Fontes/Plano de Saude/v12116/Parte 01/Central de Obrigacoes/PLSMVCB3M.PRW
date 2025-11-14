#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#include 'PLSMVCB3M.CH'
#include 'COLORS.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCB3M

Manutencao de SIP XML no nucleo de informacoes e obrigacoes

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCB3M()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B3M')
oBrowse:SetDescription(STR0001) //SIP XML 
oBrowse:Activate()

Return( Nil )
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
aAdd( aRotina, { STR0003	, 'VIEWDEF.PLSMVCB3M'	, 0 , 2 , 0 , Nil } ) //Visualizar
//aAdd( aRotina, { STR0004	, 'VIEWDEF.PLSMVCB3M'	, 0 , 3 , 0 , Nil } ) //Incluir
//aAdd( aRotina, { STR0005	, 'VIEWDEF.PLSMVCB3M'	, 0 , 4 , 0 , Nil } ) //Alterar
aAdd( aRotina, { STR0006	, 'VIEWDEF.PLSMVCB3M'	, 0 , 5 , 0 , Nil } ) //Excluir
aAdd( aRotina, { STR0007	, 'VIEWDEF.PLSMVCB3M'	, 0 , 8 , 0 , Nil } ) //Imprimir
aAdd( aRotina, { STR0008	, 'PLSCARB3M'			, 0 , 3 , 0 , Nil } ) //Imp. Eve. X Desp
aAdd( aRotina, { STR0009	, 'PLSVALSIP'			, 0 , 4 , 0 , Nil } ) //Val. Eve. X Desp

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B3M

@return oModel	objeto model criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruB3M := FWFormStruct( 1, 'B3M', , )

oModel := MPFormModel():New( STR0001, /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ ) 
oModel:AddFields( 'B3MMASTER', Nil, oStruB3M )
oModel:GetModel( 'B3MMASTER' ):SetDescription( STR0001 ) 
oModel:SetDescription( STR0001 )

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B3M

@return oView	objeto view criado

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()  
Local oModel   := FWLoadModel( 'PLSMVCB3M' )
Local oStruB3M := FWFormStruct( 2, 'B3M' ) 
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_B3M' , oStruB3M, 'B3MMASTER' )     
oView:CreateHorizontalBox( 'GERAL', 100 )
oView:SetOwnerView( 'VIEW_B3M' , 'GERAL'  )

Return oView