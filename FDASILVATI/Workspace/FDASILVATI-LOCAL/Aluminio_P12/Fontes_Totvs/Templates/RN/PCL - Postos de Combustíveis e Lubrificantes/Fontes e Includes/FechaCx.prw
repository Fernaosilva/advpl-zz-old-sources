#INCLUDE "FechaCx.CH"
#INCLUDE "RWMAKE.CH"
#DEFINE P_TROCO            1
#DEFINE P_PAGAMENTOS       2
#DEFINE P_RECEBIMENTOS     3
#DEFINE P_SANG_DINHEIRO    4
#DEFINE P_SANG_CHEQUE      5
#DEFINE P_SANG_CARTAO      6
#DEFINE P_SANG_VALE        7
#DEFINE P_SANG_CONVENIO    8
#DEFINE P_SANG_FINANCIADO  9
#DEFINE P_SANG_DEBAUTO    10
#DEFINE P_SANG_OUTROS     11
#DEFINE P_TRANSF_ORIGEM   12
#DEFINE P_TRANSF_DESTINO  13
#DEFINE P_VEND_DINHEIRO   14
#DEFINE P_VEND_CHEQUE     15
#DEFINE P_VEND_CARTAO     16
#DEFINE P_VEND_VALE       17
#DEFINE P_VEND_CONVENIO   18
#DEFINE P_VEND_FINANCIADO 19
#DEFINE P_VEND_DEBAUTO    20
#DEFINE P_VEND_CREDITO    21
#DEFINE P_VEND_OUTROS     22
#DEFINE P_DEVOLUCAO       23
#DEFINE P_MAXDEFINE       23
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FECHACX  ³ Autor ³ Aecio                 ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Resumo do Caixa                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FECHACX()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function FechaCx()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para considerar um determinado numerario criado ³
//³  pelo cliente no campo A6_CVALE                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local oDlg , oFnt, oFnt1
Local oSaldFinal , oTotCre , oTotDeb , oNomeCxa
Local cNomeCxa := Space(30)

Local nTroco := 0
Local nTotDeb  := 0 , nTotCre  := 0
Local nSaldFinal := 0
Local aCaixa := {}  , nI := 0

PRIVATE cCaixa:="   "	, dDataMovto:=dDataBase
PRIVATE oMovVen , oMovSan
PRIVATE aDadosVen 	:= {{"",0}} , aDadosSan		:= {{"",0}}
Private tamanho     := "M"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("PCL")


@ 0.1,0.1 TO 425,580 DIALOG oDlg TITLE STR0001


@ 60 , 232 TO 85 , 288 TITLE STR0046  // sld final //"SALDO FINAL"
@ -1 , 004 TO 55 , 228
@ 180, 004 TO 201, 113
@ 180, 119 TO 201, 228

@ 05 , 7   SAY OemToAnsi(STR0006)   SIZE 60, 10 // Data do Movimento:
@ 23 , 7   SAY OemToAnsi(STR0004)   SIZE 49, 10 // &C¢digo do Caixa:
@ 41 , 7   SAY OemToAnsi(STR0005)   SIZE 49, 10 // Saldo Inicial:

@ 05 ,  67 GET dDataMovto SIZE 42, 10

@ 23 , 67  GET cCaixa F3 "23" Picture "@!";
VALID lj030Verif() .and. ;
LJ030Refresh(oDlg,cCaixa,@cNomeCxa,@nTroco,@nTotCre,@nTotDeb,;
@nSaldFinal,oMovVen,oMovSan,@aCaixa,dDataMovto) ;
SIZE 35.5, 10

@ 23 , 123 GET cNomeCxa WHEN .F. SIZE 100.6, 10
@ 41 ,  67 GET nTroco	WHEN .F. SIZE 42, 10 PICTURE "@E 999,999,999.99"

@ 60,004 LISTBOX oMovVen FIELDS ;
HEADER	OemToAnsi(STR0002),STR0047 ; // Cr‚ditos (Vendas) //"Valores"
COLSIZES 50,20 SIZE 109,115 ;
OF oDlg PIXEL

@ 60,119 LISTBOX oMovSan FIELDS ;
HEADER	OemToAnsi(STR0003),STR0047 ; // D‚bitos (Sangrias) //"Valores"
COLSIZES 50,20 SIZE 109,115 ;
OF oDlg PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen) ; oMovSan:SetArray(aDadosSan)
oMovVen:bLine := {|| {	OemToAnsi(aDadosVen[oMovVen:nAt][1]) , ;
AjustRight(aDadosVen[oMovVen:nAt][2]) } }
oMovSan:bLine := {|| {	OemToAnsi(aDadosSan[oMovSan:nAt][1]) , ;
AjustRight(aDadosSan[oMovSan:nAt][2]) } }


@ 187, 7   SAY OemToAnsi(STR0014)   SIZE 53, 10  // Total de Cr‚ditos
If cPaisLoc == "BRA"
	@ 187, 67  GET nTotCre	  WHEN .F.;
	SIZE 42, 10 PICTURE "@E 999,999,999.99"
Else
	@ 187, 67  GET nTotCre	  WHEN .F.;
	SIZE 55, 10 PICTURE PesqPict("SL1","L1_VLRTOT",16)
EndIf

@ 187, 123 SAY Oemtoansi(STR0017)   SIZE 53, 10 // Total de D‚bitos
If cPaisLoc == "BRA"
	@ 187, 182 GET nTotDeb WHEN .F.;
	SIZE 42, 10 PICTURE "@E 999,999,999.99"
Else
	@ 187, 182 GET nTotDeb WHEN .F.;
	SIZE 55, 10 PICTURE PesqPict("SL1","L1_VLRTOT",16)
EndIf

If cPaisLoc == "BRA"
	@ 70, 238 GET nSaldFinal WHEN .F. PICTURE "@E 9,999,999.99" SIZE 46, 12
Else
	@ 70, 238 GET nSaldFinal WHEN .F. PICTURE PesqPict("SL1","L1_VLRTOT",16) SIZE 46, 12
EndIf


@ 11, 232 BUTTON STR0019 SIZE 40,11 ACTION Lj030Imp(aCaixa)
@ 27, 232 BUTTON STR0020 SIZE 40,11 ACTION Close(oDlg)

ACTIVATE MSDIALOG oDlg ON INIT (oMovVen:refresh(),oMovSan:Refresh())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SL1") ; dbSetOrder(1)
Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LJ030Imp ³ Autor ³ Aecio                 ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do Fechamento do Caixa                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ030Imp(<aCaixa>)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj030Imp(aCaixa)

LOCAL cDesc1 := STR0021  // Esta opcao permite que seja impresso o Fechamento de Caixa
LOCAL cDesc2 := STR0022  // da data corrente.
LOCAL cDesc3 := ""
LOCAL cString:= "SL1"
PRIVATE cNomeProg := "FECHACX"
PRIVATE cTitulo   := STR0023  // Fechamento de Caixa
PRIVATE aReturn   := { STR0024, 1,STR0025, 2, 2, 1, "",1 } // Zebrado / Administracao
PRIVATE nLastKey  := 0
PRIVATE li:=80,m_pag:=1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Imporessao do Cabecalho e Rodape   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel   := "FECHACX"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,"",@cTitulo,cDesc1,cDesc2,cDesc3,.T.,"",.T.,Tamanho,,.T.)
If nLastKey = 27
	Return( Nil )
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return( Nil )
Endif

RptStatus({|lEnd| Lj030ImpTe(@lEnd,wnRel,cString,aCaixa)},cTitulo)

Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Lj030ImpTe³ Autor ³ Aecio                 ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do fechamento do caixa                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³Lj030ImpTe(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGALOJA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd 	- A‡Æo do Codeblock                                ³±±
±±³           ³ wnRel	- T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj030ImpTe(lEnd,WnRel,cString,aCaixa)

LOCAL l:=0 , nI := 0 , _TamVet := 0
LOCAL nTroco := 0 , nTotCredito := 0 , nTotDebito := 0 , nSaldFinal := 0

*   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
*   0         1         2         3         4         5         6         7         8         9         10        11        12        13 
*03  ----------------------------------------------------------------------------------------------------------------------------------
*04 |                                                        FECHAMENTO DO CAIXA                                                       |
*05 |----------------------------------------------------------------------------------------------------------------------------------|
*06 | Codigo : xxx - xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx				                                                           |
*07 | 																						                                           |
*08 | Data do Movimento : xx/xx/xx													                                                   |
*09 |----------------------------------------------------------------------------------------------------------------------------------|
*10 |                                                                 |                                                                |
*11 | Saldo Inicial .............................. 999,999,999,999.99 | Saldo Final ................................ 999,999,999,999.99|
*12 | 									         				      |                                                                |
*13 |----------------------------------------------------------------------------------------------------------------------------------|
*14 | 																				                                                   |
*15 | C R E D I T O S / V E N D A S............... 999,999,999,999.99 | D E B I T O S / S A N G R I A S............. 999,999,999,999.99|
*16 | 															      |						                                           |
*17 | Dinheiro ................................... 999,999,999,999.99 | Dinheiro ................................... 999,999,999,999.99|
*18 | Cheques .................................... 999,999,999,999.99 | Cheques .................................... 999,999,999,999.99|
*19 | Cartao de Credito .......................... 999,999,999,999.99 | Cartao de Credito .......................... 999,999,999,999.99|
*20 | Convenio.................................... 999,999,999,999.99 | Convenio.................................... 999,999,999,999.99|
*21 | Vales ...................................... 999,999,999,999.99 | Vales ...................................... 999,999,999,999.99|
*22 | Financiado/Outros........................... 999,999,999,999.99 | Financiado/Outros........................... 999,999,999,999.99|
*23 | Devolucoes.................................. 999,999,999,999.99 |                                                                |
*24 |----------------------------------------------------------------------------------------------------------------------------------|
*   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
*   0         1         2         3         4         5         6         7         8         9         10        11        12        13 




LoadDadosCx(aCaixa,;	// Alimenta Totalizadores / Arrays aDados...
@nTroco,@nTotCredito,@nTotDebito,;
@nSaldFinal)

@ 01,01  Psay  "----------------------------------------------------------------------------------------------------------------------------------"
@ 02,00  Psay STR0026  // | Empresa :
@ 02,12  Psay SM0->M0_NOMECOM
@ 02,131 Psay "|"
@ 03,00  Psay "|----------------------------------------------------------------------------------------------------------------------------------|"
@ 04,00  Psay STR0027  // |                         FECHAMENTO DO CAIXA                         |
@ 05,00  Psay "|----------------------------------------------------------------------------------------------------------------------------------|"
@ 06,00  Psay STR0028  // | Codigo :
@ 06,11  Psay SA6->A6_COD+"-"+SA6->A6_NOME
@ 06,131 Psay "|"
@ 07,00  Psay "|"
@ 07,131 Psay "|"
@ 08,00  Psay STR0029  // | Data do Movimento :
@ 08,22  Psay dDataMovto
@ 08,131 Psay "|"
@ 09,00  Psay "|----------------------------------------------------------------------------------------------------------------------------------|"
@ 10,00  Psay "|                                                                 |                                                                |"
@ 11,00  Psay STR0030  // | Saldo Inicial ..................................
@ 11,46  Psay nTroco picture '@E 999,999,999,999.99'
@ 11,66  Psay STR0034  // | Saldo Final ....................................
@ 11,112 Psay nSaldFinal Picture '@E 999,999,999,999.99'
@ 11,131 Psay "|"
@ 12,00  Psay "|                                                                 |                                                                |"
@ 13,00  Psay "|----------------------------------------------------------------------------------------------------------------------------------|"
@ 14,00  Psay "|                                                                 |                                                                |"
@ 15,00  Psay STR0031  // Cr‚ditos / Vendas
@ 15,46  Psay nTotCredito picture '@E 999,999,999,999.99'
@ 15,66  Psay STR0033  // Debitos / Sangrias
@ 15,112 Psay nTotDebito picture '@E 999,999,999,999.99'
@ 15,131 Psay "|"
@ 16,00  Psay "|                                                                 |                                                                |"

l:= 17

if len(aDadosVen) > len(aDadosSan)
   _TamVet := len(aDadosVen)
else                        
   _TamVet := len(aDadosSan)
endif

For nI :=1 to _TamVet
	@ l,00 Psay "| "
	if _TamVet <= len(aDadosVen)
  	  @ l,02 Psay OemToAnsi(padr(aDadosVen[nI][1]+" ",44,"."))
	  @ l,46 Psay aDadosVen[nI][2] picture '@E 999,999,999,999.99'
	endif
	@ l,66 Psay "|"
	if  _TamVet <= len(aDadosSan)
  	  @ l,68  Psay OemToAnsi(padr(aDadosSan[nI][1]+" ",44,"."))
	  @ l,112 Psay aDadosSan[nI][2] picture '@E 999,999,999,999.99'
	endif  
	@ l++,131 Psay "|"
Next

@ l,00 Psay "|----------------------------------------------------------------------------------------------------------------------------------|"

MapaReport(l)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool						              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif

Ms_Flush()

Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o    ³MovimCaixa³ Autor ³ Aécio Carneiro        ³ Data ³ 30/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Carrega array com valores totais do caixa em uma data       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³MovimCaixa(ExpC1,ExpD1) = Caixa e Data Desejada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MovimCaixa(cCaixa,dDataMovto)

Local nI:=0
Local cNumero := ""
Local aCaixa  := ARRAY( P_MAXDEFINE )

For nI:=1 to len(aCaixa)
	aCaixa[nI] := 0
Next

dDataMovto := Iif(dDataMovto=Nil,dDataBase,dDataMovto)

cCaixa := SubStr(cCaixa,1,3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura do SE5 para considerar: Sangria, Troco e Movimenta-³
//³ ‡”es banc rias.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE5") ; dbSEtOrder(1)
dbSeek(xFilial() + DTOS( dDataMovto ) + cCaixa )

While !Eof() .and. ;
	E5_FILIAL == xFilial() .and. ;
	E5_BANCO ==  cCaixa .and. ;
	E5_DATA  ==  dDataMovto
	
	IF E5_SITUACA == "C" .or. E5_MOEDA == "ES"
		// Estorno ou cancelado
		dbSkip()
		Loop
	Endif
	
	//Verifica se tem cancelamento para este titulo.
	If TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
		dbSkip()
		Loop
	EndIf
	
	If E5_TIPO $ MV_CRNEG .or. SE5->E5_VENCTO > SE5->E5_DATA	
		dbSkip()
		Loop
	Endif
	
	If E5_TIPODOC == "LJ"		// Vendas a Vista, est  contido em L1_DINHEIRO
	 	dbSkip()
	 	Loop
   	Endif
	
	IF E5_TIPODOC $ "DC/JR/MT/CM/D2/J2/M2/C2/V2/CP/TL"  //Valores de Baixas
		dbSkip()
		Loop
	Endif  

	
	If E5_TIPODOC == "TR" .and. SE5->E5_MOEDA == "TC" .and. SE5->E5_RECPAG == "R"	// => Saldo inicial
		aCaixa[P_TROCO] += E5_VALOR
		
	ElseIf E5_TIPODOC == "VL" .or. Empty(SE5->E5_TIPODOC)
		
		If E5_RECPAG == "P"
			aCaixa[P_PAGAMENTOS] += E5_VALOR
			
		ElseIf E5_RECPAG=="R"
			aCaixa[P_RECEBIMENTOS] += E5_VALOR
		Endif
		
	ElseIf E5_TIPODOC $ "SG/TR/TE" .and. SE5->E5_RECPAG == "P"
		
		If E5_MOEDA == Getmv("MV_SIMB1")
			aCaixa[P_SANG_DINHEIRO] += E5_VALOR
		ElseIf E5_MOEDA $ "C1,C2,C3,C4,C5,CH"
			aCaixa[P_SANG_CHEQUE] += E5_VALOR
		ElseIf E5_MOEDA == "CC"
			aCaixa[P_SANG_CARTAO] += E5_VALOR
		ElseIf E5_MOEDA == "VL"
			aCaixa[P_SANG_VALE] += E5_VALOR
		ElseIf E5_MOEDA == "CO"
			aCaixa[P_SANG_CONVENIO] += E5_VALOR
		ElseIf E5_MOEDA == "FI"
			aCaixa[P_SANG_FINANCIADO] += E5_VALOR
		ElseIf E5_MOEDA == "CD"
			aCaixa[P_SANG_DEBAUTO]  += E5_VALOR
		Else
			aCaixa[P_SANG_OUTROS] += E5_VALOR
		Endif
		
	ElseIf E5_TIPODOC $ "TR/TE"
		
		If E5_RECPAG == "R" .and. SE5->E5_MOEDA != "TC"	// O troco entrou como saldo inicial
			aCaixa[P_TRANSF_DESTINO] += E5_VALOR
		Endif
		
	EndIf
	
	dbSkip()
	
EndDo

dbSelectArea("SL2")
dbSetOrder(1)

dbSelectArea("SL1")
dbSetOrder(5)


dbSeek( xFilial() + cCaixa + Dtos(dDataMovto) )

While !Eof() .And. ;
	L1_FILIAL == cFilial .And. ;
	L1_OPERADO == cCaixa .And. ;
	L1_EMISSAO == dDataMovto
	
	If Empty(SL1->L1_DOC)
	 	dbSkip()
	   	Loop
   	EndIf
	
	dbSelectArea( "SL2" ) ; dbSeek( xFilial("SL2") + SL1->L1_NUM )
	dbSelectArea( "SF4" ) ; dbSeek( xFilial("SF4") + SL2->L2_TES )
	dbSelectArea( "SL1" )
	
	If SF4->F4_DUPLIC != "S"
		dbSkip()
		Loop
	Endif
	
	aCaixa[P_VEND_DINHEIRO  ] += L1_DINHEIR
	aCaixa[P_VEND_CHEQUE    ] += L1_CHEQUES
	aCaixa[P_VEND_CARTAO    ] += L1_CARTAO
	aCaixa[P_VEND_VALE      ] += L1_VALES
	aCaixa[P_VEND_CONVENIO  ] += L1_CONVENI
	aCaixa[P_VEND_FINANCIADO] += L1_FINANC
	aCaixa[P_VEND_DEBAUTO   ] += L1_VLRDEBI
	aCaixa[P_VEND_CREDITO   ] += L1_CREDITO
	aCaixa[P_VEND_OUTROS    ] += L1_OUTROS
	
	dbSelectArea( "SL1" )
	dbSkip()
	
EndDo

//
// Le o SD1 para determinar as devolu‡”es
//
DBSelectArea("SD1")
SD1->( DBSetOrder(3) )
IF SD1->( DBSeek( xFilial("SD1") + Dtos( dDataMovto ) ) )
	WHILE SD1->( !Eof() ) ;
		.And. SD1->D1_FILIAL == xFilial("SD1") ;
		.And. Dtos(dDataMovto) == Dtos(SD1->D1_EMISSAO)
		If SD1->D1_TIPO == "D" .And. SD1->D1_ORIGLAN == "LO"
			If SUBSTR(SD1->D1_NUMCQ,1,3) == cCaixa
				aCaixa[P_DEVOLUCAO] += (SD1->D1_TOTAL + SD1->D1_VALIPI - SD1->D1_VALDESC)
			EndIf
			SD1->( DBSkip() )
			Loop
		EndIf
		SD1->( DBSkip() )
		WHILE !Empty(cNumero) .And. cNumero == SD1->D1_SERIORI+SD1->D1_NFORI
			SD1->( dbSkip() )
		ENDDO
	ENDDO
ENDIF

RETURN( aCaixa )


Static Function LJ030Refresh(oDlg,cCaixa,cNomeCxa,nTroco,nTotCredito,nTotDebito,nSaldFinal,oMovVen,oMovSan,aCaixa)
IF dDataMovto == Nil
	dDataMovto := dDataBase
Endif
aCaixa := MovimCaixa(cCaixa,dDataMovto)

dbSelectArea("SA6")
dbSetOrder(1)
dbSeek(xFilial("SA6")+cCaixa,.t.)
cNomeCxa := Left(SA6->A6_NOME,30)		// Nome do Caixa

LoadDadosCx(aCaixa,;
@nTroco,@nTotCredito,@nTotDebito,;
@nSaldFinal)	// Alimenta Totalizadores / Arrays aDados...

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen) ; oMovSan:SetArray(aDadosSan)
oMovVen:bLine := {|| {	OemToAnsi(aDadosVen[oMovVen:nAt][1]) , ;
AjustRight(aDadosVen[oMovVen:nAt][2]) } }
oMovSan:bLine := {|| {	OemToAnsi(aDadosSan[oMovSan:nAt][1]) , ;
AjustRight(aDadosSan[oMovSan:nAt][2]) } }

oMovVen:refresh() ; 	oMovSan:Refresh() ; oDlg:Refresh()

Return .t.


Static Function AjustRIGHT(nValor)
Local cReturn  := Transform(nValor,"@E 999,999,999.99")
Local nTamanho := GETTextWidth(0,"999.999.999,99")
While GETTextWidth(0,cReturn) < nTamanho
	cReturn:= " "+cReturn
EndDo
Return cReturn

************** Fun‡„o que alimenta totalizadores por referˆncia e
*					vetores de Dados aDadosVen e aDadosSan a partir de
*					aCaixa recebido como parƒmetro.

Static Function LoadDadosCx(aCaixa,nTroco,nTotCredito,nTotDebito,nSaldFinal)

aDadosSan := {} ; aDadosVen := {}

nTroco   := aCaixa[P_TROCO]			// Saldo Inicial

aadd(aDadosSan,{ STR0007 ,					aCaixa[P_SANG_DINHEIRO   ]})
aadd(aDadosSan,{ STR0008 ,					aCaixa[P_SANG_CHEQUE     ]})
aadd(aDadosSan,{ STR0009 ,					aCaixa[P_SANG_CARTAO     ]})
aadd(aDadosSan,{ STR0015 ,					aCaixa[P_SANG_VALE       ]})
aadd(aDadosSan,{ STR0010 ,					aCaixa[P_SANG_CONVENIO   ]})
aadd(aDadosSan,{ STR0012 ,					aCaixa[P_SANG_FINANCIADO ]})
aadd(aDadosSan,{ STR0041 ,					aCaixa[P_SANG_DEBAUTO    ]})
aadd(aDadosSan,{ STR0042 ,					aCaixa[P_PAGAMENTOS		 ]})
aadd(aDadosSan,{ STR0043 ,					aCaixa[P_TRANSF_ORIGEM   ]})
aadd(aDadosSan,{ STR0016 ,					aCaixa[P_DEVOLUCAO       ]})
aadd(aDadosSan,{ STR0013 ,					aCaixa[P_SANG_OUTROS     ]})

nTotDebito:=aCaixa[P_SANG_DINHEIRO   ] + aCaixa[P_SANG_CHEQUE     ] + ;
aCaixa[P_SANG_CARTAO     ] + aCaixa[P_SANG_VALE       ] + ;
aCaixa[P_SANG_CONVENIO   ] + aCaixa[P_SANG_FINANCIADO ] + ;
aCaixa[P_SANG_DEBAUTO    ] + aCaixa[P_PAGAMENTOS      ] + ;
aCaixa[P_TRANSF_ORIGEM   ] + aCaixa[P_DEVOLUCAO       ] + ;
aCaixa[P_SANG_OUTROS     ]

aadd(aDadosVen,{ STR0007 ,					aCaixa[P_VEND_DINHEIRO   ]})
aadd(aDadosVen,{ STR0008 ,					aCaixa[P_VEND_CHEQUE     ]})
aadd(aDadosVen,{ STR0009 ,					aCaixa[P_VEND_CARTAO     ]})
aadd(aDadosVen,{ STR0011 ,					aCaixa[P_VEND_VALE       ]})
aadd(aDadosVen,{ STR0010 ,					aCaixa[P_VEND_CONVENIO   ]})
aadd(aDadosVen,{ STR0012 ,					aCaixa[P_VEND_FINANCIADO ]})
aadd(aDadosVen,{ STR0041 ,					aCaixa[P_VEND_DEBAUTO    ]})
aadd(aDadosVen,{ STR0045 ,					aCaixa[P_VEND_CREDITO    ]})
aadd(aDadosVen,{ STR0013 ,					aCaixa[P_VEND_OUTROS     ]})
aadd(aDadosVen,{ STR0043 ,					aCaixa[P_TRANSF_DESTINO  ]})
aadd(aDadosVen,{ STR0044 ,					aCaixa[P_RECEBIMENTOS    ]})

nTotCredito:=	aCaixa[P_VEND_DINHEIRO   ] + aCaixa[P_VEND_CHEQUE     ] + ;
aCaixa[P_VEND_CARTAO     ] + aCaixa[P_VEND_VALE       ] + ;
aCaixa[P_VEND_CONVENIO   ] + aCaixa[P_VEND_FINANCIADO ] + ;
aCaixa[P_VEND_DEBAUTO    ] + aCaixa[P_VEND_CREDITO    ] + ;
aCaixa[P_VEND_OUTROS     ] + aCaixa[P_TRANSF_DESTINO  ] + ;
aCaixa[P_RECEBIMENTOS    ]

nSaldFinal := nTroco + nTotCredito - nTotDebito
Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MapaReportº Autor ³ AECIO FLAVIO       º Data ³  17/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Program para geracao do relatorio de fechamento de caixa   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MapaReport(nLin)

Local i := 0
nLin++

Private _nTpGrupo    := ""
Private _nTotGrupo   := 0
Private _nDescProd   := ""
Private _nTotGer     := 0
Private __nFecham    :=""

Setprvt("_pos,_nTotGG,_nTam,_nTotProd")

_nTotGG := 0


// Layaout para impressao da quantidade vendita por cada bico
*   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
*   0         1         2         3         4         5         6         7         8         9         10        11        12        13 
*03 |                                  |-----------------ENCERRANTES EM LITROS---------------------|                                   |
*04 |BOMBA/PRODUTO                     |ABERTURA           |FECHAMENTO         |VENDAS             |QUANTIDADE TOTAL VENDIDA(LITROS)   |
*05 |----------------------------------|-------------------|-------------------|-------------------|-----------------------------------|
*06 |xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999999999999999.99|9999999999999999.99|9999999999999999.99|			                       |
*07 |xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999999999999999.99|9999999999999999.99|9999999999999999.99|			                       |
*08 |xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999999999999999.99|9999999999999999.99|9999999999999999.99|			                       |
*09 |xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999999999999999.99|9999999999999999.99|9999999999999999.99|			                       |
*10 |xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999999999999999.99|9999999999999999.99|9999999999999999.99|			                       |
*11 |xx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999999999999999.99|9999999999999999.99|9999999999999999.99|xxxxxxxxxxxxxxx:9999999999999999.99|
*12 |----------------------------------------------------------------------------------------------------------------------------------|
*13 |                                                                                      TOTAL BOMBAS (LITROS):   9999999999999999.99|
*14 |----------------------------------------------------------------------------------------------------------------------------------|
*   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
*   0         1         2         3         4         5         6         7         8         9         10        11        12        13 


dbSelectArea("LEF")
dbSetOrder(3)
dbSeek(xFilial("LEF")+cCaixa)


_nTPGrupo := LEF->LEF_CODPRO

@ nLin++,00 Psay STR0048 //"|                                  |-----------------ENCERRANTES EM LITROS---------------------|                                   |"
@ nLin++,00 Psay STR0049 //"|BOMBA/PRODUTO                     |ABERTURA           |FECHAMENTO         |VENDAS             |QUANTIDADE TOTAL VENDIDA(LITROS)   |"
@ nLin++,00 Psay "|----------------------------------|-------------------|-------------------|-------------------|-----------------------------------|"

While !EOF() .and. LEF->LEF_FILIAL+SUBSTR(LEF->LEF_CAIXA,1,3) == xFilial("LEF")+cCaixa
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lAbortPrint
		@nLin,00 PSAY STR0050 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	If xFilial("LEF") <> LEF->LEF_FILIAL
//		DbSkip()
//		Loop
//	Endif
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFILIAL("SB1")+LEF->LEF_CODPRO)
	                   
	@nLin,00 PSAY "|"
	@nLin,01 PSAY LEF->LEF_BICO+" "+SB1->B1_DESC
	@nLin,35 PSAY "|"
	@nLin,36 PSAY LEF->LEF_ENCANT picture '@E 99,999,999,999.9999'
	@nLin,55 PSAY "|"
	@nLin,56 PSAY LEF->LEF_ENCFEC picture '@E 99,999,999,999.9999'
	@nLin,75 PSAY "|"  
   	if (LEF->LEF_ENCFEC-LEF->LEF_ENCANT) < 0
		__nFecham:=LEF->LEF_ENCFEC
  	__nFecham:="1"+ALLTRIM(STR(__nFecham))
	@nLin,76 PSAY VAL(__nFecham) picture '@E 99,999,999,999.9999'
	@nLin,95 PSAY "|"
  	_nTotGrupo := _nTotGrupo+VAL(__nFecham)
  	else 
  	@nLin,76 PSAY (LEF->LEF_ENCFEC-LEF->LEF_ENCANT) picture '@E 99,999,999,999.9999'
	@nLin,95 PSAY "|" 
	_nTotGrupo := _nTotGrupo+(LEF->LEF_ENCFEC-LEF->LEF_ENCANT)
  	endif
	_nDescProd := SB1->B1_DESC
		
	dbSelectArea("LEF")
	dbSkip()    
	
	if LEF->LEF_CODPRO <> _nTpGrupo     // Totalizacao de cada grupo de produto em cada bico
	    @nLin,96 PSAY SubStr(_nDescProd,1,15)+":"      
		@nLin,112 PSAY _nTotGrupo picture '@E 99,999,999,999.9999'
		_nTPGrupo  := LEF->LEF_CODPRO
		_nTotGer   := _nTotGer + _nTotGrupo
		_nTotGrupo := 0
	endif    
	        
	@nLin,131 PSAY "|"
	
	nLin++ // Avanca a linha de impressao
EndDo

// Impressao do total geral de vendas em todos os bicos

@nLin,00    PSAY "|----------------------------------------------------------------------------------------------------------------------------------|"
nLin++
@nLin,00    PSAY STR0051 //"|                                                                                      TOTAL BOMBAS (LITROS):"
@nLin,112   PSAY _nTotGer picture '@E 99999999999999.9999'
@nLin++,131 PSAY "|"
@nLin,00    PSAY "|----------------------------------------------------------------------------------------------------------------------------------|"

nLin++ // Avanca a linha de impressao

Private _aGrupoCd   := {}   // Vetor para acumular o codigo do grupo de produtos vendidos
Private _aGrupoVl   := {}   // Vetor para totalizar o valor vendido do grupo

Private _aProdCd    := {}   // Vetor para acumular o codigo do produto vendido
Private _aProdQt    := {}   // Vetor para armazenar a quantidade vendida
Private _aProdVl    := {}   // Vetor para totalizar o valor vendido do produto

Private _nTotProd := 0

dbSelectArea("SL1")
dBSetOrder(5)
dbSeek(xFILIAL("SL1")+cCaixa+DTOS(dDataMovto),.T.)

DO WHILE cCaixa == SL1->L1_OPERADOR .AND.DTOS(dDataMovto)>=DTOS(SL1->L1_EMISNF);
	.AND. !EOF()
	
	dbSelectArea("SL2")
	dbSetOrder(1)
	dbseek(xFILIAL("SL2")+SL1->L1_NUM)
	DO WHILE SL1->L1_NUM == SL2->L2_NUM .AND. ! EOF()
		dbSelectArea("SB1")
		DbSetOrder(1)
		if dbSeek(xFILIAL("SB1")+SL2->L2_PRODUTO)
			_Pos := ASCAN(_aGrupoCd,SB1->B1_GRUPO)
			if _Pos == 0
				AADD(_aGrupoCd,SB1->B1_GRUPO)
				AADD(_aGrupoVl,SL2->L2_VLRITEM)
			else
				_aGrupoVl[_Pos] := _aGrupoVl[_Pos]+SL2->L2_VLRITEM
			endif
			
			if Alltrim(SB1->B1_GRUPO) <> GetMv("MV_GRPPCL")   // Se o grupo de produto for diferente do grupo 
				_Pos := ASCAN(_aProdCd,SB1->B1_COD)  // de combustiveis entao sera armasenado para ser
				if _Pos == 0                         // impresso posteriormente
					AADD(_aProdCd,SB1->B1_COD)
					AADD(_aProdVl,SL2->L2_VLRITEM)
					AADD(_aProdQt,SL2->L2_QUANT)
				else
					_aProdVl[_Pos] := _aProdVl[_Pos]+SL2->L2_VLRITEM
					_aProdQt[_Pos] := _aProdQt[_Pos]+SL2->L2_QUANT
				endif
			endif
		endif
		dbSelectArea("SL2")
		dbSetOrder(1)
		dbSkip()
	ENDDO
	
	dbSelectArea("SL1")
	dBSetOrder(5)
	dbSkip()
ENDDO

                        

// Layout para impressao dos grupos de produtos vendidos
*   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
*   0         1         2         3         4         5         6         7         8         9         10        11        12        13 
*01 |GRUPO                                        |VALOR              |GRUPO                                       |VALOR              |
*02 |---------------------------------------------|-------------------|--------------------------------------------|-------------------|
*03 |xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|
*04 |xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|
*05 |xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|
*06 |xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|
*07 |xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|
*08 |xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|      99.999.999,99|
*09 |----------------------------------------------------------------------------------------------------------------------------------|
*10 |                                                                                      TOTAL GRUPOS :              R$ 99.999.999,99|
*11 |----------------------------------------------------------------------------------------------------------------------------------|
*   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
*   0         1         2         3         4         5         6         7         8         9         10        11        12        13 

  
@nLin++,00 PSAY STR0052  //"|GRUPO                                        |VALOR              |GRUPO                                       |VALOR              |"
@nLin++,00 PSAY "|---------------------------------------------|-------------------|--------------------------------------------|-------------------|"


_nTam := LEN(_aGrupoCd)

for i:=1 to _nTam
	dbSelectArea("SBM")
	dbSetOrder(1)
	dbSeek(xFILIAL("SBM")+_aGrupoCd[i])
	@nLin,00 PSAY "|"
	@nLin,1  PSAY AllTrim(SBM->BM_DESC)
	@nLin,46 PSAY "|"
	@nLin,53 PSAY _aGrupoVl[i] Picture "@E 99,999,999.99"
	@nLin,66 PSAY "|"
	
	_nTotGG := _nTotGG + _aGrupoVl[i]

	i++
	if i<=_nTam 
		dbSelectArea("SBM")
		dbSetOrder(1)
		dbSeek(xFILIAL("SBM")+_aGrupoCd[i])
		@nLin,67  PSAY AllTrim(SBM->BM_DESC)
		@nLin,111 PSAY "|"
		@nLin,118 PSAY _aGrupoVl[i] Picture "@E 99,999,999.99"
		_nTotGG := _nTotGG + _aGrupoVl[i]
	else
		@nLin,111 PSAY "|"
	endif                 
	@nLin,131 PSAY "|"
	
	nLin++  // Avanca a linha de impressao	
next

@nLin,00  PSAY "|----------------------------------------------------------------------------------------------------------------------------------|"
nLin++
@nLin,00  PSAY STR0053 //"|                                                                                      TOTAL GRUPOS :              R$"
@nLin,118 PSAY _nTotGG Picture "@E 99,999,999.99"
@nLin,131 PSAY "|"
nLin++
@nLin,00  PSAY "|----------------------------------------------------------------------------------------------------------------------------------|"
           
nLin++

// Layout para impressao dos produtos vendidos, sendo somente impressos produtos diferentes de combustivel
*   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
*   0         1         2         3         4         5         6         7         8         9         10        11        12        13 
*01 |PRODUTO                               |QUANT.  |VALOR            |PRODUTO                               |QUANT.  |VALOR           |
*02 |--------------------------------------|--------|-----------------|--------------------------------------|--------|----------------|
*03 |xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|    99.999.999,99|xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|   99.999.999,99|
*04 |xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|    99.999.999,99|xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|   99.999.999,99|
*05 |xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|    99.999.999,99|xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|   99.999.999,99|
*06 |xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|    99.999.999,99|xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|   99.999.999,99|
*07 |xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|    99.999.999,99|xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|   99.999.999,99|
*08 |xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|    99.999.999,99|xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx|9999.999|   99.999.999,99|
*09 |----------------------------------------------------------------------------------------------------------------------------------|
*10 |                                                                                      TOTAL PRODUTOS:             R$ 99.999.999,99|
*11 |----------------------------------------------------------------------------------------------------------------------------------|
*   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
*   0         1         2         3         4         5         6         7         8         9         10        11        12        13 



@nLin++,00 PSAY STR0054  //"|PRODUTO                               |QUANT.  |VALOR            |PRODUTO                               |QUANT.  |VALOR           |"
@nLin++,00 PSAY "|--------------------------------------|--------|-----------------|--------------------------------------|--------|----------------|"


_nTam := LEN(_aProdCd)

for i:=1 to _nTam
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFILIAL("SB1")+_aProdCd[i])
	
	@nLin,0  PSAY "|"
	@nLin,1  PSAY Alltrim(_aProdCd[i])
	@nLin,8  PSAY SB1->B1_DESC
	@nLIn,39 PSAY "|"
	@nLin,40 PSAY _aProdQt[i] Picture "@E 9999.999"
	@nLin,48 PSAY "|"
	@nLin,53 PSAY _aProdVl[i] Picture "@E 99,999,999.99"
	@nLin,66 PSAY "|"
	
	_nTotProd := _nTotProd + _aProdVl[i]
	   
	i++
	
	if i<=_nTam 
   	   dbSelectArea("SB1")
	   dbSetOrder(1)
	   dbSeek(xFILIAL("SB1")+_aProdCd[i])

	   @nLin,67  PSAY Alltrim(_aProdCd[i])
	   @nLin,74  PSAY SB1->B1_DESC
	   @nLIn,105 PSAY "|"
	   @nLin,106 PSAY _aProdQt[i] Picture "@E 9999.999"
	   @nLin,114 PSAY "|"
	   @nLin,118 PSAY _aProdVl[i] Picture "@E 99,999,999.99"
	   	
	   _nTotProd := _nTotProd + _aProdVl[i]
	else                 
	   @nLIn,105 PSAY "|"
	   @nLin,114 PSAY "|"
	endif             
	
	@nLin,131 PSAY "|"
	nLin++ // Avanca a linha de impressao
next

@nLin,00  PSAY "|----------------------------------------------------------------------------------------------------------------------------------|"
nLin++
@nLin,00    PSAY STR0055 //"|                                                                                      TOTAL PRODUTOS:             R$"
@nLin,118   PSAY _nTotProd Picture "@E 99,999,999.99"
@nLin++,131 PSAY "|"
@nLin,01    PSAY "----------------------------------------------------------------------------------------------------------------------------------"

Return

