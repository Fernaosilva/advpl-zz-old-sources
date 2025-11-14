#include "PROTHEUS.ch"  
#include "WMSXEXP.CH" 
#define CLRF  Chr(13)+Chr(10)

Static lMntVol    := SuperGetMV('MV_WMSVEMB',.F.,.F.)
Static lDLVESTC9  := ExistBlock("DLVESTC9")


/*-----------------------------------------------------------------------------
Tem por objetivo atualizar a quantidade liberada no pedido de venda de acordo com
o apanhe no WMS, atualizando informações na SC9 e gerando o empenho para a SDC
-----------------------------------------------------------------------------*/
Function WmsAtuSC9(cCarga,cPedido,cItem,cProduto,cServico,cLoteCtl,cNumLote,cNumSerie,nQuant,nQuant2UM,cLocal,cEndereco,cIdDCF,nTipoRegra,xRegra,lWmsLibSC9,lGeraEmp)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasSC9  := ""
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local lWmsAglu   := SuperGetMV('MV_WMSAGLU',.F.,.F.) .Or. lWmsNew //-- Aglutina itens da nota fiscal de saida com mesmo Lote e Sub-Lote
Local lLote      := Rastro(cProduto)
Local lSLote     := Rastro(cProduto,'S')
Local cSeqSC9    := ""
Local cNewSeq    := ""
Local nCnt       := 0
Local aCopySC9   := {}
Local dDtValid   := CtoD('  /  /  ')
Local nQtdLib    := 0
Local nQtdLib2UM := 0
Local nDifLib    := 0
Local nDifLib2UM := 0
Local nQtdLibTot := 0
Local cMensagem  := ""

Default cNumSerie  := Space(Len(SC9->C9_NUMSERI))
Default cIdDCF     := ''
Default nQuant2UM  := ConvUM(cProduto, nQuant, 0, 2)
Default nTipoRegra := 3
Default xRegra     := dDtValid
Default lWmsLibSC9 := .T.
Default lGeraEmp   := .T.

	cCarga   := PadR(cCarga,   Len(SC9->C9_CARGA))
	cPedido  := PadR(cPedido,  Len(SC9->C9_PEDIDO))
	cItem    := PadR(cItem,    Len(SC9->C9_ITEM))
	cProduto := PadR(cProduto, Len(SC9->C9_PRODUTO))
	cServico := PadR(cServico, Len(SC9->C9_SERVIC))

	cQuery := " SELECT C9_SEQUEN, SC9.R_E_C_N_O_ RECNOSC9 "
	cQuery += " FROM "+RetSqlName("SC9")+" SC9 "
	cQuery += " WHERE C9_FILIAL  = '"+xFilial("SC9")+"'"
	If WmsCarga(cCarga)
		cQuery += " AND C9_CARGA   = '"+cCarga+"'"
	Else
		cQuery += " AND C9_PEDIDO  = '"+cPedido+"'"
		cQuery += " AND C9_ITEM    = '"+cItem+"'"
	EndIf
	cQuery += " AND C9_PRODUTO = '"+cProduto+"'"
	cQuery += " AND C9_SERVIC  = '"+cServico+"'"
	If !lWmsNew
		If lLote .And. nTipoRegra == 1 .And. !Empty(xRegra)
			cQuery += " AND C9_LOTECTL     = '"+xRegra+"'"
		EndIf
	Else
		cQuery += " AND C9_LOTECTL = '"+cLoteCtl+"'"
		cQuery += " AND C9_NUMLOTE = '"+cNumLote+"'"
	EndIf
	cQuery += " AND C9_IDDCF = '"+cIdDCF+"'"
	cQuery += " AND C9_BLWMS = '01'"
	cQuery += " AND C9_NFISCAL = '  '"
	cQuery += " AND SC9.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY C9_SEQUEN"
	cAliasSC9  := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)

	While lRet .And. (cAliasSC9)->(!Eof()) .And. QtdComp(nQuant) > 0

		SC9->(DbGoTo((cAliasSC9)->RECNOSC9)) //-- Posiciona no registro do SC9 correspondente
		RecLock("SC9", .F.)
		SC9->(DbGoTo((cAliasSC9)->RECNOSC9)) //-- Força a releitura do registro SC9 correspondente
		If SC9->(Eof()) //-- Pode ser que o RECNO tenha sido deletado
			(cAliasSC9)->(DbSkip())
			Loop
		EndIf
		//-- Quando é por carga, porém a OS é gerada no pedido
		cCarga   := SC9->C9_CARGA
		//-- Pode ser que tenha sido por carga, então não tinha o pedido
		cPedido  := SC9->C9_PEDIDO
		cItem    := SC9->C9_ITEM
		cSeqSC9  := SC9->C9_SEQUEN
		nQtdLib  := SC9->C9_QTDLIB
		//-- Se não libera o SC9, deve verificar se o saldo desta sequencia não está todo empenhado
		If !lWmsLibSC9 .And. (!lLote .Or. (lLote .And. !Empty(SC9->C9_LOTECTL)))
			DbSelectArea("SDC")
			SDC->(DbSetOrder(1)) //-- DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_ORIGEM+DC_PEDIDO+DC_ITEM+DC_SEQ+DC_LOTECTL+DC_NUMLOTE+DC_LOCALIZ+DC_NUMSERI
			If SDC->(DbSeek(xFilial("SDC")+cProduto+cLocal+"SC6"+cPedido+cItem+cSeqSC9+SC9->C9_LOTECTL+SC9->C9_NUMLOTE+cEndereco+SC9->C9_NUMSERI,.F.))
				nQtdLib -= SDC->DC_QUANT
			EndIf
			If QtdComp(nQtdLib) <= QtdComp(0)
				(cAliasSC9)->(DbSkip())
				Loop
			EndIf
		EndIf
		//-- Joga toda a quantidade liberada deste apanhe na 1a sequencia disponivel do SC9
		If QtdComp(nQtdLib) > QtdComp(nQuant)
			nQtdLib    := nQuant
			nQtdLib2UM := ConvUM(cProduto, nQtdLib, 0, 2)
			nDifLib    := SC9->C9_QTDLIB - nQtdLib
			nDifLib2UM := ConvUM(cProduto, nDifLib, 0, 2)
		Else
			nQtdLib    := Min(nQtdLib,nQuant)
			nQtdLib2UM := ConvUM(cProduto, nQtdLib, 0, 2)
			nDifLib    := 0
			nDifLib2UM := 0
		EndIf
		//-- Aglutina itens da nota fiscal de saida com mesmo Lote e Sub-Lote
		If lWmsAglu .And. cSeqSC9 != "01" .And.;
		WmsAgluSC9(cCarga,cPedido,cItem,cProduto,cLoteCtl,cNumLote,cNumSerie,nQtdLib,nQtdLib2UM,cLocal,cEndereco,cIdDCF,lWmsLibSC9,lGeraEmp,cSeqSC9)
			//-- Deve diminuir a quantidade da SC9 atual apenas
			SC9->C9_QTDLIB  -= nQtdLib
			SC9->C9_QTDLIB2 -= nQtdLib2UM
			If QtdComp(SC9->C9_QTDLIB) <= 0
				SC9->(DbDelete())
			EndIf
			SC9->(MsUnlock())
		Else
			If lWmsLibSC9 .Or.;
				lLote .And. SC9->C9_LOTECTL != cLoteCtl .Or.;
				lSLote .And. SC9->C9_NUMLOTE != cNumLote
				//-- Guarda o conteudo dos campos do SC9 em uma variavel
				If QtdComp(nDifLib) > 0
					For nCnt := 1 To SC9->(FCount())
						AAdd(aCopySC9, SC9->(FieldGet(nCnt)))
					Next nCnt
				EndIf
				//Se controla rastro e não tem a data de validade, deve buscar a mesma
				If lLote
					DbSelectArea('SB8')
					SB8->(DbSetOrder(3)) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
					If SB8->(DbSeek(xFilial('SB8')+cProduto+cLocal+cLoteCtl+Iif(lSLote,cNumLote,''), .F.))
						dDtValid := SB8->B8_DTVALID
					EndIf
				EndIf
				SC9->C9_QTDLIB  := nQtdLib
				SC9->C9_QTDLIB2 := nQtdLib2UM
				SC9->C9_LOTECTL := cLoteCtl
				SC9->C9_NUMLOTE := cNumLote
				SC9->C9_DTVALID := dDtValid
				SC9->C9_LOCAL   := cLocal
				SC9->C9_POTENCI := 0
				SC9->C9_QTDRESE := Min(nQuant,SC9->C9_QTDRESE)
				SC9->C9_DATALIB := dDataBase
				SC9->C9_IDDCF   := cIdDCF
				SC9->C9_BLWMS   := Iif(lWmsLibSC9,"05","01")
				SC9->(MsUnlock())
				//-- Se restou quantidade a ser liberada
				If QtdComp(nDifLib) > 0
					//-- Pega a sequencia máxima da SC9
					cNewSeq := MaxSeqSC9(cPedido,cItem,cProduto)
					cNewSeq := Soma1(cNewSeq,Len(SC9->C9_SEQUEN))
					RecLock("SC9", .T.)
					For nCnt := 1 To Len(aCopySC9)
						FieldPut(nCnt, aCopySC9[nCnt])
					Next nCnt
					SC9->C9_SEQUEN  := cNewSeq
					SC9->C9_QTDLIB  := nDifLib
					SC9->C9_QTDLIB2 := nDifLib2UM
					SC9->C9_BLWMS   := "01"
					SC9->(MsUnlock())
				EndIf
			EndIf
			If lGeraEmp
			   //-- Deve gerar o empenho para a quantidade liberada
			   lRet := WmsAtuSDC("SC6",/*cOp*/,/*cTrt*/,cPedido,cItem,cSeqSC9,cProduto,cLoteCtl,cNumLote,cNumSerie,nQtdLib,nQtdLib2UM,cLocal,cEndereco,cIdDCF,1)
			EndIf
		EndIf
		//-- Diminui da quantidade total a quantidade liberada
		nQuant -= nQtdLib
		nQtdLibTot += nQtdLib

		(cAliasSC9)->(DbSkip())
	EndDo
	(cAliasSC9)->(DbCloseArea())

	If lRet .And. QtdComp(nQuant) > 0
		//Não foi possível liberar toda a quantidade solicitada do pedido de venda.
		//Pedido: 000000 - Item: 000 - ID DCF: 000000
		//Qtd Solicitada: 999.999,000
		//Qtd Liberada: 999.999,000
		cMensagem := STR0001+CLRF // "Não foi possível liberar toda a quantidade solicitada do pedido de venda."
		If WmsCarga(cCarga)
			cMensagem += Trim(RetTitle("C9_CARGA"))+": "+cCarga+" - "+Trim(RetTitle("DCF_ID"))+": "+cIdDCF+CLRF
		Else
			cMensagem += Trim(RetTitle("C9_PEDIDO"))+": "+cPedido+" - "+Trim(RetTitle("C9_ITEM"))+": "+cItem+" - "+Trim(RetTitle("DCF_ID"))+": "+cIdDCF+CLRF
		EndIf
		cMensagem += STR0002+AllTrim(Transf((nQuant+nQtdLibTot),PesqPictQt('C9_QTDLIB',14)))+CLRF //"Qtd Solicitada: "
		cMensagem += STR0003+AllTrim(Transf(nQtdLibTot,PesqPictQt('C9_QTDLIB',14))) // "Qtd Liberada: "
		WmsMessage(cMensagem,"WmsAtuSC9",1)
		lRet := .F.
	EndIf

RestArea(aAreaAnt)
Return lRet

/*-----------------------------------------------------------------------------
Tem por objetivo dividir uma quantidade liberada no pedido de venda, atualizando
informações na SC9 e atualizando o empenho na SDC
-----------------------------------------------------------------------------*/
Function WmsDivSC9(cCarga,cPedido,cItem,cProduto,cServico,cLoteCtl,cNumLote,cNumSerie,nQuant,nQuant2UM,cLocal,cEndereco,cIdDCF,lWmsLibSC9,lGeraEmp,cBlqWMS,nRecSC9,cRomaneio,cSeqSC9,lLotVazio,nNewRecno)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasSC9  := "SC9"
Local nCnt       := 0
Local aCopySC9   := {}
Local nQtdLib    := 0
Local nQtdLib2UM := 0
Local lQuery     := .T.
Local lIntWMS    := IntWMS(cProduto,.T.)

Default cCarga     := Space(Len(SC9->C9_CARGA))
Default cPedido    := Space(Len(SC9->C9_PEDIDO))
Default cItem      := Space(Len(SC9->C9_ITEM))
Default cProduto   := Space(Len(SC9->C9_PRODUTO))
Default cLoteCtl   := Space(Len(SC9->C9_LOTECTL))
Default cNumLote   := Space(Len(SC9->C9_NUMLOTE))
Default cNumSerie  := Space(Len(SC9->C9_NUMSERI))
Default cIdDCF     := ''
Default nQuant2UM  := ConvUM(cProduto, nQuant, 0, 2)
Default lWmsLibSC9 := .T.
Default lGeraEmp   := .T.
Default cBlqWMS    := Iif(lWmsLibSC9,"01","05")
Default nRecSC9    := 0
Default cRomaneio  := ''
Default cSeqSC9    := ''
Default lLotVazio  := .F.
Default nNewRecno  := SC9->(Recno())
	cCarga   := PadR(cCarga,   Len(SC9->C9_CARGA))
	cPedido  := PadR(cPedido,  Len(SC9->C9_PEDIDO))
	cItem    := PadR(cItem,    Len(SC9->C9_ITEM))
	cProduto := PadR(cProduto, Len(SC9->C9_PRODUTO))
	cServico := PadR(cServico, Len(SC9->C9_SERVIC))

	If nRecSC9 == 0
		cQuery := " SELECT C9_SEQUEN, SC9.R_E_C_N_O_ RECNOSC9"
		cQuery +=   " FROM "+RetSqlName("SC9")+" SC9"
		cQuery +=  " WHERE C9_FILIAL = '"+xFilial("SC9")+"'"
		If WmsCarga(cCarga)
			cQuery += " AND C9_CARGA = '"+cCarga+"'"
		Else
			cQuery += " AND C9_PEDIDO = '"+cPedido+"'"
			cQuery += " AND C9_ITEM = '"+cItem+"'"
		EndIf
		cQuery +=    " AND C9_PRODUTO = '"+cProduto+"'"
		cQuery +=    " AND C9_SERVIC = '"+cServico+"'"
		If !Empty(cLoteCtl) .And. !lLotVazio
			cQuery += " AND C9_LOTECTL = '"+cLoteCtl+"'"
			cQuery += " AND C9_NUMLOTE = '"+cNumLote+"'"
		EndIf
		If lLotVazio
			cQuery += " AND C9_LOTECTL = '"+Space(Len(SC9->C9_LOTECTL))+"'"
			cQuery += " AND C9_NUMLOTE = '"+Space(Len(SC9->C9_NUMLOTE))+"'"
		EndIf
		cQuery +=    " AND C9_IDDCF = '"+cIdDCF+"'"
		cQuery +=    " AND C9_BLWMS = '"+cBlqWMS+"'"
		cQuery +=    " AND C9_NFISCAL = '  '"
		cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
		cQuery +=  " ORDER BY C9_SEQUEN"
		cAliasSC9  := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
	Else
		lQuery := .F.
	EndIf
	SDC->(dbSetOrder(1))
	While lRet .And. (cAliasSC9)->(!Eof()) .And. QtdComp(nQuant) > 0
		If lQuery
			nRecSC9 := (cAliasSC9)->RECNOSC9
		EndIf
		SC9->(DbGoTo(nRecSC9))
		RecLock("SC9", .F.)
		//-- Pode ser que tenha sido por carga, então não tinha o pedido
		cPedido    := SC9->C9_PEDIDO
		cItem      := SC9->C9_ITEM
		cSeqSC9    := SC9->C9_SEQUEN
		nQtdLib    := SC9->C9_QTDLIB
		nQtdLib2UM := SC9->C9_QTDLIB2
		//-- Verifica se a quantidade liberada nesta sequencia é menor ou igual ao solicitado
		If QtdComp(nQtdLib) <= QtdComp(nQuant)
			//-- Só liberar esta sequencia da SC9, não há o que dividir
			SC9->C9_SERVIC := cServico
			SC9->C9_IDDCF  := cIdDCF
			If lIntWms
				SC9->C9_BLWMS  := Iif(lWmsLibSC9,"05","01")
			Else
				SC9->C9_BLWMS  := ""
			EndIf
			If SC9->C9_LOTECTL <> cLoteCtl
				SC9->C9_LOTECTL := cLoteCtl
				SC9->C9_NUMLOTE := cNumLote
			EndIf
			SC9->C9_ROMEMB := cRomaneio
			SC9->(MsUnlock())
		Else
			nQtdLib    := Min(nQtdLib,nQuant)
			nQtdLib2UM := ConvUM(cProduto, nQtdLib, 0, 2)
			// Efetua cópia da SC9
			For nCnt := 1 To SC9->(FCount())
				AAdd(aCopySC9, SC9->(FieldGet(nCnt)))
			Next nCnt
			// Atualiza informações
			SC9->C9_QTDLIB  -= nQtdLib
			SC9->C9_QTDLIB2 -= nQtdLib2UM
			SC9->(MsUnlock())
			//-- Estorna o empenho extra gerado para esta sequencia original
			If lGeraEmp
				lRet := WmsAtuSDC("SC6",/*cOp*/,/*cTrt*/,cPedido,cItem, cSeqSC9 ,cProduto,cLoteCtl,cNumLote,cNumSerie,nQtdLib,nQtdLib2UM,cLocal,cEndereco,cIdDCF,1,.T.)
			EndIf
			If lRet
				//-- Pega a sequencia máxima da SC9
				cSeqSC9 := MaxSeqSC9(cPedido,cItem,cProduto)
				cSeqSC9 := Soma1(cSeqSC9,Len(SC9->C9_SEQUEN))
			
				RecLock("SC9", .T.)
				For nCnt := 1 To Len(aCopySC9)
					FieldPut(nCnt, aCopySC9[nCnt])
				Next nCnt
				SC9->C9_SEQUEN  := cSeqSC9
				SC9->C9_QTDLIB  := nQtdLib
				SC9->C9_QTDLIB2 := nQtdLib2UM
				SC9->C9_IDDCF   := cIdDCF
				SC9->C9_SERVIC  := cServico
				If SC9->C9_LOTECTL <> cLoteCtl
					SC9->C9_LOTECTL := cLoteCtl
					SC9->C9_NUMLOTE := cNumLote
				EndIf
				If lIntWms
					SC9->C9_BLWMS  := Iif(lWmsLibSC9,"05","01")
				Else
					SC9->C9_BLWMS  := ""
				EndIf
				SC9->C9_ROMEMB := cRomaneio
				SC9->(MsUnlock())
				
				nNewRecno := SC9->(Recno())
				//-- Deve gerar o empenho para a quantidade dividida
				If lGeraEmp
					lRet := WmsAtuSDC("SC6",/*cOp*/,/*cTrt*/,cPedido,cItem, cSeqSC9 ,cProduto,cLoteCtl,cNumLote,cNumSerie,nQtdLib,nQtdLib2UM,cLocal,cEndereco,cIdDCF,1)
				EndIf
			EndIf
		EndIf
		nQuant -= nQtdLib
		If !lQuery
			Exit
		Else
			(cAliasSC9)->(DbSkip())
		EndIf
	EndDo
	If lQuery
		(cAliasSC9)->(DbCloseArea())
	EndIf
	RestArea(aAreaAnt)
Return lRet

/*-----------------------------------------------------------------------------
Tem por objetivo estornar a quantidade liberada no pedido de venda de acordo com
a OS WMS, atualizando informações no SC9 e excluindo o empenho para a SDC.
No estorno sempre vai tentar aglutinar novamente a liberação no SC9
-----------------------------------------------------------------------------*/
Function WmsEstSC9(cCarga,cPedido,cItem,cProduto,cServico,nQuant,nQuant2UM,cLocal,cEndereco,cIdDCF,nTipoRegra,xRegra,lEstEmp)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasSC9  := ""
Local lLote      := .F.
Local cSeqSC9    := ""
Local nCnt       := 0
Local aCopySC9   := {}
Local dDtValid   := CtoD('  /  /  ')
Local nQtdLib    := 0
Local nQtdLib2UM := 0
Local nDifLib    := 0
Local nDifLib2UM := 0
Local cLoteCtl   := ""
Local cNumLote   := ""
Local nQtdLibTot := 0

Default cIdDCF     := ''
Default nQuant2UM  := ConvUM(cProduto, nQuant, 0, 2)
Default nTipoRegra := 3
Default xRegra     := dDtValid
Default lEstEmp    := .T.
	
	dbSelectArea("SC9")
	lLote := Rastro(cProduto)
	
	cCarga   := PadR(cCarga,   Len(SC9->C9_CARGA))
	cPedido  := PadR(cPedido,  Len(SC9->C9_PEDIDO))
	cItem    := PadR(cItem,    Len(SC9->C9_ITEM))
	cProduto := PadR(cProduto, Len(SC9->C9_PRODUTO))
	cServico := PadR(cServico, Len(SC9->C9_SERVIC))

	cQuery := " SELECT C9_BLWMS, C9_SEQUEN, SC9.R_E_C_N_O_ RECNOSC9 "
	cQuery += " FROM "+RetSqlName("SC9")+" SC9 "
	cQuery += " WHERE C9_FILIAL  = '"+xFilial("SC9")+"'"
	If WmsCarga(cCarga)
		cQuery += " AND C9_CARGA   = '"+cCarga+"'"
	Else
		cQuery += " AND C9_PEDIDO  = '"+cPedido+"'"
		cQuery += " AND C9_ITEM    = '"+cItem+"'"
	EndIf
	cQuery += " AND C9_PRODUTO = '"+cProduto+"'"
	cQuery += " AND C9_SERVIC  = '"+cServico+"'"
	If lLote .And. nTipoRegra == 1 .And. !Empty(xRegra)
		cQuery += " AND C9_LOTECTL     = '"+xRegra+"'"
	EndIf
	cQuery += " AND C9_IDDCF = '"+cIdDCF+"'"
	cQuery += " AND C9_NFISCAL = '  '"
	cQuery += " AND SC9.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY C9_BLWMS DESC, C9_SEQUEN"
	cAliasSC9  := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
	If (cAliasSC9)->(Eof())
		lRet := .F.
	EndIf
	While lRet .And. (cAliasSC9)->(!Eof()) .And. QtdComp(nQuant) > 0

		SC9->(DbGoTo((cAliasSC9)->RECNOSC9)) //-- Posiciona no registro do SC9 correspondente
		RecLock("SC9", .F.)

		//-- Quando é por carga, porém a OS é gerada no pedido
		cCarga   := SC9->C9_CARGA
		//-- Pode ser que tenha sido por carga, então não tinha o pedido
		cPedido  := SC9->C9_PEDIDO
		cItem    := SC9->C9_ITEM
		cSeqSC9  := SC9->C9_SEQUEN
		nQtdLib  := SC9->C9_QTDLIB
		cLoteCtl := SC9->C9_LOTECTL
		cNumLote := SC9->C9_NUMLOTE
		dDtValid := SC9->C9_DTVALID
		//-- Joga toda a quantidade liberada deste apanhe na 1a sequencia disponivel do SC9
		If QtdComp(nQtdLib) > QtdComp(nQuant)
			nQtdLib    := nQuant
			nQtdLib2UM := ConvUM(cProduto, nQtdLib, 0, 2)
			nDifLib    := SC9->C9_QTDLIB - nQtdLib
			nDifLib2UM := ConvUM(cProduto, nDifLib, 0, 2)
		Else
			nQtdLib    := Min(nQtdLib,nQuant)
			nQtdLib2UM := ConvUM(cProduto, nQtdLib, 0, 2)
			nDifLib    := 0
			nDifLib2UM := 0
		EndIf

		//-- Estorna o empenho gerado para esta sequencia
		If lEstEmp
			lRet := WmsAtuSDC("SC6",/*cOp*/,/*cTrt*/,cPedido,cItem,cSeqSC9,cProduto,cLoteCtl,cNumLote,SC9->C9_NUMSERI,nQtdLib,nQtdLib2UM,cLocal,cEndereco,cIdDCF,1,.T.)
		EndIf
		
		If lRet
			cLoteCtl := Iif((nTipoRegra == 1 .And. !Empty(xRegra)),cLoteCtl,Space(Len(SC9->C9_LOTECTL)))
			cNumLote := Iif((nTipoRegra == 1 .And. !Empty(xRegra)),cNumLote,Space(Len(SC9->C9_NUMLOTE)))
			dDtValid := Iif((nTipoRegra == 1 .And. !Empty(xRegra)),dDtValid,CtoD('  /  /  '))
			//-- Aglutina itens da nota fiscal de saida com mesmo Lote e Sub-Lote
			If cSeqSC9 != "01" .And.;
			WmsAgluSC9(cCarga,cPedido,cItem,cProduto,cLoteCtl,cNumLote,Nil,nQtdLib,nQtdLib2UM,cLocal,cEndereco,cIdDCF,.F.,.F.)
				//-- Deve diminuir a quantidade da SC9 atual apenas
				SC9->C9_QTDLIB  -= nQtdLib
				SC9->C9_QTDLIB2 -= nQtdLib2UM
				If QtdComp(SC9->C9_QTDLIB) <= 0
					SC9->(DbDelete())
				EndIf
				SC9->(MsUnlock())
			Else
				//-- Guarda o conteudo dos campos do SC9 em uma variavel
				If QtdComp(nDifLib) > 0
					For nCnt := 1 To SC9->(FCount())
						AAdd(aCopySC9, SC9->(FieldGet(nCnt)))
					Next nCnt
				EndIf
				SC9->C9_BLWMS   := '01'
				SC9->C9_LOTECTL := cLoteCtl
				SC9->C9_NUMLOTE := cNumLote
				SC9->C9_DTVALID := dDtValid
				SC9->(MsUnlock())
				//-- Se restou quantidade a ser liberada
				If QtdComp(nDifLib) > 0
					//-- Pega a sequencia máxima da SC9
					cSeqSC9 := MaxSeqSC9(cPedido,cItem,cProduto)
					RecLock("SC9", .T.)
					For nCnt := 1 To Len(aCopySC9)
						FieldPut(nCnt, aCopySC9[nCnt])
					Next nCnt
					SC9->C9_SEQUEN  := Soma1(cSeqSC9,Len(SC9->C9_SEQUEN))
					SC9->C9_QTDLIB  := nDifLib
					SC9->C9_QTDLIB2 := nDifLib2UM
					SC9->(MsUnlock())
				EndIf
			EndIf
			//-- Diminui da quantidade total a quantidade liberada
			nQuant -= nQtdLib
			nQtdLibTot += nQtdLib
		EndIf

		(cAliasSC9)->(DbSkip())
	EndDo
	(cAliasSC9)->(DbCloseArea())
	RestArea(aAreaAnt)
Return lRet

/*-----------------------------------------------------------------------------
Pega qual é máxima sequencia de um item do pedido liberado SC9
-----------------------------------------------------------------------------*/
Static Function MaxSeqSC9(cPedido,cItem,cProduto)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasSeq := ""
Local cSeqSC9   := "01"

	cAliasSeq := GetNextAlias()
	cQuery := "SELECT MAX(C9_SEQUEN) MAXSC9SEQ"
	cQuery +=  " FROM "+RetSqlName("SC9")+" SC9 "
	cQuery += " WHERE C9_FILIAL  = '"+xFilial("SC9")+"'"
	cQuery +=   " AND C9_PEDIDO  = '"+cPedido+"'"
	cQuery +=   " AND C9_ITEM    = '"+cItem+"'"
	cQuery +=   " AND C9_PRODUTO = '"+cProduto+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSeq,.F.,.T.)
	If (cAliasSeq)->(!Eof())
		cSeqSC9 := (cAliasSeq)->MAXSC9SEQ
	EndIf
	(cAliasSeq)->(DbCloseArea())

RestArea(aAreaAnt)
Return cSeqSC9

/*-----------------------------------------------------------------------------
Tem por objetivo aglutinar as quantidades liberadas de um pedido de venda de
acordo com as liberações do WMS, pois o WMS pode fazer várias liberações conforme
a norma do produto, isto geraria vários itens na nota fiscal de saída.
A aglutinação é justamente para sumarizar estes itens na nota fiscal de saída.
-----------------------------------------------------------------------------*/
Function WmsAgluSC9(cCarga,cPedido,cItem,cProduto,cLoteCtl,cNumLote,cNumSerie,nQuant,nQuant2UM,cLocal,cEndereco,cIdDCF,lWmsLibSC9,lGeraEmp,cSeqSC9,lDesSeqSC9)
Local aAreaAnt  := GetArea()
Local aAreaSC9  := SC9->(GetArea())
Local aAreaSDC  := SDC->(GetArea())
Local cQuery    := ""
Local cAliasSC9 := GetNextAlias()
Local lRet      := .F.

Default cNumSerie  := Space(Len(SC9->C9_NUMSERI))
Default cIdDCF     := ""
Default cSeqSC9    := ""
Default nQuant2UM  := ConvUM(cProduto, nQuant, 0, 2)
Default lWmsLibSC9 := .T.
Default lGeraEmp   := .T.
Default lDesSeqSC9 := .F.  //Indica se deve desconsiderar da query a sequência de SC9 passada por parâmetro

	cCarga   := PadR(cCarga,   Len(SC9->C9_CARGA))
	cPedido  := PadR(cPedido,  Len(SC9->C9_PEDIDO))
	cItem    := PadR(cItem,    Len(SC9->C9_ITEM))
	cProduto := PadR(cProduto, Len(SC9->C9_PRODUTO))
	
	cQuery := " SELECT C9_SEQUEN,SC9.R_E_C_N_O_ RECNOSC9"
	cQuery +=  " FROM "+RetSqlName('SC9')+" SC9"
	cQuery += " WHERE C9_FILIAL = '"+xFilial("SC9")+"'"
	cQuery +=   " AND C9_CARGA = '"+cCarga+"'"
	cQuery +=   " AND C9_PEDIDO = '"+cPedido+"'"
	cQuery +=   " AND C9_ITEM = '"+cItem+"'"
	cQuery +=   " AND C9_PRODUTO = '"+cProduto+"'"
	cQuery +=   " AND C9_LOTECTL = '"+cLoteCtl+"'"
	cQuery +=   " AND C9_NUMLOTE = '"+cNumLote+"'"
	cQuery +=   " AND C9_IDDCF = '"+cIdDCF+"'"
	cQuery +=   " AND C9_BLWMS = "+Iif(lWmsLibSC9,"'05'","'01'")
	cQuery +=   " AND C9_NFISCAL = '  '"
	If !Empty(cSeqSC9)
		If lDesSeqSC9
			cQuery +=   " AND C9_SEQUEN <> '"+cSeqSC9+"'"
		Else
			cQuery +=   " AND C9_SEQUEN < '"+cSeqSC9+"'"
		EndIf
	EndIf
	cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY C9_SEQUEN"
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
	If (cAliasSC9)->(!Eof())
		//Conseguiu achar um registro na SC9 compativel, apenas soma a quantidade ao mesmo
		//-- Efetua o Travamento nos Registros do SC9
		SC9->(DbGoTo((cAliasSC9)->RECNOSC9))
		RecLock("SC9", .F.)
		cSeqSC9 := (cAliasSC9)->C9_SEQUEN
		SC9->C9_QTDLIB  += nQuant
		SC9->C9_QTDLIB2 += nQuant2UM
		If !lWmsLibSC9
			If !Empty(SC9->C9_ROMEMB)
				SC9->C9_ROMEMB := PadR("",  TamSx3("C9_ROMEMB")[1])
			EndIf
		EndIf
		SC9->(MsUnlock())
		lRet := .T.
		//-- Deve gerar o empenho para a quantidade liberada
		If lGeraEmp
			lRet := WmsAtuSDC("SC6",/*cOp*/,/*cTrt*/,cPedido,cItem,cSeqSC9,cProduto,cLoteCtl,cNumLote,cNumSerie,nQuant,nQuant2UM,cLocal,cEndereco,cIdDCF,1)
		EndIf
	EndIf
	(cAliasSC9)->(DbCloseArea())

	RestArea(aAreaSDC)
	RestArea(aAreaSC9)
	RestArea(aAreaAnt)
Return lRet

/*-----------------------------------------------------------------------------
Tem por objetivo atualizar a quantidade empenhada a partir de um pedido
de venda ou a partir de uma ordem de produção, dependendo do índice passado.
Pode também efetuar o estorno de um registro na SDC caso seja solicitado
-----------------------------------------------------------------------------*/
Function WmsAtuSDC(cOrigem,cOp,cTrt,cPedido,cItem,cSeqSC9,cProduto,cLoteCtl,cNumLote,cNumSerie,nQuant,nQuant2UM,cLocal,cEndereco,cIdDCF,nIndex,lEstorno)
Local aAreaAnt   := GetArea()
Local cSeekSDC   := ""
Local lCriaSDC   := .T.
Local lRet       := .T.
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local nQtdOri    := 0

Default nQuant2UM := ConvUM(cProduto, nQuant, 0, 2)
Default cOp       := CriaVar('DC_OP'     , .F.)
Default cTrt      := CriaVar('DC_TRT'    , .F.)
Default cPedido   := CriaVar('DC_PEDIDO' , .F.)
Default cItem     := CriaVar('DC_ITEM'   , .F.)
Default cSeqSC9   := CriaVar('DC_SEQ'    , .F.)
Default nIndex    := 1
Default lEstorno  := .F.

	DbSelectArea("SDC")
	If nIndex == 2
		SDC->(DbSetOrder(2)) //-- DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE+DC_LOCALIZ+DC_NUMSERI
		cSeekSDC := xFilial("SDC")+cProduto+cLocal+cOp+cTrt+cLoteCtl+cNumLote+cEndereco+cNumSerie
	Else
		SDC->(DbSetOrder(1)) //-- DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_ORIGEM+DC_PEDIDO+DC_ITEM+DC_SEQ+DC_LOTECTL+DC_NUMLOTE+DC_LOCALIZ+DC_NUMSERI
		cSeekSDC := xFilial("SDC")+cProduto+cLocal+cOrigem+cPedido+cItem+cSeqSC9+cLoteCtl+cNumLote+cEndereco+cNumSerie
	EndIf
	If SDC->(MsSeek(cSeekSDC,.F.))
		If !lEstorno
			RecLock("SDC", .F.)
			SDC->DC_QUANT   += nQuant
			SDC->DC_QTSEGUM += nQuant2UM
			SDC->(MsUnlock())
			lCriaSDC := .F.
		Else
			lCriaSDC := .T.
		EndIf
		If !lWmsNew
			//-- Atualiza o empenho nas outras tabelas (SBF,SB8)
			GravaEmp(cProduto,cLocal,nQuant,nQuant2UM,cLoteCtl,cNumLote,cEndereco,cNumSerie,cOp,Iif(nIndex==1,cSeqSC9,cTrt),cPedido,cItem,cOrigem,/*cOpOrig*/,/*dEntrega*/,/*aTravas*/,lEstorno,.F.,.F.,IIf(lEstorno .AND. nIndex == 2,.T.,.F.),.T.,.T.,lCriaSDC,.F.,cIdDCF,/*aSalvCols*/,/*nSG1*/,/*lOpEncer*/,/*cTpOp*/,/*cCAT83*/)
		Else 
			If lEstorno
				RecLock("SDC", .F.)
				If SDC->DC_QUANT - nQuant > 0
					SDC->DC_QUANT   -= nQuant
					SDC->DC_QTSEGUM -= nQuant2UM
				Else
					SDC->(dbDelete())
				EndIf
				SDC->(MsUnlock())
			EndIf
		EndIf
	Else //-- Deve criar um novo registro de SDC
		If !lEstorno
			If !lWmsNew
				GravaEmp(cProduto,cLocal,nQuant,nQuant2UM,cLoteCtl,cNumLote,cEndereco,cNumSerie,cOp,Iif(nIndex==1,cSeqSC9,cTrt),cPedido,cItem,cOrigem,/*cOpOrig*/,/*dEntrega*/,/*aTravas*/,.F.,.F.,.F.,.F.,.T.,.T.,/*lCriaSDC*/.T.,.F.,cIdDCF,/*aSalvCols*/,/*nSG1*/,/*lOpEncer*/,/*cTpOp*/,/*cCAT83*/)
			Else
				nQtdOri := Iif(cOrigem=="SC6",Posicione("DCF",9,xFilial("DCF") + cIdDCF ,"DCF_QUANT"),nQuant)
				Reclock("SDC",.T.)
				SDC->DC_FILIAL   := xFilial("SDC")
				SDC->DC_ORIGEM   := cOrigem
				SDC->DC_PRODUTO  := cProduto
				SDC->DC_LOCAL    := cLocal
				SDC->DC_LOTECTL  := cLoteCtl
				SDC->DC_NUMLOTE  := cNumLote
				SDC->DC_LOCALIZ  := cEndereco
				SDC->DC_NUMSERI  := cNumSerie
				SDC->DC_QTDORIG  := nQtdOri
				SDC->DC_QUANT    := nQuant
				SDC->DC_QTSEGUM  := nQuant2UM
				SDC->DC_PEDIDO   := cPedido
				SDC->DC_ITEM     := cItem
				SDC->DC_OP       := cOp
				SDC->DC_TRT      := Iif(nIndex==1,cSeqSC9,cTrt)
				SDC->DC_SEQ      := Iif(nIndex==1,cSeqSC9,cTrt)
				SDC->DC_IDDCF    := cIdDCF
				SDC->(MsUnlock())
			EndIf
		EndIf
	EndIf
	RestArea(aAreaAnt)
Return lRet

/*-----------------------------------------------------------------------------
Tem por objetivo gerar o empenho para a SDC com base na requisicao empenhada (SD4)
da ordem de produto (SC2)
-----------------------------------------------------------------------------*/
Function WmsAtuSD4(cLocal,cProduto,cLoteCtl,cNumLote,cNumSerie,cEndereco,nQuant,cIdDCF,lEstorno,lMantLote)
Local aAreaSDC    := ""
Local lRet        := .T.
Local lOk         := .F.
Local lRastro     := .F.
Local cQuery      := ""
Local cAliasSD4   := ""
Local nQtdReq     := 0
Local nQtdEmp     := 0
Local nQtdSDC     := 0
Local nQtdSDC2UM  := 0
Local dDataOp     := ""
Local cOp         := ""
Local cTrt        := ""
Local cPrdPai     := ""
Local cRoteiro
Local cLoteCtlAnt := ""
Local cNumLoteAnt := ""
Local lWmsNew     := SuperGetMv("MV_WMSNEW",.F.,.F.)
Local lHasSDC     := .F.
Local dDtValid    := CtoD('  /  /  ')
Default cNumSerie := ""
Default lMantLote := .F.

	If Empty(cIdDCF) .OR. QtdComp(nQuant) == QtdComp(0) .OR. Empty(cEndereco)
		Return .F.
	EndIf
	cQuery := "SELECT SD4.R_E_C_N_O_ RECNOSD4 "
	cQuery +=  " FROM "+RetSqlName("SD4")+" SD4 "
	cQuery += " WHERE SD4.D4_FILIAL  = '"+xFilial("SD4")+"'"
	cQuery +=   " AND SD4.D4_LOCAL = '"+cLocal+"'"
	cQuery +=   " AND SD4.D4_COD = '"+cProduto+"'"
	cQuery +=   " AND (SD4.D4_LOTECTL = '"+Space(TamSx3("D4_LOTECTL")[1])+"' OR SD4.D4_LOTECTL = '"+cLoteCtl+"')"
	cQuery +=   " AND (SD4.D4_NUMLOTE = '"+Space(TamSx3("D4_NUMLOTE")[1])+"' OR SD4.D4_NUMLOTE = '"+cNumLote+"')"
	cQuery +=   " AND SD4.D4_IDDCF = '"+cIdDCF+"'"
	cQuery +=   " AND SD4.D4_QTDEORI > 0"
	cQuery +=   " AND SD4.D_E_L_E_T_ = ' '"
	cAliasSD4  := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSD4,.F.,.T.)
	While lRet .And. (cAliasSD4)->(!Eof()) .And. QtdComp(nQuant) > 0
		dbSelectArea("SD4")
		SD4->(dbGoTo((cAliasSD4)->RECNOSD4))
		//
		cOp         := PadR(SD4->D4_OP, Len(SD4->D4_OP))
		cTrt        := PadR(SD4->D4_TRT, Len(SD4->D4_TRT))
		cPrdPai     := PadR(SD4->D4_PRODUTO,Len(SD4->D4_PRODUTO))
		cRoteiro    := PadR(SD4->D4_ROTEIRO,Len(SD4->D4_ROTEIRO))
		cLoteCtlAnt := PadR(IIf(lMantLote,SD4->D4_LOTECTL,""),Len(SD4->D4_LOTECTL))
		cNumLoteAnt := PadR(IIf(lMantLote,SD4->D4_NUMLOTE,""),Len(SD4->D4_NUMLOTE))
		// Carrega data validade
		If lMantLote
			DbSelectArea('SB8')
			SB8->(DbSetOrder(3)) //B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
			If SB8->(DbSeek(xFilial('SB8')+cProduto+cLocal+cLoteCtl+cNumLote))
				dDtValid := SB8->B8_DTVALID
			EndIf
		Else
			dDtValid    := CtoD('  /  /  ')
		EndIf
		lOk         := .F.
		lRastro     := Rastro(cProduto)

		aAreaSDC   := SDC->(GetArea())
		//Busca quantidade ja empenhada para a op
		dbSelectArea("SDC")
		SDC->(dbSetOrder(2)) //-- DC_FILIAL+DC_PRODUTO+DC_LOCAL+DC_OP+DC_TRT+DC_LOTECTL+DC_NUMLOTE+DC_LOCALIZ+DC_NUMSERI
		lHasSDC := SDC->(dbSeek(xFilial("SDC")+cProduto+cLocal+cOp+cTrt+cLoteCtl+cNumLote+cEndereco+cNumSerie))
		nQtdEmp := SDC->DC_QUANT
		IF !lEstorno
			nQtdReq += SD4->D4_QUANT
		Else
			nQtdReq := SD4->D4_QUANT
		EndIF

		//Empenho SC2 - Tratamento do endereço
		If !lEstorno
			If QtdComp(nQtdEmp) != QtdComp(nQtdReq)
				If QtdComp(nQtdEmp + nQuant) <= QtdComp(nQtdReq)
					nQtdSDC    := nQuant
					nQtdSDC2UM := ConvUM(cProduto, nQtdSDC, 0, 2)
					//-- Deve gerar o empenho para a quantidade liberada
				Else
					nQtdSDC    := QtdComp(nQtdReq-nQtdEmp)
					nQtdSDC2UM := ConvUM(cProduto, nQtdSDC, 0, 2)
				EndIf
				lOk := .T.
			EndIf
		Else
			If lHasSDC
				If QtdComp(nQtdEmp) > QtdComp(0)
					If QtdComp(nQtdEmp) >= QtdComp(nQuant)
						nQtdSDC    := nQuant
						nQtdSDC2UM := ConvUM(cProduto, nQtdSDC, 0, 2)
					Else
						nQtdSDC    := QtdComp(nQtdEmp)
						nQtdSDC2UM := ConvUM(cProduto, nQtdSDC, 0, 2)
					EndIf
					lOk := .T.
				EndIf
			ElseIf lWmsNew
				nQtdEmp    := nQuant
				nQtdSDC    := nQuant
				nQtdSDC2UM := ConvUM(cProduto, nQtdSDC, 0, 2)
				lOk := .T.
			EndIf
		EndIf
		//Grava Empenho
		If lOk
			lRet := WmsAtuSDC("SC2",cOp,cTrt,/*cPedido*/,/*cItem*/,/*cSeqSC9*/,cProduto,cLoteCtl,cNumLote,cNumSerie,nQtdSDC,nQtdSDC2UM,cLocal,cEndereco,cIdDCF,2,lEstorno)
			dDataOp := SD4->D4_DATA

			If Rastro(cProduto)
				If !lEstorno
					//Atualiza registro corrente para quantidade lida no coletor
					dbSelectArea("SD4")
					SD4->(dbSetOrder(1)) //-- D4_FILIAL+D4_COD+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE
					If SD4->(dbSeek(xFilial("SD4")+cProduto+cOp+cTrt+cLoteCtl+cNumLote))
						nQtdSDC += SD4->D4_QUANT
					Else
						SD4->(dbGoTo((cAliasSD4)->RECNOSD4))
					EndIf
					RecLock("SD4", .F.)
					SD4->D4_LOTECTL := cLoteCtl
					SD4->D4_NUMLOTE := cNumLote
					SD4->D4_DTVALID := dDtValid
					SD4->D4_QUANT   := nQtdSDC
					SD4->D4_QTSEGUM := ConvUM(cProduto, SD4->D4_QUANT, 0, 2)
					SD4->D4_QTDEORI := SD4->D4_QUANT
					SD4->(MsUnlock())

					//Cria novo registro enquanto houver saldo
					If QtdComp(nQtdEmp+nQuant) < QtdComp(nQtdReq)
						dbSelectArea("SD4")
						SD4->(dbSetOrder(1)) //-- D4_FILIAL+D4_COD+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE
						If SD4->(dbSeek(xFilial("SD4")+cProduto+cOp+cTrt+cLoteCtlAnt+cNumLoteAnt))
							RecLock("SD4", .F.)
						Else
							RecLock("SD4", .T.)
						EndIf
						SD4->D4_FILIAL  := xFilial("SD4")
						SD4->D4_COD     := cProduto
						SD4->D4_LOCAL   := cLocal
						SD4->D4_OP      := cOp
						SD4->D4_TRT     := cTrt
						SD4->D4_LOTECTL := cLoteCtlAnt
						SD4->D4_NUMLOTE := cNumLoteAnt
						SD4->D4_DTVALID := dDtValid
						SD4->D4_DATA    := dDataOp
						SD4->D4_QUANT   := QtdComp(nQtdReq -(nQtdEmp+nQuant))
						SD4->D4_QTSEGUM := ConvUM(cProduto, SD4->D4_QUANT, 0, 2)
						SD4->D4_QTDEORI := SD4->D4_QUANT
						SD4->D4_IDDCF   := cIdDCF
						SD4->(MsUnlock())
					EndIf
				Else
					//Atualiza registro corrente para quantidade lida no coletor
					RecLock("SD4", .F.)
					If QtdComp(SD4->D4_QUANT - nQtdSDC ) == QtdComp(0)
						SD4->( dbDelete())
					Else
						SD4->D4_LOTECTL := cLoteCtl
						SD4->D4_NUMLOTE := cNumLote
						SD4->D4_DTVALID := dDtValid
						SD4->D4_QUANT   -= nQtdSDC
						SD4->D4_QTSEGUM := ConvUM(cProduto, SD4->D4_QUANT, 0, 2)
						SD4->D4_QTDEORI := SD4->D4_QUANT
					EndIf
					SD4->(MsUnlock())
					//Cria novo registro enquanto houver saldo
					If QtdComp(nQtdEmp-nQuant) < QtdComp(nQtdReq)
						dbSelectArea("SD4")
						SD4->(dbSetOrder(1)) //-- D4_FILIAL+D4_COD+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE
						If SD4->(dbSeek(xFilial("SD4")+cProduto+cOp+cTrt+cLoteCtlAnt+cNumLoteAnt))
							RecLock("SD4", .F.)
						Else
							RecLock("SD4", .T.)
						EndIf
						SD4->D4_FILIAL  := xFilial("SD4")
						SD4->D4_COD     := cProduto
						SD4->D4_LOCAL   := cLocal
						SD4->D4_OP      := cOp
						SD4->D4_TRT     := cTrt
						SD4->D4_LOTECTL := cLoteCtlAnt
						SD4->D4_NUMLOTE := cNumLoteAnt
						SD4->D4_DTVALID := dDtValid
						SD4->D4_DATA    := dDataOp
						SD4->D4_QUANT   += nQuant
						SD4->D4_QTSEGUM := ConvUM(cProduto, SD4->D4_QUANT, 0, 2)
						SD4->D4_QTDEORI := SD4->D4_QUANT
						SD4->D4_PRODUTO := cPrdPai
						SD4->D4_ROTEIRO := cRoteiro
						SD4->D4_IDDCF   := cIdDCF
						SD4->(MsUnlock())
					EndIf
				EndIf
			EndIf
			nQuant -= nQtdSDC
		EndIf
		RestArea(aAreaSDC)
		(cAliasSD4)->(dbSkip())
	EndDo
	(cAliasSD4)->(dbCloseArea())

Return lRet

/*-----------------------------------------------------------------------------
Tem por objetivo avaliar se o registro da SC9 pode ser estornado.
Avalia se não foi executado a ordem de serviço ou se foi executado, se os
movimentos de separação não foram executados.
Se a ordem de serviço já foi executada, somente permite estornar se a execução
do serviço é automática, caso contrário deverá ser estornado manual antes no WMS
A tabela SC9 deve pode estar posicionada para efetuar a validação
-----------------------------------------------------------------------------*/
Function WmsAvalSC9(cAcao,cPedido,cItem,cSeqSC9,cProduto)
Local aAreaAnt   := GetArea()
Local aAreaSC5   := SC5->(GetArea())
Local aAreaSC9   := SC9->(GetArea())
Local lRet       := .T.
Local cCarga     := ""
Local cMensagem  := ""

Default cAcao    := "1"
Default cPedido  := ""
Default cItem    := ""
Default cSeqSC9  := ""
Default cProduto := ""

If !Empty(cPedido+cItem+cSeqSC9+cProduto)
	cPedido  := PadR(cPedido,  TamSX3("C9_PEDIDO")[1])
	cItem    := PadR(cItem,    TamSX3("C9_ITEM")[1])
	cProduto := PadR(cSeqSC9,  TamSX3("C9_SEQUEN")[1])
	cProduto := PadR(cProduto, TamSX3("C9_PRODUTO")[1])
	SC9->(DbSetOrder(1)) //C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
	If !SC9->(DbSeek(xFilial('SC9')+cPedido+cItem+cSeqSC9+cProduto, .F.))
		lRet := .F.
	EndIf
EndIf

If cAcao == "1"
	//-- Verifica se o pedido gera OS na carga, caso contrário não considera a carga
	cCarga := SC9->C9_CARGA
	If !Empty(cCarga)
		SC5->(DbSetOrder(1))
		If SC5->(MsSeek(xFilial("SC5")+SC9->C9_PEDIDO)) .And. SC5->C5_GERAWMS == "1"
			cCarga := "" //Limpa a carga, pois a OS foi gerada no pedido
		EndIf
	EndIf
	//Somente valida se tiver a informação de DCF na tabela 
	If !Empty(SC9->C9_IDDCF)
		//-- Verifica se a ordem de serviço foi executada
		If WmsChkDCF("SC9",cCarga,,SC9->C9_SERVIC,/*Status*/"3",,SC9->C9_PEDIDO,SC9->C9_ITEM,SC9->C9_CLIENTE,SC9->C9_LOJA,SC9->C9_LOCAL,SC9->C9_PRODUTO,SC9->C9_LOTECTL,SC9->C9_NUMLOTE,/*NumSeq*/,SC9->C9_IDDCF)
			//Se já tem algo faturado, deve checar se tudo desta OS está finalizado
			//Se o pedido já está liberado pelo WMS, libera o mesmo para estorno
			If !Empty(SC9->C9_NFISCAL)
				If WmsChkSDB('1',,,"('2','3','4')")
					cMensagem := WmsFmtMsg(STR0004,{{"[VAR01]",AllTrim(DCF->DCF_DOCTO)+Iif(!Empty(DCF->DCF_SERIE),"/"+AllTrim(DCF->DCF_SERIE),"")},{"[VAR02]",AllTrim(DCF->DCF_CODPRO)}}) + CLRF // "SIGAWMS - OS [VAR01] - Produto: [VAR02]"
					cMensagem += STR0005+CLRF //"Existem atividades em andamento ou pendentes para esta"
					cMensagem += STR0006+CLRF //"ordem de serviço pelo processo WMS."
					cMensagem += STR0007 //"Deverá ser finalizado o processo WMS primeiro."
					WmsMessage(cMensagem,"WmsAvalSC9")
					lRet := .F.
				Else
					//Apaga o campo serviço e IDDCF deste item da SC9, para não estornar a OS
					RecLock('SC9',.F.)
					SC9->C9_IDDCF  := ""
					SC9->C9_STSERV := ""
					SC9->C9_SERVIC := ""
					MsUnlock()
				EndIf
			Else
				If lMntVol .And. WmsChkVol(SC9->C9_CARGA,SC9->C9_PEDIDO,SC9->C9_PRODUTO,SC9->C9_LOTECTL,SC9->C9_NUMLOTE)
					cMensagem := WmsFmtMsg(STR0004,{{"[VAR01]",AllTrim(DCF->DCF_DOCTO)+Iif(!Empty(DCF->DCF_SERIE),"/"+AllTrim(DCF->DCF_SERIE),"")},{"[VAR02]",AllTrim(DCF->DCF_CODPRO)}}) + CLRF // "SIGAWMS - OS [VAR01] - Produto: [VAR02]"
					cMensagem += STR0008+CRLF // "Existem volumes montados para esta ordem de serviço."
					cMensagem += STR0009 // "Os volumes deverão ser estornados manualmente."
					WmsMessage(cMensagem,"WmsAvalSC9")
					lRet := .F.
				ElseIf WmsChkConf(SC9->C9_CARGA,SC9->C9_PEDIDO,SC9->C9_PRODUTO,SC9->C9_LOTECTL,SC9->C9_NUMLOTE,SC9->C9_SERVIC)
					cMensagem := WmsFmtMsg(STR0004,{{"[VAR01]",AllTrim(DCF->DCF_DOCTO)+Iif(!Empty(DCF->DCF_SERIE),"/"+AllTrim(DCF->DCF_SERIE),"")},{"[VAR02]",AllTrim(DCF->DCF_CODPRO)}}) + CLRF // "SIGAWMS - OS [VAR01] - Produto: [VAR02]"
					cMensagem += STR0010+CRLF // "A conferência de expedição desta ordem de serviço já foi iniciada."
					cMensagem += STR0011 // "A conferência deverá ser estornada manualmente."
					WmsMessage(cMensagem,"WmsAvalSC9")
					lRet := .F.
				Else
					lRet := WmsAvalDCF("2")
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaSC9)
RestArea(aAreaSC5)
RestArea(aAreaAnt)
Return lRet

/*-----------------------------------------------------------------------------
Tem por objetivo estornar a quantidade liberada no pedido de venda de acordo com
a liberação do volume, atualizando informações no SC9 e excluindo o empenho para 
a SDC. No estorno sempre vai tentar aglutinar novamente a liberação no SC9
-----------------------------------------------------------------------------*/
Function WmsEstVC9(cPedido,cItem,cSeqSC9,cProduto,nQuant,nQuant2UM,lGeraEmp,cSequen)
Local aAreaAnt := GetArea()
Local lRet     := .T.
Local lWmsNew    := SuperGetMv("MV_WMSNEW",.F.,.F.)
Local lWmsAglu := SuperGetMV('MV_WMSAGLU',.F.,.F.) .Or. lWmsNew // Aglutina itens da nota fiscal de saida com mesmo Lote e Sub-Lote

Default nQuant2UM := ConvUM(cProduto, nQuant, 0, 2)
Default lGeraEmp  := .T.
Default cSequen   := cSeqSC9
	cPedido  := PadR(cPedido,  TamSx3("C9_PEDIDO")[1])
	cItem    := PadR(cItem,    TamSx3("C9_ITEM")[1])
	cSeqSC9  := PadR(cSeqSC9,  TamSx3("C9_SEQUEN")[1])
	cProduto := PadR(cProduto, TamSx3("C9_PRODUTO")[1])
	
	SC9->(dbSetOrder(1))
	If SC9->(dbSeek(xFilial("SC9")+cPedido+cItem+cSeqSC9+cProduto))
		// Aglutina itens da nota fiscal de saida com mesmo Lote e Sub-Lote
		If lWmsAglu .And. cSeqSC9 != "01" .And.;
			WmsAgluSC9(SC9->C9_CARGA,cPedido,cItem,cProduto,SC9->C9_LOTECTL,SC9->C9_NUMLOTE,Nil,nQuant,nQuant2UM,SC9->C9_LOCAL,SC9->C9_ENDPAD,SC9->C9_IDDCF,.F.,lGeraEmp,@cSequen)
			// Deve diminuir a quantidade da SC9 atual apenas
			RecLock("SC9", .F.)
			SC9->C9_QTDLIB  -= nQuant
			SC9->C9_QTDLIB2 -= nQuant2UM
			If QtdComp(SC9->C9_QTDLIB) <= 0
				SC9->(DbDelete())
			EndIf
			SC9->(MsUnlock())
			// Estorna o empenho gerado para esta sequencia
			If lGeraEmp
				lRet := WmsAtuSDC("SC6",/*cOp*/,/*cTrt*/,cPedido,cItem,cSeqSC9,cProduto,SC9->C9_LOTECTL,SC9->C9_NUMLOTE,SC9->C9_NUMSERI,nQuant,nQuant2UM,SC9->C9_LOCAL,SC9->C9_ENDPAD,SC9->C9_IDDCF,1,.T.)
			EndIf
		Else
			// Se for estorno de volume ou item do volume, pode ser que corresponda apenas a
			// uma fração da quantidade liberada na SC9 e, portanto, deve dividir e bloquear
			// apenas a quantidade estornada, mantendo o restante liberado.
			// Obs.: A função WmsDivSC9() já está preparada para realizar o bloqueio total
			// do registro caso a quantidade a estornar seja igual a quantidade liberada.
			lRet := WmsDivSC9(SC9->C9_CARGA,SC9->C9_PEDIDO,SC9->C9_ITEM,SC9->C9_PRODUTO,SC9->C9_SERVIC,SC9->C9_LOTECTL,SC9->C9_NUMLOTE,SC9->C9_NUMSERI,nQuant,,SC9->C9_LOCAL,SC9->C9_ENDPAD,SC9->C9_IDDCF,.F.,,,SC9->(Recno()))
		EndIf
	EndIf

	RestArea(aAreaAnt)
Return lRet

/*-----------------------------------------------------------------------------
Tem por objetivo integrar com o WMS as liberações de pedidos de venda
-----------------------------------------------------------------------------*/
Function WmsIntPed(nRecnoSC9)
Local aAreaSC9 := SC9->(GetArea())
Local lRet     := .T.
Local nPosDCF  := 0
Local lWmsNew  := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local aLibDCF  := WmsLibDCF() // Busca referencia do array WMS
Local oOrdServ := WmsOrdSer() // Busca referencia do objeto WMS

	SC9->(dbGoTo(nRecnoSC9))
	If !lWmsNew
		WmsCriaDCF('SC9',,,,@nPosDCF)
		//-- Verifica se a execucao do servico de wms sera automatica
		If Empty(nPosDCF)
			lRet := .F.
		ElseIf WmsVldSrv('4',SC9->C9_SERVIC)
			AAdd(aLibDCF,nPosDCF)
		EndIf
	Else
		If oOrdServ == Nil
			oOrdServ := WMSDTCOrdemServicoCreate():New()
			WmsOrdSer(oOrdServ) // Atualiza referencia do objeto WMS
		EndIf
		oOrdServ:SetDocto(SC9->C9_PEDIDO)
		oOrdServ:SetSerie(SC9->C9_ITEM)
		oOrdServ:SetSeqSC9(SC9->C9_SEQUEN)
		oOrdServ:oProdLote:SetProduto(SC9->C9_PRODUTO)
		oOrdServ:SetOrigem('SC9')
		If !oOrdServ:CreateDCF()
			WmsMessage(oOrdServ:GetErro(),"WmsIntPed",1)
			lRet := .F.
		EndIf
	EndIf

	RestArea(aAreaSC9)
Return lRet

/*-----------------------------------------------------------------------------
Tem por objetivo executar as ordens de serviço geradas na integração com o WMS
-----------------------------------------------------------------------------*/
Function WmsAvalExe()
   WmsExeServ()
Return Nil
/*
Equilazação dos itens da conferencia de expedição que possuem volume,
para manter a relação das sequencias liberadas do SC9 e possibilitar
o estorno parcial da liberação.
*/
Function WmsEqizSeq(lEstorno,cPedido,cItem,cProduto)
Local aAreaAnt := GetArea()
Local aNewD04 := {}
Local lRet := .T.
Local cQuery := ""
Local cAliasQry := ""
Local cMaxSeq := ""
Local nQtdResto := 0
Local nQtdConf := 0
Local nRecnoD04 := 0
	
	If !lEstorno
		// Traz a relação entre DCV e D04 para ajustar as sequencias do D04
		cQuery := " SELECT DCV.DCV_PEDIDO,"
		cQuery +=        " DCV.DCV_ITEM,"
		cQuery +=        " DCV.DCV_SEQUEN,"
		cQuery +=        " DCV.DCV_CODPRO,"
		cQuery +=        " SUM(DCV.DCV_QUANT) DCV_QUANT,"
		cQuery +=        " D04.R_E_C_N_O_ D04_RECNO,"
		cQuery +=        " D04.D04_PEDIDO,"
		cQuery +=        " D04.D04_ITEM,"
		cQuery +=        " D04.D04_SEQUEN,"
		cQuery +=        " D04.D04_CODPRO,"
		cQuery +=        " D04.D04_QTCONF"
		cQuery +=   " FROM "+RetSqlName("DCV")+" DCV"
		cQuery +=   " LEFT JOIN "+RetSqlName("D04")+" D04"
		cQuery +=     " ON D04.D04_FILIAL = '"+xFilial("D04")+"'"
		cQuery +=    " AND DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
		cQuery +=    " AND D04.D04_PEDIDO = DCV.DCV_PEDIDO"
		cQuery +=    " AND D04.D04_ITEM = DCV.DCV_ITEM"
		cQuery +=    " AND D04.D04_SEQUEN = DCV.DCV_SEQUEN"
		cQuery +=    " AND D04.D04_CODPRO = DCV.DCV_CODPRO"
		cQuery +=    " AND D04.D_E_L_E_T_ = ' '"
		cQuery +=  " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
		cQuery +=    " AND DCV.DCV_PEDIDO = '"+cPedido+"'"
		cQuery +=    " AND DCV.DCV_ITEM = '"+cItem+"'"
		cQuery +=    " AND DCV.DCV_PRDORI = '"+cProduto+"'"
		cQuery +=    " AND DCV.D_E_L_E_T_ = ' '"
		cQuery +=  " GROUP BY DCV.DCV_PEDIDO,"
		cQuery +=        " DCV.DCV_ITEM,"
		cQuery +=        " DCV.DCV_SEQUEN,"
		cQuery +=        " DCV.DCV_CODPRO,"
		cQuery +=        " DCV.DCV_QUANT,"
		cQuery +=        " D04.R_E_C_N_O_,"
		cQuery +=        " D04.D04_PEDIDO,"
		cQuery +=        " D04.D04_ITEM,"
		cQuery +=        " D04.D04_SEQUEN,"
		cQuery +=        " D04.D04_CODPRO,"
		cQuery +=        " D04.D04_QTCONF"
		cQuery +=  " ORDER BY DCV.DCV_PEDIDO,"
		cQuery +=           " DCV.DCV_ITEM,"
		cQuery +=           " DCV.DCV_SEQUEN,"
		cQuery +=           " DCV.DCV_CODPRO"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		Do While (cAliasQry)->(!Eof())
			// Caso exista uma D04 com a sequencia
			If !Empty((cAliasQry)->D04_RECNO)
				// Ajusta as quantidades referentes a sequencia liberada
				If ( (cAliasQry)->DCV_QUANT < (cAliasQry)->D04_QTCONF )
					nQtdResto := (cAliasQry)->D04_QTCONF - (cAliasQry)->DCV_QUANT
					// Quebra a quantidade referente ao sequen correspondente
					D04->(dbGoto((cAliasQry)->D04_RECNO))
					RecLock("D04",.F.)
					D04->D04_QTCONF -= nQtdResto
					D04->(MsUnlock())
					
					If nQtdResto > 0
						cMaxSeq := GetMaxSeq(cAliasQry)
						// Cria uma cópia do registro com um novo sequen
						WmsCopyReg("D04")
						D04->D04_SEQUEN := Soma1(cMaxSeq) // Adiciona +1 na sequencia para não haver chave duplicada
						D04->D04_QTCONF := nQtdResto
						D04->(MsUnlock())
						// Adiciona o registro no array com novas sequencias da conferencia para atualização posterior
						aAdd(aNewD04,{D04->D04_PEDIDO,D04->D04_ITEM,D04->D04_SEQUEN,D04->D04_CODPRO,D04->D04_QTCONF,D04->(Recno())})
					EndIf
				EndIf
			Else
				// Quando existir uma sequencia na DCV que não está no D04, analiza com base nos registros novos criados
				If Len(aNewD04) > 0
					nPosReg := aScan(aNewD04,{|x| x[1]+x[2]+x[4] == (cAliasQry)->DCV_PEDIDO+(cAliasQry)->DCV_ITEM+(cAliasQry)->DCV_CODPRO})
					
					If nPosReg > 0
						nQtdConf  := aNewD04[nPosReg][5]
						nRecnoD04 := aNewD04[nPosReg][6]
						
						// Substitui o sequen e a quantidade e caso fique alguma coisa, atualiza o array
						If ( (cAliasQry)->DCV_QUANT < nQtdConf )
							nQtdResto := nQtdConf - (cAliasQry)->DCV_QUANT
							// Quebra a quantidade referente ao sequen correspondente
							D04->(dbGoto(nRecnoD04))
							RecLock("D04",.F.)
							D04->D04_QTCONF -= nQtdResto
							If D04->D04_SEQUEN != (cAliasQry)->DCV_SEQUEN
								D04->D04_SEQUEN := (cAliasQry)->DCV_SEQUEN // Certifica que o sequen fique igual ao DCV
							EndIf
							D04->(MsUnlock())
							
							If nQtdResto > 0
								cMaxSeq := GetMaxSeq(cAliasQry)
								// Cria uma cópia do registro com um novo sequen
								WmsCopyReg("D04")
								D04->D04_SEQUEN := Soma1(cMaxSeq) // Adiciona +1 na sequencia para não haver chave duplicada
								D04->D04_QTCONF := nQtdResto
								D04->(MsUnlock())
								
								// Atualiza o registro no array com novas sequencias da conferencia para atualização posterior, caso houver
								aNewD04[nPosReg][1] := D04->D04_PEDIDO
								aNewD04[nPosReg][2] := D04->D04_ITEM
								aNewD04[nPosReg][3] := D04->D04_SEQUEN
								aNewD04[nPosReg][4] := D04->D04_CODPRO
								aNewD04[nPosReg][5] := D04->D04_QTCONF
								aNewD04[nPosReg][6] := D04->(Recno())
							EndIf
						ElseIf ( (cAliasQry)->DCV_QUANT == nQtdConf )
							// Quando não há mais o que quebrar, certifica que a ultima sequencia está atualizada
							D04->(dbGoto(nRecnoD04))
							If D04->D04_SEQUEN != (cAliasQry)->DCV_SEQUEN
								RecLock("D04",.F.)
								D04->D04_SEQUEN := (cAliasQry)->DCV_SEQUEN // Certifica que o sequen fique igual ao DCV
								D04->(MsUnlock())
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())
	Else
		// Traz a relação entre DCV e D04 para ajustar as sequencias do D04 quando estorna a liberação da DCV
		cQuery := "SELECT DCV.DCV_PEDIDO,"
		cQuery +=       " DCV.DCV_ITEM,"
		cQuery +=       " DCV.DCV_SEQUEN,"
		cQuery +=       " DCV.DCV_CODPRO,"
		cQuery +=       " SUM(DCV.DCV_QUANT) DCV_QUANT,"
		cQuery +=       " D04.R_E_C_N_O_ D04_RECNO,"
		cQuery +=       " D04.D04_PEDIDO,"
		cQuery +=       " D04.D04_ITEM,"
		cQuery +=       " D04.D04_SEQUEN,"
		cQuery +=       " D04.D04_CODPRO,"
		cQuery +=       " D04.D04_QTCONF"
		cQuery +=  " FROM "+RetSqlName("D04")+" D04"
		cQuery +=  " LEFT JOIN "+RetSqlName("DCV")+" DCV"
		cQuery +=    " ON DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
		cQuery +=   " AND D04.D04_FILIAL = '"+xFilial("D04")+"'"
		cQuery +=   " AND DCV.DCV_PEDIDO = D04.D04_PEDIDO"
		cQuery +=   " AND DCV.DCV_ITEM = D04.D04_ITEM"
		cQuery +=   " AND DCV.DCV_SEQUEN = D04.D04_SEQUEN"
		cQuery +=   " AND DCV.DCV_CODPRO = D04.D04_CODPRO"
		cQuery +=   " AND DCV.D_E_L_E_T_ = ' '"
		cQuery += " WHERE D04.D04_FILIAL = '"+xFilial("D04")+"'"
		cQuery +=   " AND D04.D04_PEDIDO = '"+cPedido+"'"
		cQuery +=   " AND D04.D04_ITEM = '"+cItem+"'"
		cQuery +=   " AND D04.D04_PRDORI = '"+cProduto+"'"
		cQuery +=   " AND D04.D_E_L_E_T_ = ' '"
		cQuery += " GROUP BY D04.D04_PEDIDO,"
		cQuery +=       " D04.D04_ITEM,"
		cQuery +=       " D04.D04_SEQUEN,"
		cQuery +=       " D04.D04_CODPRO,"
		cQuery +=       " D04.D04_QTCONF,"
		cQuery +=       " D04.R_E_C_N_O_,"
		cQuery +=       " DCV.DCV_PEDIDO,"
		cQuery +=       " DCV.DCV_ITEM,"
		cQuery +=       " DCV.DCV_SEQUEN,"
		cQuery +=       " DCV.DCV_CODPRO,"
		cQuery +=       " DCV.DCV_QUANT"
		cQuery += " ORDER BY D04.D04_PEDIDO,"
		cQuery +=          " D04.D04_ITEM,"
		cQuery +=          " D04.D04_SEQUEN,"
		cQuery +=          " D04.D04_CODPRO"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		Do While (cAliasQry)->(!Eof())
			// Caso ainda exista um DCV com o mesmo sequen
			If !Empty((cAliasQry)->DCV_SEQUEN)
				If (cAliasQry)->DCV_QUANT > (cAliasQry)->D04_QTCONF
					nQtdResto := (cAliasQry)->DCV_QUANT - (cAliasQry)->D04_QTCONF
					// Atualiza a quantidade referente ao sequen correspondente
					D04->(dbGoto((cAliasQry)->D04_RECNO))
					RecLock("D04",.F.)
					D04->D04_QTCONF += nQtdResto
					D04->(MsUnlock())
				ElseIf (cAliasQry)->DCV_QUANT < (cAliasQry)->D04_QTCONF
					nQtdResto := (cAliasQry)->D04_QTCONF - (cAliasQry)->DCV_QUANT
					// Atualiza a quantidade referente ao sequen correspondente
					D04->(dbGoto((cAliasQry)->D04_RECNO))
					RecLock("D04",.F.)
					D04->D04_QTCONF -= nQtdResto
					D04->(MsUnlock())
				EndIf
			Else
				// Exclui a D04 quando não existe a sequencia na DCV
				D04->(dbGoto((cAliasQry)->D04_RECNO))
				RecLock("D04",.F.)
				D04->(dbDelete())
				D04->(MsUnlock())
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())
	EndIf
	
RestArea(aAreaAnt)
Return lRet

Static Function GetMaxSeq(cAliasQry)
Local aAreaAnt := GetArea()
Local cSeq := ""
Local cAliasD04 := ""
Local cQuery := ""

	cQuery := "SELECT MAX(D04.D04_SEQUEN) D04_SEQUEN"
	cQuery +=  " FROM "+RetSqlName("D04")+" D04"
	cQuery += " WHERE D04.D04_FILIAL = '"+xFilial("D04")+"'"
	cQuery +=   " AND D04.D04_PEDIDO = '"+(cAliasQry)->D04_PEDIDO+"'"
	cQuery +=   " AND D04.D04_ITEM = '"+(cAliasQry)->D04_ITEM+"'"
	cQuery +=   " AND D04.D04_CODPRO = '"+(cAliasQry)->D04_CODPRO+"'"
	cQuery +=   " AND D04.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD04 := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD04,.F.,.T.)
	If (cAliasD04)->(!Eof())
		cSeq := (cAliasD04)->D04_SEQUEN
	EndIf
	(cAliasD04)->(dbCloseArea())

RestArea(aAreaAnt)
Return cSeq

Function WmsAvalSD2(nRecnoSD2)
Local lRet       := .T.
Local cAliasSC9  := ""
Local cQuery     := ""
Local aAreaSD2   := SD2->(GetArea())
Local oOrdSerRev := Nil

	If !Empty(nRecnoSD2) .And. nRecnoSD2 > 0
		SD2->(dbGoTo(nRecnoSD2))
		cQuery := "SELECT SC9.C9_IDDCF, SC9.C9_SEQUEN"
		cQuery +=  " FROM "+RetSqlName("SC9")+" SC9"
		cQuery += " WHERE SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
		cQuery +=   " AND SC9.C9_PEDIDO = '"+SD2->D2_PEDIDO+"'"
		cQuery +=   " AND SC9.C9_ITEM = '"+SD2->D2_ITEMPV+"'"
		cQuery +=   " AND SC9.C9_PRODUTO = '"+SD2->D2_COD+"'"
		cQuery +=   " AND SC9.C9_NFISCAL = '"+SD2->D2_DOC+"'"
		cQuery +=   " AND SC9.C9_IDDCF > '0'"
		cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
		cAliasSC9 := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
		If (cAliasSC9)->(!Eof())
			oOrdSerRev := WMSDTCOrdemServicoReverse():New()
			oOrdSerRev:SetIdDCF((cAliasSC9)->C9_IDDCF)
			If oOrdSerRev:LoadData()
				oOrdSerRev:SetHasCart(.T.)
				If !oOrdSerRev:CanReverse()	
					WmsMessage(oOrdSerRev:GetErro(),,1)
					lRet := .F.
				EndIf
			EndIf
		EndIf
		(cAliasSC9)->(dbCloseArea())
	EndIf
	RestArea(aAreaSD2)
	
Return lRet

Function WmsUndoPed(nRecnoSC9,lEstPed,cNFiscal,nQuant)
Local lRet      := .T.
Local lWmsNew   := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local oEstEnder := Iif(lWmsNew,WMSDTCEstoqueEndereco():New(),Nil)
Local oOrdServ  := Iif(lWmsNew,WMSDTCOrdemServico():New(),Nil)

Default lEstPed   := .T.
Default cNFiscal  := ""

	If !lWmsNew
		lRet := WmsDelDCF("1","SC9")
	Else
		If !Empty(cNFiscal)
			oEstEnder:UndoFatur(nRecnoSC9,!lEstPed,cNFiscal, SD2->D2_NUMSEQ)
			If lEstPed
				lRet := oOrdServ:CancelSC9(lEstPed,nRecnoSC9,nQuant,.T. /*lPedFat*/)
			EndIf
		Else
			lRet := oOrdServ:CancelSC9(lEstPed,nRecnoSC9,nQuant)
		EndIf
	EndIf
Return lRet
//----------------------------------------------------------------------------
/*/{Protheus.doc} WmsSeqSC9
Chamada por MaDelNfs (mata521) na exclusão da nota fiscal 'Apto a Faturar'
para atualizar a chave da SC9 nas tabelas DCV, D04 e SDC.
@author felipe.m
@since 29/12/2017
@version 1.0
/*/
//----------------------------------------------------------------------------
Function WmsSeqSC9(nRecSC9,cSeqSC9)
Local aAreaAnt := GetArea()
Local lRet := .T.
Local cQuery := ""
Local cAliasQry := ""
	
	If !(nRecSC9 == SC9->(Recno()))
		SC9->(dbGoTo(nRecSC9))
	EndIf
	// Procura os itens de volumes com a chave da SC9 antiga
	cQuery := "SELECT R_E_C_N_O_ RECNODCV"
	cQuery +=  " FROM "+RetSqlName("DCV")
	cQuery += " WHERE DCV_FILIAL = '"+xFilial("DCV")+"'"
	cQuery +=   " AND DCV_PEDIDO = '"+SC9->C9_PEDIDO+"'"
	cQuery +=   " AND DCV_ITEM   = '"+SC9->C9_ITEM+"'"
	cQuery +=   " AND DCV_SEQUEN = '"+cSeqSC9+"'"
	cQuery +=   " AND DCV_PRDORI = '"+SC9->C9_PRODUTO+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof())
		
		DCV->(dbGoTo((cAliasQry)->RECNODCV))
		RecLock("DCV",.F.)
		DCV->DCV_SEQUEN := SC9->C9_SEQUEN // Substitui a nova liberação
		DCV->(MsUnlock())
		
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	
	// Procura os intes da conferência de expedição com a chave da SC9 antiga
	cQuery := "SELECT R_E_C_N_O_ RECNOD04"
	cQuery +=  " FROM "+RetSqlName("D04")
	cQuery += " WHERE D04_FILIAL = '"+xFilial("D04")+"'"
	cQuery +=   " AND D04_PEDIDO = '"+SC9->C9_PEDIDO+"'"
	cQuery +=   " AND D04_ITEM   = '"+SC9->C9_ITEM+"'"
	cQuery +=   " AND D04_SEQUEN = '"+cSeqSC9+"'"
	cQuery +=   " AND D04_PRDORI = '"+SC9->C9_PRODUTO+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof())
		
		D04->(dbGoTo((cAliasQry)->RECNOD04))
		RecLock("D04",.F.)
		D04->D04_SEQUEN := SC9->C9_SEQUEN // Substitui a nova liberação
		D04->(MsUnlock())
		
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	
	cQuery := "SELECT R_E_C_N_O_ RECNOSDC"
	cQuery +=  " FROM "+RetSqlName("SDC")
	cQuery += " WHERE DC_FILIAL  = '"+xFilial("SDC")+"'"
	cQuery +=   " AND DC_LOCAL   = '"+SC9->C9_LOCAL+"'"
	cQuery +=   " AND DC_ORIGEM  = 'SC6'"
	cQuery +=   " AND DC_PEDIDO  = '"+SC9->C9_PEDIDO+"'"
	cQuery +=   " AND DC_ITEM    = '"+SC9->C9_ITEM+"'"
	cQuery +=   " AND DC_SEQ     = '"+cSeqSC9+"'"
	cQuery +=   " AND DC_LOTECTL = '"+SC9->C9_LOTECTL+"'"
	cQuery +=   " AND DC_NUMLOTE = '"+SC9->C9_NUMLOTE+"'"
	cQuery +=   " AND DC_NUMSERI = '"+SC9->C9_NUMSERI+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof())
		
		SDC->(dbGoTo((cAliasQry)->RECNOSDC))
		RecLock("SDC",.F.)
		SDC->DC_SEQ := SC9->C9_SEQUEN // Substitui a nova liberação
		SDC->(MsUnlock())
		
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	
	RestArea(aAreaAnt)
Return lRet
//---------------------------------------------------------
/*/{Protheus.doc} WmsVpaMov
Valida se permite alterar a quantidade
@author SQUAD WMS Protheus
@since 09/01/2018
@version 1.0
@param oMovimento objeto
@param lQtdMaior, Logico, (Consideração de quantidade maior que a original)
@param nQuant, Numerico, (Quantidade movimento)
@obs É necessário instânciar a classe de movimentos serviço
armazém como oMovimento ja carregado antes de chamar a função.
/*/
//---------------------------------------------------------
Function WmsVpaMov(oMovimento,lQtdMaior,nQuant)
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local nPerToler := SuperGetMV('MV_WMSQSEP',.F., 0 ) / 100 // Permite Qtde a maior Separac. / Reabast. RF
Local nQtdToler := 0
Local nQtdMaior := 0
Local nQtdMvto  := 0
Local nQtdOrig  := oMovimento:GetQtdMov()
Local oEstEnder := oMovimento:oEstEnder
Default nQuant  := 0
	If !oMovimento:oMovServic:ChkSepara()
		oMovimento:SetErro(STR0012) // Ação permitida somente para serviços de separação!
		lRet := .F.	
	EndIf
	If lRet .And. !oMovimento:IsPriAtiv()
		oMovimento:SetErro(STR0013) // Ação permitida somente na primeira atividade!
		lRet := .F.
	EndIf
	If lRet .And. !(oMovimento:oOrdServ:oProdLote:GetProduto() == oMovimento:oMovPrdLot:GetProduto())
		oMovimento:SetErro(WmsFmtMsg(STR0014,{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",oMovimento:oOrdServ:oProdLote:GetProduto()}})) //Produto: [VAR01] é componente do produto: [VAR02] e não pode ter a quantidade alterada!
		lRet := .F.
	EndIf

	If lRet
		// Verifica se o movimento está aglutinado
		If oMovimento:GetAgluti() == "1"
			oMovimento:SetErro(STR0015) //Atividade está aglutinada, não permite separar quantidade diferente da solicitada.
			lRet := .F.
		// Verifica se a tarefa possui outras atividades que estão aglutinadas
		ElseIf HasOthAgl(oMovimento)
			oMovimento:SetErro(STR0018) //Atividade posterior está aglutinada, não permite separar quantidade diferente da solicitada.
			lRet := .F.
		EndIf
	EndIf

	If lRet .And. lQtdMaior
		// Caso um outro movimento já tenha separado uma quantidade diferente, calcula com esta quantidade já
		nQtdToler := oMovimento:oOrdServ:GetQtdOri() * nPerToler
		nQtdMaior := oMovimento:oOrdServ:GetQuant() - oMovimento:oOrdServ:GetQtdOri()

		If QtdComp(nQtdMaior+nQuant) > QtdComp(nQtdToler)
			oMovimento:SetErro(STR0016) //Total ultrapassa a quantidade de tolerância a maior para a ordem de serviço.
			lRet := .F.
		EndIf

		If lRet
			// Verifica saldo do endereço origem quando quantidade solicita a maior
			oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndOri:GetArmazem())
			oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndOri:GetEnder())
			oEstEnder:oProdLote:SetArmazem(oMovimento:oMovPrdLot:GetArmazem())
			oEstEnder:oProdLote:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())     // Produto Origem
			oEstEnder:oProdLote:SetProduto(oMovimento:oMovPrdLot:GetProduto())
			oEstEnder:oProdLote:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
			oEstEnder:oProdLote:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
			oEstEnder:oProdLote:SetNumSer(oMovimento:oMovPrdLot:GetNumSer())
			oEstEnder:LoadData()
			nSaldoPrd := oEstEnder:GetQtdEst() - (oEstEnder:GetQtdSpr()+ oEstEnder:GetQtdEmp() + oEstEnder:GetQtdBlq() )
			// Utiliza soma pois somente as saídas retorna saldo negativo
			If (QtdComp(nSaldoPrd) < QtdComp(nQuant))
				oMovimento:SetErro(WmsFmtMsg(STR0017,{{"[VAR01]",Transf(nSaldoPrd,PesqPictQt('D12_QTDMOV',14))}})) // Endereço não possui saldo de estoque suficiente. Saldo disponível: [VAR01]
				lRet := .F.
			EndIf
		EndIf
	EndIf
Return lRet
//---------------------------------------------------------
/*/{Protheus.doc} WmsMovApl
Atualiza liberação do pedido
@author SQUAD WMS Protheus
@since 09/01/2018
@version 1.0
@param oMovimento objeto
@param nQtdOrig, Numerico, (Quantidade original)
@param nQtdMvto, Numerico, (Quantidade movimento)
@obs É necessário instânciar a classe de movimentos serviço
armazém como oMovimento ja carregado antes de chamar a função.
/*/
//---------------------------------------------------------
Function WmsMovApl(oMovimento,nQtdOrig,nQtdMvto) //WMSV030ALP
Local aAreaAnt  := GetArea()
Local aAreaSB2  := SB2->(GetArea())
Local aAreaSC9  := SC9->(GetArea())
Local lRet      := .T.
Local nQtAbat   := 0
Local cQuery    := ""
Local cAliasSC9 := ""
Local cAliasSUM := ""
Local aLocaliz  := {}
Local aDlEstC9  := {}
Local lDlEstC9  := .T.
Local lQtdMaior := QtdComp(nQtdOrig) < QtdComp(nQtdMvto)
Local nQuant    := Iif(lQtdMaior,nQtdMvto-nQtdOrig,nQtdOrig-nQtdMvto)
Local lDelSC9   := .F.
	// P.E. para manipular o estorno da liberação do pedido
	// O retorno deve ser .T. para que o processo não tome o padrão
	If lDLVESTC9
		aDlEstC9 := ExecBlock("DLVESTC9",.F.,.F.,{lDlEstC9,{oMovimento:GetRecno()},nQtdOrig,nQtdMvto,.F.})
		If ValType(aDlEstC9) == "A" .And. Len(aDlEstC9) >= 2
			lDlEstC9 := aDlEstC9[1]
			lRet     := aDlEstC9[2]
		EndIf
	EndIf

	If lDlEstC9
		// Localiza Liberações do Pedido e subtrai a diferença
		cQuery := "SELECT SC9.R_E_C_N_O_ RECNOSC9 "
		cQuery +=  " FROM "+RetSqlName("SC9")+" SC9 "
		cQuery += " WHERE SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
		cQuery +=   " AND SC9.C9_IDDCF = '"+oMovimento:GetIdDCF()+"'"
		cQuery +=   " AND SC9.C9_LOCAL = '"+oMovimento:oMovPrdLot:GetArmazem()+"'"
		cQuery +=   " AND SC9.C9_PRODUTO = '"+oMovimento:oMovPrdLot:GetProduto()+"'"
		cQuery +=   " AND SC9.C9_LOTECTL = '"+oMovimento:oMovPrdLot:GetLoteCtl()+"'"
		cQuery +=   " AND SC9.C9_NUMLOTE = '"+oMovimento:oMovPrdLot:GetNumLote()+"'"
		cQuery +=   " AND SC9.C9_BLWMS = '01'"
		cQuery +=   " AND SC9.C9_BLEST = '  '"
		cQuery +=   " AND SC9.C9_BLCRED = '  '"
		cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
		cAliasSC9 := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
		While (cAliasSC9)->(!Eof()) .And. QtdComp(nQuant) > 0
			SC9->(DbGoTo((cAliasSC9)->RECNOSC9))
			nQtAbat := 0
			If lQtdMaior .OR. QtdComp(SC9->C9_QTDLIB) >= QtdComp(nQuant)
				nQtAbat := nQuant
				nQuant  := 0
			Else
				nQtAbat := SC9->C9_QTDLIB
				nQuant  -= nQtAbat
			EndIf
			// Itens Pedidos de Vendas
			SC6->(DbSetOrder(1))
			SC6->(MsSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM))
			// 2.Estorno do SC9 / Estorno da Liberacao de 6.Estoque/4.Credito do SC9 / WMS
			aLocaliz := {{ "","","","",SC9->C9_QTDLIB,,Ctod(""),"","","",SC9->C9_LOCAL,0}}
			MaAvalSC9("SC9",2,aLocaliz,Nil,Nil,Nil,Nil,Nil,Nil,,.F.,,.F.)
			//-- Atualiza quantidade liberada
			RecLock("SC9",.F.)
			SC9->C9_BLEST   := " "
			SC9->C9_BLCRED  := " "
			SC9->C9_QTDLIB  := Iif(lQtdMaior,(SC9->C9_QTDLIB + nQtAbat),(SC9->C9_QTDLIB - nQtAbat))
			SC9->C9_QTDLIB2 := ConvUm(SC9->C9_PRODUTO,SC9->C9_QTDLIB,0,2)
			If QtdComp(SC9->C9_QTDLIB) <= 0
				lDelSC9 := .T.
				SC9->(DbDelete())
			EndIf
			SC9->(MsUnlock())
			SC9->(DbCommit()) //-- Força enviar para o banco a atualização da SC9
			RecLock("SC6",.F.)
			// Atualiza item do pedido de venda
			SC6->C6_QTDLIB  := SC9->C9_QTDLIB
			SC6->C6_QTDLIB2 := SC9->C9_QTDLIB2
			If lQtdMaior
				//-- Deve calcular tudo o que já possui liberado do pedido de venda
				cQuery := "SELECT SUM(SC9.C9_QTDLIB) SUM_QTDLIB "
				cQuery +=  " FROM "+RetSqlName("SC9")+" SC9 "
				cQuery += " WHERE SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
				cQuery +=   " AND SC9.C9_PEDIDO = '"+SC9->C9_PEDIDO+"' "
				cQuery +=   " AND SC9.C9_ITEM   = '"+SC9->C9_ITEM+"'"
				cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasSUM  := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSUM,.F.,.T.)
				If QtdComp((cAliasSUM)->SUM_QTDLIB) > QtdComp(SC6->C6_QTDVEN)
					SC6->C6_QTDVEN := (cAliasSUM)->SUM_QTDLIB
					SC6->C6_UNSVEN := ConvUM(SC6->C6_PRODUTO,SC6->C6_QTDVEN,0,2)
				EndIf
				(cAliasSUM)->(DbCloseArea())
			EndIf
			SC6->(MsUnlock())
			//-- Atualiza Credito
			If !lDelSC9
				aLocaliz := {{ "","","","",SC9->C9_QTDLIB,,Ctod(""),"","","",SC9->C9_LOCAL,0}}
				MaAvalSC9("SC9",1,aLocaliz,Nil,Nil,Nil,Nil,Nil,Nil,,.F.,,.F.)
			EndIf
			(cAliasSC9)->(DbSkip())
		EndDo
		(cAliasSC9)->(DbCloseArea())
	EndIf

	RestArea(aAreaSB2)
	RestArea(aAreaSC9)
	RestArea(aAreaAnt)
Return lRet
//---------------------------------------------------------
/*/{Protheus.doc} WmsAQtdMov
Ajusta quantidade movimento
@author SQUAD WMS Protheus
@since 26/05/2015
@version 1.0
@param oMovimento objeto
@param ltarAtual, Logico, (Atualização por tarefa)
@param lQtdMaior, Logico, (Consideração de quantidade maior que a original)
@param nQtdOrig, Numerico, (Quantidade original)
@param nQtdMvto, Numerico, (Quantidade movimento)
@obs É necessário instânciar a classe de movimentos serviço
armazém como oMovimento ja carregado antes de chamar a função.
/*/
//---------------------------------------------------------
Function WmsAQtdMov(oMovimento,lTarAtual, nQtdOrig, nQtdMvto) //WMSV030ASC
Local lRet      := .T.
Local cQuery    := ""
Local cAliasD12 := GetNextAlias()
Local oMovAux1  := WMSDTCMovimentosServicoArmazem():New()
Local oRelacMov := WMSDTCRelacionamentoMovimentosServicoArmazem():New()

	cQuery := "SELECT D12.R_E_C_N_O_ RECNOD12"
	cQuery += " FROM "+RetSqlName('D12')+" D12"
	cQuery += " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_DOC    = '"+oMovimento:oOrdServ:GetDocto()+"'"
	cQuery +=   " AND D12.D12_SERIE  = '"+oMovimento:oOrdServ:GetSerie()+"'"
	cQuery +=   " AND D12.D12_CLIFOR = '"+oMovimento:oOrdServ:GetCliFor()+"'"
	cQuery +=   " AND D12.D12_LOJA   = '"+oMovimento:oOrdServ:GetLoja()+"'"
	cQuery +=   " AND D12.D12_PRODUT = '"+oMovimento:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D12.D12_SERVIC = '"+oMovimento:oMovServic:GetServico()+"'"
	cQuery +=   " AND D12.D12_LOTECT = '"+oMovimento:oMovPrdLot:GetLoteCtl()+"'"
	cQuery +=   " AND D12.D12_NUMLOT = '"+oMovimento:oMovPrdLot:GetNumLote()+"'"
	If lTarAtual
		cQuery +=   " AND D12.D12_TAREFA = '"+oMovimento:oMovServic:GetTarefa()+"'"
		cQuery +=   " AND D12.D12_IDMOV  = '"+oMovimento:GetIdMovto()+"'"
	Else
		cQuery +=   " AND D12.D12_ORDTAR > '"+oMovimento:oMovServic:GetOrdem()+"'"
	EndIf
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	// Subtrai quantidade cortada do D12
	While (cAliasD12)->(!Eof())
		oMovAux1:GoToD12((cAliasD12)->RECNOD12)
		oMovAux1:SetQtdMov(oMovAux1:GetQtdMov() + (nQtdMvto-nQtdOrig))
		// Se zerar estorna o registro do D12
		If QtdComp(oMovAux1:GetQtdMov()) <= QtdComp(0)
			oMovAux1:SetStatus('0')
			oMovAux1:SetPrAuto(oMovimento:GetPrAuto())
			oMovAux1:SetDataIni(oMovimento:GetDataIni())
			oMovAux1:SetHoraIni(oMovimento:GetHoraIni())
			oMovAux1:SetDataFim(oMovimento:GetDataFim())
			oMovAux1:SetHoraFim(oMovimento:GetHoraFim())
			oMovAux1:SetRecHum(oMovimento:GetRecHum())
			oMovAux1:SetRadioF(oMovimento:GetRadioF())
		EndIf
		oMovAux1:UpdateD12()
		// Atualiza DCR
		oRelacMov:SetIdOrig(oMovAux1:GetIdDCF())
		oRelacMov:SetIdDCF(oMovAux1:oOrdServ:GetIdDCF())
		oRelacMov:SetSequen(oMovAux1:oOrdServ:GetSequen())
		oRelacMov:SetIdMovto(oMovAux1:GetIdMovto())
		oRelacMov:SetIdOpera(oMovAux1:GetIdOpera())
		oRelacMov:LoadData()
		oRelacMov:SetQuant(oMovAux1:GetQtdMov())
		oRelacMov:SetQuant2(oMovAux1:GetQtdMov2())
		oRelacMov:UpdQtdDCR()
		(cAliasD12)->(DbSkip())
	EndDo
	(cAliasD12)->(DbCloseArea())
Return lRet
//---------------------------------------------------------
/*/{Protheus.doc} WmsAtmMov
Atualização das movimentações:
	Montagem de Volume
	Distribuição Separação
	Conferencia Expedição
(long_description)
@author felipe.m
@since 26/05/2015
@version 1.0
@param oMovimento objeto
@param nQtdOrig, Numerico, (Quantidade original)
@param nQtdMvto, Numerico, (Quantidade movimento)
@obs É necessário instânciar a classe de movimentos serviço
armazém como oMovimento ja carregado antes de chamar a função.
/*/
//---------------------------------------------------------
Function WmsAtmMov(oMovimento,nQtdOrig,nQtdMvto) //WMSV030ATM
Local lRet := .T.
Local oMntVolItem := WMSDTCMontagemVolumeItens():New()
Local oDisSepItem := WMSDTCDistribuicaoSeparacaoItens():New()
Local oConExpItem := WMSDTCConferenciaExpedicaoItens():New()
Local lQtdMaior   := QtdComp(nQtdOrig) < QtdComp(nQtdMvto)

	// Atualiza Montagem Volume
	oMntVolItem:SetCarga(oMovimento:oOrdServ:GetCarga())
	oMntVolItem:SetPedido(oMovimento:oOrdServ:GetDocto())
	oMntVolItem:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
	oMntVolItem:SetProduto(oMovimento:oMovPrdLot:GetProduto())
	oMntVolItem:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
	oMntVolItem:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
	// Busca o codigo da montagem do volume
	oMntVolItem:SetCodMnt(oMntVolItem:oMntVol:FindCodMnt())
	If oMntVolItem:LoadData()
		If lQtdMaior
			oMntVolItem:SetQtdOri(oMntVolItem:GetQtdOri()+(nQtdMvto-nQtdOrig))
			lRet := oMntVolItem:UpdateDCT() // Se está separando a mais atualiza
		Else
			lRet := oMntVolItem:RevMntVol((nQtdOrig-nQtdMvto),0) // Senão estorna a quantidade a menor
		EndIf
		// Atualiza o status para da DCV para liberado
		If lRet .And. oMntVolItem:oMntVol:GetLibPed() == "6" .And. oMntVolItem:oMntVol:GetStatus() == "3"
			oMntVolItem:oMntVol:LiberSC9()
		EndIf
		If !lRet
			oMovimento:cErro := oMntVolItem:GetErro()
		EndIf
	EndIf
	If lRet
		// Atualiza Distribuição Separação
		oDisSepItem:oDisSep:SetCarga(oMovimento:oOrdServ:GetCarga())
		oDisSepItem:oDisSep:SetPedido(oMovimento:oOrdServ:GetDocto())
		oDisSepItem:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
		oDisSepItem:oDisPrdLot:SetProduto(oMovimento:oMovPrdLot:GetProduto())
		oDisSepItem:oDisPrdLot:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
		oDisSepItem:oDisPrdLot:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
		oDisSepItem:oDisPrdLot:SetNumSer(oMovimento:oMovPrdLot:GetNumSer())
		oDisSepItem:oDisEndOri:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
		oDisSepItem:oDisSep:oDisEndDes:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
		oDisSepItem:oDisEndOri:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
		// Busca o codigo da distribuição da separação
		oDisSepItem:SetCodDis(oDisSepItem:oDisSep:FindCodDis())
		If oDisSepItem:LoadData()
			If lQtdMaior
				oDisSepItem:SetQtdOri(oDisSepItem:GetQtdOri()+(nQtdMvto-nQtdOrig))
				lRet := oDisSepItem:UpdateD0E() // Se está separando a mais atualiza
			Else
				lRet := oDisSepItem:RevDisSep((nQtdOrig-nQtdMvto),0) // Senão estorna a quantidade a menor
			EndIf
			If !lRet
				oMovimento:cErro := oDisSepItem:GetErro()
			EndIf
		EndIf
	EndIf
	If lRet
		// Atualiza Conferencia Expedição
		oConExpItem:SetCarga(oMovimento:oOrdServ:GetCarga())
		oConExpItem:SetPedido(oMovimento:oOrdServ:GetDocto())
		oConExpItem:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
		oConExpItem:SetProduto(oMovimento:oMovPrdLot:GetProduto())
		oConExpItem:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
		oConExpItem:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
		// Busca o codigo da conferencia de expedicao
		oConExpItem:SetCodExp(oConExpItem:oConfExp:FindCodExp())
		If oConExpItem:LoadData()
			If lQtdMaior
				oConExpItem:SetQtdOri(oConExpItem:GetQtdOri()+(nQtdMvto-nQtdOrig))
				lRet := oConExpItem:UpdateD02() // Se está separando a mais atualiza
			Else
				lRet := oConExpItem:RevConfExp((nQtdOrig-nQtdMvto),0) // Senão estorna a quantidade a menor
			EndIf
			//Se o status da conferência encontra-se como "3-Conferido" e o serviço WMS está parametrizado para liberar na conferência de expedição, então libera SC9
			If lRet .And. oConExpItem:oConfExp:GetLibPed() == "3"  .And. oConExpItem:oConfExp:GetStatus() == "3"
				WMSV102LIB(1,oConExpItem:GetCodExp(),oConExpItem:GetCarga(),oConExpItem:GetPedido())
			EndIf
			If !lRet
				oMovimento:cErro := oConExpItem:GetErro()
			EndIf
		EndIf
	EndIf
Return lRet
//---------------------------------------------------------
/*/{Protheus.doc} WmsGrvDif
Grava quantidade movimento diferente
@author SQUAD WMS Protheus
@since 26/05/2015
@version 1.0
@param oMovimento objeto
@param lQtdMaior, Logico, (Consideração de quantidade maior que a original)
@param nQtdOrig, Numerico, (Quantidade original)
@param nQtdMvto, Numerico, (Quantidade movimento)
@obs É necessário instânciar a classe de movimentos serviço
armazém como oMovimento ja carregado antes de chamar a função.
/*/
//---------------------------------------------------------
Function WmsGrvDif(oMovimento,lQtdMaior,nQtdOrig,nQtdMvto)
Local lRet := .T.
	// Atualiza liberação do pedido
	If oMovimento:oOrdServ:GetOrigem() == "SC9"
		lRet := WmsMovApl(oMovimento,nQtdOrig,nQtdMvto)
	EndIf
	If lRet
		// Subtrai quantidade cortada do DCF
		If oMovimento:oOrdServ:GetQtdOri() == 0
			oMovimento:oOrdServ:SetQtdOri(oMovimento:oOrdServ:GetQuant())
		EndIf
		oMovimento:oOrdServ:SetQuant( oMovimento:oOrdServ:GetQuant() + (nQtdMvto-nQtdOrig) )
		If lRet
			// Ajusta quantidade movimento
			lRet := WmsAQtdMov(oMovimento,.T., nQtdOrig, nQtdMvto)
		EndIf
		If lRet
			// Ajusta estoque por endereço
			oMovimento:SetQtdMov(Abs(nQtdOrig-nQtdMvto))
			If lQtdMaior
				oMovimento:MakeOutput()
				oMovimento:MakeInput()
			Else
				oMovimento:HitMovEst()
			EndIf
			oMovimento:SetQtdMov(nQtdMvto)
			// Ajusta quantidade movimento
			lRet := WmsAQtdMov(oMovimento,.F., nQtdOrig, nQtdMvto)
		EndIf
		If lRet
			// Atualização das movimentações:
			// Montagem de Volume
			// Distribuição Separação
			// Conferencia Expedição
			lRet := WmsAtmMov(oMovimento,nQtdOrig,nQtdMvto)
		EndIf
		If lRet
			If QtdComp(oMovimento:oOrdServ:GetQuant()) <= 0
				oMovimento:oOrdServ:SetStServ('0')
				oMovimento:SetDataFim(dDataBase)
				oMovimento:SetHoraFim(Time())
			EndIf
			oMovimento:oOrdServ:UpdateDCF()
		EndIf
	EndIf
Return lRet

Static Function HasOthAgl(oMovimento)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local lRet      := .F.

	cQuery := "SELECT DISTINCT DCR.DCR_FILIAL"
	cQuery +=  " FROM "+RetSqlName("DCR")+" DCR, " +RetSqlName("D12")+" D12"
	cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND DCR.DCR_IDDCF  = '"+oMovimento:GetIdDCF()+"'"
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=   " AND D12.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=   " AND D12.D12_AGLUTI = '1'"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	lRet := (cAliasQry)->(!Eof())
	(cAliasQry)->(DbCloseArea())

	RestArea(aAreaAnt)
Return lRet