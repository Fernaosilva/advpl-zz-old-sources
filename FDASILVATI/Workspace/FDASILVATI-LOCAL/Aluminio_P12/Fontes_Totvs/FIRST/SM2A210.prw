#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM2A210.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A200
Produto X Fornecedor
@author David Araujo de Moraes
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2A210()
Local aRotina    := MenuDef()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SA5")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0009)//"Cadastro Produto X Fornecedor"

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author David Moraes
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 
Local aRet       := {}

ADD OPTION aRet TITLE STR0001	ACTION 'AxPesqui'        OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0002	ACTION 'VIEWDEF.SM2A210' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003	ACTION 'VIEWDEF.SM2A210' OPERATION 3  ACCESS 0 //"Incluir" 
ADD OPTION aRet TITLE STR0004	ACTION 'VIEWDEF.SM2A210' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0005	ACTION 'VIEWDEF.SM2A210' OPERATION 5  ACCESS 0 //"Excluir" 

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author David Moraes
@since 18/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruSA5 := FWFormStruct( 1, "SA5", /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A210", /*bPreValidacao*/, { |oMdl| posvalid( oMdl ) }, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( "SA5MASTER", /*cOwner*/, oStruSA5, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0008)//Produto X Fornecedor

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SA5MASTER" ):SetDescription(STR0008)

Return oModel 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef
@author David Moraes
@since 18/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel    := FWLoadModel( "SM2A210" )
// Cria a estrutura a ser usada na View
Local oStruSA5  := FWFormStruct( 2, "SA5" )
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SA5", oStruSA5, "SA5MASTER" )

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//Validação antes de salvar
Static Function posvalid( oMdl )
Local nOper := oMdl:GetOperation()
Local lRet  := .T.

If nOper == MODEL_OPERATION_INSERT
	If Empty(oMdl:GetValue("SA5MASTER", "A5_PRODUTO"))
		SmHelp(2, "OBRIGAT", STR0010, "")
		lRet := .F.
	EndIf
EndIf

return lRet