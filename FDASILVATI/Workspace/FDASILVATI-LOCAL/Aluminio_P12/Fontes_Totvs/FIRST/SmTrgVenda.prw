#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

#DEFINE POS_CODPROD 1
#DEFINE POS_DESCRI 2
#DEFINE POS_CODCAT 3
#DEFINE POS_COMISS 4
#DEFINE POS_SEGUM 5
#DEFINE POS_QUANT 6
#DEFINE POS_UNSVEN 7
#DEFINE POS_OPER 8
#DEFINE POS_PEDCLI 9
#DEFINE POS_RGCOMIS 10
#DEFINE POS_LOTE 11
#DEFINE POS_LOCAL 12
#DEFINE POS_DTVALID 13
#DEFINE POS_DTFABRI 14
#DEFINE POS_QATU 15
#DEFINE POS_TES 16
#DEFINE POS_CLASFIS 17
#DEFINE POS_CODUM 18
#DEFINE POS_PRCUNI 19
#DEFINE POS_FCICOD 20
#DEFINE POS_PRCBRUT 20
#DEFINE POS_QATU2 21

static _lazyvfold := (GetRemoteType() == -1)

/*/{Protheus.doc} SmTrgTotIt
Gatilho para gravar total do item
@author thiago.santos
@since 08/08/2016
@version 1.0

@return numeric, valor atualizado do preço
/*/
Function SmVldPrcIt(cTab, nQtd, nPrcUni)
Local lRet := POSITIVO().And. MaFisVldAlt("IT_PRCUNI", n) .And. SmDescFat()
Local cPrf := FPrefix(cTab)
Local oIte
Local aPos

If lRet
	oIte := FWModelActive()
	oIte := oIte:GetModel(cTab + "DETAIL")
	aPos := GetPos(oIte, cPrf)
	If cTab == "SC6"
		oIte:LdValueByPos(aPos[POS_PRCBRUT],0)
	EndIf
	//Não chama mafisref pois a mudança de total irá recalcular tudo o que é necessário
	MaFisRef("IT_PRCUNI","MT100", nPrcUni)
	oIte:SetValue(cPrf + "_TOTAL", SmTrgTotIt(nQtd, nPrcUni))
EndIf

Return lRet

/*/{Protheus.doc} SmTrgTotIt
Gatilho para gravar total do item
@author thiago.santos
@since 08/08/2016
@version 1.0

@return numeric, valor atualizado do preço
/*/
Function SmTrgTotIt(nQuant, nPrcUni, lNoMaFisRef)
Local nRet := Round(Round(nQuant, 4) * nPrcUni,2)

If lNoMaFisRef == nil .or. !lNoMaFisRef
	nRet := If(MaFisRef("IT_VALMERC","MT100", nRet), nRet,0)
EndIf

Return nRet

/*/{Protheus.doc} SmVldPrdIt
Gatilho para gravar total do item
@author thiago.santos
@since 08/08/2016
@version 1.0

@return numeric, valor atualizado do preço
/*/
Function SmVldPrdIt(cTab, cCodProd, cTipo, cPedCli)
Local oIte := FWModelActive()
Local cPrf := FPrefix(cTab)
Local lRet := RetCodProd(cCodProd, "M->" + cPrf + "_CODPROD")
Local aPos
Local aEstInfo
Local cAux

cCodProd := &("M->" + cPrf + "_CODPROD")

If m4m030NoVld()
	lRet := MaFisRef("IT_PRODUTO","MT100", cCodProd)
EndIf

If lRet
	lRet := IIF(cTab = "SD2", Iif(cTipo $ "1|2|4", FValProAti(,,.T.) .And. EstNegGetD(cTab),.T.), ValCodPro())
EndIf

If lRet
	oIte := oIte:GetModel(cTab + "DETAIL")
	aPos := GetPos(oIte, cPrf)
	
	oIte:LdValueByPos(aPos[POS_CODPROD], cCodProd)
	
	oIte:LdValueByPos(aPos[POS_CODUM], POSICIONE("SB1",1, cCodProd,"B1_CODUM"))
	oIte:LdValueByPos(aPos[POS_DESCRI], FindDesc(cTab))
	oIte:LdValueByPos(aPos[POS_CODCAT], Iif(SmPDV() .And. !Empty(MV_PAR09),MV_PAR09,POSICIONE("SB1",1, cCodProd,"B1_CODCATS")))
	oIte:LdValueByPos(aPos[POS_COMISS], SmTabComis(,, cTab == "SD2"))
	oIte:LdValueByPos(aPos[POS_SEGUM], POSICIONE("SB1",1, cCodProd,"B1_SEGUM"))
	oIte:LdValueByPos(aPos[POS_QUANT], 0)
	MaFisRef("IT_QUANT","MT100", 0)
	oIte:LdValueByPos(aPos[POS_UNSVEN], 0)
	If cPrf == "D2"
		oIte:LdValueByPos(aPos[POS_FCICOD], Posicione("SB1",1, cCodProd,"B1_FCICOD"))
	EndIf
	oIte:LdValueByPos(aPos[POS_OPER], Space(TamSX3(cPrf+"_OPER")[1]))
	SetNotEmpty(oIte, cPrf+"_PEDCLI", cPedCli)
	oIte:LdValueByPos(aPos[POS_RGCOMIS], M4M030RCom(IIF(cTab == "SD2", "SF2", "SC5"), cCodProd))
	//Busca todas as infos de estoque para atualizar os campos de armazém e lote
	aEstInfo := SMTrigLote(cTab, "*",  cCodProd)
	oIte:LdValueByPos(aPos[POS_LOTE], aEstInfo[1])
	oIte:LdValueByPos(aPos[POS_LOCAL], aEstInfo[2])
	oIte:LdValueByPos(aPos[POS_DTVALID], aEstInfo[3])
	oIte:LdValueByPos(aPos[POS_DTFABRI], aEstInfo[4])
	oIte:LdValueByPos(aPos[POS_QATU], aEstInfo[5])
	//Não adianta fazer os cálculos fiscais se a quantidade é zero, por isso, loadvalue na tes
	IF cTab == "SC6"
		oIte:LdValueByPos(aPos[POS_QATU2], aEstInfo[5])
		cAux := FRefTES(cCodProd,"S", IIF(Empty(M->C5_TES), MV_PAR04, M->C5_TES))
	ElseIF cTab == "SD1"
		cAux := FRefTES(cCodProd,"S", IIF(Empty(M->F1_TES), MV_PAR04, M->F1_TES))
	Else
		cAux := FRefTES(cCodProd,"S", MV_PAR08)
	EndIf
	aSize(aEstInfo, 0)
	cAux := Padr(cAux, 3)
	//mas o mafisalt da tes é executado para deixar o smallxfis atualizado
	If m4m030NoVld()
		MaFisRef("IT_TES", "MT100", cAux)
	EndIf
	If !Empty(cAux)
		oIte:LdValueByPos(aPos[POS_TES], cAux)
	EndIf
	oIte:LdValueByPos(aPos[POS_CLASFIS], POSICIONE("SB1",1, cCodProd, "B1_ORIGEM") + POSICIONE("SF4",1, cAux,"F4_SITTRIB"))
EndIf

Return lRet

/*/{Protheus.doc} SmVldPrdIt
Gatilho para gravar total do item
@author thiago.santos
@since 08/08/2016
@version 1.0

@return numeric, valor atualizado do preço
/*/
Function SmVldLoc(cTab, cCodProd, cLocal, cTipo)
Local lVazio := Vazio()
Local oIte := FWModelActive()
Local cPrf := FPrefix(cTab)
Local lRet := lVazio
Local cAux
Local aPos

If !lRet
	oIte := oIte:GetModel(cTab + "DETAIL")
	lRet := ExistCpo("SAG")
	If lRet
		If cTab == "SC6"
			lRet := RETVERIF(cLocal, cTipo) .And. VldLocal(cLocal) .And. SmSaldPvEm()
		Else
			lRet := Iif(cTipo $ "1|2|4",EstNegGetD("SD2"),.T.) .And. RETVERIF(cLocal, cTipo) .And. VldLocal(cLocal)
		EndIf
	EndIf

	If lRet
		aPos := GetPos(oIte, cPrf)
		If cTab == "SC6"
			cAux := IIF(Empty(cCodProd) .Or. GetMv("MV_INFOLOT") == 2, "", SMTrigLote(cTab, "LOTE"))
			
		Else
			cAux := IIF(Empty(cCodProd) .Or. lVazio, "", SMTrigLote(cTab, "LOTE"))
		EndIf
		oIte:SetValue(cPrf + "_LOTE", cAux)
		//oIte:LdValueByPos(aPos[POS_QATU], IIF(Empty(cLocal) .Or. Empty(cCodProd), "", SMTrigLote(cTab, "QTD")))
		If cTab == "SC6"
			oIte:LdValueByPos(aPos[POS_QATU2], oIte:GetValueByPos(aPos[POS_QATU]))
		EndIf
	EndIf
EndIf

Return lRet


/*/{Protheus.doc} SmVldQtdIt
Validação da quantidade do item
@author thiago.santos
@since 08/08/2016
@version 1.0


@return numeric, valor atualizado do preço
/*/
Function SmVldQtdIt(cTab, nQuant0, cTipo, cIteTab, cCabTab, cCodProd, cPessoa, cNFOri, lQtd2)
Local oModel := FWModelActive()
Local cPrf := FPrefix(cTab)
Local oIte := oModel:GetModel(cTab + "DETAIL")
Local lRet := .F.
Local nQuant
Local nAux
Local nPrcUni
Local aPos := GetPos(oIte, cPrf)

//Verifica qual quantidade foi digitada
If Empty(lQtd2)
	nQuant := nQuant0
Else
	nQuant := SMConvUM(cCodProd, nQuant0,"1")
	lRet := (oIte:GetValueByPos(aPos[POS_QUANT]) == nQuant)
	If !lRet
		oIte:LdValueByPos(aPos[POS_QUANT], nQuant)
	EndIf
EndIf

If !lRet
	lRet := POSITIVO() .And. MaFisRef("IT_QUANT","MT100", nQuant)

	If lRet
		lRet := IIF(cTab == "SD2", CalcPeso(2) .And. Iif(cTipo $ "1|2|4", EstNegGetD(cTab), .T.), CalcPeso(1).And.SmSaldPvEm())
	Endif
	
	If lRet
		lRet := SmDescFat() .And. TrigUnsven(cTab + "DETAIL", "M->" + cPrf + "_CODPROD","M->" + cPrf + "_QUANT", cPrf + "_UNSVEN")
	EndIf
	
	If lRet
		nAux := oIte:GetValueByPos(aPos[POS_PRCUNI])
		nPrcUni := SmIsTabCom(cTipo, cIteTab, cCabTab, cCodProd, nQuant, cPessoa, cNFOri, nAux)
		If nAux != nPrcUni
			//Carrega o preço com loadvalue para não disparar gatilhos desnecessários
			oIte:LdValueByPos(aPos[POS_PRCUNI], nPrcUni)
		EndIf
	
		//Recalcula o total
		oIte:SetValue(cPrf + "_TOTAL", SmTrgTotIt(nQuant, nPrcUni))
	EndIf
EndIf

Return lRet

Function SmVldPess(cTab, cPessoa, cTabela, cTipo)
Local lVazio := Vazio()
Local cPrf := FPrefix(cTab)
Local oModel := FWModelActive()
Local oCab := oModel:GetModel(cTab + "MASTER")
Local lRet := lVazio
Local aReferencias := {"NF_CODCLIFOR"}
Local aValues := {cPessoa}
Local cAux1, cAux2, cAux3

If !lRet
	lRet := ExistCpo("SA1") .And. GetBasNFS(cPessoa) .And. GetVRetIR(cPessoa) .And. M4010PGTPE(cPessoa,, cTabela,"M->" + cPrf + "_TABELA") .And. M4M030Ini()

	If lRet
		lRet := VldPessoaTp(cPessoa,"C", cTipo) .And. FValPesAti()
		If cPrf != "C5"
			lRet := lRet .And. !isInadi(cPessoa,, .T.)
		EndIf
	EndIf
EndIf

If lRet
	oCab:SetValue(cPrf+"_VEND1", "")
	oCab:SetValue(cPrf+"_VEND2", "")
	oCab:SetValue(cPrf+"_VEND3", "")
	oCab:SetValue(cPrf+"_PEMISS1", 0)
	oCab:SetValue(cPrf+"_PEMISS2", 0)
	oCab:SetValue(cPrf+"_PEMISS3", 0)
	oCab:SetValue(cPrf+"_PBAIXA1", 100)
	oCab:SetValue(cPrf+"_PBAIXA2", 100)
	oCab:SetValue(cPrf+"_PBAIXA3", 100)
	cTab := POSICIONE("SA1",1, cPessoa,"A1_TABELA")
	If cTab != oCab:GetValue(cPrf+"_TABELA")
		oCab:LoadValue(cPrf+"_TABELA", cTab)
		aAdd(aReferencias, "TABELA")
		aAdd(aValues, cTab)
	EndIf
	If cPrf == "C5"
		oCab:LoadValue(cPrf + "_TIPOCLI", IIF(SA1->A1_TIPO == "7", " ", SA1->A1_TIPO))
		aAdd(aReferencias, cPrf+"_TIPOCLI")
		aAdd(aValues, oCab:GetValue(cPrf+"_TIPOCLI"))
	EndIf
	oCab:SetValue(cPrf+"_COMCLI", SA1->A1_COMCLI)
	oCab:SetValue(cPrf+"_DESCPES", SA1->A1_NOME)
	SetNotEmpty(oCab, cPrf+"_TRANSP", SA1->A1_TRANSP)
	SetNotEmpty(oCab, cPrf+"_MENNOTA", SA1->A1_MENNOTA)
	SetNotEmpty(oCab, cPrf+"_MENPAD1", SA1->A1_MENPAD1)
	SetNotEmpty(oCab, cPrf+"_MENPAD2", SA1->A1_MENPAD2)
	SetNotEmpty(oCab, cPrf+"_MENPAD3", SA1->A1_MENPAD3)
	SetNotEmpty(oCab, cPrf+"_MENPAD4", SA1->A1_MENPAD4)
	SetNotEmpty(oCab, cPrf+"_MENPAD5", SA1->A1_MENPAD5)
	SetNotEmpty(oCab, cPrf+"_TPFRETE", SA1->A1_TPFRETE)
	SetNotEmpty(oCab, cPrf+"_CODANTT", SA1->A1_CODANTT)

	//Campos que precisam de SetValue
	cAux1 := SA1->A1_VENDE1
	cAux2 := SA1->A1_VENDE2
	cAux3 := SA1->A1_VENDE3
	oCab:SetValue(cPrf+"_VEND1", cAux1)
	oCab:SetValue(cPrf+"_VEND2", cAux2)
	oCab:SetValue(cPrf+"_VEND3", cAux3)
	
	If lRet .And. !lVazio
		A030VFold(aReferencias, aValues)
	EndIf
EndIf

Return lRet

//Para simplificar a chamada de loadvalues
Static Function SetNotEmpty(oCab, cField, cValue)

If !EMPTY(cValue)
	oCab:SetValue(cField, cValue)
EndIf

Return

/*/{Protheus.doc} SmVFoldLazy
Determina se as funções vfold do sm4m030 e sm4m010 são executadas em modo preguiçoso, isto é,
mudanças são acumuladas e deverão ser processadas de uma vez logo antes dos itens serem editados.
Este modo visa melhorar o desempenho de processos sem interface onde a ordem de preenchimento é
sempre cabeçalho e depois itens

@author thiago.santos
@since 08/08/2016
@version 1.0

@return numeric, valor atualizado do preço
/*/
Function SmVFoldLazy(lNewValue)
Local lRet := _lazyvfold

If PCount() == 1
	_lazyvfold := (GetRemoteType() == -1) .Or. lNewValue
EndIf

Return lRet

/*/{Protheus.doc} SmVldNF
Validação necessária quando nota estiver sendo executada
no modo preguiçoso

@author thiago.santos
@since 08/08/2016
@version 1.0

@return numeric, valor atualizado do preço
/*/
Function SmVldNF(cTab, lNoRefresh, oModel)
Local oDet
Default oModel := FWModelActive()

If MaFisFound("NF")
	If ValType(oModel) == "U"
		ConOut("************************************")
		ConOut("Erro! Sem model ativo")
		ConOut("************************************")
	ElseIf ValType(oDet := oModel:GetModel(cTab + "DETAIL")) == "U"
		ConOut("************************************")
		ConOut("Erro! Model: " + oModel:GetId())
		ConOut("************************************")
	Else
		If cTab $ "SC6|SD2"
			A030VFold() //Para garantir que qualquer valor de cabeçalho acumulado seja processado
		EndIf
	
		MaFisCanSum(.T.)
		MaFisItArred(oDet)
		MaFisAtuCab()
		MaFisCanSum(.F.)
	
		If Empty(lNoRefresh)
			If cTab $ "SC6|SD2"
				A030Refresh(_cabTab(cTab))
			ElseIf cTab == "SD1"
				M2M040RFSH(oModel)
			ElseIf cTab == "SC8"
				A230RefrMVC(oModel)
			Endif
		EndIf
	EndIf
EndIf

Return

//Retorna o nome da tabela de cabeçalho, a partir do item
Static Function _cabTab(cFilTab)
Local cRet

IF cFilTab == "SD2"
	cRet := "SF2"
ElseIf cFiltab == "SC6"
	cRet := "SC5"
ElseIf cFiltab == "SD1"
	cRet := "SF1"
ElseIf cFiltab == "SC8"
	cRet := "SC7"
Else
	SMTHROW TYPE "SERVERERROR" ERROR "Tabela " + cFilTab + " não tem tabela de cabeçalho definida"
EndIf

Return cRet

/*/{Protheus.doc} SmModelActive
Retorna o nome do modelo ativo

@author thiago.santos
@since 25/08/2016
@version 1.0

@return character, modelo ativo, ou string vazia
/*/
Function SmModelActive()
Local oModel := FWModelActive()
Local cRet   := ""

If ValType(oModel) == "O" .And. oModel:IsActive()
	cRet := oModel:GetId()
EndIf

Return cRet

/*/{Protheus.doc} SmVldDtEst
Valida a data do último movimento dos itens que movimentarão estoque

@param dData, date, Data de emissão da nota
@param oModelITE, object, Objeto de sub-modelo do item
@param cTab, character, Tabela do item
@return boolean, se a validação foi aceita

@author thiago.santos
@since 25/08/2016
@version 1.0
/*/
Function SmVldDtEst(dData, oModelITE, cTab)
Local lRet := .T.
/*
#IFDEF TOP
	Local cPrefix   := FPrefix(cTab)
	Local aCols     := oModelITE:aCols
	Local nProd     := oModelITE:GetIdField(cPrefix + "_CODPROD")
	Local cTESField := cPrefix + "_TES"
	Local nTES      := oModelITE:GetIdField(cTESField)
	Local nLocal    := oModelITE:GetIdField(cPrefix + "_LOCAL")
	Local nLote     := oModelITE:GetIdField(cPrefix + "_LOTE") 
	Local nLen      := oModelITE:GetQTDLine()
	Local aProds    := {}
	Local dLast
	Local nI
	
	For nI := 1 to nLen
		If !aTail(aCols[nI]) .And. aScan(aProds, aCols[nI, nProd] + aCols[nI, nLocal] + aCols[nI, nLote]) == 0
			If Posicione("SF4", 1, aCols[nI, nTes], "F4_ESTOQUE") == "1"
				dLast := SmPrdLastDt(aCols[nI, nProd], aCols[nI, nLocal], aCols[nI, nLote], dData)
				If !Empty(dLast) .And. dData < dLast
					SmHelp(2, "movementDateError" ;
						,	"A última movimentação do produto '" + Alltrim(aCols[nI, nProd]) + "' foi em " + DTOC(dLast) ;
						+	". O estoque deste produto só pode ser movimentado em data igual ou posterior" ;
						,	" Caso a nota precise ser lançada com emissão " + DTOC(dData) + " é preciso usar uma TES que não movimente estoque" ;
						, cTESField)
					lRet := .F.
				EndIf
				aAdd(aProds, aCols[nI, nProd] + aCols[nI, nLocal] + aCols[nI, nLote])
			EndIf
		EndIf
	Next
	aSize(aProds, 0)
#ENDIF
*/
Return lRet

/*/{Protheus.doc} SmPrdLastDt
Retorna a última data de movimentação do produto ou se houve. Só disponível para bases TOP

@param cProdId, character, código do produto
@param cLocal, character, Armazém do produto
@param cLote, character, Lote do produto
@param cProdId, character, código do produto
@param dData, date, data mínima. Não será retornada nenhuma data abaixo desta. Serve para limitar a pesquisa e não deixá-la tão custosa

@return date, Última data de movimento ou nil, caso a data não seja encontrada ou a base seja CTREE.

@author thiago.santos
@since 06/10/2016
@version 1.0
/*/
Function SmPrdLastDt(cProdId, cLocal, cLote, dData)
Local uRet
#IFDEF TOP
	Local nSelect := Select()
	Local lJustMv := Empty(dData)
	Local cSQL
	Local cConjuntion
	
	IF lJustMv
		cSQL := "SELECT 1 DT WHERE EXISTS ("
		cConjuntion := ") OR EXISTS ("
	Else
		cSQL := "SELECT MAX(DT) DT FROM ("
		cConjuntion := " UNION "
	EndIf 
	
	cSQL += "SELECT " + IIF(lJustMV, "1", "MAX(D2_EMISSAO)") +" DT FROM SD2 INNER JOIN SF4 ON "
	cSQL += SmSubRegFil("SF4",, "SD2") + " and F4_COD = D2_TES and F4_ESTOQUE = '1' INNER JOIN SF2 ON "
	cSQL += SmSubRegFil("SF2",, "SD2") + " and F2_DOC = D2_DOC and F2_SERIE = D2_SERIE and F2_STATUS != '2'" 
	cSQL += " WHERE " + SmSubRegFil("SD2", xFilial("SD2"))
	cSQL += " and D2_TIPO IN ('1', '2', '4')"
	If !lJustMv
		cSQL += " and D2_EMISSAO > " + Any2DbStr(dData)
	EndIf
	cSQL += " and D2_CODPROD = " + Any2DbStr(cProdId)
	cSQL += " and D2_LOCAL = " + Any2DbStr(cLocal)
	cSQL += " and D2_LOTE = " + Any2DbStr(cLote)
	cSQL += cConjuntion + "SELECT " + IIF(lJustMV, "1", "MAX(D1_EMISSAO)") + " DT FROM SD1 INNER JOIN SF4 ON "
	cSQL += SmSubRegFil("SF4",, "SD1") + " and F4_COD = D1_TES and F4_ESTOQUE = '1' INNER JOIN SF1 ON "
	cSQL += SmSubRegFil("SF1",, "SD1") + " and F1_DOC = D1_DOC and F1_SERIE = D1_SERIE and F1_PESSOA = D1_PESSOA"
	cSQL += " and F1_TIPO = D1_TIPO and F1_STATUS != '2'"
	cSQL += " WHERE " + SmSubRegFil("SD1", xFilial("SD1"))
	cSQL += " and D1_TIPO IN ('1', '2', '4')"
	If !lJustMv
		cSQL += " and D1_EMISSAO > " + Any2DbStr(dData)
	EndIf
	cSQL += " and D1_CODPROD = " + Any2DbStr(cProdId)
	cSQL += " and D1_LOCAL = " + Any2DbStr(cLocal)
	cSQL += " and D1_LOTE = " + Any2DbStr(cLote)
	cSQL += cConjuntion + "SELECT " + IIF(lJustMV, "1", "MAX(D3_EMISSAO)") +" DT FROM SD3 WHERE " + SmSubRegFil("SD3", xFilial("SD3"))
	If !lJustMv
		cSQL += " and D3_EMISSAO > " + Any2DbStr(dData)
	EndIf
	cSQL += " and D3_CODPROD = " + Any2DbStr(cProdId)
	cSQL += cConjuntion + "SELECT " + IIF(lJustMV, "1", "MAX(B7_DATA)") +" DT FROM SB7 WHERE " + SmSubRegFil("SB7", xFilial("SB7"))
	If !lJustMv
		cSQL += " and B7_DATA > " + Any2DbStr(dData)
	EndIf
	cSQL += " and B7_COD = " + Any2DbStr(cProdId)
	cSQL += " and B7_LOCAL = " + Any2DbStr(cLocal)
	cSQL += " and B7_LOTE = " + Any2DbStr(cLote)
	cSQL += IIF(lJustMv, ")", ") orig")
	
	SmSQLExec(cSQL)
	If SmHasResult()
		uRet := IIF(lJustMv, .T., STOD(DT))
	ElseIf lJustMv
		uRet := .F.
	EndIf

	dbCloseArea()
	dbSelectArea(nSelect)
#ENDIF

Return uRet

Static Function FindDesc(cTab)
Local cDescri := ""

If cTab == "SD2"
	cDescri := POSICIONE("SA0",1,M->D2_CODPROD + M->F2_PESSOA,"A0_NOMPROD")
Elseif cTab == "SC6"
	cDescri := POSICIONE("SA0",1,M->C6_CODPROD + M->C5_PESSOA,"A0_NOMPROD")
EndIf

If EMPTY(cDescri)
	cDescri := SB1->B1_DESCRI
EndIF
Return cDescri

Static Function GetPos(oIte, cPrf)
Local cChave  := "POSITMVC" + cPrf
Local aPos    := SmRestBuff(cChave)
Local oStruct := oIte:GetStruct()
Local aFieldList
If Empty(aPos)
	aFieldList := {		cPrf+"_CODPROD" ;
					,	cPrf+"_DESCRI" ;
					,	cPrf+"_CODCAT" ;
					,	cPrf+"_COMISS" ;
					,	cPrf+"_SEGUM" ;
					,	cPrf+"_QUANT" ;
					,	cPrf+"_UNSVEN" ;
					,	cPrf+"_OPER" ;
					,	cPrf+"_PEDCLI" ;
					,	cPrf+"_RGCOMIS" ;
					,	cPrf+"_LOTE" ;
					,	cPrf+"_LOCAL" ;
					,	cPrf+"_DTVALID" ;
					,	cPrf+"_DTFABRI" ;
					,	cPrf+"_QATU" ;
					,	cPrf+"_TES" ;
					,	cPrf+"_CLASFIS" ;
					,	cPrf+"_CODUM" ;
					,	cPrf+"_PRCUNI" ;
	}
	If cPrf == "D2"
		aAdd(aFieldList, cPrf+"_FCICOD")
	Elseif cPrf == "C6"
		aAdd(aFieldList, cPrf+"_PRCBRUT") 
		aAdd(aFieldList, cPrf+"_QATU2")
	Endif
	aPos := oStruct:GetArrayPos(aFieldList)
	SmRestBuff(cChave, aPos)
	aSize(aFieldList, 0)
EndIf

Return aPos