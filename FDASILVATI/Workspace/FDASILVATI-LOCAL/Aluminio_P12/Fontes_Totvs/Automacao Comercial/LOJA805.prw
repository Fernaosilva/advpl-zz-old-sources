#Include 'Protheus.ch'
#Include 'FWMVCDEF.CH'
#Include 'LOJA805.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} LOJA805
Rotina para inclusao de De/Para de cadastro de filiais

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LOJA805()

Local oBrowse := Nil //Objeto browse 

Private aRotina := MenuDef() //Rotinas do MVC
                                                               
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('MGL')
oBrowse:SetDescription(STR0001) //De/Para Filiais (Protheus/RMS)
oBrowse:Activate()

Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao para definicao das rotinas da tela

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {} //Rotinas MVC

ADD OPTION aRotina TITLE STR0002 	ACTION 'PesqBrw' 			OPERATION 1	ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 	ACTION 'VIEWDEF.LOJA805'	OPERATION 2	ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 	ACTION 'VIEWDEF.LOJA805'	OPERATION 3	ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0005 	ACTION 'VIEWDEF.LOJA805'	OPERATION 4	ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 	ACTION 'VIEWDEF.LOJA805'	OPERATION 5	ACCESS 0 //"Excluir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definicao do model

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel 		:= Nil //Objeto model
Local oStruMGL	:= FWFormStruct(1,'MGL',/*bAvalCampo*/,/*lViewUsado*/) //Estrutura da tabela

oModel := MPFormModel():New('LOJA805',/*bPreValidacao*/,/*bPosValidacao*/,/*bCommit*/,/*bCancel*/)
oModel:AddFields('MASTER',/*cOwner*/,oStruMGL,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel :SetDescription(STR0001) //'De/Para Filiais (Protheus/RMS)'

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definicao da view

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oView		:= Nil //Objeto de tela
Local oModel   := FWLoadModel('LOJA805') //Captura do model
Local oStruMGL := FWFormStruct(2,'MGL') //Estrutura da tabebla

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_MGL', oStruMGL,'MASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_MGL','TELA')

Return oView

   	 	 	