#INCLUDE "TURA002.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA002()

CADASTRO DE TERMINAL DE PASSAGEIROS - SIGATUR

@sample 	TURA002()
@return                             
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Function TURA002()
Local oBrowse	:= Nil
 
//------------------------------------------------------------------------------------------
// Cria o Browse 
//------------------------------------------------------------------------------------------
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G3B')
oBrowse:AddLegend	( "G3B_MSBLQL=='1'", "GRAY"  , STR0007 )// "Bloqueado"
oBrowse:AddLegend	( "G3B_MSBLQL=='2'", "GREEN" , STR0008 )// "Liberado"
oBrowse:SetDescription(STR0001) // Cadastro de Terminal de Passageiros
oBrowse:Activate()

Return(.T.)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()

CADASTRO DE TERMINAL DE PASSAGEIROS - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA002()
@return  	oModel                       
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel
Local oStruG3B := FWFormStruct(1,'G3B',/*bAvalCampo*/,/*lViewUsado*/)

oModel := MPFormModel():New('TURA002',/*bPreValidacao*/,{|oModel|TR2VALCHAV(oModel)},/*bCommit*/,/*bCancel*/)
oModel:AddFields('G3BMASTER',/*cOwner*/,oStruG3B,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetPrimaryKey({})
oModel:SetDescription(STR0001) // Cadastro de Terminal de Passageiros

Return(oModel)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()

CADASTRO DE TERMINAL DE PASSAGEIROS - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA002()
@return   	oView                       
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel('TURA002')
Local oStruG3B := FWFormStruct(2,'G3B')

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G3B', oStruG3B,'G3BMASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G3B','TELA')

Return(oView)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()

CADASTRO DE TERMINAL DE PASSAGEIROS - DEFINE AROTINA (MVC) 

@sample 	TURA002()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 // Buscar
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TURA002'	OPERATION 2	ACCESS 0 // Visualizar
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TURA002'	OPERATION 3	ACCESS 0 // Incluir 
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TURA002'	OPERATION 4	ACCESS 0 // Modificar
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.TURA002'	OPERATION 5	ACCESS 0 // Borrar

Return(aRotina)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR2VALCHAV(oModel)

VALIDA CAMPO CHAVE NA TABELA G3B

@sample 	TURA002()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	05/03/2015
@version  	P12

/*/
//------------------------------------------------------------------------------------------

Static Function TR2VALCHAV(oModel)

Local lRet 		:= .T.
Local nOperation	:= oModel:GetOperation()

// VERIFICA SE É INCLUSÃO OU ATUALIZAÇÃO
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	// FUNÇÃO QUE RETORNA F CASO CHAVE JÁ EXISTA
	lRet := ExistChav('G3B',FwFldGet('G3B_SIGLA'),2)  

ENDIF	


Return lRet





