#include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PlsCtbSE1 ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 18.09.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Efetua a contabilizacao de um titulo a receber             ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³          ³      ³ Angelo      ³ Revisao completa no programa          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±³          ³      ³ Angelo      ³ Revisao completa no programa          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PlsCtbSE1(nHdlPrv,cPadrao,cPrograma,cLote,_F1,_F2,_F3,_F4,_F5,_F6,_F7,aFlagCTB,cModo,aRegBFQ,cChavTitPai)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nTotDoc := 0
Local nRegAtu := 0
Local cSql	:= "", cArea := Alias()
Local nQtdReg := 0
Local nQtdLid := 0
Local cCodPro := ""
Local nTam1   := TamSX3("BSQ_CODSEQ")[1]
Local lContab := .F.
Local nInd    := 0
Local cPad01	:= ''
Local nVez		:= 0
Local lLctoCtb	:= .F.		// Guarda conteudo do LanceiCtb para loop no BM1/BMN
Local nRecSe1	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Insere variáveis para processamento contábil - 03/10/07 - RC        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCtCusto	:= .F.			// Flag para verificar se há Custo Operacional nesse Título
Local lCtCoPar	:= .F.			// Flag para verificar se há Co-Participação nesse Título
Local lCtTxAdm	:= .F.			// Flag para verificar se há Taxa Administrativa nesse Título
// Lancamento de Faturamento de Custo Operacional
Local cCtpl15		:= GetNewPar('MV_PLCT15','104/127/134/137/138/139/140/141/142/143/144/145')
// Lancamento de Faturamento de Co-Participacao
Local cCtpl16		:= GetNewPar('MV_PLCT16','116/121/124/147/148/149/150/151/152/153/154/155')
// Lancamento de Faturamento de Taxa Administrativa sobre Custo Operacional
Local cCtpl17		:= GetNewPar('MV_PLCT17','117/156/157/158/159/160/161/162/163/164/165/166/167')
// Lancamento de Faturamento de Taxa Administrativa sobre Co-Participacao
Local cCtpl18		:= GetNewPar('MV_PLCT18','168/169/170/171/172/173/174/175/176/177')
Local aRetPF		:= {}
Local nPos		:= 0
Local aPosVl1		:= {}		// Array de lançamentos de faturamento - valor custo operacional
Local aPosVl2		:= {}		// Array de lançamentos de faturamento - valor co-participacao
Local aPosTx1		:= {}		// Array de lançamentos de faturamento - taxa custo operacional
Local aPosTx2		:= {}		// Array de lançamentos de faturamento - taxa co-participacao
// Fim da Inserção - RC
Local nValParc := 0
Default aFlagCTB := {}
Default aRegBFQ  := {}
Default cChavTitPai := ""
Private lPlsUlt := .F.
Private cTipPF := '', cTipAto := '', aRetVlr := {}, aRetTxa := {}, nPosLct := 0
Private cAlias

If Len(aRegBFQ)==0
	
	If  GetNewPar("MV_PLSATIV", .F.)
		aRegBFQ := {}
		BFQ->(DbSetOrder(1))
		BFQ->(DbGoTop())
		Do While ! BFQ->(Eof())
			aAdd(aRegBFQ, { BFQ->BFQ_FILIAL, BFQ->BFQ_CODINT, BFQ->BFQ_PROPRI, BFQ->BFQ_CODLAN, BFQ->BFQ_CONTAB })
			BFQ->(DbSkip())
		EndDo
	EndIf
Endif
		
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices ...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbSetOrder(2))
BA3->(dbSetOrder(1))
BBT->(DbSetOrder(7))
BED->(DbSetOrder(3))   // BED-Cobranca/Vias de Carteirinha
BF4->(DbSetOrder(1))
BFQ->(DbSetOrder(1))
BHT->(DbSetOrder(3))
BI3->(DbSetOrder(1))
BMK->(dbSetOrder(1))
BQC->(dbSetOrder(1))
BSQ->(DbSetOrder(1))
BSP->(DbSetOrder(1))
BT6->(DbSetOrder(1))
BTO->(dbSetOrder(3))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se tem a matricula informada no SE1                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! empty(SE1->E1_MATRIC)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BA3-Familia                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC) <> BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
		BA3->(msSeek(xFilial("BA3") + SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BI3-Produto Saude                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO) <> BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)
		BI3->(msSeek(xFilial("BI3") + BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BT6-Subcontrato                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BA3->BA3_TIPOUS = "2" // Contrato Pessoa Juridica
		BT6->(msSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_CODPLA+BA3_VERSAO)))
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se tem o subcontrato informado no SE1                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  !Empty(SE1->(E1_CODINT+E1_CODEMP+E1_CONEMP+E1_VERCON+E1_SUBCON+E1_VERSUB))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BQC-Subcontrato                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  SE1->(E1_CODINT+E1_CODEMP+E1_CONEMP+E1_VERCON+E1_SUBCON+E1_VERSUB) <> BQC->(BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
		BQC->(msSeek(xFilial("BQC") + SE1->(E1_CODINT+E1_CODEMP+E1_CONEMP+E1_VERCON+E1_SUBCON+E1_VERSUB)))
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BBT-Titulos gerados pelo PLS (complemento do SE1)         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BBT->(msSeek(xFilial("BBT") + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
If  ! Empty(BBT->BBT_CODTIP)
	If  BBT->BBT_CODTIP = "107" // Cobranca de carteirinha
		BED->(msSeek(xFilial("BED") + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
		// Localiza a cobranca de identificacao que originou o titulo
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BFQ - Lancamentos do Faturamento                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! empty(BBT->BBT_CODTIP)
	BFQ->(msSeek(xFilial("BFQ") + BBT->(BBT_CODOPE+BBT_CODTIP)))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incluida para contabilizar o lancamento padronizado oriundo do mod. ³
//³ Financeiro, ativando posteriormente os LPs do mod.PLS. 13/05/08 RC  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  VerPadrao(cPadrao)
	nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB,RetArrCTL(cPadrao))
	lContab := .T.
	lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa LP P00/P10-valores baseados no SE1                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     cModo == "ICR"     // Inclusao do CR (P00)
	cPadrao := "9A0"
ElseIf cModo == "ECR"     // Exclusao do CR (P10)
	cPadrao := "9A9"		
ElseIf cModo == "BCR"     // Baixa do CR (P40)
	cPadrao := "9AW"
ElseIf cModo == "CBCR"    // Cancelamento da Baixa do CR  (P50)
	cPadrao := "9B5"
Endif
If  VerPadrao(cPadrao)
	nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
	lContab := .T.
	lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa 2 vezes:                                                   ³
//³    -> 1. vez para o BM1 - composicao de cobranca                    ³
//³    -> 2. vez para o BMN - historico da composicao de cobranca para  ³
//³                           titulos cancelados                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nVez := 1 to 2
	
	// Zera variáveis para tratamento no BM1 e no BMN
	lCtCusto	:= .F.			// Flag para verificar se há Custo Operacional nesse Título
	lCtCoPar	:= .F.			// Flag para verificar se há Co-Participação nesse Título
	lCtTxAdm	:= .F.			// Flag para verificar se há Taxa Administrativa nesse Título

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica qual alias ira processar desta vez                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  nVez == 1
		cAlias := "BM1"
		//se o título posicionado é título negociado, preciso buscar o título "pai"
		/*FI7->(DbSetOrder(2))//FI7_FILIAL+FI7_PRFDES+FI7_NUMDES+FI7_PARDES+FI7_TIPDES+FI7_CLIDES+FI7_LOJDES
		If FI7->(DbSeek(xFilial("FI7")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
			nRecSe1 := SE1->(Recno())
			SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
			SE1->(DbSeek(xFilial("SE1")+FI7->(FI7_CLIORI+FI7_LOJORI+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI)))
			cChavTitPai := SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
			SE1->(DbGoTo(nRecSe1))
		EndIf*/
	Else
		SIX->(DbSetOrder(1))
		If  ! PLSALIASEX("BMN") .or. ! SIX->(msSeek("BMN4"))
			Exit
		Endif
		cAlias := "BMN"
	Endif
	// Posiciona no primeiro registro do BM1
	&(cAlias+"->(DbSetOrder(4))") // BM1_FILIAL + BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT + BM1_CODINT + BM1_CODEMP + BM1_MATRIC + BM1_TIPREG + BM1_CODTIP
	//&(cAlias+"->(MsSeek(xFilial('"+cAlias+"')+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))")
	&(cAlias+"->(MsSeek(xFilial('"+cAlias+"')+'" + cChavTitPai + "'))")

	// Processa Lancamentos de Composicao de Cobranca ...
	While ! &(cAlias+"->(Eof())") .And. &(cAlias+"->("+cAlias+"_FILIAL+"+cAlias+"_PREFIX+"+cAlias+"_NUMTIT+"+cAlias+"_PARCEL+"+cAlias+"_TIPTIT)") == xFilial(cAlias)+cChavTitPai//xFilial(cAlias)+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)//cChavTitPai
		
		// Se nao encontrar o lancamento no BFQ ou se BFQ_CONTAB for igual a "0", NAO CONTABILIZA
		nInd := aScan(aRegBFQ, { |x| x[1]+x[2]+x[3]+x[4] == xFilial("BFQ")+&(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODTIP)") })
		If nInd == 0
			&(cAlias+"->(DbSkip())")
			Loop
		Else
			If aRegBFQ[nInd, 5] == "0"
				&(cAlias+"->(DbSkip())")
				Loop
			EndIf
		EndIf
		
		// Se contabilizando BM1, é inclusão de título e o BM1_LAPRO já foi marcado
		If nVez == 1 .and. cModo == "ICR" .and. !Empty(&(cAlias+"->("+cAlias+"_LAPRO)"))
			&(cAlias+"->(DbSkip())")
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BA3-Familia                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC)") <> BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
			BA3->(msSeek(xFilial("BA3")+&(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC)")))
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BA1-Usuario                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)") <> BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
			BA1->(msSeek(xFilial("BA1")+&(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)")))
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Identifica codigo do produto a ser posicionado                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  ! empty(BA1->BA1_CODPLA)
			cCodPro := BA1->BA1_CODPLA
		Else
			cCodPro := BA3->BA3_CODPLA
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BI3-Produto Saude                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  &(cAlias+"->"+cAlias+"_CODINT") + cCodPro <> BI3->(BI3_CODINT+BI3_CODIGO)
			BI3->(msSeek(xFilial("BI3") + &(cAlias+"->"+cAlias+"_CODINT") + cCodPro))
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BHT-Cadastro Parametros Produto x Contabilidade           ³
		//³           (Produto Saude / Alterar / Parametros Contabilizacao)     ³
		//³   Obs: o campo CODIGO na chave do BHT = Operadora+Produto           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  &(cAlias+"->"+cAlias+"_CODINT") + cCodPro + &(cAlias+"->"+cAlias+"_CODTIP") <> BHT->(BHT_CODIGO+BHT_CODOCO)
			BHT->(msSeek(xFilial("BHT") + &(cAlias+"->"+cAlias+"_CODINT") + cCodPro + &(cAlias+"->"+cAlias+"_CODTIP")))
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for pessoa juridica,                                             ³
		//³ Posiciona BQC-Subcontrato                                           ³
		//³ Posiciona BT6-Contratos x Produtos                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  BA3->BA3_TIPOUS == "2"
			BQC->(msSeek(xFilial("BQC")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)))
			BT6->(msSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_CODPLA+BA3_VERSAO)))
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BSQ-Debito/Credito Cobranca                               ³
		//³           (Faturamento / Debitos/Creditos)                          ³
		//³ Posiciona BSP-Cadastro Debitos/Creditos Cobranca                    ³
		//³           (Faturamento / Tp Lanc Deb/Cred)                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  &(cAlias+"->"+cAlias+"_ALIAS") = "BSQ"
			If  substr(&(cAlias+"->"+cAlias+"_ORIGEM"),1,nTam1) <> BSQ->BSQ_CODSEQ
				BSQ->(msSeek(xFilial("BSQ") + substr(&(cAlias+"->"+cAlias+"_ORIGEM"),1,nTam1)))
			Endif
			If  BSQ->BSQ_CODLAN <> BSP->BSP_CODSER
				BSP->(msSeek(xFilial("BSP") + BSQ->BSQ_CODLAN))
			Endif
		Else
			BSQ->(DbGoBottom())
			BSQ->(DbSkip())
			BSP->(DbGoBottom())
			BSP->(DbSkip())
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BFQ - Lancamentos do Faturamento                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODTIP)") <> BFQ->(BFQ_CODINT+BFQ_PROPRI+BFQ_CODLAN)
			BFQ->(msSeek(xFilial("BFQ") + &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODTIP)")))
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se na composicao de cobrança (BM1) existe algum tipo de    ³
		//³ lançamento que precisa ser contabilizado no nível do procedimento.  ³
		//³ RN136 - Contabilizar: Co em VD, Participacao e Taxa Administrativa. ³
		//³ RC - 03/10/07.                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// Analisa se o lançamento é de Custo Operacional  /// ???? e o Plano é Pré-Pagamento
		If BFQ->(BFQ_PROPRI+BFQ_CODLAN) $ cCtpl15 // .AND. BI3->BI3_MODPAG == '1'
			lCtCusto	:= .T.
		// Analisa se o lançamento é de Co-Participação
		ElseIf BFQ->(BFQ_PROPRI+BFQ_CODLAN) $ cCtpl16
			lCtCoPar	:= .T.
		// Analisa se o lançamento é de Taxa Administrativa sobre Custo Operacional ou sobre Co-Participação
		ElseIf BFQ->(BFQ_PROPRI+BFQ_CODLAN) $ cCtpl17+'/'+cCtpl18
			lCtTxAdm	:= .T.
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se eh opcional                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  &(cAlias+"->"+cAlias+"_CODTIP") = "102" // Opcionais/Termos Aditivos
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BF4-Opcionais dos Usuarios                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)") + alltrim(&(cAlias+"->"+cAlias+"_CODEVE")) <> BF4->(BF4_CODINT+BF4_CODEMP+BF4_MATRIC+BF4_TIPREG+BF4_CODPRO)
				BF4->(msSeek(xFilial("BF4") + &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)") + alltrim(&(cAlias+"->"+cAlias+"_CODEVE"))))
			Endif
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BF4-Opcionais dos Usuarios - move para fim de arquivo     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BF4->(DbGoBottom())
			BF4->(DbSkip())
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para permitir posicionar outras tabelas                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  ExistBlock("PLSCTBP1")
			ExecBlock("PLSCTBP1",.F.,.F.)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa LP, caso identificado                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQtdLid++
		lPlsUlt := nQtdLid == nQtdReg
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa LP, caso identificado                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If     cModo == "ICR"     // Inclusao do CR (P01/P02)
			If  cAlias == "BM1"
				cPadrao := "9A1"
			Else
				cPadrao := "9A2"
			Endif
		ElseIf cModo == "ECR"     // Exclusao do CR (P11/P12)
			If  cAlias == "BM1"
				cPadrao := "9AA"
			Else
				cPadrao := "9AB"
			Endif
		ElseIf cModo == "BCR"     // Baixa do CR (P41/P42)
			If  cAlias == "BM1"
				cPadrao := "9AX"
			Else
				cPadrao := "9AY"
			Endif
		ElseIf cModo == "CBCR"    // Cancelamento da Baixa do CR (P51/P52)
			If  cAlias == "BM1"
				cPadrao := "9B6"
			Else
				cPadrao := "9B7"
			Endif
		Endif
		If  VerPadrao(cPadrao)
			nTotDoc += DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
			lContab := .T.
			lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Marca o registro de composição de cobrança como provisionado nos       ³
		//³lançamentos padronizados, independente da contabilização deste.        ³
		//³Necessário para identificar se o registro foi provisionado em casos de ³
		//³cancelamento antes da contabilização.                                  ³
		//³Roger Cangianeli - 01/02/08.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nVez == 1 .and. Empty(&(cAlias+"->("+cAlias+"_LAPRO)"))
			RecLock(cAlias,.F.)
				&(cAlias+"->("+cAlias+"_LAPRO)") := 'S'
			&(cAlias+"->(msUnlock())")
		EndIf		
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa proximo registro gravando antes o posicionamento atual       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRegAtu	:= &(cAlias+"->(Recno())")
		&(cAlias+"->(DbSkip())")

	Enddo
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna posicionamento do BM1/BMN para permitir que os lançamentos padronizados³
	//³verifiquem se o registro já foi contabilizado na provisão.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&(cAlias+"->(DbGoto("+Trim(Str(nRegAtu,0))+"))")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Contabiliza guias no nível do procedimento, se houver lancto PLS    ³
	//³ RN136 - Contabilizar: Co em VD, Participacao e Taxa Administrativa. ³
	//³ RC - 03/10/07.                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	// Se inclusao do CR, posiciona no BD6 direto pelo SE1
	If cModo == "ICR"     // Inclusao do CR (P05/P06/P07)
		cPadrao := "9A4"
		cPad01	:= "9A5"
		cPad02	:= "9A6"
	ElseIf cModo == "ECR"     // Exclusao do CR  - SERÁ DESATIVADO (P15/P16/P17)
		cPadrao := "9AC"
		cPad01	:= "9AD"
		cPad02	:= "9AE"
	ElseIf cModo == "BCR"     // Baixa do CR (P45/P46/P47)
		cPadrao := "9B0"
		cPad01	:= "9B1"
		cPad02	:= "9B2"
	ElseIf cModo == "CBCR"    // Cancelamento da Baixa do CR (P55/P56/P57)
		cPadrao := "9B8"
		cPad01	:= "9B9"
		cPad02	:= "9BA"
	Endif
		
	
	If nVez == 1
		cAlias	:= 'BD6'
	Else
		// Se exclusao ou baixa por cancelamento, posiciona no BD6 pelo BMO (Historico do Relacionamento Titulos x Guias)
		SIX->(DbSetOrder(1))
		If  ! PLSALIASEX("BMO") .or. !SIX->(msSeek("BMO1"))
			Exit
		Endif
		// ====================================
		// GRAVACAO DO BMO NO PL625E1D/PL629E1D
		// ====================================
		cAlias	:= 'BMO'
	EndIf
		
	
	If ( lCtCusto .or. lCtCoPar .or. lCtTxAdm ) .and. ( VerPadrao(cPadrao) .or. VerPadrao(cPad01) .or. VerPadrao(cPad02) )
		
		// Cria Array de posicionamento de lançamentos
		// Lancamento Custo Operacional - Valor
		aAdd( aPosVl1, '104' )
		aAdd( aPosVl1, '127' )
		aAdd( aPosVl1, '134' )
		aAdd( aPosVl1, '137' )
		aAdd( aPosVl1, '138' )
		aAdd( aPosVl1, '139' )
		aAdd( aPosVl1, '140' )
		aAdd( aPosVl1, '141' )
		aAdd( aPosVl1, '142' )
		aAdd( aPosVl1, '143' )
		aAdd( aPosVl1, '144' )
		aAdd( aPosVl1, '145' )
		// Lancamento Custo Operacional - Taxa
		aAdd( aPosTx1, '156' )
		aAdd( aPosTx1, '157' )
		aAdd( aPosTx1, '158' )
		aAdd( aPosTx1, '159' )
		aAdd( aPosTx1, '160' )
		aAdd( aPosTx1, '161' )
		aAdd( aPosTx1, '162' )
		aAdd( aPosTx1, '163' )
		aAdd( aPosTx1, '164' )
		aAdd( aPosTx1, '165' )
		aAdd( aPosTx1, '166' )
		aAdd( aPosTx1, '167' )
		// Lancamento CoParticipacao - Valor
		aAdd( aPosVl2, '116' )
		aAdd( aPosVl2, '' )			// Posicões 2 e 3 não são utilizadas
		aAdd( aPosVl2, '' )
		aAdd( aPosVl2, '147' )
		aAdd( aPosVl2, '148' )
		aAdd( aPosVl2, '149' )
		aAdd( aPosVl2, '150' )
		aAdd( aPosVl2, '151' )
		aAdd( aPosVl2, '152' )
		aAdd( aPosVl2, '153' )
		aAdd( aPosVl2, '154' )
		aAdd( aPosVl2, '155' )
		// Lancamento CoParticipacao - Taxa
		aAdd( aPosTx2, '168' )
		aAdd( aPosTx2, '' )			// Posicões 2 e 3 não são utilizadas
		aAdd( aPosTx2, '' )
		aAdd( aPosTx2, '169' )
		aAdd( aPosTx2, '170' )
		aAdd( aPosTx2, '171' )
		aAdd( aPosTx2, '172' )
		aAdd( aPosTx2, '173' )
		aAdd( aPosTx2, '174' )
		aAdd( aPosTx2, '175' )
		aAdd( aPosTx2, '176' )
		aAdd( aPosTx2, '177' )
		
		// Tratamento incluido em 14/05/08 para tratamento contábil em lotes de intercâmbio
		If BTO->(dbSeek(xFilial('BTO')+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO),.f.))
			cString	:= '0'+AllTrim(BTO->BTO_OPEORI+SE1->(E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CODINT+E1_CODEMP+E1_MATRIC+E1_TIPREG))
			cStrWhl:= '0'+BTO->BTO_OPEORI+SE1->(E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
		Else
			cString	:= '0'+AllTrim(SE1->(E1_CODINT+E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CODINT+E1_CODEMP+E1_MATRIC+E1_TIPREG))
			cStrWhl:= '0'+SE1->(E1_CODINT+E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
		EndIf
		
		// CRIAR INDICE NO BD6- BD6_FILIAL+BD6_STAFAT+BD6_OPEFAT+BD6_NUMFAT+BD6_PREFIX+BD6_NUMTIT+BD6_PARCEL+BD6_TIPTIT+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG
		&(cAlias+"->(dbOrderNickName('"+cAlias+"CONT'))")
		//		BD6->(dbOrderNickName('BD6CONT'))
		&(cAlias+"->(dbSeek(xFilial('"+cAlias+"')+ cString, .F. ))")
		//		BD6->(dbSeek(xFilial("BD6") + cString, .F.))
//		While ! &(cAlias+"->(Eof())") .And. &(cAlias+"->("+cAlias+"_FILIAL+"+cAlias+"_STAFAT+"+cAlias+"_OPEFAT+"+cAlias+"_NUMFAT+"+cAlias+"_NUMSE1)") == xFilial(cAlias)+cStrWhl
		While ! &(cAlias+"->(Eof())") .And. &(cAlias+"->("+cAlias+"_FILIAL+"+cAlias+"_STAFAT+"+cAlias+"_OPEFAT+"+cAlias+"_NUMFAT+"+cAlias+"_PREFIX+"+cAlias+"_NUMTIT+"+cAlias+"_PARCEL+"+cAlias+"_TIPTIT )") == xFilial(cAlias)+cStrWhl
			
			// Se houver participação financeira
			//			If BD6->BD6_VLRBPF > 0 .and. VerPadrao(cPadrao)			// P05
			If &(cAlias+"->("+cAlias+"_VLRBPF)") > 0 .and. VerPadrao(cPadrao)			// P05 ou P45
				nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
				lContab := .T.
				lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
			EndIf
			
			// Se houver taxa administrativa
			//			If BD6->BD6_VLRTAD > 0 .and. VerPadrao(cPad01)			// P06
			If &(cAlias+"->("+cAlias+"_VLRTAD)") > 0 .and. VerPadrao(cPad01)			// P06 ou P46
				nTotDoc	+= DetProva(nHdlPrv,cPad01,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPad01))
				lContab := .T.
				lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
			EndIf
			
			// Se nao houver participação financeira e nem taxas				// P05
			If VerPadrao(cPadrao) .and. &(cAlias+"->("+cAlias+"_VLRTPF)") <= 0 .and. &(cAlias+"->("+cAlias+"_VLRBPF)") <= 0 .and. &(cAlias+"->("+cAlias+"_VLRTAD)") <=0 
				nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
				lContab := .T.
				lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
				&(cAlias+"->(dbSkip())")
				Loop
			EndIf
				
			If VerPadrao(cPad02)			// P07 ou P47
				
				If cAlias == 'BD6'
					
					// Posiciona BMK em Eof() para não executar lançamentos por ele nesta condição
					BMK->(dbGoBottom())
					BMK->(dbSkip())
					
					// Identifica se a participação financeira é referente a Custo Operacional ou Co-Participação
					If &(cAlias+"->("+cAlias+"_GUIACO)") = '1'
						//				If BD6->BD6_GUIACO=='1'
					// Se Custo Operacional por Compra de procedimento (C.O. em PP)
						cTipPF	:= '1'
						
						//				ElseIf BD6->BD6_PERCOP==100 .OR. ( BD6->BD6_VLRBPF==(BD6->BD6_VLRTPF-BD6->BD6_VLRTAD ) )
					ElseIf &(cAlias+"->("+cAlias+"_PERCOP)")==100 .OR. &(cAlias+"->"+cAlias+"_VLRBPF == "+cAlias+"->("+cAlias+"_VLRTPF - "+cAlias+"_VLRTAD)")
					// Se lançamento de Custo Operacional em Demais Modalidades	
						cTipPF	:= '0'
						
					Else
					// demais trata em Co-Participação	
						cTipPF	:= '2'
					EndIf
					
					// Chama funcao que retornará array do PLTIPATO
					// Parâmetro: 1-Custo Operacional  / 2-Co-Participacao
					aRetPF	:= PLSTIPOCOP(cTipPF)			// Executa a chamada da PLTIPATO e retorna array com lctos.
					//				cTipAto	:= aRetPF[1,1]
					aRetVlr	:= aRetPF[1]
					aRetTxa	:= aRetPF[2]
					
					If ValType(aRetVlr) == 'A'
						For nPos := 1 to Len(aRetVlr)
							nPosLct	:= nPos
							If cTipPF == '2' .and. nPos >= 2 .and. nPos <= 3
							// Para Co-Participação não existe lançamento nas posições 2 e 3
								Loop
							EndIf
							
							// Verifica se há valor nessa posição do lançamento
							If aRetVlr[nPosLct] > 0
								
								// Posiciona BFQ para utilização no Lançamento P07, para classificacao do ato no CTBPLS11
								If cTipPF $ '0/1'
									BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+aPosVl1[nPosLct],.F.))
								Else		//If cTipPF == '2'
									BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+aPosVl2[nPosLct],.F.))
								EndIf
								If BFQ->BFQ_CONTAB == "0"
									Loop
								EndIf
								
								// Chamada do Lançamento P07
								If  VerPadrao(cPad02)
									nTotDoc	+= DetProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPad02))
									lContab := .T.
									lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
								EndIf
							
							EndIf
						Next
					EndIf
					If ValType(aRetTxa) == 'A'
					// Muda a variavel somente para tratamento nos lançamentos
						cTipPF	:= IIf(cTipPF== '0', '5', IIf(cTipPF=='1', '3', '4' ) )
						For nPos := 1 to Len(aRetTxa)
							nPosLct	:= nPos
							If cTipPF == '4' .and. nPos >= 2 .and. nPos <= 3
							// Para Co-Participação não existe lançamento nas posições 2 e 3
								Loop
							EndIf
							// Verifica se há valor nessa posição do lançamento
							If aRetTxa[nPosLct] > 0
								// Posiciona BFQ para utilização no Lançamento P07, classificando o tipo de ato
								If cTipPF $ '3/5'
									BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+aPosTx1[nPosLct],.F.))
								Else	//If cTipPF == '4'
									BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+aPosTx2[nPosLct],.F.))
								EndIf
								If BFQ->BFQ_CONTAB == "0"
									Loop
								EndIf
								
								// Chamada do Lançamento P07
								If  VerPadrao(cPad02)
									nTotDoc	+= DetProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPad02))
									lContab := .T.
									lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
								EndIf
							EndIf
						Next
					EndIf
					
				// Tratamento pelo BMO/BMK
				Else	// cAlias == 'BMO'
					// Está no BMO
					If BMK->(dbSeek(xFilial('BMK')+BMO->BMO_RELBMK, .F.))
						While !BMK->(Eof()) .and. BMK->BMK_RELBMO == BMO->BMO_RELBMK
							// Posiciona BMK e contabiliza no loop
							BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+BMK->BMK_CODTIP,.F.))
							If BFQ->BFQ_CONTAB == "0"
								BMK->(dbSkip())
								Loop
							EndIf
							// Chamada do Lançamento P07/P47
							If  VerPadrao(cPad02)
								nTotDoc	+= DetProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPad02))
								lContab := .T.
								lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
							EndIf
						BMK->(dbSkip())
						EndDo
					EndIf
				EndIf
			EndIf	
			
			&(cAlias+"->(dbSkip())")
		EndDo
	EndIf	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa LP P09/P19-valores baseados no SE1                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If     cModo == "ICR"      // Inclusao do CR (P09/P08)
		If nVez == 1
			cAlias 	:= 'BM1'
			cPadrao := "9A8"
		Else
			cAlias 	:= 'BMN'
			cPadrao := "9A7"
		EndIf
	ElseIf cModo == "ECR"      // Exclusao do CR   --> possivelmente será desativado. RC. (P19)
		If nVez == 1
			cAlias 	:= 'BM1'
			cPadrao := "9AF"
			//	Else  --> Possivelmente desativar.
		Else
			Loop
		EndIf
	ElseIf cModo == "BCR"      // Baixa do CR (P49/P48)
		If nVez == 1
			cAlias 	:= 'BM1'
			cPadrao := "9B4"
		Else
			cAlias 	:= 'BMN'
			cPadrao := "9B3"
		EndIf
	ElseIf cModo == "CBCR"     // Cancelamento da Baixa do CR (P59/P58)
		If nVez == 1
			cAlias 	:= 'BM1'
			cPadrao := "9BC"
		Else
			cAlias 	:= 'BMN'
			cPadrao := "9BB"
		EndIf
	Endif
	If  VerPadrao(cPadrao)
		nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
		lContab := .T.
		lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
	Endif	
	
Next		// For 1 to 2
		
// Fim do tratamento - Custo Operacional / Co-Participacao / Taxas. By RC - 24/10/07
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o titulo foi contabilizado                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! lContab
	ConOut("SE1-Titulo a Receber nao contabilizado: " + SerieNfId('SE1',2,'E1_PREFIXO')+"."+SE1->E1_NUM+"."+SE1->E1_PARCELA+"."+SE1->E1_TIPO)
Endif
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdosHa~ˆ­n¿
//³Regrava variável LanceiCtb se tiver lançamento em um dos ³
//³pontos de acionamento.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdosHa~ˆ­nÙ
LanceiCtb	:= IIf(lLctoCtb, lLctoCtb, LanceiCtb)

	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return nTotDoc



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PlsCtbSE2 ³ Autor ³ Angelo Sperandio      ³ Data ³ 06.12.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Efetua a contabilizacao de um titulo a pagar               ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±³Alteracao ³ Incluido contabilizacao pelo arquivo BMR, para lancamentos ³±±±
±±³          ³ que nao estao no BMS. Roger Cangianeli - 10/01/2008.       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PlsCtbSE2(nHdlPrv,cPadrao,cPrograma,cLote,_F1,_F2,_F3,_F4,_F5,_F6,_F7,aFlagCTB,cModo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   nTotDoc  := 0
Local   cSql := "", cArea := Alias()
Local   lContab  := .F.
Local   lFezBD7  := .F.
Local	lLctoCtb	:= .F.		// Guarda conteudo do LanceiCtb para loop no BM1/BMN
Default aFlagCTB := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona indices ...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAG->(DbSetOrder(1))
BAU->(DbSetOrder(1))
BBB->(DbSetOrder(1))
BBC->(DbSetOrder(1))
BD7->(DbSetOrder(5))
BGQ->(DbSetOrder(4))
BHT->(DbSetOrder(2))
BHU->(DbSetOrder(1))
BI3->(DbSetOrder(1))
BLR->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BAU-Cadastro RDA                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAU->(msSeek(xFilial("BAU") + SE2->E2_CODRDA))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BAG-Cadastro Classes da RDA                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  BAU->BAU_TIPPRE <> BAG->BAG_CODIGO
	BAG->(msSeek(xFilial("BAG") + BAU->BAU_TIPPRE))
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa LP P20/P30-valores baseados no SE2                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     cModo == "ICP"
	cPadrao := "9AG"  // Inclusao do CP (P20)
ElseIf cModo == "ECP"
	cPadrao := "9AO"  // Exclusao do CP (P30)
ElseIf cModo == "BCP"     // Baixa do CP (P60)
	cPadrao := "9BD"
ElseIf cModo == "CBCP"    // Cancelamento da Baixa do CP (P70)
	cPadrao := "9BL"
ElseIf cModo == "CHQ"    // Cheques 
	cPadrao := "9C5"
ElseIf cModo == "CCH"    // Cancelamento de Cheques 
	cPadrao := "9CD"
Endif
If  VerPadrao(cPadrao)
	nTotDoc	+= IIf(cModo=='CCH',DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)), DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)))
	lContab := .T.
	lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros do BMS...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := "SELECT BMS_CODRDA,BMS_OPERDA,BMS_CODLAN,BMS_ORIGEM,BMS_CODPLA,BMS_CODSER, "
cSql += "       BMS_ANOLOT,BMS_MESLOT,BMS_OPELOT,BMS_NUMLOT,R_E_C_N_O_ AS BMS_RECNO "
cSql += "FROM " + RetSqlName("BMS") + " "
cSql += "WHERE BMS_FILIAL = '" + xFilial("BMS")  + "' "
cSql += "  AND BMS_OPERDA = '" + PlsIntPad() + "' "
cSql += "  AND BMS_CODRDA = '" + SE2->E2_CODRDA  + "' "
cSql += "  AND BMS_OPELOT = '" + SE2->E2_PLOPELT + "' "
cSql += "  AND BMS_ANOLOT = '" + SE2->E2_ANOBASE + "' "
cSql += "  AND BMS_MESLOT = '" + SE2->E2_MESBASE + "' "
cSql += "  AND BMS_NUMLOT = '" + substr(SE2->E2_PLLOTE,7,4)  + "' "
cSql += "  AND D_E_L_E_T_ = ' ' "
cSql += "ORDER BY " + BMS->(IndexKey())
PlsQuery(cSql, "BMSTRB")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Lancamentos de Pagamento ...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BMSTRB->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lFezBD7 := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BMS original                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BMS->(dbGoTo(BMSTRB->BMS_RECNO))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BHU-Cadastro Parametros Contabilidade da RDA              ³
	//³           (RDA Cadastro / Complemento / Parametros Contabilidade)   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BMS->(BMS_CODRDA+BMS_OPERDA+BMS_CODLAN) <> BHU->(BHU_CODIGO+BHU_CODINT+BHU_CODOCO)
		BHU->(msSeek(xFilial("BHU") + BMS->(BMS_CODRDA+BMS_OPERDA+BMS_CODLAN)))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BLR-Cadastro Lancamentos de Pagamento                     ³
	//³           (RDA / Cad Tipo Lancto)                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BMS->(BMS_OPERDA+BMS_CODLAN) <> BLR->(BLR_CODINT+BLR_PROPRI+BLR_CODLAN)
		BLR->(msSeek(xFilial("BLR") + BMS->(BMS_OPERDA+BMS_CODLAN)))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se este tipo de lancamento deve ser contabilizado          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BLR->BLR_CONTAB == '0'
		BMSTRB->(DbSkip())
		Loop
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a origem do movimento, determina o LP e posiciona tabelas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Origem BD7 -                                                        ³
		//³ LP P11                                                              ³
		//³ Posiciona BI3-Cadastro Produto Saude                                ³
		//³           BHT-Cadastro Parametros Produto x Contabilidade           ³
		//³           (Produto Saude / Alterar / Parametros Contabilizacao)     ³
		//³   Obs: o campo CODIGO na chave do BHT = Operadora+Produto           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case BMS->BMS_ORIGEM == "BD7"
			If     cModo == "ICP"	// P21
				cPadrao := "9AH"
			ElseIf cModo == "ECP"	// P31
				cPadrao := "9AP"
			ElseIf cModo == "BCP"	// P61
				cPadrao := "9BE"
			ElseIf cModo == "CBCP"	// P71
				cPadrao := "9BM"
			ElseIf cModo == "CHQ"	// Cheque
				cPadrao := "9C6"
			ElseIf cModo == "CCH"	// Cancelamento de Cheque
				cPadrao := "9CE"
			Endif
			If  ! VerPadrao(cPadrao)
				cPadrao := ""
			Else
				If  ! empty(BMS->BMS_CODPLA)
					If  BMS->(BMS_OPERDA+BMS_CODPLA) <> BI3->(BI3_CODINT+BI3_CODIGO)
						BI3->(msSeek(xFilial("BI3") + BMS->(BMS_OPERDA+BMS_CODPLA)))
					Endif
					If  BMS->(BMS_OPERDA+BMS_CODPLA)+BAU->BAU_TIPPRE <> BHT->(BHT_CODIGO+BHT_TIPPRE)
						BHT->(msSeek(xFilial("BHT") + BMS->(BMS_OPERDA+BMS_CODPLA)+BAU->BAU_TIPPRE))
					Endif
				Endif
				If  GetNewPar("MV_PLSCBD7","0") == "1"
					BD7->(msSeek(xFilial("BD7")+BMS->(BMS_OPERDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT+BMS_CODRDA)))
					While ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_OPELOT+BD7_NUMLOT+BD7_CODRDA) == xFilial("BD7")+BMS->(BMS_OPERDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT+BMS_CODRDA)
						If  BD7->BD7_CODPLA <> BMS->BMS_CODPLA .or. BD7->BD7_CC <> BMS->BMS_CC
							BD7->(dbSkip())
							Loop
						Endif
						If  BI3->(BI3_CODINT+BI3_CODIGO) <> BD7->(BD7_CODOPE+BD7_CODPLA)
							BI3->(msSeek(xFilial("BI3") + BD7->(BD7_CODOPE+BD7_CODPLA)))
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Ponto de entrada para permitir posicionar outras tabelas                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If  ExistBlock("PLSCTBP2")
							ExecBlock("PLSCTBP2",.F.,.F.)
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Executa LP, caso identificado                                       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If  VerPadrao(cPadrao)
							nTotDoc += IIf(cModo=='CCH',DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)), DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)))
							lContab := .T.
							lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
						EndIf
						lFezBD7 := .T.
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Acessa proximo registro                                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						BD7->(DbSkip())
					Enddo
					cPadrao := ""
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Origem BBC-Movimento Debito/Credito - Valor Fixo na RDA             ³
			//³ LP P13                                                              ³
			//³ O faturamento grava o BBC no BGQ para historico                     ³
			//³ Posiciona BGQ-Movimento Debitos/Creditos                            ³
			//³           (Pagto da RDA / Debitos/Creditos)                         ³
			//³           BBB-Cadastro de Servicos                                  ³
			//³           (Pagto da RDA / Tipo Lanc Deb/Cred)                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case BMS->BMS_ORIGEM == "BBC"
			If     cModo == "ICP"	// P22
				cPadrao := "9AI"	
			ElseIf cModo == "ECP"	// P32
				cPadrao := "9AQ"
			ElseIf cModo == "BCP"	// P62
				cPadrao := "9BF"
			ElseIf cModo == "CBCP"	// P72
				cPadrao := "9BN"
			ElseIf cModo == "CHQ"	// Cheque
				cPadrao := "9C7"
			ElseIf cModo == "CCH"	// Cancelamento de Cheque
				cPadrao := "9CF"
			Endif
			If  ! VerPadrao(cPadrao)
				cPadrao := ""
			Endif
			If  ! empty(BMS->BMS_CODSER)
				BGQ->(msSeek(xFilial("BGQ") + BMS->(BMS_OPERDA+BMS_CODRDA+BMS_ANOLOT+BMS_MESLOT+BMS_CODLAN+BMS_OPELOT+BMS_NUMLOT)))
				BBB->(msSeek(xFilial("BBB") + BMS->BMS_CODSER))
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Origem BGQ-Movimento Debito/Credito - Lancamento Mensal             ³
			//³ LP P13                                                              ³
			//³ Posiciona BGQ-Movimento Debitos/Creditos                            ³
			//³           (Pagto da RDA / Debitos/Creditos)                         ³
			//³           BBB-Cadastro de Servicos                                  ³
			//³           (Pagto da RDA / Tipo Lanc Deb/Cred)                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case BMS->BMS_ORIGEM == "BGQ"
			If     cModo == "ICP"	// P23
				cPadrao := "9AJ"
			ElseIf cModo == "ECP"	// P33
				cPadrao := "9AR"
			ElseIf cModo == "BCP"	// P63
				cPadrao := "9BG"
			ElseIf cModo == "CBCP"	// P73
				cPadrao := "9BO"
			ElseIf cModo == "CHQ"	// Cheque
				cPadrao := "9C8"
			ElseIf cModo == "CCH"	// Cancelamento de Cheque
				cPadrao := "9CG"
			Endif
			If  ! VerPadrao(cPadrao)
				cPadrao := ""
			Endif
			If  ! empty(BMS->BMS_CODSER)
				BGQ->(msSeek(xFilial("BGQ") + BMS->(BMS_OPERDA+BMS_CODRDA+BMS_ANOLOT+BMS_MESLOT+BMS_CODLAN+BMS_OPELOT+BMS_NUMLOT)))
				BBB->(msSeek(xFilial("BBB") + BMS->BMS_CODSER))
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Origem BCE-Apontamentos p/ Formas de Pagto RDA                      ³
			//³ LP P14                                                              ³
			//³ Posiciona BBB-Cadastro de Servicos                                  ³
			//³           (Pagto da RDA / Tipo Lanc Deb/Cred)                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case BMS->BMS_ORIGEM == "BCE"
			If     cModo == "ICP"		// P24
				cPadrao := "9AK"
			ElseIf cModo == "ECP"		// P34
				cPadrao := "9AS"
			ElseIf cModo == "BCP"		// P64
				cPadrao := "9BH"
			ElseIf cModo == "CBCP"		// P74
				cPadrao := "9BP"
			ElseIf cModo == "CHQ"	// Cheque
				cPadrao := "9C9"
			ElseIf cModo == "CCH"	// Cancelamento de Cheque
				cPadrao := "9CH"
			Endif
			If  ! VerPadrao(cPadrao)
				cPadrao := ""
			Endif
			If  ! empty(BMS->BMS_CODSER)
				BBB->(msSeek(xFilial("BBB") + BMS->BMS_CODSER))
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Outras origens nao previstas                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		OtherWise
			If     cModo == "ICP"	// P28
				cPadrao := "9AM"
			ElseIf cModo == "ECP"	// P38
				cPadrao := "9AU"
			ElseIf cModo == "BCP"	// P68
				cPadrao := "9BJ"
			ElseIf cModo == "CBCP"	// P78
				cPadrao := "9BR"
			ElseIf cModo == "CHQ"	// Cheque
				cPadrao := "9CB"
			ElseIf cModo == "CCH"	// Cancelamento de Cheque
				cPadrao := "9CJ"
			Endif
			If  ! VerPadrao(cPadrao)
				cPadrao := ""
			Endif
			If  ! empty(BMS->BMS_CODPLA)
				If  BMS->(BMS_OPERDA+BMS_CODPLA) <> BI3->(BI3_CODINT+BI3_CODIGO)
					BI3->(msSeek(xFilial("BI3") + BMS->(BMS_OPERDA+BMS_CODPLA)))
				Endif
				If  BMS->(BMS_OPERDA+BMS_CODPLA)+BAU->BAU_TIPPRE <> BHT->(BHT_CODIGO+BHT_TIPPRE)
					BHT->(msSeek(xFilial("BHT") + BMS->(BMS_OPERDA+BMS_CODPLA) + BAU->BAU_TIPPRE))
				Endif
			Endif
			If  ! empty(BMS->BMS_CODSER)
				BBB->(msSeek(xFilial("BBB") + BMS->BMS_CODSER))
			Endif
	EndCase
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o LP foi identificado                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  empty(cPadrao) .and. ! lFezBD7
		If     cModo == "ICP"	// P28
			cPadrao := "9AM"
		ElseIf cModo == "ECP"	// P38
			cPadrao := "9AU"
		ElseIf cModo == "BCP"	// P68
			cPadrao := "9BJ"
		ElseIf cModo == "CBCP"	// P78
			cPadrao := "9BR"
		ElseIf cModo == "CHQ"	// Cheque
			cPadrao := "9CB"
		ElseIf cModo == "CCH"	// Cancelamento de Cheque
			cPadrao := "9CJ"
		Endif
		If  ! VerPadrao(cPadrao)
			cPadrao := ""
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa LP, caso identificado                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  VerPadrao(cPadrao)
		nTotDoc += DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
		lContab := .T.
		lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa proximo registro                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BMSTRB->(DbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha BMS Temporario...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BMSTRB->(DbCloseArea())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona registros no BMR...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := "SELECT BMR_CODRDA,BMR_OPERDA,BMR_CODLAN, "
cSql += "       BMR_ANOLOT,BMR_MESLOT,BMR_OPELOT,BMR_NUMLOT,R_E_C_N_O_ AS BMR_RECNO "
cSql += "FROM " + RetSqlName("BMR") + " "
cSql += "WHERE BMR_FILIAL = '" + xFilial("BMR")  + "' "
cSql += "  AND BMR_OPERDA = '" + SE2->E2_PLOPELT + "' "
cSql += "  AND BMR_CODRDA = '" + SE2->E2_CODRDA  + "' "
cSql += "  AND BMR_OPELOT = '" + SE2->E2_PLOPELT + "' "
cSql += "  AND BMR_ANOLOT = '" + SE2->E2_ANOBASE + "' "
cSql += "  AND BMR_MESLOT = '" + SE2->E2_MESBASE + "' "
cSql += "  AND BMR_NUMLOT = '" + substr(SE2->E2_PLLOTE,7,4)  + "' "
cSql += "  AND D_E_L_E_T_ = ' ' "
cSql += "ORDER BY " + BMR->(IndexKey())
PlsQuery(cSql, "BMRTRB")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Lancamentos de Pagamento ...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BMRTRB->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BMR original                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BMR->(dbGoTo(BMRTRB->BMR_RECNO))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BHU-Cadastro Parametros Contabilidade da RDA              ³
	//³           (RDA Cadastro / Complemento / Parametros Contabilidade)   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BMR->(BMR_CODRDA+BMR_OPERDA+BMR_CODLAN) <> BHU->(BHU_CODIGO+BHU_CODINT+BHU_CODOCO)
		BHU->(msSeek(xFilial("BHU") + BMR->(BMR_CODRDA+BMR_OPERDA+BMR_CODLAN)))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona BLR-Cadastro Lancamentos de Pagamento                     ³
	//³           (RDA / Cad Tipo Lancto)                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BMR->(BMR_OPERDA+BMR_CODLAN) <> BLR->(BLR_CODINT+BLR_PROPRI+BLR_CODLAN)
		BLR->(msSeek(xFilial("BLR") + BMR->(BMR_OPERDA+BMR_CODLAN)))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se este tipo de lancamento deve ser contabilizado          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BLR->BLR_CONTAB == '0'
		BMRTRB->(DbSkip())
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Determina o LP  								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If     cModo == "ICP"	// P27
			cPadrao := "9AL"
	ElseIf cModo == "ECP"	// P37
			cPadrao := "9AT"
	ElseIf cModo == "BCP"	// P67
			cPadrao := "9BI"
	ElseIf cModo == "CBCP"	// P77
			cPadrao := "9BQ"
	ElseIf cModo == "CHQ"	// Cheque
			cPadrao := "9CA"
	ElseIf cModo == "CCH"	// Cancelamento de Cheque
			cPadrao := "9CI"
	Endif
	If  ! VerPadrao(cPadrao)
		cPadrao := ""
	Endif
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa LP, caso identificado                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  VerPadrao(cPadrao)
		nTotDoc += DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
		lContab := .T.
		lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessa proximo registro                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BMRTRB->(DbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha BMR Temporario                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BMRTRB->(DbCloseArea())
If  ! Empty(cArea)
	dbSelectArea(cArea)
Endif

			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa LP P29/P39-valores baseados no SE2                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     cModo == "ICP"	// P29
			cPadrao := "9AN"
ElseIf cModo == "ECP"	// P39
			cPadrao := "9AV"
ElseIf cModo == "BCP"	// P69
			cPadrao := "9BK"
ElseIf cModo == "CBCP"	// P79
			cPadrao := "9BS"
ElseIf cModo == "CHQ"	// Cheque
	cPadrao := "9CC"
ElseIf cModo == "CCH"	// Cancelamento de Cheque
	cPadrao := "9CK"
Endif
If  VerPadrao(cPadrao)
	nTotDoc	+= IIf(cModo=='CCH',DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)), DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)))
	lContab := .T.
	lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
Endif
			
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o titulo foi contabilizado                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! lContab
	ConOut("SE2-Titulo a Pagar nao contabilizado: " + SerieNfId('SE2',2,'E2_PREFIXO')+"."+SE2->E2_NUM+"."+SE2->E2_PARCELA+"."+SE2->E2_TIPO)
Endif
			
			
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdosHa~ˆ­n¿
//³Regrava variável LanceiCtb se tiver lançamento em um dos ³
//³pontos de acionamento.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdosHa~ˆ­nÙ
LanceiCtb	:= IIf(lLctoCtb, lLctoCtb, LanceiCtb)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return nTotDoc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlsLp    ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 24.09.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica a existencia do LP do PLS a Receber               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³          ³      ³ Angelo      ³ Revisao completa no programa          ³±±±
±±³ 04/12/07 ³      ³ Roger       ³ Inclusão dos lanctos criados          ³±±±
±±³ 10/01/08 ³      ³ Roger       ³ Inclusão dos lanctos criados          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PlsLp(cModo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao Contas a Receber                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If     cModo == "ICR"
	If  VerPadrao("9A0") .or. ;
		VerPadrao("9A1") .or. ;
		VerPadrao("9A2") .or. ;
		VerPadrao("9A3") .or. ;
		VerPadrao("9A4") .or. ;
		VerPadrao("9A5") .or. ;
		VerPadrao("9A6") .or. ;
		VerPadrao("9A7") .or. ;
		VerPadrao("9A8")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao Contas a Receber                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "ECR"
	If  VerPadrao("9A9") .or. ;
		VerPadrao("9AA") .or. ;
		VerPadrao("9AB") .or. ;
		VerPadrao("9AC") .or. ;
		VerPadrao("9AD") .or. ;
		VerPadrao("9AE") .or. ;
		VerPadrao("9AF")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclusao Contas a Pagar                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "ICP"
	If  VerPadrao("9AG") .or. ;
		VerPadrao("9AH") .or. ;
		VerPadrao("9AI") .or. ;
		VerPadrao("9AJ") .or. ;
		VerPadrao("9AK") .or. ;
		VerPadrao("9AL") .or. ;
		VerPadrao("9AM") .or. ;
		VerPadrao("9AN")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao Contas a Pagar                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "ECP"
	If  VerPadrao("9AO") .or. ;
		VerPadrao("9AP") .or. ;
		VerPadrao("9AQ") .or. ;
		VerPadrao("9AR") .or. ;
		VerPadrao("9AS") .or. ;
		VerPadrao("9AT") .or. ;
		VerPadrao("9AU") .or. ;
		VerPadrao("9AV")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Baixas do Contas a Receber                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "BCR"
	If  VerPadrao("9AW") .or. ;
		VerPadrao("9AX") .or. ;
		VerPadrao("9AY") .or. ;
		VerPadrao("9AZ") .or. ;
		VerPadrao("9B0") .or. ;
		VerPadrao("9B1") .or. ;
		VerPadrao("9B2") .or. ;
		VerPadrao("9B4")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cancelamento de Baixas do Contas a Receber                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "CBCR"
	If  VerPadrao("9B5") .or. ;
		VerPadrao("9B6") .or. ;
		VerPadrao("9B7") .or. ;
		VerPadrao("9B8") .or. ;
		VerPadrao("9B9") .or. ;
		VerPadrao("9BA") .or. ;
		VerPadrao("9BB") .or. ;
		VerPadrao("9BC")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Baixas do Contas a Pagar                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "BCP"
	If  VerPadrao("9BD") .or. ;
		VerPadrao("9BE") .or. ;
		VerPadrao("9BF") .or. ;
		VerPadrao("9BG") .or. ;
		VerPadrao("9BH") .or. ;
		VerPadrao("9BI") .or. ;
		VerPadrao("9BJ") .or. ;
		VerPadrao("9BK")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cancelamento de Baixas do Contas a Pagar                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "CBCP"
	If  VerPadrao("9BL") .or. ;
		VerPadrao("9BM") .or. ;
		VerPadrao("9BN") .or. ;
		VerPadrao("9BO") .or. ;
		VerPadrao("9BP") .or. ;
		VerPadrao("9BQ") .or. ;
		VerPadrao("9BR") .or. ;
		VerPadrao("9BS")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclusao de Comissoes                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "ICM"
	If  VerPadrao("9BT") .or. ;
		VerPadrao("9BU") .or. ;
		VerPadrao("9BV")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao de Comissoes                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "ECM"
	If  VerPadrao("9BW") .or. ;
		VerPadrao("9BX") .or. ;
		VerPadrao("9BY")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Contabilização de Guias                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "BCM"
	If  VerPadrao("9BZ") .or. ;
		VerPadrao("9C0") .or. ;
		VerPadrao("9C1")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cancelamento de Baixas do Contas a Pagar - Comissoes                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "CBCM"
	If  VerPadrao("9C2") .or. ;
		VerPadrao("9C3") .or. ;
		VerPadrao("9C4")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cheques                                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "CHQ"
	If  VerPadrao("9C5") .or. ;
		VerPadrao("9C6") .or. ;
		VerPadrao("9C7") .or. ;
		VerPadrao("9C8") .or. ;
		VerPadrao("9C9") .or. ;
		VerPadrao("9CA") .or. ;
		VerPadrao("9CB") .or. ;
		VerPadrao("9CC")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cancelamento de Cheques                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "CCH"
	If  VerPadrao("9CD") .or. ;
		VerPadrao("9CE") .or. ;
		VerPadrao("9CF") .or. ;
		VerPadrao("9CG") .or. ;
		VerPadrao("9CH") .or. ;
		VerPadrao("9CI") .or. ;
		VerPadrao("9CJ") .or. ;
		VerPadrao("9CK")
		lRet := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Contabilização de Guias                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModo == "GUI"
	If  VerPadrao("9CL") .or. ;
		VerPadrao("9CM") .or. ;
		VerPadrao("9CN") .or. ;
		VerPadrao("9CO") .or. ;
		VerPadrao("9CP") .or. ;
		VerPadrao("9CQ") .or. ;
		VerPadrao("9CR") .or. ;
		VerPadrao("9CS") .or. ;
		VerPadrao("9CT")
		lRet := .T.
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³DivVlComp ³ Autor ³ Roger Cangianeli      ³ Data ³ 23.03.15 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna o valor apropriado em dias conforme competencia    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DivVlComp(nValor,dData,nVez)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parâmetros:                                                         ³
//³ nValor - valor a ser dividido em dias para cálculo de apropriação   ³
//³ dData  - data de referência para o cálculo que será apropriado      ³
//³ nVez   - 1- Retorna primeira parte do valor (mês corrente)          ³
//³          2- Retorna segunda parte do valor (mês subsequente)        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nUltDia, nDiaMes, nVlrDia, nVlrRet
Default nValor	:= 0
Default dData	:= dDataBase
Default nVez	:= 1

nUltDia := Day(LastDay(dData,0))
nDiaMes := Day(dData)

If nUltDia == nDiaMes
	nVlrRet := IIf(nVez==2, 0, nValor)
Else
	nVlrDia := NoRound( nValor / nUltDia, 2 )
	nVlrRet := NoRound( nVlrDia * IIf(nUltDia - nDiaMes>0,nUltDia - nDiaMes,1), 2 )
	
	If nVez == 2
		nVlrRet := nValor - nVlrRet
	EndIf
EndIf
	
Return(nVlrRet)

//------------------------------------------------------------------
/*/{Protheus.doc} PLVLDBLQCO

@description Valida bloqueio contábil
@author Karine Riquena Limp
@since 09/09/2016
@version P12
@return Retorna .F. se estiver bloqueado e .T. se não 

/*/
//------------------------------------------------------------------
function PLVLDBLQCO(dData, aProcesso, lHelp, cHelp)
local lRet := .T.

 	//A função CTBVALIDT retorna F se a data estiver bloqueada e T se não estiver
	lRet := ctbValiDt(nil,dData ,lHelp,nil,nil,{"PLS000"},cHelp)

	if lRet
	
	lRet := ctbValiDt(nil,dData ,lHelp,nil,nil,aProcesso,cHelp)
	
	endIf

return lRet

//------------------------------------------------------------------
/*/{Protheus.doc} PLRETVLRBM1

@description Retorna valor proporcional da composição - BM1, caso o título seja de negociação na contabilização da baixa
@author Fábio Siqueira dos Santos
@since 31/10/2016
@version P12
@return Retorna valor da BM1 (total ou proporcional) 

/*/
//------------------------------------------------------------------
Function PLRETVLRBM1(cChave)
Local nVlrBM1	:= 0
Local nTotVlr	:= 0 
Local nParc		:= 0
Local nDifBm1	:= 0
Local nTotBM1	:= 0
Local nRecSe1	:= 0
//Local nValSe1	:= 0
//está posicionado no BM1, buscar o título principal e/ou título filho
//caso encontre o título filho, realizar o cálculo proporcional
	
FI7->(DbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI
If FI7->(DbSeek(xFilial("FI7")+cChave))
	//PEGO O VALOR TOTAL
	nRecSe1 := SE1->(rECNO())
	SE1->(DbSetOrder(1))
	SE1->(DbSeek(xFilial("SE1")+cChave))
	nTotVlr := SE1->E1_VALOR
	SE1->(DbGoTo(nRecSe1))
	
	While !FI7->(Eof()) .And. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7")+cChave
	 
		nPorcTit := Round(((FI7->FI7_VALOR * 100)/nTotVlr) ,2)
		nTotBM1 += Round(BM1->BM1_VALOR * (nPorcTit/100),2)
		nRecFI7 := FI7->(Recno())
		FI7->(DbSkip())
	End
	
	//preciso saber se estou na última parcela, para isso posiciona na tabela FI7, através da chave do SE1 (nesse caso estou no título filho)
	FI7->(DbSetOrder(2))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI
	FI7->(DbSeek(xFilial("FI7")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
	//se o recno do registro atual da FI7 é igual ao último recno da FI7, fazer o controle de arredondamento 
	If nRecFI7 == FI7->(Recno())
		If nTotBM1 <> BM1->BM1_VALOR
			nPorcTit	:= Round(((SE1->E1_VALOR * 100)/nTotVlr) ,2)
			nVlrBM1		:= Round(BM1->BM1_VALOR * (nPorcTit/100),2)
			nDifBm1		:= nTotBM1 - BM1->BM1_VALOR
			Iif(nDifBm1 > 0, nVlrBM1 := nVlrBM1 - nDifBm1, nVlrBM1 := nVlrBM1 + (nDifBm1*-1))
		Else
			nPorcTit	:= Round(((SE1->E1_VALOR * 100)/nTotVlr) ,2)
			nVlrBM1		:= Round(BM1->BM1_VALOR * (nPorcTit/100),2)	 
		EndIf
	Else
		//se por acaso aqui estiver no título filho posicionado, eu faço o cálculo da % pelo valor do título
		nPorcTit	:= Round(((SE1->E1_VALOR * 100)/nTotVlr) ,2)
		nVlrBM1		:= Round(BM1->BM1_VALOR * (nPorcTit/100),2)
	EndIf
Else
	nVlrBM1 := BM1->BM1_VALOR
EndIf
Return nVlrBM1 

//------------------------------------------------------------------
/*/{Protheus.doc} PLRETVLREC

@description Retorna valor a receber do título negociado
@author Fábio Siqueira dos Santos
@since 01/11/2016
@version P12
@return Retorna valor a receber do título negociado

/*/
//------------------------------------------------------------------
Function PLRETVLREC(cChave)
Local nVlrRec	:= 0

//está posicionado no BM1, buscar o título principal 
//caso encontre o título, verificar todos os filhos e somar os valores dos títulos em aberto
SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO  	                                                                                                                                                                               
FI7->(DbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI

If FI7->(DbSeek(xFilial("FI7")+cChave))

	While !FI7->(Eof()) .And. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7")+cChave

		SE1->(DbSeek(xFilial("SE1")+FI7->(FI7_CLIDES+FI7_LOJDES+FI7_PRFDES+FI7_NUMDES+FI7_PARDES+FI7_TIPDES)))
		If SE1->E1_SALDO > 0
			nVlrRec += SE1->E1_SALDO
		EndIf

		FI7->(DbSkip())
	End
Else
	SE1->(DbSeek(xFilial("SE1")+cChave))
	nVlrRec := SE1->E1_SALDO	
EndIf

Return nVlrRec 

//------------------------------------------------------------------
/*/{Protheus.doc} PLRETVLRTOT

@description Retorna valor total da negociação e valor total recebido da negociação
@author Fábio Siqueira dos Santos
@since 01/11/2016
@version P12
@return Retorna valor total da negociação e valor total recebido da negociação

/*/
//------------------------------------------------------------------
Function PLRETVLRTOT(cChave)
Local nVlrRec := 0
Local nVlrTot := 0

//está posicionado no BM1, buscar o título principal 
//caso encontre o título, verificar todos os filhos e somar os valores dos títulos em aberto                                                                                
FI7->(DbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI
If FI7->(DbSeek(xFilial("FI7")+cChave))
    SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                              
	While !FI7->(Eof()) .And. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7")+cChave
		SE1->(DbSeek(xFilial("SE1")+FI7->(FI7_CLIDES+FI7_LOJDES+FI7_PRFDES+FI7_NUMDES+FI7_PARDES+FI7_TIPDES)))
		nVlrRec += SE1->E1_VALOR - SE1->E1_SALDO
		nVlrTot += SE1->E1_VALOR
	FI7->(DbSkip())
	End
Else
	SE1->(DbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                              
	SE1->(DbSeek(xFilial("SE1")+cChave))
	nVlrRec += SE1->E1_VALOR - SE1->E1_SALDO
	nVlrTot += SE1->E1_VALOR
EndIf
Return ({nVlrRec, nVlrTot}) 