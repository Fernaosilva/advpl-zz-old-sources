#Include "Totvs.ch"
#Include "WMSDTCOrdemServicoReverse.ch"
#Define CLRF  CHR(13)+CHR(10)
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0033
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0033()
Return Nil
//-----------------------------------------------
/*/{Protheus.doc} WMSDTCOrdemServicoReverse
Classe estorno da ordem de serviço
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------------
CLASS WMSDTCOrdemServicoReverse FROM WMSDTCOrdemServico
	// Data
	DATA lEstSrvAut
	DATA cCodMntVol
	DATA cCodDisSep
	DATA cConfExped
	DATA aOrdOri
	DATA lCarteira
	// Method
	METHOD New() CONSTRUCTOR
	METHOD CanReverse()
	METHOD SetEstSerA(lEstSrvAut)
	METHOD SetHasCart(lCarteira)
	METHOD ReverseDCF()
	METHOD RevExpedic()
	METHOD Destroy()
	METHOD CanEstPed()
ENDCLASS
//-----------------------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-----------------------------------------------
METHOD New() CLASS WMSDTCOrdemServicoReverse
	_Super:New()
	Self:lEstSrvAut := .F.
	Self:cCodMntVol := ""
	Self:cCodDisSep := ""
	Self:cConfExped := ""
	Self:aOrdOri    := {}
	Self:lCarteira  := .F.
Return

METHOD Destroy() CLASS WMSDTCOrdemServicoReverse
	FreeObj(Self)
Return

METHOD SetEstSerA(lEstSrvAut) CLASS WMSDTCOrdemServicoReverse
	Self:lEstSrvAut := lEstSrvAut
Return

METHOD SetHasCart(lCarteira) CLASS WMSDTCOrdemServicoReverse
	Self:lCarteira := lCarteira
Return

//-----------------------------------------------
/*/{Protheus.doc} CanReverse
Verifica de pode ser estornado
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-----------------------------------------------
METHOD CanReverse() CLASS WMSDTCOrdemServicoReverse
Local aAreaAnt    := GetArea()
Local lRet        := .T.
Local oOrdSerAux  := WMSDTCOrdemServico():New()
Local oMntVolItem := Nil
Local oDisSepItem := Nil
Local oConfExpItem:= Nil
Local cQueryDCT   := ""
Local cAliasQry   := ""

	Self:cCodMntVol := ""
	Self:cCodDisSep := ""
	Self:cConfExped := ""
	If !(Self:GetStServ() $ "2|3")
		Self:cErro := STR0002 // Somente servicos executados ou interrompidos podem ser estornados.
		lRet := .F.
	EndIf
	If Self:GetStServ() == "3"
		If Self:oServico:HasOperac({'8'}) .And. Self:GetOrigem() == "D0A" // Caso serviço tenha operação de transferencia
			lRet := Self:HaveMovD0A()
		Else
			// Se for reabastecimento com origem preenchida, permite o estorno.
			If Self:oServico:HasOperac({'8'})
				If !Empty(Self:GetIdOrig()) .And. Self:GetStServ() == "3" 
					// Verifica se exitem movimentos pendentes
					If !Self:HaveMovD12("6")
						oOrdSerAux:SetIdDCF(Self:GetIdOrig())
						If oOrdSerAux:LoadData()
							If oOrdSerAux:GetStServ() == "3"
								Self:cErro := WmsFmtMsg(STR0003,{{"[VAR01]",oOrdSerAux:GetDocto()}}) + Iif(Empty(oOrdSerAux:GetSerie()),"",STR0004+" " + oOrdSerAux:GetSerie()) // Não é possível estornar o documento, pois foi originado pelo documento: [VAR01]
								lRet := .F.
							EndIf
						EndIf
					EndIf
					// Verifica se existem movimentos finalizados
					If lRet .And. Self:HaveMovD12("1")
						Self:cErro := WmsFmtMsg(STR0018,{{"[VAR01]",Self:GetDocto()}}) + Iif(Empty(Self:GetSerie()),"",STR0004+" " + Self:GetSerie()) // Existem atividades finalizadas para o documento: [VAR01] // série:
						lRet := .F.
					EndIf
				EndIf
			EndIf
			//Verifica saldo do produto quando devolução crossdocking com reserva de pedido
			If lRet .And. Self:oServico:HasOperac({'2'})
				lRet := Self:ChkQtdRes()
			EndIf
			// Se for um serviço de reabastecimento deverá validar se o reabastecimento não está 
			// comprometido com outras O.S.
			If lRet .And. Self:oServico:HasOperac({'5'})
				lRet := Self:CanEstReab()				
			EndIf
			If lRet
				If Self:HaveMovD12("5")
					Self:cErro := WmsFmtMsg(STR0005,{{"[VAR01]",Self:GetDocto()}}) + Iif(Empty(Self:GetSerie()),"",STR0004+" " + Self:GetSerie()) // Existem atividades em execução para o documento: // série:
					lRet := .F.
				EndIf
			EndIf
			If lRet .And. Self:oServico:HasOperac({'8'}) // Caso serviço tenha operação de transferencia
				If Self:HaveMovD12("1")
					Self:cErro := WmsFmtMsg(STR0016,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Iif(Empty(Self:GetSerie()),""," "+STR0004+" "+Self:GetSerie())},{"[VAR03]",Self:oServico:GetServico()+" - "+AllTrim(Self:oServico:GetDesServ())}}) // Não é possível estornar o documento: [VAR01] [VAR02]. Serviço [VAR03] não permite operação.
					lRet := .F.
				EndIf
			EndIf
			If lRet
				If Self:oServico:GetTipo() == "2"
					If Self:cOrigem == "SC9" .And. !Self:lCarteira
						// Analisa se existe item faturado para o documento
						cQuery := "SELECT C9_PEDIDO, C9_ITEM, C9_PRODUTO, C9_QTDLIB"
						cQuery +=  " FROM " + RetSqlName('SC9') +" SC9"
						cQuery += " WHERE C9_FILIAL = '"+xFilial('SC9')+"'"
						cQuery +=   " AND C9_IDDCF = '"+Self:GetIdDCF()+"'"
						cQuery +=   " AND C9_NFISCAL <> ' '"
						cQuery +=   " AND D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						cAliasSC9 := GetNextAlias()
						dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSC9,.F.,.T.)
						If (cAliasSC9)->(!Eof())
							Self:cErro := WmsFmtMsg(STR0006,{{"[VAR01]",(cAliasSC9)->C9_PEDIDO},{"[VAR02]",(cAliasSC9)->C9_ITEM},{"[VAR03]",(cAliasSC9)->C9_PRODUTO},{"[VAR04]",Str((cAliasSC9)->C9_QTDLIB)}}) // "Existe faturamento para o pedido: [VAR01] item: [VAR02] produto: [VAR03] quantidade: [VAR04]."
							lRet := .F.
						EndIf
					EndIf
					If lRet
						// Verificar por produto movimentado
						D00->(dbSetOrder(1))
						If D00->(dbSeek(xFilial("D00")+Self:GetCarga()+AllTrim(Self:GetDocto())))
							Self:cErro := WmsFmtMsg(STR0008,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Self:oProdLote:GetProduto()},{"[VAR03]",Str(Self:GetQuant())},{"[VAR04]",Self:GetOrigem()}}) // "Existe endereçamento para o documento: [VAR01] produto: [VAR02] quantidade: [VAR03] origem: [VAR04]."
							lRet := .F.
							// Libera o estorno do registro uma vez que tentado realizar a opção de estorno do faturamento por carteira
							If Self:lCarteira
								RecLock("D00",.F.)
								D00->D00_LIBEST := "1"
								D00->(MsUnlock())
							EndIf
						EndIf
					EndIf
					If lRet
						cQuery := "SELECT D0I.D0I_CODMNT"
						cQuery +=  " FROM "+RetSqlName("D0I")+" D0I"
						cQuery += " WHERE D0I.D0I_FILIAL = '"+xFilial("D0I")+"'"
						cQuery +=   " AND D0I.D0I_IDDCF = '"+Self:GetIdDCF()+"'"
						cQuery +=   " AND D0I.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						cAliasQry := GetNextAlias()
						dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
						If (cAliasQry)->(!Eof())
							Self:cCodMntVol := (cAliasQry)->D0I_CODMNT
						EndIf
						(cAliasQry)->(dbCloseArea())
						// Valida montagem de volume
						oMntVolItem := WMSDTCMontagemVolumeItens():New()
						oMntVolItem:SetCarga(Self:GetCarga())
						oMntVolItem:SetPedido(Self:GetDocto())
						oMntVolItem:SetPrdOri(Self:oProdLote:GetPrdOri())
						oMntVolItem:SetProduto(Self:oProdLote:GetProduto())
						If !Empty(Self:cCodMntVol)
							oMntVolItem:SetCodMnt(Self:cCodMntVol)
						Else
							// Busca o codigo da montagem de volume
							oMntVolItem:SetCodMnt(oMntVolItem:oMntVol:FindCodMnt())
							Self:cCodMntVol := oMntVolItem:GetCodMnt()
						EndIf
						If oMntVolItem:LoadData()
							If oMntVolItem:GetStatus() <> "1"
								Self:cErro := WmsFmtMsg(STR0007,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Self:oProdLote:GetProduto()},{"[VAR03]",Str(Self:GetQuant())},{"[VAR04]",Self:GetOrigem()}}) // "Existem volumes montados para o documento: [VAR01] produto: [VAR02] quantidade: [VAR03] origem: [VAR04]."
								lRet := .F.
							ElseIf Self:oProdLote:oProduto:oProdComp:IsDad()
								//Se for produto pai, verifica se não há volume montado para os filhos
								cQueryDCT := " SELECT DCT.DCT_CODPRO"
								cQueryDCT +=   " FROM "+ RetSqlName('DCT') +" DCT"
								cQueryDCT +=  " WHERE DCT.DCT_FILIAL = '"+xFilial('DCT')+"'"
								cQueryDCT +=    " AND DCT.DCT_CODMNT = '"+ oMntVolItem:GetCodMnt() +"'"
								cQueryDCT +=    " AND DCT.DCT_CARGA = '"+ oMntVolItem:GetCarga() +"'"
								cQueryDCT +=    " AND DCT.DCT_PEDIDO = '"+ oMntVolItem:GetPedido() +"'"
								cQueryDCT +=    " AND DCT.DCT_PRDORI = '"+ Self:oProdLote:GetPrdOri() +"'"
								cQueryDCT +=    " AND DCT.DCT_STATUS <> '1'"
								cQueryDCT +=    " AND DCT.D_E_L_E_T_ = ' '"
								cQueryDCT := ChangeQuery(cQueryDCT)
								cAliasQry := GetNextAlias()
								dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQueryDCT),cAliasQry,.F.,.T.)
								If (cAliasQry)->(!Eof())
									Self:cErro := WmsFmtMsg(STR0007,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Self:oProdLote:GetProduto()},{"[VAR03]",Str(Self:GetQuant())},{"[VAR04]",Self:GetOrigem()}}) // "Existem volumes montados para o documento: [VAR01] produto: [VAR02] quantidade: [VAR03] origem: [VAR04]."
									lRet := .F.
								EndIf
								(cAliasQry)->(dbCloseArea())
							EndIf
							If !lRet .And. Self:lCarteira
								oMntVolItem:oMntVol:SetLibEst("1")
								oMntVolItem:oMntVol:UpdLibEst()
							EndIf
						EndIf
					EndIf
					If lRet
						cQuery := "SELECT D0H.D0H_CODEXP"
						cQuery +=  " FROM "+RetSqlName("D0H")+" D0H"
						cQuery += " WHERE D0H.D0H_FILIAL = '"+xFilial("D0H")+"'"
						cQuery +=   " AND D0H.D0H_IDDCF = '"+Self:GetIdDCF()+"'"
						cQuery +=   " AND D0H.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						cAliasQry := GetNextAlias()
						dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
						If (cAliasQry)->(!Eof())
							Self:cConfExped := (cAliasQry)->D0H_CODEXP
						EndIf
						(cAliasQry)->(dbCloseArea())
						// Checa conferencia de expedição
						oConfExpItem := WMSDTCConferenciaExpedicaoItens():New()
						oConfExpItem:SetCarga(Self:GetCarga())
						oConfExpItem:SetPedido(Self:GetDocto())
						If !Empty(Self:cConfExped)
							oConfExpItem:SetCodExp(Self:cConfExped)
						Else
							// Busca o codigo da conferencia da expedição
							oConfExpItem:SetCodExp(oConfExpItem:oConfExp:FindCodExp())
							Self:cConfExped := oConfExpItem:GetCodExp()
						EndIf
						oConfExpItem:SetPrdOri(Self:oProdLote:GetPrdOri())
						oConfExpItem:SetProduto(Self:oProdLote:GetProduto())
						If oConfExpItem:LoadData()
							If oConfExpItem:GetStatus() <> "1"
								Self:cErro := WmsFmtMsg(STR0009,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Self:oProdLote:GetProduto()},{"[VAR03]",Str(Self:GetQuant())},{"[VAR04]",Self:GetOrigem()}}) // "Existe conferência de expedição para o documento: [VAR01] produto: [VAR02] quantidade: [VAR03] origem: [VAR04]."
								lRet := .F.
								// Libera o estorno do registro uma vez que tentado realizar a opção de estorno do faturamento por carteira
								If Self:lCarteira
									oConfExpItem:oConfExp:SetLibEst("1")
									oConfExpItem:oConfExp:UpdLibEst()
								EndIf
							EndIf
						EndIf
					EndIf
					If lRet
						cQuery := "SELECT D0J.D0J_CODDIS"
						cQuery +=  " FROM "+RetSqlName("D0J")+" D0J"
						cQuery += " WHERE D0J.D0J_FILIAL = '"+xFilial("D0J")+"'"
						cQuery +=   " AND D0J.D0J_IDDCF = '"+Self:GetIdDCF()+"'"
						cQuery +=   " AND D0J.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						cAliasQry := GetNextAlias()
						dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
						If (cAliasQry)->(!Eof())
							Self:cCodDisSep := (cAliasQry)->D0J_CODDIS
						EndIf
						(cAliasQry)->(dbCloseArea())
						// Valida distribuição da separação
						oDisSepItem := WMSDTCDistribuicaoSeparacaoItens():New()
						oDisSepItem:oDisSep:SetCarga(Self:GetCarga())
						oDisSepItem:oDisSep:SetPedido(Self:GetDocto())
						oDisSepItem:oDisEndOri:SetArmazem(Self:oOrdEndDes:GetArmazem())
						oDisSepItem:oDisSep:oDisEndDes:SetArmazem(Self:oOrdEndDes:GetArmazem())
						If !Empty(Self:cCodDisSep)
							oDisSepItem:SetCodDis(Self:cCodDisSep)
						Else
							// Busca o codigo da distribuicao da separação
							oDisSepItem:SetCodDis(oDisSepItem:oDisSep:FindCodDis())
							Self:cCodDisSep := oDisSepItem:GetCodDis()
						EndIf
						If oDisSepItem:oDisSep:LoadData()
							D0E->(dbSetOrder(1))
							If D0E->(dbSeek(xFilial("D0E")+oDisSepItem:GetCodDis()+oDisSepItem:GetCarga()+oDisSepItem:GetPedido()+oDisSepItem:oDisEndOri:GetArmazem()))
								oDisSepItem:GoToD0E(D0E->(Recno()))
								While lRet
									If QtdComp(oDisSepItem:GetQtdDis()) > 0
										Self:cErro := WmsFmtMsg(STR0015,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Self:oProdLote:GetProduto()},{"[VAR03]",Str(Self:GetQuant())},{"[VAR04]",Self:GetOrigem()}}) // "Existem produtos já distruídos após a separação para o documento: [VAR01] produto: [VAR02] quantidade: [VAR03] origem: [VAR04]."
										lRet := .F.
										// Libera o estorno do registro uma vez que tentado realizar a opção de estorno do faturamento por carteira
										If Self:lCarteira
											oDisSepItem:oDisSep:SetLibEst("1")
											oDisSepItem:oDisSep:UpdLibEst()
										EndIf
									Else
										If !oDisSepItem:HasNextLot()
											Exit
										EndIf
									EndIf
								EndDo
	
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			If lRet
				cQuery := " SELECT 1 "
				cQuery +=   " FROM "+RetSqlName("DCR")+" DCR"
				cQuery +=  " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
				cQuery +=    " AND DCR.DCR_IDDCF = '"+Self:GetIdDCF()+"'"
				cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
				cQuery +=    " AND EXISTS ( SELECT 1"
				cQuery +=                   " FROM "+RetSqlName("D12")+" D12"
				cQuery +=                  " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
				cQuery +=                    " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
				cQuery +=                    " AND D12.D12_IDDCF = DCR.DCR_IDORI"
				cQuery +=                    " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
				cQuery +=                    " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
				cQuery +=                    " AND D12.D12_STATUS NOT IN ('2','3','4')"
				cQuery +=                    " AND D12.D_E_L_E_T_ = ' '"
				cQuery +=                    " AND EXISTS ( SELECT 1"
				cQuery +=                                   " FROM "+RetSqlName("SBE")+" SBE"
				cQuery +=                                  " WHERE SBE.BE_FILIAL = '"+xFilial("SBE")+"'"
				cQuery +=                                    " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
				cQuery +=                                    " AND ((SBE.BE_LOCAL = D12.D12_LOCORI AND SBE.BE_LOCALIZ = D12.D12_ENDORI) "
				cQuery +=                                      " OR (SBE.BE_LOCAL = D12.D12_LOCDES AND SBE.BE_LOCALIZ = D12.D12_ENDDES))"
				cQuery +=                                    " AND SBE.BE_STATUS = '6'" // Bloqueio de inventário
				cQuery +=                                    " AND SBE.D_E_L_E_T_ = ' ' ) )"
				cQuery := ChangeQuery(cQuery)
				cAliasQry := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
				If (cAliasQry)->(!Eof())
					Self:cErro := WmsFmtMsg(STR0017,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Self:oProdLote:GetProduto()}}) //"Documento [VAR01] produto [VAR02] não pode ser estornado por utilizar endereço com bloqueio de inventário."
					lRet := .F.
				EndIf
				(cAliasQry)->(dbCloseArea())
			EndIf
		EndIf
	EndIf
	If !lRet
		aAdd(Self:aWmsAviso, WmsFmtMsg(STR0001,{{"[VAR01]",Self:GetDocto()+Iif(!Empty(Self:GetSerie()),"/"+AllTrim(Self:GetSerie()),'')},{"[VAR02]",Self:oProdLote:GetProduto()}}) + CLRF +Self:GetErro()) // SIGAWMS - OS [VAR01] - Produto: [VAR02]
	EndIf
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------------------
/*/{Protheus.doc} ReverseDCF
Estorno da ordem de serviço
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-----------------------------------------------
METHOD ReverseDCF() CLASS WMSDTCOrdemServicoReverse
Local aAreaAnt   := GetArea()
Local aAreaDCF   := DCF->(GetArea())
Local aAreaD12   := D12->(GetArea())
Local cSerTran   := ""
Local cQuery     := ""
Local cAliasD12  := ""
Local cAliasDCF  := ""
Local nTipoRegra := "3"
Local xRegra     := CtoD('  /  /  ')
Local lRet       := .T.
Local oMovimento := WMSDTCMovimentosServicoArmazem():New()
Local oMovAux    := Nil
Local oMovEstEnd := Nil
Local oRelacMov  := Nil
Local oOrdSerAux := WMSDTCOrdemServicoCreate():New()
Local oSaldoADis := Nil
Local lEmpenho   := .F.
Local lBloqueio  := .F.
Local lEmpPrev   := .F.
Local cProduto   := ""
Local lWmsBlqE   := SuperGetMV("MV_WMSBLQE",.F.,.F.)
Local nI         := 0

	// Loca registro DCF
	If Self:LockDCF()
		If Self:GetStServ() == '3'
			// Estorna movimento separação de requisição SD3
			If lRet .And. Self:GetOrigem() == "DH1" .And. (Self:oServico:HasOperac({'3','4'}) .Or. (Self:oServico:HasOperac({'8'}) .And. Self:oOrdEndOri:GetArmazem() != SuperGetMv("MV_CQ",.F.,"98")))
				If !Self:HaveMovD12("6")
					lRet := Self:MakeEstSD3()
				EndIf
			EndIf
			// Estorna movimento a classificar
			If Self:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
				oSaldoADis := WMSDTCSaldoADistribuir():New()
				oSaldoADis:oOrdServ:SetIdDCF(Self:GetIdDCF())
				If !oSaldoADis:LoadData(3)
					// Verifica que atualiza saldo a distribuir
					If lWmsBlqE
						If !oSaldoADis:AssignD0G()
							lRet := .F.
							Self:cErro := oSaldoADis:GetErro()
						EndIf
					EndIf
				Else
					If !lWmsBlqE
						oSaldoADis:DeleteD0G()
					EndIf
				EndIf
			EndIf
			If lRet .And. Self:oServico:HasOperac({'3','4'}) // Caso serviço tenha operação de separação, separação crossdocking
				// Estorna processos de expedição - montagem de volume, distribuição da separação, conferência de expedição
				If lRet .And. (!Empty(Self:cCodMntVol) .Or. !Empty(Self:cCodDisSep) .Or. !Empty(Self:cConfExped))
					lRet := Self:RevExpedic()
				EndIf
			EndIf
			// Estorna liberação de pedidos
			If lRet .And. Self:cOrigem $ "SC9|DBN"
				nTipoRegra := Iif(Empty(Self:cRegra),nTipoRegra,Self:cRegra)
				xRegra     := Iif(nTipoRegra=="1",Self:oProdLote:GetLoteCtl(),xRegra)
				lRet := WmsEstSC9(Self:cCarga,Self:cDocumento,Self:cSerie,Self:oProdLote:GetPrdOri(),Self:oServico:GetServico(),Self:nQuant,Self:nQuant2,Self:oOrdEndDes:GetArmazem(),Self:oOrdEndDes:GetEnder(),Self:cIdDCF,Val(nTipoRegra),xRegra,.T.)
			EndIf
			// Estorna empenho requisições
			If lRet .And. Self:cOrigem = "SD4"
				lRet := WmsAtuSD4(Self:oOrdEndDes:GetArmazem(),Self:oProdLote:GetPrdOri(),Self:oProdLote:GetLoteCtl(),Self:oProdLote:GetNumLote(),,Self:oOrdEndDes:GetEnder(),Self:nQuant,Self:cIdDCF,.T.)
			EndIf
			// Valida se é serviço de transferencia de montagem ou desmontagem
			If lRet .And. Self:cOrigem == 'D0A' .And.  Self:oServico:HasOperac({'8'}) // Caso serviço tenha operação de transferencia
				lRet := Self:UndoMntDes()
			EndIf
	
			If lRet
				// Estornando as movimentações de estoque
				cAliasD12 := GetNextAlias()
				cQuery := " SELECT D12.R_E_C_N_O_ RECNOD12"
				cQuery +=   " FROM "+RetSqlName("D12")+" D12,"+RetSqlName("DCR")+" DCR"
				cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
				cQuery +=   " AND DCR.DCR_IDDCF = '"+Self:cIdDCF+"'"
				cQuery +=   " AND DCR.DCR_SEQUEN = '"+Self:cSequen+"'"
				cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
				cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
				cQuery +=   " AND D12.D12_IDDCF = DCR.DCR_IDORI"
				cQuery +=   " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
				cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
				cQuery +=   " AND D12.D12_STATUS <> '0'"
				cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
				If (cAliasD12)->(!Eof())
					oMovAux    := WMSDTCMovimentosServicoArmazem():New()
					oMovEstEnd := WMSDTCMovimentosEstoqueEndereco():New()
					oRelacMov  := WMSDTCRelacionamentoMovimentosServicoArmazem():New()
				EndIf
				While (cAliasD12)->(!Eof())
					If oMovimento:GoToD12((cAliasD12)->RECNOD12)
						If oMovimento:GetStatus() == "1"
							oRelacMov:SetIdOrig(oMovimento:GetIdDCF())
							oRelacMov:SetIdDCF(Self:cIdDCF)
							oRelacMov:SetSequen(Self:cSequen)
							oRelacMov:SetIdMovto(oMovimento:GetIdMovto())
							oRelacMov:SetIdOpera(oMovimento:GetIdOpera())
							If !oRelacMov:LoadData()
								Self:cErro := oRelacMov:GetErro()
								lRet := .F.
							EndIf
							// Verifica se movimento atualiza estoque
							If lRet	.And. oMovimento:IsUpdEst()
								// Verifica se houve movimentação de estoque por endereco
								oMovEstEnd:SetIdDCF(oRelacMov:GetIdOrig())
								oMovEstEnd:SetIdMovto(oRelacMov:GetIdMovto())
								oMovEstEnd:SetIdOpera(oRelacMov:GetIdOpera())
								If oMovEstEnd:LoadData()
									cSerTran := IIf(!Empty(oMovimento:oMovPrdLot:GetSerTrDv()),oMovimento:oMovPrdLot:GetSerTrDv(),oMovimento:oMovServic:FindTransf())
									If Empty(cSerTran)
										lRet := .F.
										Self:cErro := STR0014 // Servico de transferencia não configurado!
									EndIf
								EndIf
							EndIf
							// Verifica se o estorno é de um movimento aglutinado
							If lRet .And. QtdComp(oMovimento:GetQtdMov()) <> QtdComp(oRelacMov:GetQuant())
								// Quando o estorno é de um movimento aglutinado deverá ser criado um novo
								// movimento com a quantidade a ser estornada, e o movimento original deverá
								// ter a quantidade estornada subtraída. Irá posicionar no novo registro de
								// movimento e no novo registro de relacionamento para efetuar os controles
								// de estorno de movimento;
								If oMovimento:ReverseAgl(oRelacMov:GetIdDCF(),oRelacMov:GetQuant())
									oRelacMov:SetIdOrig(oMovimento:GetIdDCF())
									oRelacMov:SetIdDCF(Self:cIdDCF)
									oRelacMov:SetSequen(Self:cSequen)
									oRelacMov:SetIdMovto(oMovimento:GetIdMovto())
									oRelacMov:SetIdOpera(oMovimento:GetIdOpera())
									If !oRelacMov:LoadData()
										Self:cErro := oRelacMov:GetErro()
										lRet := .F.
									EndIf
								Else
									Self:cErro := oMovimento:GetErro()
									lRet := .F.
								EndIf
							EndIf
							// Verifica se movimento atualiza estoque
							If lRet .And. oMovimento:IsUpdEst()
								// Inicializa
								lEmpenho   := oMovimento:oMovServic:ChkSepara() .And. (oMovimento:oOrdServ:GetOrigem() <> 'DH1' .Or. oMovimento:oOrdServ:GetOrigem() == 'DH1' .And. oMovimento:GetBxEsto() == "1")
								lBloqueio  := (oMovimento:oOrdServ:GetOrigem() == 'D0A' .And. oMovimento:oMovServic:ChkTransf())
								// Valida Saldo do endereco destino para permitir realizar a transferencia
								oMovimento:oEstEnder:ClearData()
								oMovimento:oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
								oMovimento:oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndDes:GetEnder())
								oMovimento:oEstEnder:oProdLote:SetArmazem(oMovimento:oMovPrdLot:GetArmazem())
								oMovimento:oEstEnder:oProdLote:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri() )
								oMovimento:oEstEnder:oProdLote:SetProduto(oMovimento:oMovPrdLot:GetProduto())
								oMovimento:oEstEnder:oProdLote:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
								oMovimento:oEstEnder:oProdLote:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
								oMovimento:oEstEnder:oProdLote:SetNumSer(oMovimento:oMovPrdLot:GetNumSer())
								oMovimento:oEstEnder:SetQuant(oRelacMov:GetQuant())
								If lEmpenho .OR. lBloqueio
									// Retira o empenho do endereco destino
									If !oMovimento:oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.F. /*lEntPrev*/,.F. /*lSaiPrev*/,lEmpenho /*lEmpenho*/,lBloqueio /*lBloqueio*/)
										Self:cErro := oMovimento:oEstEnder:GetErro()
										lRet := .F.
									EndIf
								EndIf
								If lRet
									// Empenho do lote
									If Empty(cProduto)
										cProduto := oMovimento:oMovPrdLot:GetProduto()
									EndIf
									If cProduto == oMovimento:oMovPrdLot:GetProduto()
										If lEmpenho .And. oMovimento:oOrdServ:GetOrigem() == "SC9" .And. Self:oProdLote:HasRastro() .And. Empty(Self:oProdLote:GetLoteCtl())
											Self:UpdEmpSB8("-",Self:oProdLote:GetPrdOri(),oMovimento:oMovPrdLot:GetArmazem(),oMovimento:oMovPrdLot:GetLoteCtl(),oMovimento:oMovPrdLot:GetNumLote(),(oRelacMov:GetQuant() / Self:oProdLote:GetArrProd()[1,2]))
										EndIf
									EndIf
									If oMovimento:oEstEnder:LoadData()
										If QtdComp(oRelacMov:GetQuant()) <= QtdComp((oMovimento:oEstEnder:GetQtdEst()-(oMovimento:oEstEnder:GetQtdSPr()+oMovimento:oEstEnder:GetQtdEmp()+oMovimento:oEstEnder:GetQtdBlq())))
											// Verifica se ha documento
											oOrdSerAux:SetIdDCF(Self:cIdDCF)
											oOrdSerAux:SetDocto(oOrdSerAux:FindDocto())
											// Cria nova ordem de serviço para a quantidade estornada devolvendo para o endereço origem
											oOrdSerAux:SetOrigem("DCF")
											oOrdSerAux:SetIdDCF("")
											oOrdSerAux:SetNumSeq("")
											oOrdSerAux:oProdLote:SetProduto(oMovimento:oMovPrdLot:GetProduto())
											oOrdSerAux:oProdLote:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
											oOrdSerAux:oProdLote:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
											oOrdSerAux:oProdLote:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
											oOrdSerAux:oProdLote:SetNumSer(oMovimento:oMovPrdLot:GetNumSer())
											oOrdSerAux:oServico:SetServico(cSerTran)
											oOrdSerAux:oOrdEndOri:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
											oOrdSerAux:oOrdEndOri:SetEnder(oMovimento:oMovEndDes:GetEnder())
											// Verifica capacidade do endereço destino
											// se não houver espaco realiza um endereçamento colocando o endereço destino vazio
											oMovAux:GoToD12(oMovimento:GetRecno())
											oMovAux:SetQuant(oRelacMov:GetQuant())
	
											oMovAux:oMovEndOri:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
											oMovAux:oMovEndOri:SetEnder(oMovimento:oMovEndDes:GetEnder())
											If !oMovAux:ChkEndOri()
												Self:cErro := oMovAux:GetErro()
												lRet := .F.
											EndIf
											oMovAux:oMovEndDes:SetArmazem(oMovimento:oMovEndOri:GetArmazem())
											oMovAux:oMovEndDes:SetEnder(oMovimento:oMovEndOri:GetEnder())
											If !oMovAux:ChkEndDes(oMovimento:oOrdServ:GetOrigem() == 'D0A')
												If oMovimento:oMovServic:ChkRecebi() .Or. oMovimento:oOrdServ:GetOrigem() == 'D0A' .Or. (oMovimento:oOrdServ:GetOrigem() == 'SC9' .And. !Empty(oMovimento:oOrdServ:oOrdEndOri:GetEnder()))
													Self:cErro := oMovAux:GetErro()
													lRet := .F.
												Else
													oOrdSerAux:oOrdEndDes:SetArmazem("")
													oOrdSerAux:oOrdEndDes:SetEnder("")
												EndIf
											Else
												oOrdSerAux:oOrdEndDes:SetArmazem(oMovAux:oMovEndDes:GetArmazem())
												oOrdSerAux:oOrdEndDes:SetEnder(oMovAux:oMovEndDes:GetEnder())
											EndIf
											// Demais informações
											oOrdSerAux:SetQuant(oRelacMov:GetQuant())
											oOrdSerAux:SetIdOrig(oRelacMov:GetIdDCF())
											If !oOrdSerAux:CreateDCF()
												lRet := .F.
												Self:cErro := oOrdSerAux:GetErro()
											Else
												For nI := 1 To Len(oOrdSerAux:aLibDCF)
													aAdd(Self:aLibDCF,oOrdSerAux:aLibDCF[nI])
												Next nI
											EndIf
										Else
											lRet := .F.
											// O estorno não pode ser efetuado, pois o saldo do endereço [VAR01] está comprometido.
											// Quantidade para estorno de [VAR01]
											// Endereço possui saldo de [VAR01]
											// Movimentações WMS pendentes de saída de [VAR01]
											Self:cErro := WmsFmtMsg(STR0010,{{"[VAR01]",oMovimento:oMovEndDes:GetEnder()}}) // O estorno não pode ser efetuado, pois o saldo do endereço [VAR01] está comprometido.
											Self:cErro += CLRF+WmsFmtMsg(STR0011,{{"[VAR01]",Transf(oMovimento:GetQtdMov(),PesqPictQt('D12_QTDMOV',14))}}) // Quantidade para estorno de [VAR01]
											If (oMovimento:oEstEnder:GetQtdEst()-(oMovimento:oEstEnder:GetQtdEmp()+oMovimento:oEstEnder:GetQtdBlq())) > 0
												Self:cErro += CLRF+WmsFmtMsg(STR0012,{{"[VAR01]",Transf((oMovimento:oEstEnder:GetQtdEst()-(oMovimento:oEstEnder:GetQtdEmp()+oMovimento:oEstEnder:GetQtdBlq())),PesqPictQt('D12_QTDMOV',14))}}) // Endereço possui saldo de [VAR01]
											EndIf
											If oMovimento:oEstEnder:GetQtdSPr()> 0 // Saldo de saída sempre será retornado negativo
												Self:cErro += CLRF+WmsFmtMsg(STR0013,{{"[VAR01]",Transf(oMovimento:oEstEnder:GetQtdSPr(),PesqPictQt('D12_QTDMOV',14))}}) // Movimentações WMS pendentes de saída de [VAR01]
											EndIf
										EndIf
									Else
										Self:cErro := oMovimento:oEstEnder:GetErro()
										lRet := .F.
									EndIf
								EndIf
							EndIf
							// Atualiza movimento corrente para estornado
							If lRet
								oMovimento:SetStatus("0")
								oMovimento:UpdateD12()
							EndIf
						Else
							oRelacMov:SetIdOrig(oMovimento:GetIdDCF())
							oRelacMov:SetIdDCF(Self:cIdDCF)
							oRelacMov:SetSequen(Self:cSequen)
							oRelacMov:SetIdMovto(oMovimento:GetIdMovto())
							oRelacMov:SetIdOpera(oMovimento:GetIdOpera())
							If oRelacMov:LoadData()
								If oMovimento:oMovServic:ChkMovEst() .And. oMovimento:IsUpdEst()
									lEmpPrev := oMovimento:oMovServic:ChkSepara()
									// Realiza os estorno da quantidade entrada prevista
									oMovimento:oEstEnder:ClearData()
									oMovimento:oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
									oMovimento:oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndDes:GetEnder())
									oMovimento:oEstEnder:oProdLote:SetArmazem(oMovimento:oMovPrdLot:GetArmazem())
									oMovimento:oEstEnder:oProdLote:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
									oMovimento:oEstEnder:oProdLote:SetProduto(oMovimento:oMovPrdLot:GetProduto())
									oMovimento:oEstEnder:oProdLote:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
									oMovimento:oEstEnder:oProdLote:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
									oMovimento:oEstEnder:oProdLote:SetNumSer(oMovimento:oMovPrdLot:GetNumSer())
									If oMovimento:oEstEnder:LoadData()
										oMovimento:oEstEnder:SetQuant(oRelacMov:GetQuant())
										// Diminui entrada prevista
										If (oMovimento:oMovServic:ChkSepara() .And. Empty(Self:oOrdEndOri:GetEnder())) .Or. (!oMovimento:oMovServic:ChkSepara() .And. Empty(Self:oOrdEndDes:GetEnder())) .Or.  oMovimento:oMovServic:ChkReabast() 
											If oMovimento:oMovServic:GetTipo() $ "1|2|3"
												oMovimento:oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
												oMovimento:oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndDes:GetEnder())
												If !oMovimento:oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.T. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/)
													Self:cErro := oMovimento:oEstEnder:GetErro()
													lRet := .F.
												EndIf
											EndIf
											// Diminui saida prevista
											If lRet .And. (oMovimento:oMovServic:GetTipo() == "2" .Or. (oMovimento:oMovServic:GetTipo() == "3" .And. (!Empty(Self:oOrdEndDes:GetEnder()) .Or. !oMovimento:ChkEndD0B() .Or. !oMovimento:ChkEndD0F())) ) 											
												oMovimento:oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndOri:GetArmazem())
												oMovimento:oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndOri:GetEnder())
												If !oMovimento:oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T./*lSaiPrev*/,.F./*lEmpenho*/,.F. /*lBloqueio*/,lEmpPrev)
													Self:cErro := oMovimento:oEstEnder:GetErro()
													lRet := .F.
												EndIf
											EndIf
										EndIf
										If lRet
											// Empenho do lote
											If Empty(cProduto)
												cProduto := oMovimento:oMovPrdLot:GetProduto()
											EndIf
											If cProduto == oMovimento:oMovPrdLot:GetProduto()
												// Quando origem pedido de venda sempre estorna o empenho de lote quando não informado no pedido de venda
												// Quando origem movimento interno de requisição estorna o empenho gerado na execução da ordem de serviço
												If lEmpPrev .And. Self:oProdLote:HasRastro() .And. Empty(Self:oProdLote:GetLoteCtl())
													Self:UpdEmpSB8("-",Self:oProdLote:GetPrdOri(),oMovimento:oMovPrdLot:GetArmazem(),oMovimento:oMovPrdLot:GetLoteCtl(),oMovimento:oMovPrdLot:GetNumLote(),(oRelacMov:GetQuant() / Self:oProdLote:GetArrProd()[1,2]))
												EndIf
											EndIf
										EndIf
									Else
										Self:cErro := oMovimento:oEstEnder:GetErro()
										lRet := .F.
									EndIf
								EndIf
								If lRet
									oRelacMov:DeleteDCR()
									If QtdComp(oMovimento:GetQtdMov() - oRelacMov:GetQuant()) == QtdComp(0)
										oMovimento:DeleteD12()
									Else
										oMovimento:SetQtdMov(oMovimento:GetQtdMov()- oRelacMov:GetQuant())
										oMovimento:SetQtdMov2(oMovimento:GetQtdMov2()- oRelacMov:GetQuant2())
										oMovimento:UpdateD12()
									EndIf
								EndIf
							Else
								Self:cErro := oRelacMov:GetErro()
								lRet := .F.
							EndIf
						EndIf
					EndIf
					(cAliasD12)->(dbSkip())
				EndDo
				(cAliasD12)->(dbCloseArea())
				// Carrega documentos originados
				If	lRet .And. Self:lEstSrvAut
					cAliasDCF := GetNextAlias()
					cQuery := " SELECT DCF.DCF_ID"
					cQuery +=   " FROM "+RetSqlName("DCF")+" DCF"
					cQuery +=  " INNER JOIN "+RetSqlName("DC5")+" DC5"
					cQuery +=     " ON DC5.DC5_FILIAL = '"+xFilial("DC5")+"'"
					cQuery +=    " AND DC5.DC5_SERVIC = DCF.DCF_SERVIC"
					cQuery +=    " AND DC5.DC5_OPERAC = '5'"
					cQuery +=    " AND DC5.D_E_L_E_T_ = ' '"
					cQuery +=  " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
					cQuery +=    " AND DCF.DCF_IDORI = '"+Self:cIdDCF+"'"
					cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCF,.F.,.T.)
					While (cAliasDCF)->(!Eof())
						aAdd(Self:aOrdReab,(cAliasDCF)->DCF_ID)
						(cAliasDCF)->(DbSkip())
					EndDo
					(cAliasDCF)->(DbCloseArea())
				EndIf
			EndIf
		EndIf
		If lRet
			// Altera o Status para NAO EXECUTADO no DCF
			Self:SetStServ("1")
			Self:SetOk("")
			Self:SetSequen(Soma1(Self:GetSequen(),TamSx3("DCF_SEQUEN")[1]))
			Self:UpdateDCF()
			Self:UpdStatus()
		EndIf

		If !lRet
			aAdd(Self:aWmsAviso, WmsFmtMsg(STR0001,{{"[VAR01]",Self:GetDocto()+Iif(!Empty(Self:GetSerie()),"/"+AllTrim(Self:GetSerie()),'')},{"[VAR02]",Self:oProdLote:GetProduto()}}) + CLRF +Self:GetErro()) // SIGAWMS - OS [VAR01] - Produto: [VAR02]
		EndIf

	EndIf
	// Retira lock DCF
	Self:UnLockDCF()

	RestArea(aAreaAnt)
	RestArea(aAreaDCF)
	RestArea(aAreaD12)
Return lRet

//--------------------------------------------------
/*/{Protheus.doc} RevMntVol
Atualiza volume conferencia
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD RevExpedic()  CLASS WMSDTCOrdemServicoReverse
Local lRet        := .T.
Local aAreaD12    := D12->(GetArea())
Local cAliasD12   := ""
Local cQuery      := ""
Local aTamSX3     := TamSx3("DCR_QUANT")
Local oMntVolItem := Nil
Local oDisSepItem := Nil
Local oConExpItem := Nil

	cQuery := "SELECT D12.D12_PRODUT,"
	cQuery +=       " D12.D12_LOTECT,"
	cQuery +=       " D12.D12_NUMLOT,"
	cQuery +=       " D12.D12_NUMSER,"
	cQuery +=       " DCR.DCR_IDDCF,"
	cQuery +=       " D12.D12_STATUS,"
	cQuery +=       " SUM(DCR.DCR_QUANT) DCR_QUANT"
	cQuery +=  " FROM "+RetSqlName("DCR")+" DCR, "+RetSqlName("D12")+" D12"
	cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND DCR.DCR_IDDCF  = '"+Self:cIdDCF+"'"
	cQuery +=   " AND DCR.DCR_SEQUEN = '"+Self:cSequen+"'"
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=   " AND D12.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=   " AND D12.D12_ATUEST = '1'"
	cQuery +=   " AND D12.D12_STATUS <> '0'"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY D12.D12_PRODUT, D12.D12_LOTECT, D12.D12_NUMLOT, D12.D12_NUMSER, DCR.DCR_IDDCF, D12.D12_STATUS"
	cQuery += " ORDER BY D12.D12_PRODUT, D12.D12_LOTECT, D12.D12_NUMLOT, D12.D12_NUMSER, DCR.DCR_IDDCF"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	TcSetField(cAliasD12,'DCR_QUANT','N',aTamSX3[1],aTamSX3[2])
	Do While (cAliasD12)->(!Eof())
		// Estorna a montagem de volume caso exista
		If !Empty(Self:cCodMntVol)
			If oMntVolItem == Nil
				oMntVolItem := WMSDTCMontagemVolumeItens():New()
			EndIf
			// Valida se possue montagem de volume
			oMntVolItem:SetCarga(Self:GetCarga())
			oMntVolItem:SetPedido(Self:GetDocto())
			oMntVolItem:SetPrdOri(Self:oProdLote:GetPrdOri())
			oMntVolItem:SetProduto((cAliasD12)->D12_PRODUT )
			oMntVolItem:SetLoteCtl((cAliasD12)->D12_LOTECT )
			oMntVolItem:SetNumLote((cAliasD12)->D12_NUMLOT )
			// Atribui codigo da montagem já selecionado na validação
			oMntVolItem:SetCodMnt(Self:cCodMntVol)
			If oMntVolItem:LoadData()
				oMntVolItem:SetIdDCF((cAliasD12)->DCR_IDDCF)
				If !oMntVolItem:RevMntVol((cAliasD12)->DCR_QUANT,Iif((cAliasD12)->D12_STATUS == "1",(cAliasD12)->DCR_QUANT,0))
					lRet := .F.
					Self:cErro := oMntVolItem:GetErro()
				EndIf
			EndIf
		EndIf
		// Estorna a distribuição da separação, caso exista
		If !Empty(Self:cCodDisSep)
			If oDisSepItem == Nil
				oDisSepItem := WMSDTCDistribuicaoSeparacaoItens():New()
			EndIf
			oDisSepItem:SetCarga(Self:GetCarga())
			oDisSepItem:SetPedido(Self:GetDocto())
			oDisSepItem:oDisEndOri:SetArmazem(Self:oOrdEndOri:GetArmazem())
			oDisSepItem:SetPrdOri(Self:oProdLote:GetPrdOri())
			oDisSepItem:SetProduto((cAliasD12)->D12_PRODUT)
			oDisSepItem:SetLoteCtl((cAliasD12)->D12_LOTECT)
			oDisSepItem:SetNumLote((cAliasD12)->D12_NUMLOT)
			oDisSepItem:SetNumSer((cAliasD12)->D12_NUMSER)
			// Busca o codigo da distribuição da separação
			oDisSepItem:SetCodDis(Self:cCodDisSep)
			If oDisSepItem:LoadData()
				oDisSepItem:SetIdDCF(Self:GetIdDCF())
				If !oDisSepItem:RevDisSep((cAliasD12)->DCR_QUANT,Iif((cAliasD12)->D12_STATUS == "1",(cAliasD12)->DCR_QUANT,0))
					lRet := .F.
					Self:cErro := oDisSepItem:GetErro()
				EndIf
			EndIf
		EndIf
		// Estorna a conferência de expedição, caso exista
		If !Empty(Self:cConfExped)
			If oConExpItem == Nil
				oConExpItem := WMSDTCConferenciaExpedicaoItens():New()
			EndIf
			oConExpItem:SetCarga(Self:GetCarga())
			oConExpItem:SetPedido(Self:GetDocto())
			oConExpItem:SetPrdOri(Self:oProdLote:GetPrdOri())
			oConExpItem:SetProduto((cAliasD12)->D12_PRODUT)
			oConExpItem:SetLoteCtl((cAliasD12)->D12_LOTECT)
			oConExpItem:SetNumLote((cAliasD12)->D12_NUMLOT)
			// Busca o codigo da conferencia de expedição
			oConExpItem:SetCodExp(Self:cConfExped)
			If oConExpItem:LoadData()
				oConExpItem:SetIdDCF(Self:GetIdDCF())
				If !oConExpItem:RevConfExp((cAliasD12)->DCR_QUANT,Iif((cAliasD12)->D12_STATUS == "1",(cAliasD12)->DCR_QUANT,0))
					lRet := .F.
					Self:cErro := oConExpItem:GetErro()
				EndIf
			EndIf
		EndIf

		(cAliasD12)->(dbSkip())
	EndDo
	(cAliasD12)->(dbCloseArea())

	// Deve excluir os relacionamentos das ordens de serviço com os processos
	If !Empty(Self:cCodMntVol) .And. oMntVolItem != Nil
		oMntVolItem:DeleteD0I() // Exclui D0I
	EndIf
	If !Empty(Self:cCodDisSep) .And. oDisSepItem != Nil
		oDisSepItem:DeleteD0J() // Exclui D0J
	EndIf
	If !Empty(Self:cConfExped) .And. oConExpItem != Nil
		oConExpItem:DeleteD0H() // Exclui D0H
	EndIf

	RestArea(aAreaD12)
Return lRet

/*----------------------------------------------------------------------
---CanEstPed
---Método utilizado no estorno do pedido pelo MATA461 que validade se pode
---ser estornado dependendo do status da ordem de serviço
---felipe.m 22/04/2016
----------------------------------------------------------------------*/
METHOD CanEstPed() CLASS WMSDTCOrdemServicoReverse
Local lRet := .T.
Local oOrdSerDel := Nil

	// 0=Estornado;1=Nao Executado;2=Interrompido;3=Executado;4=Bloqueado
	Do Case
		// Ao estornar o pedido pedo faturamento, precisa verificar qual o status da DCF
		// para decidir se pode delete ou se pode estornar
		Case Self:GetStServ() $ "0|1|4"
			oOrdSerDel := WMSDTCOrdemServicoDelete():New()
			oOrdSerDel:SetIdDCF(Self:GetIdDCF())
			oOrdSerDel:LoadData()
			If !(lRet := oOrdSerDel:CanDelete())
				Self:cErro := oOrdSerDel:GetErro()
			EndIf
			oOrdSerDel:Destroy()

		Case Self:GetStServ() $ "2|3"
			lRet := Self:CanReverse()
		Otherwise
			lRet := Self:CanReverse()
	EndCase
Return lRet
