#Include 'Protheus.ch'
#Include 'FWMVCDEF.CH'
#Include 'LOJA806.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} LOJA806
Rotina para inclusao de De/Para de caixa x operador

@author		Varejo
@since		15/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LOJA806()

Local oBrowse := Nil //Objeto browse 

Private aRotina := MenuDef() //Rotinas do MVC
                                                               
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('MGJ')
oBrowse:SetDescription(STR0001) //De/Para Caixa x Operador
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
ADD OPTION aRotina TITLE STR0003 	ACTION 'VIEWDEF.LOJA806'	OPERATION 2	ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 	ACTION 'VIEWDEF.LOJA806'	OPERATION 3	ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0005 	ACTION 'VIEWDEF.LOJA806'	OPERATION 4	ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 	ACTION 'VIEWDEF.LOJA806'	OPERATION 5	ACCESS 0 //"Excluir"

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
Local oStruMGJ	:= FWFormStruct(1,'MGJ',/*bAvalCampo*/,/*lViewUsado*/) //Estrutura da tabela

oModel := MPFormModel():New('LOJA806',/*bPreValidacao*/,/*bPosValidacao*/,/*bCommit*/,/*bCancel*/)
oModel:AddFields('MASTER',/*cOwner*/,oStruMGJ,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetDescription(STR0001)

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
Local oModel   := FWLoadModel('LOJA806') //Captura do model
Local oStruMGJ := FWFormStruct(2,'MGJ') //Estrutura da tabebla

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_MGJ', oStruMGJ,'MASTER')
oView:CreateHorizontalBox('TELA',100)
oView:SetOwnerView('VIEW_MGJ','TELA')

Return oView

   	 	 	