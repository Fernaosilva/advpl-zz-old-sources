#INCLUDE "TURA030.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA030()

CADASTRO DE CIDADES - SIGATUR

@sample 	TURA030()
@return                             
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Function TURA030()
Local oBrowse	:= Nil
 
//------------------------------------------------------------------------------------------
// Cria o Browse 
//------------------------------------------------------------------------------------------
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G5S')
oBrowse:SetDescription(STR0001) // CADASTRO DE CIDADES
oBrowse:Activate()

Return(.T.)


//------------------------------------------------------------------------------------------
/*{Protheus.doc} ModelDef()

CADASTRO DE CIDADES - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA030()
@return  	oModel                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel
Local oStruG5S := FWFormStruct(1,'G5S',/*bAvalCampo*/,/*lViewUsado*/)

oModel := MPFormModel():New('TURA030',/*bPreValidacao*/,{|oModel|TR30VALCHAV(oModel)},/*bCommit*/,/*bCancel*/)
oModel:AddFields('G5SMASTER',/*cOwner*/,oStruG5S,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetPrimaryKey({})
oModel:SetDescription(STR0001) // CADASTRO DE CIDADES

Return(oModel)


//------------------------------------------------------------------------------------------
/*{Protheus.doc} ViewDef()

CADASTRO DE CIDADES - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA030()
@return   	oView                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel('TURA030')
Local oStruG5S := FWFormStruct(2,'G5S')

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G5S', oStruG5S,'G5SMASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G5S','TELA')

Return(oView)

//------------------------------------------------------------------------------------------
/*{Protheus.doc} MenuDef()

CADASTRO DE CIDADES - DEFINE AROTINA (MVC) 

@sample 	TURA030()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12
*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 // Buscar
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TURA030'	OPERATION 2	ACCESS 0 // Visualizar
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TURA030'	OPERATION 3	ACCESS 0 // Incluir 
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TURA030'	OPERATION 4	ACCESS 0 // Modificar
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.TURA030'	OPERATION 5	ACCESS 0 // Borrar

Return(aRotina)


//------------------------------------------------------------------------------------------
/*{Protheus.doc} TR30VALCHAV(oModel)

VALIDA CAMPO CHAVE NA TABELA G5S

@sample 	TURA030()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/05/2015
@version  	P12

*/
//------------------------------------------------------------------------------------------

Static Function TR30VALCHAV(oModel)

Local lRet 		:= .T.
Local nOperation	:= oModel:GetOperation()

// VERIFICA SE É INCLUSÃO OU ATUALIZAÇÃO
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	// FUNÇÃO QUE RETORNA F CASO CHAVE JÁ EXISTA
	DbSelectArea("G5S")
	G5S->(DbSetOrder(2))//G5S_FILIAL, G5S_CIDADE, G5S_SIGLA, G5S_ESTADO, G5S_PAIS
	IF G5S->(DbSeek(xFilial("G5S")+FwFldGet("G5S_CIDADE")+FwFldGet("G5S_SIGLA")+FwFldGet("G5S_ESTADO")+FwFldGet("G5S_PAIS")))
		Help( "TURA030", 1, STR0007, , STR0008, 1, 0) //"Atenção", "Chave duplicada - Cidade / Sigla / Estado / País duplicada!"
		lRet := .F.	
	ENDIF
ENDIF	

Return lRet
