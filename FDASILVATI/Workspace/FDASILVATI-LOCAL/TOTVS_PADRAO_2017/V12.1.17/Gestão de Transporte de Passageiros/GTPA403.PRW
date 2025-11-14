#INCLUDE "GTPA403.CH"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA403
Cadastro Tipos de Seguro de Veículo

@sample		GTPA403()

@param 			

@return		
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function GTPA403()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G58') 
oBrowse:SetDescription(STR0001)//"Tipos de Seguro de Veículo"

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
Local oStruG58 	:= FWFormStruct(1,'G58', /*bAvalCampo*/,/*lViewUsado*/ )

oModel:= MPFormModel():New('GTPA403M', /*bPreValidacao*/,/*bPosValidacao*/,/*bCommit*/,/*bCancel*/ )
oModel:AddFields('G58MASTER',/*cOwner*/,oStruG58, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:SetPrimaryKey({'G58_FILIAL'},{'G58_CODIGO'})
oModel:SetDescription(STR0002)//"Tipos de Seguro de Veículo"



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
Local oModel   := FWLoadModel('GTPA403')
Local oStruCCG := FWFormStruct( 2,'G58')  
   

oView:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G58',oStruCCG,'G58MASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G58','TELA') 
  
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
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.GTPA403'	OPERATION 2	ACCESS 0//"Visualizar"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.GTPA403'	OPERATION 3	ACCESS 0//"Incluir"
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.GTPA403'	OPERATION 4	ACCESS 0//"Alterar"
ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.GTPA403'	OPERATION 5	ACCESS 0//"Excluir"

Return(aRotina)
