#INCLUDE "PROTHEUS.CH"
#INCLUDE "WMSXFUNH.CH"

#define WMSXFUNH01 "WMSXFUNH01"
#define WMSXFUNH02 "WMSXFUNH02"
#define WMSXFUNH03 "WMSXFUNH03"
#define WMSXFUNH04 "WMSXFUNH04"
#define WMSXFUNH05 "WMSXFUNH05"
#define WMSXFUNH06 "WMSXFUNH06"
#define WMSXFUNH07 "WMSXFUNH07"
#define WMSXFUNH08 "WMSXFUNH08"
#define WMSXFUNH09 "WMSXFUNH09"
#define WMSXFUNH10 "WMSXFUNH10"
#define WMSXFUNH11 "WMSXFUNH11"
#define WMSXFUNH12 "WMSXFUNH12"
#define WMSXFUNH13 "WMSXFUNH13"
#define WMSXFUNH14 "WMSXFUNH14"
#define WMSXFUNH15 "WMSXFUNH15"

//------------------------------------------------------------------------------
Function WmsAvalSC2(cAcao,cServico,cEndOri,cDocto,nRecSD3,nRecSC2)
//------------------------------------------------------------------------------
Local aAreaAnt   := GetArea()
Local aAreaSD3   := SD3->(GetArea())
Local lRet       := .T.
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local oOrdSerDel := Nil
Local oDmdUnit   := Nil
Local oServico   := Nil
Local cMessage   := ""
Local cOp        := ""

Default cServico := ""
Default nRecSD3  := 0
Default nRecSC2  := 0
	
	If nRecSD3 > 0
		SD3->(MsGoTo(nRecSD3))
		If Empty(cServico)
			cServico := SD3->D3_SERVIC
		EndIf
		cOp := SD3->D3_OP
	EndIf

	If nRecSC2 > 0
		SC2->(MsGoTo(nRecSC2))
		cOp := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
	EndIf

	If cAcao == "1" // Validação apontamento OP - MATA250 e MATA680/681
		// Valida o preenchimento do campo Serviço
		If lWmsNew .And. Empty(cServico)
			WmsMessage(WmsFmtMsg(STR0001,{{"[VAR01]",RetTitle("D3_SERVIC")}}),WMSXFUNH03,1) // "O campo '[VAR01]' deve ser preenchido para produtos com controle de WMS."
			lRet := .F.
		EndIf
		// Valida o preenchimento do campo Documento
		If lRet .And. !Empty(cServico) .And. Empty(cDocto)
			WmsMessage(WmsFmtMsg(STR0002,{{"[VAR01]",RetTitle("D3_DOC")}}),WMSXFUNH04,1) // "O campo '[VAR01]' deve ser preenchido sempre que uma produção gerar serviço de WMS."
			lRet := .F.
		EndIf
		
		If lWmsNew
			If lRet 
				oServico := WMSDTCServicoTarefa():New()
				oServico:SetServico(cServico)
				If oServico:LoadData()
					If !oServico:HasOperac({'1','2'}) // Serviço endereçamento, endereçamento crossdocking
						WmsMessage(WmsFmtMsg(STR0003,{{"[VAR01]",cServico}}),WMSXFUNH08,1) // "Serviço '[VAR01]' deve ser de operação Endereçamento ou Endereçamento Crossdocking."
						lRet := .F.
					EndIf
				Else
					WmsMessage(WmsFmtMsg(STR0004,{{"[VAR01]",cServico}}),WMSXFUNH09,1) // "Serviço '[VAR01]' não existe no cadastro de Serviço x Tarefa (DC5)."
					lRet := .F.
				EndIf
				oServico:Destroy()
			EndIf
			
			If lRet .And. Empty(cEndOri)
				WmsMessage(STR0005,WMSXFUNH12,1) // "Endereço Origem não foi preenchido para o endereçamento do WMS."
				lRet := .F.
			EndIf
		EndIf

	ElseIf cAcao == "2" // Validação estorno do apontamento OP - MATA250 e MATA680/681
		If !lWmsNew
			If WmsChkDCF("SD3",,,SD3->D3_SERVIC,"3",,SD3->D3_DOC,,,,SD3->D3_LOCAL,SD3->D3_COD,,,SD3->D3_NUMSEQ)
				lRet := WmsAvalDCF("2")
			EndIf
		Else
			If WmsArmUnit(SD3->D3_LOCAL)
				oDmdUnit := WMSDTCDemandaUnitizacaoDelete():New()
 				oDmdUnit:SetIdD0Q(SD3->D3_IDDCF)
 				oDmdUnit:LoadData()
		 		If !oDmdUnit:CanDelete()
		 			cMessage := STR0010 + " - DU "+LTrim(oDmdUnit:GetDocto())+" - ID "+oDmdUnit:GetIdD0Q() // "Apontamento integrado ao SIGAWMS
		 			cMessage += CRLF + oDmdUnit:GetErro()
	 				WmsMessage(cMessage,WMSXFUNH01,1)
	 				lRet := .F.
	 			EndIf
	 			oDmdUnit:Destroy()
			Else
				oOrdSerDel := WMSDTCOrdemServicoDelete():New()
				oOrdSerDel:SetIdDCF(SD3->D3_IDDCF)
				oOrdSerDel:LoadData()
				If !oOrdSerDel:CanDelete()
					cMessage := STR0010 + " - OS "+LTrim(oOrdSerDel:GetDocto())+" - ID "+oOrdSerDel:GetIdDCF() // "Apontamento integrado ao SIGAWMS 
					cMessage += CRLF + oOrdSerDel:GetErro()
					WmsMessage(cMessage,WMSXFUNH05,1)
					lRet := .F.
				EndIf
				oOrdSerDel:Destroy()
			EndIf
		EndIf

	ElseIf cAcao == "3" // Exclusão/Encerramento da Ordem de Produção
		lRet := ValIntReq(cOp)
	EndIf
Return lRet

//------------------------------------------------------------------------------
Function WmsAvalSD4(cAcao,nRecSD4,nQtdSD4Wms,cOp)
//------------------------------------------------------------------------------
Local lRet := .T.

Default cAcao   := "1"
Default nRecSD4 := 0
Default cOp     := ""

	If nRecSD4 > 0
		SD4->(MsGoTo(nRecSD4))
	EndIf

	If cAcao == "1" // Modificação/Exclusão da Requisição de Estoque
		lRet := Empty(SD4->D4_IDDCF) .Or. ValIntReq(SD4->D4_OP,SD4->D4_TRT,SD4->D4_IDDCF)
	ElseIf cAcao == "2" 
		nQtdSD4Wms := 0
		lRet :=  ValIntReq(SD4->D4_OP,SD4->D4_TRT,SD4->D4_IDDCF,@nQtdSD4Wms)
	ElseIf cAcao == "3"
		WmsMessage(WmsFmtMsg(STR0006,{{"[VAR01]",cOp}}),WMSXFUNH15,,,,STR0007) // "A ordem de produção [VAR01] possui requisições pendentes de atendimento em ordens de serviço de separação no WMS."###"Aguarde a finalização da separação ou exclua a integração das requisições com o WMS para realizar esta operação."
		lRet := .F.
	EndIf
Return lRet

//------------------------------------------------------------------------------
Function WmsIntOP(nRecSD3,cEndereco,cServico)
//------------------------------------------------------------------------------
Local aAreaAnt := GetArea()
Local aAreaSD3 := SD3->(GetArea())
Local lRet     := .T.
Local oOrdServ := WmsOrdSer()
Local oDmdUnit := Nil

Default cServico := ""
	
	SD3->(MsGoTo(nRecSD3))
	
	If Empty(cServico)
		cServico := SD3->D3_SERVIC
	EndIf
	
	If Empty(cEndereco)
		WmsMessage(STR0008,WMSXFUNH10,1) // "Endereço Origem não informado para integração com WMS."
		Return .F.
	EndIf
	
	If Empty(cServico)
		WmsMessage(STR0009,WMSXFUNH11,1) // "Serviço não informado para integração com WMS."
		Return .F.
	EndIf
	
	If !(SD3->D3_LOCAL == SuperGetMv("MV_CQ",.F.,"")) .And. WmsArmUnit(SD3->D3_LOCAL) //Verifica se deve unitizar o produto 
		oDmdUnit := WMSDTCDemandaUnitizacaoCreate():New()
		// Dados produto
		oDmdUnit:oProdLote:SetArmazem(SD3->D3_LOCAL)
		// Dados endereço origem
		oDmdUnit:oDmdEndOri:SetArmazem(SD3->D3_LOCAL)
		oDmdUnit:oDmdEndOri:SetEnder(cEndereco)
		// Dados endereço destino
		oDmdUnit:oDmdEndDes:SetArmazem(SD3->D3_LOCAL)
		oDmdUnit:oDmdEndDes:SetEnder("")
		// Dados serviço
		oDmdUnit:oServico:SetServico(cServico)
		// Dados documento
		oDmdUnit:SetNumSeq(SD3->D3_NUMSEQ)
		oDmdUnit:SetDocto(SD3->D3_DOC)
		oDmdUnit:SetOrigem("SC2")
		If !(lRet := oDmdUnit:CreateD0Q())
			WmsMessage(oDmdUnit:GetErro(),WMSXFUNH13,1)
		EndIf
	Else
		If oOrdServ == Nil
			oOrdServ := WMSDTCOrdemServicoCreate():New()
			WmsOrdSer(oOrdServ)
		EndIf
		// Dados produto
		oOrdServ:oProdLote:SetArmazem(SD3->D3_LOCAL)
		// Dados endereço origem
		oOrdServ:oOrdEndOri:SetArmazem(SD3->D3_LOCAL)
		oOrdServ:oOrdEndOri:SetEnder(cEndereco)
		// Dados endereço destino
		oOrdServ:oOrdEndDes:SetArmazem(SD3->D3_LOCAL)
		oOrdServ:oOrdEndDes:SetEnder("")
		// Dados serviço
		oOrdServ:oServico:SetServico(cServico)
		// Dados documento
		oOrdServ:SetNumSeq(SD3->D3_NUMSEQ)
		oOrdServ:SetDocto(SD3->D3_DOC)
		oOrdServ:SetOrigem("SC2")
		If !(lRet := oOrdServ:CreateDCF())
			WmsMessage(oOrdServ:GetErro(),WMSXFUNH14,1)
		EndIf
	EndIf
	
RestArea(aAreaSD3)
RestArea(aAreaAnt)
Return lRet

//------------------------------------------------------------------------------
Function WmsDelOP(nRecSD3)
//------------------------------------------------------------------------------
Local aAreaAnt   := GetArea()
Local aAreaSD3   := SD3->(GetArea())
Local lRet       := .T.
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local oOrdSerDel := Nil
Local oDmdUnit   := Nil

	SD3->(MsGoTo(nRecSD3))

	If !lWmsNew
		lRet := WmsDelDCF("1","SD3")
	Else
		If WmsArmUnit(SD3->D3_LOCAL) 
			oDmdUnit := WMSDTCDemandaUnitizacaoDelete():New()
 			oDmdUnit:SetIdD0Q(SD3->D3_IDDCF)
 			oDmdUnit:LoadData()
		 	If !(lRet := oDmdUnit:DeleteD0Q())
	 			WmsMessage(oDmdUnit:GetErro(),WMSXFUNH02,1)
	 		EndIf
	 		oDmdUnit:Destroy()
		Else
			oOrdSerDel := WMSDTCOrdemServicoDelete():New()
			oOrdSerDel:SetIdDCF(SD3->D3_IDDCF)
			oOrdSerDel:LoadData()
			If !(lRet := oOrdSerDel:DeleteDCF())
				WmsMessage(oOrdSerDel:GetErro(),WMSXFUNH07,1)
			EndIf
			oOrdSerDel:Destroy()
		EndIf
	EndIf

RestArea(aAreaSD3)
RestArea(aAreaAnt)
Return lRet

//------------------------------------------------------------------------------
// Valida se na exclusão ou no encerramento da OP não existem 
// requisições no WMS que ainda não foram atendidas.
//------------------------------------------------------------------------------
Static Function ValIntReq(cOp,cTrt,cIdDCF,nQtdSD4Wms)
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local nTamSx3   := TamSx3("D4_QUANT")

Default cTrt   := ""
Default cIdDCF := ""

	cQuery := "SELECT SUM(D4_QUANT) D4_QUANT,"
	cQuery +=       " SUM(DC_QUANT) DC_QUANT"
	cQuery +=  " FROM "+RetSqlName("SD4")+" SD4"
	cQuery +=  " LEFT JOIN "+RetSqlName("SDC")+" SDC"
	cQuery +=    " ON SDC.DC_FILIAL = '"+xFilial("SDC")+"'"
	cQuery +=   " AND SD4.D4_FILIAL = '"+xFilial("SD4")+"'"
	cQuery +=   " AND SDC.DC_PRODUTO = SD4.D4_COD"
	cQuery +=   " AND SDC.DC_LOCAL = SD4.D4_LOCAL"
	cQuery +=   " AND SDC.DC_OP = SD4.D4_OP"
	cQuery +=   " AND SDC.DC_TRT = SD4.D4_TRT"
	cQuery +=   " AND SDC.DC_IDDCF = SD4.D4_IDDCF"
	cQuery +=   " AND SDC.D_E_L_E_T_ = ' '"
	cQuery += " WHERE SD4.D4_FILIAL = '"+xFilial("SD4")+"'"
	cQuery +=   " AND SD4.D4_OP = '"+cOp+"'"
	If !Empty(cTrt)
		cQuery += " AND SD4.D4_TRT = '"+cTrt+"'"
	EndiF
	cQuery +=   " AND SD4.D4_QTDEORI > 0"
	If !Empty(cIdDCF)
		cQuery += " AND SD4.D4_IDDCF = '"+cIdDCF+"'"
	Else
		cQuery += " AND SD4.D4_IDDCF <> '"+Space(TamSx3("D4_IDDCF")[1])+"'"
	EndIf
	cQuery +=   " AND SD4.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry  := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TcSetField(cAliasQry,'D4_QUANT','N',nTamSx3[1],nTamSx3[2])
	TcSetField(cAliasQry,'DC_QUANT','N',nTamSx3[1],nTamSx3[2])
	If (cAliasQry)->(!Eof()) .And. (cAliasQry)->D4_QUANT > 0
		// Se recebeu o parametro, deve retornar o mesmo, caso contrário deve validar
		If ValType(nQtdSD4Wms) == "N"
			nQtdSD4Wms := (cAliasQry)->DC_QUANT
		Else
			If QtdComp((cAliasQry)->D4_QUANT) != QtdComp((cAliasQry)->DC_QUANT)
				WmsMessage(WmsFmtMsg(STR0006,{{"[VAR01]",cOp}}),WMSXFUNH06,,,,STR0007) // "A ordem de produção [VAR01] possui requisições pendentes de atendimento em ordens de serviço de separação no WMS."###"Aguarde a finalização da separação ou exclua a integração das requisições com o WMS para realizar esta operação."
				lRet := .F.
			EndIf
		EndIf
	EndIf 

RestArea(aAreaAnt)
Return lRet