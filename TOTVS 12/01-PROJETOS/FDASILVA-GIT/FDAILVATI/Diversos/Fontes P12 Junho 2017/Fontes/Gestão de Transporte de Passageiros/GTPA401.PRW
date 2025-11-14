#INCLUDE "GTPA401.CH"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA402
Cadastro Acessórios de Veículo     

@sample		GTPA402()

@param 			

@return		
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function GTPA401()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GYV') 
oBrowse:SetDescription(STR0001)//"Acessórios de Veículo"

oBrowse:Activate()

Return Nil

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Define o modelo de dados  

@sample		ModelDef()

@param 			

@return		oModel - Objeto
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStruGYV 	:= FWFormStruct(1,'GYV', /*bAvalCampo*/,/*lViewUsado*/ )

oModel:= MPFormModel():New('GTPA401M', /*bPreValidacao*/,/*bPosValidacao*/,/*bCommit*/,/*bCancel*/ )
oModel:AddFields('GYVMASTER',/*cOwner*/,oStruGYV, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:SetPrimaryKey({'GYV_FILIAL'},{'GYV_CODIGO'})
oModel:SetDescription(STR0002)//"Acessórios de Veículo"



Return oModel

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Define a interface para cadastro  

@sample		ViewDef()

@param 			

@return		oView - Objeto
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function ViewDef()   
Local oView  
Local oModel   := FWLoadModel('GTPA401')
Local oStruCCG := FWFormStruct( 2,'GYV')  
   

oView:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_GYV',oStruCCG,'GYVMASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_GYV','TELA') 
  
Return oView

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao de definição do aRotina

@sample		MenuDef()

@param 			

@return		aRotina - retorna a array com lista de aRotina   
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function MenuDef() 
Local aRotina := {}


ADD OPTION aRotina TITLE STR0003 ACTION 'PesqBrw'		    OPERATION 1	ACCESS 0//"Pesquisar"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.GTPA401'	OPERATION 2	ACCESS 0//"Visualizar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.GTPA401'	OPERATION 3	ACCESS 0//"Incluir"
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.GTPA401'	OPERATION 4	ACCESS 0//"Alterar"
ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.GTPA401'	OPERATION 5	ACCESS 0//"Excluir"

Return(aRotina)
