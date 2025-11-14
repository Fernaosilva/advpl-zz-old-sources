#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM1A270.CH"

//------------------------------------------------------------------------------
/*/{Protheus.doc} SM1A270MVC
Cadastro de Enquadramento Legal do IPI

@author		Jonatas Martins
@since		21/12/2015
@version	11.8
/*/
//------------------------------------------------------------------------------
Function SM1A270MVC()

Local oBrowse := Nil

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("Z09")
oBrowse:SetDescription(STR0001) //"Enquadramento Legal do IPI"

oBrowse:Activate()

Return Nil

//==============================================================================
/*/{Protheus.doc} MenuDef
Monta estrutura de funções do Browse

@return		aRotina, array, Array de Rotinas

@author		Jonatas Martins
@since		21/12/2015
@version	11.8
/*/
//==============================================================================
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.SM1A270MVC" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.SM1A270MVC" OPERATION 3 ACCESS 0 //"Incluir" 
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.SM1A270MVC" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.SM1A270MVC" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.SM1A270MVC" OPERATION 8 ACCESS 0 //"Imprimir" 

Return ( aRotina )

//==============================================================================
/*/{Protheus.doc} ModelDef
Modelo de dados do Cadastro de Enquadramento Legal do IPI

@return		oModel, objeto, Estrutura do modelo de Dados	

@author		Jonatas Martins
@since		21/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ModelDef()

Local oStructZ09	:= FWFormStruct(1,"Z09",/*bAvalCampo*/,/*lViewUsado*/)
Local bPreActive	:= { |oModel| M1A270PreAct( oModel ) }
Local oModel		:= Nil

oStructZ09:SetProperty("Z09_GRPCST",MODEL_FIELD_VALID,FWBuildFeature( STRUCT_FEATURE_VALID , "ExistChav('Z09')" ) )

oModel := MPFormModel():New("SM1A270MVC",/*bPreValid*/,/*bPosValid*/,/*bCommitMdl*/,/*bCancel*/)
oModel:AddFields("Z09MASTER",/*cOwner*/,oStructZ09,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)
oModel:SetVldActivate( bPreActive )

oModel:SetDescription(STR0001)//"Enquadramento Legal do IPI"

Return ( oModel )

//==============================================================================
/*/{Protheus.doc} ViewDef
Monta interface do Enquadramento Legal do IPI

@return		oView, objeto, Estrtura da interface 

@author		Jonatas Martins
@since		21/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ViewDef()

Local oStructZ09	:= FWFormStruct(2,"Z09",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel("SM1A270MVC")
Local oView	 		:= Nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_Z09",oStructZ09,"Z09MASTER")

oView:CreateHorizontalBox("PAINEL",100)
oView:SetOwnerView("VIEW_Z09","PAINEL") 

oView:SetCloseOnOk( {|| .T.} )

Return ( oView )

//==============================================================================
/*/{Protheus.doc} M1030PreAct
Função de Pré-Ativação do modelo de dados

@param		oModel	, Objeto, Estrutura do modelo de dados
@return		lRetVld	, Logico, Verdadeiro/Falso

@author		Jonatas Martins
@since		01/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M1A270PreAct( oModel )

Local lRetVld		:= .T.
Local nOperation	:= oModel:GetOperation()
	
If nOperation == MODEL_OPERATION_DELETE	
	//------------------------
	// Validação de exclusão 
	//------------------------
	lRetVld :=	SmCanDel(.T.,{	{"SF4",1,.F.,{|| Z09->Z09_GRPCST == SF4->F4_GRPCST }},;
					{"SB1",1,.F.,{|| Z09->Z09_GRPCST == SB1->B1_GRPCST }} },Z09->Z09_GRPCST,"Z09")
EndIf	

Return ( lRetVld )

//==============================================================================
