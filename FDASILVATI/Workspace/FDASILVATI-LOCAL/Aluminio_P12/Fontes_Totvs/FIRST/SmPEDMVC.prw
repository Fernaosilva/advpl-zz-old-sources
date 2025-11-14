#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SDIC.ch"
Function SmPEDMVC(nOper, aContent, aFormModel)
Local oModel := FwLoadModel("SM4M010")
Local oModelSEA := oModel:GetModel("SEADETAIL")
Local oModelDES

Private dDataBase := Date()
//Variaveis do FIRST para o MVC
Private aRelImp    := MaFisRelImp("MT100",{"SC5","SC6"})
Private aNfvRetIr  := {}//Variável  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 05/01/2010
Private aNFBasRet  := {}//Variável  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 05/01/2010
Private bDoRefresh := {|| }
Private bRefresh   := {|| (A010Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private lSMOS      := .T.
Private aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE   := {}
Private cRotina    := IIF(isOrc(aContent, nOper), "Orc", "Pdv")
Private lAutoMVC   := !Empty(aContent[#"orderBills"])
Private INCLUI   := (nOper == MODEL_OPERATION_INSERT)
Private ALTERA   := (nOper == MODEL_OPERATION_UPDATE)
Private __RSTFRETE
Private __RSTDESP

oModelSEA:SetUniqueLine( {"EA_PARCELA"} )

oModel:SetOperation(nOper)
If !oModel:Activate()
	SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
EndIf

oModelSEA:SetNoInsertLine(.F.) //Desbloqueia a inclusão de linha
oModelSEA:SetNoDeleteLine(.F.) //Desbloqueia a exclusão de linha

If oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. !Empty(aContent[#"orderItems"])
	oModelDES := oModel:GetModel("SC5DESCON")
	//Frete e Despesas - Zerar para poder permitir alteração nos itens
	If Valtype(aContent[#"totalValueFreight"]) == "N"
		oModelDES:SetValue("DES_FRETE", 0)
	ElseIf !Empty(__RSTFRETE := oModelDES:GetValue("DES_FRETE"))
		oModelDES:SetValue("DES_FRETE", 0)
	Endif
	If Valtype(aContent[#"totalSpending"]) == "N"
		oModelDES:SetValue("DES_DESPES", 0)
	ElseIf !Empty(__RSTDESP := oModelDES:GetValue("DES_DESPES"))
		oModelDES:SetValue("DES_DESPES", 0)
	Endif
EndIf

Return SmJson2MVC(aContent, oModel,, aFormModel)

Function SmPreVlOrd(aContent, cOper)
Local cPessoa
Local aItems
Local cItemOri
Local cTipo
Local aKey
Local nI
Local aArea	   := GetArea()
Local aAreaSd1 := SD1->(GetArea())
Local aAreaSd2 := SD2->(GetArea())
Local nLenSerie  := Len(SF2->F2_SERIE)
Local nLenDoc    := Len(SF2->F2_DOC)
Local nLenPessoa := Len(SF2->F2_PESSOA)

If cOper == "post"
	cPessoa := aContent[#"personId"]
	cTipo := aContent[#"type"]
	If Empty(cPessoa)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "personId não informado"
	EndIf

	aItems := aContent[#"orderItems"]
	If Empty(aItems) 
		If !SmIsSimulation()
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Não foram informados itens em orderItems"
		Else
			If Empty(aItems)
				aItems := {}
			Endif
		Endif	
	EndIf
	
	For nI := 1 To Len(aItems)
		cItemOri := aItems[nI][#"originalInvoiceItemId"]
		If !Empty(cItemOri)
			aKey := SmParentKey(cItemOri, 'invoiceItems')
			
			If Alltrim(aKey[3]) != Alltrim(cPessoa)
				SMTHROW TYPE "INVALIDREQUEST" ERROR "O id informado em originalInvoiceItemId não pertence a uma nota da pessoa '" + cPessoa + "'"
			EndIf
			
			If cTipo $ "1|2"
				SD1->(dbSetOrder(15)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_PESSOA+D1_ITEM+D1_TIPO
				If !SD1->(SMSeek(xFilial("SD1")+aKey[1]+aKey[2]+aKey[3]+aKey[4]))
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Não encontrado inflowInvoiceItem de Id " + cItemori
				EndIf
				cTipoOri := "SD1->D1_TIPO"
			Else
				SD2->(DbSetOrder(13)) // D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_ITEM+D2_TIPO
				If !SD2->(SMSeek(xFilial("SD2")+aKey[1]+aKey[2]+aKey[3]+aKey[4]))
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Não encontrado invoiceItem de Id " + cItemori
				EndIf
				cTipoOri := "SD2->D2_TIPO"
			Endif
			If cTipo == "2" .And. &cTipoOri != "1" // aKey[5] != "1"
				SMTHROW TYPE "INVALIDREQUEST" ERROR cTipoOri + "(" + &cTipoOri + ") O id informado em originalInvoiceItemId não pertence a uma nota do tipo 1 (normal). Só é permitido efetuar devolução de notas do tipo 1"
			EndIf
			If cTipo $ "367" .And. &cTipoOri $ "367" // aKey[5] $ "367"
				SMTHROW TYPE "INVALIDREQUEST" ERROR cTipoOri + "(" + &cTipoOri + ") O id informado em originalInvoiceItemId não pertence a uma nota do tipo 1 (normal) ou 2 (devolução); só é permitido efetuar notas complementares para notas de origem destes tipos"
			EndIf
		EndIf
	Next	
EndIf

SD1->(RestArea(aAreaSd1))
SD2->(RestArea(aAreaSd2))
RestArea(aArea)

Return

Static Function isOrc(aContent, nOper)
Local lRet := .F.

IF nOper == MODEL_OPERATION_INSERT
	lRet := NVL(aContent[#"status"], "1") $ "78"
Else
	lRet := SC5->C5_STATUS $ "78"
EndIf

Return lRet

Function SmMvcToFis(oModel, cCab, cIte) 
Local aRelImp	 := MaFisRelImp("MT100", {cCab, cIte})
Local nY         := 0
Local cPrefCab   := FPrefix(cCab)
Local oCab       := oModel:GetModel(cCab + "MASTER")
Local oItem      := oModel:GetModel(cIte + "DETAIL")
Local cTipo      := oCab:GetValue(cPrefCab + "_TIPO")
Local cPessoa    := oCab:GetValue(cPrefCab + "_PESSOA")
Local cTipoCli   := IIF(cCab == "SC5", oCab:GetValue(cPrefCab + "_TIPOCLI"), Posicione("SA1", 1, cPessoa, "A1_TIPO"))
Local cUfDest    := IIF(cCab == "SC5", oCab:GetValue(cPrefCab + "_UFDEST"), oCab:GetValue(cPrefCab + "_EST"))
Local nItCount   := oItem:GetQtdLine()
Local nI
	
If MaFisFound("NF")
	MaFisEnd()
EndIf

If Type("aHeadSDE") <> "A"
	aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
EndIf

If cTipo == "1"
	cTipo := "N"
ElseIf cTipo == "2"
	cTipo := "D"
ElseIf cTipo == "3"
	cTipo := "C"
ElseIf cTipo == "4"
	cTipo := "B"
ElseIf cTipo == "6"
	cTipo := "I"
ElseIf cTipo == "7"
	cTipo := "P"
EndIf

If !MaFisFound("NF")
	MaFisIni(cPessoa, If(cTipo $ "DB", "F", "C"), cTipo, cTipoCli, aRelImp,, .T.)
	If !Empty(cUfDest)
		MafisAlt("NF_UFDEST", cUfDest)
	Endif
EndIf

For nI := 1 to nItCount
	MaFisIniLoad(nI)
	For ny := 1 To Len(aRelImp)
		If aRelImp[ny][1] == cIte
			MaFisLoad(aRelImp[ny][3], oItem:GetValue(aRelImp[ny][2], nI), nI)
		EndIf
	Next ny
	MaFisEndLoad(nI, 2)
Next

Return