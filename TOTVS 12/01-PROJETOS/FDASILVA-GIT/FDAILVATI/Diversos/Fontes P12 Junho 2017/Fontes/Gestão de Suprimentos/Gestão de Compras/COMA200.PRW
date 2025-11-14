#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "COMA200.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} COMA200
Cadastro de Tipo de Compra

@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
*/
//-------------------------------------------------------------------
Function COMA200()
Local oBrowse		:= Nil
Private aRotina := Menudef()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('DHK')
oBrowse:SetDescription(STR0008) // 'Tipos de Compra'

//-- Chamada do arquivo para filtro.
DbSelectArea("SC1")
DbSelectArea("SC7")

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef()
Menu Funcional

@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
*/
//-------------------------------------------------------------------
Static Function MenuDef()  
Local aRotina := {}

ADD OPTION aRotina Title STR0001 Action 'CM200INCLUI()' 	OPERATION 3 ACCESS 0 // "Incluir"
ADD OPTION aRotina Title STR0006 Action 'CM200Altera()' 	OPERATION 4 ACCESS 0 // "Alterar"
ADD OPTION aRotina Title STR0002 Action 'VIEWDEF.COMA200'	OPERATION 5 ACCESS 0 // "Excluir"
ADD OPTION aRotina Title STR0003 Action 'VIEWDEF.COMA200'	OPERATION 2 ACCESS 0 // "Visualizar"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()  
Local oModel   := Nil 
Local oStruDHK	:= FWFormStruct(1,"DHK") 

oModel:= MPFormModel():New('COMA200', /*Pre-Validacao*/,{|oModel| CM200PosVl(oModel)},/*Commit*/,/*Cancel*/)

oModel:AddFields("DHKMASTER",,oStruDHK)

oModel:SetPrimaryKey( {} ) //Obrigatorio setar a chave primaria (mesmo que vazia)

Return oModel 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View
@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ViewDef()  
Local oModel	:= FWLoadModel( 'COMA200' ) 
Local oStruDHK	:= FWFormStruct(2,"DHK")  
Local oView		:= FWFormView():New()
Local lInclui	:= IsInCallStack('CM200Inclui')
Local lAltera	:= IsInCallStack('CM200Altera')

oView:SetModel(oModel)  

oView:AddField("VIEW_DHK",oStruDHK,"DHKMASTER")  
oView:CreateHorizontalBox("CABEC",100)
oView:SetOwnerView("VIEW_DHK","CABEC")

If lInclui .OR. lAltera
	oView:AddUserButton(STR0004, 'CLIPS', {|oView|  CM200GrvEx(oModel,'DHK_SOLCOM','SC1')}) //'Condição SC'
	oView:AddUserButton(STR0005, 'CLIPS', {|oView|  CM200GrvEx(oModel,'DHK_PEDCOM','SC7')}) //'Condição PC'
Endif

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} CM200Inclui(oModel)
Rotina de inclusão do tipo de compra

@author Flavio Lopes Rasta
@param oModel Modelo ativo
@return Nil
@since 13/09/2013
@version 1.0
/*/
//------------------------------------------------------------------

Function CM200Inclui()

FWExecView(STR0001, "COMA200", MODEL_OPERATION_INSERT ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ ) // "Incluir"

Return Nil

//------------------------------------------------------------------
/*/{Protheus.doc} CM200Altera()
Rotina de Alteração do tipo de compra

@author Flavio Lopes Rasta
@param oModel Modelo ativo
@return Nil
@since 13/09/2013
@version 1.0
/*/
//------------------------------------------------------------------

Function CM200Altera()

FWExecView(STR0006, "COMA200", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ ) // "Alterar"

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} CM200ScApE()
Valid do campo de Aprovação especial SC
@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
@return lRet
/*/
//-------------------------------------------------------------------
Function CM200ScApE()
Local lRet 		:= .T.
Local oModel 	:= FwModelActive()
Local oModelDHK := oModel:GetModel('DHKMASTER')

If !oModelDHK:GetValue('DHK_APROVE')
	oModelDHK:LoadValue('DHK_APROVP',.T.)
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CM200ScApP()
Valid do campo de Aprovação Padrão SC
@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
@return lRet
/*/
//-------------------------------------------------------------------
Function CM200ScApP()
Local lRet 		:= .T.
Local oModel 	:= FwModelActive()
Local oModelDHK := oModel:GetModel('DHKMASTER')

If !oModelDHK:GetValue('DHK_APROVP')
	oModelDHK:LoadValue('DHK_APROVE',.T.)
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CM200ScApE()
Valid do campo de Aprovação especial PC
@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
@return lRet
/*/
//-------------------------------------------------------------------
Function CM200PcApE()
Local lRet 		:= .T.
Local oModel 	:= FwModelActive()
Local oModelDHK := oModel:GetModel('DHKMASTER')

If !oModelDHK:GetValue('DHK_PAPRES')
	oModelDHK:LoadValue('DHK_PAPRPA',.T.)
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CM200ScApP()
Valid do campo de Aprovação Padrão PC
@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
@return lRet
/*/
//-------------------------------------------------------------------
Function CM200PcApP()
Local lRet 		:= .T.
Local oModel 	:= FwModelActive()
Local oModelDHK := oModel:GetModel('DHKMASTER')

If !oModelDHK:GetValue('DHK_PAPRPA')
	oModelDHK:LoadValue('DHK_PAPRES',.T.)
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CM200GrvEx()
Função de criação do Objeto de expressão para SC e PC
@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
@return lRet
/*/
//-------------------------------------------------------------------
Function CM200GrvEx(oModel,cCampo,cTab)
Local oView 	:= FwViewActive()
Local oModelDHK := oModel:GetModel('DHKMASTER')
Local oFWFilter := FWFilter():New(GetWndDefault())
oFWFilter:SetAlias(cTab)

If oFWFilter:FilterBar()
	oModelDHK:SetValue(cCampo,oFWFilter:GetExprADVPL())
	oView:SetModified(.T.)
Endif

oFWFilter:DeActivate()
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} CM200PosVl()
Função de criação do Objeto de expressão para pedido de compra
@author Flavio Lopes Rasta
@since 25/08/2015
@version 12
@return lRet
/*/
//-------------------------------------------------------------------
Function CM200PosVl(oModel)
Local lRet 		:= .T.
Local oModelDHK	:= oModel:GetModel("DHKMASTER")

If Empty(oModelDHK:GetValue("DHK_SOLCOM")) .And. Empty(oModelDHK:GetValue("DHK_PEDCOM"))
	Help(" ",1,"COMA200EXPCOM",,STR0007,4,1) // "É necessário preencher ao menos uma condição (Solicitação ou Pedido de compra)"
	lRet:= .F.
Endif
 
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CM200TolLb()
Valid do campo de Libreação automatica do Pedido
@author Flavio Lopes Rasta
@since 15/09/2015
@version 12
@return lRet
/*/
//-------------------------------------------------------------------
Function CM200TolLb()
Local lRet 		:= .T.
Local oModel 	:= FwModelActive()
Local oModelDHK := oModel:GetModel('DHKMASTER')

If !oModelDHK:GetValue('DHK_LIBPC')
	oModelDHK:LoadValue('DHK_TOLERA',.F.)
	oModelDHK:LoadValue('DHK_TOLDFS',0)
EndIf
Return lRet