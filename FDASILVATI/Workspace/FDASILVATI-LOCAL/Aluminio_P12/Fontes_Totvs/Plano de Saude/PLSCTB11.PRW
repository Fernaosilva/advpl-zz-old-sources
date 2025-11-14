#INCLUDE "plsctb05.ch"
//
// Tratar versao do Produto Saude no acesso ao BI3/BT6 pois, no BD6/BD7 ainda nao
// esta gravando a versao
// No BI3, quando implementar Versao do Produto do BD6, utilizar o indice 1
//
// - So pode contabilizar depois de avaliar as guias do mes
// OBS.: Depois da guia contabilizada, pode haver cancelado e bloqueio da guia (como tratar???)
//
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
Static lFWCodFil := FindFunction("FWCodFil")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB11  ºAutor  ³Microsiga           º Data ³  08/30/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Contabilização de receitas                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCTB11()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   nOpca     := 0
Local   aSays     := {}
Local   aButtons  := {}
Local   cFilDe := cFilAnt
Local 	cFilAte:= cFilAnt
Local dDataIni
Local dDataFim                                                             

Private cCadastro := STR0001 //"Contabilizacao Off-Line de Guias"
Private cPerg     := "PLSCTB11"


If BD6->(FieldPos("BD6_LA")) == 0
	Aviso(STR0002,STR0003,{"OK"}) //"Atencao"###"Para contabilizar as guias é necessario criar o campo BD6_LA!"
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta perguntas                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CriaSX1(cperg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza parametros                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSays,STR0004) //"Este programa tem como objetivo gerar os lancamentos contabeis off-line das"
aAdd(aSays,STR0005) //"guias lancadas, de forma independente dos titulos gerados."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
aAdd(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
aAdd(aButtons, { 2,.T.,{|| FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch(cCadastro,aSays,aButtons)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa Contabilizacao das Guias                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If mv_par07 == 1
	cFilDe := mv_par08
	cFilAte:= mv_par09
Endif
dDataIni:= MV_PAR11
dDataFim:= MV_PAR12


dbSelectArea("SM0")
dbSeek(cEmpAnt+cFilDe,.T.)

While !Eof() .and. M0_CODIGO == cEmpAnt .and. IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ) <= cFilAte
	cFilAnt := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )		// Mudar filial atual temporariamente
	
	
	If nOpca == 1
		MsAguarde({|lEnd| PlsCtb05Proc(lEnd,dDataIni,DDataFim)}, STR0006, "", .T.) //"Gerando Contabilizacao Guias"
	EndIf
	
	dbSelectArea("SM0")
	dbSkip()
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ«ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlsCtb05Proc ³ Autor ³ Angelo Sperandio  ³ Data ³ 15.11.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Contabilizacao de Guias                                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsCtb05Proc(lEnd,dDataIni,dDataFim)

Local   nTotDoc := 0
Local   nRegAtu := 0
Local 	cSql	:= "", cArea := Alias()
Local   nQtdReg := 0
Local   nQtdLid := 0
Local   cCodPro := ""
Local   nTam1   := TamSX3("BSQ_CODSEQ")[1]
Local   lContab := .F.
Local   nInd    := 0
Local   cPad01	:= ''
Local   nVez		:= 1
Local	lLctoCtb	:= .F.		// Guarda conteudo do LanceiCtb para loop no BM1/BMN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Insere variáveis para processamento contábil - 03/10/07 - RC        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   lCtCusto	:= .F.			// Flag para verificar se há Custo Operacional nesse Título
Local 	lCtCoPar	:= .F.			// Flag para verificar se há Co-Participação nesse Título
Local 	lCtTxAdm	:= .F.			// Flag para verificar se há Taxa Administrativa nesse Título
// Lancamento de Faturamento de Custo Operacional
Local	cCtpl15		:= GetNewPar('MV_PLCT15','104/127/134/137/138/139/140/141/142/143/144/145')
// Lancamento de Faturamento de Co-Participacao
Local	cCtpl16		:= GetNewPar('MV_PLCT16','116/121/124/147/148/149/150/151/152/153/154/155')
// Lancamento de Faturamento de Taxa Administrativa sobre Custo Operacional
Local	cCtpl17		:= GetNewPar('MV_PLCT17','117/156/157/158/159/160/161/162/163/164/165/166/167')
// Lancamento de Faturamento de Taxa Administrativa sobre Co-Participacao
Local	cCtpl18		:= GetNewPar('MV_PLCT18','168/169/170/171/172/173/174/175/176/177')
Local 	aRetPF		:= {}
Local	nPos		:= 0
Local	aPosVl1		:= {}		// Array de lançamentos de faturamento - valor custo operacional
Local	aPosVl2		:= {}		// Array de lançamentos de faturamento - valor co-participacao
Local	aPosTx1		:= {}		// Array de lançamentos de faturamento - taxa custo operacional
Local	aPosTx2		:= {}		// Array de lançamentos de faturamento - taxa co-participacao
// Fim da Inserção - RC

Local aFlagCTB := {}
Local  aRegBFQ  := {}

Local cModo := "ICR"

Local CARQUIVO := ""
Local NHDLPRV := 0
Local cPrograma:= "PLSCTB11"
Local lExistSe1:= .T. 
Local nLaco := 0
Local nPeriodo := 0        


Private lPlsUlt := .F.
Private cTipPF := '', cTipPF1 := '', cTipAto := '', aRetVlr := {}, aRetTxa := {}, nPosLct := 0
Private cAlias
Private LCABECALHO :=  .F.
Private cLote:=space(4)
Private LDIGITA := MV_PAR01==1
Private LAGLUT := MV_PAR02==1
Private LANCEICTB :=.F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o N£mero do Lote 											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LoteCont("PLS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se é um EXECBLOCK e caso sendo, executa-o							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If At(UPPER("EXEC"),X5Descri()) > 0
	cLote := &(X5Descri())
Endif


aRegBFQ := {}
BFQ->(DbSetOrder(1))
BFQ->(DbGoTop())
Do While ! BFQ->(Eof())
	aAdd(aRegBFQ, { BFQ->BFQ_FILIAL, BFQ->BFQ_CODINT, BFQ->BFQ_PROPRI, BFQ->BFQ_CODLAN, BFQ->BFQ_CONTAB })
	BFQ->(DbSkip())
EndDo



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
SA1->(DbSetOrder(1))
//Query BM1


If mv_par10 == 1
	nPeriodo := ddatafim - ddataIni + 1 //mv_par12 - mv_par11 + 1 // Data Final - Data inicial
	nPeriodo := Iif( nPeriodo == 0, 1, nPeriodo )
Else
	nPeriodo := 1
Endif
	
//dDataIni := mv_par11
ddatold:=ddatabase
For nLaco:=1 to nperiodo
	
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a contabiliza‡„o for pela data de emiss„o, altera o valor ³
	//³ da data-base e dos parƒmetros, para efetuar a contabiliza‡„o ³
	//³ e a sele‡„o dos registros respectivamente.					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par10 == 1.and. MV_PAR13==1 
		dDataCtb := dDataIni + nLaco - 1
		
		mv_par11 := dDataCtb
		mv_par12 := dDataCtb
		
		// Forço a alteração do database para o periodo que estou contabilizando
		dDataBase := dDataCtb
	Endif
	cSql:="SELECT BM1_FILIAL AS FILIAL, BM1_CODINT AS CODINT,BM1_CODEMP AS CODEMP,BM1_CONEMP AS CONEMP,BM1_VERCON AS VERCON,BM1_SUBCON AS SUBCON,BM1_VERSUB AS VERSUB, "
	cSql+="BM1_MATRIC AS MATRIC,BM1_PREFIX AS PREFIX,BM1_NUMTIT AS NUMTIT, BM1_PARCEL AS PARCEL, BM1_TIPTIT AS TIPTIT, BM1.R_E_C_N_O_  AS RECALIAS, "
	cSql+="'BM1' AS ALIAS, E1_EMISSAO  FROM "+RetSqlName("BM1")+" BM1 "
	cSql+="LEFT OUTER JOIN "+RetSqlName("SE1")+" SE1 ON E1_FILIAL='"+xFilial("SE1")+"' AND E1_PREFIXO=BM1_PREFIX AND E1_NUM=BM1_NUMTIT "
	cSql+="AND E1_PARCELA=BM1_PARCEL AND E1_TIPO=BM1_TIPTIT AND SE1.D_E_L_E_T_<>'*' "
	cSql+="WHERE  "
	If EXISTBLOCK("PLSCT11BM1")
		cSql+=Exexblock("PLSCT11BM1",.F.,.F.)
	Else
		cSql+=" BM1_FILIAL='"+xFilial("BM1")+"' "
	Endif
	cSql+="AND BM1_CODINT ='"+MV_PAR04+"' "       
	If !Empty(MV_PAR06)
		cSql+="AND BM1_ANO ='"+MV_PAR06+"' "
	Endif
	If !Empty(MV_PAR05)		
		cSql+="AND BM1_MES ='"+MV_PAR05+"' "
	Endif
	cSql+="AND BM1_LAPRO ='"+space(Len(BM1->BM1_LAPRO))+"' "         
	If MV_PAR13==1
		cSql+="AND E1_EMISSAO BETWEEN '"+dtos(MV_PAR11)+"' AND '"+dtos(MV_PAR12)+"' "
	Endif
	cSql+="AND BM1.D_E_L_E_T_=' ' "
	
	cSql+=" UNION "
	
	cSql+="SELECT BMN_FILIAL AS FILIAL, BMN_CODINT AS CODINT,BMN_CODEMP AS CODEMP,BMN_CONEMP AS CONEMP,BMN_VERCON AS VERCON,BMN_SUBCON AS SUBCON,BMN_VERSUB AS VERSUB, "
	cSql+="BMN_MATRIC AS MATRIC,BMN_PREFIX AS PREFIX,BMN_NUMTIT AS NUMTIT, BMN_PARCEL AS PARCEL, BMN_TIPTIT AS TIPTIT, BMN.R_E_C_N_O_  AS RECALIAS, "
	cSql+="'BMN' AS ALIAS,E1_EMISSAO FROM "+RetSqlName("BMN")+" BMN "
	cSql+="LEFT OUTER JOIN "+RetSqlName("SE1")+" SE1 ON E1_FILIAL='"+xFilial("SE1")+"' AND E1_PREFIXO=BMN_PREFIX AND E1_NUM=BMN_NUMTIT "
	cSql+="AND E1_PARCELA=BMN_PARCEL AND E1_TIPO=BMN_TIPTIT AND SE1.D_E_L_E_T_='*' "
	cSql+="WHERE "
	If EXISTBLOCK("PLSCT11BMN")
		cSql+=Exexblock("PLSCT11BMN",.F.,.F.)
	Else
		cSql+="BMN_FILIAL='"+xFilial("BMN")+"' "
	Endif
	cSql+="AND BMN_CODINT ='"+MV_PAR04+"' "   
	If !Empty(MV_PAR06)	
		cSql+="AND BMN_ANO ='"+MV_PAR06+"' "
	Endif
	If !Empty(MV_PAR05)	
		cSql+="AND BMN_MES ='"+MV_PAR05+"' "
	endif
	cSql+="AND BMN_LAPRO ='"+space(Len(BMN->BMN_LAPRO))+"' "   
	If MV_PAR13==1	
		cSql+="AND E1_EMISSAO BETWEEN '"+dtos(MV_PAR11)+"' AND '"+dtos(MV_PAR12)+"' "
	Endif	
	cSql+="AND BMN.D_E_L_E_T_=' ' "
	cSql+="ORDER BY FILIAL,PREFIX,NUMTIT,PARCEL,TIPTIT,CODINT,CODEMP,MATRIC "
	
	
	cSql := ChangeQuery(cSql)
	If Select("TRB") > 0
		Trb->( dbCloseArea() )
		
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB",.F.,.T.)
	
	
	
	While TRB->(!EOF())
		            
		If alltrim(TRB->ALIAS) == 'BMN'
		   nVez := 2
		Else
		   nVez := 1
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se tem a matricula informada no SE1                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  ! empty(TRB->MATRIC)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BG9-Empresa                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  TRB->(CODINT+CODEMP) <> BG9->(BG9_CODINT+BG9_CODIGO)
				BG9->(msSeek(xFilial("BG9") + TRB->(CODINT+CODEMP)))
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BA3-Familia                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  TRB->(CODINT+CODEMP+MATRIC) <> BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
				BA3->(msSeek(xFilial("BA3") + TRB->(CODINT+CODEMP+MATRIC)))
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
		If  !Empty(TRB->(CODINT+CODEMP+CONEMP+VERCON+SUBCON+VERSUB))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BQC-Subcontrato                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  TRB->(CODINT+CODEMP+CONEMP+VERCON+SUBCON+VERSUB) <> BQC->(BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
				BQC->(msSeek(xFilial("BQC") + BM1->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB)))
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BBT-Titulos gerados pelo PLS (complemento do SE1)         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BBT->(msSeek(xFilial("BBT") + TRB->(PREFIX+NUMTIT+PARCEL+TIPTIT)))
		If  ! Empty(BBT->BBT_CODTIP)
			If  BBT->BBT_CODTIP = "107" // Cobranca de carteirinha
				BED->(msSeek(xFilial("BED") + TRB->(PREFIX+NUMTIT+PARCEL+TIPTIT)))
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
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona na SE1-Tiulos a Receber       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//se nao achar o titulo é AUTO-GESTÃO
		
		If !SE1->(DbSeek(xFilial("SE1")+TRB->(PREFIX+NUMTIT+PARCEL+TIPTIT)))
			
			lExistSe1:=	.F.
		Endif
		
		SA1->(MsSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))

		
		If  VerPadrao(cPadrao) .and. lExistSE1 
			if !LCABECALHO
				PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
			endif
			nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
			lContab := .T.
			lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
		Endif
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa 2 vezes:                                                   ³
		//³    -> 1. vez para o BM1 - composicao de cobranca                    ³
		//³    -> 2. vez para o BMN - historico da composicao de cobranca para  ³
		//³                           titulos cancelados                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		
		// Zera variáveis para tratamento no BM1 e no BMN
		lCtCusto	:= .F.			// Flag para verificar se há Custo Operacional nesse Título
		lCtCoPar	:= .F.			// Flag para verificar se há Co-Participação nesse Título
		lCtTxAdm	:= .F.			// Flag para verificar se há Taxa Administrativa nesse Título
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica qual alias ira processar desta vez                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		cAlias:=TRB->ALIAS
		// posiciona no SE1
		
		cCond:=TRB->(FILIAL+PREFIX+NUMTIT+PARCEL+TIPTIT)
		// Posiciona no primeiro registro do BM1
		//&(cAlias+"->(DbSetOrder(4))") // BM1_FILIAL + BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT + BM1_CODINT + BM1_CODEMP + BM1_MATRIC + BM1_TIPREG + BM1_CODTIP
		//&(cAlias+"->(MsSeek(xFilial('"+cAlias+"')+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))")
		// Processa Lancamentos de Composicao de Cobranca ...
		While TRB->(!Eof()).And.TRB->(FILIAL+PREFIX+NUMTIT+PARCEL+TIPTIT) == cCond
			cAlias:=TRB->ALIAS
			&(cAlias+"->(DbGoto("+Trim(Str(TRB->RECALIAS,0))+"))")
			// Se nao encontrar o lancamento no BFQ ou se BFQ_CONTAB for igual a "0", NAO CONTABILIZA
			nInd := aScan(aRegBFQ, { |x| x[1]+x[2]+x[3]+x[4] == xFilial("BFQ")+&(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODTIP)") })
			If nInd == 0
				TRB->(dbSkip())
				Loop
			Else
				If aRegBFQ[nInd, 5] == "0"
					TRB->(dbSkip())
					Loop
				EndIf
			EndIf
			
			// Se contabilizando BM1, é inclusão de título e o BM1_LAPRO já foi marcado
			/*/
			If TRB->ALIAS== "BM1" .and. cModo == "ICR" .and. !Empty(&(cAlias+"->("+cAlias+"_LAPRO)"))
				&(cAlias+"->(DbSkip())")
				Loop
			EndIf
			/*/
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
				
			Endif
			If  VerPadrao(cPadrao) //.and. lExistSE1
				if !LCABECALHO
					PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
				endif
				nTotDoc += DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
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
			If cAlias == "BM1" .and. Empty(&(cAlias+"->("+cAlias+"_LAPRO)"))
				RecLock(cAlias,.F.)
				&(cAlias+"->("+cAlias+"_LAPRO)") := 'S'
				&(cAlias+"->(msUnlock())")
			EndIf
			
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Acessa proximo registro gravando antes o posicionamento atual       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRegAtu	:= &(cAlias+"->(Recno())")
			TRB->(DbSkip())
			
		Enddo
		 IF lExistSe1 
		 
			SE1->(Reclock("SE1",.F.))
			
			SE1->E1_LA:="S"
			
			SE1->(MsUnlock())
		 
		 Endif
		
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
		
		
		If cAlias == 'BM1'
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
		
		
		If ( lCtCusto .or. lCtCoPar .or. lCtTxAdm ) .and. ( VerPadrao(cPadrao) .or. VerPadrao(cPad01) .or. VerPadrao(cPad02).or. VerPadrao("9D1") )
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
			Elseif !lExistSE1 .and. cAlias=='BD6'
				cString	:= '0'+AllTrim(BM1->(BM1_CODINT+BM1_PLNUCO+BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG))
				cStrWhl:= '0'+BM1->(BM1_CODINT+BM1_PLNUCO+BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT)//+BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)
			Else
				cString	:= '0'+AllTrim(SE1->(E1_CODINT+E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CODINT+E1_CODEMP+E1_MATRIC+E1_TIPREG))
				cStrWhl:= '0'+SE1->(E1_CODINT+E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
			EndIf
			
			
			// CRIAR INDICE NO BD6- BD6_FILIAL+BD6_STAFAT+BD6_OPEFAT+BD6_NUMFAT+BD6_PREFIX+BD6_NUMTIT+BD6_PARCEL+BD6_TIPTIT+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG
			&(cAlias+"->(dbOrderNickName('"+cAlias+"CONT'))")
			
			//		&(cAlias+"->(dbSeek(xFilial('"+cAlias+"')+ cString, .F. ))")
			&(cAlias+"->(dbSeek(xFilial('"+cAlias+"')+ cStrWhl, .F. ))")
			While ! &(cAlias+"->(Eof())") .And. &(cAlias+"->("+cAlias+"_FILIAL+"+cAlias+"_STAFAT+"+cAlias+"_OPEFAT+"+cAlias+"_NUMFAT+"+cAlias+"_PREFIX+"+cAlias+"_NUMTIT+"+cAlias+"_PARCEL+"+cAlias+"_TIPTIT )") == xFilial(cAlias)+cStrWhl
				// Se houver participação financeira
				//			If BD6->BD6_VLRBPF > 0 .and. VerPadrao(cPadrao)			// P05
				
				//pe 2
				// Posiciono no BM1 do usuário
				
				
				If &(cAlias+"->("+cAlias+"_VLRBPF)") > 0 .and. VerPadrao(cPadrao)			// P05 ou P45
					if !LCABECALHO
						PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
					endif
					nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
					lContab := .T.
					lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
				EndIf
				
				// Se houver taxa administrativa
				//			If BD6->BD6_VLRTAD > 0 .and. VerPadrao(cPad01)			// P06
				If &(cAlias+"->("+cAlias+"_VLRTAD)") > 0 .and. VerPadrao(cPad01)			// P06 ou P46
					if !LCABECALHO
						PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
					endif
					nTotDoc	+= DetProva(nHdlPrv,cPad01,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
					lContab := .T.
					lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
				EndIf
				
				// Se nao houver participação financeira e nem taxas				// P05
				If VerPadrao(cPadrao) .and. &(cAlias+"->("+cAlias+"_VLRTPF)") <= 0 .and. &(cAlias+"->("+cAlias+"_VLRBPF)") <= 0 .and. &(cAlias+"->("+cAlias+"_VLRTAD)") <=0
					if !LCABECALHO
						PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
					endif
					nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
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
										if !LCABECALHO
											PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
										endif
										nTotDoc	+= DetProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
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
										If !LCABECALHO
											PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
										Endif
										
										nTotDoc	+= DetProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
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
									if !LCABECALHO
										PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
									endif
									
									nTotDoc	+= DetProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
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
		If  VerPadrao(cPadrao).and. lExistSE1
			If !LCABECALHO
				PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
			endif
			
			nTotDoc	+= DetProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
			lContab := .T.
			lLctoCtb	:= IIf(LanceiCtb, LanceiCtb, lLctoCtb)
		Endif
		If MV_PAR03== 2
			PLSCTBINCL(CARQUIVO,@NHDLPRV,CLOTE,@NTOTDOC,@LCABECALHO,@AFLAGCTB)
			nTotDoc:=0
		Endif
		
	Enddo
	If MV_PAR03 == 1.and. MV_PAR10==1.and.MV_PAR13==1
		PLSCTBINCL(CARQUIVO,@NHDLPRV,CLOTE,@NTOTDOC,@LCABECALHO,@AFLAGCTB)
		nTotDoc:=0    
	Endif
	
Next

If MV_PAR03 == 1
	PLSCTBINCL(CARQUIVO,@NHDLPRV,CLOTE,@NTOTDOC,@LCABECALHO,@AFLAGCTB)
	nTotDoc:=0
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdosHa~ˆ­n¿
//³Regrava variável LanceiCtb se tiver lançamento em um dos ³
//³pontos de acionamento.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdosHa~ˆ­nÙ
LanceiCtb	:= IIf(lLctoCtb, lLctoCtb, LanceiCtb)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB11  ºAutor  ³Microsiga           º Data ³  08/23/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsCtbCabec(nHdlPrv,cArquivo,lCriar)

lCriar     := If(lCriar=NIL,.F.,lCriar)
nHdlPrv    := HeadProva(cLote,"PLSCTB11",Substr(cUsuario,7,6),@cArquivo,lCriar)
lCabecalho := .T.

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB11  ºAutor  ³Microsiga           º Data ³  08/23/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PlsCtbIncl(cArquivo,nHdlPrv,cLote,nTotal)     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava rodape                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nHdlPrv > 0
	RodaProva(nHdlPrv,nTotal)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Cont bil 							      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cA100Incl(cArquivo,nHdlPrv,3,cLote,lDigita,lAglut)
	lCabecalho := .F.
	nHdlPrv    := 0
	nTotal     := 0
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB11  ºAutor  ³Microsiga           º Data ³  08/23/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function CRIASX1(CPERG)

local APERGS := {}
dbselectarea("SX1")
if dbseek(padr(CPERG, len(SX1->X1_GRUPO))+"03") .and. empty(SX1->X1_DEF03)
	SX1->(RECLOCK("SX1", .F. ))
	SX1->(dbdelete())
	SX1->(MSUNLOCK())
endif

dbselectarea("SX1")
if dbseek(padr(CPERG, len(SX1->X1_GRUPO))+"04") .and. SX1->X1_F3 <> "B89PLS"
	SX1->(RECLOCK("SX1", .F. ))
	SX1->X1_F3 := "B89PLS"
	SX1->(MSUNLOCK())
endif

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Indique se mostra o lançamento contábil.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Mostra Lanc Contab.  ?","","","mv_ch1","N",1,0,1,"C","","mv_par01","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Indique se deve aglutinar os lançamentos.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Aglutina Lanc Contab.?","","","mv_ch2","N",1,0,1,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Indique se deve separar lançamentos por  ")
aadd(AHELPPOR,"Período ou Documento ")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Separa por           ?","","","mv_ch3","N",1,0,1,"C","","mv_par03","Periodo","","","","","Documento","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe a Operadora para executar ")
aadd(AHELPPOR,"o processo.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Operadora            ?","","","mv_ch4","C",4,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","B89PLS","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe qual o mês de competência.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Mes Competência      ?","","","mv_ch5","C",2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe qual o ano de competência")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Ano Competência      ?","","","mv_ch6","C",4,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})


AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Indique se deve contabilizar por   ")
aadd(AHELPPOR,"filiais ")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Considera filiais abaixo   ?","","","mv_ch7","N",1,0,1,"C","","mv_par07","Sim","","","","","Não","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Filial Inicio ")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Filial de  ?","","","mv_ch8","G",FWSIZEFILIAL(),0,1,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})


AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Filial Final ")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Filial Ate  ?","","","mv_ch9","G",FWSIZEFILIAL(),0,1,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Contabiliza Emissões por   ")
aadd(AHELPPOR,"data de emissao ou data base ")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Contabiliza Emissoes titulos ?","","","mv_cha","N",1,0,1,"C","","mv_par10","Pela dt.emissao","","","","","Pela database","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Data início ")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Da data ?","","","mv_cha","D",8,0,1,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})


AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Data fim ")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Ate data ?","","","mv_chb","D",8,0,1,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Define se irá contabilizar")
aadd(AHELPENG,"contas a receber ou ")
aadd(AHELPSPA,"AUTO-GESTAO")
aadd(APERGS,{"Tipo faturamento?","","","mv_chc","N",1,0,1,"C","","mv_par13","Contas a receber","","","","","Auto-Gestão","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})




/*/
AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe se a rotina deve consolidar  ")
aadd(AHELPPOR,"informações das filiais quando as ")
aadd(AHELPPOR,"tabelas de guias forem configuradas ")
aadd(AHELPPOR,"como filial compartilhada. ")
aadd(AHELPPOR,"SIM: Consolida, Não: Contabiliza filial")
aadd(AHELPPOR,"logada.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Cons.Filial Compart.?","","","mv_chd","N",1,0,1,"C","","mv_par13","Sim","","","","","Não","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})
/*/
AJUSTASX1(CPERG,APERGS)

return
