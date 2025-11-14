#INCLUDE "PROTHEUS.CH" 
#INCLUDE "WMSXFUNE.CH"

#DEFINE CLRF  CHR(13)+CHR(10)
#DEFINE WMSXFUNE01 "WMSXFUNE01"
#DEFINE WMSXFUNE02 "WMSXFUNE02"
#DEFINE WMSXFUNE03 "WMSXFUNE03"
#DEFINE WMSXFUNE04 "WMSXFUNE04"
#DEFINE WMSXFUNE05 "WMSXFUNE05"
#DEFINE WMSXFUNE06 "WMSXFUNE06"
#DEFINE WMSXFUNE07 "WMSXFUNE07"
#DEFINE WMSXFUNE08 "WMSXFUNE08"
#DEFINE WMSXFUNE09 "WMSXFUNE09"
#DEFINE WMSXFUNE10 "WMSXFUNE10"
#DEFINE WMSXFUNE11 "WMSXFUNE11"
#DEFINE WMSXFUNE12 "WMSXFUNE12"
#DEFINE WMSXFUNE13 "WMSXFUNE13"
#DEFINE WMSXFUNE14 "WMSXFUNE14"
#DEFINE WMSXFUNE15 "WMSXFUNE15"
#DEFINE WMSXFUNE16 "WMSXFUNE16"
#DEFINE WMSXFUNE17 "WMSXFUNE17"
#DEFINE WMSXFUNE18 "WMSXFUNE18"
#DEFINE WMSXFUNE19 "WMSXFUNE19"
#DEFINE WMSXFUNE20 "WMSXFUNE20"
#DEFINE WMSXFUNE21 "WMSXFUNE21"
#DEFINE WMSXFUNE22 "WMSXFUNE22"
#DEFINE WMSXFUNE23 "WMSXFUNE23"
#DEFINE WMSXFUNE24 "WMSXFUNE24"

/*-----------------------------------------------------------------------------
Valida a integração da entrada de notas fiscais com WMS
Efetua validações com base no cabeçalho das notas fiscais
-----------------------------------------------------------------------------*/
Function WmsAvalSF1(cAcao,cAliasSF1,oOrdServ)
Local lRet       := .T.
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local lAuto      := (Val(SuperGetMV("MV_WMSDPCA",.F.,'0')) > 0)
Local oRegraConv := Nil
Local oOrdSerExe := Nil
Local oDistrib   := Nil
Local nX         := 0

Default cAcao     := "1"
Default cAliasSF1 := "SF1"

/*
cAcao -> 1 - Classificação de NF
		 2 - Estorno de Classificação
		 3 - Alteração de NF
		 4 - Exclusão de NF
		 5 - Processamento das regras WMS
		 6 - Distribuição automatica prenota com pedido de compra
		 7 - Cancelamento da distribuição automática prenota
*/
	If cAcao $ "1|2|3|4" //-- Validações da nota fiscal
		lRet := WmsChkDCW(cAcao,(cAliasSF1)->F1_DOC,(cAliasSF1)->F1_SERIE,(cAliasSF1)->F1_FORNECE,(cAliasSF1)->F1_LOJA)
		If lRet .And. cAcao != "2" .And. lWmsNew
			lRet := WmsChkD07(cAcao,(cAliasSF1)->F1_DOC,(cAliasSF1)->F1_SERIE,(cAliasSF1)->F1_FORNECE,(cAliasSF1)->F1_LOJA)
		EndIf
	ElseIf cAcao == "5" //-- Processamento das regras WMS referentes as ordens de serviço do documento
		If !lWmsNew
			If Type("aOrdServ") == "A"
				For nX := 1 To Len(aOrdServ)
					DCF->(DbGoTo(aOrdServ[nX]))
					WmsExeDCF('1')
				Next nX
			EndIf
			WmsExeDCF('2')
		Else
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
	ElseIf cAcao == "6" //-- Distribuição automatica prenota com pedido de compra
		If lWmsNew .And. lAuto
			oDistrib := WMSDTCDistribuicaoProdutosPedidosItens():New()
			lRet := oDistrib:MntDisAuto(SF1->(Recno()))
		EndIf
	ElseIf cAcao == "7"
		If lWmsNew .And. lAuto
			oDistrib := WMSDTCDistribuicaoProdutosPedidosItens():New()
			lRet := oDistrib:CancelDist(SF1->(Recno()))
		EndIf
	EndIf
Return lRet

/*-----------------------------------------------------------------------------
Valida a integração da entrada de notas fiscais com WMS
Efetua validações com base nos itens das notas fiscais
Pode efetuar a validação pelo Alias posicionado, ou pelo Array passado
-----------------------------------------------------------------------------*/
Function WmsAvalSD1(cAcao,cAliasSD1,aCols,nPos,aHeader,oOrdServ,lPreNota)
Local aAreaAnt   := GetArea()
Local aAreaDC5   := {}
Local aAreaSBE   := {}
Local aAreaDC8   := {}
Local aAreaSB5   := {}
Local cProduto   := ""
Local cArmazem   := ""
Local cServico   := ""
Local cEndereco  := ""
Local cCampos    := ""
Local cQuery     := ""
Local cAliasDC5  := ""
Local nPosProd   := 0
Local nPosArmz   := 0
Local nPosServ   := 0
Local nPosEnd    := 0
Local nPosStSv   := 0
Local nPosRegWMS := 0
Local lRet       := .T.
Local lAchou     := .F.
Local lWmsNew    := SuperGetMV("MV_WMSNEW",.F.,.F.)
Local lConfServ  := .F.
Local oServico   := Nil
Local nPosDCF    := 0
Local cFunExe    := ""
Local cMensagem  := ""
Local aMensagem  := {}

Default cAcao     := "1"
Default cAliasSD1 := "SD1"
Default aCols     := {}
Default nPos      := 1
Default aHeader   := {}
Default lPreNota  := .F.

	If Type("l103Class")=="U"
		Private l103Class := .F.
	EndIf

	If cAcao == "1" //-- Validações da LinhaOK na digitação de documentos de entrada

		nPosProd := aScan(aHeader,{|x|Alltrim(x[2])=='D1_COD'})
		cProduto := Iif(nPosProd>0,aCols[nPos,nPosProd],CriaVar('D1_COD', .F.))

		If IntWMS(cProduto)

			nPosArmz   := aScan(aHeader,{|x|Alltrim(x[2])=='D1_LOCAL'})
			nPosServ   := aScan(aHeader,{|x|Alltrim(x[2])=='D1_SERVIC'})
			nPosEnd    := aScan(aHeader,{|x|Alltrim(x[2])=='D1_ENDER'})

			aAreaDC5 := DC5->(GetArea())
			aAreaSBE := SBE->(GetArea())
			aAreaDC8 := DC8->(GetArea())

			cServico  := Iif(nPosServ>0,aCols[nPos,nPosServ],CriaVar('D1_SERVIC', .F.))
			cArmazem  := Iif(nPosArmz>0,aCols[nPos,nPosArmz],CriaVar('D1_LOCAL' , .F.))
			cEndereco := Iif(nPosEnd >0,aCols[nPos,nPosEnd] ,CriaVar('D1_ENDER' , .F.))

			If lWmsNew .And. !lPreNota
				If IntWMS(cProduto)
					If Empty(cServico)
						WmsMessage(STR0001,WMSXFUNE01,,,,STR0002) //'Campo "Serviço WMS" não informado.'###"Produtos que possuem controle de WMS devem ter o campo serviço informado."
						lRet := .F.
					EndIf
				EndIf
			EndIf

			//-- Valida se os campos obrigatório para o WMS forma informados
			If lRet .And. !Empty(cServico)
				If Empty(cArmazem) .Or. Empty(cEndereco)
					cCampos := Iif(Empty(cArmazem),AllTrim(RetTitle('D1_LOCAL')),'')
					cCampos += Iif(Empty(cEndereco),Iif(!Empty(cCampos),', ','')+AllTrim(RetTitle('D1_ENDER')),'')
					WmsMessage(WmsFmtMsg(STR0003,{{"[VAR01]",cCampos}}),WMSXFUNE02,,,,STR0004) //"Os campos [VAR01] devem ser preenchidos quando se utiliza a integração com o módulo de WMS."###"Informe os campos para integração com o módulo WMS."
					lRet := .F.
				EndIf
				If lRet
					//-- Valida o serviço digitado, que deve ser do tipo "Entrada"
					DbSelectArea('DC5')
					DC5->(DbSetOrder(1))
					If !(DC5->(DbSeek(xFilial('DC5')+cServico, .F.)) .And. DC5->DC5_TIPO=='1')
						WmsMessage(STR0005,WMSXFUNE03,,,,STR0006) //"Tipo de serviço WMS inválido."###'Somente serviços WMS do tipo "Entrada" podem ser utilizados.'
						lRet := .F.
					EndIf
					//- Valida o Servico digitado na pre-nota, que deve ser de Conferencia.
					If lRet .And. lPreNota
						//-- Verifica se o servico eh de conferencia
						If lWmsNew
							cQuery := " SELECT DC5.DC5_OPERAC"
							cQuery +=   " FROM "+RetSqlName('DC5')+" DC5"
							cQuery +=  " WHERE DC5.DC5_FILIAL = '"+xFilial('DC5')+"'"
							cQuery +=    " AND DC5.DC5_SERVIC = '"+cServico+"'"
							cQuery +=    " AND DC5.DC5_OPERAC IN ('1','2','3','4','5')"
							cQuery +=    " AND DC5.D_E_L_E_T_ = ' '"
							cQuery := ChangeQuery(cQuery)
							cAliasDC5 := GetNextAlias()
							DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDC5,.F.,.T.)
							If (cAliasDC5)->(!EoF())
								WmsMessage(STR0005,WMSXFUNE04,,,,STR0038) //"Tipo de serviço WMS inválido."###'Informe um serviço WMS que possua somente a tarefa de "Conferência".
								lRet := .F.
							EndIf
							(cAliasDC5)->(dbCloseArea())
						Else
							SX5->(DbSetOrder(1))
							If SX5->(MsSeek(xFilial('SX5')+'L6'+DC5->DC5_FUNEXE))
								cFunExe := Upper(SX5->(X5Descri()))
								//-- Valida o Servico digitado na pre-nota, que deve ser de Conferencia.
								If !("DLCONFEREN" $ cFunExe .Or. "DLCONFENT" $ cFunExe .Or. (SubStr(cFunExe, 1, 2) == 'U_'))
									WmsMessage(STR0005,WMSXFUNE17,,,,STR0007) //"Tipo de serviço WMS inválido."###'Somente serviços WMS de "Conferência" podem ser utilizados.'
									lRet := .F.
								EndIf
							EndIf
						EndIf
					EndIf
					If lRet .And. lWmsNew
						//Avalia produto componente
						lRet := WmsAvalCmp(cProduto)
					EndIf
				EndIf
			EndIf

			//-- Valida se o Endereco digitado possui Estrutura "BOX/DOCA"
			If lRet .And. !Empty(cArmazem) .And. !Empty(cEndereco)
				DbSelectArea('SBE')
				SBE->(DbSetOrder(7))
				If !SBE->(DbSeek(xFilial('SBE')+cArmazem+cEndereco, .F.))
					WmsMessage(WmsFmtMsg(STR0008,{{"[VAR01]",cEndereco},{"[VAR02]",cArmazem}}),WMSXFUNE05,,,,STR0009) //"Endereço [VAR01] não cadastrado para o armazém [VAR02]."###"Verifique o cadastro de endereços (SBE)."
					cEndereco := CriaVar('D1_ENDER' , .F.)
					lRet := .F.
				Else
					DbSelectArea('DC8')
					DC8->(DbSetOrder(1))
					If !DC8->(DbSeek(xFilial('DC8')+SBE->BE_ESTFIS, .F.))
						WmsMessage(WmsFmtMsg(STR0010,{{"[VAR01]",SBE->BE_ESTFIS},{"[VAR02]",cEndereco}}),WMSXFUNE06,,,,STR0009) //"Estrutura física [VAR01] cadastrada para o endereço [VAR02] não cadastrada."###"Verifique o cadastro de endereços (SBE)."
						lRet := .F.
					Else
						If DC8->DC8_TPESTR != '5'
							WmsMessage(WmsFmtMsg(STR0011,{{"[VAR01]",SBE->BE_ESTFIS},{"[VAR02]",cEndereco}}),WMSXFUNE07,,,,STR0012) //"Tipo da estrutura física [VAR01] cadastrada para o endereço [VAR02] inválido."###"Somente endereços pertencentes a estruturas físicas do tipo BOX/DOCA podem ser utilizados."
							lRet := .F.
						EndIf
					EndIf
				EndIf
				If lRet
					If SBE->BE_STATUS == '3'
						 WmsMessage(WmsFmtMsg(STR0028,{{"[VAR01]",cEndereco}})) // O endereço origem [VAR01] está bloqueado.
						 lRet := .F.
					ElseIf SBE->BE_STATUS == '4'
						 WmsMessage(WmsFmtMsg(STR0029,{{"[VAR01]",cEndereco}})) // Endereço destino [VAR01] está com bloqueio de entrada.
						 lRet := .F.
					ElseIf SBE->BE_STATUS == '6'
						 WmsMessage(WmsFmtMsg(STR0030,{{"[VAR01]",cEndereco}})) // Endereço destino [VAR01] está com bloqueio de inventário.
						 lRet := .F.
					EndIf
				EndIf
			EndIf

			//-- Para os itens que foram distribuidos pelo WMS, força ser informado um serviço de cross-docking
			If lRet .And. lWmsNew .And. IsInCallStack("MATA103") .AND. l103Class .AND. nPos <= Len(aColsOrig) .And. !Empty(aCols)
				lRet := WMSVldD07(1,aCols,nPos,aHeader)
			EndIf

			RestArea(aAreaDC8)
			RestArea(aAreaSBE)
			RestArea(aAreaDC5)

		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando se tratar de Pre-Nota, e apenas quando o serviço for de conferencia, apaga os         ³
	//³ campos referentes ao servico de WMS apos a execucao, permitindo que o servico (enderecamento)³
	//³ seja informado apos classificacao                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cAcao == "2" //-- Preenchimento dos dados do aCols quando classificação da nota fiscal

		nPosProd := aScan(aHeader,{|x|AllTrim(x[2])=='D1_COD'})
		cProduto := Iif(nPosProd>0,aCols[nPos,nPosProd],CriaVar('D1_COD', .F.))

		If IntWMS(cProduto)

			aAreaSB5 := SB5->(GetArea())
			nPosArmz   := aScan(aHeader,{|x|AllTrim(x[2])=='D1_LOCAL'})
			nPosServ   := aScan(aHeader,{|x|AllTrim(x[2])=='D1_SERVIC'})
			nPosStSv   := aScan(aHeader,{|x|AllTrim(x[2])=='D1_STSERV'})
			nPosEnd    := aScan(aHeader,{|x|AllTrim(x[2])=='D1_ENDER' })
			nPosRegWMS := aScan(aHeader,{|x|AllTrim(x[2])=='D1_REGWMS'})

			dbSelectArea("SB5")
			SB5->(dbSetOrder(1))
			SB5->(dbSeek(xFilial("SB5")+cProduto))

			//-- Busca o tipo da função do serviço que está cadastrado
			If nPosServ > 0
				aAreaDC5 := DC5->(GetArea())
				If !Empty(aCols[nPos,nPosServ])
					cServico  := aCols[nPos,nPosServ]
					cEndereco := aCols[nPos][nPosEnd]
					//-- Verifica se o servico eh de conferencia
					DbSelectArea('DC5')
					DC5->(dbSetOrder(1))
					DC5->(dbSeek(xFilial('DC5')+cServico))
					If !lWmsNew
						DbSelectArea('SX5')
						SX5->(DbSetOrder(1))
						SX5->(DbSeek(xFilial('SX5')+'L6'+DC5->DC5_FUNEXE))
						If 'DLCONFEREN' $ AllTrim(Upper(SX5->(X5Descri()))) .Or.;
							'DLCONFENT'  $ AllTrim(Upper(SX5->(X5Descri())))
							lConfServ := .T.
						EndIf
					Else
						If DC5->DC5_OPERAC $ "6|7|"
							lConfServ := .T.
						EndIf
					EndIf
					If lConfServ
						If Empty(cServico) .And. SB5->(FieldPos("B5_SERVENT")) > 0
							aCols[nPos][nPosServ] := SB5->B5_SERVENT
						EndIf
						If Empty(cEndereco) .And. SB5->(FieldPos("B5_ENDENT")) > 0
							aCols[nPos][nPosEnd] := SB5->B5_ENDENT
						EndIf
						If Empty(aCols[nPos,nPosStSv])
							aCols[nPos,nPosStSv] := CriaVar('D1_STSERV', .T.) //-- Neste caso SEMPRE deixa o servico com status de NAO EXECUTADO
						EndIf
						If Empty(aCols[nPos,nPosRegWMS]) 
							aCols[nPos,nPosRegWMS] := CriaVar('D1_REGWMS', .T.)
						EndIf
					EndIf
				Else
					If SB5->(FieldPos("B5_SERVENT")) > 0
						aCols[nPos][nPosServ] := SB5->B5_SERVENT
					EndIf
					If SB5->(FieldPos("B5_ENDENT")) > 0
						aCols[nPos][nPosEnd] := SB5->B5_ENDENT
					EndIf
					aCols[nPos,nPosStSv  ] := CriaVar('D1_STSERV', .T.) //-- Neste caso SEMPRE deixa o servico com status de NAO EXECUTADO
					aCols[nPos,nPosRegWMS] := CriaVar('D1_REGWMS', .T.)
				EndIf
				//-- Valida se o Endereco digitado possui Estrutura "BOX/DOCA"
				If lRet .And. !Empty(aCols[nPos,nPosArmz]) .And. !Empty(aCols[nPos][nPosEnd] )
					DbSelectArea('SBE')
					SBE->(DbSetOrder(7))
					If !SBE->(DbSeek(xFilial('SBE')+aCols[nPos,nPosArmz]+aCols[nPos][nPosEnd], .F.))
						WmsMessage(WmsFmtMsg(STR0008,{{"[VAR01]",aCols[nPos][nPosEnd]},{"[VAR02]",aCols[nPos,nPosArmz]}}),WMSXFUNE18,,,,STR0009) //"Endereço [VAR01] não cadastrado para o armazém [VAR02]."###"Verifique o cadastro de endereços (SBE)."
						aCols[nPos][nPosEnd] := CriaVar('D1_ENDER' , .F.)
						lRet := .F.
					Else
						DbSelectArea('DC8')
						DC8->(DbSetOrder(1))
						If !DC8->(DbSeek(xFilial('DC8')+SBE->BE_ESTFIS, .F.))
							WmsMessage(WmsFmtMsg(STR0010,{{"[VAR01]",SBE->BE_ESTFIS},{"[VAR02]",aCols[nPos][nPosEnd]}}),WMSXFUNE19,,,,STR0009) //"Estrutura física [VAR01] cadastrada para o endereço [VAR02] não cadastrada."###"Verifique o cadastro de endereços (SBE)."
							lRet := .F.
						Else
							If DC8->DC8_TPESTR != '5'
								WmsMessage(WmsFmtMsg(STR0011,{{"[VAR01]",SBE->BE_ESTFIS},{"[VAR02]",aCols[nPos][nPosEnd]}}),WMSXFUNE20,,,,STR0012) //"Tipo da estrutura física [VAR01] cadastrada para o endereço [VAR02] inválido."###"Somente endereços pertencentes a estruturas físicas do tipo BOX/DOCA podem ser utilizados."
								lRet := .F.
							EndIf
						EndIf
					EndIf
				EndIf
				If ExistBlock("WMS103PN")
					If !Execblock("WMS103PN",.F.,.F.,)
						lRet := .F.
					EndIf
				EndIf
				RestArea(aAreaDC5)
			EndIf
			RestArea(aAreaSB5)

		EndIf

	ElseIf cAcao == "3" //-- Validação para efetuar a classificação da nota fiscal
		//-- Impede a classif. da PreNota com Servico de WMS conferencia pendente
		If IntWMS((cAliasSD1)->D1_COD) .And. !Empty((cAliasSD1)->D1_SERVIC)
			If lWmsNew
				If SD1->(FieldPos("D1_IDDCF")) > 0
					If !Empty((cAliasSD1)->D1_IDDCF)
						oOrdServ := WMSDTCOrdemServico():New()
						oOrdServ:SetIdDCF((cAliasSD1)->D1_IDDCF)
						If oOrdServ:LoadData()
							If oOrdServ:GetStServ() $ "12"
								lRet := .F.
							ElseIf oOrdServ:HaveMovD12('3')
								lRet := .F.
							EndIf
							If !lRet
								WmsMessage(STR0013,WMSXFUNE14,,,,STR0014) //"Documento não pode ser classificado porque possui serviços de conferência WMS pendentes."###"Finalize o processo de conferência do WMS ou estorne e exclua estes serviços."
							EndIf
						EndIf
					EndIf
				Else
					MsgStop(STR0015,"SIGAWMS") //"Novo controle WMS ativo e há atualizações de dicionário pendentes! Verifique."
					lRet := .F.
				EndIf
			Else
				If WmsChkDCF("SD1",,,(cAliasSD1)->D1_SERVIC,,,SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA,;
					(cAliasSD1)->D1_LOCAL,(cAliasSD1)->D1_COD,(cAliasSD1)->D1_LOTECTL,(cAliasSD1)->D1_NUMLOTE,(cAliasSD1)->D1_NUMSEQ,Iif(SD1->(FieldPos("D1_IDDCF"))>0,(cAliasSD1)->D1_IDDCF,""))
					If DCF->DCF_STSERV $ "12"
						lRet := .F.
					ElseIf WmsChkSDB('3')
						lRet := .F.
					EndIf
					If !lRet
						WmsMessage(STR0013,WMSXFUNE24,,,,STR0014) //"Documento não pode ser classificado porque possui serviços de conferência WMS pendentes."###"Finalize o processo de conferência do WMS ou estorne e exclua estes serviços."
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf cAcao == "4" //-- Estorno do serviço relacionado no WMS
		If IntWMS((cAliasSD1)->D1_COD) .And. !Empty((cAliasSD1)->D1_SERVIC)
			If !lWmsNew
				WmsDelDCF('1','SD1')
			Else
				oOrdServ := WMSDTCOrdemServicoDelete():New()
				oOrdServ:SetIdDCF(SD1->D1_IDDCF)
				If oOrdServ:LoadData()
					oOrdServ:DeleteDCF()
				EndIf
			EndIf
		EndIf
	ElseIf cAcao == "5" //-- Geração da ordem de serviço WMS
		If IntWMS(SD1->D1_COD) .And. SD1->D1_QUANT > 0
			If lWmsNew
				//-- Somente cria a ordem de serviço na primeira vez
				If oOrdServ == Nil
					oOrdServ := WMSDTCOrdemServicoCreate():New()
				EndIf
				oOrdServ:SetNumSeq(SD1->D1_NUMSEQ)
				oOrdServ:SetOrigem('SD1')
				oOrdServ:CreateDCF()
			Else
				//-- Somente na pré-nota que gera a OS neste momento
				If lPreNota
					nPosServ := aScan(aHeader,{|x|Alltrim(x[2])=='D1_SERVIC'})
					WmsCriaDCF('SD1',,,,@nPosDCF )
					If !Empty(nPosDCF) .And. WmsVldSrv('4',aCols[nPos, nPosServ])
						DCF->(MsGoTo(nPosDCF))
						WmsExeDCF('1',.F.)
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf cAcao $ "6|7" //-- Validação da exclusão de uma pre-nota
		If IntWMS((cAliasSD1)->D1_COD)
			If lWmsNew
				If SD1->(FieldPos("D1_IDDCF")) > 0
					oOrdServ := WMSDTCOrdemServicoDelete():New()
					oOrdServ:SetIdDCF((cAliasSD1)->D1_IDDCF)
					If oOrdServ:LoadData()
						//-- Se for pré-nota, só checa se a conferência não está em andamento
						If lPreNota
							If oOrdServ:GetStServ() == "3" .And. oOrdServ:HaveMovD12('3')
								WmsMessage(WmsFmtMsg(STR0016,{{"[VAR01]",Iif(cAcao=="6",STR0031,STR0032)}}),WMSXFUNE08,,,,STR0017) //"Documento não pode ser [VAR01] porque possui serviços de conferência WMS pendentes."##"alterado"##"excluído"##"Finalize o processo de conferência do WMS ou estorne e exclua estes serviços."
								lRet := .F.
							EndIf
						Else
							If !oOrdServ:CanDelete()
								cMensagem := WmsFmtMsg(STR0018,{{"[VAR01]",Iif(cAcao=="6",STR0031,STR0032)}}) //"Documento não pode ser [VAR01]. Possui serviços de WMS. "##"alterado"##"excluído"
								aMensagem := StrTokArr (oOrdServ:GetErro(), CLRF )
								AEval(aMensagem, {|x| cMensagem += x + " " },2,Len(aMensagem)-2)
								WmsMessage(cMensagem,WMSXFUNE09,,,,STR0019) //"Estorne os serviços WMS manualmente antes deste processo."
								lRet := .F.
							EndIf
						EndIf
					EndIf
				Else
					MsgStop(STR0015,"SIGAWMS") //"Novo controle WMS ativo e há atualizações de dicionário pendentes! Verifique."
					lRet := .F.
				EndIf
			Else
				If WmsChkDCF("SD1",,,(cAliasSD1)->D1_SERVIC,'3',,(cAliasSD1)->D1_DOC,(cAliasSD1)->D1_SERIE,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA,(cAliasSD1)->D1_LOCAL,(cAliasSD1)->D1_COD,(cAliasSD1)->D1_LOTECTL,(cAliasSD1)->D1_NUMLOTE,(cAliasSD1)->D1_NUMSEQ,Iif((cAliasSD1)->(FieldPos("D1_IDDCF"))>0,(cAliasSD1)->D1_IDDCF,""))
					//-- Se for pré-nota, só checa se a conferência não está em andamento
					If lPreNota
						If WmsChkSDB('3')
							WmsMessage(WmsFmtMsg(STR0016,{{"[VAR01]",Iif(cAcao=="6",STR0031,STR0032)}}),WMSXFUNE21,,,,STR0017) //"Documento não pode ser [VAR01] porque possui serviços de conferência WMS pendentes."##"alterado"##"excluído"##"Finalize o processo de conferência do WMS ou estorne e exclua estes serviços."
							lRet := .F.
						EndIf
					Else
						If !WmsAvalDCF("2",,.F.)
							cMensagem := WmsFmtMsg(STR0018,{{"[VAR01]",Iif(cAcao=="6",STR0031,STR0032)}}) //"Documento não pode ser [VAR01]. Possui serviços de WMS. "##"alterado"##"excluído"
							aMensagem := StrTokArr (WmsLastMsg(), CLRF )
							AEval(aMensagem, {|x| cMensagem += x + " " },2,Len(aMensagem)-2)
							WmsMessage(cMensagem,WMSXFUNE22,,,,STR0019) //"Estorne os serviços WMS manualmente antes deste processo."
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf 
	EndIf

RestArea(aAreaAnt)
Return lRet

//--------------------------------------------------------------
/*/{Protheus.doc} WmsChkDCW
Verifica se existe conferência de recebimento não iniciada ou em andamento para a nota

@author  Guilherme Alexandre Metzger
@version P11
@Since   23/06/2014
/*/
//--------------------------------------------------------------
Function WmsChkDCW(cAcao,cDocumento,cSerie,cFornecedor,cLoja)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasDCW := ""
Local lRet      := .T.
Local cAcaoNota := ""

	If !AliasIndic("DCX")
		Return lRet
	EndIf

	If cAcao $ "1|2|3|4"
		cQuery := "SELECT DCW_EMBARQ, DCW_SITEMB"
		cQuery +=  " FROM "+RetSqlName('DCX')+" DCX, "+RetSqlName('DCW')+" DCW"
		cQuery += " WHERE DCX_FILIAL = '"+xFilial('DCX')+"'"
		cQuery +=   " AND DCX_DOC    = '"+cDocumento+"'"
		cQuery +=   " AND DCX_SERIE  = '"+cSerie+"'"
		cQuery +=   " AND DCX_FORNEC = '"+cFornecedor+"'"
		cQuery +=   " AND DCX_LOJA   = '"+cLoja+"'"
		cQuery +=   " AND DCW_FILIAL = '"+xFilial('DCW')+"'"
		cQuery +=   " AND DCW_EMBARQ = DCX_EMBARQ"
		cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
		cQuery +=   " AND DCW.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCW := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCW,.F.,.T.)

		If (cAliasDCW)->(!Eof())
			If cAcao == "4" //-- Exclusão
				WmsMessage(WmsFmtMsg(STR0020,{{"[VAR01]",(cAliasDCW)->DCW_EMBARQ}}),WMSXFUNE10,,,,STR0021) //"Documento não pode ser excluído porque está vinculado ao processo de conferência [VAR01] no WMS."###"Retire o documento da conferência ou exclua o processo de conferência no WMS."
				lRet := .F.
			Else
				If cAcao == '3' .Or. (cAcao $ '1|2|'.And. !((cAliasDCW)->DCW_SITEMB $ '6|7'))
					cAcaoNota := Iif(cAcao=="1",STR0033,Iif(cAcao=="2",STR0034,STR0031)) // classificado // estornado a classificação
					WmsMessage(WmsFmtMsg(STR0022,{{"[VAR01]",(cAliasDCW)->DCW_EMBARQ},{"[VAR02]",cAcaoNota}}),WMSXFUNE11,,,,STR0023) // Documento não pode ser [VAR02] porque está vinculado ao processo de conferência [VAR01] no WMS que está em 'Aberto'. // alterado
					lRet := .F.
				EndIf
			EndIf
		EndIf
		(cAliasDCW)->(DbCloseArea())
  EndIf

RestArea(aAreaAnt)
Return lRet

/*-----------------------------------------------------------------------------
Valida a a distribuição de uma nota fiscal de entrada
Efetua validações com base no cabeçalho das notas fiscais
-----------------------------------------------------------------------------*/
Function WmsChkD07(cAcao,cDocumento,cSerie,cFornecedor,cLoja)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasD06 := ""
Local lRet      := .T.

	If !AliasIndic("D07")
		Return lRet
	EndIf

	If cAcao $ "1|2|3|4"
		cQuery := "SELECT D06_CODDIS, D06_SITDIS"
		cQuery +=  " FROM "+RetSqlName('D07')+" D07, "+RetSqlName('D06')+" D06"
		cQuery += " WHERE D07_FILIAL = '"+xFilial('D07')+"'"
		cQuery +=   " AND D07_DOC    = '"+cDocumento+"'"
		cQuery +=   " AND D07_SERIE  = '"+cSerie+"'"
		cQuery +=   " AND D07_FORNEC = '"+cFornecedor+"'"
		cQuery +=   " AND D07_LOJA   = '"+cLoja+"'"
		cQuery +=   " AND D06_FILIAL = '"+xFilial('D06')+"'"
		cQuery +=   " AND D06_CODDIS = D07_CODDIS"
		cQuery +=   " AND D06_SITDIS <> '3'"
		cQuery +=   " AND D07.D_E_L_E_T_ = ' '"
		cQuery +=   " AND D06.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD06 := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD06,.F.,.T.)

		If (cAliasD06)->(!Eof())
			If cAcao == "4" //-- Exclusão da NF
				WmsMessage(WmsFmtMsg(STR0024,{{"[VAR01]",(cAliasD06)->D06_CODDIS},{"[VAR02]",STR0032}}),WMSXFUNE13,,,,STR0025) // Documento não pode ser [VAR02] porque está vinculado ao processo de distribuição [VAR01] no WMS."##"excluído"##"É necessário primeiro desvincular o documento da distribuição no WMS.
				lRet := .F.
			Else
				If cAcao == "1" //-- Classificação da NF
					If (cAliasD06)->D06_SITDIS == "1"
						WmsMessage(WmsFmtMsg(STR0026,{{"[VAR01]",(cAliasD06)->D06_CODDIS}}),WMSXFUNE12,,,,STR0027) //"Documento não pode ser classificado porque está vinculado ao processo de distribuição [VAR01] no WMS que está em 'Aberto'."###"Para classificar este documento é preciso que a montagem da distribuição esteja 'Distribuída' acionando a opção 'Manutenção' da rotina (WMSA325)."
						lRet := .F.
					EndIf
				Else //-- Alteração da NF
					If (cAliasD06)->D06_SITDIS != "3"
						WmsMessage(WmsFmtMsg(STR0024,{{"[VAR01]",(cAliasD06)->D06_CODDIS},{"[VAR02]",STR0031}}),WMSXFUNE23,,,,STR0025) // Documento não pode ser [VAR02] porque está vinculado ao processo de distribuição [VAR01] no WMS."##"alterado"##"É necessário primeiro desvincular o documento da distribuição no WMS.
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
		(cAliasD06)->(DbCloseArea())
	EndIf
RestArea(aAreaAnt)
Return lRet
/*-----------------------------------------------------------------------------
Valida produtos componentes, verifica rastro, controle de endereço e controle WMS.
-----------------------------------------------------------------------------*/
Function WmsAvalCmp(cPai)
Local lRet        := .T.
Local lRastroPai  := Rastro(cPai) 
Local cComponente := " "

	dbSelectArea('D11')
	D11->(dbSetOrder(1)) //D11_FILIAL+D11_PRODUT+D11_PRDORI+D11_PRDCMP
	
	If dbSeek(xFilial('D11')+cPai)
		While D11->(!EoF()) .And. D11->D11_FILIAL == xFilial('D11') .And. D11->D11_PRODUT == cPai
			cComponente := D11->D11_PRDCMP
			If IntWms(cComponente)
				If lRastroPai != Rastro(cComponente)
					WmsMessage(STR0035,WMSXFUNE15,,,,WmsFmtMsg(STR0036,{{"[VAR01]",cComponente},{"[VAR02]",cPai}})) //Produto componente inválido /O componente [VAR01]  não possuí o mesmo controle de rastro do produto pai [VAR02].
					lRet := .F.
					Exit
				EndIf
			Else
				WmsMessage(STR0035,WMSXFUNE16,,,,WmsFmtMsg(STR0037,{{"[VAR01]",cComponente},{"[VAR02]",cPai}})) //Produto componente inválido //O componente [VAR01] do produto [VAR02] não possuí controle WMS.
				lRet := .F.
				Exit
			EndIf
			D11->(dbSkip())
		EndDo
	EndIf
	
Return lRet 
