#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FIVEWIN.CH'
#INCLUDE 'WMSV030.CH'
#INCLUDE 'APVT100.CH'

#DEFINE WMSV03001 "WMSV03001"
#DEFINE WMSV03002 "WMSV03002"
#DEFINE WMSV03003 "WMSV03003"
#DEFINE WMSV03004 "WMSV03004"
#DEFINE WMSV03005 "WMSV03005"
#DEFINE WMSV03006 "WMSV03006"
#DEFINE WMSV03007 "WMSV03007"
#DEFINE WMSV03008 "WMSV03008"
#DEFINE WMSV03009 "WMSV03009"
#DEFINE WMSV03010 "WMSV03010"
#DEFINE WMSV03011 "WMSV03011"
#DEFINE WMSV03012 "WMSV03012"
#DEFINE WMSV03013 "WMSV03013"
#DEFINE WMSV03014 "WMSV03014"
#DEFINE WMSV03015 "WMSV03015"
#DEFINE WMSV03016 "WMSV03016"
#DEFINE WMSV03017 "WMSV03017"
#DEFINE WMSV03018 "WMSV03018"
#DEFINE WMSV03019 "WMSV03019"
#DEFINE WMSV03020 "WMSV03020"
#DEFINE WMSV03021 "WMSV03021"
#DEFINE WMSV03022 "WMSV03022"
#DEFINE WMSV03023 "WMSV03023"
#DEFINE WMSV03024 "WMSV03024"
#DEFINE WMSV03025 "WMSV03025"
#DEFINE WMSV03026 "WMSV03026"
#DEFINE WMSV03027 "WMSV03027"
#DEFINE WMSV03028 "WMSV03028"
#DEFINE WMSV03029 "WMSV03029"
#DEFINE WMSV03030 "WMSV03030"
#DEFINE WMSV03031 "WMSV03031"
#DEFINE WMSV03032 "WMSV03032"
#DEFINE WMSV03033 "WMSV03033"
#DEFINE WMSV03034 "WMSV03034"
#DEFINE WMSV03035 "WMSV03035"
//-------------------------------------------------------------
/*/{Protheus.doc} WMSV030
Apanhe / Abastecimento de mercadorias
@author Fernando Joly Siquini
@since 18/09/2001
@version 1.0
/*/
//-------------------------------------------------------------
Static lDV030EN1  := ExistBlock("DV030EN1") // Utilizado para confirmar o endereço de origem
Static lDV030CO1  := ExistBlock("DV030CO1") // Executado após informado o endereço origem, válido ou não
Static lDV030CON  := ExistBlock("DV030CON") // Executado após a confirmação do endereço origem válido
Static lDV030CO3  := ExistBlock("DV030CO3") // Executado antes do inicio da atividade, permite validação
Static lDV030DOC  := ExistBlock("DV030DOC") // Executado antes da solicitação do endereço da atividade
Static lDV030ENO  := ExistBlock("DV030ENO") // Executado para definir o endereço origem
Static lDV030END  := ExistBlock("DV030END") // Executado para definir o endereço destino
Static lDV030DES  := ExistBlock("DV030DES") // Executado para substituir a tela padrão de endereço destino
Static lDV030SDB  := ExistBlock("DV030SDB") // Executado após a alteração da situação na tabela D12
Static lDV030CO6  := ExistBlock("DV030CO6") // Executado após a informação da quantidade, antes da validação
Static lDV030CO4  := ExistBlock("DV030CO4")
Static lDV030SEP  := ExistBlock("DV030SEP")
Static lDV030LOT  := ExistBlock("DV030LOT") // Utilizado para tratar o número do lote na validação do mesmo
Static lDV030EST  := ExistBlock("DV030EST") // Executado para indicar se deve ou não movimentar estoque
Static lDVATUEST  := ExistBlock("WMSV030EST") // Executado para indicar se deve ou não movimentar estoque - Não utilizar mais
Static lDLGV040   := ExistBlock("DLGV040")
Static lDLVENDER  := ExistBlock("DLVENDER")
Static lDLVESTC9  := ExistBlock("DLVESTC9")
Static lDLV001ST  := ExistBlock("DLV001ST")
Static lWMSXDMOV  := ExistBlock("WMSXDMOV")
Static lWMSALOT   := ExistBlock("WMSALOT")

Function WMSV030()
Local aAreaAnt  := GetArea()
Local aSavKey   := VTKeys() // Salva todas as teclas de atalho anteriores
Local lRet      := .T.
Local cArmazem  := ""
Local cEndereco := ""
Local cConfirma := ""
// Apresenta a descrição detalhada do endereço nas telas de coletor RF
Local lWmsApan  := SuperGetMV('MV_WMSAPAN',.F.,.T.)
Local lRetPE    := .T.
Local aRetPE    := {.F.}
Local cRetPE    := ""
Local nQtdTot   := 0
Local lNorma    := .T.
Local lPrimAtiv := ""
Local lUltiAtiv := ""
Local lMultAtiv := .F. // Multiplas atividades solicitando se deseja realizar outra atividade
Local lMultApan := .F. // Multiplas atividades automatica desde que menor que a norma
Local lAtPerMul := .T. // Indica se a atividade permite multiplos movimentos
Local cMsg      := ""

Private lCtrlFOk  := .F.
Private oEstEnder := WMSDTCEstoqueEndereco():New()

	WMSAltSts(.F.)
	If WmsEndDEs()
		// Deve descarregar as atividades pendentes
		lRet := DesMulAtiv(@cArmazem,@cEndereco)
		// Restaura as teclas de atalho anteriores
		VTKeys(aSavKey)
		RestArea(aAreaAnt)
		Return lRet
	EndIf

	lPrimAtiv := oMovimento:IsPriAtiv()
	lUltiAtiv := oMovimento:IsUltAtiv()
	// Define regras para solicitar o dispositivo de movimentacao

	// Atribui a Funcao de INFORMACAO DA CARGA a Combinacao de Teclas <CTRL> + <G>
	VTSetKey(7,{|| WMSInfo()},STR0023) // Ctrl+G // Info.Carga"

	// Verifica se a atividade nesta ordem permite multiplos movimentos
	lAtPerMul := oMovimento:oMovTarefa:ChkPerMult()
	// Visualizar a unitizacao da carga
	If lDlgV040
		ExecBlock('DLGV040',.F.,.F.,{oMovimento:oOrdServ:GetCarga()})
	EndIf

	DbSelectArea('D12')
	D12->(DbSetOrder(5)) // D12_FILIAL+D12_DOC+D12_SERIE+D12_CLIFOR+D12_LOJA+DB_SERIVC+D12_TAREFA

	If lDV030CO3
		lRetPE:= ExecBlock('DV030CO3', .F., .F., {oMovimento:oMovPrdLot:GetProduto()})
		lRet  := If(ValType(lRetPE)=="L",lRetPE,lRet)
	EndIf

	If lRet
		If lDV030DOC
			ExecBlock('DV030DOC', .F., .F., {oMovimento:oMovServic:GetFuncao()})
		EndIf
		If oMovimento:oMovServic:ChkSepara()
			// Analise o armazem origem para determinar se a norma foi atingida quan possui multiplos apanhes
			cArmazem  := oMovimento:oMovEndOri:GetArmazem()
			// Verifica a quantidade do movimento para verificar se não é maior ou igual a uma norma
			If oMovimento:oMovServic:GetMltAti() == "1" // Quando possui multiplas atividades automatica até a norma
				lNorma := (oMovimento:GetQtdMov() >= DLQtdNorma(oMovimento:oMovPrdLot:GetProduto(),cArmazem,oMovimento:oMovEndOri:GetEstFis(),,.F.))
			EndIf
		EndIf
		If (oMovimento:GetQtdMov() - oMovimento:GetQtdLid()) > 0
			// Direciona RH para o Endereco Origem
			// Quando não é a primeira atividade analisa qual solicitação de endereço
			// 0=Origem/Destino
			// 1=Origem/Origem
			// 2=Destino/Destino
			If !lPrimAtiv .And. oMovimento:oMovTarefa:GetSolEnd() == "2"
				cArmazem  := oMovimento:oMovEndDes:GetArmazem()
				cEndereco := oMovimento:oMovEndDes:GetEnder()
			Else
				cArmazem  := oMovimento:oMovEndOri:GetArmazem()
				cEndereco := oMovimento:oMovEndOri:GetEnder()
			EndIf
			If lDV030ENO
				cRetPE    := ExecBlock("DV030ENO", .F., .F.)
				cEndereco := Iif(ValType(cRetPE)=="C",cRetPE,cEndereco)
			EndIf
			// Verifica se o movimento anterior é do mesmo endereço origem e não solicita novamente
			If (Alltrim(cAntEndOri) != AllTrim(oMovimento:oMovEndOri:GetEnder()))
				// Solicita endereco origem se parametrizado.
				If lWmsApan
					Do While lRet .And. WmsOpcESC() == 0 .And. !WmsEndDes()
						WMSEnder(00, 00, cEndereco, cArmazem,,,STR0003) // Va para o Endereco
						If (VTLastKey()==27)
							WmsCtrlESC()
							Loop
						EndIf
						Exit
					EndDo
				EndIf

				// Confirma Endereco
				Do While lRet .And. WmsOpcESC() == 0 .And. !WmsEndDes()
					cConfirma := Space(Len(cEndereco))
					// Direciona RH para o Endereco Origem
					If lDV030EN1
						cRetPE    := ExecBlock("DV030EN1", .F., .F.,{cEndereco})
						cConfirma := Iif(ValType(cRetPE)=="C",cRetPE,cConfirma)
					EndIf
					WMSVTCabec(STR0003,.F.,.F.,.T.)   // Va para o Endereco
					@ 02, 00 VTSay PadR(STR0007, VTMaxCol()) // Endereco
					@ 03, 00 VTSay PadR(cEndereco, VTMaxCol())
					@ 05, 00 VTSay PadR(STR0008, VTMaxCol()) // Confirme !
					@ 06, 00 VTGet cConfirma Pict '@!' Valid ValEndUnit(@cConfirma, cEndereco)
					VTRead
					If (VTLastKey()==27)
						WmsCtrlESC()
						Loop
					EndIf

					// Execblock no WHILE da confirmacao do endereco
					If lDV030CO1
						lRetPE:= ExecBlock('DV030CO1', .F., .F., {oMovimento:oMovPrdLot:GetProduto(), cEndereco, lRet})
						lRet  := Iif(ValType(lRetPE)=="L",lRetPE,lRet)
					EndIf
					cAntEndOri := oMovimento:oMovEndOri:GetEnder()
					Exit
				EndDo
			EndIf
			// Se não pulou ou bloqueou a atividade, nem escolheu descarregar, processa a atividade
			If lRet .And. WmsOpcESC() == 0 .And. !WmsEndDes()
				// Execblock apos a confirmacao do endereco
				If lRet .And. lDV030CON
					aRetPE := ExecBlock('DV030CON')
					If ValType(aRetPE) != 'A'
						aRetPE := {.F.}
					EndIf
				EndIf

				If lRet
					// Carrega quantidade sempre na primeira unidade
					// Retorna unidade de medida e quantidade saldo convertida
					nQtdTot := oMovimento:GetQtdMov() - oMovimento:GetQtdLid()
					// Solicita quantidade lida.
					lRet := RequestUM(nQtdTot,lPrimAtiv,lUltiAtiv,.T.,.F.)
				EndIf
			EndIf

		Else
			cMsg := WmsFmtMsg(STR0041,{{"[VAR01]",AllTrim(oMovimento:oMovPrdLot:GetProduto())}})+" "
			If !Empty(oMovimento:oMovPrdLot:GetLoteCtl())
				cMsg += WmsFmtMsg(STR0057,{{"[VAR01]",AllTrim(oMovimento:oMovPrdLot:GetLoteCtl())}})+" "
			EndIf
			cMsg += WmsFmtMsg(STR0058,{{"[VAR01]",Str(oMovimento:GetQtdMov())}})

			WMSVTAviso(WMSV03018,cMsg) // Produto [VAR01] // Lote [VAR01] // == qtd [VAR01] já coletado. Faltando apenas finalizar atividade.
		EndIf

		If lRet
			// Se quer bloquear a atividade atual ou todas as outras
			If WmsOpcESC() == 1 .Or. WmsOpcESC() == 2
				oMovimento:SetStatus("2")
				oMovimento:SetPrAuto("1") // Permite reinicio automático
				oMovimento:SetDataFim(dDataBase)
				oMovimento:SetHoraFim(Time())
				oMovimento:UpdateD12()
				// Ponto de entrada para manipular o status da D12
				If lDV030SDB
					ExecBlock("DV030SDB",.F.,.F.,{lCtrlFOk})
				EndIf
			// Se quer pular apenas esta atividade ou descarregar as outras
			ElseIf WmsOpcESC() == 3 .Or. WmsEndDes()
				If WmsOpcESC() == 3
					WMSAltPri() // Altera a prioridade da atividade atual
				EndIf
				oMovimento:SetStatus("4")
				oMovimento:UpdateD12()
				// Ponto de entrada para manipular o status da D12
				If lDV030SDB
					ExecBlock("DV030SDB",.F.,.F.,{lCtrlFOk})
				EndIf
			EndIf
			// Se não pulou ou bloqueou a atividade, nem escolheu descarregar, coloca a mesma na pilha
			// Caso tenha pressionado CTRL-R e cancelado a quantidade toda não leva para o destino
			If WmsOpcESC() == 0 .And. !WmsEndDes() .And. QtdComp(oMovimento:GetQtdMov()) > 0
				// Endereco de destino
				If lPrimAtiv .And. !lUltiAtiv .And. oMovimento:oMovTarefa:GetSolEnd() == "1"
					cArmazem  := oMovimento:oMovEndOri:GetArmazem()
					cEndereco := oMovimento:oMovEndOri:GetEnder()
				Else
					cArmazem  := oMovimento:oMovEndDes:GetArmazem()
					cEndereco := oMovimento:oMovEndDes:GetEnder()
				EndIf
				If lDV030END
					cRetPE    := ExecBlock('DV030END', .F., .F.)
					cEndereco := Iif(ValType(cRetPE)=="C",cRetPE,cEndereco)
				EndIf

				// Grava array com os dados para enderecamento no final
				AAdd(oMovimento:GetArrCol(),;
					 {oMovimento:GetRecno(),;
					  DtoS(dDataBase)+Time(),;
					  oMovimento:oMovEndOri:GetArmazem(),;
					  oMovimento:oMovEndOri:GetEnder(),;
					  cEndereco,;
					  oMovimento:oMovPrdLot:GetProduto(),;
					  oMovimento:oMovPrdLot:GetLoteCtl(),;
					  oMovimento:oMovPrdLot:GetNumLote(),;
					  oMovimento:GetQtdMov(),;
					  oMovimento:oOrdServ:GetCarga(),;
					  oMovimento:oOrdServ:GetDocto(),;
					  oMovimento:oOrdServ:GetCliFor(),;
					  oMovimento:oOrdServ:GetLoja(),;
					  lPrimAtiv,;
					  lUltiAtiv})
			EndIf
		EndIf
	EndIf

	// Se deu erro, bloqueia a atividade atual
	If !lRet
		oMovimento:SetStatus("2")
		oMovimento:SetPrAuto("1") // Permite reinicio automático
		oMovimento:SetDataFim(dDataBase)
		oMovimento:SetHoraFim(Time())
		oMovimento:UpdateD12()
		// Ponto de entrada para manipular o status da D12
		If lDV030SDB
			ExecBlock("DV030SDB",.F.,.F.,{lCtrlFOk})
		EndIf
	EndIf
	lRet := .T.

	// Se não escolheu levar para o destino, deve verificar se existem outras atividades
	If (WmsOpcESC() == 0 .Or. WmsOpcESC() == 2 .Or. WmsOpcESC() == 3) .And. !WmsEndDes()
		// Verifica se tem mais registro com o mesmo tarefa
		// Quando o serviço realiza multiplas atividades, se é automatica até a norma (lMultApan)
		// ou se pergunta se deseja realizar mais atividades simultaneamente (lMultAtiv)
		If oMovimento:oMovServic:GetMltAti() == "2" .And. lAtPerMul
			If WMSMultAti(oMovimento:GetRecno()) // D12->(Recno()))
				lMultAtiv := .T.
			EndIf
		Else
			// Se o que está separando não é uma norma deve verificar se existe um outro registro
			// no D12 que atenda a quantidade e possa ser separado colocando o mesmo na lista
			If !lNorma .And. oMovimento:oMovServic:GetMltAti() == "1" .And. lAtPerMul
				If WMSMultApn(oMovimento:GetRecno()) // D12->(Recno()))
					lMultApan := .T.
				EndIf
				// Independente se é multiplo apanhe ou não, deve colocar o endereço no Array
				If AScan(oMovimento:GetArrConf(),{|x|x[1]+x[2]==cArmazem+cEndereco})==0 .And.  WmsOpcESC() == 0
					AAdd(oMovimento:GetArrConf(),{cArmazem,cEndereco})
				EndIf
			EndIf
		EndIf
	EndIf
	// Limpa as opções do ESC quando tratar apenas da atividade atual
	If WmsOpcESC() == 2 .Or. WmsOpcESC() == 3
		WmsOpcESC(0)
	EndIf
	// Se está ativado o multi-tarefa e não vai selecionar uma próxima tarefa OU
	// Se está ativado o RFENDDE e não tem mais atividades do documento
	If WmsOpcESC() == 0 .And. !lMultAtiv .And. !lMultApan .And. Len(oMovimento:GetArrCol()) > 0
		// Passa por referencia o armazém e endereço por causa da tecla de atalho <CTRL> + <E>
		If Len(oMovimento:GetArrCol()) > 1 .Or. WmsEndDes()
			lRet := DesMulAtiv(@cArmazem,@cEndereco)
		Else
			lRet := DesUmaAtiv(@cArmazem,@cEndereco,lPrimAtiv,lUltiAtiv)
		EndIf
		// Deverá inicializar a validação da endereço origem preenchido
		cAntEndOri := ""
	EndIf
	// Se deu erro, bloqueia a atividade atual
	If !lRet .And. WmsOpcESC() == 0
		oMovimento:SetStatus("2")
		oMovimento:SetPrAuto("1") // Permite reinicio automático
		oMovimento:SetDataFim(dDataBase)
		oMovimento:SetHoraFim(Time())
		oMovimento:UpdateD12()
		// Ponto de entrada para manipular o status da D12
		If lDV030SDB
			ExecBlock("DV030SDB",.F.,.F.,{lCtrlFOk})
		EndIf
	EndIf

	VTClear()
	VTKeyBoard(Chr(13)) // Tecla ENTER
	VTInkey(0)
	VTClearBuffer()
	// Restaura as teclas de atalho anteriores
	VTKeys(aSavKey)
	RestArea(aAreaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---ValidPrdLot
---Valida o produto informado é valido
---Jackson Patrick Werka - 01/04/2015
---cProdOri, character, (Produto origem)
---cProduto, character, (Produto informado)
---cLoteCtl, character, (Lote etiqueta)
---cSubLote, character, (Sub-lote etiqueta)
---nQtde, numerico, (Quantidade etiqueta)
---nQtdTot, numerico, (Quantidade total)
---cCodBar, character, (Codigo de barras)
----------------------------------------------------------------------------------*/
Static Function ValidPrdLot(cProdOri,cProduto,cLoteCtl,cSubLote,nQtde,nQtdTot,cCodBar,lTrocaPrd)
Local lRet      := .T.
Local aRetPE    := {}
	lRet := !Empty(cCodBar)
	If lRet .And. ExistBlock("DV030PRD") // Executado na validação do produto para retornar as informações
		aRetPE := ExecBlock('DV030PRD',.F.,.F.,{cCodBar})
		If ValType(aRetPE)=="A" .And. Len(aRetPE)==4
			cProduto := Padr(aRetPE[1],TamSx3("D12_PRODUT")[1])
			cLoteCtl := Padr(aRetPE[2],TamSx3("D12_LOTECT")[1])
			cSubLote := Padr(aRetPE[4],TamSx3("D12_NUMLOT")[1])
			nQtde    := aRetPE[3]
			nQtdTot  := aRetPE[3]
		EndIf
	EndIf
	If lRet
		// Passa o cPrdoOri em branco para validar se o produto informado existe no documento atual
		lRet := WMSValProd(cProdOri,@cProduto,@cLoteCtl,@cSubLote,@nQtde,@cCodBar,,,@lTrocaPrd)
	EndIf
Return(lRet)
/*--------------------------------------------------------------------------------
---RequestUM
---Solicita a quantidade quando MV_WMSUMI igual a 3
---Alex Egydio - 17/02/2005
---nQtdTot, numerico, (Quantidade digitada)
---lPrimAtiv, Logico, (Indica se é a primeira atividade)
---lUltiAtiv, Logico, (Indica se é a ultima atividade)
---lAtzQtdLid, Logico, (Indica se atualiza a quantidade lida)
---lConEndPrd, Logico, (Indica se confirma o produto no endereço destino, utilizado nas multiplas atividades)
----------------------------------------------------------------------------------*/
Static Function RequestUM(nQtdTot,lPrimAtiv,lUltiAtiv,lAtzQtdLid,lConEndPrd)
Local nItem     := 0
Local cUM       := ""
Local cPictQt   := ""
Local cLoteCTL  := ""
Local cSubLote  := ""
Local cProduto  := ""
Local lRet      := .T.
Local lEncerra  := .F.
Local nProxLin  := 0
Local cCodEtq   := ""
Local cEtqAnt   := ""
Local nQtde     := 0
Local nQtdNorma := 0
Local nQtdItem  := 0
Local cWmsUMI   := ""
Local lFirst    := .T.
Local nInfLote  := 0 // Esta variável controla a troca de lote, só pode na 1ª vez
Local lWmsLote  := SuperGetMV('MV_WMSLOTE',.F.,.F.) // Solicita a confirmacao do lote nas operacoes com RF
Local lWmsApan  := SuperGetMV('MV_WMSAPAN',.F.,.T.) // Apresenta a descrição detalhada do endereço nas telas de coletor RF
Local lWmsFSep  := SuperGetMV('MV_WMSFSEP',.F.,.F.) // Finaliza Separac. / Reabast. RF
Local nToler    := SuperGetMV('MV_WMSQSEP',.F., 0 ) // Permite Qtde a maior Separac. / Reabast. RF
Local aRetPE    := Nil
Local lGrvLid   := .F.
Local cCodBar   := ""
Local lTrocaPrd := .F.
Local lMntPrd   := .F.

Default lConEndPrd := .F.

	If lPrimAtiv .And. lWmsFSep .And. lAtzQtdLid
		// Atribui funcao para encerrar separacao/reabast. com qtde a menor a combinacao de teclas <CTRL> + <R>
		VTSetKey( 18,{||(lEncerra:=AlteraQtd(.F.,cWmsUMI))},STR0030) // Ctrl+R // Finalizar
	EndIf

	While WmsOpcESC() == 0 .And. (!WmsEndDes() .Or. lConEndPrd)
		If nQtdTot <= 0
			VtBeep(3)
			Exit
		EndIf

		If !lMntPrd
			// Carrega unidade de medida, simbolo da unidade e quantidade na unidade
			WmsValUM(@nQtdTot,;                              // Quantidade movimento
						@cWmsUMI,;                            // Unidade parametrizada
						oMovimento:oMovPrdLot:GetProduto(),;  // Produto
						oMovimento:oMovEndOri:GetArmazem(),;  // Armazem
						oMovimento:oMovEndOri:GetEnder())     // Endereço
			// Monta tela produto
			WmsMontPrd(cWmsUMI,;                            // Unidade parametrizada
						.F.,;                                 // Indica se é uma conferência
						oMovimento:oMovTarefa:GetDesTar(),;   // Descrição da tarefa
						oMovimento:oMovEndOri:GetArmazem(),;  // Armazem
						oMovimento:oMovEndOri:GetEnder(),;    // Endereço
						oMovimento:oMovPrdLot:GetPrdOri(),;   // Produto Origem
						oMovimento:oMovPrdLot:GetProduto(),;  // Produto
						oMovimento:oMovPrdLot:GetLoteCtl(),;  // Lote
						oMovimento:oMovPrdLot:GetNumLote())   // sub-lote
			// Quando utilizada tecla AlteraQtd
			If lEncerra
				lCtrlFOk := .T.
				Exit
			EndIf

			If (VTLastKey()==27)
				WmsCtrlESC(!lAtzQtdLid .Or. (nInfLote>0))
				Loop
			EndIf
			lMntPrd := .T.
		EndIf

		// Seleciona unidade de medida
		WmsSelUM(cWmsUMI,;                           // Unidade parametrizada
				@cUM,;                                // Unidade medida reduzida
				Nil,;                                 // Descrição unidade medida
				nQtdTot,;                             // Quantidade movimento
				@nItem,;                              // Item seleção unidade
				@cPictQt,;                            // Mascara unidade medida
				@nQtdItem,;                           // Quantidade no item seleção unidade
				Nil,;                                 // Indica se é uma conferência
				oMovimento:oMovTarefa:GetDesTar(),;   // Descrição da tarefa
				oMovimento:oMovEndOri:GetArmazem(),;  // Armazem
				oMovimento:oMovEndOri:GetEnder(),;    // Endereço
				oMovimento:oMovPrdLot:GetPrdOri(),;   // Produto Origem
				oMovimento:oMovPrdLot:GetProduto(),;  // Produto
				oMovimento:oMovPrdLot:GetLoteCtl(),;  // Lote
				oMovimento:oMovPrdLot:GetNumLote())   // sub-lote
		// Quando utilizada tecla AlteraQtd
		If lEncerra
			lCtrlFOk := .T.
			Exit
		EndIf

		If (VTLastKey()==27)
			WmsCtrlESC(!lAtzQtdLid .Or. (nInfLote>0))
			Loop
		EndIf

		If nItem <= 0
			Loop
		EndIf

		// Leitura da etiqueta avulsa qd o produto for a granel
		If oMovimento:oMovServic:ChkSepara()
			// Produto a granel
			// O conteudo de B5_TIPUNIT indica se o produto e a granel ou nao.
			// Se o conteudo for igual a zero o produto eh a granel.
			// Solicita a leitura da etiqueta avulsa
			If UsaCB0('01') .And. !CBProdUnit(oMovimento:oMovPrdLot:GetProduto())
				aTelaAnt := VTSave(00, 00, VTMaxRow(), VTMaxCol())
				cEtqAnt := cCodEtq
				cCodEtq := Space(10)
				WMSVTCabec(,.F.,.F.,.T.)
				@ 02, 00 VTSay PadR(STR0049, VTMaxCol()) // Etiqueta'
				@ 03, 00 VTGet cCodEtq Pict '@!' Valid WmsVldEtq(cCodEtq) When VTLASTKEY()==05 .Or. Empty(cCodEtq)
				VTRead
				If (VTLastKey() == 27)
					cCodEtq := cEtqAnt
				Else
					lRet:=.T.
				EndIf
				VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
			EndIf
		EndIf

		//            1
		//  01234567890123456789
		//---0 _______Apanhe_______
		//---1 Pegue o Produto
		//---2 PA1
		//---3 PA1
		//---4 Lote
		//---5 AUTO000636
		//---6 Qtde 240 UM
		//---7     240.00
		cProduto    := PadR("",TamSx3("D12_PRODUT")[1])
		cCodBar     := Iif(!lTrocaPrd,Space(128),cCodBar)// Mantém o produto selecionado na troca, caso lTrocaPrd == .T.
		lTrocaPrd   := .F.
		cLoteCtl    := PadR("",TamSx3("D12_LOTECT")[1])
		cSubLote    := PadR("",TamSx3("D12_NUMLOT")[1])
		cLoteOri    := oMovimento:oMovPrdLot:GetLoteCtl()
		cSubLoteOri := oMovimento:oMovPrdLot:GetNumLote()
		nQtde       := 0
		WMSVTCabec(oMovimento:oMovTarefa:GetDesTar(),.F.,.F.,.T.)
		nProxLin := 1
		@ nProxLin++, 00 VTSay PadR(STR0009, VTMaxCol()) // Pegue o Produto
		@ nProxLin++, 00 VTSay oMovimento:oMovPrdLot:GetProdCol()
		@ nProxLin++, 00 VTGet cCodBar Picture PesqPict("D12","D12_PRODUT") When Empty(cCodBar) Valid ValidPrdLot(oMovimento:oMovPrdLot:GetProduto(),@cProduto,@cLoteCtl,@cSubLote,@nQtde,@nQtdTot,@cCodBar,@lTrocaPrd)
		VTRead()
		// Quando utilizada tecla AlteraQtd
		If lEncerra
			lCtrlFOk := .T.
			Exit
		EndIf
		If (VTLastKey()==27)
			WmsCtrlESC(!lAtzQtdLid .Or. (nInfLote>0))
			Loop
		EndIf
		If lTrocaPrd
			// Chama novamente para carregar os dados do novo produto caso tenha trocado
			cUM      := ""
			nItem    := 0
			cPictQt  := ""
			nQtdItem := 0
			nQtdTot  := oMovimento:GetQtdMov() - oMovimento:GetQtdLid()
			lMntPrd  := .F.
			Loop
		EndIf

		// Habilita a escolha do código do volume
		// Quando a montagem de volume for "1", durante a separação
		If lUltiAtiv .And. oMovimento:ChkMntVol("1")
			If oMovimento:ValMntExc()
				// Ctrl+V
				VTSetKey(22,{|| MntVolume()},STR0059) // Volume
				If Empty(cVolume) .Or. Alltrim(cCliLoja) <> Alltrim(oMovimento:oOrdServ:GetClifor()+oMovimento:oOrdServ:GetLoja())
					MntVolume()
					ccliLoja := oMovimento:oOrdServ:GetClifor()+oMovimento:oOrdServ:GetLoja()
				EndIf
			Else
				WMSVTAviso(WMSV03035,WmsFmtMsg(STR0070,{{"[VAR01]",oMovimento:oMovServic:GetServico()}}))  // Serviço [VAR01] possui montagem de volume durante a separação e movimento aglutinado viola a regra de montagem exclusiva. Montagem de volume deverá ser manual e posterior a separação.
			EndIf
		EndIf

		If lWmsLote .And. oMovimento:oMovPrdLot:HasRastro()
			@ nProxLin,00 VTSay PadR(STR0018,VTMaxCol()) // Lote
			@ nProxLin++,06 VTGet cLoteCtl Picture PesqPict("D12","D12_LOTECT") When VTLastKey()==05 .Or. Empty(cLoteCtl) Valid ValidaLote(@cLoteCtl,@cLoteOri,@nQtdTot,(!lAtzQtdLid .Or. (nInfLote>0)))
		EndIf
		// Se tiver espaço na tela suficiente ele mostra o sub-lote na mesma tela
		If lWmsLote .And. oMovimento:oMovPrdLot:HasRastSub()
			@ nProxLin,00 VTSay PadR(STR0027,VTMaxCol()) // Sub-Lote
			@ nProxLin++,10 VTGet cSubLote Picture PesqPict('D12','D12_NUMLOT') When VTLastKey()==05 .Or. Empty(cSubLote) Valid ValSubLote(cSubLote,cSubLoteOri)
		EndIf
		@ nProxLin++, 00 VTSay PadR('Qtd'+' '+AllTrim(Str(nQtdItem))+' '+cUM, VTMaxCol()) // Qtde
		@ nProxLin++, 00 VTGet nQtde Picture cPictQt When VTLastKey()==05 .Or. Empty(nQtde) Valid !Empty(nQtde)
		VTRead()
		// Quando utilizada tecla AlteraQtd
		If lEncerra
			lCtrlFOk := .T.
			Exit
		EndIf
		If (VTLastKey()==27)
			WmsCtrlESC(!lAtzQtdLid .Or. (nInfLote>0))
			Loop
		EndIf
		//-- Processar validacoes quando etiqueta = Produto/Lote/Sub-Lote/Qtde
		If !(Iif(Empty(cLoteCtl),.T.,ValidaLote(cLoteCtl,cLoteOri,,(!lAtzQtdLid .Or. (nInfLote>0))))) .Or. ;
			!(Iif(Empty(cSubLote),.T.,ValSubLote(cSubLote,cSubLoteOri)))
			lRet := .F.
			Loop
		EndIf
		// Já informou o lote
		// Deve fazer assim, pois não pode permitir alterar na segunda vez que o usuário
		// informar uma outra quantidade, pois o apanhe pode ser feito parcial
		nInfLote++

		If cWmsUMI != '2' // Se não está na 2a UM deve converter para a 1a UM
			// Converter de U.M.I. p/ 1a.UM
			If nItem == 1
				nQtdNorma:= DLQtdNorma(oMovimento:oMovPrdLot:GetProduto(),oMovimento:oMovEndOri:GetArmazem(),oMovimento:oMovEndOri:GetEstFis(),,.F.)
				nQtde    := (nQtde*nQtdNorma)
			// Converter de 2a.UM p/ 1a.UM
			ElseIf nItem == 2
				nQtde := ConvUm(oMovimento:oMovPrdLot:GetProduto(),0,nQtde,1)
			EndIf
		EndIf

		If lDV030CO6
			aRetPE := ExecBlock('DV030CO6',.F.,.F.,{nQtdTot, nQtde})
			If ValType(aRetPE) == 'A'
				nQtdTot := aRetPE[1]
			EndIf
		EndIf
		lGrvLid := .T.
		If QtdComp(nQtdTot - nQtde) < 0
			If nToler <= 0
				WMSVTAviso(WMSV03030,STR0061) // Não possui percentual de tolerancia de separação a maior cadastrado.
				lGrvLid := .F.
			ElseIf !lPrimAtiv
				WMSVTAviso(WMSV03031,STR0062) // Somente na primeira atividade poderá ser separado uma quantidade maior que a solicitada.
				lGrvLid := .F.
			ElseIf !AlteraQtd(.T.,cWmsUMI,Iif(cWmsUMI=='2',ConvUm(oMovimento:oMovPrdLot:GetProduto(),0,((nQtdTot- nQtde)*(-1)),1),((nQtdTot- nQtde)*(-1))))
				lGrvLid := .F.
			EndIf
			If !lGrvLid
				nInfLote--
			Else
				nQtdTot -= nQtde
			EndIf
		Else
			// Desconta quantidade lida
			nQtdTot -= nQtde
		EndIf
		If lRet .And. lGrvLid .And. lAtzQtdLid // Quando está sendo chamado da descarga multi-tarefa não pode atualizar
			// Grava etiqueta avulsa
			If lPrimAtiv
				// Produto a granel grava etiqueta avulsa
				If !Empty(cCodEtq) .And. nQtde > 0
					CBGrvEti('01',{oMovimento:oMovPrdLot:GetProduto(),nQtde,oMovimento:oMovPrdLot:GetRecHum(),,,,,,oMovimento:oMovEndOri:GetEnder(),oMovimento:oMovEndOri:GetArmazem(),,oMovimento:GetNumSeq(),,,,oMovimento:oMovPrdLot:GetLoteCtl(),oMovimento:oMovPrdLot:GetNumLote(),,,,oMovimento:GetUnitiz(),,oMovimento:oMovPrdLot:GetNumSer(),oMovimento:GetOrigem()},cCodEtq)
				EndIf
			EndIf
			// Grava quantidade montagem
			// Quando a montagem de volume for "1", durante a separação
			If lUltiAtiv .And. oMovimento:ChkMntVol("1") .And. oMovimento:ValMntExc()
				If !WmsV081VlV(cVolume,oMovimento:oOrdServ:GetCarga(),oMovimento:oOrdServ:GetDocto(),oMovimento:oMovEndDes:GetArmazem(),oMovimento:oMovEndDes:GetEnder())
					MntVolume()
				EndIf
				lRet := oMovimento:UpdMntVol(Iif(cWmsUMI == '2',ConvUm(oMovimento:oMovPrdLot:GetProduto(),0,nQtde,1),nQtde),cVolume)
			EndIf
			// Grava a quantidade lida para o movimento
			oMovimento:SetQtdLid(oMovimento:GetQtdLid() + Iif(cWmsUMI == '2',ConvUm(oMovimento:oMovPrdLot:GetProduto(),0,nQtde,1),nQtde))
			oMovimento:UpdateD12()
		EndIf
	EndDo
	VTSetKey(18) // Ctrl+F
	VTSetKey(22) // Ctrl+V
Return (lRet)
/*--------------------------------------------------------------------------------
---WmsVldEtq
---Valida a etiqueta.
---Alex Egydio - 04/12/2007
---cCodEtq, character, (Código da etiqueta)
---lHelp, Logico, (Indica se mostra help)
----------------------------------------------------------------------------------*/
Static Function WmsVldEtq(cCodEtq,lHelp)
Local aAreaAnt := GetArea()
Local lRet     := Empty(CBRetEti(cCodEtq,'01'))

Default lHelp  := .T.

	If !lRet .And. lHelp
		WMSVTAviso(WMSV03022,STR0050) // Etiqueta ja informada!
		VTKeyBoard(chr(20))
	EndIf

	RestArea(aAreaAnt)
Return(lRet)
/*--------------------------------------------------------------------------------
---DesUmaAtiv
---Função para efetuar a descarga de apenas um movimento
---Jackson Patrick Werka - 01/04/2015
---cArmazem, character, (Armazem)
---cEndereco, character, (Endereco)
---lPrimAtiv, Logico, (Indica se é a primeira atividade)
---lUltiAtiv, Logico, (Indica se é a ultima atividade)
----------------------------------------------------------------------------------*/
Static Function DesUmaAtiv(cArmazem,cEndereco,lPrimAtiv,lUltiAtiv)
Local aAreaAnt  := GetArea()
Local lRet      := .T.
	lRet := RequestEnd(cArmazem,cEndereco)
	If lRet
		// Força a releitura da situação do D12
		lRet := FinalAtiv(lUltiAtiv,Len(oMovimento:GetArrCol()))
	EndIf
	If WmsEndDes()
		oMovimento:IniArrConf()
	EndIf
	RestArea(aAreaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---DesMulAtiv
---Função para efetuar a descarga dos movimentos quando for multi-tarefa
---Jackson Patrick Werka - 01/04/2015
---cArmazem, character, (Armazem)
---cEndereco, character, (Endereco)
----------------------------------------------------------------------------------*/
Static Function DesMulAtiv(cArmazem,cEndereco)
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local nQtdTot   := 0
Local nCntEnd   := 0
Local nCntMov   := 0
Local aEndDest  := {}
Local cProduto  := ''
Local cLoteCtl  := ''
Local cSubLote  := ''
Local lPrimAtiv := .F.
Local lUltiAtiv := .F.
Local lEfetDesc := .F.
Local cEndAnt   := ''
Local lWmsDaEn  := SuperGetMV("MV_WMSDAEN",.F.,.F.) // Descarga apenas considerando o endereço sem o armazém

	If oMovimento:oMovServic:GetMltAti() == "2"
		If Len(oMovimento:GetArrCol()) > 1
			aEndDest := oMovimento:OrdColetor()
		Else
			aEndDest := AClone(oMovimento:GetArrCol())
		EndIf
	Else
		aEndDest := AClone(oMovimento:GetArrConf())
		If lWmsDaEn
			ASort(aEndDest,,,{|x,y| x[1]+x[2]<y[1]+y[2]})
		EndIf
	EndIf

	For nCntEnd := 1 To Len(aEndDest)
		If oMovimento:oMovServic:GetMltAti() == "2"
			cArmazem  := aEndDest[nCntEnd,3]
			cEndereco := aEndDest[nCntEnd,5]
			cProduto  := aEndDest[nCntEnd,6]
			cLoteCtl  := aEndDest[nCntEnd,7]
			cSubLote  := aEndDest[nCntEnd,8]
		Else
			cArmazem  := aEndDest[nCntEnd,1]
			cEndereco := aEndDest[nCntEnd,2]
		EndIf

		If lWmsDaEn
			If cEndereco <> cEndAnt
				lRet := RequestEnd(cArmazem,cEndereco)
				cEndAnt := cEndereco
			EndIf
		Else
			lRet := RequestEnd(cArmazem,cEndereco)
		EndIf

		// Deve pesquisar se tem mais algum registro indicando outro produto
		If lRet .And. oMovimento:oMovServic:GetMltAti() == "2"
			If Len(aEndDest) > 1
				oMovimento:GoToD12(aEndDest[nCntEnd,1])
				lPrimAtiv := aEndDest[nCntEnd,14]
				// Carrega quantidade sempre na primeira unidade
				// Retorna unidade de medida e quantidade saldo convertida
				nQtdTot := aEndDest[nCntEnd,9]
				// Solicita quantidade lida.
				lRet := RequestUM(nQtdTot,lPrimAtiv,lUltiAtiv,.F.,.T.)
			EndIf
		EndIf

		If lRet
			For nCntMov := Len(oMovimento:GetArrCol()) To 1 Step -1
				lUltiAtiv := oMovimento:GetArrCol()[nCntMov,15]
				lEfetDesc := .F.
				// Se a movimentação é para o mesmo endereço destino
				If oMovimento:oMovServic:GetMltAti() == "2"
					If oMovimento:GetArrCol()[nCntMov,3]+oMovimento:GetArrCol()[nCntMov,5]+oMovimento:GetArrCol()[nCntMov,6]+oMovimento:GetArrCol()[nCntMov,7]+oMovimento:GetArrCol()[nCntMov,8] == cArmazem+cEndereco+cProduto+cLoteCtl+cSubLote
						lEfetDesc := .T.
					EndIf
				Else
					If oMovimento:GetArrCol()[nCntMov,3]+oMovimento:GetArrCol()[nCntMov,5] == cArmazem+cEndereco
						lEfetDesc := .T.
					EndIf
				EndIf

				If lEfetDesc
					// Posiciona o registro de movimentação
					oMovimento:GoToD12(oMovimento:GetArrCol()[nCntMov,1])
					lRet := FinalAtiv(lUltiAtiv,nCntMov)
				EndIf
			Next nCntMov
		EndIf

		If WmsOpcESC() > 0
			// Neste caso, sempre vai forçar bloquear todas as atividades que ficaram pendentes
			If WmsOpcESC() == 2
				WmsOpcESC(1)
			EndIf
			Exit
		EndIf
	Next nCntEnd
	oMovimento:IniArrConf()
	RestArea(aAreaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---FinalAtiv
---Função para efetuar a finalização das atividades movimentando o estoque
---Jackson Patrick Werka - 01/04/2015
---lUltiAtiv, Logico, (Indica se é a ultima atividade)
---lPosCol, numerico
----------------------------------------------------------------------------------*/
Static Function FinalAtiv(lUltiAtiv,lPosCol)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local lRetPE     := .T.
Local lAtuEst    := .T.

Default lUltiAtiv := .T.
Default lPosCol   := 1

	If lDVATUEST // Não utilizar mais
		lRetPE := ExecBlock("WMSV030EST",.F.,.F.)
		lAtuEst:= Iif(ValType(lRetPE)=="L",lRetPE,lAtuEst)
	EndIf
	If lDV030EST
		lRetPE := ExecBlock("DV030EST",.F.,.F.)
		lAtuEst:= Iif(ValType(lRetPE)=="L",lRetPE,lAtuEst)
	EndIf

	If lRet := oMovimento:LockD12()
		If oMovimento:GetStatus() == "3" // Verifica se conseguiu travar registro
			Begin Transaction
				If lAtuEst .And. oMovimento:IsUpdEst()
					// Confirma o movimento de distribuicao atualizando o estoque.
					If oMovimento:IsUpdEst()
						WMSVTCabec(oMovimento:oMovTarefa:GetDesTar(),.F.,.F.,.T.)
						VTMsg(STR0022) // Processando...
						lRet := oMovimento:RecExit()
						If !lRet
							WMSVTAviso(WMSV03023,WmsFmtMsg(STR0014,{{"[VAR01]",oMovimento:oMovTarefa:GetDesTar()}}))  // Problemas no [VAR01]
						EndIf
					EndIf
				EndIf
				If lRet
					// Atualiza o SDB para finalizado
					oMovimento:SetStatus("1")
					oMovimento:SetDataFim(dDataBase)
					oMovimento:SetHoraFim(Time())
					oMovimento:UpdateD12()
					// P.E. para manipular o status da D12
					If lDV030SDB
						ExecBlock("DV030SDB",.F.,.F.,{lCtrlFOk}) // ExecBlock("DV030D12",.F.,.F.,{lCtrlFOk})
					EndIf
				EndIf
				 // Retira do Array a movimentação, mesmo que não tenha movimentado
				If !Empty(oMovimento:GetArrCol())
					ADel(oMovimento:GetArrCol(),lPosCol) // Apaga do array o registro que ja foi movimentado
					ASize(oMovimento:GetArrCol(),Len(oMovimento:GetArrCol())-1)   // Exclui fisicamente o registro do array
				EndIf
				If !lRet
					DisarmTransaction()
				EndIf
			End Transaction
		EndIf

		oMovimento:UnLockD12()
	EndIf
	RestArea(aAreaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---RequestEnd
---Vetor contendo o endereco de destino
---Alex Egydio - 12/05/2006
---cArmazem, Caracter, (Armazem)
---cEndereco, Caracter, (Endereço)
----------------------------------------------------------------------------------*/
Static Function RequestEnd(cArmazem,cEndereco)
Local aTelaAnt  := VTSave(00, 00, VTMaxRow(), VTMaxCol())
Local lWmsApan  := SuperGetMV('MV_WMSAPAN',.F.,.T.) // Apresenta a descrição detalhada do endereço nas telas de coletor RF
Local lRet      := .T.
Local lRetPE    := .F.
Local cRetPE    := ""
Local cConfirma := ""

	// Ponto de entrada para elaborar a selecao do endereco de destino do apanhe.
	If lDV030DES
		lRetPE := ExecBlock('DV030DES',.F.,.F.)
		lRet   := Iif(ValType(lRetPE)=="L",lRetPE,lRet)
	Else
		If lWmsApan
			WMSEnder(00, 00, cEndereco, cArmazem,,,STR0013) // Leve para o Endereco

			If (VTLastKey()==27) .And. (WMSVTAviso(WMSV03001,WmsFmtMsg(STR0004,{{"[VAR01]",oMovimento:oMovTarefa:GetDesTar()}}),{STR0005,STR0006})==1)  // Deseja interromper o [VAR01]? // Sim // Nao
				WmsOpcESC(1) // Bloquear Todas Atividades
				lRet := .F.
			EndIf
		EndIf
		// Confirma Endereco
		If lRet
			Do While .T.
				If lDV030CO4
					cRetPE   := ExecBlock('DV030CO4', .F., .F., {cEndereco})
					cConfirma:= Iif(ValType(cRetPE)=="C",cRetPE,cEndereco)
				Else
					cConfirma := Space(Len(cEndereco))
				EndIf
				WMSVTCabec(STR0013,.F.,.F.,.T.)   // Leve para o Endereco
				@ 02, 00 VTSay PadR(STR0007, VTMaxCol()) // Endereco
				@ 03, 00 VTSay PadR(cEndereco, VTMaxCol())
				@ 05, 00 VTSay PadR(STR0008, VTMaxCol()) // Confirme!
				@ 06, 00 VTGet cConfirma Pict '@!'  Valid ValEndUnit(@cConfirma, cEndereco)
				VTRead
				If (VTLastKey()==27)
					If WMSVTAviso(WMSV03007,WmsFmtMsg(STR0004,{{"[VAR01]",oMovimento:oMovTarefa:GetDesTar()}}),{STR0005,STR0006})==1 // Deseja interromper o [VAR01]? //---Sim // Nao
						WmsOpcESC(1) // Bloquear Todas Atividades
						lRet := .F.
					Else
						Loop
					EndIf
				EndIf
				Exit
			EndDo
			WmsEndDes(.T.) // Sinaliza para a convocação que levou para o destino
		EndIf
	EndIf

	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---ValEndUnit
---Valida o codigo do endereco
---Alex Egydio - 20/09/2001
---cConfirma, Caracter, (Endereço digitado)
---cEndereco, Caracter, (Endereço sugerido pelo sistema)
----------------------------------------------------------------------------------*/
Static Function ValEndUnit(cConfirma, cEndereco)
Local lRet := .T.
	If Empty(cConfirma)
		lRet := .F.
	Else
		lRet := (AllTrim(cConfirma)==Alltrim(cEndereco))
		If lDLVENDER
			lRet := ExecBlock('DLVENDER',.F.,.F.,{cConfirma, cEndereco})
		EndIf
		If !lRet
			WMSVTAviso(WMSV03024,STR0019) // Endereco Incorreto
			VTKeyBoard(chr(20))
		EndIf
	EndIf
Return lRet
/*--------------------------------------------------------------------------------
---WMSInfo
---Informacoes ref. ao docto. <Ctrl+G>
---Flavio Luiz Vicco - 04/10/2006
----------------------------------------------------------------------------------*/
Static Function WMSInfo()
Local aAreaAnt  := GetArea()
Local aTelaAnt  := VTSave(00, 00, VTMaxRow(), VTMaxCol())
Local lWmsCarga := WmsCarga(oMovimento:oOrdServ:GetCarga())
Local cCarga    := ""
Local cPedido   := ""
Local cCliente  := ""
Local cLoja     := ""
Local cVarVolum := ""
Local cIdUnit   := ""
Local cNReduz   := ""

	Do Case
		Case oMovimento:oOrdServ:GetOrigem() $ "SC9/DBN"
			cVarVolum := cVolume                         // Volume.: [VAR01]
			cIdUnit   := oMovimento:GetIdUnit()          // Unitiz.: [VAR01]
			cCarga    := oMovimento:oOrdServ:GetCarga()  // Carga..: [VAR01]
			cPedido   := oMovimento:oOrdServ:GetDocto()  // Pedido.: [VAR01]
			cCliente  := oMovimento:oOrdServ:GetCliFor() // Cliente: [VAR01]
			cLoja     := oMovimento:oOrdServ:GetLoja()   // Loja...: [VAR01]
			cNReduz   := Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,"A1_NREDUZ") // NReduz.: [VAR01]
			cNReduz   := WmsFmtMsg(STR0069,{{"[VAR01]",cNReduz}})

			WMSVTAviso(oMovimento:oMovTarefa:GetDesTar(),;                                          //APANHE POR PRODUTO
			Iif(Empty(cVarVolum),"",Padr(WmsFmtMsg(STR0054,{{"[VAR01]",cVarVolum}}),VTMaxCol()) )+; //Volume.: 0000000001
			Iif(Empty(cIdUnit)  ,"",Padr(WmsFmtMsg(STR0026,{{"[VAR01]",cIdUnit}})  ,VTMaxCol()) )+; //Unitiz.: 000004
			Iif(Empty(cCarga)   ,"",Padr(WmsFmtMsg(STR0025,{{"[VAR01]",cCarga}})   ,VTMaxCol()) )+; //Carga..: 000001
			Iif(lWmsCarga       ,"",Padr(WmsFmtMsg(STR0037,{{"[VAR01]",cPedido}})  ,VTMaxCol()) )+; //Pedido.: 000002
			Iif(Empty(cCliente) ,"",Padr(WmsFmtMsg(STR0038,{{"[VAR01]",cCliente}}) ,VTMaxCol()) )+; //Cliente: 000003
			Iif(Empty(cLoja)    ,"",Padr(WmsFmtMsg(STR0068,{{"[VAR01]",cLoja}})    ,VTMaxCol()) )+; //Loja...: 01
			Iif(Empty(cNReduz)  ,"",SubStr(cNReduz,1,VTMaxCol()-1)                              )+; //NReduz.: CLIENTE
			Iif(Empty(cNReduz)  ,"",SubStr(cNReduz,VTMaxCol(),VTMaxCol()-1)                     ) ) //PADRAO
		OtherWise
			WMSVTAviso(oMovimento:oMovTarefa:GetDesTar(),; //WMSV03010,;
			Padr(WmsFmtMsg(STR0024,{{"[VAR01]",oMovimento:oOrdServ:GetDocto()}}),VTMaxCol())+; // Docto..: [VAR01]
			If(Empty(cVolume),"",Padr(WmsFmtMsg(STR0054,{{"[VAR01]",cVolume}}),VTMaxCol()) ))  // Volume.: [VAR01]
	EndCase
	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
	RestArea(aAreaAnt)
Return Nil
/*--------------------------------------------------------------------------------
---AlteraQtd
---Atualiza O.S.WMS DCF com quantidade informada pelo operador. <Ctrl+F>
---Flavio Luiz Vicco - 04/10/2006
---lQtdMaior, Logico, (Indica se a quantidade é a maior)
---cWmsUMI, Caracter, (Unidade de medida)
---nQuant, Numerico, (Quantidade informada)
---lEncAtiv, Logico, (Indica se encerra atividade)
----------------------------------------------------------------------------------*/
Static Function AlteraQtd(lQtdMaior,cWmsUMI,nQuant)
Local aAreaAnt  := GetArea()
Local aTelaAnt  := VTSave(00, 00, VTMaxRow(), VTMaxCol())
Local lRet      := .T.
Local lRetPE    := Nil
Local nPerToler := SuperGetMV('MV_WMSQSEP',.F., 0 ) / 100 // Permite Qtde a maior Separac. / Reabast. RF
Local nQtdToler := 0
Local nQtdMaior := 0
Local nQtdMvto  := 0
Local nQtdOrig  := oMovimento:GetQtdMov()
Local oEstEnder := WMSDTCEstoqueEndereco():New()
Default nQuant  := 0

	If oMovimento:oOrdServ:oProdLote:GetProduto() <> oMovimento:oMovPrdLot:GetProduto()
		WMSVTAviso(WMSV03025,WmsFmtMsg(STR0051,{{"[VAR01]",oMovimento:oMovPrdLot:GetProduto()},{"[VAR02]",oMovimento:oOrdServ:oProdLote:GetProduto()}})) // Produto: [VAR01] é componente do produto: [VAR02] e não pode ter a quantidade alterada!
		lRet := .F.
	EndIf

	If lRet
		// Verifica se o movimento está aglutinado
		If  oMovimento:GetAgluti() == "1"
			WMSVTAviso(WMSV03027,STR0063) // Atividade está aglutinada, não permite separar quantidade diferente da solicitada.
			lRet := .F.
		EndIf
	EndIf

	If lRet .And. lQtdMaior
		// Caso um outro movimento já tenha separado uma quantidade diferente, calcula com esta quantidade já
		nQtdToler := oMovimento:oOrdServ:GetQtdOri() * nPerToler
		nQtdMaior := oMovimento:oOrdServ:GetQuant() - oMovimento:oOrdServ:GetQtdOri()

		If QtdComp(nQtdMaior+nQuant) > QtdComp(nQtdToler)
			WMSVTAviso(WMSV03002,STR0064) // Total ultrapassa a quantidade de tolerância a maior para a ordem de serviço.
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
				// Endereço possui saldo de [VAR01].
				WMSVTAviso(WMSV03029,WmsFmtMsg(STR0060,{{"[VAR01]",Transf(nSaldoPrd,PesqPictQt('D12_QTDMOV',14))}})) // Endereço não possui saldo de estoque suficiente. Saldo disponível: [VAR01]
				lRet := .F.
			EndIf
		EndIf
	EndIf

	If lRet
		nQtdMvto := Iif(lQtdMaior,oMovimento:GetQtdMov()+nQuant,oMovimento:GetQtdLid())
		WMSVTCabec(, .F., .F., .T.)
		@ 01, 00 VTSay PadR(STR0010, VTMaxCol()) // Quantidade
		@ 02, 00 VTSay PadR(STR0031, VTMaxCol()) // Total"
		// Apresenta para o usuário, as quantidades na segunda medida
		If ( cWmsUMI== "2" )
			@ 03, 00 VTSay PadR(Transform(oMovimento:GetQtdMov2(),PesqPict("D12","D12_QTDMO2")), VTMaxCol())
			@ 04, 00 VTSay PadR(STR0032, VTMaxCol()) // Separada
			@ 05, 00 VTSay PadR(Transform(ConvUm(oMovimento:oMovPrdLot:GetProduto(),nQtdMvto,0,2), PesqPict("D12","D12_QTDMO2")), VTMaxCol())
		Else
			@ 03, 00 VTSay PadR(Transform(oMovimento:GetQtdMov(),PesqPict("D12","D12_QTDMOV")), VTMaxCol())
			@ 04, 00 VTSay PadR(STR0032, VTMaxCol()) // Separada
			@ 05, 00 VTSay PadR(Transform(nQtdMvto, PesqPict("D12","D12_QTDMOV")), VTMaxCol())
		EndIf
		WMSVTRodPe()

		If WMSVTAviso(WMSV03015,Iif(lQtdMaior,STR0036,STR0033),{STR0005,STR0006})==1 // Separar quantidade superior? // Finalizar atividade com quantidade inferior? // Sim // Nao
			Begin Transaction
				// Atualiza liberação do pedido
				If oMovimento:oOrdServ:GetOrigem() == "SC9"
					lRet := WMSV030ALP(nQtdOrig, nQtdMvto)
				EndIf
				If lRet
					// Subtrai quantidade cortada do DCF
					If oMovimento:oOrdServ:GetQtdOri() == 0
						oMovimento:oOrdServ:SetQtdOri(oMovimento:oOrdServ:GetQuant())
					EndIf
					oMovimento:oOrdServ:SetQuant( oMovimento:oOrdServ:GetQuant() + (nQtdMvto-nQtdOrig) )
					If lRet
						// Ajusta quantidade movimento
						lRet := WMSV030ASC(.T., nQtdOrig, nQtdMvto)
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
						lRet := WMSV030ASC(.F., nQtdOrig, nQtdMvto)
					EndIf
					If lRet
						// Atualização das movimentações:
						// Montagem de Volume
						// Distribuição Separação
						// Conferencia Expedição
						lRet := WMSV030ATM(nQtdOrig, nQtdMvto)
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
				If !lRet
					DisarmTransaction()
				EndIf
			End Transaction
			If lRet .And. lDV030SEP
				lRetPE := Execblock("DV030SEP",.F.,.F.,{nQtdOrig,nQtdMvto})
				If ValType(lRetPE) == "L"
					lRet := lRetPE
				EndIf
			EndIf
			If lRet .And. !lQtdMaior
				VTKeyBoard(chr(27))
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
	RestArea(aAreaAnt)
Return lRet
/*--------------------------------------------------------------------------------
---ValidaLote
---Verifica se o lote digitado na conferencia pertence ao lote do documento
---Flavio Luiz Vicco - 01/12/2009
---cLoteCtl, Caracter, (Lote digitado)
---cLoteOri, Caracter, (Lote do documento)
---nQtdTot, Numerico, (Quantidade total)
---lForceLote, Logico. (Indica se força o lote)
----------------------------------------------------------------------------------*/
Static Function ValidaLote(cLoteCtl,cLoteOri,nQtdTot,lForceLote)
Local aTela     := VtSave()
Local lRet      := .T.
Local lConSldRF := .T.
Local cWMSALOT  := SuperGetMV('MV_WMSALOT',.F.,'1') // Permite Alterar nro lote separacao -RF-. 1=Nao / 2=Sim / 3=Confirmacao
Local cRetPE    := ""
Local aCab      := {STR0018,STR0042} // Lote // Quant.
Local aLotes    := {{oMovimento:oMovPrdLot:GetLoteCtl(),oMovimento:GetQtdMov(),oMovimento:GetRecno()}}
Local aSize     := {TamSx3("D12_LOTECT")[1],TamSx3("D12_QTDMOV")[1]}

Default lForceLote := .F.

	// PE para tratar o numero do lote.
	If lDV030LOT
		cRetPE := ExecBlock("DV030LOT",.F.,.F.,{oMovimento:oMovPrdLot:GetProduto(),cLoteCtl})
		If ValType(cRetPE) == "C"
			cLoteCtl := cRetPE
		EndIf
	EndIf

	// Para produtos x componentes não é permitida a troca de lote.
	If !(oMovimento:oMovPrdLot:GetPrdOri() == oMovimento:oMovPrdLot:GetProduto())
		cWMSALOT := "1"
	EndIf
	// Validação tratamento lote
	If cWMSALOT == "1" .Or. lForceLote
		If Empty(cLoteCtl)
			VTClear()
			WMSVTCabec(STR0043,.F.,.F.,.T.) // Lotes a separar
			VTaBrowse(1,0,VTMaxRow()-1,VTMaxCol(),aCab,aLotes,aSize)
			VtRestore(,,,,aTela)
			lRet := .F.
		ElseIf cLoteCtl <> cLoteOri
			WMSVTAviso(WMSV03003,WmsFmtMsg(STR0012,{{"[VAR01]",cLoteCtl}})) // Lote [VAR01] não consta no documento atual.
			VTKeyBoard(chr(20))
			lRet := .F.
		EndIf
	Else
		// Selecionar lotes a separar do mesmo endereço.
		If Empty(cLoteCtl)
			lRet := .F.
			SelecLote(@cLoteCtl,@cLoteOri,@nQtdTot)
		ElseIf cLoteCtl <> cLoteOri
			If oMovimento:oOrdServ:GetOrigem() $ "DCF/SC9"
				If cWMSALOT == "2" .Or. (cWMSALOT == "3" .And. WMSVTAviso(WMSV03013,STR0034,{STR0005,STR0006})==1) // Deseja alterar o lote? // Sim // Nao
					If lWMSALOT
						lConSldRF := ExecBlock("WMSALOT",.F.,.F.)
						lConSldRF := Iif(ValType(lConSldRF)<>"L",.T.,lConSldRF)
					EndIf

					oEstEnder:oProdLote:SetLoteCtl(cLoteCtl)
					oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndOri:GetArmazem())
					oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndOri:GetEnder())
					oEstEnder:oEndereco:SetEstFis(oMovimento:oMovEndOri:GetEstFis())
					oEstEnder:oProdLote:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
					oEstEnder:oProdLote:SetProduto(oMovimento:oMovPrdLot:GetProduto())
					oEstEnder:oProdLote:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())

					// Verifica se o saldo do lote é maior que o solicitado pelo movimento
					If QtdComp(oEstEnder:ConsultSld(.F.,lConSldRF)) >= QtdComp(oMovimento:GetQtdMov())
						oMovimento:oMovPrdLot:SetLoteCtl(cLoteCtl)
						oMovimento:UpdateD12()
						cLoteOri := cLoteCtl
					Else
						WMSVTAviso(WMSV03005,WmsFmtMsg(STR0015,{{"[VAR01]",cLoteCtl}})) // Lote [VAR01] sem saldo disponível.
						VTKeyBoard(chr(20))
						lRet := .F.
					EndIf
				Else
					VTKeyBoard(chr(20))
					lRet := .F.
				EndIf
			EndIf

		EndIf
	EndIf
Return(lRet)
/*--------------------------------------------------------------------------------
---ValSubLote
---Verifica se o Sub-Lote digitado pertence ao Sub-lote do documento
---Flavio Luiz Vicco - 01/12/2009
---cSubLote, Caracter, (Sub-lote digitado)
---cSubLoteOri, Caracter, (Sub-lote do documento)
----------------------------------------------------------------------------------*/
Static Function ValSubLote(cSubLote,cSubLoteOri)
Local lRet := .T.
	If Empty(cSubLote)
		lRet := .F.
	Else
		If cSubLote <> cSubLoteOri
			WMSVTAviso( WMSV03011,WmsFmtMsg(STR0028,{{"[VAR01]",cSubLote}}) ) // Sub-Lote [VAR01] nao consta no documento atual.
			VTKeyBoard(chr(20))
			lRet := .F.
		EndIf
	EndIf
Return(lRet)
/*--------------------------------------------------------------------------------
---SelecLote
---Permite selecionar lotes a separar do mesmo endereco.
---Flavio Luiz Vicco - 16/12/2009
---cLoteCtl, Caracter, (Lote digitado)
---cLoteOri, Caracter, (Lote do documento)
---nQtdTot, Numerico, (Quantidade total
----------------------------------------------------------------------------------*/
Static Function SelecLote(cLoteCtl,cLoteOri,nQtdTot)
Local nTipoConv := SuperGetMV('MV_TPCONVO',.F., 1 ) // 1=Por Atividade/2=Por Tarefa
Local nRecD12   := oMovimento:GetRecno()
Local aLotes    := {{oMovimento:oMovPrdLot:GetLoteCtl(),oMovimento:GetQtdMov(),nRecD12}}
Local aCab      := {STR0018,STR0042} // Lote // Quant.
Local aSize     := {TamSx3("D12_LOTECT")[1],TamSx3("D12_QTDMOV")[1]}
Local aTela     := VtSave()
Local dDataFec  := DToS(WmsData())
Local lRet      := .T.
Local nPos      := 0
Local nContFor  := 0
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local oMovAux2   := WMSDTCMovimentosServicoArmazem():New()

	cQuery := " SELECT D12.R_E_C_N_O_ D12RECNO"
	cQuery +=   " FROM " + RetSqlName('D12')+" D12"
	cQuery += " WHERE D12_FILIAL   = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12_SERVIC  = '"+oMovimento:oMovServic:GetServico()+"'"
	cQuery +=   " AND D12_DOC     = '"+oMovimento:oOrdServ:GetDocto()+"'"
	cQuery +=   " AND D12_SERIE   = '"+oMovimento:oOrdServ:GetSerie()+"'"
	cQuery +=   " AND D12_PRODUT  = '"+oMovimento:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D12_ENDORI  = '"+oMovimento:oMovEndOri:GetEnder()+"'"
	cQuery +=   " AND D12_TAREFA  = '"+oMovimento:oMovTarefa:GetTarefa()+"'"
	cQuery +=   " AND D12_ATIVID  = '"+oMovimento:oMovTarefa:GetAtivid()+"'"
	cQuery +=   " AND D12_ORDATI  = '"+oMovimento:oMovTarefa:GetOrdem()+"'"
	cQuery +=   " AND D12_RHFUNC  = '"+oMovimento:GetRhFunc()+"'"
	cQuery +=   " AND D12_RECFIS  = '"+oMovimento:GetRecFis()+"'"
	cQuery +=   " AND (D12_RECHUM  = ' ' OR D12_RECHUM = '"+__cUserID+"')"
	cQuery +=   " AND D12_STATUS   = '4'"
	cQuery +=   " AND D12.R_E_C_N_O_ <> "+AllTrim(Str(nRecD12))
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)

	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	While (cAliasQry)->(!Eof())
		// Posicionar no registro do D12
		oMovAux2:GoToD12( (cAliasQry)->D12RECNO )
		// Somente se nao for a ultima atividade
		If StaticCall(WMSV001,ChkExecAnt,oMovAux2,nTipoConv,dDataFec,__cUserID,(lReinAuto .And. oMovAux2:GetPrAuto() == "1"))
			AAdd(aLotes,{oMovAux2:oMovPrdLot:GetLoteCtl(),oMovAux2:GetQtdMov(),oMovAux2:GetRecno()})
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())

	aSort(aLotes,,,{|x,y| x[1]<y[1]})
	If Len(aLotes)>0
		VTClear()
		WMSVTCabec(STR0043,.F.,.F.,.T.) // Lotes a separar
		nPos := VTaBrowse(1,0,VTMaxRow()-1,VTMaxCol(),aCab,aLotes,aSize)
		VtRestore(,,,,aTela)
		// Trocar lote selecionado.
		If nPos > 0
			// Trocar atividade
			If nRecD12<>aLotes[nPos,3]
				Begin Transaction
				// Posicionar no registro do D12
				oMovAux2:GoToD12(nRecD12)
				//
				oMovAux2:SetStatus("4")
				oMovAux2:SetDataIni(CtoD(""))
				oMovAux2:SetHoraIni("")
				oMovAux2:UpdateD12()
				// P.E. para manipular o status da D12
				If lDV030SDB
					Execblock("DV030SDB",.F.,.F.,{lCtrlFOk})
				EndIf
				// Posicionar no registro do D12
				oMovAux2:GoToD12(aLotes[nPos,3])
				If oMovAux2:LockD12()
					oMovAux2:SetStatus("3")
					oMovAux2:SetRecHum(__cUserID)
					oMovAux2:SetDataIni(dDataBase)
					oMovAux2:SetHoraIni(Time())
					oMovAux2:UpdateD12()
					// P.E. para manipular o status da D12
					If lDV030SDB
						Execblock("DV030SDB",.F.,.F.,{lCtrlFOk})
					EndIf
					cLoteOri := aLotes[nPos,1]
					nQtdTot  := aLotes[nPos,2]
					WMSVTAviso(WMSV03016,STR0039) // Numero do lote alterado.
					oMovAux2:UnLockD12()
				Else
					DisarmTransaction()
					WMSVTAviso(WMSV03017,STR0040) // Nao foi possivel efetuar a alteracao.
					lRet := .F.
				EndIf
				End Transaction
			EndIf
		Else
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf
Return(lRet)
/*--------------------------------------------------------------------------------
---MntVolume
---Solita codigo do volume
---Alexsande.Correa - 01/04/2015
----------------------------------------------------------------------------------*/
Static Function MntVolume()
Local aTelaAnt    := VTSave(00, 00, VTMaxRow(), VTMaxCol())
Local ckey22      := VTDescKey(22)
Local ckey18       := VTDescKey(18)
Local bkey22      := VTSetKey(22)
Local bkey18      := VTSetKey(18)
	VTSetKey(22,Nil) // Ctrl+V
	VTSetKey(18,Nil) // Ctrl+R

	cVolume := PadR(cVolume,TamSx3("DCV_CODVOL")[1])

	While WmsOpcESC() == 0 .And. !WmsEndDes()
		// 01234567890123456789
		// 0 ______Apanhe_______
		// 1 Informe o Volume
		// 2 V001
		WMSVTCabec(oMovimento:oMovTarefa:GetDesTar(),.F.,.F.,.T.)
		VTKeyBoard(chr(20))
		If Empty(cVolume)
			@ 02,00 VTSay PadR(STR0055, VTMaxCol()) // Informe o Volume
			@ 03,00 VTGet cVolume Picture "@!" Valid Iif(!Empty(cVolume),WmsV081VlV(cVolume,oMovimento:oOrdServ:GetCarga(),oMovimento:oOrdServ:GetDocto(),oMovimento:oMovEndDes:GetArmazem(),oMovimento:oMovEndDes:GetEnder()),.F.)
		Else
			@ 02,00 VTSay PadR(STR0056, VTMaxCol()) // Volume Atual
			@ 03,00 VTSay PadR(cVolume, VTMaxCol())
			@ 04,00 VTSay PadR(STR0055, VTMaxCol()) // Informe o Volume
			@ 05,00 VTGet cVolume Picture "@!" Valid Iif(!Empty(cVolume),WmsV081VlV(cVolume,oMovimento:oOrdServ:GetCarga(),oMovimento:oOrdServ:GetDocto(),oMovimento:oMovEndDes:GetArmazem(),oMovimento:oMovEndDes:GetEnder()),.F.)
		EndIf
		VTRead
		If (VTLastKey()==27)
			WmsCtrlESC()
			Loop
		EndIf
		Exit
	EndDo
	VTRestore(00, 00, VTMaxRow(), VTMaxCol(), aTelaAnt)
	// Restaura Tecla
	VTSetKey(22,bKey22, cKey22)
	VTSetKey(18,bKey18, ckey18)
Return

//---------------------------------------------------------
/*/{Protheus.doc} WMSV030ASC
Ajusta quantidade movimento
@author felipe.m
@since 26/05/2015
@version 1.0
@param ltarAtual, Logico, (Atualização por tarefa)
@param lQtdMaior, Logico, (Consideração de quantidade maior que a original)
@param nQtdDif, Numerico, (Quantidade de diferença quando a original)
@obs É necessário instânciar a classe de movimentos serviço
armazém como oMovimento ja carregado antes de chamar a função.
/*/
//---------------------------------------------------------
Function WMSV030ASC(lTarAtual, nQtdOrig, nQtdMvto)
Local lRet      := .T.
Local cQuery    := ""
Local cAliasD12 := GetNextAlias()
Local oMovAux1  := WMSDTCMovimentosServicoArmazem():New()
Local oRelacMov := WMSDTCRelacionamentoMovimentosServicoArmazem():New()
	cQuery := "SELECT D12.R_E_C_N_O_ RECNOD12"
	cQuery += " FROM "+RetSqlName('D12')+" D12"
	cQuery += " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_DOC = '"+oMovimento:oOrdServ:GetDocto()+"'"
	cQuery +=   " AND D12.D12_SERIE = '"+oMovimento:oOrdServ:GetSerie()+"'"
	cQuery +=   " AND D12.D12_CLIFOR = '"+oMovimento:oOrdServ:GetCliFor()+"'"
	cQuery +=   " AND D12.D12_LOJA = '"+oMovimento:oOrdServ:GetLoja()+"'"
	cQuery +=   " AND D12.D12_PRODUT = '"+oMovimento:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D12.D12_SERVIC = '"+oMovimento:oMovServic:GetServico()+"'"
	cQuery +=   " AND D12.D12_LOTECT = '"+oMovimento:oMovPrdLot:GetLoteCtl()+"'"
	cQuery +=   " AND D12.D12_NUMLOT = '"+oMovimento:oMovPrdLot:GetNumLote()+"'"
	If lTarAtual
		cQuery +=   " AND D12.D12_TAREFA = '"+oMovimento:oMovServic:GetTarefa()+"'"
		cQuery +=   " AND D12.D12_IDMOV = '"+oMovimento:GetIdMovto()+"'"
	Else
		cQuery +=   " AND D12.D12_ORDTAR > '"+oMovimento:oMovServic:GetOrdem()+"'"
	EndIf
	cQuery +=   " AND D12.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	// Subtrai quantidade cortada do D12
	While (cAliasD12)->(!Eof())
		oMovAux1:GoToD12((cAliasD12)->RECNOD12)
		oMovAux1:SetQtdMov(oMovAux1:GetQtdMov() + (nQtdMvto-nQtdOrig))
		// Se zerar estorna o registro do D12
		If QtdComp(oMovAux1:GetQtdMov()) <= QtdComp(0)
			oMovAux1:SetStatus('0')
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
/*/{Protheus.doc} WMSV030ALP
Atualiza liberação do pedido
@author felipe.m
@since 26/05/2015
@version 1.0
@obs É necessário instânciar a classe de movimentos serviço
armazém como oMovimento ja carregado antes de chamar a função.
/*/
//---------------------------------------------------------
Function WMSV030ALP(nQtdOrig,nQtdMvto)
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
		cQuery += " WHERE C9_FILIAL = '"+xFilial("SC9")+"'"
		cQuery +=   " AND C9_IDDCF = '"+oMovimento:GetIdDCF()+"' "
		cQuery +=   " AND C9_BLWMS = '01'"
		cQuery +=   " AND C9_BLEST = '  '"
		cQuery +=   " AND C9_BLCRED = '  '"
		cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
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
				cQuery := "SELECT SUM(C9_QTDLIB) SUM_QTDLIB "
				cQuery +=  " FROM "+RetSqlName("SC9")+" SC9 "
				cQuery += " WHERE C9_FILIAL = '"+xFilial("SC9")+"'"
				cQuery +=   " AND C9_PEDIDO = '"+SC9->C9_PEDIDO+"' "
				cQuery +=   " AND C9_ITEM   = '"+SC9->C9_ITEM+"'"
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
/*/{Protheus.doc} WMSV030ATM
(long_description)
@author felipe.m
@since 26/05/2015
@version 1.0
@param nQtd, numérico, (Quantidade que será somada ou subtraída; para subtrair, passa valor negativo(-))
@obs É necessário instânciar a classe de movimentos serviço
armazém como oMovimento ja carregado antes de chamar a função.
/*/
//---------------------------------------------------------
Function WMSV030ATM(nQtdOrig, nQtdMvto)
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
			If !lRet
				oMovimento:cErro := oConExpItem:GetErro()
			EndIf
		EndIf
	EndIf
Return lRet