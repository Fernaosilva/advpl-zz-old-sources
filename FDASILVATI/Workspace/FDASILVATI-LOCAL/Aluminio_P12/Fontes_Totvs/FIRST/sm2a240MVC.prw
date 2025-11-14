#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "sm2a240.ch"
#INCLUDE "SDIC.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A240()
Programa de manutecao de Cadastro de Fornecedores.
@author Alessandro Figueiredo
@since 05/08/2015
/*/
//-------------------------------------------------------------------

Function SM2A240MVC()
Local aRotina := menudef()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('SA1') 

oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0006) //"Cadastro de Fornecedores

oBrowse:SetFilterDefault("A1_FORNEC == 'S'")

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 05/08/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := modeldef()
// Cria a estrutura a ser usada na View
Local oStruSYD := FWFormStruct( 2, 'SA1' )
// Cria Variável
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SA1', oStruSYD, 'SA1MASTER')

//Disponibiliza 100% da tela para formulário
oView:CreateHorizontalBox('TELA', 100)

//Posiciona formulário na tela reservada (Junta linha 86 com 89)
oView:SetOwnerView('VIEW_SA1', 'TELA')

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})


Return oView
//-------------------------------------------------------------------
////-------------------------------------------------------------------
///*/{Protheus.doc} MenuDef()
//MenuDef
//@author Rafael Machado
//@since 12/12/2013
///*/
////-------------------------------------------------------------------
//
//Static Function MenuDef()
//Local aRotina :={}
//
//aAdd( aRotina, { STR0001   , "AxPesqui",  0, 1, 0, NIL } ) //"Pesquisar"
//aAdd( aRotina, { STR0002   , "M1A010AxP", 0, 2, 0, NIL } ) //"Visualizar"
//aAdd( aRotina, { STR0003   , "M1A010AxP", 0, 3, 0, NIL } ) //"Incluir"
//aAdd( aRotina, { STR0004   , "M1A010AxP", 0, 4, 0, NIL } ) //"Alterar"
//aAdd( aRotina, { STR0005   , "M1A010Exc", 0, 5, 0, NIL } ) //"Excluir"
//
//
//Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
@author Alessandro Figueiredo
@since 05/08/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

//menu


ADD OPTION aRotina TITLE STR0001 ACTION 'VIEWDEF.SM2A240MVC'  OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.SM2A240MVC'  OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.SM2A240MVC'  OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.SM2A240MVC'  OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.SM2A240MVC'  OPERATION 5 ACCESS 0 //"Excluir"


Return aRotina

