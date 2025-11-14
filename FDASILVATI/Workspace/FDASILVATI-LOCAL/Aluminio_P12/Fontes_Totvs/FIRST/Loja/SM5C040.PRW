#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM5C040.CH" 
#INCLUDE "SDIC.CH"

#DEFINE P_TROCO            1
#DEFINE P_SANG_DINHEIRO    2
#DEFINE P_SANG_CHEQUE      3
#DEFINE P_SANG_CARTAO      4
#DEFINE P_SANG_VALE        5
#DEFINE P_SANG_CONVENIO    6
#DEFINE P_SANG_FINANCIADO  7
#DEFINE P_SANG_DEBAUTO     8
#DEFINE P_SANG_OUTROS      9
#DEFINE P_VEND_DINHEIRO   10
#DEFINE P_VEND_CHEQUE     11
#DEFINE P_VEND_CARTAO     12
#DEFINE P_VEND_VALE       13
#DEFINE P_VEND_CONVENIO   14
#DEFINE P_VEND_FINANCIADO 15
#DEFINE P_VEND_DEBAUTO    16
#DEFINE P_VEND_OUTROS     17
#DEFINE P_MAXDEFINE       18

Static oSaldFinal, oTotCre, oTotDeb, oTroco                               

//Obs: Codigo construido com base no LOJC030
//     do antigo SIGALOJA

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ SM5C040	³ Autor ³ Marcelo Custodio      ³ Data ³ 20/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Resumo do Caixa                           					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 									              				        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³  SM5C040 - First Loja 								              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      

Function SM5C040()    
Local oDlg
Local oFnt
Local oFnt2
Local oFnt3
Local oGroup      
Local aPerg := {}
Local cPerg := "M5C040"

Private aCaixa
Private nTroco
Private nTotCredito
Private nTotDebito
Private nSaldFinal
Private oMovVen
Private oMovSan      
Private aDadosVen := {{"",0}}, aDadosSan := {{"",0}} // Arrays - 1)Descricao 2)Valor 3)Qtde Finalizações
Private aSinal  	:= { "+", "+", "+", "+", "+", "+", "+" }		
Private aDDown  	:= Array( 8 ) // Contem o 2o. nivel das opcoes: Cartao de Credito, Vales, Convenio, Financiado, Cartao de Debito e Devolucao
Private aContFina := {0,0,0,0,0,0,0} // Contadores utilizados nos tipos de finalizações 
      
/*
// aContFina
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³1 - CC - CARTAO DE CREDITO   ³
//³2 - VA - VALES               ³
//³3 - CO - CONVENIO            ³
//³4 - FI - FINANCIADO          ³
//³5 - CD - CARTAO DE DEBITO    ³
//³6 - CH - CHEQUE              ³
//³7 - OU - OUTROS              ³        
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/           
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica permissao do usuario³
//³relacionada aos relatorios   ³
//³gerenciais                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if GetUserID() != "000000" .and. !LJProFile(9)
	MsgStop(OemToAnsi(STR0070) +" "+ AllTrim(cUsuario()) +" "+ OemToAnsi(STR0071))
	return Nil
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Grupo de Perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPerg,{cPerg,"01","Data de  ?","¨De Fecha ?","From date ?",                       "mvch01","D",8,0,0,"G"," ","mv_par01"," "," "," ","01/01/2004"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"02","Data ate ?","¨A Fecha ?","To date ?",                          "mvch02","D",8,0,0,"G"," ","mv_par02"," "," "," ","31/12/2005"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{cPerg,"03","Caixa de ?","¨De Caja ?","From cash register ?",               "mvch03","C",3,0,0,"G"," ","mv_par03"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SLF"})
Aadd(aPerg,{cPerg,"04","Caixa ate ?","¨A Fecha de Venta ?","To Sales Date ?",          "mvch04","C",3,0,0,"G"," ","mv_par04"," "," "," ","ZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SLF"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - De Data            ?                              ³
//³ mv_par02 - Ate Data           ?                              ³
//³ mv_par03 - De Caixa           ?                              ³
//³ mv_par04 - Ate Caixa          ?                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    

CreateSX1(aPerg)

If !Pergunte(cPerg,.T.)
	Return(NIL)
EndIf
                                         
// Largura x Altura
nWidth 	:= 690
nHeight := 410

// Resumo de Caixa
DEFINE MSDIALOG oDlg FROM 0.1,0.1 TO nHeight, nWidth TITLE STR0001 PIXEL

DEFINE FONT oFnt	NAME "TIMES NEW ROMAN" SIZE 9,13 BOLD  
DEFINE FONT oFnt2	NAME "Arial" BOLD
DEFINE FONT oFnt3	NAME "Courier New" 
	
@ 001 , 004 TO 026, 290 LABEL "" OF oDlg  PIXEL

@ 005, 007 SAY STR0052  SIZE 60,10 OF oDlg PIXEL		// "De Data   :"
@ 005, 070 SAY MV_PAR01 SIZE 42,10 OF oDlg PIXEL RIGHT
@ 015, 007 SAY STR0053  SIZE 60,10 OF oDlg PIXEL		// "De Caixa  :"
@ 015, 070 SAY MV_PAR03 SIZE 42,10 OF oDlg PIXEL RIGHT
@ 005, 170 SAY STR0055  SIZE 60,10 OF oDlg PIXEL		// "Ate Data   :"
@ 005, 240 SAY MV_PAR02 SIZE 42,10 OF oDlg PIXEL RIGHT
@ 015, 170 SAY STR0056  SIZE 60,10 OF oDlg PIXEL		// "Ate Caixa  :"
@ 015, 240 SAY MV_PAR04 SIZE 42,10 OF oDlg PIXEL RIGHT
	                                                             
// Creditos (Vendas)
@ 030, 004 GROUP oGroup TO 173, 172 LABEL OemToAnsi( STR0002 ) OF oDlg PIXEL 
oGroup:SetFont(oFnt2)

@ 036, 009 LISTBOX oMovVen FIELDS HEADER STR0060 SIZE 157, 108 ; //"Finalizadora - Vlr.Total - Qtd.Documentos"
    ON DBLCLICK	SM5040DDown(oMovVen:nAt, 1) OF oDlg PIXEL FONT oFnt3

// D‚bitos (Sangrias)
@ 030, 176 GROUP oGroup TO 173, 343 LABEL OemToAnsi( STR0003 ) OF oDlg PIXEL 
oGroup:SetFont(oFnt2)

@ 036, 181 LISTBOX oMovSan FIELDS HEADER STR0061 SIZE 157, 108 ; //"Finalizadora - Vlr.Total"
    ON DBLCLICK	SM5040DDown(oMovSan:nAt, 2) OF oDlg PIXEL FONT oFnt3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen)
oMovSan:SetArray(aDadosSan)
oMovVen:bLine := {|| {	aDadosVen[oMovVen:nAt][1] } }
oMovSan:bLine := {|| {	aDadosSan[oMovSan:nAt][1] } }

// Total de Cr‚ditos
@ 148, 004 GROUP oGroup TO 173, 172 LABEL OemToAnsi(STR0014) OF oDlg PIXEL  
oGroup:SetFont(oFnt2)

@ 159, 102 SAY oTotCre PROMPT nTotCredito SIZE 64, 10 OF oDlg;
	PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE "@E 999,999,999.99"

// Total de D‚bitos
@ 148, 176 GROUP oGroup TO 173, 343 LABEL OemToAnsi(STR0017) OF oDlg PIXEL
oGroup:SetFont(oFnt2)

@ 159, 273 SAY oTotDeb PROMPT nTotDebito SIZE 64, 10 OF oDlg;
	PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE "@E 999,999,999.99"

// Saldo Inicial
@ 175, 004 GROUP oGroup TO 200, 172 LABEL OemToAnsi(STR0005) OF oDlg PIXEL  
oGroup:SetFont(oFnt2)

@ 185, 102 SAY oTroco VAR nTroco SIZE 64, 10 OF oDlg PIXEL RIGHT FONT oFnt;
	COLOR CLR_HRED PICTURE "@E 999,999,999.99"

// Saldo Final
@ 175, 176 GROUP oGroup TO 200, 343 LABEL OemToAnsi(STR0018) OF oDlg PIXEL
oGroup:SetFont(oFnt2)

@ 185, 273 SAY oSaldFinal PROMPT nSaldFinal SIZE 64, 12 OF oDlg;
PIXEL RIGHT FONT oFnt COLOR CLR_HRED PICTURE "@E 999,999,999.99"


@ 0.0, 73 BUTTON STR0019 SIZE 50,11 FONT oDlg:oFont ACTION SM5040Imp() OF oDlg				// Imprimir
@ 1.2, 73 BUTTON STR0020 SIZE 50,11 FONT oDlg:oFont ACTION oDlg:End() OF oDlg CANCEL		// Sair
	
// "Aguarde... Montando o Resumo de Caixa"
ACTIVATE MSDIALOG oDlg ON INIT LJMsgRun(STR0058,,{||SM5040Refresh()})

dbSelectArea("SL1")
dbSetOrder(1)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ SM5040Imp ³ Autor ³ Marcelo Custodio      ³ Data ³ 20/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao do Resumo de Caixa                					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SM5040Imp()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM5C040  									                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM5040Imp()
 
Local nColFim, nColIni, nLin, nI
Local lAberto
Local cPicture
Local oPrint, oFont

oFont  := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)

oPrint := TMSPrinter():New( STR0023 )

If ! oPrint:IsPrinterActive()
	oPrint:Setup()	// Escolhe a impressora
Endif

If ! oPrint:IsPrinterActive()
	// "Resumo de Caixa" , "Não foi possível imprimir o Resumo de Caixa, pois não há nenhuma impressora conectada."
	Aviso(STR0001, STR0059, {"Ok"})
	Return(NIL)
EndIf
oPrint:SetPortrait()

nColIni  := 50		// Coluna inicial                      
nColFim  := 1600	// Coluna final
nSalto   := 40		// Salto de uma linha a outra

cPicture := FieldDic("L1_VLRTOT",SD_FPICTURE,"SL1")

// Inicia a impressao da pagina
oPrint:StartPage()

// Imprime o cabecalho
oPrint:Say( 110, 100, PadC( Upper(STR0023), 65 ), oFont )

oPrint:Line( 150, nColIni, 150, nColFim )

oPrint:Say( 170, 100, STR0052 + PadR(DToC(MV_PAR01),20) + " "  + STR0055 + DToC(MV_PAR02))		// "De Data   : " ### "Ate Data   : "
oPrint:Say( 210, 100, STR0053 + PadR(MV_PAR03,20) +       " "  + STR0056 + MV_PAR04)				// "De Caixa  : " ### "Ate Caixa  : "

oPrint:Line( 300, nColIni, 300, nColFim )
oPrint:Say( 320, 100, STR0030 + Transform( nTroco, cPicture ) )

// Imprime os dados de venda
oPrint:Line( 400, nColIni, 400, nColFim )
oPrint:Say( 420, 100, STR0031 + Transform( nTotCredito, cPicture ) )

nLin := 470

For nI :=1 to len(aDadosVen)
	lAberto := (Left(aDadosVen[nI][1],1)=="-" .and. aDadosVen[nI][2] # 0)
	oPrint:Say( nLin, 100, OemToAnsi(padr(Left(aDadosVen[nI][1],23)+" "+;
		SubStr(aDadosVen[nI][1],Len(aDadosVen[nI][1])-5,6)+" ",48,;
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
	oPrint:Say( nLin, 100, OemToAnsi(padr(Left(aDadosSan[nI][1],23)+" "+;
	Space(06)+" ",48,"."))+Transform(aDadosSan[nI][2], cPicture))
	nLin += nSalto
Next

nLin += nSalto
oPrint:Line( nLin, nColIni, nLin, nColFim )
nLin += nSalto
oPrint:Say( nLin, 100, STR0034 + Transform( nSaldFinal, cPicture ) )
nLin += (nSalto + 10)

// Monta a borda de fora pois neste momento sabemos qual e a linha final
oPrint:Line( 100, nColIni, 100, nColFim )
oPrint:Line( nLin, nColIni, nLin, nColFim )
oPrint:Line( 100, nColIni, nLin, nColIni )
oPrint:Line( 100, nColFim, nLin, nColFim )

oPrint:EndPage()

oPrint:Preview()

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	 ³MovimCaixa³ Autor ³ Marcelo Custodio      ³ Data ³ 20/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³Carrega array com valores totais dos caixas selecionados    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³MovimCaixa()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SM5C040 - First Loja                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data   | BOPS  ³Manutencao Efetuada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³        ³       ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MovimCaixa()

Local nPos  		:= 0
Local i 			:= 0
Local z				:= 0
Local bTab			:= 0
Local nI, nJ  		:= 0
Local aCaixa    	:= Array( P_MAXDEFINE )
Local aValForma 	:= {}
Local nSl5Valor 	:= 0
Local nForma		:= 0    // Numero da forma de pagamento: 1) Cartao de Credito, 2) Vales, 3) Convenio
                          // 4) Financiado, 5) Cartao de Debito. Varia de acordo com o L4_FORMA
Local lNivel     	:= .F. //Verifica se explode nivel
Local aRet		 	:= {} 
Local aAux		 	:= {} 
Local cAlias     	:= Alias()
Local nRestDiv   	:= 0
Local nDinheiro  	:= 0	//Valor recebido em dinheiro   
Local nVezes 		:= 0          


Local aForma      := LjGetForma() 
Local cNumero    := ""        
                              
If Type("aContFina") <> "A"
	aContFina:= {0,0,0,0,0,0,0} 	// Contadores utilizados nos tipos de finalizacoes 
Endif

// Espacos para alinhar o valor a direita.
bTab := { |x| Space( 21 - Len(x) ) }

// Inicializa vetor que armazena os subitens dos itens do ListBox de Vendas
If Len(aDDown) > 0
	aValForma:= Array( Len(aDDown) )
Else
	aValForma:= Array(8)
Endif
		
For nI:=1 to len(aDDown)
	aDDown[nI]    := {}
	aValForma[nI] := {}
Next	

For nI:=1 to Len(aCaixa)
	aCaixa[nI] := 0
Next

dbSelectArea("SL5")
dbSetOrder(1)

MsSeek(MV_PAR03 + DToS( MV_PAR01 ), .T. )	// Caixa + Data

While !EOF()

	If  !(L5_EMISSAO >= MV_PAR01 .And.;
		   L5_EMISSAO   <= MV_PAR02 .And.;
			L5_CAIXA  >= MV_PAR03 .And.;
			L5_CAIXA  <= MV_PAR04)
		dbSkip()
		Loop
	EndIf

	nSl5Valor := L5_VALOR

	If L5_ENTSAI == "1"
		aCaixa[P_TROCO] += nSl5Valor //Acrescenta troco
	ElseIf L5_ENTSAI == "2"            
	   Do Case //Seleciona o tipo de pagamento de cada sangria
	    	Case L5_CODFORM = aForma[1][1]  // Dinheiro
				aCaixa[P_SANG_DINHEIRO] +=  nSl5Valor
			Case L5_CODFORM == aForma[2][1] // Cheque
				aCaixa[P_SANG_CHEQUE] +=	  nSl5Valor
			Case L5_CODFORM == aForma[3][1] // Cart Credito
				aCaixa[P_SANG_CARTAO] +=    nSl5Valor			
			Case L5_CODFORM == aForma[4][1] // Cart Debito
				aCaixa[P_SANG_DEBAUTO] +=	  nSl5Valor
			Case L5_CODFORM == aForma[5][1] // Financiado
				aCaixa[P_SANG_FINANCIADO]+= nSl5Valor
			Case L5_CODFORM == aForma[6][1] // Convenio
				aCaixa[P_SANG_CONVENIO]+=   nSl5Valor
			Case L5_CODFORM == aForma[7][1] // Vale
				aCaixa[P_SANG_VALE]  +=     nSl5Valor
		  OtherWise		                     //Outros
				aCaixa[P_SANG_OUTROS] +=    nSl5Valor
		End Case
	EndIf

	dbSkip()

End

dbSelectArea("SL2")
dbSetOrder(1)

dbSelectArea("SL1")
dbSetOrder(2)
	
While !EOF()
   
	//Seleciona as operacoes realizadas de acordo com os parametros
	If !(L1_OPERADO >= MV_PAR03 .And.;
	     L1_OPERADO <= MV_PAR04 .And.;
		  L1_EMISSAO >= MV_PAR01 .And.;
		  L1_EMISSAO <= MV_PAR02)
		dbSkip()
		Loop
	EndIf

	If Empty(L1_TIPO)
		dbSkip()
		Loop
	EndIf

	dbSelectArea( "SL2" )
	MsSeek( SL1->L1_NUM )
	dbSelectArea( "SL1" )


	aAux := { 	L1_DINHEIR , L1_CHEQUES, L1_CARTAO , L1_VALES  , ;
					L1_CONVENI, L1_FINANC , L1_VLRDEBI, ;
					L1_OUTROS }
			
	//Acrescenta valores nos diferentes tipos
	//de pagamento
	aCaixa[P_VEND_DINHEIRO]   += aAux[1]
	aCaixa[P_VEND_CHEQUE]     += aAux[2]
	aCaixa[P_VEND_CARTAO]     += aAux[3]
	aCaixa[P_VEND_VALE]       += aAux[4]
	aCaixa[P_VEND_CONVENIO]   += aAux[5]
	aCaixa[P_VEND_FINANCIADO] += aAux[6]
	aCaixa[P_VEND_DEBAUTO]    += aAux[7]
	aCaixa[P_VEND_OUTROS]     += aAux[8]

		
	lNivel := .F.
	
	If  AScan( aAux, { |x| x <> 0 }) > 0

		lNivel 	:= .T.
			
		SL4->( MsSeek( SL1->L1_NUM ) )

		aAux := {{},{},{},{},{}} 
		
		//Pesquisa administradoras
		Do While SL4->( ! EoF() .and. L4_NUM == SL1->L1_NUM )

			// Atribui a numeracao de acordo com a forma registrada no SL4
	   	Do Case		 
				Case RTrim( SL4->L4_CODFORM ) = aForma[1][1]		// Dinheiro
					nForma := 0		
				Case RTrim( SL4->L4_CODFORM ) = aForma[2][1]   	// Cheque: 6a. opcao do array aDDown/aValForma
					nForma := 0	
					aContFina[6] += 1		    
				Case RTrim( SL4->L4_CODFORM ) = aForma[3][1]		// Cartao de credito: 1a. opcao do array aDDown/aValForma
					nForma := 1
     				aContFina[1] += 1
				Case RTrim( SL4->L4_CODFORM ) = aForma[5][1]		// Vales: 2a. opcao do array aDDown/aValForma
					nForma := 2	  
					aContFina[2] += 1
				Case RTrim( SL4->L4_CODFORM ) = aForma[7][1]		// Convenio: 3a. opcao do array aDDown/aValForma
					nForma := 3					
					aContFina[3] += 1
				Case RTrim( SL4->L4_CODFORM ) = aForma[6][1]		// Financiado: 4a. opcao do array aDDown/aValForma
					nForma := 4	  
					aContFina[4] += 1 								
				Case RTrim( SL4->L4_CODFORM ) = aForma[4][1]		// Cartao de Debito: 5a. opcao do array aDDown/aValForma
					nForma := 5	  
					aContFina[5] += 1			
				OtherWise// Nao eh nenhuma das formas de pagamento que tem administradora
					nForma := 0	
					aContFina[7] += 1	
			EndCase            
			
			// Se pertence a alguma forma de pagamento relacionada a administradora
			If nForma # 0
			
				// Seleciona o codigo da administradora
				cCodAdm  := SL4->L4_ADMINIS
				
				SA1->( DBSetOrder( 1 ) )
				SA1->( MsSeek( cCodAdm ) )
				   
				//Tabula sub-nivel
			 	cAdmCart := Space( 1 ) + Trim( Left( SA1->A1_NOME, 20 ) )

				nPos := aScan( aAux[ nForma ], { |x| x[1] == cCodAdm } )
				
				If nPos # 0
					aAux[nForma,nPos,3] += SL4->L4_VALOR
					aAux[nForma,nPos,4] += 1
				Else
					AAdd( aAux[ nForma ], { cCodAdm, cAdmCart, SL4->L4_VALOR, 1 } )
				EndIf

			EndIf             

		   SL4->( dbSkip() )

		End
	Endif
		
	If lNivel
		IncAvalForma(@aAux, @aValForma)
	EndIf

	dbSelectArea( "SL1" )
	dbSkip()

End

//
// Monta array de subitens para o ListBox de vendas a partir do array 
// de valores por administradora e forma de pagamento.
//     
For nJ := 1 to Len( aValForma )
	For nI := 1 to Len( aValForma[ nJ ] )
		AAdd( aDDown[ nJ ], { "  " + ;
            aValForma[ nJ, nI, 2 ] + Eval( bTab, aValForma[ nJ, nI, 2 ] ) + ;
		      Transform( aValForma[ nJ, nI, 3 ], "@E 9,999,999.99" ) + ;
		      " " + Str(aValForma[ nJ, nI, 4 ] ,5) ,aValForma[ nJ, nI, 3 ] } )
	Next nI
Next nJ

dbSelectArea( cAlias )

Return aCaixa

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³SM5040Refresh³ Autor ³ Marcelo Custodio    ³ Data ³ 20/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³Executa refresh nos listbox							         	 ³±±	
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³SM5C040 - First Loja                                         ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM5040Refresh(nOpc)
Local cCaixa := "   "
Local dDataMovto := dDataBase

aCaixa := MovimCaixa(cCaixa, dDataMovto)

// Alimenta Totalizadores / Arrays aDados...
SM5040Dados(aCaixa, nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen)
oMovVen:bLine := {|| {	aDadosVen[oMovVen:nAt][1] } }
oMovVen:Refresh()
oMovSan:SetArray(aDadosSan)
oMovSan:bLine := {|| {	OemToAnsi(aDadosSan[oMovSan:nAt][1]) } }
oMovSan:Refresh()

oTotCre:Refresh()
oTotDeb:Refresh()
oSaldFinal:Refresh()
oTroco:Refresh()    

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³ SM5040DDown³ Autor ³ Marcelo Custodio    ³ Data ³ 20/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Aumenta ou Diminui o nivel de detalhes nas formas de pagto ³±±	
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ SM5C040 - First Loja                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM5040DDown(nOpc, nDados)
					  
// Alimenta Totalizadores / Arrays aDados...
SM5040Dados(aCaixa, nOpc, nDados)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta Vetores de Dados de Credito / Debito para ListBox     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMovVen:SetArray(aDadosVen)
oMovVen:bLine := {|| { aDadosVen[oMovVen:nAt][1] }}
oMovVen:Refresh()
oMovSan:SetArray(aDadosSan)
oMovSan:bLine := {|| { aDadosSan[oMovSan:nAt][1] }}
oMovSan:Refresh()
Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³SM5040Dados³ Autor ³ Marcelo Custodio      ³ Data ³ 20/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao ³Fun‡„o que alimenta totalizadores por referˆncia e           ³±±
±±³           ³vetores de Dados aDadosVen e aDadosSan a partir de 		    ³±±
±±³           ³aCaixa recebido como parƒmetro.							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³SM5C040 - First Loja                                         ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista   ³ Data   | BOPS  ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³       ³                         						 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM5040Dados(aCaixa,nOpcao, nDados)
Local aCaixaStr, nI, bTab, cOpcao, cOpcaoVen

cOpcao := ""
cOpcaoVen := ""	
                  
bTab      := { |x| Space( 21 - Len(x) ) }
nTroco    := aCaixa[P_TROCO]// Saldo Inicial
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

nTotDebito := 	aCaixa[P_SANG_DINHEIRO ] + aCaixa[P_SANG_CHEQUE     ] + ;
				   aCaixa[P_SANG_CARTAO   ] + aCaixa[P_SANG_VALE       ] + ;
				   aCaixa[P_SANG_CONVENIO ] + aCaixa[P_SANG_FINANCIADO ] + ;
				   aCaixa[P_SANG_DEBAUTO  ] + aCaixa[P_SANG_OUTROS   ]

aadd(aDadosVen,{ "  " + STR0007 + Eval( bTab, STR0007 ) + aCaixaStr[P_VEND_DINHEIRO ] + " " + Space(05) 	   		, aCaixa[P_VEND_DINHEIRO] })
aadd(aDadosVen,{ "  " + STR0008 + Eval( bTab, STR0008 ) + aCaixaStr[P_VEND_CHEQUE   ] + " " + Str(aContFina[6],5)	, aCaixa[P_VEND_CHEQUE]   })

TrataNivel( aDadosVen, STR0009, cOpcao, 1, aCaixaStr[P_VEND_CARTAO    ], aCaixa[P_VEND_CARTAO] 	, aContFina[1] )
TrataNivel( aDadosVen, STR0011, cOpcao, 2, aCaixaStr[P_VEND_VALE      ], aCaixa[P_VEND_VALE]      	, aContFina[2] )
TrataNivel( aDadosVen, STR0010, cOpcao, 3, aCaixaStr[P_VEND_CONVENIO  ], aCaixa[P_VEND_CONVENIO]  	, aContFina[3] ) 
TrataNivel( aDadosVen, STR0012, cOpcao, 4, aCaixaStr[P_VEND_FINANCIADO], aCaixa[P_VEND_FINANCIADO]	, aContFina[4] )
TrataNivel( aDadosVen, STR0041, cOpcao, 5, aCaixaStr[P_VEND_DEBAUTO   ], aCaixa[P_VEND_DEBAUTO]   	, aContFina[5] )

aadd(aDadosVen,{ "  " + STR0013 + Eval( bTab, STR0013 ) + aCaixaStr[P_VEND_OUTROS   ] + " " + Str(aContFina[7],5)	, aCaixa[P_VEND_OUTROS]   })

nTotCredito :=	aCaixa[P_VEND_DINHEIRO ] + aCaixa[P_VEND_CHEQUE     ] + ;
				   aCaixa[P_VEND_CARTAO   ] + aCaixa[P_VEND_VALE       ] + ;
				   aCaixa[P_VEND_CONVENIO ] + aCaixa[P_VEND_FINANCIADO ] + ;
				   aCaixa[P_VEND_DEBAUTO  ] + aCaixa[P_VEND_OUTROS   ]
				       
nSaldFinal := nTroco + nTotCredito - nTotDebito
Return(NIL)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TrataNivel³ Autor ³ Marcelo Custodio      ³ Data ³ 20/10/05 ³±±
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
±±³Uso       ³ SM5C040 - First Loja                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TrataNivel( aArr, cString, cDblClick, nOpDrill, cValor, nValor , nQtde )

Local nI, bTab, cQtde
Default nQtde := 0   
cQtde := Str(nQtde,5)

// Espacos para alinhar a direita o valor no ListBox
bTab := { |x| Space( 21 - Len(x) ) }
                                                    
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
		AAdd( aArr, { aSinal[nOpDrill] + " " + cString + Eval( bTab, cString ) + cValor + " " + cQtde , nValor } )
	EndIf
Else                                               
	// Se estiver aberto, reimprime os subitens
	If aSinal[nOpDrill] == "-" .and. Len( aDDown[nOpDrill] ) > 0
		// Apenas mantem o que estava anteriormente no ListBox
		AAdd( aArr, { aSinal[nOpDrill] + " " + cString + Eval( bTab, cString ), nValor  } )
		For nI := 1 to Len( aDDown[nOpDrill] )
			AAdd( aArr, aDDown[nOpDrill, nI] )
		Next nI	
	Else	
		// Apenas mantem o que estava anteriormente no ListBox
		AAdd( aArr, { aSinal[nOpDrill] + " " + cString + Eval( bTab, cString ) + cValor + " " + cQtde , nValor } )
	EndIf
EndIf

Return( NIL )       


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³SM5040Dados³ Autor ³ Marcelo Custodio      ³ Data ³ 20/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao ³Transmite valores do veror auxiliar para o vetor aValForma   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³SM5C040 - First Loja                                         ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista   ³ Data   | BOPS  ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³       ³                         						 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IncAvalForma(aAux, aValForma)
Local i 	:= 0
Local z 	:= 0
Local nPos	:= 0
    
For i := 1 To Len(aAux)
	If Len(aAux[i])>0
		For z := 1 To Len(aAux[i])
			nPos := aScan( aValForma[i], { |x| x[1] == aAux[i][z][1] } )
			If nPos<>0
				aValForma[i,nPos,3] += aAux[i][z][3]
				aValForma[i,nPos,4] += aAux[i][z][4]
			Else
				AAdd( aValForma[i], AClone(aAux[i][z]) )
			EndIf						
		Next
	EndIf
Next
	
Return .T.
