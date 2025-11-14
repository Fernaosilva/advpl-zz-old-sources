#Include "PROTHEUS.CH"

#DEFINE TOTSALDO	1
#DEFINE TOTJUROS	2
#DEFINE TOTIOF		3
#DEFINE TOTIR		4
#DEFINE TOTAPL		5
#DEFINE TOTARESG	6
#DEFINE DECIMALDECALCULO 12

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ALUFIN04 ³ Autor ³ Luis Alberto          ³ Data ³ 05/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao relatorio de Aplicacoes Financeiras   			  ³±±
±±³          ³ (baseado no FINR820)                             		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Finr820()									        	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR820													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function ALUFIN04  

LOCAL _lEnd     	:= .T.
LOCAL _wnrel    	:= "ALUFIN04"
LOCAL _cString	:="SEH"
LOCAL _cDesc1	:= OemToAnsi("Este programa tem como objetivo imprimir o valor atualizado das ")  //
LOCAL _cDesc2	:= OemToAnsi("aplicacoes financeiras, conforme os parametros solicitados. ")  //
LOCAL _cDesc3	:= ""
LOCAL _aOrdem   	:= {}
Local _aAplic 	:= {}
Local _nBaixa    := 0
Local _nResgate  := 0
Local _nJuros    := 0

PRIVATE _cPerg		:= "FIR82A"
PRIVATE _NomeProg	:= "ALUFIN04"
PRIVATE _cTitulo 	:= OemToAnsi("Demonstrativo de Aplicacoes")  //
PRIVATE _cabec1
PRIVATE _cabec2
PRIVATE _cTamanho	:= "G"
PRIVATE _nLimite 	:= 220
PRIVATE m_pag  	:= 1
PRIVATE _nLastKey	:= 0
PRIVATE aReturn	:= { OemToAnsi("Zebrado"), 1,OemToAnsi("Administracao"), 2, 2, 1, "",1 }  //###
PRIVATE _aFator  :={}


PutSx1(_cPerg,"01","Data de Referencia            ","","","mv_ch1","D",08,0,0,"G","","   ","","","mv_par01","","","","","","","","","","","","","","","","",{"Informe a Data de Referencia",""},{},{})
PutSx1(_cPerg,"02","Considera Resgate             ","","","mv_ch2","N",01,0,0,"C","","   ","","","mv_par02","Sim","","","","Não","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"03","Banco de                      ","","","mv_ch3","C",03,0,0,"G","","SA6","","","mv_par03","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"04","Banco ate                     ","","","mv_ch4","C",03,0,0,"G","","SA6","","","mv_par04","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"05","Moeda                         ","","","mv_ch5","N",01,0,0,"C","","   ","","","mv_par05","Moeda1","","","","Moeda 2","","","Moeda 3","","","Moeda 4","","","Moeda 5","","",{"",""},{},{})
PutSx1(_cPerg,"06","Outras moedas                 ","","","mv_ch6","N",01,0,0,"C","","   ","","","mv_par06","Converter","","","","Não Imprimir","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"07","Considera IOF                 ","","","mv_ch7","N",01,0,0,"C","","   ","","","mv_par07","Sim","","","","Não","","","","","","","","","","","",{"",""},{},{})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros								  ³
//³ mv_par01				// Data de Referencia ?                  ³
//³ mv_par02				// Considera Resgate  ?  Sim Nao         ³
//³ mv_par03            // Banco de           ?                  ³
//³ mv_par04            // Banco Ate          ?                  ³
//³ mv_par05            // Moeda              ? Moeda1/2/3/4/5   ³
//³ mv_par06            // Otras Monedas      ? Converter / No Imrpimir ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
RptStatus({|_lEnd| Fa820Imp(@_lEnd,_wnRel,_cString,_NomeProg,_aAplic)},_cTitulo)
Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Fa820Imp ³ Autor ³ Eduardo Riera         ³ Data ³ 03/04/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao relatorio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA820Imp(lEnd,wnRel,cString)										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Parametro 1 - lEnd	 - A‡Æo do CodeBlock 					  ³±±
±±³			 ³ Parametro 2 - wnRel	 - T¡tulo do relat¢rio					  ³±±
±±³			 ³ Parametro 3 - cString - Mensagem 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINR820																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FUNCTION FA820Imp(_lEnd,_wnRel,_cString,_NomeProg,_aAplic)

LOCAL _cbtxt 	:= Space(10)
LOCAL _cbcont	:= 0
LOCAL _nLi       := 99
LOCAL _aCalculo := {}
LOCAL _nVlrApl  := 0
LOCAL _nVlrImp  := 0
LOCAL _nVlrJur  := 0
LOCAL _aTotal   := { 0,0,0,0,0,0 }
LOCAL _lResgate := If ( MV_PAR02==1 , .T. , .F. )
Local _cAplCotas   := GetMv("MV_APLCAL4")
Local _nAscan
Local _nDias

_Cabec1  := "                                                Dados da Aplicacao                                                                             Valores"
_Cabec2  := "Numero    Instituicao          Mod Dt.Aplic   Dt.Resg.         Principal Cota Util. Apl     Cota Atual    Rend. Bruto       Perc. Taxa IOF    Valor IOF   Taxa IR        Valor IR     Resgate na data    Resgate Liquido"
_cbtxt 	:= Space(10)
_cbcont	:= 0

dbSelectArea("SEH")
SetRegua(LastRec())
dbSetOrder(1)
dbSeek(xFilial("SEH"))

While ( !Eof() .And. SEH->EH_FILIAL == xFilial("SEH") )
	
	If ( _lEnd )
		@PROW()+1,001 PSAY OemToAnsi("CANCELADO PELO OPERADOR")  //
		Exit
	EndIf
	If ( _nLi > 56 )
		_nLi := cabec(_cTitulo,_Cabec1,_Cabec2,_NomeProg,_cTamanho,GetMv("MV_COMP"))
		_nLi++
	EndIf
	IF MV_PAR06==2 .AND. MV_PAR05<>SEH->EH_MOEDA
		dbSelectArea("SEH")
		IncRegua()
		DBSKIP()
		LOOP
	Endif	
	
	DbSelectArea("SE9")
	DbSetOrder(1)
	dbSeek(xFilial()+SEH->EH_CONTRAT+SEH->EH_BCOCONT+SEH->EH_AGECONT)
	
	DbSelectArea("SEH")
	
	If ( SEH->EH_BANCO >= MV_PAR03 .And. SEH->EH_BANCO <= MV_PAR04 ) .And. SEH->EH_APLEMP == "APL"
		If !SEH->EH_TIPO $ _cAplCotas
            // Compoe o saldo desconsiderando os resgates na data base
            _nBaixa   := 0
            _nResgate := 0
            _nJuros   := 0
            Dbselectarea("SEI")
            Dbsetorder(1)
            Dbseek(xFilial("SEI")+"APL"+SEH->EH_NUMERO)
            Do While !eof() .and. xFilial("SEI")+"APL"+SEH->EH_NUMERO == SEI->EI_FILIAL+"APL"+SEI->EI_NUMERO
               If SEH->EH_SALDO > 0  
	               If EI_DTDIGIT == MV_PAR01 .AND. EI_TIPODOC =="BP" .AND. EI_STATUS <>"C" 
	                  _nBaixa += EI_VALOR
	               Endif
               Else
	               If EI_DTDIGIT == MV_PAR01 .AND. EI_TIPODOC =="RG" .AND. EI_STATUS <>"C" 
	                  _nBaixa += EI_VALOR
	               Endif
               Endif
               If EI_DTDIGIT == MV_PAR01 .AND. EI_TIPODOC =="RG" .AND. EI_STATUS <>"C" 
                  _nResgate += EI_VALOR
               Endif
               If EI_DTDIGIT == MV_PAR01 .AND. EI_TIPODOC =="JR" .AND. EI_STATUS <>"C" .AND. EI_MOTBX="APR"
                  _nJuros += EI_VALOR
               Endif
               dbskip()
            Enddo 
			_aCalculo	:= Fa171CalcA(MV_PAR01,SEH->EH_SALDO+_nBaixa,_lResgate)
		Else
			_aCalculo := {0,0,0,0,0,0}
			DbSelectArea("SE0")
			MsSeek(xFilial("SE0")+SE9->(E9_BANCO+E9_AGENCIA+E9_CONTA+E9_NUMERO))
			Aadd(_aAplic,{	SEH->EH_CONTRAT,SEH->EH_BCOCONT,SEH->EH_AGECONT,;
								Transform(SEH->EH_SALDO,"@E 999,999,999.99"),;
								Transform(SE9->E9_VLRCOTA,PesqPict("SE9","E9_VLRCOTA",18)),;
								SE0->E0_VALOR})
			DbSelectArea("SEH")
			_nAscan := Ascan(_aAplic, {|e|	e[1] == SEH->EH_CONTRAT .And.;
												   e[2] == SEH->EH_BCOCONT .And.;
												   e[3] == SEH->EH_AGECONT})
			If _nAscan > 0
				_aCalculo	:=	Fa171CalcA(MV_PAR01,SEH->EH_SLDCOTA,,,,SEH->EH_VLRCOTA,_aAplic[_nAscan][6],(SEH->EH_SLDCOTA * _aAplic[_nAscan][6]))
			Endif	
		EndIf		
		
		_nVlrApl		:= xMoeda(_aCalculo[1],1,MV_PAR05)
		_nVlrIr		:= xMoeda(_aCalculo[2],1,MV_PAR05)
        If mv_par07 == 1 // Considera IOF 
			_nVlrIof		:= xMoeda(_aCalculo[3],1,MV_PAR05)
			_nVlrImp		:= _aCalculo[2]+_aCalculo[3]+_aCalculo[4]
        Else
			_nVlrIof		:= 0
			_nVlrImp		:= _aCalculo[2]+_aCalculo[4]
        Endif
		_nVlrOutros	:= xMoeda(_aCalculo[4],1,MV_PAR05)
		
		_nVlrImp		:= xMoeda(_nVlrImp,1,MV_PAR05)
		_nVlrApl		-= _nVlrImp
//		_nVlrJur		:= xMoeda(_aCalculo[5],1,MV_PAR05)
		_nVlrJur		:= xMoeda(SEH->EH_VALJUR,1,MV_PAR05)
        _nVlrApl     := _nVlrApl - xMoeda(_aCalculo[5],1,MV_PAR05)+ _nVlrJur
		
		@ _nLi,000 PSAY SEH->EH_NUMERO+"/"+SEH->EH_REVISAO
		@ _nLi,010 PSAY SubStr(SEH->EH_NBANCO,1,20)
		@ _nLi,031 PSAY SEH->EH_TIPO
		@ _nLi,035 PSAY SEH->EH_DATA
		@ _nLi,046 PSAY SEH->EH_DATARES
//		@ _nLi,057 PSAY xMoeda(SEH->EH_SALDO,1,MV_PAR05) PICTURE TM(xMoeda(SEH->EH_VALOR,1,MV_PAR05),15,2)
		@ _nLi,057 PSAY xMoeda(SEH->EH_SALDO+_nBaixa,1,MV_PAR05) PICTURE TM(xMoeda(SEH->EH_VALOR,1,MV_PAR05),15,2)

		If SEH->EH_TIPO $ _cAplCotas
			@ _nLi,073 PSAY SEH->EH_VLRCOTA PICTURE TM(SEH->EH_VLRCOTA,14,6)
			If _nAscan > 0
				@ _nLi,088 PSAY _aAplic[_nAscan][6] PICTURE TM(_aAplic[_nAscan][6],14,6)
			Endif	
		EndIf
		
		@ _nLi,103 PSAY _nVlrJur         		PICTURE TM(_nVlrJur,14,2)
		@ _nLi,118 PSAY (_nVlrJur/_aCalculo[1])*100	PICTURE "@E 999.999999%"
		_nDias := dDataBase - SEH->EH_DATA
		If Empty(SEH->EH_TAXAIOF) .And. _nDias > 0 .And. _nDias < 30
			@ _nLi,132 PSAY VAL(TABELA("A0", STRZERO(_nDias,2))) PICTURE "@E 99.99%"
		Else
			@ _nLi,132 PSAY SEH->EH_TAXAIOF	PICTURE "@E 99.99%"
		Endif	
		@ _nLi,139 PSAY _nVlrIof            	PICTURE TM(_nVlrJur,12,2)
		@ _nLi,156 PSAY SEH->EH_TAXAIRF		PICTURE "@E 99.99%"
		@ _nLi,165 PSAY _nVlrIr	         	PICTURE TM(_nVlrJur,12,2)
		@ _nLi,181	PSAY _nResgate      		PICTURE TM(_nVlrApl,16,2)
		@ _nLi,200	PSAY _nVlrApl-_nResgate	PICTURE TM(_nVlrApl,16,2)
		
		_nLi++
		
		_aTotal[TOTSALDO]	+= xMoeda(SEH->EH_SALDO+_nBaixa,1,MV_PAR05)
		_aTotal[TOTJUROS]	+= _nVlrJur
		_aTotal[TOTIOF]		+= _nVlrIof
		_aTotal[TOTIR]     	+= _nVlrIr
		_aTotal[TOTARESG]	+= _nResgate
		_aTotal[TOTAPL]		+= _nVlrApl-_nResgate
		
	EndIf
	dbSelectArea("SEH")
	dbSkip()
	IncRegua()
EndDo

		
If ( 	_aTotal[TOTSALDO]+	_aTotal[TOTJUROS]+	_aTotal[TOTIOF]+_aTotal[TOTIR]+_aTotal[TOTAPL] > 0 )
	_nLi++
	@ _nLi,000 PSAY "Total Geral"  //
	@ _nLi,056 PSAY _aTotal[TOTSALDO]  	PICTURE TM(_aTotal[TOTSALDO],16,2)
	@ _nLi,101 PSAY _aTotal[TOTJUROS]   	PICTURE TM(_aTotal[TOTJUROS],16,2)
	@ _nLi,139 PSAY _aTotal[TOTIOF]		PICTURE TM(_aTotal[TOTIOF],12,2)
	@ _nLi,164 PSAY _aTotal[TOTIR]	     	PICTURE TM(_aTotal[TOTIR],13,2)
	@ _nLi,179 PSAY _aTotal[TOTARESG]		PICTURE TM(_aTotal[TOTARESG],18,2)
	@ _nLi,198 PSAY _aTotal[TOTAPL]		PICTURE TM(_aTotal[TOTAPL],18,2)

	Roda(_cbcont,_cbtxt,_cTamanho)
EndIf

_nLi := cabec(_cTitulo,_Cabec1,_Cabec2,_NomeProg,_cTamanho,GetMv("MV_COMP"))
_nLi++
_nLi++
_nLi++
@ _nLi, 10 PSAY "Data"
@ _nLi, 30 PSAY "Fator Acum."
@ _nLi, 50 PSAY "Fator Diario"
_nLi++

For n := 1 To Len(_aFator)

    @ _nLi, 10 PSAY _aFator[n][1]
    @ _nLi, 30 PSAY _aFator[n][2]
    @ _nLi, 50 PSAY _aFator[n][3]
	_nLi++
Next	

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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA171Calc ³ Autor ³ Eduardo Riera         ³      ³ 01/04/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula o Valor Atual da Aplicacao/Emprestimo Financeiro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Fa171Calc( dDtSaldo,nSaldo )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ Deve estar posicionado no SEH                              ³±±
±±³          ³ ExpD1 : Data do Saldo                                      ³±±
±±³          ³ ExpN2 : Moeda do Saldo                                     ³±±
±±³          ³ ExpL3 : Considera data de resgate                          ³±±
±±³          ³ ExpN3 : Valor da Moeda do Saldo                            ³±±
±±³          ³ ExpD5 : Ultima Apropriacao                                 ³±±
±±³          ³ ExpN4 : Valor da cota anterior                             ³±±
±±³          ³ ExpN5 : Valor da cota atual                                ³±±
±±³          ³ ExpN6 : Valor do resgate                                   ³±±
±±³          ³ ExpL1 : Por Filial/Empresa                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Valor atualizado da Aplicacao/Emprestimo Financeiro        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA171                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Fa171CalcA(	_dDtSaldo,_nSaldo,_lResgate,_nVlMoeda,_dUltApr,_nCotaAnt,_nCotaAtu,;
					_nVlResgat, _lFilial, _lDeduzIR)

LOCAL _aRetorno := {}
LOCAL _aAglutina:= {}
LOCAL _aArea    := { Alias() , IndexOrd() , Recno() }
LOCAL _aAreaSEH := { SEH->(IndexOrd()) , SEH->(Recno()) }
LOCAL _cNumero  := SEH->EH_NUMERO
Local _nCntFor  := 0
Local _nCntFor2 := 0
Local _nMaxFor  := 0

DEFAULT _lFilial	:= .T.
DEFAULT _lDeduzIR	:= .T.

_nCotaAnt		:= Iif(_nCotaAnt==Nil,0,_nCotaAnt)
_nCotaAtu		:= Iif(_nCotaAtu==Nil,0,_nCotaAtu)
_nVlResgat		:= Iif(_nVlResgat==Nil,0,_nVlResgat)
dbSelectArea("SEH")

If _lFilial
	dbSetOrder(1)
	If ( SEH->EH_REVISAO !="01" )
		dbSeek(xFilial("SEH")+SEH->EH_NUMERO)
	EndIf
Endif

While ( !Eof() .And. If(_lFilial, xFilial() == SEH->EH_FILIAL, .T.) .And.;
		SEH->EH_NUMERO == _cNumero )
	If ( SEH->EH_APLEMP == "APL" )
		_aAglutina := Fa171CalApA(_dDtSaldo,_nSaldo,_lResgate,_nVlMoeda,_dUltApr,_nCotaAnt,;
								 _nCotaAtu,_nVlResgat,, _lFilial,,_lDeduzIR)
	Else
		_aAglutina := Fa171CalEp(_dDtSaldo,_nSaldo,_lResgate,_nVlMoeda,_dUltApr,_lFilial)
	EndIf
	If ( !Empty(_aRetorno) )
		_nMaxFor := Len(_aAGlutina)
		For _nCntFor := 1 To _nMaxFor
			If ( SEH->EH_APLEMP == "EMP" )
				For _nCntFor2 := 1 To Len(_aAGlutina[_nCntFor])
					_aRetorno[_nCntFor][_nCntFor2] += _aAglutina[_nCntFor][_nCntFor2]
				Next	
			Else
				_aRetorno[_nCntFor] += _aAglutina[_nCntFor]
			Endif	
		Next _nMaxFor
	Else
		_aRetorno := _aAglutina
	EndIf
	dbSelectArea("SEH")
	dbSkip()
EndDo
dbSelectArea("SEH")
dbSetOrder(_aAreaSEH[1])
dbGoto(_aAreaSEH[2])

dbSelectArea(_aArea[1])
dbSetOrder(_aArea[2])
dbGoto(_aArea[3])

Return ( _aRetorno )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA171CalAp³ Autor ³ Eduardo Riera         ³      ³ 30/03/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula o Valor da Aplicacao Financeira                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Fa171CalAp( dDtSaldo,nSaldo )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ Deve estar posicionado no SEH                              ³±±
±±³          ³ ExpD1 : Data do Saldo                                      ³±±
±±³          ³ ExpN2 : Moeda do Saldo                                     ³±±
±±³          ³ ExpL3 : Considera data de resgate                          ³±±
±±³          ³ ExpN4 : Taxa da moeda a ser considerada                    ³±±
±±³          ³ ExpD5 : Data da Ultima apropriacao                         ³±±
±±³          ³ ExpN6 : Valor da Ultima cota registrada                    ³±±
±±³          ³ ExpL4 : Por Filial/Empresa                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Valor atualizado da Aplicacao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA171                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fa171CalApA(_dDtSaldo,_nSaldo,_lResgate,_nVlMoeda,_dUltApr,_nCotaAnt,_nCotaAtu,;
							_nVlResgat,_nVlrCota,_lFilial,_nTaxa,_lDeduzIR)
LOCAL _aArea			:= GetArea()
LOCAL _dDtCalcul	:= DataValida(SEH->EH_DATA,.T.)
LOCAL _nPosMoeda		:= SM2->(FieldPos("M2_MOEDA"+AllTrim(Str(SEH->EH_MOEDA,2))))
LOCAL _nFatorDia		:= 1 // Rentabilidade no Dia
LOCAL _nFatorAtu		:= 1 // Rentabilidade atual
LOCAL _nVlrAplAt	:= 0 // Valor da Aplicacao no Mes
LOCAL _nJurAplAt	:= 0 // Juros da Aplicacao no Mes
LOCAL _nIrfAplAt	:= 0 // I.R.  da Aplicacao no Mes
Local _nIofAplAt  := 0 // IOF sobre os rendimentos da aplicação
LOCAL _nProporca	:= 0
Local _dData			:= Ctod("")
Local _nAjVarCab		:= GetMv("MV_APLVCAB")
Local _nUltCota		:= 0
Local _nRdBruto                  // Redimento bruto
Local _nIRRdBrut                // Ir sobre o rendimento bruto
Local _nVlLiquid                // Valor liquido subtraindo o Ir sobre o rendimento bruto
Local _nDelta                    // Aliquota apurado entre os valores das cotas
Local _nBaseCalc                 // Base de calculo para o valor do Ir
Local _nResgBrut                // Resgate bruto
Local _nSldAplic				// Saldo a ser aplicado
Local _nDias		:= 0
Local _cTabIof		:= "A0"
Local _cFilAp  		:= If(_lFilial, xFilial(), SEH->EH_FILIAL)
Local _nTaxaSEI		:= 0

Local _nValorCot	:= 0 // Valor em cotas 
Local _nValorRea	:= 0 // Valor em Reais
Local _nRendimen	:= 0 // Valor do rendimento proporcional ao resgate
Local _dDtCota
Local _nRdMes		:= 0

DEFAULT _nVlrCota	:= 0
DEFAULT _nTaxa		:= SEH->EH_TAXA
DEFAULT _lDeduzIR	:= .T.

_nCotaAnt	:= Iif(_nCotaAnt==Nil,0,_nCotaAnt)
_nCotaAtu	:= Iif(_nCotaAtu==Nil,0,_nCotaAtu)
_nVlMoeda  := If(_nVlMoeda==Nil,0,_nVlMoeda)
_nVlResgat	:= Iif(_nVlResgat==Nil,0,_nVlResgat)
_nRdBruto	:= 0
_nIRRdBrut	:= 0
_nVlLiquid	:= 0
_nDelta		:= 0
_nBaseCalc	:= 0
_nResgBrut	:= 0
_nSldAplic  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a data de Ultima apropriacao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( _dUltApr != Nil )
	DbSelectArea("SEI")
	DbSetOrder(1)
	DbSeek(_cFilAP+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO)
	While ( !Eof() .And. SEI->EI_FILIAL == _cFilAP .And.;
				SEI->EI_APLEMP == SEH->EH_APLEMP .And.;
				SEI->EI_NUMERO == SEH->EH_NUMERO .And.;
				SEI->EI_REVISAO== SEH->EH_REVISAO )
		If ( SEI->EI_DATA <= _dUltApr .And. SEI->EI_STATUS!="C" )
			_dData := Max(_dData,SEI->EI_DATA)
			_nTaxaSEI	:= SEI->EI_TAXA
			_nUltCota := SEI->EI_VLRQTA
		EndIf		
		dbSelectArea("SEI")
		dbSkip()
	EndDo
	If ( Empty(_dData) )
		_dData := _dDtCalcul
	Else
		_nSaldo := Fa171CalAp(_dData,SEH->EH_SALDO,,,,,,,, _lFilial,_nTaxaSEI)[1]
	EndIf
EndIf

_dUltApr := If(Empty(_dData),_dUltApr,_dData)
_dDtCalcul := If(Empty(_dUltApr),_dDtCalcul,_dUltApr)
_dDtSaldo := If(Empty(_dDtSaldo),dDataBase,_dDtSaldo)
_nSaldo   := If(Empty(_nSaldo ) ,SEH->EH_SALDO,_nSaldo)
_lResgate := If(_lResgate==Nil,.F.,_lResgate)

dbSelectArea("SEH")
If ( _dDtSaldo == SEH->EH_DATARES .Or.;
		(Empty(SEH->EH_DATARES) ) .Or.;
		_lResgate )
	Do Case
	Case !Empty(SEH->EH_FORMULA)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A formula deve utilizar as variaveis PRIVATES dFormula,nFormu-³
		//³ la e lFormula para calcular o multiplicador da aplicacao.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dFormula := _dDtSaldo
		nFormula := _nSaldo
		lFormula := _lResgate
		_nFatorAtu:= Formula(SEH->EH_FORMULA)
	Case SEH->EH_TIPO $ GETMV("MV_APLCAL1")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo da Aplicacao pelo CDI diario. A taxa informado refe-  ³
		//³ re-se ao %do valor do CDI que o banco paga pela aplicacao.    ³
		//³ Para uma melhor entendimento a taxa e' um percetual sobre uma ³
		//³ moeda cadastrada, sendo que o calculo e' atualizado dia a dia.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/*
		Metodologia de calculo acumulado
 
		O calculo do DI-CETIP acumulado entre datas eh efetuado atraves da seguinte formula:
		    n
		C = ä  (1+TDIk x (p / 100)), onde:
		    k-1
		    
		C -  Produtorio das taxas DI-CETIP Over com uso do percentual destacado, da data inicial (inclusive) ate a data final (exclusive), calculado com arredondamento de 8 (oito) casas decimais.
		n -  Numero total de taxas DI-CETIP Over, sendo "n" um numero inteiro.
		p -  Percentual destacado para a remuneracao, informado com 4 (quatro) casas decimais.
		TDIk- Taxa DI-CETIP Over, expressa ao dia, calculada com arredondamento de 8 (oito) casas decimais.
		
		--------------------------------------------

		Expressao de TDIk ate 31/12/1997
		
		TDIk = DIk / 3000, onde: k = 1, 2, ..., n
		 
		--------------------------------------------
		
		Expressao de TDIk a partir de 01/01/1998
		 
		TDIk = (((DIk / 100) + 1) ^(1/252)) - 1, onde: k = 1, 2, ..., n
		 
		
		DIk - Taxa DI-CETIP Over, informada com 2 (duas) casas decimais.
		
		Observacoes:
		
		1)    O fator resultante da expressao eh considerado com 16 (dezesseis) casas sem arredondamento.
		
		2)    Efetua-se o produtorio dos fatores diarios , sendo que a cada fator diario acumulado, trunca-se o resultado com 16 (dezesseis) casas decimais e 
				aplica-se o proximo fator diario, assim por diante ate o ultimo fator diario considerado.
		
		3)    Uma vez os fatores diarios estando acumulados como descrito acima, considera-se o fator resultante C com 8 (oito) decimais com arredondamento.
		*/
		While ( _dDtCalcul < _dDtSaldo )
			dbSelectArea("SM2") // Cadastro de Moedas
			dbSetOrder(1)
			dbSeek( _dDtCalcul )
			If ( Found() )
				If _dDtCalcul <= Ctod("31/12/1997") // Ate 31/12/1997 a taxa do DI era divulgada ao mes, depois a taxa comecou a ser divulgada ao ano.
					_nFatorDia := NoRound(SM2->(FieldGet(_nPosMoeda))/3000,DECIMALDECALCULO )
					_nFatorDia := _nFatorDia*SEH->EH_TAXA/100
				Else
					_nFatorDia := (SEH->EH_TAXA/100) * (((1+(SM2->(FieldGet(_nPosMoeda))/100)) ^ (1/252))-1)
				Endif	
				_nFatorDia++
				_nFatorAtu := NoRound( _nFatorAtu*_nFatorDia , DECIMALDECALCULO )
				Aadd(_aFator, {_dDtCalcul	, _nFatorAtu	, _nFatorDia})

			EndIf
			_dDtCalcul := DataValida(_dDtCalcul+1,.T.)
		EndDo
		_nFatorAtu := Round(_nFatorAtu, 8 )
		If ( _nFatorAtu == 0 )
			_nFatorAtu := 1
		EndIf
	Case SEH->EH_TIPO $ GETMV("MV_APLCAL2")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo da Aplicacao pela formula de juros composto diario    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( _dDtCalcul <= _dDtSaldo )
			_nFatorDia := NoRound(_nTaxa/100, DECIMALDECALCULO )+1
			_nFatorAtu := NoRound(_nFatorDia**((_dDtSaldo-_dDtCalcul)/360), DECIMALDECALCULO )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a Convercao Monetaria                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF ( SEH->EH_MOEDA >= 2 )
				_nFatorAtu := NoRound(_nFatorAtu/RecMoeda(DataValida(_dDtCalcul-_nAjVarCab,.F.),SEH->EH_MOEDA)*;
					RecMoeda(DataValida(_dDtSaldo-_nAjVarCab,.F.),SEH->EH_MOEDA), DECIMALDECALCULO )
			Else
				_nFatorAtu := NoRound(_nFatorAtu, DECIMALDECALCULO )
			EndIf
		Else
			_nFatorAtu := 0
		EndIf
		If ( _nFatorAtu == 0 )
			_nFatorAtu := 1
		EndIf
	Case SEH->EH_TIPO $ GETMV("MV_APLCAL3")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo da Aplicacao pela formula de juros simples mensal     ³
		//³ Dias Corridos.                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_dData := _dDtCalcul
		While ( _dData < _dDtSaldo )
			_nDias++
			_dData := _dData+1
		EndDo
		If ( _nDias > 0 )
			_nFatorDia := NoRound(_nTaxa/100, DECIMALDECALCULO )
			_nFatorAtu := NoRound(_nFatorDia/360*_nDias,DECIMALDECALCULO )+1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a Convercao Monetaria                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF ( SEH->EH_MOEDA >= 2 )
				_nFatorAtu := NoRound(_nFatorAtu/RecMoeda(DataValida(_dDtCalcul-_nAjVarCab,.F.),SEH->EH_MOEDA)*;
					RecMoeda(DataValida(_dDtSaldo-_nAjVarCab,.F.),SEH->EH_MOEDA), DECIMALDECALCULO )
			Else
				_nFatorAtu := NoRound(_nFatorAtu, DECIMALDECALCULO )
			EndIf
		Else
			_nFatorAtu := 0
		EndIf
		If ( _nFatorAtu == 0 )
			_nFatorAtu := 1
		EndIf
	OtherWise
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calculo da Aplicacao por valores fixos por cota, ou seja nao  ³
		//³ ha taxa pre-fixada. Normalmente utilizado para Fundos ou acoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SE9")
		DbSetOrder(1)
		DbSeek(_cFilAP+SEH->EH_CONTRAT+SEH->EH_BCOCONT+SEH->EH_AGECONT)

		_nProporca	:= 0
		_nFatorAtu	:= 1

	EndCase
Else
	_nFatorAtu := 1
EndIf
If SEH->EH_TIPO $ (GetMv("MV_APLCAL1")+GetMv("MV_APLCAL2")+GetMv("MV_APLCAL3"))
	_nVlrAplAt := Round(Round(_nSaldo*_nFatorAtu,TamSX3("EH_SALDO")[2]+1),TamSX3("EH_SALDO")[2])
	If ( _nVlrAplAt <= 0.01 .And. SEH->EH_GARANTE=="S" )
		 _nVlrAplAt := _nSaldo
	EndIf
	If ( _nFatorAtu != 0 )
		_nJurAplAt := _nVlrAplAt - _nSaldo
	EndIf
	If !Empty(SEH->EH_TAXAIOF) .Or. SEH->EH_TIPO $ GetMv("MV_APLCAL3")
		_nIofAplAt	:= NoRound(_nJurAplAt*SEH->EH_TAXAIOF/100,TamSX3("EH_SALDO")[2])
	Else	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula o IOF conforme a tabela cadastrada no SX5, ou a taxa de IOF cadastrada na aplicacao          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_nDias := dDataBase - SEH->EH_DATA // Data da Inclusao da Aplicacao
		If ABS(_nDias) <= 29 .AND. !EMPTY(_cTabIOF) .And. _nDias > 0
  			_nIofAplAt := NoRound((_nJurAplAt * VAL(TABELA(_cTabIof, STRZERO(_nDias,2)))/100),TamSX3("EH_SALDO")[2])
		Endif
	Endif
	_nIrfAplAt	:= NoRound((_nJurAplAt-_nIofAplAt)*SEH->EH_TAXAIRF/100,TamSX3("EH_SALDO")[2])
	_nOutAplAt	:= NoRound(_nJurAplAt*SEH->EH_IMPOSTO/100,TamSX3("EH_SALDO")[2])
	_nVlrRegAt	:= ( _nVlrAplAt-_nIrfAplAt-_nIofAplAt-_nOutAplAt )
	_nRdBruto		:= 0
	_nIRRdBrut	:= 0
	_nVlLiquid	:= 0
	_nDelta		:= 0
	_nBaseCalc	:= 0
	_nResgBrut	:= 0
	_nSldAplic  := 0
Else
	_nVlrAplAt	:= _nSaldo*_nCotaAtu
	_nDelta		:= (_nCotaAtu / _nCotaAnt) - 1
	If SEH->(FieldPos("EH_ULTPGIR")) > 0
		If Empty(SEH->EH_ULTPGIR)	// Se a data do ultimo pagto do IR estiver vazia,
											// verifica a data da ultima apropriacao
			_dDtCota := If(Empty(SEH->EH_ULTAPR),SEH->EH_DATA,SEH->EH_ULTAPR)
		Else
			_dDtCota := If(_lDeduzIR,SEH->EH_ULTPGIR,SEH->EH_ULTAPR)
		Endif	
	Else	
		_dDtCota := If(Empty(SEH->EH_ULTAPR),SEH->EH_DATA,SEH->EH_ULTAPR)
	Endif	
	// Localiza a cotacao da ultima apropriacao para calcular os
	// rendimentos desde esta data ate data atual
	SE0->(MsSeek(xFilial("SE0")+SEH->(EH_BCOCONT+EH_AGECONT+EH_CTACONT+EH_CONTRAT+Str(21001231-Val(DTOS(_dDtcota)),11))))
		
	// Calcula rendimento
	_nValorCot := _nVlResgat / _nCotaAtu // Valor em cotas referente ao resgate
	_nValorRea	:= _nValorCot * If(SE0->E0_VALOR=0,SEH->EH_VLRCOTA,SE0->E0_VALOR) // Valor em Reais atualizado
	_nRendimen := Round(_nVlResgat  - _nValorRea,2) // Rendimento
	_nRdBruto		:= _nRendimen // Rendimento Bruto do periodo
	
	_dDtCota := If(Empty(SEH->EH_ULTAPR),SEH->EH_DATA,SEH->EH_ULTAPR)
	// Localiza a cotacao da ultima apropriacao para calcular o rendimento do ultimo mes
	SE0->(MsSeek(xFilial("SE0")+SEH->(EH_BCOCONT+EH_AGECONT+EH_CTACONT+EH_CONTRAT+Str(21001231-Val(DTOS(_dDtcota)),11))))
	// Calcula rendimento
	_nValorCot := _nVlResgat / _nCotaAtu // Valor em cotas referente ao resgate
	_nValorRea	:= _nValorCot * If(SE0->E0_VALOR=0,SEH->EH_VLRCOTA,SE0->E0_VALOR) // Valor em Reais atualizado
	_nRendimen := Round(_nVlResgat  - _nValorRea,2) // Rendimento
	_nRdMes		:= _nRendimen // Rendimento Bruto do mes
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o IOF conforme a tabela cadastrada no SX5, ou a taxa de IOF cadastrada na aplicacao          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_nDias := dDataBase - SEH->EH_DATA // Data da Inclusao da Aplicacao
	If ABS(_nDias) <= 29 .AND. !EMPTY(_cTabIOF) .And. _nDias > 0
  		_nIofAplAt := (_nRdBruto * VAL(TABELA(_cTabIof, STRZERO(_nDias,2)))/100)
	Endif

	_nIRRdBrut	:= (_nRdBruto-_nIofAplAt+SEH->EH_IOFVIRT) * (SEH->EH_TAXAIRF/100)
	_nVlLiquid	:= (_nVlResgat - _nIRRdBrut)
	_nBaseCalc	:= 0

	If _nVlrAplAt <= 0.01 .And. SEH->EH_GARANTE=="S"
	   _nVlrAplAt := _nSaldo
	EndIf
	If _nCotaAtu > 0
		_nJurAplAt := _nRdBruto
	EndIf
	_nIrfAplAt	:= _nIrRdBrut
	_nResgBrut	:= _nVlResgat + _nIrfAplAt
	_nSldAplic  := _nVlrAplAt - _nResgBrut
	_nOutAplAt	:= _nJurAplAt*SEH->EH_IMPOSTO/100
	_nVlrRegAt	:= ( _nVlrAplAt-_nIrfAplAt-_nIofAplAt-_nOutAplAt )
Endif

// Restaura a area de trabalho
RestArea(_aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustar os valores para nao deixar Impostos negativos         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nIrfAplAt := If( _nIrfAplAt < 0, 0, _nIrfAplAt )
_nIofAplAt := If( _nIofAplAt < 0, 0, _nIofAplAt )
_nOutAplAt := If( _nOutAplAt < 0, 0, _nOutAplAt )
_nVlrRegAt := If( _nVlrRegAt < 0, 0, _nVlrRegAt )

Return({ _nVlrAplAt,_nIrfAplAt,_nIofAplAt,_nOutAplAt,_nJurAplAt,_nVlrRegAt,_nRdMes,_nIrRdBrut,_nVlLiquid,_nDelta,_nBaseCalc })
