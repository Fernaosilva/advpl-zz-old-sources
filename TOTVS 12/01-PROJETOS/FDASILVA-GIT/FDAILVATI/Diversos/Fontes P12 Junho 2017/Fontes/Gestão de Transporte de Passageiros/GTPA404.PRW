#INCLUDE "GTPA404.CH"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA404
Cadastro Seguradoras

@sample		GTPA404()

@param 			

@return		
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function GTPA404()         
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G59') 
oBrowse:SetDescription(STR0001)//"Seguradoras"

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
Local oStruG59 	:= FWFormStruct(1,'G59', /*bAvalCampo*/,/*lViewUsado*/ )

oModel:= MPFormModel():New('GTPA404M', /*bPreValidacao*/,/*bPosValidacao*/,/*bCommit*/,/*bCancel*/ )
oModel:AddFields('G59MASTER',/*cOwner*/,oStruG59, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:SetPrimaryKey({'G59_FILIAL'},{'G59_CODIGO'})
oModel:SetDescription(STR0002)//"Seguradoras"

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
Local oModel   := FWLoadModel('GTPA404')
Local oStruCCG := FWFormStruct( 2,'G59')  
   

oView:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G59',oStruCCG,'G59MASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G59','TELA') 
  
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


ADD OPTION aRotina TITLE STR0003 ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0//"Pesquisar"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.GTPA404'	OPERATION 2	ACCESS 0//"Visualizar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.GTPA404'	OPERATION 3	ACCESS 0//"Incluir"
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.GTPA404'	OPERATION 4	ACCESS 0//"Alterar"
ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.GTPA404'	OPERATION 5	ACCESS 0//"Excluir"

Return(aRotina)
