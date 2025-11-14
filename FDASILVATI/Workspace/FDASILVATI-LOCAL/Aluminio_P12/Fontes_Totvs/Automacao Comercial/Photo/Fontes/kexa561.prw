#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJC030.CH"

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

Static oSaldFinal, oTotCre, oTotDeb, oTroco

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ LOJC030	³ Autor ³ Cesar Valadao         ³ Data ³ 28/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Resumo do Caixa                      					  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LOJC030()									              			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA561  ºAutor  ³Ronaldo Ricardo     º Data ³  25/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Customizacao para Transformar esta Rotina do Padrao para o º±±
±±º          ³ KRMS.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conforme conversa com o Fernando Machima e Julio, foi retirado todo o   ³
//³ tratamento de Localizacoes, pois o LOJC031 substitui o LOJC030.         ³
//³ Cesar Valadao - 28/01/03                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function KEXA561()

Local oDlg, oFnt, oFnt2, oFnt3, oGroup

Private aCaixa, nTroco := 0, nTotCredito, nTotDebito, nSaldFinal
Private oMovVen, oMovSan
Private aDadosVen := {{"",0}}, aDadosSan := {{"",0}}
Private aSinal  := { "+", "+", "+", "+", "+" }
Private aDDown  := Array( 6 )	// Contem o 2o. nivel das opcoes: Cartao de Credito, Vales, Convenio, Financiado, Cartao de Debito e Devolucao
Private cPerg        := "KEX561"

If ExistBlock("LJ030DEV")
	aSinal  := { "+", "+", "+", "+", "+", "+" }
EndIf

// Protege rotina para que seja usada apenas no SIGALOJA / Front Loja / SIGAPHOTO
If !AmIIn(12,23,72)
	Return(NIL)
EndIf

AjustaSX1(cPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - De Data            ?                              ³
//³ mv_par02 - Ate Data           ?                              ³
//³ mv_par03 - De Caixa           ?                              ³
//³ mv_par04 - Ate Caixa          ?                              ³
//³ mv_par05 - De Filial          ?                              ³
//³ mv_par06 - Ate Filial         ?                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Pergunte(cPerg,.T.)
	Return(NIL)
EndIf

// Resumo de Caixa
DEFINE MSDIALOG oDlg FROM 0.1,0.1 TO 425,610 TITLE STR0001 PIXEL OF oMainWnd  

// Largura x Altura
DEFINE FONT oFnt	NAME "TIMES NEW ROMAN" SIZE 9,13 BOLD  
DEFINE FONT oFnt2	NAME "Arial" BOLD
DEFINE FONT oFnt3	NAME "Courier New" 
	
@ 001 , 004 TO 037, 250 LABEL "" OF oDlg  PIXEL

@ 005, 007 SAY STR0052  SIZE 60,10 OF oDlg PIXEL		// "De Data   :"
@ 005, 070 SAY MV_PAR01 SIZE 42,10 OF oDlg PIXEL RIGHT
@ 015, 007 SAY STR0053  SIZE 60,10 OF oDlg PIXEL		// "De Caixa  :"
@ 015, 070 SAY MV_PAR03 SIZE 42,10 OF oDlg PIXEL RIGHT
@ 025, 007 SAY STR0054  SIZE 60,10 OF oDlg PIXEL		// "De Filial :"
@ 025, 070 SAY MV_PAR05 SIZE 42,10 OF oDlg PIXEL RIGHT
@ 005, 130 SAY STR0055  SIZE 60,10 OF oDlg PIXEL		// "Ate Data   :"
@ 005, 200 SAY MV_PAR02 SIZE 42,10 OF oDlg PIXEL RIGHT
@ 015, 130 SAY STR0056  SIZE 60,10 OF oDlg PIXEL		// "Ate Caixa  :"
@ 015, 200 SAY MV_PAR04 SIZE 42,10 OF oDlg PIXEL RIGHT
@ 025, 130 SAY STR0057  SIZE 60,10 OF oDlg PIXEL		// "Ate Filial :"
@ 025, 200 SAY MV_PAR06 SIZE 42,10 OF oDlg PIXEL RIGHT
	                                                             
// Creditos (Vendas)
@ 040, 004 GROUP oGroup TO 183, 152 LABEL OemToAnsi( STR0002 ) OF oDlg PIXEL 
oGroup:SetFont(oFnt2)

@ 046, 009 LISTBOX oMovVen FIELDS HEADER "" SIZE 137, 108 ;
    ON DBLCLICK	LJ030DDown(oMovVen:nAt, 1) OF oDlg PIXEL FONT oFnt3

// D‚bitos (Sangrias)
@ 040, 156 GROUP oGroup TO 183, 303 LABEL OemToAnsi( STR0003 ) OF oDlg PIXEL 
oGroup:SetFont(oFnt2)

@ 046, 161 LISTBOX oMovSan FIELDS HEADER "" SIZE 137, 108 ;
    ON DBLCLICK	LJ030DDown(oMovSan:nAt, 2) OF oDlg PIXEL FONT oFnt3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen)
oMovSan:SetArray(aDadosSan)
oMovVen:bLine := {|| {	OemToAnsi(aDadosVen[oMovVen:nAt][1]) } }
oMovSan:bLine := {|| {	OemToAnsi(aDadosSan[oMovSan:nAt][1]) } }

// Total de Cr‚ditos
@ 158, 004 GROUP oGroup TO 183, 152 LABEL OemToAnsi(STR0014) OF oDlg PIXEL  
oGroup:SetFont(oFnt2)

@ 169, 082 SAY oTotCre PROMPT nTotCredito SIZE 64, 10 OF oDlg;
	PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE "@E 999,999,999.99"

// Total de D‚bitos
@ 158, 156 GROUP oGroup TO 183, 303 LABEL OemToAnsi(STR0017) OF oDlg PIXEL
oGroup:SetFont(oFnt2)

@ 169, 233 SAY oTotDeb PROMPT nTotDebito SIZE 64, 10 OF oDlg;
	PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE "@E 999,999,999.99"

// Saldo Inicial
@ 185, 004 GROUP oGroup TO 210, 152 LABEL OemToAnsi(STR0005) OF oDlg PIXEL  
oGroup:SetFont(oFnt2)

@ 195, 0082 SAY oTroco VAR nTroco SIZE 64, 10 OF oDlg PIXEL RIGHT FONT oFnt;
	COLOR CLR_HRED PICTURE "@E 999,999,999.99"

// Saldo Final
@ 185, 156 GROUP oGroup TO 210, 303 LABEL OemToAnsi(STR0018) OF oDlg PIXEL
oGroup:SetFont(oFnt2)

@ 195, 233 SAY oSaldFinal PROMPT nSaldFinal SIZE 64, 12 OF oDlg;
PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE "@E 999,999,999.99"

@ 0.0, 63 BUTTON STR0019 SIZE 50,11 FONT oDlg:oFont ACTION Lj030Imp() OF oDlg	// Imprimir
@ 1.2, 63 BUTTON STR0046 SIZE 50,11 FONT oDlg:oFont ACTION ExecBlock("LJ030ECF");
	WHEN (lFiscal.and.ExistBlock("LJ030ECF")) OF oDlg 	// Imprimir ECF
@ 2.5, 63 BUTTON STR0020 SIZE 50,11 FONT oDlg:oFont ACTION oDlg:End() OF oDlg CANCEL		// Sair
	
// "Aguarde... Montando o Resumo de Caixa"
ACTIVATE MSDIALOG oDlg ON INIT LJMsgRun(STR0058,,{||LJ030Refresh()})

dbSelectArea("SL1")
dbSetOrder(1)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ LJ030Imp ³ Autor ³ Gustavo Henrique      ³ Data ³ 26/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao do Fechamento do Caixa        					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LJ030Imp()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA 									              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ030Imp()
Local nColFim, nColIni, nLin, nI
Local cSinal, lAberto
Local cPicture
Local oPrint, oFont

oFont  := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)

oPrint := TMSPrinter():New( STR0023 )
/* RETIRADO PORQUE EM ALGUMAS MAQUINAS COM WINDOWS 2000 OU XP NAO ENCONTRAVA A IMPRESSORA, APESAR
// DE A MESMA ESTAR CAPTURADA NO LPT1
If ! oPrint:IsPrinterActive()
	// "Resumo de Caixa" , "Não foi possível imprimir o Resumo de Caixa, pois não há nenhuma impressora conectada."
	Aviso(STR0001, STR0059, {"Ok"})
	Return(NIL)
EndIf
*/

If !oPrint:Setup() .or. !oPrint:IsPrinterActive() 
   Aviso(STR0001, STR0059, {"Ok"})	// "Resumo de Caixa" , "Não foi possível imprimir o Resumo de Caixa, pois não há nenhuma impressora conectada."
   Return 
Endif 

oPrint:SetPortrait()

nColIni  := 50		// Coluna inicial                      
nColFim  := 1600	// Coluna final
nSalto   := 40		// Salto de uma linha a outra

cPicture := PesqPict("SL1","L1_VLRTOT",18)

// Inicia a impressao da pagina
oPrint:StartPage()

// Imprime o cabecalho
oPrint:Say( 110, 100, PadC( Upper(STR0023), 65 ), oFont )

oPrint:Line( 150, nColIni, 150, nColFim )

oPrint:Say( 170, 100, STR0052 + PadR(DToC(MV_PAR01),20) + STR0055 + DToC(MV_PAR02))		// "De Data   : " ### "Ate Data   : "
oPrint:Say( 210, 100, STR0053 + PadR(MV_PAR03,20) +       STR0056 + MV_PAR04)			// "De Caixa  : " ### "Ate Caixa  : "
oPrint:Say( 250, 100, STR0054 + PadR(MV_PAR05,20) +       STR0057 + MV_PAR06)			// "De Filial : " ### "Ate Filial : "

oPrint:Line( 300, nColIni, 300, nColFim )
oPrint:Say( 320, 100, STR0030 + Transform( nTroco, cPicture ) )

// Imprime os dados de venda
oPrint:Line( 400, nColIni, 400, nColFim )
oPrint:Say( 420, 100, STR0031 + Transform( nTotCredito, cPicture ) )

nLin := 470

For nI :=1 to len(aDadosVen)
	lAberto := (Left(aDadosVen[nI][1],1)=="-" .and. aDadosVen[nI][2] # 0)
		oPrint:Say( nLin, 100, OemToAnsi(padr(Left(aDadosVen[nI][1],23)+" ",48,;
		IIf(lAberto,"","."))) + IIf(lAberto, "", Transform(aDadosVen[nI][2], cPicture)))
	nLin += nSalto
Next      

// Imprime os dados de Sangria
nLin += nSalto
oPrint:Line( nLin, nColIni, nLin, nColFim )
nLin += nSalto
oPrint:Say( nLin, 100, STR0033 + Transform( nTotDebito, cPicture ) )
nLin += (nSalto + 10)

For nI :=1 to len(aDadosSan)
	oPrint:Say( nLin, 100, OemToAnsi(padr(Left(aDadosSan[nI][1],23)+" ",48,"."))+;
		Transform(aDadosSan[nI][2], cPicture))
	nLin += nSalto
Next

nLin += nSalto
oPrint:Line( nLin, nColIni, nLin, nColFim )
nLin += nSalto
oPrint:Say( nLin, 100, STR0034 + Transform( nSaldFinal, cPicture ) )
nLin += (nSalto + 10)

// Monta a borda de fora pois neste momento sabemos qual a linha final
oPrint:Line( 100, nColIni, 100, nColFim )
oPrint:Line( nLin, nColIni, nLin, nColFim )
oPrint:Line( 100, nColIni, nLin, nColIni )
oPrint:Line( 100, nColFim, nLin, nColFim )

oPrint:EndPage()

oPrint:Preview()

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³MovimCaixa³ Autor ³ Cesar Valadao         ³ Data ³ 28/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao ³Carrega array com valores totais do caixa em uma data       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³MovimCaixa(ExpC1,ExpD1) = Caixa e Data Desejada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MovimCaixa(cCaixa, dDataMovto)
Local nPos
Local bTab
Local nI, nJ     :=0
Local cNumero    := ""
Local aCaixa     := Array( P_MAXDEFINE )
Local aValForma  := Array( 6 )
Local nSe5Valor  := 0
Local nForma	 := 0		// Numero da forma de pagamento: 1) Cartao de Credito, 2) Vales, 3) Convenio
							// 4) Financiado, 5) Cartao de Debito. Varia de acordo com o L4_FORMA
Local nTxMoeda   := 0

Local cDeFilSE5, cAteFilSE5, cDeFilSL1, cAteFilSL1, cDeFilSE1, cAteFilSE1, cDeFilSD1, cAteFilSD1
Local cQuery
Local lUsaParam  := Empty(cCaixa)
Local aDev  
Local lLj030Dev  := ExistBlock("LJ030DEV")
Local lLJ030TES  := ExistBlock("LJ030TES")
Local aRet, aAux
Local nValor := 0 //KRMS    
Local z      := 0
Local i      := 0

If lUsaParam
//	cDeFilSE5  := If(Empty(xFilial("SE5")), "  ", MV_PAR05)	// Calcula a "De Filial" do SE5
	cDeFilSE5  := 	MV_PAR05
//	cAteFilSE5 := If(Empty(xFilial("SE5")), "  ", MV_PAR06)	// Calcula a "Ate Filial" do SE5
	cAteFilSE5 := MV_PAR06
	cDeFilSL1  := If(Empty(xFilial("SL1")), "  ", MV_PAR05)	// Calcula a "De Filial" do SL1
	cAteFilSL1 := If(Empty(xFilial("SL1")), "  ", MV_PAR06)	// Calcula a "Ate Filial" do SL1
//	cDeFilSE1  := If(Empty(xFilial("SE1")), "  ", MV_PAR05)	// Calcula a "De Filial" do SE1
	cDeFilSE1  := MV_PAR05
//	cAteFilSE1 := If(Empty(xFilial("SE1")), "  ", MV_PAR06)	// Calcula a "Ate Filial" do SE1
	cAteFilSE1 := MV_PAR06   
	cDeFilSD1  := If(Empty(xFilial("SD1")), "  ", MV_PAR05)	// Calcula a "De Filial" do SD1
	cAteFilSD1 := If(Empty(xFilial("SD1")), "  ", MV_PAR06)	// Calcula a "Ate Filial" do SD1
Else
	cDeFilSE5  := MV_PAR05		//xFilial("SE5")
	cAteFilSE5 := MV_PAR05		//xFilial("SE5")
	cDeFilSL1  := xFilial("SL1")
	cAteFilSL1 := xFilial("SL1")
	cDeFilSE1  := MV_PAR05		//xFilial("SE1")
	cAteFilSE1 := MV_PAR05		//xFilial("SE1")
	cDeFilSD1  := xFilial("SD1")
	cAteFilSD1 := xFilial("SD1")
EndIf

// Espacos para alinhar o valor a direita.
bTab := { |x| Space( 20 - Len(x) ) }

// Inicializa vetor que armazena os subitens dos itens do ListBox de Vendas
For nI:=1 to len(aDDown)
	aDDown[nI]    := {}
	aValForma[nI] := {}
Next	

For nI:=1 to Len(aCaixa)
	aCaixa[nI] := 0
Next

dDataMovto := Iif(dDataMovto=Nil,dDataBase,dDataMovto)

cCaixa := SubStr(cCaixa,1,3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura do SE5 para considerar: Sangria, Troco e Movimenta-³
//³ ‡”es banc rias.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	cQuery := "SELECT SE5.E5_DATA, SE5.E5_VALOR, SE5.E5_BANCO, SE5.E5_AGENCIA, SE5.E5_CONTA, SE5.E5_PREFIXO,"
	cQuery += " SE5.E5_NUMERO, SE5.E5_PARCELA, SE5.E5_TIPO, SE5.E5_TIPODOC, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_SEQ,"
	cQuery += " SE5.E5_VENCTO, SE5.E5_MOEDA, SE5.E5_RECPAG, SE5.E5_NATUREZ"
	cQuery += " FROM " + RetSQLName("SE5") + " SE5"
	If lUsaParam                 
//		cQuery += " WHERE SE5.E5_FILIAL BETWEEN '" + cDeFilSE5 + "' AND '" + cAteFilSE5 + "'"
		cQuery += " WHERE SE5.E5_MSFIL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
		cQuery += " AND SE5.E5_DATA BETWEEN '" + DToS(MV_PAR01) + "' AND '" + DToS(MV_PAR02) + "'"
		cQuery += " AND SE5.E5_BANCO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	Else
//		cQuery += " WHERE SE5.E5_FILIAL = '" + xFilial("SE5") + "'"
		cQuery += " WHERE SE5.E5_MSFIL = '" + mv_par05 + "'"
		cQuery += " AND SE5.E5_DATA = '" + DToS(dDataMovto) + "'"
		cQuery += " AND SE5.E5_BANCO = '" + cCaixa + "'"
	EndIf
	cQuery += " AND (SE5.E5_SITUACA <> 'C') AND (SE5.E5_MOEDA <> 'ES')"
	cQuery += " AND SE5.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'SE5TMP', .F., .T.)
	TCSetField("SE5TMP", "E5_DATA", "D")
	TCSetField("SE5TMP", "E5_VENCTO", "D")

	While !EOF()
		//Verifica se tem cancelamento para este titulo.
		If TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
			dbSkip()
			Loop
		EndIf

		If E5_TIPODOC == "LJ"		// Vendas a Vista, est  contido em L1_DINHEIRO
		// Caso esclusivo de Devolucao.
			IF E5_RECPAG == "P"  .and.  Empty(E5_PREFIXO)		
			Else
				dbSkip()
				Loop
			EndIf
		Endif
		
		If E5_TIPO $ MV_CRNEG .or. E5_VENCTO > E5_DATA
			dbSkip()
			Loop
		EndIf

		IF E5_TIPODOC $ "DC/JR/MT/CM/D2/J2/M2/C2/V2/CP/TL"  //Valores de Baixas
			dbSkip()
			Loop
		EndIf

		IF alltrim(E5_TIPO) $ "CS|CR" .AND. E5_TIPODOC == "FS"		//KRMS
			//	Se o Lancamento foi gerado atraves de um Sinal utilizado no Cupom.
			// O Sinal e incorporado ao Caixa atraves do Lancamento gerado pela Captacao / Precificacao.
			// Entretanto, como o Sinal tambem e utilizado como forma de Pagamento na Vendas Rapida e
			// Balcao, o Padrao gera outro lancamento de Sinal, duplicando a entrada de dinheiro.
			// Neste filtro, esta duplicidade e desconsiderada. - Kelly Christine.
			dbSkip()
			Loop
		Endif
	
		nSe5Valor := E5_VALOR

		If E5_TIPODOC == "TR" .and. E5_MOEDA == "TC" .and. E5_RECPAG == "R"	// => Saldo inicial
			aCaixa[P_TROCO] += nSe5Valor
		ElseIf E5_TIPODOC == "VL" .Or. Empty(E5_TIPODOC)
			If E5_RECPAG == "P"
				aCaixa[P_PAGAMENTOS] 	+= nSe5Valor
			ElseIf E5_RECPAG=="R"
				aCaixa[P_RECEBIMENTOS] 	+= nSe5Valor
				//Atualiza a Tela com entrada de Dinheiro - KRMS
				if Empty(E5_TIPODOC) .and. ALLTRIM(E5_NATUREZ) $ "TROCO|VUELTO"
	            nTroco := nTroco + nSe5Valor
	   		endif				
			Endif
			
		// Trata Devolucoes nao utiliza o campo E5_MOEDA.
	ElseIf  E5_RECPAG == "P"  .and.  Empty(E5_PREFIXO) .and.  E5_TIPODOC == "LJ"		//.and. Empty(E5_NUMERO) 
		
		// Nao define a moeda devido estar sendo gerada uma ncc para este cliente na realidade
		// este cliente nao ira levar nada durante o processo de devolucao.
		// Apesar de que esta sendo segado E5 PAGAMENTO PARA ESTE CLIENTE E E1 NCC ele esta recebendo
		// duas vezes conIme rotina do padrao.
		
		If alltrim(E5_TIPO) == GetMV("MV_SIMB1")
			aCaixa[P_SANG_DINHEIRO] += nSe5Valor
		ElseIf alltrim(E5_TIPO) $ "C1,C2,C3,C4,C5,CH"
			aCaixa[P_SANG_CHEQUE] +=	nSe5Valor
		ElseIf alltrim(E5_TIPO) == "CC"
			aCaixa[P_SANG_CARTAO] += 	nSe5Valor			
		ElseIf alltrim(E5_TIPO) == "VA"		//"VL"
			aCaixa[P_SANG_VALE] +=		nSe5Valor
		ElseIf alltrim(E5_TIPO) == "CO"
			aCaixa[P_SANG_CONVENIO]+=	nSe5Valor
		ElseIf alltrim(E5_TIPO) == "FI"
			aCaixa[P_SANG_FINANCIADO]+= nSe5Valor
		ElseIf alltrim(E5_TIPO) == "CD"
			aCaixa[P_SANG_DEBAUTO]  +=nSe5Valor
		Else
			aCaixa[P_SANG_OUTROS] += 	nSe5Valor
		Endif
		
		
		//          Contra Partida (Venda c/Sinal, Troca ,  Devolucao)
		//
		// E importante lembrar que aCaixa[P_VEND_CREDITO] e utilizado pela
		//   Venda com Sinal
		//   Troca
		//   Devolucao
		//
		// Sendo que no caso devolucao Existem Tres casos distintos.
		// - ( 1 )Devolucao de R$ ocorre Sangria logo devo fazer a contrapartida.
		// - ( 2 )Devolucao de CH no dia o sistema apaga o financeiro E1 ccom "DEL"
		//        o saldo nao diminui devido estarmos olhando o E5. para diminuir
		//        nao fazemos o lancamento do credito.(NAO HA LANCAMENTO DO aCaixa(P_VEND_CREDITO))
		// - ( 3 )Caso devolucao em que o sistema gera uma Ncc. Neste caso o saldo
		//        deve se manter.
		
		aCaixa[P_VEND_CREDITO]  += nSe5Valor // CASO ( 1 )
			
			
		ElseIf E5_TIPODOC $ "SG/TR/TE" .and. E5_RECPAG == "P"
			If E5_MOEDA == GetMV("MV_SIMB1")
				aCaixa[P_SANG_DINHEIRO] += nSe5Valor
			ElseIf E5_MOEDA $ "C1,C2,C3,C4,C5,CH"
				aCaixa[P_SANG_CHEQUE] +=	nSe5Valor
			ElseIf E5_MOEDA == "CC"
				aCaixa[P_SANG_CARTAO] += 	nSe5Valor			
			ElseIf E5_MOEDA == "VA"		//"VL"
				aCaixa[P_SANG_VALE] +=		nSe5Valor
			ElseIf E5_MOEDA == "CO"
				aCaixa[P_SANG_CONVENIO]+=	nSe5Valor
			ElseIf E5_MOEDA == "FI"
				aCaixa[P_SANG_FINANCIADO]+= nSe5Valor
			ElseIf E5_MOEDA == "CD"
				aCaixa[P_SANG_DEBAUTO]  +=nSe5Valor
			Else
				aCaixa[P_SANG_OUTROS] += 	nSe5Valor
			Endif
		ElseIf E5_TIPODOC $ "TR/TE"
			If E5_RECPAG == "R" .and. E5_MOEDA != "TC"	// O troco entrou como saldo inicial
				aCaixa[P_TRANSF_DESTINO] += nSe5Valor
			Endif
		EndIf

		dbSkip()

	End
	dbSelectArea("SE5TMP")
	dbCloseArea()
#ELSE
	dbSelectArea("SE5")
//	dbSetOrder(1)
	DbOrderNickName("KEXSE53")		//E5_MSFIL+
	If lUsaParam
		dbSeek(cDeFilSE5 + DToS( MV_PAR01 ), .T. )	// Filial + Data
	Else
		dbSeek(MV_PAR05 + DToS( dDataMovto ) + cCaixa )	// Filial + Data + Caixa
	EndIf
	While !EOF() .And. ;
		E5_MSFIL >= cDeFilSE5 .And.;
		E5_MSFIL <= cAteFilSE5 .And. If(lUsaParam, .T., DToS(E5_DATA)+E5_BANCO == DToS(dDataMovto)+cCaixa)

		If lUsaParam .And. !(E5_DATA >= MV_PAR01 .And.;
			 E5_DATA   <= MV_PAR02 .And.;
			 E5_BANCO  >= MV_PAR03 .And.;
			 E5_BANCO  <= MV_PAR04)
			dbSkip()
			Loop
		EndIf

		If E5_MSFIL < mv_par05 .Or. E5_MSFIL > mv_par06
			DbSkip()
			Loop
		EndIf
		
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

		If E5_TIPO $ MV_CRNEG .or. E5_VENCTO > E5_DATA
			dbSkip()
			Loop
		Endif	

		If E5_TIPODOC == "LJ"		// Vendas a Vista, est  contido em L1_DINHEIRO
		// Caso esclusivo de Devolucao.
			IF SE5->E5_RECPAG == "P"  .and.  Empty(SE5->E5_PREFIXO)		
			Else
				dbSkip()
				Loop
			EndIf
		Endif

		IF E5_TIPODOC $ "DC/JR/MT/CM/D2/J2/M2/C2/V2/CP/TL"  //Valores de Baixas
			dbSkip()
			Loop
		Endif

		IF alltrim(E5_TIPO) $ "CS|CR" .AND. E5_TIPODOC == "FS"
			//	Se o Lancamento foi gerado atraves de um Sinal utilizado no Cupom.
			// O Sinal e incorporado ao Caixa atraves do Lancamento gerado pela Captacao / Precificacao.
			// Entretanto, como o Sinal tambem e utilizado como forma de Pagamento na Vendas Rapida e
			// Balcao, o Padrao gera outro lancamento de Sinal, duplicando a entrada de dinheiro.
			// Neste filtro, esta duplicidade e desconsiderada. - Kelly Christine.
			dbSkip()
			Loop
		Endif
	
		nSe5Valor := E5_VALOR

		If E5_TIPODOC == "TR" .and. SE5->E5_MOEDA == "TC" .and. SE5->E5_RECPAG == "R"	// => Saldo inicial
			aCaixa[P_TROCO] += nSe5Valor
		ElseIf E5_TIPODOC == "VL" .Or. Empty(SE5->E5_TIPODOC)
			If E5_RECPAG == "P"
				aCaixa[P_PAGAMENTOS] 	+= nSe5Valor
			ElseIf E5_RECPAG=="R"
				aCaixa[P_RECEBIMENTOS] 	+= nSe5Valor
				//Atualiza a Tela com entrada de Dinheiro -- KRMS
				if Empty(SE5->E5_TIPODOC) .and. ALLTRIM(SE5->E5_NATUREZ) $ "TROCO|VUELTO"
	            nTroco := nTroco + nSe5Valor
	   		endif				
			Endif

		// Trata Devolucoes nao utiliza o campo E5_MOEDA.
	ElseIf  SE5->E5_RECPAG == "P"  .and.  Empty(SE5->E5_PREFIXO) .and.  SE5->E5_TIPODOC == "LJ"		//.and. Empty(SE5->E5_NUMERO) 
		
		// Nao define a moeda devido estar sendo gerada uma ncc para este cliente na realidade
		// este cliente nao ira levar nada durante o processo de devolucao.
		// Apesar de que esta sendo segado E5 PAGAMENTO PARA ESTE CLIENTE E E1 NCC ele esta recebendo
		// duas vezes conIme rotina do padrao.
		
		
		If alltrim(E5_TIPO) == Getmv("MV_SIMB1")
			aCaixa[P_SANG_DINHEIRO] += nSe5Valor
		ElseIf alltrim(E5_TIPO) $ "C1,C2,C3,C4,C5,CH"
			aCaixa[P_SANG_CHEQUE] += nSe5Valor
		ElseIf alltrim(E5_TIPO)  == "CC"
			aCaixa[P_SANG_CARTAO] += nSe5Valor
		ElseIf alltrim(E5_TIPO) == "VA"
			aCaixa[P_SANG_VALE] += nSe5Valor
		ElseIf alltrim(E5_TIPO) == "CO"
			aCaixa[P_SANG_CONVENIO] += nSe5Valor
		ElseIf alltrim(E5_TIPO) == "FI"
			aCaixa[P_SANG_FINANCIADO] += nSe5Valor
		ElseIf alltrim(E5_TIPO) == "CD"
			aCaixa[P_SANG_DEBAUTO]  += nSe5Valor
		Else
			aCaixa[P_SANG_OUTROS] += nSe5Valor
		Endif
		
		
		//          Contra Partida (Venda c/Sinal, Troca ,  Devolucao)
		//
		// E importante lembrar que aCaixa[P_VEND_CREDITO] e utilizado pela
		//   Venda com Sinal
		//   Troca
		//   Devolucao
		//
		// Sendo que no caso devolucao Existem Tres casos distintos.
		// - ( 1 )Devolucao de R$ ocorre Sangria logo devo fazer a contrapartida.
		// - ( 2 )Devolucao de CH no dia o sistema apaga o financeiro E1 ccom "DEL"
		//        o saldo nao diminui devido estarmos olhando o E5. para diminuir
		//        nao fazemos o lancamento do credito.(NAO HA LANCAMENTO DO aCaixa(P_VEND_CREDITO))
		// - ( 3 )Caso devolucao em que o sistema gera uma Ncc. Neste caso o saldo
		//        deve se manter.
		
		aCaixa[P_VEND_CREDITO]  += nSe5Valor // CASO ( 1 )
			
			
			
		ElseIf E5_TIPODOC $ "SG/TR/TE" .and. SE5->E5_RECPAG == "P"
			If E5_MOEDA == GetMV("MV_SIMB1")
				aCaixa[P_SANG_DINHEIRO] += nSe5Valor
			ElseIf E5_MOEDA $ "C1,C2,C3,C4,C5,CH"
				aCaixa[P_SANG_CHEQUE] +=	nSe5Valor
			ElseIf E5_MOEDA == "CC"
				aCaixa[P_SANG_CARTAO] += 	nSe5Valor			
			ElseIf E5_MOEDA == "VA"		//"VL"
				aCaixa[P_SANG_VALE] +=		nSe5Valor
			ElseIf E5_MOEDA == "CO"
				aCaixa[P_SANG_CONVENIO]+=	nSe5Valor
			ElseIf E5_MOEDA == "FI"
				aCaixa[P_SANG_FINANCIADO]+= nSe5Valor
			ElseIf E5_MOEDA == "CD"
				aCaixa[P_SANG_DEBAUTO]  +=nSe5Valor
			Else
				aCaixa[P_SANG_OUTROS] += 	nSe5Valor
			Endif
		ElseIf E5_TIPODOC $ "TR/TE"
			If E5_RECPAG == "R" .and. SE5->E5_MOEDA != "TC"	// O troco entrou como saldo inicial
				aCaixa[P_TRANSF_DESTINO] += nSe5Valor
			Endif
		EndIf

		SE5->(dbSkip())

	End
#ENDIF

dbSelectArea("SL2")
dbSetOrder(1)

#IFDEF TOP
	cQuery := "SELECT SL1.L1_NUM, SL1.L1_MOEDA, SL1.L1_CONDPG, SL1.L1_FORMPG, SL1.L1_TXMOEDA, SL1.L1_DINHEIR, SL1.L1_CHEQUES,"
	cQuery += " SL1.L1_CARTAO, SL1.L1_VALES, SL1.L1_CONVENI, SL1.L1_FINANC, SL1.L1_VLRDEBI, SL1.L1_CREDITO, SL1.L1_OUTROS, SL1.L1_FILIAL"
	cQuery += " FROM " + RetSQLName("SL1") + " SL1"
	If lUsaParam
		cQuery += " WHERE SL1.L1_FILIAL BETWEEN '" + cDeFilSL1 + "' AND '" + cAteFilSL1 + "'"
		cQuery += " AND SL1.L1_EMISNF  BETWEEN '" + DToS(MV_PAR01) + "' AND '" + DToS(MV_PAR02) + "'"
		cQuery += " AND SL1.L1_OPERADO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	Else
		cQuery += " WHERE SL1.L1_FILIAL = '" + xFilial("SL1") + "'"
		cQuery += " AND SL1.L1_EMISNF = '" + DToS(dDataMovto) + "'"
		cQuery += " AND SL1.L1_OPERADO = '" + cCaixa + "'"
	EndIf
	If SL1->(FieldPos("L1_DOCPED")) > 0
		cQuery += " AND (SL1.L1_TIPO <> '' OR (SL1.L1_TIPO = 'P' AND SL1.L1_DOCPED <> '') OR (SL1.L1_TIPO = 'V' AND SL1.L1_DOC <> ''))
	Else
		cQuery += " AND SL1.L1_DOC<>''"
	EndIf
	cQuery += " AND SL1.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'SL1TMP', .F., .T.)

	While !EOF()
		dbSelectArea( "SL2" )
		dbSeek( SL1TMP->L1_FILIAL + SL1TMP->L1_NUM )
		dbSelectArea( "SL1TMP" )

	// Tratamento Exclusivo para a Forma de DP.
	// O motivo de estarmos usando o outros separado ocorre em funcao de quanquer tipo de forma diferente do
	// nao cadastrado  cair no campo L1_OUTROS incluse as ncc para nos nesta situacao nao interessa as
	// Ncc somente os DP.		
		DbSelectArea("SL4")
		DbSeek( SL1TMP->L1_FILIAL + SL1TMP->L1_NUM )
		While !Eof() .and. SL4->L4_NUM  == SL1TMP->L1_NUM  .and.  SL4->L4_FILIAL == SL1TMP->L1_FILIAL		

			aAux := {0,0,0,0,0,0,0,0,0}		
/*
			aAux := {L1_DINHEIR, L1_CHEQUES, L1_CARTAO, L1_VALES, L1_CONVENI, L1_FINANC, L1_VLRDEBI, L1_CREDITO, L1_OUTROS}
			If lLJ030TES
				aRet := ExecBlock("LJ030TES", .F., .F., {aAux, 1})
				If ValType(aRet) == "A"
					aAux := aRet
				EndIf
			EndIf
			
			aCaixa[P_VEND_DINHEIRO] 	+= aAux[1]
			aCaixa[P_VEND_CHEQUE] 		+= aAux[2]
			aCaixa[P_VEND_CARTAO] 		+= aAux[3]
			aCaixa[P_VEND_VALE] 		+= aAux[4]
			aCaixa[P_VEND_CONVENIO]		+= aAux[5]
			aCaixa[P_VEND_FINANCIADO] 	+= aAux[6]
			aCaixa[P_VEND_DEBAUTO] 		+= aAux[7]
			aCaixa[P_VEND_CREDITO] 		+= aAux[8]
			aCaixa[P_VEND_OUTROS] 		+= aAux[9]
*/

			//Verifica o simbolo da moeda pois no SL4 e gravado o conteudo do MV_SIMB1...5
			If alltrim(SL4->L4_FORMA)    == Getmv("MV_SIMB1")
				aCaixa[P_VEND_DINHEIRO]   	 += SL4->L4_VALOR
				aAux[1]							:=  SL4->L4_VALOR
			ElseIf alltrim(SL4->L4_FORMA) $ "C1,C2,C3,C4,C5,CH"
				aCaixa[P_VEND_CHEQUE] 	    += SL4->L4_VALOR
				aAux[2]							:=  SL4->L4_VALOR
			ElseIf alltrim(SL4->L4_FORMA) == "CC"
				aCaixa[P_VEND_CARTAO]      += SL4->L4_VALOR
				aAux[3]							:=  SL4->L4_VALOR			
			ElseIf alltrim(SL4->L4_FORMA) == "VA"
				aCaixa[P_VEND_VALE]        += SL4->L4_VALOR
				aAux[4]							:=  SL4->L4_VALOR						
			ElseIf alltrim(SL4->L4_FORMA) == "CO"
				aCaixa[P_VEND_CONVENIO]     += SL4->L4_VALOR
				aAux[5]							:=  SL4->L4_VALOR									
			ElseIf alltrim(SL4->L4_FORMA) == "FI"
				aCaixa[P_VEND_FINANCIADO]   += SL4->L4_VALOR
				aAux[6]							:=  SL4->L4_VALOR												
			ElseIf alltrim(SL4->L4_FORMA) == "CD"
				aCaixa[P_VEND_DEBAUTO]      += SL4->L4_VALOR
				aAux[7]							:=  SL4->L4_VALOR												
			ElseIf alltrim(SL4->L4_FORMA) == "DP"
				aCaixa[P_VEND_OUTROS]      += SL4->L4_VALOR   // Lanco a partida e contra partida
				aCaixa[P_SANG_OUTROS]      += SL4->L4_VALOR   // Fazendo com que o saldo do caixa nao se altere
				aAux[9]							:=  SL4->L4_VALOR															
			ElseIf alltrim(SL4->L4_FORMA) $ "CS|CR"
				aCaixa[P_VEND_CREDITO]     += SL4->L4_VALOR
				aCaixa[P_SANG_OUTROS]      += SL4->L4_VALOR	  // Logo faco uma contrapartida do valor para bater o caixa
				aAux[8]							:=  SL4->L4_VALOR															
			Endif

			// Soh busca a administradora para as formas que podem ter administradora relacionada.
			// L1_CARTAO, L1_VALES, L1_CONVENI, L1_FINANC, L1_VLRDEBI
			If aAux[3]<>0 .Or. aAux[4]<>0 .Or. aAux[5]<>0 .Or. aAux[6]<>0 .Or. aAux[7]<>0
	//			SL4->( dbSeek( xFilial("SL4") + SL1TMP->L1_NUM ) )
	
				aAux := {{},{},{},{},{}}
	//			Do While SL4->( ! EoF() .and. L4_NUM == SL1TMP->L1_NUM )

					// Atribui a numeracao de acordo com a forma registrada no SL4
				    Do Case			    
						Case RTrim( SL4->L4_FORMA ) = "CC"		// Cartao de credito: 1a. opcao do array aDDown/aValForma
							nForma := 1
						Case RTrim( SL4->L4_FORMA ) = "VA"		// Vales: 2a. opcao do array aDDown/aValForma
							nForma := 2					
						Case RTrim( SL4->L4_FORMA ) = "CO"		// Convenio: 3a. opcao do array aDDown/aValForma
							nForma := 3					
						Case RTrim( SL4->L4_FORMA ) = "FI"		// Financiado: 4a. opcao do array aDDown/aValForma
							nForma := 4					
						Case RTrim( SL4->L4_FORMA ) = "CD"		// Cartao de Debito: 5a. array opcao do aDDown/aValForma
							nForma := 5	                
						OtherWise       						// Nao eh nenhuma das foram de pagamento que tem administradora
							nForma := 0	
					EndCase

					// Se pertence a alguma forma de pagamento relacionada a administradora
					If nForma # 0

						// Seleciona o codigo da administradora
						cCodAdm  := Left( SL4->L4_ADMINIS, 3 )

						SAE->( DBSetOrder( 1 ) )
						SAE->( DBSeek( xFilial( "SAE" ) + cCodAdm ) )

				    	cAdmCart := RTrim( Left( SAE->AE_DESC, 20 ) )

						nPos := aScan( aAux[ nForma ], { |x| x[1] == cCodAdm } )
				
						If nPos # 0
							aAux[nForma,nPos,3] += SL4->L4_VALOR
						Else
							AAdd( aAux[ nForma ], { cCodAdm, cAdmCart, SL4->L4_VALOR } )
						EndIf			

	            EndIf

  //		        SL4->( dbSkip() )

//			End

				If lLJ030TES
					aRet := ExecBlock("LJ030TES", .F., .F., {aAux, 2})
					If ValType(aRet) == "A"
						aAux := aRet
					EndIf
				EndIf

				For i := 1 To 5
					If Len(aAux[i])>0
						For z := 1 To Len(aAux[i])
							nPos := aScan( aValForma[i], { |x| x[1] == aAux[i][z][1] } )
							If nPos<>0
								aValForma[i,nPos,3] += aAux[i][z][3]
							Else
								AAdd( aValForma[i], AClone(aAux[i][z]))
							EndIf						
						Next
					EndIf
				Next

			EndIf
      
			SL4->(DbSkip())		
			
      End
      
		dbSelectArea( "SL1TMP" )      
      DbSkip()
      
	End
	dbSelectArea( "SL1TMP" )
	dbCloseArea()
#ELSE
	dbSelectArea("SL1")
	dbSetOrder(5)
	If lUsaParam
		dbSeek(cDeFilSL1, .T.)	// Filial
	Else
		dbSeek( xFilial() + cCaixa + DToS(dDataMovto))	// Filial + Caixa + Data
	EndIf
	While !EOF() .And. ;
		L1_FILIAL  >= cDeFilSL1 .And.;
		L1_FILIAL  <= cAteFilSL1 .And. If(lUsaParam, .T., DToS(L1_EMISNF)+L1_OPERADO == DToS(dDataMovto)+cCaixa)

		If lUsaParam .And. !(L1_OPERADO >= MV_PAR03 .And.;
			 L1_OPERADO <= MV_PAR04 .And.;
			 L1_EMISNF >= MV_PAR01 .And.;
			 L1_EMISNF <= MV_PAR02)
			dbSkip()
			Loop
		EndIf

		If SL1->(FieldPos("L1_DOCPED")) > 0
			If Empty(L1_TIPO) .Or. (L1_TIPO == "P" .And. Empty(L1_DOCPED)) .Or. (L1_TIPO=="V" .And. Empty(L1_DOC))
				dbSkip()
				Loop
			EndIf
		Else
			If Empty(L1_DOC)
				dbSkip()
				Loop
			EndIf
		EndIf

		dbSelectArea( "SL2" )
		DbSetOrder(1)
		dbSeek( SL1->L1_FILIAL + SL1->L1_NUM )
		dbSelectArea( "SL1" )

	// Tratamento Exclusivo para a Forma de DP.
	// O motivo de estarmos usando o outros separado ocorre em funcao de quanquer tipo de forma diferente do
	// nao cadastrado  cair no campo L1_OUTROS incluse as ncc para nos nesta situacao nao interessa as
	// Ncc somente os DP.		
		DbSelectArea("SL4")
		DbSetOrder(1)
		DbSeek( SL1->L1_FILIAL + SL1->L1_NUM )
		While !Eof() .and. SL4->L4_NUM  == SL1->L1_NUM  .and.  SL4->L4_FILIAL == SL1->L1_FILIAL		

			aAux := {0,0,0,0,0,0,0,0,0}		
/*		
			aAux := {L1_DINHEIR, L1_CHEQUES, L1_CARTAO, L1_VALES, L1_CONVENI, L1_FINANC, L1_VLRDEBI, L1_CREDITO, L1_OUTROS}
			If lLJ030TES
				aRet := ExecBlock("LJ030TES", .F., .F., {aAux, 1})
				If ValType(aRet) == "A"
					aAux := aRet
				EndIf
			EndIf
			
			aCaixa[P_VEND_DINHEIRO] 	+= aAux[1]
			aCaixa[P_VEND_CHEQUE] 		+= aAux[2]
			aCaixa[P_VEND_CARTAO] 		+= aAux[3]
			aCaixa[P_VEND_VALE] 		+= aAux[4]
			aCaixa[P_VEND_CONVENIO]		+= aAux[5]
			aCaixa[P_VEND_FINANCIADO] 	+= aAux[6]
			aCaixa[P_VEND_DEBAUTO] 		+= aAux[7]
			aCaixa[P_VEND_CREDITO] 		+= aAux[8]
			aCaixa[P_VEND_OUTROS] 		+= aAux[9]
*/

			//Verifica o simbolo da moeda pois no SL4 e gravado o conteudo do MV_SIMB1...5
			If alltrim(SL4->L4_FORMA)    == Getmv("MV_SIMB1")
				aCaixa[P_VEND_DINHEIRO]   	 += SL4->L4_VALOR
				aAux[1]							:=  SL4->L4_VALOR
			ElseIf alltrim(SL4->L4_FORMA) $ "C1,C2,C3,C4,C5,CH"
				aCaixa[P_VEND_CHEQUE] 	    += SL4->L4_VALOR
				aAux[2]							:=  SL4->L4_VALOR
			ElseIf alltrim(SL4->L4_FORMA) == "CC"
				aCaixa[P_VEND_CARTAO]      += SL4->L4_VALOR
				aAux[3]							:=  SL4->L4_VALOR			
			ElseIf alltrim(SL4->L4_FORMA) == "VA"
				aCaixa[P_VEND_VALE]        += SL4->L4_VALOR
				aAux[4]							:=  SL4->L4_VALOR						
			ElseIf alltrim(SL4->L4_FORMA) == "CO"
				aCaixa[P_VEND_CONVENIO]     += SL4->L4_VALOR
				aAux[5]							:=  SL4->L4_VALOR									
			ElseIf alltrim(SL4->L4_FORMA) == "FI"
				aCaixa[P_VEND_FINANCIADO]   += SL4->L4_VALOR
				aAux[6]							:=  SL4->L4_VALOR												
			ElseIf alltrim(SL4->L4_FORMA) == "CD"
				aCaixa[P_VEND_DEBAUTO]      += SL4->L4_VALOR
				aAux[7]							:=  SL4->L4_VALOR												
			ElseIf alltrim(SL4->L4_FORMA) == "DP"
				aCaixa[P_VEND_OUTROS]      += SL4->L4_VALOR   // Lanco a partida e contra partida
				aCaixa[P_SANG_OUTROS]      += SL4->L4_VALOR   // Fazendo com que o saldo do caixa nao se altere
				aAux[9]							:=  SL4->L4_VALOR															
			ElseIf alltrim(SL4->L4_FORMA) $ "CS|CR"
				aCaixa[P_VEND_CREDITO]     += SL4->L4_VALOR
				aCaixa[P_SANG_OUTROS]      += SL4->L4_VALOR	  // Logo faco uma contrapartida do valor para bater o caixa
				aAux[8]							:=  SL4->L4_VALOR															
			Endif

			// Soh busca a administradora para as formas que podem ter administradora relacionada.
			// L1_CARTAO, L1_VALES, L1_CONVENI, L1_FINANC, L1_VLRDEBI
			If aAux[3]<>0 .Or. aAux[4]<>0 .Or. aAux[5]<>0 .Or. aAux[6]<>0 .Or. aAux[7]<>0
	//			SL4->( dbSeek( xFilial("SL4") + SL1->L1_NUM ) )
	
				aAux := {{},{},{},{},{}}
	//			Do While SL4->( ! EoF() .and. L4_NUM == SL1->L1_NUM )
	
					// Atribui a numeracao de acordo com a forma registrada no SL4
				    Do Case			    
						Case RTrim( SL4->L4_FORMA ) = "CC"		// Cartao de credito: 1a. opcao do array aDDown/aValForma
							nForma := 1
						Case RTrim( SL4->L4_FORMA ) = "VA"		// Vales: 2a. opcao do array aDDown/aValForma
							nForma := 2					
						Case RTrim( SL4->L4_FORMA ) = "CO"		// Convenio: 3a. opcao do array aDDown/aValForma
							nForma := 3					
						Case RTrim( SL4->L4_FORMA ) = "FI"		// Financiado: 4a. opcao do array aDDown/aValForma
							nForma := 4					
						Case RTrim( SL4->L4_FORMA ) = "CD"		// Cartao de Debito: 5a. array opcao do aDDown/aValForma
							nForma := 5	
						OtherWise       						// Nao eh nenhuma das foram de pagamento que tem administradora
							nForma := 0	
					EndCase            
			
					// Se pertence a alguma forma de pagamento relacionada a administradora
					If nForma # 0
			
						// Seleciona o codigo da administradora
						cCodAdm  := Left( SL4->L4_ADMINIS, 3 )
				
						SAE->( DBSetOrder( 1 ) )
						SAE->( DBSeek( xFilial( "SAE" ) + cCodAdm ) )
				
				    	cAdmCart := RTrim( Left( SAE->AE_DESC, 20 ) )
		        
						nPos := aScan( aAux[ nForma ], { |x| x[1] == cCodAdm } )
				
						If nPos # 0
							aAux[nForma,nPos,3] += SL4->L4_VALOR
						Else
							AAdd( aAux[ nForma ], { cCodAdm, cAdmCart, SL4->L4_VALOR } )
						EndIf

	            EndIf

	//		        SL4->( dbSkip() )

	//			End

				If lLJ030TES
					aRet := ExecBlock("LJ030TES", .F., .F., {aAux, 2})
					If ValType(aRet) == "A"
						aAux := aRet
					EndIf
				EndIf

				For i := 1 To 5
					If Len(aAux[i])>0
						For z := 1 To Len(aAux[i])
							nPos := aScan( aValForma[i], { |x| x[1] == aAux[i][z][1] } )
							If nPos<>0
								aValForma[i,nPos,3] += aAux[i][z][3]
							Else
								AAdd( aValForma[i], AClone(aAux[i][z]))
							EndIf						
						Next
					EndIf
				Next

			EndIf

			SL4->(DbSkip())		
		
      End
      
		dbSelectArea( "SL1" )
		dbSkip()

	End
#ENDIF

// Tratamento das notas de credito (NCC)

#IFDEF TOP
//	cQuery := "SELECT SUM(SE1.E1_SALDO) SUM_SALDO"
   cQuery := "SELECT SE1.E1_FILIAL, SE1.E1_MSFIL, SE1.E1_EMISSAO, SE1.E1_PORTADO, SE1.E1_ORIGEM, SE1.E1_TIPO,"
	cQuery += "SE1.E1_VALOR, SE1.E1_VLRREAL, SE1.E1_CLIENTE"     
	cQuery += " FROM " + RetSQLName("SE1") + " SE1"
	If lUsaParam
//		cQuery += " WHERE SE1.E1_FILIAL BETWEEN '" + cDeFilSE1 + "' AND '" + cAteFilSE1 + "'"
      cQuery += " WHERE SE1.E1_MSFIL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "'"
		cQuery += " AND SE1.E1_EMISSAO BETWEEN '" + DToS(MV_PAR01) + "' AND '" + DToS(MV_PAR02) + "'"
		cQuery += " AND SE1.E1_PORTADO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	Else
//		cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial("SE1") + "'"
		cQuery += " WHERE SE1.E1_MSFIL = '" + mv_par05 + "'"
		cQuery += " AND SE1.E1_EMISSAO = '" + DToS(dDataMovto) + "'"
		cQuery += " AND SE1.E1_PORTADO = '" + cCaixa + "'"
	EndIf
	cQuery += " AND (SE1.E1_ORIGEM = 'LOJA020' OR SE1.E1_ORIGEM = 'KEXA020' OR SE1.E1_ORIGEM = 'KEXA170') "
//	cQuery += " AND SE1.E1_SALDO > 0"
//	cQuery += " AND SE1.E1_TIPO = '"+MV_CRNEG+"'"
	cQuery += " AND SE1.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'SE1TMP', .F., .T.)

	dbSelectArea("SE1TMP")
/*	
	If !EOF() .And. SUM_SALDO > 0
		aCaixa[P_VEND_CREDITO] 	+= SUM_SALDO
	EndIf
*/

	While !EOF() 
/*
	.And. ;
		E1_FILIAL  >= cDeFilSE1 .And.;
		E1_FILIAL  <= cAteFilSE1 .And. If(lUsaParam, .T., E1_EMISSAO == dDataMovto)
	
		If lUsaParam .And. !(E1_EMISSAO >= MV_PAR01 .And.;
			 E1_EMISSAO <= MV_PAR02)
			dbSkip()
			Loop
		EndIf

		If lUsaParam .And. (E1_MSFIL < cDeFilSE1 .Or. E1_MSFIL > cAteFilSE1)
			dbSkip()
			Loop		
		EndIf
*/		
/*
		If lUsaParam
			If (SE1->E1_PORTADOR >= MV_PAR03 .And.;
				 SE1->E1_PORTADOR <= MV_PAR04 .And.;
				 SE1->E1_SALDO > 0 .and. E1_TIPO == MV_CRNEG)
				aCaixa[P_VEND_CREDITO] += SE1->E1_SALDO
			EndIf
		Else
			If SE1->E1_PORTADOR == cCaixa .and. SE1->E1_SALDO > 0 .and. E1_TIPO == MV_CRNEG
				aCaixa[P_VEND_CREDITO] += SE1->E1_SALDO
			EndIf
		EndIf
*/
		
		If (SE1TMP->E1_PORTADO >= MV_PAR03 .And. SE1TMP->E1_PORTADO <= MV_PAR04)

/*		RETIRADA PORQUE ESTAVA DUPLICANDO O VALOR NO CREDITO DAS TROCAS
			IF ALLTRIM(SE1TMP->E1_ORIGEM) $ "LOJA020" .and. SE1TMP->E1_TIPO = "NCC"
				nValor := SE1TMP->E1_VALOR
				// Contra Partida para as devolucoes
				// Existem Tres casos para as devolucoes.
				// - ( 1 )Devolucao de R$ ocorre Sangria logo devo fazer a contrapartida.
				// - ( 2 )Devolucao de CH no dia o sistema apaga o financeiro E1 ccom "DEL"
				//        o saldo nao diminui devido estarmos olhando o E5. para diminuir
				//        nao fazemos o lancamento do credito.
				// - ( 3 )Caso devolucao em que o sistema gera uma Ncc. Neste caso o saldo
				//        deve se manter.
		
				aCaixa[P_VEND_CREDITO]  += nValor // CASO ( 3 )
			Endif
*/
	
			IF ALLTRIM(SE1TMP->E1_ORIGEM) $ "KEXA020|KEXA170"
		
				If alltrim(SE1TMP->E1_TIPO) == "NCC"
					DbSkip()
					Loop
				EndIf
		
		
				nValor := SE1TMP->E1_VLRREAL
		
				If alltrim(SE1TMP->E1_TIPO)    == Getmv("MV_SIMB1")
					aCaixa[P_VEND_DINHEIRO]   	 += nValor
				ElseIf alltrim(SE1TMP->E1_TIPO) $ "C1,C2,C3,C4,C5,CH"
					aCaixa[P_VEND_CHEQUE] 	    += nValor
				ElseIf alltrim(SE1TMP->E1_TIPO) == "CC"
					aCaixa[P_VEND_CARTAO]      += nValor
				ElseIf alltrim(SE1TMP->E1_TIPO) == "VA"
					aCaixa[P_VEND_VALE]        += nValor
				ElseIf alltrim(SE1TMP->E1_TIPO) == "CO"
					aCaixa[P_VEND_CONVENIO]     += nValor
				ElseIf alltrim(SE1TMP->E1_TIPO) == "FI"
					aCaixa[P_VEND_FINANCIADO]   += nValor
				ElseIf alltrim(SE1TMP->E1_TIPO) == "CD"
					aCaixa[P_VEND_DEBAUTO]      += nValor
				ElseIf alltrim(SE1TMP->E1_TIPO) == "DP"
					aCaixa[P_VEND_OUTROS]      += nValor   // Lanco a partida e contra partida
					aCaixa[P_SANG_OUTROS]      += nValor   // Fazendo com que o saldo do caixa nao se altere
				ElseIf alltrim(SE1TMP->E1_TIPO) $ "CS|CR"
					aCaixa[P_VEND_CREDITO]     += nValor
					aCaixa[P_SANG_OUTROS]      += nValor	  // Logo faco uma contrapartida do valor para bater o caixa
				Endif


				// Soh busca a administradora para as formas que podem ter administradora relacionada.
				// CARTAO, VALES, CONVENI, FINANC, VLRDEBI
			   If alltrim(SE1TMP->E1_TIPO) $ "CC|VA|CO|FI|CD"
	
					aAux := {{},{},{},{},{}}
						   
				    Do Case			    
						Case alltrim(SE1TMP->E1_TIPO) = "CC"		// Cartao de credito: 1a. opcao do array aDDown/aValForma
							nForma := 1
						Case alltrim(SE1TMP->E1_TIPO) = "VA"		// Vales: 2a. opcao do array aDDown/aValForma
							nForma := 2					
						Case alltrim(SE1TMP->E1_TIPO) = "CO"		// Convenio: 3a. opcao do array aDDown/aValForma
							nForma := 3					
						Case alltrim(SE1TMP->E1_TIPO) = "FI"		// Financiado: 4a. opcao do array aDDown/aValForma
							nForma := 4					
						Case alltrim(SE1TMP->E1_TIPO) = "CD"		// Cartao de Debito: 5a. array opcao do aDDown/aValForma
							nForma := 5	
						OtherWise       						// Nao eh nenhuma das foram de pagamento que tem administradora
							nForma := 0	
					EndCase            
	
					// Se pertence a alguma forma de pagamento relacionada a administradora
					If nForma # 0
			
						// Seleciona o codigo da administradora
						cCodAdm  := Left( SE1TMP->E1_CLIENTE, 3 )
			
						SAE->( DBSetOrder( 1 ) )
						SAE->( DBSeek( xFilial( "SAE" ) + cCodAdm ) )
			
				    	cAdmCart := RTrim( Left( SAE->AE_DESC, 20 ) )
	        
						nPos := aScan( aAux[ nForma ], { |x| x[1] == cCodAdm } )
				
						If nPos # 0
							aAux[nForma,nPos,3] += SE1TMP->E1_VLRREAL
						Else
							AAdd( aAux[ nForma ], { cCodAdm, cAdmCart, SE1TMP->E1_VLRREAL } )
						EndIf

            
						For i := 1 To 5
							If Len(aAux[i])>0
								For z := 1 To Len(aAux[i])
									nPos := aScan( aValForma[i], { |x| x[1] == aAux[i][z][1] } )
									If nPos<>0
										aValForma[i,nPos,3] += aAux[i][z][3]
									Else
										AAdd( aValForma[i], AClone(aAux[i][z]))
									EndIf						
								Next
							EndIf
						Next

	            EndIf
	            		   
			   EndIf
		
			EndIf   
		Endif
		
		dbSkip()
	End	
	
	dbCloseArea()
#ELSE
	dbSelectArea("SE1")
//	dbSetOrder(6)
	DbOrderNickName("KEXSE18")		//E1_MSFIL+
	If lUsaParam
		dbSeek(cDeFilSE1, .T. )	// Filial
	Else
		dbSeek(MV_PAR05 + Dtos(dDataMovto))	// Filial + Data
	EndIf
	While !EOF() .And. ;
		E1_MSFIL  >= cDeFilSE1 .And.;
		E1_MSFIL  <= cAteFilSE1 .And. If(lUsaParam, .T., E1_EMISSAO == dDataMovto)
	
		If lUsaParam .And. !(E1_EMISSAO >= MV_PAR01 .And.;
			 E1_EMISSAO <= MV_PAR02)
			dbSkip()
			Loop
		EndIf

		If lUsaParam .And. (E1_MSFIL < cDeFilSE1 .Or. E1_MSFIL > cAteFilSE1)
			dbSkip()
			Loop		
		EndIf
		
/*
		If lUsaParam
			If (SE1->E1_PORTADOR >= MV_PAR03 .And.;
				 SE1->E1_PORTADOR <= MV_PAR04 .And.;
				 SE1->E1_SALDO > 0 .and. E1_TIPO == MV_CRNEG)
				aCaixa[P_VEND_CREDITO] += SE1->E1_SALDO
			EndIf
		Else
			If SE1->E1_PORTADOR == cCaixa .and. SE1->E1_SALDO > 0 .and. E1_TIPO == MV_CRNEG
				aCaixa[P_VEND_CREDITO] += SE1->E1_SALDO
			EndIf
		EndIf
*/
		
		If (SE1->E1_PORTADOR >= MV_PAR03 .And. SE1->E1_PORTADOR <= MV_PAR04)

/*		RETIRADA PORQUE ESTAVA DUPLICANDO O VALOR NO CREDITO DAS TROCAS		
			IF ALLTRIM(SE1->E1_ORIGEM) $ "LOJA020" .and. SE1->E1_TIPO = "NCC"
				nValor := SE1->E1_VALOR
				// Contra Partida para as devolucoes
				// Existem Tres casos para as devolucoes.
				// - ( 1 )Devolucao de R$ ocorre Sangria logo devo fazer a contrapartida.
				// - ( 2 )Devolucao de CH no dia o sistema apaga o financeiro E1 ccom "DEL"
				//        o saldo nao diminui devido estarmos olhando o E5. para diminuir
				//        nao fazemos o lancamento do credito.
				// - ( 3 )Caso devolucao em que o sistema gera uma Ncc. Neste caso o saldo
				//        deve se manter.
		
				aCaixa[P_VEND_CREDITO]  += nValor // CASO ( 3 )
			Endif
*/
	
			IF ALLTRIM(SE1->E1_ORIGEM) $ "KEXA020|KEXA170"
		
				If alltrim(SE1->E1_TIPO) == "NCC"
					DbSkip()
					Loop
				EndIf
		
		
				nValor := SE1->E1_VLRREAL
		
				If alltrim(SE1->E1_TIPO)    == Getmv("MV_SIMB1")
					aCaixa[P_VEND_DINHEIRO]   	 += nValor
				ElseIf alltrim(SE1->E1_TIPO) $ "C1,C2,C3,C4,C5,CH"
					aCaixa[P_VEND_CHEQUE] 	    += nValor
				ElseIf alltrim(SE1->E1_TIPO) == "CC"
					aCaixa[P_VEND_CARTAO]      += nValor
				ElseIf alltrim(SE1->E1_TIPO) == "VA"
					aCaixa[P_VEND_VALE]        += nValor
				ElseIf alltrim(SE1->E1_TIPO) == "CO"
					aCaixa[P_VEND_CONVENIO]     += nValor
				ElseIf alltrim(SE1->E1_TIPO) == "FI"
					aCaixa[P_VEND_FINANCIADO]   += nValor
				ElseIf alltrim(SE1->E1_TIPO) == "CD"
					aCaixa[P_VEND_DEBAUTO]      += nValor
				ElseIf alltrim(SE1->E1_TIPO) == "DP"
					aCaixa[P_VEND_OUTROS]      += nValor   // Lanco a partida e contra partida
					aCaixa[P_SANG_OUTROS]      += nValor   // Fazendo com que o saldo do caixa nao se altere
				ElseIf alltrim(SE1->E1_TIPO) $ "CS|CR"
					aCaixa[P_VEND_CREDITO]     += nValor
					aCaixa[P_SANG_OUTROS]      += nValor	  // Logo faco uma contrapartida do valor para bater o caixa
				Endif


				// Soh busca a administradora para as formas que podem ter administradora relacionada.
				// CARTAO, VALES, CONVENI, FINANC, VLRDEBI
			   If alltrim(SE1->E1_TIPO) $ "CC|VA|CO|FI|CD"
	
					aAux := {{},{},{},{},{}}
						   
				    Do Case			    
						Case alltrim(SE1->E1_TIPO) = "CC"		// Cartao de credito: 1a. opcao do array aDDown/aValForma
							nForma := 1
						Case alltrim(SE1->E1_TIPO) = "VA"		// Vales: 2a. opcao do array aDDown/aValForma
							nForma := 2					
						Case alltrim(SE1->E1_TIPO) = "CO"		// Convenio: 3a. opcao do array aDDown/aValForma
							nForma := 3					
						Case alltrim(SE1->E1_TIPO) = "FI"		// Financiado: 4a. opcao do array aDDown/aValForma
							nForma := 4					
						Case alltrim(SE1->E1_TIPO) = "CD"		// Cartao de Debito: 5a. array opcao do aDDown/aValForma
							nForma := 5	
						OtherWise       						// Nao eh nenhuma das foram de pagamento que tem administradora
							nForma := 0	
					EndCase            
	
					// Se pertence a alguma forma de pagamento relacionada a administradora
					If nForma # 0
			
						// Seleciona o codigo da administradora
						cCodAdm  := Left( SE1->E1_CLIENTE, 3 )
			
						SAE->( DBSetOrder( 1 ) )
						SAE->( DBSeek( xFilial( "SAE" ) + cCodAdm ) )
			
				    	cAdmCart := RTrim( Left( SAE->AE_DESC, 20 ) )
	        
						nPos := aScan( aAux[ nForma ], { |x| x[1] == cCodAdm } )
				
						If nPos # 0
							aAux[nForma,nPos,3] += SE1->E1_VLRREAL
						Else
							AAdd( aAux[ nForma ], { cCodAdm, cAdmCart, SE1->E1_VLRREAL } )
						EndIf

            
						For i := 1 To 5
							If Len(aAux[i])>0
								For z := 1 To Len(aAux[i])
									nPos := aScan( aValForma[i], { |x| x[1] == aAux[i][z][1] } )
									If nPos<>0
										aValForma[i,nPos,3] += aAux[i][z][3]
									Else
										AAdd( aValForma[i], AClone(aAux[i][z]))
									EndIf						
								Next
							EndIf
						Next

	            EndIf
	            		   
			   EndIf
		
			EndIf   
		Endif
		
		SE1->(dbSkip())
	End
#ENDIF

//
// Monta array de subitens para o ListBox de vendas a partir do array 
// de valores por administradora e forma de pagamento.
//     
For nJ := 1 to Len( aValForma )
	For nI := 1 to Len( aValForma[ nJ ] )
		AAdd( aDDown[ nJ ], { "    " + aValForma[ nJ, nI, 2 ] +;
		                      Eval( bTab, aValForma[ nJ, nI, 2 ] ) +;
	                          Transform( aValForma[ nJ, nI, 3 ], "@E 9,999,999.99" ),;
	                          aValForma[ nJ, nI, 3 ] } )
	Next nI
Next nJ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada LJ030DEV                                                    ³
//³Parametros:  Nenhum                                                          ³
//³Retorno:  Array contendo as linhas que deverao ser mostradas no drilldown    ³
//³do itens devolucoes.                                                         ³
//³                                                                             ³
//³Exemplo:  aDev := {{"   DINHEIRO                 1.000,00 ",1000},;          ³
//³                   {"   CHEQUE                     300,00 ", 300}}           ³
//³                                                                             ³
//³Observacoes:  Utilizado para retornar as formas de pagamento e valores       ³
//³das devolucoes, para que sejam impressos no Resumo de Caixa.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLj030Dev
	aDev := ExecBlock ("LJ030DEV",.F.,.F.)
	If ValType(aDev) == "A"
		nJ := 1
		For nJ := 1 to Len (aDev)
			AAdd(aDDown[ 6 ] , aClone(aDev[ nJ ]))
		Next nJ
		aCaixa[P_DEVOLUCAO] := 0
		aEval( aDev, {|x| aCaixa[P_DEVOLUCAO] += x[2] } )
	Endif
EndIf
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Le o SD1 para determinar as devolucoes somente se não existir o ponto de entrada      ³
//³LJ030DEV. Se existir,o valor da devolucao sera a soma dos valores retornados pelo P.E.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lLj030Dev
#IFDEF TOP
//	cQuery := "SELECT SUM(SD1.D1_TOTAL + SD1.D1_VALIPI - SD1.D1_VALDESC) DEVOLUCAO"
	cQuery := "SELECT SD1.D1_TOTAL,SD1.D1_VALIPI,SD1.D1_VALDESC,D1_TIPO_NF,D1_FORNECE,D1_LOJA,D1_SERIORI,D1_NFORI,D1_FILIAL"
	cQuery += " FROM " + RetSQLName("SD1") + " SD1"
	If lUsaParam
		cQuery += " WHERE SD1.D1_FILIAL BETWEEN '" + cDeFilSD1 + "' AND '" + cAteFilSD1 + "'"
		cQuery += " AND SD1.D1_EMISSAO BETWEEN '" + DToS(MV_PAR01) + "' AND '" + DToS(MV_PAR02) + "'"
		If ! (AllTrim(Upper(TCGetDB())) $ "ORACLE_INFORMIX")
			cQuery += "  AND SUBSTRING(SD1.D1_NUMCQ,1,3) BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
		Else
			cQuery += "  AND SUBSTR(SD1.D1_NUMCQ,1,3) BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
		EndIf
	Else
		cQuery += " WHERE SD1.D1_FILIAL = '" + xFilial("SD1") + "'"
		cQuery += " AND SD1.D1_EMISSAO = '" + DToS(dDataMovto) + "'"
		If ! (AllTrim(Upper(TCGetDB())) $ "ORACLE_INFORMIX")
			cQuery += "  AND SUBSTRING(SD1.D1_NUMCQ,1,3) = '" + cCaixa + "'"
		Else
			cQuery += "  AND SUBSTR(SD1.D1_NUMCQ,1,3) = '" + cCaixa + "'"
		EndIf
	EndIf
	cQuery += " AND SD1.D1_TIPO = 'D'"
	cQuery += " AND SD1.D1_ORIGLAN = 'LO'"
	cQuery += " AND SD1.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'SD1TMP', .F., .T.)

//	aCaixa[P_DEVOLUCAO] += DEVOLUCAO
	While !Eof()

		aCaixa[P_DEVOLUCAO] += (SD1TMP->D1_TOTAL + SD1TMP->D1_VALIPI - SD1TMP->D1_VALDESC)

		IF ALLTRIM(SD1TMP->D1_TIPO_NF) = "T"
					
			// Toda Troca gera um lancamento de credito devido nao haver saidas de caixa.
			// logo o saldo do caixa deve ser o mesmo ou ter seu saldo aumentado.
			aCaixa[P_VEND_CREDITO]  += (SD1TMP->D1_TOTAL + SD1TMP->D1_VALIPI - SD1TMP->D1_VALDESC)
					
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando ocorria a Devolucao de uma Venda para Cliente Conta Corrente, e o titulo ainda estava aberto no ³
		//³financeiro, este titulo era excluido pelo sistema e, sendo assim, o Resumo de Caixa ficava errado por- ³
		//³que registrava a devolucao de uma Venda para Cliente Conta Corrente, mas nao registrava a contra parti-³
		//³da deste lancamento. Sendo assim, nesses casos sera realizada a contra partida incluindo o mesmo valor ³
		//³no credito de venda. - Kelly, 04/07/03.                                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	dbSelectArea("SE1")
	  	dbSetOrder(2)
	  	If	!dbSeek(xFilial("SE1")+SD1TMP->D1_FORNECE+SD1TMP->D1_LOJA+SD1TMP->D1_SERIORI+SD1TMP->D1_NFORI)
			// Se o titulo nao foi localizado no Contas a Receber, indica que o titulo foi excluido quando da
			// devolucao da Venda, ja que o titulo ainda estava em aberto. Msg exibida pelo sistema na devolucao:				  		
			// "Em virtude de nao haverem titulos baixados, todos os titulos dessa venda foram cancelados!"
											
			// Posiciona o SF2 para descobrir qual foi a Forma de Pagto na Venda da Mercadoria
			dbSelectArea("SF2")
			DbSetOrder(1)
			dbSeek(SD1TMP->D1_FILIAL+SD1TMP->D1_NFORI+SD1TMP->D1_SERIORI+SD1TMP->D1_FORNECE+SD1TMP->D1_LOJA)
					
			// Verifica se a Forma de Pagto e CONTA CORRENTE.
			dbSelectArea("SE4")
			DbSetOrder(1)			
			dbSeek(xFilial("SE4")+SF2->F2_COND)
					
			If SE4->E4_CORRENT == "S"
		  	  	aCaixa[P_VEND_CREDITO]  += (SD1TMP->D1_TOTAL + SD1TMP->D1_VALIPI - SD1TMP->D1_VALDESC)
			Endif
	  	Endif

		DbSelectArea("SD1TMP")
		dbSkip()
	
	End
	
	dbCloseArea()
#ELSE
	dbSelectArea("SD1")
	dbSetOrder(3)
	If lUsaParam
		dbSeek(cDeFilSD1, .T. )	// Filial
	Else
		dbSeek(xFilial()+DToS(dDataMovto))
	EndIf
	While !EOF() .And. ;
		D1_FILIAL  >= cDeFilSD1 .And.;
		D1_FILIAL  <= cAteFilSD1 .And. If(lUsaParam, .T., D1_EMISSAO == dDataMovto)
	
		If lUsaParam .And. !(D1_EMISSAO >= MV_PAR01 .And.;
			 D1_EMISSAO <= MV_PAR02)
			dbSkip()
			Loop
		EndIf

		If SD1->D1_TIPO == "D" .And. SD1->D1_ORIGLAN == "LO"
			If If(lUsaParam, Left(SD1->D1_NUMCQ,3) >= MV_PAR03 .And. Left(SD1->D1_NUMCQ,3) <= MV_PAR04,;
							Substr(SD1->D1_NUMCQ,1,3) == cCaixa)
							
				aCaixa[P_DEVOLUCAO] += (SD1->D1_TOTAL + SD1->D1_VALIPI - SD1->D1_VALDESC)
			EndIf

			IF ALLTRIM(SD1->D1_TIPO_NF) = "T" .And. If(lUsaParam, Left(SD1->D1_NUMCQ,3) >= MV_PAR03 .And. Left(SD1->D1_NUMCQ,3) <= MV_PAR04,;
				Substr(SD1->D1_NUMCQ,1,3) == cCaixa)
					
				// Toda Troca gera um lancamento de credito devido nao haver saidas de caixa.
				// logo o saldo do caixa deve ser o mesmo ou ter seu saldo aumentado.
				aCaixa[P_VEND_CREDITO]  += (SD1->D1_TOTAL + SD1->D1_VALIPI - SD1->D1_VALDESC)
					
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando ocorria a Devolucao de uma Venda para Cliente Conta Corrente, e o titulo ainda estava aberto no ³
			//³financeiro, este titulo era excluido pelo sistema e, sendo assim, o Resumo de Caixa ficava errado por- ³
			//³que registrava a devolucao de uma Venda para Cliente Conta Corrente, mas nao registrava a contra parti-³
			//³da deste lancamento. Sendo assim, nesses casos sera realizada a contra partida incluindo o mesmo valor ³
			//³no credito de venda. - Kelly, 04/07/03.                                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  	dbSelectArea("SE1")
		  	dbSetOrder(2)
		  	If	!dbSeek(xFilial("SE1")+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_SERIORI+SD1->D1_NFORI)
				// Se o titulo nao foi localizado no Contas a Receber, indica que o titulo foi excluido quando da
				// devolucao da Venda, ja que o titulo ainda estava em aberto. Msg exibida pelo sistema na devolucao:				  		
				// "Em virtude de nao haverem titulos baixados, todos os titulos dessa venda foram cancelados!"
												
				// Posiciona o SF2 para descobrir qual foi a Forma de Pagto na Venda da Mercadoria
				dbSelectArea("SF2")
				DbSetOrder(1)				
				dbSeek(SD1->D1_FILIAL+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA)
						
				// Verifica se a Forma de Pagto e CONTA CORRENTE.
				dbSelectArea("SE4")
				DbSetOrder(1)				
				dbSeek(xFilial("SE4")+SF2->F2_COND)
						
				If SE4->E4_CORRENT == "S"
			  	  	aCaixa[P_VEND_CREDITO]  += (SD1->D1_TOTAL + SD1->D1_VALIPI - SD1->D1_VALDESC)
				Endif
		  	Endif
							
			dbSelectArea("SD1")						
			dbSkip()
			Loop
		EndIf

		dbSelectArea("SD1")
		dbSkip()
		
		While !Empty(cNumero) .and. cNumero == SD1->D1_SERIORI+SD1->D1_NFORI
			dbSkip()
		End
		
	End
#ENDIF
Endif

Return aCaixa

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³LJ030Refresh³ Autor ³ Cesar Valadao       ³ Data ³ 28/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Executa refresh nos listbox								   		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³SIGALOJA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJ030Refresh(nOpc)
Local cCaixa := "   "
Local dDataMovto := dDataBase

#IFNDEF TOP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a data, caixa e filial forem a mesma, faz uma pesquisa mais rapida. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (MV_PAR01 == MV_PAR02) .And. (MV_PAR03 == MV_PAR04) .And. (MV_PAR05 == MV_PAR06)
		cCaixa     := MV_PAR03
		dDataMovto := MV_PAR01
	EndIf
#ENDIF

aCaixa := MovimCaixa(cCaixa, dDataMovto)

// Alimenta Totalizadores / Arrays aDados...
Lj030Dados(aCaixa, nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen)
oMovVen:bLine := {|| {	OemToAnsi(aDadosVen[oMovVen:nAt][1]) } }
oMovVen:Refresh()
oMovSan:SetArray(aDadosSan)
oMovSan:bLine := {|| {	OemToAnsi(aDadosSan[oMovSan:nAt][1]) } }
oMovSan:Refresh()

oTotCre:Refresh()
oTotDeb:Refresh()
oSaldFinal:Refresh()
oTroco:Refresh()    
Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³ LJ030DDown ³ Autor ³ Cesar Valadao       ³ Data ³ 23/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Aumenta ou Diminui o nivel de detalhes nas formas de pagto ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³SIGALOJA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJ030DDown(nOpc, nDados)
					  
// Alimenta Totalizadores / Arrays aDados...
Lj030Dados(aCaixa, nOpc, nDados)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen)
oMovVen:bLine := {|| { OemToAnsi(aDadosVen[oMovVen:nAt][1])}}
oMovVen:Refresh()
oMovSan:SetArray(aDadosSan)
oMovSan:bLine := {|| { OemToAnsi(aDadosSan[oMovSan:nAt][1])}}
oMovSan:Refresh()
Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³LJ030Dados³ Autor ³ Cesar Valadao         ³ Data ³ 28/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao ³Fun‡„o que alimenta totalizadores por referˆncia e          ³±±
±±³           ³vetores de Dados aDadosVen e aDadosSan a partir de 		   ³±±
±±³           ³aCaixa recebido como parƒmetro.							   		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³SIGALOJA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj030Dados(aCaixa,nOpcao, nDados)
Local aCaixaStr, aSinalVend, nI, bTab, cOpcao, cOpcaoVen

cOpcao := ""
cOpcaoVen := ""	
                  
bTab      := { |x| Space( 22 - Len(x) ) }
//nTroco    := aCaixa[P_TROCO]			// Saldo Inicial
nOpcao    := IIf( nOpcao == NIL, 0, nOpcao )

If nOpcao # 0                     
	If nDados = 1 
		cOpcao := aDadosVen[ nOpcao, 1 ]
	Else
		cOpcaoVen := aDadosSan[ nOpcao, 1 ]        
	EndIf
Else
	cOpcao := ""
	cOpcaoVen := ""	
EndIf	

aCaixaStr := {}     
aDadosSan := {} 
aDadosVen := {}       

// Cria vetor com os valores em string para formar a unica coluna
For nI := 1 to Len( aCaixa )
	AAdd( aCaixaStr, Transform( aCaixa[ nI ], "@E 9,999,999.99" ) )
Next

aadd(aDadosSan,{ "  " + STR0007 + Eval(bTab, STR0007) + aCaixaStr[P_SANG_DINHEIRO  ], aCaixa[P_SANG_DINHEIRO  ]})
aadd(aDadosSan,{ "  " + STR0008 + Eval(bTab, STR0008) + aCaixaStr[P_SANG_CHEQUE    ], aCaixa[P_SANG_CHEQUE    ]})
aadd(aDadosSan,{ "  " + STR0009 + Eval(bTab, STR0009) + aCaixaStr[P_SANG_CARTAO    ], aCaixa[P_SANG_CARTAO    ]})
aadd(aDadosSan,{ "  " + STR0015 + Eval(bTab, STR0015) + aCaixaStr[P_SANG_VALE      ], aCaixa[P_SANG_VALE      ]})
aadd(aDadosSan,{ "  " + STR0010 + Eval(bTab, STR0010) + aCaixaStr[P_SANG_CONVENIO  ], aCaixa[P_SANG_CONVENIO  ]})
aadd(aDadosSan,{ "  " + STR0012 + Eval(bTab, STR0012) + aCaixaStr[P_SANG_FINANCIADO], aCaixa[P_SANG_FINANCIADO]})
aadd(aDadosSan,{ "  " + STR0041 + Eval(bTab, STR0041) + aCaixaStr[P_SANG_DEBAUTO   ], aCaixa[P_SANG_DEBAUTO   ]})
aadd(aDadosSan,{ "  " + STR0013 + Eval(bTab, STR0013) + aCaixaStr[P_SANG_OUTROS    ], aCaixa[P_SANG_OUTROS    ]})
aadd(aDadosSan,{ "  " + STR0042 + Eval(bTab, STR0042) + aCaixaStr[P_PAGAMENTOS     ], aCaixa[P_PAGAMENTOS     ]})
aadd(aDadosSan,{ "  " + STR0043 + Eval(bTab, STR0043) + aCaixaStr[P_TRANSF_ORIGEM  ], aCaixa[P_TRANSF_ORIGEM  ]})
If ExistBlock("LJ030DEV")  
	TrataNivel( aDadosSan, STR0016, cOpcaoVen , 6, aCaixaStr[P_DEVOLUCAO      ], aCaixa[P_DEVOLUCAO      ])
Else
	aadd(aDadosSan,{ "  " + STR0016 + Eval(bTab, STR0016) + aCaixaStr[P_DEVOLUCAO      ], aCaixa[P_DEVOLUCAO      ]})
EndIf

nTotDebito := 	aCaixa[P_SANG_DINHEIRO ] + aCaixa[P_SANG_CHEQUE     ] + ;
				aCaixa[P_SANG_CARTAO   ] + aCaixa[P_SANG_VALE       ] + ;
				aCaixa[P_SANG_CONVENIO ] + aCaixa[P_SANG_FINANCIADO ] + ;
				aCaixa[P_SANG_DEBAUTO  ] + aCaixa[P_PAGAMENTOS      ] + ;
				aCaixa[P_TRANSF_ORIGEM ] + aCaixa[P_DEVOLUCAO       ] + ;
				aCaixa[P_SANG_OUTROS   ]

aadd(aDadosVen,{ "  " + STR0007 + Eval( bTab, STR0007 ) + aCaixaStr[P_VEND_DINHEIRO ], aCaixa[P_VEND_DINHEIRO]})
aadd(aDadosVen,{ "  " + STR0008 + Eval( bTab, STR0008 ) + aCaixaStr[P_VEND_CHEQUE   ], aCaixa[P_VEND_CHEQUE]  })

TrataNivel( aDadosVen, STR0009, cOpcao, 1, aCaixaStr[P_VEND_CARTAO    ], aCaixa[P_VEND_CARTAO]    )
TrataNivel( aDadosVen, STR0011, cOpcao, 2, aCaixaStr[P_VEND_VALE      ], aCaixa[P_VEND_VALE]      )
TrataNivel( aDadosVen, STR0010, cOpcao, 3, aCaixaStr[P_VEND_CONVENIO  ], aCaixa[P_VEND_CONVENIO]  )
TrataNivel( aDadosVen, STR0012, cOpcao, 4, aCaixaStr[P_VEND_FINANCIADO], aCaixa[P_VEND_FINANCIADO])
TrataNivel( aDadosVen, STR0041, cOpcao, 5, aCaixaStr[P_VEND_DEBAUTO   ], aCaixa[P_VEND_DEBAUTO]   )

aadd(aDadosVen,{ "  " + STR0013 + Eval( bTab, STR0013 ) + aCaixaStr[P_VEND_OUTROS   ], aCaixa[P_VEND_OUTROS]   })
aadd(aDadosVen,{ "  " + STR0045 + Eval( bTab, STR0045 ) + aCaixaStr[P_VEND_CREDITO  ], aCaixa[P_VEND_CREDITO]  })
aadd(aDadosVen,{ "  " + STR0043 + Eval( bTab, STR0043 ) + aCaixaStr[P_TRANSF_DESTINO], aCaixa[P_TRANSF_DESTINO]})
aadd(aDadosVen,{ "  " + STR0044 + Eval( bTab, STR0044 ) + aCaixaStr[P_RECEBIMENTOS  ], aCaixa[P_RECEBIMENTOS]  })

nTotCredito :=	aCaixa[P_VEND_DINHEIRO ] + aCaixa[P_VEND_CHEQUE     ] + ;
				aCaixa[P_VEND_CARTAO   ] + aCaixa[P_VEND_VALE       ] + ;
				aCaixa[P_VEND_CONVENIO ] + aCaixa[P_VEND_FINANCIADO ] + ;
				aCaixa[P_VEND_DEBAUTO  ] + aCaixa[P_VEND_CREDITO    ] + ;
				aCaixa[P_VEND_OUTROS   ] + aCaixa[P_TRANSF_DESTINO  ] + ;
				aCaixa[P_RECEBIMENTOS  ]
       
nSaldFinal := nTotCredito - nTotDebito		//nTroco + 
Return(NIL)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TrataNivel³ Autor ³ Gustavo Henrique      ³ Data ³ 26/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para tratar opcoes disponiveis para Drill-Down      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TrataNivel(ExpC0, ExpC1,ExpC2,ExpN3,ExpC4)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC0 = Array que irá receber valores                      ³±±
±±³          ³ ExpC1 = String a ser exibida no ListBox                    ³±±
±±³          ³ ExpC2 = Opcao selecionada com clique duplo                 ³±±
±±³          ³ ExpN3 = Opcao do drill down a ser tratada                  ³±±
±±³          ³ ExpC4 = String com o Valor atualizado da linha do listbox  ³±±
±±³          ³ ExpN5 = Valor atualizado da linha do listbox 			     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³ Vetores:                                                   ³±±
±±³          ³ aSinal - Vetor declarado na funcao principal que           ³±±
±±³          ³          armazena os sinais de "+" e "-" dos itens que     ³±±
±±³          ³          podem ter subitens. Este varia de acordo com o    ³±±
±±³          ³          estado do item: aberto ou fechado.                ³±±
±±³          ³ aDDown - Vetor declarado na funcao principal que           ³±±
±±³          ³          armazenao os subitens dos itens do LisBox que     ³±±
±±³          ³          podem ter variacao de estado: aberto ou fechado.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOJC030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TrataNivel( aArr, cString, cDblClick, nOpDrill, cValor, nValor )

Local nI, bTab

// Espacos para alinhar a direita o valor no ListBox
bTab := { |x| Space( 22 - Len(x) ) }
                                                    
// Se a string passada estiver contida na opcao que foi selecionada com DblClick no ListBox
If cString $ cDblClick
	// Abre os subitens do item do ListBox se houverem
	If aSinal[nOpDrill] == "+" .and. Len( aDDown[nOpDrill] ) > 0
		aSinal[nOpDrill] := "-"
		AAdd( aArr, { aSinal[nOpDrill] + " " + cString + Eval( bTab, cString ), nValor } )
		For nI := 1 to Len( aDDown[nOpDrill] )
			AAdd( aArr, aDDown[nOpDrill, nI] )
		Next nI	
	Else                                              
		// Se nao houverem subitens, reapresenta o item e muda apenas o sinal.
		aSinal[nOpDrill] := IIf( aSinal[nOpDrill] == "+", "-", "+" )
		AAdd( aArr, { aSinal[nOpDrill] + " " + cString + Eval( bTab, cString ) + cValor, nValor } )
	EndIf
Else                                               
	// Se estiver aberto, reimprime os subitens
	If aSinal[nOpDrill] == "-" .and. Len( aDDown[nOpDrill] ) > 0
		// Apenas mantem o que estava anteriormente no ListBox
		AAdd( aArr, { aSinal[nOpDrill] + " " + cString + Eval( bTab, cString ), nValor } )
		For nI := 1 to Len( aDDown[nOpDrill] )
			AAdd( aArr, aDDown[nOpDrill, nI] )
		Next nI	
	Else	
		// Apenas mantem o que estava anteriormente no ListBox
		AAdd( aArr, { aSinal[nOpDrill] + " " + cString + Eval( bTab, cString ) + cValor, nValor } )
	EndIf
EndIf

Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjustaSX1    ³Autor ³ Cesar Valadao        ³Data³ 07/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(cPerg)

// A Pergunte LJC030 nao eh mais usada desde a 2.06 e sera substituida pela nova.
If SX1->(dbSeek("LJC03001")) .And. Left(SX1->X1_PERGUNT,16) == "Totaliza Filiais"
	RecLock("SX1", .F.)
	SX1->(dbDelete())
	MsUnLock()
EndIf
PutSx1(cPerg,"01","De Data           ?","De Data           ?","De Data           ?","mv_ch1","D",08,0,0,"G","",  "","","","mv_par01","","","","01/01/2003","","","","","","","","","","","","")
PutSx1(cPerg,"02","Ate Data          ?","Ate Data          ?","Ate Data          ?","mv_ch2","D",08,0,0,"G","(mv_par02>=mv_par01)",  "","","","mv_par02","","","","31/12/2003","","","","","","","","","","","","")
PutSx1(cPerg,"03","De Caixa          ?","De Caixa          ?","De Caixa          ?","mv_ch3","C",03,0,1,"G","","A62","","","mv_par03","","","",          "","","","","","","","","","","","","")
PutSx1(cPerg,"04","Ate Caixa         ?","Ate Caixa         ?","Ate Caixa         ?","mv_ch4","C",03,0,1,"G","(mv_par04>=mv_par03)","A62","","","mv_par04","","","",       "ZZZ","","","","","","","","","","","","")
PutSx1(cPerg,"05","De Filial         ?","De Filial         ?","De Filial         ?","mv_ch5","C",02,0,1,"G","",  "","","","mv_par05","","","",          "","","","","","","","","","","","","")
PutSx1(cPerg,"06","Ate Filial        ?","Ate Filial        ?","Ate Filial        ?","mv_ch6","C",02,0,1,"G","(mv_par06>=mv_par05)",  "","","","mv_par06","","","",        "ZZ","","","","","","","","","","","","")
Return(NIL)                                   
