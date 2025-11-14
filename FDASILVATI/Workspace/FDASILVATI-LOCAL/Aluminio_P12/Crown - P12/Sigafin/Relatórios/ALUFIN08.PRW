#Include "PROTHEUS.CH"
#include "Font.ch"
#INCLUDE "avprint.ch"

#xtranslate TRACO_BOLD1  => oPrn:Line( _nLi - 1 , 10 , _nLi - 1 , 3000 ) ;
; oPrn:Line( _nLi     , 10 , _nLi     , 3000 ) ;
; oPrn:Line( _nLi + 1 , 10 , _nLi + 1 , 3000 )

#xtranslate TRACO_NORMAL => oPrn:Line( _nLi     , 10 , _nLi     , 3000 )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ALUFIN08	³ Autor ³ Luis Alberto          ³ Data ³ 28/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao relatorio de Emprestimos Financeiros, baseado no ³±±
±±³          ³ FINR870                                          		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ALUFIN08()   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR870													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS                            			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto    ³26/09/07³ Alteracao no calculo da variacao curto prazo e  ³±±
±±³            ³        ³ longo prazo.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³09/03/12³ Chamado 232762- Projeto Aplicacoes e Emprestimos³±±
±±³            ³        ³ Busca a taxa no contrato e nao mais no SM2      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALUFIN08

LOCAL _lEnd     	:= .T.
LOCAL _wnrel    	:= "ALUFIN08"
LOCAL _cString		:="SEH"
LOCAL _cDesc1		:= OemToAnsi("Este programa tem como objetivo imprimir o valor atualizado dos ")  //"Este programa tem como objetivo imprimir o valor atualizado dos "
LOCAL _cDesc2		:= OemToAnsi("Emprestimos  Financeiros, conforme os parametros solicitados. ")  //"Emprestimos  Financeiros, conforme os parametros solicitados. "
LOCAL _cDesc3		:= ""
LOCAL _aOrdem   	:= {}
PRIVATE _cPerg		:= "FIR87A"
PRIVATE _cNomeProg	:= "ALUFIN08"
PRIVATE _cTitulo 	:= OemToAnsi("Demonstrativo de Emprestimos")  //"Demonstrativo de Emprestimos"
PRIVATE _cabec1
PRIVATE _cabec2
PRIVATE _cTamanho	:= "G"
PRIVATE _nLimite 	:= 5000
//PRIVATE m_pag 		:= 1
PRIVATE nLastKey	:= 0
PRIVATE aReturn	:= { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01		    // Data de Referencia ?                  ³
//³ mv_par02		    // Data ate ?                            ³
//³ mv_par03            // Banco de           ?                  ³
//³ mv_par04            // Banco Ate          ?                  ³
//³ mv_par05            // Emprestimo de      ?                  ³
//³ mv_par06            // Emprestimo Ate     ?                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AJUSTASX1()
pergunte(_cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_wnrel := SetPrint(_cString,_wnrel,_cPerg,@_cTitulo,_cDesc1,_cDesc2,_cDesc3,.F.,_aOrdem,,_cTamanho)
If ( nLastKey == 27 )
	Return( .F. )
End
SetDefault(aReturn,_cString)
If ( nLastKey == 27 )
	Return( .F. )
Endif

RptStatus({|_lEnd| Fa870Emp(@_lEnd,_wnRel,_cString,_cNomeProg)})

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fa870Emp ³ Autor ³ Luis Alberto          ³ Data ³ 11/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao relatorio  Emprestimo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA870Imp(lEnd,wnRel,cString)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Parametro 1 - lEnd	 - A‡Æo do CodeBlock				  ³±±
±±³			 ³ Parametro 2 - wnRel	 - T¡tulo do relat¢rio	    		  ³±±
±±³			 ³ Parametro 3 - cString - Mensagem 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR870													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION FA870Emp(_lEnd,_wnRel,_cString,_cNomeProg)

LOCAL _cbtxt    := Space(10)
LOCAL _cbcont   := 0
LOCAL _cChave   := " "

PRIVATE _nPag      := 1
PRIVATE _nLi       := 5000
PRIVATE _nSaldoPr := 0

oPrn:= TMSPrinter():New("Relatório de Faturamento por Grupo de Cliente")
oPrn:SetLandscape()         //SetPorTrait - SetLandscape()
oPrn:Setup()

//AVPRINT oPrn NAME "Relatório de Aplicações / Empréstimo"
*
oFont1    := TFont():New("Arial"      ,9,05,.F.,.T.,5,.T.,5,.T.,.F.)
oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
oFont3    := TFont():New("Courier New",9,12,.F.,.T.,5,.F.,5,.T.,.F.)
oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)
*
//AVPAGE

_cbtxt 	:= Space(10)
_cbcont	:= 0


dbSelectArea("SEH")
SetRegua(LastRec())
dbSetOrder(1)
dbSeek(xFilial("SEH"))

While ( !Eof() .And. SEH->EH_FILIAL == xFilial("SEH") )
	
	If ( SEH->EH_BANCO >= MV_PAR03 .And. SEH->EH_BANCO <= MV_PAR04 ) .And. SEH->EH_APLEMP == "EMP"  .AND. SEH->EH_NUMERO >= MV_PAR05 .AND. SEH->EH_NUMERO <= MV_PAR06
		
		// Verificar se o emprestimo tem movimento no periodo informado
		_cChave1:= SEH->EH_NUMERO+SEH->EH_REVISAO
		_lProc := .f.
		
		dbSelectArea("SEI")
		dbSetOrder(1) // EI_NUMERO+EI_REVISAO+EI_SEQ
		dbSeek(xFilial("SEI")+"EMP"+_cChave1,.T.)
		
		While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEI") .And.;
			SEI->EI_NUMERO+SEI->EI_REVISAO == _cChave1 .And.;
			SEI->EI_APLEMP == "EMP" )
			If SEI->EI_DATA >= MV_PAR01 .AND. SEI->EI_DATA <= MV_PAR02
				_lProc := .t.
				exit
			Endif
			dbskip()
		Enddo
		
		
		If _lProc
			If SEH->EH_MOEDA == 1
*----------------------
* Luis Alberto - 26/09/07
*----------------------
//				_nSaldoPr := SEH->EH_A_VLCP+SEH->EH_A_VLLP
				_nSaldoPr := SEH->EH_VALOR
*----------------------
			Else
*----------------------
* Luis Alberto - 26/09/07
*----------------------
//				_nSaldoPr := xMoeda(SEH->EH_A_VLCP+SEH->EH_A_VLLP,SEH->EH_MOEDA,1,SEH->EH_DATA)
//				_nSaldoPr := xMoeda(SEH->EH_VALOR,SEH->EH_MOEDA,1,SEH->EH_DATA)
				_nSaldoPr := SEH->EH_VALOR * SEH->EH_A_TXMOE
*----------------------
			Endif
			
			If ( _nLi > 2000 ) .or. _cChave <> SEH->EH_NUMERO+SEH->EH_REVISAO
				oPrn:EndPage()
				impcabec()
				_nLi += 50
			EndIf
			
			If SEH->EH_DATA >= MV_PAR01 .AND. SEH->EH_DATA <= MV_PAR02
				oPrn:Say( _nLi  , 0010 , DTOC(SEH->EH_DATA)                                        , oFont1 )
				//Felipe (MRC) - 09/03/12 - Chamado 232762 - Projeto Aplicacoes e Emprestimos
				//oPrn:Say( _nLi  , 0070 , Transform(Posicione("SM2",1,SEH->EH_DATA,"M2_MOEDA6") , "@E 9,999.9999") , oFont1 )
				oPrn:Say( _nLi  , 0070 , Transform(SEH->EH_A_TXMOE , "@E 9,999.9999") , oFont1 )
				oPrn:Say( _nLi  , 0180 , Transform(SEH->EH_VALOR   , "@E 99,999,999.99") , oFont1 )
				oPrn:Say( _nLi  , 1060 , Transform(SEH->EH_VALOR   , "@E 99,999,999.99") , oFont1 )

				oPrn:Say( _nLi  , 1230 , Transform(_nSaldoPr      , "@E 99,999,999.99") , oFont1,100 )
				oPrn:Say( _nLi  , 1560 , Transform(_nSaldoPr      , "@E 99,999,999.99") , oFont1,100 )

				@ _nLi,084 PSAY _nSaldoPr        Picture Tm(_nSaldoPr,13,2)
				@ _nLi,123 PSAY _nSaldoPr        Picture Tm(_nSaldoPr,13,2)
				@ _nLi,137 PSAY "|"
				@ _nLi,203 PSAY "|"
				@ _nLi,205 PSAY _nSaldoPr        Picture Tm(_nSaldoPr,13,2)
				@ _nLi,220 PSAY "|"

				oPrn:Say( _nLi  , 2730 , Transform(_nSaldoPr  , "@E 99,999,999.99") , oFont1 )
				*
				_nLi += 35
			ENDIF
			_nSaldoJr := 0
			_nSaldoFin:= _nSaldoPr + _nSaldoJr
			_nSalFinUs:= SEH->EH_VALOR
			_nSalIniUs:= 0
			_nSalPrIni := 0
			_nSalJrIni := 0
			_nSalFinIni:= 0
			
			_cChave:= SEH->EH_NUMERO+SEH->EH_REVISAO
			dbSelectArea("SEI")
			dbSetOrder(1) // EI_NUMERO+EI_REVISAO+EI_SEQ
			dbSeek(xFilial("SEI")+"EMP"+_cChave,.T.)
			
			While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEI") .And.;
				SEI->EI_NUMERO+SEI->EI_REVISAO == _cChave .And.;
				SEI->EI_APLEMP == "EMP" )
				_cSeq := SEI->EI_SEQ
				_dData:= SEI->EI_DATA
				_nTxMoeda:= SEI->EI_TXMOEDA
				
				If SEI->EI_STATUS =='C' .OR. SEI->EI_SEQ='00'
					dbskip()
					Loop
				Endif
				_nValor1 :=0
				_nValor1US := 0
				_nValor2 :=0
				_nValor3 :=0
				_nValor4 :=0
				_nValor4US := 0
				_nValor5 :=0
				_nValor5US := 0
				_nValor6 :=0
				_nValor6US := 0
				_nValor7 :=0
				_nValor7US := 0
				_nValor8 :=0
				_nValor8US := 0
				_nValor9 :=0
				_nValor9US := 0
				While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEI") .And.;
					SEI->EI_NUMERO+SEI->EI_REVISAO == _cChave .And.;
					SEI->EI_APLEMP == "EMP" .And.;
					SEI->EI_SEQ == _cSeq )
					If SEI->EI_STATUS =='C' .AND. SEI->EI_SEQ=='00'
						dbskip()
						Loop
					Endif
					Do Case
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,1) =="J"  // Juros Aprop.
							_nValor1 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor1US += SEI->EI_VLMOED2
							Else
								//_nValor1US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
								_nValor1US += SEI->EI_VALOR * SEH->EH_A_TXMOE
							Endif
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) =="V2"  // Variacao Camb. Aprop. CP
							_nValor2 += SEI->EI_VALOR
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) =="V1"  // Variacao Camb. Aprop. LP
							_nValor2 += SEI->EI_VALOR							
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) =="V3"  // Variacao Camb. Juros Aprop.
							_nValor3 += SEI->EI_VALOR
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) =="VI"  // Variacao Camb. IRF Aprop.
							_nValor3 += SEI->EI_VALOR							
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) =="VC"  // Variacao Camb. Comissao Aprop.
							_nValor3 += SEI->EI_VALOR														
						Case SEI->EI_MOTBX == "NOR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"BJ/V3"  // Juros Resgate
							_nValor4 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor4US += SEI->EI_VLMOED2
							Else
								//_nValor4US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
								_nValor4US += SEI->EI_VALOR * SEH->EH_A_TXMOE
							Endif
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"I1"  // IR Apropriacao
							_nValor6 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor6US += SEI->EI_VLMOED2
							Else
								//_nValor6US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
								_nValor6US += SEI->EI_VALOR * SEH->EH_A_TXMOE
							Endif
						//Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"I4"  // Comissao Apropriacao
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"CO"  // Comissao Apropriacao
							_nValor7 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor7US += SEI->EI_VLMOED2
							Else
								//_nValor7US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
								_nValor7US += SEI->EI_VALOR * SEH->EH_A_TXMOE
							Endif
						Case SEI->EI_MOTBX == "NOR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"I1"  // IR Resgate
							_nValor8 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor8US += SEI->EI_VLMOED2
							Else
								//_nValor8US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
								_nValor8US += SEI->EI_VALOR * SEH->EH_A_TXMOE
							Endif
						//Case SEI->EI_MOTBX == "NOR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"I4"  // Comissao Resgate
						Case SEI->EI_MOTBX == "NOR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"CO"  // Comissao Resgate
							_nValor9 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor9US += SEI->EI_VLMOED2
							Else
								//_nValor9US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
								_nValor9US += SEI->EI_VALOR * SEH->EH_A_TXMOE
							Endif
						//Case SEI->EI_MOTBX == "NOR" .AND. SUBSTR(SEI->EI_TIPODOC,1,2) $"BC/V2"  // Resgate Principal
						Case SEI->EI_MOTBX == "NOR" .AND. SUBSTR(SEI->EI_TIPODOC,1,2) $"BC/BL"  // Resgate Curto/Longo
							_nValor5 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor5US += SEI->EI_VLMOED2
							Else
								//_nValor5US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
								_nValor5US += SEI->EI_VALOR * SEH->EH_A_TXMOE
							Endif
					EndCase
					dbSkip()
				Enddo
				
				_nSalIniUs := _nSalFinUs
				_nSalPrIni := _nSaldoPr
				_nSalJrIni := _nSaldoJr
				_nSalFinIni:= _nSaldoFin
				
				_nSalFinUs := _nSalIniUs - _nValor5US
				_nSaldoPr  := _nSalPrIni - _nValor5+_nValor2
				_nSaldoJr  := _nSalJrIni+_nValor1-_nValor4+_nValor3+_nValor6+_nValor7-_nValor8-_nValor9
				_nSaldoFin := _nSaldoPr + _nSaldoJr
				
				If _dData >= mv_par01 .and. _dData <= mv_par02 // Imprime apenas o periodo desejado

					oPrn:Say( _nLi  , 0010 , DTOC(_dData)                                    , oFont1 ) //Data
	//				oPrn:Say( _nLi  , 0070 , Transform(Posicione("SM2",1,_dData,"M2_MOEDA6") , "@E 9,999.9999") , oFont1 ) //US$
					oPrn:Say( _nLi  , 0070 , Transform(_nTxMoeda   , "@E 9,999.9999") , oFont1 )  //US$
					oPrn:Say( _nLi  , 0180 , Transform(_nSalIniUS  , "@E 99,999,999.99") , oFont1,100 )  // Principal
					oPrn:Say( _nLi  , 0290 , Transform(_nValor1US  , "@E 99,999,999.99") , oFont1,100 ) // Juros no mes 
					oPrn:Say( _nLi  , 0400 , Transform(_nValor6US  , "@E 99,999,999.99") , oFont1 ) // IR no mes
					oPrn:Say( _nLi  , 0510 , Transform(_nValor7US  , "@E 99,999,999.99") , oFont1 ) // Comissao no mes
					oPrn:Say( _nLi  , 0620 , Transform(_nValor5US  , "@E 99,999,999.99") , oFont1 ) // Pagto principal
					oPrn:Say( _nLi  , 0730 , Transform(_nValor4US  , "@E 99,999,999.99") , oFont1 ) // Pagto juros
					oPrn:Say( _nLi  , 0840 , Transform(_nValor8US  , "@E 99,999,999.99") , oFont1 ) // Pagto IR
					oPrn:Say( _nLi  , 0950 , Transform(_nValor9US  , "@E 99,999,999.99") , oFont1 ) // Pagto comissao
					oPrn:Say( _nLi  , 1060 , Transform(_nSalFinUS  , "@E 99,999,999.99") , oFont1 ) // Saldo Final
	
					oPrn:Say( _nLi  , 1230 , Transform(_nSalPrIni  , "@E 99,999,999.99") , oFont1,100 ) // Saldo Inicial
					oPrn:Say( _nLi  , 1340 , Transform(_nValor5    , "@E 99,999,999.99") , oFont1,100 ) // Pagto Principal
					oPrn:Say( _nLi  , 1450 , Transform(_nValor2    , "@E 99,999,999.99") , oFont1,100 ) // Var.Cambial
					oPrn:Say( _nLi  , 1560 , Transform(_nSaldoPr   , "@E 99,999,999.99") , oFont1,100 ) // Saldo Final
	
					oPrn:Say( _nLi  , 1680 , Transform(_nSalJrIni  , "@E 99,999,999.99") , oFont1 )   // Saldo Inicial
					oPrn:Say( _nLi  , 1790 , Transform(_nValor1    , "@E 99,999,999.99") , oFont1 )   // Juros no mes
					oPrn:Say( _nLi  , 1900 , Transform(_nValor6    , "@E 99,999,999.99") , oFont1 )// Ir no mes
					oPrn:Say( _nLi  , 2010 , Transform(_nValor7    , "@E 99,999,999.99") , oFont1 )// Comissao no mes
					oPrn:Say( _nLi  , 2120 , Transform(_nValor4    , "@E 99,999,999.99") , oFont1 )// Pagto juros
					oPrn:Say( _nLi  , 2230 , Transform(_nValor8    , "@E 99,999,999.99") , oFont1 )// Pagto ir s/juros
					oPrn:Say( _nLi  , 2340 , Transform(_nValor9    , "@E 99,999,999.99") , oFont1 )// Pagto comissao
					oPrn:Say( _nLi  , 2470 , Transform(_nValor3    , "@E 99,999,999.99") , oFont1 )// Var.Cambial juros, ir e comissao
					oPrn:Say( _nLi  , 2580 , Transform(_nSaldoJr   , "@E 99,999,999.99") , oFont1 )// Saldo Final juros
	
					oPrn:Say( _nLi  , 2730 , Transform(_nSaldoFin  , "@E 99,999,999.99") , oFont1 )// Saldo Final principal + juros
					_nLi += 35
				
				Endif
				
			Enddo
		Endif
		
	EndIf
	dbSelectArea("SEH")
	dbSkip()
	IncRegua()
EndDo
dbSelectArea("SEH")
dbSetOrder(1)
dbClearFilter()
/*/
Set Device To Screen
Set Printer To
dbCommitAll()
If ( aReturn[5] == 1 )
	OurSpool(_wnrel)
Endif
/*/
oPrn:EndPage()

oPrn:Preview()

*
//AVENDPAGE
//AVENDPRINT
*
oFont1:End()
oFont2:End()
oFont3:End()
oFont4:End()
oFont5:End()
//MS_FLUSH()
//MS_FLUSH()
Return( .T. )



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpCabec ³ Autor ³ Wagner Xavier         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Cabecalho do Pedido de Compra                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCabec(Void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpCabec()

oPrn:StartPage()
//If _nLi <> 0
//  AVNEWPAGE
//Endif
_nPag   += 1
_nli  := 10
*

	//	oPrn:SayBitmap(_nli,010, "LGRL99.BMP" , 100, 100 )
	oPrn:Say( _nli , 010  , "CROWN/ALUFIN08"                               , oFont1 )
	oPrn:Say( _nli , 650  , " C O N T R O L E   D E   E M P R E S T I M O" , oFont2 )
	oPrn:Say( _nli , 2900 , "PAG........:"                                 , oFont1 )
	oPrn:Say( _nli , 3050 , STRZERO(_nPag,3)                                , oFont1 )
	_nli += 70
	oPrn:Say( _nli , 10   , SM0->M0_NOMECOM                                , oFont1 )
	oPrn:Say( _nli , 2900 , "Emissão: "+DTOC(dDataBase)                    , oFont1 )
	_nLi += 70
	oPrn:Say( _nli , 10   , "Emprestimo    :"                               , oFont1 )
	oPrn:Say( _nli , 200  , SEH->EH_NUMERO                                 , oFont1 )
	oPrn:Say( _nli , 400  , "Tipo          : "                              , oFont1 )
	oPrn:Say( _nli , 600  , SEH->EH_TIPO                                   , oFont1 )
	oPrn:Say( _nli , 1400  , "R$/US$ :        "                              , oFont1 )
	oPrn:Say( _nli , 1500  , Transform(Posicione("SM2",1,MV_PAR02,"M2_MOEDA6") , "@E 9,999.9999")  , oFont1 )
	_nLi += 30
	oPrn:Say( _nli , 10   , "Banco         :"                              , oFont1 )
	oPrn:Say( _nli , 200  , SEH->EH_NBANCO                                 , oFont1 )
	oPrn:Say( _nli , 400  , "Valor captado em R$: "                        , oFont1 )
//	oPrn:Say( _nli , 600  , Transform(SEH->EH_VLCRUZ, "@E 99,999,999.99") , oFont1 )
	oPrn:Say( _nli , 600  , Transform(xMoeda(SEH->EH_VALOR,SEH->EH_MOEDA,1,SEH->EH_DATA), "@E 99,999,999.99") , oFont1 )
	oPrn:Say( _nli , 1700  , "DÓLAR"              , oFont1 )
	oPrn:Say( _nli , 1900  , "R$"                 , oFont1 )
	oPrn:Say( _nli , 2100  , "Variacao Cambial"   , oFont1 )
	_nLi += 30
	oPrn:Say( _nli , 10   , "Data Emprestimo    :"                               , oFont1 )
	oPrn:Say( _nli , 200  , DTOC(SEH->EH_DATA)                                   , oFont1 )
	oPrn:Say( _nli , 400  , "Valor captado em US$: "                             , oFont1 )
	If SEH->EH_MOEDA <> 1
		oPrn:Say( _nli , 600  , Transform(SEH->EH_VALOR, "@E 99,999,999.99")    , oFont1 )
	Endif
	oPrn:Say( _nli ,1400  , "Principal em aberto:"                               , oFont1 )
	oPrn:Say( _nli ,1700  , Transform(SEH->EH_SALDO, "@E 99,999,999.99")         , oFont1 )
	_nSaldRea1:= xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1,SEH->EH_DATA)
	_nSaldRea2:= xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1,MV_PAR02)

//	_nVariacao := _nSaldRea1 - _nSaldRea2
    If SEH->EH_SALDO > 0
		_nVariacao := Posicione("SEI",2,XFILIAL("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO+"APR"+DTOS(MV_PAR02)+"V2","EI_VALOR")
    Else
        _nVariacao := 0
    Endif
	oPrn:Say( _nli , 1900  , Transform(_nSaldRea2, "@E 99,999,999.99")   , oFont1 )
	oPrn:Say( _nli , 2100  , Transform(_nVariacao, "@E 99,999,999.99")   , oFont1 )
	_nLi += 30

	oPrn:Say( _nli , 10   , "Taxa          :"                               , oFont1 )
	oPrn:Say( _nli , 200  , Transform(SEH->EH_TAXA,"@E 999,999.99")      , oFont1 )

	oPrn:Say( _nli ,1400  , "-Curto Prazo       :"                          , oFont1 )
    If SEH->EH_SALDO > 0
		oPrn:Say( _nli ,1700  , Transform(SEH->EH_A_VLCP, "@E 99,999,999.99")  , oFont1 )
		_nSaldCP1:= xMoeda(SEH->EH_A_VLCP,SEH->EH_MOEDA,1,SEH->EH_DATA)
	    IF SEH->EH_NUMERO =='000007'
			_nSaldCP2:= xMoeda(SEH->EH_A_VLCP,SEH->EH_MOEDA,1,MV_PAR02)+0.60
        Else
			_nSaldCP2:= xMoeda(SEH->EH_A_VLCP,SEH->EH_MOEDA,1,MV_PAR02)
        Endif
		_nVarCP  := (_nSaldCP2 / _nSaldRea2) * _nVariacao
		oPrn:Say( _nli , 1900  , Transform(_nSaldCP2, "@E 99,999,999.99")   , oFont1 )
		oPrn:Say( _nli , 2100  , Transform(_nVarCP, "@E 99,999,999.99")   , oFont1 )
    Endif

	_nLi += 30

	oPrn:Say( _nli , 010  , SEH->EH_A_HIST                                  , oFont1 )
	oPrn:Say( _nli ,1400  , "-Longo Prazo       :"                          , oFont1 )
    If SEH->EH_SALDO > 0
		oPrn:Say( _nli ,1700  , Transform(SEH->EH_A_VLLP, "@E 99,999,999.99")  , oFont1 )
		_nSaldLP1:= xMoeda(SEH->EH_A_VLLP,SEH->EH_MOEDA,1,SEH->EH_DATA)
		_nSaldLP2:= xMoeda(SEH->EH_A_VLLP,SEH->EH_MOEDA,1,MV_PAR02)
		_nVarLP  := (_nSaldLP2 / _nSaldRea2) * _nVariacao
		oPrn:Say( _nli , 1900  , Transform(_nSaldLP2, "@E 99,999,999.99")   , oFont1 )
		oPrn:Say( _nli , 2100  , Transform(_nVarLP, "@E 99,999,999.99")   , oFont1 )
    Endif
	_nLi += 30

	oPrn:Box(_nLi , 0010, _nLi+035, 2900)
	oPrn:Box(_nLi , 1190, _nLi+035, 2900)

	oPrn:Box(_nLi+035 , 0010, _nLi+105, 2900)
	oPrn:Box(_nLi+035 , 1190, _nLi+105, 2900)
	oPrn:Box(_nLi+035 , 1680, _nLi+105, 2900)
	oPrn:Box(_nLi+035 , 2710, _nLi+105, 2900)
	
	oPrn:Say( _nli , 0550 , "Dólar"                             , oFont1 )
	oPrn:Say( _nli , 2000 , "REAL"                              , oFont1 )
	_nli += 35
	oPrn:Say( _nLi , 0540 , "Comissão "                         , oFont1 )
	oPrn:Say( _nLi , 0980 , "Pagto de"                          , oFont1 )
	oPrn:Say( _nLi , 1090 , "Saldo Final"                       , oFont1 )
	oPrn:Say( _nLi , 1200 , "Saldo Inicial"                     , oFont1 )
	oPrn:Say( _nLi , 1310 , "Pagto de"                          , oFont1 )
	oPrn:Say( _nLi , 1420 , "Var.Cambial"                       , oFont1 )
	oPrn:Say( _nLi , 1530 , "Saldo Final"                       , oFont1 )
	oPrn:Say( _nLi , 1690 , "Saldo Inicial"                     , oFont1 )
	oPrn:Say( _nLi , 2020 , "Comissão "                         , oFont1 )
	oPrn:Say( _nLi , 2250 , "Pagto IR "                         , oFont1 )
	oPrn:Say( _nLi , 2360 , "Pagto de"                          , oFont1 )
	oPrn:Say( _nLi , 2470 , "VC Juros,IR"                       , oFont1 )
	oPrn:Say( _nLi , 2610 , "Saldo Final"                       , oFont1 )
	oPrn:Say( _nLi , 2730 , "Saldo Final"                       , oFont1 )
	_nli += 35
	oPrn:Say( _nLi , 0010 , "Data"                              , oFont1 )
	oPrn:Say( _nLi , 0100 , "US$"                               , oFont1 )
	oPrn:Say( _nLi , 0210 , "Principal"                         , oFont1 )
	oPrn:Say( _nLi , 0320 , "Juros Mês"                         , oFont1 )
	oPrn:Say( _nLi , 0430 , "IR no Mês"                         , oFont1 )
	oPrn:Say( _nLi , 0540 , "no Mês"                            , oFont1 )
	oPrn:Say( _nLi , 0650 , "Pagto Princ."                      , oFont1 )
	oPrn:Say( _nLi , 0760 , "Pagto Juros"                       , oFont1 )
	oPrn:Say( _nLi , 0870 , "Pagto IR"                          , oFont1 )
	oPrn:Say( _nLi , 0980 , "Comissão"                          , oFont1 )
	oPrn:Say( _nLi , 1090 , "Principal"                         , oFont1 )

	oPrn:Say( _nLi , 1250 , "Principal"                         , oFont1 )
	oPrn:Say( _nLi , 1360 , "Principal"                         , oFont1 )
	oPrn:Say( _nLi , 1470 , "Principal"                         , oFont1 )
	oPrn:Say( _nLi , 1580 , "Principal"                         , oFont1 )

	oPrn:Say( _nLi , 1690 , "Juros"                             , oFont1 )
	oPrn:Say( _nLi , 1800 , "Juros Mês"                         , oFont1 )
	oPrn:Say( _nLi , 1910 , "IR no Mês"                         , oFont1 )
	oPrn:Say( _nLi , 2020 , "no Mês"                            , oFont1 )
	oPrn:Say( _nLi , 2130 , "Pagto Juros"                       , oFont1 )
	oPrn:Say( _nLi , 2250 , "s/ Juros"                          , oFont1 )
	oPrn:Say( _nLi , 2360 , "Comissão"                          , oFont1 )
	oPrn:Say( _nLi , 2470 , "e Comissão"                        , oFont1 )
	oPrn:Say( _nLi , 2610 , "Juros"                             , oFont1 )
	oPrn:Say( _nLi , 2730 , "Princ.+Juros"                      , oFont1 )
	_nli += 35

	oPrn:Box(_nLi , 0010, _nLi+2000, 2900)
	oPrn:Box(_nLi , 1190, _nLi+2000, 2900)
	oPrn:Box(_nLi , 1680, _nLi+2000, 2900)
	oPrn:Box(_nLi , 2710, _nLi+2000, 2900)
	

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luis Alberto           ³ Data ³ 12/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1 ()

Local	_lRet		:=	.T.
Local	_aHelpPor	:=	{}
Local	_aHelpEng	:=	{}
Local	_aHelpSpa	:=	{}
//
Aadd (_aHelpPor, "Informar a data base       para este ")
Aadd (_aHelpPor, "relatorio")
Aadd (_aHelpEng, "Informar a data base       para este ")
Aadd (_aHelpEng, "relatorio")
Aadd (_aHelpSpa, "Informar a data base       para este ")
Aadd (_aHelpSpa, "relatorio")
PutSx1(_cPerg,"01","Periodo de ?"     ,"","","MV_CH1","D",8,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",_aHelpPor,_aHelpEng,_aHelpSpa)
PutSx1(_cPerg,"02","Periodo ate?"     ,"","","MV_CH2","D",8,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",_aHelpPor,_aHelpEng,_aHelpSpa)

PutSx1(_cPerg,"03","Banco de                      ","","","mv_ch3","C",03,0,0,"G","","SA6","","","mv_par03","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"04","Banco ate                     ","","","mv_ch4","C",03,0,0,"G","","SA6","","","mv_par04","","","","","","","","","","","","","","","","",{"",""},{},{})

PutSx1(_cPerg,"05","Emprestimo/Aplic. de          ","","","mv_ch5","C",06,0,0,"G","","SEH","","","mv_par05","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"06","Emprestimo/Aplic. ate         ","","","mv_ch6","C",06,0,0,"G","","SEH","","","mv_par06","","","","","","","","","","","","","","","","",{"",""},{},{})



Return (_lRet)
