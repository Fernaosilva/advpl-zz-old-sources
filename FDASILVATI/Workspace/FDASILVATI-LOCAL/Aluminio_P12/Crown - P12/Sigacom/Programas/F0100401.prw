#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE 'FWMVCDEF.CH' 

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100401
// Param         : 
// Return        : 
// Ponto Entrada : 
// Menu          : Miscelanea / Totvs Colaboração
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 21/05/15 | eduardo.hubsch    | Consulta de LOG de inconsistencias da       | 365934
//          | TOTVS             | rotina customizada                          | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
user function F0100401()
	Local oBrowse
	Private aRotina	  := MenuDef()
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias('ZA1')
	oBrowse:SetDescription('Consulta de LOG')
	oBrowse:AddLegend( "ZA1_SIT=='1'", "YELLOW", "TOTVS Colaboração"  )
	oBrowse:AddLegend( "ZA1_SIT=='2'", "GREEN", "Pendente Portaria"  )
	oBrowse:AddLegend( "ZA1_SIT=='3'", "BLUE", "Pendente Almoxarifado"  )
	oBrowse:AddLegend( "ZA1_SIT=='4'", "WHITE", "Pendente Recebimento Fiscal"  )
	oBrowse:AddLegend( "ZA1_SIT=='5'", "BLACK", "Rejeitado Almoxarifado"  )
	oBrowse:AddLegend( "ZA1_SIT=='6'", "RED", "Nota fiscal Gerada"  )

	oBrowse:Activate()	
	
return



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : MenuDef
// Param         : 
// Return        : aRotina
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 21/05/15 | eduardo.hubsch    | Definição do menu                           | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.F0100401' OPERATION 2 ACCESS 0

Return aRotina



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ModelDef
// Param         : 
// Return        : oModel
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 21/05/15 | eduardo.hubsch    | Definições do modelo de dados               | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ModelDef()
	Local oStruZA1 := FWFormStruct( 1, 'ZA1')
	Local oModel

	oModel := MPFormModel():New('M0100401' )
	oModel:AddFields( 'ZA1MASTER', , oStruZA1, )
	oModel:SetDescription( 'Consulta de LOG' )
	oModel:GetModel( 'ZA1MASTER' ):SetDescription( 'Consulta de LOG' )
	oModel:SetPrimaryKey( {"ZA1_FILIAL","ZA1_CHAVE"} )

Return oModel



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ViewDef
// Param         : 
// Return        : oView
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 21/05/15 | eduardo.hubsch    | Definições da View                          | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'F0100401' )
	Local oStruZA1 := FWFormStruct( 2, 'ZA1' )
	Local oView 	:= nil 

	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField( 'VIEW_ZA1', oStruZA1, 'ZA1MASTER' )
	oView:CreateHorizontalBox( 'TELA' , 100 )
	oView:SetOwnerView( 'VIEW_ZA1', 'TELA' )

Return oView