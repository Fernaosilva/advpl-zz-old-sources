#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma    ³CashFlow  º Autor ³ Joao Carlos A.Neto ºFecha ³  04/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescripcion ³ Formulas de Calculo de las colunas del Estado de Flujo de  º±±
±±º            ³ Caja que seran impresos en la Vision de Gestion 			º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso         ³ Especifico - CIASA                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function CashFlow(_c)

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
	//³ Resultado das Contas analiticas 										                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Saldo do exercicio anterior	
	_aSaldoAnt := SaldTotCT7(_cContaIni,_cContaFim,_dDataLP,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)

	// Saldo do exercicio atual	
	_aSaldoAtu := SaldTotCT7(_cContaIni,_cContaFim,_dData,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)

	// Resultado da conta 
	_nSaldo := _aSaldoAnt[1] - _aSaldoAtu[1]
Elseif _c == "B" 
	// Saldo do exercicio anterior	
	_aSaldoAnt := SaldTotCT7(_cContaIni,_cContaFim,_dDataLP,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)

	// Resultado da conta 
	_nSaldo := _aSaldoAnt[1]

Elseif _c == "C" 
	// Saldo do exercicio atual	
	_aSaldoAtu := SaldTotCT7(_cContaIni,_cContaFim,_dData,_cMoeda,_cTpSald,_lImpAntLP,_dDataLP,,,,,,_lConsSaldo)

	// Resultado da conta 
	_nSaldo := _aSaldoAtu[1]

Endif	

Return(_nSaldo)


/*
Function SaldTotCT7(cContaIni,cContaFim,dData,cMoeda,cTpSald,lImpAntLP,dDataLP,cFilEsp,lRecDesp0,cRecDesp,dDtZeraRD,cArqCt7,lConsSaldo)

Function SaldTotCT3(cCusIni,cCusFim,cContaIni,cContaFim,dData,cMoeda,cTpSald,cFilEsp,lRecDesp0,cRecDesp,dDtZeraRD,;
lImpAntLP,dDataLP,cArqCt3,lConsSaldo)

Function SaldTotCT4(cItemIni,cItemFim,cCusIni,cCusFim,cContaIni,cContaFim,;
dData,cMoeda,cTpSald,cFilEsp,lRecDesp0,cRecDesp,dDtZeraRD,lImpAntLP,dDataLP,cArqCt4,lConsSaldo)

Function SaldTotCTI(cClasseIni,cClasseFim,cItemIni,cItemFim,cCusIni,cCusFim,;
cContaIni,cContaFim,dData,cMoeda,cTpSald,cFilEsp,lRecDesp0,cRecDesp,dDtZeraRD,lImpAntLP,dDataLP,cArqCti,lConsSaldo)
*/
