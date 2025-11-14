#Include 'Protheus.ch'
#Include 'SMFORMAPAG.ch'
#Include 'SMFORMAPAG.ch'
#INCLUDE "FWMVCDEF.CH"

#DEFINE MVCMODEL "SMFORMAPAG"
#DEFINE ENTITY "Z14"

/*/{Protheus.doc} SMFORMAPAG
Rotina de Forma de pagamento

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SMFORMAPAG()

Return SmMVCBrw(ENTITY, STR0001, menudef())

Static Function modeldef()
Local oModel := SmModelDef(ENTITY, MVCMODEL, {|o| prevalid(o)}, {|o| posvalid(o)}, /*bCommit*/, /*bCancel*/, {|o| preactive(o) })
Local oStruZ15 := FWFormStruct(1, "Z15")
Local oStruZ18 := FWFormStruct(1, "Z18")
Local oStruZ19 := FWFormStruct(1, "Z19")

oModel:AddGrid("Z15DETAIL", "Z14MASTER", oStruZ15, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/)
oModel:SetRelation("Z15DETAIL", { { "Z15_FILIAL", "xFilial('Z15')" }, { "Z15_CODIGO", "Z14_CODIGO" } }, Z15->(IndexKey(1)))
oModel:GetModel( "Z15DETAIL" ):SetUniqueLine({"Z15_COND" })

oModel:AddGrid("Z18DETAIL", "Z14MASTER", oStruZ18, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/)
oModel:SetRelation("Z18DETAIL", { { "Z18_FILIAL", "xFilial('Z18')" }, { "Z18_CODIGO", "Z14_CODIGO" } }, Z18->(IndexKey(1)))
oModel:GetModel( "Z18DETAIL" ):SetUniqueLine({"Z18_BANDCA" })
oModel:GetModel( "Z18DETAIL" ):SetOptional(.T.)

oModel:AddGrid("Z19DETAIL", "Z14MASTER", oStruZ19, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/)
oModel:SetRelation("Z19DETAIL", { { "Z19_FILIAL", "xFilial('Z19')" }, { "Z19_CODIGO", "Z14_CODIGO" } }, Z19->(IndexKey(1)))
oModel:GetModel( "Z19DETAIL" ):SetUniqueLine({"Z19_OPERPG" })
oModel:GetModel( "Z19DETAIL" ):SetOptional(.T.)

Return oModel

Static Function ViewDef()
Local oView := SmViewDef(ENTITY, modeldef())
Local oStruZ15 := FWFormStruct(2, "Z15")
Local oStruZ18 := FWFormStruct(2, "Z18")
Local oStruZ19 := FWFormStruct(2, "Z19")

oView:AddGrid(  "VIEW_Z15", oStruZ15, "Z15DETAIL" )
oView:AddGrid(  "VIEW_Z18", oStruZ18, "Z18DETAIL" )
oView:AddGrid(  "VIEW_Z19", oStruZ19, "Z19DETAIL" )

oView:CreateHorizontalBox( "SUPERIOR", 	19 ) // Box superior
oView:CreateHorizontalBox( "INFERIOR1", 27 ) // Box Itens
oView:CreateHorizontalBox( "INFERIOR2", 27 ) // Box Bandeira
oView:CreateHorizontalBox( "INFERIOR3", 27 ) // Box Operadora

oView:SetOwnerView( "VIEW_Z14"	    , "SUPERIOR"  )  // Cabeçalho
oView:SetOwnerView( "VIEW_Z15"	    , "INFERIOR1" )  // Itens
oView:SetOwnerView( "VIEW_Z18"	    , "INFERIOR2" )  // Bandeira
oView:SetOwnerView( "VIEW_Z19"	    , "INFERIOR3" )  // Operadora

Return oView

Static Function menudef()

Return SmMenuDef(MVCMODEL)

Static Function preactive(oModel)
Local lRet       := .T.

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	If Z14->Z14_CODIGO <= "002"
		SmHelp(2,"FORMAPAG", STR0007, STR0008)
		lRet := .F.
	ElseIf !SmFKCanDel("Z14", Z14->Z14_CODIGO)
		SmHelp(2, "restrictDeletion", STR0009, STR0007)
		lRet := .F.
	EndIf
EndIf

Return lRet

Static Function prevalid(oModel)
Local oItem

If oModel:GetOperation() == MODEL_OPERATION_INSERT
	oItem := oModel:GetModel("Z15DETAIL")
	//O código abaixo é para forçar que, durante a inclusão, o MVC perceba que os já existe itens.
	//O usuário não precisa mudar nada na primeira linha de itens caso ela já esteja de acordo com
	//o que deseja registrar
	oItem:SetValue("Z15_MINVAL", 0, .T.)
EndIf

Return .T.

Static Function posvalid(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()
Local oCab       := oModel:GetModel("Z14MASTER")
Local oBandeira  := oModel:GetModel("Z18DETAIL")
Local oOperadora := oModel:GetModel("Z19DETAIL")
Local lRet       := .T.

If nOper == MODEL_OPERATION_INSERT .Or. nOper == MODEL_OPERATION_UPDATE
	If oCab:GetValue("Z14_TIPO") $ "34" //Crédito
		If oBandeira:IsEmpty()
			SmHelp(2, "EmptyCardBrand", STR0010, STR0011)
			lRet := .F.
		ElseIf oOperadora:IsEmpty()
			SmHelp(2, "EmptyPaymentProvider", STR0002, STR0003)
			lRet := .F.
		Endif
	Else
		If !oBandeira:IsEmpty()
			SmHelp(2, "CardBrandDenied", STR0012, STR0014)
			lRet := .F.
		ElseIf !oOperadora:IsEmpty()
			SmHelp(2, "PaymentProviderDenied", STR0013, STR0014)
			lRet := .F.
		Endif
	EndIf
EndIf

Return lRet

Function SmVldZ18(cValue)
Local lRet        := .T.
Local cAux

If !(M->Z14_TIPO $ "34")
	If !Empty(cValue)
		SmHelp(2, "CardBrandDenied", STR0012, STR0014)
		lRet := .F.
	Endif
Else
	cAux := Posicione("Z18", 1, cValue, "Z12_TIPO")
	If M->Z14_TIPO == "3"
		If cAux == "1"
			SmHelp(2, "CardBrandDebit", STR0004, STR0005)
			lRet := .F.
		Endif
	ElseIf M->Z14_TIPO == "4"
		If cAux != "1"
			SmHelp(2, "CardBrandCredit", STR0004, STR0006)
			lRet := .F.
		Endif
	EndIf
EndIf

Return lRet

Function SmVldZ19(cValue)
Local lRet        := .T.
Local cAux

If !(M->Z14_TIPO $ "34")
	If !Empty(cValue)
		SmHelp(2, "PaymentProviderDenied", STR0013, STR0014)
		lRet := .F.
	Endif
EndIf

Return lRet