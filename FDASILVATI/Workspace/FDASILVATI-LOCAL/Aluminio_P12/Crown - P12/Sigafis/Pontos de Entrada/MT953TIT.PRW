#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT953TIT  บ Autor ณ Luis Alberto       บ Data ณ  27/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de entrada para gravar separadamente as guias de     บฑฑ
ฑฑบ          ณ recolhimento do ICMS com diferencial de aliquota para mat. บฑฑ
ฑฑบ          ณ consumo e ativo fixo.                                      บฑฑ
ฑฑบ          ณ Utilizado na rotina de apuracao de ICMS.                   บฑฑ
ฑฑบ          ณ Chamado 206.519-Projeto SPED FISCAL                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑฬออออออออออุออออออออหอออออออหอออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data   ณChamadoณ  Motivo da Alteracao                      ณฑฑ
ฑฑฬออออออออออุออออออออุอออออออุอออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบCristiane ณ13/11/12ณ256093 ณEstornar o titulo ja gravado               ณฑฑ
ฑฑบ          ณ        ณ       ณtratar so aruma para tit especiais         ณฑฑ
ฑฑฬออออออออออุออออออออุอออออออุอออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlberto   ณ12/12/12ณ237223 ณAjuste para gravar corretamente o valor    ณฑฑ
ฑฑบ          ณ        ณ       ณdas deducoes na apuracao do ICMS.          ณฑฑ
ฑฑฬออออออออออุออออออออุอออออออุอออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlberto   ณ20/12/12ณ237223 ณAjuste para gerar guias separadas ref.     ณฑฑ
ฑฑบ          ณ        ณ       ณdiferencial de aliquota(aba debitos        ณฑฑ
ฑฑบ          ณ        ณ       ณespeciais)                                 ณฑฑ
ฑฑฬออออออออออุออออออออุอออออออุอออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRicardo   ณ07/07/16ณ350681 ณInclusao das novas filiais Cema Estancia e ณฑฑ
ฑฑบLima      ณ        ณ       ณTeresina.                                  ณฑฑ
ฑฑศออออออออออสออออออออสอออออออสอออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function MT953TIT()

Local _lTitulo     := PARAMIXB[1]
Local _cImposto    := PARAMIXB[2]
Local _cImp        := PARAMIXB[3]
Local _cLcPadTit   := PARAMIXB[4]
Local _dDtIni      := PARAMIXB[5]
Local _dDtFim      := PARAMIXB[6]
Local _dDtVenc     := PARAMIXB[7]
Local _nMoedTit    := PARAMIXB[8]
Local _lGuiaRec    := PARAMIXB[9]
Local _nMes        := PARAMIXB[10]
Local _nAno        := PARAMIXB[11]
Local _lContab     := PARAMIXB[12]
Local _aGNREST     := PARAMIXB[13]
Local _cMVSIGNRE   := PARAMIXB[14]
Local _cProced     := PARAMIXB[15]
Local _cOrgArrec   := PARAMIXB[16]
Local _nValGuiaSF6 := PARAMIXB[17]
Local _nVlrTitulo  := PARAMIXB[17] //1000.00
Local _cNumero     := "         "
Local _aTitulo	   := {}      
Local _aGNRE       := {}
Local _aRecTit     := {}                     
Local _aTitCDH     := {}
Local _lConfTit	   := .F.
Local _lInfComp    := .F.
Local _nRecTit     := 0    
Local _lUsaSped  := SuperGetMv("MV_USASPED",,.T.) .And. AliasIndic("CDH") .And. AliasIndic("CDA") .And. AliasIndic("CC6") .And. AliasIndic("CDO")
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava o titulo do ICMS Normalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_nRecTit := Len(_aRecTit)
_lConfTit:= .F.
GravaTit(_lTitulo,_nVlrTitulo,_cImposto,_cImp,_cLcPadTit,_dDtIni,_dDtFim,_dDtVenc,_nMoedTit,_lGuiaRec,_nMes,_nAno, _nValGuiaSf6,;
0,"MATA953",_lContab,@_cNumero,@_aGNRE,,,,,,,,@_aRecTit,@_lConfTit)

*----------------------------------*
* Incluido por Cristiane em 13/11/2012 *
*----------------------------------*

If _nRecTit <> Len(_aRecTit)
	_aRecTit[Len(_aRecTit)][02] := "Apura็ใo do ICMS - ICMS Normal" //"Apura็ใo do ICMS - ICMS Normal"
	If _lUsaSped
		dbSelectArea("SE2")
		MsGoto(_aRecTit[Len(_aRecTit)][01])
		AADD(_aTitCDH,{SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"IC","Apura็ใo do ICMS - ICMS Normal"})
	EndIf
Endif
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava o titulo debitos especiaisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (SM0->M0_CODIGO + SM0->M0_CODFIL == "0301" .OR. SM0->M0_CODIGO + SM0->M0_CODFIL == "0105" )  .AND. _lGuiaRec // Ricardo Lima - 07/07/16

	For _n := 1 to Len(aCols) //Variavel aCols contem o registros apresentados na tela de apuracao do ICMS

		_cCodLan := aCols[_n,7]  //Codigo lancamento debitos especiais
		If !empty(_cCodLan)
           //20/12/12-Alberto- Tratamento para gerar duas guias referentes ao diferencial de aliquota 
           _nvlr:=0
           For _n1:=1 to 2

				_nVlrTitulo   := aCols[_n,4] - _nVlr
		    	_nValGuiaSF6  := aCols[_n,4] - _nVlr
				GravaTit(_lTitulo,_nVlrTitulo,_cImposto,_cImp,_cLcPadTit,_dDtIni,_dDtFim,_dDtVenc,_nMoedTit,_lGuiaRec,_nMes,_nAno, _nValGuiaSf6,;
				0,"MATA953",_lContab,@_cNumero,@_aGNRE,,,,,,,,@_aRecTit,@_lConfTit)

                _nVlr:= SF6->F6_VALOR
				If _nRecTit <> Len(_aRecTit)
					_aRecTit[Len(_aRecTit)][02] := "Apura็ใo do ICMS - ICMS Normal" 
					If _lUsaSped
						dbSelectArea("SE2")
						MsGoto(_aRecTit[Len(_aRecTit)][01])
						AADD(_aTitCDH,{SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"IC","Apura็ใo do ICMS - ICMS Normal"})
                        RECLOCK("SE2",.F.)
                        SE2->E2_VALOR = SF6->F6_VALOR
                        SE2->E2_SALDO = SF6->F6_VALOR
                        SE2->E2_VLCRUZ= SF6->F6_VALOR
					EndIf
				Endif
           Next

		Endif
	Next

//Alberto - 12/12/12- Corrigir o valor da deducoes   
    _nValor:=0
	For _n := 1 to Len(aCols5) //Variavel aCols5 contem o registros apresentados na tela de apuracao do ICMS
		If substr(aCols5[_n,2],1,3) ='012' //Linha deducao
           If aCols5[_n,2] ='012.00'
              _nValor := aCols5[_n,4]
           Else
              If aCols5[_n,4] <> _nValor 
				 aCols5[_n,4]:=_nValor
              Endif
           Endif
		Endif

    Next	
Endif	
*----------------------------------*

Return( {_cNumero,_aGNRE,_aGNREST,_aTitulo,_lInfComp,_cNumero,_aTitCDH } )

