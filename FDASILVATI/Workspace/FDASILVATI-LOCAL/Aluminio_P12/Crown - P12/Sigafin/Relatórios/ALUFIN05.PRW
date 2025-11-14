#Include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ALUFIN05	³ Autor ³ Luis Alberto          ³ Data ³ 28/12/06 ³±±
± ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao relatorio de Emprestimos Financeiros, baseado no ³±±
±±³          ³ FINR870                                          		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ALUFIN05()   											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR870													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³         Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³01/03/07³Rejeitar movimentos da aplicacao cancelados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³21/03/07³Considerar aplic./emprest.com saldo zerado.      ³±±
±±³            ³        ³Considerar parametro data de/data ate            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³30/03/07³Utilizar moeda2 para valor em dolar da aplicacao ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALUFIN05

LOCAL _lEnd     	:= .T.
LOCAL _wnrel    	:= "ALUFIN05"
LOCAL _cString		:="SEH"
LOCAL _cDesc1		:= OemToAnsi("Este programa tem como objetivo imprimir o valor atualizado dos ")  //"Este programa tem como objetivo imprimir o valor atualizado dos "
LOCAL _cDesc2		:= OemToAnsi("Emprestimos  Financeiros, conforme os parametros solicitados. ")  //"Emprestimos  Financeiros, conforme os parametros solicitados. "
LOCAL _cDesc3		:= ""
LOCAL _aOrdem   	:= {}
PRIVATE _cPerg		:= "FIR87A"
PRIVATE _cNomeProg	:= "ALUFIN05"
PRIVATE _cTitulo 	:= OemToAnsi("Demonstrativo de Emprestimos")  //"Demonstrativo de Emprestimos"
PRIVATE _cabec1
PRIVATE _cabec2
PRIVATE _cTamanho	:= "G"
PRIVATE _nLimite 	:= 220
//PRIVATE m_pag 		:= 1
PRIVATE _nLastKey	:= 0
PRIVATE aReturn	:= { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01		    // Data de Referencia ?                  ³
//³ mv_par02		    // Data ate ?                            ³
//³ mv_par03            // Banco de           ?                  ³
//³ mv_par04            // Banco Ate          ?                  ³
//³ mv_par05            // Emprestimo de      ?                  ³
//³ mv_par06            // Emprestimo Ate     ?                  ³
//³ mv_par07            // Emprestimo ou Aplicacao?              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AJUSTASX1()
pergunte(_cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_wnrel := SetPrint(_cString,_wnrel,_cPerg,@_cTitulo,_cDesc1,_cDesc2,_cDesc3,.F.,_aOrdem,,_cTamanho)
If ( _nLastKey == 27 )
	Return( .F. )
End
SetDefault(aReturn,_cString)
If ( _nLastKey == 27 )
	Return( .F. )
Endif

If mv_par07 == 1 // Emprestimo
	RptStatus({|_lEnd| Fa870Emp(@_lEnd,_wnRel,_cString,_cNomeProg)})
Else  // Aplicacao
	RptStatus({|_lEnd| Fa870Apl(@_lEnd,_wnRel,_cString,_cNomeProg)})
Endif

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

PRIVATE _nLi       := 99
PRIVATE _nSaldoPr := 0


_cbtxt 	:= Space(10)
_cbcont	:= 0


dbSelectArea("SEH")
SetRegua(LastRec())
dbSetOrder(1)
dbSeek(xFilial("SEH"))

While ( !Eof() .And. SEH->EH_FILIAL == xFilial("SEH") )
	
	If ( _lEnd )
		@PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")  //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	*--------------------------------------------------------------* 
	*  Alterado por Luis Alberto - 21/03/2007                      *
	*--------------------------------------------------------------*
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
	*--------------------------------------------------------------*
		
		
		If _lProc
			If SEH->EH_MOEDA == 1
				_nSaldoPr := SEH->EH_A_VLCP+SEH->EH_A_VLLP
			Else
				_nSaldoPr := xMoeda(SEH->EH_A_VLCP+SEH->EH_A_VLLP,SEH->EH_MOEDA,1,SEH->EH_DATA)
			Endif
			
			If ( _nLi > 56 ) .or. _cChave <> SEH->EH_NUMERO+SEH->EH_REVISAO
				impcabec()
				_nLi++
			EndIf
			
			If SEH->EH_DATA >= MV_PAR01 .AND. SEH->EH_DATA <= MV_PAR02
				@ _nLi,000 PSAY "|"
				@ _nLi,001 PSAY SEH->EH_DATA
				If SEH->EH_MOEDA = 6
     				_nMoeda:=GetAdvFVal("SM2","M2_MOEDA6",SEH->EH_DATA,1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
//					@ _nLi,009 PSAY Posicione("SM2",1,SEH->EH_DATA,"M2_MOEDA6")   Picture Tm(SM2->M2_MOEDA6,07,4)
					@ _nLi,009 PSAY _nMoeda   Picture Tm(SM2->M2_MOEDA6,07,4)
				Else
     				_nMoeda:=GetAdvFVal("SM2","M2_MOEDA7",SEH->EH_DATA,1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
//					@ _nLi,010 PSAY Posicione("SM2",1,SEH->EH_DATA,"M2_MOEDA7")   Picture Tm(SM2->M2_MOEDA7,07,5)
					@ _nLi,010 PSAY _nMoeda   Picture Tm(SM2->M2_MOEDA7,07,5)
				Endif
				@ _nLi,019 PSAY SEH->EH_VALOR   Picture Tm(_nSaldoPr,13,2)
				@ _nLi,070 PSAY SEH->EH_VALOR   Picture Tm(_nSaldoPr,13,2)
				@ _nLi,083 PSAY "|"
				
				@ _nLi,084 PSAY _nSaldoPr        Picture Tm(_nSaldoPr,13,2)
				@ _nLi,123 PSAY _nSaldoPr        Picture Tm(_nSaldoPr,13,2)
				@ _nLi,137 PSAY "|"
				@ _nLi,203 PSAY "|"
				@ _nLi,205 PSAY _nSaldoPr        Picture Tm(_nSaldoPr,13,2)
				@ _nLi,220 PSAY "|"
				_nLi++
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
				
				If SEI->EI_STATUS =='C'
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
				While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEI") .And.;
					SEI->EI_NUMERO+SEI->EI_REVISAO == _cChave .And.;
					SEI->EI_APLEMP == "EMP" .And.;
					SEI->EI_SEQ == _cSeq )
					If SEI->EI_STATUS =='C'
						dbskip()
						Loop
					Endif
					Do Case
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,1) =="J"  // Juros Aprop.
							_nValor1 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor1US += SEI->EI_VLMOED2
							Else
								_nValor1US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
							Endif
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) =="V2"  // Variacao Camb. Aprop.
							_nValor2 += SEI->EI_VALOR
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,2) =="V3"  // Variacao Camb. Juros Aprop.
							_nValor3 += SEI->EI_VALOR
						Case SEI->EI_MOTBX == "NOR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"BJ/V3"  // Juros Resgate
							_nValor4 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor4US += SEI->EI_VLMOED2
							Else
								_nValor4US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
							Endif
						Case SEI->EI_MOTBX == "NOR" .AND. SUBSTR(SEI->EI_TIPODOC,1,2) $"BC/V2"  // Resgate Principal
							_nValor5 += SEI->EI_VALOR
							If SEH->EH_MOEDA == 6
								_nValor5US += SEI->EI_VLMOED2
							Else
								_nValor5US += xMoeda(SEI->EI_VALOR,1,SEH->EH_MOEDA,SEI->EI_DATA)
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
				_nSaldoJr  := _nSalJrIni+_nValor1-_nValor4+_nValor3
				_nSaldoFin := _nSaldoPr + _nSaldoJr
				
				If _dData >= mv_par01 .and. _dData <= mv_par02 // Imprime apenas o periodo desejado
					@ _nLi,000 PSAY "|"
					@ _nLi,001 PSAY _dData
					If SEH->EH_MOEDA = 6
		 				_nMoeda:=GetAdvFVal("SM2","M2_MOEDA6",_dData,1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
//						@ _nLi,009 PSAY Posicione("SM2",1,_dData,"M2_MOEDA6")   Picture Tm(SM2->M2_MOEDA6,07,4)
						@ _nLi,009 PSAY _nMoeda Picture Tm(SM2->M2_MOEDA6,07,4)
					Else
		 				_nMoeda:=GetAdvFVal("SM2","M2_MOEDA7",_dData,1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
//						@ _nLi,010 PSAY Posicione("SM2",1,_dData,"M2_MOEDA7")   Picture Tm(SM2->M2_MOEDA7,07,5)
						@ _nLi,010 PSAY _nMoeda   Picture Tm(SM2->M2_MOEDA7,07,5)
					Endif
					@ _nLi,019 PSAY _nSalIniUS          Picture Tm(_nSalPrIni,13,2)
					@ _nLi,033 PSAY _nValor1US          Picture Tm(_nSalPrIni,10,2)
					@ _nLi,044 PSAY _nValor5US          Picture Tm(_nSalPrIni,12,2)
					@ _nLi,057 PSAY _nValor4US          Picture Tm(_nSalPrIni,12,2)
					@ _nLi,070 PSAY _nSalFinUS          Picture Tm(_nSalPrIni,13,2)
					@ _nLi,083 PSAY "|"
					
					@ _nLi,084 PSAY _nSalPrIni          Picture Tm(_nSalPrIni,13,2)
					@ _nLi,098 PSAY _nValor5            Picture Tm(_nValor5,12,2)
					@ _nLi,112 PSAY _nValor2            Picture Tm(_nValor2,10,2)
					@ _nLi,123 PSAY _nSaldoPr           Picture Tm(_nSaldoPr,13,2)
					@ _nLi,137 PSAY "|"
					@ _nLi,138 PSAY _nSalJrIni          Picture Tm(_nSalJrIni,13,2)
					@ _nLi,152 PSAY _nValor1            Picture Tm(_nValor1,12,2)
					@ _nLi,165 PSAY _nValor4            Picture Tm(_nValor4,12,2)
					@ _nLi,178 PSAY _nValor3            Picture Tm(_nValor3,10,2)
					@ _nLi,189 PSAY _nSaldoJr           Picture Tm(_nSaldoJr,13,2)
					@ _nLi,203 PSAY "|"
					@ _nLi,205 PSAY _nSaldoFin          Picture Tm(_nSaldoFin,13,2)
					@ _nLi,220 PSAY "|"
					_nLi++
				Endif
				//				dbSkip()
				
			Enddo
			@ _nLI,001 PSAY Replicate("-",_nlimite)
		Endif
	EndIf
	dbSelectArea("SEH")
	dbSkip()
	IncRegua()
EndDo
dbSelectArea("SEH")
dbSetOrder(1)
dbClearFilter()
Set Device To Screen
Set Printer To
dbCommitAll()
If ( aReturn[5] == 1 )
	OurSpool(_wnrel)
Endif
MS_FLUSH()
Return( .T. )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fa870Apl ³ Autor ³ Luis Alberto          ³ Data ³ 11/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao relatorio  Aplicacao                             ³±±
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
Static FUNCTION FA870Apl(_lEnd,_wnRel,_cString,_cNomeProg)

LOCAL _cbtxt    := Space(10)
LOCAL _cbcont   := 0
LOCAL _cChave   := " "

PRIVATE _nLi       := 99
PRIVATE _nSaldoPr := 0


_cbtxt 	:= Space(10)
_cbcont	:= 0


dbSelectArea("SEH")
SetRegua(LastRec())
dbSetOrder(1)
dbSeek(xFilial("SEH"))

While ( !Eof() .And. SEH->EH_FILIAL == xFilial("SEH") )
	
	If ( _lEnd )
		@PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")  //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	If ( SEH->EH_BANCO >= MV_PAR03 .And. SEH->EH_BANCO <= MV_PAR04 ) .And. SEH->EH_APLEMP == "APL" .AND. SEH->EH_NUMERO >= MV_PAR05 .AND. SEH->EH_NUMERO <= MV_PAR06
		
		// Verificar se a aplicacao tem movimento no periodo informado
		_cChave1:= SEH->EH_NUMERO+SEH->EH_REVISAO
		_lProc := .f.
		
		dbSelectArea("SEI")
		dbSetOrder(1) // EI_NUMERO+EI_REVISAO+EI_SEQ
		dbSeek(xFilial("SEI")+"APL"+_cChave1,.T.)
		
		While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEI") .And.;
			SEI->EI_NUMERO+SEI->EI_REVISAO == _cChave1 .And.;
			SEI->EI_APLEMP == "APL" )
			If SEI->EI_DATA >= MV_PAR01 .AND. SEI->EI_DATA <= MV_PAR02
				_lProc := .t.
				exit
			Endif
			dbskip()
		Enddo
		
		
		If _lProc
			
			If SEH->EH_MOEDA == 1 .OR. SEH->EH_MOEDA == 5
				//			_nSaldoPr := SEH->EH_VALOR
				_nSalPrIni := SEH->EH_VALOR
				_nSalPrFin := SEH->EH_VALOR
				_nSalFinUs := xMoeda(_nSalPrIni,1,6,SEH->EH_DATA)
				_nSalIniUs := xMoeda(_nSalPrFin,1,6,SEH->EH_DATA)
			Else
				//			_nSaldoPr := xMoeda(SEH->EH_VALOR,SEH->EH_MOEDA,1,SEH->EH_DATA)
				_nSalPrIni:= xMoeda(SEH->EH_VALOR,SEH->EH_MOEDA,1,SEH->EH_DATA)
				_nSalPrFin:= xMoeda(SEH->EH_VALOR,SEH->EH_MOEDA,1,SEH->EH_DATA)
			Endif
			
			If ( _nLi > 56 ) .or. _cChave <> SEH->EH_NUMERO+SEH->EH_REVISAO
				impcabec()
				_nLi++
			EndIf
			
			If SEH->EH_DATA >= MV_PAR01 .AND. SEH->EH_DATA <= MV_PAR02
				@ _nLi,000 PSAY "|"
				@ _nLi,001 PSAY SEH->EH_DATA
				*--------------------------------------------------------------* 
				*  Alterado por Luis Alberto - 21/03/2007                      *
				*--------------------------------------------------------------*
				*--------------------------------------------------------------* 
				*  Alterado por Luis Alberto - 02/06/2009     *
				*  Projeto protheus 10.1.3                          *
				*--------------------------------------------------------------*
 				_nMoeda:=GetAdvFVal("SM2","M2_MOEDA2",SEH->EH_DATA,1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
// 				@ _nLi,009 PSAY Posicione("SM2",1,SEH->EH_DATA,"M2_MOEDA2")   Picture Tm(SM2->M2_MOEDA2,07,4)
 				@ _nLi,009 PSAY _nMoeda   Picture Tm(SM2->M2_MOEDA2,07,4)
				*--------------------------------------------------------------* 
 				_nMoeda:=GetAdvFVal("SM2","M2_MOEDA5",SEH->EH_DATA,1,0)     
//				@ _nLi,017 PSAY Posicione("SM2",1,SEH->EH_DATA,"M2_MOEDA5")   Picture Tm(SM2->M2_MOEDA5,08,5)
				@ _nLi,017 PSAY _nMoeda   Picture Tm(SM2->M2_MOEDA5,08,5)
				@ _nLi,026 PSAY _nSalPrIni   Picture Tm(_nSalPrIni,14,2)
				@ _nLi,118 PSAY _nSalPrFin   Picture Tm(_nSalPrFin,14,2)
				@ _nLi,134 PSAY "|"
				
				@ _nLi,135 PSAY _nSalIniUs        Picture Tm(_nSalIniUs,13,2)
				@ _nLi,206 PSAY _nSalFinUs        Picture Tm(_nSalIniUs,13,2)
				@ _nLi,220 PSAY "|"
				_nLi++
			Endif
			_nSalPrIni := 0
			_nSalJrIni := 0
			_nSalFinIni:= 0
			
			_cChave:= SEH->EH_NUMERO+SEH->EH_REVISAO
			dbSelectArea("SEI")
			dbSetOrder(1) // EI_NUMERO+EI_REVISAO+EI_SEQ
			
			dbSeek(xFilial("SEI")+"APL"+_cChave,.T.)
			
			While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEI") .And.;
				SEI->EI_NUMERO+SEI->EI_REVISAO == _cChave .And.;
				SEI->EI_APLEMP == "APL" )
				If SEI->EI_STATUS =='C'  // Incluido por Alberto 01/03/07
					dbskip()
					Loop
				Endif
				_cSeq := SEI->EI_SEQ
				_dData:= SEI->EI_DATA
				_nValor1 :=0
				_nValor1US := 0
				_nValor2 :=0
				_nValor3 :=0
				_nValor4 :=0
				_nValor4US := 0
				_nSalIniUs := _nSalFinUs
				_nSalPrIni := _nSalPrFin
				_nIniUsAtu := xMoeda(_nSalPrIni,1,6,SEI->EI_DATA)
				_nTransl   :=  _nIniUsAtu -_nSalIniUs
				
				While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEI") .And.;
					SEI->EI_NUMERO+SEI->EI_REVISAO == _cChave .And.;
					SEI->EI_APLEMP == "APL" .And.;
					SEI->EI_SEQ == _cSeq )
					If SEI->EI_STATUS =='C'
						dbskip()
						Loop
					Endif
					Do Case
						Case SEI->EI_MOTBX == "APR" .AND. SubStr(SEI->EI_TIPODOC,1,1) =="J"  // Juros Aprop.
							_nValor1 += SEI->EI_VALOR
							_nValor1US := xMoeda(_nValor1,1,6,SEI->EI_DATA)
						Case SEI->EI_MOTBX == "NOR" .AND. SubStr(SEI->EI_TIPODOC,1,2) $"I1"  // IR Resgate
							_nValor2 += SEI->EI_VALOR
						Case SEI->EI_MOTBX == "NOR" .AND. SUBSTR(SEI->EI_TIPODOC,1,2) $"I2"  // IOF Resgate
							_nValor3 += SEI->EI_VALOR
						Case SEI->EI_MOTBX == "NOR" .AND. SUBSTR(SEI->EI_TIPODOC,1,2) $"RG"  // Resgate principal
							_nValor4 += SEI->EI_VALOR
							_nValor4US := xMoeda(_nValor4,1,6,SEI->EI_DATA)
					EndCase
					dbSkip()
				Enddo
				
				
				_nCusto    := _nTransl + _nValor1US
				_nSalFinUs := _nSalIniUs - _nValor4US + _nValor1US + _nTransl
				_nSaldoPr  := _nSalPrIni + _nValor2
				_nSalPrFin := _nSalPrIni - _nValor4  + _nValor1
				
				
				If _dData >= mv_par01 .and. _dData <= mv_par02 // Imprime apenas o periodo desejado
					@ _nLi,000 PSAY "|"
					@ _nLi,001 PSAY _dData
	 				_nMoeda:=GetAdvFVal("SM2","M2_MOEDA2",_dData,1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
//					@ _nLi,009 PSAY Posicione("SM2",1,DTOS(_dData),"M2_MOEDA2")    Picture Tm(SM2->M2_MOEDA2,07,4)
					@ _nLi,009 PSAY _nMoeda    Picture Tm(SM2->M2_MOEDA2,07,4)
	 				_nMoeda:=GetAdvFVal("SM2","M2_MOEDA5",_dData,1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
//					@ _nLi,017 PSAY Posicione("SM2",1,DTOS(_dData),"M2_MOEDA5")    Picture Tm(SM2->M2_MOEDA5,08,5)
					@ _nLi,017 PSAY _nMoeda    Picture Tm(SM2->M2_MOEDA5,08,5)
					@ _nLi,026 PSAY _nSalPrIni          					 Picture Tm(_nSalPrIni,14,2)
					@ _nLi,043 PSAY _nValor4            					 Picture Tm(_nValor4,14,2)
					@ _nLi,057 PSAY _nValor3            					 Picture Tm(_nValor3,14,2)
					@ _nLi,072 PSAY _nValor2            					 Picture Tm(_nValor2,14,2)
					@ _nLi,088 PSAY _nValor4-_nValor3-_nValor2               Picture Tm(_nValor4,14,2)
					@ _nLi,103 PSAY _nValor1 					             Picture Tm(_nValor1,14,2)
					@ _nLi,118 PSAY _nSalPrFin        						 Picture Tm(_nSalPrFin,14,2)
					
					@ _nLi,134 PSAY "|"
					
					@ _nLi,135 PSAY _nSalIniUS          Picture Tm(_nSalPrIni,13,2)
					@ _nLi,150 PSAY _nTransl            Picture Tm(_nTransl  ,10,2)
					@ _nLi,164 PSAY _nValor4US          Picture Tm(_nSalPrIni,12,2)
					@ _nLi,178 PSAY _nValor1US          Picture Tm(_nValor1US,12,2)
					@ _nLi,192 PSAY _nCusto             Picture Tm(_nCusto   ,12,2)
					@ _nLi,206 PSAY _nSalFinUS          Picture Tm(_nSalPrIni,13,2)
					@ _nLi,220 PSAY "|"
					_nLi++
				Endif
				
				//				dbSkip()
				
			Enddo
			@ _nLI,001 PSAY Replicate("-",_nlimite)
		Endif
	EndIf
	dbSelectArea("SEH")
	dbSkip()
	IncRegua()
EndDo
dbSelectArea("SEH")
dbSetOrder(1)
dbClearFilter()
Set Device To Screen
Set Printer To
dbCommitAll()
If ( aReturn[5] == 1 )
	OurSpool(_wnrel)
Endif
MS_FLUSH()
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


If mv_par07 == 1   // Emprestimo
	@ 01,080 PSAY (" C O N T R O L E   D E   E M P R E S T I M O")
	@ 02,001 PSAY SM0->M0_NOMECOM
	
	@ 04,001 PSAY "Emprestimo     :"
	@ 04,017 PSAY SEH->EH_NUMERO      Picture PesqPict("SEH","EH_NUMERO")
	@ 04,040 PSAY "Tipo                :"
	@ 04,061 PSAY SEH->EH_TIPO
	IF SEH->EH_MOEDA == 6
		@ 04,090 PSAY "R$/US$ :"
		_nMoeda:=GetAdvFVal("SM2","M2_MOEDA6",DTOS(MV_PAR01),1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
//		@ 04,100 PSAY Posicione("SM2",1,DTOS(MV_PAR01),"M2_MOEDA6")   Picture PesqPict("SM2","M2_MOEDA6")
		@ 04,100 PSAY _nMoeda   Picture PesqPict("SM2","M2_MOEDA6")
	Else
		@ 04,090 PSAY "R$/EURO:"
		_nMoeda:=GetAdvFVal("SM2","M2_MOEDA7",DTOS(MV_PAR01),1,0)     // Alberto - 02/06/09 - Projeto Protheus 10.1.3
//		@ 04,100 PSAY Posicione("SM2",1,DTOS(MV_PAR01),"M2_MOEDA7")   Picture PesqPict("SM2","M2_MOEDA7")
		@ 04,100 PSAY _nMoeda   Picture PesqPict("SM2","M2_MOEDA7")
	Endif
	
	@ 05,001 PSAY "Banco          :"
	@ 05,017 PSAY SEH->EH_NBANCO      Picture PesqPict("SEH","EH_NBANCO")
	@ 05,040 PSAY "Valor captado em R$ :"
	@ 05,061 PSAY _nSaldoPr   Picture PesqPict("SEH","EH_A_VLCP")
	IF SEH->EH_MOEDA == 6
		@ 05,090 PSAY "                              DÓLAR          R$       Variacao Cambial"
		//                                     999,999,999.99  999,999,999.99  999,999,999.99
	Else
		@ 05,090 PSAY "                              EURO           R$       Variacao Cambial"
		//                                     999,999,999.99  999,999,999.99  999,999,999.99
	Endif
	
	@ 06,001 PSAY "Data Emprestimo:"
	@ 06,017 PSAY SEH->EH_DATA        Picture PesqPict("SEH","EH_DATA")
	IF SEH->EH_MOEDA == 6
		@ 06,040 PSAY "Valor captado em US$:"
	Else
		@ 06,040 PSAY "Valor captado em EURO:"
	Endif
	If SEH->EH_MOEDA <> 1
		@ 06,061 PSAY SEH->EH_VALOR   Picture PesqPict("SEH","EH_VALOR")
	Endif
	@ 06,090 PSAY "Principal em aberto: "
	
	@ 06,112 PSAY SEH->EH_SALDO       Picture PesqPict("SEH","EH_SALDO")
	_nSaldRea1:= xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1,SEH->EH_DATA)
	_nSaldRea2:= xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1,MV_PAR01)
	_nVariacao := _nSaldRea1 - _nSaldRea2
	@ 06,129 PSAY _nSaldRea2         Picture PesqPict("SEH","EH_VLCRUZ")
	@ 06,145 PSAY _nVariacao          Picture PesqPict("SEH","EH_VLCRUZ")
	
	
	@ 07,001 PSAY "Taxa           :"
	@ 07,017 PSAY SEH->EH_TAXA        Picture PesqPict("SEH","EH_TAXA")
	
	
	@ 08,001 PSAY SEH->EH_A_HIST      Picture PesqPict("SEH","EH_A_HIST")
	
	
	IF SEH->EH_MOEDA == 6
		_Cabec1  := "|                                     Dólar                                        |                 Pagamento Principal                 |                            Juros                                |   Saldo Final  |"
		_Cabec2  := "|Data     US$          Principal  Juros Mes  Pgto Princ.   Pgto Juros   Saldo Final|    Principal   Pgto Princ. Var.Camb     Saldo Final |Saldo Inicial Juros no mes   Pgto Juros Var.Camb.    Saldo Final | Princ. + Juros |"
		// xx/xx/xx 99,9999  99,999,999.99 999,999.99 9,999,999.99 9,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 999,999.99 99,999,999.99  99,999,999.99 9,999,999.99 9,999,999.99 999,999.99 99,999,999.99   99,999,999.99
		////*        0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        190      200       210       220
		////*        0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Else
		_Cabec1  := "|                                     Euro                                         |                 Pagamento Principal                 |                            Juros                                |   Saldo Final  |"
		_Cabec2  := "|Data     EURO         Principal  Juros Mes  Pgto Princ.   Pgto Juros   Saldo Final|    Principal   Pgto Princ. Var.Camb     Saldo Final |Saldo Inicial Juros no mes   Pgto Juros Var.Camb.    Saldo Final | Princ. + Juros |"
		// xx/xx/xx 99,99999 99,999,999.99 999,999.99 9,999,999.99 9,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 999,999.99 99,999,999.99  99,999,999.99 9,999,999.99 9,999,999.99 999,999.99 99,999,999.99   99,999,999.99
		////*        0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        190      200       210       220
		////*        0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	Endif
	
	@ 09,001 PSAY Replicate("-",_nlimite)
	@ 10,000  PSAY _Cabec1
	@ 11,000 PSAY  _Cabec2
	@ 12,001 PSAY Replicate("-",_nlimite)
	_nli := 12
Else  // Aplicacao
	@ 01,080 PSAY (" C O N T R O L E   D E   A P L I C A Ç Ã O")
	@ 02,001 PSAY SM0->M0_NOMECOM
	
	@ 04,001 PSAY "Aplicação      :"
	@ 04,017 PSAY SEH->EH_NUMERO      Picture PesqPict("SEH","EH_NUMERO")
	@ 04,040 PSAY "Tipo                :"
	@ 04,062 PSAY SEH->EH_TIPO
	
	
	@ 05,001 PSAY "Banco          :"
	@ 05,017 PSAY SEH->EH_NBANCO      Picture PesqPict("SEH","EH_NBANCO")
	@ 05,040 PSAY "Valor aplicado em R$:"
	@ 05,061 PSAY SEH->EH_VALOR       Picture PesqPict("SEH","EH_VALOR")
	
	@ 06,001 PSAY "Data Aplicação :"
	@ 06,017 PSAY SEH->EH_DATA        Picture PesqPict("SEH","EH_DATA")
	
	
	@ 06,040 PSAY "Percentual          :"
	@ 06,062 PSAY SEH->EH_TAXA        Picture PesqPict("SEH","EH_TAXA")
	
	
	@ 07,001 PSAY SEH->EH_A_HIST      Picture PesqPict("SEH","EH_A_HIST")
	
	
	_Cabec1  := "|                                                                            Real                                                     |                                          Dolar                                      |"
	_Cabec2  := "|Data     US$      CDI      Saldo Inicial  Resgate Bruto     Resgate IOF     Resgate IR Resgate Liquido          Juros    Saldo Final |Saldo Inicial   Translation  Movimentacao     Juros US$ Custo Real US$   Saldo Final |"
	// xx/xx/xx 99,9999 99,99999 999,999,999.99  999,999,999.99 999,999,999.99 999,999,999.99  999,999,999.99 999,999,999.99 999,999,999.99  99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 999,999,999.99 99,999,999.99
	////*        0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        190      200       210       220
	////*        0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	
	@ 08,001 PSAY Replicate("-",_nlimite)
	@ 09,000  PSAY _Cabec1
	@ 10,000 PSAY  _Cabec2
	@ 11,001 PSAY Replicate("-",_nlimite)
	_nli := 12
Endif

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

PutSx1(_cPerg,"07","Tipo                          ","","","mv_ch7","N",01,0,0,"C","","   ","","","mv_par07","Emprestimo","","","","Aplicacao","","","","","","","","","","","",{"",""},{},{})


Return (_lRet)
