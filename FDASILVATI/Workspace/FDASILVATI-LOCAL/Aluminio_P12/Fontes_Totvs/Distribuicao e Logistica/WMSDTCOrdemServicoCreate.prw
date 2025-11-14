#Include "Totvs.ch" 
#Include "WMSDTCOrdemServicoCreate.ch"
#Define CLRF  CHR(13)+CHR(10)
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0030
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0030()
Return Nil
//-------------------------------------------------
/*/{Protheus.doc} WMSDTCOrdemServicoCreate
Classe criação da ordem de serviço
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-------------------------------------------------
CLASS WMSDTCOrdemServicoCreate FROM WMSDTCOrdemServico
	// Data
	DATA cSeqSC9
	DATA cCf
	DATA cTipMov	
	// Method
	METHOD New() CONSTRUCTOR
	METHOD SetSeqSC9(cSeqSC9)
	METHOD SetCf(cCf)
	METHOD SetTipMov(cTipMov)
	METHOD CreateDCF()
	METHOD AssignSD1()
	METHOD AssignSD2()
	METHOD AssignDH1()
	METHOD AssignSC9()
	METHOD AssignDCF()
	METHOD AssignD0A()	
	METHOD FindCodRec()
	METHOD Destroy()
ENDCLASS
//-------------------------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-------------------------------------------------
METHOD New() CLASS WMSDTCOrdemServicoCreate
	_Super:New()
	Self:cSeqSC9 := PadR("",TamSx3("C9_SEQUEN")[1])
	Self:cCf     := PadR("",TamSx3("D3_CF")[1])
	Self:cTipMov := PadR("",TamSx3("D0B_TIPMOV")[1])
Return

METHOD Destroy() CLASS WMSDTCOrdemServicoCreate
	FreeObj(Self)
Return
//----------------------------------------
// Setters
//----------------------------------------
METHOD SetSeqSC9(cSeqSC9) CLASS WMSDTCOrdemServicoCreate
	Self:cSeqSC9 := PadR(cSeqSC9, TamSx3("C9_SEQUEN")[1])
Return

METHOD SetCf(cCf) CLASS WMSDTCOrdemServicoCreate
	Self:cCf := PadR(cCf, TamSx3("D3_CF")[1])
Return

METHOD SetTipMov(cTipMov) CLASS WMSDTCOrdemServicoCreate
	Self:cTipMov := PadR(cTipMov,TamSx3("D0B_TIPMOV")[1])
Return
//-------------------------------------------------
/*/{Protheus.doc} CreateDCF
Criação da ordem de serviço
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-------------------------------------------------
METHOD CreateDCF() CLASS WMSDTCOrdemServicoCreate
Local lRet := .T.
	Do Case
		Case Self:cOrigem == 'SD1'
			lRet := Self:AssignSD1()
		Case Self:cOrigem == 'SD2'
			lRet := Self:AssignSD2()
		Case Self:cOrigem == 'DH1'
			lRet := Self:AssignDH1()
		Case Self:cOrigem == 'SC9'
			lRet := Self:AssignSC9()
		Case Self:cOrigem == 'D0A'
			lRet := Self:AssignD0A()
		Case Self:cOrigem == 'DCF' .Or. Self:cOrigem == 'SD4'
			lRet := Self:AssignDCF()
	EndCase
	If !lRet
		AADD(Self:aWmsAviso, WmsFmtMsg(STR0001,{{"[VAR01]",Self:GetDocto()+Iif(!Empty(Self:GetSerie()),"/"+AllTrim(Self:GetSerie()),'')},{"[VAR02]",Self:oProdLote:GetProduto()}}) + CLRF +Self:GetErro()) //"SIGAWMS - OS [VAR01] - Produto: [VAR02]"
	EndIf	
Return lRet
//-------------------------------------------------
/*/{Protheus.doc} AssignSD1
Registra os dados as propriedades SD1
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-------------------------------------------------
METHOD AssignSD1() CLASS WMSDTCOrdemServicoCreate
Local lRet       := .T.
Local aAreaSD1   := SD1->(GetArea())
Local oSaldoADis := Nil

	If Empty(Self:cNumSeq)
		lRet := .F.
		Self:cErro := STR0002 // Dados para busca não foram informados!
	EndIf
	If lRet
		If xFilial("SD1")+Self:cNumSeq <> SD1->(D1_FILIAL+D1_NUMSEQ)
			SD1->(dbSetOrder(4))
			If !SD1->(dbSeek(xFilial("SD1")+Self:cNumSeq))
				lRet := .F.
			ElseIf !Empty(SD1->D1_IDDCF)
				Self:cErro := STR0003 // Documento já possui DFC Gerada
				lRet := .F.       
			EndIf
		EndIf
	EndIf
	// Valida se serviço foi informado
	If lRet .AND. Empty(SD1->D1_SERVIC)
		Self:cErro := STR0005 // Serviço não informado!
		lRet := .F.
	EndIf	
	// Valida se endereco foi informado
	If lRet .AND. Empty(SD1->D1_ENDER)
		Self:cErro := STR0006 // Endereco não informado!
		lRet := .F.
	EndIf
	
	If lRet
		Self:cDocumento:= SD1->D1_DOC
		Self:cSerie    := SD1->D1_SERIE
		Self:cCliFor   := SD1->D1_FORNECE
		Self:cLoja     := SD1->D1_LOJA
		Self:cStServ   := SD1->D1_STSERV
		Self:nQuant    := SD1->D1_QUANT
		Self:cRegra    := SD1->D1_REGWMS
		Self:cCodNorma := SD1->D1_CODNOR
		Self:cCodRec   := Self:FindCodRec() // Grava codigo do recebimento de conferência
	EndIf
	
	If lRet
		// Busca dados Endereco Destino
		Self:oOrdEndOri:SetArmazem(SD1->D1_LOCAL)
		Self:oOrdEndOri:SetEnder(SD1->D1_ENDER)
		If !Self:oOrdEndOri:LoadData()
			Self:cErro := Self:oOrdEndOri:GetErro()
			lRet := .F.
		EndIf
	EndIf
		
	If lRet
		// Busca dados Endereco Origem
		Self:oOrdEndDes:SetArmazem(SD1->D1_LOCAL)		
		// Busca dados Lote/Produto
		Self:oProdLote:SetArmazem(SD1->D1_LOCAL)
		Self:oProdLote:SetPrdOri(SD1->D1_COD)
		Self:oProdLote:SetProduto(SD1->D1_COD)
		Self:oProdLote:SetLoteCtl(SD1->D1_LOTECTL)
		Self:oProdLote:SetNumLote(SD1->D1_NUMLOTE)
		Self:oProdLote:SetNumSer("")
		Self:oProdLote:LoadData()
	EndIf
	// Valida bloqueio produto (B1_MSBLQL)
	If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
		lRet := .F.
	EndIf
	
	If lRet
		// Busca dados Servico
		Self:oServico:SetServico(SD1->D1_SERVIC)
		If !Self:oServico:LoadData()
			Self:cErro := Self:oServico:GetErro()
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
		// Grava DCF
		If Self:RecordDCF()
			// Grava entrada saldo doca
			If Self:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
				lRet := Self:MakeArmaz()
				If lRet .AND. !Empty(Self:oOrdEndDes:GetEnder())
					lRet := Self:MakeInput()
				EndIf
				// Quando parametrizado que atualiza saldo a distribuir
				// Caso serviço tenha operação de endereçamento, endereçamento crossdocking
				If lRet .And. SuperGetMV("MV_WMSBLQE",.F.,.F.)
					// Cria os saldos a distribuir
					oSaldoADis := WMSDTCSaldoADistribuir():New()					
					oSaldoADis:oOrdServ:SetIdDCF(Self:GetIdDCF())
					If !oSaldoADis:AssignD0G()
						Self:cErro := oSaldoADis:GetErro()
						lRet := .F.
					EndIf
				EndIf
			EndIf
			If lRet
				// Grava IDDCF na SD1
				RecLock('SD1', .F.)
				SD1->D1_STSERV := Self:cStServ
				SD1->D1_IDDCF  := Self:cIdDCF  // Incluir o campo IDDCF na SD1
				SD1->(MsUnLock())			
			EndIf
			// Verifica se o servico possue execução automatica
			If lRet .AND. Self:oServico:GetTpExec() == "2"
				AAdd(Self:aLibDCF,Self:cIdDCF)
			EndIf				
		EndIf
	EndIf
	RestArea(aAreaSD1)
Return lRet
//-------------------------------------------------
/*/{Protheus.doc} AssignSD2
Registra os dados as propriedades SD2
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-------------------------------------------------
METHOD AssignSD2() CLASS WMSDTCOrdemServicoCreate
Local lRet     := .T.
Local aAreaSD2 := SD2->(GetArea())
	If Empty(Self:cNumSeq)
		lRet                := .F. 
		Self:cErro := STR0002 // Dados para busca não foram informados!
	EndIf
	If lRet
		If xFilial("SD2")+Self:cNumSeq <> SD2->(D2_FILIAL+D2_NUMSEQ)
			SD2->(dbSetOrder(4))
			If !SD2->(dbSeek(xFilial("SD2")+Self:cNumSeq))
				lRet := .F.
			ElseIf !Empty(SD2->D2_IDDCF)
				lRet := .F.
				Self:cErro := STR0003 // Documento já possui DFC Gerada
			EndIf
		EndIf
	EndIf
	// Valida se serviço foi informado
	If lRet .AND. Empty(SD2->D2_SERVIC)
		Self:cErro := STR0005 // Serviço não informado!
		lRet := .F.
	EndIf

	If lRet 
		Self:cDocumento:= SD2->D2_DOC
		Self:cSerie    := SD2->D2_SERIE
		Self:cCliFor   := SD2->D2_CLIENTE
		Self:cLoja     := SD2->D2_LOJA
		Self:cStServ   := SD2->D2_STSERV
		Self:nQuant    := SD2->D2_QUANT
		Self:cArmazem  := SD2->D2_LOCAL
		Self:cRegra    := SD2->D2_REGWMS		
		// Busca dados endereco Origem
		Self:oOrdEndOri:SetArmazem(SD2->D2_LOCAL)
		Self:oOrdEndOri:SetEnder('')
		// Busca dados endereco Destino
		Self:oOrdEndDes:SetArmazem(SD2->D2_LOCAL)
		Self:oOrdEndDes:SetEnder('')
		// Busca dados lote/produto
		Self:oProdLote:SetArmazem(SD2->D2_LOCAL)
		Self:oProdLote:SetPrdOri(SD2->D2_COD)
		Self:oProdLote:SetProduto(SD2->D2_COD)
		Self:oProdLote:SetLoteCtl(SD2->D2_LOTECTL)
		Self:oProdLote:SetNumLote(SD2->D2_NUMLOTE)
		Self:oProdLote:SetNumSer(SD2->D2_NUMSERI)
		Self:oProdLote:LoadData()		
	EndIf
	// Valida bloqueio produto (B1_MSBLQL)
	If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
		lRet := .F.
	EndIf
	
	If lRet
		// busca dados servico
		Self:oServico:SetServico(SD2->D2_SERVIC)
		If !Self:oServico:LoadData()
			Self:cErro := Self:oServico:GetErro()
			lRet := .F.
		EndIf
	EndIf
	// Grava DCF
	If lRet
		If Self:RecordDCF()
			// Grava IDDCF na SD2
			RecLock('SD2', .F.)
			SD2->D2_STSERV := Self:cStServ
			SD2->D2_IDDCF  := Self:cIdDCF  // Incluir o campo IDDCF na SD2
			SD2->(MsUnLock())
		EndIf
	EndIf 
	// Verifica se o servico possue execução automatica
	If lRet .AND. Self:oServico:GetTpExec() == "2"
		AAdd(Self:aLibDCF,Self:cIdDCF)
	EndIf	
	RestArea(aAreaSD2)
Return lRet
//-------------------------------------------------
/*/{Protheus.doc} AssignDH1
Registra os dados as propriedades DH1
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//-------------------------------------------------
METHOD AssignDH1() CLASS WMSDTCOrdemServicoCreate
Local lRet       := .T.
Local aAreaDH1   := DH1->(GetArea())
Local aAreaSD3   := SD3->(GetArea())
Local oSaldoADis := Nil
Local cTm        := ""

	If (Empty(Self:GetDocto()) .Or. Empty(Self:oProdLote:GetArmazem()) .Or. Empty(Self:cNumSeq))
		lRet := .F. 
		Self:cErro := STR0002 // Dados para busca não foram informados!
	EndIf
	If lRet
		// Verifica se tabela n esta posicionada
		If xFilial("DH1")+Self:GetDocto()+Self:oProdLote:GetArmazem()+Self:cNumSeq <> DH1->(DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ)
			DH1->(dbSetOrder(1)) //"DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ"
			If !DH1->(dbSeek(xFilial("DH1")+Self:GetDocto()+Self:oProdLote:GetArmazem()+Self:cNumSeq))
				Self:cErro := WmsFmtMsg(STR0009,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Self:oProdLote:GetArmazem()},{"[VAR03]",Self:cNumSeq}}) // "Documento: [VAR01] Armazem: [VAR02] Número Sequencial: [VAR03] não encontrados! (DH1)"
				lRet := .F.
			ElseIf !Empty(DH1->DH1_IDDCF)
				Self:cErro := STR0003 // Documento já possui DFC Gerada
				lRet := .F.
			EndIf
		EndIf
	EndIf
	If lRet
		Self:cCF     := DH1->DH1_CF
		Self:cStServ := "1"
		Self:nQuant  := DH1->DH1_QUANT
		If Type("__cCodRec") == "C"
			Self:cCodRec := __cCodRec
		EndIf
		Self:cRegra  := "" //DH1->DH1_REGWMS		
		If DH1->DH1_TM > "500"
			// Verifica informacoes de lote/sub-lote
      		If Empty(Self:cRegra) .And. !Empty(DH1->DH1_LOTECT+DH1->DH1_NUMLOT)
         		Self:cRegra := "1"
      		EndIf
		EndIf
	EndIf
	If lRet	
		// Busca dados Servico
		Self:oServico:SetServico(DH1->DH1_SERVIC)
		If !Self:oServico:LoadData()
			Self:cErro := Self:oServico:GetErro()
			lRet := .F.
		EndIf
	EndIf

	If lRet .And. Self:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
		// Atualiza movimento estoque devolução
		lRet := Self:MakeDevSD3()
	EndIf
	If lRet		
		// Busca dados Lote/Produto
		Self:oProdLote:SetPrdOri(DH1->DH1_PRODUT)
		Self:oProdLote:SetLoteCtl(DH1->DH1_LOTECT)
		Self:oProdLote:SetNumLote(DH1->DH1_NUMLOT)
		Self:oProdLote:SetNumSer(DH1->DH1_NUMSER)
		Self:oProdLote:LoadData()
	EndIf
	
	// Valida produtos bloqueados SB1
	If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
		lRet := .F.
	EndIf
	
	// Validação do serviço x endereço informado.
	If lRet
		// Valida se endereço origem preenchido
		If !Empty(Self:oOrdEndOri:GetEnder()) .And. !Self:oOrdEndOri:LoadData()
			Self:cErro := Self:oOrdEndOri:GetErro()
			lRet := .F.
		EndIf
		// Valida se o endereço destino preenchido
		If lRet .And. !Empty(Self:oOrdEndDes:GetEnder()) .And. !Self:oOrdEndDes:LoadData()
			Self:cErro := Self:oOrdEndDes:GetErro()
			lRet := .F.
		EndIf
		
		If lRet
			If Self:oServico:HasOperac({'8'}) .And. Empty(Self:oOrdEndOri:GetEnder()) // Caso serviço tenha operação de transferencia
				Self:cErro := WmsFmtMsg(STR0010,{{"[VAR01]",Self:oServico:GetServico()},{"[VAR02]",Self:oServico:GetDesServ()}}) // Endereço origem não foi informado para o serviço: [VAR01] - [VAR02].
				lRet := .F.
			ElseIf Self:oServico:HasOperac({'1','2'}) .And. Empty(Self:oOrdEndOri:GetEnder()) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
				Self:cErro := WmsFmtMsg(STR0010,{{"[VAR01]",Self:oServico:GetServico()},{"[VAR02]",Self:oServico:GetDesServ()}}) // Endereço origem não foi informado para o serviço: [VAR01] - [VAR02].
				lRet := .F.
			ElseIf Self:oServico:HasOperac({'3','4'}) .And. Empty(Self:oOrdEndDes:GetEnder()) // caso serviço tenha operação de separação, separação crossdocking
				Self:cErro := WmsFmtMsg(STR0011,{{"[VAR01]",Self:oServico:GetServico()},{"[VAR02]",Self:oServico:GetDesServ()}}) // "Endereço destino não foi informado para o serviço: [VAR01] - [VAR02]."
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
	// Grava DCF
	If lRet
		If Self:RecordDCF()
			// Grava IDDCF na DH1
			DH1->(dbSetOrder(2))
			DH1->(dbSeek(xFilial("DH1")+Self:cDocumento+Self:cNumSeq)) //DH1_FILIAL+DH1_DOC+DH1_NUMSEQ
			Do While DH1->(!Eof()) .And. xFilial("DH1")+Self:cDocumento+Self:cNumSeq == DH1->(DH1_FILIAL+DH1_DOC+DH1_NUMSEQ)
				cTm := DH1->DH1_TM
				
				RecLock("DH1", .F.)
				DH1->DH1_STATUS := "1" // Não Iniciada
				DH1->DH1_IDDCF  := Self:cIdDCF
				DH1->(MsUnLock())
				DH1->(dbSkip())
			EndDo
			If lRet .And. Self:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
				// Grava IDDCF no SD3 criado antes da DCF
				SD3->(dbSetOrder(8))
				SD3->(dbSeek(xFilial("SD3")+Self:cDocumento+Self:cNumSeq)) //D3_FILIAL+D3_DOC+D3_NUMSEQ
				Do While SD3->(!Eof()) .And. xFilial("SD3")+Self:cDocumento+Self:cNumSeq == SD3->(D3_FILIAL+D3_DOC+D3_NUMSEQ)
					cTm := SD3->D3_TM
					
					RecLock("SD3",.F.)
					SD3->D3_IDDCF := Self:cIdDCF
					SD3->(MsUnLock())
					SD3->(dbSkip())
				EndDo
			EndIf
			If Self:oServico:HasOperac({'8'}) // Caso serviço tenha operação de transferencia
				// Atualiza estoque endereco com saida prevista
				lRet := Self:MakeOutput()
				If lRet .And. !Empty(Self:oOrdEndDes:GetEnder())
					lRet := Self:MakeInput()
				EndIf
			ElseIf Self:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
				// Grava saldo na doca quando enderecamento
				lRet := Self:MakeArmaz()
				If lRet .AND. !Empty(Self:oOrdEndDes:GetEnder())
					lRet := Self:MakeInput()
				EndIf				
				// Quando parametrizado que atualiza saldo a distribuir
				If lRet .And. SuperGetMV("MV_WMSBLQE",.F.,.F.) 
					// Cria os saldos a distribuir
					oSaldoADis := WMSDTCSaldoADistribuir():New()
					oSaldoADis:oOrdServ:SetIdDCF(Self:GetIdDCF())
					If !oSaldoADis:AssignD0G()
						Self:cErro := oSaldoADis:GetErro()
						lRet := .F.
					EndIf
				EndIf				
			ElseIf Self:oServico:HasOperac({'3','4'}) // Caso serviço tenha operação de separação, separação crossdocking
				If !Empty(Self:oOrdEndOri:GetEnder())
					lRet := Self:MakeOutput()
					If lRet
						lRet := Self:MakeInput()
					EndIf
				EndIf
			EndIf
			// Verifica se o servico possue execução automatica
			If lRet .AND. Self:oServico:GetTpExec() == "2"
				AAdd(Self:aLibDCF,Self:cIdDCF)
			EndIf			
		EndIf
	EndIf
	RestArea(aAreaDH1)   
	RestArea(aAreaSD3)
Return lRet
//-------------------------------------------------
/*/{Protheus.doc} AssignSC9
Registra os dados as propriedades SC9
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------------------
METHOD AssignSC9() CLASS WMSDTCOrdemServicoCreate
Local lRet     := .T.
Local aAreaSC9 := SC9->(GetArea())
Local aAreaSC5 := SC5->(GetArea())
Local cPedido  := ""
Local cItem    := ""

	If (Empty(Self:cDocumento) .OR. Empty(Self:cSerie);
		.OR. Empty(Self:cSeqSC9) .OR. Empty(Self:oProdLote:GetProduto()))
		lRet  := .F.
		Self:cErro := STR0002 // Dados para busca não foram informados!
	EndIf
	If lRet 
		cPedido := PadR(Self:cDocumento, TamSx3("C9_PEDIDO")[1])
		cItem   := PadR(Self:cSerie, TamSx3("C9_ITEM")[1])
		// Verifica se tabela n esta posicionada
		SC9->(dbSetOrder(1))
		If !SC9->(dbSeek(xFilial("SC9")+cPedido+cItem+Self:cSeqSC9+Self:oProdLote:GetProduto()))
			lRet := .F.
			Self:cErro := WmsFmtMsg(STR0008,{{"[VAR01]",cPedido},{"[VAR02]",cItem},{"[VAR03]",Self:cSeqSC9}}) // Não foi possível encontrar a liberação do Pedido/Item/Seq [VAR01]/[VAR02]/[VAR03].
		ElseIf !Empty(SC9->C9_IDDCF)
			Self:cIdDCF := SC9->C9_IDDCF
			If Self:ExisteDCF()
				lRet := .F.
				Self:cErro := STR0003 // Documento já possui DFC Gerada
			EndIf
		EndIf
		SC6->(dbSetOrder(1))
		SC6->(dbSeek(xFilial("SC6")+cPedido+cItem+Self:oProdLote:GetProduto()))		
	EndIf

	If lRet .AND. Empty(SC9->C9_SERVIC)
		Self:cErro := STR0005 // Serviço não informado!
		lRet := .F.
	EndIf
	
	If lRet
		Self:cStServ    := SC9->C9_STSERV
		Self:nQuant     := SC9->C9_QTDLIB
		Self:cRegra     := SC9->C9_REGWMS
		Self:cNumSeq    := ProxNum()
		// Verifica informacoes de lote/sub-lote
		If Empty(Self:cRegra) .And. !Empty(SC9->C9_LOTECTL+SC9->C9_NUMLOTE)
			Self:cRegra := "1"
		EndIf
		Self:cCarga  := SC9->C9_CARGA
		// Posicionar o Cabecalho do Pedido (SC5)³
		SC5->(DbSetOrder(1))
		If SC5->(DbSeek(xFilial('SC5')+SC9->C9_PEDIDO, .F.))
			Self:cCliFor:= SC5->C5_CLIENTE
			Self:cLoja  := SC5->C5_LOJACLI
		EndIf
		// Busca dados endereco
		Self:oOrdEndDes:SetArmazem(SC9->C9_LOCAL)
		Self:oOrdEndDes:SetEnder(SC9->C9_ENDPAD)
		Self:oOrdEndDes:LoadData()
		// Busca dados Endereco origem
		Self:oOrdEndOri:SetArmazem(SC9->C9_LOCAL)
		Self:oOrdEndOri:SetEnder(SC6->C6_LOCALIZ)
		// Busca dados lote/produto
		Self:oProdLote:SetArmazem(SC9->C9_LOCAL)
		Self:oProdLote:SetPrdOri(SC9->C9_PRODUTO)
		Self:oProdLote:SetLoteCtl(SC9->C9_LOTECTL)
		Self:oProdLote:SetNumLote(SC9->C9_NUMLOTE)
		Self:oProdLote:SetNumSer(SC9->C9_NUMSERI)
		Self:oProdLote:LoadData()	
	EndIf
	// Valida produtos bloqueados SB1
	If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
		lRet := .F.
	EndIf

	If lRet
		// Busca dados servico
		Self:oServico:SetServico(SC9->C9_SERVIC)
		If !Self:oServico:LoadData()
			Self:cErro := Self:oServico:GetErro()
			lRet := .F.
		EndIf
	EndIf
		// Grava DCF
	If lRet
		If Self:RecordDCF()
			// Atualiza estoque endereco com saida prevista
			// empenho do lote
			If lRet .And. Self:oServico:HasOperac({'3','4'}) // Caso serviço tenha operação de separação, separação crossdocking
				If lRet .And. !Empty(Self:oOrdEndOri:GetEnder())
					lRet := Self:MakeOutput()
					If lRet
						lRet := Self:MakeInput()
					EndIf
				EndIf
			EndIf			
			If lRet			
				// Grava IDDCF na SC9
				RecLock('SC9', .F.)
				SC9->C9_STSERV := Self:cStServ
				SC9->C9_IDDCF  := Self:cIdDCF
				SC9->(MsUnLock())
			EndIf
			// Verifica se o servico possue execução automatica
			If lRet .AND. Self:oServico:GetTpExec() == "2"
				AAdd(Self:aLibDCF,Self:cIdDCF)
			EndIf
		EndIf
	EndIf 
	RestArea(aAreaSC9)
	RestArea(aAreaSC5)
Return lRet
//-------------------------------------------------
/*/{Protheus.doc} AssignD0A
Criação da ordem de servico da montagem/Desmontagem

@author Alexsander.correa
@since 14/09/2015
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------------------
METHOD AssignD0A() CLASS WMSDTCOrdemServicoCreate
Local lRet      := .T.
Local aAreaD0B  := D0B->(GetArea())
Local cAliasD0B := Nil
Local cQuery    := ""
	cQuery := "SELECT D0B.R_E_C_N_O_ RECNOD0B"
	cQuery +=  " FROM "+RetSqlName('D0B')+" D0B"
	cQuery += " WHERE D0B.D0B_FILIAL = '"+xFilial('D0B')+"'"
	cQuery +=   " AND D0B.D0B_DOC = '"+Self:cDocumento+"'"
	cQuery +=   " AND D0B.D0B_TIPMOV = '"+Self:cTipMov+"'"
	cQuery +=   " AND D0B.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD0B := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0B,.F.,.T.)
	Do While lRet .And. (cAliasD0B)->(!Eof())
		D0B->(dbGoTo((cAliasD0B)->RECNOD0B))
		// Carrega o objeto com as informações do produto.	
		Self:oProdLote:SetArmazem(D0B->D0B_LOCAL)
		Self:oProdLote:SetPrdOri(D0B->D0B_PRDORI)
		Self:oProdLote:SetProduto(D0B->D0B_PRODUT)
		Self:oProdLote:SetLoteCtl(D0B->D0B_LOTECTL)
		Self:oProdLote:SetNumLote(D0B->D0B_NUMLOT)
		Self:oProdLote:LoadData()
		// Atribui endereço origem como vazio, pois será definido posteriormente na execução do serviço
		Self:oOrdEndOri:SetArmazem(D0B->D0B_LOCAL)
		Self:oOrdEndOri:SetEnder(D0B->D0B_ENDORI)
		Self:oOrdEndOri:LoadData()
		// Atribui endereço destino
		Self:oOrdEndDes:SetArmazem(D0B->D0B_LOCAL)
		Self:oOrdEndDes:SetEnder(D0B->D0B_ENDDES)
		Self:oOrdEndDes:LoadData()
		// Valida produtos bloqueados SB1
		If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
			lRet := .F.
		EndIf	
		If lRet
			// Carrega o objeto com as informações do serviço.
			If Self:cTipMov == '1'
				If !Empty(Self:oProdLote:GetSerTran()) // Serviço de transferência preenchido no cadastro SB5.
					Self:oServico:SetServico(Self:oProdLote:GetSerTran())
				Else
					Self:oServico:SetServico(Self:oServico:ChkServico('8')) // Retorna o primeiro serviço de transferência encontrado.
				EndIf
			Else
				If !Empty(Self:oProdLote:GetSerEnt()) // Serivço de endereçamento preenchido no cadastro SB5.
					Self:oServico:SetServico(Self:oProdLote:GetSerEnt())
				Else
					Self:oServico:SetServico(Self:oServico:ChkServico('1')) // Retorna o primeiro serviço de endereçamento encontrado.
				EndIf
			EndIF
			Self:oServico:LoadData()
			// Atribui quantidade
			Self:SetQuant(D0B->D0B_QUANT)
			If lRet	
				If Empty(Self:cNumSeq)
					Self:cNumSeq := ProxNum()
				EndIf		
				// Grava DCF
				If Self:RecordDCF()
					// Atualiza Saldo
					// Caso serviço tenha operação de transferencia
					If Self:oServico:HasOperac({'8'})
						// Atualiza estoque endereco com saida prevista
						lRet := Self:MakeOutput()
						If lRet .AND. !Empty(Self:oOrdEndDes:GetEnder())
							lRet := Self:MakeInput()
						EndIf
					Else
					 	// Caso serviço tenha operação de endereçamento, endereçamento crossdocking
						If Self:oServico:HasOperac({'1','2'})
							// Atualiza estoque endereco com saida prevista
							lRet := Self:MakeArmaz()
							If lRet .AND. !Empty(Self:oOrdEndDes:GetEnder())
								lRet := Self:MakeInput()
							EndIf
							// Quando parametrizado que atualiza saldo a distribuir
							If lRet .And. SuperGetMV("MV_WMSBLQE",.F.,.F.) 
								// Cria os saldos a distribuir
								oSaldoADis := WMSDTCSaldoADistribuir():New()
								oSaldoADis:oOrdServ:SetIdDCF(Self:GetIdDCF())
								If !oSaldoADis:AssignD0G()
									Self:cErro := oSaldoADis:GetErro()
									lRet := .F.
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
				If lRet
					// Atualiza a ordem de servico na Montagem/Desmontagem
					RecLock("D0B",.F.)
					D0B->D0B_IDDCF := Self:cIdDCF
					MsUnlock("D0B")			
				EndIf
				// Verifica se o servico possue execução automatica
				If lRet .AND. Self:oServico:GetTpExec() == "2"
					AAdd(Self:aLibDCF,Self:cIdDCF)
				EndIf				
			EndIf 
		EndIf
		(cAliasD0B)->(dbSkip())
	EndDo
	(cAliasD0B)->(dbCloseArea())
	RestArea(aAreaD0B)
Return lRet
//-------------------------------------------------
/*/{Protheus.doc} AssignDCF
Registra os dados as propriedades DCF
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------------------
METHOD AssignDCF() CLASS WMSDTCOrdemServicoCreate
Local lRet     := .T.
Local aAreaD0B := D0B->(GetArea())
	If (Empty(Self:cOrigem) .OR. Empty(Self:oProdLote:GetProduto()) .OR. Empty(Self:oServico:GetServico()) .OR. QtdComp(Self:nQuant)<=QtdComp(0))
		If Self:GetOrigem() <> "D0A" .AND. (Empty(Self:oOrdEndOri:GetArmazem()) .AND. Empty(Self:oOrdEndDes:GetArmazem())) .OR.(Empty(Self:oOrdEndOri:GetEnder()) .AND. Empty(Self:oOrdEndDes:GetEnder()))
		   lRet := .F. 
		   Self:cErro := STR0002 // Dados para busca não foram informados!
		EndIf
	EndIf
	If lRet
		// Busca dados endereco origem
		Self:oOrdEndOri:LoadData()
		// Busca dados endereco destino
		Self:oOrdEndDes:LoadData()
		// Busca dados lote/produto
		If !Empty(Self:oOrdEndOri:GetArmazem())
			Self:oProdLote:SetArmazem(Self:oOrdEndOri:GetArmazem())
		Else
			Self:oProdLote:SetArmazem(Self:oOrdEndDes:GetArmazem())
		EndIf
		If Empty(Self:oProdLote:GetPrdOri())
			Self:oProdLote:SetPrdOri(Self:oProdLote:GetProduto())
		EndIf
		Self:oProdLote:LoadData()
	EndIf
	// Valida produtos bloqueados SB1
	If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
		lRet := .F.
	EndIf	
	If lRet	
		// Busca dados servico
		Self:oServico:LoadData()
		If Empty(Self:cDocumento)
			Self:cDocumento :=  GetSX8Num('DCF', 'DCF_DOCTO'); ConfirmSx8()
		EndIf
		If Empty(Self:cNumSeq)
			Self:cNumSeq := ProxNum()
		EndIf		
		// Grava DCF
		If Self:RecordDCF()
			// Atualiza Saldo
			// Caso serviço tenha operação de transferencia
			If Self:oServico:HasOperac({'8'})
				// Atualiza estoque endereco com saida prevista
				lRet := Self:MakeOutput()
				If lRet .AND. !Empty(Self:oOrdEndDes:GetEnder())
					lRet := Self:MakeInput()
				EndIf
			Else
			 	// Caso serviço tenha operação de endereçamento, endereçamento crossdocking
				If Self:oServico:HasOperac({'1','2'})
					// Atualiza estoque endereco com saida prevista
					lRet := Self:MakeArmaz()
					If lRet .AND. !Empty(Self:oOrdEndDes:GetEnder())
						lRet := Self:MakeInput()
					EndIf
					// Quando parametrizado que atualiza saldo a distribuir
					If lRet .And. SuperGetMV("MV_WMSBLQE",.F.,.F.) 
						// Cria os saldos a distribuir
						oSaldoADis := WMSDTCSaldoADistribuir():New()
						oSaldoADis:oOrdServ:SetIdDCF(Self:GetIdDCF())
						If !oSaldoADis:AssignD0G()
							Self:cErro := oSaldoADis:GetErro()
							lRet := .F.
						EndIf
					EndIf					
				EndIf
			EndIf
			// Verifica se o servico possue execução automatica
			If lRet .AND. Self:oServico:GetTpExec() == "2"
				AAdd(Self:aLibDCF,Self:cIdDCF)
			EndIf			
		EndIf 
	EndIf
	RestArea(aAreaD0B)
Return lRet
//-------------------------------------------------
/*/{Protheus.doc} FindCodRec
Procura o código da conferencia de recebimento para atualizar
a ordem de serviço
@author Alexsander.correa
@since 14/09/2015
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------------------
METHOD FindCodRec() CLASS WMSDTCOrdemServicoCreate
Local cCodRec   := ""
Local cQuery    := ""
Local cAliasDCX := ""
	cQuery := "SELECT DCX_EMBARQ"
	cQuery +=  " FROM "+RetSqlName('DCX')+" DCX"
	cQuery += " WHERE DCX_FILIAL = '"+xFilial('DCX')+"'"
	cQuery +=   " AND DCX_DOC    = '"+Self:cDocumento+"'"
	cQuery +=   " AND DCX_SERIE  = '"+Self:cSerie+"'"
	cQuery +=   " AND DCX_FORNEC = '"+Self:cCliFor+"'"
	cQuery +=   " AND DCX_LOJA   = '"+Self:cLoja+"'"
	cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasDCX := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCX,.F.,.T.)
	If (cAliasDCX)->(!Eof())
		cCodRec := (cAliasDCX)->DCX_EMBARQ
	EndIf
	(cAliasDCX)->(dbCloseArea())
Return cCodRec