#Include 'Protheus.ch'
#INCLUDE 'ISAMQry.ch'

Function SmMVCSD5()

Return

/*/{Protheus.doc} SmMovEst
Loga a movimentação de estoque
		
@param aDePara, arrat, Array de de para com os campos a serem salvos

@return Logic, Se o log foi gravado

@author thiago.santos
@since 26/10/2016
@version 1.0
/*/
Function SmLogEst(cOrign, cMovId, aDePara)
Local nSelect := Select()
Local lRet := .T.
Local nLen := Len(aDePara)
Local nI

dbSelectArea("SD5")
dbSetOrder(1)
If !Empty(cMovId)
	//Só grava o movimento se o id ainda não estiver presente na tabela
	lRet := !SMSeek(xFilial("SD5") + cMovId)
EndIf

If lRet
	RecLock("SD5", .T.)
	For nI := 1 to nLen
		SmField("D5_" + aDePara[nI, 1], aDePara[nI, 2])
	Next
	D5_FILIAL := xFilial("SD5")
	D5_ORIGEM := cOrign
	If Empty(cMovId)
		cMovId := '4' + PadL(Recno(), 13, "0")
	EndIf 
	D5_MOVID := cMovId
	MSUnlock()
EndIf

dbSelectArea(nSelect)
Return lRet

/*/{Protheus.doc} SmMovEst

Registra o log de movimentação
		
@param cAlias, character, alias da tabela de item
@param cTipo, character, tipo do movimento ("1" entrada, "2" saída)
@param dData, date, data da movimentação
@param nTpMovId, numeric, tipo da movimentação (1 - própria, 2 - filha (o movid da tabela de item será gravado como parent)

@return Logic, Se o log foi gravado

@author thiago.santos
@since 26/10/2016
@version 1.0
/*/
Function SmNFLogMV(cAlias, cTipo, dData, nQuant, nTpMovId)
Local nSelect := Select()
Local cPrf    := FPrefix(cAlias) + "_"
Local aDePara := {}
Local cMovId
Local lRet

dbSelectArea(cAlias)
_addCpLog(aDePara, cPrf, "LOCAL")
_addCpLog(aDePara, cPrf, "CODPROD")
aAdd(aDePara,{"DATA", dData})
_addCpLog(aDePara, cPrf, "LOTE")
_addCpLog(aDePara, cPrf, "DTFABRI")
_addCpLog(aDePara, cPrf, "DTVALID")
_addCpLog(aDePara, cPrf, "TES")
_addCpLog(aDePara, cPrf, "CFOP")
_addCpLog(aDePara, cPrf, "NUMSEQ")
aAdd(aDePara,{"TIPO", cTipo})
aAdd(aDePara,{"QUANT", nQuant})
_addCpLog(aDePara, cPrf, "FILORIG")
_addCpLog(aDePara, cPrf, "DOC")
_addCpLog(aDePara, cPrf, "SERIE")
_addCpLog(aDePara, cPrf, "PESSOA")
_addCpLog(aDePara, cPrf, "ITEM")
//TODO: Tratar nota de entrada de crédito
_addCpLog(aDePara, cPrf, "VALBRUT", IIf(cAlias == "SD1", "CUSTO", "VALOR"))

If nTpMovId == 1
	cMovId := cTipo + PadL((cAlias)->(Recno()), 13, "0")
Else
	aAdd(aDePara,{"PMOVID", IIF(cTipo == "1", "2", IIF(cTipo == "2", "1", "0")) + PadL((cAlias)->(Recno()), 13, "0")})
EndIf

lRet := SmLogEst(IIF(cAlias == "SD2", "InvoiceItem", "InflowInvoiceItem"), cMovId, aDePara)
dbSelectArea(nSelect)
Return lRet

Static Function _addCpLog(aDePara, cPrf, cField, cKey)
Default cKey := cField

Return aAdd(aDePara,{cKey, SmField(cPrf + cField)})

/*/{Protheus.doc} SmAtuEst
Atualiza o saldo em estoque do produto em questão, respeitando inventários posteriores ao movimento
		
@param cProduct, character, Código do produto
@param cLocal, character, Código do armazém
@param cLote, character, Código do lote
@param dDtValid, date, Data de validade
@param dDtFabri, date, Data de fabricação
@param dDtMov, date, Data do movimento
@param cNumseq, character, sequência do movimento
@param nQuant, numeric, Quantidade movimentada (negativa para saída e positiva para entrada)
@param cFilMov, character, Filial que efetuou a entrada (padrão atual)

@author thiago.santos
@since 23/11/2016
@version 1.0
/*/
Function SmAtuEst(cProduct, cLocal, cLote, dDtValid, dDtFabri, dDtMov, cNumSeq, nQuant, cFilMov)
Local lRet
Default cFilMov := xFilial("SB2")

If lRet := SMSeekSB2(cProduct, cLocal, cFilMov, cLote, dDtValid, dDtFabri)
	If HasInv(cProduct, cLocal, cLote, dDtMov, cNumSeq)
		ConOut("TESTESTESTESTE")
		SMAjusteD3(cProduct, cLocal, cLote, SB2->B2_DTVALID, SB2->B2_DTFABRI, dDtMov, cNumSeq, -nQuant, "PRESERVAR INVENTÁRIO/MOVIMENTO RETROATIVO",, cFilMov)
	Else
		RecLock("SB2",.F.)
		SB2->B2_QATU += nQuant
		MsUnlock()
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SMAjusteD3
Lança um ajuste na SD3, sem alterar saldo em estoque na SB2
		
@param cProduct, character, Código do produto
@param cLocal, character, Código do armazém
@param cLote, character, Código do lote
@param dDtValid, date, Data de validade
@param dDtFabri, date, Data de fabricação
@param dDtMov, date, Data do movimento
@param cNumseq, character, sequência do movimento
@param nQuant, numeric, Quantidade movimentada (negativa para saída e positiva para entrada)
@param cFilAnt, character, Filial que efetuou a entrada (padrão atual)

@author thiago.santos
@since 23/11/2016
@version 1.0
/*/
Function SMAjusteD3(cProduct, cLocal, cLote, dDtValid, dDtFabri, dtMov, cNumSeq, nQuant, cObserv, cDoc, cFilMov)
Local cUseLote := AllTrim(SmUseLote(SD3->D3_CODPROD))
Local cDescri  := Posicione("SB1", 1, cProduct, "B1_DESCRI")
Local aDadosLote

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera requisicao automatica               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SD3",.T.)
SD3->D3_CODPROD      := cProduct
SD3->D3_DESCRI       := cDescri
SD3->D3_CODUM        := SB1->B1_CODUM
SD3->D3_FILIAL       := xFilial("SD3", cFilMov)
SD3->D3_LOCAL        := cLocal
SD3->D3_EMISSAO      := dtMov
SD3->D3_CF        	 := IIF(nQuant < 0,"DE0","RE0")
SD3->D3_QUANT        := Abs(nQuant)
SD3->D3_CODTM        := IIF(nQuant < 0,"499","999")
SD3->D3_VALOR        := "2"
SD3->D3_NUMSEQ       := cNumSeq
SD3->D3_INVENT       := "1"
SD3->D3_OBSERV       := cObserv
If !Empty(cDoc)
	SD3->D3_DOC          := cDoc
EndIf
SD3->D3_LOTE		 := cLote
SD3->D3_DTVALID		 := dDtValid
SD3->D3_DTFABRI		 := dDtFabri

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua a gravacao dos dados do lote - Rafael Almeida ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cUseLote $ "L/F"
	aDadosLote :=  {"",;//Filial
	SD3->D3_CODPROD,;//Produto
	cUseLote,;//Tipo da rastreabilidade
	SD3->D3_EMISSAO,;//Data da movimentação
	SD3->D3_DTVALID,;//Validade
	"I",;//Tipo de movimento
	SD3->D3_QUANT,;//Quantidade
	SD3->D3_CODUM,;//Unidade de medida
	SD3->D3_DOC,;//Numero do documento
	"",;//Serie
	"",;//Pessoa
	SD3->D3_LOTE,;//Lote
	SD3->D3_LOCAL,;//Local
	SD3->D3_DTFABRI}//Data de fabricacao
EndIf

MsUnlock()

If cUseLote $ "L/F"
	SMIncLote(aDadosLote)
	aSize(aDadosLote, 0)
EndIf

Return

//Checa se já houve inventário. Isso serve para decidir se um movimento deve alterar o estoque
//ou deve ter um movimento reverso, deixando o estoque inalterado e preservando a quantidade inventariada
Static Function HasInv(cProduct, cLocal, cLote, dDtMov, cNumSeq, cFilMov)
Local lRet       := .F.

#IFDEF TOP
	lRet := SmSQlExists("SELECT * FROM SB7 WHERE " + SmSubRegFil("SB7", xFilial("SB7", cFilMov)) ;
		+	" and B7_COD=" + Any2DbStr(cProduct) ;
		+	" and B7_LOCAL=" + Any2DbStr(cLocal) ;
		+	" and B7_LOTE=" + Any2DbStr(cLote) ;
		+	" and (B7_DTPROC>" + Any2DbStr(dDtMov) ;
		+		" or (B7_DTPROC=" + Any2DbStr(dDtMov) ;
		+			" and B7_NUMSEQ>" + Any2DbStr(cNumSeq) ;
		+	"))")
#ENDIF

Return lRet