#INCLUDE "PROTHEUS.CH"  
#INCLUDE "WMSXFUNE.CH"

/*-----------------------------------------------------------------------------
Valida a integração da entrada de notas fiscais com WMS
Efetua validações com base no cabeçalho das notas fiscais
-----------------------------------------------------------------------------*/
Function WmsAvalDH1(cAcao,cAlias,cRotina,oOrdServ,cEndereco)
Local lRet       := .T.
Local oRegraConv := Nil
Local oOrdSerExe := Nil
Local nX         := 0

Default cEndereco  := ""

	If cAcao == "1" 
		//-- Somente cria a ordem de serviço na primeira vez
		If oOrdServ == Nil
			oOrdServ := WMSDTCOrdemServicoCreate():New()
		EndIf

		oOrdServ:SetDocto((cAlias)->DH1_DOC)
		oOrdServ:SetNumSeq((cAlias)->DH1_NUMSEQ)
		oOrdServ:SetCf((cAlias)->DH1_CF) // Tipo de REquisição/DEvolução
		
		If AllTrim(cRotina) $ "MATA240/MATA241" // Movimentação interda de requisição/devolução
			If (cAlias)->DH1_TM <= '500' // Devolução
				// Dados endereço origem
				oOrdServ:oOrdEndOri:SetArmazem((cAlias)->DH1_LOCAL)
				oOrdServ:oOrdEndOri:SetEnder(cEndereco)
				// Dados endereço destino
				oOrdServ:oOrdEndDes:SetArmazem((cAlias)->DH1_LOCAL)
				oOrdServ:oOrdEndDes:SetEnder((cAlias)->DH1_LOCALI)
			Else 
				// Requisição
				// Dados endereço origem
				oOrdServ:oOrdEndOri:SetArmazem((cAlias)->DH1_LOCAL)
				oOrdServ:oOrdEndOri:SetEnder((cAlias)->DH1_LOCALI)
				// Dados endereço destino
				oOrdServ:oOrdEndDes:SetArmazem((cAlias)->DH1_LOCAL)
				oOrdServ:oOrdEndDes:SetEnder(cEndereco)
			EndIf
			
			oOrdServ:oProdLote:SetPrdOri((cAlias)->DH1_PRODUT) // Produto Origem
			oOrdServ:oProdLote:SetProduto((cAlias)->DH1_PRODUT) // Produto
			oOrdServ:oProdLote:SetArmazem((cAlias)->DH1_LOCAL) // Armazém
			oOrdServ:oProdLote:SetLoteCtl((cAlias)->DH1_LOTECT) // Lote
			oOrdServ:oProdLote:SetNumLote((cAlias)->DH1_NUMLOT) // Sub-Lote
			
		ElseIf AllTrim(cRotina) $ "MATA260/MATA261/MATA175" // Transferência
			// Dados endereço destino
			oOrdServ:oOrdEndDes:SetArmazem((cAlias)->DH1_LOCAL)
			oOrdServ:oOrdEndDes:SetEnder((cAlias)->DH1_LOCALI)
			
			// Posiciona no primeiro DH1 criado para buscar o endereço origem
			DH1->(dbSetOrder(2)) //DH1_FILIAL+DH1_DOC+DH1_NUMSEQ
			DH1->(dbSeek(xFilial("DH1")+(cAlias)->(DH1->DH1_DOC+DH1_NUMSEQ) )) //DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ
			
			// Dados endereço origem
			oOrdServ:oOrdEndOri:SetArmazem(DH1->DH1_LOCAL)
			oOrdServ:oOrdEndOri:SetEnder(DH1->DH1_LOCALI)
			
			oOrdServ:oProdLote:SetPrdOri(DH1->DH1_PRODUT) // Produto Origem
			oOrdServ:oProdLote:SetProduto(DH1->DH1_PRODUT) // Produto
			oOrdServ:oProdLote:SetArmazem(DH1->DH1_LOCAL) // Armazém
			oOrdServ:oProdLote:SetLoteCtl(DH1->DH1_LOTECT) // Lote
			oOrdServ:oProdLote:SetNumLote(DH1->DH1_NUMLOT) // Sub-Lote
		EndIf

		oOrdServ:oProdLote:LoadData()
		
		oOrdServ:SetOrigem('DH1')
		If !(lRet := oOrdServ:CreateDCF())
			WmsMessage(oOrdServ:GetErro(),"CreateDCF",1,.F.)
		EndIf
		If lRet .And. !oOrdServ:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
			// Geração da reserva SB2
			SB2->(dbSetOrder(1)) // B2_FILIAL+B2_COD+B2_LOCAL
			SB2->(dbSeek(xFilial("SB2")+oOrdServ:oProdLote:GetProduto()+oOrdServ:oOrdEndOri:GetArmazem()))
			GravaB2Emp("+",oOrdServ:nQuant,"",.T.)
			// Geração da reserva SB8
			If oOrdServ:oProdLote:HasRastro() .And. !Empty(oOrdServ:oProdLote:GetLoteCtl()+oOrdServ:oProdLote:GetNumLote())
				SB8->(dbSetOrder(1)) // B8_FILIAL+B8_PRODUTO+B8_LOCAL+DTOS(B8_DTVALID)+B8_LOTECTL+B8_NUMLOTE
				SB8->(dbSeek( xFilial("SB8")+oOrdServ:oProdLote:GetProduto() + oOrdServ:oOrdEndOri:GetArmazem() + DtoS(oOrdServ:oProdLote:GetDtValid()) + oOrdServ:oProdLote:GetLoteCtl()+oOrdServ:oProdLote:GetNumLote() ))
				GravaB8Emp("+",oOrdServ:nQuant,"",.T.)
			EndIf
		EndIf
		
	ElseIf cAcao == "2" //-- Processamento das regras WMS referentes as ordens de serviço do documento
		//-- Verifica as Ordens de servico geradas para execução automatica
		If oOrdServ != Nil
			If Len(oOrdServ:aLibDCF) > 0
				oRegraConv := WMSBCCRegraConvocacao():New()
				oOrdSerExe := WMSDTCOrdemServicoExecute():New()
				For nX := 1 To Len(oOrdServ:aLibDCF)
					oOrdSerExe:SetIdDCF(oOrdServ:aLibDCF[nX])
					If oOrdSerExe:LoadData()
						oOrdSerExe:SetArrLib(oRegraConv:GetArrLib())
						oOrdSerExe:ExecuteDCF()
					EndIf
				Next nX
				If !Empty(oRegraConv:GetArrLib())
					oRegraConv:LawExecute()
				EndIf
			EndIf
			//-- Exibe as mensagens de aviso, caso existam
			oOrdServ:ShowWarnig()
		EndIf
	EndIf

Return lRet