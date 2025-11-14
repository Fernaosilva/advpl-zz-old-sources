#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' //Necessita desse include quando usar MVC.
#include "PLSA444.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA449
Rotina de manutenção de itens da terminologia

@author Francisco Edcarlo
@since 03/2017
@version P12
/*/
//-------------------------------------------------------------------
Function PLSA449(cCodTab)
	Local oBrwBTQ
	Local aArea   := GetArea()


// Instanciamento da Classe de Browse
	oBrwBTQ := FWMBrowse():New()
	oBrwBTQ:SetFilterDefault("BTQ_FILIAL = '"+xFilial("BTQ")+"' .AND. BTQ_CODTAB = '"+CCODTAB+"'" )
// Definição da tabela do Browse
	oBrwBTQ:SetAlias('BTQ')
	
	oBrwBTQ:SetMenuDef('PLSA449')

// Titulo da Browse
	oBrwBTQ:SetDescription(STR0046) //"ITENS DA TERMINOLOGIA"

// Ativação da Classe
	oBrwBTQ:Activate()

	RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA449
Definição de Menu da aplicação

@author Francisco Edcarlo
@since 03/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	ADD OPTION aRotina Title STR0002	Action 'VIEWDEF.PLSA449' OPERATION 2 ACCESS 0 //'Visualizar'
	ADD OPTION aRotina Title STR0003 		Action 'VIEWDEF.PLSA449' OPERATION 3 ACCESS 0 //'Incluir'
	ADD OPTION aRotina Title STR0004 		Action 'VIEWDEF.PLSA449' OPERATION 4 ACCESS 0 //'Alterar'
	ADD OPTION aRotina Title STR0007 		Action 'VIEWDEF.PLSA449' OPERATION 5 ACCESS 0 //'Excluir'
Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA449
Define o modelo de dados da aplicação

@author Francisco Edcarlo
@since 03/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria as estruturas a serem usadas no Modelo de Dados
	Local oStruBTQ := FWFormStruct( 1, 'BTQ' )
	Local aAux := {}

	Local oModel		:= Nil // Modelo de dados construído
	
	oStruBTQ:SetProperty( 'BTQ_CODTAB', MODEL_FIELD_INIT, { || BTP->BTP_CODTAB } )

// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New( 'PLSA449', /*bPreValidacao*/,  , /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo um componente de formulário
	oModel:AddFields( 'BTQMASTER', /*cOwner*/, oStruBTQ )


// Adiciona a descrição do Modelo de Dados
	oModel:SetDescription( STR0046 ) //"Itens da Terminologia"

// Adiciona a descrição dos Componentes do Modelo de Dados
	oModel:GetModel( 'BTQMASTER' ):SetDescription( STR0011 ) //'Cabeçalho do Termo'

// Retorna o Modelo de dados
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA449
Define o modelo de dados da aplicação

@author Francisco Edcarlo
@since 03/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
	Local oModel := FWLoadModel( 'PLSA449' )

// Cria as estruturas a serem usadas na View
	Local oStruBTQ := FWFormStruct( 2, 'BTQ' )

// Interface de visualização construída
	Local oView

	Local aArea      := GetArea()

// Cria o objeto de View
	oView := FWFormView():New()

// Define qual Modelo de dados será utilizado
	oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
	oView:AddField( 'VIEW_BTQ', oStruBTQ, 'BTQMASTER' )

	RestArea( aArea )

// Retorna o objeto de View criado
Return oView
 
 