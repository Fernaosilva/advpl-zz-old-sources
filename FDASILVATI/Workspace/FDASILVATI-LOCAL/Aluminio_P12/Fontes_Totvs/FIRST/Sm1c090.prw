#INCLUDE "SM1C090.ch"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE "SDIC.CH"


//Campos do array aNFs
#DEFINE _NFSERIE     01
#DEFINE _NFNUMERO    02
#DEFINE _NFPARCELA   03
#DEFINE _NFVLRBAIXA  04
#DEFINE _NFMOEDA     05
#DEFINE _NFEMISSAO   06
#DEFINE _NFVLRBAIXA1 07
#DEFINE _NFTIPO      08
#DEFINE _NFVENCTO    09

//Campos do array aReceb
#DEFINE _RCSERIE     01
#DEFINE _RCNUMERO    02
#DEFINE _RCVLRBAIXA  03
#DEFINE _RCMOEDA     04
#DEFINE _RCBANCO     05
#DEFINE _RCAGENCIA   06
#DEFINE _RCCONTA     07
#DEFINE _RCVENCTO    08
#DEFINE _RCTIPODOC   09
#DEFINE _RCVLRMOED1  10
#DEFINE _RCEMISSAO   11

//Campos do array aRetenc
#DEFINE _RTTIPORET   01
#DEFINE _RTNUMERO    02
#DEFINE _RTVALOR     03
#DEFINE _RTMOEDA     04

//Campos do array aNCC
#DEFINE _NCSERIE     01
#DEFINE _NCNUMERO    02
#DEFINE _NCVALOR     03
#DEFINE _NCMOEDA     04

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C090  ³ Autor ³ Julio Cesar           ³ Data ³ 17-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Recebimentos                                    ³±±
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
Function SM1C090()

Local cTitulo  := ""
Local cNomeProg:= "SM1C090"
Local cPerg    := "M1C090"
Local nTamanho := "M"
Local aPerg    := {}
Local cIndex   := Criatrab(NIL,.F.)
Local cFiltro  := ""
Local cIndexRec:= ""

Aadd(aPerg,{"M1C090","01","Data de            ?","¨De Fecha          ?","From Date          ?","mv_ch1","D",8,0,0,"G"," ","mv_par01"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C090","02","Data ate           ?","¨A  Fecha          ?","To Date            ?","mv_ch2","D",8,0,0,"G"," ","mv_par02"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C090","03","De Recebimento     ?","¨De Recibo         ?","From Receipt       ?","mv_ch3","C",6,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C090","04","Ate Recebimento    ?","¨A  Recibo         ?","To Receipt         ?","mv_ch4","C",6,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C090","05","Cliente de         ?","¨De Cliente        ?","From Custommer     ?","mv_ch5","C",6,0,0,"G"," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{"M1C090","06","Cliente ate        ?","¨A Cliente         ?","To Custommer       ?","mv_ch6","C",6,0,0,"G"," ","mv_par06"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{"M1C090","07","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch7","N",1,0,1,"C"," ","mv_par07","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
Aadd(aPerg,{"M1C090","08","Outras moedas      ?","Otras monedas      ?","Other currencies   ?","mv_ch8","N",1,0,1,"C"," ","mv_par08","Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                        ³
//³ mv_par01			// Data De                              ³
//³ mv_par02			// Data Ate                             ³
//³ mv_par03			// De  Recibo                           ³
//³ mv_par04			// Ate Recibo                           ³
//³ mv_par05			// Cliente De                           ³
//³ mv_par06			// Cliente Ate                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas SELecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitulo  := OemToAnsi(STR0001)   //"Impressao dos Recebimentos
wnRel:= SetPrint("SM1C090",cTitulo,cPerg,nTamanho,.F.,.T.)

SetDefault()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preparacao do arquivo de trabalho                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEL")
dbSetOrder(4)
cFiltro	+= 'DTOS(EL_EMISSAO) >= "'+DTOS(mv_par01)+'" .AND. DTOS(EL_EMISSAO) <= "'+DTOS(mv_par02)+'" .AND.'
cFiltro	+= 'EL_RECIBO >= "'+mv_par03+'" .AND. EL_RECIBO <= "'+mv_par04+'" .AND. '
cFiltro	+= 'EL_PESSOA >= "'+mv_par05+'" .AND. EL_PESSOA <= "'+mv_par06+'"'

cIndexRec := "EL_RECIBO+EL_TIPODOC+EL_NUMERO+EL_PARCELA+EL_TIPO"
IndRegua("SEL",cIndex,cIndexRec,,cFiltro)
nIndex := RetIndex("SEL")
cTitulo  := OemToAnsi(STR0001)+OemToAnsi(STR0029)+GetMV("MV_MOEDA"+Str(mv_par07,1)) //"Impressao dos Recebimentos em <nome da moeda>"###" em "
#IFNDEF TOP
	DbSetIndex(cIndex+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
DbGotop()

RptStatus({|lEnd| SM1C090Imp(@lEnd,cTitulo,wnRel,nTamanho,cNomeProg)},cTitulo)

EndPrint()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice temporario                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEL")
Retindex("SEL")

If File(cIndex+OrdBagExt())
	Ferase(cIndex+OrdBagExt())
Endif

Return Nil
                        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SM1C090Imp³ Autor ³ Julio Cesar           ³ Data ³ 17-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao dos Recebimentos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SM1C090Imp(lEnd,cTitulo,wnRel,nTamanho,cNomeProg)

Local nLin		 := 80
Local Cabec1 	 := ""
Local Cabec2 	 := ""
Local cFrmPgto   := ""
Local cCliente   := ""
Local cRecibo    := ""
Local cTipoDoc   := ""
Local cRetencao  := ""
Local nMoeda     := 0
Local nTotalReceb:= 0
Local nTotalGeral:=0
Local nBaixaMd1
Local nTotMd1	 := 0
Local nValReceb	 := 0
Local nQtdRetenc := 0  //Qtde de documentos de retencao usados no recibo
Local nI
Local nTotalRet  := 0
Local nTotalLiq  := 0
Local nDecimais  := MsDecimais(Str(mv_par07,1))
Local nDecimais1 := MsDecimais("1")
Local nTotGerRet := 0
Local nValOrig   := 0
Local aNFs       := {}
Local aReceb     := {}
Local aRetenc    := {}
Local aNCC       := {}
Local dDataEmis
Local lOk    	 := .F.
Local oSetPrint := GetObjPrinter()

oSetPrint:SendPrtInfo()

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

   	nMoeda := Max(Val(EL_MOEDA),1)
	If MV_PAR08 == 2
    	If nMoeda != MV_PAR07
        	dbSkip()
            Loop
		EndIf
  	EndIf              
    
	cCliente := EL_PESSOA
	cRecibo	 := EL_RECIBO
	dDataEmis:= EL_EMISSAO
	aNFs	 := {}
	aReceb   := {}
	aRetenc  := {}	
	aNCC     := {}
	lOk 	 := .F.
	nTotalReceb:= 0
	nQtdRetenc := 0	
	nTotalRet  := 0
	Do While !Eof() .and. (EL_RECIBO == cRecibo)
	   	nMoeda := Max(Val(EL_MOEDA),1)
		If MV_PAR08 == 2
    		If nMoeda != MV_PAR07
        		dbSkip()
            	Loop
			EndIf
  		EndIf    
        
        nValReceb  := Round(xMoeda(EL_VALOR-EL_DESCONT,nMoeda,mv_par07,EL_EMISSAO,nDecimais+1),nDecimais)
        nValOrig   := EL_VALOR - EL_DESCONT
		If EL_TIPO == "5" .And. !Empty(EL_TIPODOC)   //NCC gerada pelo recibo	           
		   Aadd(aNCC,{EL_SERIE,EL_NUMERO,nValReceb,EL_MOEDA})        
		ElseIf Empty(EL_TPCRED)                      //Documentos baixados
		   nBaixaMd1	:= Round(xMoeda(nValOrig,nMoeda,1,EL_EMISSAO,nDecimais1+1),nDecimais1)
		   nTotMd1		+= nBaixaMd1
		   nTotalReceb  += nValReceb
		   Aadd(aNfs,{EL_SERIE,EL_NUMERO,EL_PARCELA,nValReceb,EL_MOEDA,EL_EMISSAO,nBaixaMd1,EL_TIPO,;
			           EL_VENCTO})
		ElseIf cPaisLoc == "ARG" .And. EL_TIPODOC >= "6"       //Retencoes(Argentina)
		   If EL_TIPODOC == "6"
		     cRetencao  := "SUSS"
		   ElseIf EL_TIPODOC == "7"
		     cRetencao  := "IVA"		   
		   ElseIf EL_TIPODOC == "8"   //Ingressos Brutos
		     cRetencao  := "IBR"		   
		   ElseIf EL_TIPODOC == "9"   //Ganancias
		     cRetencao  := "GAN"		   
		   EndIf  
		   Aadd(aRetenc,{cRetencao,EL_NUMERO,nValReceb,EL_MOEDA})
		   nQtdRetenc++
		   nTotalRet  += nValReceb
		   nTotGerRet += nTotalRet
		Else                                        //Documentos usados para a baixa
		   AAdd(aReceb,{	EL_SERIE,EL_NUMERO,nValReceb,EL_MOEDA,EL_BANCO,EL_AGENCIA,;
							EL_CONTA,EL_VENCTO,EL_TIPODOC,EL_VLMOED1,EL_EMISSAO})
		EndIf
		DbSkip()
		lOk := .T.
	EndDo
	nTotalGeral		+= nTotalReceb
	// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
	//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
	//ORDEM DE PAGAMENTO DOS SEGUINTES DOCUMENTOS:                          
	//SER/NUMERO              PARCELA      VALOR RECEBIDO          EMISSAO       VALOR EM
	//XXX XXXXXXXXXXXXX       XX           999,999,999,999.99      99/99/99      999,999,999,999.99

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona cliente                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(cCliente)
	
	If nTotalGeral > 0
		ImprRec(cRecibo,@nLin,Cabec1,Cabec2,cTitulo,cNomeProg,nTamanho,dDataEmis)
		@ nLin, 000 PSAY OemToAnsi(STR0003) //"RECEBIMENTO DOS SEGUINTES DOCUMENTOS:"
		nLin++		
		@ nLin, 000 PSAY OemToAnsi(STR0004)+GetMv("MV_MOEDA1") //"SER/NUMERO              PARCELA      VALOR RECEBIDO          EMISSAO       VALOR EM "		
		For nI := 1 to Len(aNfs)   //Documentos baixados
			nLin++
			If nLin > 60
				nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
			EndIf                                                         
			
			If aNFs[nI][8] == "2"
			   cTipoDoc := "NF"
			ElseIf aNFs[nI][8] == "5"
			   cTipoDoc := "NCC"
			ElseIf aNFs[nI][8] == "9"
			   cTipoDoc := "DOC"
			Else
			   cTipoDoc := " "
			EndIf
			
			@ nLin, 000 PSAY aNfs[nI][1]   //Serie
			@ nLin, 004 PSAY aNfs[nI][2]   //Numero
			@ nLin, 022 PSAY aNfs[nI][3]   //Parcela
			@ nLin, 028 PSAY cTipoDoc       //Tipo			
			@ nLin, 036 PSAY aNfs[nI][4]	PICTURE FieldDic("EL_VALOR",SD_FPICTURE,"SEL")  //Vlr. Baixa
			@ nLin, 061 PSAY aNfs[nI][6]   //Emissao
			@ nLin, 074 PSAY aNfs[nI][9]   //Vencimento			
			@ nLin, 084 PSAY aNfs[nI][7]	PICTURE FieldDic("EL_VLMOED1",SD_FPICTURE,"SEL")  //Vlr. Baixa na moeda 1
		Next nI

		nLin++        
        If cPaisLoc == "ARG"  //Retencoes
		   nLin++        
		   @ nLin, 000 PSAY STR0022 + AllTrim(Str(nQtdRetenc)) //"Retencoes: "
		   nLin++		   
		   For nI := 1 to Len(aRetenc)
			  If nLin > 60
				 nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
			  EndIf                                                         
			  @ nLin, 015 PSAY aRetenc[nI][1]   //Tipo de retencao
			  @ nLin, 025 PSAY aRetenc[nI][2]   //Numero
			  @ nLin, 036 PSAY aRetenc[nI][3]  PICTURE FieldDic("EL_VALOR",SD_FPICTURE,"SEL")  //Valor
		      nLin++		   			  
           Next nI
		   nLin++		   			             
		   @ nLin, 000 PSAY STR0023+Transform(nTotalReceb,FieldDic("EL_VALOR",SD_FPICTURE,"SEL")) //"Total de Titulos   : "
		   nLin++		   			             		   
		   @ nLin, 000 PSAY STR0024+Transform(nTotalRet,FieldDic("EL_VALOR",SD_FPICTURE,"SEL"))   //"Total de Retencoes : "
		   nLin++		   			             		   
 	       nTotalLiq  := nTotalReceb - nTotalRet
		   @ nLin, 000 PSAY STR0025+Transform(nTotalLiq,FieldDic("EL_VALOR",SD_FPICTURE,"SEL"))  //"Total Liquido      : "
		Else
		   nLin++		   			             
		   @ nLin, 000 PSAY STR0023+Transform(nTotalReceb,FieldDic("EL_VALOR",SD_FPICTURE,"SEL"))	//"Total de Titulos   : "
        EndIf

        nLin++		   			                     
		If Len(aReceb) > 0  //Documentos usados para a baixa
			nLin++            			
			@ nLin,000 PSAY OemToAnsi(STR0005) //"RECEBIMENTOS MEDIATOS E IMEDIATOS (CH/LT/EF/TF):"
			nLin++
			@ nLin,000 PSAY OemToAnsi(STR0006) //"SER/NUMERO              TIPO                  VALOR RECEBIDO           MOEDA       BCO       AGENCIA       CONTA            VENCTO"
			For nI := 1 To Len(aReceb)
				nLin++
				If nLin > 60
					nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
				EndIf

				If aReceb[nI][9] == "1"
					cFrmPgto := STR0007 //"Dinheiro"
				ElseIf aReceb[nI][9] == "2"
					cFrmPgto := STR0008 //"Transferencia"
				ElseIf aReceb[nI][9] == "3"
					cFrmPgto := STR0009 //"Cheque"
				ElseIf aReceb[nI][9] == "4"
					cFrmPgto := STR0010 //"Letra"
				ElseIf aReceb[nI][9] == "5"
					cFrmPgto := STR0017 //"Nota de Credito"
				ElseIf aReceb[nI][9] == "6"
					cFrmPgto := STR0018 //"SUSS"					
				ElseIf aReceb[nI][9] == "7"
					cFrmPgto := STR0019 //"Retencao IVA"
				ElseIf aReceb[nI][9] == "8"
					cFrmPgto := STR0020 //"Retencao Ingr. Brutos"
				ElseIf aReceb[nI][9] == "9"
					cFrmPgto := STR0021 //"Retencao Ganancias"										
				Else
					cFrmPgto := " "				
				EndIf
				// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
				//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
				//RECEBIMENTOS MEDIATOS E IMEDIATOS (CH/LT/EF/TF):
				//SER/NUMERO              TIPO                  VALOR RECEBIDO           BCO       AGENCIA       CONTA            VENCTO    
				//XXX XXXXXXXXXXXXX       XXXXXXXXXXXXXXX       999,999,999,999.99       XXX       XXXXX         XXXXXXXXXX       99/99/99    				

				@ nLin,000 PSAY aReceb[nI][1]    //Serie
				@ nLin,004 PSAY aReceb[nI][2]    //Numero
				@ nLin,024 PSAY cFrmPgto         //Forma 
				@ nLin,045 PSAY aReceb[nI][3] PICTURE FieldDic(STR0011,SD_FPICTURE,"SEL") //"EL_VALOR"
				@ nLin,071 PSAY aReceb[nI][5]   //Banco 
				@ nLin,081 PSAY aReceb[nI][6]   //Agencia
				@ nLin,095 PSAY aReceb[nI][7]   //Conta
				@ nLin,112 PSAY aReceb[nI][8]   //Vencimento 										 
			Next nI
		EndIf
		
		nLin++
		If Len(aNCC) > 0   //NCCs geradas pelo Recibo 
		    nLin++            			
			@ nLin,000 PSAY STR0026 //"Nota de Credito gerada: "
		    For nI := 1 to Len(aNCC)
			   nLin++
			   If nLin > 60
				  nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
			   EndIf                                                         
			   @ nLin, 015 PSAY aNCC[nI][1]   //Serie
			   @ nLin, 025 PSAY aNCC[nI][2]   //Numero
			   @ nLin, 036 PSAY aNCC[nI][3]  PICTURE FieldDic("EL_VALOR",SD_FPICTURE,"SEL")  //Valor
			Next nI
		EndIf
		nLin := nLin+3                
	EndIf
	
	dbSelectArea("SEL")
	If !lOk
		dbSkip()
	EndIf
End    

If nTotalGeral > 0
	nLin ++
	@ nLin,000 PSay __PrtThinLine()
	nLin ++
	@ nLin,000 PSAY OemToAnsi(STR0012) //"TOTAL GERAL : "
	@ nLin,036 PSAY nTotalGeral  PICTURE FieldDic("EL_VALOR",SD_FPICTURE,"SEL")
	nLin++
	@ nLin,000	PSAY OemToAnsi(STR0013)+Alltrim(GetMv("MV_MOEDA1"))+" : " //"TOTAL EM "
	@ nLin,036	PSAY nTotMd1 PICTURE FieldDic("EL_VALOR",SD_FPICTURE,"SEL")
	nLin ++
	If cPaisLoc == "ARG"
	   @ nLin,000	PSAY STR0027 //"TOTAL GERAL DE RETENCOES : "
	   @ nLin,036	PSAY nTotGerRet PICTURE FieldDic("EL_VALOR",SD_FPICTURE,"SEL")
	   nLin ++	
	EndIf
	@ nLin,000 PSay __PrtThinLine()
	nLin ++	
EndIf     

Roda()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprRec   ³ Autor ³ Julio Cesar           ³ Data ³ 17-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os dados basicos do Recebimento, como numero         ³±± 
±±³          ³ e favorecido.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprRec(cRecibo,nLin,Cabec1,Cabec2,cTitulo,cNomeProg,nTamanho,dDataEmis)
          
If nLin > 60
	nLin := Cabec(cTitulo,Cabec1,Cabec2,cNomeProg,nTamanho)+1
EndIf     
                               
@ nLin,000 PSay __PrtThinLine()
nLin++
@ nLin,000 		PSAY OemToAnsi(STR0014)+cRecibo+" "  //"RECEBIMENTO NR "
@ nLin,PCOL()+2	PSAY OemToAnsi(STR0015)+SA1->A1_PESSOA+" - "+SA1->A1_NOME //"BENEFICIARIO: "
@ nLin,PCOL()+3 PSAY STR0028+DTOC(dDataEmis) //"Data de Emissao: "
nLin++
@ nLin,000 PSay __PrtThinLine()
nLin++

Return Nil