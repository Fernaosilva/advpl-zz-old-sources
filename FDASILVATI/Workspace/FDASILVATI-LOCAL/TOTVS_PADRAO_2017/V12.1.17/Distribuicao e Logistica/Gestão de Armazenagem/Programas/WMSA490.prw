#INCLUDE "PROTHEUS.CH"
#INCLUDE "WMSA490.CH"

//------------------------------------
/*/{Protheus.doc} WMSA490()
Carga de Saldos Iniciais
@author Felipe Machado de Oliveira 
@version P12
@Since 21/02/14
@obs Importação dos saldos iniciais por arquivo '.txt' 
/*/
//------------------------------------
Function WMSA490()
Local cArquivo := Space(100)
Local nHdlArq
Local cAliasTmp
Local aCampos := {}
Local aDiver := {}
Local oReport
Local aDadosArq := {}
Local lRet := .T.
Local lWmsNew   := SuperGetMv("MV_WMSNEW",.F.,.F.)

	If !IntWMS()
		MsgInfo(STR0042,STR0003) // O módulo de WMS não está ativo (MV_INTWMS). // Atenção
		Return
	EndIf
	
	// Validar se data de fechamento < data atual
	If SuperGetMv("MV_ULMES",.F.,"14990101") < dDataBase
		MsgInfo(STR0048,STR0003) // "Efetue o fechamento do mês, importação dos saldos iniciais deve ocorrer na mesma data do fechamento!" // Atenção
		Return
	EndIf

	If !lRet
		Return
	EndIf
	
	Msginfo(WmsFmtMsg(STR0036,{{"[VAR01]",Iif(!lWmsNew,"(SB9, SBJ, SBK)","(SB9, SBJ, D13, D14, D15)")}})) // Esse programa tem como objetivo realizar a distribuição nas tabelas de Saldos Iniciais (SB9, SBJ, SBK). Após essa execução é necessário executar a rotina de acerto Saldo Atual.
	
	While .T.
		cArquivo := cGetFile(STR0037+"|*.TxT|", OemToAnsi(OemToAnsi(STR0038)),,,.T. ) // Arquivo Texto (*.txt) // Selecione o Arquivo de Saldos Iniciais
		
		If !Empty(cArquivo) .And. WMSA490VAR(@cArquivo,@nHdlArq)
			Exit
		ElseIf Empty(cArquivo)
			Exit
		EndIf
	EndDo
	
	If !Empty(cArquivo)
		// Criação dos campos da tabela temporaria
		// Leitura do arquivo texto
		Processa({|| ProcRegua(0), Processa({|| WMSA490TAB(@cAliasTmp,@aCampos) } , STR0028, STR0029,.F.) , WMSA490ARQ(cArquivo,@aDiver,@aDadosArq) }, STR0028, STR0029,.F.) // Aguarde... // Lendo o Arquivo...
			
		If Len(aDiver) > 0
			aDadosArq := {}
			// Geracao do relatorio com as divergencias
			Processa({|| ProcRegua(0) , Processa({|| cAliasTmp := MntCargDad(cAliasTmp,aDiver,aCampos) } , STR0028, STR0030,.F.) , oReport:= WMSA490REL(aDiver,cAliasTmp) , oReport:PrintDialog() }, STR0028, STR0030,.F.) // Aguarde... // Gerando Relatório de Divergências...
		Else
			If Len(aDadosArq) > 0
				Processa({|| ProcRegua(0) , WMSA490PRC(aDadosArq) }, STR0028, STR0033,.F.) // Aguarde... // Gerando os Saldos Iniciais...
				If !lWmsNew
					Msginfo(STR0039) // Após a execução dessa rotina deverá ser rodado o programa de acerto de saldo, Miscelânia > Acertos > Saldo Atual.
				Else
					Msginfo(STR0047) // Após a execução dessa rotina deverá ser rodado o programa de acerto de saldo, Miscelânia > Processamentos > Refaz Saldos.
				EndIf
			EndIf
		EndIf	
		delTabTmp(cAliasTmp)
	EndIf
Return Nil
//------------------------------------
/*/{Protheus.doc} WMSA490VAR
Validacao do arquivo
@author Felipe Machado de Oliveira 
@version P12
@Since 21/02/14
@obs Valida o arquivo se o mesmo existe no diretorio informado 
/*/
//------------------------------------
Static Function WMSA490VAR(cArquivo,nHdlArq)
Local lRet := .T.
	
	If Upper(SubStr(AllTrim(cArquivo),Len(AllTrim(cArquivo))-3,Len(AllTrim(cArquivo)))) != ".TXT"
		cArquivo := Upper(AllTrim(cArquivo))+".TXT"
	Else
		cArquivo := AllTrim(cArquivo)
	EndIf
	
	If !FILE(cArquivo)
		Help(,,STR0003,,STR0004,1,0) // Atencao // Arquivo não existe para o diretorio informado
	   lRet := .F.
	Else
	   nHdlArq := FOPEN(cArquivo,0)
	   FSEEK(nHdlArq,0,2)
	EndIf
Return lRet
//------------------------------------
/*/{Protheus.doc} WMSA490TAB
Criação da tabela temporaria
@author Felipe Machado de Oliveira 
@version P12
@Since 21/02/14
@obs Criação da tabela temporaria para armazenar os dados do relatorio
/*/
//------------------------------------
Static Function WMSA490TAB(cAliasTmp,aCampos)
	
	Aadd(aCampos,{"INDREC","N",10,0})
	Aadd(aCampos,{"DIVER","C",100,0})
	Aadd(aCampos,{"CONTE","C",100,0})
	
	cAliasTmp := CriaTabTmp(aCampos,{"INDREC"},cAliasTmp)
Return Nil
//------------------------------------
/*/{Protheus.doc} WMSA490ARQ
Leitura e validação do arquivo
@author Felipe Machado de Oliveira 
@version P12
@Since 21/02/14
@obs Leitura e validaçao do conteudo do arquivo
/*/
//------------------------------------
Static Function WMSA490ARQ(cArquivo,aDiver,aDadosArq)
Local lRet      := .T.
Local nRecno    := 0
Local aLinha    := {}
Local cLinha    := ""
Local cQuery    := ""
Local cAliasSel := ""
Local nTotRec   := 0
Local cLinhaAux := ""
Local nNorma    := 0
Local lWmsNew   := SuperGetMv("MV_WMSNEW",.F.,.F.)
Local cFilArq   := ""
Local cLocal    := ""
Local cProduto  := ""
Local nQatu     := 0
Local cEndereco := ""
Local cLote     := ""
Local cSubLote  := ""
Local dDatValid := CtoD("  /  /    ")
Local cNumSerie := ""
Local nCusUni   := 0
Local cPrdOri   := ""
Local lRastro   := SuperGetMv("MV_RASTRO",.F.,"N") == "S"
	
	FT_FUse(cArquivo)
	FT_FGoTop()
	
	If lRet
		aDiver := {}
		While (!FT_FEOF())
			cLinha := FT_FReadLn()
			lRet := .T.
			nRecno++
			
			If !Empty(cLinha)
				cLinhaAux := StrTran(cLinha,";")
				If (Len(cLinhaAux) != (Len(cLinha) - 10)) .And. (Len(cLinhaAux) != (Len(cLinha) - 11))
					lRet := .F.
					MsgAlert(STR0040+AllTrim(Str(nRecno)),STR0003) // Arquivo inconsistente! Existem informações a menos ou a mais na linha:  // Atenção
				EndIf
			EndIf
			
			If lRet .And. !Empty(cLinha)
				aLinha    := Separa(cLinha,';')
				cFilArq   := PadR(aLinha[1],TamSx3("B9_FILIAL")[1])  // Filial
				cLocal    := PadR(aLinha[2],TamSx3("B9_LOCAL")[1])   // Armazem
				cProduto  := PadR(aLinha[3],TamSx3("B9_COD")[1])     // Codigo do produto
				nQatu     := Val(aLinha[4])                          // Quantidade
				cEndereco := PadR(aLinha[5],TamSx3("BK_LOCALIZ")[1]) // Endereço
				cLote     := PadR(aLinha[6],TamSx3("BJ_LOTECTL")[1]) // Lote
				cSubLote  := PadR(aLinha[7],TamSx3("BJ_NUMLOTE")[1]) // Sub-Lote
				dDatValid := aLinha[8]                               // Data de Validade
				cNumSerie := PadR(aLinha[9],TamSx3("BK_NUMSERI")[1]) // Numero de serie
				cPrdOri   := PadR(aLinha[10],TamSx3("D11_PRODUT")[1])// Produto Origem
				nCusUni   := aLinha[11]                              // Custo

				If Empty(cFilArq)
					aAdd(aDiver,{nRecno,STR0032,cFilArq}) // Filial não informada.
					lRet := .F.
				Else
					If WMSA490VFL(cFilArq)
						aAdd(aDiver,{nRecno,STR0005,cFilArq}) // Filial não encontrada.
						lRet := .F.
					EndIf
				EndIf
				If Empty(cLocal)
					aAdd(aDiver,{nRecno,STR0006,cLocal}) // Armazém não informado.
			   		lRet := .F.
				Else
					dbSelectArea("NNR")
					NNR->(dbSetOrder(1))
					If !NNR->(dbSeek(IIF(Empty(xFilial("NNR")),Space(TamSx3("NNR_FILIAL")[1]),cFilArq)+cLocal))
						aAdd(aDiver,{nRecno,STR0007,cLocal}) // Armazém não cadastrado no NNR.
						lRet := .F.
					EndIf
				EndIf
				If Empty(cProduto)
					aAdd(aDiver,{nRecno,STR0008,cProduto}) // Produto não informado.
					lRet := .F.
				Else
					DBSelectArea("SB1")
					SB1->(DBSetOrder(1)) // B1_FILIAL+B1_COD
					IF !SB1->(dbSeek(IIF(Empty(xFilial("SB1")),Space(TamSx3("B1_FILIAL")[1]),cFilArq)+cProduto))
						aAdd(aDiver,{nRecno,STR0009,cProduto}) // Produto não cadastrado no SB1.
						lRet := .F.
					Else
						If !IntWMS(SB1->B1_COD)
							aAdd(aDiver,{nRecno,STR0010,cEndereco}) // Produto sem controle WMS.
							lRet := .F.
						EndIf
						If !Empty(cLote) .And. !SB1->B1_RASTRO $ "LS"
							aAdd(aDiver,{nRecno,STR0013,cLote}) // Produto sem controle de lote
							lRet := .F.
						EndIf
						If SB1->B1_RASTRO == "L" .And. Empty(cLote)
							aAdd(aDiver,{nRecno,STR0034,cLote}) // Lote não informado.
							lRet := .F.
						EndIf
						If SB1->B1_RASTRO == "S" .And. (Empty(cLote) .Or. Empty(cSubLote))
							aAdd(aDiver,{nRecno,STR0035,cLote+";"+cSubLote}) // Lote e Sub-Lote devem ser informados.
							lRet := .F.
						EndIf
						If !Empty(cLote) .And. !lRastro
							aAdd(aDiver,{nRecno,STR0014,"N"}) // O parametro MV_RASTRO nao esta correto
							lRet := .F.
						EndIf
					EndIf
				Endif
				If nQatu == 0
					aAdd(aDiver,{nRecno,STR0017,"0"}) // Quantidade deve ser maior que zero.
					lRet := .F.
				Else
					nNorma := DLQtdNorma(cProduto,cLocal,Posicione("SBE",1,xFilial("SBE")+cLocal+cEndereco,"BE_ESTFIS"),,,cEndereco,,)
					If nQatu > nNorma
						aAdd(aDiver,{nRecno, STR0041 + AllTrim(Str(nNorma)) ,AllTrim(str(nQatu))}) // Quantidade maior que a norma do endereço. Norma:
						lRet := .F.
					EndIf
				Endif
				If !Empty(cLote) .And. Empty(dDatValid)
					aAdd(aDiver,{nRecno,STR0018,dDatValid}) // Data de validade não informada.
					lRet := .F.
				EndIf
				If Empty(cEndereco)
					aAdd(aDiver,{nRecno,STR0019,cEndereco}) // Endereço não informado.
					lRet := .F.
				Else
					dbSelectArea("SBE")
					SBE->(dbSetOrder(1))
					If !SBE->(dbSeek(IIF(Empty(xFilial("SBE")),Space(TamSx3("BE_FILIAL")[1]),cFilArq)+cLocal+cEndereco))
						aAdd(aDiver,{nRecno,STR0020,cEndereco}) // Endereço não cadastrado na SBE.
						lRet := .F.
					EndIf
				Endif
				
				If lWmsNew
					cQuery := " SELECT COUNT(*) AS TOTRECNO FROM  "+RETSQLNAME('D14')
					cQuery +=  " WHERE D14_FILIAL = '"+IIF(Empty(xFilial("D14")),Space(TamSx3("D14_FILIAL")[1]),cFilArq)+"'"
					cQuery +=    " AND D14_LOCAL = '"+cLocal+"'"
					cQuery +=    " AND D14_PRODUT = '"+cProduto+"'"
					cQuery +=    " AND D14_ENDER = '"+cEndereco+"'" 
					cQuery +=    " AND D14_QTDEST >= 0"
					cQuery +=    " AND D_E_L_E_T_ = ' '"
				Else
					cQuery := " SELECT COUNT(*) AS TOTRECNO FROM  "+RETSQLNAME('SBF')
					cQuery +=  " WHERE BF_FILIAL = '"+IIF(Empty(xFilial("SBF")),Space(TamSx3("BF_FILIAL")[1]),cFilArq)+"'"
					cQuery +=    " AND BF_LOCAL = '"+cLocal+"' "
					cQuery +=    " AND BF_PRODUTO = '"+cProduto+"' "
					cQuery +=    " AND BF_LOCALIZ = '"+cEndereco+"' "
					cQuery +=    " AND BF_QUANT >= 0 "
					cQuery +=    " AND D_E_L_E_T_ = ' '"
				EndIf
				cQuery := ChangeQuery(cQuery)
				cAliasSel := GetNextAlias()
				dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSel,.F.,.T.)
				dbSelectArea(cAliasSel)
				If !(cAliasSel)->(EOF())
					nTotRec := (cAliasSel)->TOTRECNO
					If nTotRec > 0
						aAdd(aDiver,{nRecno,WmsFmtMsg(STR0023,{{"[VAR01]",IIf(!lWmsNew,"SBF","D14")}}),cEndereco}) // Ja existe saldo por endereco [VAR01].
						lRet := .F.     
					Endif
				EndIf
				(cAliasSel)->(dbCloseArea())
				
				If lWmsNew
					If Empty(cPrdOri)
						aAdd(aDiver,{nRecno,STR0043,cPrdOri}) // Produto Origem não informado.
						lRet := .F.
					Else
						If cPrdOri != cProduto
							dbSelectArea("D11")
							D11->(dbSetOrder(3))
							If !D11->(dbSeek(Iif(Empty(xFilial("D11")),Space(TamSx3("D11_FILIAL")[1]),cFilArq)+cPrdOri))
								aAdd(aDiver,{nRecno,STR0044,cPrdOri}) // Produto Origem não cadastrado no D11.
								lRet := .F.
							Else
								If !D11->(dbSeek(Iif(Empty(xFilial("D11")),Space(TamSx3("D11_FILIAL")[1]),cFilArq)+cPrdOri+cProduto))
									aAdd(aDiver,{nRecno,WmsFmtMsg(STR0045,{{"[VAR01]",cProduto}}),cPrdOri}) // Produto Origem não é origem do produto [VAR01].
									lRet := .F.
								EndIf
							EndIf
						Else
							If D11->(dbSeek(Iif(Empty(xFilial("D11")),Space(TamSx3("D11_FILIAL")[1]),cFilArq)+cProduto))
								aAdd(aDiver,{nRecno,WmsFmtMsg(STR0046,{{"[VAR01]",cProduto}}),cProduto}) // "Produto [VAR01] possui estrutura, informe os seus componentes."								                              
								lRet := .F.
							EndIf
						EndIf
					Endif
				EndIf
				
				If Len(aDiver) == 0
					// Ajusta lote e sublote
					If !Rastro(cProduto)
						cLote     := Space(TamSx3("D15_LOTECT")[1])
						cSubLote  := Space(TamSx3("D15_NUMLOT")[1])
						dDatValid := CtoD("  /  /    ")
					ElseIf !Rastro(cProduto,"S")
						cSubLote  := Space(TamSx3("D15_NUMLOT")[1])
					Else
						cNumSerie := Space(TamSx3("D15_NUMSER")[1])
					EndIf
				
					aAdd(aDadosArq, {;
						cFilArq,;          // [01] Filia de referência do Protheus
						cLocal,;           // [02] Almoxarifado
						cProduto,;         // [03] Codigo do Produto
						nQatu,;            // [04] Quantidade
						cEndereco,;        // [05] Endereco Armazenado
						cLote,;            // [06] Lote
						cSubLote,;         // [07] Sub-Lote
						StoD(dDatValid),;  // [08] Validade do Lote
						cNumSerie,;        // [09] Numero de serie
						cPrdOri,;          // [10] Produto Origem
						nCusUni         }) // [11] Custo unitario do produto
				EndIf
			Else
				If !Empty(cLinha)
					aDiver := {}
					aDadosArq := {}
					Exit
				EndIf
			EndIf
			FT_FSkip()
		EndDo
	EndIf
	
	FT_FUse()
Return lRet
//------------------------------------
/*/{Protheus.doc} WMSA490VFL()
Validação da Filial
@author Felipe Machado de Oliveira 
@version P12
@Since 21/02/14
@obs Realiza a validação da Filial informada no arquivo
/*/
//------------------------------------
Static Function WMSA490VFL(cFil)
Local aAreaSM0
Local lRet := .T.
	
	dbSelectArea("SM0")
	aAreaSM0 := SM0->( GetArea() )
	SM0->( dbSetOrder(1) )
	SM0->( dbSeek(cEmpAnt) )
	While SM0->( !EOF() ) .And. (AllTrim(SM0->M0_CODIGO) == AllTrim(cEmpAnt))
		If !SM0->( Deleted() )
			If AllTrim(cFil) == AllTrim(SM0->M0_CODFIL)
				lRet := .F.
			EndIf
		EndIf
		SM0->( dbSkip() )
	EndDo
	
	RestArea(aAreaSM0)
Return lRet
//------------------------------------
/*/{Protheus.doc} WMSA490REL()
Geração do relatório com as divergências
@author Felipe Machado de Oliveira 
@version P12
@Since 21/02/14
@obs Realiza um relatório com base nos dados da tabela temporária
/*/
//------------------------------------
Static Function WMSA490REL(aDiver,cAliasTmp)
Local cTitle := OemToAnsi(STR0024) // Divergências Carga Inicial
Local oReport
Local oSection
	// Criacao do componente de impressao
	oReport := TReport():New('WMSA490',cTitle,,{|oReport| ReportPrint(oReport,cAliasTmp)},cTitle)
	oSection := TRSection():New(oReport,STR0025,{cAliasTmp},) // Divergência
	
	TRCell():New(oSection,"INDREC",cAliasTmp,STR0026) // Linha
	TRCell():New(oSection,"DIVER",cAliasTmp,STR0031)  // Mensagem
	TRCell():New(oSection,"CONTE",cAliasTmp,STR0027)  // Conteudo
Return oReport
//------------------------------------
/*/{Protheus.doc} ReportPrint()
Impressão do relatório
@author Felipe Machado de Oliveira 
@version P12
@Since 21/02/14
@obs Impressão do relatório
/*/
//------------------------------------
Static Function ReportPrint(oReport,cAliasTmp)
Local oSection1 := oReport:Section(1)
	
	MakeSqlExpr(oReport:GetParam())
	
	oReport:SetMeter((cAliasTmp)->(RecCount()))
	dbSelectArea(cAliasTmp)
	(cAliasTmp)->(dbSetOrder(1))
	(cAliasTmp)->(dbGoTop())
	
	oSection1:Init()
	oSection1:Cell("INDREC"):SetSize(4)
	oSection1:Cell("DIVER"):SetSize(60)
	oSection1:Cell("CONTE"):SetSize(20)
	
	While !oReport:Cancel() .And. !(cAliasTmp)->(Eof())
		oSection1:Cell("INDREC"):Show()
		oSection1:Cell("DIVER"):Show()
		oSection1:Cell("CONTE"):Show()
	
		oSection1:PrintLine()
		oReport:SkipLine()
		
		(cAliasTmp)->(dbSkip())
	EndDo
	oSection1:Finish()
Return Nil
//------------------------------------
/*/{Protheus.doc} ReportPrint()
Processamento dos dados
@author Felipe Machado de Oliveira 
@version P12
@Since 21/02/14
@obs Realiza a carga dos saldos nas tabelas envolvidas
/*/
//------------------------------------
Static Function WMSA490PRC(aDadosArq)
Local lWmsNew    := SuperGetMv("MV_WMSNEW",.F.,.F.)
Local oMovEstEnd := IIf(lWmsNew,WMSDTCMovimentosEstoqueEndereco():New(),Nil)
Local oEstEnder  := IIf(lWmsNew,WMSDTCEstoqueEndereco():New(),Nil)
Local lProcess   := .F.
Local nI         := 0
Local cFilArq    := ""
Local cLocal     := ""
Local cProduto   := ""
Local nQatu      := 0
Local cEndereco  := ""
Local cLote      := ""
Local cSubLote   := ""
Local dDatValid  := CtoD("  /  /    ")
Local cNumSerie  := ""
Local nCusUni    := 0
Local cPrdOri    := ""

	Begin Transaction
		For nI := 1 To Len(aDadosArq)
			cFilArq   := aDadosArq[nI][1]  // Filia de referência do Protheus
			cLocal    := aDadosArq[nI][2]  // Almoxarifado
			cProduto  := aDadosArq[nI][3]  // Codigo do Produto
			nQatu     := aDadosArq[nI][4]  // Quantidade
			cEndereco := aDadosArq[nI][5]  // Endereco Armazenado
			cLote     := aDadosArq[nI][6]  // Lote
			cSubLote  := aDadosArq[nI][7]  // Sub-Lote
			dDatValid := aDadosArq[nI][8]  // Data de Validade
			cNumSerie := aDadosArq[nI][9]  // Numero de serie
			cPrdOri   := aDadosArq[nI][10] // Produto Origem
			nCusUni   := aDadosArq[nI][11] // Custo unitario do produto
			// Processo
			If !lWmsNew
				// Se o produto tiver controle de endereçamento , gerar um registro
				// na tabela de Saldos Iniciais por Endereco (SBK), 
				// verificar a chave: BK_FILIAL+BK_COD+BK_LOCAL+BK_LOTECTL+BK_NUMLOTE+ BK_LOCALIZ+BK_NUMSERI+DTOS(BK_DATA), 
				// quando ja existir, devera somente incrementar os campos de quantidade:
				dbSelectArea("SBK")
				SBK->(dbSetOrder(1)) // BK_FILIAL+BK_COD+BK_LOCAL+BK_LOTECTL+BK_NUMLOTE+ BK_LOCALIZ+BK_NUMSERI+DTOS(BK_DATA)
				If SBK->(dbSeek(IIF(Empty(xFilial("SBK")),Space(TamSx3("BK_FILIAL")[1]),cFilArq)+cProduto+cLocal+cLote+cSubLote+cEndereco+cNumSerie+DTOS(dDataBase) ) )
					RecLock("SBK",.F.)
					SBK->BK_QINI	+= nQatu
					SBK->BK_QISEGUM	+= ConvUM(cProduto,nQatu,0,2)
					SBK->(MsUnLock())
				Else
					RecLock("SBK",.T.)
					SBK->BK_FILIAL	:= IIF(Empty(xFilial("SBK")),Space(TamSx3("BK_FILIAL")[1]),cFilArq)
					SBK->BK_COD		:= cProduto
					SBK->BK_LOCAL	:= cLocal
					SBK->BK_DATA	:= dDataBase
					SBK->BK_LOTECTL	:= cLote
					SBK->BK_NUMLOTE	:= cSubLote
					SBK->BK_LOCALIZ	:= cEndereco
					SBK->BK_NUMSERI	:= cNumSerie
					SBK->BK_QINI	:= nQatu
					SBK->BK_QISEGUM	:= ConvUM(cProduto,nQatu,0,2)
					SBK->(MsUnLock())
				EndIf
			Else
				// Considera a tabela de saldos iniciais D15 quando o novo wms está ativo
				// Carrega dados para Estoque por Endereço
				oEstEnder:oEndereco:SetArmazem(cLocal)
				oEstEnder:oEndereco:SetEnder(cEndereco)
				oEstEnder:oProdLote:SetArmazem(cLocal)   // Armazem
				oEstEnder:oProdLote:SetPrdOri(cPrdOri)   // Produto Origem
				oEstEnder:oProdLote:SetProduto(cProduto) // Componente
				oEstEnder:oProdLote:SetLoteCtl(cLote)    // Lote do produto principal que deverá ser o mesmo no componentes
				oEstEnder:oProdLote:SetNumLote(cSubLote) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
				oEstEnder:oProdLote:SetNumSer(cNumSerie) // Numero de serie
				oEstEnder:oProdLote:SetDtValid(dDatValid)
				oEstEnder:SetQuant(QtdComp(nQatu))
				// Realiza Entrada Armazem Estoque por Endereço
				oEstEnder:UpdSaldo('499',.T. /*lEstoque*/,.F. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/)
				// Carrega dados Movimentos Estoque Endereço
				// Produto/Lote
				oMovEstEnd:oMovPrdLot:SetArmazem(cLocal)
				oMovEstEnd:oMovPrdLot:SetPrdOri(cPrdOri)
				oMovEstEnd:oMovPrdLot:SetProduto(cProduto)
				oMovEstEnd:oMovPrdLot:SetLoteCtl(cLote)
				oMovEstEnd:oMovPrdLot:SetNumLote(cSubLote)
				oMovEstEnd:oMovPrdLot:SetNumSer(cNumSerie)
				oMovEstEnd:oMovPrdLot:LoadData()
				// Endereço
				oMovEstEnd:oEndereco:SetArmazem(cLocal)
				oMovEstEnd:oEndereco:SetEnder(cEndereco)
				oMovEstEnd:oEndereco:LoadData()
				// Quantidade
				oMovEstEnd:SetQtdEst(QtdComp(nQatu))
				// Realiza Entrada no Endereço Origem
				oMovEstEnd:MovEstEnter()
				lProcess := .T.
			EndIf	
		Next nI
	
		If lWmsNew
			// Apenas quando é novo WMS, ajusta o array aDadosArq transformando os produtos 
			// filhos no produto pai para atualização do SB9 e SBJ.
			RefazArray(@aDadosArq)
		EndIf
		
		For nI := 1 To Len(aDadosArq)
			cFilArq   := aDadosArq[nI][1]  // Filia de referência do Protheus
			cLocal    := aDadosArq[nI][2]  // Almoxarifado
			cProduto  := aDadosArq[nI][3]  // Codigo do Produto
			nQatu     := aDadosArq[nI][4]  // Quantidade
			cEndereco := aDadosArq[nI][5]  // Endereco Armazenado
			cLote     := aDadosArq[nI][6]  // Lote
			cSubLote  := aDadosArq[nI][7]  // Sub-Lote
			dDatValid := aDadosArq[nI][8]  // Data de Validade
			cNumSerie := aDadosArq[nI][9]  // Numero de serie
			cPrdOri   := aDadosArq[nI][10] // Produto Origem
			nCusUni   := aDadosArq[nI][11] // Custo unitario do produto
			
			// Para cada linha de dados gerar um registro na tabela de Saldos Iniciais (SB9), 
			// verificar a chave: B9_FILIAL+B9_COD+B9_LOCAL+DTOS(B9_DATA), quando ja existir,
			// devera somente incrementar os campos de quantidade e custo:
			dbSelectArea("SB9")
			SB9->(dbSetOrder(1)) // B9_FILIAL+B9_COD+B9_LOCAL+DTOS(B9_DATA)
			If SB9->(dbSeek(IIF(Empty(xFilial("SB9")),Space(TamSx3("B9_FILIAL")[1]),cFilArq)+cProduto+cLocal+DTOS(dDataBase)))
				RecLock("SB9",.F.)
				SB9->B9_QINI     += nQatu
				SB9->B9_QISEGUM  += ConvUM(cProduto,nQatu,0,2)
				SB9->B9_VINI1    := (Val(nCusUni) * SB9->B9_QINI)
				SB9->B9_CM1      := Val(nCusUni)
				SB9->(MsUnLock())
			Else
				RecLock("SB9",.T.)
				SB9->B9_FILIAL    := IIF(Empty(xFilial("SB9")),Space(TamSx3("B9_FILIAL")[1]),cFilArq)
				SB9->B9_COD       := cProduto
				SB9->B9_LOCAL     := cLocal
				SB9->B9_DATA      := dDataBase
				SB9->B9_QINI      := nQatu
				SB9->B9_QISEGUM   := ConvUM(cProduto,nQatu,0,2)
				SB9->B9_VINI1     := (Val(nCusUni) * nQatu)
				SB9->B9_CM1       := Val(nCusUni)
				SB9->(MsUnLock())
			EndIf
			// Se o produto tiver controle de rastreabilidade (usar a funcao RASTRO(cProduto)),
			// gerar um registro na tabela de Saldos por Lote (SBJ),
			// verificar a chave: BJ_FILIAL+BJ_COD+BJ_LOCAL+BJ_LOTECTL+BJ_NUMLOTE+DTOS(BJ_DATA),
			// quando ja existir, devera somente incrementar os campos de quantidade:
			If Rastro(cProduto)
				dbSelectArea("SBJ")
				SBJ->(dbSetOrder(1)) // BJ_FILIAL+BJ_COD+BJ_LOCAL+BJ_LOTECTL+BJ_NUMLOTE+DTOS(BJ_DATA)
				If SBJ->(dbSeek(IIF(Empty(xFilial("SBJ")),Space(TamSx3("BJ_FILIAL")[1]),cFilArq)+cProduto+cLocal+cLote+cSubLote+DTOS(dDataBase) ) )
					RecLock("SBJ",.F.)
					SBJ->BJ_QINI		+= nQatu
					SBJ->BJ_QISEGUM	+= ConvUM(cProduto,nQatu,0,2)
					SBJ->(MsUnLock())
				Else
					RecLock("SBJ",.T.)
					SBJ->BJ_FILIAL	:= IIF(Empty(xFilial("SBJ")),Space(TamSx3("BJ_FILIAL")[1]),cFilArq)
					SBJ->BJ_COD		:= cProduto
					SBJ->BJ_LOCAL	:= cLocal
					SBJ->BJ_DATA	:= dDataBase
					SBJ->BJ_LOTECTL	:= cLote
					SBJ->BJ_NUMLOTE	:= cSubLote
					SBJ->BJ_DTVALID	:= dDatValid
					SBJ->BJ_QINI	:= nQatu
					SBJ->BJ_QISEGUM	:= ConvUM(cProduto,nQatu,0,2)
					SBJ->(MsUnLock())
				EndIf
			EndIf
		Next nI
		
		If lProcess .And. lWmsNew
			oMovEstEnd := WMSDTCMovimentosEstoqueEndereco():New()
			oMovEstEnd:SetUlMes(dDataBase-1)
			oMovEstEnd:SetDatFech(dDataBase)
			oMovEstEnd:WmsFechto()
		EndIf
	End Transaction
Return Nil

Static Function RefazArray(aDadosArq)
Local oProdComp  := WMSDTCProdutoComponente():New()
Local nI         := 0
Local cFilArq    := ""
Local cLocal     := ""
Local cProduto   := ""
Local nQatu      := 0
Local cEndereco  := ""
Local cLote      := ""
Local cSubLote   := ""
Local dDatValid  := CtoD("  /  /    ")
Local cNumSerie  := ""
Local nCusUni    := 0
Local cPrdOri    := ""
Local nQtdMult   := 0
Local nPos       := 0
	
	For nI := 1 To Len(aDadosArq)
		cFilArq   := aDadosArq[nI][1]  // Filia de referência do Protheus
		cLocal    := aDadosArq[nI][2]  // Almoxarifado
		cProduto  := aDadosArq[nI][3]  // Codigo do Produto
		nQatu     := aDadosArq[nI][4]  // Quantidade
		cEndereco := aDadosArq[nI][5]  // Endereco Armazenado
		cLote     := aDadosArq[nI][6]  // Lote
		cSubLote  := aDadosArq[nI][7]  // Sub-Lote
		dDatValid := aDadosArq[nI][8]  // Data de Validade
		cNumSerie := aDadosArq[nI][9]  // Numero de serie
		cPrdOri   := aDadosArq[nI][10] // Produto Origem
		nCusUni   := aDadosArq[nI][11] // Custo unitario do produto
	
		// Caso produto seja diferente do produto origem
		If cProduto != cPrdOri
			oProdComp:SetPrdCmp(cProduto)
			If oProdComp:LoadData(2)
				nQtdMult := oProdComp:GetQtMult()
				
				nQatu := (nQatu / nQtdMult)
				
				nPos := aScan(aDadosArq,{|x| cFilArq+cLocal+cPrdOri+cPrdOri+cLote+cSubLote+cNumSerie == x[1]+x[2]+x[3]+x[10]+x[6]+x[7]+x[9]})
				If nPos > 0
					// Considera o menor saldo do produto filho para definir o saldo do pai
					If aDadosArq[nPos][4] > nQatu
						aDadosArq[nPos][4] := nQatu
					EndIf
					// Soma o custo do filho para definir o custo do pai
					aDadosArq[nPos][11] := cValToChar(val(aDadosArq[nPos][11])+ Val(nCusUni))
				Else
					// Cria o produto pai no arquivo aDadosArq
					aAdd(aDadosArq,{cFilArq,cLocal,cPrdOri,nQatu,""/*cEndereco*/,cLote,cSubLote,dDatValid,cNumSerie,cPrdOri,nCusUni})
				EndIf
				
				// Apaga o produto filho do array aDadosArq
				aDel(aDadosArq, nI)
				aSize(aDadosArq,Len(aDadosArq)-1)
				nI--
			EndIf
		EndIf
		If nI == Len(aDadosArq)
			Exit
		EndIf
	Next nI
Return
