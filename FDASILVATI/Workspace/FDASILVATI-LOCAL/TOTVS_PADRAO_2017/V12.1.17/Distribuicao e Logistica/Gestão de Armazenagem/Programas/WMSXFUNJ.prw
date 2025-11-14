#INCLUDE "PROTHEUS.CH"
#INCLUDE "WMSXFUNJ.CH"
/*
+---------+--------------------------------------------------------------------+
|Função   | WMSXFUNJ - Funções WMS Integração com Requisição Produção          |
+---------+--------------------------------------------------------------------+
|Objetivo | Deverá agrupar todas as funções que serão utilizadas em            |
|         | integrações que estejam relacionadas com o proceso de requisição   |
|         | de estoque para atender os processos de produção.                  |
|         | Validações, Geração, Baixa, Estorno...                             |
+---------+--------------------------------------------------------------------+
*/

#define WMSXFUNJ01 "WMSXFUNJ01"
#define WMSXFUNJ02 "WMSXFUNJ02"

//------------------------------------------------------------------------------
// Valida se o endereço utilizado é do tipo produção
//------------------------------------------------------------------------------
Function Wms650End(cArmazem,cEndereco)
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := GetNextAlias()

	cQuery := "SELECT SBE.BE_LOCALIZ"
	cQuery +=  " FROM "+RetSqlName('SBE')+" SBE"
	cQuery += " INNER JOIN "+RetSqlName('DC8')+" DC8"
	cQuery +=    " ON DC8.DC8_FILIAL = '"+xFilial('DC8')+"'"
	cQuery +=   " AND DC8.DC8_CODEST = SBE.BE_ESTFIS"
	cQuery +=   " AND DC8.DC8_TPESTR = '7'"
	cQuery +=   " AND DC8.D_E_L_E_T_ = ' '"
	cQuery += " WHERE SBE.BE_FILIAL  = '"+xFilial('SBE')+"'"
	cQuery +=   " AND SBE.BE_LOCAL   = '"+cArmazem+"'"
	cQuery +=   " AND SBE.BE_LOCALIZ = '"+cEndereco+"'"
	cQuery +=   " AND SBE.D_E_L_E_T_ = ' '"
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	lRet := (cAliasQry)->(!Eof())
	(cAliasQry)->(DbCloseArea())

	If !lRet
		WmsMessage(STR0001,WMSXFUNJ01,,,,STR0002) //"Quando integrado ao WMS não é possível utilizar endereços diferentes do tipo produção."##"Outro tipo de endereço poderá ser escolhido no WMS quando efetuado o atendimento das requisições."
	EndIf

RestArea(aAreaAnt)
Return lRet

//------------------------------------------------------------------------------
// Realiza a baixa das requisições do WMS no apontamento da produção
//------------------------------------------------------------------------------
Function WmsBaixaReq(nRecSD3)
Local aAreaAnt := GetArea()
Local aAreaSD3 := SD3->(GetArea())
Local lRet     := .T.
Local lEmpenho := .F.
Local lRastro  := .F.
Local lSubLot  := .F.
Local cQuery   := ""
Local cAliasSDC:= ""
Local cAliasD14:= ""
Local cNumSeq  := ""
Local cProduto := ""
Local cArmazem := ""
Local cLoteCtl := ""
Local cNumLote := ""
Local cOp      := ""
Local cTrt     := ""
Local cDoc     := ""
Local cPrdCmp  := ""
Local nQtMult  := 0
Local nQtdReq  := 0
Local nQtdBaixa:= 0
Local nI       := 0
Local nQuant   := 0
Local nQuant2  := 0
Local aProduto := {}
Local aTamSx3  := {}
Local oEstEnder:= WMSDTCEstoqueEndereco():New()
Local oProdComp:= oEstEnder:oProdLote:oProduto:oProdComp

	SD3->(MsGoTo(nRecSD3))
	cNumSeq  := SD3->D3_NUMSEQ
	cProduto := SD3->D3_COD
	cArmazem := SD3->D3_LOCAL
	cLoteCtl := SD3->D3_LOTECTL
	cNumLote := SD3->D3_NUMLOTE
	cOp      := SD3->D3_OP
	cTrt     := SD3->D3_TRT
	cDoc     := SD3->D3_DOC
	nQuant   := SD3->D3_QUANT
	nQuant2  := SD3->D3_QTSEGUM
	lRastro  := Rastro(cProduto)
	lSubLot  := Rastro(cProduto,"S")

	cQuery := "SELECT SDC.R_E_C_N_O_ RECNOSDC,"
	cQuery += " SDC.DC_IDDCF,"
	cQuery += " SDC.DC_LOCALIZ,"
	If (lRastro .And. Empty(cLoteCtl)) .Or.  (lSubLot .And. Empty(cNumLote))
		cQuery += " SD5.D5_LOTECTL LOTECTL,"
		cQuery += " SD5.D5_NUMLOTE NUMLOTE,"
		cQuery += " SD5.D5_QUANT QUANT"
	Else
		cQuery += " SDC.DC_LOTECTL LOTECTL,"
		cQuery += " SDC.DC_NUMLOTE NUMLOTE,"
		cQuery += " SDC.DC_QUANT QUANT"
	EndIf
	cQuery += " FROM "+RetSqlName("SDC")+" SDC"
	If (lRastro .And. Empty(cLoteCtl)) .Or.  (lSubLot .And. Empty(cNumLote))
		cQuery += " INNER JOIN "+RetSqlName("SD5")+" SD5"
		cQuery += " ON SD5.D5_FILIAL = '"+xFilial("SD5")+"'"
		cQuery += " AND SD5.D5_OP = SDC.DC_OP"
		cQuery += " AND SD5.D5_NUMSEQ = '"+cNumSeq+"'"
		cQuery += " AND SD5.D5_PRODUTO = SDC.DC_PRODUTO"
		cQuery += " AND SD5.D_E_L_E_T_ = ' '"
	EndIf
	cQuery += " WHERE SDC.DC_FILIAL = '"+xFilial("SDC")+"'"
	cQuery += " AND SDC.DC_PRODUTO = '"+cProduto+"'"
	cQuery += " AND SDC.DC_LOCAL = '"+cArmazem+"'"
	If lRastro .And. !Empty(cLoteCtl)
		cQuery += " AND SDC.DC_LOTECTL = '"+cLoteCtl+"'"
	EndIf
	If lSubLot .And. !Empty(cNumLote)
		cQuery += " AND SDC.DC_NUMLOTE = '"+cNumLote+"'"
	EndIf
	cQuery += " AND SDC.DC_OP = '"+cOp+"'"
	cQuery += " AND SDC.DC_TRT = '"+cTrt+"'"
	cQuery += " AND SDC.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasSDC := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSDC,.F.,.T.)
	aTamSx3 := TamSx3("DC_QUANT"); TcSetField( cAliasSDC,'QUANT','N',aTamSx3[1],aTamSx3[2])
	Do While lRet .And. (cAliasSDC)->(!Eof())
		// Indica se irá retirar o empenho do endereço reservado para a requisição
		lEmpenho := !Empty((cAliasSDC)->DC_LOCALIZ)

		// Quantidade da requisição para consimir do(s) endereço(s)
		If (lRastro .And. Empty(cLoteCtl)) .Or.  (lSubLot .And. Empty(cNumLote))
			nQtdReq := (cAliasSDC)->QUANT
		Else
			nQtdReq := Min((cAliasSDC)->QUANT,nQuant)
		EndIf

		// Baixa a quantidade do empenho SDC que antes era realizado pela função MovLote()
		// A baixa é realizada neste ponto devido a geração da SDC por endereço do WMS, no qual divide
		// a quantidade empenha por endereço escolhido pelo WMS
		SDC->(MsGoto((cAliasSDC)->RECNOSDC))
		RecLock("SDC",.F.)
		SDC->DC_QUANT   -= Min(SDC->DC_QUANT  ,nQuant)
		SDC->DC_QTSEGUM -= Min(SDC->DC_QTSEGUM,nQuant2)
		SDC->(MsUnlock())

		// Busca a estrutura do produto no WMS
		oProdComp:ClearData()
		oProdComp:SetProduto(cProduto)
		oProdComp:SetPrdOri(cProduto)
		oProdComp:EstProduto()
		aProduto := oProdComp:GetArrProd()

		For nI := 1 To Len(aProduto)
			cPrdCmp := aProduto[nI][1]
			nQtMult := aProduto[nI][2]
			nQtdReq := (nQtdReq * nQtMult)

			cQuery := "SELECT D14.D14_LOCAL,"
			cQuery +=       " D14.D14_ENDER,"
			cQuery +=       " D14.D14_PRODUT,"
			cQuery +=       " D14.D14_PRDORI,"
			cQuery +=       " D14.D14_LOTECT,"
			cQuery +=       " D14.D14_NUMLOT,"
			cQuery +=       " D14.D14_NUMSER,"
			cQuery +=       " D14.D14_DTVALD,"
			cQuery +=       " SUM(D14.D14_QTDEST"+ Iif(!lEmpenho," - (D14.D14_QTDSPR  + D14.D14_QTDBLQ + D14.D14_QTDEMP)", "")+") D14_QTDEST"
			cQuery +=  " FROM "+RetSqlName("D14")+" D14"
			cQuery += " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
			cQuery +=   " AND D14.D14_LOCAL = '"+cArmazem+"'"
			cQuery +=   " AND D14.D14_PRODUT = '"+cPrdCmp+"'"
			cQuery +=   " AND D14.D14_PRDORI = '"+cProduto+"'"
			If !Empty((cAliasSDC)->LOTECTL)
				cQuery += " AND D14.D14_LOTECT = '"+(cAliasSDC)->LOTECTL+"'"
			EndIf
			If !Empty((cAliasSDC)->NUMLOTE)
				cQuery += " AND D14.D14_NUMLOT = '"+(cAliasSDC)->NUMLOTE+"'"
			EndIf
			If !Empty((cAliasSDC)->DC_LOCALIZ)
				cQuery += " AND D14.D14_ENDER = '"+(cAliasSDC)->DC_LOCALIZ+"'"
			Else
				cQuery += " AND EXISTS ( SELECT 1"
				cQuery +=                " FROM "+RetSqlName("DC8")+" DC8"
				cQuery +=               " WHERE DC8.DC8_FILIAL = '"+xFilial("DC8")+"'"
				cQuery +=                 " AND DC8.DC8_CODEST = D14.D14_ESTFIS"
				cQuery +=                 " AND DC8.DC8_TPESTR = '7'" // Somente endereços de produção
				cQuery +=                 " AND DC8.D_E_L_E_T_ = ' ')"
			EndIf
			cQuery +=   " AND D14.D_E_L_E_T_ = ' '"
			cQuery += " GROUP BY D14.D14_LOCAL,"
			cQuery +=          " D14.D14_ENDER,"
			cQuery +=          " D14.D14_PRODUT,"
			cQuery +=          " D14.D14_PRDORI,"
			cQuery +=          " D14.D14_LOTECT,"
			cQuery +=          " D14.D14_NUMLOT,"
			cQuery +=          " D14.D14_NUMSER,"
			cQuery +=          " D14.D14_DTVALD"
			cQuery += " ORDER BY D14.D14_ENDER,"
			cQuery +=          " D14.D14_LOTECT,"
			cQuery +=          " D14.D14_NUMLOT,"
			cQuery +=          " D14.D14_NUMSER,"
			cQuery +=          " D14.D14_DTVALD"
			cQuery := ChangeQuery(cQuery)
			cAliasD14 := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD14,.F.,.T.)
			TcSetField( cAliasD14,'D14_DTVALD','D')
			aTamSx3 := TamSx3("D14_QTDEST"); TcSetField( cAliasD14,'D14_QTDEST','N',aTamSx3[1],aTamSx3[2])
			Do While lRet .And. (cAliasD14)->(!Eof()) .And. QtdComp(nQtdReq) > 0
				// Rateio da quantidade entre os endereços disponíveis
				If QtdComp(nQtdReq) < QtdComp((cAliasD14)->D14_QTDEST)
					nQtdBaixa := nQtdReq
				Else
					nQtdBaixa := (cAliasD14)->D14_QTDEST
				EndIf
				nQtdReq -= nQtdBaixa

				// Inicialia objeto
				oEstEnder:ClearData()
				// Informações do endereço
				oEstEnder:oEndereco:SetArmazem((cAliasD14)->D14_LOCAL)
				oEstEnder:oEndereco:SetEnder((cAliasD14)->D14_ENDER)
				oEstEnder:oEndereco:LoadData()
				// Informações do produto
				oEstEnder:oProdLote:SetPrdOri((cAliasD14)->D14_PRDORI)
				oEstEnder:oProdLote:SetProduto((cAliasD14)->D14_PRODUT)
				oEstEnder:oProdLote:SetLoteCtl((cAliasD14)->D14_LOTECT)
				oEstEnder:oProdLote:SetNumLote((cAliasD14)->D14_NUMLOT)
				oEstEnder:oProdLote:SetDtValid((cAliasD14)->D14_DTVALD)
				oEstEnder:oProdLote:SetNumSer((cAliasD14)->D14_NUMSER)
				oEstEnder:oProdLote:LoadData()
				// Seta o bloco de código para informações do documento para o Kardex
				oEstEnder:SetBlkDoc({|oMovEstEnd|;
					oMovEstEnd:SetOrigem("SC2"),;
					oMovEstEnd:SetDocto(cDoc),;
					oMovEstEnd:SetSerie(""),;
					oMovEstEnd:SetCliFor(""),;
					oMovEstEnd:SetLoja(""),;
					oMovEstEnd:SetNumSeq(cNumSeq),;
					oMovEstEnd:SetIdDCF((cAliasSDC)->DC_IDDCF);
				})
				// Seta o bloco de código para informações do movimento para o Kardex
				oEstEnder:SetBlkMov({|oMovEstEnd|;
					oMovEstEnd:SetIdMovto(""),;
					oMovEstEnd:SetIdOpera(""),;
					oMovEstEnd:SetIdUnit("");
				})
				oEstEnder:SetQuant(nQtdBaixa)
				lRet := oEstEnder:UpdSaldo('999',.T./*lEstoque*/,.F./*lEntPrev*/,.F./*lSaiPrev*/,lEmpenho,.F./*lBloqueio*/,.F./*lEmpPrev*/,.T./*lMovEstEnd*/)

				(cAliasD14)->(dbSkip())
			EndDo
			(cAliasD14)->(dbCloseArea())
		Next nI

		(cAliasSDC)->(dbSkip())
	EndDo
	(cAliasSDC)->(dbCloseArea())

oEstEnder:Destroy()
RestArea(aAreaSD3)
RestArea(aAreaAnt)
Return lRet

//------------------------------------------------------------------------------
// Gera ou estorna um empenho no WMS a partir de uma requisição de estoque
//------------------------------------------------------------------------------
Function WmsEmpReq(cOrigem,cProduto,cArmazem,nQuant,cEndereco,cLoteCtl,cNumLote,cNumSerie,cOp,cTrt,cIdDCF,cIdUnitiz,lEstorno,lCriaSDC,lEmpD14)
Local lRet      := .T.
Local oEstEnder := Nil

Default cNumSerie := ""
Default cOp       := ""
Default cTrt      := ""
Default cIdDCF    := ""
Default cIdUnitiz := ""
Default lEstorno  := .F.
Default lCriaSDC  := .F.

	// Se for um estorno e for vazio o endereço, deve buscar os endereços no WMS
	If lEstorno .And. Empty(cEndereco)
		lRet := EstEmpReq(cOrigem,cProduto,cArmazem,nQuant,cLoteCtl,cNumLote,cOp,cTrt)
	Else
		If lEmpD14 == Nil
			lEmpD14 := !Empty(cEndereco)

			If lEmpD14 .And. Rastro(cProduto)
				lEmpD14 := !Empty(cLoteCtl)
			EndIf

			If lEmpD14 .And. Rastro(cProduto,"S")
				lEmpD14 := !Empty(cNumLote)
			EndIf
		EndIf

		oEstEnder := WMSDTCEstoqueEndereco():New()
		oEstEnder:oEndereco:SetArmazem(cArmazem)
		oEstEnder:oEndereco:SetEnder(cEndereco)
		oEstEnder:oProdLote:SetArmazem(cArmazem) // Armazem
		oEstEnder:oProdLote:SetPrdOri(cProduto)  // Produto Origem - Componente
		oEstEnder:oProdLote:SetProduto(cProduto) // Produto Principal
		oEstEnder:oProdLote:SetLoteCtl(cLoteCtl) // Lote do produto principal que deverá ser o mesmo no componentes
		oEstEnder:oProdLote:SetNumLote(cNumLote) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
		oEstEnder:oProdLote:SetNumSer(cNumSerie)
		oEstEnder:SetIdUnit(cIdUnitiz)
		oEstEnder:SetQuant(nQuant)

		If !(lRet := oEstEnder:GeraEmpReq(cOrigem,cOp,cTrt,cIdDCF,lEstorno,lCriaSDC,lEmpD14))
			WmsMessage(oEstEnder:GetErro(),WMSXFUNJ02,1)
		EndIf
	EndIf
Return lRet

//------------------------------------------------------------------------------
// Função que busca os empenhos por endereço quando for WMS
//------------------------------------------------------------------------------
Static Function EstEmpReq(cOrigem,cProduto,cArmazem,nQuant,cLoteCtl,cNumLote,cOp,cTrt)
Local lRet      := .T.
Local nSaldo    := nQuant
Local cSeekLoc  := ""

	SDC->(DbSetOrder(2))
	If SDC->(DbSeek(cSeekLoc:=xFilial("SDC")+cProduto+cArmazem+cOp+cTrt+cLoteCtl+cNumLote))
		Do While lRet .And. SDC->(!Eof()) .And. SDC->DC_FILIAL+SDC->DC_PRODUTO+SDC->DC_LOCAL+SDC->DC_OP+SDC->DC_TRT+SDC->DC_LOTECTL+SDC->DC_NUMLOTE == cSeekLoc .And. QtdComp(nSaldo) > 0
			nQuant := Min(SDC->DC_QUANT,nSaldo)
			nSaldo -= nQuant
			lRet := WmsEmpReq(cOrigem,cProduto,cArmazem,nQuant,SDC->DC_LOCALIZ,cLoteCtl,cNumLote,SDC->DC_NUMSERI,cOp,cTrt,SDC->DC_IDDCF,/*cIdUnitiz*/,.T.,.T.)
			SDC->(DbSkip())
		EndDo
	EndIf
Return lRet

//------------------------------------------------------------------------------
// Efetua a divisão da SD4 e gera empenho para a nova sequencia gerada
//------------------------------------------------------------------------------
Function WmsDivSD4(cProduto,cArmazem,cOp,cTrt,cLoteCtl,cNumLote,cNumSerie,nQuant,nQuant2UM,cEndereco,cIdDCF,lGeraEmp,nRecnoSD4,cTrtSD4,nNewRecno,lEmpNew)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasSD4  := "SD4"
Local nCnt       := 0
Local aCopySD4   := {}
Local nQtdEmp    := 0
Local nQtdEmp2UM := 0
Local lQuery     := .T.
Local dDtValid   := CtoD('  /  /  ')

Default cProduto   := Space(TamSx3("D4_COD")[1])
Default cArmazem   := Space(TamSx3("D4_LOCAL")[1])
Default cOp        := Space(TamSx3("D4_OP")[1])
Default cTrt       := Space(TamSx3("D4_TRT")[1])
Default cLoteCtl   := Space(TamSx3("D4_LOTECTL")[1])
Default cNumLote   := Space(TamSx3("D4_NUMLOTE")[1])
Default cNumSerie  := Space(TamSx3("DC_NUMSERI")[1])
Default cIdDCF     := ''
Default nQuant2UM  := ConvUM(cProduto, nQuant, 0, 2)
Default lGeraEmp   := .T.
Default nRecnoSD4  := 0
Default cTrtSD4    := ''
Default nNewRecno  := SD4->(Recno())
Default lEmpNew    := .T.

	If nRecnoSD4 == 0
		cQuery := "SELECT SD4.D4_TRT, SD4.R_E_C_N_O_ RECNOSD4"
		cQuery +=  " FROM "+RetSqlName("SD4")+" SD4"
		cQuery += " WHERE SD4.D4_FILIAL = '"+xFilial("SD4")+"'"
		cQuery +=   " AND SD4.D4_COD = '"+cProduto+"'"
		cQuery +=   " AND SD4.D4_OP = '"+cOp+"'"
		cQuery +=   " AND SD4.D4_TRT = '"+cTrt+"'"
		cQuery +=   " AND SD4.D4_LOCAL = '"+cArmazem+"'"
		If !Empty(cLoteCtl)
			cQuery += " AND (SD4.D4_LOTECTL = '"+Space(TamSx3("D4_LOTECTL")[1])+"' OR SD4.D4_LOTECTL = '"+cLoteCtl+"')"
		EndIf
		If !Empty(cNumLote)
			cQuery += " AND (SD4.D4_NUMLOTE = '"+Space(TamSx3("D4_NUMLOTE")[1])+"' OR SD4.D4_NUMLOTE = '"+cNumLote+"')"
		EndIf
		If !Empty(cIdDCF)
			cQuery += " AND SD4.D4_IDDCF = '"+cIdDCF+"'"
		EndIf
		cQuery +=    " AND SD4.D_E_L_E_T_ = ' '"
		cQuery +=  " ORDER BY SD4.D4_TRT"
		cQuery := ChangeQuery(cQuery)
		cAliasSD4  := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSD4,.F.,.T.)
	Else
		lQuery := .F.
	EndIf
	
	DbSelectArea('SB8')
	SB8->(DbSetOrder(3)) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
	If SB8->(DbSeek(xFilial('SB8')+cProduto+cArmazem+cLoteCtl+cNumLote))
		dDtValid := SB8->B8_DTVALID
	EndIf
	
	SDC->(dbSetOrder(2))
	While lRet .And. (cAliasSD4)->(!Eof()) .And. QtdComp(nQuant) > 0
		If lQuery
			nRecnoSD4 := (cAliasSD4)->RECNOSD4
		EndIf
		SD4->(DbGoTo(nRecnoSD4))
		RecLock("SD4", .F.)
		//-- Verifica se a quantidade liberada nesta sequencia é menor ou igual ao solicitado
		nQtdEmp    := SD4->D4_QUANT
		nQtdEmp2UM := SD4->D4_QTSEGUM
		If QtdComp(nQtdEmp) <= QtdComp(nQuant)
			cTrtSD4   := SD4->D4_TRT
			nNewRecno := SD4->(Recno())
			//-- Só liberar esta sequencia da SD4, não há o que dividir
			SD4->D4_IDDCF  := cIdDCF
			If SD4->D4_LOTECTL <> cLoteCtl
				SD4->D4_LOTECTL := cLoteCtl
				SD4->D4_NUMLOTE := cNumLote
				SD4->D4_DTVALID := dDtValid
			EndIf
			SD4->(MsUnlock())
			// Se deve gerar empenho, neste caso sempre gera o empenho para a sequencia atual
			If lGeraEmp
				lRet := WmsAtuSDC("SC2",cOp,cTrt,/*cPedido*/,/*cItem*/,/*cSeqSC9*/,cProduto,cLoteCtl,cNumLote,cNumSerie,nQtdEmp,nQtdEmp2UM,cArmazem,cEndereco,cIdDCF,2,.F.)
			EndIf
		Else
			nQtdEmp    := Min(nQtdEmp,nQuant)
			nQtdEmp2UM := ConvUM(cProduto, nQtdEmp, 0, 2)
			// Efetua cópia da SD4
			For nCnt := 1 To SD4->(FCount())
				AAdd(aCopySD4, SD4->(FieldGet(nCnt)))
			Next nCnt
			// Se não empenha o novo, deve atualizar o registro atual
			If !lEmpNew
				SD4->D4_QUANT   := nQtdEmp
				SD4->D4_QTSEGUM := nQtdEmp2UM
				SD4->D4_QTDEORI := nQtdEmp
				SD4->D4_IDDCF   := cIdDCF
				If SD4->D4_LOTECTL <> cLoteCtl
					SD4->D4_LOTECTL := cLoteCtl
					SD4->D4_NUMLOTE := cNumLote
					SD4->D4_DTVALID := dDtValid
				EndIf
			// Só diminui do registro atual a quantidade a ser empenhada
			Else
				SD4->D4_QTDEORI -= nQtdEmp
				SD4->D4_QUANT   -= nQtdEmp
				SD4->D4_QTSEGUM -= nQtdEmp2UM
			EndIf
			SD4->(MsUnlock())
			// Se deve gerar empenho e não é para a nova sequencia, empenha a atual
			If lGeraEmp .And. !lEmpNew
				lRet := WmsAtuSDC("SC2",cOp,cTrt,/*cPedido*/,/*cItem*/,/*cSeqSC9*/,cProduto,cLoteCtl,cNumLote,cNumSerie,nQtdEmp,nQtdEmp2UM,cArmazem,cEndereco,cIdDCF,2)
			EndIf
			If lRet
				//-- Pega a sequencia máxima da SD4
				cTrtSD4 := MaxTrtSD4(cOp,cProduto)
				cTrtSD4 := Soma1(cTrtSD4)

				RecLock("SD4", .T.)
				For nCnt := 1 To Len(aCopySD4)
					FieldPut(nCnt, aCopySD4[nCnt])
				Next nCnt
				SD4->D4_TRT := cTrtSD4
				// Se empenha o novo, deve atualizar o registro novo
				If lEmpNew
					SD4->D4_QTDEORI := nQtdEmp
					SD4->D4_QUANT   := nQtdEmp
					SD4->D4_QTSEGUM := nQtdEmp2UM
					SD4->D4_IDDCF   := cIdDCF
					If SD4->D4_LOTECTL <> cLoteCtl
						SD4->D4_LOTECTL := cLoteCtl
						SD4->D4_NUMLOTE := cNumLote
						SD4->D4_DTVALID := dDtValid
					EndIf
				Else
					SD4->D4_QTDEORI -= nQtdEmp
					SD4->D4_QUANT   -= nQtdEmp
					SD4->D4_QTSEGUM -= nQtdEmp2UM
				EndIf
				nNewRecno := SD4->(Recno())
				SD4->(MsUnlock())
				//-- Deve gerar o empenho para a quantidade dividida
				If lGeraEmp .And. lEmpNew
					lRet := WmsAtuSDC("SC2",cOp,cTrtSD4,/*cPedido*/,/*cItem*/,/*cSeqSC9*/,cProduto,cLoteCtl,cNumLote,cNumSerie,nQtdEmp,nQtdEmp2UM,cArmazem,cEndereco,cIdDCF,2)
				EndIf
			EndIf
		EndIf
		nQuant -= nQtdEmp
		If !lQuery
			Exit
		Else
			(cAliasSD4)->(DbSkip())
		EndIf
	EndDo
	If lQuery
		(cAliasSD4)->(DbCloseArea())
	EndIf
	RestArea(aAreaAnt)
Return lRet
//------------------------------------------------------------------------------
// Retorna o saldo das requisições no WMS no estorno do apontamento da OP
//------------------------------------------------------------------------------
Function WmsEstReq(nRecSD3)
Local aAreaAnt := GetArea()
Local aAreaSD3 := SD3->(GetArea())
Local lRet     := .T.
Local lRastro  := .F.
Local lSubLot  := .F.
Local lEmpenho := .F.
Local cQuery   := ""
Local cAliasD13:= ""
Local cAliasSDC:= ""
Local cNumSeq  := ""
Local cDoc     := ""
Local cOp      := ""
Local cTrt     := ""
Local cProduto := ""
Local cLoteCtl := ""
Local cNumLote := ""
Local cTipoLote:= ""
Local aProduto := {}
Local aTamSX3  := {}
Local oEstEnder:= WMSDTCEstoqueEndereco():New()
Local oProdComp:= oEstEnder:oProdLote:oProduto:oProdComp

	SD3->(MsGoTo(nRecSD3))
	cNumSeq := SD3->D3_NUMSEQ
	cDoc    := SD3->D3_DOC
	cOp     := SD3->D3_OP
	cTrt    := SD3->D3_TRT
	cProduto:= SD3->D3_COD
	cLoteCtl:= SD3->D3_LOTECTL
	cNumLote:= SD3->D3_NUMLOTE
	lRastro := Rastro(SD3->D3_COD); Iif(lRastro,cTipoLote := "L",)
	lSubLot := Rastro(SD3->D3_COD,"S"); Iif(lSubLot,cTipoLote := "S",)

	// Busca as movimentações do kardex quando realizado a baixa
	cQuery := "SELECT D13_TM,"
	cQuery +=       " D13_LOCAL,"
	cQuery +=       " D13_ENDER,"
	cQuery +=       " D13_PRODUT,"
	cQuery +=       " D13_PRDORI,"
	cQuery +=       " D13_LOTECT,"
	cQuery +=       " D13_NUMLOT,"
	cQuery +=       " D13_NUMSER,"
	cQuery +=       " D13_QTDEST,"
	cQuery +=       " D13_QTDES2,"
	cQuery +=       " D13_ORIGEM,"
	cQuery +=       " D13_DOC,"
	cQuery +=       " D13_SERIE,"
	cQuery +=       " D13_CLIFOR,"
	cQuery +=       " D13_LOJA,"
	cQuery +=       " D13_NUMSEQ,"
	cQuery +=       " D13_IDDCF,"
	cQuery +=       " D13_IDMOV,"
	cQuery +=       " D13_IDOPER,"
	cQuery +=       " D13_IDUNIT"
	cQuery +=  " FROM "+RetSqlName("D13")
	cQuery += " WHERE D13_FILIAL = '"+xFilial("D13")+"'"
	cQuery +=   " AND D13_NUMSEQ = '"+cNumSeq+"'"
	cQuery +=   " AND D13_DOC = '"+cDoc+"'"
	cQuery +=   " AND D13_PRODUT = '"+cProduto+"'"
	If !Empty(cLoteCtl)
		cQuery += " AND D13_LOTECT = '"+cLoteCtl+"'"
	EndIf
	If !Empty(cNumLote)
		cQuery += " AND D13_NUMLOT = '"+cNumLote+"'"
	EndIf
	cQuery +=   " AND D13_TM >= '500'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cAliasD13 := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD13,.F.,.T.)
	aTamSX3 := TamSx3("D14_QTDEST"); TcSetField( cAliasD13,'D13_QTDEST','N',aTamSx3[1],aTamSx3[2])
	aTamSX3 := TamSx3("D13_QTDES2"); TcSetField( cAliasD13,'D13_QTDES2','N',aTamSx3[1],aTamSx3[2])
	Do While lRet .And. (cAliasD13)->(!Eof())
		// Retorna o registro de empenho SDC caso houve
		cQuery := "SELECT R_E_C_N_O_ RECNOSDC"
		cQuery +=  " FROM "+RetSqlName("SDC")
		cQuery += " WHERE DC_FILIAL = '"+xFilial("SDC")+"'"
		cQuery +=   " AND DC_PRODUTO = '"+(cAliasD13)->D13_PRODUT+"'"
		cQuery +=   " AND DC_LOCAL = '"+(cAliasD13)->D13_LOCAL+"'"
		cQuery +=   " AND DC_OP = '"+cOp+"'"
		cQuery +=   " AND DC_TRT = '"+cTrt+"'"
		If !Empty((cAliasD13)->D13_LOTECT)
			cQuery += " AND DC_LOTECTL = '"+(cAliasD13)->D13_LOTECT+"'"
		EndIf
		If !Empty((cAliasD13)->D13_NUMLOT)
			cQuery += " AND DC_NUMLOTE = '"+(cAliasD13)->D13_NUMLOT+"'"
		EndIf
		cQuery +=   " AND DC_LOCALIZ = '"+(cAliasD13)->D13_ENDER+"'"
		cQuery +=   " AND DC_NUMSERI = '"+(cAliasD13)->D13_NUMSER+"'"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		cAliasSDC := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSDC,.F.,.T.)
		If (lEmpenho := (cAliasSDC)->(!Eof()))
			SDC->(MsGoto((cAliasSDC)->RECNOSDC))
			RecLock("SDC",.F.)
			SDC->DC_QUANT   += (cAliasD13)->D13_QTDEST
			SDC->DC_QTSEGUM += (cAliasD13)->D13_QTDES2
			SDC->(MsUnlock())
		EndIf
		(cAliasSDC)->(dbCloseArea())

		If lRastro
			// Estorna a movimentação do Lote/Sub-Lote
			EstornaSD5(cTipoLote,;
				(cAliasD13)->D13_PRODUT,;
				(cAliasD13)->D13_LOCAL,;
				(cAliasD13)->D13_LOTECT,;
				(cAliasD13)->D13_NUMLOT,;
				(cAliasD13)->D13_NUMSEQ,;
				lEmpenho,;
				Nil/*lBxQtdClass*/,;
				(cAliasD13)->D13_TM,;
				Nil/*nQuantPMax*/,;
				(cAliasD13)->D13_QTDEST,;
				Nil/*cAliasOri*/,Nil/*cCliFor*/,Nil/*cLoja*/,(cAliasD13)->D13_DOC,Nil/*cSerie*/)

			If lEmpenho
				// Retorna o empenho SB2 caso houver SDC
				SB2->(dbSetOrder(1))
				SB2->(dbSeek(xFilial("SB2")+(cAliasD13)->D13_PRODUT+(cAliasD13)->D13_LOCAL))
				GravaB2Emp("+",(cAliasD13)->D13_QTDEST,,.F./*lPedido*/,(cAliasD13)->D13_QTDES2)
			EndIf
		EndIf

		// Retorna o saldo das requisições no endereço de produção
		// Inicialia objeto
		oEstEnder:ClearData()
		// Informações do endereço
		oEstEnder:oEndereco:SetArmazem((cAliasD13)->D13_LOCAL)
		oEstEnder:oEndereco:SetEnder((cAliasD13)->D13_ENDER)
		oEstEnder:oEndereco:LoadData()
		// Informações do produto
		oEstEnder:oProdLote:SetPrdOri((cAliasD13)->D13_PRDORI)
		oEstEnder:oProdLote:SetProduto((cAliasD13)->D13_PRODUT)
		oEstEnder:oProdLote:SetLoteCtl((cAliasD13)->D13_LOTECT)
		oEstEnder:oProdLote:SetNumLote((cAliasD13)->D13_NUMLOT)
		oEstEnder:oProdLote:SetNumSer((cAliasD13)->D13_NUMSER)
		oEstEnder:oProdLote:LoadData()
		// Seta o bloco de código para informações do documento para o Kardex
		oEstEnder:SetBlkDoc({|oMovEstEnd|;
			oMovEstEnd:SetOrigem((cAliasD13)->D13_ORIGEM),;
			oMovEstEnd:SetDocto((cAliasD13)->D13_DOC),;
			oMovEstEnd:SetSerie((cAliasD13)->D13_SERIE),;
			oMovEstEnd:SetCliFor((cAliasD13)->D13_CLIFOR),;
			oMovEstEnd:SetLoja((cAliasD13)->D13_LOJA),;
			oMovEstEnd:SetNumSeq((cAliasD13)->D13_NUMSEQ),;
			oMovEstEnd:SetIdDCF((cAliasD13)->D13_IDDCF);
		})
		// Seta o bloco de código para informações do movimento para o Kardex
		oEstEnder:SetBlkMov({|oMovEstEnd|;
			oMovEstEnd:SetIdMovto((cAliasD13)->D13_IDMOV),;
			oMovEstEnd:SetIdOpera((cAliasD13)->D13_IDOPER),;
			oMovEstEnd:SetIdUnit((cAliasD13)->D13_IDUNIT);
		})
		oEstEnder:SetQuant((cAliasD13)->D13_QTDEST)
		lRet := oEstEnder:UpdSaldo('499',.T./*lEstoque*/,.F./*lEntPrev*/,.F./*lSaiPrev*/,lEmpenho,.F./*lBloqueio*/,.F./*lEmpPrev*/,.T./*lMovEstEnd*/)

		(cAliasD13)->(dbSkip())
	EndDo
	(cAliasD13)->(dbCloseArea())

	oEstEnder:Destroy()
	RestArea(aAreaSD3)
	RestArea(aAreaAnt)
Return lRet

//-----------------------------------------------------------------------------
// Pega qual é máxima sequencia de uma requisição de um produto na SD4
//-----------------------------------------------------------------------------
Static Function MaxTrtSD4(cOp,cProduto)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasSeq := ""
Local cTrtSD4   := "01"

	cAliasSeq := GetNextAlias()
	cQuery := "SELECT MAX(D4_TRT) MAXSD4TRT"
	cQuery +=  " FROM "+RetSqlName("SD4")+" SD4 "
	cQuery += " WHERE D4_FILIAL  = '"+xFilial("SD4")+"'"
	cQuery +=   " AND D4_OP  = '"+cOp+"'"
	cQuery +=   " AND D4_COD = '"+cProduto+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSeq,.F.,.T.)
	If (cAliasSeq)->(!Eof())
		cTrtSD4 := (cAliasSeq)->MAXSD4TRT
	EndIf
	(cAliasSeq)->(DbCloseArea())

	RestArea(aAreaAnt)
Return cTrtSD4