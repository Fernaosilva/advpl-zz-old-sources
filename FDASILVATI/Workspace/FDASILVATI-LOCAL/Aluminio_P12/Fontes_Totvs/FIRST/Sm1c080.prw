#INCLUDE "SM1C080.ch"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE "SDIC.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C080  ³ Autor ³ Julio Cesar           ³ Data ³ 16-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Ordens de Pagamento                             ³±±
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
Function SM1C080()

Local cTitulo  := OemToAnsi(STR0001) //"Impressao das Ordens de Pagamento"
Local cNomeProg:= "SM1C080"
Local cPerg    := "M1C080"
Local nTamanho := "M"
Local aPerg    := {}
Local cIndex   := Criatrab(NIL,.F.)
Local cFiltro  := ""

Aadd(aPerg,{"M1C080","01","Data de            ?","¨De Fecha          ?","From Date          ?","mv_ch1","D",8,0,0,"G"," ","mv_par01"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C080","02","Data ate           ?","¨A  Fecha          ?","To Date            ?","mv_ch2","D",8,0,0,"G"," ","mv_par02"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C080","03","De Ordem de Pgto   ?","¨De Ordem de Pago  ?","From Payment Order ?","mv_ch3","C",6,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C080","04","Ate Ordem de Pgto  ?","¨A  Ordem de Pago  ?","To Payment Order   ?","mv_ch4","C",6,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C080","05","Fornecedor de      ?","¨De Proveedor      ?","From Supplier      ?","mv_ch5","C",6,0,0,"G"," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{"M1C080","06","Fornecedor ate     ?","¨A  Proveedor      ?","To Supplier        ?","mv_ch6","C",6,0,0,"G"," ","mv_par06"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{"M1C080","07","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch7","N",1,0,1,"C"," ","mv_par07","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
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
wnRel:= SetPrint("SM1C080",cTitulo,cPerg,nTamanho,.F.,.T.)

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

RptStatus({|lEnd| SM1C080Imp(@lEnd,cTitulo,wnRel,nTamanho,cNomeProg)},cTitulo)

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
±±³Fun‡…o    ³SM1C080Imp³ Autor ³ Julio Cesar           ³ Data ³ 16-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao das Ordens de Pagamento                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SM1C080Imp(lEnd,cTitulo,wnRel,nTamanho,cNomeProg)

Local nLin		:= 80
Local nMoeda    := 0
Local nTotalOP  := 0
Local nValOP    := 0
Local nBaixa    := 0
Local nTotal    := 0
Local nBaixaMd1,nValorMd1
Local nI
Local nTotMd1   := 0
Local nPosRet   := 0
Local lOk    	:= .F.
Local cFornece  
Local cOrdPago  
Local cbTxt		:= Space(10)
Local cbCont	:= 0
Local Cabec1 	:= ""
Local Cabec2 	:= ""
Local cArray    := ""          
Local cFrmPgto  := ""
Local cTipoRet  := ""
Local cDescMoeda:= ""
Local aNFs      := {}
Local aPgtos    := {}
Local aRets     := {}
Local oSetPrint := GetObjPrinter()

oSetPrint:SendPrtInfo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(RecCount())
dbSelectArea("SEK")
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
	aRets   	:= {}	
	lOk 		:= .F.
	nTotalOP    := 0

	Do While !Eof() .and. (EK_ORDPAGO == cOrdPago)
	    
	    If EK_VALOR == 0 
	       DbSkip()
	       Loop
	    EndIf
	    
	   	nMoeda := Max(Val(EK_MOEDA),1)
        
        nValOP  := EK_VALOR+EK_JUROS-EK_DESCONT
		If Empty(EK_TIPODOC)
			nBaixa		:= nValOP
			nBaixaMd1	:= IIf(nMoeda==1 .And. MV_PAR07==1,nBaixa,xMoeda(EK_VALOR+EK_JUROS-EK_DESCONT,nMoeda,1,EK_EMISSAO))
			nTotalOP    += xMoeda(nValOP,nMoeda,mv_par07,EK_EMISSAO)
			nTotMd1     += xMoeda(nValOP,nMoeda,1,EK_EMISSAO)			
			Aadd(aNfs,{EK_SERIE,EK_NUM,EK_PARCELA,nBaixa,EK_MOEDA,EK_EMISSAO,nBaixaMd1})
		ElseIf (EK_TIPODOC != "3" )  //EK_TIPODOC = "3" -> Retencao                 
			nBaixa		:= nValOP
			AAdd(aPgtos,{	EK_SERIE,EK_NUM,nBaixa,EK_MOEDA,EK_BANCO,EK_AGENCIA,;
							EK_CONTA,EK_VENCTO,EK_TIPO,EK_VLMOED1,EK_EMISSAO})
		EndIf
		DbSkip()
		lOk := .T.
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumular retencoes                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "ARG"	
	   dbSelectArea("SFE")
	   dbSetOrder(2)
	   dbSeek(cOrdPago)
	   While !Eof() .And. FE_ORDPAGO == cOrdPago
		  If FE_RETENC > 0
			 nPosRet  := Ascan(aRets,{|X| X[1]+X[3]==FE_NROCERT+FE_TIPO})
			 If nPosRet ==  0
				Aadd(aRets,{FE_NROCERT,FE_RETENC,FE_TIPO})
			 Else
				aRets[nPosRet][2]:=aRets[nPosRet][2]+FE_RETENC
			 EndIf
		  EndIf
		  dbSkip()
	   EndDo
    EndIf
	
	nTotal		+= nTotalOP		
	// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
	//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
	//ORDEM DE PAGAMENTO DOS SEGUINTES DOCUMENTOS:                          
	//SER/NUMERO              PARCELA      VALOR PAGO              MOEDA      EMISSAO       VALOR EM
	//XXX XXXXXXXXXXXXX       XX           999,999,999,999.99      XX         99/99/99      999,999,999,999.99

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona fornecedor                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(cFornece)
	
	If nTotal > 0
		ImprOP(cOrdpago,@nLin,Cabec1,Cabec2,cTitulo,cNomeProg,nTamanho)
		@ nLin, 000 PSAY OemToAnsi(STR0003) //"ORDEM DE PAGAMENTO DOS SEGUINTES DOCUMENTOS:"
		nLin++		
		@ nLin, 000 PSAY OemToAnsi(STR0004)+GetMv("MV_MOEDA1") //"SER/NUMERO              PARCELA      VALOR PAGO              MOEDA      EMISSAO       VALOR EM "
		For nI := 1 to Len(aNfs)
			nLin++
			If nLin > 60
				nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
			EndIf
			cDescMoeda  := GetMv("MV_MOEDA"+aNfs[nI][5])
			@ nLin, 000 PSAY aNfs[nI][1]
			@ nLin, 004 PSAY aNfs[nI][2] 
			@ nLin, 024 PSAY aNfs[nI][3]
			@ nLin, 037 PSAY aNfs[nI][4]	PICTURE FieldDic("EK_VALOR",SD_FPICTURE,"SEK")
			@ nLin, 061 PSAY cDescMoeda
			@ nLin, 072 PSAY aNfs[nI][6]
			@ nLin, 086 PSAY aNfs[nI][7]	PICTURE FieldDic("EK_VLMOED1",SD_FPICTURE,"SEK")
		Next nI
		nLin++
		If Len(aRets) > 0
			For nI:= 1 to Len(aRets)
				nLin ++                          
				//FE_TIPO = "1" -> Ganancias / FE_TIPO = "2" -> IB
				cTipoRet:=IIf(aRets[nI][3]=="1",OemToAnsi(STR0016),OemToAnsi(STR0017))  //LUCROS#ENT. BR.
				@ nLin,000 PSAY OemToAnsi(STR0019)+cTipoRet+OemToAnsi(STR0020)+aRets[nI][1]  //EMITIDO CERTIFICADO DE RETENCAO DE # NR 
				@ nLin,062 PSAY aRets[nI][2] PICTURE PesqPict("SFE","FE_RETENC")
				If nLin > 60
					nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho) + 1
				EndIf
			Next nI
			nLin++
		EndIf
		nLin++		
		If Len(aPgtos) > 0
			nLin++            			
			@ nLin,000 PSAY OemToAnsi(STR0005) //"PAGAMENTOS MEDIATOS E IMEDIATOS (CH/LT/EF/TF):"
			nLin++
			@ nLin,000 PSAY OemToAnsi(STR0014) //"SER/NUMERO              TIPO                  VALOR PAGO               MOEDA       BCO       AGENCIA       CONTA            VENCTO"
			For nI := 1 To Len(aPgtos)
				nLin++
				If nLin > 60
					nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
				EndIf

				If aPgtos[nI][9] == "1"
					cFrmPgto := STR0006 //"Dinheiro"
				ElseIf aPgtos[nI][9] == "2"
					cFrmPgto := STR0007 //"Transferencia"
				ElseIf aPgtos[nI][9] == "3"
					cFrmPgto := STR0008 //"Cheque"
				ElseIf aPgtos[nI][9] == "4"
					cFrmPgto := STR0009 //"Letra"
				Else
					cFrmPgto := " "				
				EndIf
			    cDescMoeda  := GetMv("MV_MOEDA"+aPgtos[nI][4])        

				// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
				//PAGAMENTOS MEDIATOS E IMEDIATOS (CH/LT/EF/TF):
				//SER/NUMERO              TIPO                  VALOR PAGO               MOEDA       BCO       AGENCIA       CONTA            VENCTO    
				//XXX XXXXXXXXXXXXX       XXXXXXXXXXXXXXX       999,999,999,999.99       XX          XXX       XXXXX         XXXXXXXXXX       99/99/99    				

				@ nLin,000 PSAY aPgtos[nI][1]
				@ nLin,004 PSAY aPgtos[nI][2]
				@ nLin,024 PSAY cFrmPgto
				@ nLin,046 PSAY aPgtos[nI][3] PICTURE FieldDic("EK_VALOR",SD_FPICTURE,"SEK")
				@ nLin,071 PSAY cDescMoeda
				@ nLin,083 PSAY aPgtos[nI][5]
				@ nLin,093 PSAY aPgtos[nI][6]
				@ nLin,107 PSAY aPgtos[nI][7]
				@ nLin,124 PSAY aPgtos[nI][8] 										
			Next nI                             
			nLin := nLin + 2                           
			@ nLin,050 PSAY OemToAnsi(STR0015)+"("+GetMv("MV_SIMB"+Str(mv_par07,1))+"):"       //"TOTAL DA ORDEM DE PAGO "               
			@ nLin,085 PSAY nTotalOP		  PICTURE FieldDic("EK_VALOR",SD_FPICTURE,"SEK")	
		EndIf
		nLin := nLin+3                
	EndIf
	
	dbSelectArea("SEK")
	If !lOk
		dbSkip()
	EndIf
End    
If nTotal > 0
	nLin ++
	@ nLin,000 PSay __PrtThinLine()
	nLin ++
	@ nLin,000	PSAY OemToAnsi(STR0010) //"TOTAL :"
	@ nLin,085	PSAY nTotal  PICTURE FieldDic("EK_VALOR",SD_FPICTURE,"SEK")
	nLin++
	@ nLin,000	PSAY OemToAnsi(STR0011)+Alltrim(GetMv("MV_MOEDA1"))+" : " //"TOTAL EM "
	@ nLin,085	PSAY nTotMd1 PICTURE FieldDic("EK_VALOR",SD_FPICTURE,"SEK")
	nLin ++
	@ nLin,000 PSay __PrtThinLine()
EndIf        

If nLin <> 80
   Roda()
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprOP    ³ Autor ³ Julio Cesar           ³ Data ³ 16-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os dados basicos da Ordem de Pagamento, como numero  ³±± 
±±³          ³ e favorecido.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprOP(cOrdpago,nLin,Cabec1,Cabec2,cTitulo,cNomeProg,nTamanho)
          
If nLin > 60
	nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
EndIf     
                               
@ nLin,000 PSay __PrtThinLine()
nLin++
@ nLin,000 		PSAY OemToAnsi(STR0012)+cOrdPago+" " //"ORDEM DE PGTO NR "
@ nLin,PCOL()+2	PSAY OemToAnsi(STR0013)+SA1->A1_PESSOA+" - "+SA1->A1_NOME //"BENEFICIARIO: "
nLin++
@ nLin,000 PSay __PrtThinLine()
nLin++

Return Nil