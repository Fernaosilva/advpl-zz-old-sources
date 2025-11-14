#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"

Function ESTA009()

Local oBrowse	:= Nil
Private aRotina	:= Menudef()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('IN2')
oBrowse:SetDescription('Contagens do Inventário')
oBrowse:Activate()

Return Nil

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

ADD OPTION aRotina Title "Incluir" Action 'A009Inclui()' OPERATION 3 ACCESS 0

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Flavio Lopes Rasta
@since 08/03/2016
@version 12
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()  
Local oModel   := Nil 
Local oStruIN2	:= FWFormStruct(1,"IN2") 

oModel:= MPFormModel():New('ESTA009', /*Pre-Validacao*/,{|oModel| A009PosVld(oModel)},{|oModel| A009Commit(oModel)},{|oModel| A009Cancel(oModel)})

oModel:AddFields("IN2MASTER",,oStruIN2)

oModel:SetPrimaryKey( {} ) //Obrigatorio setar a chave primaria (mesmo que vazia)

oModel:SetActivate({|oModel| EST009Act(oModel)})

Return oModel 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View
@author Flavio Lopes Rasta
@since 08/03/2016
@version 12
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ViewDef()  
Local oModel	:= FWLoadModel( 'ESTA009' ) 
Local oStruIN2	:= FWFormStruct(2,"IN2", {|cCampo| AllTrim(cCampo) $ "IN2_CODPRO|IN2_DESCPR|IN2_LOCAL|IN2_LOCDES|IN2_LOTECT|IN2_NUMLOT|IN2_LOCALI|IN2_NUMSER"})  
Local oView		:= FWFormView():New()

oView:SetModel(oModel)  

oView:AddField("VIEW_IN2",oStruIN2,"IN2MASTER")  
oView:CreateHorizontalBox("CABEC",100)
oView:SetOwnerView("VIEW_IN2","CABEC")

SetKey(VK_F4,{||  A009SetKey() })

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} A009Incui(oModel)
Rotina de inclusão de item no inventário

@author Flavio Lopes Rasta
@param oModel Modelo ativo
@return Nil
@since  08/03/2016
@version 1.0
/*/
//------------------------------------------------------------------

Function A009Inclui()

FWExecView("Incluir", "ESTA009", MODEL_OPERATION_INSERT ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,  /*bCancel*/ )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} EST009Act()
Activate do modelo
@author Flávio Lopes Rasta
@since 08/03/2016
@version 11.8
@return lRet
/*/
//--------------------------------------------------------------------
Function EST009Act(oModel)
Local lRet		:= .T.
Local oModelIN2	:= oModel:GetModel("IN2MASTER")
Local oStruIN2	:= oModelIN2:GetStruct()
Local lWhen		:= !(Empty(oModelIN2:GetValue('IN2_CODPRO')))

oModelIN2:SetValue("IN2_CODINV",INF->INF_CODINV)
oModelIN2:SetValue("IN2_DTREFE",INF->INF_DTREFE)

oStruIN2:SetProperty('IN2_LOTECT'	,MODEL_FIELD_WHEN,{||lWhen})
oStruIN2:SetProperty('IN2_NUMLOT'	,MODEL_FIELD_WHEN,{||lWhen})
oStruIN2:SetProperty('IN2_LOCALI'	,MODEL_FIELD_WHEN,{||lWhen})
oStruIN2:SetProperty('IN2_NUMSER'	,MODEL_FIELD_WHEN,{||lWhen})

oStruIN2:SetProperty('IN2_CODPRO',MODEL_FIELD_VALID,{|a,b,c,d,e| FWInitCpo(a,b,c,d),lRet := EST009When("IN2_CODPRO",FwFldGet("IN2_CODPRO")),FWCloseCpo(a,b,c,lRet,.T.),lRet})

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} EST009When(cField,cValue)
Função para gatilho dos campos do modelo
@author Flávio Lopes Rasta
@since 08/03/2016
@version 11.8
@return lRet
/*/
//--------------------------------------------------------------------
Function EST009When(cField,cValue)
Local lRet		:= .T.
Local oModel	:= FwModelActive()
Local oModelIN2 := oModel:GetModel('IN2MASTER')
Local oStruIN2 	:= oModelIN2:GetStruct()

oStruIN2:SetProperty('IN2_LOCALI'	,MODEL_FIELD_WHEN,{||Localiza(cValue)})
oStruIN2:SetProperty('IN2_LOTECT'	,MODEL_FIELD_WHEN,{||Rastro(cValue,"L") .Or. Rastro(cValue,"S")})
oStruIN2:SetProperty('IN2_NUMLOT'	,MODEL_FIELD_WHEN,{||Rastro(cValue,"S")})
oStruIN2:SetProperty('IN2_NUMSER'	,MODEL_FIELD_WHEN,{||Localiza(cValue)})

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A311SetKey()
Seta tecla F4 para consulta de lote e localização

@author Leonardo Quintania
@since 25/02/2014
@version P12.0
/*/
//-------------------------------------------------------------------
Function A009SetKey()
Local oModel	:= FWModelActive()
Local oView		:= FWViewActive()
Local oModelIN2 := oModel:GetModel('IN2MASTER')
Local cProduto	:= oModelIN2:GetValue('IN2_CODPRO')
Local cArmazem	:= oModelIN2:GetValue('IN2_LOCAL')
Local cLocaliz	:= oModelIN2:GetValue('IN2_LOCALI')
Local xBkpRVar	:= ReadVar()

__ReadVar := "M->"+oView:GetCurrentSelect()[2]
cCampo 	:= AllTrim(Upper(ReadVar()))

If !Empty(cProduto)
	Do Case
		Case cCampo == "M->IN2_LOCALI" .Or. cCampo == "M->IN2_NUMSER"
			F4Localiz( , , , 'ESTA009' , cProduto , cArmazem , , ReadVar() , .F. , , (AllTrim(Upper(ReadVar()))=='M->IN2_NUMSER') )
		Case cCampo == "M->IN2_LOTECT" .Or. cCampo == "M->IN2_NUMLOT"
			F4Lote( , , , 'ESTA009' , cProduto, cArmazem , NIL , cLocaliz , 2 , , , .F. )
	EndCase
Else
	Help("",1,"A009PRODVAZIO",,"Preencha o código do produto",4,1)
Endif

__ReadVar := xBkpRVar

oView:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} A009PosVld()
Commit do Modelo

@author Leonardo Quintania
@since 25/02/2014
@version P12.0
/*/
//-------------------------------------------------------------------
Function A009PosVld(oModel)
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} A009Commit()
Commit do Modelo

@author Leonardo Quintania
@since 25/02/2014
@version P12.0
/*/
//-------------------------------------------------------------------
Function A009Commit(oModel)
Local oModelIN2	:= oModel:GetModel("IN2MASTER")
Local cInvent	:= oModelIN2:GetValue("IN2_CODINV")
Local bKeyF4		:= NIL

FWFormCommit( oModel )

ESTXTbTmp(cInvent,"INV")

SetKey(VK_F4,bKeyF4)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} A009Cancel()
Cancel do Modelo

@author Leonardo Quintania
@since 25/02/2014
@version P12.0
/*/
//-------------------------------------------------------------------
Function A009Cancel(oModel)
Local bKeyF4		:= NIL

SetKey(VK_F4,bKeyF4)

Return .T.
