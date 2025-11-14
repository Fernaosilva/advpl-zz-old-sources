#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} LOJA810()
Esta rotina tem o objetivo de permitir a consulta e aprovação de SL1 SL2 e SL4
@author Varejo
@since 02/09/2014
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function LOJA810() 
Local oBrw := FWMBrowse():New() //objeto FWMBrowse     

oBrw:SetAlias("SL1")
oBrw:SetDescription("Orçamentos") //"Orçamentos"
	       
oBrw:DisableDetails()
oBrw:Activate()
		
Return Nil   
  

  
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do menu do browse
@author Varejo
@since 02/09/2014
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------


Static Function MenuDef()
Local aRotina := {}         //Declaracao da aRotina

ADD OPTION aRotina TITLE 'Pesquisar' 	ACTION 'PesqBrw'         OPERATION 1 ACCESS 0 	//'Pesquisar'
ADD OPTION aRotina TITLE 'Visualizar' 	ACTION 'VIEWDEF.LOJA810' OPERATION 2 ACCESS 0 	//'Visualizar'
ADD OPTION aRotina TITLE 'Incluir' 		ACTION 'VIEWDEF.LOJA810' OPERATION 3 ACCESS 0  	//'Incluir'
ADD OPTION aRotina TITLE 'Copiar' 		ACTION 'VIEWDEF.LOJA810' OPERATION 9 ACCESS 0 	//'Copiar'
ADD OPTION aRotina TITLE 'Alterar' 		ACTION 'VIEWDEF.LOJA810' OPERATION 4 ACCESS 0 	//'Alterar'
ADD OPTION aRotina TITLE 'Imprimir' 	ACTION 'VIEWDEF.LOJA810' OPERATION 8 ACCESS 0  	//'Imprimir'


Return aRotina         

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author Varejo

@since 02/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------


Static Function ViewDef()

Local oView
Local oModel := ModelDef()

 
Local oStr1:= FWFormStruct(2, 'SL1')
 
Local oStr2:= FWFormStruct(2, 'SL2')
 
Local oStr3:= FWFormStruct(2, 'SL4')
oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('VIEW_SL1' , oStr1,'SL1MASTER' )
oView:AddGrid('VIEW_SL2'  , oStr2,'SL2DETAIL')
oView:AddGrid('VIEW_SL4'  , oStr3,'SL4DETAIL')   

oView:CreateHorizontalBox( 'SUPERIOR', 30)
oView:CreateHorizontalBox( 'MEIO', 30)
oView:CreateHorizontalBox( 'INFERIOR', 40)

oView:SetOwnerView('VIEW_SL1','SUPERIOR')
oView:SetOwnerView('VIEW_SL2','MEIO')
oView:SetOwnerView('VIEW_SL4','INFERIOR')

oView:EnableTitleView('VIEW_SL1' ) 
oView:EnableTitleView('VIEW_SL2' ) 
oView:EnableTitleView('VIEW_SL4' ) 



Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author Varejo

@since 02/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel

 
Local oStr1:= FWFormStruct(1,'SL1')
 
Local oStr2:= FWFormStruct(1,'SL2')
 
Local oStr3:= FWFormStruct(1,'SL4')

oModel := MPFormModel():New('LOJA810')
oModel:SetDescription('Orcamentos')

oModel:addFields('SL1MASTER',,oStr1)
oModel:addGrid('SL2DETAIL','SL1MASTER',oStr2)
oModel:addGrid('SL4DETAIL','SL1MASTER',oStr3)

oModel:GetModel('SL1MASTER'):SetDescription('Orçamentos')
oModel:GetModel('SL2DETAIL'):SetDescription('Itens do Orçamento')
oModel:GetModel('SL4DETAIL'):SetDescription("Formas de Pagamento")


Return oModel