#Include "Conr061.Ch"
#Include "PROTHEUS.Ch"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Conr061  ³ Autor ³ Lucas                 ³ Data ³ 02.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emiss„o do Raz„o para o Chile, conf. Legislacao Local...   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Conr061(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Paulo Augusto ³19/06/02³16464 ³Acerto no calculo do saldo anterior da  ³±±
±±³              ³        ³      ³conta                                   ³±±
±±³Paulo Augusto ³20/06/02³16462 ³Acerto para considerar a data do Param. ³±±
±±³              ³        ³      ³MV_PAR02 na impressao dos movimentos    ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ConR061( cContaInicial, cContaFinal, cDisco )
Local WnRel
Local cDesc1 := OemToAnsi(STR0001)  //"Este programa ir  imprimir o Raz„o Contabil, de  acordo  com"
Local cDesc2 := OemToAnsi(STR0002)  //"os parƒmetros solicitados pelo usu rio. Caso seja  escolhida"
Local cDesc3 := OemToAnsi(STR0003)  //"a impress„o do Centro de Custo, o relat¢rio ser  comprimido."
Local cString:="SI2"
Local titulo  :=OemToAnsi(STR0006) + GetMV("MV_MOEDA1")  //"Emissao do Razao em "
Local Tamanho :="M"

Private aReturn  := { OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 2, 2, 1, "", 1 }  //"Zebrado"###"Administracao"
Private nomeprog := ""
Private aLinha   := {}
Private nLastKey := 0
Private cPerg    := "COR061"


Pergunte ( "COR061", .T. )

nomeprog := "CONR061"
wnRel    := "CONR061"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cDisco != Nil		// Para consulta nao pode alterar perguntas
	wnrel := SetPrint(cString,wnrel,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,Tamanho)
Else
	wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,Tamanho)
EndIf	

If nLastKey = 27
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	DbClearFilter()
	Return
Endif

RptStatus({|lEnd| Cr061Imp(@lEnd,wnRel,cString,cContaInicial, cContaFinal, cDisco)})  // Chamada do Relatorio
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Cr061Imp ³ Autor ³ Lucas                 ³ Data ³ 02/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do Razao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Cr061Imp(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACON                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³           ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Cr061Imp(lEnd,WnRel,cString,cContaInicial, cContaFinal, cDisco)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local CbTxt
Local cbcont
Local tamanho:="M"
Local limite := 132
Local nQuebra:=0,aCampos
Local nTotDeb:=0,nTotCrd:=0,cContAnt, nSaldoAtu:=0,aInicioMes,lImprAnt:=.F.
Local dDataInicial   := CtoD ( Space ( 08 ) )
Local dDataFinal     := CtoD ( Space ( 08 ) )
Local lCentroDeCusto := .T.
Local lImpCC			:=.F.,lSalto:=.F.,nSalto
Local lImpItem			:= .F.
Local nTamLinha := 132
Local cInicio, cPer17, cPer17Ant
Local lResumido   := .F.     // relatorio resumido (s¢ totais) ou completo
Local nDebitoDia  := 0       // total de debitos do dia
Local nCreditDia  := 0       // total de creditos do dia
Local nSaldosDia  := 0       // saldo final do dia
Local nPagInicial := 1       // numero da pagina inicial
Local dDataLanc              // data de lancamento
Local bSinal  		:= { | nSaldo | Iif( nSaldo < 0 , "D", Iif( nSaldo > 0 , "C"," " ) ) }
Local lNaoDeb := lNaoCred := .F.
Local lImp := .F.
Local lEstrang
Local lCusto
Local lComplHist := .T.
Local nCodNor	:= 1
Local cItemInicial, cItemFinal
Local cDigVer	:= GetMv("MV_DIGVER")
Local nReinicia
Local cDescricao  // descricao da conta
Local cTitulo := OemToAnsi(STR0008)  //"LIBRO MAYOR"
Local Cabec1  := ""
Local Cabec2  := ""
Local aCompHist := {}, nX
Local aCabec := {}
Local nTam := 130
Local dDataAnte := Ctod("  /  /  ")
Local nLcoControl	:= 0

Private cMes17Ini, cMes17Fim
Private cPeriodoInicial, cPeriodoAtual
Private cSintAnt   //Vari vel auxiliar
Private cContaSint //1a Conta sint‚tica Anterior
Private cDesc      //Nome da 1a Conta Sint‚tica Anterior
Private cContaAna := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

dDataInicial   := MV_Par02
dDataFinal     := MV_Par03
cContaInicial  := MV_Par04
cContaFinal    := MV_Par05

nPagInicial    := m_pag

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se datas informadas estao corretas	                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! DataMoeda(1, @cMes17Ini, dDataInicial)
	Help(" ",1,"MESINVALID")
	Return
End
If ! DataMoeda(1, @cMes17Fim, dDataFinal)
	Help(" ",1,"MESINVALID")
	Return
End		

aInicioMes := CalcData(dDataInicial,1)
If aInicioMes[2] >= dDataInicial	
	aInicioMes[2] := dDataInicial
End

DataMoeda(1, @cPeriodoInicial, aInicioMes[2])

titulo := "LIBRO MAYOR"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aCampos:={ {"CONTA"    ,"C",20,0},;
	{"DESCRI"   ,"C",30,0},;
	{"DATALANC" ,"D",08,0},;
	{"DOCUMENTO","C",12,0},;
	{"HISTORICO","C",30,0},;
	{"DC"       ,"C",01,0},;
	{"DEBITO"   ,"N",18,2},;
	{"CREDITO"  ,"N",18,2},;
	{"SALDOANT" ,"N",18,2},;
	{"SALDOATU" ,"N",18,2}}

cNomeArq  := CriaTrab(aCampos)
cIndexKey := "CONTA+DTOS(DATALANC)+DOCUMENTO"
DbUseArea( .T.,__LocalDriver, cNomeArq, "TRB", NIL, .F. )
DbCreateInd(cNomeArq,cIndexKey,{|| cIndexKey })  //"Selecionando Registros..."

CR061GrvTrab()

DbSelectArea("TRB")
DbGoTop()

SetRegua(Reccount())

While ! Eof()
	
	IF lEnd
		@Prow()+1,0 PSAY OemToAnsi(STR0007)  //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF
	
	IncRegua()
	
	If Li > 55
		CR061Cabec(Titulo, Tamanho)
	EndIf
	
	//nSaldoAtu := CalcSaldo(Val(cMes17Ini)-1,1)
	nDebitoPer := 0.00
	nCreditPer := 0.00
	nSaldoPer  := 0.00
	
	nDebitoAcu := 0.00
	nCreditAcu := 0.00
	nSaldoAcu  := 0.00
	
	If GetMv("MV_DIGVER") == "N"
		If Len(Trim(TRB->CONTA)) > 15
			@ Li,000 PSAY TRB->CONTA
		Else
			@ Li,000 PSAY Rtrim(Mascara(TRB->CONTA))
		Endif
	ElseIf Len(Trim(TRB->CONTA)) > 15
		@ Li,000 PSAY TRB->CONTA + " " + TRB->DC
	Else
		@ Li,000 PSAY Mascara(Alltrim(TRB->CONTA)+TRB->DC)
	EndIf
	@ li,022 PSAY DESCRI			Picture "@!"
	@ li,086 PSAY OemToAnsi(STR0015)
	@ li,105 PSAY Abs(SALDOANT)		Picture PesqPict("SI2","I2_VALOR")	
	@ li,124 PSAY Eval ( bSinal , SALDOANT )// SALDOANT		Picture PesqPict("SI2","I2_VALOR")
	li++
	li++
	
	if SALDOANT >0
    	nCreditAcu :=  SALDOANT
   	Else
    	nDebitoAcu :=  SALDOANT	
    EndIf
	cConta := TRB->CONTA
	
	While !Eof() .and. CONTA == cConta
		
		IF lEnd
			@Prow()+1,0 PSAY OemToAnsi(STR0007)  //"***** CANCELADO PELO OPERADOR *****"
			Exit
		EndIF
		
		IncRegua()
		
		If Li > 55
			CR061Cabec(Titulo, Tamanho)
		EndIf
		
		@ li,000 PSAY DATALANC
		@ li,010 PSAY DOCUMENTO			
		@ li,025 PSAY HISTORICO			Picture "@!"
		@ li,063 PSAY DEBITO				Picture PesqPict("SI2","I2_VALOR")
		@ li,084 PSAY CREDITO			Picture PesqPict("SI2","I2_VALOR")
		@ li,105 PSAY Abs(SALDOATU)			Picture PesqPict("SI2","I2_VALOR")
		@ li,124 PSAY Eval ( bSinal , SALDOATU )// SALDOATU			Picture PesqPict("SI2","I2_VALOR")
		li ++
		
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ Totalizar por Periodo                              ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF DC == "D"
				nDebitoPer -= DEBITO
  //				nSaldoPer  -= nDebitoPer 
				nDebitoAcu -= DEBITO
  //				nSaldoAcu -= nDebitoAcu  
		Else
				nCreditPer +=  CREDITO
//				nSaldoPer  +=  nCreditPer
				nCreditAcu +=  CREDITO
//				nSaldoAcu  +=  nCreditAcu
		EndIF
		
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ Totalizar por Periodo...				  		  	³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSkip()
	End
	li++
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Imprimir Totalizadores...                          ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Li > 52
		CR061Cabec(Titulo, Tamanho)
	EndIf
	@ li, 060 PSAY Replicate("-",68)
	li++	
	@ li, 025 PSAY OemToAnsi(STR0016)
	@ li, 063 PSAY Abs(nDebitoPer)  Picture PesqPict("SI2","I2_VALOR")
	@ li, 084 PSAY Abs(nCreditPer)  Picture PesqPict("SI2","I2_VALOR")
	If  nDebitoPer > 0
		nSaldoPer:=nCreditPer - nDebitoPer   
	Else 
		nSaldoPer:=nCreditPer + nDebitoPer   
	EndIf
	@ li, 105 PSAY  Abs(nSaldoPer) Picture PesqPict("SI2","I2_VALOR")
	@ li, 124 PSAY Eval ( bSinal , nSaldoPer ) // Picture PesqPict("SI2","I2_VALOR")
	li++
	@ li, 025 PSAY OemToAnsi(STR0017)
	@ li, 063 PSAY Abs(nDebitoAcu)  Picture PesqPict("SI2","I2_VALOR") 
	@ li, 084 PSAY Abs(nCreditAcu)  Picture PesqPict("SI2","I2_VALOR")

	If  nDebitoAcu > 0
		nSaldoAcu:=nCreditAcu - nDebitoAcu   
	Else 
		nSaldoAcu:=nCreditAcu + nDebitoAcu   
	EndIf
	@ li, 105 PSAY  Abs(nSaldoAcu)   Picture PesqPict("SI2","I2_VALOR")
	@ li, 124 PSAY  Eval ( bSinal , nSaldoAcu ) // nSaldoAcu   Picture PesqPict("SI2","I2_VALOR")
	li++
	li++
	//EndIf
	
End

DbSelectArea("TRB")
DbCloseArea()
//Ferase(cNomeArq+".DBF")    		
//Ferase(cNomeArq+OrdBagExt())	

DbSelectarea("SI1")
DbSetOrder(1)
DbClearFilter()
DbSelectarea("SI2")
DbSetOrder(1)

If aReturn[5] = 1
	Set Printer TO
	DbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CR061Cabec³ Autor ³ Lucas                 ³ Data ³ 02.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de impressao do cabecalho do balanco geral          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ cr061cabec(dData1,dData2)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CR061Cabec()

Local nLin		:= 1
Local nLargura	:= 132
Local nTamanho	:= "M"
Local aDriver	:= ReadDriver()
Local aMeses    := { "Enero","Febrero","Marzo",;
	"Abril","Mayo","Junio",;
	"Julio","Agosto","Septiembre",;
	"Octubre","Noviembre","Diciember" }
Local cIntervalo := ""
Local nC1 := nLargura

cIntervalo := OemToAnsi(STR0009)
cIntervalo += Subs(DTOC(mv_par02),1,2)+"-"+aMeses[Val(Subs(DTOC(mv_par02),4,6))]+"-"+Str(Year(mv_par02),4)
cIntervalo += " " + OemToAnsi(STR0010) + " "
cIntervalo += Subs(DTOC(mv_par03),1,2)+"-"+aMeses[Val(Subs(DTOC(mv_par03),4,6))]+"-"+Str(Year(mv_par03),4)

cEmissao := OemToAnsi(STR0011)
cEmissao += Subs(DTOC(mv_par01),1,2)+"-"+aMeses[Val(Subs(DTOC(mv_par01),4,6))]+"-"+Str(Year(mv_par01),4)

@ 0,0 PSAY &(if(nTamanho=="P",aDriver[1],if(nTamanho=="G",aDriver[5],aDriver[3])))

nC1 := nLargura - Len(cEmissao)

nLin := nLin + 1
@ nLin, 120 PSAY OemToAnsi(STR0012)+StrZero(m_pag,3)
nLin := nLin + 3
@ nLin, 060 PSAY OemToAnsi(STR0008)
nLin := nLin + 2
@ nLin, 000 PSAY cIntervalo
@ nLin, nC1 PSAY cEmissao
nLin := nLin + 1
@ nLin, 000 PSAY Replicate("-",nLargura)
nLin := nLin + 1
@ nLin, 000 PSAY OemToAnsi(STR0013)
nLin := nLin + 1
@ nLin, 000 PSAY OemToAnsi(STR0014)

nLin := nLin + 1
@ nLin, 000 PSAY Replicate("-",nLargura)
li := 13
m_pag := m_pag + 1
//Barra 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//      0         1         2         3         4         5         6         7         8         9        10        11        12        13
//      Cuenta                Descripcion"
//       Fecha    Num.Comp.      Glosa                                             Debe                Haber                Saldo"
//      XXXXXXXXXXXXXXXXX     XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX                                  Saldo Anterior     9,999,999,999.99
//      99/99/99  999999999999   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  9,999,999,999.99     9,999,999,999.99     9,999,999,999.99
//      99/99/99  999999999999   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  9,999,999,999.99     9,999,999,999.99     9,999,999,999.99
//      99/99/99  999999999999   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  9,999,999,999.99     9,999,999,999.99     9,999,999,999.99
//                                                                    ------------------------------------------------------------
//                               Totales del periodo                  99,999,999,999.99    99,999,999,999.99    99,999,999,999.99
//                               Totales acumulados                   99,999,999,999.99    99,999,999,999.99    99,999,999,999.99
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CR061GrvTrab ³ Autor ³ Lucas              ³ Data ³ 02.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de impressao do cabecalho do balanco geral          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ CR061GrvTrab()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CR061GrvTrab()

Local dDataInicial   := mv_par02
Local dDataFinal     := mv_par03
Local cContaInicial  := mv_par04
Local cContaFinal    := mv_par05
Local aInicioMes     := {}
Local nSaldoIni		 := 0
aInicioMes := CalcData(dDataInicial,1)
If aInicioMes[2] >= dDataInicial	
	aInicioMes[2] := dDataInicial
End

DbSelectArea("SI1")
DbSetOrder(1)
DbSeek ( xFilial("SI1")+Alltrim(cContaInicial),.T.)

SetRegua(Reccount())

While !Eof() .and. I1_FILIAL == xFilial("SI1") .and. I1_CODIGO <= cContaFinal
	
	IncRegua()
	
	IF I1_CLASSE = "S"
		DbSkip()
		Loop
	EndIF
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Obtem saldo Anterior ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nSaldoIni:= CalcSaldo(Val(cMes17Ini)-1,1)
	DbSelectArea("SI2")
	DbSetOrder(5)
	DbSeek( xFilial("SI2")+SI1->I1_CODIGO+DTOS(aInicioMes[1]),.T.) 
	While !Eof() .and. I2_FILIAL == xFilial("SI2") .and.;
		   I2_CREDITO == SI1->I1_CODIGO  .and. I2_DATA < dDataInicial 

		IF Substr(I2_MOEDAS,1,1) != "S" .or. I2_VALOR==0
			DbSkip()
			Loop
		EndIF
		
		IF I2_DC $ "D-"
			DbSkip()
			Loop
		EndIF
		nSaldoIni := nSaldoIni + SI2->I2_VALOR 
		dbSelectArea("SI2")
		dbSetOrder(5)
		dbSkip()
	EndDo
	
	DbSelectArea("SI2")
	DbSetOrder(4)
	DbSeek( xFilial("SI2")+SI1->I1_CODIGO+DTOS(aInicioMes[1]),.T.) 
	While !Eof() .and. I2_FILIAL == xFilial("SI2") .and.;
		   I2_DEBITO == SI1->I1_CODIGO  .and. I2_DATA < dDataInicial 

		IF Substr(I2_MOEDAS,1,1) != "S" .or. I2_VALOR==0
			DbSkip()
			Loop
		EndIF
		
		IF I2_DC $ "C-"
			DbSkip()
			Loop
		EndIF
		nSaldoIni := nSaldoIni - SI2->I2_VALOR 
		dbSelectArea("SI2")
		dbSetOrder(4)
		dbSkip()
	EndDo
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Obt‚m os d‚bitos ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SI2")
	DbSetOrder(4)
	DbSeek(xFilial("SI2")+SI1->I1_CODIGO+DTOS(dDataInicial),.T.)
	While !Eof() .and. I2_FILIAL == xFilial("SI2") .and.;
			I2_DEBITO == SI1->I1_CODIGO .and. I2_DATA <= dDataFinal
		
		IF Substr(I2_MOEDAS,1,1) != "S" .or. I2_VALOR==0
			DbSkip()
			Loop
		EndIF
		
		IF I2_DC $ "C-"
			DbSkip()
			Loop
		EndIF
		
		Reclock("TRB",.T.)
		Replace CONTA		With If(SI2->I2_DC=="D",SI2->I2_DEBITO,SI2->I2_CREDITO)
		Replace DESCRI      With SI1->I1_DESC
		Replace DATALANC    With SI2->I2_DATA
		Replace DOCUMENTO   With SI2->I2_NUM+SI2->I2_LINHA
		Replace HISTORICO   With SI2->I2_HIST
		Replace DC          With SI2->I2_DC
		Replace DEBITO      With If(SI2->I2_DC=="D",SI2->I2_VALOR,0.00)
		Replace CREDITO     With If(SI2->I2_DC=="C",SI2->I2_VALOR,0.00)
		Replace SALDOANT    With  nSaldoIni
		If SI2->I2_DC == "D"
			Replace SALDOATU    With nSaldoIni - DEBITO
			nSaldoIni:= SALDOATU
		Else
			Replace SALDOATU    With nSaldoIni + CREDITO
			nSaldoIni:= SALDOATU
		EndIf	
		MsUnLock()
		
		DbSelectArea("SI2")
		DbSetOrder(4)
		DbSkip()
	End
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Obt‚m os Cr‚ditos³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SI2")
	DbSetOrder(5)
	DbSeek( xFilial("SI2")+SI1->I1_CODIGO+DTOS(dDataInicial),.T.)
	While !Eof() .and. I2_FILIAL == xFilial("SI2") .and.;
			I2_CREDITO == SI1->I1_CODIGO .and. I2_DATA <= dDataFinal
		
		IF Substr(I2_MOEDAS,1,1) != "S" .or. I2_VALOR==0
			DbSkip()
			Loop
		EndIF
		
		IF I2_DC $ "D-"
			DbSkip()
			Loop
		EndIF
		
		Reclock("TRB",.T.)
		Replace CONTA		With If(SI2->I2_DC=="D",SI2->I2_DEBITO,SI2->I2_CREDITO)
		Replace DESCRI      With SI1->I1_DESC
		Replace DATALANC    With SI2->I2_DATA
		Replace DOCUMENTO   With SI2->I2_NUM+SI2->I2_LINHA
		Replace HISTORICO   With SI2->I2_HIST
		Replace DC          With SI2->I2_DC
		Replace DEBITO      With If(SI2->I2_DC=="D",SI2->I2_VALOR,0.00)
		Replace CREDITO     With If(SI2->I2_DC=="C",SI2->I2_VALOR,0.00)
		Replace SALDOANT    With nSaldoIni
		If SI2->I2_DC == "D"
			Replace SALDOATU    With nSaldoIni - DEBITO
			nSaldoIni:= SALDOATU
		Else
			Replace SALDOATU    With nSaldoIni + CREDITO
			nSaldoIni:= SALDOATU
		EndIf	
		MsUnLock()
		
		dbSelectArea("SI2")
		dbSetOrder(5)
		dbSkip()
	Enddo
	
	DbSelectArea("SI1")
	DbSetOrder(1)
	DbSkip()
End
Return
