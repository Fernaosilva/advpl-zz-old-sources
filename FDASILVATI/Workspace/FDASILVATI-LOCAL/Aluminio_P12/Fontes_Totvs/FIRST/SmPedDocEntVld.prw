#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030II

Inicializador dos Valores do Imposto de Importação 

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M030II(cCampo)
Local oModelAct := FwModelActive()
Local nRet := 0

If !IsInCallStack("fGeraPC")
	If IsMVC(oModelAct)
		nRet := _ii(cCampo, oModelAct)
	EndIf
EndIf

Return nRet

Static Function _ii(cCampo, oModelAct)
Local nOperation:= oModelAct:GetOperation()
Local oModelGrid
Local oModelSWN
Local nLinGrid
Local nLinSWN
Local xRet		:= 0
Local oErr

Default cCampo 	:= ""

If cCampo == "C8_XVALII"

	oModelGrid	:= oModelAct:GetModel("SC8DETAIL")
	oModelSWN	:= oModelAct:GetModel("SWNDETAIL")
	nLinGrid 	:= oModelGrid:GetLine()
	nLinSWN 	:= oModelSWN:GetLine()

	If GetRemoteType() < 0 //Função executada sem o remote
		If !nOperation == MODEL_OPERATION_INSERT
			If Len(oModelSWN:aDataModel) > 0 .And. !oModelSWN:IsEmpty() .And. oModelSWN:GetQTDLine() <= nLinGrid
				oModelSWN:GoLine(nLinGrid)
				xRet := oModelSWN:GetValue("WN_VII")
				oModelGrid:GoLine(nLinGrid)
				oModelSWN:GoLine(nLinSWN)
			EndIf
		EndIf
	EndIf

ElseIf cCampo == "D1_XVALII"

	oModelGrid	:= oModelAct:GetModel("SD1DETAIL")
	oModelSWN	:= oModelAct:GetModel("SWNDETAIL")
	nLinGrid 	:= oModelGrid:GetLine()
	nLinSWN 	:= oModelSWN:GetLine()

	If GetRemoteType() < 0 //Função executada sem o remote
		If nOperation != MODEL_OPERATION_INSERT
			If Len(oModelSWN:aDataModel) > 0 .And. !oModelSWN:IsEmpty() .And. oModelSWN:GetQTDLine() <= nLinGrid
				oModelSWN:GoLine(nLinGrid)
				xRet := oModelSWN:GetValue("WN_VII")
				oModelGrid:GoLine(nLinGrid)
				oModelSWN:GoLine(nLinSWN)			
			EndIf
		EndIf
	EndIf
		
EndIf

Return xRet


//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030AI

Atualização dos Valores do Imposto de Importação 

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M030AI(cCampo)
Local oModelAct := FwModelActive()

If IsMVC(oModelAct)
	_AI(cCampo, oModelAct)
EndIf

Return .T.

Static Function _AI(cCampo, oModelAct)
Local nOperation:= oModelAct:GetOperation()
Local oModelGrid
Local nLinGrid
Local cModelId	:= ""

Default cCampo 	:= ""

If cCampo == "C8_XVALII"
	cModelId	:= "SC8DETAIL"
	oModelGrid	:= oModelAct:GetModel(cModelId)
	nLinGrid 	:= oModelGrid:GetLine()

	If GetRemoteType() < 0 //Função executada sem o remote
		If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE				
			oModelGrid:GoLine(nLinGrid)
			xMaFisRef("IT_VALII", "MT100", oModelGrid:GetValue("C8_XVALII"), nLinGrid,  cModelId)
			oModelGrid:GoLine(nLinGrid)
		EndIf
	EndIf
	
ElseIf cCampo == "D1_XVALII"
	cModelId	:= "SD1DETAIL"
	oModelGrid	:= oModelAct:GetModel(cModelId)
	nLinGrid 	:= oModelGrid:GetLine()

	If GetRemoteType() < 0 //Função executada sem o remote
		If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE				
			oModelGrid:GoLine(nLinGrid)
			xMaFisRef("IT_VALII", "MT100", oModelGrid:GetValue("D1_XVALII"), nLinGrid, cModelId)
			oModelGrid:GoLine(nLinGrid)
		EndIf
	EndIf	
EndIf

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} M2040VLD

Função de validação dos campos do dicionario

@author Allan Constantino Bonfim
@since 26/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2040VLD(cCpo)
Local oModelAct := FwModelActive()
Local lRet		:= .T.

If IsMVC(oModelAct)
	lRet := _Vld(cCpo, oModelAct)
ElseIf cCpo == "F1_SERIE"
	lRet := ExistChav("SF1",M->F1_DOC+M->F1_SERIE+M->F1_PESSOA)
EndIf

Return lRet

Static Function _Vld(cCpo, oModelAct)
Local lRet		:= .T.
Local lOriRest 	:= Type("lUseRest") != "L" .Or. lUseRest //Permitir valores do REST

If ALLTRIM(cCpo) == "F1_SERIE"
	If !lOriRest
		lRet := ExistChav("SF1", oModelAct:GetValue("SF1MASTER", "F1_DOC") + oModelAct:GetValue("SF1MASTER", "F1_SERIE") + oModelAct:GetValue("SF1MASTER", "F1_PESSOA"))
	EndIf	
ElseIf ALLTRIM(cCpo) == "D1_ITEMPC"
	If lOriRest .And. GetRemoteType() != -1
		lRet := M2M040SELPCI(FwModelActive(), oModelAct:GetValue("SD1DETAIL", "D1_NUMPED"), oModelAct:GetValue("SD1DETAIL", "D1_ITEMPC"))
	EndIf
ElseIf ALLTRIM(cCpo) == "D1_ITEMORI"
	If lOriRest
		lRet := M2M040ORIG(FwModelActive(), oModelAct:GetValue("SD1DETAIL", "D1_NFORI"), oModelAct:GetValue("SD1DETAIL", "D1_SERIORI"), oModelAct:GetValue("SD1DETAIL", "D1_ITEMORI"))
	EndIf	
EndIf

Return lRet

Static Function IsMVC(oModelAct)

Return ValType(oModelAct) == "O" .And. oModelAct:GetId() $ "SM2M030|SM2M040"


//-------------------------------------------------------------------
/*/{Protheus.doc} M2040WHEN

Função modo de edição dos campos do dicionario

@author Allan Constantino Bonfim
@since 17/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2040WHEN(cCpo)
Local oModelAct := FwModelActive()
Local lRet		:= .T.

If IsMVC(oModelAct)
	lRet := _WHEN(cCpo, oModelAct)
ElseIf ALLTRIM(cCpo) == "F1_SERIE"
	lRet := (M->F1_FORMUL=="2")
ElseIf ALLTRIM(cCpo) == "F1_DOC"
	lRet := (M->F1_FORMUL=="2")
ElseIf ALLTRIM(cCpo) == "D1_DESCRI"
	lRet := !(M->F1_TIPO $ "124")
EndIf

Return lRet

Static Function _WHEN(cCpo, oModelAct)
Local lRet		:= .T.
Local lOriRest 	:= Type("lUseRest") != "L" .Or. lUseRest //Permitir valores do REST

If !IsInCallStack({"M2M040PED", "M2M040SELPCI"," M2M040PCSEL"}) //Rotinas de seleção de pedido de compras e itens pedido de compras

	If ALLTRIM(cCpo) == "F1_SERIE"
		If !lOriRest
			lRet := oModelAct:GetValue("SF1MASTER", "F1_FORMUL") == "2"
		EndIf
	EndIf

	If ALLTRIM(cCpo) == "F1_DOC"
		If !lOriRest
			lRet := oModelAct:GetValue("SF1MASTER", "F1_FORMUL") == "2"
		EndIf
	EndIf
	
	/*If ALLTRIM(cCpo) == "D1_DESCRI"
		If Valtype(oModelAct) == "O"
			lRet := !oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "124" .OR. EMPTY(oModelAct:GetValue("SD1DETAIL", "D1_DESCRI")) .OR. ALLTRIM(oModelAct:GetValue("SD1DETAIL", "D1_DESCRI")) <> ALLTRIM(POSICIONE("SB1", 1, oModelAct:GetValue("SD1DETAIL", "D1_CODPROD"), "B1_DESCRI"))
		Else
			lRet := !(M->F1_TIPO $ "124")
		EndIf
	EndIf*/

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M040ACPO

Atualização de Campos - View

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M040ACPO(oViewAct, cIDView, cField, xValue) 
Local oModelAct
Local nOperation
Local cTipo			:= ""
Local lRet			:= .T.

Default oViewAct	:= FwViewActive()

If Valtype(oViewAct) == "O"
	oModelAct := oViewAct:GetModel()
Else
	oModelAct := FwModelActive()
Endif

If !IsMVc(oModelAct)
	Return .T.
EndIf

nOperation 	:= oModelAct:GetOperation()

If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE

	Do Case
		Case cField == "F1_PESSOA"
			
			If !Empty(xValue)	
				
				If cPaisLoc <> "BRA"
					oModelAct:SetValue("SF1MASTER", "F1_TIPO", "1")
				EndIf
				
				Do Case
					Case oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "1"
						cTipo := "N"
					Case oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "2"
						cTipo := "D"
					Case oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "3"
						cTipo := "C"
					Case oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "4"
						cTipo := "B"			
					Case oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "6"
						cTipo := "I"
					Case oModelAct:GetValue("SF1MASTER", "F1_TIPO") == "7"
						cTipo := "P"
				EndCase
				
				If Type("aRelImp") <> "A"
					aRelImp := MaFisRelImp("MT100", {"SF1", "SD1", "SWN"})
				EndIf
				
				If !MaFisFound("NF")				
					MaFisIni(xValue, If(oModelAct:GetValue("SF1MASTER", "F1_TIPO") $ "2|4", "C", "F"), cTipo,Nil, aRelImp,, .F.)
				EndIf
		
				If cPaisLoc != "BRA"
		   			MaFisAlt("NF_MOEDA", oModelAct:GetValue("SF1MASTER", "F1_MOEDA"))
		   			MaFisAlt("NF_TXMOEDA", oModelAct:GetValue("SF1MASTER", "F1_TXMOEDA"))		   
		   			MaFisAlt("NF_ESPECIE", "NF ")		   		   		   
				EndIf  

				oModelAct:SetValue("SE2FINANC", "FIN_COND", POSICIONE("SA1", 1, xValue,"A1_COND"))
			EndIf
			
		Case cField == "D1_TOTAL"
		
			If !EMPTY(oModelAct:GetValue("SE2FINANC", "FIN_COND"))
				M2M040DUPL()
			EndIf

		Case cField == "D1_TES"
		
			If !EMPTY(oModelAct:GetValue("SE2FINANC", "FIN_COND"))
				M2M040DUPL()
			EndIf
			
	EndCase		

	If Valtype(oViewAct) == "O"
		If oViewAct:lActivate	
			oViewAct:Refresh()
		EndIf
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M040CABOK

Função para validar o campo Produto do aCols, onde não é permitido preencher este campo enquanto 
os campos obrigatórios do cabeçalho não estiverem preenchidos.

@author Allan Bonfim
@since 18/11/2015
@version 1.0
/*/
// ----------------------------------------------------------------- - -
Function M040CABOK(cCpo)
Local oModel    := FWModelActive()
Local lRet      := .T.

Default cCpo	:= ""

If Valtype(oModel) == "O" .And. oModel:GetID() == "SM2M040"
	If !oModel:GetModel("SF1MASTER"):VldData(.F.)
		HELP(2, "OBRIGAT", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho.") //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		lRet := .F.
	EndIf
	
	If !lRet
		If ALLTRIM(cCpo) == "D1_CODPROD"
			oModel:LoadValue("SD1DETAIL", "D1_CODPROD", SPACE(TamSX3("D1_CODPROD")[1]))
		EndIf
	EndIf
EndIf
	
Return lRet