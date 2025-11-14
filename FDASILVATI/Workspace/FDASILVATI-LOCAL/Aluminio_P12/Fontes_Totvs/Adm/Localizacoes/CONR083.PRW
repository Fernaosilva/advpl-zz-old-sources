#Include "Conr083.Ch"
#Include "PROTHEUS.Ch"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Conr083  ³ Autor ³ Lucas                 ³ Data ³ 02.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emiss„o do Diario para o Chile, Conf. Legislacao Local     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Conr083(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ConR083 ( cContaInicial, cContaFinal, cDisco )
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
Private cPerg    := "COR083"

Pergunte ( "COR083", .T. )

nomeprog := "CONR083"
wnRel    := "CONR083"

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

RptStatus({|lEnd| Cr083Imp(@lEnd,wnRel,cString,cContaInicial, cContaFinal, cDisco)})  // Chamada do Relatorio
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Cr083Imp ³ Autor ³ Lucas                 ³ Data ³ 02/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do Diario                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Cr083Imp(lEnd,wnRel,cString)                               ³±±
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
Static Function Cr083Imp(lEnd,WnRel,cString,cContaInicial, cContaFinal, cDisco)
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
Local cTituloR:=OemToAnsi(STR0008)  //"RAZAO  ANALITICO  (TOTAIS)  DE "
Local cCabecR :=OemToAnsi(STR0009) //"DATA                                                                                   DEBITO          CREDITO          SALDO ATUAL"
Local cTituloA:=OemToAnsi(STR0010)  //"RAZAO  ANALITICO  DE "
Local Cabec1  :="", Cabec2  := ""
Local aCompHist := {}, nX
Local aCabec := {}
Local nTam := 130
Local dDataAnte := Ctod("  /  /  ")
Local nLcoControl	:= 0
Local aMeses   := { "ENERO","FEBRERO","MARZO",;
	"ABRIL","MAYO","JUNIO",;
	"JULIO","AGOSTO","SEPTIEMBRE",;
	"OCTUBRE","NOVIEMBRE","DICIEMBRE" }
Local cFechaLanc := ""
Local nDebito := 0
Local nCredito := 0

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

titulo := "LIBRO DIARIO"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aCampos:={ {"FILIAL"   ,"C",02,0},;
	{"CONTA"    ,"C",20,0},;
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
cIndexKey := "FILIAL+DTOS(DATALANC)+CONTA+DOCUMENTO"
DbUseArea( .T.,__LocalDriver, cNomeArq, "TRB", NIL, .F. )
DbCreateInd(cNomeArq,cIndexKey,{|| cIndexKey })  //"Selecionando Registros..."

CR083GrvTrab()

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
		CR083Cabec(Titulo, Tamanho)
	EndIf
	
	//nSaldoAtu := CalcSaldo(Val(cMes17Ini)-1,1)
	nDebito := 0.00
	nCredito := 0.00
	
	cFechaLanc := Subs(DTOC(DATALANC),1,2)+"-"+aMeses[MONTH(DATALANC)]+"-"+Str(Year(DATALANC),4)
	
	@ li,000 PSAY cFechaLanc
	@ li,014 PSAY DOCUMENTO			
	li++
	li++
	
	dDataLanc := TRB->DATALANC
	
	While !Eof() .and. DATALANC == dDataLanc
		
		IF lEnd
			@Prow()+1,0 PSAY OemToAnsi(STR0007)  //"***** CANCELADO PELO OPERADOR *****"
			Exit
		EndIF
		
		IncRegua()
		
		If Li > 55
			CR083Cabec(Titulo, Tamanho)
		EndIf
		
		If GetMv("MV_DIGVER") == "N"
			If Len(Trim(TRB->CONTA)) > 15
				@ Li,010 PSAY TRB->CONTA
			Else
				@ Li,010 PSAY Rtrim(Mascara(TRB->CONTA))
			Endif
		ElseIf Len(Trim(TRB->CONTA)) > 15
			@ Li,010 PSAY TRB->CONTA + " " + TRB->DC
		Else
			@ Li,010 PSAY Mascara(Alltrim(TRB->CONTA)+TRB->DC)
		EndIf
		@ li,032 PSAY DESCRI			Picture "@!"
		@ li,063 PSAY DEBITO			Picture PesqPict("SI2","I2_VALOR")
		@ li,084 PSAY CREDITO			Picture PesqPict("SI2","I2_VALOR")
		@ li,103 PSAY HISTORICO			Picture "@!"
		li ++
		
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ Totalizar por Periodo                              ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDebito := nDebito + DEBITO
		nCredito := nCredito + CREDITO
		
		DbSkip()
	End
	li++
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Imprimir Totalizadores...                          ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//If ( nSaldoPer > 0 .and. nSaldoAcu > 0 )
	If Li > 52
		CR083Cabec(Titulo, Tamanho)
	EndIf
	@ li, 063 PSAY Replicate("-",38)
	li++	
	@ li, 045 PSAY OemToAnsi(STR0015)
	@ li, 063 PSAY nDebito	   Picture PesqPict("SI2","I2_VALOR")
	@ li, 084 PSAY nCredito    Picture PesqPict("SI2","I2_VALOR")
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
±±³Fun‡…o    ³CR083GrvTrab ³ Autor ³ Lucas              ³ Data ³ 02.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de impressao do cabecalho do balanco geral          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ CR083GrvTrab()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CR083GrvTrab()

Local dDataInicial   := mv_par02
Local dDataFinal     := mv_par03
Local cContaInicial  := mv_par04
Local cContaFinal    := mv_par05
Local aInicioMes     := {}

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
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Obt‚m os d‚bitos ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SI2")
	DbSetOrder(4)
	DbSeek(xFilial("SI2")+SI1->I1_CODIGO+DTOS(aInicioMes[1]),.T.)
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
		
		DbSelectArea("TRB")
		DbSetOrder(1)
		If ! DbSeek(xFilial("SI2")+DTOS(SI2->I2_DATA)+SI1->I1_CODIGO)
			Reclock("TRB",.T.)
			Replace FILIAL      With xFilial("SI2")
			Replace CONTA		With If(SI2->I2_DC=="D",SI2->I2_DEBITO,SI2->I2_CREDITO)
			Replace DESCRI      With SI1->I1_DESC
			Replace DATALANC    With SI2->I2_DATA
			Replace DOCUMENTO   With SI2->I2_NUM+SI2->I2_LINHA
			Replace HISTORICO   With SI2->I2_HIST
			Replace DC          With SI2->I2_DC
			MsUnLock()
		EndIf
		Reclock("TRB",.F.)
		If SI2->I2_DC == "D"
			Replace DEBITO      With SI2->I2_VALOR
			Replace SALDOATU    With SALDOANT + SI2->I2_VALOR
		Else
			Replace CREDITO     With SI2->I2_VALOR
			Replace SALDOATU    With SALDOANT - SI2->I2_VALOR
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
	DbSeek( xFilial("SI2")+SI1->I1_CODIGO+DTOS(aInicioMes[1]),.T.)
	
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
		
		DbSelectArea("TRB")
		DbSetOrder(1)
		If ! DbSeek(xFilial("SI2")+DTOS(SI2->I2_DATA)+SI1->I1_CODIGO)
			Reclock("TRB",.T.)
			Replace FILIAL      With xFilial("SI2")
			Replace CONTA		With If(SI2->I2_DC=="D",SI2->I2_DEBITO,SI2->I2_CREDITO)
			Replace DESCRI      With SI1->I1_DESC
			Replace DATALANC    With SI2->I2_DATA
			Replace DOCUMENTO   With SI2->I2_NUM+SI2->I2_LINHA
			Replace HISTORICO   With SI2->I2_HIST
			Replace DC          With SI2->I2_DC
			MsUnLock()
		EndIf
		Reclock("TRB",.F.)
		If SI2->I2_DC == "D"
			Replace DEBITO      With SI2->I2_VALOR
			Replace SALDOATU    With SALDOANT + SI2->I2_VALOR
		Else
			Replace CREDITO     With SI2->I2_VALOR
			Replace SALDOATU    With SALDOANT - SI2->I2_VALOR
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CR083Cabec³ Autor ³ Lucas                 ³ Data ³ 02.06.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de impressao do cabecalho do balanco geral          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ cr083cabec(dData1,dData2)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CR083Cabec()

Local nLin		:= 1
Local nLargura	:= 132
Local nTamanho	:= "M"
Local aDriver	:= ReadDriver()
Local aMeses   := { "ENERO","FEBRERO","MARZO",;
	"ABRIL","MAYO","JUNIO",;
	"JULIO","AGOSTO","SEPTIEMBRE",;
	"OCTUBRE","NOVIEMBRE","DICIEMBRE" }
Local cFechaRef := ""

cFechaRef := OemToAnsi(STR0010)
cFechaRef += aMeses[Val(Subs(DTOC(mv_par02),4,6))]+" "+Str(Year(mv_par02),4)

cEmissao := OemToAnsi(STR0011)
cEmissao += Subs(DTOC(mv_par01),1,2)+"-"+aMeses[Val(Subs(DTOC(mv_par01),4,6))]+"-"+Str(Year(mv_par01),4)

nC1 := nLargura - Len(cEmissao)

@ 0,0 PSAY &(if(nTamanho=="P",aDriver[1],if(nTamanho=="G",aDriver[5],aDriver[3])))

nLin := nLin + 1
@ nLin, 120 PSAY OemToAnsi(STR0012)+StrZero(m_pag,3)
nLin := nLin + 3
@ nLin, 060 PSAY OemToAnsi(STR0008)
nLin := nLin + 2
@ nLin, 000 PSAY cFechaRef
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
//      Fecha         Comprobante"
//               Cuenta               Descripcion                                  Debe                Haber   Glosa Movimiento"
//      99-Junio-2001 999999999999    XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  9,999,999,999.99     9,999,999,999.99   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//               XXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  9,999,999,999.99     9,999,999,999.99   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//               XXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  9,999,999,999.99     9,999,999,999.99   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//                                                                    ---------------------------------------
//                                                   Totales          99,999,999,999.99    99,999,999,999.99
Return
