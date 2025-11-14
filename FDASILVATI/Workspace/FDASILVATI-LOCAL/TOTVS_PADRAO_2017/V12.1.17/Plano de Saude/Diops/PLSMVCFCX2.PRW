#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#Include 'TOPCONN.CH'
#IFDEF lLinux
	#define CRLF Chr(13) + Chr(10)
#ELSE
	#define CRLF Chr(10)
#ENDIF

#DEFINE STR0001 "DIOPS - Códigos para Fluxo de Caixa"
#DEFINE STR0002 "DIOPS -Fluxo de Caixa x Natureza Financeira"

/*/{Protheus.doc} PLSMVCFCX2

Manutencao de Código x Natureza Financeira para DIOPS - Fluxo de Caixa

@author rogerc
@since 13/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCFCX2()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B8U')
oBrowse:SetDescription('DIOPS - Fluxo de Caixa') //STR0001  
oBrowse:Activate()

Return( Nil )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@return aRotina	Lista de opcoes do menu

@author rogerc
@since 14/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { 'Pesquisar' /*STR0002*/	, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
aAdd( aRotina, { 'Visualizar' /*STR0003*/	, 'VIEWDEF.PLSMVCFCX2'	, 0 , 2 , 0 , Nil } ) //Visualizar
aAdd( aRotina, { 'Incluir' /*STR0004*/	, 'VIEWDEF.PLSMVCFCX2'	, 0 , 3 , 0 , Nil } ) //Incluir
aAdd( aRotina, { 'Alterar' /*STR0005*/	, 'VIEWDEF.PLSMVCFCX2'	, 0 , 4 , 0 , Nil } ) //Alterar
aAdd( aRotina, { 'Excluir' /*STR0006*/	, 'VIEWDEF.PLSMVCFCX2'	, 0 , 5 , 0 , Nil } ) //Excluir
aAdd( aRotina, { 'eXportar' /*STR0008*/	, 'PLSDFLCXTR'			, 0 , 3 , 0 , NIL } ) //Exporta para .CSV
aAdd( aRotina, { 'Imprimir' /*STR0009*/	, 'VIEWDEF.PLSMVCFCX2'	, 0 , 8 , 0 , Nil } ) //Imprimir
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para o conjunto B8U e B8V

@return oModel	objeto model criado

/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB8U 		:= FWFormStruct( 1, 'B8U' )
Local oStruB8V 		:= FWFormStruct( 1, 'B8V' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSMVCFCX2' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'B8UMASTER', /*cOwner*/ , oStruB8U )
// Adiciona ao modelo componente de grid
oModel:AddGrid( 'B8VDETAIL', 'B8UMASTER', oStruB8V )

// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B8VDETAIL',  { 	{ 'B8V_FILIAL', 'xFilial( "B8V" )' },;
										{ 'B8V_CODIGO' , 'B8U_CODIGO' };
										}, B8V->( IndexKey( 1 ) ) )
					
// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( STR0001 )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B8UMASTER' ):SetDescription( STR0001 )
oModel:GetModel( 'B8VDETAIL' ):SetDescription( STR0002 )

//Seta Chaves primarias
oModel:SetPrimaryKey({})

// Retorna o Modelo de dados
Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para o conjunto B8U e B8V

@return oView	objeto view criado

/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'PLSMVCFCX2' )
// Cria as estruturas a serem usadas na View
Local oStruB8U 			:= FWFormStruct( 2, 'B8U' )
Local oStruB8V 			:= FWFormStruct( 2, 'B8V' )

// Interface de visualização construída
Local oView

oView := FWFormView():New()

// Define qual Modelo de dados será utilizado
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddField( 'VIEW_B8U', oStruB8U, 'B8UMASTER' )

//Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_B8V', oStruB8V, 'B8VDETAIL' )

//oStruB8V:RemoveField('B8V_CODOPE')

// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 50 )
oView:CreateHorizontalBox( 'INFERIOR', 50 )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B8U', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_B8V', 'INFERIOR' )

//Insiro descrições nas views
oView:EnableTitleView( 'VIEW_B8U', STR0001 )
oView:EnableTitleView( 'VIEW_B8V', STR0002 )

//Adiciona campo incremental
oView:AddIncrementField( 'VIEW_B8V', 'B8V_CODIGO' )

// Retorna o objeto de View criado
Return oView


Function PLFCXCODNAT()
Local lRet := .F.

lRet := ( ExistChav('B8V',FwFldGet('B8V_CODOPE')+FwFldGet('B8V_CODIGO')+FwFldGet('B8V_CODNAT',1)) .and. ExistCpo('SED',FwFldGet('B8V_CODNAT'),1) ) 

Return(lRet)
