#INCLUDE "ImprOP.ch"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE "SDIC.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImprOP   ³ Autor ³ William Martinez Yong ³ Data ³ 30-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Ordens de Pagamento                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ImprOP()

Local cTitulo  := OemToAnsi(STR0001) //"Impressao das Ordens de Pagamento"
Local cNomeProg:= "IMPROP"
Local cPerg    := "IMPROP"
Local nTamanho := "P"
Local aPerg    := {}
Local cIndex   := Criatrab(NIL,.F.)
Local cFiltro  := ""    
    
Private nTipo  := 15

Aadd(aPerg,{cPerg,"01","Data de            ?","De Fecha          ?","From Date          ?","mv_ch1","D",8,0,0,"G"," ","mv_par01"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"02","Data ate           ?","Hasta Fecha       ?","To Date            ?","mv_ch2","D",8,0,0,"G"," ","mv_par02"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"03","De Ordem de Pgto   ?","De Orden de Pago  ?","From Payment Order ?","mv_ch3","C",6,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"04","Ate Ordem de Pgto  ?","Hasta Orden de Pago","To Payment Order   ?","mv_ch4","C",6,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"05","Fornecedor de      ?","De Proveedor      ?","From Supplier      ?","mv_ch5","C",6,0,0,"G"," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{cPerg,"06","Fornecedor ate     ?","Hasta Proveedor   ?","To Supplier        ?","mv_ch6","C",6,0,0,"G"," ","mv_par06"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{cPerg,"07","Qual moeda         ?","Cual moneda       ?","Which currency     ?","mv_ch7","N",1,0,1,"C"," ","mv_par07","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})

CreateSX1(aPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                        ³
//³ mv_par01			// Data De                              ³
//³ mv_par02			// Data Ate                             ³
//³ mv_par03			// De  Ordem de Pago                    ³
//³ mv_par04			// Ate Ordem de Pago                    ³
//³ mv_par05			// Fornecedor De                        ³
//³ mv_par06			// Fornecedor Ate                       ³
//³ mv_par07			// Qual moeda                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel:= SetPrint("IMPROP",cTitulo,cPerg,nTamanho,.F.,.T.,,,,,nTamanho)

SetDefault()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preparacao do arquivo de trabalho                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEK")
dbSetOrder(3)
cFiltro		+= 'DTOS(EK_EMISSAO) >= "'+DTOS(mv_par01)+'" .AND. DTOS(EK_EMISSAO) <= "'+DTOS(mv_par02)+'" .AND.'
cFiltro		+= 'EK_ORDPAGO >= "'+mv_par03+'" .AND. EK_ORDPAGO <= "'+mv_par04+'" .AND. '
cFiltro		+= 'EK_PESSOA >= "'+mv_par05+'" .AND. EK_PESSOA <= "'+mv_par06+'"'

IndRegua("SEK",cIndex,Indexkey(),,cFiltro)
nIndex := RetIndex("SEK")
#IFNDEF TOP
	DbSetIndex(cIndex+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
DbGotop()

RptStatus({|lEnd| ImprOPImp(@lEnd,cTitulo,wnRel,nTamanho,cNomeProg)},cTitulo)

EndPrint()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice temporario                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEK")
Retindex("SEK")

If File(cIndex+OrdBagExt())
	Ferase(cIndex+OrdBagExt())
Endif

Return Nil
                        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprOPImp ³ Autor ³ William Martinez Yong ³ Data ³ 30-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao das Ordens de Pagamento                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprOPImp(lEnd,cTitulo,wnRel,nTamanho,cNomeProg)

Local nLin		:= 80
Local nMoeda    := 0
Local Cabec1 	:= ""
Local Cabec2 	:= ""
Local cFrmPgto  := ""
Local lOk    	:= .F.
Local cFornece, cOrdPago
Local nBaixa, nTotal := 0
Local nBaixaMd1, nTotMd1, i
Local aNFs := {},aPgtos := {}    
Local nVlrTot := 0 , nVlrMd1 := 0
Local cMoeda  := ""
Local cMoedaRel := GetMv("MV_MOEDA"+Str(mv_par07,1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(RecCount())

dbGotop()
While !Eof()
	IncRegua()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0002) //"CANCELADO PELO OPERADOR"
		Exit
	Endif

   	nMoeda := Max(Val(EK_MOEDA),1)    
	cFornece    := EK_PESSOA
	cOrdPago	:= EK_ORDPAGO
	aNFs		:= {}
	aPgtos   	:= {}
	nTotal		:= 0
	nTotMd1		:= 0
	lOk 		:= .F.

	Do While !Eof() .and. (EK_ORDPAGO == cOrdPago)
	   	nMoeda := Max(Val(EK_MOEDA),1)
		If Empty(EK_TIPODOC)
			nBaixa		:= EK_VALOR+EK_JUROS-EK_DESCONT
			nTotal		+= xMoeda(nBaixa,nMoeda,mv_par07,EK_EMISSAO)
			nBaixaMd1	:= IIf(nMoeda==1 .And. MV_PAR07==1,nBaixa,xMoeda(EK_VALOR+EK_JUROS-EK_DESCONT,nMoeda,1,EK_EMISSAO))
			nTotMd1		+= nBaixaMd1                            
			cMoeda      :=GetMv("MV_MOEDA"+EK_MOEDA)
			Aadd(aNfs,{EK_SERIE,EK_NUM,nBaixa,cMoeda,EK_VENCTO,nBaixaMd1})
		Else                   
			AAdd(aPgtos,{	EK_SERIE,EK_NUM,EK_VALOR,GetMv("MV_MOEDA"+EK_MOEDA),EK_BANCO,EK_AGENCIA,;
							EK_CONTA,EK_VENCTO,EK_TIPO,EK_VLMOED1,EK_VENCTO})
		EndIf
		DbSkip()
		lOk := .T.
	EndDo                                           

	// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
	//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
	//ORDEM DE PAGAMENTO DOS SEGUINTES DOCUMENTOS:                          
	//SER/NUMERO         VALOR PAGO        MOEDA      VENCTO           VALOR EM 
	//XXX XXXXXXXXXXXXX  999,999,999,999.99      XX         99/99/99      999,999,999,999.99

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona fornecedor                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(cFornece)
	
	If nTotal > 0
		ImprOPCab(cOrdpago,@nLin,Cabec1,Cabec2,cTitulo,cNomeProg,nTamanho)
		@ nLin, 000 PSAY OemToAnsi(STR0003) //"ORDEM DE PAGAMENTO DOS SEGUINTES DOCUMENTOS:"
		nLin++		
		@ nLin, 000 PSAY OemToAnsi(STR0004)+GetMv("MV_MOEDA1") //"SER/NUMERO              PARCELA      VALOR PAGO              MOEDA      EMISSAO       VALOR EM "
		For i := 1 to Len(aNfs)
			nLin++
			If nLin > 50
				nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
			EndIf
			@ nLin, 000 PSAY aNfs[i][1] 
			@ nLin, 004 PSAY Alltrim(aNfs[i][2])  
			@ nLin, 019 PSAY aNfs[i][3]	PICTURE FieldDic("EK_VALOR",SD_FPICTURE,"SEK")
			@ nLin, 040 PSAY aNfs[i][4]
			@ nLin, 051 PSAY aNfs[i][5]
			@ nLin, 061 PSAY aNfs[i][6]	PICTURE FieldDic("EK_VLMOED1",SD_FPICTURE,"SEK")
		Next

		nLin++
		If Len(aPgtos) > 0
			nLin++            			
			@ nLin,000 PSAY OemToAnsi(STR0005) //"NO SEGUINTE DETALHE (CHEQUE/LETRA/DINHEIRO/TRANSFERENCIA):"
			nLin++            			
			If cPaisLoc == "ARG"
			   @ nLin,020 PSAY OemToAnsi(STR0016) //"(GANANCIAS(GN)/INGRESOS BRUTOS(IB)):"               
			   nLin++						   
			EndIf 
			nLin++            												
			@ nLin,000 PSAY OemToAnsi(STR0013) //"SER/NUMERO              TIPO                  VALOR PAGO               MOEDA       BCO       AGENCIA       CONTA            VENCTO"
			For i := 1 To Len(aPgtos)
				nLin++
				If nLin > 50
					nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
				EndIf

				If aPgtos[i][9] == "1"
					cFrmPgto := STR0006 //"Ef"
				ElseIf aPgtos[i][9] == "2"
					cFrmPgto := STR0007 //"Tr"
				ElseIf aPgtos[i][9] == "3"
					cFrmPgto := STR0008 //"Ch"
				ElseIf aPgtos[i][9] == "4"
					cFrmPgto := STR0009 //"Lt"
				ElseIf aPgtos[i][9] == "5"     //Ganancias
					cFrmPgto := STR0014 //"GN"					
				ElseIf aPgtos[i][9] == "6"     //Ingressos Brutos
					cFrmPgto := STR0015 //"IB"										
				Else
					cFrmPgto := " "				
				EndIf

				// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
				//PAGAMENTOS MEDIATOS E IMEDIATOS (CH/LT/EF/TF):
				//SER/NUMERO         TIPO             VALOR PAGO               MOEDA       BCO       AGENCIA       CONTA            VENCTO    
				//XXX XXXXXXXXXXXXX  XXXXXXXXXXXXXXX  999,999,999,999.99       XX          XXX       XXXXX         XXXXXXXXXX       99/99/99    				

				@ nLin,000 PSAY aPgtos[i][1]   //Ser
				@ nLin,004 PSAY aPgtos[i][2]   //Numero
				@ nLin,019 PSAY cFrmPgto        //Tipo
				@ nLin,023 PSAY aPgtos[i][3] PICTURE FieldDic("EK_VALOR",SD_FPICTURE,"SEK")
				@ nLin,043 PSAY aPgtos[i][4]   //moeda
				@ nLin,051 PSAY aPgtos[i][5]   //banco
				@ nLin,055 PSAY aPgtos[i][6]   //agencia
				@ nLin,061 PSAY aPgtos[i][7]   //conta
				@ nLin,072 PSAY aPgtos[i][8]   //vencto
										
				nVlrTot +=nTotal 
				nVlrMd1 +=nTotMd1						
			Next
		EndIf
		nLin := 55
		@ nLin,000		    PSAY OemToAnsi(STR0010)+Alltrim(cMoedaRel)+" : "  //"TOTAL EM MOEDA :"
		@ nLin,PCOL()+1	PSAY nTotal  PICTURE FieldDic("EK_VALOR",SD_FPICTURE,"SEK")
		nVlrTot := 0
		nLin ++
		@ nLin,000 PSay __PrtThinLine()
        nLin := 60  // Como ja imprimiu uma Ordem de Pgto nessa pagina, forcar para mudar de pagina                   
	EndIf
	
	dbSelectArea("SEK")
	If !lOk
		dbSkip()
	EndIf
End    

Roda()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprOPCab ³ Autor ³ William Martinez Yong ³ Data ³ 30-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os dados basicos da Ordem de Pagamento, como numero  ³±± 
±±³          ³ e favorecido.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprOpCab(cOrdpago,nLin,Cabec1,Cabec2,cTitulo,cNomeProg,nTamanho)

Local dData    := dDataBase()      
          
If nLin > 50
	nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
EndIf     
                               
@ nLin,000 PSay __PrtThinLine()
nLin++
@ nLin,051 PSAY OemToAnsi(STR0011)+cOrdPago+" " //"ORDEM DE PGTO NR "
nLin++
@ nLin,070 PSAY dData 
nLin+=4
@ nLin,000	PSAY OemToAnsi(STR0012)+SA1->A1_PESSOA+" - "+SA1->A1_NOME //"BENEFICIARIO: "
nLin++
@ nLin,000 PSay __PrtThinLine()
nLin++

Return Nil