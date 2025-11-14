#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCMUN

Manutencao de Municipios IBGE

@author timoteo.bega
@since 13/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCMUN()
	Local oBrowse	:= Nil

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8W')
	oBrowse:SetDescription("DIOPS - Municipios IBGE")
	oBrowse:SetMenuDef( 'PLSMVCMUN' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author timoteo.bega
@since 13/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'					, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCMUN'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCMUN'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCMUN'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCMUN'	, 0 , 5 , 0 , NIL } ) //Excluir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8W

@return oModel	objeto model criado

@author timoteo.bega
@since 13/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8W 	:= FWFormStruct( 1, 'B8W', , )
	Local oModel		:= Nil
	Local bEnvCad		:= { || DIOPSEnvCad() }
	
	oModel := MPFormModel():New( "DIOPS - Municipios IBGE", /*bPreValidacao*/, bEnvCad/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8WMASTER', , oStruB8W )
	oModel:GetModel( 'B8WMASTER' ):SetDescription( "DIOPS - Municipios IBGE" )

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8W

@return oView	objeto view criado

@author timoteo.bega
@since 13/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCMUN' )
	Local oStruB8W := FWFormStruct( 2, 'B8W' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8W' , oStruB8W , 'B8WMASTER' )
	oView:CreateHorizontalBox( 'SUPERIOR', 100 )
	oView:EnableTitleView( 'VIEW_B8W', 'DIOPS - Municipios IBGE' )

Return oView