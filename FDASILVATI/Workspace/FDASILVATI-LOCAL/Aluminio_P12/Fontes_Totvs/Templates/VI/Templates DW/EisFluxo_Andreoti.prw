
//#include "FINR140.CH"
//#Include "PROTHEUS.Ch"
#include "tbiconn.ch"
/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ EISFLUXO ³ Autor ³ BI     ³ 2003                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria arquivo de trabalho do fluxo de Caixa Futuro					³±±
±±³          ³ Este programa gera o Fluxo de Caixa, informando ao usu rio quais as  ³±±
±±³          ³ suas contas a receber e a pagar dia a dia e tambem seu dispon¡vel de ³±±
±±³          ³ acordo com os saldos banc rios                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
USER function TFluxo()
Local nValor , dDataVenc , lFirst := .T. , lFirst1 := .T. , nDispon := 0 , nEl := 0
Local nDiasInt := 0 , nJurDiario := 0 , nValJuros := 0 , nValGanho	:= 0 , aValAplic := 0
Local nTotTitR	:= 0 , nTotTitP   := 0 , nSalDup   := 0 , cArqSE1 := cArqSE3 := " "
Local cArqSE2	:= cArqSE5	 := cArqSEG	 := cArqSEH	:= cCondSE1 := cCondSE2 := " "
Local cCondSE5	:= cCondSEG := CCondSEH := " "
lOCAL nIndexSE3, nIndexSE5, nIndexSEG, nIndexSEH,j,_j
Local dDtSE8 := Ctod(""), lSldSE8 	:= .F. , nIndSE8 := 1 , cArqSE8 := "" , nRegSa6 := 0

Private nApagVenc  := 0 , nArecVenc  := 0 , nComissoes := 0
Private nApagVenUS := 0 , nArecVenUS := 0

Private _nMoeda := 1
Private nDecs := GetMv("MV_CENT"+(IIF(_nMoeda > 1 , STR(_nMoeda,1),"")))
Private cIpProj := GetMv("MV_IPPRJAP")
PRIVATE adCompras := {} , adVendas:={} , aCompras := {} , aVendas := {}
Private nIndexSE1, nIndexSE2
dbSelectArea("SM0")
nRegs:=SM0->(RecCount())


MV_PAR01 := _nQtdDias	:=	60			// Nro de Dias
MV_PAR02 := _nMoeda		:=	1				// Moeda
MV_PAR03 := _cFili_Emp	:=	2 				// 1= Processa por Filial  						2=Processa por Empresa
MV_PAR04 := _nPedVend	:=	2				// 1= Considera Pedidos de Vendas				2= Nao considera
MV_PAR05 := _nPedComp	:=	1				// 1= Considera Pedidos de Compras				2= Nao considera
MV_PAR06 := _nVencidos	:=	1				// 1= Considera Vencidos							2= Nao considera
MV_PAR07 := _nComissao	:=	2				// 1= Considera Comissoes							2= Nao considera
MV_PAR08 := _cQualMoed	:= "12345"		// Quais Moedas Considerar (ex 1,2,5)
MV_PAR09 := _cPrefiini	:=	"   "			// Do Prefixo
MV_PAR10 := _cPrefiFim	:=	"ZZZ"			// At‚ o Prefixo
MV_PAR11 := _nSoRetroa	:=	2				// 1= Retroage ao Saldo no dDatabase (SaldoTit)	2= Todos
MV_PAR12 := _nSonaMoed	:=	1				// 1= so Movimentos na Moeda do _cQualMoed		2= Todas Moedas?

_cria_trb()    // cria a tabela de trabalho                                    ³

if _cFili_Emp == 2         // _cFili_Emp 2 == Processa por Empresa
	
	dbSelectArea("SE1")     // Contas a receber
	cArqSE1 := SubStr(criatrab("",.f.),1,7)+"A"
	_cFiltSE1  := "E1_SALDO <> 0 "
	IndRegua("SE1",cArqSE1,"DTOS(E1_VENCREA)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA",,_cFiltSE1,"  ",.F.)
	nIndexSE1 := RetIndex("SE1") + 1
	#IFNDEF TOP
		SE1->(dbSetIndex(cArqSE1+OrdBagExt()))
	#ENDIF
	dbSetOrder( nIndexSE1 )
	
	dbSelectArea("SE2")  // Contas a pagar
	_cFiltSE2  := "E2_SALDO > 0 "
	cArqSE2 := SubStr(criatrab("",.f.),1,7)+"B"
	IndRegua("SE2",cArqSE2,"DTOS(E2_VENCREA)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO",,_cFiltSE2,"  ",.F.)
	nIndexSE2 := RetIndex("SE2") + 1
	#IFNDEF TOP
		SE2->(dbSetIndex(cArqSE2+OrdBagEXT()))
	#ENDIF
	dbSetOrder( nIndexSE2 )
	
	dbSelectArea("SE5")  // Movimentacao bancaria
	cArqSE5 := SubStr(criatrab("",.f.),1,7)+"C"
	IndRegua("SE5",cArqSE5,"DTOS(E5_DATA)+E5_BANCO+E5_AGENCIA+E5_CONTA",,,"  ",.F.)  //"Selecionando Registros..."
	nIndexSE5 := RetIndex("SE5") + 1
	#IFNDEF TOP
		SE5->(dbSetIndex(cArqSE5+OrdBagEXt()))
	#ENDIF
	
	dbSelectArea("SE8")   // Saldo Bancario
	cArqSE8 := CriaTrab(,.F.)
	IndRegua("SE8",cArqSE8,"E8_BANCO+E8_AGENCIA+E8_CONTA+DTOS(E8_DTSALAT)",,,"  ",.F.)  //"Selecionando Registros..."
	nIndSE8 := RetIndex("SE8") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSE8+OrdBagExT())
	#ENDIF
	dbSetOrder(nIndSE8)
	
	dbSelectArea("SEG")   // Aplicacoes e emprestimos
	cArqSEG := SubStr(criatrab("",.f.),1,7)+"D"
	IndRegua("SEG",cArqSEG,"DTOS(EG_DATARES)+EG_BANCO+EG_AGENCIA+EG_CONTA",,,"  ",.F.)  //"Selecionando Registros..."
	SEG->(dbCommit())
	nIndexSEG := RetIndex("SEG") + 1
	#IFNDEF TOP
		SEG->(dbSetIndex(cArqSEG+OrdBagEXT()))
	#ENDIF
	dbCommit()
	
	dbSelectArea("SEH")    // Aplicacoes e emprestimos
	cArqSEH := criatrab("",.f.)
	IndRegua("SEH",cArqSEH,"EH_STATUS+EH_APLEMP",,,"  ",.F.)  //"Selecionando Registros..."
	SEH->(dbCommit())
	nIndexSEH := RetIndex("SEH") + 1
	#IFNDEF TOP
		SEH->(dbSetIndex(cArqSEH+OrdBagExt()))
	#ENDIF
Endif

//³Cria indice condicional temporario para analise das comissoes ³
if _nComissao == 1		// Analisa comissoes  1 == Sim
	If Empty(cArqSE3)
		dbSelectArea("SE3")
		cArqSE3 := SubStr(criatrab("",.f.),1,7)+"E"
		cChave := "DTOS(E3_DATA)"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³_cFili_Emp 1 - Somente filial 			  ³
		//³_cFili_Emp 2 - Todas filias (Empresa)	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		#IFDEF TOP
			if _cFili_Emp == 1
				// Nao Alterar o ctod(01/01/80)
				cCond := 'DTOS(E3_DATA)<="'+Dtos(ctod("01/01/80","ddmmyy"))+'".AND.E3_FILIAL=="'+xFilial("SE3")+'"'
			else
				cCond := 'DTOS(E3_DATA)<="'+Dtos(ctod("01/01/80","ddmmyy"))+'"'
			endif
		#ELSE
			If _cFili_Emp == 1
				cCond := "EMPTY(E3_DATA) .and. E3_FILIAL == xfilial('SE3')"
			Else
				cCond := "EMPTY(E3_DATA)"
			Endif
		#ENDIF
		
		IndRegua("SE3",cArqSE3,cChave,,cCond,"  ",.F.)  //"Selecionando Registros..."
		dbSelectArea("SE3")
		nIndexSE3		:= RetIndex("SE3") + 1
		#IFNDEF TOP
			SE3->(dbSetIndex(cArqSE3+OrdBagExt()))
		#ENDIF
		dbSetOrder(nIndexSE3)
		SE3->(DbGoTop())
	Else
		dbSelectArea("SE3")
		nIndexSE3		:= RetIndex("SE3") + 1
		#IFNDEF TOP
			SE3->(dbSetIndex(cArqSE3+OrdBagExt()))
		#ENDIF
		dbSetOrder( nIndexSE3 )
	Endif
Endif

IF _nMoeda != 1
	dbSelectArea("SM2")
	dbSeek( dDataBase )
EndIF

//³ Soma disponibilidade Bancaria
dbSelectArea("SA6")
If ( _cFili_Emp == 1 )
	dbSeek(cFilial)
Else
	dbGotop()
EndIf
cSuf := AllTrim(Str(_nMoeda,2,0))
While ! SA6->(Eof()) .and. If(_cFili_Emp==1,SA6->A6_FILIAL == cFilial,.T.)
	IF SA6->A6_FLUXCAI == "N"
		SA6->(dbSkip())
		Loop
	Endif
	nRegSa6 := RecNo()
	// nesta consulta nao destaco a movimentacao do dia diferentemente do relatorio FinR140
	
	dbSelectArea("SA6")
	dbGoTo(nRegSa6)
	dbSelectArea("SE8")
	dbSetOrder( nIndSE8 )
	If !(dbSeek(If(_cFili_Emp==1,xFilial(),"")+SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON+DtoS(dDataBase),.t.))
		dbSkip( -1 )
		dDtSE8  := SE8->E8_DTSALAT
		lSldSE8 := .F.
		While (  !Bof() .And. If(_cFili_Emp==1,xFilial()==SE8->E8_FILIAL,.T.) .And.;
			SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
			SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
			SE8->E8_DTSALAT == dDtSE8 )
			dbSkip(-1)
			lSldSE8 := .T.
		EndDo
		If ( lSldSE8 )
			dbSkip()
		EndIf
	EndIf
	If ( !Eof() .And. If(_cFili_Emp==1,xFilial("SE8")==SE8->E8_FILIAL,.T.) .And.;
		SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
		SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
		SE8->E8_DTSALAT <= dDataBase )
		nValor:=xMoeda(SE8->E8_SALATUA,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),_nMoeda)
	Else
		nValor := 0
	EndIf
	nLimCred := xMoeda(SA6->A6_LIMCRED,If(cPaisLoc=="BRA",1,Max(SA6->A6_MOEDA,1)),_nMoeda)
	If nValor != 0
		//@li,	0 PSAY SA6->A6_NREDUZ + "  (" + SA6->A6_COD + ")" +;
		//	Space(6)+"  AG: " + SA6->A6_AGENCIA + "  C/C: " +;
		//	SA6->A6_NUMCON
		//@li,179 PSAY nValor	Picture tm(nValor,16,nDecs)
		//@li,0 PSAY Replicate(".",134)  //"Limite de Credito: "
		//@li,179 PSAY nLimCred Picture tm(nLimCred,16,nDecs)
		nDispon += (nValor+nLimCred)
	Endif
	dbSelectArea("SA6")
	dbGoTo(nRegSa6)
	SA6->(dbSkip())
EndDO

lFirst := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma Titulos vencidos - a receber e a pagar						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nVencidos == 1	 // Considera titulos em atraso
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a pagar vencida pela data de Vencimento			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDataVenc := dDataBase-1
	dbSelectArea("SE2")
	If _cFili_Emp == 1
		If lFirst
			RetIndex("SE2")
		EndIf
		dbSelectArea("SE2")
		SE2->(dbSetOrder(3))
		SE2->(dbSeek(cFilial+DTOS(CTOD("01/01/60","ddmmyy")) ,.t.))
	Else
		dbGoTop()
	EndIf
	
	While ! SE2->(EOF()) .And. SE2->E2_VENCREA <= dDataVenc
		
		IF _cFili_Emp == 1 .and. SE2->E2_FILIAL != cFilial
			Exit
		EndIf
		
		If SE2->E2_TIPO $ MVPAGANT
			SE2->(dbSkip())
			Loop
		EndIf
		
		If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ _cQualMoed )
			dbSkip()
			Loop
		EndIf
		
		If SE2->E2_SALDO == 0 .and. IIf(_nSoRetroa==1,SE2->E2_BAIXA <= dDataBase,.T.)
			SE2->(dbSkip())
			Loop
		EndIf
		
		IF SE2->E2_PREFIXO < _cPrefiini .or. SE2->E2_PREFIXO > _cPrefiFim  //Do Prefixo ao Prefixo
			SE2->(dbSkip())
			Loop
		EndIF
		
		If SE2->E2_FLUXO == "N" .or. SE2->E2_EMIS1 > dDataBase
			dbSkip()
			Loop
		EndIf
		
		If _nSonaMoed = 2
			If SE2->E2_MOEDA != nMoeda
				SE2->(dbSkip())
				Loop
			EndIf
		EndIf
		
		If SE2->E2_BAIXA > dDataBase .And. _nSoRetroa == 1
			nSaldo:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,_nMoeda,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA)
		Else
			nSaldo:=xMoeda(SE2->E2_SALDO+SE2->E2_ACRESC,SE2->E2_MOEDA,_nMoeda,SE2->E2_VENCREA,nDecs+1)
		EndIf
		
		If SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG
			nApagVenc -= nSaldo
		Else
			nApagVenc += nSaldo
		EndIf
		SE2->(dbSkip())
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a receber vencida pela data de Vencimento			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	If _cFili_Emp == 1
		If lFirst
			RetIndex("SE1")
		EndIf
		dbSelectArea("SE1")
		SE1->(dbSetOrder(7))
		SE1->(dbseek(cFilial+DTOS(CTOD("01/01/60","ddmmyy")),.T.))
	Else
		dbGoTop()
	EndIf
	
	While ! SE1->(EOF()) .and. SE1->E1_VENCREA <= dDataVenc
		
		IF _cFili_Emp == 1 .and. cFilial != SE1->E1_FILIAL
			Exit
		EndIf
		
		If SE1->E1_TIPO $ MVRECANT
			SE1->(dbSkip())
			Loop
		EndIf
		
		IF SE1->E1_PREFIXO < _cPrefiini .or. SE1->E1_PREFIXO > _cPrefiFim  //Do Prefixo ao Prefixo
			SE1->(dbSkip())
			Loop
		EndIF
		
		If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ _cQualMoed )
			dbSkip( )
			Loop
		EndIf
		
		If SE1->E1_FLUXO == "N" .or. SE1->E1_EMISSAO > dDatabase
			dbSkip()
			Loop
		EndIf
		
		IF SE1->E1_SALDO == 0 .AND. IIF(_nSoRetroa == 1,SE1->E1_BAIXA <= dDataBase,.T.)
			SE1->(dbSkip())
			Loop
		EndIf
		
		If _nSonaMoed = 2
			If SE1->E1_MOEDA != nMoeda
				SE1->(dbSkip())
				Loop
			EndIf
		EndIf
		
		If SE1->E1_BAIXA > dDataBase .And. _nSoRetroa == 1
			nSaldo:=SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,_nMoeda,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA)
		Else
			nSaldo:=xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,_nMoeda,SE1->E1_VENCREA,nDecs+1)
		End
		
		IF SE1->E1_SITUACA != "2" .And. SE1->E1_SITUACA != "7"
			IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
				nArecVenc -= nSaldo
			Else
				nArecVenc += nSaldo
			EndIf
		EndIf
		
		SE1->(dbSkip())
	End
	If nArecVenc # 0 .or. nApagVenc # 0
		// Atualiza o Saldo Inicial (nDispon) com o total a pagar e a receber
		nDispon += nArecVenc
		nDispon -= nApagVenc
		nArecVenUS	:= xMoeda( nArecVenc  ,1 , 2 , dDataBase)
		nApagVenUS	:= xMoeda( nApagVenc  ,1 , 2 , dDataBase)
		
	Endif
Endif

If nRegSa6 != 0
	_SldFimAnt  := nDispon		// Guarda valor a ser gravado em saldo inicial para o movimento do
Endif									//	primeiro dia (dDataBase) .

//If nRegSa6 != 0
//	_dData			:= ddatabase
//	_cGrupoNatur	:= " "
//	_cDescNatu		:= " "
//	_cCli_For		:= " "
//	_cNome_Cod		:= " "
//	_nSldIniRS		:= nDispon
//	_nRecebeRS		:= 0
//	_nPagarRS		:= 0
//	_nSldFimRS  	:= 0
//	_nMovimeRS  	:= 0
//	 _cPrefixo		:= "   "
//	 _cNumero		:= "      "
//	GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero,  _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
//EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma as Comissoes. Os criterios de selecao dos registros foram³
//³determinados no instante da criacao do indice condicional.	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if _nComissao == 1
	DbSelectArea("SE3")
	dbGoTop()
	While !Eof() .and. SE3->E3_DATA <= dDataBase
		nComissoes += xMoeda(SE3->E3_COMIS,1,_nMoeda)
		dbSkip()
	End
	If nComissoes # 0
		nDispon -= nComissoes
		// "Total de Comissoes A Pagar"
		//@ li,141 PSAY nComissoes Picture tm(nComissoes,16,nDecs)
		//@ li,179 PSAY nDispon 	Picture tm(nDispon,16,nDecs)
	Endif
Endif

dFirstDate	:=	dDataBase
nDiasProc	:= CalcQtdDia()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma Pedidos de Compra e de Venda e Joga em Array por dia de vencimento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nPedVend == 1
	fc020Venda( _cQualMoed )
Endif

If _nPedComp == 1
	fc020Compra()
Endif

lGrvSldIni	:= .T.    // Controla quando deve ser gravado o saldo inicial do dia
For j := 1 To nDiasProc
	
	dDataVenc := dFirstDate +j-1
	dbSelectArea("SE1")
	
	If _cFili_Emp == 1
		dbSetOrder(7)
		dbseek(cFilial+DTOS(dDataVenc))
	Else
		dbSetOrder( nIndexSE1 )
		dbSeek(DTOS(dDataVenc))
	Endif
	
	While !Eof() .And. SE1->E1_VENCREA == dDataVenc
		IF _cFili_Emp == 1 .and. SE1->E1_FILIAL != cFilial
			Exit
		EndIF
		
		If SE1->E1_TIPO $ MVRECANT
			dbSkip()
			Loop
		Endif
		
		IF SE1->E1_PREFIXO < _cPrefiini .or. SE1->E1_PREFIXO > _cPrefiFim  //Do Prefixo ao Prefixo
			SE1->(dbSkip())
			Loop
		EndIF
		
		If ! ( AllTrim(Str(SE1->E1_MOEDA,2)) $ _cQualMoed )
			dbSkip( )
			Loop
		EndIf
		
		If SE1->E1_FLUXO == "N" .or. SE1->E1_EMISSAO > dDatabase
			dbSkip()
			Loop
		EndIf
		
		IF ( SE1->E1_SALDO = 0 .and. IIF( _nRetroage == 1, SE1->E1_BAIXA <= dDataBase, .T. )  ) .or. SE1->E1_SITUACA $ "27"
			dbSkip()
			Loop
		EndIF
		
		If _nSonaMoed = 2
			If SE1->E1_MOEDA != _nMoeda
				SE1->(dbSkip())
				Loop
			EndIf
		EndIf
		
		If SE1->E1_BAIXA > dDataBase .And. _nRetroage == 1
			nSaldup:=SaldoTit(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_NATUREZA,"R",SE1->E1_CLIENTE,_nMoeda,SE1->E1_VENCREA,dDataBase,SE1->E1_LOJA)
		Else
			nSaldup:=xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,_nMoeda,SE1->E1_VENCREA,nDecs+1)
		End
		
		dbSelectArea("SE1")
		
		If _cFili_Emp == 1
			dbSetOrder(7)
		Endif
		
		If dDataBase <= dDataVenc
			IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
				nDispon-=nSalDup
			Else
				nDispon+=nSalDup
			EndIf
		Endif
		
		DBSELECTAREA("SA1")
		DBSEEK( XFILIAL("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA )
		DBSelectArea("SED")
		DBSeek(xFilial("SED") + SE1->E1_NATUREZ )
		DBSELECTAREA("SE1")
		
		//@li,160 PSAY nSalDup	Picture tm(nSalDup,16,nDecs)
		//@li,179 PSAY nDispon	Picture tm(nDispon,16,nDecs)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Contas a Receber pela data de Vencimento					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		_dData			:= dDataVenc
//		_cGrupoNatur 	:= Tabela("NZ",SED->ED_GRUPO, .f. )
		_cDescNatu		:= "."+SED->ED_DESCRIC
		_cCli_For		:= "A RECEBER"
		_cNome_Cod		:= ALLTRIM(SA1->A1_NREDUZ) + " - " + SE1->E1_CLIENTE
		_nSldIniRS		:= 0
		_nRecebeRS		:= If( SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG, nSalDup * -1 , nSalDup )
		_nPagarRS		:= 0
		_nSldFimRS  	:= 0
		_nMovimeRS		:= If( SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG, nSalDup * -1 , nSalDup )
		_cPrefixo		:= SE1->E1_PREFIXO
		_cNumero			:= SE1->E1_NUM+(IIF(!EMPTY(SE1->E1_PARCELA),"-",""))+SE1->E1_PARCELA
		_cRotina			:= "E1_1"
		GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina,  _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
		
		dbSelectArea("SE1")
		IF SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG
			nTotTitR -= nSalDup
		Else
			nTotTitR += nSalDup
		End
		
		
		dbSkip()
	EndDO
	If cIpProj =="S"
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe aplica‡„o a ser resgatada no dia				³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEG")
		If _cFili_Emp == 1
		dbSetOrder(2)
		dbSeek(cFilial+Dtos(dDataVenc))
		Else
		dbSetOrder(nIndexSEG)
		dbSeek(Dtos(dDataVenc))
		Endif
		
		While !Eof() .And. EG_DATARES == dDataVenc  .and. dDatabase >= dDataVenc
		
		IF _cFili_Emp == 1 .and. EG_FILIAL != cFilial
		Exit
		End
		
		If SEG->EG_TIPO == "EMP"
		dbSkip( )
		Loop
		End
		nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
		nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
		nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
		nValGanho := nValJuros-EG_VALOR
		nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
		
		If dDataBase <= dDataVenc
		IF _nMoeda == 1
		nDispon += nValJuros
		Else
		dbSelectArea("SM2")
		dbSeek( dDataVenc )
		nDispon += nValJuros/&('SM2->M2_MOEDA'+cSuf)
		EndIF
		Endif
		dbSelectArea("SEG")
		
		//@li,011 PSAY "Projecao de Resgate de Aplicacao " + EG_TIPO + " - " + EG_BANCO
		//@li,123 PSAY IIF(_nMoeda==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)) Picture tm(IIF(_nMoeda==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)),16,nDecs)
		//@li,160 PSAY IIF(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))	  Picture tm(IIF(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)),16,nDecs)
		//@li,179 PSAY nDispon		Picture tm(nDispon, 16,nDecs)
		
		_dData			:= EG_DATARES
		_cGrupoNatur 	:= ".APLICACAO"
		_cDescNatu		:= ".APLICACAO"
		_cCli_For		:= "A RECEBER"
		_cNome_Cod		:= ".APLICACAO"
		_nSldIniRS		:= 0
		_nRecebeRS		:= IIF(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
		_nPagarRS		:= 0
		_nSldFimRS  	:= 0
		_nMovimeRS		:= If( SE1->E1_TIPO $ MVABATIM+"/"+MV_CRNEG, nSalDup * -1 , nSalDup )
		_cPrefixo		:= "FIN"
		_cNumero			:= "AP.FIN"
		_cRotina			:= "EG_1"
		GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
		
		dbSelectArea("SEG")
		nTotTitR	+= IIF(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
		dbSkip()
		EndDO
		
		dbSelectArea("SEH")
		If _cFili_Emp == 1
		dbSetOrder(2)
		dbSeek(xFilial("SEH")+"A")
		Else
		dbSetOrder(nIndexSEH)
		dbSeek("A")
		Endif
		
		While ( !Eof() .And.If(_cFili_Emp==1,SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
		SEH->EH_STATUS == "A" )
		If ( SEH->EH_APLEMP != "EMP" )
		If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
		( SEH->EH_DATARES == dDataVenc )
		aValAplic := Fa171Calc(dDataVenc) //,SEH->EH_SALDO,.T.)
		nValJuros := aValAplic[5]-aValAplic[2]-aValAplic[3]-aValAplic[4]
		Else
		nValJuros := 0
		EndIf
		If ( nValJuros != 0 )
		If dDataBase <= dDataVenc
		IF _nMoeda == 1
		nDispon += (nValJuros+SEH->EH_SALDO)
		Else
		dbSelectArea("SM2")
		dbSetOrder(1)
		dbSeek( dDataVenc )
		nDispon += (nValJuros+SEH->EH_SALDO)/&('SM2->M2_MOEDA'+cSuf)
		EndIf
		EndIf
		_dData			:= SEH->EH_DATARES
		_cGrupoNatur 	:= ".APLICACAO"
		_cDescNatu		:= ".APLICACAO"
		_cCli_For		:= "A RECEBER"
		_cNome_Cod		:= ".APLICACAO"
		_nSldIniRS		:= 0
		_nRecebeRS		:= If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
		_nPagarRS		:= 0
		_nSldFimRS  	:= 0
		_nMovimeRS		:= If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
		_cPrefixo		:= "FIN"
		_cNumero		:= "AP.FIN"
		_cRotina		:= "EH_1"
		GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina,  _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
		
		//@li,011 PSAY "Projecao de Resgate de Aplicacao "  +SEH->EH_TIPO+" - "+SEH->EH_BANCO
		//@li,123 PSAY If(_nMoeda==1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf)) PICTURE TM(If(_nMoeda==1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf)),16,nDecs)
		//@li,160 PSAY If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))	  PICTURE TM(If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)),16,nDecs)
		//@li,179 PSAY nDispon		Picture tm(nDispon, 16,nDecs)
		EndIf
		nTotTitR	+= If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
		EndIf
		dbSelectArea("SEH")
		dbSkip()
		EndDo
		*/
	Endif
	dbSelectArea("SE2")
	If _cFili_Emp == 1
		If lFirst
			RetIndex("SE2")
		End
		SE2->(dbSetOrder(3))
		SE2->(dbSeek(cFilial+DTOS(dDataVenc) ,.t.))
	Else
		dbSetOrder( nIndexSE2 )
		SE2->(dbSeek(DTOS(dDataVenc)),.t.)
	End
	
	While !Eof() .And. E2_VENCREA == dDataVenc
		
		IF _cFili_Emp == 1 .and. E2_FILIAL != cFilial
			Exit
		EndIF
		
		If SE2->E2_SALDO == 0 .and. IIf(_nRetroage==1,SE2->E2_BAIXA <= dDataBase,.t.)
			SE2->(dbSkip())
			Loop
		End
		
		If _nSonaMoed = 2
			If SE2->E2_MOEDA != _nMoeda
				SE2->(dbSkip())
				Loop
			EndIf
		EndIf
		
		If SE2->E2_BAIXA > dDataBase .And. _nRetroage == 1
			nSaldup:=SaldoTit(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_NATUREZA,"P",SE2->E2_FORNECE,_nMoeda,SE2->E2_VENCREA,dDataBase,SE2->E2_LOJA)
		Else
			nSaldup:=xMoeda(SE2->E2_SALDO+SE2->E2_ACRESC,SE2->E2_MOEDA,_nMoeda,SE2->E2_VENCREA,nDecs+1)
		End
		
		If E2_TIPO $ MVPAGANT
			dbSkip( )
			Loop
		Endif
		
		IF SE2->E2_PREFIXO < _cPrefiini .or. SE2->E2_PREFIXO > _cPrefiFim  //Do Prefixo ao Prefixo
			SE2->(dbSkip())
			Loop
		EndIF
		
		If ! ( AllTrim(Str(SE2->E2_MOEDA,2)) $ _cQualMoed )
			dbSkip()
			Loop
		End
		
		If SE2->E2_FLUXO == "N" .or. SE2->E2_EMIS1 > dDataBase
			dbSkip()
			Loop
		End
		
		dbSelectArea("SE2")
		If _cFili_Emp == 1
			dbSetOrder(3)
		Endif
		
		If dDataBase <= dDataVenc
			IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
				nDispon+=nSalDup
			Else
				nDispon-=nSalDup
			Endif
		Endif
		
		DBSELECTAREA("SA2")
		DBSEEK( XFILIAL("SA1") +  SE2->E2_FORNECE + SE2->E2_LOJA )
		DBSelectArea("SED")
		DBSeek(xFilial("SED") + SE2->E2_NATUREZ )
		DBSELECTAREA("SE2")
		
		_dData			:= SE2->E2_VENCREA
//		_cGrupoNatur 	:= Tabela("NZ",SED->ED_GRUPO, .f.)
		_cDescNatu		:= SED->ED_DESCRIC
		_cCli_For		:= "PAGAR"
		_cNome_Cod		:= ALLTRIM(SA2->A2_NREDUZ) + " - " + SE2->E2_FORNECE
		_nSldIniRS		:= 0
		_nRecebeRS		:= 0
		_nPagarRS		:= IF(SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG , nSalDup * -1 , nSalDup )
		_nSldFimRS  	:= 0
		_nMovimeRS		:= IF(SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG , nSalDup * -1 , nSalDup ) * -1
		_cPrefixo		:= SE2->E2_PREFIXO
		_cNumero			:= SE2->E2_NUM+(IIF(!EMPTY(SE2->E2_PARCELA),"-",""))+SE2->E2_PARCELA
		_cRotina			:= "E2_1"
		GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
		
		dbSelectArea("SE2")
		IF E2_TIPO $ MVABATIM+"/"+MV_CPNEG
			nTotTitP -= nSalDup
		Else
			nTotTitP += nSalDup
		End
		dbSkip()
	End
	
	If cIpProj =="S"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe emprestimo a pagar no dia.					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/*
		dbSelectArea( "SEG" )
		If _cFili_Emp == 1
			dbSetOrder(2)
			dbSeek(cFilial+Dtos(dDataVenc))
		Else
			dbSetOrder( nIndexSEG )
			dbSeek(Dtos(dDataVenc))
		Endif
		
		While !Eof() .And. EG_DATARES == dDataVenc
			
			IF _cFili_Emp == 1 .and. EG_FILIAL != cFilial
				Exit
			End
			
			If SEG->EG_TIPO != "EMP"
				dbSkip( )
				Loop
			End
			
			nDiasInt	:= EG_DATARES-EG_DATA	//Dias de Intervalo
			nJurDiario:= EG_TAXA/nDiasInt	  //Juros Diario
			nValJuros := EG_VALOR+((EG_VALOR*nJurDiario)/100)*nDiasInt
			nValGanho := nValJuros-EG_VALOR
			nValJuros -= nValGanho*EG_IMPOSTO/100 //Impostos
			
			If dDataBase <= dDataVenc
				IF _nMoeda == 1
					nDispon -= nValJuros
				Else
					dbSelectArea("SM2")
					dbSeek( dDataVenc )
					nDispon -= nValJuros/&('SM2->M2_MOEDA'+cSuf)
				EndIF
			EndIF
			dbSelectArea("SEG")
			
			//@li,011 PSAY "Projecao de Pagamento de Emprestimo "   + EG_TIPO + " - " + EG_BANCO
			//@li,123 PSAY IIF(_nMoeda==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)) Picture tm(IIF(_nMoeda==1,EG_VALOR,EG_VALOR/&('SM2->M2_MOEDA'+cSuf)),16,nDecs)
			//@li,141 PSAY IIF(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))	  Picture tm(IIF(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)),16,nDecs)
			//@li,179 PSAY nDispon		Picture tm(nDispon, 16,nDecs)
			
			_dData			:= EG_DATARES
			_cGrupoNatur 	:= ".APLICACAO"
			_cDescNatu		:= ".APLICACAO"
			_cCli_For		:= "PAGAR"
			_cNome_Cod		:= ".APLICACAO"
			_nSldIniRS		:= 0
			_nRecebeRS		:= 0
			_nPagarRS		:= IIF(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
			_nSldFimRS  	:= 0
			_nMovimeRS		:= IIF(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)) * -1
			_cPrefixo		:= "FIN"
			_cNumero			:= "AP.FIN"
			_cRotina			:= "EG_2"
			GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
			
			dbSelectArea("SEG")
			nTotTitP	+= IIF(_nMoeda==1,nValJuros,nValJuros/ &('SM2->M2_MOEDA'+cSuf))
			dbSkip()
		End
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe emprestimo a pagar no dia.					  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEH")
		If ( _cFili_Emp == 1 )
			dbSetOrder(2)
			dbSeek(xFilial("SEH")+"A")
		Else
			dbSetOrder( nIndexSEH )
			dbSeek("A")
		Endif
		
		While ( !Eof() .And. If(_cFili_Emp==1,SEH->EH_FILIAL==xFilial("SEH"),.T.) .And.;
			SEH->EH_STATUS=="A" )
			If ( SEH->EH_APLEMP == "EMP" )
				If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc )
					aValAplic := Fa171Calc(dDataVenc)
					nValJuros := aValAplic[2,1]
				Else
					nValJuros := 0
				EndIf
				If ( nValJuros != 0 )
					If dDataBase <= dDataVenc
						If ( _nMoeda == 1 )
							nDispon -= (nValJuros)
						Else
							dbSelectArea("SM2")
							dbSetOrder(1)
							dbSeek( dDataVenc )
							nDispon -= (nValJuros)
						EndIf
					EndIf
					//@li,011 PSAY "Projecao de Pagamento de Emprestimo " +SEH->EH_TIPO+" - "+SEH->EH_BANCO
					//@li,123 PSAY If(_nMoeda==1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf)) PICTURE TM(If(_nMoeda==1,SEH->EH_SALDO,SEH->EH_SALDO/&('SM2->M2_MOEDA'+cSuf)),16,nDecs)
					//@li,141 PSAY If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)) PICTURE TM(If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)),16,nDecs)
					//@li,179 PSAY nDispon		PICTURE TM(nDispon,16,nDecs)
					
					
					_dData			:= SEH->EH_DATARES
					_cGrupoNatur 	:= ".APLICACAO"
					_cDescNatu		:= ".APLICACAO"
					_cCli_For		:= "PAGAR"
					_cNome_Cod		:= ".APLICACAO"
					_nSldIniRS		:= 0
					_nRecebeRS		:= 0
					_nPagarRS		:= If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
					_nSldFimRS  	:= 0
					_nMovimeRS		:= If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf)) * -1
					_cPrefixo		:= "FIN"
					_cNumero			:= "AP.FIN"
					_cRotina			:= "EH_2"
					GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
				EndIf
				nTotTitP	+= If(_nMoeda==1,nValJuros,nValJuros/&('SM2->M2_MOEDA'+cSuf))
			EndIf
			dbSelectArea("SEH")
			dbSkip()
		EndDo
	    */
	Endif
	nEL:=0
	IF Len(aVendas)>0
		nEl:=Ascan(adVendas,dDataVenc)
	EndIF
	IF nEl != 0
		
		//@li,11 PSAY "Projecao de Pagamento de Emprestimo "
		//nValor:=aVendas[nEl][2]
		//@li,160 PSAY nValor	  Picture tm(nValor,16,nDecs)
		If dDataBase <= dDataVenc
			nDispon += aVendas[nEl][2]
			//@li,179 PSAY nDispon		Picture tm(nDispon, 16,nDecs)
			_dData			:= dDataVenc
			_cGrupoNatur 	:= "PEDIDO DE VENDAS"
			_cDescNatu		:= "PEDIDO DE VENDAS"
			_cCli_For		:= "A RECEBER"
			_cNome_Cod		:= "PEDIDO DE VENDAS"
			_nSldIniRS		:= 0
			_nRecebeRS		:= aVendas[nEl][2]
			_nPagarRS		:= 0
			_nSldFimRS  	:= 0
			_nMovimeRS		:= aVendas[nEl][2]
			_cPrefixo		:= "VEN"
			_cNumero			:= "VENDAS"
			_cRotina			:= "C6_1"
			GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
		endif
		
		nTotTitR += nValor
	EndIF
	
	nEl:=0
	
	IF Len(aCompras)>0
		nEl := Ascan(adCompras,dDataVenc)
	EndIF
	
	IF nEl != 0    //"Pedidos de Compras"
		If dDataBase <= dDataVenc
			IF _nMoeda == 1
				nValor := aCompras[nEl][2]
			Else
				dbSelectArea("SM2")
				Seek dDataVenc
				nValor := aCompras[nEl][2]/&('SM2->M2_MOEDA'+cSuf)
			EndIF
			//@li,141 PSAY nValor	  Picture tm(nValor,16,nDecs)
			//nDispon -= nValor
			//@li,179 PSAY nDispon		Picture tm(nDispon, 16,nDecs)
			
			nDispon -= nValor
			_dData			:= dDataVenc
			_cGrupoNatur 	:= "PEDIDO DE COMPRAS"
			_cDescNatu		:= "PEDIDO DE COMPRAS"
			_cCli_For		:= "PAGAR"
			_cNome_Cod		:= "PEDIDO DE COMPRAS"
			_nSldIniRS		:= 0
			_nRecebeRS		:= 0
			_nPagarRS		:= nValor
			_nSldFimRS  	:= 0
			_nMovimeRS		:= nValor * -1
			_cPrefixo		:= "COM"
			_cNumero			:= "COMPRA"
			_cRotina			:= "C7_1"
			GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
		Endif
		nTotTitP += nValor
	EndIF
	If nTotTitR !=0 .or. nTotTitP != 0
		//@Li,000 PSAY "Total Do Dia ---> " +DTOC(dDataVenc)
		//@Li,141 PSAY nTotTitP 					  Picture Tm(nTotTitP,16,nDecs)
		//@Li,160 PSAY ntotTitR 					  Picture Tm(nTotTitR,16,nDecs)
		//@li,179 PSAY nDispon				        Picture tm(nDispon ,16,nDecs)
		
		If dDataBase <= dDataVenc
			_dData			:= dDataVenc
			_cGrupoNatur 	:= ". SALDO INICIAL"
			_cDescNatu		:= ". SALDO INICIAL"
			_cCli_For		:= ". SALDO INICIAL"
			_cNome_Cod		:= ". SALDO INICIAL"
			_cPrefixo		:= ".SI"
			_cNumero			:= "SD.INI"
			_cRotina			:= "DIA"
			_nSldIniRS		:= _SldFimAnt
			_nRecebeRS		:= 0
			_nPagarRS		:= 0
			_nSldFimRS  	:= nDispon
			_nMovimeRS		:= _SldFimAnt
			GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS )
		Endif
	Endif
	
	If dDataBase <= dDataVenc
		_SldFimAnt  := nDispon
	endif
	
	nTotTitR := 0
	nTotTitP := 0
	
Next j

// controle das aplicacoes

dbSelectArea("SEH")
If ( _cFili_Emp == 1 )
	dbSetOrder(2)
	dbSeek(xFilial("SEH")+"A")
Else
	dbSetOrder( nIndexSEH )
	dbSeek("A")
Endif
While ( !Eof() .And. If(_cFili_Emp==1,SEH->EH_FILIAL==xFilial("SEH"),.T.))
	If ( SEH->EH_APLEMP <> "APL" )
        	SEH->(DBSKIP())
        	LOOP
        ENDIF  
        
	aCalculo := Fa171Calc(DDATABASE,SEH->EH_SALDO,.T.)
	nVlrApl  := xMoeda(aCalculo[1],1,1)
	nVlrImp  := aCalculo[2]+aCalculo[3]+aCalculo[4]
	nVlrImp  := xMoeda(nVlrImp,1,1)
	nVlrApl  -= nVlrImp
	nVlrJur  := xMoeda(aCalculo[5],1,1)
    
    IF nVlrApl <> 0
	
	For _j := 1 To nDiasProc

		_dData			:= dDataVenc := dFirstDate +_j-1
		_cGrupoNatur 	:= "APLICACAO"
		_cDescNatu		:= ALLTRIM(SubStr(SEH->EH_NBANCO,1,15))+"/"+SEH->EH_TIPO
		_cCli_For		:= "RECEBER"
		_cNome_Cod		:= "APLICACAO"
		_nSldIniRS		:= 0
		_nRecebeRS		:= nVlrApl
		_nPagarRS		:= 0
		_nSldFimRS  	:= 0
		_nMovimeRS		:= 0
		_cPrefixo		:= "FIN"
		_cNumero		:= "AP.FIN"
		_cRotina		:= "EH_1"
		GravaTRB(.T., _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod,  _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS, "APLIC" )
	 
	 Next _j
	 ENDIF   
	 SEH->(DBSKIP())
ENDDO        


// Contas a receber
RetIndex("SE1")
dbSelectArea("SE1")
SE1->(dbSetOrder(1))
SE1->(dbClearFilter(NIL))

// Contas a pagar
RetIndex("SE2")
dbSelectArea("SE2")
SE2->(dbSetOrder(1))
SE2->(dbClearFilter(NIL))

// Comissao de vendas
RetIndex("SE3")
dbSelectArea("SE3")
SE3->(dbSetOrder(1))
SE3->(dbClearFilter(NIL))

// Movimentacao bancaria
RetIndex("SE5")
dbSelectArea("SE5")
SE5->(dbSetOrder(1))
SE5->(dbClearFilter(NIL))

// Saldos bancarios
RetIndex("SE8")
dbSelectArea("SE8")
SE8->(dbSetOrder(1))
SE8->(dbClearFilter(NIL))

// Controle de aplicacoes
RetIndex("SEG")
dbSelectArea("SEG")
SEG->(dbSetOrder(1))
SEG->(dbClearFilter(NIL))

RetIndex("SEH")
dbSelectArea("SEH")
SEH->(dbSetOrder(1))
SEH->(dbClearFilter(NIL))

DBSelectArea("TRB")
DBCommitAll()
DBCloseArea("TRB")

Ferase(cArqSEH+OrdBagExt())
Ferase(cArqSEG+OrdBagExt())
Ferase(cArqSE5+OrdBagExt())
Ferase(cArqSE2+OrdBagExt())
Ferase(cArqSE1+OrdBagExt())
Ferase(cArqSE3+OrdBagExt())
Ferase(cArqSE8+OrdBagExt())


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ _cria_trb  ³Autor³ BI      ³ 2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Cria arquivo de trabalho Titulos.dbf                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ EIS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _cria_trb
aCampos := {}
aADD(aCampos, {"TIPO"	,    "C",05,00}) //maa
aADD(aCampos, {"DataRefer"	,"D",08,00}) //maa
aADD(aCampos, {"DataVencto"	,"D",08,00})
aADD(aCampos, {"GrupoNatur"	,"C",30,00})
aADD(aCampos, {"DescNature"	,"C",30,00})
aADD(aCampos, {"Cli_For"		,"C",12,00})
aADD(aCampos, {"NomeCodFil"	,"C",32,00})
aADD(aCampos, {"Prefixo"		,"C",03,00})
aADD(aCampos, {"Numero"			,"C",09,00})
aADD(aCampos, {"Rotina"			,"C",04,00})
aADD(aCampos, {"SldIniLqRS"	,"N",15,02})
aADD(aCampos, {"PagarRS"		,"N",15,02})
aADD(aCampos, {"ReceberRS"		,"N",15,02})
aADD(aCampos, {"SldFimLqRS"	,"N",15,02})
aADD(aCampos, {"MovimeLqRS"	,"N",15,02})
aADD(aCampos, {"VcdoPagaRS"	,"N",15,02})
aADD(aCampos, {"VcdoReceRS"	,"N",15,02})
aADD(aCampos, {"SaldoIniRS"	,"N",15,02})
aADD(aCampos, {"SaldoFimRS"	,"N",15,02})
aADD(aCampos, {"MovimentRS"	,"N",15,02})
aADD(aCampos, {"SldIniLqUS"	,"N",15,02})
aADD(aCampos, {"PagarUS"		,"N",15,02})
aADD(aCampos, {"ReceberUS"		,"N",15,02})
aADD(aCampos, {"SaldoFimUS"	,"N",15,02})
aADD(aCampos, {"MovimeLqUS"	,"N",15,02})
aADD(aCampos, {"VcdoPagaUS"	,"N",15,02})
aADD(aCampos, {"VcdoReceUS"	,"N",15,02})
aADD(aCampos, {"SaldoIniUS"	,"N",15,02})
aADD(aCampos, {"SldFimLqUS"	,"N",15,02})
aADD(aCampos, {"MovimentUS"	,"N",15,02})

_cdir := ALLTRIM(getmv("MV_EISDIR"))
cNomeArq := "EISFLUXO"

if FILE(cNomeArq + ".DBF")
	Ferase(cNomeArq+".DBF")
endif
if !FILE(cNomeArq+".DBF")
	DBCreate(cNomeArq,aCampos)
endif
cTrb := cNomeArq
DBUseArea(.T.,,cTrb,"TRB")
DBSelectArea("TRB")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GravaTRB ³ Autor ³ BI     ³ 2003                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a Inclusao de Novo registro no arquivo de trabalho do fluxo de³±±
±±³          ³ Caixa de acordo com os parametros recebidos                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION GravaTRB(_IncluiAltera , _dData, _cGrupoNatur, _cDescNatu, _cCli_For, _cNome_Cod, _cPrefixo, _cNumero, _cRotina, _nSldIniRS, _nRecebeRS, _nPagarRS, _nSldFimRS, _nMovimeRS, _cTipo )

_calias := alias()       // Salva area/indice/registros ativos na abertura
_nOrder := DBSetOrder()  // Da funcao para restaura-los na saida.

_cGrupoNatur	:=if( empty(_cGrupoNatur)	, "VAZIO" , _cGrupoNatur)
_cDescNatu		:=if( empty(_cDescNatu)	, "VAZIO" , _cDescNatu)
_cCli_For		:=	if( empty(_cCli_For)		, "VAZIO" , _cCli_For)
_cNome_Cod		:=	if( empty(_cNome_Cod)	, "VAZIO" , _cNome_Cod)

if _cTipo == NIL
	_cTipo := ".CASH"
endif

DBSelectArea("TRB")
RecLock("TRB", _IncluiAltera )
TRB->TIPO          := _cTipo
TRB->DataRefer     	:=	ddatabase
TRB->DataVencto   	:=	_dData
TRB->GrupoNatur		:=	_cGrupoNatur
TRB->DescNature		:=	_cDescNatu
TRB->Cli_For			:=	_cCli_For
TRB->NomeCodFil		:=	_cNome_Cod
TRB->Prefixo			:=	_cPrefixo
TRB->Numero				:=	_cNumero
TRB->Rotina				:=	_cRotina

If dDataBase <=	_dData
	TRB->SaldoIniRS		:=	_nSldIniRS
	TRB->PagarRS			:=	_nPagarRS
	TRB->ReceberRS			:=	_nRecebeRS
	TRB->SaldoFimRS		:=	_nSldFimRS
	TRB->MovimentRS		:=	_nMovimeRS
	TRB->MovimeLqRS		:=	_nMovimeRS
	TRB->SaldoIniUS		:=	xMoeda( _nSldIniRS ,1 , 2 , _dData)
	TRB->PagarUS			:=	xMoeda( _nPagarRS  ,1 , 2 , _dData)  //Sintaxe da FUncao XMoeda()
	TRB->ReceberUS			:=	xMoeda( _nRecebeRS ,1 , 2 , _dData)  //(_nValor,_nMoeda1,_nMoeda2,_dData)
	TRB->SaldoFimUS		:=	xMoeda( _nSldFimRS ,1 , 2 , _dData)
	TRB->MovimentUS		:=	xMoeda( _nMovimeRS ,1 , 2 , _dData)
	TRB->MovimeLqUS		:=	xMoeda( _nMovimeRS ,1 , 2 , _dData)
Else
	TRB->VcdoPagaRS		:=	_nPagarRS
	TRB->VcdoReceRS		:=	_nRecebeRS
	TRB->VcdoPagaUS		:=	xMoeda( _nPagarRS  ,1 , 2 , dDataBase)
	TRB->VcdoReceUS		:=	xMoeda( _nRecebeRS ,1 , 2 , dDataBase)  //(_nValor,_nMoeda1,_nMoeda2,_dData)
Endif

if TRB->Rotina = "DIA"
	// Grava Saldo diario Inicial e Final Liquido (Descontando os Vencidos) na troca do dia
	TRB->SldIniLqRS		:=	_nSldIniRS - nArecVenc + nApagVenc
	TRB->SldFimLqRS		:=	_nSldFimRS - nArecVenc + nApagVenc
	TRB->MovimeLqRS		:=	_nMovimeRS - nArecVenc + nApagVenc
	TRB->SldIniLqUS		:= TRB->SaldoIniUS - nArecVenUS + nApagVenUS
	TRB->SldFimLqUS		:= TRB->SaldoFimUS - nArecVenUS + nApagVenUS
	TRB->MovimeLqUS		:= TRB->MovimentUS - nArecVenUS + nApagVenUS
endif

MsUnLock("TRB")

DBSelectArea( _calias )		// Restaura area e indice que estavam ativos
DBSetOrder( _nOrder )		// na abertura da funcao
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³CalcQtdDia³ Autor ³ BI     ³ 2003                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula intervalo de dias a processar desde a data do primeiro       ³±±
±±³          ³ titulo em aberto ate database + 120 dias                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION CalcQtdDia()

dbselectarea("SE1")
If _cFili_Emp == 1
	dbSetOrder(7)
	dbseek(cFilial)
Else
	dbSetOrder( nIndexSE1 )
	DBGOTOP()
Endif
WHILE EMPTY(SE1->E1_VENCREA ) .AND. !EOF()  // Seguranca para nao pegar data vazia
	DBSKIP()
ENDDO

dbselectarea("SE2")
If _cFili_Emp == 1
	dbSetOrder(3)
	dbSeek(cFilial)
Else
	dbSetOrder( nIndexSE2 )
	DBGOTOP()
End
WHILE EMPTY(SE2->E2_VENCREA) .AND. !EOF()  // Seguranca para nao pegar data vazia
	DBSKIP()
ENDDO
dFirstDate	:=	 IF(SE2->E2_VENCREA<SE1->E1_VENCREA ,SE2->E2_VENCREA ,SE1->E1_VENCREA)
Return (ddatabase - dFirstDate) + _nQtdDias


User Function Tst_Fluxo2()
  Prepare Environment Empresa "01" Filial "01"
  U_TFLUXO()
Return .t.