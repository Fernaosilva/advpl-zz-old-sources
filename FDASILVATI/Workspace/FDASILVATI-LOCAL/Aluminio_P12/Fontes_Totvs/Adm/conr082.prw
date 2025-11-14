#Include "Conr082.Ch"
#Include "PROTHEUS.Ch"


// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Conr082  ³ Autor ³ Percy Arias Horna     ³ Data ³ 19.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Diario Geral - Paraguay                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Conr082(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Paraguay                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ConR082()
Local wnRel    := "CONR082"
LOCAL cString  := "SI2"
LOCAL cDesc1   := OemToAnsi(STR0001)  //"Este programa ir  imprimir o Di rio Geral, de acordo"
LOCAL cDesc2   := OemToAnsi(STR0002)  //"com os parƒmetros sugeridos pelo usuario."
LOCAL cDesc3   := ""
Local lExterno := .f.,wnRelExt := "" 
Local Tamanho  := "M"

PRIVATE aReturn  := { OemToAnsi(STR0003), 1,OemToAnsi(STR0004), 1, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE nomeprog := "CONR082"
PRIVATE aLinha   := { },nLastKey := 0
PRIVATE cPerg    := "COR082"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Pergunte(cPerg,.T.)
	Return Nil
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01  	      	// da data                               ³
//³ mv_par02            // ate a data                            ³
//³ mv_par03            // Pagina Inicial                        ³
//³ mv_par04            // Pagina Final                          ³
//³ mv_par05            // Imprime Balancete Mensal              ³
//³ mv_par06            // Imprime Balancete Trimestral          ³
//³ mv_par07            // Imprime na Moeda?                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas dos relatorios externos                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par05 == 1 
	lExterno := .T.
	pergunte( "CON040", .T. )
ElseIf mv_par06 == 1	
	lExterno := .T.
	pergunte( "COR350", .T. )
EndIf

Pergunte(cPerg,.F.)

PRIVATE titulo := OemToAnsi(STR0005)  //"Emissao do Diario Geral"
PRIVATE cabec1 := ""
PRIVATE cabec2 := ""
PRIVATE cCancel:=OemToAnsi(STR0008)  //"***** CANCELADO PELO OPERADOR *****"
PRIVATE cTransp:=OemToAnsi(STR0009)  //"A Transportar =======>"
PRIVATE cTran  :=OemToAnsi(STR0010)  //"De Transporte =======>"
PRIVATE cTotDia:=OemToAnsi(STR0011)  //"Totais deste dia =======>"
PRIVATE cTotMes:=OemToAnsi(STR0012)  //"Totais deste mes =======>"
PRIVATE cTotGer:=OemToAnsi(STR0013)  //"Total Geral ============>"
PRIVATE cDiario:=OemToAnsi(STR0014)  //"D I A R I O    G E R A L"
PRIVATE cFolha :=OemToAnsi(STR0015)  //"Folha:    "
PRIVATE cAbre   :=OemToAnsi(STR0016)  //"TERMO DE ABERTURA"
PRIVATE cEncerra:=OemToAnsi(STR0017)  //"TERMO DE ENCERRAMENTO"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If lExterno
	wnrelext := wnrel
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

RptStatus({|lEnd| Cr082Imp(@lEnd,wnRel,cString,lExterno)})
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Cr082Imp ³ Autor ³ Percy Arias Horna     ³ Data ³ 19/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do Diario Geral                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Cr080Imp(lEnd,wnRel,cString)                               ³±±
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
Static Function Cr082Imp(lEnd,WnRel,cString,lExterno)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL CbTxt
LOCAL Cbcont
LOCAL tamanho:="M"
LOCAL nQuebra:=0,dData,aCampos
LOCAL nTotDiad:=0,nTotDiac:=0,nTotMesd:=0,nTotMesc:=0,nTotDeb:=0,nTotCred:=0
LOCAL nDia,nMes,lTermo:=.T.
Local aVariaveis, cArqAbert, cArqEncer, lImpLivro, cConta, cAsiento:=""
Local cSI2EmpFil:= ""
Local dSI2Data  := Ctod("")
Local cSI2Num   := ""
Local nSI2Reg   := 0
Local lComplHist:= .T.
Local nRepLanc  := 0
Local cDigVer	 := GetMv("MV_DIGVER")
Local nLinCab := 80
Local dDataAnte := Ctod("")
Local nLanc		:= 0
Private cMesAtu17
Private cMoeda

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1
cMoeda	:= Str(mv_par07,1)

titulo := titulo + OemToAnsi(STR0018) + GetMv("MV_MOEDA"+cMoeda) +;
			 " - " + Dtoc(mv_par01) + " - " + Dtoc(mv_par02)

If ! DataMoeda(mv_par07, @cMesAtu17, mv_par01) .or. ;
	! DataMoeda(mv_par07, @cMesAtu17, mv_par02)
	Help(" ",1,"MESINVALID")
	DbClearFilter()
	Return
End

m_pag := mv_par03

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao de Termo / Livro                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(Reccount())

dbSelectArea("SI2")
dbSetOrder(3)
Set SoftSeek On
Seek cFilial+Dtos(mv_par01)
Set SoftSeek Off

While !Eof() .and. I2_DATA <= mv_par02 .and. I2_FILIAL==cFilial

	IF lEnd
		@Prow()+1, 0 PSAY cCancel 
		Exit
	EndIF

	If	(mv_par07 == 1 .And. SI2->I2_VALOR = 0) .Or. ;
		(mv_par07 != 1 .And. &('SI2->I2_VLMOED'+cMoeda) == 0)
		dbSkip()
		Loop
	EndIF

	nMes:=Month(I2_data)
		
	While nMes==Month(I2_DATA).and.!Eof().and.I2_DATA<=mv_par02 .and.cFilial==I2_FILIAL

		If (mv_par07 == 1 .And. SI2->I2_VALOR == 0) .Or.;
			(mv_par07 != 1 .And. &('SI2->I2_VLMOED'+cMoeda) == 0)
			dbSkip()
			Loop
		EndIF

		nDia :=Day(I2_DATA)
		
		While nMes==Month(I2_DATA).and.!Eof().and.I2_DATA<=mv_par02 .and.;
			cFilial==I2_FILIAL .and.nDia==Day(I2_DATA)

			IF lEnd
				@Prow()+1, 0 PSAY cCancel 
				Exit
			EndIF

			IncRegua()

			If (mv_par07 == 1 .And. SI2->I2_VALOR == 0) .Or.;
				(mv_par07 != 1 .And. &('SI2->I2_VLMOED'+cMoeda) == 0)
				dbSkip()
				Loop
			EndIF
		
			IF li > 58
				li++
				IF nQuebra>0 .And. (nTotDiaD#0 .or. nTotDiaC#0)
					@li,030 PSAY cTransp
					If nTotDiaD # 0
						 @li,095 PSAY nTotDiaD   Picture tm(nTotDiaD,17)
					EndIf
					If nTotDiaC # 0
						 @li,115 PSAY nTotDiaC   Picture tm(nTotDiaC,17)
					EndIf
				EndIF
				IF m_pag==mv_par04
					m_pag:=2
				EndIF
				li++
				ConCgcCabec(Titulo,cabec1,cabec2,nomeprog,tamanho,, mv_par02)
				IF nQuebra>0 .And. (nTotDiaD#0 .or. nTotDiaC#0)
					@li,030 PSAY cTran
					If nTotDiaD # 0
						@li,095 PSAY nTotDiaD   Picture tm(nTotDiaD,17)
					End
					If nTotDiaC # 0
						@li,115 PSAY nTotDiaC   Picture tm(nTotDiac,17)
					End
					li++
				EndIF
				nLinCab := li
				nQuebra :=1
			EndIF   

			*** "X" - Debito e Credito       ***
			*** "D" - Debito                 ***
			*** "C" - Credito                ***
			*** "-" - Historico Complementar ***

				If cAsiento <> I2_NUM
                   
                   	If cAsiento <> "" 
                   		li++
                   	EndIf

					cAsiento := I2_NUM

					@li,000 PSAY STR0019 + ": " + I2_NUM
					@li,100 PSAY STR0006 + ": " + DTOC(I2_DATA)
					li++
					@li,000 PSAY STR0020
					@li,027 PSAY STR0021 + " " + STR0020
					@li,054 PSAY STR0022
					@li,106 PSAY STR0024
					@li,125 PSAY STR0023
					li++
					@li,000 PSAY Replicate("-",132)
					li++
					
				EndIf
			iiF(I2_DC == "X" ,nRepLanc := 2, nRepLanc := 1)			
			For nLanc = 1 TO nRepLanc
				If cDigVer == "S"
					If !Empty(I2_DEBITO) .and. nLanc == 1 .and. I2_DC != "-"
						cConta := I2_DEBITO
						@li,000 PSAY AllTrim(I2_DEBITO)+SI2->I2_DCD
					ElseIf I2_DC != "-"
						cConta := I2_CREDITO
						@li,000 PSAY allTrim(I2_CREDITO)+SI2->I2_DCC
					EndIf
				Else
					If !Empty(I2_DEBITO) .and. nLanc == 1 .and. I2_DC != "-"
						cConta := I2_DEBITO
						@li,000 PSAY AllTrim(I2_DEBITO)
					ElseIf I2_DC != "-"
						cConta := I2_CREDITO
						@li,000 PSAY allTrim(I2_CREDITO)
					EndIf
				EndIf
				
				If SI1->(dbSeek(xFilial("SI1")+cConta))
					@li,027 PSAY allTrim(SI1->I1_DESC)
				EndIf
				
				@li,054 PSAY allTrim(I2_HIST)
				
				IF I2_DC == "D" .OR. (I2_DC == "X" .and. nLanc == 1 )
					If mv_par07 == 1
						@li,095 PSAY I2_VALOR   Picture tm(I2_VALOR,17)
						nTotDeb +=I2_VALOR
						nTotDiad+=I2_VALOR
						nTotMesD+=I2_VALOR
					Else
						@li,095 PSAY I2_VLMOED&cMoeda  Picture tm(I2_VLMOED&cMoeda,17)
						nTotDeb +=I2_VLMOED&cMoeda
						nTotDiad+=I2_VLMOED&cMoeda
						nTotMesD+=I2_VLMOED&cMoeda
					EndIf
				EndIF
				
				IF I2_DC == "C" .OR. (I2_DC == "X" .and. nLanc == 2 )
					If mv_par07 == 1
						@li,115 PSAY I2_VALOR Picture tm(I2_VALOR,17)
						nTotCred+=I2_VALOR
						nTotdiac+=I2_VALOR
						nTotMesc+=I2_VALOR
					Else
						@li,115 PSAY I2_VLMOED&cMoeda Picture tm(I2_VLMOED&cMoeda,17)
						nTotCred+=I2_VLMOED&cMoeda
						nTotDiaC+=I2_VLMOED&cMoeda
						nTotMesC+=I2_VLMOED&cMoeda
					EndIf
				EndIF
				Iif(nRepLanc == 2, li++,)
			End For 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Complemento de Historico - Tratamento                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lComplHist := .T.
			dSI2Data   := SI2->I2_DATA
			cSI2Num    := SI2->I2_NUM
			cSI2EmpFil := SI2->I2_EMPORIG+SI2->I2_FILORIG
			nSI2Reg    := RecNo()
			dbSkip()
			While ( !Eof()						.And.;
					SI2->I2_DATA == dSI2Data	.And.;
					SI2->I2_NUM  == cSI2Num		.And.;
					lComplHist )
				If ( SI2->I2_EMPORIG+SI2->I2_FILORIG  == cSI2EmpFil )
					If ( SI2->I2_DC == "-" )
						li++
						IF li > 58
							IF m_pag==mv_par04
								m_pag:=2
							EndIf
							If ( m_pag < mv_par04 .And. ;
								( nTotDiaD # 0 .or. nTotDiaC # 0 ) )      /* alterado de > para < */
								@li,030 PSAY cTransp
								If nTotDiaD # 0
									@li,095 PSAY nTotDiad Picture tm(nTotDiad,17)
								EndIf
								If nTotDiaC # 0
									@li,115 PSAY nTotDiac Picture tm(nTotDiac,17)
								EndIf
							EndIF
							li++
							ConCgcCabec(Titulo,cabec1,cabec2,nomeprog,tamanho,, mv_par02)
							If (nTotDiaD # 0 .or. nTotDiaC # 0 )
								@li,030  PSAY cTran
								If nTotDiaD # 0
									@li,095 PSAY nTotDiad Picture tm(nTotDiad,17)
								EndIf
								If nTotDiaC # 0
									@li,115 PSAY nTotDiac  Picture tm(nTotDiac,17)
								EndIf
							EndIf
							li++                /* incluido */
							nLinCab := li
						EndIf
						@li,054 PSAY allTrim(I2_HIST)						
					Else
						lComplHist := .F.
					EndIf
				EndIf
				dbSelectArea("SI2")
				dbSkip()
			End
			dbSelectArea("SI2")
			dbGoto(nSI2Reg)
			dDataAnte := I2_DATA
			dbSkip()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se for Complemente de Historico Salta                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While ( !Eof() .And. SI2->I2_DC=="-" )
				dbSelectArea("SI2")
				dbSkip()
			End	

			li++
			IF li > 58
				IF m_pag==mv_par04
					m_pag:=2
				End
				If (nTotDiaD # 0 .or. nTotDiaC # 0 )
					@li,030  PSAY cTransp
					If nTotDiaD # 0
						@li,095 PSAY nTotDiad Picture tm(nTotDiad,17)
					EndIf
					If nTotDiaC # 0
						@li,115 PSAY nTotDiac  Picture tm(nTotDiac,17)
					EndIf
				EndIf
				li++
				ConCgcCabec(Titulo,cabec1,cabec2,nomeprog,tamanho,, mv_par02)
				If (nTotDiaD # 0 .or. nTotDiaC # 0 )
					@li,030  PSAY cTran
					If nTotDiaD # 0
						@li,095 PSAY nTotDiad Picture tm(nTotDiad,17)
					EndIf
					If nTotDiaC # 0
						@li,115 PSAY nTotDiac Picture tm(nTotDiac,17)
					EndIf
				EndIf
				li++
				nLinCab := li
			EndIF
		EndDO
		If lEnd
			Exit
		Endif	
		IF (nTotDiad+nTotDiac)>0
			li++
			@li,030 PSAY cTotDia 
			@li,095 PSAY nTotDiad Picture  tm(nTotDiad,17)
			@li,115 PSAY nTotDiac Picture  tm(nTotDiac,17)
			nTotDiad:=0
			nTotDiac:=0
			li+=2
		EndIF
	EndDO
	If lEnd
		Exit
	End	
	IF (nTotMesd+nTotMesc)>0
		@li,030 PSAY cTotMes
		@li,095 PSAY nTotMesd Picture tm(nTotMesd,17)
		@li,115 PSAY nTotMesc Picture tm(nTotMesc,17)
		nTotMesD:=0
		nTotMesC:=0
		li+=2
	EndIF
EndDO

IF (nTotDiad+nTotDiac)>0 .And. !lEnd
	li++
	@li,030 PSAY cTotDia
	@li,095 PSAY nTotDiad Picture tm(nTotDiad,17)
	@li,115 PSAY nTotDiac Picture tm(nTotDiac,17)
	li++

	@li,030 PSAY cTotMes
	@li,095 PSAY nTotMesd Picture tm(nTotMesd,17)
	@li,115 PSAY nTotMesc Picture tm(nTotMesc,17)
	li++
EndIF

IF (nTotDeb+nTotCred)>0 .And. !lEnd
	@li,030 PSAY cTotGer
	@li,095 PSAY nTotDeb  Picture tm(nTotDeb,17)
	@li,115 PSAY nTotCred Picture tm(nTotCred,17)
EndIF

dbSelectarea("SI2")
dbSetOrder(1)
DbClearFilter()

If mv_par05 == 1
	Conr040(lExterno,wnRel)
EndIf
Pergunte( "COR082", .F. )
If mv_par06 == 1
	Conr350(lExterno,wnRel)
EndIf		

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
End
MS_FLUSH()

Return


