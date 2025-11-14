#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA011.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA011
Cadastro de Categorias

@sample		GTPA011()

@author 		Enaldo Cardoso
@since 			02/10/2014
@version 		P12
/*/
//------------------------------------------------------------------------------------------

Function GTPA011()

Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GYR')
oBrowse:SetDescription(STR0001)	//'Cadastro de Categorias'
oBrowse:Activate()

Return Nil

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
 
@sample		MenuDef()
 
@return		aRotina - Array de opções do menu
 
@author		Enaldo Cardoso
@since			02/10/2014
@version		P12
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.GTPA011' OPERATION 2 ACCESS 0	//'Visualizar'
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.GTPA011' OPERATION 3 ACCESS 0	//'Incluir'
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.GTPA011' OPERATION 4 ACCESS 0	//'Alterar'
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.GTPA011' OPERATION 5 ACCESS 0	//'Excluir'

Return aRotina

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Modelo de dados.
 
@sample		ModelDef()
 
@return		oModel - Modelo de dados.
 
@author		Enaldo Cardoso
@since			02/10/2014
@version		P12
/*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel	:= Nil
Local oStruGYR	:= FWFormStruct(1,'GYR')

oModel := MPFormModel():New('GTPA011', /*bPreValidacao*/, {|| VldMod(oModel)}, /*bCommit*/, /*bCancel*/ )

oModel:AddFields('GYRMASTER',/*cOwner*/,oStruGYR)
oModel:SetDescription(STR0006)	//'Modelo de Dados da Categorias'
oModel:GetModel('GYRMASTER'):SetDescription(STR0006)	//'Modelo de Dados da Categorias'
oModel:SetPrimaryKey({"GYR_FILIAL","GYR_CODIGO"})

Return oModel


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface.
 
@sample		ViewDef()
 
@return		oView - Retorna a View
 
@author		Enaldo Cardoso
@since			02/10/2014
@version		P12
/*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oModel   := FWLoadModel( 'GTPA011' )
Local oStruGYR := FWFormStruct( 2, 'GYR' )
Local oView
Local cCampos := {}

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_GYR', oStruGYR, 'GYRMASTER' )

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'TELA' , 100 )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_GYR', 'TELA' )

Return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldMod(oModel)
Validação do Modelo de dados. Impede a exclusão da categoria se o 
mesmo estiver vinculado a algum orgão. 
@sample	VldMod(oModel)
 
@param		oModel  Modelo de Dados
@return	lRet  Retorna a validação do Modelo
 
@author	Enaldo Cardoso -  Inovação
@since		05/03/2015
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function VldMod(oModel)

Local cAliasGY9		:= GetNextAlias()
Local nOperation	:= oModel:GetOperation()
Local cCodigo		:= oModel:GetValue('GYRMASTER','GYR_CODIGO')
Local aArea			:= GetArea()
Local lRet			:= .T.

// Validação de Exclusão
If nOperation == MODEL_OPERATION_DELETE

	// Impede a exclusão se a localidade já estiver amarrada a uma linha
	BeginSQL Alias cAliasGY9
		SELECT	GY9_CODIGO
		FROM	%Table:GY9% GY9
		WHERE	GY9_FILIAL  = %xFilial:GYR%	AND
				GY9_CODCAT = %Exp:cCodigo% AND
		GY9.%NotDel%
	EndSQL

	If (cAliasGY9)->(!EoF())
		Help( ,, 'Help',, STR0007, 1, 0 )//'Não é possível excluir a categoria pois ela já está vinculada a um orgão.'
		lRet := .F.
	EndIf

EndIf

Return lRet