#INCLUDE "TURA005.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA005()

CADASTRO DE TIPO DE ENTIDADE - SIGATUR

@sample 	TURA005()
@return   	.T.                          
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Function TURA005()
Local oBrowse	:= Nil
 
//------------------------------------------------------------------------------------------
// Cria o Browse 
//------------------------------------------------------------------------------------------

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G3E')
oBrowse:SetDescription(STR0001) // "Cadastro de Tipo de Entidade"

oBrowse:Activate()

Return(.T.)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()

CADASTRO DE TIPO DE ENTIDADE - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA005()
@return  	oModel                       
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oModel
Local oStruG3E := FWFormStruct(1,'G3E',/*bAvalCampo*/,/*lViewUsado*/)


oModel:= MPFormModel():New('TURA005',/*bPreValidacao*/,/*{|| TR5VALID(oModel)}*/,/*bCommit*/,/*bCancel*/)
oModel:AddFields('G3EMASTER',/*cOwner*/,oStruG3E,/*Criptog()/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetPrimaryKey({})
oModel:SetDescription(STR0001) // "Cadastro de Tipo de Entidade"

oModel:SetActivate({|oModel| TURACOD01(oModel)})
oModel:SetVldActivate({|oModel| TR5VALID(oModel)})

Return(oModel)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()

CADASTRO DE TIPO DE ENTIDADE - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA005()
@return   	oView                       
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel('TURA005')
Local oStruG3E := FWFormStruct(2,'G3E')

oView:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_G3E', oStruG3E,'G3EMASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_G3E','TELA')

Return(oView)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()

CADASTRO DE TIPO DE ENTIDADE - DEFINE AROTINA (MVC) 

@sample 	TURA005()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 // "Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TURA005'	OPERATION 2	ACCESS 0 // "Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TURA005'	OPERATION 3	ACCESS 0 // "Incluir"
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TURA005'	OPERATION 4	ACCESS 0 // "Alterar"
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.TURA005'	OPERATION 5	ACCESS 0 // "Excluir"

Return(aRotina)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc}TR5VALID(oModel)

VALIDA EXCLUSÃO / ALTERAÇÃO DA ENTIDADE CENTRO DE CUSTO

@sample 	TURA005()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function TR5VALID(oModel)

Local lRet 		:= .T.
Local nOperation	:= oModel:GetOperation()

// VERIFICA SE É INCLUSÃO OU ATUALIZAÇÃO
IF nOperation == MODEL_OPERATION_DELETE .OR. nOperation == MODEL_OPERATION_UPDATE 
	
	IF G3E->G3E_CODIGO == "01" 
		Help( "TR5VALID", 1, STR0007, , STR0008, 1, 0) // "Atenção" - "Entidade 01 Centro de Custo Padrão - Não é possivel Excluir /  Alterar o Registro"
		lRet := .F.
	ENDIF
ENDIF


Return lRet


//------------------------------------------------------------------------------------------
/*/{Protheus.doc}TURACOD01(oModel)

VERIFICA/INSERE CADASTRO PADRÃO CENTRO DE CUSTO
admin
@sample 	TURA005()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function TURACOD01()

Local lRet		:= .T.
Local aArea	:= GetArea()
Local oModel 	:= FWModelActive()

G3E->(DbSetOrder(1))
	IF !G3E->(MsSeek(xFilial('G3E')+"01"))
		oModel:LoadValue( "G3EMASTER", "G3E_CODIGO", "01")	
		oModel:LoadValue( "G3EMASTER", "G3E_DESCR", "CENTRO DE CUSTO")
		IF oModel:VldData()
			oModel:CommitData()
			oModel:DeActivate()
			oModel:Activate()	
		ENDIF
	ENDIF

Return lRet