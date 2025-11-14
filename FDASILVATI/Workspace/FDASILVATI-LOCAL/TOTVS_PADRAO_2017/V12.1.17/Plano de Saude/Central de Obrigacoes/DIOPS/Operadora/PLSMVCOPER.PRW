#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCOPER

Manutencao de Operadora de Planos de Saúde

@author Roger C
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCOPER()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B2R')
	oBrowse:SetDescription("Cadastro de Operadoras de Planos de Saúde") 
	oBrowse:AddLegend( "B2R_SUSEP > ' '", "GREEN",	"Valido   - possue Número de Registro ANS" )
	oBrowse:AddLegend( "B2R_SUSEP = ' '", "RED",	"Invalido - Não possue Número de Registro ANS" )
	oBrowse:SetMenuDef( 'PLSMVCOPER' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"	, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"	, 'VIEWDEF.PLSMVCOPER'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"		, 'VIEWDEF.PLSMVCOPER'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"		, 'VIEWDEF.PLSMVCOPER'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"		, 'VIEWDEF.PLSMVCOPER'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir"		, 'PLSRDOPER(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir
		
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B2R

@return oModel	objeto model criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB2R 	:= FWFormStruct( 1, 'B2R', , )
	Local oModel		:= Nil
	
	oModel	:= MPFormModel():New( "DIOPS - Operadora de Planos de Saúde", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
	oModel:AddFields( 'B2RMASTER', , oStruB2R )
	oModel:GetModel( 'B2RMASTER' ):SetDescription( "DIOPS - Operadora de Planos de Saúde" )

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B2R

@return oView	objeto view criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCOPER' )
	Local oStruB2R := FWFormStruct( 2, 'B2R' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B2R' , oStruB2R , 'B2RMASTER' )
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B2R', 'SUPERIOR' )
	oView:EnableTitleView( 'VIEW_B2R', 'DIOPS - Operadora de Planos de Saúde' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegOpe

Retorna array de regras para validar o quadro Operadora de Planos de Saúde

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegOpe()

	local aRegras := {}                      
	local aRegrasAll := {}
	local aRegrasBl := {}
	
	aRegras := { getTabOpe(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabOpe

Retorna tabela do quadro Operadora de Planos de Saúde

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabOpe()
return "B2R"

