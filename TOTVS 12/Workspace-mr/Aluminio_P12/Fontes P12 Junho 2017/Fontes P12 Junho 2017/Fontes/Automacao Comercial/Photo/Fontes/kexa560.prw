#INCLUDE "KEXA560.CH"
#INCLUDE "FIVEWIN.CH"

#DEFINE _PICTURE	19

#DEFINE P_TROCO   		    1
#DEFINE P_PAGAMENTOS	    2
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
±±³Fun‡„o	 ³ KEXA560	³ Autor ³ Julio Wittwer         ³ Data ³ 30/01/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Resumo do Caixa                 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LOJC030()						             			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA 									              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMADOR³ BOPS ³ DATA   ³  DESCRICAO                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre Veiga³Melhor³25/09/00³Inclusão da impressao do resumo no ECF     ³±±
±±³Ronaldo R. ³Melhor³25/10/00³Considerar sinal e devol. do sinal(Kodak)  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXA560  ºAutor  ³Marcelo Almeida     º Data ³  05/02/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Customizacao para Transformar esta Rotina do Padrao para o º±±
±±º          ³ KRMS.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine Lopes - 05/02/01                           º±±
±±º          ³ Inclusao da Rotina para verificar se existem abatimentos   º±±
±±º          ³ referentes a Lancamentos no Contas a Receber (SE1).        º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Marcos Farineli       - 19/04/01                           º±±
±±º          ³ Localizacao para o Chile                                   º±±
±±º          ³ Inclui o tratamento multimoeda (segrega as moedas que nao  º±±
±±º          ³ estao sendo tratadas no movimento) e oferece checkbox para º±±
±±º          ³ conversao da moeda para a moeda padrao do sistema          º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Fabio Fongaro         - 29/08/03                           º±±
±±º          ³ Mudanca da consulta do caixa, para "K20" ao invez do "23"  º±±
±±º          ³ que busca no SX5 que nao eh atualizado pela rotina de      º±±
±±º          ³ sincronismo.                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA560()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para considerar um determinado numerario criado ³
//³  pelo cliente no campo A6_CVALE                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cNomeCxa    := Space(30)
Local nTotDeb     := 0
Local nTotCre     := 0
Local nSaldFinal  := 0
Local aCaixa      := {}
Local nI          := 0

PRIVATE nI        := 0
PRIVATE cCaixa    := "   "
PRIVATE dDataMovto:= dDataBase
PRIVATE cAgCx     := CriaVar("A6_AGENCIA")
PRIVATE aDadosVen := {{"",""}}
PRIVATE aDadosSan	:= {{"",""}}
PRIVATE lConverte := .T.
PRIVATE cMoeda    := 1
PRIVATE nDevolucao:= 0
Private nTotalDev := 0
Private nTroco    := 0

Private oDlg , oFnt, oSaldFinal , oTotCre , oTotDeb , oNomeCxa, oMovVen , oMovSan , oTroco


// Define a Moeda que o sistema esta utilizando.

For nI := 1 to MoedFin()
	If Alltrim(GetMv("MV_SIMB"+Str(nI,1))) == Alltrim(cAgCx)
		//cMoeda := StrZero(nI,2)
		cMoeda := nI
	EndIf
Next nI

If Alltrim(cAgCx) == "."
	//cMoeda := "01"
	cMoeda := 1
EndIf


DEFINE MSDIALOG oDlg FROM	0.1,0.1 TO 425,580 ;
TITLE STR0001 PIXEL OF oMainWnd  // Resumo de Caixa

DEFINE FONT oFnt	NAME "TIMES NEW ROMAN" SIZE 9,13 BOLD   //Largura x Altura

@ 45 , 232 TO 70 , 288 LABEL "SALDO FINAL"       OF oDlg PIXEL // sld final
@ -1 , 004 TO 40 , 228 LABEL "" OF oDlg  PIXEL
@ 180, 004 TO 201, 113 LABEL "" OF oDlg  PIXEL
@ 180, 119 TO 201, 228 LABEL "" OF oDlg  PIXEL

If cPaisLoc == "BRA"
	@ 10 , 7   SAY OemToAnsi(STR0004)   SIZE 49, 10 OF oDlg PIXEL  // &C¢digo do Caixa:
Else		//Chile e Mexico
	@  3, 7   CheckBox oCheckC Var lConverte Prompt STR0048 SIZE 120,10 OF oDlg PIXEL// CheckBox para ver se converte o movimento da moeda
	@ 14 , 7   SAY OemToAnsi(STR0004)   SIZE 49, 10 OF oDlg PIXEL  // &C¢digo do Caixa:
EndIf

@ 27 , 7   SAY OemToAnsi(STR0005)   SIZE 49, 10 OF oDlg PIXEL  // Saldo Inicial:
@ 27 , 123 SAY OemToAnsi(STR0006)   SIZE 60, 10 OF oDlg PIXEL  // Data do Movimento:

If cPaisLoc == "BRA"
	@ 10 , 123 MSGET oNomeCxa    VAR cNomeCxa WHEN .f. SIZE 100.6, 10 OF oDlg PIXEL RIGHT
Else		//Chile e Mexico
	@ 14 , 123 MSGET oNomeCxa    VAR cNomeCxa WHEN .f. SIZE 100.6, 10 OF oDlg PIXEL RIGHT
EndIf

@ 27 , 67  SAY oTroco PROMPT	nTroco SIZE 42, 10 OF oDlg PIXEL RIGHT PICTURE PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA)  //"@E 999,999,999.99
@ 27 , 182 SAY dDataMovto 	SIZE 42, 10 OF oDlg PIXEL RIGHT


@ 45,004 LISTBOX oMovVen FIELDS ;
HEADER	OemToAnsi(STR0002),OemToAnsi(STR0047) ; // Cr‚ditos (Vendas)
COLSIZES 50,20 SIZE 109,132 ;
OF oDlg PIXEL

@ 45,119 LISTBOX oMovSan FIELDS ;
HEADER	OemToAnsi(STR0003),OemToAnsi(STR0047) ; // D‚bitos (Sangrias)
COLSIZES 50,20 SIZE 109,132 ;
OF oDlg PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen) ; oMovSan:SetArray(aDadosSan)
oMovVen:bLine := {|| {	OemToAnsi(aDadosVen[oMovVen:nAt][1]) , ;
AjustRight(aDadosVen[oMovVen:nAt][2]) } }
oMovSan:bLine := {|| {	OemToAnsi(aDadosSan[oMovSan:nAt][1]) , ;
AjustRight(aDadosSan[oMovSan:nAt][2]) } }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Get para pegar o c¢digo do caixa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cPaisLoc == "BRA"
	//@ 10 , 67  MSGET cCaixa F3  "23" Picture "@!";  // F3 "23"
	//VALID lj030Verif() .and. ;
	//LJ030Refresh(oDlg,cCaixa,@cNomeCxa,@nTroco,@nTotCre,@nTotDeb,;
	//@nSaldFinal,oMovVen,oMovSan,@aCaixa) ;
	//SIZE 35.5, 10 OF oDlg PIXEL RIGHT

	@ 10,67 MSGET cCaixa F3 "K20" PICTURE "@!" VALID ExistCpo("SA6",cCaixa)                      .AND.;
	LJ030Refresh(oDlg,cCaixa,@cNomeCxa,@nTroco,@nTotCre,@nTotDeb,@nSaldFinal,oMovVen,oMovSan,@aCaixa) ;
	SIZE 35.5, 10 OF oDlg PIXEL RIGHT


Else		//Chile e Mexico
	@ 14,65  MSGET cCaixa F3  "K21" Picture "@!";
	VALID (lj030Verif() .and. IIF(Empty(cAgCx),ExistCpo("SA6",cCaixa),ExistCpo("SA6",cCaixa+cAgCx)));
	SIZE 20, 10 OF oDlg PIXEL RIGHT
	
	// Incluido para localizacao KRMS Chile
	//
	@ 14,90 MSGET cAgCx Picture "@!";
	VALID ExistCpo("SA6",cCaixa+cAgCx) .and. ;
	LJ030RefrChi(oDlg,cCaixa,@cNomeCxa,@nTroco,@nTotCre,@nTotDeb,;
	@nSaldFinal,oMovVen,oMovSan,@aCaixa,cAgCx) ;
	When !Empty(cCaixa) SIZE 20, 10 OF oDlg PIXEL RIGHT
EndIf

@ 187, 7   SAY OemToAnsi(STR0014)   SIZE 53, 10 OF oDlg PIXEL  // Total de Cr‚ditos
@ 187, 57  MSGET oTotCre	  Var nTotCre	  WHEN .F.;
SIZE 55, 10 OF oDlg PIXEL RIGHT PICTURE PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //"@E 999,999,999.99"

@ 187, 123 SAY Oemtoansi(STR0017)   SIZE 53, 10 OF oDlg PIXEL  // Total de D‚bitos
@ 187, 172 MSGET oTotDeb	  Var nTotDeb WHEN .F.;
SIZE 55, 10 OF oDlg PIXEL RIGHT PICTURE PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //"@E 999,999,999.99"

@ 55, 238 SAY oSaldFinal PROMPT nSaldFinal SIZE 46, 12 OF oDlg;
PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //"@E 9,999,999.99"

@ 0.1, 60 BUTTON STR0019 SIZE 40,11 FONT oDlg:oFont ACTION Lj030Imp(aCaixa) WHEN !empty(aCaixa) OF oDlg	// Imprimir
@ 1.3, 60 BUTTON STR0046 SIZE 40,11 FONT oDlg:oFont ACTION ExecBlock('Lj030ECF') WHEN (!empty(aCaixa).and.lFiscal.and.ExistBlock('Lj030ECF')) OF oDlg 	// Imprimir ECF
@ 2.6, 60 BUTTON STR0020 SIZE 40,11 FONT oDlg:oFont ACTION oDlg:End() OF oDlg CANCEL		// Sair

ACTIVATE MSDIALOG oDlg ON INIT (oMovVen:refresh(),oMovSan:Refresh())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados						           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SL1") ; dbSetOrder(1)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ LJ030Imp ³ Autor ³ Elaine F. T. Beraldo  ³ Data ³ 29/07/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do Fechamento do Caixa    						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LJ030Imp(<aCaixa>)					             		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj030Imp(aCaixa)

LOCAL cDesc1 := STR0021  // Esta opcao permite que seja impresso o Fechamento de Caixa
LOCAL cDesc2 := STR0022  // da data corrente.
LOCAL cDesc3 := ""
LOCAL cString:= "SL1"
PRIVATE cNomeProg := "LOJCA030"
PRIVATE cTitulo   := STR0023  // Fechamento de Caixa
PRIVATE aReturn   := { STR0024, 1,STR0025, 2, 2, 1, "",1 } // Zebrado / Administracao
PRIVATE nLastKey  := 0
PRIVATE li:=80,m_pag:=1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Imporessao do Cabecalho e Rodape   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel   := "FECHACXA"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 				           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetPrint(cString,wnrel,"",cTitulo,cDesc1,cDesc2,cDesc3,.F.,"")
If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif    

// Se for Mexico, usa a impressao especifica para o Mexico
IF cPaisLoc == "MEX"
   RptStatus({|lEnd| KMexResCj(@lEnd,wnRel,cString,aCaixa)},cTitulo)
ELSE
   RptStatus({|lEnd| Lj030ImpTe(@lEnd,wnRel,cString,aCaixa)},cTitulo)
ENDIF

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o	  ³Lj030ImpTe³ Autor ³ Alice Yamamoto        ³ Data ³ 25/06/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do fechamento do caixa	                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³Lj030ImpTe(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ SIGACON                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd 	- A‡Æo do Codeblock						      	   ³±±
±±³			  ³ wnRel	- T¡tulo do relat¢rio				               ³±±
±±³			  ³ cString - Mensagem							               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj030ImpTe(lEnd,WnRel,cString,aCaixa)

LOCAL cTamanho:=" ",nLimite:=80, l:=0
LOCAL nTotCredito := 0 , nTotDebito := 0 , nSaldFinal := 0
Local nI

Lj030Dados(aCaixa,;	// Alimenta Totalizadores / Arrays aDados...
@nTroco,@nTotCredito,@nTotDebito,;
@nSaldFinal)

@ 01,00 Psay " --------------------------------------------------------------------- "
@ 02,00 Psay STR0026  // | Empresa :
@ 02,12 Psay SM0->M0_NOMECOM
@ 02,70 Psay "|"
@ 03,00 Psay "|---------------------------------------------------------------------|"
@ 04,00 Psay STR0027  // |                         FECHAMENTO DO CAIXA                         |
@ 05,00 Psay "|---------------------------------------------------------------------|"
@ 06,00 Psay STR0028  // | Codigo :
@ 06,11 Psay SA6->A6_COD+"/"+SA6->A6_AGENCIA+"-"+SA6->A6_NOME
@ 06,70 Psay "|"
@ 07,00 Psay "|"
@ 07,02 PSay STR0049 // Valores em... (nome da moeda)
@ 07,16 PSay IIF(lConverte,Alltrim(GetMV("MV_MOEDA1")),Alltrim(GetMV("MV_MOEDA"+Alltrim(Str(cMoeda)))))
@ 07,70 PSay "|"
//@ 08,00 Psay STR0029  // | Data do Movimento :
//@ 08,25 Psay dDataMovto
@ 08,00 Psay Alltrim(STR0029)+" "+DTOC(dDataMovto)  // | Data do Movimento :
@ 08,70 Psay "|"
@ 09,00 Psay "|---------------------------------------------------------------------|"
@ 10,00 Psay "|                                                                     |"
@ 11,00 Psay STR0030  // | Saldo Inicial ..................................
@ 11,51 Psay nTroco picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
@ 11,70 Psay "|"
@ 12,00 Psay "|                                                                     |"
@ 13,00 Psay "|---------------------------------------------------------------------|"
@ 14,00 Psay "|                                                                     |"
@ 15,00 Psay STR0031  // Cr‚ditos / Vendas
@ 15,51 Psay nTotCredito picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
@ 15,70 Psay "|"
@ 16,00 Psay "|                                                                     |"

l:= 17

For nI :=1 to len(aDadosVen)
	@ l,00 Psay "| "+OemToAnsi(padr(aDadosVen[nI][1]+" ",48,"."))
	@ l,51 Psay aDadosVen[nI][2]		Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //"@E 999,999,999,999.99"
	@ l++,70 Psay "|"
Next

@ l++,00 Psay "|---------------------------------------------------------------------|"
@ l++,00 Psay "|                                                                     |"
@ l  ,00 Psay STR0033  // Debitos / Sangrias
@ l  ,51 Psay nTotDebito picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
@ l++,70 Psay "|"
@ l++,00 Psay "|                                                                     |"

For nI :=1 to len(aDadosSan)
	@ l,00 Psay "| "+OemToAnsi(padr(aDadosSan[nI][1]+" ",48,"."))
	@ l,51 Psay aDadosSan[nI][2] picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
	@ l++,70 Psay "|"
Next

@ l++,00 Psay "|---------------------------------------------------------------------|"
@ l++,00 Psay "|"
@ l  ,00 Psay STR0034  // | Saldo Final ....................................
@ l  ,51 Psay nSaldFinal Picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
@ l++,70 Psay "|"
@ l++,00 Psay "|                                                                     |"
@ l++,00 Psay " --------------------------------------------------------------------- "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool						              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif

Ms_Flush()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³MovimCaixa³ Autor ³ Julio Wittwer	      ³ Data ³ 31/01/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Carrega array com valores totais do caixa em uma data       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³MovimCaixa(ExpC1,ExpD1) = Caixa e Data Desejada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MovimCaixa(cCaixa,dDataMovto)

Local cNumero 	:= ""
Local aCaixa  	:= ARRAY( P_MAXDEFINE )
Local lOk, aAreaSL1
Local nI		:= 0
//Local cVuelto   := IIF(cPaisLoc # "BRA","L1_VUELTO"+Alltrim(Str(cMoeda)),"")

Local nCreditoVend := 0
Local lCreditoVend := .T.
Local nValor     := 0


For nI:=1 to len(aCaixa)
	aCaixa[nI] := 0
Next

dDataMovto 		:= Iif(dDataMovto=Nil,dDataBase,dDataMovto)
cCaixa 			:= SubStr(cCaixa,1,3)
nTroco         := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura do SE5 para considerar: Sangria, Troco e Movimenta-³
//³ ‡”es banc rias.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE5")
dbSEtOrder(1)
dbGoTop()

If cPaisLoc == "BRA"
	
	DbSeek(xFilial("SE5")+DTOS(dDataMovto)+cCaixa,.T.)
	
Else		//Chile e Mexico
	
	DbSeek(xFilial("SE5")+DTOS(dDataMovto)+cCaixa+cAgCx,.T.)
	
EndIf



While !Eof() .and. 	E5_FILIAL == xFilial("SE5") .and. ;
	E5_BANCO ==  cCaixa .and. E5_DATA  ==  dDataMovto
	
	IF E5_SITUACA == "C" .or. Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) == "ES"
		// Estorno ou cancelado
		dbSkip()
		Loop
	Endif
	
	// Avalia a moeda da movimentacao
	
	If cPaisLoc <> "BRA"			//Chile e Mexico
		If Val(E5_MOEDA) # cMoeda .or. Alltrim(E5_AGENCIA) # Alltrim(cAgCx)
			dbSkip()
			Loop
		Endif
	EndIf
	
	IF alltrim(E5_TIPO) $ "CS|CR" .AND. E5_TIPODOC == "FS"
		//	Se o Lancamento foi gerado atraves de um Sinal utilizado no Cupom.
		// O Sinal e incorporado ao Caixa atraves do Lancamento gerado pela Captacao / Precificacao.
		// Entretanto, como o Sinal tambem e utilizado como forma de Pagamento na Vendas Rapida e
		// Balcao, o Padrao gera outro lancamento de Sinal, duplicando a entrada de dinheiro.
		// Neste filtro, esta duplicidade e desconsiderada. - Kelly Christine.
		dbSkip()
		Loop
	Endif
	
	If E5_TIPODOC == "LJ" 		// Vendas a Vista, est  contido em L1_DINHEIRO
		// Caso esclusivo de Devolucao.
		IF SE5->E5_RECPAG == "P"  .and.  Empty(SE5->E5_PREFIXO) 	//.and. Empty(SE5->E5_NUMERO)
		Else
			dbSkip()
			Loop
		Endif
	Endif
	
	IF E5_TIPODOC $ "DC/JR/MT/CM/D2/J2/M2/C2/V2/CP/TL"  //Valores de Baixas
		dbSkip()
		Loop
	Endif
	
	//Verifica se tem cancelamento para este titulo.
	If TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
		dbSkip()
		Loop
	EndIf
	
	
	nValor := SE5->E5_VALOR
	
	
	If cPaisLoc <> "BRA"
		if lConverte
			nValor := xMoeda(SE5->E5_VALOR, cMoeda  , 1 , dDataBase , 2)
		Endif
	Endif
	
	
	If E5_TIPODOC == "TR" .and. Iif(cPaisLoc == "BRA",SE5->E5_MOEDA,alltrim(SE5->E5_TIPO)) == "TC" .and. SE5->E5_RECPAG == "R"	// => Saldo inicial
		
		aCaixa[P_TROCO] += nValor
		
		// Trata Trocas
	ElseIf E5_TIPODOC == "VL"  .or. Empty(SE5->E5_TIPODOC)
		If E5_RECPAG == "P"
			aCaixa[P_PAGAMENTOS] += nValor
		ElseIf E5_RECPAG=="R"
			aCaixa[P_RECEBIMENTOS] += nValor
			//Atualiza a Tela com entrada de Dinheiro
			if Empty(SE5->E5_TIPODOC) .and. ALLTRIM(SE5->E5_NATUREZ) $ "TROCO|VUELTO"
	            nTroco := nTroco + nValor
	   		endif
		Endif
		
		// Trata Devolucoes nao utiliza o campo E5_MOEDA.
	ElseIf  SE5->E5_RECPAG == "P"  .and.  Empty(SE5->E5_PREFIXO) .and.  SE5->E5_TIPODOC == "LJ"		//.and. Empty(SE5->E5_NUMERO) 
		
		// Nao define a moeda devido estar sendo gerada uma ncc para este cliente na realidade
		// este cliente nao ira levar nada durante o processo de devolucao.
		// Apesar de que esta sendo segado E5 PAGAMENTO PARA ESTE CLIENTE E E1 NCC ele esta recebendo
		// duas vezes conIme rotina do padrao.
		
		
		If alltrim(E5_TIPO) == Getmv("MV_SIMB1")
			aCaixa[P_SANG_DINHEIRO] += nValor
		ElseIf alltrim(E5_TIPO) $ "C1,C2,C3,C4,C5,CH"
			aCaixa[P_SANG_CHEQUE] += nValor
		ElseIf alltrim(E5_TIPO)  == "CC"
			aCaixa[P_SANG_CARTAO] += nValor
		ElseIf alltrim(E5_TIPO) == "VA"
			aCaixa[P_SANG_VALE] += nValor
		ElseIf alltrim(E5_TIPO) == "CO"
			aCaixa[P_SANG_CONVENIO] += nValor
		ElseIf alltrim(E5_TIPO) == "FI"
			aCaixa[P_SANG_FINANCIADO] += nValor
		ElseIf alltrim(E5_TIPO) == "CD"
			aCaixa[P_SANG_DEBAUTO]  += nValor
		Else
			aCaixa[P_SANG_OUTROS] += nValor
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
		
		aCaixa[P_VEND_CREDITO]  += nValor // CASO ( 1 )
		
		
	ElseIf E5_TIPODOC $ "SG/TR/TE" .and. SE5->E5_RECPAG == "P"
		If Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) == Getmv("MV_SIMB1")
			aCaixa[P_SANG_DINHEIRO]   +=  nValor
		ElseIf Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) $ "C1,C2,C3,C4,C5,CH"
			aCaixa[P_SANG_CHEQUE]     += nValor
		ElseIf Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) == "CC"
			aCaixa[P_SANG_CARTAO]     += nValor
		ElseIf Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) == "VA"
			aCaixa[P_SANG_VALE]       += nValor
		ElseIf Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) == "CO"
			aCaixa[P_SANG_CONVENIO]   += nValor
		ElseIf Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) == "FI"
			aCaixa[P_SANG_FINANCIADO] += nValor
		ElseIf Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) == "CD"
			aCaixa[P_SANG_DEBAUTO]    += nValor
		Else
			aCaixa[P_SANG_OUTROS]     += nValor
		Endif
		
	ElseIf E5_TIPODOC $ "TR/TE"
		If E5_RECPAG == "R" .and. Iif(cPaisLoc == "BRA",SE5->E5_MOEDA,alltrim(SE5->E5_TIPO)) != "TC"	// O troco entrou como saldo inicial
			aCaixa[P_TRANSF_DESTINO]  += nValor
		Endif
		
	EndIf
	
	SE5->(dbSkip())
	
EndDo


dbSelectArea("SL4")
dbSetOrder(1)

dbSelectArea("SL2")
dbSetOrder(1)

dbSelectArea("SL1")
dbSetOrder(5)


dbSeek( xFilial("SL1") + cCaixa + Dtos(dDataMovto) )

While !Eof() .And. ;
	L1_FILIAL == cFilial .And. ;
	L1_OPERADO == cCaixa .And. ;
	L1_EMISSAO == dDataMovto
	
	If Empty(SL1->L1_DOC)
		dbSkip()
		Loop
	EndIf
	
	
	// Em outros paises nao pode entrar no resumo de caixa
	// devido se tratar de vendas de valor a menor ou seja a
	// ncc esta maior que o valor da venda. Neste caso
	// nao ha entrada de dinheiro no caixa do criente
	// sera gerada um sangria do troco ou uma ncc da diferenca
	if cPaisLoc <> "BRA"
		If  SL1->L1_VLRTOT < 0
			dbSkip()
			Loop
		Endif
	Endif
	
	dbSelectArea( "SL2" ) ; dbSeek( xFilial("SL2") + SL1->L1_NUM )
	dbSelectArea( "SF4" ) ; dbSeek( xFilial("SF4") + SL2->L2_TES )
	dbSelectArea( "SL4" ) ; dbSeek( xFilial("SL4") + SL1->L1_NUM )
	
	
	dbSelectArea( "SL1" )
	If SF4->F4_DUPLIC != "S"
		dbSkip()
		Loop
	Endif
	
	
	// Tratamento Exclusivo para a Forma de DP.
	// O motivo de estarmos usando o outros separado ocorre em funcao de quanquer tipo de forma diferente do
	// nao cadastrado  cair no campo L1_OUTROS incluse as ncc para nos nesta situacao nao interessa as
	// Ncc somente os DP.
	DbSelectArea("SL4")
	While !Eof() .and. SL4->L4_NUM  == SL1->L1_NUM  .and.  SL4->L4_FILIAL == SL1->L1_FILIAL
		
		if cPaisLoc <> "BRA"
			If SL4->L4_MOEDA <> cMoeda
				SL4->(DBSKIP())
				LOOP
			Endif
		Endif
		
		nValor := SL4->L4_VALOR
		
		If cPaisLoc <> "BRA"
			if lConverte
				nValor := xMoeda(nValor , cMoeda  , 1 , dDataBase , 2)
			Endif
		Endif
		
		//Verifica o simbolo da moeda pois no SL4 e gravado o conteudo do MV_SIMB1...5
		If alltrim(SL4->L4_FORMA)    == IIF(cPaisLoc=="BRA",Getmv("MV_SIMB1"),GetMv("MV_SIMB"+Str(cMoeda,1)))
			aCaixa[P_VEND_DINHEIRO]   	 += nValor
		ElseIf alltrim(SL4->L4_FORMA) $ "C1,C2,C3,C4,C5,CH"
			aCaixa[P_VEND_CHEQUE] 	    += nValor
		ElseIf alltrim(SL4->L4_FORMA) == "CC"
			aCaixa[P_VEND_CARTAO]      += nValor
		ElseIf alltrim(SL4->L4_FORMA) == "VA"
			aCaixa[P_VEND_VALE]        += nValor
		ElseIf alltrim(SL4->L4_FORMA) == "CO"
			aCaixa[P_VEND_CONVENIO]     += nValor
		ElseIf alltrim(SL4->L4_FORMA) == "FI"
			aCaixa[P_VEND_FINANCIADO]   += nValor
		ElseIf alltrim(SL4->L4_FORMA) == "CD"
			aCaixa[P_VEND_DEBAUTO]      += nValor
		ElseIf alltrim(SL4->L4_FORMA) == "DP"
			aCaixa[P_VEND_OUTROS]      += nValor   // Lanco a partida e contra partida
			aCaixa[P_SANG_OUTROS]      += nValor   // Fazendo com que o saldo do caixa nao se altere
		ElseIf alltrim(SL4->L4_FORMA) $ "CS|CR"
			aCaixa[P_VEND_CREDITO]     += nValor
			aCaixa[P_SANG_OUTROS]      += nValor	  // Logo faco uma contrapartida do valor para bater o caixa
		Endif
		
		SL4->(DbSkip())
		
	Enddo
	
	dbSelectArea( "SL4" ) ; dbSeek( xFilial("SL4") + SL1->L1_NUM )
	
	dbSelectArea( "SL1" )
	dbSkip()
	
EndDo



//
//Monta resumo de com base no SE1 visto se tratar de sinal e conta corrente
//
DbSelectArea("SE1")
//DbSetOrder(20)
DbOrderNickName("KEXSE16")			
dbSeek(xFilial("SE1") + DTOS( dDataMovto ) + cCaixa )
While !Eof() .and. ;
	E1_FILIAL  ==  xFilial("SE1") .and. ;
	E1_PORTADO ==  cCaixa .and. ;
	E1_EMISSAO ==  dDataMovto
	
	
	// Avalia moeda do movimento
	If cPaisLoc <> "BRA"		//Chile e Mexico
		If SE1->E1_MOEDA # cMoeda
			DbSkip()
			Loop
		EndIf
	EndIf
	
	
	IF ALLTRIM(SE1->E1_ORIGEM) $ "LOJA020" .and. SE1->E1_TIPO = "NCC"
		nValor := SE1->E1_VALOR
		
		If cPaisLoc <> "BRA"
			if lConverte
				nValor := xMoeda(nValor , cMoeda  , 1 , dDataBase , 2)
			Endif
		Endif
		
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
	
	IF ALLTRIM(SE1->E1_ORIGEM) $ "KEXA020|KEXA170"
		
		If alltrim(SE1->E1_TIPO) == "NCC"
			DbSkip()
			Loop
		EndIf
		
		
		nValor := SE1->E1_VLRREAL
		
		If cPaisLoc <> "BRA"
			if lConverte
				nValor := xMoeda(nValor , cMoeda  , 1 , dDataBase , 2)
			Endif
		Endif
		
		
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
		
		
	Endif
	
	
	SE1->(DbSkip())
	
EndDo


//
// Le o SD1 para determinar as devolu‡”es
//

dbSelectArea("SD1")
dbSetOrder(3)
If dbSeek(xFilial("SD1")+Dtos(dDataMovto))
	While SD1->(!Eof( )) .and. D1_FILIAL == xFilial() .and. Dtos(dDataMovto) == Dtos(SD1->D1_EMISSAO)
		nDevolucao:=0
		If 	Subst(SD1->D1_NUMCQ,1,3) == cCaixa
			If cPaisLoc # "BRA"
				If Alltrim(cAgCx) # "."
					dbSkip()
					Loop
				Endif
			Endif
			
			If 	SD1->D1_TIPO == "D" .And. SD1->D1_ORIGLAN == "LO"  //.and.  !Empty(SD1->D1_NFORI)
				nDevolucao:=((SD1->D1_TOTAL + SD1->D1_VALIPI) - SD1->D1_VALDESC)
				If cPaisLoc <> "BRA"
					if lConverte
						nDevolucao := xMoeda(nDevolucao , cMoeda  , 1 , dDataBase , 2)
					Endif
				Endif
				
				
				aCaixa[P_DEVOLUCAO]     += nDevolucao
				
				
				IF ALLTRIM(SD1->D1_TIPO_NF) = "T"
					
					// Toda Troca gera um lancamento de credito devido nao haver saidas de caixa.
					// logo o saldo do caixa deve ser o mesmo ou ter seu saldo aumentado.
					aCaixa[P_VEND_CREDITO]  += nDevolucao
					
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
						dbSeek(xFilial("SF2")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA)
						
						// Verifica se a Forma de Pagto e CONTA CORRENTE.
						dbSelectArea("SE4")
						dbSeek(xFilial("SE4")+SF2->F2_COND)
						
						If SE4->E4_CORRENT == "S"
	 				  	  	aCaixa[P_VEND_CREDITO]  += nDevolucao 							
	 					Endif
				  	Endif
				
			Endif
		Endif
		DbSelectArea("SD1")
		dbSkip()
	EndDo
EndIf


Return aCaixa

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³Microsiga           º Data ³  31/01/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Lj030Refresh                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ030Refresh(oDlg,cCaixa,cNomeCxa,nTroco,nTotCredito,nTotDebito,nSaldFinal,oMovVen,oMovSan,aCaixa)

aCaixa := MovimCaixa(cCaixa)

oTroco:Refresh() 
dbSelectArea("SA6")
dbSetOrder(1)
dbSeek(xFilial("SA6")+cCaixa,.t.)
cNomeCxa := Left(SA6->A6_NOME,30)		// Nome do Caixa

Lj030Dados(aCaixa,;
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³Microsiga           º Data ³  31/01/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ AjustRight                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustRIGHT(nValor)

Local cReturn  := Transform(nValor,"@E 999,999,999.99")
//Local nTamanho := GETTextWidth(0,"999.999.999,99")

//While GETTextWidth(0,cReturn) < nTamanho
//	cReturn:= " "+cReturn
//EndDo

Return cReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³Microsiga           º Data ³  31/01/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Lj030Dados                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
************** Fun‡„o que alimenta totalizadores por referˆncia e
*					vetores de Dados aDadosVen e aDadosSan a partir de
*					aCaixa recebido como parƒmetro.

Static Function Lj030Dados(aCaixa,nTroco,nTotCredito,nTotDebito,nSaldFinal)

aDadosSan := {} ; aDadosVen := {}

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

nSaldFinal := nTotCredito - nTotDebito

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KxVERAB   ºAutor  ³Kelly Christine     º Data ³  05/02/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o Lancamento Corrente possui algum Abatimento. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KxVerAb(cParam1, cParam2, cParam3, cParam4)

Local	cPrefixo	:=	cParam1
Local cNum		:=	cParam2
Local	cParcela	:=	cParam3
Local	nTotAbat	:=	0

// Guarda Alias em Uso
Local	cArea		:=	Alias()
Local	nIndex	:=	IndexOrd()
Local	nRecno	:=	Recno()

cMoeda	   	:=	val(cParam4)


dbSelectArea("SE1")
dbSetOrder(1)
dbSeek(xFilial("SE1")+cPrefixo+cNum+cParcela)

While	!Eof() 	.and. xFilial("SE1") == SE1->E1_FILIAL .and.	;
	cPrefixo ==	SE1->E1_PREFIXO 	.and.	;
	cNum		==	SE1->E1_NUM			.and.	;
	cParcela	==	SE1->E1_PARCELA
	
	If	alltrim(SE1->E1_TIPO)	$	"AB-"	.and.		SE1->E1_MOEDA == cParam4		//	Abatimento
		nTotAbat	:=	nTotAbat	+	SE1->E1_VALOR
	Endif
	
	dbSkip()
End

// Restaura Alias em Uso
dbSelectArea(cArea)
dbSetOrder(nIndex)
dbGoTo(nRecno)

Return(nTotAbat)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³          ºAutor  ³Microsiga           º Data ³  31/01/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Lj030RefrChi                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ030RefrChi(oDlg,cCaixa,cNomeCxa,nTroco,nTotCredito,nTotDebito,nSaldFinal,oMovVen,oMovSan,aCaixa,cAgCx)

Local nI     := 0

For nI:= 1 to MoedFin()
	If Alltrim(GetMv("MV_SIMB"+Str(nI,1))) == Alltrim(cAgCx)
		//cMoeda := StrZero(nI,2)
		cMoeda := nI
	EndIf
Next nI

If Alltrim(cAgCx) == "."
	//cMoeda := "01"
	cMoeda := 1
EndIf

aCaixa := MovimCaixa(cCaixa)

dbSelectArea("SA6")
dbSetOrder(1)
dbSeek(xFilial("SA6")+cCaixa+cAgCx,.t.)
cNomeCxa := Left(SA6->A6_NOME,30)		// Nome do Caixa

Lj030Dados(aCaixa,;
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³KMexResCj ³ Autor ³ Fabio Fongaro         ³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do fechamento de caixa para KRMS Mexico          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ KMexResCj(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGALOJA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³           ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION KMexResCj(lEnd,WnRel,cString,aCaixa)
	    LOCAL aMexPgCC      := {}
	    LOCAL aVendas       := {}
	    LOCAL nTotPgCC      := 0
	    LOCAL nTotVenda     := 0 
	    LOCAL nVendaLiq     := 0
	    LOCAL nTotIngressos := 0 
	    LOCAL nSaldInicial  := 0
	    LOCAL nVuelto       := 0
        LOCAL nAux          := 0

       // levanta os pagamentos de conta corrente
       KMEXPagos(dDataMovto,SA6->A6_COD,@aMexPgCC)
       FOR nAux := 1 TO LEN(aMexPgCC)
           nTotPgCC += aMexPgCC[nAux,2]
       NEXT nAux                 

       // Informa as vendas por forma de pagamento, descontando os pagamentos de conta corrente
       AADD(aVendas,{"$"  ,aCaixa[P_VEND_DINHEIRO]  -KMexBusca(aMexPgCC,"$")})
       AADD(aVendas,{"CH" ,aCaixa[P_VEND_CHEQUE]    -KMexBusca(aMexPgCC,"CH")})
       AADD(aVendas,{"CC" ,aCaixa[P_VEND_CARTAO]    -KMexBusca(aMexPgCC,"CC")})
       AADD(aVendas,{"CD" ,aCaixa[P_VEND_DEBAUTO]   -KMexBusca(aMexPgCC,"CD")})
       AADD(aVendas,{"CO" ,aCaixa[P_VEND_CONVENIO]  -KMexBusca(aMexPgCC,"CO")})
       AADD(aVendas,{"VA" ,aCaixa[P_VEND_VALE]      -KMexBusca(aMexPgCC,"VA")})
       AADD(aVendas,{"FI" ,aCaixa[P_VEND_FINANCIADO]-KMexBusca(aMexPgCC,"FI")})
       AADD(aVendas,{"C/C",aCaixa[P_VEND_OUTROS]})
       AADD(aVendas,{"NCC",KMexVNcc(dDataMovto,SA6->A6_COD)})
       
       // levanta as vendas totais do dia
       FOR nAux := 1 TO LEN(aVendas)
           nTotVenda += aVendas[nAux,2]
       NEXT nAux
       
       // Informa as outras variavies de totais
       nVuelto     := aCaixa[P_PAGAMENTOS]
       nVendaLiq   := nTotVenda - aCaixa[P_DEVOLUCAO] - nVuelto
       nTotIgresso := nTotVenda + nTotPgCC + nTroco
       
       // Impressao do Fim de Caixa
       @ 01,00 Psay " --------------------------------------------------------------------- "
       @ 02,00 Psay STR0026  // | Empresa :
       @ 02,12 Psay SM0->M0_NOMECOM
       @ 02,70 Psay "|"
       @ 03,00 Psay "|---------------------------------------------------------------------|"
       @ 04,00 Psay STR0027  // |                         FECHAMENTO DO CAIXA                         |
       @ 05,00 Psay "|---------------------------------------------------------------------|"
       @ 06,00 Psay STR0028  // | Codigo :
       @ 06,11 Psay SA6->A6_COD+"/"+SA6->A6_AGENCIA+"-"+SA6->A6_NOME
       @ 06,70 Psay "|"
       @ 07,00 Psay "|"
       @ 07,02 PSay STR0049 // Valores em... (nome da moeda)
       @ 07,16 PSay IIF(lConverte,Alltrim(GetMV("MV_MOEDA1")),Alltrim(GetMV("MV_MOEDA"+Alltrim(Str(cMoeda)))))
       @ 07,70 PSay "|"
       //@ 08,00 Psay STR0029  // | Data do Movimento :
       //@ 08,25 Psay dDataMovto
       @ 08,00 Psay Alltrim(STR0029)+" "+DTOC(dDataMovto)  // | Data do Movimento :
       @ 08,70 Psay "|"
       @ 09,00 Psay "|---------------------------------------------------------------------|"
       @ 10,00 Psay "|                                                                     |"
       @ 11,00 Psay STR0050 // "| Saldo Inicial .................................."
       @ 11,51 Psay nSaldInicial picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 11,70 Psay "|"
       @ 12,00 Psay "|                                                                     |"
       @ 13,00 Psay "|---------------------------------------------------------------------|"
       @ 14,00 Psay "|                                                                     |"
       @ 15,00 Psay STR0051  // "| FONDO DE CAJA .................................."
       @ 15,51 Psay nTroco picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 15,70 Psay "|"
       @ 16,00 Psay STR0052 // "| PAGOS CUENTA CORRIENTE.........................."
       @ 16,51 Psay nTotPgCC picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 16,70 Psay "|"
       @ 17,00 Psay "|---------------------------------------------------------------------|"
       @ 18,00 Psay "|                                                                     |"
       @ 19,00 Psay STR0053 // "| V E N T A S   .................................."
       @ 19,51 Psay nTotVenda picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 19,70 Psay "|"
       @ 20,00 Psay "|                                                                     |"
       @ 21,00 Psay STR0054 // "| EFECTIVO      .................................."
       @ 21,51 Psay KMexBusca(aVendas,"$") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 21,70 Psay "|"
       @ 22,00 Psay STR0055 // "| Cheques       .................................."
       @ 22,51 Psay KMexBusca(aVendas,"CH") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 22,70 Psay "|"
       @ 23,00 Psay STR0056 // "| Tarjetas de Credito ............................"
       @ 23,51 Psay KMexBusca(aVendas,"CC") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 23,70 Psay "|"
       @ 24,00 Psay STR0057 // "| Tarjetas de Debito .... ........................"
       @ 24,51 Psay KMexBusca(aVendas,"CD") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 24,70 Psay "|"
       @ 25,00 Psay STR0058 // "| Vales .........................................."
       @ 25,51 Psay KMexBusca(aVendas,"VA") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 25,70 Psay "|"
       @ 26,00 Psay STR0059 // "| Financiado......................................"
       @ 26,51 Psay KMexBusca(aVendas,"FI") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 26,70 Psay "|"
       @ 27,00 Psay STR0060 // "| Convenios ......................................"
       @ 27,51 Psay KMexBusca(aVendas,"CO") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 27,70 Psay "|"
       @ 28,00 Psay STR0061 // "| NCC (Credito del Cliente)......................."
       @ 28,51 Psay KMexBusca(aVendas,"NCC") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 28,70 Psay "|"
       @ 29,00 Psay STR0062 // "| CUENTA CORRIENTE ..............................."
       @ 29,51 Psay KMexBusca(aVendas,"C/C") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 29,70 Psay "|"
       @ 30,00 Psay "|---------------------------------------------------------------------|"
       @ 31,00 Psay "|                                                                     |"
       @ 32,00 Psay STR0063 // "| D E V O L U C I O N E S ........................"
       @ 32,51 Psay aCaixa[P_DEVOLUCAO] picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 32,70 Psay "|"
       @ 33,00 Psay "|                                                                     |"
       @ 34,00 Psay STR0064 // "| Devoluciones ..................................."
       @ 34,51 Psay aCaixa[P_DEVOLUCAO] picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 34,70 Psay "|"
       @ 35,00 Psay "|---------------------------------------------------------------------|"
       @ 36,00 Psay "|                                                                     |"
       @ 37,00 Psay STR0067 // "| V U E L T O S .................................."
       @ 37,51 Psay nVuelto             picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 37,70 Psay "|"
       @ 38,00 Psay "|                                                                     |"
       @ 39,00 Psay STR0068 // "| Vueltos ........................................"
       @ 39,51 Psay nVuelto             picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 39,70 Psay "|"
       @ 40,00 Psay "|---------------------------------------------------------------------|"
       @ 41,00 Psay "|                                                                     |"
       @ 42,00 Psay STR0065 // "| VENTA TOTAL ...................................."
       @ 42,51 Psay nVendaLiq picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 42,70 Psay "|"
       @ 43,00 Psay "|                                                                     |"
       @ 44,00 Psay "|---------------------------------------------------------------------|"
       @ 45,00 Psay "|                                                                     |"
       @ 46,00 Psay STR0066 // "| TOTAL DE INGRESOS .............................."
       @ 46,51 Psay nTotIgresso picture PesqPict("SL1","L1_VLRTOT",_PICTURE,CMOEDA) //'@E 999,999,999,999.99'
       @ 46,70 Psay "|"
       @ 47,00 Psay "|                                                                     |"
       @ 48,00 Psay " --------------------------------------------------------------------- "

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Se em disco, desvia para Spool                               ³ 
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       IF aReturn[5] = 1
       	 SET PRINTER TO
       	 dbCommitAll()
       	 ourspool(wnrel)
       ENDIF

       Ms_Flush()
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³KMexPagos ³ Autor ³ Fabio Fongaro         ³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Levanta os pagamentos de conta corrente feitos no dia      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ KMEXPagos(dMexData,cMexBco,aMexPagos)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGALOJA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ dMexData  - Data do Resumo de Caixa                        ³±±
±±³           ³ cMexBco   - Codigo do Caixa                                ³±±
±±³           ³ aMexPagos - Matriz que armazenara pagos por forma de pagto ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

STATIC FUNCTION KMEXPagos(dMexData,cMexBco,aMexPagos)       
       LOCAL cDocPag := ""
       LOCAL cOldDoc := "XXXXXX"
       LOCAL nAux    := 0          
       LOCAL nPos    := 0
       LOCAL aPgtos  := {}
 
       aMexPagos := {}

       // procura todos os registros do dia, que foram gerados pela rotina de pagamentos de conta corrente.
       SE5->(DBSETORDER(1))
       IF SE5->(DbSeek(xFilial("SE5")+DTOS(dMexData)))
	       WHILE !SE5->(EOF()) .And. xFilial("SE5") == SE5->E5_FILIAL .And. SE5->E5_DATA == dMexData

                // se foi gerado pela rotina de conta corrente
	             IF SE5->(SUBS(E5_DOCUMEN,12,4)) == "CORR"
	                cDocPag := SE5->(SUBS(E5_DOCUMEN,1,6)) 
	                
	                // evitar levantar as mesmas informacoes para o mesmo pagamento de conta corrente
	                // porque podem existir <n> titulos pagos em um unico pagto de conta corrente.
	                IF cOldDoc <> cDocPag
	                   cOldDoc := cDocPag
	             
 	                   // procura o documento gerado no SE1 que indica o total do pagamento de conta corrente
	                   SE1->(DBSETORDER(1))
	                   IF SE1->(DBSEEK(xFilial("SE1")+SPACE(3)+cDocPag)) 
	                      WHILE !SE1->(EOF())                      .AND.;
	                             xFilial("SE1") == SE1->E1_FILIAL  .AND.;
	                             SE1->E1_PREFIXO == SPACE(03)      .AND.;
	                             SE1->E1_NUM == cDocPag
	                          
	                             IF SE1->E1_TIPO == "NCC" // Ignora o registro da NCC gerada
	                                SE1->(DBSKIP())
	                                LOOP
	                             ENDIF                                
	                             
	                             IF SE1->E1_PORTADO <> cMexBco // Ignora se nao foi pago no caixa correto
	                                SE1->(DBSKIP())
	                                LOOP
	                             ENDIF                                
	                           
	                             // Ignorar se cliente do titulo no SE1 for diferente do titulo encontrado no SE5
	                             IF SE1->(E1_CLIENTE+E1_LOJA) <> SE5->(E5_CLIFOR+E5_LOJA) 
	                                SE1->(DBSKIP())
	                                LOOP
	                             ENDIF               
	                             
	                             // adiciona o pagamento na matriz
	                             AADD(aPgtos,{SE1->E1_TIPO , xMoeda(SE1->E1_VALOR,cMoeda,1,dDataBase,2) })
	                             SE1->(DBSKIP())
	                      ENDDO
	                   ENDIF
	                ENDIF
	             ENDIF
	             
	             SE5->(DBSKIP())
          ENDDO
       ENDIF
       
       // Individualiza por forma de pagamento, os pagtos de conta corrente
       FOR nAux := 1 TO LEN(aPgtos)
           nPos := ASCAN(aMexPagos, { |aVal| aVal[1] == aPgtos[nAux,1]}) 
           IF nPos <> 0
              aMexPagos[nPos,2] += aPgtos[nAux,2]
           ELSE
              AADD(aMexPagos,aPgtos[nAux])
           ENDIF
       NEXT nAux
RETURN	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³KMexBusca ³ Autor ³ Fabio Fongaro         ³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Busca o valor na matriz segundo condicao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ KMEXBusca(aMatriz,cCondicao)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGALOJA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ aMatriz   - Matriz que contem os valores                   ³±±
±±³           ³ cCondicao - Expressao de Condicao para Buscar              ³±±
±±³           ³ lPertence - Faz a busca por pertencer                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

STATIC FUNCTION KMexBusca(aMatriz,cCondicao)
       LOCAL nValor := 0
       
       nValor    := ASCAN(aMatriz,{|aVal| aVal[1] = cCondicao})   
       nValor    := IIF( nValor <> 0 , aMatriz[nValor,2] , nValor )
RETURN nValor       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ KMexVNcc ³ Autor ³ Fabio Fongaro         ³ Data ³ 19/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Levanta as Vendas pagas com NCC                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ KMEXVNcc(dMexData,cMexBco)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGALOJA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ dMexData  - Data do Resumo de Caixa                        ³±±
±±³           ³ cMexBco   - Codigo do Caixa                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION KMexVNcc(dMexData,cMexBco)
       LOCAL nResp      := 0
       LOCAL cDocumento := ""
       
       SE1->(DBSETORDER(11)) // Ordem "B" - FILIAL + EMISSAO + NATUREZA
       IF SE1->(DBSEEK(xFilial("SE1")+DTOS(dMexData)))
          WHILE !SE1->(EOF())                      .AND.;
                 SE1->E1_FILIAL  == xFilial("SE1") .AND.;
                 SE1->E1_EMISSAO == dMexData
                 
                 // procura as NCCs usadas para pagamentos de vendas no dia
                 IF SE1->E1_PREFIXO <> GETMV("MV_LOJANF") .OR.;
                    SE1->E1_TIPO    <> "NCC"               .OR.;
                    SE1->E1_PORTADO <> cMexBco            
                    
                    SE1->(DBSKIP())
                    LOOP
                 ENDIF  
                 
                 // procura a NF que utilizou a NCC para saber o valor da venda
                 cDocumento := SE1->(E1_NUM+E1_PREFIXO+E1_CLIENTE+E1_LOJA)
                 SF2->(DBSETORDER(1)) // FILIAL + DOC + SERIE + CLIENTE + LOJA
                 IF SF2->(DBSEEK(xFilial("SF2") + cDocumento))
                    nResp += xMoeda(SF2->F2_VALBRUT,cMoeda,1,dDataBase,2) 
                 ENDIF

                 SE1->(DBSKIP())
          ENDDO
       ENDIF
RETURN nResp
