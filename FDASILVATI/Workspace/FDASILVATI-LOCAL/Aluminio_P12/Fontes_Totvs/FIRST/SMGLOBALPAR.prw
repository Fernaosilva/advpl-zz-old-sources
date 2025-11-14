#Include 'Protheus.ch'
#Include 'SMGLOBALPAR.ch'
#Include 'FWMVCDEF.ch'
#Include 'ISAMQry.ch'

#DEFINE MVCMODEL "SMGLOBALPAR"
#DEFINE ENTITY "SXZ"

/*/{Protheus.doc} parâmetro
Rotina de parâmetros globais. Se informado parâmetro, apenas retorna o valor do mesmo

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmGlobalPar(cParameter, cFilPesq)
Local nSelect := Select()
Local oLic    := SmGetLicense()
Local uRet

If Empty(cParameter)
	uRet := SmMVCBrw(ENTITY, STR0001, menudef())
ElseIf oLic:nProdId == 18 //7 - Manufatura, 18 - Fly01, 21 - Distribuição
	dbSelectArea("SXZ")
	dbSetOrder(1)
	SMSeek(xFilial("SXZ", cFilPesq))
	
	uRet := SmField(cParameter)
	
	dbSelectArea(nSelect)
Else
	uRet := '1'
EndIf
Return uRet

Static Function modeldef()

Return SmModelDef(ENTITY, MVCMODEL, /*bPreValid*/, {|o| posvalid(o)}, /*bCommit*/, /*bCancel*/, {|o| preactivate(o)})

Static Function preActivate(oModel)
Local nOper := oModel:GetOperation()
Local lRet  := .T.

If nOper == MODEL_OPERATION_INSERT .Or. nOper == MODEL_OPERATION_DELETE
	SmHelp(2, "operationDenied", STR0002, STR0003)
	lRet := .F.
EndIf

Return lRet

Static Function posvalid(oModel)
Local lRet  := .T.
//TODO: Avaliar a importância das validações abaixo. Sem elas, a qualquer momento, múltiplos armazéns, controle de lote ou estoque pode ser desativado
//Desativar estas opções depois de já haver registros no Sistema usufruindo delas daria os seguintes efeitos:
//1 - Não seriam incluídos novos armazéns
//2 - Não seriam incluídas novas TES que controlam estoque
//3 - Não seria mais pertimido efetuar movimentações internas
//4 - Não seria mais permitido usar TES que controla estoque

Local oLic  := SmGetLicense()
Local aInfo := oLic:GlobalNeeded()
Local oFW   := oModel:GetModel("SXZMASTER")

If lRet .And. aInfo[#"stockControl"] == "1" .And. oFW:GetValue("XZ_ESTOQUE") == "2"
	SmHelp(2, "invalidValue", "Este ambiente precisa ter controle de estoque", "Opções da proposta exigem este controle ou já existe movimentação para algum produto", "XZ_ESTOQUE")
	lRet := .F.
EndIf

If lRet .And. aInfo[#"warehouseControl"] == "1" .And. oFW:GetValue("XZ_ARMAZEM") == "2"
	SmHelp(2, "invalidValue", "Este ambiente precisa ter controle de armazém.Opções da proposta exigem este controle ou já existe armazéns incluídos além dos padrões",, "XZ_ARMAZEM")
	lRet := .F.
EndIf

If lRet .And. aInfo[#"batchControl"] == "1" .And. oFW:GetValue("XZ_LOTE") == "2"
	lRet := .F.
	SmHelp(2, "invalidValue", "Este ambiente precisa ter controle de lote.Opções da proposta exigem este controle ou já existe produtos que controlam rastro",, "XZ_LOTE")
EndIf

Return lRet

Static Function ViewDef()

Return SmViewDef(ENTITY, modeldef())

Static Function menudef()

Return SmMenuDef(MVCMODEL, .T., .F., .F.)