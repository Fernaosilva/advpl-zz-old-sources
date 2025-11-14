#INCLUDE "PROTHEUS.CH" 
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "GTPA406.CH"

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA402
Cadastro de Tipos de Recurso      

@sample		GTPA402()

@param 			

@return		
@author		Fabrica
@since			10/12/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function GTPA406()         
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G5B') 
oBrowse:SetDescription(STR0001) //Cadastro de Tipos de Recurso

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
Local oStruG5B 	:= FWFormStruct(1,'G5B', /*bAvalCampo*/,/*lViewUsado*/ )

oModel:= MPFormModel():New('GTPA406M', /*bPreValidacao*/,/*bPosValidacao*/,/*bCommit*/,/*bCancel*/ )
oModel:AddFields('G5BMASTER',/*cOwner*/,oStruG5B, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:SetPrimaryKey({'G5B_FILIAL'},{'G5B_CODIGO'})
oModel:SetDescription(STR0001) //Cadastro de Tipos de Recurso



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
Local oModel   := FWLoadModel('GTPA406')
Local oStruCCG := FWFormStruct( 2,'G5B')  
   

oView:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G5B',oStruCCG,'G5BMASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G5B','TELA') 
  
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


ADD OPTION aRotina TITLE STR0001 ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.GTPA406'	OPERATION 2	ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.GTPA406'	OPERATION 3	ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.GTPA406'	OPERATION 4	ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.GTPA406'	OPERATION 5	ACCESS 0 //"Excluir"

Return(aRotina)