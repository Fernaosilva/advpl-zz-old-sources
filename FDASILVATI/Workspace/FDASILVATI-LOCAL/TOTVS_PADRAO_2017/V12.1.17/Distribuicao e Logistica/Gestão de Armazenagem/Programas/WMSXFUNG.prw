#INCLUDE "PROTHEUS.CH"
#INCLUDE "WMSXFUNG.CH"
/*
+---------+--------------------------------------------------------------------+
|Função   | WMSXFUNG - Funções WMS Integração com Movimentações Internas       |
+---------+--------------------------------------------------------------------+
|Objetivo | Deverá agrupar todas as funções que serão utilizadas em            |
|         | integrações que estejam relacionadas com o proceso de movimentação |
|         | interna (devolução/requisição) e movimentação entre armazéns.      |
|         | Validações, Geração, Estorno...                                    |
+---------+--------------------------------------------------------------------+
*/

#DEFINE WMSXFUNG01 "WMSXFUNG01"
#DEFINE WMSXFUNG02 "WMSXFUNG02"
#DEFINE WMSXFUNG03 "WMSXFUNG03"
#DEFINE WMSXFUNG04 "WMSXFUNG04"
#DEFINE WMSXFUNG05 "WMSXFUNG05"
#DEFINE WMSXFUNG06 "WMSXFUNG06"
#DEFINE WMSXFUNG07 "WMSXFUNG07"
#DEFINE WMSXFUNG08 ""
#DEFINE WMSXFUNG09 ""
#DEFINE WMSXFUNG10 ""
#DEFINE WMSXFUNG11 ""
#DEFINE WMSXFUNG12 ""
#DEFINE WMSXFUNG13 ""
#DEFINE WMSXFUNG14 ""
#DEFINE WMSXFUNG15 ""
#DEFINE WMSXFUNG16 ""
#DEFINE WMSXFUNG17 "WMSXFUNG17"
#DEFINE WMSXFUNG18 "WMSXFUNG18"
#DEFINE WMSXFUNG19 "WMSXFUNG19"
#DEFINE WMSXFUNG20 "WMSXFUNG20"
#DEFINE WMSXFUNG21 "WMSXFUNG21"
#DEFINE WMSXFUNG22 "WMSXFUNG22"
#DEFINE WMSXFUNG23 "WMSXFUNG23"
#DEFINE WMSXFUNG24 "WMSXFUNG24"
#DEFINE WMSXFUNG25 "WMSXFUNG25"
#DEFINE WMSXFUNG26 "WMSXFUNG26"
/*-----------------------------------------------------------------------------
Valida a integração da entrada de notas fiscais com WMS
Efetua validações com base no cabeçalho das notas fiscais
-----------------------------------------------------------------------------*/
Function WmsAvalDH1(cAcao,cAlias,cRotina,oNil,cEndereco)
Local lRet     := .T.
Local oOrdServ := WmsOrdSer() // Busca referencia do objeto WMS
Local oDmdUnit := Nil

Default cEndereco  := ""

	If cAcao == "1"
		If (cAlias)->DH1_TM <= '500' .And. WmsArmUnit((cAlias)->DH1_LOCAL) //Verifica se armazém utiliza unitizador
			oDmdUnit := WMSDTCDemandaUnitizacaoCreate():New()
			oDmdUnit:SetOrigem('DH1')
			oDmdUnit:SetNumSeq((cAlias)->DH1_NUMSEQ)
			oDmdUnit:SetDocto((cAlias)->DH1_DOC)
			oDmdUnit:oProdLote:SetArmazem((cAlias)->DH1_LOCAL)
			// Dados endereço origem
			oDmdUnit:oDmdEndOri:SetArmazem((cAlias)->DH1_LOCAL)
			oDmdUnit:oDmdEndOri:SetEnder(cEndereco)
			// Dados endereço destino
			oDmdUnit:oDmdEndDes:SetArmazem((cAlias)->DH1_LOCAL)
			oDmdUnit:oDmdEndDes:SetEnder((cAlias)->DH1_LOCALI)
			oDmdUnit:CreateD0Q()
		Else
			//-- Somente cria a ordem de serviço na primeira vez
			If oOrdServ == Nil
				oOrdServ := WMSDTCOrdemServicoCreate():New()
				WmsOrdSer(oOrdServ) // Atualiza referencia do objeto WMS
			EndIf

			oOrdServ:SetDocto((cAlias)->DH1_DOC)
			oOrdServ:SetNumSeq((cAlias)->DH1_NUMSEQ)
			oOrdServ:SetCf((cAlias)->DH1_CF) // Tipo de REquisição/DEvolução
			oOrdServ:SetIdUnit("")
			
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
				WmsEmpB2B8(.T./*lReserva*/,oOrdServ:nQuant,oOrdServ:oProdLote:GetProduto(),oOrdServ:oOrdEndOri:GetArmazem(),oOrdServ:oProdLote:GetLoteCtl(),oOrdServ:oProdLote:GetNumLote())
			EndIf
		EndIf
	ElseIf cAcao == "2" //-- Processamento das regras WMS referentes as ordens de serviço do documento
		//-- Verifica as Ordens de servico geradas para execução automatica
		WmsExeServ()
	EndIf
Return lRet

//------------------------------------------------------------------------------
Function WmsAvalSD3(cAcao,cAlias,cRotina,cEndereco)
//------------------------------------------------------------------------------
Local lRet := .T.

	If cAcao == "1" // Integração da movimentação interna a partir da SD3
		lRet := IntMovInt(cRotina,cEndereco)
	ElseIf cAcao == "2" // Execução dos serviços no WMS
		WmsExeServ()
	ElseIf cAcao == "3" // Valida estorno da movimentação interna
		lRet := ValEstMov(cRotina)
	ElseIf cAcao == "4" // Estorna movimentação interna
		lRet := EstMovInt(cRotina)
	ElseIf cAcao == "5" // Chamado pelo A240TudoOk
		lRet := ValIntMov1(cRotina)
	ElseIf cAcao == "6" // Chamado pelo A241LinOk
		lRet := ValIntMov2(cRotina)
	EndIf
Return lRet

//-----------------------------------------------------------------------------
Function WmsEmpB2B8(lReserva,nQuant,cProduto,cArmazem,cLoteCtl,cNumLote,lEmpSB8)
//-----------------------------------------------------------------------------
Local cOper := Iif(lReserva,"+","-")
Default lEmpSB8 := .T.

	// Geração da reserva SB2
	dbSelectArea("SB2")
	SB2->(dbSetOrder(1)) // B2_FILIAL+B2_COD+B2_LOCAL
	If !SB2->(dbSeek(xFilial("SB2")+cProduto+cArmazem))
		CriaSB2(cProduto,cArmazem)
	EndIf
	GravaB2Emp(cOper,nQuant,"",.T.)

	// Geração da reserva SB8
	If lEmpSB8 .And. Rastro(cProduto) .And. !Empty(cLoteCtl+cNumLote)
		SB8->(dbSetOrder(3)) // B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
		SB8->(dbSeek( xFilial("SB8")+cProduto+cArmazem+cLoteCtl+cNumLote))
		GravaB8Emp(cOper,nQuant,"",.T.)
	EndIf
Return Nil

//-----------------------------------------------------------------------------
Function WmsGeraDH1(cRotina)
//-----------------------------------------------------------------------------
Local lRet       := .T.
Local nX         := 0
Local cNumSeq    := ""
Local aItenDH1   := {}
Local oOrdServ   := WmsOrdSer()
Local lCpoUser   := ExistBlock('CPOSDH1')
Local aCpoUser   := {}
Local aCpoAuxUsr := {}
Local nPosAux    := 0
Local nY         := 0
Local nMax       := 2
Local lEmpSB8    := .T.

	If cRotina == "WMSA505"
		nMax    := 1
		lEmpSB8 := .F.
	EndIf
	
	// Valida informações do objeto para geração DH1
	If Empty(oOrdServ:oProdLote:GetProduto())
		WmsMessage(STR0001,WMSXFUNG17) //"Produto não informado para geração DH1"
		lRet := .F.
	EndIf

	If lRet .And. Empty(oOrdServ:oOrdEndOri:GetArmazem())
		WmsMessage(STR0002,WMSXFUNG18) //"Armazém origem não informado para geração DH1"
		lRet := .F.
	EndIf

	If oOrdServ:GetOrigem() != "SD4"
		If lRet .And. Empty(oOrdServ:oOrdEndOri:GetEnder())
			WmsMessage(STR0003,WMSXFUNG19) //"Endereço origem não informado para geração DH1"
			lRet := .F.
		EndIf
	EndIf

	If lRet .And. Empty(oOrdServ:oOrdEndDes:GetArmazem())
		WmsMessage(STR0004,WMSXFUNG20) //"Armazém destino não informado para geração DH1"
		lRet := .F.
	EndIf
	If lRet .And. QtdComp(oOrdServ:GetQuant()) <= 0
		WmsMessage(STR0006,WMSXFUNG22) //"Quantidade não informada para geração DH1"
		lRet := .F.
	EndIf

	If lRet .And. Empty(oOrdServ:oServico:GetServico())
		WmsMessage(STR0007,WMSXFUNG23) //"Serviço não informado para geração DH1"
		lRet := .F.
	EndIf

	If oOrdServ:GetOrigem() != "SD4"
		If lRet .And. oOrdServ:oProdLote:HasRastro() .And. Empty(oOrdServ:oProdLote:GetLoteCtl())
			WmsMessage(STR0008,WMSXFUNG24) //"Lote não informado para geração DH1"
			lRet := .F.
		EndIf
	
		If lRet .And. oOrdServ:oProdLote:HasRastSub() .And. Empty(oOrdServ:oProdLote:GetNumLote())
			WmsMessage(STR0013,WMSXFUNG25) //"Sub-Lote não informado para geração DH1"
			lRet := .F.
		EndIf
	EndIf

	If lRet
		// Atribui o código sequencial
		// Caso for origem SD4, entende-se que o número da sequência já encontra-se definida na ordem de serviço previamente criada
		If oOrdServ:GetOrigem() == "SD4" .And. !Empty(oOrdServ:GetNumSeq())
			cNumSeq := oOrdServ:GetNumSeq()
		Else 
			cNumSeq := ProxNum()
			oOrdServ:SetNumSeq(cNumSeq)
		EndIf
		// Gerar a movimentacao de REQUISICAO = 1 / DEVOLUCAO = 2
		For nX := 1 To nMax
			aAdd(aItenDH1,Array(33))
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(xFilial("SB1")+oOrdServ:oProdLote:GetProduto()))
			aItenDH1[nX][01]/*DH1_FILIAL*/:= xFilial("SD3")
			aItenDH1[nX][02]/*DH1_TM    */:= IIf(nX == 1,"999","499")
			aItenDH1[nX][03]/*DH1_EMISAO*/:= dDataBase
			aItenDH1[nX][04]/*DH1_NUMSEQ*/:= cNumSeq
			aItenDH1[nX][05]/*DH1_PRODUT*/:= oOrdServ:oProdLote:GetProduto()
			aItenDH1[nX][06]/*DH1_LOTECT*/:= oOrdServ:oProdLote:GetLoteCtl()
			aItenDH1[nX][07]/*DH1_LOCAL */:= IIf(nX == 1,oOrdServ:oOrdEndOri:GetArmazem(),oOrdServ:oOrdEndDes:GetArmazem())
			aItenDH1[nX][08]/*DH1_LOCALI*/:= IIf(nX == 1,oOrdServ:oOrdEndOri:GetEnder(),oOrdServ:oOrdEndDes:GetEnder())
			aItenDH1[nX][09]/*DH1_QUANT */:= oOrdServ:GetQuant()
			aItenDH1[nX][10]/*DH1_QTSEGU*/:= ConvUm(oOrdServ:oProdLote:GetProduto(),oOrdServ:GetQuant(),0,2)
			aItenDH1[nX][11]/*DH1_TRT   */:= CriaVar("DH1_TRT")
			aItenDH1[nX][12]/*DH1_PROJPM*/:= CriaVar("DH1_PROJPM")
			aItenDH1[nX][13]/*DH1_TASKPM*/:= CriaVar("DH1_TASKPM")
			aItenDH1[nX][14]/*DH1_CLVL  */:= CriaVar("DH1_CLVL")
			aItenDH1[nX][15]/*DH1_SERVIC*/:= oOrdServ:oServico:GetServico()
			aItenDH1[nX][16]/*DH1_CC    */:= CriaVar("DH1_CC")
			aItenDH1[nX][17]/*DH1_CONTA */:= SB1->B1_CONTA
			aItenDH1[nX][18]/*DH1_ITEMCT*/:= CriaVar("DH1_ITEMCT")
			aItenDH1[nX][19]/*DH1_STATUS*/:= "1"
			aItenDH1[nX][20]/*DH1_OP    */:= CriaVar("DH1_OP")
			aItenDH1[nX][21]/*DH1_NUMSA */:= CriaVar("DH1_NUMSA")
			aItenDH1[nX][22]/*DH1_ITEMSA*/:= CriaVar("DH1_ITEMSA")
			aItenDH1[nX][23]/*DH1_DOC   */:= oOrdServ:GetDocto()
			aItenDH1[nX][24]/*DH1_CF    */:= IIf(nX == 1,"RE4","DE4")
			aItenDH1[nX][25]/*DH1_NUMLOT*/:= IIf(oOrdServ:oProdLote:HasRastSub(),oOrdServ:oProdLote:GetNumLote(),CriaVar("D3_NUMLOTE"))
			aItenDH1[nX][26]/*DH1_NUMSER*/:= CriaVar("D3_NUMSERI")
			aItenDH1[nX][27]/*DH1_CUSTO1*/:= 0
			aItenDH1[nX][28]/*DH1_CUSTO2*/:= 0
			aItenDH1[nX][29]/*DH1_CUSTO3*/:= 0
			aItenDH1[nX][30]/*DH1_CUSTO4*/:= 0
			aItenDH1[nX][31]/*DH1_CUSTO5*/:= 0
			aItenDH1[nX][32]/*DH1_DTVALI*/:= CtoD("")
			aItenDH1[nX][33]/*DH1_POTENC*/:= 0

			If lCpoUser
				aCpoUser := ExecBlock('CPOSDH1',.F.,.F.,{cRotina,nX})
				If ValType(aCpoUser) == 'A'
					AAdd(aCpoAuxUsr,{})
					nPosAux := Len(aCpoAuxUsr)
					For nY := 1 to Len(aCpoUser)
						AAdd(aCpoAuxUsr[nPosAux],{aCpoUser[nY,1],aCpoUser[nY,2]})
					Next nY
				EndIf
			EndIf

		Next nX

		// Grava DH1 sem gerar ordem de serviço (cGravaWms == "2")
		If (lRet := EspDH1Wms(aItenDH1,cRotina,oOrdServ:oOrdEndDes:GetEnder(),"2"/*cGravaWms*/,Nil,aCpoAuxUsr))
			// Reserva SB2
			WmsEmpB2B8(.T./*lReserva*/,oOrdServ:GetQuant(),oOrdServ:oProdLote:GetProduto(),oOrdServ:oOrdEndOri:GetArmazem(),oOrdServ:oProdLote:GetLoteCtl(),oOrdServ:oProdLote:GetNumLote(),lEmpSB8)
		EndIf
	EndIf

Return lRet

//-----------------------------------------------------------------------------
Static Function ValIntMov1(cRotina)
//-----------------------------------------------------------------------------
Local lRet    := .T.
Local lWmsNew := SuperGetMV("MV_WMSNEW",.F.,.F.)

	If !Empty(M->D3_SERVIC) .And. M->D3_QUANT > 0
		lRet := WmsVldSrv('6',M->D3_SERVIC,,,,,,M->D3_TM)
		//-- Valida o Preenchimento do campo DOCUMENTO
		If lRet .And. Empty(M->D3_DOC)
			WmsMessage(STR0015,'SIGAWMS',,,,STR0016) // Não foi informado o campo documento.##O campo "DOCUMENTO" deve ser preenchido sempre que um movimento interno gerar serviço de WMS.
			lRet := .F.
		EndIf
	ElseIf !Empty(M->D3_SERVIC) .And. M->D3_QUANT == 0
		WmsMessage(STR0017,"SIGAWMS",,,,STR0018) // "Serviço não pode ser informado para ajuste de custo!"##"Apague o serviço WMS informado!"
		lRet := .F.
	ElseIf lWmsNew .And. Empty(M->D3_SERVIC) .And. M->D3_QUANT > 0
		WmsMessage(STR0019,"SIGAWMS",,,,STR0020) // "Serviço WMS não informado!"##"Informe um serviço WMS válido."
		lRet := .F.
	EndIf

Return lRet

//-----------------------------------------------------------------------------
Static Function ValIntMov2(cRotina)
//-----------------------------------------------------------------------------
Local lRet     := .T.
Local lWmsNew  := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local cServico := GdFieldGet('D3_SERVIC',n)
Local nQtde    := GdFieldGet('D3_QUANT',n)

	If !Empty(cServico) .And. nQtde > 0
		lRet := WmsVldSrv('6',cServico,,,,,,cTm) // cTm - Private
	ElseIf !Empty(cServico) .And. nQtde == 0
		WmsMessage(STR0017,"SIGAWMS",,,,STR0018) // "Serviço não pode ser informado para ajuste de custo!"##"Apague o serviço WMS informado!"
		lRet := .F.
	ElseIf lWmsNew .And. Empty(cServico) .And. nQtde > 0
		WmsMessage(STR0019,"SIGAWMS",,,,STR0020) // "Serviço WMS não informado!"##"Informe um serviço WMS válido."
		lRet := .F.
	EndIf

Return lRet

//-----------------------------------------------------------------------------
Static Function ValEstMov(cRotina)
//-----------------------------------------------------------------------------
Local lRet       := .T.
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local lEstWms    := If(Type('lExecWms')=='L', lExecWms, .F.)
Local oDmdUniDel := Nil
Local oOrdSerDel := Nil
Local cMessage   := ""
Local aMessage   := {}

	If !lWmsNew
		If WmsChkDCF('SD3',,,SD3->D3_SERVIC,'3',,SD3->D3_DOC,,,,SD3->D3_LOCAL,SD3->D3_COD,,,SD3->D3_NUMSEQ)
			lRet := WmsAvalDCF('2')
		EndIf
	ElseIf !lEstWms
		If !Empty(SD3->D3_IDDCF)
			If SD3->D3_TM <= "500" .And. WmsArmUnit(SD3->D3_LOCAL)  //Verifica se deve unitizar o produto
				oDmdUniDel := WMSDTCDemandaUnitizacaoDelete():New()
				oDmdUniDel:SetIdD0Q(SD3->D3_IDDCF)
				If oDmdUniDel:LoadData()
					If !oDmdUniDel:CanDelete()
						cMessage := STR0021+" - DU "+LTrim(oDmdUniDel:GetDocto())+" - ID "+oDmdUniDel:GetIdD0Q()+CRLF // Movimentação integrada ao SIGAWMS
						aMessage := StrTokArr2(oDmdUniDel:GetErro(),CRLF)
						AEval(aMessage, {|x| cMessage := cMessage + x + " "}, 1,Len(aMessage)-1)
						WmsHelp(cMessage,aMessage[Len(aMessage)],WMSXFUNG01)
						lRet := .F.
					EndIf
				EndIf
			Else
				oOrdSerDel := WMSDTCOrdemServicoDelete():New()
				oOrdSerDel:SetIdDCF(SD3->D3_IDDCF)
				If oOrdSerDel:LoadData()
					If !oOrdSerDel:CanDelete()
						cMessage := STR0021+" - OS "+LTrim(oOrdSerDel:GetDocto())+" - ID "+oOrdSerDel:GetIdDCF()+CRLF // Movimentação integrada ao SIGAWMS
						aMessage := StrTokArr2(oOrdSerDel:GetErro(),CRLF)
						AEval(aMessage, {|x| cMessage := cMessage + x + " "}, 1,Len(aMessage)-1)
						WmsHelp(cMessage,aMessage[Len(aMessage)],WMSXFUNG02)
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
		If lRet .And. !Empty(SD3->D3_IDENT) .And. (Left(SD3->D3_DOC,3) $ "CEX|CFT")
			If Left(SD3->D3_DOC,3) == "CEX"
				cMessage := STR0022+SD3->D3_IDENT // "Movimentação automática gerada pelo SIGAWMS para registro de excesso na conferência do recebimento: "
			Else
				cMessage := STR0023+SD3->D3_IDENT // "Movimentação automática gerada pelo SIGAWMS para registro de falta na conferência do recebimento: "
			EndIf
			WmsHelp(cMessage,STR0024,WMSXFUNG07) // "Para estorno desta movimentação deverá ser reaberto o processo de conferência no WMS."
			lRet := .F.
		EndIf
	EndIf
Return lRet

//-----------------------------------------------------------------------------
Static Function IntMovInt(cRotina,cEndereco)
//-----------------------------------------------------------------------------
Local lRet     := .T.
Local lWmsNew  := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local nPosDCF  := 0
Local aLibDCF  := WmsLibDCF() // Busca referencia do array WMS
Local oOrdServ := WmsOrdSer() // Busca referencia do objeto WMS
Local oDmdUnit := Nil

	If !lWmsNew
		WmsCriaDCF("SD3",,,,@nPosDCF)
		//-- Verifica se a execucao do servico de wms sera automatica
		If Empty(nPosDCF)
			lRet := .F.
		ElseIf WmsVldSrv('4',SD3->D3_SERVIC)
			AAdd(aLibDCF,nPosDCF)
		EndIf
	Else
		// Se o armazém destino é unitizado, deve gerar uma demanda de unitização
		If WmsArmUnit(SD3->D3_LOCAL)
			oDmdUnit := WMSDTCDemandaUnitizacaoCreate():New()
			oDmdUnit:SetOrigem('SD3')
			oDmdUnit:SetDocto(SD3->D3_DOC)
			oDmdUnit:SetNumSeq(SD3->D3_NUMSEQ)
			oDmdUnit:SetServico(SD3->D3_SERVIC)
			// Dados endereço origem
			oDmdUnit:oDmdEndOri:SetArmazem(SD3->D3_LOCAL)
			oDmdUnit:oDmdEndOri:SetEnder(cEndereco)
			// Dados endereço destino
			oDmdUnit:oDmdEndDes:SetArmazem(SD3->D3_LOCAL)
			oDmdUnit:oDmdEndDes:SetEnder(SD3->D3_LOCALIZ)
			// Gera a demanda de unitização gerando a entrada com base nos endereços escolhidos
			If !(lRet := oDmdUnit:CreateD0Q())
				WmsMessage(oDmdUnit:GetErro(),WMSXFUNG03,1)
			EndIf
		// Senão simplesmente gera uma ordem de serviço para a quantidade da SD3
		Else
			//-- Somente cria a ordem de serviço na primeira vez
			If oOrdServ == Nil
				oOrdServ := WMSDTCOrdemServicoCreate():New()
				WmsOrdSer(oOrdServ) // Atualiza referencia do objeto WMS
			EndIf
			oOrdServ:SetOrigem('SD3')
			oOrdServ:SetDocto(SD3->D3_DOC)
			oOrdServ:SetNumSeq(SD3->D3_NUMSEQ)
			oOrdServ:SetServico(SD3->D3_SERVIC)
			// Dados endereço origem
			oOrdServ:oOrdEndOri:SetArmazem(SD3->D3_LOCAL)
			oOrdServ:oOrdEndOri:SetEnder(cEndereco)
			// Dados endereço destino
			oOrdServ:oOrdEndDes:SetArmazem(SD3->D3_LOCAL)
			oOrdServ:oOrdEndDes:SetEnder(SD3->D3_LOCALIZ)
			// Gera a ordem de serviço gerando a entrada com base nos endereços escolhidos
			If !(lRet := oOrdServ:CreateDCF())
				WmsMessage(oOrdServ:GetErro(),WMSXFUNG04,1)
			EndIf
		EndIf
	EndIf

Return lRet

//-----------------------------------------------------------------------------
Static Function EstMovInt()
//-----------------------------------------------------------------------------
Local lRet       := .T.
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local lEstWms    := If(Type('lExecWms')=='L', lExecWms, .F.)
Local oDmdUniDel := Nil
Local oOrdSerDel := Nil

	If !lWmsNew
		WmsDelDCF('1','SD3')
	ElseIf !lEstWms
		// Quando é estorno, está posicionado no registro do estorno gerado
		// Estorno de TM <= 500 -> 999 | TM > 500 -> 499 - Fixo
		If SD3->D3_TM == "999" .And. WmsArmUnit(SD3->D3_LOCAL)  //Verifica se deve unitizar o produto
			oDmdUniDel := WMSDTCDemandaUnitizacaoDelete():New()
			oDmdUniDel:SetIdD0Q(SD3->D3_IDDCF)
			If oDmdUniDel:LoadData()
				If !(lRet := oDmdUniDel:DeleteD0Q())
					WmsMessage(oDmdUniDel:GetErro(),WMSXFUNG05,1)
				EndIf
			EndIf
		Else
			oOrdSerDel := WMSDTCOrdemServicoDelete():New()
			oOrdSerDel:SetIdDCF(SD3->D3_IDDCF)
			If oOrdSerDel:LoadData()
				If !(lRet := oOrdSerDel:DeleteDCF())
					WmsMessage(oOrdSerDel:GetErro(),WMSXFUNG06,1)
				EndIf
			EndIf
		EndIf
	EndIf

Return lRet
