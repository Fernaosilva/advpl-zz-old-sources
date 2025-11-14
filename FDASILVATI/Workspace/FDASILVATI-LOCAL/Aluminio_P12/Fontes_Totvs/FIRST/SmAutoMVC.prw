#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SMMVCPROD(aInput, nOper, aContent)
Local oModel := FwLoadModel("SM2A290")

oModel:SetOperation(nOper)
oModel:Activate()

SmArr2MVC(aInput, oModel,, "Problema na importação do produto")

If !oModel:VldData()
	THROW SMErrorMVC(oModel, "Problema na importação do produto")
EndIf

oModel:CommitData()

Return

Function SMMVCCLI(aInput, nOper, aContent)
Local oModel := FwLoadModel("SMMVCCLI")

oModel:SetOperation(nOper)
oModel:Activate()

SmArr2MVC(aInput, oModel,, "Problema na importação do cliente")

If !oModel:VldData()
	THROW SMErrorMVC(oModel, "Problema na importação do cliente")
EndIf

oModel:CommitData()

Return

Function SMMVCPEDCS(aInput, nOper, aContent)
Local oModel := FwLoadModel("SM4M010")
Local oModelSEA := oModel:GetModel("SEADETAIL")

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
Private cRotina    := "Pdv"
Private lAutoMVC   := .T.

oModel:SetOperation(nOper)
oModel:Activate()

oModelSEA:SetNoInsertLine(.F.) //DESBloqueia a inclusão de linha
oModelSEA:SetNoDeleteLine(.F.) //DESBloqueia a exclusão de linha

SmArr2MVC(aInput, oModel, {|oModel, aLine, nLine| GetPedLine(oModel, aLine, nLine) }, "Problema na importação do pedido")

If !oModel:VldData()
	THROW SMErrorMVC(oModel, "Problema na importação do pedido")
EndIf

oModel:CommitData()

Return

Static Function GetPedLine(oModel, aLine, nLine)
Local nRet       := 0
Local nPos
Local nI

If oModel:GetID() == "SC6DETAIL"
	If oModel:GetQTDLine() == 1 .And. Empty(oModel:GetValue("C6_CODPROD"))
		nRet := 1
	Else
		nPos := aScan(aLine, {|aField| aField[1] == "C6_ITEM"})
		If nPos > 0
			For nI := 1 To oModel:GetQtdLine()
				If oModel:GetValue("C6_ITEM", nI) == aLine[nPos, 2]
					nRet := nI
					Exit
				EndIf
			Next
		EndIf
	EndIf
ElseIf oModel:GetID() == "SEADETAIL"
	If oModel:GetQTDLine() == 1
		oModel:DeleteLine()
	Else
		nPos := aScan(aLine, {|aField| aField[1] == "EA_PARCELA"})
		If nPos > 0
			For nI := 2 To oModel:GetQtdLine()
				If oModel:GetValue("EA_PARCELA", nI) == aLine[nPos, 2]
					nRet := nI
					Exit
				EndIf
			Next
		EndIf
	EndIf
EndIf

Return nRet

Function SmAutoMVC()

Return Type("lAutoMVC") == "L" .And. lAutoMVC