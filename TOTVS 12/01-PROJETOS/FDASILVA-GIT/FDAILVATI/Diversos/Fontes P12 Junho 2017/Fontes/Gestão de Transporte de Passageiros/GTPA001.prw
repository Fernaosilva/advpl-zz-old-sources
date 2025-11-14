#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA001.CH'


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA001()
Cadastro de Localidades
 
@sample	GTPA001()
 
@return	oBrowse	Retorna o Cadastro de Localidades
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Function GTPA001()

Local oBrowse		:= Nil	

Private aRotina 	:= MenuDef()

oBrowse := FWMBrowse():New()

oBrowse:SetAlias('GI1')
oBrowse:SetDescription(STR0001)	//Cadastro de Localidades
oBrowse:Activate()

Return ( oBrowse )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados
 
@sample	ModelDef()
 
@return	oModel  Retorna o Modelo de Dados
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel		:= nil
Local oStruGI1	:= FWFormStruct(1,'GI1')

oModel := MPFormModel():New('GTPA001', /*bPreValidacao*/, {|| VldMod(oModel)}, /*bCommit*/, /*bCancel*/ )

oModel:AddFields('GI1MASTER',/*cOwner*/,oStruGI1)
oModel:SetDescription(STR0001)
oModel:GetModel('GI1MASTER'):SetDescription(STR0002)	//Dados da Localidade
oModel:SetPrimaryKey({"GI1_FILIAL","GI1_COD"})

Return ( oModel )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface
 
@sample	ViewDef()
 
@return	oView  Retorna a View
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oModel		:= ModelDef() 
Local oView		:= FWFormView():New()
Local oStruGI1	:= FWFormStruct(2, 'GI1')

oView:SetModel(oModel)
oView:SetDescription(STR0001) 
oView:AddField('VIEW_GI1' ,oStruGI1,'GI1MASTER')
oView:CreateHorizontalBox('TELA', 100)
oView:SetOwnerView('VIEW_GI1','TELA')

Return ( oView )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
 
@sample	MenuDef()
 
@return	aRotina - Retorna as opções do Menu
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()

Local aRotina	:= {}

ADD OPTION aRotina TITLE STR0003    ACTION 'VIEWDEF.GTPA001' OPERATION 2 ACCESS 0 // Visualizar
ADD OPTION aRotina TITLE STR0004    ACTION 'VIEWDEF.GTPA001' OPERATION 3 ACCESS 0 // Incluir
ADD OPTION aRotina TITLE STR0005    ACTION 'VIEWDEF.GTPA001' OPERATION 4 ACCESS 0 // Alterar
ADD OPTION aRotina TITLE STR0006    ACTION 'VIEWDEF.GTPA001' OPERATION 5 ACCESS 0 // Excluir

Return ( aRotina )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldMod(oModel)
Validação do Modelo de dados. Impede a exclusão da localidade se a 
mesma estiver amarrada a linha. 
@sample	VldMod(oModel)
 
@param		oModel  Modelo de Dados
@return	lRet  Retorna a validação do Modelo
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function VldMod(oModel)

Local cAlias		:= GetNextAlias()
Local nOperation	:= oModel:GetOperation()
Local cCodigo		:= oModel:GetValue('GI1MASTER','GI1_COD')
Local aArea		:= GetArea()
Local lRet			:= .T.

// Valida Alteração
If nOperation == MODEL_OPERATION_UPDATE

	oModel:SetValue('GI1MASTER','GI1_DTALT',DDATABASE)	

// Validação de Inclusão
ElseIf nOperation == MODEL_OPERATION_INSERT
	If oModel:GetValue("GI1MASTER","GI1_UF") <> "EX" .And. Empty(oModel:GetValue("GI1MASTER","GI1_CDMUNI")) 	
		Help( ,, "VLDMOD",, STR0008, 1, 0 ) //"Informe o código de município."
		lRet := .F.
	EndIf
	
// Validação de Exclusão
ElseIf nOperation == MODEL_OPERATION_DELETE

	// Impede a exclusão se a localidade já estiver amarrada a uma linha
	BeginSQL Alias cAlias
		SELECT	GI2_COD
		FROM	%Table:GI2%
		WHERE	GI2_FILIAL  = %xFilial:GI2%  AND
				(GI2_LOCINI = %Exp:cCodigo%  OR
				GI2_LOCFIM = %Exp:cCodigo%) AND
		%NotDel%
		ORDER BY %Order:GI2%
	EndSQL

	If (cAlias)->(!EoF())
		Help( ,, 'Help',, STR0007, 1, 0 )//"Não é possível excluir a localidade pois ela já está vinculada a uma linha"
		lRet := .F.
	EndIf

EndIf

RestArea(aArea)

Return lRet

//-----------------------------------------------------------------------------
Static Function IntegDef(cXML, nTypeTrans, cTypeMessage, cVersionRec )

	Local aRet := {}

	aRet :=  U_GTPI001( cXML, nTypeTrans, cTypeMessage, cVersionRec )

Return aRet