#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA007.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA007
Tipos de Documentos.

@sample		GTPA007()

@author 		Enaldo Cardoso
@since 			02/10/2014
@version 		P12
/*/
//------------------------------------------------------------------------------------------

Function GTPA007()

Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GYA')
oBrowse:SetDescription(STR0001)	//'Tipos de Documentos'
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

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.GTPA007' OPERATION 2 ACCESS 0	//'Visualizar'
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.GTPA007' OPERATION 3 ACCESS 0	//'Incluir'
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.GTPA007' OPERATION 4 ACCESS 0	//'Alterar'
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.GTPA007' OPERATION 5 ACCESS 0	//'Excluir'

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
Local oStruGYA	:= FWFormStruct(1,'GYA')
	
oModel := MPFormModel():New('GTPA007',,)

oModel:AddFields('GYAMASTER',/*cOwner*/,oStruGYA)
oModel:SetDescription(STR0001)	//' Tipos de Documento'
oModel:GetModel('GYAMASTER'):SetDescription(STR0001)	//' Tipos de Documento'
oModel:SetPrimaryKey({"GYA_FILIAL","GYA_CODIGO"})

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

Local oModel		:= ModelDef() 
Local oView		:= FWFormView():New()
Local oStruGYA	:= FWFormStruct(2, 'GYA')

oView:SetModel(oModel)
oView:SetDescription(STR0001)	//'Tipos de Documentos' 
oView:AddField('VIEW_GYA' ,oStruGYA,'GYAMASTER')
oView:CreateHorizontalBox('TELA', 100)
oView:SetOwnerView('VIEW_GYA','TELA')

Return ( oView )
