#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM2A270.CH"

#DEFINE TAMARQNCM 12000
//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A270MVC
Cadastro de NCM e NBS

@author Thiago Oliveira Santos
@since 27/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2A270MVC()
Local aRotina    := MenuDef()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SYD")
oBrowse:SetaRotina(aRotina)

//Abre o Video de Treinamento da rotina
M2A270Video(.F.)

// Titulo da Browse
oBrowse:SetDescription(STR0008) //"Cadastro de NCM e NBS"

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@author Alessandro Figueiredo
@since 03/08/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

//Cria a estrutura a ser usado no Modelo de Dados
Local oStruSYD := FWFormStruct(1, 'SYD')
Local oModel

//Cria o objeto do modelo de dados
oModel := MPFormModel():New('SM2A270MVC',/*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields('SYDMASTER', /*cOwner*/, oStruSYD)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0007)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SYDMASTER' ):SetDescription(STR0007)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 03/08/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := modeldef()
// Cria a estrutura a ser usada na View
Local oStruSYD := FWFormStruct( 2, 'SYD' )
// Cria Variável
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SYD', oStruSYD, 'SYDMASTER')

//Disponibiliza 100% da tela para formulário
oView:CreateHorizontalBox('TELA', 100)

//Posiciona formulário na tela reservada (Junta linha 86 com 89)
oView:SetOwnerView('VIEW_SYD', 'TELA')

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
@author Alessandro Figueiredo
@since 03/08/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

//menu

ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM2A270MVC'  OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM2A270MVC'  OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM2A270MVC'  OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM2A270MVC'  OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina