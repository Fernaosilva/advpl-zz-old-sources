#INCLUDE "TURA031.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA031()

CADASTRO DE MOEDA DE TURISMO - SIGATUR

@sample 	TURA031()
@return                             
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Function TURA031()
Local oBrowse	:= Nil
 
//------------------------------------------------------------------------------------------
// Cria o Browse 
//------------------------------------------------------------------------------------------
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G5T')
oBrowse:AddLegend	( "G5T_MSBLQL=='1'", "RED"  , STR0007 )// "Bloqueado"
oBrowse:AddLegend	( "G5T_MSBLQL=='2'", "GREEN" , STR0008 )// "Ativo"
oBrowse:SetDescription(STR0001) // CADASTRO DE MOEDA DE TURISMO
oBrowse:Activate()

Return(.T.)


//------------------------------------------------------------------------------------------
/*{Protheus.doc} ModelDef()

CADASTRO DE MOEDA DE TURISMO - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA031()
@return  	oModel                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel
Local oStruG5T := FWFormStruct(1,'G5T',/*bAvalCampo*/,/*lViewUsado*/)

oModel := MPFormModel():New('TURA031',/*bPreValidacao*/,,/*bCommit*/,/*bCancel*/)
oModel:AddFields('G5TMASTER',/*cOwner*/,oStruG5T,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetPrimaryKey({})
oModel:SetDescription(STR0001) // CADASTRO DE MOEDA DE TURISMO

Return(oModel)


//------------------------------------------------------------------------------------------
/*{Protheus.doc} ViewDef()

CADASTRO DE MOEDA DE TURISMO - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA031()
@return   	oView                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel('TURA031')
Local oStruG5T := FWFormStruct(2,'G5T')

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G5T', oStruG5T,'G5TMASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G5T','TELA')

Return(oView)

//------------------------------------------------------------------------------------------
/*{Protheus.doc} MenuDef()

CADASTRO DE MOEDA DE TURISMO - DEFINE AROTINA (MVC) 

@sample 	TURA031()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 // Buscar
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TURA031'	OPERATION 2	ACCESS 0 // Visualizar
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TURA031'	OPERATION 3	ACCESS 0 // Incluir 
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TURA031'	OPERATION 4	ACCESS 0 // Modificar
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.TURA031'	OPERATION 5	ACCESS 0 // Borrar

Return(aRotina)

