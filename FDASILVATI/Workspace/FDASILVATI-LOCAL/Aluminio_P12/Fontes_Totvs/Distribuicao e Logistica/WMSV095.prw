#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APVT100.CH'
#INCLUDE 'WMSV095.CH'

#define WMSV09501 "WMSV09501"
#define WMSV09502 "WMSV09502"
#define WMSV09503 "WMSV09503"
#define WMSV09504 "WMSV09504"
#define WMSV09505 "WMSV09505"
#define WMSV09506 "WMSV09506"
#define WMSV09507 "WMSV09507"
#define WMSV09508 "WMSV09508"
#define WMSV09509 "WMSV09509"
#define WMSV09510 "WMSV09510"
#define WMSV09511 "WMSV09511"
#define WMSV09512 "WMSV09512"
#define WMSV09513 "WMSV09513"
#define WMSV09514 "WMSV09514"
#define WMSV09515 "WMSV09515"
#define WMSV09516 "WMSV09516"
#define WMSV09517 "WMSV09517"
#define WMSV09518 "WMSV09518"
#define WMSV09519 "WMSV09519"
#define WMSV09520 "WMSV09520"
#define WMSV09521 "WMSV09521"
#define WMSV09522 "WMSV09522"
#define WMSV09523 "WMSV09523"
#define WMSV09524 "WMSV09524"
#define WMSV09525 "WMSV09525"
#define WMSV09526 "WMSV09526"
#define WMSV09527 "WMSV09527"
#define WMSV09528 "WMSV09528"
#define WMSV09529 "WMSV09529"
#define WMSV09530 "WMSV09530"
//------------------------------------------------------------
/*/{Protheus.doc} WMSV095
Transferência de produtos entre endereços.
@author felipe.m
@since 01/04/2015
@version 1.0
/*/
//------------------------------------------------------------
Function WMSV095()
Local aAreaAnt  := GetArea()
Local lRet      := .T.
// Salva todas as teclas de atalho anteriores
Local aSavKey   := VTKeys()
Local lExit     := .F.
Local cArmAnt   := PadR("",TamSx3("D14_LOCAL")[1])
Private oOrdServ := Nil
Private oTransf  := WMSBCCTransferencia():New()	
	
	Do While .T.
		Do While .T.
			// Inicializa oOrdServ
			If !Empty(oOrdServ)
				cArmAnt := oOrdServ:oOrdEndOri:GetArmazem()
			EndIf
			oOrdServ := WMSDTCOrdemServicoCreate():New()			
			// atribui armazem
			oOrdServ:oOrdEndOri:SetArmazem(cArmAnt)
			// Atribui data e hora inicio
			oOrdServ:SetData(dDataBase)
			oOrdServ:SetHora(Time())
			// Solicita endereço origem
			If !lExit 
				lExit := GetEndOri()
				// Confirma dados do produto
				If !lExit .And. ConfirmPrd(@lExit)
					// Solicita o endereço destino da transferência.
					If !lExit
						lExit := GetEndDes()
					EndIf
				EndIf
			EndIf
			// Saida
			If lExit
				Exit
			EndIf
		EndDo
		// Saida
		If lExit
			Exit
		EndIf
	EndDo	
	VTClear()
	VTKeyBoard(chr(13))
	VTInkey(0)
	// Restaura as teclas de atalho anteriores
	VTKeys(aSavKey)
	RestArea(aAreaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---GetEndOri
---Atribui armazem e endereço origem
---felipe.m - 01/04/2015
----------------------------------------------------------------------------------*/
Static Function GetEndOri()
Local lAbandona := .F.
Local cArmazem  := PadR(oOrdServ:oOrdEndOri:GetArmazem(),TamSx3("D14_LOCAL")[1])
Local cEnderOri := PadR("",TamSx3("D14_ENDER")[1])
	Do While !lAbandona
		WMSVTCabec(STR0001,.F.,.F.,.T.) // Transferência
		@ 01,00 VTSay PadR(STR0018,VTMaxCol()) // Armazem:
		@ 02,00 VTGet cArmazem Pict "@!" Valid VldArmOri(cArmazem) F3 'NNR'
		@ 03,00 VTSay PadR(STR0002,VTMaxCol()) // Endereco Origem:
		@ 04,00 VTGet cEnderOri Pict "@!" Valid VldEndOri(cEnderOri)
		VTKeyBoard(Chr(13))		
		VtRead()
		// Valida se foi precionado Esc
		If VTLastKey() == 27
			If !Escape(@lAbandona)
				Loop
			EndIf
		EndIf
		Exit
	EndDo
Return lAbandona
/*--------------------------------------------------------------------------------
---ConfirmPrd
---Solicita produto/lote/sub-lote e quantidade 
---felipe.m - 01/04/2015
----------------------------------------------------------------------------------*/
Static Function ConfirmPrd(lExit)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local lWmsLote   := SuperGetMV('MV_WMSLOTE',.F.,.F.) // Solicita a confirmacao do lote nas operacoes com RF
Local lCtrlInter := .F.
Local cAliasD14  := ""
Local cWmsUMI    := ""
Local cCodBar    := ""
Local lEndVazio  := .F.
Local cProduto   := PadR("", TamSx3("D14_PRODUT")[1])
Local cPrdOri    := PadR("", TamSx3("D14_PRDORI")[1])
Local cLotectl   := PadR("", TamSx3("D14_LOTECT")[1])
Local cNumLote   := PadR("", TamSx3("D14_NUMLOT")[1])
Local cQuery     := ""
Local cPictQt    := ""
Local cUM        := ""
Local nQtdNorma  := 0
Local nQtdItem   := 0
Local nQuant     := 0
Local nQtdTot    := 0
Local nItem      := 0
Local nLin       := 0
Local oTarefa    := WMSDTCTarefaAtividade():New()
Local lSaldo     := .T.
	
	cQuery := " SELECT 1"
	cQuery +=   " FROM "+RetSqlName("D14")
	cQuery +=  " WHERE D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=    " AND D14_LOCAL  = '"+oOrdServ:oOrdEndOri:GetArmazem()+"'"
	cQuery +=    " AND D14_ENDER  = '"+oOrdServ:oOrdEndOri:GetEnder()+"'"
	cQuery +=    " AND (D14_QTDEST - (D14_QTDSPR + D14_QTDEMP + D14_QTDBLQ)) > 0"
	cQuery +=    " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD14  := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD14,.F.,.T.)
	lSaldo := (cAliasD14)->(!Eof())
	(cAliasD14)->(dbCloseArea()) 
	If lSaldo	
		// Carrega as informações do produto
		oOrdServ:oProdLote:SetArmazem(oOrdServ:oOrdEndOri:GetArmazem())
		oOrdServ:oProdLote:SetPrdOri("")
		oOrdServ:oProdLote:SetProduto("")
		oOrdServ:oProdLote:SetLoteCtl("")
		oOrdServ:oProdLote:SetNumLote("")
		oOrdServ:oProdLote:SetNumSer("")

		Do While !lCtrlInter
			nLin     := 1
			cCodBar  := Space(128) 
			cProduto := Space(TamSx3("D14_PRODUT")[1])

			WMSVTCabec(STR0001,.F.,.F.,.T.) // Transferência
			@ nLin++,00 VTSay PadR("Informe o Produto",VTMaxCol()) // Pegue o produto
			@ nLin++,00 VtGet cCodBar Picture "@!" Valid WMSValProd(Nil,@cProduto,@cLoteCtl,@cNumLote,@nQuant,@cCodBar)
			VtRead()
			// Valida se foi precionado Esc
			If VTLastKey() == 27
				If !Escape(@lCtrlInter)
					Loop
				Else
					lRet := .F.
					lExit := .T.
				EndIf
			EndIf
			If lRet .And. WMSVlPrdOr(oOrdServ:oOrdEndOri:GetArmazem(),oOrdServ:oOrdEndOri:GetEnder(),cProduto,@cLoteCtl,@cNumLote,@nQtdTot,@cPrdOri)

				oOrdServ:oProdLote:SetPrdOri(cPrdOri)
				oOrdServ:oProdLote:SetProduto(cProduto)
				oOrdServ:oProdLote:SetLoteCtl(cLoteCtl)
				oOrdServ:oProdLote:SetNumLote(cNumLote)
				oOrdServ:oProdLote:SetNumSer("")
				oOrdServ:oProdLote:LoadData()

				If lWmsLote
					If oOrdServ:oProdLote:HasRastro()
						@ nLin,00  VtSay STR0004 // Lote:
						@ nLin++,06  VtGet cLoteCtl Picture "@!" When VTLastKey()==05 .Or. Empty(cLoteCtl) Valid ValidLote(cLoteCtl)
					EndIf
					If oOrdServ:oProdLote:HasRastSub()
						@ nLin,00 VTSay STR0005 // Sub-Lote:
						@ nLin++,10 VTGet cNumLote Picture "@!" When VTLastKey()==05 .Or. Empty(cNumLote) Valid ValSubLote(cNumLote)
					EndIf
					VtRead()
				EndIf

				If !Empty(oOrdServ:oProdLote:GetSerTran())
					// Serviço de transferência preenchido no cadastro SB5.
					oOrdServ:oServico:SetServico(oOrdServ:oProdLote:GetSerTran())
				Else
					// Retorna o primeiro serviço de transferência encontrado.
					oOrdServ:oServico:SetServico(oOrdServ:oServico:ChkServico('8')) // Operação de transferencia
				EndIf
				oOrdServ:oServico:LoadData()
				// Atribui tarefa
				oTarefa:SetTarefa(oOrdServ:oServico:GetTarefa())
				oTarefa:LoadData()
				// Carrega unidade de medida, simbolo da unidade e quantidade na unidade  
				WmsValUM(@nQtdTot,;                           // Quantidade movimento
						@cWmsUMI,;                             // Unidade parametrizada
						oOrdServ:oProdLote:GetProduto(),;      // Produto
						oOrdServ:oOrdEndOri:GetArmazem(),;     // Armazem
						oOrdServ:oOrdEndOri:GetEnder())        // Endereço
				
				Do While !lCtrlInter
					// Monta tela produto					
					WmsMontPrd(cWmsUMI,;                          // Unidade parametrizada
								.F.,;                              // Indica se é uma conferência
								oTarefa:GetDesTar(),;              // Descrição da tarefa
								oOrdServ:oOrdEndOri:GetArmazem(),; // Armazem
								oOrdServ:oOrdEndOri:GetEnder(),;   // Endereço
								oOrdServ:oProdLote:GetPrdOri(),;   // Produto Origem
								oOrdServ:oProdLote:GetProduto(),;  // Produto
								oOrdServ:oProdLote:GetLoteCtl(),;  // Lote
								oOrdServ:oProdLote:GetNumLote())   // sub-lote
					
					// Valida se foi precionado Esc
					If VTLastKey() == 27
						If !Escape(@lCtrlInter)
							Loop
						Else
							lRet := .F.
							lExit := .T.
						EndIf
					EndIf
					Exit
				EndDo
			Else
				Loop
			EndIf
			
			If lRet
				Do While !lCtrlInter
					// Seleciona unidade de medida
					WmsSelUM(cWmsUMI,;                        // Unidade parametrizada 
							@cUM,;                             // Unidade medida reduzida
							Nil,;                              // Descrição unidade medida
							nQtdTot,;                          // Quantidade movimento
							@nItem,;                           // Item seleção unidade
							@cPictQt,;                         // Mascara unidade medida
							@nQtdItem,;                        // Quantidade no item seleção unidade
							.F.,;                              // Indica se é uma conferência
							oTarefa:GetDesTar(),;              // Descrição da tarefa
							oOrdServ:oOrdEndOri:GetArmazem(),; // Armazem
							oOrdServ:oOrdEndOri:GetEnder(),;   // Endereço
							oOrdServ:oProdLote:GetPrdOri(),;   // Produto Origem
							oOrdServ:oProdLote:GetProduto(),;  // Produto
							oOrdServ:oProdLote:GetLoteCtl(),;  // Lote
							oOrdServ:oProdLote:GetNumLote())   // sub-lote
					
					// Valida se foi precionado Esc
					If VTLastKey() == 27
						If !Escape(@lCtrlInter)
							Loop
						Else
							lRet := .F.
							lExit := .T.
						EndIf
					EndIf
					Exit
				EndDo
			EndIf
			If lRet
				Do While !lCtrlInter
					@ nLin++,00 VTSay PadR('Qtd'+' '+AllTrim(Str(nQtdItem))+' '+cUM, VTMaxCol()) // Qtd 240.00 UN					
					@ nLin++,00 VTGet nQuant Pict PesqPict('D12','D12_QTDMOV') When VTLastKey()==05 .Or. Empty(nQuant) Valid !Empty(nQuant) .And. (QtdComp(nQuant) <= QtdComp(nQtdItem))
					VtRead()
					// Valida se foi precionado Esc
					If VTLastKey() == 27
						If !Escape(@lCtrlInter)
							nLin -= 2
							Loop
						Else
							lRet := .F.
							lExit := .T.
						EndIf
					EndIf
					Exit
				EndDo
				If lRet .And. QtdComp(nQuant) > QtdComp(nQtdItem)
					WMSVTAviso(WMSV09527,WmsFmtMsg(STR0035,{{"[VAR01]",cValToChar(nQuant)},{"[VAR02]",cValToChar(nQtdItem)}}))   // Quantidade informada [VAR01] maior que os saldo [VAR02]!
					Loop
				EndIf
				Exit
			EndIf
		EndDo
		If lRet
			// O sistema trabalha sempre na 1a.UM
			oOrdServ:SetQuant(nQuant)
			If nItem == 1
				// Converter de U.M.I. p/ 1a.UM
				nQtdNorma:= DLQtdNorma(oOrdServ:oProdLote:GetProduto(),oOrdServ:oOrdEndOri:GetArmazem(),oOrdServ:oOrdEndOri:GetEstFis(),,.F.)
				oOrdServ:SetQuant(nQuant*nQtdNorma)
			ElseIf nItem == 2
				// Converter de 2a.UM p/ 1a.UM
				oOrdServ:SetQuant(ConvUm(oOrdServ:oProdLote:GetProduto(),0,nQuant,1))
			EndIf
		EndIf
	Else
		WMSVTAviso(WMSV09509,STR0025) // Este endereco esta vazio!
		lRet := .F.
	EndIf	
	RestArea(aAreaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---GetEndDes
---Adquire o endereço destino da transferência.
---felipe.m - 01/04/2015
---cArmazem, character, (Armazém destino, que sempre será o mesmo do origem)
---cEnderDes, character, (Endereço destino da transferencia)
---cProduto, character, (Produto para validação do endereço destino)
---nQuant, numérico, (Quantidade para validação do endereço destino)
----------------------------------------------------------------------------------*/
Static Function GetEndDes()
Local lAbandona := .F.
Local lConfirm  := .F.
Local cArmDes   := PadR("",TamSx3("D14_LOCAL")[1])
Local cEnderDes := PadR("",TamSx3("D14_ENDER")[1])
Local cEnderAux := PadR("",TamSx3("D14_ENDER")[1])

	// Inicializa armazem destino
	cArmDes   := oOrdServ:oOrdEndOri:GetArmazem()
	Do While !lAbandona	
		WMSVTCabec(STR0001,.F.,.F.,.T.) // Transferência"
		@ 01,00 VTSay PadR(STR0018,VTMaxCol()) // Armazem" 
		@ 02,00 VTSay PadR(cArmDes,VTMaxCol())
		@ 02,00 VTGet cArmDes Pict "@!" Valid VldArmDes(cArmDes) F3 'NNR'
		@ 03,00 VTSay PadR(STR0009,VTMaxCol()) // Endereco Destino"
		@ 04,00 VTGet cEnderDes	Pict "@!" Valid VldEndDes(@cEnderDes,cArmDes,@lConfirm)
		VTRead()		
		// Valida se foi precionado Esc
		If VTLastKey() == 27
			If !Escape(@lAbandona)
				Loop
			EndIf
		EndIf		
		If !lAbandona .And. lConfirm
			@ 05,00 VTSay PadR(STR0037, VTMaxCol())  // Confirme! 
			@ 06,00 VTGet cEnderAux Pict "@!" Valid !Empty(cEnderAux) .And. VldConfirm(cEnderDes,cEnderAux,cArmDes)
			VTRead()
			// Valida se foi precionado Esc
			If VTLastKey() == 27
				If !Escape(@lAbandona)
					Loop
				EndIf
			EndIf			
		EndIf

		// Realiza a transferência conforme os dados informados
		IF !lAbandona
			lAbandona := !Transfere()
		EndIf
		Exit
	EndDo
Return lAbandona
/*--------------------------------------------------------------------------------
---Escape
---Pergunta ao usuário se deseja encerrar a transferência
---felipe.m - 01/04/2015
---lAbandona, ${boolean}, (Parâmetro por referência para encerrar a transferência)
---------------------------------------------------------------------------------*/
Static Function Escape(lAbandona)
	Local nAviso := WMSVTAviso(STR0001,STR0015,{STR0016,STR0017}) // Tranferência","Deseja encerrar a transferencia?",{"Sim","Não"}

	If nAviso == 1
		lAbandona := .T.
	ElseIf nAviso == 2
		lAbandona := .F.
	EndIf
Return lAbandona
/*--------------------------------------------------------------------------------
---Transfere
---Realiza a transferência com base nos dados informados.
---felipe.m - 02/04/2015
---------------------------------------------------------------------------------*/
Static Function Transfere()
Local lRet       := .T.
Local oRegraConv := WMSBCCRegraConvocacao():New()
Local oOrdSerExe := WMSDTCOrdemServicoExecute():New()
Local nI         := 0
	VTMsg(STR0031) // Processando...
	Begin Transaction
		// Atribui quantidade
		oOrdServ:SetOrigem("DCF")
		oOrdServ:SetDocto("")
		oTransf:oMovServic:SetServico(oOrdServ:oServico:GetServico())
		If oOrdServ:CreateDCF()
			oOrdSerExe:SetIdDCF(oOrdServ:cIdDCF)
			If oOrdSerExe:LoadData()
				oOrdSerExe:SetArrLib(oRegraConv:GetArrLib())
				If !oOrdSerExe:ExecuteDCF()
					WMSVTAviso(WMSV09511,oOrdSerExe:GetErro())
					lRet := .F.
				Else
					If !Empty(oRegraConv:GetArrLib())
						oRegraConv:LawExecute()
						// Quando automatico
						For nI := 1 To Len(oRegraConv:GetArrLib())
							oTransf:GoToD12(oRegraConv:GetArrLib()[nI,2])
							// Quando automatico
							oTransf:nQtdLida   := oTransf:nQtdMovto
							oTransf:dDtGeracao := oOrdServ:GetData()
							oTransf:cHrGeracao := oOrdServ:GetHora()
							oTransf:dDtInicio  := oOrdServ:GetData()
							oTransf:cHrInicio  := oOrdServ:GetHora()
							// Atualiza o D12 para finalizado
							oTransf:SetStatus("1")
							oTransf:SetDataFim(dDataBase)
							oTransf:SetHoraFim(Time())
							oTransf:SetRecHum(__cUserID)
							If oTransf:GetAtuEst()== "1"
								If !(lRet := oTransf:RecEnter())
									Exit
								EndIf
							EndIf
							oTransf:UpdateD12()
						Next														
					EndIf
				EndIf
			EndIf
		EndIf
		If !lRet
			Disarmtransaction()
		EndIf
	End Transaction
Return lRet
/*--------------------------------------------------------------------------------
---VldArmOri
---Validação do armazém origem informado.
---Alexsander.Correa - 01/04/2015
---cArmazem, character, (Armazém informado)
---------------------------------------------------------------------------------*/
Static Function VldArmOri(cArmazem)
Local lRet := .T.
	If Empty(cArmazem)
		Return .F.
	EndIf
	If Empty(Posicione("NNR",1,xFilial("NNR")+cArmazem,"NNR_CODIGO"))
		WMSVTAviso(WMSV09505,STR0010) // Armazem invalido!
		VTKeyBoard(chr(20))
		lRet := .F.
	EndIf
	If lRet
		// Atribui armazem endereço origem
		oOrdServ:oOrdEndOri:SetArmazem(cArmazem)
	EndIf	
Return lRet
/*--------------------------------------------------------------------------------
---VldEndOri
---Validação do endereço origem informado.
---Alexsander.Correa - 01/04/2015
---cEndereco, character, (Endereço informado)
---------------------------------------------------------------------------------*/
Static Function VldEndOri(cEndereco)
Local lRet := .T.	
	If Empty(cEndereco)
		Return .F.
	EndIf
	oOrdServ:oOrdEndOri:SetEnder(cEndereco)
	If !oOrdServ:oOrdEndOri:LoadData()	
		WMSVTAviso(WMSV09503,STR0013) // Endereço invalido!
		VTKeyBoard(chr(20))
		lRet := .F.
	Else
		If oOrdServ:oOrdEndOri:GetStatus() == "3"
			WMSVTAviso(WMSV09523,WmsFmtMsg(STR0032,{{"[VAR01]",oOrdServ:oOrdEndOri:GetEnder()}})) // Endereco origem [VAR01] esta bloqueado! (BE_STATUS)
			VTKeyBoard(chr(20))
			lRet := .F.
		ElseIf oOrdServ:oOrdEndOri:GetStatus() == "5"
			WMSVTAviso(WMSV09524,WmsFmtMsg(STR0033,{{"[VAR01]",oOrdServ:oOrdEndOri:GetEnder()}})) // Endereco origem [VAR01] esta com bloqueio de saida! (BE_STATUS)
			VTKeyBoard(chr(20))
			lRet := .F.
		ElseIf oOrdServ:oOrdEndOri:GetStatus() == "6"
			WMSVTAviso(WMSV09525,WmsFmtMsg(STR0034,{{"[VAR01]",oOrdServ:oOrdEndOri:GetEnder()}})) // Endereco origem [VAR01] esta com bloqueio de inventario! (BE_STATUS)
			VTKeyBoard(chr(20))
			lRet := .F.
		EndIf
	EndIf
Return lRet
/*--------------------------------------------------------------------------------
---ValidLote
---Validação do lote do produto informado.
---Alexsander.Correa - 01/04/2015
---cLoteCtl, character, (Lote informado)
---------------------------------------------------------------------------------*/
Static Function ValidLote(cLoteCtl)
Local lRet := .T.
	If Empty(cLoteCtl)
		Return .F.
	EndIf
	If oOrdServ:oProdLote:GetLoteCtl() != cLoteCtl
		WMSVTAviso(WMSV09514,STR0026) // Lote inválido!
		VTKeyBoard(chr(20))
		lRet := .F.		
	EndIf
Return lRet
/*--------------------------------------------------------------------------------
---ValSubLote
---Validação do sub-lote do lote do produto informado.
---Alexsander.Correa - 01/04/2015
---cNumLote, character, (Sub-lote informado)
---------------------------------------------------------------------------------*/
Static Function ValSubLote(cNumLote)
Local lRet := .T.
	If Empty(cNumLote)
		Return .F.
	EndIf
	If oOrdServ:oProdLote:GetNumLote() != cNumLote
		WMSVTAviso(WMSV09515,STR0027) // SubLote inválido
		VTKeyBoard(chr(20))
		lRet := .F.		
	EndIf
Return lRet
/*--------------------------------------------------------------------------------
---VldArmDes
---Validação do armazém destino informado.
---Alexsander.Correa - 01/04/2015
---cArmazem, character, (Armazém informado)
---------------------------------------------------------------------------------*/
Static Function VldArmDes(cArmazem)
Local lRet := .T.
	If Empty(cArmazem)
		Return .F.
	EndIf
	If Empty(Posicione("NNR",1,xFilial("NNR")+cArmazem,"NNR_CODIGO"))
		WMSVTAviso(WMSV09517,STR0010) // Armazem invalido!
		lRet := .F.
	EndIf
	If !lRet
		VTKeyBoard(chr(20))
		@ 04,00 VTSay PadR("",VTMaxCol())			
	EndIf	
	oOrdServ:oOrdEndDes:SetArmazem(cArmazem)
Return lRet
/*--------------------------------------------------------------------------------
---VldEndDes
---Validação do endereço destino informado.
---Alexsander.Correa - 01/04/2015
---cEndereco, character, (Endereço informado)
---------------------------------------------------------------------------------*/
Static Function VldEndDes(cEnderDes,cArmDes,lConfirm)
Local lRet := .T.

	If VTLastKey() == 13 .And. Empty(cEnderDes)
		ListEnder(cArmDes,@cEnderDes)
		lConfirm := .T. //Quando o WMS sugere o endereço, é necessário que o usuário confirme o endereço escolhido
	Else 
		lConfirm := .F. //Quando usuário informa manualmente o endereço é desnecessário perdir confirmação do endereço escolhido
	EndIf
	If lRet
		// Dados Endereço Origem
		oOrdServ:oOrdEndDes:SetArmazem(cArmDes)
		oOrdServ:oOrdEndDes:SetEnder(cEnderDes)
		// Produto
		oTransf:oMovPrdLot:SetArmazem(oOrdServ:oProdLote:GetArmazem())
		oTransf:oMovPrdLot:SetPrdOri(oOrdServ:oProdLote:GetPrdOri())
		oTransf:oMovPrdLot:SetProduto(oOrdServ:oProdLote:GetProduto())
		oTransf:oMovPrdLot:SetLoteCtl(oOrdServ:oProdLote:GetLoteCtl())
		oTransf:oMovPrdLot:SetNumLote(oOrdServ:oProdLote:GetNumLote())
		oTransf:oMovPrdLot:SetNumSer(oOrdServ:oProdLote:GetNumSer())
		oTransf:oMovPrdLot:LoadData()	
		// Atribui endereço destino
		oTransf:oMovEndDes:SetArmazem(oOrdServ:oOrdEndDes:GetArmazem())
		oTransf:oMovEndDes:SetEnder(oOrdServ:oOrdEndDes:GetEnder())
		oTransf:SetQuant(oOrdServ:GetQuant())
		If !oTransf:ChkEndDes()
			WMSVTAviso(WMSV09513,oTransf:GetErro())
			lRet := .F.
		EndIf
		If lRet .And. oOrdServ:oOrdEndOri:GetArmazem() == oOrdServ:oOrdEndDes:GetArmazem();
		.And. oOrdServ:oOrdEndOri:GetEnder() == oOrdServ:oOrdEndDes:GetEnder()
			WMSVTAviso(WMSV09522,WmsFmtMsg(STR0030,{{"[VAR01]",oOrdServ:oOrdEndDes:GetEnder()}})) // Endereço destino [VAR01] não pode ser igual ao endereço origem!
			lRet := .F.
		EndIf
		If lRet .And. oOrdServ:oOrdEndOri:GetArmazem() !=  oOrdServ:oOrdEndDes:GetArmazem();
		.And. oOrdServ:oProdLote:GetProduto() != oOrdServ:oProdLote:GetPrdOri()
		 	WMSVTAviso(WMSV09530,WmsFmtMsg(STR0046,{{"[VAR01]",oOrdServ:oProdLote:GetProduto()},{"[VAR02]",oOrdServ:oProdLote:GetPrdOri()}})) //Transferência entre armazéns de produto [VAR01] e componente [VAR02] não permitida!
		 	lRet := .F.
		EndIf
		// Limpa o campo se houve erro
		If !lRet
			cEnderDes := PadR("",TamSx3("D14_ENDER")[1])
		EndIf
	EndIf
	@ 04,00 VTSay PadR(cEnderDes,VTMaxCol())	
	VTKeyBoard(chr(20))	
Return lRet
/*--------------------------------------------------------------------------------
---ListEnder
---Lista endereços vazios e parcialmente cheios
---cArmDes : Armazém destino
---Amanda.Vieira - 10/05/2016
---------------------------------------------------------------------------------*/
Static Function ListEnder(cArmDes,cEnderDes)
Local aCab       := {STR0038,STR0039} 
Local aSize      := {Len(aCab[1]), Len(aCab[2])}
Local aTelaAnt   := VTSave(00, 00, VTMaxRow(), VTMaxCol())
Local aEnderecos := {}
Local nItem	   := 1
Local nSaldoCap  := 0
Local nAviso     := 1
Local cQuery     := ""
Local cAliasQry  := ""
Local cEndereco  := ""
Local aNorma     := {}
	
	cEnderDes := PadR("",TamSx3("D14_ENDER")[1])
	oOrdServ:oOrdEndDes:SetEnder(cEnderDes)
	nAviso := WMSVTAviso(STR0036,STR0040,{"Automatico",STR0041,STR0042}) // Endereços // Selecione a opção desejada:  // Vazios // Parcialmente Cheios
	If VTLastKey() == 27
		VTRestore(00, 00, VTMaxRow()  , VTMaxCol(), aTelaAnt)
		@ 04,00 VTSay PadR(cEnderDes,VTMaxCol())
		Return	
	EndIf 	
	VTMsg(STR0045) // Processando...

	If nAviso == 1
		If FindEndDes() .And. !Empty(oTransf:oMovEndDes:GetEnder())
			cEnderDes := oTransf:oMovEndDes:GetEnder()
		EndIf
		VTRestore(00, 00, VTMaxRow()  , VTMaxCol(), aTelaAnt)
		@ 04,00 VTSay PadR(cEnderDes,VTMaxCol())
		Return
	ElseIf nAviso == 2
		//Busca endereços vazios
		cQuery := " SELECT SBE.BE_LOCAL,SBE.BE_ESTFIS,SBE.BE_LOCALIZ"
		cQuery +=   " FROM "+RetSqlName('SBE')+" SBE"
		cQuery +=  " WHERE SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
		cQuery +=    " AND SBE.BE_LOCAL  = '"+cArmDes+"'"
		cQuery +=    " AND SBE.BE_ESTFIS IN (SELECT DC3.DC3_TPESTR" 
		cQuery +=                            " FROM "+RetSqlName('DC3')+" DC3"
		cQuery +=                           " WHERE DC3.DC3_FILIAL = '"+xFilial('DC3')+"'"
		cQuery +=                             " AND SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
		cQuery +=                             " AND DC3.DC3_LOCAL  = SBE.BE_LOCAL"
		cQuery +=                             " AND DC3.DC3_CODPRO = '"+oOrdServ:oProdLote:GetProduto()+"'"
		cQuery +=                             " AND DC3.DC3_EMBDES = '1'"
		cQuery +=                             " AND DC3.D_E_L_E_T_ = ' ' )"
		cQuery +=    " AND SBE.BE_STATUS NOT IN ('3','4','6')"
		cQuery +=    " AND SBE.BE_CODZON = '"+oOrdServ:oProdLote:GetCodZona()+"'"
		cQuery +=    " AND NOT EXISTS (SELECT 1"
		cQuery +=                      " FROM "+RetSqlName('D14')+" D14"
		cQuery +=                     " WHERE D14.D14_FILIAL = '"+xFilial('D14')+"'"
		cQuery +=                       " AND SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
		cQuery +=                       " AND D14.D14_LOCAL  = BE_LOCAL"
		cQuery +=                       " AND D14.D14_ESTFIS = BE_ESTFIS"
		cQuery +=                       " AND D14.D14_ENDER  = BE_LOCALIZ"
		cQuery +=                       " AND D14.D_E_L_E_T_ = ' ')"
		cQuery +=    " AND SBE.D_E_L_E_T_ = ' '
		cQuery +=  " UNION ALL"
		cQuery += " SELECT SBE.BE_LOCAL,SBE.BE_ESTFIS,SBE.BE_LOCALIZ"
		cQuery +=   " FROM "+RetSqlName('SBE')+" SBE"
		cQuery +=  " INNER JOIN "+RetSqlName("DCH")+" DCH"
		cQuery +=     " ON DCH_FILIAL = '"+xFilial("DCH")+"'"
		cQuery +=    " AND SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
		cQuery +=    " AND DCH_CODPRO = '"+oOrdServ:oProdLote:GetProduto()+"'"
		cQuery +=    " AND DCH.DCH_CODZON = SBE.BE_CODZON"
		cQuery +=    " AND DCH_CODZON <> '"+oOrdServ:oProdLote:GetCodZona()+"'"
		cQuery +=    " AND DCH.D_E_L_E_T_ = ' '"		
		cQuery +=  " WHERE SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
		cQuery +=    " AND SBE.BE_LOCAL  = '"+cArmDes+"'"
		cQuery +=    " AND SBE.BE_ESTFIS IN (SELECT DC3.DC3_TPESTR" 
		cQuery +=                            " FROM "+RetSqlName('DC3')+" DC3"
		cQuery +=                           " WHERE DC3.DC3_FILIAL = '"+xFilial('DC3')+"'"
		cQuery +=                             " AND SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
		cQuery +=                             " AND DC3.DC3_LOCAL  = SBE.BE_LOCAL"
		cQuery +=                             " AND DC3.DC3_CODPRO = '"+oOrdServ:oProdLote:GetProduto()+"'"
		cQuery +=                             " AND DC3.DC3_EMBDES = '1'"
		cQuery +=                             " AND DC3.D_E_L_E_T_ = ' ' )"
		cQuery +=    " AND SBE.BE_STATUS NOT IN ('3','4','6')"
		cQuery +=    " AND SBE.BE_CODZON <> '"+oOrdServ:oProdLote:GetCodZona()+"'"		
		cQuery +=    " AND NOT EXISTS (SELECT 1"
		cQuery +=                      " FROM "+RetSqlName('D14')+" D14"
		cQuery +=                     " WHERE D14.D14_FILIAL = '"+xFilial('D14')+"'"
		cQuery +=                       " AND SBE.BE_FILIAL = '"+xFilial('SBE')+"'"
		cQuery +=                       " AND D14.D14_LOCAL  = BE_LOCAL"
		cQuery +=                       " AND D14.D14_ESTFIS = BE_ESTFIS"
		cQuery +=                       " AND D14.D14_ENDER  = BE_LOCALIZ"
		cQuery +=                       " AND D14.D_E_L_E_T_ = ' ')"
		cQuery +=                       " AND SBE.D_E_L_E_T_ = ' '
	ElseIf nAviso == 3
		//Busca endereços parcialmente cheios
		cQuery := " SELECT D14_ENDER BE_LOCALIZ, D14_QTDEST,D14_LOCAL BE_LOCAL,D14_ESTFIS BE_ESTFIS,D14_ENDER,D14_QTDEST,D14_QTDEPR"
		cQuery +=   " FROM "+RetSqlName("D14") 
		cQuery +=  " WHERE D14_FILIAL = '"+xFilial("D14")+"'"
		cQuery +=    " AND D14_LOCAL  = '"+cArmDes+"'"
		cQuery +=    " AND D14_PRODUT = '"+oOrdServ:oProdLote:GetProduto()+"'"
		cQuery +=    " AND (D14_QTDEST - (D14_QTDSPR + D14_QTDEMP + D14_QTDBLQ + D14_QTDPEM)) > 0"
		cQuery +=    " AND D_E_L_E_T_ = ' '"
	EndIf
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

	While (cAliasQry)->(!EoF())
		// Endereco
		cEndereco := (cAliasQry)->BE_LOCALIZ
		// Verifica norma por estrutura
		If (nPos := AScan(aNorma,{|x| x[1] == (cAliasQry)->BE_ESTFIS  })) == 0
			Aadd(aNorma,{(cAliasQry)->BE_ESTFIS,DLQtdNorma(oOrdServ:oProdLote:GetProduto(),(cAliasQry)->BE_LOCAL,(cAliasQry)->BE_ESTFIS,,.F.,cEndereco)})
			nSaldoCap := aNorma[Len(aNorma),2]
		Else
			nSaldoCap := aNorma[nPos,2]
		EndIf
		// Quando parcialmente  cheios desconta comprimetido					
		If nAviso == 3
			nSaldoCap := nSaldoCap - ((cAliasQry)->D14_QTDEST + (cAliasQry)->D14_QTDEPR)			
		EndIf		
		// Verifica se a norma é maior que a quantidade
		If nSaldoCap >= oOrdServ:GetQuant()
			aAdd(aEnderecos, {cEndereco, cValToChar(nSaldoCap)})
		EndIf	
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())

	If VTLastKey() != 27 
		If Len(aEnderecos) > 0  
			VTClear()
			WMSVTRodPe(, .F.)
			nItem := VTaBrowse(00, 00, Min(VTMaxRow()-1,Len(aEnderecos)+1), VTMaxCol(), aCab, aEnderecos, aSize)
			If nItem > 0
				cEnderDes := aEnderecos[nItem][1]
			EndIf
		Else
			WMSVTAviso(WMSV09528,WmsFmtMsg(STR0043,{{"[VAR01]",cValToChar(oOrdServ:GetQuant())}}))
			//Pergunta novamente os endereços que deverão ser listados
			ListEnder(cArmDes,@cEnderDes)
		EndIf
	EndIf	
	VTRestore(00, 00, VTMaxRow()  , VTMaxCol(), aTelaAnt)
	@ 04,00 VTSay PadR(cEnderDes,VTMaxCol())
Return 

Static Function FindEndDes()
Local lRet     := .T.
Local aLogEnd  := {}
	VTMsg(STR0045) // Processando...
	// Transferir
	oEndereca := WMSBCCEnderecamento():New()
	oEndereca:oMovServic:SetServico(oOrdServ:oServico:GetServico())
	oEndereca:oMovServic:SetOrdem(oOrdServ:oServico:GetOrdem())
	oEndereca:oMovServic:LoadData()

	oEndereca:oMovPrdLot:SetArmazem(oOrdServ:oProdLote:GetArmazem())
	oEndereca:oMovPrdLot:SetPrdOri(oOrdServ:oProdLote:GetPrdOri())
	oEndereca:oMovPrdLot:SetProduto(oOrdServ:oProdLote:GetProduto())
	oEndereca:oMovPrdLot:SetLoteCtl(oOrdServ:oProdLote:GetLoteCtl())
	oEndereca:oMovPrdLot:SetNumLote(oOrdServ:oProdLote:GetNumLote())
	oEndereca:oMovPrdLot:SetNumSer(oOrdServ:oProdLote:GetNumSer())
	oEndereca:oMovPrdLot:LoadData()
	//
	oEndereca:oMovEndOri:SetArmazem(oOrdServ:oOrdEndOri:GetArmazem())
	oEndereca:oMovEndOri:SetEnder(oOrdServ:oOrdEndOri:GetEnder())
	oEndereca:oMovEndOri:LoadData()
	oEndereca:oMovEndOri:ExceptEnd()
	//--Carrega dados endereço destino
	oEndereca:oMovEndDes:SetArmazem(oOrdServ:oOrdEndDes:GetArmazem())
	oEndereca:oMovEndDes:SetEnder(oOrdServ:oOrdEndDes:GetEnder())
	oEndereca:oMovEndDes:LoadData()
	//	
	oEndereca:SetQuant(oOrdServ:GetQuant())
	oEndereca:SetLogEnd(aLogEnd)
	oEndereca:lTrfCol := .T.
	If !oEndereca:ExecFuncao()
		oTransf:oMovEndDes:SetEnder("")
		WMSVTAviso(WMSV09512,oEndereca:GetErro())
		lRet := .F.
	Else
		oTransf:oMovEndDes:SetEnder(oEndereca:oMovEndDes:GetEnder())
	EndIf
Return lRet

Static Function VldConfirm(cEnderDes,cEnderAux,cArmDes)
	//Verifica se houve troca de endereço
	If cEnderDes != cEnderAux  
		nAviso := WMSVTAviso(STR0001,STR0044,{STR0016,STR0017}) // Tranferencia","Deseja trocar o endereço destino?",{"Sim","Não"}.
		If nAviso = 1 .And. VldEndDes(cEnderAux,cArmDes) 
			@ 04,00 VTSay PadR(cEnderAux,VTMaxCol())
			Return .T. 
		Else 
			Return .F.
		EndIf
	EndIf
Return .T.
