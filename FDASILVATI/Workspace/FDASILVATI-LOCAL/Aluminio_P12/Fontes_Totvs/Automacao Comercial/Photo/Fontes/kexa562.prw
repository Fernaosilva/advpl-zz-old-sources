#INCLUDE "KEXA562.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE _PICTURE	19
#DEFINE P_TROCOENT         1
#DEFINE P_TROCOSAI         2
#DEFINE P_PAGAMENTOS       3
#DEFINE P_RECEBIMENTOS     4
#DEFINE P_SANG_DINHEIRO    5
#DEFINE P_SANG_CHEQUE      6
#DEFINE P_SANG_CARTAO      7
#DEFINE P_SANG_VALE        8
#DEFINE P_SANG_CONVENIO    9
#DEFINE P_SANG_FINANCIADO 10 
#DEFINE P_SANG_DEBAUTO    11
#DEFINE P_SANG_OUTROS     12
#DEFINE P_TRANSF_ORIGEM   13
#DEFINE P_TRANSF_DESTINO  14 
#DEFINE P_VEND_DINHEIRO   15
#DEFINE P_VEND_CHEQUE     16
#DEFINE P_VEND_CARTAO     17
#DEFINE P_VEND_VALE       18
#DEFINE P_VEND_CONVENIO   19
#DEFINE P_VEND_FINANCIADO 20
#DEFINE P_VEND_DEBAUTO    21
#DEFINE P_VEND_CREDITO    22
#DEFINE P_VEND_OUTROS     23
#DEFINE P_DEVOLUCAO       24
#DEFINE P_MAXDEFINE       24

Static nMoedaCorAnt, aDadosVenOri, aDadosSanOri

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	   ³ KEXA562	³ Autor ³ Fernando Machima      ³ Data ³ 27/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Resumo do Caixa - Localizado           					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KEXA562()									                                ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Alterado ³Priscila Prado   - 19/11/04                                 ³±±
±±³          ³Alteracao para o brinde não influenciar no valor da venda   ³±±
±±³          ³Contempla Nicaragua.                                        ³±±
±±³          ³                                                            ³±±
±±³ Alterado ³Priscila Prado   - 30/11/04                                 ³±±
±±³          ³Ajustes para recebimento em outras moedas.                  ³±±
±±³          ³Contempla Nicaragua.                                        ³±±
±±³ Alterado ³Priscila Prado   - 02/12/04                                 ³±±
±±³          ³Ajustes para recebimento de sinal para NCC (MV_IMFISC = "C")³±±
±±³          ³Contempla Nicaragua.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		   ³ KRMS     												                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA562()

Local oDlg      , oFnt   , oFnt2  , oFnt3   , oGroup , oTrocoEnt, oTrocoSai
Local oSaldFinal, oTotCre, oTotDeb, oNomeCxa, oFiltra, oFolder
Local nTrocoEnt  := 0
Local nTrocoSai  := 0
Local nTotDeb    := 0
Local nTotCre    := 0 
Local nSaldFinal := 0
Local nMoedaCor  := 1
Local nDecs      := MsDecimais(1)
Local nI         := 0
Local aCaixa     := {} 
Local aCaixaStr  := {}
Local aMoeda     := {}
Local cMoeda     := Space(10)
Local cNomeCxa   := Space(30)
Local cPicture   := PesqPict("SL1","L1_VLRTOT",16,nMoedaCor)
Local cPerg      := "KEX561"
Local aFields    := {}
Local aTitles	 := {	OemToAnsi(STR0041),; //"Total Geral na Moeda Corrente"
                      	OemToAnsi(STR0042)} //"Totais por Moeda"
                      	
//Armazena a posicao de todas as areas utilizadas...
Local aAreaAtu   := GetArea()
Local aAreaSA6   := SA6->(GetArea())
Local aAreaSD1   := SD1->(GetArea())
Local aAreaSE5   := SE5->(GetArea())
Local aAreaSE1   := SE1->(GetArea())
Local aAreaSL1   := SL1->(GetArea())
Local aAreaSL4   := SL4->(GetArea())

// Protege rotina para que seja usada apenas no SIGALOJA / Front Loja / SIGAPHOTO
If !AmIIn(12,23,72)
	Return(.F.)
EndIf                     	
                      	
Private oMovVen, oMovSan, oMovGer, oCbx
Private aDadosVen := {{"",0}}
Private aDadosSan := {{"",0}}              
Private aDadosGer := {}
Private aDDownE   := Array(11)	//Contem o 2o. nivel das opcoes 
Private aDDownS   := Array(11)	//Contem o 2o. nivel das opcoes
Private aFormaEnt := {} 
Private aFormaSai := {}
Private cCaixa    := "   "
Private dDataMovto:= dDataBase
Private lQuery    := .F.

#IFDEF TOP
	If TCSrvType() != "AS/400"
		lQuery := .T.
	EndIf
#ENDIF	

AjustaSX1()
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

//Valoriza o Array aFields...
AAdd(aFields,STR0037) //"Moneda"
AAdd(aFields,STR0005) //"Saldo Inicial"
AAdd(aFields,STR0038) //"Ingresos"
AAdd(aFields,STR0039) //"Egresos"
If SuperGetMV("MV_LJTRLOC",,.F.)
	AAdd(aFields,STR0040) //"Sal. de Vuelto"
EndIf
AAdd(aFields,STR0018) // "Saldo Final"


For nI := 1	To MoedFin()
	If(!(Empty(&("MV_MOEDA"+Str(nI,1)))))
		AAdd(aMoeda,&("MV_MOEDA"+Str(nI,1))) 
		AAdd(aDadosGer,{nI,&("MV_MOEDA"+Str(nI,1))+"("+&("MV_SIMB"+Str(nI,1))+")",;
		                0,0,0,0,0,PesqPict("SL1","L1_VLRTOT",16,nI)})
	Else
		Exit
	EndIf
Next nI

// Resumo de Caixa
DEFINE MSDIALOG oDlg FROM 0.1,0.1 TO 482,610 TITLE STR0001 PIXEL OF oMainWnd  

//Largura x Altura
DEFINE FONT oFnt	NAME "Times New Roman" SIZE 9,13 BOLD  
DEFINE FONT oFnt2	NAME "Arial"                     BOLD
DEFINE FONT oFnt3	NAME "Courier New"     
	
@ 001 ,004 TO 037 ,250 LABEL "" OF oDlg  PIXEL

@ 005, 007 SAY STR0048  SIZE 60,10 OF oDlg PIXEL Font oFnt3		// "De Data   :"
@ 005, 070 SAY MV_PAR01 SIZE 42,10 OF oDlg PIXEL RIGHT Font oFnt3
@ 015, 007 SAY STR0049  SIZE 60,10 OF oDlg PIXEL Font oFnt3 	// "De Caixa  :"
@ 015, 070 SAY MV_PAR03 SIZE 42,10 OF oDlg PIXEL RIGHT Font oFnt3
@ 025, 007 SAY STR0050  SIZE 60,10 OF oDlg PIXEL Font oFnt3		// "De Filial :"
@ 025, 070 SAY MV_PAR05 SIZE 42,10 OF oDlg PIXEL RIGHT Font oFnt3
@ 005, 130 SAY STR0051  SIZE 60,10 OF oDlg PIXEL Font oFnt3		// "Ate Data   :"
@ 005, 200 SAY MV_PAR02 SIZE 42,10 OF oDlg PIXEL RIGHT Font oFnt3
@ 015, 130 SAY STR0052  SIZE 60,10 OF oDlg PIXEL Font oFnt3    // "Ate Caixa  :"
@ 015, 200 SAY MV_PAR04 SIZE 42,10 OF oDlg PIXEL RIGHT Font oFnt3
@ 025, 130 SAY STR0053  SIZE 60,10 OF oDlg PIXEL Font oFnt3		// "Ate Filial :"
@ 025, 200 SAY MV_PAR06 SIZE 42,10 OF oDlg PIXEL RIGHT Font oFnt3

// Creditos (Vendas)
@ 040, 004 GROUP oGroup TO 158, 152 LABEL OemToAnsi( STR0002 ) OF oDlg PIXEL 
oGroup:SetFont(oFnt2)

@ 046, 009 LISTBOX oMovVen FIELDS HEADER "" SIZE 137, 108 ;
    ON DBLCLICK	Kx562Refresh(oDlg,cCaixa,@cNomeCxa,@nTrocoEnt,@nTrocoSai,@nTotCre,;
    @nTotDeb,@nSaldFinal,oMovVen,oMovSan,@aCaixa,@aCaixaStr,dDataMovto,oMovVen:nAt,;
    nMoedaCor,nDecs,oTotCre,oTotDeb,oSaldFinal,oTrocoEnt,oTrocoSai,"aDadosVen");
    OF oDlg PIXEL FONT oFnt3

// D‚bitos (Sangrias)
@ 040, 156 GROUP oGroup TO 158, 303 LABEL OemToAnsi( STR0003 ) OF oDlg PIXEL 
oGroup:SetFont(oFnt2)

@ 046, 161 LISTBOX oMovSan FIELDS HEADER "" SIZE 137, 108 ;
    ON DBLCLICK	Kx562Refresh(oDlg,cCaixa,@cNomeCxa,@nTrocoEnt,@nTrocoSai,@nTotCre,;
    @nTotDeb,@nSaldFinal,oMovVen,oMovSan,@aCaixa,@aCaixaStr,dDataMovto,oMovSan:nAt,;
    nMoedaCor,nDecs,oTotCre,oTotDeb,oSaldFinal,oTrocoEnt,oTrocoSai,"aDadosSan");
    OF oDlg PIXEL FONT oFnt3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen)
oMovVen:bLine := {|| {	OemToAnsi(aDadosVen[oMovVen:nAt][1]) } }
oMovSan:SetArray(aDadosSan)
oMovSan:bLine := {|| {	OemToAnsi(aDadosSan[oMovSan:nAt][1]) } }

//                        LI  CI                                 QC  QL
oFolder := TFolder():New(162,004,aTitles,{},oDlg,,,, .T., .F.,299,076,)

//////////////////////
//Dados do Folder 1 //
//////////////////////
// Total de Cr‚ditos
@ 006, 004 GROUP oGroup TO 022, 147  LABEL OemToAnsi(STR0014) OF oFolder:aDialogs[1] PIXEL  
oGroup:SetFont(oFnt2)

@ 012, 078 SAY oTotCre PROMPT nTotCre SIZE 64, 10 OF oFolder:aDialogs[1];
PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE cPicture

// Total de D‚bitos
@ 006, 151 GROUP oGroup TO 022,296  LABEL OemToAnsi(STR0017) OF oFolder:aDialogs[1] PIXEL
oGroup:SetFont(oFnt2)

@ 012, 225 SAY oTotDeb PROMPT nTotDeb SIZE 64, 10 OF oFolder:aDialogs[1];
PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE cPicture

// Saldo Inicial
@ 024, 004 GROUP oGroup TO 040, 147 LABEL OemToAnsi(STR0005) OF oFolder:aDialogs[1] PIXEL  
oGroup:SetFont(oFnt2)

@ 030, 078 SAY oTrocoEnt VAR nTrocoEnt SIZE 64, 10 OF oFolder:aDialogs[1];
PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE cPicture

If !(SuperGetMV("MV_LJTRLOC",,.F.))
	// Saldo Final
	@ 024, 151 GROUP oGroup TO 040, 296 LABEL OemToAnsi(STR0018) OF oFolder:aDialogs[1] PIXEL
	oGroup:SetFont(oFnt2)

	@ 030, 225 SAY oSaldFinal PROMPT nSaldFinal SIZE 64, 12 OF oFolder:aDialogs[1];
	PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE cPicture
Else
	//Saida de Troco
	@ 024, 151 GROUP oGroup TO 040, 296 LABEL OemToAnsi(STR0035) OF oFolder:aDialogs[1] PIXEL
	oGroup:SetFont(oFnt2)
	
	@ 030, 225 SAY oTrocoSai PROMPT nTrocoSai SIZE 64, 12 OF oFolder:aDialogs[1];
	PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE cPicture
                                                                    
	// Saldo Final
	@ 042, 151 GROUP oGroup TO 058, 296 LABEL OemToAnsi(STR0018) OF oFolder:aDialogs[1] PIXEL
	oGroup:SetFont(oFnt2)

	@ 048, 225 SAY oSaldFinal PROMPT nSaldFinal SIZE 64, 12 OF oFolder:aDialogs[1];
	PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE cPicture
EndIf

// Moeda:
@ 48 ,004 SAY OemToAnsi(STR0034)   SIZE 49, 10 OF oFolder:aDialogs[1] PIXEL   
@ 48, 025 COMBOBOX oCBX VAR cMoeda ITEMS aMoeda ON CHANGE (nMoedaCor:=oCBX:nAt,nDecs := MsDecimais(nMoedaCor),;
												cPicture := PesqPict("SL1","L1_VLRTOT",16,nMoedaCor),;
												Kx562Refresh(oDlg,cCaixa,@cNomeCxa,@nTrocoEnt,@nTrocoSai,@nTotCre,;
												@nTotDeb,@nSaldFinal,oMovVen,oMovSan,@aCaixa,@aCaixaStr,dDataMovto,,;
												nMoedaCor,nDecs,oTotCre,oTotDeb,oSaldFinal,oTrocoEnt,oTrocoSai));
												SIZE 50,50 OF oFolder:aDialogs[1] PIXEL

//////////////////////
//Dados do Folder 2 //
//////////////////////         
//                        LI  CI  QC  QL
oMovGer := TWBrowse():New(006,004,290,055,,aFields,,oFolder:aDialogs[2],,,,,,,,,,,,.F.,,.T.,,.F.,,,)

oMovGer:SetArray(aDadosGer)                
//Configura os dados contidos no Array aDadosGer para que os mesmos possam
//ser exibidos no objeto oMovGer...
Kx562BLine(@oMovGer,aDadosGer) 

@ 0.0, 63 BUTTON STR0019 SIZE 50,11 FONT oDlg:oFont ACTION Kx562Exc(aCaixa,aCaixaStr,nMoedaCor,aFields)  OF oDlg	// Imprimir
@ 1.2, 63 BUTTON STR0033 SIZE 50,11 FONT oDlg:oFont ACTION ExecBlock('Lj030ECF') WHEN (!Empty(aCaixa).And.lFiscal.And.ExistBlock('Lj030ECF')) OF oDlg 	// Imprimir ECF
@ 2.5, 63 BUTTON STR0020 SIZE 50,11 FONT oDlg:oFont ACTION Kx562Sair(oDlg) OF oDlg CANCEL	// Sair

ACTIVATE MSDIALOG oDlg ON INIT Kx562Refresh(oDlg,cCaixa,@cNomeCxa,@nTrocoEnt,@nTrocoSai,@nTotCre,;
                                            @nTotDeb,@nSaldFinal,oMovVen,oMovSan,@aCaixa,@aCaixaStr,dDataMovto,,;
							 	            nMoedaCor,nDecs,oTotCre,oTotDeb,oSaldFinal,oTrocoEnt,oTrocoSai) Valid Kx562Sair(oDlg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaSA6)
RestArea(aAreaSD1)
RestArea(aAreaSE5)
RestArea(aAreaSE1)
RestArea(aAreaSL1)
RestArea(aAreaSL4)
RestArea(aAreaAtu) 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kx562Exc ³ Autor ³ Julio Cesar           ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do Fechamento do Caixa        					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³Kx562Exc(ExpA1,ExpA2,ExpN1,ExpA3)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com os totais por tipo de entrada/saida      ³±±
±±³          ³ ExpA2 = Descricao da posicao do array aCaixa               ³±±
±±³          ³ ExpN1 = Moeda corrente do relatorio         			      ³±± 
±±³          ³ ExpA3 = Cabecalho do total geral por moedas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ LOJC031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Kx562Exc(aCaixa,aCaixaStr,nMoedaCor,aFields)

Local lPrinter := .F.
Private oPrint, oFont, oFont1

If cPaisLoc == "MEX"

	Private nMoeda := nMoedaCor
	
	If Empty(aCaixa)
		Return
	EndIf
	Lj030Imp(aCaixa,nMoedaCor)
	
Else	

	//Caso o array aCaixa esteja vazio a rotina eh abortada...
	If Empty(aCaixa)
		Return
	EndIf
	oFont  := TFont():New("Courier New",,14,,.T.,,,,.T.,)
	oFont1 := TFont():New("Courier New",,10,,,,,,,)
	
	oPrint := TMSPrinter():New( STR0021 )
	// RETIRADO PORQUE EM ALGUMAS MAQUINAS COM WINDOWS 2000 OU XP NAO ENCONTRAVA A IMPRESSORA, APESAR
	// DE A MESMA ESTAR CAPTURADA NO LPT1
	/*
	lPrinter:= oPrint:IsPrinterActive()
	If !lPrinter
	MsgInfo(STR0047) //"No existe ninguna impresora conectada en la computadora, por eso no es posible realizar la impresion del informe"
	Return
	EndIf
	*/                   
	
	If !oPrint:Setup() .or. !oPrint:IsPrinterActive() 
	   MsgInfo(STR0047) //"No existe ninguna impresora conectada en la computadora, por eso no es posible realizar la impresion del informe"
	   Return 
	Endif 	
	
	oPrint:SetPortrait()
	
	LJMsgRun(STR0043,,{|| Kx562ImpTe(aCaixa,aCaixaStr,nMoedaCor,aFields)}) //"Preparando los datos para impresion ..."
	
EndIf

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o	  ³Kx562ImpTe³ Autor ³ Julio Cesar   	       ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do fechamento do caixa		                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³Kx562ImpTe(ExpA1,ExpA2,ExpN1,ExpA3)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpA1 = Array com os totais por tipo de entrada/saida      ³±±
±±³           ³ ExpA2 = Descricao da posicao do array aCaixa               ³±±
±±³           ³ ExpN1 = Moeda corrente do relatorio               			   ³±± 
±±³           ³ ExpA3 = Cabecalho do total geral por moedas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³ LOJC031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Kx562ImpTe(aCaixa,aCaixaStr,nMoedaCor,aFields)

Local nCol, nColFim, nColIni, nLin, nI, nA, nJ, nLinBox, nLinIni
Local nTrocoEnt   := 0
Local nTrocoSai   := 0
Local nTotCredito := 0 
Local nTotDebito  := 0
Local nSaldFinal  := 0
Local nTam        := 0
Local cPicture    := PesqPict("SL1","L1_VLRTOT",14,nMoedaCor)
Local cMoedaCor   := SuperGetMV("MV_MOEDA"+Str(nMoedaCor,1))+" ("+SuperGetMV("MV_SIMB"+Str(nMoedaCor,1))+")"
Local cSinal
Local lAberto    
Local aDadosSBkp := aClone(aDadosSan)
Local aDadosVBkp := aClone(aDadosVen)    
Local cDados     := ""
Local cCxOrig    := "" 
Local cCxDest    := "" 

nColIni  := 50		// Coluna inicial                      
nColFim  := 2000	// Coluna final
nSalto   := 40		// Salto de uma linha a outra

// Alimenta Totalizadores / Array aDadosVen / Array aDadosSan...
aDadosVen := aClone(aDadosVenOri)
aDadosSan := aClone(aDadosSanOri)
For nA := 1 To 2
	cDados := If(nA==1,"aDadosVen","aDadosSan")  
	cDDown := If(nA==1,"aDDownE","aDDownS")
	nTam   := Len(&cDados.)
	
	For nI := 1 To Len(&cDDown.)
		If !Empty(&cDDown.[nI])
			nTam += Len(&cDDown.[nI])
			For nJ := 1 To Len(&cDDown.[nI])
				If Len(&cDDown.[nI,nJ]) == 3
					nTam += Len(&cDDown.[nI,nJ,3])
				EndIf
			Next nJ
		EndIf
	Next nI     
	
	For nI := 1 To nTam
		Kx562Dados(aCaixa,aCaixaStr,@nTrocoEnt,@nTrocoSai,@nTotCredito,@nTotDebito,@nSaldFinal,nI,cDados,nMoedaCor)
	Next nI
Next nA
        
SA6->(DbSetOrder(1))
If SA6->(DbSeek(xFilial("SA6")+MV_PAR03))         
   cCxOrig  := Substr(SA6->A6_NOME,1,20)
EndIf
If SA6->(DbSeek(xFilial("SA6")+MV_PAR04))         
   cCxDest  := Substr(SA6->A6_NOME,1,20)
EndIf  

// Inicia a impressao da pagina
oPrint:StartPage()

// Imprime o cabecalho                            
//oPrint:SetFont(oFont)
oPrint:Say( 110, 030, PadC( Upper(STR0021)+STR0044+cMoedaCor, 65 ), oFont ) //" - En "

//oPrint:SetFont(oFont1)
oPrint:Line( 160, nColIni, 160, nColFim )
oPrint:Say( 180, 100, STR0055 + " " + MV_PAR03 + " - " + cCxOrig, oFont1)  //"De  Caixa: "	
oPrint:Say( 180, 900, STR0056 + " " + MV_PAR04 + " - " + cCxDest, oFont1)  //"Ate Caixa: " 					
oPrint:Say( 215, 100, STR0057 + " " + DtoC( MV_PAR01 ), oFont1 )  //"De  Data: "
oPrint:Say( 215, 900, STR0058 + " " + DtoC( MV_PAR02 ), oFont1 )  //"Ate Data: " 					
oPrint:Say( 250, 100, STR0059 + " " + MV_PAR05, oFont1 )  //"De  Filial: "
oPrint:Say( 250, 900, STR0060 + " " + MV_PAR06, oFont1 )  //"Ate Filial: " 					


oPrint:Line( 300, nColIni, 300, nColFim )
oPrint:Say( 320, 100, STR0024 + Transform( nTrocoEnt, cPicture ), oFont1 )

If SuperGetMV("MV_LJTRLOC",,.F.)
	oPrint:Say( 360, 100, STR0036 + Transform( nTrocoSai, cPicture ), oFont1 )
EndIf

// Imprime os dados de venda
oPrint:Line( 400, nColIni, 400, nColFim )
oPrint:Say( 420, 100, STR0025 + Transform( nTotCredito, cPicture ), oFont1 )

nLin := 470

For nI := 1 To Len(aDadosVen)
	nPosSin := At("-",aDadosVen[nI][1])
  	If nPosSin == 3
		oPrint:Say( nLin, 100, OemToAnsi(PadR(PadR(aDadosVen[nI][1],23," ")+" ",40,"."))+Transform(aDadosVen[nI][2], cPicture), oFont1)
	ElseIf SubStr(aDadosVen[nI][1],3,1) == " "                                                                               
		oPrint:Say( nLin, 100, OemToAnsi(PadR(PadR(aDadosVen[nI][1],23," ")+" ",26,"."))+Transform(aDadosVen[nI][2], cPicture), oFont1)
	Else	
		oPrint:Say( nLin, 100, OemToAnsi(PadR(Left(aDadosVen[nI][1],23)+" ",54,"."))+Transform(aDadosVen[nI][2], cPicture), oFont1)
	EndIf
	nLin += nSalto

	If nLin >= 3000                                 
		nLin := 3000
		// Monta a borda de fora pois neste momento sabemos qual a linha final
		oPrint:Line( 100, nColIni, 100, nColFim )
		oPrint:Line( nLin, nColIni, nLin, nColFim )
		oPrint:Line( 100, nColIni, nLin, nColIni )
		oPrint:Line( 100, nColFim, nLin, nColFim )
		nLin := 110
		oPrint:EndPage()
	EndIf
Next      

// Imprime os dados de Sangria
nLin += nSalto
oPrint:Line( nLin, nColIni, nLin, nColFim )
nLin += nSalto
oPrint:Say( nLin, 100, STR0026 + Transform( nTotDebito, cPicture ), oFont1 )
nLin += (nSalto + 10)

For nI := 1 To Len(aDadosSan)
	nPosSin := At("-",aDadosSan[nI][1])
	If SubStr(aDadosSan[nI][1],3,1) == " "                                                                               
		oPrint:Say( nLin, 100, OemToAnsi(PadR(PadR(aDadosSan[nI][1],23," ")+" ",40,"."))+Transform(aDadosSan[nI][2], cPicture), oFont1)
	Else	
		oPrint:Say( nLin, 100, OemToAnsi(PadR(Left(aDadosSan[nI][1],23)+" ",54,"."))+Transform(aDadosSan[nI][2], cPicture), oFont1)
	EndIf
	nLin += nSalto
	
	If nLin >= 3000                                 
		nLin := 3000
		// Monta a borda de fora pois neste momento sabemos qual a linha final
		oPrint:Line( 100, nColIni, 100, nColFim )
		oPrint:Line( nLin, nColIni, nLin, nColFim )
		oPrint:Line( 100, nColIni, nLin, nColIni )
		oPrint:Line( 100, nColFim, nLin, nColFim )
		nLin := 110
		oPrint:EndPage()
	EndIf
Next

nLin += nSalto
oPrint:Line( nLin, nColIni, nLin, nColFim )
nLin += nSalto
oPrint:Say( nLin, 100, STR0027 + Transform( nSaldFinal, cPicture ), oFont1 )
nLin += (nSalto + 10)                      

// Monta a borda de fora pois neste momento sabemos qual a linha final
oPrint:Line( 100, nColIni, 100, nColFim )
oPrint:Line( nLin, nColIni, nLin, nColFim )
oPrint:Line( 100, nColIni, nLin, nColIni )
oPrint:Line( 100, nColFim, nLin, nColFim )

nLin    += (nSalto + 100)                      
nLinBox := nLin
nCol    := 100                               

//oPrint:SetFont(oFont)
oPrint:Say( nLin, 030, PadC( STR0045, 65 ), oFont ) //"Ingresos/Egresos/Saldo en todas las Monedas"
//oPrint:SetFont(oFont1)

nLin    += (nSalto*2)
nLinIni := nLin
oPrint:Line( nLin, nColIni, nLin, nColFim )
nLin    += nSalto

For nI := 1 To Len(aFields)
	oPrint:Say( nLin, nCol, OemToAnsi(PadR(aFields[nI],15,"")), oFont1)
	nCol += If(nI == 1,245,320)
Next nI

nLin += nSalto
oPrint:Line( nLin, nColIni, nLin, nColFim )
nLin += nSalto

For nI := 1 To Len(aDadosGer)
	oPrint:Say( nLin,  100, OemToAnsi(aDadosGer[nI][2]), oFont1) 
	oPrint:Say( nLin,  300, OemToAnsi(Transform(aDadosGer[nI][3],aDadosGer[nI][8],aDadosGer[nI][1])), oFont1)
	oPrint:Say( nLin,  600, OemToAnsi(Transform(aDadosGer[nI][4],aDadosGer[nI][8],aDadosGer[nI][1])), oFont1) 
	oPrint:Say( nLin,  900, OemToAnsi(Transform(aDadosGer[nI][5],aDadosGer[nI][8],aDadosGer[nI][1])), oFont1)
	If SuperGetMV("MV_LJTRLOC",,.F.)
		oPrint:Say( nLin, 1200, OemToAnsi(Transform(aDadosGer[nI][6],aDadosGer[nI][8],aDadosGer[nI][1])), oFont1)
		oPrint:Say( nLin, 1580, OemToAnsi(Transform(aDadosGer[nI][7],aDadosGer[nI][8],aDadosGer[nI][1])), oFont1)
	Else
		oPrint:Say( nLin, 1200, OemToAnsi(Transform(aDadosGer[nI][7],aDadosGer[nI][8],aDadosGer[nI][1])), oFont1)	
	EndIf
	If nI < Len(aDadosGer)
		nLin += nSalto
		oPrint:Line( nLin, nColIni, nLin, nColFim )
	EndIf
	nLin += nSalto
Next nI

nCol := 330                               
For nI := 1 To (Len(aFields)-1)
	oPrint:Line( nLinIni, nCol, nLin, nCol )
	nCol += 325
Next nI

// Monta a borda de fora pois neste momento sabemos qual a linha final
oPrint:Line( nLinBox, nColIni, nLinBox, nColFim )
oPrint:Line( nLin, nColIni, nLin, nColFim )
oPrint:Line( nLinBox, nColIni, nLin, nColIni )
oPrint:Line( nLinBox, nColFim, nLin, nColFim )

oPrint:EndPage()

oPrint:Preview()      

//Restaura os arrays originais
aDadosVen := aClone(aDadosVBkp)
aDadosSan := aClone(aDadosSBkp)

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³Kx562CxLoc³ Autor ³ Julio Cesar     	     ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Carrega array com valores totais do caixa em uma data       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³Kx562CxLoc(ExpA1,ExpA2,ExpC1,ExpD1,ExpN1,ExpN2)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpA1 = Array com os totais por tipo de entrada/saida      ³±±
±±³           ³ ExpA2 = Descricao da posicao do array aCaixa               ³±±
±±³           ³ ExpC1 = Codigo do caixa                                    ³±±
±±³           ³ ExpD1 = Data do movimento                                  ³±±
±±³           ³ ExpN1 = Moeda corrente do relatorio               			   ³±± 
±±³           ³ ExpN2 = Qtde de decimais da moeda corrente                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso  		  ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Kx562CxLoc(aCaixa,aCaixaStr,cCaixa,dDataMovto,nMoedaCor,nDecs)

Local bTab      := {|x| Space(18 - Len(x))}
Local cNumero   := ""
Local cForma    := ""
Local cTipMov   := ""
Local cPicture  := PesqPict("SL1","L1_BASIMP1",14,1)
Local cCpoImps  := ""
Local nTxMoeda  := 0							
Local nForma	:= 0		
Local nMoeda    := 1
Local nSe5Valor := 0
Local nI        := 0
Local nJ        := 0
Local nA        := 0
Local nPos      := 0
Local nTotImps  := 0
Local lAdm      := .F.
Local lLJC031SL1:= ExistBlock("LJC031SL1") //Variaveis que verificam a existencia dos
Local lLJC031SE5:= ExistBlock("LJC031SE5") //PEs que manipulam a consulta do resumo de
Local lLJC031SE1:= ExistBlock("LJC031SE1") //caixa...
Local lLJC031SD1:= ExistBlock("LJC031SD1")
Local aTesImpInf:= {}
Local lOk       := .F.
Local lExprCanc := .F.
Local lLancSangria  := .F.		       
Local lIVA      :=  .F.  //Indica se a forma de pagamento da venda foi Retencao/Isencao de IVA
//Esta variavel foi criada para diferenciar o tratamento da forma tipo DP-conta corrente, 
//que soma e subtrai no Resumo de Caixa
Local _nSalCred := 0
Local _nDifCred := 0

Private	cDados    := ""
Private cDDown    := ""
Private aValFormaE:= Array(11) 
Private aValFormaS:= Array(11)
Private cDeFilSE5, cAteFilSE5, cDeFilSL1, cAteFilSL1, cDeFilSE1, cAteFilSE1, cDeFilSD1, cAteFilSD1
Private cQuery 
Private cSubQuery
Private lUsaParam  := Empty(cCaixa)
Private cAlias:=""

Default nMoedaCor := 1
Default nDecs     := MsDecimais(1)

If lUsaParam
//	cDeFilSE5  := If(Empty(xFilial("SE5")), "  ", MV_PAR05)	// Calcula a "De Filial" do SE5
//	cAteFilSE5 := If(Empty(xFilial("SE5")), "  ", MV_PAR06)	// Calcula a "Ate Filial" do SE5
	cDeFilSE5  := MV_PAR05
	cAteFilSE5 := MV_PAR06
	cDeFilSL1  := If(Empty(xFilial("SL1")), "  ", MV_PAR05)	// Calcula a "De Filial" do SL1
	cAteFilSL1 := If(Empty(xFilial("SL1")), "  ", MV_PAR06)	// Calcula a "Ate Filial" do SL1
	cDeFilSE1  := MV_PAR05
	cAteFilSE1 := MV_PAR06   	
//	cDeFilSE1  := If(Empty(xFilial("SE1")), "  ", MV_PAR05)	// Calcula a "De Filial" do SE1
//	cAteFilSE1 := If(Empty(xFilial("SE1")), "  ", MV_PAR06)	// Calcula a "Ate Filial" do SE1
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

// Inicializa vetor que armazena os subitens dos itens do ListBox de Vendas
For nI:=1 To Len(aDDownE)
	aDDownE[nI]    := {}
	aDDownS[nI]    := {}	
	aValFormaE[nI] := {}  
	aValFormaS[nI] := {} 
Next	

aCaixa    := {}
aCaixaStr := {}
For nI := 1 To P_MAXDEFINE
	AAdd(aCaixa, 0)
	AAdd(aCaixaStr, "")
Next

aFormaEnt := {}
AAdd(aFormaEnt,{"$" ,P_VEND_DINHEIRO}) 
AAdd(aFormaEnt,{"CC",P_VEND_CARTAO})
AAdd(aFormaEnt,{"CD",P_VEND_DEBAUTO})
AAdd(aFormaEnt,{"CO",P_VEND_CONVENIO})
AAdd(aFormaEnt,{"FI",P_VEND_FINANCIADO})	 
AAdd(aFormaEnt,{"VA",P_VEND_VALE})
AAdd(aFormaEnt,{"CH",P_VEND_CHEQUE})	 
AAdd(aFormaEnt,{"OU",P_VEND_OUTROS})
AAdd(aFormaEnt,{"CR",P_VEND_CREDITO})	 
AAdd(aFormaEnt,{"RC",P_RECEBIMENTOS})  
AAdd(aFormaEnt,{"TD",P_TRANSF_DESTINO})

aFormaSai := {}
AAdd(aFormaSai,{"$" ,P_SANG_DINHEIRO}) 
AAdd(aFormaSai,{"CC",P_SANG_CARTAO})
AAdd(aFormaSai,{"CD",P_SANG_DEBAUTO})
AAdd(aFormaSai,{"CO",P_SANG_CONVENIO})
AAdd(aFormaSai,{"FI",P_SANG_FINANCIADO})	 
AAdd(aFormaSai,{"VA",P_SANG_VALE})
AAdd(aFormaSai,{"CH",P_SANG_CHEQUE})	 
AAdd(aFormaSai,{"OU",P_SANG_OUTROS})
AAdd(aFormaSai,{"DV",P_DEVOLUCAO})	 
AAdd(aFormaSai,{"PG",P_PAGAMENTOS})  
AAdd(aFormaSai,{"TO",P_TRANSF_ORIGEM})  

dDataMovto := Iif(dDataMovto=Nil,dDataBase,dDataMovto)
cCaixa     := SubStr(cCaixa,1,3)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura do SE5 para considerar: Sangria, Troco e Movimenta-³
//³ ‡”es banc rias.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
	Kx562MQuery("SE5")
	cAlias := "SE5TMP->"
Else
	dbSelectArea("SE5")
	DbOrderNickName("KEXSE53")		//E5_MSFIL+
	If lUsaParam
		MsSeek(cDeFilSE5 + DToS( MV_PAR01 ), .T. ) // Filial + Data
	Else
		MsSeek(MV_PAR05+Dtos(dDataMovto)+cCaixa)	// Filial + Data + Caixa
	EndIf            
	cAlias := "SE5->"
EndIf

While !Eof() .And. 	Iif(!lQuery	,E5_MSFIL >= cDeFilSE5 .And.;
								 E5_MSFIL <= cAteFilSE5.And.;
								 If(lUsaParam, .T., DToS(E5_DATA)+E5_BANCO == DToS(dDataMovto)+cCaixa),.T.)

	If !lQuery	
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
	EndIf
	                     
	//Verifica se tem cancelamento para este titulo. Nao verificar se for Lay-Away porque
	//a exclusao de um titulo do Lay-Away gera estorno e este deve ser mostrado na consulta
	lExprCanc  := TemBxCanc(&cAlias.E5_PREFIXO+&cAlias.E5_NUMERO+&cAlias.E5_PARCELA+&cAlias.E5_TIPO+&cAlias.E5_CLIFOR+&cAlias.E5_LOJA+&cAlias.E5_SEQ)
	If (IIf(!(cPaisLoc$"EUA|POR"),lExprCanc,;
	    IIf(&cAlias.E5_PREFIXO==&(GetMV("MV_LWPREF1")),.F.,lExprCanc)))	
		dbSkip()
		Loop
	EndIf  
	
	//Tratamento para Lay-Away, que gera RA(Recebimento Antecipado)
	If IIf (cPaisLoc$"EUA|POR",&cAlias.E5_TIPO $ MV_CRNEG .And. &cAlias.E5_PREFIXO != &(GetMV("MV_LWPREF1")),;	
	   &cAlias.E5_TIPO $ MV_CRNEG) .Or. (&cAlias.E5_VENCTO > &cAlias.E5_DATA)
		dbSkip()
		Loop
	Endif	
	
	IF &cAlias.E5_TIPODOC $ "DC/JR/MT/CM/D2/J2/M2/C2/V2/CP/TL/LJ"  //Valores de Baixas
		dbSkip()
		Loop
	Endif           
    
	IF Alltrim(&cAlias.E5_TIPO) $ "CS|CR" .And. &cAlias.E5_TIPODOC == "FS"		//KRMS
	    //	Se o Lancamento foi gerado atraves de um Sinal utilizado no Cupom.
	   // O Sinal e incorporado ao Caixa atraves do Lancamento gerado pela Captacao / Precificacao.
	   // Entretanto, como o Sinal tambem e utilizado como forma de Pagamento na Vendas Rapida e
	   // Balcao, o Padrao gera outro lancamento de Sinal, duplicando a entrada de dinheiro.
	   // Neste filtro, esta duplicidade e desconsiderada. - Kelly Christine.
	   dbSkip()
	   Loop
	Endif

	If lLJC031SE5
		//O registro corrente do SE5 deve ser desconsiderado...
		If !ExecBlock("LJC031SE5",.F.,.F.)
			dbSkip()
			Loop
		EndIf
	EndIf			

	SA6->(DbSetOrder(1))
	SA6->(MsSeek(xFilial("SA6")+&cAlias.E5_BANCO+&cAlias.E5_AGENCIA+&cAlias.E5_CONTA))
	nMoeda	 := Max(SA6->A6_MOEDA,1) 
    nSe5Valor:= Round(xMoeda(&cAlias.E5_VALOR,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
	nPos     := aScan(aDadosGer,{|x| x[1] == nMoeda})
	If &cAlias.E5_TIPODOC == "TR" .and. &cAlias.E5_MOEDA == "TC" .and. &cAlias.E5_RECPAG == "R"	// => Saldo inicial
		aCaixa[P_TROCOENT] += nSe5Valor
		nForma := 0                         
		If nPos > 0
			//Soma ao total por moeda ==> Saldo Inicial
			aDadosGer[nPos][03] += &cAlias.E5_VALOR 
		EndIf
	ElseIf (&cAlias.E5_TIPODOC == "VL" .and. &cAlias.E5_MOEDA == "TC" .and. &cAlias.E5_RECPAG == "P")
		aCaixa[P_TROCOSAI] += nSe5Valor
		nForma := 0                         
		If nPos > 0
			//Soma ao total por moeda ==> Saidas por Troco
			aDadosGer[nPos][06] += &cAlias.E5_VALOR
		EndIf
	ElseIf (&cAlias.E5_TIPODOC == "VL" .And. &cAlias.E5_MOEDA <> "TC" .And. &cAlias.E5_RECPAG <> "P") .Or. Empty(&cAlias.E5_TIPODOC);
	     .Or. &cAlias.E5_TIPODOC == "BL" .Or. Iif(cPaisLoc$"EUA|POR",(&cAlias.E5_TIPODOC == "VL" .And. &cAlias.E5_MOEDA <> "TC" .And. AllTrim(&cAlias.E5_TIPO) == "RA"),.F.)  //Baixas dos recebimentos do Lay-Away(Lay-Away cancelado)
	    
		If &cAlias.E5_RECPAG == "P"
			aCaixa[P_PAGAMENTOS] 	+= nSe5Valor              
			nForma := aScan(aFormaSai,{|x| Trim(x[1])=="PG"})
			cTipMov:= "2"
			If nPos > 0
				//Soma ao total por moeda ==> Debitos
				aDadosGer[nPos][05] += &cAlias.E5_VALOR
			EndIf
		ElseIf &cAlias.E5_RECPAG == "R" .And. AllTrim(&cAlias.E5_HISTOR) != STR0061  //"BAIXA AUTOMATICA"		
			aCaixa[P_RECEBIMENTOS] 	+= nSe5Valor
			nForma := aScan(aFormaEnt,{|x| Trim(x[1])=="RC"})
			cTipMov:= "1"     
			If nPos > 0    
				//Soma ao total por moeda ==> Creditos
				aDadosGer[nPos][04] += &cAlias.E5_VALOR
			EndIf
			If Empty(&cAlias.E5_TIPODOC) .And. AllTrim(&cAlias.E5_NATUREZ) $ "TROCO|VUELTO"
	            aCaixa[P_TROCOENT] += nSe5Valor
		        If nPos > 0
			       //Soma ao total por moeda ==> Saldo Inicial
			       aDadosGer[nPos][03] += &cAlias.E5_VALOR 
		        EndIf	            
	   		EndIf							
		Else
			nForma := 0
		Endif
	ElseIf &cAlias.E5_TIPODOC $ "SG/TR/TE" .and. &cAlias.E5_RECPAG == "P"
		If IsMoney(&cAlias.E5_TIPO)		
			aCaixa[P_SANG_DINHEIRO] += nSe5Valor              
			nForma := aScan(aFormaSai,{|x| Trim(x[1])=="$"})
			cTipMov:= "2"
		ElseIf AllTrim(&cAlias.E5_TIPO) $ "C1,C2,C3,C4,C5,CH"
			aCaixa[P_SANG_CHEQUE] += nSe5Valor
			nForma := aScan(aFormaSai,{|x| Trim(x[1])=="CH"})
			cTipMov:= "2"
		ElseIf AllTrim(&cAlias.E5_TIPO) == "CC"
			aCaixa[P_SANG_CARTAO] += nSe5Valor			
			nForma := aScan(aFormaSai,{|x| Trim(x[1])==E5_MOEDA})
			cTipMov:= "2"
		ElseIf AllTrim(&cAlias.E5_TIPO) == "VA"
			aCaixa[P_SANG_VALE] += nSe5Valor
			nForma := aScan(aFormaSai,{|x| Trim(x[1])==E5_MOEDA})
			cTipMov:= "2"
		ElseIf AllTrim(&cAlias.E5_TIPO) == "CO"
			aCaixa[P_SANG_CONVENIO] += nSe5Valor
			nForma := aScan(aFormaSai,{|x| Trim(x[1])==E5_MOEDA})
			cTipMov:= "2"
		ElseIf AllTrim(&cAlias.E5_TIPO) == "FI"
			aCaixa[P_SANG_FINANCIADO] += nSe5Valor
			nForma := aScan(aFormaSai,{|x| Trim(x[1])==E5_MOEDA})
			cTipMov:= "2"
		ElseIf AllTrim(&cAlias.E5_TIPO) == "CD"
			aCaixa[P_SANG_DEBAUTO] +=nSe5Valor
			nForma := aScan(aFormaSai,{|x| Trim(x[1])==E5_MOEDA})
			cTipMov:= "2"
		Else
			aCaixa[P_SANG_OUTROS] += nSe5Valor
			nForma := aScan(aFormaSai,{|x| Trim(x[1])=="OU"})
			cTipMov:= "2"
		Endif
		If nPos > 0
			//Soma ao total por moeda ==> Debitos
			aDadosGer[nPos][05] += &cAlias.E5_VALOR
		EndIf
	ElseIf &cAlias.E5_TIPODOC $ "TR/TE"
		If &cAlias.E5_RECPAG == "R" .and. &cAlias.E5_MOEDA != "TC"	// O troco entrou como saldo inicial
			aCaixa[P_TRANSF_DESTINO] += nSe5Valor
			nForma := aScan(aFormaEnt,{|x| Trim(x[1]) == "TD"})
			cTipMov:= "1"                   
			If nPos > 0                  
				//Soma ao total por moeda ==> Creditos
				aDadosGer[nPos][04] += &cAlias.E5_VALOR
			EndIf
		Else
			nForma := 0
		Endif
	ElseIf cPaisLoc$"EUA|POR" 
	   If &cAlias.E5_TIPODOC == "RA" .And. &cAlias.E5_RECPAG == "R"  //Recebimentos do Lay-Away
		  aCaixa[P_VEND_OUTROS] += nSe5Valor
		  nForma := aScan(aFormaEnt,{|x| Trim(x[1]) == "OU"})
		  cTipMov:= "1"         
		  If nPos > 0
			 //Soma ao total por moeda ==> Creditos
			 aDadosGer[nPos][04] += &cAlias.E5_VALOR
		  EndIf
       ElseIf &cAlias.E5_TIPODOC == "ES" .And. &cAlias.E5_RECPAG == "P"   //Recebimentos do Lay-Away excluidos		
           aCaixa[P_SANG_OUTROS] += nSe5Valor
		   nForma := aScan(aFormaSai,{|x| Trim(x[1])=="OU"})
		   cTipMov:= "2"
    	   aDadosGer[nPos][05] += &cAlias.E5_VALOR                                         
       EndIf
	Else
		nForma := 0
	EndIf

	//Gera o array com os subtotais por forma de pagamento...		              
	If nForma > 0
		Kx562TotFormas(cTipMov,.F.,nForma,&cAlias.E5_VALOR,AllTrim(Str(nMoeda)),;
		               nMoeda,nMoedaCor,nDecs,dDataMovto)
	EndIf
	dbSkip()
EndDo

If lQuery
	dbSelectArea("SE5TMP")
	dbCloseArea()

	Kx562MQuery("SL1")
	cAlias   := "SL1TMP->"
Else
	dbSelectArea("SL1")
	dbSetOrder(5)
	If lUsaParam
		MsSeek(cDeFilSL1, .T.)	// Filial
	Else
		MsSeek( xFilial() + cCaixa + DToS(dDataMovto))	// Filial + Caixa + Data
	EndIf
	cAlias   := "SL1->"
EndIf

While !Eof() .And. 	Iif(!lQuery	,L1_FILIAL >= cDeFilSL1 .And.;
	                             L1_FILIAL <= cAteFilSL1.And.;
	                             If(lUsaParam, .T., DToS(L1_EMISNF)+L1_OPERADO == DToS(dDataMovto)+cCaixa),.T.)

	If !lQuery
		If lUsaParam .And. !(L1_OPERADO >= MV_PAR03 .And.;
		   L1_OPERADO <= MV_PAR04 .And.;
		   L1_EMISNF >= MV_PAR01 .And.;
		   L1_EMISNF <= MV_PAR02)
		  
			dbSkip()
			Loop
		EndIf
		
		//Caso seja Lay-Away o valor recebido nao deve ser
		//considerado, pois o mesmo ja foi contabilizado
		//no recebimento das respectivas parcelas...
		If (AllTrim(L1_CONDPG) == "LAY") .And. (AllTrim(L1_FORMPG) == "NF")
			dbSkip()
			Loop
		EndIf
	EndIf

	//O registro corrente do SL1 deve ser desconsiderado...
	If lLJC031SL1
		If !ExecBlock("LJC031SL1",.F.,.F.)
			dbSkip()
			Loop
		EndIf
	EndIf			
	
	nMoeda   := Max(&cAlias.L1_MOEDA,1)	
    nTxMoeda := &cAlias.L1_TXMOEDA		
	
	aCaixa[P_VEND_DINHEIRO]		+= Round(xMoeda(&cAlias.L1_DINHEIR,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	aCaixa[P_VEND_CHEQUE]		+= Round(xMoeda(&cAlias.L1_CHEQUES,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	aCaixa[P_VEND_CARTAO]		+= Round(xMoeda(&cAlias.L1_CARTAO ,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	aCaixa[P_VEND_VALE]			+= Round(xMoeda(&cAlias.L1_VALES  ,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	aCaixa[P_VEND_CONVENIO]		+= Round(xMoeda(&cAlias.L1_CONVENI,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	aCaixa[P_VEND_FINANCIADO]	+= Round(xMoeda(&cAlias.L1_FINANC ,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	aCaixa[P_VEND_DEBAUTO] 	 	+= Round(xMoeda(&cAlias.L1_VLRDEBI,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	//Ajuste para que o valor do brinde nao influencie na venda - El Salvador, Guatemala, Nicaragua
	If cPaisLoc $ "SAL|GUA|NIC" .And. &cAlias.L1_CREDITO > 0
		_nSalCred := 0
		_nDifCred := 0
		DbSelectArea("SL2")
		DbSetOrder(1)
		DbSeek(xFilial("SL2")+&cAlias.L1_NUM)
		While !SL2->(Eof()) .And. SL2->L2_FILIAL == xFilial("SL2") .And. SL2->L2_NUM == &cAlias.L1_NUM
	
			If !Empty(SL2->L2_BRINDE) .Or. !Empty(SL2->L2_BRINFID)
				_nSalCred := _nSalCred + SL2->L2_VLRITEM		
			EndIf		
	
			SL2->(DbSkip())	
		End
		_nDifCred := MAX(&cAlias.L1_CREDITO - _nSalCred,0)
		aCaixa[P_VEND_CREDITO] 	 	+= Round(xMoeda(_nDifCred,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)	
	Else
		aCaixa[P_VEND_CREDITO] 	 	+= Round(xMoeda(&cAlias.L1_CREDITO,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	EndIf
	//aCaixa[P_VEND_OUTROS] 	 	+= Round(xMoeda(&cAlias.L1_OUTROS ,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
	
	//Ajuste para que o valor do brinde nao influencie na venda - El Salvador, Guatemala, Nicaragua
    If &cAlias.L1_CREDITO > 0 .And. IIF(cPaisLoc$"SAL|GUA|NIC",(_nDifCred > 0),.T.)    
    
       	nForma := aScan(aFormaEnt,{|x| Trim(x[1]) == "CR"})    
	   	//Gera o array com os subtotais por forma de pagamento...		              
   		//Ajuste para que o valor do brinde nao influencie na venda - El Salvador, Guatemala, Nicaragua
	   	Kx562TotFormas("1",.F.,nForma,IIF(cPaisLoc$"SAL|GUA|NIC",_nDifCred,&cAlias.L1_CREDITO),AllTrim(Str(&cAlias.L1_MOEDA)),;
		               nMoeda,nMoedaCor,nDecs,dDataMovto)
    
       	//Soma ao total por moeda ==> Creditos
	   	nPos := aScan(aDadosGer,{|x| x[1] == &cAlias.L1_MOEDA})
	   	If nPos > 0
			//Ajuste para que o valor do brinde nao influencie na venda - El Salvador, Guatemala, Nicaragua
		   aDadosGer[nPos][04] += IIF(cPaisLoc$"SAL|GUA|NIC",_nDifCred,&cAlias.L1_CREDITO)
		EndIf
	EndIf   
	// Soh busca a administradora para as opcoes que podem ter administradora relacionada.
	dbSelectArea("SL4")
	dbSetOrder(1)
	If MsSeek(xFilial("SL4")+&cAlias.L1_NUM)
		Do While !Eof() .And. SL4->L4_NUM == &cAlias.L1_NUM
			cForma   := Iif(IsMoney(SL4->L4_FORMA),"$",Trim(SL4->L4_FORMA))
			nForma   := aScan(aFormaEnt,{|x| Trim(x[1])==cForma})
			lIVA     := .F.
			If nForma == 0
			   If cForma == "DP"
			      nForma := aScan(aFormaEnt,{|x| Trim(x[1])=="OU"})
                  aCaixa[P_VEND_OUTROS] 	 	+= Round(xMoeda(SL4->L4_VALOR,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)			   				   
			   Else                  
                  lIVA   := cPaisLoc == "GUA" .And. cForma $ "RI|IS"
				  cForma := "OU"
				  nForma := aScan(aFormaEnt,{|x| Trim(x[1])==cForma})
                  aCaixa[P_VEND_OUTROS]	+= Round(xMoeda(SL4->L4_VALOR,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)			   				   
			   EndIf
			EndIf
			cCodAdm  := Left(SL4->L4_ADMINIS,3)
			If !Empty(cCodAdm) .And. (cForma != "OU")
				SAE->(DBSetOrder(1))
				If SAE->(MsSeek(xFilial("SAE")+cCodAdm))
					lAdm := .T. 
				Else
					lAdm := .F. 		
				EndIf
			Else
				lAdm := .F. 		
			EndIf
	
			//Soma ao total por moeda ==> Creditos
			nPos   := aScan(aDadosGer,{|x| x[1] == SL4->L4_MOEDA})
			nMoeda := SL4->L4_MOEDA
			If nPos > 0
				aDadosGer[nPos][04] += SL4->L4_VALOR
				//Se for recebimento em certificados de Retencao/Isencao de IVA, nao soma na saida(sangria)
				If cForma $ "DP|OU" .And. !lIVA
				   aDadosGer[nPos][05] += SL4->L4_VALOR				
				EndIf				
			EndIf					                                     
			  
			// Soma a baixa dos titulos na forma de pagamento correspondente.
			If (&cAlias.L1_OUTROS > 0) .And. (AllTrim(&cAlias.L1_DOC) == "BAIXA") .And. (AllTrim(&cAlias.L1_SERIE) == "TIT")
				aCaixa[aFormaEnt[nForma][2]] += Round(xMoeda(&cAlias.L1_OUTROS ,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)
			EndIf
							
			//Gera o array com os subtotais por forma de pagamento...		              
			//Ajuste para que o valor do brinde nao influencie na venda - El Salvador, Guatemala, Nicaragua
			If (!cPaisLoc $ "SAL|GUA|NIC") .Or. (cPaisLoc $ "SAL|GUA|NIC" .And. cForma <> "CR")    
				Kx562TotFormas("1",lAdm,nForma,SL4->L4_VALOR,AllTrim(Str(SL4->L4_MOEDA)),;
				               nMoeda,nMoedaCor,nDecs,dDataMovto)
			EndIf
				        
	        If cForma $ "DP|CR" 
               aCaixa[P_SANG_OUTROS] 	 	+= Round(xMoeda(SL4->L4_VALOR,nMoeda,nMoedaCor,dDataMovto,nDecs+1,nTxMoeda),nDecs)			   	               
			   nForma := aScan(aFormaSai,{|x| Trim(x[1])=="OU"})
			   cTipMov:= "2"               	        
	           If nForma > 0
		          Kx562TotFormas(cTipMov,.F.,nForma,SL4->L4_VALOR,AllTrim(Str(nMoeda)),;
		                         nMoeda,nMoedaCor,nDecs,dDataMovto)
	           EndIf						   
	        EndIf
	        dbSkip()
		EndDo        
	EndIf
	
	If !lQuery
		dbSelectArea("SL1")
	Else
		dbSelectArea("SL1TMP")
	EndIf	                                                       
	dbSkip()
EndDo

// Tratamento das notas de credito (NCC)
If lQuery
	dbSelectArea( "SL1TMP" )
	dbCloseArea()

	Kx562MQuery("SE1")
	cAlias := "SE1TMP->"
Else
	dbSelectArea("SE1")
	DbOrderNickName("KEXSE18")		//E1_MSFIL+
	If lUsaParam
		MsSeek(cDeFilSE1, .T. )	// Filial
	Else
		MsSeek(MV_PAR05 + Dtos(dDataMovto))	// Filial + Data
	EndIf
	cAlias := "SE1->"
EndIf
While !Eof() .And. Iif(!lQuery	,&cAlias.E1_MSFIL  >= cDeFilSE1 .And.;
	                             &cAlias.E1_MSFIL  <= cAteFilSE1.And.;
	                             If(lUsaParam, .T., &cAlias.E1_EMISSAO == dDataMovto),.T.)
                 
	If !lQuery                     
		If lUsaParam .And. !(&cAlias.E1_EMISSAO >= MV_PAR01 .And.;
			 &cAlias.E1_EMISSAO <= MV_PAR02)
			dbSkip()
			Loop
		EndIf
		
		If lUsaParam .And. (&cAlias.E1_MSFIL < cDeFilSE1 .Or. &cAlias.E1_MSFIL > cAteFilSE1)
			dbSkip()
			Loop		
		EndIf
		
	EndIf                                    
                                                                                          
	//Foi incluida a inicializacao da variavel lOk porque ao mudar de registro estava sempre considerando
	//como verdadeiro, gerando incosistencias no resumo de caixa
	lOk := .F.
    If !lQuery
		If lUsaParam
			If	&cAlias.E1_PORTADOR >= MV_PAR03 .And.;
			  	&cAlias.E1_PORTADOR <= MV_PAR04 //.And.;
//			 	&cAlias.E1_SALDO > 0 .And. &cAlias.E1_TIPO == MV_CRNEG
			 	
			 	lOk := .T.
			EndIf
		Else
			If	&cAlias.E1_PORTADOR == cCaixa //.And.;
//			   	&cAlias.E1_SALDO > 0 .And.;
//			   	&cAlias.E1_TIPO == MV_CRNEG
			   	
				lOk := .T.
			EndIf
		EndIf
	Else
		lOk := .T.
	EndIf
                   	
	If lOk	
		If lLJC031SE1
			//O registro corrente do SE1 deve ser desconsiderado...
			If !ExecBlock("LJC031SE1",.F.,.F.)
				dbSkip()
				Loop
			EndIf
		EndIf			

		IF ALLTRIM(&cAlias.E1_ORIGEM) $ "KEXA020|KEXA170"
		
		   If Alltrim(&cAlias.E1_TIPO) == "NCC"
		      DbSkip()
			  Loop
		   EndIf
		
		   lLancSangria  := .F.		      
		   nValor := &cAlias.E1_VLRREAL
		   nMoeda := &cAlias.E1_MOEDA
		

	   //Parâmetros da Funcao xMoeda(nVMo  - Valor na moeda origem.  ,
      //                            nMo   - Número da moeda origem. ,
      //                            nMd   - Número da moeda destino.,
      //                            dData - Data para conversão.    ,
      //                            nDec  - Número de decimais.     )
      //Se não informado, assume-se 2 casas deci-mais.

		   If alltrim(&cAlias.E1_TIPO)  == Getmv("MV_SIMB"+Alltrim(Str(nMoeda)))
//		      aCaixa[P_VEND_DINHEIRO]  	 += nValor
		      aCaixa[P_VEND_DINHEIRO]  	 += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)

		      cForma  := Getmv("MV_SIMB"+Alltrim(Str(nMoeda)))
		   ElseIf alltrim(&cAlias.E1_TIPO) $ "C1,C2,C3,C4,C5,CH"
		      aCaixa[P_VEND_CHEQUE] 	 += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
		      cForma  := "CH"
		   ElseIf alltrim(&cAlias.E1_TIPO) == "CC"
		      aCaixa[P_VEND_CARTAO]      += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
		      cForma  := "CC"		      
		   ElseIf alltrim(&cAlias.E1_TIPO) == "VA"
		      aCaixa[P_VEND_VALE]        += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
		      cForma  := "VA"		      
		   ElseIf alltrim(&cAlias.E1_TIPO) == "CO"
		      aCaixa[P_VEND_CONVENIO]     += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
		      cForma  := "CO"		      
		   ElseIf alltrim(&cAlias.E1_TIPO) == "FI"
		      aCaixa[P_VEND_FINANCIADO]   += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
		      cForma  := "FI"		      
		   ElseIf alltrim(&cAlias.E1_TIPO) == "CD"
		      aCaixa[P_VEND_DEBAUTO]      += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
		      cForma  := "CD"		      
		   ElseIf alltrim(&cAlias.E1_TIPO) $ "DP|RI|IS"
		      aCaixa[P_VEND_OUTROS]      += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)   // Lanco a partida e contra partida
		      aCaixa[P_SANG_OUTROS]      += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)   // Fazendo com que o saldo do caixa nao se altere
		      lLancSangria  := .T.                   		      
		      cForma  := "DP"		      		      
		   ElseIf alltrim(&cAlias.E1_TIPO) $ "CS|CR"
		      aCaixa[P_VEND_CREDITO]     += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
		      aCaixa[P_SANG_OUTROS]      += Round(xMoeda(nValor,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)	  // Logo faco uma contrapartida do valor para bater o caixa
		      cForma  := "OU"
		      lLancSangria  := .T.		      
		   Endif           
	 	   cForma   := Iif(IsMoney(cForma),"$",cForma)
           nForma   := aScan(aFormaEnt,{|x| Trim(x[1])==cForma})
		   If nForma == 0
			   If cForma == "DP"
			      nForma := aScan(aFormaEnt,{|x| Trim(x[1])=="OU"})
		       Else
		          cForma := "OU"
			      nForma := aScan(aFormaEnt,{|x| Trim(x[1])==cForma})		          
		       EndIf   
		   EndIf
		   If Alltrim(&cAlias.E1_TIPO) $ "CC|VA|CO|FI|CD"
		      cCodAdm  := Left(&cAlias.E1_CLIENTE,3)
		      If !Empty(cCodAdm) .And. (cForma != "OU")
		 	     SAE->(DBSetOrder(1))
			     If SAE->(MsSeek(xFilial("SAE")+cCodAdm))
				    lAdm := .T. 
			     Else
				    lAdm := .F. 		
			     EndIf
		      Else
		  	     lAdm := .F. 		
		  	  EndIf   
		   Else
		      lAdm  := .F.	  
		   EndIf
		   
		   Kx562TotFormas("1",lAdm,nForma,nValor,AllTrim(Str(&cAlias.E1_MOEDA)),;
			              nMoeda,nMoedaCor,nDecs,dDataMovto)

		   //Soma ao total por moeda ==> Creditos
		   nPos := aScan(aDadosGer,{|x| x[1] == &cAlias.E1_MOEDA})
		   If nPos > 0
			  aDadosGer[nPos][04] += nValor
              If lLancSangria
			     aDadosGer[nPos][05] += nValor
              EndIf							  
		   EndIf		                  
           
	       If lLancSangria   
			   nForma := aScan(aFormaSai,{|x| Trim(x[1])=="OU"})
			   cTipMov:= "2"               	        
	           If nForma > 0
		          Kx562TotFormas(cTipMov,.F.,nForma,nValor,AllTrim(Str(nMoeda)),;
		                         nMoeda,nMoedaCor,nDecs,dDataMovto)
	           EndIf						   
	       EndIf
           
           // Soh busca a administradora para as formas que podem ter administradora relacionada.
		   // CARTAO, VALES, CONVENI, FINANC, VLRDEBI
/*           If Alltrim(&cAlias.E1_TIPO) $ "CC|VA|CO|FI|CD"
	
		      aAux := {{},{},{},{},{}}
						   
			  Do Case			    
			     Case alltrim(&cAlias.E1_TIPO) = "CC"		// Cartao de credito: 1a. opcao do array aDDown/aValForma
					nForma := 1
	             Case alltrim(&cAlias.E1_TIPO) = "VA"		// Vales: 2a. opcao do array aDDown/aValForma
					nForma := 2					
				 Case alltrim(&cAlias.E1_TIPO) = "CO"		// Convenio: 3a. opcao do array aDDown/aValForma
				    nForma := 3					
				 Case alltrim(&cAlias.E1_TIPO) = "FI"		// Financiado: 4a. opcao do array aDDown/aValForma
					nForma := 4					
	             Case alltrim(&cAlias.E1_TIPO) = "CD"		// Cartao de Debito: 5a. array opcao do aDDown/aValForma
					nForma := 5	
				 OtherWise       						// Nao eh nenhuma das foram de pagamento que tem administradora
					nForma := 0	
	          EndCase            
	
			  // Se pertence a alguma forma de pagamento relacionada a administradora
			  If nForma # 0
			
			     // Seleciona o codigo da administradora
				 cCodAdm  := Left( &cAlias.E1_CLIENTE, 3 )
			
				 SAE->( DBSetOrder( 1 ) )
				 SAE->( DBSeek( xFilial( "SAE" ) + cCodAdm ) )
			
				 cAdmCart := RTrim( Left( SAE->AE_DESC, 20 ) )
	        
				 nPos := aScan( aAux[ nForma ], { |x| x[1] == cCodAdm } )
				
				 If nPos # 0
				    aAux[nForma,nPos,3] += &cAlias.E1_VLRREAL
				 Else
				    AAdd( aAux[ nForma ], { cCodAdm, cAdmCart, &cAlias.E1_VLRREAL } )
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
*/           
        ElseIf AllTrim(&cAlias.E1_ORIGEM) $ "LOJA020" .And. &cAlias.E1_SALDO > 0 .And. &cAlias.E1_TIPO == MV_CRNEG   
           aCaixa[P_VEND_CREDITO] += Round(xMoeda(&cAlias.E1_SALDO,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)
		   nForma := aScan(aFormaEnt,{|x| Trim(x[1])=="CR"})
		   //Gera o array com os subtotais por forma de pagamento...		              
		   Kx562TotFormas("1",.F.,nForma,&cAlias.E1_SALDO,AllTrim(Str(&cAlias.E1_MOEDA)),;
		                  nMoeda,nMoedaCor,nDecs,dDataMovto)
		   //Soma ao total por moeda ==> Creditos
		   nPos := aScan(aDadosGer,{|x| x[1] == &cAlias.E1_MOEDA})
		   If nPos > 0
			  aDadosGer[nPos][04] += &cAlias.E1_SALDO
		   EndIf		                  
        EndIf        
	Endif
	dbSkip()
Enddo

// Le o SD1 para determinar as devolu‡”es
If lQuery
	dbSelectArea("SE1TMP")
	dbCloseArea()

	Kx562MQuery("SD1")
	cAlias := "SD1TMP->"
Else
	dbSelectArea("SD1")
	dbSetOrder(3)
	If lUsaParam
		MsSeek(cDeFilSD1, .T. )	// Filial
	Else
		MsSeek(xFilial()+DToS(dDataMovto))
	EndIf
	cAlias := "SD1->"
EndIf

If !Eof()
	While !Eof() .And. Iif(!lQuery	,D1_FILIAL >= cDeFilSD1 .And.;
	                                 D1_FILIAL <= cAteFilSD1.And.;
	                                 If(lUsaParam, .T., D1_EMISSAO == dDataMovto),.T.)

		If !lQuery
			If lUsaParam .And. !(D1_EMISSAO >= MV_PAR01 .And.;
				 D1_EMISSAO <= MV_PAR02)
				dbSkip()
				Loop
			EndIf
		EndIf
	                                
		If Iif(!lQuery,	(SD1->D1_TIPO == "D")    .And.;
		                (SD1->D1_ORIGLAN == "LO").And.;
		                Iif(lUsaParam, Left(SD1->D1_NUMCQ,3) >= MV_PAR03 .And. Left(SD1->D1_NUMCQ,3) <= MV_PAR04,;
						Substr(SD1->D1_NUMCQ,1,3) == cCaixa),.T.)

			If lLJC031SD1
				//O registro corrente do SE1 deve ser desconsiderado...
				If !ExecBlock("LJC031SD1",.F.,.F.)
					dbSkip()
					Loop
				EndIf
			EndIf
			nTotImps  := 0
			SF1->(dbSetOrder(1))				
			SF1->(MsSeek(xFilial("SF1")+&cAlias.D1_DOC+&cAlias.D1_SERIE+&cAlias.D1_FORNECE+&cAlias.D1_LOJA))
			nMoeda := Max(SF1->F1_MOEDA,1)
            aTesImpInf  := TesImpInf(&cAlias.D1_TES)
            For nJ := 1 to Len(aTesImpInf)
            	If aTesImpInf[nJ][3] == "1"  //Soma na NF
                	cCpoImps  := cAlias+aTesImpInf[nJ][2]
             		If SD1->(FieldPos(aTesImpInf[nJ][2])) > 0 .And. &(cCpoImps) > 0       
                    	nTotImps += &(cCpoImps)
                    EndIf
               	EndIf
			Next nJ
			aCaixa[P_DEVOLUCAO] += Round(xMoeda(&cAlias.D1_TOTAL+nTotImps,nMoeda,nMoedaCor,dDataMovto,nDecs+1),nDecs)                
			nForma := aScan(aFormaSai,{|x| Trim(x[1])=="DV"})                				
			//Gera o array com os subtotais por forma de pagamento...		              
			Kx562TotFormas("2",.F.,nForma,&cAlias.D1_TOTAL+nTotImps,AllTrim(Str(nMoeda)),;
			               nMoeda,nMoedaCor,nDecs,dDataMovto)

			//Soma ao total por moeda ==> Debitos
			nPos := aScan(aDadosGer,{|x| x[1] == nMoeda})
			If nPos > 0
				aDadosGer[nPos][05] += &cAlias.D1_TOTAL+nTotImps
			EndIf
		EndIf
		dbSkip()
		Loop
		
		While !Empty(cNumero) .and. (cNumero == &cAlias.D1_SERIORI+&cAlias.D1_NFORI)
			dbSkip()
		EndDo 	
	EndDo
EndIf            

If lQuery
	dbSelectArea("SD1TMP")
	dbCloseArea()
EndIf

// Monta array de subitens para o ListBox de creditos e debitos... 
For nA := 1 To 2
	cDados := If(nA==1,"aValFormaE","aValFormaS")
	cDDown := If(nA==1,"aDDownE","aDDownS")
	For nJ := 1 to Len(&cDados)
		For nI := 1 To (Len(&cDados.[nJ]))
			If !Empty(&cDados.[ nJ, nI, 4 ])
				AAdd(&cDDown.[ nJ ],{"  + " + &cDados.[ nJ, nI, 2 ] +;
				                      Eval( bTab, &cDados.[ nJ, nI, 2 ] ) +;
		    	                      Transform( &cDados.[ nJ, nI, 3 ], cPicture ),;
		        	                  &cDados.[ nJ, nI, 3 ],&cDados.[ nJ, nI, 4 ]} )
		 	Else 
				AAdd(&cDDown.[ nJ ],{"    " + &cDados.[ nJ, nI, 2 ] +;
				                      Eval( bTab, &cDados.[ nJ, nI, 2 ] ) +;
		    	                      Transform( &cDados.[ nJ, nI, 3 ], cPicture ),;
		        	                  &cDados.[ nJ, nI, 3 ]} )	 	
		 	EndIf
		Next nI
	Next nJ
Next nA

//Valoriza o array aCaixaStr...    
aEval(aCaixa,{|x,y| aCaixaStr[y] := Transform(x, cPicture)})

//Calcula o total por moedas...
aEval(aDadosGer,{|x| x[7] := x[4]-x[5]-x[6]})  //+x[3]

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³Kx562Refresh³ Autor ³ Julio Cesar         ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Executa Refresh nos objetos utilizados na consulta          ³±±	
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³LOJC031                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Kx562Refresh(oDlg,cCaixa,cNomeCxa,nTrocoEnt,nTrocoSai,nTotCredito,; 
                      nTotDebito,nSaldFinal,oMovVen,oMovSan,aCaixa,aCaixaStr,;
                      dDataMovto,nOpc,nMoedaCor,nDecs,oTotCre,oTotDeb,oSaldFinal,;
                      oTrocoEnt,oTrocoSai,cArray)
					  
//Desabilita os objetos para evitar erros...
oMovVen:Disable()
oMovSan:Disable()
oMovGer:Disable() 	
oCbx:Disable()
					  
If dDataMovto == Nil
	dDataMovto := dDataBase
Endif

If nMoedaCorAnt != nMoedaCor
	//Limpa o array de totais gerais...    
    aEval(aDadosGer,{|x| x[3]:=x[4]:=x[5]:=x[6]:=x[7]:=0})
                      
	nMoedaCorAnt:= nMoedaCor
	aDadosVen := aDadosVenOri
	aDadosSan := aDadosSanOri
	aDadosVenOri:= Nil
	aDadosSanOri:= Nil
	LJMsgRun(STR0054,,{|| Kx562CxLoc(@aCaixa,@aCaixaStr,cCaixa,dDataMovto,nMoedaCor,nDecs)}) //"Calculando los totales para el caja "
EndIf
	
dbSelectArea("SA6")
dbSetOrder(1) 
MsSeek(xFilial("SA6")+cCaixa,.T.)  
cNomeCxa := Left(SA6->A6_NOME,30)		// Nome do Caixa
                    
// Alimenta Totalizadores / Arrays aDados...
Kx562Dados(aCaixa,aCaixaStr,@nTrocoEnt,@nTrocoSai,@nTotCredito,@nTotDebito,@nSaldFinal,nOpc,cArray,nMoedaCor)

//Habilita os objetos
oMovVen:Enable()
oMovSan:Enable()
oMovGer:Enable() 	
oCbx:Enable()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox/Total Geral por Moeda     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen) 
oMovVen:bLine := {|| {	OemToAnsi(aDadosVen[oMovVen:nAt][1]) } }
oMovSan:SetArray(aDadosSan)
oMovSan:bLine := {|| {	OemToAnsi(aDadosSan[oMovSan:nAt][1]) } }
oMovGer:SetArray(aDadosGer)
//Configura os dados contidos no Array aDadosGer para que os mesmos possam
//ser exibidos no objeto oMovGer...
Kx562BLine(@oMovGer,aDadosGer) 

oDlg:Refresh()
oMovVen:Refresh()                        
oMovSan:Refresh() 	
oMovGer:Refresh() 	
oTotCre:Refresh()
oTotDeb:Refresh()
oTrocoEnt:Refresh()    
oSaldFinal:Refresh()
If ValType(oTrocoSai) == "O"
   oTrocoSai:Refresh()
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³Kx562Dados³ Autor ³ Julio Cesar    	     ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Fun‡„o que alimenta totalizadores por referˆncia e          ³±±
±±³           ³vetores de Dados aDadosVen e aDadosSan a partir de 		     ³±±
±±³           ³aCaixa recebido como parƒmetro.							               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³SIGALOJA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Kx562Dados(aCaixa,aCaixaStr,nTrocoEnt,nTrocoSai,nTotCredito,nTotDebito,;
                    nSaldFinal,nOpcao,cArray,nMoedaCor)

Local nI, cOpcao
Local cPicture := PesqPict("SL1","L1_BASIMP1",14,nMoedaCor)

Private aDadosVenBkp := aClone(aDadosVen) 
Private aDadosSanBkp := aClone(aDadosSan) 
                  
nTrocoEnt := aCaixa[P_TROCOENT] 	// Saldo Inicial
nTrocoSai := aCaixa[P_TROCOSAI]    // Saida de troco 
nOpcao := IIf( nOpcao == NIL, 0, nOpcao )

//Verifica qual foi o opcao selecionada nos Creditos e em seguida 
//limpa o respectivo array...
If nOpcao # 0
	cOpcao := &cArray.[nOpcao,1]
Else
	cOpcao := ""
EndIf	

//Verifica qual foi o opcao selecionada nos Debitos e em seguida 
//limpa o respectivo array...
If cArray == Nil .Or. cArray == "aDadosSan" .Or. cArray == "aDadosSanOri" 
	aDadosSan := {}
	Kx562Nivel( STR0007, cOpcao, aScan(aFormaSai,{|x| x[2]==P_SANG_DINHEIRO})  , aCaixaStr[P_SANG_DINHEIRO  ], aCaixa[P_SANG_DINHEIRO  ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0008, cOpcao, aScan(aFormaSai,{|x| x[2]==P_SANG_CHEQUE  })  , aCaixaStr[P_SANG_CHEQUE    ], aCaixa[P_SANG_CHEQUE    ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0009, cOpcao, aScan(aFormaSai,{|x| x[2]==P_SANG_CARTAO  })  , aCaixaStr[P_SANG_CARTAO    ], aCaixa[P_SANG_CARTAO    ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0015, cOpcao, aScan(aFormaSai,{|x| x[2]==P_SANG_VALE    })  , aCaixaStr[P_SANG_VALE      ], aCaixa[P_SANG_VALE      ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0010, cOpcao, aScan(aFormaSai,{|x| x[2]==P_SANG_CONVENIO})  , aCaixaStr[P_SANG_CONVENIO  ], aCaixa[P_SANG_CONVENIO  ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0012, cOpcao, aScan(aFormaSai,{|x| x[2]==P_SANG_FINANCIADO}), aCaixaStr[P_SANG_FINANCIADO], aCaixa[P_SANG_FINANCIADO],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0028, cOpcao, aScan(aFormaSai,{|x| x[2]==P_SANG_DEBAUTO})   , aCaixaStr[P_SANG_DEBAUTO   ], aCaixa[P_SANG_DEBAUTO   ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0013, cOpcao, aScan(aFormaSai,{|x| x[2]==P_SANG_OUTROS })   , aCaixaStr[P_SANG_OUTROS    ], aCaixa[P_SANG_OUTROS    ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0029, cOpcao, aScan(aFormaSai,{|x| x[2]==P_PAGAMENTOS  })   , aCaixaStr[P_PAGAMENTOS     ], aCaixa[P_PAGAMENTOS     ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0030, cOpcao, aScan(aFormaSai,{|x| x[2]==P_TRANSF_ORIGEM})  , aCaixaStr[P_TRANSF_ORIGEM  ], aCaixa[P_TRANSF_ORIGEM  ],"2",cPicture,nMoedaCor)
	Kx562Nivel( STR0016, cOpcao, aScan(aFormaSai,{|x| x[2]==P_DEVOLUCAO    })  , aCaixaStr[P_DEVOLUCAO      ], aCaixa[P_DEVOLUCAO      ],"2",cPicture,nMoedaCor)
	
	nTotDebito := 	aCaixa[P_SANG_DINHEIRO ] + aCaixa[P_SANG_CHEQUE     ] + ;
					aCaixa[P_SANG_CARTAO   ] + aCaixa[P_SANG_VALE       ] + ;
					aCaixa[P_SANG_CONVENIO ] + aCaixa[P_SANG_FINANCIADO ] + ;
					aCaixa[P_SANG_DEBAUTO  ] + aCaixa[P_PAGAMENTOS      ] + ;
					aCaixa[P_TRANSF_ORIGEM ] + aCaixa[P_DEVOLUCAO       ] + ;
					aCaixa[P_SANG_OUTROS   ]
EndIf

If cArray == Nil .Or. cArray == "aDadosVen" .Or. cArray == "aDadosVenOri"
	aDadosVen := {}
	Kx562Nivel( STR0007, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_DINHEIRO})  , aCaixaStr[P_VEND_DINHEIRO  ], aCaixa[P_VEND_DINHEIRO  ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0008, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_CHEQUE})    , aCaixaStr[P_VEND_CHEQUE    ], aCaixa[P_VEND_CHEQUE    ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0009, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_CARTAO})    , aCaixaStr[P_VEND_CARTAO    ], aCaixa[P_VEND_CARTAO    ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0011, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_VALE})      , aCaixaStr[P_VEND_VALE      ], aCaixa[P_VEND_VALE      ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0010, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_CONVENIO})  , aCaixaStr[P_VEND_CONVENIO  ], aCaixa[P_VEND_CONVENIO  ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0012, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_FINANCIADO}), aCaixaStr[P_VEND_FINANCIADO], aCaixa[P_VEND_FINANCIADO],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0028, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_DEBAUTO})   , aCaixaStr[P_VEND_DEBAUTO   ], aCaixa[P_VEND_DEBAUTO   ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0013, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_OUTROS})    , aCaixaStr[P_VEND_OUTROS    ], aCaixa[P_VEND_OUTROS    ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0032, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_VEND_CREDITO})   , aCaixaStr[P_VEND_CREDITO   ], aCaixa[P_VEND_CREDITO   ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0029, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_TRANSF_DESTINO}) , aCaixaStr[P_TRANSF_DESTINO ], aCaixa[P_TRANSF_DESTINO ],"1",cPicture,nMoedaCor)
	Kx562Nivel( STR0031, cOpcao, aScan(aFormaEnt,{|x| x[2]==P_RECEBIMENTOS})   , aCaixaStr[P_RECEBIMENTOS   ], aCaixa[P_RECEBIMENTOS   ],"1",cPicture,nMoedaCor)
	
	nTotCredito :=	aCaixa[P_VEND_DINHEIRO ] + aCaixa[P_VEND_CHEQUE     ] + ;
					aCaixa[P_VEND_CARTAO   ] + aCaixa[P_VEND_VALE       ] + ;
					aCaixa[P_VEND_CONVENIO ] + aCaixa[P_VEND_FINANCIADO ] + ;
					aCaixa[P_VEND_DEBAUTO  ] + aCaixa[P_VEND_CREDITO    ] + ;
					aCaixa[P_VEND_OUTROS   ] + aCaixa[P_TRANSF_DESTINO  ] + ;
					aCaixa[P_RECEBIMENTOS  ]
EndIf
       
nSaldFinal := nTotCredito - nTotDebito - nTrocoSai  //nTrocoEnt + 
     
//Armazena os arrays originais...
If aDadosVenOri == Nil .And. aDadosSanOri == Nil
	aDadosVenOri := aClone(aDadosVen)
	aDadosSanOri := aClone(aDadosSan)
EndIf

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Kx562Nivel³ Autor ³ Julio Cesar           ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para tratar opcoes disponiveis para Drill-Down      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Kx562Nivel(ExpC1,ExpC2,ExpN1,ExpC3,ExpN2,ExpC4,ExpC5,ExpN3)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = String a ser exibida no ListBox                    ³±±
±±³          ³ ExpC2 = Opcao selecionada com clique duplo                 ³±±
±±³          ³ ExpN1 = Opcao do drill down a ser tratada                  ³±±
±±³          ³ ExpC3 = String com o Valor atualizado da linha do listbox  ³±±
±±³          ³ ExpN2 = Valor atualizado da linha do listbox 			        ³±± 
±±³          ³ ExpC4 = Tipo de Movimento (1->Creditos 2->Debitos          ³±±
±±³          ³ ExpC5 = Picture para formatacao dos valores   			        ³±±
±±³          ³ ExpN3 = Moeda Corrente da consulta           			        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ LOJC031                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Kx562Nivel(cString, cDblClick, nOpDrill, cValor, nValor, cTipMov,;
                    cPicture, nMoedaCor)

Local nI, cSinal, cStrAux, nPos
Local bTab     := {|x| Space(20 - Len(x))} // Espacos para alinhar a direita o valor no ListBox
Local bTab1    := {|x| Space(14 - Len(x))} // Espacos para alinhar a direita o valor no ListBox
Local nJ       := 0
                                                                  
Private cDados   := If(cTipMov=="1","aDadosVen","aDadosSan")
Private cDadosBkp:= If(cTipMov=="1","aDadosVenBkp","aDadosSanBkp")
Private cDDown   := If(cTipMov=="1","aDDownE","aDDownS") 

// Se a string passada estiver contida na opcao que foi selecionada com DblClick no ListBox
If cString $ cDblClick
	// Abre os subitens do item do ListBox se houverem
	If (nOpDrill > 0) .And. (At("+",cDblClick) > 0) .And. (Len(&cDDown.[nOpDrill]) > 0)
		AAdd( &cDados., {"- " + cString + Eval( bTab, cString ), nValor } )
		For nI := 1 To (Len(&cDDown.[nOpDrill]))
			AAdd(&cDados., aClone(&cDDown.[nOpDrill, nI]))
		Next nI	
	Else                                              
		// Se nao houverem subitens, reapresenta o item e muda apenas o sinal.
		If At("+",cDblClick) > 0 .And. (nValor > 0)
			cSinal := "-"
		ElseIf At("-",cDblClick) > 0 .And.(nValor > 0)		                                  
			cSinal := "+"
		Else
			cSinal := " "		
		EndIf
		AAdd(&cDados.,{cSinal+" "+cString+Eval(bTab,cString)+cValor,nValor})
	EndIf
Else                                               
	// Se estiver aberto, reimprime os subitens
	nPos := aScan(&cDadosBkp.,{|x| Trim(cString) $ Trim(x[1])})
	If (nOpDrill > 0) .And. (nPos > 0) .And. (At("-",&cDadosBkp.[nPos][1]) > 0) .And.;
	   (Len(&cDDown.[nOpDrill]) > 0)
		// Apenas mantem o que estava anteriormente no ListBox
		AAdd(&cDados.,{"- "+cString+Eval(bTab,cString), nValor})
		For nI := 1 to Len( &cDDown.[nOpDrill] )
			cStrAux := SubStr(&cDDown.[nOpDrill, nI, 1],4,At(Trim(Transform(&cDDown.[nOpDrill, nI, 2],cPicture,nMoedaCor)),&cDDown.[nOpDrill, nI, 1])-1)
			If (nPos := aScan(&cDadosBkp.,{|x| Trim(cStrAux) $ Trim(x[1])})) > 0
				AAdd( &cDados., aClone(&cDDown.[nOpDrill, nI]) )
				If (At("+",&cDadosBkp.[nPos][1]) > 0 .And. (Trim(cDblClick) == Trim(&cDadosBkp.[nPos][1]))) .Or.;
				   (At("-",&cDadosBkp.[nPos][1]) > 0 .And. (Trim(cDblClick) <> Trim(&cDadosBkp.[nPos][1])))		
					&cDados.[Len(&cDados.)][1] := "  -"+cStrAux
					For nJ := 1 To Len(&cDDown.[nOpDrill,nI,3])
						AAdd(&cDados.,{"        "+&cDDown.[nOpDrill,nI,3,nJ,2] +;
										Eval(bTab1,&cDDown.[nOpDrill,nI,3,nJ,2])+;
						                Transform(&cDDown.[nOpDrill,nI,3,nJ,3], cPicture ),;
						                &cDDown.[nOpDrill,nI,3,nJ,3]})	 					
					Next nJ
				EndIf
			Else                                               
				AAdd(&cDados.,aClone(&cDDown.[nOpDrill, nI]))		
			EndIf	
		Next nI	
	Else	
		// Apenas mantem o que estava anteriormente no ListBox
		AAdd(&cDados.,{If(nValor>0,"+ ","  ")+cString+Eval(bTab, cString)+cValor, nValor})
	EndIf
EndIf		

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³Kx562TotFormas³ Autor ³ Julio Cesar    	     ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Cria os arrays que serao utilizados na contabilizacao do total  ³±±
±±³           ³de creditos e debitos. A totalizacao e feita por forma de pgto.,³±± 
±±³           ³administradora financeira e moeda.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³LOJC031                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Kx562TotFormas(cTipMov,lAdm,nForma,nValor,cMoeda,nMoeda,;
                               nMoedaCor,nDecs,dDataMovto)

Local nPos, nPosM
Local cAdmCart    := ""           

Private cArrayGen := If(cTipMov=="1","aValFormaE","aValFormaS")

If Empty(cMoeda) .Or. cMoeda == "0"
   cMoeda  := "1"
EndIf
If lAdm
  	cAdmCart := RTrim(Left(SAE->AE_DESC, 20))
	nPos     := aScan(&cArrayGen.[nForma], {|x| x[1] == cCodAdm})
	If nPos # 0
		&cArrayGen.[nForma,nPos,3] += Round(xMoeda(nValor, nMoeda, nMoedaCor, dDataMovto, nDecs+1), nDecs)
		nPosM := aScan(&cArrayGen.[nForma,nPos,4],{|x| Trim(x[1]) == cMoeda})
	    If nPosM # 0 
	    	&cArrayGen.[nForma,nPos,4,nPosM,3] += Round(nValor,nDecs)
	    Else
			AAdd(&cArrayGen.[nForma][nPos][4],{cMoeda,SuperGetMV("MV_MOEDA"+cMoeda),Round(nValor,nDecs)})			    	
		EndIf	    	
	Else
		AAdd( &cArrayGen.[nForma], { cCodAdm, cAdmCart,Round(xMoeda(nValor, nMoeda, nMoedaCor, dDataMovto, nDecs+1), nDecs ),{}} )
		AAdd( &cArrayGen.[nForma][Len(&cArrayGen.[nForma])][4],{cMoeda, SuperGetMV("MV_MOEDA"+cMoeda),Round(nValor,nDecs)})
	EndIf			
Else
	nPos := aScan(&cArrayGen.[nForma], {|x| x[1] == cMoeda})
	If nPos # 0
		&cArrayGen.[nForma,nPos,3] += Round(nValor,nDecs)
	Else
		AAdd(&cArrayGen.[nForma],{cMoeda,SuperGetMV("MV_MOEDA"+cMoeda),Round(nValor,nDecs),{}})
	EndIf			
EndIf

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³Kx562BLine³ Autor ³ Julio Cesar    	     ³ Data ³ 14/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Formata os dados do array aDadosGer para exibicao no objeto ³±±
±±³           ³oMovGer e cria o bloco de comando.                 		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³LOJC031                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
           
Static Function Kx562BLine(oMovGer,aDadosGer)

Local nI   := 0
Local cExp := ""
          
For nI := 2 To 7          
	If (nI <> 6) .Or. ((nI == 6) .And. SuperGetMV("MV_LJTRLOC",,.F.))
		If ValType(aDadosGer[Len(aDadosGer)][nI]) == "N"
			cExp := cExp+If(nI==2,'{','')+'OemToAnsi(Transform(aDadosGer[oMovGer:nAt]['+Str(nI,1)+'],aDadosGer[oMovGer:nAt][8],aDadosGer[oMovGer:nAt][1]))'+;
			        If(nI==7,'}',',')
		Else
			cExp := cExp+If(nI==2,'{','')+'OemToAnsi(aDadosGer[oMovGer:nAt][2])'+If(nI==7,'}',',')
		EndIf
	EndIf
Next nI

oMovGer:bLine := {|| &cExp}

Return(Nil)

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
Static Function AjustaSX1

Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

Local cPerg      := "KEX561"

AAdd(aHelpPor,"Data Inicial para pesquisa")
AAdd(aHelpPor,"dos movimentos.")
AAdd(aHelpEng,"Initia Date for find of")
AAdd(aHelpEng,"movements.")
AAdd(aHelpSpa,"Fecha Inicial para la busca")
AAdd(aHelpSpa,"de los movimentos.")
PutSx1(cPerg,"01","De Data           ?","De Fecha          ?","From Date         ?","mv_ch1","D",08,0,0,"G","",  "","","","mv_par01","","","","01/01/2003","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,"Data Final para pesquisa")
AAdd(aHelpPor,"dos movimentos.")
AAdd(aHelpEng,"Final Date for find of")
AAdd(aHelpEng,"movements.")
AAdd(aHelpSpa,"Fecha Final para la busca")
AAdd(aHelpSpa,"de los movimentos.")
PutSx1(cPerg,"02","Ate Data          ?","Hasta Fecha       ?","To Date           ?","mv_ch2","D",08,0,0,"G","",  "","","","mv_par02","","","","31/12/2003","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,"Caixa Inicial para pesquisa")
AAdd(aHelpPor,"dos movimentos.")
AAdd(aHelpEng,"Initial Cashier for find of")
AAdd(aHelpEng,"movements.")
AAdd(aHelpSpa,"Caja Final para busca de")
AAdd(aHelpSpa,"los movimentos.")
PutSx1(cPerg,"03","De Caixa          ?","De Caja           ?","From Cash         ?","mv_ch3","C",03,0,1,"G","","A62","","","mv_par03","","","",          "","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,"Caixa Final para pesquisa")
AAdd(aHelpPor,"dos movimentos.")
AAdd(aHelpEng,"Final Cashier for find of")
AAdd(aHelpEng,"movements.")
AAdd(aHelpSpa,"Caja Final para busca de")
AAdd(aHelpSpa,"los movimentos.")
PutSx1(cPerg,"04","Ate Caixa         ?","Hasta Caja        ?","To Cash           ?","mv_ch4","C",03,0,1,"G","","A62","","","mv_par04","","","",       "ZZZ","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,"Filial Inicial para pesquisa")
AAdd(aHelpPor,"dos movimentos.")
AAdd(aHelpEng,"Initial Branch for find of")
AAdd(aHelpEng,"movements.")
AAdd(aHelpSpa,"Sucursal Inicial para busca de")
AAdd(aHelpSpa,"los movimentos.")
PutSx1(cPerg,"05","De Filial         ?","De Sucursal       ?","From Branch       ?","mv_ch5","C",02,0,1,"G","",  "","","","mv_par05","","","",          "","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}

AAdd(aHelpPor,"Filial Final para pesquisa")
AAdd(aHelpPor,"dos movimentos.")
AAdd(aHelpEng,"Final Branch for find of")
AAdd(aHelpEng,"movements.")
AAdd(aHelpSpa,"Sucursal Final para busca de")
AAdd(aHelpSpa,"los movimentos.")
PutSx1(cPerg,"06","Ate Filial        ?","Hasta Sucursal    ?","To Branch         ?","mv_ch6","C",02,0,1,"G","",  "","","","mv_par06","","","",        "ZZ","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

Return(NIL)                                   
     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Kx562MQuery()³Autor ³ Julio Cesar          ³Data³ 04/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta a query conforme o parametro informado.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Arquivo para o qual vai ser montada a query        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³LOJC031                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Kx562MQuery(cArq)

Local cImpsLoc := ""
Local aAreaAtu := GetArea()
Local aAreaSx3 := {}
Local aStru    := {}
Local nI       := 0

cQuery := ""
If cArq == "SE5"    
	cQuery := "SELECT SE5.E5_DATA, SE5.E5_VALOR, SE5.E5_BANCO, SE5.E5_AGENCIA, SE5.E5_CONTA, SE5.E5_PREFIXO,"
	cQuery += " SE5.E5_NUMERO, SE5.E5_PARCELA, SE5.E5_TIPO, SE5.E5_TIPODOC, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_SEQ,"
	cQuery += " SE5.E5_VENCTO, SE5.E5_MOEDA, SE5.E5_RECPAG, SE5.E5_NATUREZ, SE5.E5_HISTOR"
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
	cQuery += " AND (SE5.E5_SITUACA <> 'C' OR SE5.E5_MOEDA <> 'ES')"
	cQuery += " AND SE5.E5_TIPODOC <> 'LJ'"
	cQuery += " AND SE5.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'SE5TMP', .F., .T.)
ElseIf cArq == "SL1"
	cQuery := "SELECT SL1.L1_NUM, SL1.L1_MOEDA, SL1.L1_CONDPG, SL1.L1_FORMPG, SL1.L1_TXMOEDA, SL1.L1_DINHEIR, SL1.L1_CHEQUES,"
	cQuery += " SL1.L1_CARTAO, SL1.L1_VALES, SL1.L1_CONVENI, SL1.L1_FINANC, SL1.L1_VLRDEBI, SL1.L1_CREDITO, SL1.L1_OUTROS, SL1.L1_DOC, SL1.L1_SERIE"
	cQuery += " FROM " + RetSQLName("SL1") + " SL1"
	If lUsaParam
		cQuery += " WHERE SL1.L1_FILIAL BETWEEN '" + cDeFilSL1 + "' AND '" + cAteFilSL1 + "'"
		cQuery += " AND SL1.L1_EMISNF BETWEEN '" + DToS(MV_PAR01) + "' AND '" + DToS(MV_PAR02) + "'"
		cQuery += " AND SL1.L1_OPERADO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	Else
		cQuery += " WHERE SL1.L1_FILIAL = '" + xFilial("SL1") + "'"
		cQuery += " AND SL1.L1_EMISNF = '" + DToS(dDataMovto) + "'"
		cQuery += " AND SL1.L1_OPERADO = '" + cCaixa + "'"         
	EndIf
	If SL1->(FieldPos("L1_DOCPED")) > 0
		cQuery += " AND (SL1.L1_TIPO <> '' OR (SL1.L1_TIPO = 'P' AND SL1.L1_DOCPED <> '') OR (SL1.L1_TIPO = 'V' AND SL1.L1_DOC <> ''))"
	Else
		cQuery += " AND SL1.L1_DOC<>''"
	EndIf     
    cQuery += " AND SL1.L1_CONDPG <> 'LAY' AND SL1.L1_FORMPG NOT IN ('NF')"
	cQuery += " AND SL1.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'SL1TMP', .F., .T.)
ElseIf cArq == "SE1"
//	cQuery := "SELECT SE1.E1_SALDO, SE1.E1_MOEDA, SE1.E1_VALOR"
    cQuery := "SELECT SE1.E1_FILIAL, SE1.E1_MSFIL, SE1.E1_EMISSAO, SE1.E1_PORTADO, SE1.E1_ORIGEM, SE1.E1_TIPO,"
	cQuery += "SE1.E1_VALOR, SE1.E1_VLRREAL, SE1.E1_CLIENTE,SE1.E1_LOJA, SE1.E1_MOEDA, SE1.E1_SALDO "     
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
//	cQuery += " AND SE1.E1_SALDO > 0"
//	cQuery += " AND SE1.E1_TIPO = '"+MV_CRNEG+"'"
	cQuery += " AND (SE1.E1_ORIGEM = 'LOJA020' OR SE1.E1_ORIGEM = 'LOJA021' OR SE1.E1_ORIGEM = 'KEXA020' OR SE1.E1_ORIGEM = 'KEXA170') "
	cQuery += " AND SE1.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'SE1TMP', .F., .T.)
ElseIf cArq == "SD1"
	dbSelectArea("SX3")
	aAreaSx3 := GetArea()
	dbSetOrder(2)
	MsSeek("D1_VALIMP", .T.)
    While !Eof() .And. "D1_VALIMP" $ Trim(X3_CAMPO)
		cImpsLoc += "SD1."+Trim(X3_CAMPO)+", "
		dbSkip()
	End   
	cImpsLoc := SubStr(cImpsLoc,1,Len(cImpsLoc)-2)
	RestArea(aAreaSx3)
	RestArea(aAreaAtu)  
	
	cQuery := "SELECT SD1.D1_DOC, SD1.D1_SERIE, SD1.D1_FORNECE, SD1.D1_LOJA, SD1.D1_TES, SD1.D1_TOTAL, "
	cQuery += cImpsLoc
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
EndIf
                        
//Seleciona a area recem criada...
dbSelectArea(cArq+"TMP")
dbGoTop()
       
//Acerta os campos conforme o seu tipo...           
aStru  := &cArq.->(dbStruct())           
           
For nI := 1 To Len(aStru)
	If aStru[nI][2] != "C" .And. FieldPos(aStru[nI][1]) != 0
		TCSetField(cArq+"TMP", aStru[nI][1], aStru[nI][2], aStru[nI][3], aStru[nI][4])
	EndIf
Next nI

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Kx562Sair    ³Autor ³ Julio Cesar          ³Data³ 22/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Limpa as variaveis de memoria static e finaliza a rotina   ³±±
±±³          ³ de consulta de saldo de caixa.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Kx562Sair(oDlg)
            
//"Limpa" as variaveis de memoria static...
nMoedaCorAnt := Nil
aDadosVenOri := Nil
aDadosSanOri := Nil
//Fecha tela de consulta de saldo de caixa...
oDlg:End()

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ LJ030Imp ³ Autor ³ Elaine F. T. Beraldo  ³ Data ³ 29/07/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do Fechamento do Caixa    						     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ LJ030Imp(<aCaixa>)					             		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj030Imp(aCaixa,nMoedaCor)

LOCAL cDesc1 := "Esta opcao permite que seja impresso o Fechamento de Caixa"
LOCAL cDesc2 := "da data corrente."
LOCAL cDesc3 := ""
LOCAL cString:= "SL1"
PRIVATE cNomeProg := "LOJCA030"
PRIVATE cTitulo   := "Fechamento de Caixa"
PRIVATE aReturn   := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 } // Zebrado / Administracao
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


RptStatus({|lEnd| KMexResCj(@lEnd,wnRel,cString,aCaixa,nMoedaCor)},cTitulo)

Return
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
STATIC FUNCTION KMexResCj(lEnd,WnRel,cString,aCaixa,nMoedaCor)

	    LOCAL aMexPgCC      := {}
	    LOCAL aVendas       := {}
	    LOCAL nTotPgCC      := 0
	    LOCAL nTotVenda     := 0 
	    LOCAL nVendaLiq     := 0
	    LOCAL nTotIngressos := 0 
	    LOCAL nSaldInicial  := 0
	    LOCAL nVuelto       := 0
      LOCAL nAux          := 0
		  Local nTroco := aCaixa[P_TROCOENT]
		
       // levanta os pagamentos de conta corrente
			//KMEXPagos(dDataMovto,SA6->A6_COD,@aMexPgCC,nMoedaCor)
			KMEXPagos(mv_par05, mv_par06, mv_par01, mv_par02, mv_par03, mv_par04, @aMexPgCC, nMoedaCor)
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
			 //AADD(aVendas,{"NCC",KMexVNcc(dDataMovto,SA6->A6_COD,nMoedaCor)})
  		 AADD(aVendas,{"NCC",KMEXVNcc(mv_par05, mv_par06, mv_par01, mv_par02, mv_par03, mv_par04, @aMexPgCC, nMoedaCor) })
       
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
       @ 02,00 Psay "| "+STR0062 //  Empresa :"
       @ 02,12 Psay SM0->M0_NOMECOM
       @ 02,70 Psay "|"
       @ 03,00 Psay "|---------------------------------------------------------------------|"
       @ 04,00 Psay STR0063 //Cierre de Caja
       @ 05,00 Psay "|---------------------------------------------------------------------|"
       @ 06,00 Psay "| "+STR0055+mv_par03 //De Caja
//       @ 06,11 Psay SA6->A6_COD+"/"+SA6->A6_AGENCIA+"-"+SA6->A6_NOME
			 @ 06,35 PSay STR0056+mv_par04 //A caja
       @ 06,70 Psay "|"			 
			 @ 07,00 PSay "| "+STR0057+Right(DtoS(mv_par01),2)+"/"+Substr(DtoS(mv_par01),5,2)+"/"+Left(DtoS(mv_par01),4) //De Fehca
			 @ 07,35 PSay STR0058+Right(DtoS(mv_par02),2)+"/"+Substr(DtoS(mv_par02),5,2)+"/"+Left(DtoS(mv_par02),4) //a Fecha
			 @ 07,70 PSay "|"
			 @ 08,00 PSay "| "+STR0059+mv_par05 //De Sucursal
			 @ 08,35 PSay STR0060+mv_par06 //A Sucursal
			 @ 08,70 PSay "|"
       @ 09,00 PSay "|"+Replicate("-",69)+"|"
			 @ 10,00 PSay "|"+Space(69)+"|"
       @ 11,00 Psay "| "+STR0082 // Saldo Inicial .................................."
       @ 11,51 Psay nSaldInicial picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 11,70 Psay "|"
       @ 12,00 Psay "|                                                                     |"
       @ 13,00 Psay "|---------------------------------------------------------------------|"
       @ 14,00 Psay "|                                                                     |"
       @ 15,00 Psay "| "+STR0064 //FONDO DE CAJA .................................."
       @ 15,51 Psay nTroco picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 15,70 Psay "|"
       @ 16,00 Psay STR0065 //PAGOS CUENTA CORRIENTE.........................."
       @ 16,51 Psay nTotPgCC picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 16,70 Psay "|"
       @ 17,00 Psay "|---------------------------------------------------------------------|"
       @ 18,00 Psay "|                                                                     |"
       @ 19,00 Psay STR0066 //V E N T A S   .................................."
       @ 19,51 Psay nTotVenda picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 19,70 Psay "|"
       @ 20,00 Psay "|                                                                     |"
       @ 21,00 Psay STR0067 // EFECTIVO      .................................."
       @ 21,51 Psay KMexBusca(aVendas,"$") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 21,70 Psay "|"
       @ 22,00 Psay STR0068 //Cheques       .................................."
       @ 22,51 Psay KMexBusca(aVendas,"CH") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 22,70 Psay "|"
       @ 23,00 Psay STR0069 //Tarjetas de Credito ............................"
       @ 23,51 Psay KMexBusca(aVendas,"CC") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 23,70 Psay "|"
       @ 24,00 Psay STR0070 //Tarjetas de Debito .... ........................"
       @ 24,51 Psay KMexBusca(aVendas,"CD") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 24,70 Psay "|"
       @ 25,00 Psay STR0071 //Vales .........................................."
       @ 25,51 Psay KMexBusca(aVendas,"VA") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 25,70 Psay "|"
       @ 26,00 Psay STR0072 // Financiado......................................"
       @ 26,51 Psay KMexBusca(aVendas,"FI") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 26,70 Psay "|"
       @ 27,00 Psay STR0073 //Convenios ......................................"
       @ 27,51 Psay KMexBusca(aVendas,"CO") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 27,70 Psay "|"
       @ 28,00 Psay STR0074 //NCC (Credito del Cliente)......................."
       @ 28,51 Psay KMexBusca(aVendas,"NCC") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 28,70 Psay "|"
       @ 29,00 Psay STR0075 //CUENTA CORRIENTE ..............................."
       @ 29,51 Psay KMexBusca(aVendas,"C/C") picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 29,70 Psay "|"
       @ 30,00 Psay "|---------------------------------------------------------------------|"
       @ 31,00 Psay "|                                                                     |"
       @ 32,00 Psay STR0076 //D E V O L U C I O N E S ........................"
       @ 32,51 Psay aCaixa[P_DEVOLUCAO] picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 32,70 Psay "|"
       @ 33,00 Psay "|                                                                     |"
       @ 34,00 Psay STR0077 //Devoluciones ..................................."
       @ 34,51 Psay aCaixa[P_DEVOLUCAO] picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 34,70 Psay "|"
       @ 35,00 Psay "|---------------------------------------------------------------------|"
       @ 36,00 Psay "|                                                                     |"
       @ 37,00 Psay STR0080 //V U E L T O S .................................."
       @ 37,51 Psay nVuelto             picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 37,70 Psay "|"
       @ 38,00 Psay "|                                                                     |"
       @ 39,00 Psay STR0083 //Vueltos ........................................"
       @ 39,51 Psay nVuelto             picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 39,70 Psay "|"
       @ 40,00 Psay "|---------------------------------------------------------------------|"
       @ 41,00 Psay "|                                                                     |"
       @ 42,00 Psay STR0078 //VENTA TOTAL ...................................."
       @ 42,51 Psay nVendaLiq picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
       @ 42,70 Psay "|"
       @ 43,00 Psay "|                                                                     |"
       @ 44,00 Psay "|---------------------------------------------------------------------|"
       @ 45,00 Psay "|                                                                     |"
       @ 46,00 Psay STR0079 //TOTAL DE INGRESOS .............................."
       @ 46,51 Psay nTotIgresso picture PesqPict("SL1","L1_VLRTOT",_PICTURE,nMoeda) //'@E 999,999,999,999.99'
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
±±³Parametros ³ cFilialDE  - Filial inicial que devera ser considerada     ³±±
±±³           ³ cFilialATE - Filial final que devera ser considerada       ³±±
±±³           ³ dDataDE    - Data inicial do resumo do caixa               ³±±
±±³           ³ dDataATE   - Data final do resumo do caixa                 ³±±
±±³           ³ cCaixaDE   - Codigo inicial do caixa                       ³±±
±±³           ³ cCaixaATE  - Codigo final do caixa                         ³±±
±±³           ³ aMexPagos - Matriz que armazenara pagos por forma de pagto ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                       M O D I F I C A C O E S                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA     |      AUTOR      |                HISTORICO                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 06/10/2004 | Daniel Possebon | Inclusao de novos parametros na chamada ³±±
±±³            |                 | da funcao para atender as novas regras. ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 06/10/2004 | Daniel Possebon | Inclusao de rotina para tratamento de BD³±±
±±³            |                 | TOPCONNECT atraves de query.            ³±±   
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION KMEXPagos(cFilialDE, cFilialATE, dDataDE, dDataATE, cCaixaDE, cCaixaATE, aMexPagos, nMoedaCor)
LOCAL cDocPag := ""
LOCAL cOldDoc := "XXXXXX-XX"
LOCAL nAux    := 0
LOCAL nPos    := 0
LOCAL aPgtos  := {}
Local nMoeda := nMoedaCor
Local cQuery := ""

aMexPagos := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procurar todos os registros do intervalo de datas que foram gerados pela ³
//³rotina de pagamentos de conta corrente.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	cQuery := "SELECT DISTINCT "
	cQuery += "SE1.E1_MSFIL, "	
	cQuery += "SE1.E1_TIPO, "
	cQuery += "SE1.E1_VLRREAL, "
	cQuery += "SE1.E1_VALOR "
	cQuery += "FROM " + RetSQLName("SE5") + " SE5, "+RetSQLName("SE1")+" SE1 "
	cQuery += "WHERE "
	cQuery += "SE5.E5_MSFIL BETWEEN '"+cFilialDE    +"' AND '"+cFilialATE    +"' AND "
	cQuery += "SE5.E5_DATA   BETWEEN '"+DtoS(dDataDE)+"' AND '"+DtoS(dDataATE)+"' AND "
	cQuery += "SUBSTRING(SE5.E5_DOCUMEN,12,4) = 'CORR' AND "
	cQuery += "SE1.E1_MSFIL = SE5.E5_MSFIL AND "
	cQuery += "SE1.E1_PREFIXO = '   ' AND "
	cQuery += "SE1.E1_NUM = SUBSTRING(SE5.E5_DOCUMEN,01,6) AND "
	cQuery += "SE1.E1_TIPO <> 'NCC' AND "
	cQuery += "SE1.E1_PORTADO BETWEEN '"+cCaixaDE+"' AND '"+cCaixaATE+"' AND "
	cQuery += "SE1.D_E_L_E_T_ <> '*' AND "
	cQuery += "SE5.D_E_L_E_T_ <> '*'"
	
	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery),'QRY',.F.,.T.)
	
	DbSelectArea("QRY")
	While !EOF()
		AADD(aPgtos,{QRY->E1_TIPO , xMoeda(IIF(QRY->E1_VLRREAL>0, QRY->E1_VLRREAL, QRY->E1_VALOR), nMoeda, 1, dDataBase,2) })
		DbSkip()
	EndDO
	DbCloseArea("QRY")
#ELSE
	dbSelectArea("SE5")
	DbSetOrder(1)
	SE5->(MsSeek(xFilial("SE5")+DtoS(dDataDE),.T.))
	WHILE !SE5->(Eof()) .And. (SE5->E5_DATA >= dDataDE .And. SE5->E5_DATA <= dDataATE)

		If	!(SE5->E5_MSFIL >= cFilialDE .And. SE5->E5_MSFIL <= cFilialATE)
			SE5->(DbSkip())
			Loop
		EndIf
		
		
		// se foi gerado pela rotina de conta corrente
		IF SE5->(SUBS(E5_DOCUMEN,12,4)) == "CORR"
			cDocPag := SE5->(SUBS(E5_DOCUMEN,1,6))+SE5->E5_MSFIL
			// evitar levantar as mesmas informacoes para o mesmo pagamento de conta corrente
			// porque podem existir <n> titulos pagos em um unico pagto de conta corrente.
			IF cOldDoc <> cDocPag
				cOldDoc := cDocPag
				// procura o documento gerado no SE1 que indica o total do pagamento de conta corrente
				dbSelectArea("SE1")
				DbOrderNickName("KEXSE110")
				SE1-> (MsSeek(SE5->E5_MSFIL+Space(03)+SubStr(cDocPag,1,6),.T.))
				While !SE1->(Eof()) 																										.And.;
					(SE1->E1_MSFIL >= cFilialDE .And. SE1->E1_MSFIL <= cFilialATE) .And.;
					SE1->E1_PREFIXO == Space(03) 																			.And.;
					SE1->E1_NUM == SubStr(cDocPag,1,6)
					
					IF SE1->E1_TIPO == "NCC" // Ignora o registro da NCC gerada
						SE1->(DBSKIP())
						LOOP
					ENDIF
					//			      			IF SE1->E1_PORTADO <> cMexBco // Ignora se nao foi pago no caixa correto
					If SE1->E1_PORTADO < cCaixaDE .Or. SE1->E1_PORTADO > cCaixaATE
						SE1->(DBSKIP())
						LOOP
					ENDIF
					// adiciona o pagamento na matriz
					//Alterado para considerar o valor real do titulo ao inves do valor, isto por causa
					//dos titulos de administradoras que podem ter taxa, verificado tambem se o valor real nao
					//esta em branco para eventuais problemas de gravacao do SE1.
					AADD(aPgtos,{SE1->E1_TIPO , xMoeda(IIF(SE1->E1_VLRREAL>0,SE1->E1_VLRREAL,SE1->E1_VALOR),nMoeda,1,dDataBase,2) })
					SE1->(DBSKIP())
				ENDDO
			ENDIF
		ENDIF
		SE5->(DBSKIP())
	ENDDO
#ENDIF

//Individualiza por forma de pagamento, os pagtos de conta corrente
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
±±³Parametros ³ cFilialDE  - Filial inicial que devera ser considerada     ³±±
±±³           ³ cFilialATE - Filial final que devera ser considerada       ³±±
±±³           ³ dDataDE    - Data inicial do resumo do caixa               ³±±
±±³           ³ dDataATE   - Data final do resumo do caixa                 ³±±
±±³           ³ cCaixaDE   - Codigo inicial do caixa                       ³±±
±±³           ³ cCaixaATE  - Codigo final do caixa                         ³±±
±±³           ³ aMexPagos - Matriz que armazenara pagos por forma de pagto ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                       M O D I F I C A C O E S                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA     |      AUTOR      |                HISTORICO                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 06/10/2004 | Daniel Possebon | Inclusao de novos parametros na chamada ³±±
±±³            |                 | da funcao para atender as novas regras. ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 06/10/2004 | Daniel Possebon | Inclusao de rotina para tratamento de BD³±±
±±³            |                 | TOPCONNECT atraves de query.            ³±±   
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION KMEXVNcc(cFilialDE, cFilialATE, dDataDE, dDataATE, cCaixaDE, cCaixaATE, aMexPagos, nMoedaCor)
LOCAL nResp      := 0
LOCAL cDocumento := ""
Local cQuery 		 := ""

#IFDEF TOP
	cQuery := "SELECT "
	cQuery += "SE1.E1_VALOR, "
	cQuery += "SE1.E1_NUMNOTA "
	cQuery += "FROM "+RetSQLName("SE1")+"  SE1 "
	cQuery += "WHERE "
	cQuery += "SE1.E1_MSFIL  BETWEEN '"+cFilialDE+"' AND '"+cFilialATE+"' AND "
	cQuery += "SE1.E1_EMISSAO BETWEEN '"+DtoS(dDataDE)+"' AND '"+DtoS(dDataATE)+"' AND "
	cQuery += "RTRIM(SE1.E1_TIPO) = 'CR' AND "
	cQuery += "SE1.E1_PORTADO BETWEEN '"+cCaixaDE+"' AND '"+cCaixaATE+"' AND "
	cQuery += "D_E_L_E_T_ <> '*'"
	
	//		 If "ORACLE" $ Upper(TCGetDB()) ; como estou usando o ChangeQuery, ele traduz
	
	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T., "TOPCONN", TcGenQry(,,cQuery),'QRY',.F.,.T.)
	
	DbSelectArea("QRY")
	While !EOF()
		If !Empty(QRY->E1_NUMNOTA)
			nResp += xMoeda(QRY->E1_VALOR,nMoeda,1,dDataBase,2)
		EndIF
		DbSkip()
	EndDO
	DbCloseArea("QRY")
#ELSE
	dbSelectArea("SE1")
	DbSetOrder(6)
	SE1->(MsSeek(xFilial("SE1")+DtoS(dDataDE),.T.))
	While !SE1->(Eof()) .And. SE1->E1_EMISSAO >= dDataDE .And. SE1->E1_EMISSAO  <= dDataATE
	
		If !(SE1->E1_MSFIL  >= cFilialDE .And. SE1->E1_MSFIL <= cFilialATE)
			SE1->(DbSkip())
			Loop
		EndIf

		
		//If Alltrim(SE1->E1_TIPO) <> "CR" .Or. SE1->E1_PORTADO <> cMexBco .Or. Empty(SE1->E1_NUMNOTA)
		If Alltrim(SE1->E1_TIPO) != "CR" .Or. Empty(SE1->E1_NUMNOTA) .Or.;
			(SE1->E1_PORTADO < cCaixaDE .Or. SE1->E1_PORTADO > cCaixaATE)
			
			SE1->(DBSKIP())
			LOOP
		EndIf
		nResp += xMoeda(SE1->E1_VALOR,nMoeda,1,dDataBase,2)
		SE1->(DBSKIP())
	EndDO
#ENDIF

RETURN(nResp)