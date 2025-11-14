#Include "Totvs.ch"  
#Include "WMSDTCOrdemServicoExecute.ch"
#Define CLRF  CHR(13)+CHR(10)
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0032
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0032()
Return Nil
//-----------------------------------------------
/*/{Protheus.doc} WMSDTCOrdemServicoExecute
Classe execução da ordem de serviço
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------------
CLASS WMSDTCOrdemServicoExecute FROM WMSDTCOrdemServico
	// Data
	DATA aRecD12 As array
	DATA aWmsReab As array
	DATA aLogSld As array
	DATA aLogEnd As Array
	// Method
	METHOD New() CONSTRUCTOR
	METHOD GetLogEnd()
	METHOD GetLogSld()
	METHOD ChecaPrior()
	METHOD ExecuteDCF()
	METHOD ExecutePrd()
	METHOD ExecDesmon()
	METHOD VldOrdEnd()
	METHOD UpdateEnd()
	METHOD ExeDistPrd()
	METHOD UpdEndOri(cNewEnd)
	METHOD UpdEndDes(cNewEnd)
	METHOD Destroy()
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
METHOD New() CLASS WMSDTCOrdemServicoExecute
	_Super:New()
	Self:aLibD12   := Nil
	Self:aRecD12   := {}
	Self:aWmsReab  := {}
	Self:aLogEnd   := {}
	Self:aLogSld   := {}
Return

METHOD Destroy() CLASS WMSDTCOrdemServicoExecute
	FreeObj(Self)
Return

//-----------------------------------------------
/*/{Protheus.doc} GetLogEnd
Retorna log de endereços
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-----------------------------------------------
METHOD GetLogEnd() CLASS WMSDTCOrdemServicoExecute
Return Self:aLogEnd
//-----------------------------------------------
/*/{Protheus.doc} GetLogSld
Retorna o log de saldos
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-----------------------------------------------
METHOD GetLogSld() CLASS WMSDTCOrdemServicoExecute
Return Self:aLogSld
//-----------------------------------------------
/*/{Protheus.doc} ChecaPrior
Checa a prioridade
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-----------------------------------------------
METHOD ChecaPrior() CLASS WMSDTCOrdemServicoExecute
Local lRet       := .T.
Local cCont      := ""
Local cError     := ""
Local cParam     := SuperGetMv("MV_WMSPRIO",.F.,"")
Local aTamSx3    := TamSx3("D12_PRIORI")
Local oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})
Local aAreaD12   := D12->(GetArea())
	dbSelectArea("D12")
	D12->(dbGoTop())
	cCont := &cParam

	If !Empty(cError)
		lRet := .F.
		Self:cErro := STR0002 // Valor inválido rever parâmetro MV_WMSPRIO (Sequência de Prioridade).
	EndIf
	// Deve ser menor que o tamanho do campo menos as 4 posições fixas ZZ + (Parametro) + XX
	If lRet .And. Len(cCont) > aTamSx3[1]-4
		lRet := .F.
		Self:cErro := WmsFmtMsg(STR0003,{{"[VAR01]",LTrim(Str(aTamSx3[1]-4))}}) // Quantidade de caracteres da expressão configurada no parâmetro MV_WMSPRIO (Sequência de Prioridade) é maior que [VAR01].
	EndIf
	ErrorBlock(oLastError)
	If !lRet
		AADD(Self:aWmsAviso, WmsFmtMsg(STR0001,{{"[VAR01]",Self:GetDocto()+Iif(!Empty(Self:GetSerie()),"/"+AllTrim(Self:GetSerie()),'')},{"[VAR02]",Self:oProdLote:GetProduto()}}) + CLRF +Self:GetErro()) //"SIGAWMS - OS [VAR01] - Produto: [VAR02]"
	EndIf
	RestArea(aAreaD12)
Return lRet
//-----------------------------------------------
/*/{Protheus.doc} ExecuteDCF
Execução da ordem de serviço
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-----------------------------------------------
METHOD ExecuteDCF() CLASS WMSDTCOrdemServicoExecute
Local lRet       := .T.
Local nCont      := 0
Local nQtdOrdSer := Self:nQuant
Local cQuery     := ""
Local cMessError := ""
Local cAliasQry  := ""
Local aAux       := ""
Local nRecnoAnt  := Self:GetRecno()

	// Desconsidera ordens de serviço já executadas, não retorna o erro devido os casos de aglutinação de documento
	If Self:cStServ == '3'
		Return .T.
	EndIf
	
	If lRet .And. Self:LockDCF()
		If Self:cStServ == '3'
			Return .T.
		EndIf
		
		// Verifica servico com conferencia de entrada
		If Self:oServico:HasOperac({'6'})
			If !Self:oServico:ChkConfOrd(1)
				Self:cErro := STR0013 //Tarefa de conferência de entrada deve ser configurada antes das tarefas WMS Padrão!
				lRet := .F.
			EndIf
		EndIf
		// Verifica servico com conferencia de saída
		If lRet .And. Self:oServico:HasOperac({'7'})
			If !Self:oServico:ChkConfOrd(2)
				Self:cErro := STR0014 //Tarefa de conferência de saída deve ser configurada depois das tarefas WMS Padrão de expedição!
				lRet := .F.
			EndIf
		EndIf
		// Valida bloqueio produto (B1_MSBLQL)
		If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@cMessError)
			Self:cErro := cMessError
			lRet := .F.
		EndIf
		If lRet .And. !(Self:cStServ $ '1|2')
			lRet := .F.
			Self:cErro := WmsFmtMsg(STR0008,{{"[VAR01]",Self:cStServ}}) // Situação ([VAR01]) da ordem de serviço não permite que seja executada!
		EndIf
		// Verifica endereço
		If lRet .And. !Self:VldOrdEnd()
			Self:cErro := WmsFmtMsg(STR0009,{{"[VAR01]",IIf(Self:oServico:HasOperac({'3','4'}),STR0010,STR0011)}}) // Endereço [VAR01] não informado! // destino // origem
			lRet := .F.
		EndIf
		// Verifica parametro prioridade
		If lRet .And. !Self:ChecaPrior()
			lRet := .F.
		EndIf
		// Verifica se há documentos originados desse documento que ainda estejam pendentes
		If lRet .And. Self:ChkDepPend()
			lRet := .F.
		EndIf
		If lRet
			Self:aOrdAglu := {}
			If !Empty(Self:GetCodPln()) .Or. (Self:oServico:GetTipo() == '2' .And. SuperGetMv("MV_WMSACEX",.F.,"0") <> '0' .And. WmsCarga(Self:GetCarga()))
				//Busca ordens de serviços semelhantes para serem aglutinadas
				cQuery := " SELECT DCF.DCF_ID,"
				cQuery +=        " DCF.DCF_NUMSEQ,"
				cQuery +=        " DCF.DCF_QUANT,"
				cQuery +=        " DCF.DCF_DOCTO,"
				cQuery +=        " DCF.DCF_SERIE,"
				cQuery +=        " DCF.DCF_CLIFOR,"
				cQuery +=        " DCF.DCF_LOJA,"
				cQuery +=        " DCF.DCF_SEQUEN,"
				cQuery +=        " DCF.R_E_C_N_O_ RECNODCF"
				cQuery +=  " FROM "+RetSqlName("DCF")+" DCF"
				cQuery += " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
				cQuery +=   " AND DCF.DCF_SERVIC = '"+Self:oServico:GetServico()+"'"
				cQuery +=   " AND DCF.DCF_CODPRO = '"+Self:oProdLote:GetProduto()+"'"
				If !Empty(Self:GetCodPln())
					cQuery += " AND DCF.DCF_CODPLN = '"+Self:GetCodPln()+"'"
				ElseIf WmsCarga(Self:GetCarga())
					If SuperGetMv("MV_WMSACEX",.F.,"0") == '2' // Se aglutina por cliente
						cQuery += " AND DCF.DCF_CLIFOR = '"+Self:GetCliFor()+"'"
						cQuery += " AND DCF.DCF_LOJA = '"+Self:GetLoja()+"'"
					EndIf
					cQuery += " AND DCF.DCF_CARGA = '"+Self:GetCarga()+"'"
				EndIf
				If Self:oServico:GetTipo() == '2'
					cQuery += " AND DCF.DCF_LOCAL = '"+Self:oOrdEndOri:GetArmazem()+"'"
					cQuery += " AND DCF.DCF_ENDER = '"+Self:oOrdEndOri:GetEnder()+"'"
				Else
					cQuery += " AND DCF.DCF_LOCDES = '"+Self:oOrdEndDes:GetArmazem()+"'"
					cQuery += " AND DCF.DCF_ENDDES = '"+Self:oOrdEndDes:GetEnder()+"'"
				EndIf
				cQuery += " AND DCF.DCF_LOTECT = '"+Self:oProdLote:GetLoteCtl()+"'"
				cQuery += " AND DCF.DCF_NUMLOT = '"+Self:oProdLote:GetNumLote()+"'"
				cQuery += " AND DCF.DCF_STSERV <> '3'"
				cQuery += " AND DCF.R_E_C_N_O_ <> "+ AllTrim(Str(Self:GetRecno()))+""
				cQuery += " AND DCF.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasQry := GetNextAlias()
				dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
				While (cAliasQry)->(!EoF())
					// Caso alguma ordem de serviço da carga não esteja disponível para execução
					// não aglutina
					If Self:ChkDepPend((cAliasQry)->DCF_ID)
						lRet := .F.
						Exit
					EndIf
					AAdd(Self:aOrdAglu,{(cAliasQry)->DCF_ID,(cAliasQry)->DCF_QUANT,(cAliasQry)->RECNODCF,(cAliasQry)->DCF_SEQUEN,{}})
					nQtdOrdSer += (cAliasQry)->DCF_QUANT
					(cAliasQry)->(dbSkip())
				EndDo
				(cAliasQry)->(dbCloseArea())
			EndIf
			// Quando documentos aglutinados
			If Len(Self:aOrdAglu) > 0
				//Grava no array a ordem de serviço que encontra-se posicionada
				AAdd(Self:aOrdAglu,{Self:cIdDCF,Self:nQuant,Self:GetRecno(),Self:cSequen,{}})

				For nCont := 1 To Len(Self:aOrdAglu)
					// Seta o Status do Servico para Interrompido
					Self:GoToDCF(Self:aOrdAglu[nCont][3])
					Self:SetStServ('2')
					Self:SetOk("")
					Self:UpdateDCF(.F.) // Para não liberar o lock
					Self:UpdStatus()
				Next
				//Atribui valor total dos DCF encontradas para aglutinação
				Self:nQuant := nQtdOrdSer
				
				//Ordena o array pelo IDDCF
				ASort(Self:aOrdAglu, , , {|x,y|x[1] < y[1]})
			Else
				Self:SetStServ('2')
				Self:SetOk("")
				Self:UpdateDCF(.F.) // Para não liberar o lock
				Self:UpdStatus()
			EndIf

			Begin Transaction
				// Carrega os produtos a serem geradas as movimentacoes
				If Self:ChkDistr()
					lRet := Self:ExeDistPrd()
				Else
					lRet := Self:ExecutePrd()
				EndIf
				If lRet
					// Carrega os movimentos criados
					For nCont := 1 To Len(Self:aRecD12)
						AAdd(Self:aLibD12,Self:aRecD12[ncont])
					Next
					Self:aRecD12:= {}
					// Quando documentos aglutinados
					If !Empty(Self:aOrdAglu)
						For nCont := 1 to Len(Self:aOrdAglu)
							Self:GoToDCF(Self:aOrdAglu[nCont][3])
							// Atualiza status
							Self:SetStServ('3')
							Self:UpdateDCF()
							Self:UpdStatus()
						Next nCont
						Self:aOrdAglu := {}
						Self:GoToDCF(nRecnoAnt)
					Else
						// Atualiza status
						Self:SetStServ('3')
						Self:UpdateDCF()
						Self:UpdStatus()
					EndIf
				Else
					DisarmTransaction()
				EndIf
			End Transaction
		EndIf
		If !lRet
			AADD(Self:aWmsAviso, WmsFmtMsg(STR0001,{{"[VAR01]",Self:GetDocto()+Iif(!Empty(Self:GetSerie()),"/"+AllTrim(Self:GetSerie()),'')},{"[VAR02]",Self:oProdLote:GetProduto()}}) + CLRF +Self:GetErro()) // SIGAWMS - OS [VAR01] - Produto: [VAR02]
		EndIf

		Self:UnLockDCF()
	Else
		lRet := .F.
	EndIf
Return lRet
//-----------------------------------------------
/*/{Protheus.doc} ExecutePrd
Execução produto
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-----------------------------------------------
METHOD ExecutePrd() CLASS WMSDTCOrdemServicoExecute
Local lRet       := .T.
Local aProduto   := {}
Local aTarefa    := {}
Local nProdAux   := 0
Local nTarAux    := 0
Local nIdDCFAux  := 0
Local oFuncao    := Nil
	aProduto := Self:oProdLote:GetArrProd()
	Self:oServico:ServTarefa()
	aTarefa  := Self:oServico:GetArrTar()
	
	//Reserva os campos para as quantidades das atividades
	If !Empty(Self:aOrdAglu)
		For nIdDCFAux := 1 To Len(Self:aOrdAglu)
			For nProdAux := 1 To Len(aProduto)
				AAdd(Self:aOrdAglu[nIdDCFAux][5],{})
				For nTarAux := 1 To Len(aTarefa)
					AAdd(Self:aOrdAglu[nIdDCFAux][5][nProdAux],{Self:aOrdAglu[nIdDCFAux][2] * aProduto[nProdAux][2],0,'',0})
				Next
			Next
		Next
	EndIf
	// Produtos
	For nProdAux := 1 To Len(aProduto)
		Self:nProduto := nProdAux
		// Atribui quantidade multipla
		nQuant := (QtdComp(Self:nQuant * aProduto[Self:nProduto][2]) )
		// Tarefas
		For nTarAux := 1 To Len(aTarefa)
			Self:nTarefa := nTarAux
			// Atribui para oMovimento - oServico a ordem
			Self:oServico:SetOrdem(aTarefa[Self:nTarefa][1]) 			
			Self:oServico:LoadData()
			// Quando informado a ordem da tarefa poderão ser utilizadas as checagens de operação
			// Cria classe para regra derminada
			Do Case
				// Valida se é endereçamento, endereçamento crossdocking, transferencia, desfragmentação
				Case Self:oServico:ChkRecebi() .Or. Self:oServico:ChkTransf()
					// Valida se endereço destino informado
					If !Empty(Self:oOrdEndDes:GetEnder())
						oFuncao := WMSBCCTransferencia():New()
					Else
						oFuncao := WMSBCCEnderecamento():New()
						oFuncao:SetLogEnd(Self:aLogEnd)
					EndIf				
				// Valida se é conferencia de endereçamento
				Case Self:oServico:ChkConfEnt()
					oFuncao := WMSBCCConferenciaEntrada():New()
				// Valida se é conferencia de expedição
				Case Self:oServico:ChkConfSai()
					oFuncao := WMSBCCConferenciaSaida():New()
				// Valida se é processo de expedição
				Case Self:oServico:ChkSepara()
					//---------------------------------------
					// Trata os itens filhos dentro da classe
					//---------------------------------------
					If Self:nProduto > 1 .And. Empty(Self:oOrdEndOri:GetEnder())
						Loop
					EndIf
					//--------------------------------------------
					// Valida se endereço origem informado
					// Somente para produtos sem componente,
					// onde é digitado o endereço origem no pedido
					//--------------------------------------------
					If !Empty(Self:oOrdEndOri:GetEnder())
						oFuncao := WMSBCCTransferencia():New()
					Else
						oFuncao := WMSBCCSeparacao():New()
						oFuncao:SetContPrd(Self:nProduto)
						oFuncao:SetLogSld(Self:aLogSld)
						oFuncao:SetWmsReab(Self:aWmsReab)
					EndIf
				// Valida se é processo de reabastecimento
				Case Self:oServico:ChkReabast()
					oFuncao := WMSBCCAbastecimento():New()
				Otherwise
					oFuncao := WMSBCCCustomizacao():New()
			EndCase
			If lRet
				// Atribui o produto origem ao movimento
				// Atribui para oMovimento produto/lote/sub-lote
				oFuncao:oMovPrdLot:SetArmazem(Self:oProdLote:GetArmazem())
				oFuncao:oMovPrdLot:SetPrdOri(Self:oProdLote:GetPrdOri())
				oFuncao:oMovPrdLot:SetProduto(aProduto[Self:nProduto][1])
				oFuncao:oMovPrdLot:SetLoteCtl(Self:oProdLote:GetLoteCtl())
				oFuncao:oMovPrdLot:SetNumLote(Self:oProdLote:GetNumLote())
				oFuncao:oMovPrdLot:SetNumSer(Self:oProdLote:GetNumSer())
				oFuncao:oMovPrdLot:LoadData()
				// Valida possui segunda unidade de medida
				// e se possui fator de conversão
				If !oFuncao:oMovPrdLot:oProduto:oProdGen:ChkFatConv()
					Self:cErro  := oFuncao:oMovPrdLot:oProduto:oProdGen:GetErro()
					lRet := .F.
				EndIf
				If lRet
					// Atribui Servico x Tarefa
					oFuncao:oMovServic:SetServico(Self:oServico:GetServico())
					oFuncao:oMovServic:SetOrdem(Self:oServico:GetOrdem())
					oFuncao:oMovServic:LoadData()
					// Atribui Demais Dados
					If Self:oServico:ChkReabast()
						oFuncao:SetOrdServ(Self)
					Else
						oFuncao:SetOrdServ(Self:nRecno)
					EndIf
					oFuncao:SetQuant(nQuant)
					oFuncao:SetRecD12(Self:aRecD12)
					oFuncao:SetLibD12(Self:aLibD12)
					oFuncao:SetOrdAglu(Self:aOrdAglu)
					oFuncao:oOrdServ:nProduto := Self:nProduto
					oFuncao:oOrdServ:nTarefa := Self:nTarefa
					If !oFuncao:ExecFuncao()
						Self:cErro := oFuncao:GetErro()
						lRet := .F.
					EndIf
				EndIf
			EndIf
			// Erro sai do for
			If !lRet
				Exit
			EndIf
		Next
		// Erro sai do for
		If !lRet
			Exit
		EndIf
	Next
	If oFuncao != Nil
		oFuncao:Destroy()
	EndIf
Return lRet

METHOD ExecDesmon() CLASS WMSDTCOrdemServicoExecute
Local oCompEnder := WMSDTCProdutoComponente():New()
Local oEstEnder := WMSDTCEstoqueEndereco():New()

	oCompEnder:SetPrdCmp(Self:oProdLote:GetProduto())
	oCompEnder:LoadData(2)

	oEstEnder:oEndereco:SetArmazem( Self:oOrdEndOri:GetArmazem() )
	oEstEnder:oEndereco:SetEnder( Self:oOrdEndOri:GetEnder() )
	oEstEnder:oProdLote:SetArmazem( Self:oProdLote:GetArmazem() )
	oEstEnder:oProdLote:SetPrdOri( oCompEnder:GetPrdOri() )
	oEstEnder:oProdLote:SetProduto( Self:oProdLote:GetProduto() )
	oEstEnder:oProdLote:SetLoteCtl( Self:oProdLote:GetLoteCtl() )
	oEstEnder:oProdLote:SetNumLote( Self:oProdLote:GetNumLote() )
	oEstEnder:oProdLote:SetNumSer( Self:oProdLote:GetNumSer() )
	oEstEnder:SetQuant( Self:GetQuant() )
	oEstEnder:UpdSaldo("999",.T.,.F.,.T.,.F.,.F.)

	oEstEnder:SetPrdOri( Self:oProdLote:GetPrdOri() )
	oEstEnder:UpdSaldo("499",.T.,.F.,.F.,.F.,.F.)
Return

METHOD UpdateEnd() CLASS WMSDTCOrdemServicoExecute
Local lRet      := .T.
Local cQuery    := ""
Local aAreaDCF  := DCF->(GetArea())
Local aAreaSC9  := SC9->(GetArea())
Local cAliasDCF := ""
Local cAliasSC9 := ""
	// Preenche DCF com os endereco e estrutura escolhidos
	// Atualiza as outras ordens de serviço, caso existam
	cQuery := " SELECT DCF.R_E_C_N_O_ RECNODCF"
	cQuery +=   " FROM "+RetSqlName('DCF')+" DCF"
	cQuery +=  " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=    " AND DCF.DCF_SERVIC = '"+Self:oServico:GetServico()+"'"
	If WmsCarga(Self:GetCarga())
		cQuery += " AND DCF_CARGA = '"+Self:GetCarga()+"'"
	Else
		cQuery += " AND DCF_DOCTO = '"+Self:GetDocto()+"'"
		cQuery += " AND DCF_CLIFOR = '"+Self:GetCliFor()+"'"
		cQuery += " AND DCF_LOJA = '"+Self:GetLoja()+"'"
	EndIf
	If Self:oServico:HasOperac({'3','4'}) // Caso serviço tenha operação de separação, separação crossdocking
		cQuery += " AND DCF_LOCAL = '"+Self:oOrdEndDes:GetArmazem()+"'"
		cQuery += " AND DCF_ENDDES = '"+Space(TamSx3("DCF_ENDDES")[1])+"'"
	Else
		cquery += " AND DCF_LOCAL = '"+Self:oOrdEndOri:GetArmazem()+"'"
		cQuery += " AND DCF_ENDER = '"+Space(TamSx3("DCF_ENDER")[1])+"'"
	EndIf
	cQuery += " AND DCF.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasDCF := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCF,.F.,.T.)
	Do While (cAliasDCF)->(!Eof())
		DCF->(dbGoTo((cAliasDCF)->RECNODCF))
		RecLock('DCF', .F.)
		DCF->DCF_ENDER  := Self:oOrdEndOri:GetEnder()
		DCF->DCF_ENDDES := Self:oOrdEndDes:GetEnder()
		DCF->(MsUnLock())
		// Atualiza pedido
		If DCF->DCF_ORIGEM == "SC9"
			// Atualiza as liberações do pedido
			cQuery := "SELECT SC9.R_E_C_N_O_ RECNOSC9"
			cQuery +=  " FROM "+RetSqlName('SC9')+" SC9"
			cQuery += " WHERE SC9.C9_FILIAL = '"+xFilial('SC9')+"'"
			cQuery +=   " AND SC9.C9_SERVIC = '"+DCF->DCF_SERVIC+"'"
			If WmsCarga(DCF->DCF_CARGA)
				cQuery += " AND SC9.C9_CARGA   = '"+DCF->DCF_CARGA+"'"
			Else
				cQuery += " AND SC9.C9_PEDIDO  = '"+DCF->DCF_DOCTO+"'"
				cQuery += " AND SC9.C9_CLIENTE = '"+DCF->DCF_CLIFOR+"'"
				cQuery += " AND SC9.C9_LOJA    = '"+DCF->DCF_LOJA+"'"
			EndIf
			cQuery += " AND SC9.C9_ENDPAD  = '"+Space(TamSx3("C9_ENDPAD")[1])+"'"
			cQuery += " AND SC9.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasSC9 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSC9,.F.,.T.)
			Do While (cAliasSC9)->(!Eof())
				SC9->(dbGoTo((cAliasSC9)->RECNOSC9))
				RecLock('SC9', .F.)
				SC9->C9_ENDPAD := DCF->DCF_ENDDES
				SC9->(MsUnLock())
				(cAliasSC9)->(dbSkip())
			EndDo
			(cAliasSC9)->(dbCloseArea())
		EndIf
		(cAliasDCF)->(dbSkip())
	EndDo
	(cAliasDCF)->(dbCloseArea())
	RestArea(aAreaDCF)
	RestArea(aAreaSC9)
Return lRet

METHOD VldOrdEnd() CLASS WMSDTCOrdemServicoExecute
Local lRet      := .T.
Local lFindEnd  := .T.
Local cArmazem  := ""
Local cEndereco := ""

	If Self:oServico:HasOperac({'1','2','3','4'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking, separação, separação crossdocking
		If Self:oServico:HasOperac({'3','4'}) // Caso serviço tenha operação de separação, separação crossdocking
			cArmazem  := Self:oOrdEndDes:GetArmazem()
			cEndereco := Self:oOrdEndDes:GetEnder()
			lFindEnd  := Self:oOrdEndDes:LoadData()
		Else
			cArmazem  := Self:oOrdEndOri:GetArmazem()
			cEndereco := Self:oOrdEndOri:GetEnder()
			lFindEnd  := Self:oOrdEndOri:LoadData()
		EndIf
		// Força a utilização de um endereco destino caso o endereço encontra-se vazio ou o endereço preenchido é inválido.
		If Empty(cEndereco) .Or. (!Empty(cEndereco) .And. !lFindEnd)
			cEndereco := Space(TamSx3("D14_ENDER")[1])
			DLPergEnd(@cEndereco,.T.,.T.,IIf(Self:oServico:HasOperac({'3','4'}) ,'2','1'),cArmazem) // Identifique o destino do Serviço WMS:
			If Self:oServico:HasOperac({'3','4'}) // Caso serviço tenha operação de separação, separação crossdocking
				//Se o endereço que encontra-se na DCF é inválido, realiza a troca de endereços e ajusta a D14, DCF e demais tabelas
				If !Empty(Self:oOrdEndDes:GetEnder()) .And. !lFindEnd
					Self:UpdEndDes(cEndereco)
				Else //Caso o endereço vazio na DCF
					Self:oOrdEndDes:SetEnder(cEndereco)
					If Self:UpdateEnd()
						Self:LoadData()
					Else 
						lRet := .F.
					EndIf
				EndIf
			Else
				//Se o endereço que encontra-se na DCF é inválido, realiza a troca de endereços e ajusta a D14, DCF e demais tabelas
				If !Empty(Self:oOrdEndOri:GetEnder()) .And. !lFindEnd
					Self:UpdEndOri(cEndereco)
				Else //Caso o endereço vazio na DCF
					Self:oOrdEndOri:SetEnder(cEndereco)
					If Self:UpdateEnd()
						Self:LoadData()
					Else 
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
Return lRet


METHOD ExeDistPrd()  CLASS WMSDTCOrdemServicoExecute
Local lRet        := .T.
Local oOrdServAux := Nil
Local cAliasNew   := ""
Local lCarregou   := .F.
	
	// Busca as informações do documento de montagem/desmontagem
	cAliasNew := GetNextAlias()
	cQuery := " SELECT D0F.D0F_ENDER, D0F.D0F_QTDDIS"
	cQuery +=   " FROM "+RetSqlName("SD1")+" SD1, "+RetSqlName("D06")+" D06, "+RetSqlName("D0F")+" D0F"
	cQuery +=  " WHERE SD1.D1_FILIAL = '"+xFilial("SD1")+"'"
	cQuery +=    " AND SD1.D1_NUMSEQ = '"+Self:cNumSeq+"'"
	cQuery +=    " AND SD1.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D06.D06_FILIAL = '"+xFilial("D06")+"'"
	cQuery +=    " AND D06.D06_CODDIS = SD1.D1_CODDIS"
	cQuery +=    " AND D06.D06_SITDIS <> '3'"
	cQuery +=    " AND D06.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D0F.D0F_FILIAL = '"+xFilial("D0F")+"'"
	cQuery +=    " AND D0F.D0F_CODDIS = D06.D06_CODDIS"
	cQuery +=    " AND D0F.D0F_DOC = SD1.D1_DOC"
	cQuery +=    " AND D0F.D0F_SERIE = SD1.D1_SERIE"
	cQuery +=    " AND D0F.D0F_FORNEC = SD1.D1_FORNECE"
	cQuery +=    " AND D0F.D0F_LOJA = SD1.D1_LOJA"
	cQuery +=    " AND D0F.D0F_PRODUT = SD1.D1_COD"
	cQuery +=    " AND D0F.D0F_ITEM = SD1.D1_ITEM"
	cQuery +=    " AND D0F.D_E_L_E_T_ = ' '"
	cQuery +=  " ORDER BY D0F.D0F_ENDER"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasNew,.F.,.T.)
	If (cAliasNew)->(!Eof())
		oOrdServAux:= WMSDTCOrdemServico():New()
		// Carrega dados originais da ordem de serviço
		oOrdServAux:GoToDCF(Self:nRecno)
		lCarregou := .T.
	Else
		Self:cErro := WmsFmtMsg(STR0012,{{"[VAR01]",Self:GetDocto()}})  // Não encontrada a distribuição de produtos do documento [VAR01]!
		lRet := .F.		
	EndIf
	While lRet .And. (cAliasNew)->(!Eof())
		// Verifica se há endereço destino informado na distribuição
		Self:oOrdEndDes:SetArmazem(Self:oOrdEndDes:GetArmazem())
		If !Empty((cAliasNew)->D0F_ENDER)
			Self:oOrdEndDes:SetEnder((cAliasNew)->D0F_ENDER) // Endereço destino
		Else
			// Carrega dados endereço destino
			Self:oOrdEndDes:SetEnder(Self:oOrdEndDes:GetEnder())
		EndIf
		Self:oOrdEndDes:LoadData()
		Self:oOrdEndDes:ExceptEnd()
		// Atribui demais informações
		Self:SetQuant((cAliasNew)->D0F_QTDDIS)
		// Deverá grava na ordem de serviço as informações pois são utilizadas na geração das atividades
		Self:UpdateDCF(.F.)
		lRet := Self:ExecutePrd()
		(cAliasNew)->(dbSkip())
	EndDo
	(cAliasNew)->(dbCloseArea())
	If lRet .And. lCarregou
		// Recarrega a ordem de serviço para atualização das informações
		// Atribui dados endereco destino
		Self:oOrdEndDes:SetArmazem(oOrdServAux:oOrdEndDes:GetArmazem())
		Self:oOrdEndDes:SetEnder(oOrdServAux:oOrdEndDes:GetEnder()) // Endereço Origem
		Self:oOrdEndDes:LoadData()
		Self:oOrdEndDes:ExceptEnd()
		// Atribui o produto origem ao movimento
		// Demais informações
		Self:SetQuant(oOrdServAux:GetQuant())
		// Deverá atualizar a ordem de serviço com as informações originais
		Self:UpdateDCF(.F.)
	EndIf	
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdEndDes
Atualiza endereço destino antes de gerar D12
@author amanda.vieira	
@since 24/11/2016
@version 1.0
@param cNewEnd, character, (Novo endereço)
/*/
//--------------------------------------------------
METHOD UpdEndDes(cNewEnd) CLASS WMSDTCOrdemServicoExecute
Local lRet      := .T.	
Local lEndOri   := !Empty(Self:oOrdEndOri:GetEnder())

	// Verifica se endereço origem preenchi
	// Desfaz saida e entrada prevista
	If lEndOri
		lRet := Self:ReverseMI()
	EndIf
	// Atualiza endereço destino
	If lRet 
		Self:oOrdEndDes:SetEnder(cNewEnd)
		Self:UpdateDCF(.F.)
	EndIf
	// Verifca se endereço origem preechido
	// Refaz saida e entrada prevista
	If lRet .And. lEndOri 
		lRet := Self:MakeInput()
	EndIf
	 // Atualiza documentos com o endereço destino
	If lRet
		If Self:cOrigem == "DH1"
			// Atualiza o endereço na DH1 quando foi informado.
			DH1->(dbSetOrder(1)) // DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ
			DH1->(dbSeek(xFilial("DH1")+Self:cDocumento+Self:oOrdEndOri:GetArmazem()+Self:cNumSeq))
			Do While DH1->(!Eof()) .And. xFilial("DH1")+Self:cDocumento+Self:oOrdEndOri:GetArmazem()+Self:cNumSeq == DH1->(DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ)
				If Self:cIdDCF == DH1->DH1_IDDCF
					RecLock('DH1',.F.)
					DH1->DH1_LOCALI := cNewEnd
					DH1->(MsUnLock())
				EndIf
				DH1->(dbSkip())
			EndDo
		ElseIf Self:cOrigem == "SC9"
			SC9->(dbSetOrder(9)) // C9_FILIAL+C9_IDDCF
			If SC9->(dbSeek(xFilial("SC9")+Self:cIdDCF))
				SC6->(dbSetOrder(1)) // C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
				If SC6->(dbSeek(xFilial("SC6")+SC9->(C9_PEDIDO+C9_ITEM+C9_PRODUTO)))
					RecLock('SC6',.F.)
					SC6->C6_ENDPAD := cNewEnd
					SC6->(MsUnLock())
				EndIf
			EndIf
		EndIf
	EndIf
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdEndOri
Atualiza endereço origem antes de gerar D12
@author amanda.vieira	
@since 24/11/2016
@version 1.0
@param cNewEnd, character, (Novo endereço)
/*/
//--------------------------------------------------
METHOD UpdEndOri(cNewEnd) CLASS WMSDTCOrdemServicoExecute
Local lRet      := .T.
	// Desfaz o saldo do endereço origem
	lRet := Self:ReverseMA()
	// Atualiza endereço origem	
	If lRet 
		Self:oOrdEndOri:SetEnder(cNewEnd)
		Self:UpdateDCF()
	EndIf
	// Refaz saldo no endereço origem
	If lRet 
		lRet := Self:MakeArmaz()
	EndIf
	// Atualiza endereço origem
	If lRet .And. Self:cOrigem == "DH1"
		// Atualiza o endereço na DH1 quando foi informado.
		DH1->(dbSetOrder(1)) // DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ
		DH1->(dbSeek(xFilial("DH1")+Self:cDocumento+Self:oOrdEndDes:GetArmazem()+Self:cNumSeq))
		Do While DH1->(!Eof()) .And. xFilial("DH1")+Self:cDocumento+Self:oOrdEndDes:GetArmazem()+Self:cNumSeq == DH1->(DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ)
			If Self:cIdDCF == DH1->DH1_IDDCF
				RecLock('DH1',.F.)
				DH1->DH1_LOCALI := cNewEnd
				DH1->(MsUnLock())
			EndIf
			DH1->(dbSkip())
		EndDo
	EndIf	
Return lRet