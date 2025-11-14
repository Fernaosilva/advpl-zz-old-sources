#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA297.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA297
Cadastro MVC Forma Tributação Benef./IRRF            

@author Evandro dos Santos Oliveira
@since 23/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA297()

Local cTitulo, cMensagem	:= ""
Local oBrw	:=  FWmBrowse():New()

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")

	cTitulo :=  STR0002 // #"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	
	Aviso( cTitulo, cMensagem, { STR0003 }, 3 ) // #"Encerrar"
	
Else
	oBrw:SetDescription(STR0001) //"Forma Tributação Benef./IRRF"
	oBrw:SetAlias("CUD")
	oBrw:SetMenuDef("TAFA297")
	oBrw:Activate()

EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Evandro dos Santos Oliveira
@since 23/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return(xFunMnuTAF("TAFA297"))

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Evandro dos Santos Oliveira
@since 23/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCUD := FwFormStruct(1,"CUD")
Local oModel   := MpFormModel():New("TAFA297")

oModel:AddFields("MODEL_CUD",/*cOwner*/,oStruCUD)
oModel:GetModel("MODEL_CUD"):SetPrimaryKey({"CUD_FILIAL","CUD_ID"})

Return(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Evandro dos Santos Oliveira
@since 23/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FwLoadModel("TAFA297")
Local oStruCUD := FwFormStruct(2,"CUD")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_CUD",oStruCUD,"MODEL_CUD")

oView:EnableTitleView("VIEW_CUD",STR0001) //"Forma Tributação Benef./IRRF"
oView:CreateHorizontalBox("FIELDSCUD",100)
oView:SetOwnerView("VIEW_CUD","FIELDSCUD")

Return(oView)