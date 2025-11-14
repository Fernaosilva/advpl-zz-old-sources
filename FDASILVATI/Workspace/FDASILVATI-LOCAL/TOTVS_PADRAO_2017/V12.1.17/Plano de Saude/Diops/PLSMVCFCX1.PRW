#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
//#include 'PLSMVCFCX1.CH'
#include 'COLORS.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCFCX1

Manutencao de Código para DIOPS - Fluxo de Caixa

@author rogerc
@since 13/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCFCX1()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B8U')
oBrowse:SetDescription('DIOPS - Fluxo de Caixa') //STR0001  
oBrowse:Activate()

Return( Nil )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Private aRotina	:= {}

aAdd( aRotina, { 'Pesquisar' /*STR0002*/	, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
aAdd( aRotina, { 'Visualizar' /*STR0003*/	, 'VIEWDEF.PLSMVCFCX1'	, 0 , 2 , 0 , Nil } ) //Visualizar
aAdd( aRotina, { 'Incluir' /*STR0004*/	, 'VIEWDEF.PLSMVCFCX1'	, 0 , 3 , 0 , Nil } ) //Incluir
aAdd( aRotina, { 'Alterar' /*STR0005*/	, 'VIEWDEF.PLSMVCFCX1'	, 0 , 4 , 0 , Nil } ) //Alterar
aAdd( aRotina, { 'Excluir' /*STR0006*/	, 'VIEWDEF.PLSMVCFCX1'	, 0 , 5 , 0 , Nil } ) //Excluir
aAdd( aRotina, { 'Imprimir' /*STR0007*/	, 'VIEWDEF.PLSMVCFCX1'	, 0 , 8 , 0 , Nil } ) //Imprimir
//aAdd( aRotina, { STR0008	, 'PLSCARB8U'			, 0 , 3 , 0 , Nil } ) //Imp. Eve. X Desp
//aAdd( aRotina, { STR0009	, 'PLSVALSIP'			, 0 , 4 , 0 , Nil } ) //Val. Eve. X Desp

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8U

@return oView	objeto view criado

/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()  
Local oModel   := FWLoadModel( 'PLSMVCFCX1' )
Local oStruB8U := FWFormStruct( 2, 'B8U' ) 
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_B8U' , oStruB8U, 'B8UMASTER' )     
oView:CreateHorizontalBox( 'GERAL', 100 )
oView:SetOwnerView( 'VIEW_B8U' , 'GERAL'  )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para o conjunto B8U e B3E

@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB8U 		:= FWFormStruct( 1, 'B8U' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSMVCFCX1' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'B8UMASTER', /*cOwner*/ , oStruB8U )

				
// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'DIOPS - Código para Fluxo de Caixa' )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B8UMASTER' ):SetDescription( "Fluxo de Caixa" )

//Seta Chaves primarias
//oModel:SetPrimaryKey({})

// Retorna o Modelo de dados
Return oModel