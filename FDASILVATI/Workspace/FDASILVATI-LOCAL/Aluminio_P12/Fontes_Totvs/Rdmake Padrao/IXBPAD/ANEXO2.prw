#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma    ³ ANEXO2   º Autor ³ Joao Carlos A.Neto ºFecha ³  04/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescripcion ³ Formulas de Calculo de las colunas de los Libros Fiscales  º±±
±±º            ³ Anuales ANEXO 2 que seran impresos en la Vision de Gestion º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso         ³ Especifico - CIASA                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ANEXO2(_c)

/*
AADD(PARAMIXB,oMeter)		//1
AADD(PARAMIXB,oText)		//2
AADD(PARAMIXB,oDlg)			//3
AADD(PARAMIXB,lEnd)			//4
AADD(PARAMIXB,dDataIni)		//5
AADD(PARAMIXB,dDataFim)		//6
AADD(PARAMIXB,cMoeda)		//7
AADD(PARAMIXB,aSetOfBook)	//8
AADD(PARAMIXB,cAlias)		//9
AADD(PARAMIXB,cIdent)		//10
AADD(PARAMIXB,lImpAntLP)	//11
AADD(PARAMIXB,dDataLP)		//12
AADD(PARAMIXB,lVlrZerado)	//13
AADD(PARAMIXB,cEntFil1)		//14
AADD(PARAMIXB,cEntFil2)		//15
AADD(PARAMIXB,aGeren)		//16
AADD(PARAMIXB,lImpSint)		//17
AADD(PARAMIXB,lRecDesp0)	//18
AADD(PARAMIXB,cRecDesp)		//19
AADD(PARAMIXB,dDtZeraRD)	//20
AADD(PARAMIXB,lMovPeriodo)	//21
AADD(PARAMIXB,cSaldos)		//22
AADD(PARAMIXB,lPlGerSint)	//23
AADD(PARAMIXB,lConsSaldo)	//24
AADD(PARAMIXB,cCTAlias)		//25
AADD(PARAMIXB,lUsaNmVis)	//26	
AADD(PARAMIXB,cNomeVis)		//27
*/
//Para usar na função chamada pela sintaxe SALDO=
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da Funcao SALDTOTCT7() e SALDTOTCT4          ³
//³ [1] Saldo Atual (com sinal)                          ³
//³ [2] Debito na Data                                   ³
//³ [3] Credito na Data                                  ³
//³ [4] Saldo Atual Devedor                              ³
//³ [5] Saldo Atual Credor                               ³
//³ [6] Saldo Anterior (com sinal)                       ³
//³ [7] Saldo Anterior Devedor                           ³
//³ [8] Saldo Anterior Credor                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//JLJR: El debito es negativo cuando es con signo...

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variable de Cargada por el sistema                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParametros := ACLONE(PARAMIXB)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracion de las variables                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nSaldo := 0
_cContaIni	:= CTS->CTS_CT1INI
_cContaFim	:= CTS->CTS_CT1FIM
_cCusIni	:= CTS->CTS_CTTINI
_cCusFim	:= CTS->CTS_CTTFIM
_cItemIni	:= CTS->CTS_CTDINI
_cItemFim	:= CTS->CTS_CTDFIM
_dData		:= aParametros[6]
_cMoeda		:= aParametros[7]
_cTpSald	:= CTS->CTS_TPSALD
_lImpAntLP	:= aParametros[11]
_dDataLP	:= aParametros[12]
_cFilEsp	:= aParametros[14]
_lRecDesp0	:= aParametros[18]
_cRecDesp	:= aParametros[19]
_dDtZeraRD	:= aParametros[20]
_cArqCt7	:= aParametros[25]
_lConsSaldo	:= aParametros[24]

If _c == "A"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna A - Saldo do mês anterior da conta 113001 - Crédito Fiscal                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_dDataMesAnt := aParametros[5]-1	// Ultimo dia do Mes anterior 
	_aSaldo := SaldTotCT7(_cContaIni,_cContaFim,_dDataMesAnt,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)
	_nSaldo := _aSaldo[1]

Elseif _c == "B"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna B - (Taxa do último dia da *UFV do mês)/ Taxa do último dia da *UFV do mês anterior) * Coluna A    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Ultimo dia do mes Anterior
	_dDataMesAnt := aParametros[5]-1	// Ultimo dia do Mes anterior 
	_nTxMesAnt := Posicione("SM2",1,Dtos(_dDataMesAnt),"M2_MOEDA3")		 

	//Ultimo dia do mes Atual
	_dData		:= aParametros[6]		// Ultimo dia do Mes
	_nTxMesAtu := Posicione("SM2",1,Dtos(_dData),"M2_MOEDA3")		 
	
	_aSaldo := SaldTotCT7(_cContaIni,_cContaFim,_dDataMesAnt,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)
	_nSaldo := ((_nTxMesAtu / _nTxMesAnt) - 1) * _aSaldo[1]

Elseif _c $ "C,H,J"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna C - C=E-A-B+D															    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna H - H=C-F+G	    														    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna J - J=H-I		    													    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna E - Saldo do mês atual da conta 113001 - Crédito Fiscal 					    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aSaldo := SaldTotCT7(_cContaIni,_cContaFim,_dData,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)
	_nSaldoE := _aSaldo[1]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna A - Saldo do mês anterior da conta 113001 - Crédito Fiscal                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_dDataMesAnt := aParametros[5]-1	// Ultimo dia do Mes anterior 
	_aSaldo := SaldTotCT7(_cContaIni,_cContaFim,_dDataMesAnt,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)
	_nSaldoA := _aSaldo[1]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna B - (Taxa do último dia da *UFV do mês)/ Taxa do último dia da *UFV do mês anterior) * Coluna A    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Ultimo dia do mes Anterior
	_dDataMesAnt := aParametros[5]-1	// Ultimo dia do Mes anterior 
	_nTxMesAnt := Posicione("SM2",1,Dtos(_dDataMesAnt),"M2_MOEDA3")

	//Ultimo dia do mes Atual
	_dData		:= aParametros[6]		// Ultimo dia do Mes
	_nTxMesAtu := Posicione("SM2",1,Dtos(_dData),"M2_MOEDA3")
	
	_aSaldo := SaldTotCT7(_cContaIni,_cContaFim,_dDataMesAnt,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)
	_nSaldoB := ((_nTxMesAtu / _nTxMesAnt) - 1) * _aSaldo[1]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna D - Esta coluna é o resultado de um lançamento manual feito na conta 113001, a sugestão é que utilizem um    ³
	//³ Item contábil ou uma classe de valor para identificar esta coluna na visão gerencial.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aSaldo := SaldTotCT4(_cItemIni,_cItemFim,_cCusIni,_cCusFim,_cContaIni,_cContaFim,_dData,_cMoeda,_cTpSald,,,,,_lImpAntLP,_dDataLP,,_lConsSaldo)
	_nSaldoD := _aSaldo[1]

	_nSaldo := 	_nSaldoE - _nSaldoA - _nSaldoB - _nSaldoD

Elseif _c == "D"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna D - Esta coluna é o resultado de um lançamento manual feito na conta 113001, a sugestão é que utilizem um    ³
	//³ Item contábil ou uma classe de valor para identificar esta coluna na visão gerencial.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aSaldo := SaldTotCT4(_cItemIni,_cItemFim,_cCusIni,_cCusFim,_cContaIni,_cContaFim,_dData,_cMoeda,_cTpSald,,,,,_lImpAntLP,_dDataLP,,_lConsSaldo)
	_nSaldo := _aSaldo[1]
	
Elseif _c == "E"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coluna E - Saldo do mês atual da conta 113001 - Crédito Fiscal 					    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_aSaldo := SaldTotCT7(_cContaIni,_cContaFim,_dData,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)
	_nSaldo := _aSaldo[1]
	
Endif

Return _nSaldo


/*
Function SaldTotCT7(cContaIni,cContaFim,dData,cMoeda,cTpSald,lImpAntLP,dDataLP,cFilEsp,lRecDesp0,cRecDesp,dDtZeraRD,cArqCt7,lConsSaldo)

Function SaldTotCT3(cCusIni,cCusFim,cContaIni,cContaFim,dData,cMoeda,cTpSald,cFilEsp,lRecDesp0,cRecDesp,dDtZeraRD,;
lImpAntLP,dDataLP,cArqCt3,lConsSaldo)

Function SaldTotCT4(cItemIni,cItemFim,cCusIni,cCusFim,cContaIni,cContaFim,;
dData,cMoeda,cTpSald,cFilEsp,lRecDesp0,cRecDesp,dDtZeraRD,lImpAntLP,dDataLP,cArqCt4,lConsSaldo)

Function SaldTotCTI(cClasseIni,cClasseFim,cItemIni,cItemFim,cCusIni,cCusFim,;
cContaIni,cContaFim,dData,cMoeda,cTpSald,cFilEsp,lRecDesp0,cRecDesp,dDtZeraRD,lImpAntLP,dDataLP,cArqCti,lConsSaldo)
*/
