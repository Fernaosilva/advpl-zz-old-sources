#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM2A200.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A200
Cadastro de Tecnico
@author David Araujo de Moraes
@since 18/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM2A200()
Local aRotina    := MenuDef()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("AA1")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0009)//"Cadastro de Técnico"

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author David Moraes
@since 18/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 
Local aRet       := {}

ADD OPTION aRet TITLE STR0001  	ACTION 'AxPesqui'        OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SM2A200' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003   ACTION 'VIEWDEF.SM2A200' OPERATION 3  ACCESS 0 //"Incluir" 
ADD OPTION aRet TITLE STR0004   ACTION 'VIEWDEF.SM2A200' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0005   ACTION 'VIEWDEF.SM2A200' OPERATION 5  ACCESS 0 //"Excluir" 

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
Local oStruAA1 := FWFormStruct( 1, "AA1", /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel
 
// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A200", /*bPreValidacao*/, { |oMdl| M2A200Pos( oMdl ) }, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( "AA1MASTER", /*cOwner*/, oStruAA1, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0008)//Técnico

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "AA1MASTER" ):SetDescription(STR0008)

oModel:SetVldActivate({|| M2A200Pos( oModel ) })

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
Local oModel   := FWLoadModel( "SM2A200" )
// Cria a estrutura a ser usada na View
Local oStruAA1 := FWFormStruct( 2, "AA1" )
Local oView
Local cCampos := {}

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_AA1_CODTEC", oStruAA1, "AA1MASTER" )

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} M2A200Pos
Verifica se pode ser excluído o Cadastro de Técnico
@author David Moraes
@since 09/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A200Pos(oModel)
Local nOperation := oModel:GetOperation()
Local lRet := .T.
                                         
If nOperation == MODEL_OPERATION_DELETE
	lRet := SmCanDel(.T.,{{"AB7",1,.F.,{||AB7->AB7_CODTEC == AA1->AA1_CODTEC}} },AA1->AA1_CODTEC,"AA1")
EndIf

Return lRet