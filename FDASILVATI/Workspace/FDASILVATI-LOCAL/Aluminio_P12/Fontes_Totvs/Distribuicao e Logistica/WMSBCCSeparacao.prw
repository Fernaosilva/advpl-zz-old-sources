#Include "Totvs.ch"  
#Include "WMSBCCSeparacao.ch"
#Define CLRF  Chr(13)+Chr(10)
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0007
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0007()
Return Nil
//---------------------------------------------
/*/{Protheus.doc} WMSBCCSeparacao
Classe para analise e geração dos movimentos de expedição
e expedição crossdocking
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
CLASS WMSBCCSeparacao FROM WMSDTCMovimentosServicoArmazem

	// Declaracao das propriedades da Classe
	DATA oEstFis
	DATA lBlOrdDec
	DATA lFefoBlFr
	DATA lPrdTemPul
	DATA lPrdTemPkg
	DATA nQtdApUni
	DATA nQtdNorma
	DATA xRegra
	DATA nContPrd
	DATA nQtdCx
	DATA nSeqAbast
	DATA aLogSld
	DATA lEndCli
	DATA nGerReab

	// Declaração dos Métodos da Classe
	METHOD New() CONSTRUCTOR
	METHOD SetOrdServ(nRecnoDCF)
	METHOD SetContPrd(nContPrd)
	METHOD SetLogSld(aLogSld)
	METHOD ExecFuncao()
	METHOD VldGeracao()
	METHOD ProcSerEmb()
	METHOD ProcEstExp()
	METHOD ProcEstFis(lCnsPkgFut)
	METHOD ProcEndExp(lCnsPkgFut)
	METHOD PerRepPkg(nQtdAbast,nQtdSep)
	METHOD GeraAbtDem(lGeraAbast,nQtdApanhe,aSeqAbPkg)
	METHOD QryEstEnd(lCnsPkgFut)
	METHOD UpdControl()
	METHOD AddMsgLog()
	METHOD Destroy()
	METHOD RetQtdMul(nQtdApEnd)
	METHOD SldEndLot(cEndereco, cLotectl, cNumlote)
	METHOD SldPrdLot(cLotectl, cNumlote)
ENDCLASS

METHOD New() CLASS WMSBCCSeparacao
	_Super:New()
	Self:oEstFis   := WMSDTCEstruturaFisica():New()
	Self:nQtdNorma := 0
	Self:nQtdApUni := 0
	Self:nQtdCx    := 0
	Self:lPrdTemPul:= .F.
	Self:lPrdTemPkg:= .F.

	Self:lBlOrdDec := (SuperGetMV('MV_WMSBLAP',.F.,2)==2) // Define Ordem apanhe para estrutura blocado (1-Crescente/2-Descrescente)
	Self:lFefoBlFr := SuperGetMV('MV_FEFOBLF',.F.,.F.)
	Self:aLogSld   := Nil
	Self:nContPrd  := 0
	Self:nSeqAbast := 0
	Self:lEndCli   := .F.
	Self:nGerReab  := 0
	Self:xRegra    := CtoD("")
Return

METHOD Destroy() CLASS WMSBCCSeparacao
	FreeObj(Self)
Return

METHOD SetOrdServ(nRecnoDCF) CLASS WMSBCCSeparacao
	Self:oOrdServ:GoToDCF(nRecnoDCF)
	// Carrega dados endereço origem
	Self:oMovEndOri:SetArmazem(Self:oOrdServ:oOrdEndOri:GetArmazem())
	Self:oMovEndOri:SetEnder(Self:oOrdServ:oOrdEndOri:GetEnder())
	Self:oMovEndOri:LoadData()
	Self:oMovEndOri:ExceptEnd()
	// Carrega dados endereço destino
	Self:oMovEndDes:SetArmazem(Self:oOrdServ:oOrdEndDes:GetArmazem())
	Self:oMovEndDes:SetEnder(Self:oOrdServ:oOrdEndDes:GetEnder())
	Self:oMovEndDes:LoadData()
	Self:oMovEndDes:ExceptEnd()
Return

METHOD SetContPrd(nContPrd) CLASS WMSBCCSeparacao
	Self:nContPrd := nContPrd
Return

METHOD SetLogSld(aLogSld) CLASS WMSBCCSeparacao
	Self:aLogSld := aLogSld
Return

METHOD ExecFuncao() CLASS WMSBCCSeparacao
Local lRet       := .T.
Local oCliEndBlq := Nil
Local lConsVenc  := (SuperGetMV('MV_LOTVENC', .F., 'N')=='S')

	Self:lFefoBlFr := (Self:lFefoBlFr .And. Self:oMovPrdLot:HasRastro())
	// Valida se é Cross para forçar a regra WMS para tipo 3 (sequencia/Data)
	If Self:oMovServic:ChkSpCross() .AND. Self:oOrdServ:GetRegra() == "4"
		Self:oOrdServ:SetRegra("3")
	EndIf

	If Self:oOrdServ:GetRegra() == "1"	
		Self:xRegra := Self:oMovPrdLot:GetLoteCtl()
	ElseIf Self:oOrdServ:GetRegra() == "2"
		Self:xRegra := Space(TamSx3("D14_NUMSER")[1]) // Numero de Serie
	ElseIf Self:oOrdServ:GetRegra() $ "3|4"
		// Caso produto não controle rastro grava xRegra com data em branco		
		Self:xRegra := IIf(Self:oMovPrdLot:HasRastro() .And. !lConsVenc,dDataBase,CtoD(""))
	Else
		Self:oOrdServ:SetRegra("3") // Ajusta regra quando vazio, para que a separação busque sempre o lote mais antigo dentro da estrutura
		Self:xRegra := CtoD("")
	EndIf
	// Seta as informações da sequencia de abastecimento para carregar se o produto tem pulmão
	Self:oMovSeqAbt:SetArmazem(Self:oMovEndOri:GetArmazem())
	Self:oMovSeqAbt:SetProduto(Self:oMovPrdLot:GetProduto())
	Self:oMovSeqAbt:SetServico(Self:oMovServic:GetServico())
	Self:lPrdTemPul := Self:oMovSeqAbt:PrdTemPulm()
	Self:lPrdTemPkg := Self:oMovSeqAbt:PrdTemPkg()

	// Verifica caso cross-docking se cliente possui endereço definido
	// Caso não informado o endereço origem verifica se possui cadastro para o cliente
	If Empty(Self:oMovEndOri:GetEnder()) .AND. Self:oMovServic:ChkSpCross()
		oCliEndBlq := WMSDTCClienteEnderecoBlocado():New()
		oCliEndBlq:SetCliente(Self:oOrdServ:GetCliFor())
		oCliEndBlq:SetLoja(Self:oOrdServ:GetLoja())
		oCliEndBlq:SetLocal(Self:oMovPrdLot:GetArmazem())
		If oCliEndBlq:LoadData()
			// Atribui endereco destino/caso não encotre deixe vazio
			Self:oMovEndOri:SetEnder(oCliEndBlq:GetEnder())
			Self:lEndCli := Self:oMovEndOri:LoadData()
			If !Empty(Self:oMovEndOri:GetEnder()) .And. !Self:ChkEndOri()
				Self:oMovEndOri:SetEnder("")
			EndIf
		EndIf
	EndIf
	
	If (lRet := Self:VldGeracao())
		lRet := Self:ProcSerEmb()
	EndIf
Return lRet

METHOD VldGeracao() CLASS WMSBCCSeparacao
Local lRet := .T.
	// Valida o endereço origem, caso informado.
	If !Empty(Self:oMovEndOri:GetEnder())
		If !Self:ChkEndOri(.T.)
			lRet := .F.
		EndIf
	EndIf
	
	// Valida se endereço destino informado.
	If lRet .And. !Self:ChkEndDes(.T.)
		lRet := .F.
	EndIf
Return lRet

METHOD ProcSerEmb() CLASS WMSBCCSeparacao
Local lRet       := .T.
Local nFatConv   := 0
Local lAtvPad    := .T.
Local lAtvEmb    := .F.
Local nQtdUn     := 0
Local aProduto   := {}
Local cAliasD12  := ""
Local oFuncaoAux := Nil
Local nRecnoDCF  := Self:oOrdServ:GetRecno()
Local cIdDCFPld  := ""
Local cSeqDCPld  := ""
	Self:nQtdCx := 0
	// Tratamento para quando o produto gera quantidades unitizadas para embalagem
	If Self:oMovPrdLot:GetWmsEmb() == "1"
		// Fator de conversao do produto
		nFatConv := Self:oMovPrdLot:GetConv()
		// Regras para a geracao das atividades
		// Se a quantidade da total for menor que o fator de conversão do produto, gera somente atividade de embalagem
		If QtdComp(Self:nQuant) < QtdComp(nFatConv)
			lAtvPad := .F.
			lAtvEmb := .T.
			nQtdUn  := Self:nQuant
		// Se a quantidade do unitizador for igual ao fator de conversão do produto, gera somente atividade padrão
		ElseIf QtdComp(Self:nQuant) == QtdComp(nFatConv)
			lAtvPad := .T.
			lAtvEmb := .F.
			Self:nQtdCx  := Self:nQuant
		// Se a quantidade do unitizador for maior que o fator de conversão do produto efetua o cálculo
		Else
			Self:nQtdCx := Int( Self:nQuant / nFatConv ) * nFatConv
			// Se o resultado do cálculo for igual a quantidade do unitizador, gera somente atividade padrão
			If QtdComp(Self:nQuant) == QtdComp(Self:nQtdCx)
				lAtvPad := .T.
				lAtvEmb := .F.
			// Gera atividade padrao e atividade de embalagem
			Else
				lAtvPad := .T.
				lAtvEmb := .T.
				nQtdUn  := Self:nQuant - Self:nQtdCx
			EndIf
		EndIf
	Else
		lAtvPad := .T.
		lAtvEmb := .F.
		Self:nQtdCx  := Self:nQuant
	EndIf

	// Monta cabeçalho do log
	If lRet .And. Self:aLogSld != Nil
		AAdd(Self:aLogSld,{Self:oOrdServ:GetCarga(),Self:oOrdServ:GetDocto(),Self:oMovPrdLot:GetProduto(),Self:oMovPrdLot:GetDesc(),Self:nQuant,Self:oOrdServ:GetRegra(),{}})
	EndIf
	
	If lAtvPad
		Self:nQuant := Self:nQtdCx
		lRet := Self:ProcEstExp()
	EndIf

	If lRet .And. lAtvEmb .And. (lAtvPad .And. QtdComp(Self:nQuant) <= QtdComp(0))
		Self:nQuant := nQtdUn
		Self:cMapaTipo := "1" // 1 - Unitário
		lRet := Self:ProcEstExp()
	EndIf

	If lRet .And. QtdComp(Self:nQuant) > QtdComp(0)
		Self:cErro := WmsFmtMsg(STR0002,{{"[VAR01]",Str(Self:nQuant)}}) // Não foi possível separar toda a quantidade. Saldo restante ([VAR01]).
		lRet = .F.
	EndIf

	If lRet
		// Efetua o ajuste na tabela de liberação de pedidos (SC9)
		If Self:nContPrd == 1 .And. Self:oOrdServ:GetOrigem() != "DH1"
			lRet := Self:UpdControl()
		EndIf
	EndIf
	// Valida quando possuir filhos, se o mesmo lote poderá ser utilizado
	If lRet
		aProduto := Self:oOrdServ:oProdLote:GetArrProd()
		If Self:nContPrd+1 <= Len(aProduto)
			// Remove o endereço origem
			Self:oMovEndOri:SetEnder('')
			// Verifica a quantidade movimentada de cada componente, para que sejam multiplos.
			cAliasD12 := GetNextAlias()
			cQuery := " SELECT D12.D12_PRODUT,"
			cQuery +=        " D12.D12_LOTECT,"
			cQuery +=        " D12.D12_NUMLOT,"
			cQuery +=        " D12.D12_NUMSER,"
			cQuery +=        " SUM(DCR.DCR_QUANT) D12_QTDMOV"
			cQuery +=   " FROM "+RetSqlName("DCR")+" DCR"
			cQuery +=  " INNER JOIN "+RetSqlName("D12")+" D12"
			cQuery +=     " ON D12.D12_FILIAL = '"+xFilial("D12")+"'"
			cQuery +=    " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
			cQuery +=    " AND D12.D12_IDDCF = DCR.DCR_IDORI"
			cQuery +=    " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
			cQuery +=    " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
			cQuery +=    " AND D12.D12_SERVIC = '"+Self:oMovServic:GetServico()+"'"
			cQuery +=    " AND D12.D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
			cQuery +=    " AND D12.D12_ORDTAR = '"+Self:oMovServic:GetOrdem()+"'" // Assume a tarefa exatamante anterior
			cQuery +=    " AND D12.D12_ORDMOV IN ('3','4')"
			cQuery +=    " AND D12.D12_STATUS <> '0'"
			cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
			cQuery +=  " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
			// Quando por plano separação busca a quantidade de todas as ordens de serviço
			If !Empty(Self:aOrdAglu)
				aEval(Self:aOrdAglu,{|x| cIdDCFPld += "'"+x[1]+"'," })
				aEval(Self:aOrdAglu,{|x| cSeqDCPld += "'"+x[4]+"'," })
				cIdDCFPld := Substr(cIdDCFPld,1,Len(cIdDCFPld)-1)
				cSeqDCPld := Substr(cSeqDCPld,1,Len(cSeqDCPld)-1)
				cQuery +=   " AND DCR.DCR_IDDCF IN ("+cIdDCFPld+")"
				cQuery +=   " AND DCR.DCR_SEQUEN IN ("+cSeqDCPld+")"
			Else
				cQuery +=   " AND DCR.DCR_IDDCF = '"+Self:oOrdServ:GetIdDCF()+"'"
				cQuery +=   " AND DCR.DCR_SEQUEN = '"+Self:oOrdServ:GetSequen()+"'"
			EndIf
			cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
			cQuery +=  " GROUP BY D12.D12_PRODUT,D12.D12_LOTECT,D12.D12_NUMLOT,D12.D12_NUMSER"
			If Self:nContPrd > 1
				cQuery +=  " ORDER BY D12.D12_PRODUT DESC,D12.D12_LOTECT DESC,D12.D12_NUMLOT DESC,D12.D12_NUMSER DESC"
			EndIf
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
			// Ajustando o tamanho dos campos da query
			TcSetField(cAliasD12,'D12_QTDMOV','N',TamSx3('D12_QTDMOV')[1],TamSx3('D12_QTDMOV')[2])
			While lRet .AND. (cAliasD12)->(!Eof())
				oFuncaoAux := WMSBCCSeparacao():New()
				// Atribui o produto origem ao movimento
				// Atribui para oMovimento produto/lote/sub-lote
				oFuncaoAux:oMovPrdLot:SetArmazem(Self:oMovPrdLot:GetArmazem())
				oFuncaoAux:oMovPrdLot:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
				oFuncaoAux:oMovPrdLot:SetProduto(aProduto[Self:nContPrd+1][1])
				// Atribui Lote e Sub-lote
				oFuncaoAux:oMovPrdLot:SetLoteCtl((cAliasD12)->D12_LOTECT)
				oFuncaoAux:oMovPrdLot:SetNumLote((cAliasD12)->D12_NUMLOT)
				oFuncaoAux:oMovPrdLot:LoadData()
				oFuncaoAux:SetQuant(((cAliasD12)->D12_QTDMOV/aProduto[Self:nContPrd][2]) * aProduto[Self:nContPrd+1][2])
				oFuncaoAux:SetOrdServ(nRecnoDCF)
				oFuncaoAux:SetContPrd(Self:nContPrd+1)
				oFuncaoAux:SetLogSld(Self:aLogSld)
				oFuncaoAux:SetRecD12(Self:aRecD12)
				oFuncaoAux:SetLibD12(Self:oOrdServ:aLibD12)
				oFuncaoAux:SetOrdAglu(Self:aOrdAglu)
				oFuncaoAux:SetWmsReab(Self:aWmsReab)
				oFuncaoAux:oOrdServ:nProduto := Self:nContPrd + 1
				oFuncaoAux:oOrdServ:nTarefa := Self:oOrdServ:nTarefa
				If !oFuncaoAux:ExecFuncao()
					Self:cErro := oFuncaoAux:GetErro()
					lRet := .F.
				EndIf
				If Self:nContPrd > 1
					Exit
				EndIf
				(cAliasD12)->(dbSkip())
			EndDo
			(cAliasD12)->(dbCloseArea())
		EndIf
	EndIf
Return lRet

/*/-----------------------------------------------------------------------------
Efetua a busca dos saldos para serem feitos o apanhe de acordo com a Regra WMS
- Pode fazer a busca de saldo seguindo a sequencia de abastecimento na ordem
inversa, considerando apenas sequencias de endereçamento.
- Pode fazer a busca de saldo pela data de validade independente da sequencia
de abastecimento.
-----------------------------------------------------------------------------/*/
METHOD ProcEstExp() CLASS WMSBCCSeparacao
Local lRet       := .T.
Local aSeqAbPkg  := {}
Local lGeraAbast := .F.
Local lWmsQtAp   := SuperGetMV("MV_WMSQTAP",.F.,"N") == "S" //Reinicia a busca de saldo de forma unitária se a quantidade a separar for maior que a capacidade de expedição do picking
Local nQtdApMax  := 0
Local lReiSeqAb  := .F.
Local cTipoEst   := ""
	If !Empty(Self:oMovEndOri:GetEnder())
		// Inclui somente a sequencia de abastecimento do endereço
		Self:oMovSeqAbt:SetEstFis(Self:oMovEndOri:GetEstFis())
		Self:oMovSeqAbt:FindSeqAbt()
		// Busca dados Estrutura Fisica
		Self:oEstFis:SetEstFis(Self:oMovSeqAbt:GetEstFis())
		Self:oEstFis:LoadData()
		// Log
		If Self:aLogSld != Nil
			AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0003,{{"[VAR01]",Self:oMovEndOri:GetArmazem()},{"[VAR02]",Self:oMovEndOri:GetEnder()}}),{}}) // Armazém [VAR01] - Busca de saldo no endereço [VAR02] 
		EndIf
		
		lRet := Self:ProcEstFis(,lReiSeqAb)
		If lRet .AND. QtdComp(Self:nQuant) > QtdComp(0)
			Self:lEndCli := .F.
			Self:oMovEndOri:SetEnder("")
			Self:ProcEstExp()
		EndIf
	Else
		// Carrega sequencias de abastecimento
		If Self:oOrdServ:GetRegra() == "4"
			Self:oMovSeqAbt:SeqAbast(6) // Somente pickings
		Else
			If Self:oMovServic:ChkSpCross()
				Self:oMovSeqAbt:SeqAbast(3)
			ElseIf Self:oMovServic:ChkSepNorm()
				Self:oMovSeqAbt:SeqAbast(2)
			EndIf
		EndIf
		
		If Len(Self:oMovSeqAbt:GetArrSeqA()) <= 0
			Self:cErro += WmsFmtMsg(STR0004,{{"[VAR01]",Self:oMovPrdLot:GetProduto()},{"[VAR02]",Self:oMovEndDes:GetArmazem()}}) // Produto/Armazém [VAR01]/[VAR02] não possui sequência de abastecimento cadastrada (DC3).
			lRet := .F.
		EndIf
		Self:nSeqAbast := 1
		
		If lRet
			If Self:oOrdServ:GetRegra() == "4"
				If Self:aLogSld != Nil
					AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0005,{{"[VAR01]",Self:oMovPrdLot:GetArmazem()}}),{}}) // Armazém [VAR01] - Busca de saldo por data de validade
				EndIf
				// Busca sem considerar a ordem da sequencia de abastecimento
				lRet := Self:ProcEndExp(.F.)
				
				If lRet .And. Self:lPrdTemPul .And. Self:lPrdTemPkg // Se tem Pulmão e Picking
					// Se sobrou saldo, deve verificar se tem reabastecimento pendente, para poder utilizar
					If lRet .And. QtdComp(Self:nQuant) > QtdComp(0)
						If Self:aLogSld != Nil
							AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0005,{{"[VAR01]",Self:oMovPrdLot:GetArmazem()}})+" - "+STR0021,{}}) // Armazém [VAR01] - Busca de saldo por data de validade // Reabastecimentos anteriores pendentes.
						EndIf
						
						lRet := Self:ProcEndExp(.T.)
					EndIf
					// Se sobrou saldo, deve verificar se pode gerar reabastecimento para completar a separação
					If lRet .And. QtdComp(nQuant) > QtdComp(0)
						If Self:aLogSld != Nil
							AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0040,{{"[VAR01]",Self:oMovPrdLot:GetArmazem()}}),{}}) // "Armazém [VAR01] - Geração de reabastecimento por demanda."
						EndIf
						lRet := Self:GeraAbtDem(@lGeraAbast,Self:nQuant,Self:oMovSeqAbt:GetArrSeqA())
						If lRet .And. lGeraAbast
							If Self:aLogSld != Nil
								AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0005,{{"[VAR01]",Self:oMovPrdLot:GetArmazem()}})+" - "+STR0022,{}}) // Armazém [VAR01] - Busca de saldo por data de validade // Reabastecimentos gerados pendentes.
							EndIf
							// Deve utilizar estes reabastecimentos pendentes para a separação
							lRet := Self:ProcEndExp(.T.)
						EndIf
					EndIf
				EndIf
			Else
				// Realiza o apanhe dos produtos até que a quantidade seja zero
				Do While lRet .And. Self:nSeqAbast <= Len(Self:oMovSeqAbt:GetArrSeqA()) .And. QtdComp(Self:nQuant) > QtdComp(0)
					// Busca dados Sequencia abastecimento
					Self:oMovSeqAbt:SetOrdem(Self:oMovSeqAbt:GetArrSeqA()[Self:nSeqAbast][1])
					Self:oMovSeqAbt:LoadData()
					// Busca dados Estrutura Fisica
					Self:oEstFis:SetEstFis(Self:oMovSeqAbt:GetEstFis())
					Self:oEstFis:LoadData()
					// Impressão do cabeçalho de tipo de busca no relatório de busca de saldo
					If Self:aLogSld != Nil
						If Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro()
							// Só deve apresentar o cabeçalho novamente quando mudar o tipo de estrutura
							If cTipoEst != Self:oEstFis:GetTipoEst()
								AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0033,{{"[VAR01]",Self:oMovPrdLot:GetArmazem()},{"[VAR02]",Self:oEstFis:GetDesTpEs()}}),{}}) // Armazém [VAR01] - Busca de saldo no tipo de estrutura [VAR02].
							EndIf
						Else
							AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0006,{{"[VAR01]",Self:oMovSeqAbt:GetArmazem()},{"[VAR02]",Self:oEstFis:GetEstFis()},{"[VAR03]",Self:oEstFis:GetDesEst()}}),{}}) // Armazém [VAR01] - Busca de saldo na estrutura [VAR02] - [VAR03]
						EndIf
					EndIf
					// Carrega estruturas de picking
					If Self:oEstFis:GetTipoEst() == "2" // Picking
						//Se permite alterar o tipo de apanhe do pulmão
						If lWmsQtAp .And. !lReiSeqAb
							//Busca a quantidade máxima para o apanhe
							nQtdApMax := Self:oMovSeqAbt:ApMaxPic()
							//Se a quantidade solicitada é maior que o apanhe máximo do picking
							If QtdComp(Self:nQuant) > QtdComp(nQtdApMax)
								Self:nSeqAbast := 1
								lReiSeqAb := .T.
								Self:AddMsgLog(Self:oMovSeqAbt:GetEstFis(),Space(TamSX3("D14_ENDER")[1]) ,Space(TamSX3("BF_LOTECTL")[1]),CtoD(''),0,0,Self:nQuant,0,WmsFmtMsg(STR0032,{{"[VAR01]",Str(nQtdApMax)}})) // Reiniciando busca. Solicitado maior que apanhe máximo picking ([VAR01]).
								Loop
							EndIf
						EndIf
						AAdd(aSeqAbPkg,{Self:oMovSeqAbt:GetArrSeqA()[Self:nSeqAbast][1]})
					EndIf
					// Quando regra for por data de validade busca a menor data de validade dentro do mesmo tipo de estrutura
					If (Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro()) .And. cTipoEst == Self:oEstFis:GetTipoEst() 
						Self:nSeqAbast++
						Loop
					EndIf
					// Atribui tipo estrutura
					cTipoEst := Self:oEstFis:GetTipoEst()
					// Atribui dados endereço origem
					Self:oMovEndOri:SetEstFis(Self:oMovSeqAbt:GetEstFis())
					Self:oMovEndOri:SetEnder("")
					If Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro()
						// Limpa a estrutura fisica para forçar carregar a norma correta.
						Self:oEstFis:SetEstFis("")
						// Deve utilizar estes reabastecimentos pendentes para a separação
						lRet := Self:ProcEndExp(.F.)
					Else
						lRet := Self:ProcEstFis(,lReiSeqAb)
					EndIf
					Self:nSeqAbast++
				EndDo
				If lRet .And. Self:lPrdTemPul .And. Self:lPrdTemPkg // Se tem Pulmão e Picking
					// Se sobrou saldo, deve verificar se tem reabastecimento pendente, para poder utilizar
					Self:nSeqAbast := 1
					Do While lRet .And. Self:nSeqAbast <= Len(aSeqAbPkg) .And. QtdComp(Self:nQuant) > QtdComp(0)
						// Busca dados Sequencia abastecimento
						Self:oMovSeqAbt:SetOrdem(aSeqAbPkg[Self:nSeqAbast][1])
						Self:oMovSeqAbt:LoadData()
						// Busca dados Estrutura Fisica
						Self:oEstFis:SetEstFis(Self:oMovSeqAbt:GetEstFis())
						Self:oEstFis:LoadData()
						// Atribui dados endereço origem
						Self:oMovEndOri:SetEstFis(Self:oMovSeqAbt:GetEstFis())
						Self:oMovEndOri:SetEnder("")
						If Self:aLogSld != Nil
							AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0006,{{"[VAR01]",Self:oMovSeqAbt:GetArmazem()},{"[VAR02]",Self:oEstFis:GetEstFis()},{"[VAR03]",Self:oEstFis:GetDesEst()}})+" - "+STR0021,{}}) // Armazém [VAR01] - Busca de saldo na estrutura [VAR02] - [VAR03] // Reabastecimentos anteriores pendentes.
						EndIf
						lRet := Self:ProcEstFis(.T.,lReiSeqAb)
						
						Self:nSeqAbast++
					EndDo
					// Se sobrou saldo, deve verificar se pode gerar reabastecimento para completar a separação
					If lRet .And. QtdComp(Self:nQuant) > QtdComp(0)
						If Self:aLogSld != Nil
							AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0040,{{"[VAR01]",Self:oMovPrdLot:GetArmazem()}}),{}}) // "Armazém [VAR01] - Geração de reabastecimento por demanda."
						EndIf
						lRet := Self:GeraAbtDem(@lGeraAbast,Self:nQuant,aSeqAbPkg)
						If lRet .And. lGeraAbast
							Self:nSeqAbast := 1
							Do While lRet .And. Self:nSeqAbast <= Len(aSeqAbPkg) .And. QtdComp(Self:nQuant) > QtdComp(0)
								// Busca dados Sequencia abastecimento
								Self:oMovSeqAbt:SetOrdem(aSeqAbPkg[Self:nSeqAbast][1])
								Self:oMovSeqAbt:LoadData()
								// Busca dados Estrutura Fisica
								Self:oEstFis:SetEstFis(Self:oMovSeqAbt:GetEstFis())
								Self:oEstFis:LoadData()
								// Atribui dados endereço origem					
								Self:oMovEndOri:SetEstFis(Self:oMovSeqAbt:GetEstFis())
								Self:oMovEndOri:SetEnder("")
								If Self:aLogSld != Nil
									AAdd(Self:aLogSld[Len(Self:aLogSld),7],{WmsFmtMsg(STR0006,{{"[VAR01]",Self:oMovSeqAbt:GetArmazem()},{"[VAR02]",Self:oEstFis:GetEstFis()},{"[VAR03]",Self:oEstFis:GetDesEst()}})+" - "+STR0022,{}}) // Armazém [VAR01] - Busca de saldo na estrutura [VAR02] - [VAR03] // Reabastecimentos anteriores pendentes.
								EndIf
								lRet := Self:ProcEstFis(.T.,lReiSeqAb)
								
								Self:nSeqAbast++
							EndDo
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
Return lRet

METHOD ProcEstFis(lCnsPkgFut,lReiSeqAb) CLASS WMSBCCSeparacao
Local lRet       := .T.
Default lCnsPkgFut := .F.
Default lReiSeqAb  := .F.
	// Cálculo da quantidade mínima possível para um apanhe, conforme número de casas decimais do campo DC3_QTDUNI
	Self:nQtdNorma := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovEndOri:GetArmazem(),Self:oEstFis:GetEstFis(), /*cDesUni*/, .F.) // Considerar somente a norma
	Self:nQtdApUni := Self:oMovSeqAbt:GetQtMinSp() // DC3->DC3_QTDUNI

	If !lReiSeqAb .And. Self:oMovSeqAbt:GetTipoSep() == "1" // Somente a norma completa
		Self:nQtdApUni := Self:nQtdNorma
	Else
		Self:nQtdApUni := Min(Self:nQtdApUni,Self:nQtdNorma)
	EndIf

	If QtdComp(Self:nQuant) >= QtdComp(Self:nQtdApUni)
		lRet := Self:ProcEndExp(lCnsPkgFut,lReiSeqAb)
	Else
		If Self:oMovSeqAbt:GetTipoSep() == "1"
			Self:AddMsgLog(Self:oEstFis:GetEstFis(),Space(TamSX3("D14_ENDER")[1]),Space(TamSX3("D14_LOTECT")[1]),CtoD(''),0,0,Self:nQuant,0,WmsFmtMsg(STR0007,{{"[VAR01]",Str(Self:nQtdNorma)}})) // Separação por norma. Solicitado menor que norma completa ([VAR01]).
		Else
			Self:AddMsgLog(Self:oEstFis:GetEstFis(),Space(TamSX3("D14_ENDER")[1]),Space(TamSX3("D14_LOTECT")[1]),CtoD(''),0,0,Self:nQuant,0,WmsFmtMsg(STR0008,{{"[VAR01]",Str(Self:nQtdApUni)}})) // Separação qtd mínima. Solicitado menor que qtd mínima ([VAR01]).
		EndIf
	EndIf
Return lRet

/*/-----------------------------------------------------------------------------
Busca o próximo endereço para realizar o apanhe.
-----------------------------------------------------------------------------/*/
METHOD ProcEndExp(lCnsPkgFut,lReiSeqAb) CLASS WMSBCCSeparacao
Local oAbastece   := Nil
Local oDisSepItem := Nil
Local aAreaAnt    := GetArea()
Local lRet        := .T.
Local lRegraOK    := .T.
Local lGerouReab  := .F.
Local lConsVenc   := (SuperGetMV('MV_LOTVENC', .F., 'N')=='S')
Local lFoundD14   := .F.
Local cAliasD14   := ""
Local nQtdSep     := 0
Local nQtdSepPkg  := 0
Local nEmpLote    := 0
Local nSldEndLot  := 0
Local nSldPrdLot  := 0
Local nI          := 0
Local nQtdAbast   := 0
Local nQtdLibEnd  := 0
Local nQtdSaldo   := 0

Default lCnsPkgFut := .F.
Default lReiSeqAb  := .F.
	// Valida se lote informado na ordem de serviço, senão apaga
	If Self:nContPrd == 1 .And. Empty(Self:oOrdServ:oProdLote:GetLoteCtl())
		Self:oMovPrdLot:SetLoteCtl("")
		Self:oMovPrdLot:SetNumLote("")
	EndIf
	
	cAliasD14 := Self:QryEstEnd(lCnsPkgFut)
	While (cAliasD14)->(!Eof())
		lFoundD14 := .T.
		nQtdSaldo := (cAliasD14)->D14_SALDO
		// Se for por data de validade, não carregou previamente a estrutura fisica
		If (Self:oOrdServ:GetRegra() == "4" .Or. (Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro())) .And. (cAliasD14)->D14_ESTFIS != Self:oEstFis:GetEstFis()
			// Carrega as informações da estrutura fisica
			Self:oEstFis:SetEstFis((cAliasD14)->D14_ESTFIS)
			Self:oEstFis:LoadData()
 			Self:oMovEndOri:SetEstFis((cAliasD14)->D14_ESTFIS)
			// Carrega as informações da sequencia de abastecimento
			Self:oMovSeqAbt:SetOrdem((cAliasD14)->DC3_ORDEM)
			Self:oMovSeqAbt:LoadData()
			Self:nQtdApUni := Self:oMovSeqAbt:GetQtMinSp() //DC3->DC3_QTDUNI
			Self:nQtdNorma := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovEndOri:GetArmazem(),Self:oMovEndOri:GetEstFis(),/*cDesUni*/,.F.,Self:oMovEndOri:GetEnder())
			
			If (Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro())
				If !lReiSeqAb .And. Self:oMovSeqAbt:GetTipoSep() == "1" // Somente a norma completa
					Self:nQtdApUni := Self:nQtdNorma
				Else
					Self:nQtdApUni := Min(Self:nQtdApUni,Self:nQtdNorma)
				EndIf
			EndIf
		EndIf	
		// Desconsidera SBE não encontrado - falha de integridade
		Self:oMovEndOri:SetEnder((cAliasD14)->D14_ENDER)
		If !Self:oMovEndOri:LoadData()
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0009) // Endereço não cadastradado. (SBE)
			(cAliasD14)->(DbSkip())
			Loop
		EndIf
		// Analisa empenho do lote
		//Em ajustes
		If Self:nContPrd == 1 .And. Self:oMovPrdLot:HasRastro() .And. Empty(Self:oOrdServ:oProdLote:GetLoteCtl())
			SB8->(dbSetOrder(3))	// B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
			If SB8->(dbSeek(xFilial("SB8")+Self:oMovPrdLot:GetPrdOri()+Self:oMovPrdLot:GetArmazem()+(cAliasD14)->D14_LOTECT+(cAliasD14)->D14_NUMLOT))			
				nEmpLote   := (SB8->B8_EMPENHO * Self:oMovPrdLot:oProduto:oProdComp:GetQtMult()) 
				nSldPrdLot := Self:SldPrdLot((cAliasD14)->D14_LOTECT,(cAliasD14)->D14_NUMLOT)
				// Caso quantidade empenhada na estoque por lote for diferente da quantidade prevista de empenho da estoque por endereço
				// Será necessário avaliar se há saldo nas estruturas anteriores que atendam a diferença de empenho. 				
				If QtdComp(nEmpLote) > QtdComp(nSldPrdLot)
					// Buscar saldo empenho previsto dos endereços e estruturas anteriores
					nSldEndLot := Self:SldEndLot((cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_NUMLOT)
					// Desconta o saldo previsto de empenho do empenho do lote
					nEmpLote -= nSldEndLot
					// Caso a quantidade empenhada negativa indica que há saldo para solicitação
					If QtdComp(nEmpLote) < 0
						nEmpLote := 0
					EndIf
					If QtdComp(nEmpLote) > 0
						// Caso quantidade empenhada positiva deverá ser avaliado se a quantidade saldo do endereço é maior que a quantidade empenhada
						If QtdComp(nQtdSaldo) > QtdComp(nEmpLote)
							nQtdSaldo -= nEmpLote
						ElseIf QtdComp(nQtdSaldo) < QtdComp(nEmpLote)
							Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0023) // Empenho do lote compromete saldo da estrutura. (SB8)
							(cAliasD14)->(DbSkip())
							Loop
						EndIf
					EndIf
				EndIf
			EndIf			
			If QtdComp(nQtdSaldo) <= 0
				nQtdSaldo := 0
				Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0037) // Empenho previsto do lote compromete saldo. (D14)
				(cAliasD14)->(DbSkip())
				Loop
			EndIf
		EndIf 
		// Desconsidera endereços bloqueados
		If Self:oMovEndOri:GetStatus() == "3"
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0010) // Endereço bloqueado. (SBE)
			(cAliasD14)->(DbSkip())
			Loop
		EndIf
		// Desconsidera endereços bloqueados de saída
		If Self:oMovEndOri:GetStatus() == "5"
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0028) // Endereço com bloqueio de saída. (SBE)
			(cAliasD14)->(DbSkip())
			Loop
		EndIf
		// Desconsidera endereços bloqueados de inventario
		If Self:oMovEndOri:GetStatus() == "6"
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0029) // Endereço com bloqueio de inventário. (SBE)
			(cAliasD14)->(DbSkip())
			Loop
		EndIf
		// Descontar do saldo os movimentos de RF pendentes
		If QtdComp(nQtdSaldo) <= QtdComp(0)
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0011) // Saldo utilizado para outros movimentos.
			(cAliasD14)->(DbSkip())
			Loop
		EndIf
		// Se o saldo for menor que o apanhe unitário minimo, não utiliza o saldo
		If QtdComp(nQtdSaldo) < QtdComp(Self:nQtdApUni)
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,WmsFmtMsg(STR0012,{{"[VAR01]",Str(Self:nQtdApUni)}})) // Saldo menor que o apanhe unitário ([VAR01]).
			(cAliasD14)->(DbSkip())
			Loop
		EndIf
		// Se separar somente o saldo restante e for maior que o solicitado, não utiliza o saldo
		If !lReiSeqAb .And. Self:oMovSeqAbt:GetTipoSep() == "2" .And. QtdComp(nQtdSaldo) > QtdComp(Self:nQuant)
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0013) // Separa saldo restante. Saldo maior que o solicitado.
			(cAliasD14)->(DbSkip())
			Loop
		EndIf

		lRegraOK := .T.
		If Empty(Self:oOrdServ:GetRegra())
			lRegraOK := .T.
		ElseIf Self:oOrdServ:GetRegra() == "1"
			lRegraOK := Iif(!Empty(Self:xRegra),(cAliasD14)->D14_LOTECT==Self:xRegra,.T.)
		ElseIf Self:oOrdServ:GetRegra() == "2"
			lRegraOK := Iif(!Empty(Self:xRegra),(cAliasD14)->D14_NUMSER==Self:xRegra,.T.)
		ElseIf Self:oOrdServ:GetRegra() == "3"
			lRegraOK := Iif(!Empty(Self:xRegra),(cAliasD14)->D14_DTVALD>=Self:xRegra,.T.)
		EndIf
		If !lRegraOK
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0014) // Regra WMS impede utilização saldo.
			(cAliasD14)->(DbSkip())
			Loop
		EndIf
		
		// Valida se controla rastro e não aceita lotes vencidos
		If Self:oMovPrdLot:HasRastro() .And. !lConsVenc .And. !((cAliasD14)->D14_DTVALD >= dDataBase)
			Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0038) // Lote com a data de validade vencida! 
			(cAliasD14)->(DbSkip())
			Loop
		EndIf
		
		// Determina a quantidade a ser apanhada no endereço
		nQtdSep := Min(nQtdSaldo,Self:nQuant)
		If !lReiSeqAb
			// Valida se a quantidade é multipla do apanhe unitário minimo
			nQtdSep := NoRound(nQtdSep/Self:nQtdApUni,0) * Self:nQtdApUni
			If QtdComp(nQtdSep) <= QtdComp(0)
				Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,WmsFmtMsg(STR0015,{{"[VAR01]",Str(Self:nQtdApUni)}})) // Multiplo menor que um apanhe unitário ([VAR01]).
				(cAliasD14)->(DbSkip())
				Loop
			EndIf
		Else
			//-- Valida se a quantidade é multipla da 2aUM do produto
			nQtdSep := Self:RetQtdMul(nQtdSep)
			If QtdComp(nQtdSep) <= QtdComp(0)
				Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,0,STR0031) // Múltiplo menor que 2aUM do produto ou menor que apanhe mínimo.
				(cAliasD14)->(DbSkip())
				Loop
			EndIf
		EndIf
		// Carregando as informações do movimento
		Self:oMovPrdLot:SetLoteCtl((cAliasD14)->D14_LOTECT) // Lote
		Self:oMovPrdLot:SetNumLote((cAliasD14)->D14_NUMLOT) // Sub-Lote
		Self:oMovPrdLot:SetNumSer((cAliasD14)->D14_NUMSER)  // Numero de serie
		// Logando que o endereço será utilizado
		Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,Self:nQuant,nQtdSep,STR0016) // Endereço utilizado.
		
		// Deve validar se é um endereço de picking, e se deve gerar reabastecimento para o mesmo
		If !lCnsPkgFut .And. Self:lPrdTemPul .And. Self:oEstFis:GetTipoEst() == "2"
			If Self:oMovSeqAbt:GetPercRep() > 0 .And. Self:PerRepPkg(@nQtdAbast,nQtdSep)
				
				// Desconsidera endereços bloqueados entrada
				If Self:oMovEndOri:GetStatus() == "4"
					Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,Space(TamSX3("D14_LOTECT")[1]),CtoD(''),(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,nQtdAbast,0,STR0030,.T.) // Endereço com bloqueio de entrada. (SBE)
				Else
					// Cria nova instância do objeto toda vez para que os valores sejam zerados
					oAbastece := WMSBCCAbastecimento():New()
					oAbastece:SetMovSepOri(Self,.F.)
					oAbastece:SetQuant(nQtdAbast)
					lRet := oAbastece:ExecFuncao()
					// Se não gerou o reabastecimento, sai fora e aborta o processo
					If !lRet
						Self:cErro := oAbastece:GetErro()
						Exit
					EndIf
					
					If QtdComp(oAbastece:oOrdServ:GetQuant()) > 0
						lGerouReab := .T.
						If !Empty(oAbastece:aGerReab)
							For nI := 1 To Len(oAbastece:aGerReab)
								// Grava log
								Self:AddMsgLog(oAbastece:aGerReab[nI][1],oAbastece:aGerReab[nI][2],oAbastece:aGerReab[nI][3],oAbastece:aGerReab[nI][5],oAbastece:aGerReab[nI][6],oAbastece:aGerReab[nI][7],oAbastece:oOrdServ:GetQuant(),oAbastece:aGerReab[nI][8],STR0024,.T.) // Reabastecimento gerado para o endereço.
								// Conta TODOS os reabastecimentos que foram gerados durante a separação
								Self:nGerReab++
							Next nI
						EndIf
					EndIf
					
					// Se existe uma previsão de reabastecimento para o endereço
					// Verifica novamente se pode utilizar o saldo do reabastecimento para aumentar o apanhe
					If QtdComp(Self:nQuant-nQtdSep) > 0 .And. ; // Se descontando a quantidade a ser separada sobra saldo
						QtdComp(oAbastece:oOrdServ:GetQuant()) > 0 // E conseguiu gerar alguma quantidade no reabastecimento
						// Inicializando
						Self:oEstEnder:ClearData()
						// Carrega dados para consulta de saldo do produto no endereço
						Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
						Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
						Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem())
						Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem
						Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
						Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl()) // Lote
						Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote()) // Sub-Lote
						Self:oEstEnder:oProdLote:SetNumSer(Self:oMovPrdLot:GetNumSer())   // Sub-Lote
						Self:oEstEnder:LoadData()
						nQtdLibEnd := (Self:oEstEnder:GetQtdEst()-(Self:oEstEnder:GetQtdEmp()+Self:oEstEnder:GetQtdBlq()))
						nQtdSepPkg := Min((nQtdLibEnd - Self:oEstEnder:GetQtdSPr()),Self:nQuant)
						// Valida se a quantidade é multipla do apanhe unitário minimo
						nQtdSepPkg := NoRound(nQtdSepPkg/Self:nQtdApUni,0) * Self:nQtdApUni
						If QtdComp(nQtdSepPkg) <= QtdComp(0)
							Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,nQtdLibEnd,Self:oEstEnder:GetQtdSPr(),Self:nQuant,0,WmsFmtMsg(STR0015,{{"[VAR01]",Str(Self:nQtdApUni)}})) // Multiplo menor que um apanhe unitário ([VAR01]).
							(cAliasD14)->(DbSkip())
							Loop
						EndIf
						If QtdComp(nQtdSepPkg) <> QtdComp(nQtdSep)
							Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,(cAliasD14)->D14_LOTECT,(cAliasD14)->D14_DTVALD,nQtdLibEnd,Self:oEstEnder:GetQtdSPr(),Self:nQuant,nQtdSepPkg,STR0025) // Apanhe alterado após reabastecimento.
						EndIf
						nQtdSep := nQtdSepPkg
					EndIf
				EndIf
			Else
				// Inicializa
				Self:oEstEnder:ClearData()
				// Carrega dados para consulta de saldo do produto no endereço
				Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
				Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
				Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem()) // Armazem
				Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem
				Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
				nQtdLibEnd := Self:oEstEnder:ConsultSld(.F.,.F.,.T.,.T.)
				nQtdAbast  := Self:oEstEnder:ConsultSld(.T.,.F.,.T.,.T.)
				If QtdComp(nQtdLibEnd) != QtdComp(nQtdAbast) // Existe saldo para reabastecer
					Self:AddMsgLog((cAliasD14)->D14_ESTFIS,(cAliasD14)->D14_ENDER,Space(TamSX3("D14_LOTECT")[1]),CtoD(''),(cAliasD14)->D14_QTDLIB,(cAliasD14)->D14_QTDSPR,(nQtdAbast-nQtdLibEnd),0,STR0026,.T.) // Reabastecimento previsto para o endereço.
				EndIf
			EndIf
		EndIf
		// Verifica se a Atividade utiliza Radio Frequencia
		// Carregas as exceções das atividades na origem
		Self:oMovEndOri:ExceptEnd()
		// Atividades do pedido
		If Self:oOrdServ:GetOrigem() == 'SC9'
			//Liberação do pedido
			Self:SetLibPed(Self:oMovServic:GetLibPed())
			// Servico monta volume
			Self:cMntVol  := IIf(Empty(Self:oMovServic:GetMntVol()),"0",Self:oMovServic:GetMntVol())				
			// Servico Distribui Separação
			Self:cDisSep  := IIf(Empty(Self:oMovServic:GetDisSep()),"2",Self:oMovServic:GetDisSep())
		EndIf
		// Atividades da requisição
		If Self:oOrdServ:GetOrigem() == 'DH1'
			// Baixa estoque movimento interno de requisição
			Self:cBxEsto  := IIf(Empty(Self:oMovServic:GetBxEsto()),"2",Self:oMovServic:GetBxEsto())
		EndIf
		// Enquanto for maior que zero, vai separando a quantidade de uma norma ou o restante
		// Gera Empenho por produto e lote
		If Self:nContPrd == 1 .And. Self:oMovPrdLot:HasRastro() .And. Empty(Self:oOrdServ:oProdLote:GetLoteCtl())
			lRet := Self:oOrdServ:UpdEmpSB8("+",Self:oMovPrdLot:GetPrdOri(),Self:oMovPrdLot:GetArmazem(),Self:oMovPrdLot:GetLoteCtl(),Self:oMovPrdLot:GetNumLote(),(nQtdSep / Self:oOrdServ:oProdLote:GetArrProd()[1,2]))
		EndIf
		// Gera movimentos pela norma
		While lRet .And. QtdComp(nQtdSep) > QtdComp(0)
			// Status movimento
			Self:cStatus := IIf(Self:oMovServic:GetBlqSrv() == "1","2",IIf(lCnsPkgFut,"2","4"))		
			Self:nQtdMovto := Min(nQtdSep,Self:nQtdNorma)
			nQtdSep     -= Self:nQtdMovto
			Self:nQuant -= Self:nQtdMovto
			// Verifica se controla embalagem e se a quantidade é menor que a norma grava no movimento que é unitário
			If Self:oMovPrdLot:GetWmsEmb() == "1"			
				If Self:cMapaTipo == "2" .And. QtdComp(Self:nQtdMovto) < QtdComp(Self:nQtdCx)
					Self:cMapaTipo := "1" // 1 - Unitário
				EndIf
			EndIf
			// Gera empenho somente se endereço origem definido na ordem de serviço.
			If Empty(Self:oOrdServ:oOrdEndOri:GetEnder())
				lRet := Self:MakeOutput()
				If lRet
					lRet := Self:MakeInput()
				EndIf
			EndIf
			// Gera movimentos WMS
			If lRet .And. !Self:AssignD12()
				lRet := .F.
			EndIf
		EndDo
		If !lRet
			Exit
		EndIf
		// Se o restante para apanhe for menor que o apanhe unitário, sai fora
		If !(Self:oOrdServ:GetRegra() == "4" .Or. (Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro())) .And. ;
			QtdComp(Self:nQuant) > QtdComp(0) .And. QtdComp(Self:nQuant) < QtdComp(Self:nQtdApUni)
			Self:AddMsgLog(Self:oMovEndOri:GetEstFis(),Self:oMovEndOri:GetEnder(),Space(TamSX3("D14_LOTECT")[1]),CtoD(''),0,0,Self:nQuant,0,WmsFmtMsg(STR0017,{{"[VAR01]",Str(Self:nQtdApUni)}})) // Solicitado menor que o apanhe unitário ([VAR01]).
			Exit
		EndIf
		// Conseguiu atender toda a quantidade solicitada
		If QtdComp(Self:nQuant) <= QtdComp(0)
			Exit
		EndIf
		(cAliasD14)->(DbSkip())
	EndDo
	(cAliasD14)->(DbCloseArea())
	
	dbSelectArea("D14") // Para tratamento do Rastro
	If lRet .And. !lFoundD14
		If Self:oOrdServ:GetRegra() == "4"
			Self:AddMsgLog(Self:oMovEndOri:GetEstFis(),Self:oMovEndOri:GetEnder(),Space(TamSX3("D14_LOTECT")[1]),CtoD(''),0,0,Self:nQuant,0,STR0034) // Não possui saldo no armazem.
		ElseIf (Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro())
			Self:AddMsgLog(Self:oMovEndOri:GetEstFis(),Self:oMovEndOri:GetEnder(),Space(TamSX3("D14_LOTECT")[1]),CtoD(''),0,0,Self:nQuant,0,STR0035) // Não possui saldo no tipo de estrutura fisica.
		Else
			Self:AddMsgLog(Self:oMovEndOri:GetEstFis(),Self:oMovEndOri:GetEnder(),Space(TamSX3("D14_LOTECT")[1]),CtoD(''),0,0,Self:nQuant,0,STR0018) // Não possui saldo na estrutura fisica.
		EndIf
	EndIf
	// Se encontrar um saldo futuro, indica que tem reabastecimento pendente
	If lRet 
		If (lGerouReab .Or. Self:nGerReab > 0)
			If ValType(Self:aWmsReab) == "A"
				//Deve adicionar no log apenas uma vez
				If AScan(Self:aWmsReab, { |x| AllTrim(Self:oMovPrdLot:GetProduto()) $ x[1] }) == 0
					AAdd(Self:aWmsReab,{STR0027+AllTrim(Self:oMovPrdLot:GetProduto())}) // Reabastecimentos pendentes que precisam ser executados para o produto
				EndIf
			EndIf
		ElseIf !lGerouReab .And. lCnsPkgFut .And. !lFoundD14
			Self:AddMsgLog(Self:oMovEndOri:GetEstFis(),Space(TamSX3("D14_ENDER")[1]) ,Space(TamSX3("D14_LOTECT")[1]),CtoD(''),0,0,Self:nQuant,0,STR0039) // Não possui saldo de reabastecimento na estrutura física.
		EndIf
	EndIf
	
	RestArea(aAreaAnt)
Return lRet

METHOD QryEstEnd(lCnsPkgFut) CLASS WMSBCCSeparacao
Local cQuery    := ""
Local cAliasD14 := GetNextAlias()
Local aTamSx3   := TamSx3("D14_QTDEST")
Local lConsVenc := (SuperGetMV('MV_LOTVENC', .F., 'N')=='S')

	cQuery := "SELECT DC3_ORDEM,"
	cQuery +=       " DC3_QTDUNI,"
	cQuery +=       " D14_ENDER,"
	cQuery +=       " D14_ESTFIS,"
	cQuery +=       " D14_LOTECT,"
	cQuery +=       " D14_NUMLOT,"
	cQuery +=       " D14_DTVALD,"
	cQuery +=       " D14_NUMSER,"
	cQuery +=       " D14_PRIOR,"
	If lCnsPkgFut
		cQuery +=   " ((D14_QTDEST+D14_QTDEPR)-(D14_QTDEMP+D14_QTDBLQ)) D14_QTDLIB,"
		cQuery +=   " ((D14_QTDEST+D14_QTDEPR)-(D14_QTDEMP+D14_QTDBLQ+D14_QTDSPR)) D14_SALDO,"
	Else
		cQuery +=   " (D14_QTDEST-(D14_QTDEMP+D14_QTDBLQ)) D14_QTDLIB,"
		cQuery +=   " (D14_QTDEST-(D14_QTDEMP+D14_QTDBLQ+D14_QTDSPR)) D14_SALDO,"
	EndIf
	cQuery +=   " D14_QTDSPR, D14_QTDPEM"

	cQuery +=  " FROM "+RetSqlName("D14")+" D14"
	// Quando separa por data de validade não segue a sequencia de abastecimento
	cQuery += " INNER JOIN "+RetSqlName("DC3")+" DC3"
	cQuery +=    " ON DC3.DC3_FILIAL = '"+xFilial("DC3")+"'"
	cQuery +=   " AND DC3.DC3_LOCAL  = D14.D14_LOCAL"
	cQuery +=   " AND DC3.DC3_CODPRO = D14.D14_PRODUT"
	cQuery +=   " AND DC3.DC3_TPESTR = D14.D14_ESTFIS"
	cQuery +=   " AND DC3.D_E_L_E_T_ = ' '"
	If lCnsPkgFut .Or. (Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro())
		cQuery += " INNER JOIN "+RetSqlName("DC8")+" DC8"
		cQuery +=   " ON DC8.DC8_FILIAL = '"+xFilial("DC8")+"'"
		cQuery +=  " AND D14_FILIAL = '"+xFilial("D14")+"'"
		cQuery +=  " AND DC8.DC8_CODEST = D14.D14_ESTFIS"
		cQuery +=  " AND DC8.D_E_L_E_T_ = ' '"
	EndIf
	cQuery += " WHERE D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=   " AND D14_LOCAL  = '"+Self:oMovEndOri:GetArmazem()+"'"
	cQuery +=   " AND D14_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D14_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
	If !Empty(Self:oMovEndOri:GetEnder())
		cQuery +=   " AND D14_ENDER = '"+Self:oMovEndOri:GetEnder()+"'"
	EndIf
	// somente se não for regra de data de validade, senão busca o produto mais antigo
	If Self:oOrdServ:GetRegra() <> "4" .AND. Self:oEstFis:GetTipoEst() == "3"
		cQuery +=   " AND NOT EXISTS(SELECT 1 FROM "+RetSqlName("D10")+" D10"
		cQuery +=                   " WHERE D10.D10_FILIAL = '"+xFilial("D10")+"'"
		cQuery +=                     " AND (D10.D10_CLIENT <> '"+Self:oOrdServ:GetCliFor()+"'"
		cQuery +=                       " OR D10.D10_LOJA <> '"+Self:oOrdServ:GetLoja()+"')"
		cQuery +=                     " AND D10.D10_LOCAL = '"+Self:oMovEndOri:GetArmazem()+"'"
		cQuery +=                     " AND D10.D10_ENDER = D14.D14_ENDER"
		cQuery +=                     " AND D10.D_E_L_E_T_ = ' ' )"
	EndIf
	If !Empty(Self:oMovPrdLot:GetLoteCtl())
		cQuery +=   " AND D14_LOTECT = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
	EndIf
	If !Empty(Self:oMovPrdLot:GetNumLote())
		cQuery +=   " AND D14_NUMLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
	EndIf
	// Quando separa por data de validade não segue a sequencia de abastecimento
	If Self:oOrdServ:GetRegra() != "4"
		// Quando regra default por Data busca os endereços do mesmo tipo de estrutura
		If (Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro() .And. !lCnsPkgFut)
			cQuery += " AND DC8.DC8_TPESTR = '"+Self:oEstFis:GetTipoEst()+"'"
		Else 
			cQuery += " AND D14_ESTFIS = '"+Self:oEstFis:GetEstFis()+"'"
		EndIf
	EndIf
	If lCnsPkgFut
		cQuery += " AND ((D14_QTDEST+D14_QTDEPR)-(D14_QTDEMP+D14_QTDBLQ)) > 0"
		// Valida se controla rastro e não aceita lotes vencidos
		If Self:oMovPrdLot:HasRastro() .And. !lConsVenc
			cQuery += " AND D14_DTVALD >= "+DTOS(dDataBase)
		EndIf		
	Else
		cQuery += " AND (D14_QTDEST-(D14_QTDEMP+D14_QTDBLQ)) > 0"
	EndIf
	cQuery += " AND D14.D_E_L_E_T_ = ' '"
	If lCnsPkgFut
		cQuery += " AND DC8.DC8_TPESTR = '2'" // Somente estrutura picking
	EndIf
	// Se for blocado e não utilizar FEFO ordena apenas por endereço
	If Self:oEstFis:GetTipoEst() == "4" .Or. (Self:oEstFis:GetTipoEst() == "6" .And. !Self:lFefoBlFr)
		cQuery += " ORDER BY D14_PRIOR, D14_ENDER "+Iif(Self:lBlOrdDec,"DESC","ASC")
	Else
		If Self:oOrdServ:GetRegra() == "1"
			// Ordenar consulta -> Prioridade + Lote + Sub-Lote + Endereco
			cQuery += " ORDER BY D14_PRIOR, D14_LOTECT, D14_NUMLOT, D14_ENDER"
		ElseIf Self:oOrdServ:GetRegra() == "4"
			// Ordenar consulta -> Dt.Validade Lote + Prioridade + Endereco
			cQuery += " ORDER BY D14_DTVALD, DC3_ORDEM, D14_PRIOR, D14_ENDER"
		Else // Data (Default)
			// Ordenar consulta -> Prioridade + Dt.Validade Lote + Lote + Sub-Lote + Endereco
			cQuery += " ORDER BY DC3_QTDUNI DESC, D14_PRIOR, D14_DTVALD, D14_LOTECT, D14_NUMLOT, D14_ENDER"
		EndIf
	EndIf
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD14,.F.,.T.)
	// Ajustando o tamanho dos campos da query
	TcSetField(cAliasD14,'D14_DTVALD','D')
	TcSetField(cAliasD14,'D14_QTDLIB','N',aTamSX3[1],aTamSX3[2])
	TcSetField(cAliasD14,'D14_QTDSPR','N',aTamSX3[1],aTamSX3[2])
	TcSetField(cAliasD14,'D14_QTDPEM','N',aTamSX3[1],aTamSX3[2])
	TcSetField(cAliasD14,'D14_SALDO','N',aTamSX3[1],aTamSX3[2])
Return cAliasD14

/*/-----------------------------------------------------------------------------
Analisa a capacidade do endereço de picking e verificar se o mesmo necessita de
reabastecimento após um processo de separação no mesmo.
Para isto analisa se o endereço possui um percentual de reposição e ao retirar
a quantidade para separação atingiu este percentual de reposição ou ficou zerado
e o sistema está parametrizado para reabastecer endereço de picking vazios.
-----------------------------------------------------------------------------/*/
METHOD PerRepPkg(nQtdAbast,nQtdSep) CLASS WMSBCCSeparacao
Local lRet       := .F.
Local nCapEndPkg := 0
Local nReposicao := 0
Local nSaldoEnd  := 0
Local nTipoPerc  := 0
	nQtdAbast  := 0
	nCapEndPkg := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovEndOri:GetArmazem(),Self:oMovEndOri:GetEstFis(),/*cDesUni*/,.T.,Self:oMovEndOri:GetEnder())
	nReposicao := nCapEndPkg - ((Self:oMovSeqAbt:GetPercRep()/100) * nCapEndPkg)
	// Carrega dados para consulta de saldo do produto no endereço
	Self:oEstEnder:ClearData()
	Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
	Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
	// Caso o produto possua percentual de ocupação, deve considerar o saldo do endereço somente por produto
	If WmsChkDCP(Self:oMovEndOri:GetArmazem(),Self:oMovEndOri:GetEnder(),Self:oMovEndOri:GetEstFis(),Self:oMovSeqAbt:GetCodNor(),Self:oMovPrdLot:GetProduto(),@nTipoPerc) .And. nTipoPerc == 1
		Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem()) // Armazem
		Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
	EndIf
	nSaldoEnd := Self:oEstEnder:ConsultSld(.T.,.T.,.F.,.F.)
	nSaldoEnd -= nQtdSep
	If QtdComp(nReposicao) >= QtdComp(nSaldoEnd) // Se o saldo é menor que o mínimo para reposição
		nQtdAbast := nCapEndPkg-nSaldoEnd
		lRet := .T.
	EndIf
Return(lRet)

// Geração de abastecimento para endereços de picking vazios
METHOD GeraAbtDem(lGeraAbast,nQtdApanhe,aSeqAbPkg) CLASS WMSBCCSeparacao
Local aAreaAnt   := GetArea()
Local aTamSX3    := TamSx3('D14_QTDEST')
Local aEnderecos := {}
Local lRet       := .T.
Local lFirstRat  := .T.
Local lPercOcup  := .F.
Local oAbastece  := Nil
Local cQuery     := ""
Local cAliasSBE  := GetNextAlias()
Local cWmsMulP   := SuperGetMV("MV_WMSMULP", .F., "N")
Local nLimSBE    := SuperGetMV("MV_WMSNRPO", .F., 10) // Limite de enderecos picking ocupados
Local nCapEndPkg := 0
Local nQtdAbast  := 0
Local nX         := 0
Local nI         := 0
Local nSaldoD14  := 0
Local nQtdSaiPrv := 0
Local nEnderecos := 0

	// Para os casos em que a seq. de abastecimento do produto possuir mais de uma estrutura do tipo
	// picking, deve realizar a busca por estrutura, para que reabasteça corretamente todas elas.
	For nI := 1 To Len(aSeqAbPkg)
		cQuery := "SELECT ZON.ZON_ORDEM,"
		cQuery +=       " DC3_ORDEM,"
		// Se foi informado o produto no endereço ele tem prioridade
		cQuery +=       " CASE WHEN SBE.BE_CODPRO = '"+Space(TamSx3("BE_CODPRO")[1])+"' THEN 3 ELSE 1 END PRD_ORDEM,"
		cQuery +=       " SBE.BE_ESTFIS,"
		cQuery +=       " SBE.BE_LOCALIZ,"
		cQuery +=       " DC3.DC3_PERREP,"
		cQuery +=       " DC3.DC3_QTDUNI,"
		cQuery +=       " DC3.DC3_CODNOR,"
		// Carregando endereços que possuam saldo
		cQuery +=       " (SELECT CASE WHEN sum(D14_QTDEST) IS NULL THEN 0 ELSE sum(D14_QTDEST) END D14_QTDEST"
		cQuery +=          " FROM "+RetSqlName("D14")+" D14"
		cQuery +=         " WHERE D14_FILIAL = '"+xFilial("D14")+"'"
		cQuery +=           " AND D14_LOCAL = '"+Self:oMovPrdLot:GetArmazem()+"'"
		cQuery +=           " AND D14_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
		cQuery +=           " AND D14_ENDER = BE_LOCALIZ"
		cQuery +=           " AND D14_ESTFIS = BE_ESTFIS"
		cQuery +=           " AND D14_QTDEST > 0"
		cQuery +=           " AND D_E_L_E_T_ = ' ') D14_QTDEST,"
		// Carregando o saldo previsto de entrada
		cQuery +=       " (SELECT CASE WHEN sum(D14_QTDEPR) IS NULL THEN 0 ELSE sum(D14_QTDEPR) END D14_QTDEPR"
		cQuery +=          " FROM "+RetSqlName("D14")+" D14"
		cQuery +=         " WHERE D14_FILIAL = '"+xFilial("D14")+"'"
		cQuery +=           " AND D14_LOCAL = '"+Self:oMovPrdLot:GetArmazem()+"'"
		cQuery +=           " AND D14_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
		cQuery +=           " AND D14_ENDER = BE_LOCALIZ"
		cQuery +=           " AND D14_ESTFIS = BE_ESTFIS"
		cQuery +=           " AND D14_QTDEPR > 0"
		cQuery +=           " AND D_E_L_E_T_ = ' ') D14_QTDEPR"
		cQuery +=  " FROM "+RetSqlName("SBE")+" SBE"
		// Somente considera as zonas de armazenagem na query
		cQuery += " INNER JOIN ("
		// Não utiliza do cadastro por que existe um PE que pode alterar, usa a variável
		cQuery +=        "SELECT '00' ZON_ORDEM, '"+Self:oMovPrdLot:GetCodZona()+"' ZON_CODZON"
		cQuery +=         " FROM "+RetSqlName("SB5")
		cQuery +=        " WHERE B5_FILIAL = '"+xFilial("SB5")+"'"
		cQuery +=          " AND B5_COD = '"+Self:oMovPrdLot:GetProduto()+"'"
		cQuery +=          " AND D_E_L_E_T_ = ' '"
		cQuery +=        " UNION ALL"
		cQuery +=       " SELECT DCH_ORDEM ZON_ORDEM, DCH_CODZON ZON_CODZON"
		cQuery +=         " FROM "+RetSqlName("DCH")
		cQuery +=        " WHERE DCH_FILIAL = '"+xFilial("DCH")+"'"
		cQuery +=          " AND DCH_CODPRO = '"+Self:oMovPrdLot:GetProduto()+"'"
		cQuery +=          " AND DCH_CODZON <> '"+Self:oMovPrdLot:GetCodZona()+"'"
		cQuery +=          " AND D_E_L_E_T_ = ' ') ZON"
		cQuery +=    " ON ZON.ZON_CODZON = SBE.BE_CODZON"
		cQuery += " INNER JOIN "+RetSqlName("DC3")+" DC3"
		cQuery +=    " ON DC3.DC3_FILIAL = '"+xFilial("DC3")+"'"
		cQuery +=   " AND DC3.DC3_LOCAL  = SBE.BE_LOCAL"
		cQuery +=   " AND DC3.DC3_TPESTR = SBE.BE_ESTFIS"
		cQuery +=   " AND DC3.D_E_L_E_T_ = ' '"
		cQuery += " WHERE SBE.BE_FILIAL  = '"+xFilial("SBE")+"'"
		cQuery +=   " AND SBE.BE_LOCAL   = '"+Self:oMovPrdLot:GetArmazem()+"'"
		cQuery +=   " AND (SBE.BE_CODPRO = ' ' OR SBE.BE_CODPRO = '"+Self:oMovPrdLot:GetProduto()+"')"
		// Considerar apenas os endereços sem bloqueio, 
		// devido a utilização do reabastecimento para a separação
		cQuery +=   " AND SBE.BE_STATUS IN ('1','2')"
		cQuery +=   " AND DC3.DC3_CODPRO = '"+Self:oMovPrdLot:GetProduto()+"'"
		cQuery +=   " AND DC3.DC3_ORDEM  = '"+aSeqAbPkg[nI][1]+"'"
		// Somente estruturas que estejam parametrizadas para reabastecimento automático
		cQuery +=   " AND DC3.DC3_PERREP > 0"
		cQuery +=   " AND SBE.D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY D14_QTDEST DESC, D14_QTDEPR DESC, ZON_ORDEM, DC3_ORDEM, PRD_ORDEM, BE_LOCALIZ"
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSBE,.F.,.T.)
		TcSetField(cAliasSBE,'D14_QTDEST', 'N',aTamSX3[1],aTamSX3[2])
		TcSetField(cAliasSBE,'D14_QTDEPR', 'N',aTamSX3[1],aTamSX3[2])
		TcSetField(cAliasSBE,'PRD_ORDEM' , 'N',1         ,0         )

		While (cAliasSBE)->(!Eof())
			//Verifica se o endereço utiliza percentual de ocupação
			lPercOcup := WmsChkDCP(Self:oMovEndOri:GetArmazem(),(cAliasSBE)->BE_LOCALIZ,(cAliasSBE)->BE_ESTFIS,(cAliasSBE)->DC3_CODNOR,Self:oMovPrdLot:GetProduto())
			// Se não possuir percentual de ocupação, deve avaliar se existe
			// saldo de outro produto no endereço. Neste caso não reabastece.
			If !lPercOcup
				// Carrega dados para consulta de saldo do produto no endereço
				Self:oEstEnder:ClearData()
				Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
				Self:oEstEnder:oEndereco:SetEnder((cAliasSBE)->BE_LOCALIZ)
				nSaldoD14 := Self:oEstEnder:ConsultSld(.T.,.F.,.F.,.F.)
				nSaldoD14 -= ((cAliasSBE)->D14_QTDEST+(cAliasSBE)->D14_QTDEPR)
			Else
				nSaldoD14 := 0
			EndIf
			If QtdComp(nSaldoD14) <= 0
				// Busca saída prevista do endereço
				nQtdSaiPrv := Self:oEstEnder:ConsultSld(.F.,.T.,.F.,.F.)
				// Se chegou nesse ponto, o sistema entende que os pickings estão zerados e não conseguem atender a demanda da OS.
				// No entanto, pode ser que os endereços tenham saldo suficiente e só não possam atender a essa quantidade específica
				// devido a particularidades na configuração da seq. de abastecimento do produto. Sendo assim, para que não ocorram
				// reabastecimentos indevidos, deve avaliar novamente os saldos e a quantidade mínima de separação da estrutura.
				If QtdComp(((cAliasSBE)->D14_QTDEST+(cAliasSBE)->D14_QTDEPR) - nQtdSaiPrv) < QtdComp((cAliasSBE)->DC3_QTDUNI) .And.;
				   QtdComp((cAliasSBE)->DC3_QTDUNI) < QtdComp(nQtdApanhe)
					nCapEndPkg := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovPrdLot:GetArmazem(),(cAliasSBE)->BE_ESTFIS,/*cDesUni*/,.T.,(cAliasSBE)->BE_LOCALIZ)
					AAdd(aEnderecos,{(cAliasSBE)->ZON_ORDEM,;
										(cAliasSBE)->DC3_ORDEM,;
										Iif((cAliasSBE)->PRD_ORDEM==3 .And. QtdComp((cAliasSBE)->D14_QTDEST+(cAliasSBE)->D14_QTDEPR)>0,2,(cAliasSBE)->PRD_ORDEM),;
										(cAliasSBE)->BE_ESTFIS,;
										(cAliasSBE)->BE_LOCALIZ,;
										(cAliasSBE)->D14_QTDEST,;
										(cAliasSBE)->D14_QTDEPR,;
										nCapEndPkg})
				Else
					// Contabiliza endereços não reabastecidos
					nEnderecos++
				EndIf
				If (nLimSBE > 0 .And. nLimSBE <= (Len(aEnderecos)+nEnderecos)) .Or. cWmsMulP == "N"
					Exit
				EndIf
			EndIf
			(cAliasSBE)->(DbSkip())
		EndDo
		nEnderecos := 0
		(cAliasSBE)->(DbCloseArea())
	Next

	aSeqAbPkg := {}

	If Len(aEnderecos) > 0
		// Pego todos os endereços, vai ordenar os mesmos do menor saldo para o maior saldo
		// Esta lógica é para fazer um "rateio" do reabastecimento, forçando todos os endereços ficarem abastecidos
		ASort(aEnderecos,,,{|x,y| x[1]+x[2]+Str(x[3])+StrZero((x[6]+x[7]),aTamSX3[1],aTamSX3[2])+x[5] > y[1]+y[2]+Str(y[3])+StrZero((y[6]+y[7]),aTamSX3[1],aTamSX3[2])+y[5]})

		nX := 1
		// Enquanto houver saldo a ser reabastecido
		While lRet .And. QtdComp(nQtdApanhe) > 0
			// Se é a primeira vez que está passando e o endereço está cheio, tenta outro
			If !lFirstRat .Or. QtdComp(aEnderecos[nX,6]+aEnderecos[nX,7]) < QtdComp(aEnderecos[nX,8])
				// Se a capacidade do endereço é maior que o saldo do mesmo, tente reabastecer a diferença
				If QtdComp(aEnderecos[nX,8]) > QtdComp(aEnderecos[nX,6]+aEnderecos[nX,7])
					// Se possuir só um endereço, deverá tentar reabastecer tudo para este
					If Len(aEnderecos) == 1
						nQtdAbast := Max(aEnderecos[nX,8] - (aEnderecos[nX,6]+aEnderecos[nX,7]),nQtdApanhe)
					Else // Senão reabastece até completar o saldo apenas
						nQtdAbast := aEnderecos[nX,8] - (aEnderecos[nX,6]+aEnderecos[nX,7])
					EndIf
				Else // Senão tenta jogar mais mais saldo
					nQtdAbast := Min(aEnderecos[nX,8], nQtdApanhe)
				EndIf
				// Atribui o endereço origem para separação,
				// pois será reapassado como destino para o reabastecimento
				Self:oMovEndOri:SetEnder(aEnderecos[nX,5])
				// Cria nova instância do objeto toda vez para que os valores sejam zerados
				oAbastece := WMSBCCAbastecimento():New()
				oAbastece:SetMovSepOri(Self,IIf(Self:nContPrd == 1,.F.,.T.))
				// Endereço está vazio, reabastece a quantidade total
				oAbastece:SetQuant(nQtdAbast)
				lRet := oAbastece:ExecFuncao()
				//Se não gerou o reabastecimento, sai fora e aborta o processo
				If !lRet
					Self:cErro := oAbastece:GetErro()
					Exit
				EndIf
				// Se não conseguiu reabastecer nada, vai sair, pois não tem saldo para reabastecimento
				If QtdComp(oAbastece:oOrdServ:GetQuant()) <= 0
					Exit
				Else
					If !Empty(oAbastece:aGerReab)
						For nI := 1 To Len(oAbastece:aGerReab)
							Self:AddMsgLog(oAbastece:aGerReab[nI][1],oAbastece:aGerReab[nI][2],oAbastece:aGerReab[nI][3],oAbastece:aGerReab[nI][5],oAbastece:aGerReab[nI][6],oAbastece:aGerReab[nI][7],oAbastece:oOrdServ:GetQuant(),oAbastece:aGerReab[nI][8],STR0024,.T.) // Reabastecimento gerado para o endereço.
							// Conta TODOS os reabastecimentos que foram gerados durante a separação
							Self:nGerReab++
						Next nI
					EndIf
					//Self:AddMsgLog(aEnderecos[nX,4],aEnderecos[nX,5],Space(TamSX3("BF_LOTECTL")[1]),CtoD(''),aEnderecos[nX,6],aEnderecos[nX,7],nQtdAbast,oAbastece:oOrdServ:GetQuant(),STR0024,.T.) // Reabastecimento gerado para o endereço.
					aEnderecos[nX,7] += oAbastece:oOrdServ:GetQuant() // Soma o saldo no endereço abastecido, para calculos de rateio
					nQtdApanhe -= oAbastece:oOrdServ:GetQuant() // Diminui a quantidade abastecida da solicitada para separar
					lGeraAbast := .T.
					// Adiciona a sequencia de abastecimento para processar
					If AScan(aSeqAbPkg,{|x| x[1] == aEnderecos[nX,2]}) == 0
						AAdd(aSeqAbPkg,{aEnderecos[nX,2]})
					EndIf
				EndIf
			EndIf
			// Se chegou no ultimo endereço volta para o primeiro
			If (nX+1) > Len(aEnderecos)
				nX := 1
				lFirstRat := .F.
			Else
				nX++
			EndIf
		EndDo
	Else
		Self:AddMsgLog(Self:oMovEndOri:GetEstFis(),Space(TamSX3("D14_ENDER")[1]),Space(TamSX3("D14_LOTECT")[1]),CtoD(''),0,0,Self:nQuant,0,STR0036) // Não há endereços de picking vazios disponíveis para o reabastecimento.
	EndIf

	// Só marcar que gerou reabastecimento, se conseguiu atender todo o solicitado para separação
	If lGeraAbast
		lGeraAbast := (QtdComp(nQtdApanhe) <= 0)
	EndIf
	RestArea(aAreaAnt)
Return(lRet)

//--------------------------------------------------
/*/{Protheus.doc} UpdControl
Atualização de controles da separação
Montagem de volume 
Distribuição de separação
Conferencia de expedição
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD UpdControl() CLASS WMSBCCSeparacao
Local lRet        := .T.
Local cAliasD12   := ""
Local cQuery      := ""
Local cIdDCFPld   := ""
Local cSeqDCPld   := ""
Local aAreaAnt    := GetArea()
Local aTamSX3     := TamSx3("DCR_QUANT")
Local oOrdSerAux  := Nil

	cQuery := "SELECT D12.D12_PRODUT,"
	cQuery +=       " D12.D12_LOTECT,"
	cQuery +=       " D12.D12_NUMLOT,"
	cQuery +=       " D12.D12_NUMSER,"
	cQuery +=       " DCR.DCR_IDDCF,"
	cQuery +=       " SUM(DCR.DCR_QUANT) DCR_QUANT"
	cQuery +=  " FROM "+RetSqlName("DCR")+" DCR, "+RetSqlName("D12")+" D12"
	cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	// Quando por plano separação busca a quantidade de todas as ordens de serviço
	If !Empty(Self:aOrdAglu)
		aEval(Self:aOrdAglu,{|x| cIdDCFPld += "'"+x[1]+"'," })
		aEval(Self:aOrdAglu,{|x| cSeqDCPld += "'"+x[4]+"'," })
		cIdDCFPld := Substr(cIdDCFPld,1,Len(cIdDCFPld)-1)
		cSeqDCPld := Substr(cSeqDCPld,1,Len(cSeqDCPld)-1)
		cQuery +=   " AND DCR.DCR_IDDCF IN ("+cIdDCFPld+")"
		cQuery +=   " AND DCR.DCR_SEQUEN IN ("+cSeqDCPld+")"
	Else
		cQuery +=   " AND DCR.DCR_IDDCF = '"+Self:oOrdServ:GetIdDCF()+"'"
		cQuery +=   " AND DCR.DCR_SEQUEN = '"+Self:oOrdServ:GetSequen()+"'"
	EndIf	
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_SERVIC = '"+Self:oMovServic:GetServico()+"'"
	cQuery +=   " AND D12.D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=   " AND D12.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_ORDTAR = '"+Self:oMovServic:GetOrdem()+"'" // Assume a tarefa exatamante anterior
	cQuery +=   " AND D12.D12_ORDMOV IN ('3','4')"
	cQuery += " GROUP BY D12.D12_PRODUT,"
	cQuery +=          " D12.D12_LOTECT,"
	cQuery +=          " D12.D12_NUMLOT,"
	cQuery +=          " D12.D12_NUMSER,"
	cQuery +=          " DCR.DCR_IDDCF"
	cQuery += " ORDER BY D12.D12_PRODUT,"
	cQuery +=          " D12.D12_LOTECT,"
	cQuery +=          " D12.D12_NUMLOT"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	TcSetField(cAliasD12,'DCR_QUANT','N',aTamSX3[1],aTamSX3[2])
	If (cAliasD12)->(!Eof())
		oOrdSerAux := WMSDTCOrdemServico():New()
	EndIf
	Do While lRet .And. (cAliasD12)->(!Eof())
		// Somente para o primeiro item, ajusta o item pai
		If Self:nContPrd == 1
			Self:oMovPrdLot:oProduto:oProdComp:SetPrdCmp((cAliasD12)->D12_PRODUT)
			Self:oMovPrdLot:oProduto:oProdComp:LoadData(2)
			// Atualiza SC9
			If Self:oOrdServ:GetOrigem() == "SC9"
				If Self:oOrdServ:oProdLote:HasRastro() .And. Empty(Self:oOrdServ:oProdLote:GetLoteCtl())
					oOrdSerAux:SetIdDCF((cAliasD12)->DCR_IDDCF)
					If oOrdSerAux:LoadData()
						lRet := WmsDivSC9(oOrdSerAux:GetCarga(),;
										  oOrdSeraux:GetDocto(),;
										  oOrdSerAux:GetSerie(),;
										  oOrdSerAux:oProdLote:GetProduto(),;
										  oOrdSerAux:oServico:GetServico(),;
										  (cAliasD12)->D12_LOTECT,;
										  (cAliasD12)->D12_NUMLOT,;
										  (cAliasD12)->D12_NUMSER,;
										  ((cAliasD12)->DCR_QUANT / Self:oMovPrdLot:oProduto:oProdComp:GetQtMult()),;
										  /*nQuant2UM*/,;
										  oOrdSerAux:oOrdEndDes:GetArmazem(),;
										  oOrdSerAux:oOrdEndDes:GetEnder(),;
										  oOrdSerAux:GetIdDCF(),;
										  .F.,;
										  .F.,;
										  "01",;
										  Nil,;
										  Nil,;
										  Nil,;
										  .T.)
					EndIf
				EndIf
			ElseIf Self:oOrdServ:GetOrigem() == "SD4"
				lRet := WmsAtuSD4(Self:oOrdServ:oOrdEndDes:GetArmazem(),;
										Self:oOrdServ:oProdLote:GetProduto(),;
										(cAliasD12)->D12_LOTECT,;
										(cAliasD12)->D12_NUMLOT,;
										Nil,;
										Self:oOrdServ:oOrdEndDes:GetEnder(),;
										((cAliasD12)->DCR_QUANT / Self:oMovPrdLot:oProduto:oProdComp:GetQtMult()),;
										Self:oOrdServ:GetIdDCF(),;
										.F.)
			EndIf
		EndIf
		
		(cAliasD12)->(dbSkip())
	EndDo
	(cAliasD12)->(dbCloseArea())
	RestArea(aAreaAnt)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} RetQtdMul
Retorna a quantidade múltipla com base na segunda unidade de medida do produto

@author alexsader.correa
@since 01/09/2016
@version 1.0
/*/
//--------------------------------------------------
METHOD RetQtdMul(nQtdApEnd) CLASS WMSBCCSeparacao
Local nQtdMul := nQtdApEnd
	
	If Self:oMovPrdLot:GetConv() != 0 .And. Self:oMovSeqAbt:GetUMMovto() == "2"
		If Self:oMovPrdLot:GetTipConv() == "D"
			nQtdMul := NoRound(nQtdApEnd / Self:oMovPrdLot:GetConv(), 0) * Self:oMovPrdLot:GetConv()
		EndIf
	Else
		nQtdMul := NoRound(nQtdApEnd / Self:oMovSeqAbt:GetQtMinSp(), 0) * Self:oMovSeqAbt:GetQtMinSp()
	EndIf
	
Return nQtdMul
//--------------------------------------------------
/*/{Protheus.doc} SldEndLot
Calcula a quantidade livre do lote estruturas já processadas
Para atender as situações onde os pedidos já são gerados com lote definidos e devido
controle de separação minima descarta-se as estruturas anteriores.

@author alexsader.correa
@since 01/09/2016
@version 1.0
/*/
//--------------------------------------------------
METHOD SldEndLot(cEndereco, cLotectl, cNumlote) CLASS WMSBCCSeparacao
Local nSaldo    := 0
Local nCount    := 0
Local cAliasD14 := Nil
Local cQuery    := ""
Local aTamSX3   := TamSx3("D14_QTDEST")
Local cEstFis   := ""
Local cTipoEst  := ""
	If Self:oOrdServ:GetRegra() != "4"		
	 	For nCount := 1 To Self:nSeqAbast
			// Quando regra default por Data busca os endereços do mesmo tipo de estrutura
			If (Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro())
				If !(Self:oMovSeqAbt:GetArrSeqA()[nCount][2] $ cEstFis)
					cTipoEst += "'"+Self:oMovSeqAbt:GetArrSeqA()[nCount][3]+"',"
				EndIf
			Else
				cEstFis += "'"+Self:oMovSeqAbt:GetArrSeqA()[nCount][2]+"',"
			EndIf
	 	Next nCount
	 	//Retira a ultima virgula
	 	cEstFis  := Substr(cEstFis,1,Len(cEstFis)-1)
	 	cTipoEst := Substr(cTipoEst,1,Len(cTipoEst)-1)
	EndIf
	// Não considera saida prevista, pois a movimenta de transferência não interfere na analise
	// Utiliza para as movimentações de separação a quantidade empenho previsto.
	cQuery := " SELECT D14.D14_FILIAL,"
	cQuery +=        " D14.D14_LOCAL,"
	cQuery +=        " D14.D14_PRODUT,"
	cQuery +=        " D14.D14_LOTECT,"
	cQuery +=        " D14.D14_NUMLOT,"
	cQuery +=        " SUM(D14_QTDEST-(D14_QTDEMP+D14_QTDBLQ+D14_QTDPEM)) D14_SALDO"
	cQuery +=   " FROM "+RetSqlName("D14")+" D14"
	If Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro()
		cQuery += " INNER JOIN "+RetSqlName("DC8")+" DC8"
		cQuery +=    " ON DC8.DC8_FILIAL = '"+xFilial("DC8")+"'"
		cQuery +=   " AND D14.D14_FILIAL = '"+xFilial("D14")+"'"
		cQuery +=   " AND DC8.DC8_CODEST = D14.D14_ESTFIS"		
		cQuery +=   " AND DC8.DC8_TPESTR IN ("+cTipoEst+")"				
		cQuery +=   " AND DC8.D_E_L_E_T_ = ' '"
	EndIf
	cQuery +=  " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=    " AND D14.D14_LOCAL = '"+Self:oMovEndOri:GetArmazem()+"'"
	cQuery +=    " AND D14.D14_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=    " AND D14.D14_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
	cQuery +=    " AND D14.D14_LOTECT = '"+cLoteCtl+"'"
	If !Empty(cNumLote)
		cQuery +=    " AND D14.D14_NUMLOT = '"+cNumLote+"'"
	EndIf
	cQuery +=    " AND D14.D14_ENDER <> '"+ cEndereco+"'"
	If Self:oOrdServ:GetRegra() != "4" .And. !(Self:oOrdServ:GetRegra() == "3" .And. Self:oMovPrdLot:HasRastro())
		cQuery += "AND D14.D14_ESTFIS IN ("+cEstFis+")"
	EndIf
	cQuery +=    " AND D14.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY D14.D14_FILIAL, D14.D14_LOCAL, D14.D14_PRODUT, D14.D14_LOTECT, D14.D14_NUMLOT"
	cQuery := ChangeQuery(cQuery)
	cAliasD14 := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD14,.F.,.T.)
	TcSetField(cAliasD14,'D14_SALDO','N',aTamSX3[1],aTamSX3[2])	
	If (cAliasD14)->(!Eof())
		nSaldo := (cAliasD14)->D14_SALDO 
	EndIf
	
Return nSaldo
//--------------------------------------------------
/*/{Protheus.doc} SldPrdLot
Calcula a quantidade livre do lote estruturas já processadas
Para atender as situações onde os pedidos já são gerados com lote definidos e devido
controle de separação minima descarta-se as estruturas anteriores.

@author alexsader.correa
@since 01/09/2016
@version 1.0
/*/
//--------------------------------------------------
METHOD SldPrdLot(cLotectl, cNumlote) CLASS WMSBCCSeparacao
Local nSaldo    := 0
Local cAliasD14 := Nil
Local cQuery    := ""
Local aTamSX3   := TamSx3("D14_QTDEST")
	cQuery := " SELECT D14.D14_FILIAL,"
	cQuery +=        " D14.D14_LOCAL,"
	cQuery +=        " D14.D14_PRODUT,"
	cQuery +=        " D14.D14_LOTECT,"
	cQuery +=        " D14.D14_NUMLOT,"
	cQuery +=        " SUM(D14_QTDPEM+D14_QTDEMP) D14_SALDO"
	cQuery +=   " FROM "+RetSqlName("D14")+" D14"
	cQuery +=  " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=    " AND D14.D14_LOCAL = '"+Self:oMovEndOri:GetArmazem()+"'"
	cQuery +=    " AND D14.D14_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=    " AND D14.D14_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
	cQuery +=    " AND D14.D14_LOTECT = '"+cLoteCtl+"'"
	If !Empty(cNumLote)
		cQuery +=    " AND D14.D14_NUMLOT = '"+cNumLote+"'"
	EndIf
	cQuery +=    " AND D14.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY D14.D14_FILIAL, D14.D14_LOCAL, D14.D14_PRODUT, D14.D14_LOTECT, D14.D14_NUMLOT"
	cQuery := ChangeQuery(cQuery)
	cAliasD14 := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD14,.F.,.T.)
	TcSetField(cAliasD14,'D14_SALDO','N',aTamSX3[1],aTamSX3[2])	
	If (cAliasD14)->(!Eof())
		nSaldo := (cAliasD14)->D14_SALDO 
	EndIf	
Return nSaldo
/*/-----------------------------------------------------------------------------
Adiciona mensagens ao registro de LOG de busca de saldo.
Formato ALogSld
	ALogSld[nX,1] = Carga
	ALogSld[nX,2] = Documento
	ALogSld[nX,3] = Produto
	ALogSld[nX,4] = Descrição Produto
	ALogSld[nX,5] = Quantidade Apanhe
	ALogSld[nX,6] = Regra WMS
	ALogSld[nX,7] = Array(2)
		ALogSld[nX,7,nY,1] = "Busca de saldo ..."
		ALogSld[nX,7,nY,2] = Array(6)
			ALogSld[nX,7,nY,2,nZ,1] = Estrutura Fisica
			ALogSld[nX,7,nY,2,nZ,2] = Endereço
			ALogSld[nX,7,nY,2,nZ,3] = Lote
			ALogSld[nX,7,nY,2,nZ,4] = Data Validade
			ALogSld[nX,7,nY,2,nZ,5] = Saldo Disponível Endereço
			ALogSld[nX,7,nY,2,nZ,6] = Saldo RF Saída
			ALogSld[nX,7,nY,2,nZ,7] = Quantidade Total a Separar
			ALogSld[nX,7,nY,2,nZ,8] = Quantidade Separada
			ALogSld[nX,7,nY,2,nZ,9] = Mensagem
			ALogSld[nX,7,nY,2,nZ,10] = Indica uma mensagem do reabastecimento
-----------------------------------------------------------------------------/*/
METHOD AddMsgLog(cEstrtura,cEndereco,cLoteCtl,dDtValid,nSaldoD14,nSaldoRF,nTotSep,nQtdSep,cMensagem,lReabast) CLASS WMSBCCSeparacao
Local aLogMsg := Nil
Default lReabast := .F.

	If Self:aLogSld == Nil
		Return Nil
	EndIf

	aLogMsg := Self:aLogSld[Len(Self:aLogSld),7]
	AAdd(aLogMsg[Len(aLogMsg),2],{cEstrtura,cEndereco,cLoteCtl,dDtValid,nSaldoD14,nSaldoRF,nTotSep,nQtdSep,cMensagem,lReabast})

Return (Nil)
