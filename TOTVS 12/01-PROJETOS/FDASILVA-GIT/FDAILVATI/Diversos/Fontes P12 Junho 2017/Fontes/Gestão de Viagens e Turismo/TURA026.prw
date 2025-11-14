#INCLUDE "TURA026.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA026()

CADASTRO DE TIPO DE EMISSÃO - SIGATUR

@sample 	TURA026()
@return                             
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Function TURA026()
Local oBrowse	:= Nil
 
//------------------------------------------------------------------------------------------
// Cria o Browse 
//------------------------------------------------------------------------------------------
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G5O')
oBrowse:SetDescription(STR0001) // Cadastro de Tipo de Emissão
oBrowse:Activate()

Return(.T.)


//------------------------------------------------------------------------------------------
/*{Protheus.doc} ModelDef()

CADASTRO DE TIPO DE EMISSÃO - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA026()
@return  	oModel                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel
Local oStruG5O := FWFormStruct(1,'G5O',/*bAvalCampo*/,/*lViewUsado*/)

oModel := MPFormModel():New('TURA026',/*bPreValidacao*/,{|oModel|TR26VALCHAV(oModel)},/*bCommit*/,/*bCancel*/)
oModel:AddFields('G5OMASTER',/*cOwner*/,oStruG5O,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetPrimaryKey({})
oModel:SetDescription(STR0001) // Cadastro de Tipo de Emissão

Return(oModel)


//------------------------------------------------------------------------------------------
/*{Protheus.doc} ViewDef()

CADASTRO DE TIPO DE EMISSÃO - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA026()
@return   	oView                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel('TURA026')
Local oStruG5O := FWFormStruct(2,'G5O')

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G5O', oStruG5O,'G5OMASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G5O','TELA')

Return(oView)

//------------------------------------------------------------------------------------------
/*{Protheus.doc} MenuDef()

CADASTRO DE TIPO DE EMISSÃO - DEFINE AROTINA (MVC) 

@sample 	TURA026()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 // Buscar
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TURA026'	OPERATION 2	ACCESS 0 // Visualizar
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TURA026'	OPERATION 3	ACCESS 0 // Incluir 
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TURA026'	OPERATION 4	ACCESS 0 // Modificar
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.TURA026'	OPERATION 5	ACCESS 0 // Borrar

Return(aRotina)


//------------------------------------------------------------------------------------------
/*{Protheus.doc} TR26VALCHAV(oModel)

VALIDA CAMPO CHAVE NA TABELA G5O

@sample 	TURA026()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12

*/
//------------------------------------------------------------------------------------------

Static Function TR26VALCHAV(oModel)

Local lRet 		:= .T.
Local nOperation	:= oModel:GetOperation()

// VERIFICA SE É INCLUSÃO OU ATUALIZAÇÃO
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	// FUNÇÃO QUE RETORNA F CASO CHAVE JÁ EXISTA
	lRet := ExistChav('G5O',FwFldGet('G5O_CODIGO'),1)  

ENDIF	


Return lRet
