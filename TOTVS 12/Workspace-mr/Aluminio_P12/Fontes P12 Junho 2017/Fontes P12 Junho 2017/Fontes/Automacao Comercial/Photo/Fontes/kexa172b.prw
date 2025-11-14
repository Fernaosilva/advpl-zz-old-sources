#include "rwmake.ch"
#include "kexa172.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ K172Baix บ Autor ณ                    บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza o total da divisao do sinal entre as formas de    บฑฑ
ฑฑบ          ณ pagamento.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Alterado ณPriscila Prado   - 29/11/04                                 ณฑฑ
ฑฑณ          ณAlteracao para o recebimento em outras moedas.              ณฑฑ
ฑฑณ          ณContempla Nicaragua.                                        ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function K172Baix( cCodCli,  nOpcx,  dData,  _nVlrPago,;
						cTel )

Local _cNumBaixa := ""

Private cTipoi := _cTipoi := ""
If cPaisLoc != "BRA"
   Private cCalcImpV    := "N"  //Usado na funcao Lj220ImpLoc(LOJA220A)
   Private cSimbCheq    := AllTrim(MVCHEQUE)  //Usado na funcao CalcCond(LOJA220B)
   Private dDataCN	    := dDataBase  //Data utilizada como referencia durante utilizacao da Condicao Negociada
   Private aDadosJur    := {0,0,0,0,0,0,0,0,0}	   	
   Private nVlrFSD      := 0
EndIf

_nVlrPagoClone:=_nVlrPago

DbSelectArea("SB1")
DbSetOrder(1)
If !MsSeek(xFilial("SB1")+GetNewPar("MV_KBXPRO","BAIXA TITULOS"))
	MsgInfo(OemToansi(STR0044),OemToAnsi(STR0000))	//"Nao existe o produto informado no parametro MV_KBXPRO"
	Return(.F.)
Endif   

DbSelectArea("SF4")
DbSetOrder(1)
If !MsSeek(xFilial("SF4")+GetNewPar("MV_KBXTES","998"))
	MsgInfo(OemToansi(STR0045),OemToAnsi(STR0000))	//"Nao existe o TES informado no parametro MV_KBXTES"
	Return(.F.)	
Endif   

//Verifica se o valor pago e menor ou igual a zero
If _nVlrPago <= 0
	MsgInfo(OemToAnsi(STR0003),OemToAnsi(STR0000))
	Return(.F.)
Endif     

// Verifica se existe o paramentro MV_KBAIXA
_cNumBaixa := GetNewPar("MV_KBAIXA","")

If Empty(_cNumBaixa)
   MsgInfo(OemToAnsi(STR0046),OemToAnsi(STR0000))	//"Para efetuar a baixa, deve-se criar o paramentro MV_KBAIXA"
   Return(.F.)
Else  
   // Verifica se ja existe o orcamento com este numero
   DbSelectArea("SL1")
   DbSetOrder(1)
   While .T.    
      If DbSeek(xFilial("SL1")+_cNumBaixa)
         _cProxNum  := Soma1(_cNumBaixa) 
         _cNumBaixa := _cProxNum
         _cProxNum  := Soma1(_cProxNum)
         PutMv("MV_KBAIXA",_cProxNum)
      Else
         // Grava Parametro com proximo numero de orcamento
         _cProxNum  := Soma1(_cNumBaixa)
         PutMv("MV_KBAIXA",_cProxNum)
         Exit   
      Endif
   End      
Endif         

nSinal  := _nVlrPago

//Chama rotina para receber o valor em varias formas de pagto
aFormas := KEXA020B(@nSinal,100,530,@cTel)

If Len(aFormas)#0
	ProcBaixa(cCodCli,dData,_nVlrPago,aFormas,_cNumBaixa)
	// Integracao com o PE que faz a baixa do CDL
	If ExistBlock("SE5FI460")
		ExecBlock('SE5FI460',.f.,.F.)
	Endif
Else
	Return(.F.)
Endif

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ProcBaixaบ Autor ณ                    บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processamento da baixa									  บฑฑ
ฑฑบ          ณ 			                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ProcBaixa(cCodCli,dData,_nVlrPago,aFormas,_cNumBaixa)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gera Titulos novos, e baixa pelo SL1,2,4     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Financeiro(aFormas,_cNumBaixa,.F.,cCodCli)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualizacao do SE1 - Efetiva a Baixa do titulo original   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SE1")
DbGoTo(_nRecTit)
If Reclock("SE1",.F.)
	Field->E1_BAIXA   := dDataBase
	Field->E1_LOTE    := BuscaLote()
	Field->E1_FATURA  := _cNumBaixa
	Do Case
		Case _nVlrPago == _nSaldo - _nVlrDesc + _nJuros + _nMulta
			Field->E1_SALDO   := 0
		Case _nVlrPago < _nSaldo - _nVlrDesc + _nJuros + _nMulta
			Field->E1_SALDO   := (_nSaldo - _nVlrDesc + _nJuros + _nMulta) - _nVlrPago
	EndCase
	Field->E1_JUROS   := Field->E1_JUROS+_nJuros
	Field->E1_MULTA   := Field->E1_MULTA+_nMulta
	Field->E1_DESCONT := Field->E1_DESCONT+_nVlrDesc
	Field->E1_STATUS  := Iif(SE1->E1_SALDO>0.01,"A","B")
	Field->E1_MOVIMEN := dDataBase
	Field->E1_BAIXA   := dDataBase
	Field->E1_VALLIQ  := Field->E1_VALLIQ+_nVlrPago
	Field->E1_HIST    := "Baixa, Pre " + xNumCaixa() + " Parc " + Substr(_cParcGer,2,Len(_cParcGer))
	SE1->(MsUnlock())
	SE1->(DbCommit())
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGera SE5, como Baixa por liquidacao do titulo originalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SE5")
DbSetOrder(7)  // Filial + Prefixo + Numero + Parcela + Tipo
_lAchouSE5 := .F.

If !MsSeek(xFilial("SE5") + _cPrefixo + _cTitulo + _cParcela + _cTipo)
   While !SE5->(Eof()) .And. 	SE5->E5_FILIAL == xFilial("SE5") .And. ;
                               	SE5->E5_PREFIXO == _cPrefixo .And. ;
   										SE5->E5_NUMERO == _cTitulo .And. ;
   										SE5->E5_PARCELA == _cParcela .And. ;
   										SE5->E5_TIPO == _cTipo
   	If SE5->E5_MOTBX == "LIQ"
   		_lAchouSE5 := .T.
   		Exit
   	Endif
   	SE5->(DbSkip())
   End
Endif

If !_lAchouSE5   										
	If RecLock("SE5",.T.)
		SE5->E5_FILIAL  := xFilial("SE5")
		SE5->E5_DATA    := dDataBase
		SE5->E5_TIPO    := _cTipo
		SE5->E5_NATUREZ := _cNaturez
		SE5->E5_BANCO   := "999"  // xNumCaixa(), nao pode ser pois sai no batimento.
		SE5->E5_MOEDA   := _cTipo
		SE5->E5_AGENCIA := "."
		SE5->E5_VALOR   := _nVlrPago
		SE5->E5_CONTA   := "."
		SE5->E5_RECPAG  := "R"
		SE5->E5_HISTOR  := "Liq, Pre " + xNumCaixa() + " parc " + Substr(_cParcGer,2,Len(_cParcGer))
		SE5->E5_TIPODOC := "BA"
		SE5->E5_PREFIXO := _cPrefixo
		SE5->E5_NUMERO  := _cTitulo
		SE5->E5_PARCELA := _cParcela
		SE5->E5_CLIFOR  := Substr(_cCliente,1,6)
		SE5->E5_LOJA    := Substr(_cCliente,8,2)
		SE5->E5_BENEF   := _cNome
		SE5->E5_DTDIGIT := dDataBase
		SE5->E5_MOTBX   := "LIQ"
		SE5->E5_SEQ     := SeqE5("BA")
		SE5->E5_FATURA	:= _cNumBaixa
		SE5->E5_DTDISPO := dDataBase
	Endif
Else
	If RecLock("SE5",.F.)
		SE5->E5_DATA    := dDataBase
		SE5->E5_HISTOR  := AllTrim(SE5->E5_HISTOR) + _cParcGer
		SE5->E5_DTDIGIT := dDataBase
		SE5->E5_DTDISPO := dDataBase
	Endif
Endif

SE5->(MsUnlock())
SE5->(DbCommit())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza saldo do cliente ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//K172SldCli(cCodCli,cLoja,(-1)*_nVlrPago)
K172SldCli(cCodCli,cLoja,(-1)*(_nVlrPago+_nVlrDesc-_nJuros-_nMulta))

MsgInfo(OemToAnsi(STR0004),OemToAnsi(STR0000))

DbSelectArea("SE1")
DbGoTo(_nRecTit)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFinanceiroบ Autor ณ                    บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava os Documentos                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ                         ATUALIZACOES SOFRIDAS              			  บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ  Analistaณ Data   ณ BOPS ณ          Motivo da Alteracao    			  บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบDanilo Calณ31.07.06ณ104150ณGrava o EF_PREFIXO de acordo com o E1_PREFIXบฑฑ
ฑฑบ          ณ        ณ      ณdo titulo original. A gravacao eh de acor-  บฑฑ
ฑฑบ          ณ        |      |do com o SubStr do campo E1_HIST.           บฑฑ
ฑฑบDanilo Calณ01.08.07|104158|Grava as parcelas na sequencia correta, con-บฑฑ
ฑฑบ          ณ        |      |forme for realizando a Baixa Tit. Caixa.    บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Financeiro(aFormas,_cNumBaixa,lF12,cCodCli)

Local _cParcTmp  := _cParcela									// Parcela
Local nValorTx   := 0							            	// Valor da Taxa
Local nDecs		 := 0											// Decimal
Local nRndMoed1  := MsDecimais(1)								// Decimais
Local nTaxaMoeda := 1											// Taxa da moeda
Local lCxEstrang := .F.											// Taxa extrangeiro
Local nMoedaBco  := 0											// Moeda do Banco
Local nRndBco	 := 0											// Banco
Local _cProduto  := GetNewPar("MV_KBXPRO","BAIXA TITULOS")		// Conteudo do parametro MV_KBXPRO
Local _cDescri   := STR0001		//"BAIXA DE TITULOS"			// Descricao Baixa de Titulos
Local _cUm       := "UM"										// Unidade de medida
Local _cTes      := GetNewPar("MV_KBXTES","998")				// Parametro MV_KBXTES
Local _cCf       := "998"										// Conteudo do parametro MV_KBXTES
Local _nDinheiro := 0											// Dinheiro
Local _nCheques  := 0											// Cheque
Local _nCartao   := 0											// Cartao
Local _nConvenio := 0											// Convenio
Local _nVales    := 0											// Vales
Local _nFinanc   := 0											// Financiamento
Local _nOutros   := 0											// Outros
Local cNovoPref	 := ""											// Prefixo do Cheque
Local _nI , nI 

DbSelectArea("SB1")
If MsSeek(xFilial("SB1")+_cProduto)
   _cDescri := SB1->B1_DESC
   _cUm     := SB1->B1_UM
Endif   

DbSelectArea("SF4")
If MsSeek(xFilial("SF4")+_cTes)
   _cCf     := SF4->F4_CF
Endif   

_nVlrPago := _nVlrPagoClone
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica, e valoriza variaveis para gravar no SL1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For _nI := 1 To Len(aFormas)
    Do Case
       Case aFormas[_nI,3] == "R$"
            _nDinheiro += aFormas[_nI,2]
       Case aFormas[_nI,3] == "CH"
            _nCheques += aFormas[_nI,2]
       Case aFormas[_nI,3] $ "CC/CD"
            _nCartao += aFormas[_nI,2]
       Case aFormas[_nI,3] == "VA"
            _nVales += aFormas[_nI,2]
       Case aFormas[_nI,3] == "CO"
            _nConvenio += aFormas[_nI,2]
       Case aFormas[_nI,3] == "FI"
            _nFinanc += aFormas[_nI,2]
       Otherwise
            _nOutros += aFormas[_nI,2]
    End Case        
Next _nI            

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava SL1 E SL2 para aparecer no fechamento do caixaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SL1")
If RecLock("SL1",.T.)
   Replace 	L1_FILIAL   with xFilial("SL1") 	, L1_NUM      	with _cNumBaixa ,;
   			L1_VEND     with xNumCaixa()    	, L1_CLIENTE  	with cCodCli ,;
   			L1_LOJA     with SA1->A1_LOJA  	, L1_EMISSAO  	with dDataBase ,;
   			L1_TIPO     with SA1->A1_TIPO   	, L1_VLRTOT   	with _nVlrPago ,;
   			L1_VLRLIQ   with _nVlrPago      	, L1_DTLIM    	with dDataBase ,;
   			L1_DOC      with "BAIXA"        	, L1_SERIE    	with "TIT" ,;  
   			L1_EMISNF   with dDataBase 		, L1_VALBRUT  	with _nVlrPago ,;
   			L1_VALMERC  with _nVlrPago 		, L1_TIPO     	with "V" ,;
   			L1_OPERADO  with xNumCaixa() 		, L1_DINHEIRO 	with _nDinheiro ,;
   			L1_CHEQUES  with _nCheques     	, L1_CARTAO   	with _nCartao ,;
   			L1_CONVENI  with _nConvenio		, L1_VALES	  	with _nVales ,;
   			L1_FINANC	with _nFinanc			, L1_OUTROS		with _nOutros ,;
   			L1_ENTRADA	with _nVlrPago			, L1_PARCELA	with Len(aFormas) ,;
   			L1_HORA		with Time()				, L1_VENDTEF	with "N" ,;
   			L1_OPERACA	with "O"                , L1_MOEDA      with nMoedaCor 

   SL1->(MsUnlock())
   SL1->(DbCommit())
Endif

DbSelectArea("SL2")
If RecLock("SL2",.T.)
   Replace 	L2_FILIAL	with xFilial("SL2")	, L2_NUM			with _cNumBaixa ,;
   			L2_PRODUTO	with _cProduto			, L2_ITEM		with "01" ,;
   			L2_DESCRI   with _cDescri  		, L2_QUANT		with 1 ,;
   			L2_VRUNIT   with _nVlrPago			, L2_VLRITEM	with _nVlrPago ,;
   			L2_UM			with _cUm				, L2_TES			with _cTes ,;
   			L2_CF			with _cCf				, L2_VENDIDO	with "S" ,;
            L2_DOC      with "BAIXA"			, L2_SERIE   	with "TIT" ,;
				L2_TABELA	with "1"					, L2_EMISSAO	with dDataBase ,;
        		L2_VEND   	with xNumCaixa()   
   SL2->(MsUnlock())
   SL2->(DbCommit())
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGera SE1 e SL4 para os novos titulosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI :=1 to Len(aFormas)
	
	DbSelectArea( "SX5" )
	MsSeek( cFilial+"24"+aFormas[nI,3])
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se a parcela jแ existeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("SE1")
	DbSetOrder(1)
	If MsSeek( xFilial("SE1") + _cPrefixo + _cTitulo)
		While !EOF() .AND. ( xFilial("SE1") + _cPrefixo + _cTitulo == SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM)
			If Empty(cNovoPref)
				_cParcTmp := Soma1(SE1->E1_PARCELA)			
			EndIf
			If !Empty(SE1->E1_HIST)
				cNovoPref := AllTrim(SubStr(SE1->E1_HIST,21,1))			
				If cNovoPref >= _cParcTmp
					_cParcTmp := Soma1(cNovoPref)
				EndIf
			EndIf
			DbSkip()
			Loop
		End	
	Else
		_cParcTmp := Soma1(_cParcTmp)
	EndIf
	
	_cParcGer += "-" + _cParcTmp
	
	DbSelectArea("SE1")
	If Reclock("SE1",.T.)
		SE1->E1_FILIAL   := xFilial("SE1")
		SE1->E1_PREFIXO  := xNumCaixa()
		SE1->E1_NUM      := _cTitulo
		SE1->E1_PARCELA  := _cParcTmp
		SE1->E1_VLRREAL  := aFormas[nI,2]
		SE1->E1_MOEDA    := 1
		SE1->E1_HIST     := "REC POR: " + _cPrefixo + "-" + _cTitulo + "-" + _cParcela + "-" + _cTipo
		nValorTx:=0
		If Alltrim(aFormas[nI,3]) $ "CC/CD/CO/VA"           // Grava em Aberto - Calcula a Taxa Financeira
			DbSelectArea("SAE")
			DbSetOrder(1)
			MsSeek(xFilial("SAE")+aFormas[nI,4])
			nValorTx := iif(SAE->AE_TAXA > 0,aFormas[nI,2]*SAE->AE_TAXA/100,0)
			SE1->E1_NOMCLI  := SAE->AE_DESC
			SE1->E1_CLIENTE := SAE->AE_COD
			SE1->E1_LOJA    := SA1->A1_LOJA
			SE1->E1_VALOR   := aFormas[nI,2]-nValorTx
			SE1->E1_SALDO   := aFormas[nI,2]-nValorTx
			SE1->E1_STATUS  := "A"
		ElseIf Alltrim(aFormas[nI,3]) == SuperGetMv("MV_SIMB1")      // Grava Baixado
			SE1->E1_NOMCLI  := SA1->A1_NREDUZ
			SE1->E1_CLIENTE := SA1->A1_COD
			SE1->E1_LOJA    := SA1->A1_LOJA
			SE1->E1_VALOR   := aFormas[nI,2]
			SE1->E1_SALDO   := 0
			SE1->E1_BAIXA   := dDataBase
			SE1->E1_STATUS  := "B"
			SE1->E1_VALLIQ  := aFormas[nI,2]
		Else                                                      // Grava em Aberto
			SE1->E1_NOMCLI  := SA1->A1_NREDUZ
			SE1->E1_CLIENTE := SA1->A1_COD
			SE1->E1_LOJA    := SA1->A1_LOJA
			SE1->E1_VALOR   := aFormas[nI,2]
			SE1->E1_SALDO   := aFormas[nI,2]
			SE1->E1_STATUS  := "A"
		Endif
		SE1->E1_STATUS   := IIf(SE1->E1_SALDO>0.01,"A","B")
		SE1->E1_PORTADO  := xNumCaixa()
		If !lCxEstrang
			SE1->E1_AGEDEP  := "."
		Else
			SE1->E1_AGEDEP  := SuperGetMv("MV_SIMB"+AllTrim(Str(aFormas[nI][11])))
		EndIf
		SE1->E1_VLCRUZ  := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
		SE1->E1_CONTA   := "."
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe for Baixa Tit Caixa (KEXA172),   ณ
		//ณpossibilita digitar a data de venctoณ
		//ณdo cheque.                          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If FunName() == "KEXA172"		                        		
			If cPaisLoc == "BRA"
				SE1->E1_VENCTO  := aFormas[nI,11]
				SE1->E1_VENCREA := DataValida(aFormas[nI,11],.T.)
			Else
				SE1->E1_VENCTO  := aFormas[nI,19]
				SE1->E1_VENCREA := DataValida(aFormas[nI,19],.T.)			
			EndIf			
		Else			
			SE1->E1_VENCTO  := aFormas[nI,1]
			SE1->E1_VENCREA := DataValida(aFormas[nI,1],.T.)
		EndIf

		SE1->E1_EMISSAO := dDataBase
		SE1->E1_EMIS1   := dDataBase
		SE1->E1_TIPO    := aFormas[nI,3]
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe for Baixa Tit Caixa (KEXA172),   ณ
		//ณpossibilita digitar a data de venctoณ
		//ณdo cheque.                          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If FunName() == "KEXA172"		                        
			If cPaisLoc == "BRA"
				SE1->E1_VENCORI := DataValida(aFormas[nI,11],.T.)
			Else
				SE1->E1_VENCORI := DataValida(aFormas[nI,19],.T.)			
			EndIf
	    Else
			SE1->E1_VENCORI := DataValida(aFormas[nI,1],.T.)
		EndIf	    

		SE1->E1_ORIGEM  := "KEXA172"
		SE1->E1_NATUREZ := IIF(aFormas[nI,3]=="NCC",_cNaturez,SX5->X5_DESCRI)
		SE1->E1_SITUACA := "0"
		SE1->E1_FATURA  := _cNumBaixa
		SE1->E1_MSFIL   := SM0->M0_CODFIL		
		SE1->(DbUnLock())
		SE1->(DbCommit())
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza saldo do cliente ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If AllTrim(aFormas[nI,3]) <> SuperGetMv("MV_SIMB1")
		K172SldCli(SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_VALOR)
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava SL4 para aparecer no fechamento do caixaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("SL4")
	If RecLock("SL4",.T.)
		Replace 	L4_FILIAL	with xFilial("SL4")	, L4_NUM			with _cNumBaixa ,;
		L4_DATA		with dDataBase			, L4_VALOR		with aFormas[nI,2] ,;
		L4_FORMA		with aFormas[nI,3]	, L4_ADMINIS 	with aFormas[nI,4] ,;
		L4_NUMCART	with aFormas[nI,5]	, L4_AGENCIA	with aFormas[nI,6] ,;
		L4_CONTA		with aFormas[nI,7] 	, L4_RG			with aFormas[nI,8] ,;
		L4_TELEFON	with aFormas[nI,9]
		If cPaisLoc != "BRA"
		   Replace L4_MOEDA with aFormas[nI,11]  // Moeda na qual estแ ocorrendo a baixa.
		EndIf
		SL4->(MsUnlock())
		SL4->(DbCommit())
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe for cheque, gera SEFณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aFormas[nI,3] == "CH"
		DbSelectArea("SEF")
		If Reclock("SEF",.T.)
			SEF->EF_FILIAL  := xFilial("SEF")
			SEF->EF_PREFIXO := SubStr(SE1->E1_HIST,10,3)
			SEF->EF_TITULO  := SE1->E1_NUM
			SEF->EF_PARCELA := IIf(SuperGetMv("MV_1DUP")=="1",Str(nI,1),Chr(ni+64))
			SEF->EF_TIPO    := "CH"
			SEF->EF_NUM     := aFormas[nI,5]
			SEF->EF_BANCO   := aFormas[nI,4]
			SEF->EF_AGENCIA := aFormas[nI,6]
			SEF->EF_VALOR   := aFormas[nI,2]
			SEF->EF_DATA    := aFormas[nI,1]
			SEF->EF_CONTA   := aFormas[nI,7]
			SEF->EF_CART    := "R"
			SEF->EF_RG      := aFormas[nI,8]
			SEF->EF_TEL     := aFormas[nI,9]

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe for Baixa Tit Caixa (KEXA172),   ณ
		//ณpossibilita digitar a data de venctoณ
		//ณdo cheque.                          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

			If FunName () == "KEXA172" 
				If cPaisLoc == "BRA"
					SEF->EF_VENCTO  := DataValida(aFormas[nI,11],.T.)
				Else
					SEF->EF_VENCTO  := DataValida(aFormas[nI,19],.T.)				
				EndIf
			Else
				SEF->EF_VENCTO  := DataValida(aFormas[nI,1],.T.)
			EndIf	

			SEF->EF_TERCEIR := aFormas[nI,10]
			SEF->(DbUnlock())
			SEF->(DbCommit())
		Endif
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe for dinheiro, gera SE5ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Alltrim(aFormas[nI,3]) == SuperGetMv("MV_SIMB1")
		If RecLock("SE5",.T.)
			SE5->E5_FILIAL  := xFilial("SE5")
			SE5->E5_MSFIL   := SM0->M0_CODFIL
			SE5->E5_DATA    := dDataBase
			SE5->E5_TIPO    := aFormas[nI,3]
			SE5->E5_NATUREZ := SX5->X5_DESCRI
			SE5->E5_BANCO   := xNumCaixa()
			SE5->E5_MOEDA   := _cTipo
			SE5->E5_AGENCIA := "."
			SE5->E5_VALOR   := aFormas[nI,2]
			SE5->E5_CONTA   := "."
			SE5->E5_RECPAG  := "R"
			SE5->E5_HISTOR  := STR0047	//"REC LIQ TIT EM R$"
			SE5->E5_TIPODOC := "LJ"
			SE5->E5_PREFIXO := xNumCaixa()
			SE5->E5_NUMERO  := _cTitulo
			SE5->E5_PARCELA := _cParcTmp
			SE5->E5_CLIFOR  := Substr(_cCliente,1,6)
			SE5->E5_LOJA    := Substr(_cCliente,8,2)
			SE5->E5_BENEF   := _cNome
			SE5->E5_DTDIGIT := dDataBase
			SE5->E5_MOTBX   := "NOR"
			SE5->E5_SEQ     := SeqE5("LJ")
			SE5->E5_DTDISPO := dDataBase
			SE5->E5_FATURA 	:= _cNumBaixa
			SE5->(DbUnlock())
			SE5->(DbCommit())
		Endif
	Endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava SE5 do desconto, multa e juros do titulo originalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
GrE5Juros()

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GrE5Jurosบ Autor ณ                    บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava SE5 do juros, desconto e multa, caso existam.		  บฑฑ
ฑฑบ          ณ 			                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
// Grava SE5 do Juros, Desconto e Multa, caso existirem
Static Function GrE5Juros()

DbSelectArea("SE5")

If _nVlrDesc > 0
	If RecLock("SE5",.T.)
		SE5->E5_FILIAL  := xFilial("SE5")
		SE5->E5_MSFIL   := SM0->M0_CODFIL		
		SE5->E5_DATA    := dDataBase
		SE5->E5_TIPO    := _cTipo
		SE5->E5_NATUREZ := SX5->X5_DESCRI
		SE5->E5_BANCO   := xNumCaixa()
		SE5->E5_MOEDA   := _cTipo
		SE5->E5_AGENCIA := "."
		SE5->E5_VALOR   := _nVlrDesc
		SE5->E5_CONTA   := "."
		SE5->E5_RECPAG  := "R"
		SE5->E5_HISTOR  := STR0048	//"Desconto s/Liquidacao Titulo"
		SE5->E5_TIPODOC := "DC"
		SE5->E5_PREFIXO := _cPrefixo
		SE5->E5_NUMERO  := _cTitulo
		SE5->E5_PARCELA := _cParcela
		SE5->E5_CLIFOR  := Substr(_cCliente,1,6)
		SE5->E5_LOJA    := Substr(_cCliente,8,2)
		SE5->E5_BENEF   := _cNome
		SE5->E5_DTDIGIT := dDataBase
		SE5->E5_MOTBX   := "NOR"
		SE5->E5_SEQ     := SeqE5("DC")
		SE5->E5_DTDISPO := dDataBase
		SE5->(DbUnlock())
		SE5->(DbCommit())
	Endif
Endif

If _nMulta > 0
	If RecLock("SE5",.T.)
		SE5->E5_MSFIL   := SM0->M0_CODFIL
		SE5->E5_FILIAL  := xFilial("SE5")
		SE5->E5_DATA    := dDataBase
		SE5->E5_TIPO    := _cTipo
		SE5->E5_NATUREZ := SX5->X5_DESCRI
		SE5->E5_BANCO   := xNumCaixa()
		SE5->E5_MOEDA   := _cTipo
		SE5->E5_AGENCIA := "."
		SE5->E5_VALOR   := _nMulta
		SE5->E5_CONTA   := "."
		SE5->E5_RECPAG  := "R"
		SE5->E5_HISTOR  := STR0049		//"Multa s/Liquidacao Titulo"
		SE5->E5_TIPODOC := "MT"
		SE5->E5_PREFIXO := _cPrefixo
		SE5->E5_NUMERO  := _cTitulo
		SE5->E5_PARCELA := _cParcela
		SE5->E5_CLIFOR  := Substr(_cCliente,1,6)
		SE5->E5_LOJA    := Substr(_cCliente,8,2)
		SE5->E5_BENEF   := _cNome
		SE5->E5_DTDIGIT := dDataBase
		SE5->E5_MOTBX   := "NOR"
		SE5->E5_SEQ     := SeqE5("MT")
		SE5->E5_DTDISPO := dDataBase
		SE5->(DbUnlock())
		SE5->(DbCommit())
	Endif
Endif

If _nJuros > 0
	If RecLock("SE5",.T.)
		SE5->E5_MSFIL   := SM0->M0_CODFIL
	   SE5->E5_FILIAL  := xFilial("SE5")
		SE5->E5_DATA    := dDataBase
		SE5->E5_TIPO    := _cTipo
		SE5->E5_NATUREZ := SX5->X5_DESCRI
		SE5->E5_BANCO   := xNumCaixa()
		SE5->E5_MOEDA   := _cTipo
		SE5->E5_AGENCIA := "."
		SE5->E5_VALOR   := _nJuros
		SE5->E5_CONTA   := "."
		SE5->E5_RECPAG  := "R"
		SE5->E5_HISTOR  := STR0050		//"Juros s/Liquidacao Titulo"
		SE5->E5_TIPODOC := "JR"
		SE5->E5_PREFIXO := _cPrefixo
		SE5->E5_NUMERO  := _cTitulo
		SE5->E5_PARCELA := _cParcela
		SE5->E5_CLIFOR  := Substr(_cCliente,1,6)
		SE5->E5_LOJA    := Substr(_cCliente,8,2)
		SE5->E5_BENEF   := _cNome
		SE5->E5_DTDIGIT := dDataBase
		SE5->E5_MOTBX   := "LIQ"
		SE5->E5_SEQ     := SeqE5("JR")
		SE5->E5_DTDISPO := dDataBase
		SE5->(DbUnlock())
		SE5->(DbCommit())
	Endif
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BuscaLoteบ Autor ณ                    บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Busca numero do lote.												  บฑฑ
ฑฑบ          ณ 			                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function BuscaLote()

Local cLoteFin
Local aArea := GetArea()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona numero do Lote do Financeiro						     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SX5")
MsSeek(xFilial()+"09FIN")
cLoteFin:=IIF(Found(),Trim(X5Descri()),"FIN ")

RestArea(aArea)

Return(cLoteFin)