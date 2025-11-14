#Include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN29 ³ AUTOR ³ Fabrício Santos(MRC)  ³ DATA ³ 28/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina Especifica de calculo Aplicacoes/Emprestimos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Fonte ALUFIN28        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³09/05/12³ Chamado 232762 - Valida se dias do IOF e     ³±±
±±³               ³        ³ maior que 29 retorna diretamente o valor 0   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN29(nVlMoeda, nSaldo, dPar, lSoCalc)
Local _aRet := {}
Local nDiasCTB		:= GetNewPar("MV_DIASCTB", 360) //Quantidade de dias para o ano contábil
Local dUltApr := IIF(Empty(SEH->EH_ULTAPR),SEH->EH_DATA,SEH->EH_ULTAPR)
Local dDtCalculo := IIF(dPar==Nil,dUltApr,dPar)
Local dDtSaldo := dDataBase
Local dDtContr := SEH->EH_DATA
Local nDias := ( dDtSaldo - dDtCalculo )
Local _nDiasIOF := dDtSaldo - SEH->EH_DATA
Local nUTxMoeda := SEH->EH_A_TXMOE  //Guarda a taxa da moeda utilziada nos Juros da Ultima Apropriacao
Local nAcEmpJur2 := 0 //Emprestimo - Juros acumulados Moeda Estrangeira
Local nAcEmpJur1 := 0 //Emprestimo - Juros acumulados Moeda Nacional
Local nAcAplJur1 := 0 //Emprestimo - Juros acumulados Moeda Nacional
Local nAcEmpCom2 := 0 //Emprestimo - Comissao acumulados Moeda Estrangeira
Local nAcEmpCom1 := 0 //Emprestimo - Comissao acumulados Moeda Nacional
Local nAcEmpIR2 := 0 //Emprestimo - I.R. acumulados Moeda Estrangeira
Local nAcEmpIR1 := 0 //Emprestimo - I.R. acumulados Moeda Nacional
Local nAcEmpCVC := 0 //Emprestimo - Variacao Cambial acumulada Curto Prazo
Local nAcEmpLVC := 0 //Emprestimo - Variacao Cambial acumulada Longo Prazo
Local nAcEmpJVC := 0 //Emprestimo - Variacao Cambial acumulada Juros
Local nAcEmpIRVC := 0 //Emprestimo - Variacao Cambial acumulada IR
Local nAcEmpCOVC := 0 //Emprestimo - Variacao Cambial acumulada Comissao
Local _nValVC := 0
Local _lJaApropri := .F. //Variavel que valida se ja houve apropriacao na data
lSoCalc := IIf(lSoCalc==Nil,.F.,lSoCalc)
nSaldo := IIf(nSaldo==Nil,SEH->EH_SALDO,nSaldo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo do Valores Acumulados                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lSoCalc
	dbSelectArea("SEI")
	dbSetOrder(1)
	dbSeek(xFilial("SEH")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO)
	While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEH") .And.;
		SEI->EI_APLEMP == SEH->EH_APLEMP .And.;
		SEI->EI_NUMERO == SEH->EH_NUMERO .And.;
		SEI->EI_REVISAO== SEH->EH_REVISAO )
		
		//Flag se ja houver apropriacao na data
		If SEI->EI_STATUS <> "C" .AND. Alltrim(SEI->EI_MOTBX) == "APR" .AND. SEI->EI_DATA == ddatabase
			_lJaApropri := .T.
		EndIf

		If ( SEI->EI_DATA <= dUltApr .And. SEI->EI_STATUS!="C" )
			If ( SEI->EI_MOTBX=="APR" )
				If ( SEI->EI_TIPODOC == "JR" )
					nAcEmpJur2 += SEI->EI_VLMOED2
					nAcEmpJur1 += SEI->EI_VALOR
					nAcAplJur1 += SEI->EI_VALOR
					nUTxMoeda := SEI->EI_TXMOEDA
				EndIf
				If ( SEI->EI_TIPODOC == "CO" )
					nAcEmpCom2 += SEI->EI_VLMOED2
					nAcEmpCom1 += SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "I1" )
					nAcEmpIR2 += SEI->EI_VLMOED2
					nAcEmpIR1 += SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "V2" )
					nAcEmpCVC += SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "V1" )
					nAcEmpLVC += SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "V3" )
					nAcEmpJVC += SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "VC" )
					nAcEmpCOVC += SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "VI" )
					nAcEmpIRVC += SEI->EI_VALOR
				EndIf
			Else
				If ( SEI->EI_TIPODOC == "JR" )
					nAcEmpJur2 -= SEI->EI_VLMOED2
					nAcEmpJur1 -= SEI->EI_VALOR
					nAcAplJur1 -= SEI->EI_VALOR
					nUTxMoeda := SEI->EI_TXMOEDA
				EndIf
				If ( SEI->EI_TIPODOC == "CO" )
					nAcEmpCom2 -= SEI->EI_VLMOED2
					nAcEmpCom1 -= SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "I1" )
					nAcEmpIR2 -= SEI->EI_VLMOED2
					nAcEmpIR1 -= SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "V2" )
					nAcEmpCVC -= SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "V1" )
					nAcEmpLVC -= SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "V3" )
					nAcEmpJVC -= SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "VC" )
					nAcEmpCOVC -= SEI->EI_VALOR
				EndIf
				If ( SEI->EI_TIPODOC == "VI" )
					nAcEmpIRVC -= SEI->EI_VALOR
				EndIf
				If ( SEH->EH_ULTAPR = SEH->EH_A_ULTRP ) .AND. ( SEH->EH_A_ULTRP = SEI->EI_DATA  ) .AND. ( SEI->EI_A_TXORI <> SEI->EI_TXMOEDA )
					_nValVC := _nValVC + ( ( SEI->EI_TXMOEDA - SEI->EI_A_TXORI ) * SEI->EI_VLMOED2 )
				EndIf
			EndIf
		EndIf
		dbSelectArea("SEI")
		dbSkip()
	EndDo
EndIf

If SEH->EH_APLEMP == "APL"
	_nFatoCDI := TxCDI(dDtContr,dDtSaldo-1)
	nJurAplAtu := Round((nSaldo*_nFatoCDI)-nAcAplJur1,TamSX3("EH_SALDO")[2])
	aAdd(_aRet,{"JR", "Apropriacao dos Juros", 0, 0 ,nJurAplAtu,.F.})
	
	nIofAplAtu := 0
	If SEH->EH_A_IOF <> "2"
		If ABS(nDias) <= 29
			If ABS(nDias) = 0
				nIofAplAtu := NoRound((nJurAplAtu * VAL(TABELA("A0", STRZERO(nDias+1,2)))/100),TamSX3("EH_SALDO")[2])
			Else
				//Felipe Geraldo - 09/05/12 - Valida se dias do IOF e  maior que 29 retorna diretamente o valor 0 para o IPF
				If _nDiasIOF >= 30
					nIofAplAtu := 0
				Else
					nIofAplAtu := NoRound((nJurAplAtu * VAL(TABELA("A0", STRZERO(_nDiasIOF,2)))/100),TamSX3("EH_SALDO")[2])
				EndIf
			EndIf
		Endif
	EndIf
	aAdd(_aRet,{"I2", "Apropriacao do IOF", 0, 0 ,nIofAplAtu,.F.})
	
	aTabIrf		:= {	{ 180, 22.5 },	{ 360, 20.0 },	{ 720, 17.5 },	{ 1000000, 15.0 } }
	nTaxaIrf	:= If(Empty(SEH->EH_TAXAIRF), If(SX5->(MsSeek(xFilial("SX5")+"AR")),Val(TabelaIrf("AR",nDias+1)),aTabIrf[nAscan][2]), SEH->EH_TAXAIRF)
	nIrfAplAtu	:= NoRound((nJurAplAtu-nIofAplAtu)*nTaxaIrf/100,TamSX3("EH_SALDO")[2])
	aAdd(_aRet,{"I1", "Apropriacao do IRF", 0, 0 ,nIrfAplAtu,.F.})
	
ElseIf SEH->EH_APLEMP == "EMP"
	If SEH->EH_MOEDA == 1
		nVlEmpJur1 := Round((nSaldo+nAcEmpJur1)*((1+(SEH->EH_TAXA/100))^(nDias/nDiasCTB)-1),TamSX3("EH_SALDO")[2])
		aAdd(_aRet,{"JR", "Apropriacao dos Juros", 0, 0 ,nVlEmpJur1,.F.})
	Else
		_aRet := {}
		
		//Calculo Valor Juro
		nVlEmpJur2 := Round((SEH->EH_TAXA/100)*(nSaldo/nDiasCTB)*nDias,TamSX3("EH_SALDO")[2])
		nVlEmpJur1 := Round(nVlEmpJur2 * nVlMoeda,TamSX3("EH_VALOR")[2])
		If !_lJaApropri
			aAdd(_aRet,{"JR", "Apropriacao dos Juros", nVlEmpJur2, nVlMoeda ,nVlEmpJur1, .F. })
		EndIf
		
		//Calculo Valor I.R.
		nVlEmpIR2 := Round((SEH->EH_TAXAIRF/100)*nVlEmpJur2,TamSX3("EH_SALDO")[2])
		nVlEmpIR1 := Round(nVlEmpIR2 * nVlMoeda,TamSX3("EH_VALOR")[2])
		If !_lJaApropri
			aAdd(_aRet,{"I1", "Apropriacao do IRF", nVlEmpIR2, nVlMoeda ,nVlEmpIR1, .F. })
		EndIf
		
		//Calculo Valor Comissao
		nVlEmpCom2 := Round((SEH->EH_A_COMIS/100)*(Round(nSaldo,TamSX3("EH_VALOR")[2])/nDiasCTB)*nDias,TamSX3("EH_SALDO")[2])
		nVlEmpCom1 := Round(nVlEmpCom2 * nVlMoeda,TamSX3("EH_VALOR")[2])
		If !_lJaApropri
			aAdd(_aRet,{"CO", "Apropriacao Comissao", nVlEmpCom2, nVlMoeda ,nVlEmpCom1, .F. })
		EndIf
		
		//Calculo Saldo Moeda Estrangeira
		nVlEmpAtu2 := SEH->EH_SALDO+nVlEmpJur2
		
		//Calculo Saldo Moeda Nacional
		nVlEmpAtu1 := Round(SEH->EH_SALDO*nVlMoeda,TamSX3("EH_VALOR")[2])
		nVlEmpAtu1 += nVlEmpJur1
		
		//Acumulados Moeda Estrangeira
		nAcEmpJur2 += nVlEmpJur2 //Juros
		nAcEmpCom2 += nVlEmpCom2 //Comissao
		nAcEmpIR2 += nVlEmpIR2 //I.R.
		
		//Acumulado Moeda Nacional
		nAcEmpJur1 += Round(nVlEmpJur1,TamSX3("EH_VALOR")[2]) //Juros
		nAcEmpCom1 += Round(nVlEmpCom1,TamSX3("EH_VALOR")[2]) //Comissao
		nAcEmpIR1 += Round(nVlEmpIR1,TamSX3("EH_VALOR")[2]) //I.R.
		
		//Atualiza a taxa se houver taxa paralela
		If SEH->EH_A_TXPAR <> 0
			nUTxMoeda := SEH->EH_A_TXPAR
		EndIf
		//Variacao Cambial Vlr Principal
		nVlEmpVC  := Round((SEH->EH_SALDO * nVlMoeda)-(SEH->EH_SALDO * nUTxMoeda),TamSX3("EH_SALDO")[2])
		aAdd(_aRet,{"V0", "Apropriacao Var.Cambial Principal", 0, 0 ,nVlEmpVC, .F. })
		
		//Variacao Cambial Vlr Principal Curto Prazo
		nVlEmpCVC := Round((nVlEmpVC*SEH->EH_PERCPLP/100),TamSX3("EH_SALDO")[2])
		aAdd(_aRet,{"V2", "Apropriacao Var.Cambial a Curto Prazo", 0, 0 ,nVlEmpCVC, .F. })
		
		//Variacao Cambial Vlr Principal Longo Prazo
		nVlEmpLVC := Round((nVlEmpVC*(100-SEH->EH_PERCPLP)/100),TamSX3("EH_SALDO")[2])
		aAdd(_aRet,{"V1", "Apropriacao Var.Cambial a Longo Prazo", 0, 0 ,nVlEmpLVC, .F. })
		
		//Variacao Cambial Juros
		nVlEmpJVC := Round(((nAcEmpJur2 * nVlMoeda)-nAcEmpJur1),TamSX3("EH_SALDO")[2])-nAcEmpJVC
		If !_lJaApropri
			aAdd(_aRet,{"V3", "Apropriacao Var.Cambial dos Juros", 0, 0 ,nVlEmpJVC, .F. })
		EndIf
		
		//Variacao Cambial IR
		nVlEmpIRVC := Round(((nAcEmpIR2 * nVlMoeda)-nAcEmpIR1),TamSX3("EH_SALDO")[2])-nAcEmpIRVC
 		If !_lJaApropri
			aAdd(_aRet,{"VI", "Apropriacao Var.Cambial IRF", 0, 0 ,nVlEmpIRVC, .F. })
		EndIf
		
		//Variacao Cambial Comissao
		nVlEmpCoVC := Round(((nAcEmpCom2 * nVlMoeda)-nAcEmpCom1),TamSX3("EH_SALDO")[2])-nAcEmpCoVC
		If !_lJaApropri
			aAdd(_aRet,{"VC", "Apropriacao Var.Cambial Comissao", 0, 0 ,nVlEmpCoVC, .F. })
		EndIf
		
		If _nValVC <> 0
			If _nValVC < 0
				_nValVC := _nValVC * -1
			EndIf
			aAdd(_aRet,{"XX", "VC TAXAS ULT. PAGTO", 0, 0 ,_nValVC, .T. })
		EndIf
		
	EndIf
EndIf

Return(_aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALFI29LG ³ AUTOR ³ Fabrício Santos(MRC)  ³ DATA ³ 28/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina Especifica para apresentar as Legendas       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Fonte ALUFIN28        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALFI29LG

Local _aRet := {}
aAdd(_aRet,	{"APL","I1","APR","Apropriacao do IRF"})
aAdd(_aRet,	{"APL","I2","APR","Apropriacao do IOF"})
aAdd(_aRet,	{"APL","I3","APR","Apropriacao do IRF s/ SWAP"})
aAdd(_aRet,	{"APL","I4","APR","Apropriacao de Taxas"})
aAdd(_aRet,	{"APL","JR","APR","Apropriacao dos Juros "})
aAdd(_aRet,	{"APL","V1","APR","Apropriacao Var.Cambial a Longo Prazo"})
aAdd(_aRet,	{"APL","V2","APR","Apropriacao Var.Cambial a Curto Prazo"})
aAdd(_aRet,	{"APL","V3","APR","Apropriacao Var.Cambial dos Juros"})

aAdd(_aRet,	{"APL","BP","NOR","Baixa Valor do Principal"})
aAdd(_aRet,	{"APL","JR","NOR","Valor dos Juros"})
aAdd(_aRet,	{"APL","RG","NOR","Baixa do Valor do Resgate"})
aAdd(_aRet,	{"APL","I1","NOR","Valor do IRF"})
aAdd(_aRet,	{"APL","I2","NOR","Valor do IOF"})
aAdd(_aRet,	{"APL","SW","NOR","Valor do SWAP"})
aAdd(_aRet,	{"APL","I3","NOR","Valor do IRF s/ SWAP"})
aAdd(_aRet,	{"APL","I4","NOR","Valor de despesas"})
aAdd(_aRet,	{"APL","VL","NOR","Valor do Credito"})

aAdd(_aRet,	{"EMP","I1","APR","Apropriacao do IRF"})
aAdd(_aRet,	{"EMP","I2","APR","Apropriacao do IOF"})
aAdd(_aRet,	{"EMP","I4","APR","Apropriacao de taxas"})
aAdd(_aRet,	{"EMP","JR","APR","Apropriacao dos Juros"})
aAdd(_aRet,	{"EMP","CO","APR","Apropriacao Comissao"})
aAdd(_aRet,	{"EMP","V0","APR","Apropriacao Var.Cambial Principal"})
aAdd(_aRet,	{"EMP","V1","APR","Apropriacao Var.Cambial a Longo Prazo"})
aAdd(_aRet,	{"EMP","V2","APR","Apropriacao Var.Cambial a Curto Prazo"})
aAdd(_aRet,	{"EMP","V3","APR","Apropriacao Var.Cambial dos Juros"})
aAdd(_aRet,	{"EMP","VC","APR","Apropriacao Var.Cambial Comissao"})
aAdd(_aRet,	{"EMP","VI","APR","Apropriacao Var.Cambial IRF"})

aAdd(_aRet,	{"EMP","JR","NOR","Valor  dos Juros"})
aAdd(_aRet,	{"EMP","V1","NOR","Variacao Cambial a Longo Prazo"})
aAdd(_aRet,	{"EMP","V2","NOR","Variacao Cambial a Curto Prazo"})
aAdd(_aRet,	{"EMP","V3","NOR","Variacao Cambial dos Juros"})
aAdd(_aRet,	{"EMP","BL","NOR","Baixa do Longo Prazo"})
aAdd(_aRet,	{"EMP","BC","NOR","Baixa do Curto Prazo"})
aAdd(_aRet,	{"EMP","BJ","NOR","Baixa do Juro"})
aAdd(_aRet,	{"EMP","CO","NOR","Baixa da Comissao"})
aAdd(_aRet,	{"EMP","I1","NOR","Pagto do Valor do IRF"})
aAdd(_aRet,	{"EMP","I4","NOR","Pagto das Despesas"})
aAdd(_aRet,	{"EMP","I5","NOR","Pagto do GAP"})
aAdd(_aRet,	{"EMP","VL","NOR","Valor do Debito"})

Return _aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ TxCDI    ³ AUTOR ³ Fabrício Santos(MRC)  ³ DATA ³ 28/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina Especifica para calcular a Taxa do CDI      		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Fonte ALUFIN29        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TxCDI(_dPar1,_dPar2)

Local _nRet := 0
Local _nFatorPri := 0 //Fator primeiro dia
Local _nFatorAcum := 0 //Fator acumulado
Local nDias := dDataBase-SEH->EH_DATA

PC2->(dbSetOrder(1))
If SEH->EH_A_TXESC == "1" .AND. PC2->(dbSeek(SEH->(EH_FILIAL+EH_NUMERO+EH_REVISAO)))
	While !PC2->(EOF()) .AND. PC2->(PC2_FILIAL+PC2_A_NUM) == SEH->(EH_FILIAL+EH_NUMERO+EH_REVISAO)
		If PC2->(PC2_FILIAL+PC2_A_NUM) == SEH->(EH_FILIAL+EH_NUMERO+EH_REVISAO) .AND. PC2->PC2_A_DIAS >= nDias
			RecLock("SEH",.F.)
			SEH->EH_TAXA := PC2->PC2_A_TAXA
			SEH->(MsUnLock())
			Exit
		EndIf
		PC2->(dbSkip())
	End
EndIf

While ( _dPar1 <= _dPar2 )
	SM2->(dbSetOrder(1))
	If SM2->(dbSeek(_dPar1))
		_nFator1 := (((1+(SM2->M2_A_CDI/100))^(1/252) -1) * SEH->EH_TAXA/100) +1
		If _nFatorAcum <> 0
			_nFatorAcum := _nFatorAcum*_nFator1
		Else
			_nFatorPri := _nFator1
			_nFatorAcum := _nFator1
		EndIf
	Endif
	_dPar1 := ALF29DTV(_dPar1+1)
EndDo

_nTaxa := SEH->EH_TAXA
_nFator := _nFatorAcum-1
_nRet := _nFator

Return(_nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALF29DTV ³ AUTOR ³ Fabrício Santos(MRC)  ³ DATA ³ 28/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina Especifica para calcular a data valida       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Fonte ALUFIN28        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ALF29DTV(_dPar1)

Local _aArea := GetArea()
Local _dRet  := _dPar1
Local _nDoW  := DOW(_dRet)

If _nDoW = 0 //Domingo
	_dRet := _dRet + 1
ElseIf _nDoW = 7 //Sabado
	_dRet := _dRet + 2
EndIf

//Valida Se eh feriado
dbSelectArea("SP3")
dbSetOrder(1)
While .T.
	If dbSeek( xFilial("SP3") + DtoS(_dRet) )
		_dRet := _dRet + 1
	Else
		Exit
	EndIf
End

RestArea(_aArea)

Return(_dRet)