#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA005.CH'


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA005()
Cadastro de Emissor
 
@sample	GTPA005()
 
@return	oBrowse  Retorna o Cadastro de Emissor
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Function GTPA005()

Local oBrowse 	:= Nil

Private aRotina 	:= MenuDef()

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("GI5")
oBrowse:SetDescription(STR0001) // Cadastro de Emissor
oBrowse:Activate()

Return ( oBrowse )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados
 
@sample	ModelDef()
 
@return	oModel  Retorna o Modelo de Dados
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel   
Local oStruGI5 := FWFormStruct(1,'GI5')
	
oModel := MPFormModel():New('GTPA005',,{|| VldMod(oModel) })

oModel:AddFields('GI5MASTER',/*cOwner*/,oStruGI5)
oModel:SetDescription(STR0001)
oModel:GetModel('GI5MASTER'):SetDescription(STR0002)	// #Dados do Emissor
oModel:SetPrimaryKey({"GI5_FILIAL","GI5_CODIGO"})

Return ( oModel )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da Interface
 
@sample	ViewDef()
 
@return	oView - Objeto da Interface
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()
	
Local oModel   := ModelDef()
Local oView    := FWFormView():New()
Local oStruGI5 := FWFormStruct(2,'GI5')
	
oView:SetModel(oModel)
oView:SetDescription(STR0001)
oView:AddField('VIEW_GI5',oStruGI5,'GI5MASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_GI5','TELA')

Return ( oView )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
 
@sample	MenuDef()
 
@return	aRotina - Array com opções do Menu
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.GTPA005' OPERATION 2 ACCESS 0 // #Visualizar
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.GTPA005' OPERATION 3 ACCESS 0 // #Incluir
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.GTPA005' OPERATION 4 ACCESS 0 // #Alterar
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.GTPA005' OPERATION 5 ACCESS 0 // #Excluir

Return ( aRotina )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldMod(oModel)
Validação de Modelo de Dados.  Valida as informações inseridas 
no cadastro.
 
@sample	VldMod(oModel)
 
@param		oModel  Modelo de Dados
 
@return	lRet  Retorna a validação do Modelo
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version 	P12
/*/
//------------------------------------------------------------------------------------------
Static Function VldMod(oModel)

Local aArea		:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local cCodigo		:= oModel:GetValue('GI5MASTER','GI5_CODIGO')
Local lRet 		:= .T.


If nOperation == MODEL_OPERATION_DELETE
	// Verifica se o Terceiro já tem bilhetes lançados em seu nome na GIH
	DbSelectArea("GIH") 
	GIH->(DbSetOrder(2)) // GIH_FILIAL+GIH_CODTER
	If (Dbseek(xFilial("GIH")+cCodigo))
		Help( ,, 'Help',"GTPA005",STR0009 , 1, 0 )	// "Emissor não pode ser excluído porque já tem bilhetes em seu poder!!!"
		lRet := .F.
	Endif
Endif

RestArea(aArea)

Return ( lRet )