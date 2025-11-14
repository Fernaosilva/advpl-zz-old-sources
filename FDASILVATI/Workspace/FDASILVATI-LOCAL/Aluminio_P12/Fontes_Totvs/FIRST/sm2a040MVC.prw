#INCLUDE "sm2a040.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"   
#INCLUDE 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A040MVC() - Cadastro de Condicao de Pagamento
@author Alessandro Figueiredo
@since 12/08/2015
/*/
//-------------------------------------------------------------------
Function SM2A040MVC()
Local aRotina := menudef()
Local oBrowse

PRIVATE bRefresh := {|| A040RefMVC() }
PRIVATE cTpCond  := ""

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('SE6') 
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0001) //"Condição de Pagamento


// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()

Return

Function A040RefMVC()
Local aVenc
Local lRet       := .T.

If !Empty(M->E6_COND) .And. !Empty(M->E6_TIPO)
	aVenc	   := Condicao(100,M->E6_CODCND,10,date(),10,,{M->E6_CODCND,M->E6_COND,M->E6_TIPO,M->E6_DDD})
	
	If Len(aVenc)==0
		lRet := .F.
	Else
		aSize(aVenc, 0)
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@author Alessandro Figueiredo
@since 12/08/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

//Cria a estrutura a ser usado no Modelo de Dados
Local oStruSA1 := FWFormStruct(1, 'SE6')
Local oModel

//Cria o objeto do modelo de dados
oModel := MPFormModel():New('SM2A040MVC',/*bPreValidacao*/, /*{ |oMdl| posvalid( oMdl ) }*/, {|x| commit(x)}, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields('SE6MASTER', /*cOwner*/, oStruSA1)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0001)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SE6MASTER' ):SetDescription(STR0001)

// Adiciona rotina de pré validação (pré screen)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 12/08/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel('SM2A040MVC')
// Cria a estrutura a ser usada na View
Local oStruSYD := FWFormStruct( 2, 'SE6' )
// Cria Variável
Local oView

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SE6', oStruSYD, 'SE6MASTER')

//Disponibiliza 100% da tela para formulário
oView:CreateHorizontalBox('TELA', 100)

//Posiciona formulário na tela reservada (Junta linha 86 com 89)
oView:SetOwnerView('VIEW_SE6', 'TELA')

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
@author Alessandro Figueiredo
@since 05/08/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

//menu


ADD OPTION aRotina TITLE 'Pesquisar'  ACTION 'VIEWDEF.SM2A040MVC'  OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM2A040MVC'  OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM2A040MVC'  OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM2A040MVC'  OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM2A040MVC'  OPERATION 5 ACCESS 0 //"Excluir"

Return aRotina

Static Function commit(oMdl)
Local lRet := .T.

If lRet := FWFormCommit(oMdl)

	Sm010Integra("SE6", {SB1->(Recno())}, .T.)
EndIf

Return lRet

Static Function preactivate(oMdl)
Local nOper := oMdl:GetOperation()
Local lRet  := .T.

If nOper == MODEL_OPERATION_DELETE
	If !SmCanDel(.T.,{ {"SC7",1,.F.,{|| SC7->C7_COND == SE6->E6_CODCND }},;
										 {"SF2",1,.F.,{|| SF2->F2_COND == SE6->E6_CODCND }},;
										 {"SC5",1,.F.,{|| SC5->C5_COND == SE6->E6_CODCND }},;
										 {"SF1",1,.F.,{|| SF1->F1_COND == SE6->E6_CODCND }},;
										 {"SA1",1,.F.,{|| SA1->A1_COND == SE6->E6_CODCND }},; 
										 {"SZ1",1,.F.,{|| SZ1->Z1_COND == SE6->E6_CODCND }}},SE6->E6_CODCND,"SE6")
		//
		lRet := .F.
	EndIf
EndIf

Return lRet