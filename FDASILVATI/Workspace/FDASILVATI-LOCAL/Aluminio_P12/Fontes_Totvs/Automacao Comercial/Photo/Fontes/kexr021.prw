#Include "KEXR021.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ KEXR021  ³ Autor ³ Ronaldo 				  ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao dos servicos que foram repetidos					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ BelColor				 							 			   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR021(_aRep)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   cString 	  := "PA1"
Local   aOrd 		  := {}
Local   cDesc1      := STR0001		//"Este programa tem como objetivo imprimir relatorio"
Local   cDesc2      := STR0002		//"da repeticao."
Local   cDesc3      := ""
Local   cPict       := ""
Local   titulo      := STR0003		//"Relatorio de repeticao"
Local   nLin        := 80
Local   Cabec1      := ""
Local   Cabec2      := ""

Private aRegs       := {}  
Private cPerg       := "KER021"
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 132
Private tamanho     := "P"
Private nomeprog    := "KEXR021" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 2, 2, 1, "", 1}  //"Zebrado", 1, "Administracao", 2, 2, 1, "", 1
Private nLastKey    := 0
Private m_pag       := 1
Private wnrel       := "KEXR021" // Coloque aqui o nome do arquivo usado para impressao em disco
Private aRepeticao 

If Alltrim(FunName()) == "KEXA161"
	aRepeticao := _aRep
	aRepeticao := ASORT(aRepeticao,,,{|x,y| (x[2]+SubStr(x[1],1,10)) < (Y[2]+SubStr(Y[1],1,10) )})
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"MV_CH1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"MV_CH2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR0008,STR0008,STR0008,"MV_CH3","C",10,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	   
ValidPerg(aRegs,cPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01  //	Cliente                ³
//³ mv_par02  //	Loja                   ³
//³ mv_par03  //	Envelope               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,IIF(Alltrim(FunName())=="KEXA161","",cPerg),@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,IIF(Alltrim(FunName())=="KEXA161",.F.,))

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := 18		//If(aReturn[4]==1,15,18)

Cabec1 := PadC(OemToAnsi(STR0009),80) 		//"REPETICAO"
Cabec2 := OemToAnsi(STR0010) 	//" ENVELOPE    CLIENTE                NOME                             TELEFONE   "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Kelly Christine    º Data ³  06/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem
Local nTotReg := 0
Local nY
Local cCliente := ""
Local lPrimVez := .T.

If Alltrim(FunName()) == "KEXA161"
	
	cCliente := aRepeticao[1,2]
	
	SetRegua(Len(aRepeticao))
	
	For nY := 1 to Len(aRepeticao)
		
		If lAbortPrint
			@nLin,00 PSAY OemToAnsi(STR0011)		//"*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		IF cCliente <> aRepeticao[nY,2]
			
			@ nLin,000 Psay Replicate("-",80)
			
			nLin := 60  // Quebra pagina por cliente
			
		Endif
		
		If nLin > 55
			If M_PAG <> 1
				Roda(0,"",Tamanho)
			EndIf
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := PROW() + 1		//8
			
			cCliente := aRepeticao[nY,2]
		Endif
		
		DbSelectArea("PA1")
		DbSetOrder(1)
		DbSeek(xFilial("PA1")+aRepeticao[nY,1])
		
		IncRegua()
		//	          1         2         3         4         5         6         7         8
		// 012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//" ENVELOPE    CLIENTE                NOME                             TELEFONE   "
		//"XXXXXXXXXX  XXXXXX-XX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXX
		//"Item       Produto          Descricao              Qtde    Vlr.Unit.    Total"
		//  XX   XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXX  9,999.99  99,999.99  999,999.99"
		
		@ nLin,000	PSAY 	PA1->PA1_ENVELO
		@ nLin,012 	PSAY	PA1->PA1_CODCLI+"-"+PA1->PA1_LOJA
		@ nLin,023 	PSAY	PA1->PA1_NOMCLI
		@ nLin,065	PSAY	PA1->PA1_TELCLI
		
		nLin++
		@ nLin,000 			PSAY 	REPLICATE("-",80)
		nLin++
		@ nLin,000			PSAY  OemToAnsi(STR0012)		//"Item       Produto          Descricao               Qtde    Vlr.Unit.     Total"
		nLin++
		
		dbSelectArea("PA2")
		dbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		
		While	!PA2->(Eof()) .AND. xFilial("PA2") == PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND.;
			PA2->PA2_CLIENT == PA1->PA1_CODCLI .AND. PA2->PA2_LOJA == PA1->PA1_LOJA
			
			If Alltrim(PA2->PA2_NOTA) == "GRAVAR"
				
				//		@ nLin,000	PSAY	OemToAnsi("Produtos : ")
				@ nLin,001 	PSAY	PA2->PA2_ITEM
				@ nLin,006 	PSAY	PA2->PA2_PRODUT
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
				@ nLin,022 PSAY	SubStr(SB1->B1_DESC,1,25)
				
				
				dbSelectArea("PA2")
				
				@ nLin,049 	PSAY	PA2->PA2_QUANT		PICTURE	"@E 9,999.99"
				@ nLin,pCol()+2 	PSAY	PA2->PA2_VRUNIT	PICTURE	"@E 99,999.99"
				@ nLin,pCol()+2 	PSAY	(PA2->PA2_QUANT * PA2->PA2_VRUNIT)		PICTURE	"@E 999,999.99"
				
				nLin++
				
			EndIf
			
			dbSelectArea("PA2")
			dbSkip()
			
		End
		
		nLin++
		nLin++
		
		dbSelectArea("PA1")
		
	Next nY

	@ nLin,000 Psay Replicate("-",80)
		
	Roda(0,"",Tamanho)
	
Else

	mv_par03 := StrZero(Val(mv_par03),10)
		
	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(xFilial("PA1")+mv_par03+mv_par01+mv_par02)
		
		SetRegua(1)
		
		If lAbortPrint
			@nLin,00 PSAY OemToAnsi(STR0011)		//"*** CANCELADO PELO OPERADOR ***"
			Return
		Endif
		
		If nLin > 55
			If M_PAG <> 1
				Roda(0,"",Tamanho)
			EndIf
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := PROW() + 1		//8
			
		Endif
		
		IncRegua()
		
		dbSelectArea("PA2")
		dbSeek(xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		
		While	!PA2->(Eof()) .AND. xFilial("PA2") == PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND.;
			PA2->PA2_CLIENT == PA1->PA1_CODCLI .AND. PA2->PA2_LOJA == PA1->PA1_LOJA
			
			If Alltrim(PA2->PA2_NOTA) == "REPEAT"
				
				If lPrimVez
					
					//	          1         2         3         4         5         6         7         8
					// 012345678901234567890123456789012345678901234567890123456789012345678901234567890
					//" ENVELOPE    CLIENTE                NOME                             TELEFONE   "
					//"XXXXXXXXXX  XXXXXX-XX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXX
					//"Item       Produto          Descricao              Qtde    Vlr.Unit.    Total"
					//  XX   XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXX  9,999.99  99,999.99  999,999.99"
					
					@ nLin,000	PSAY 	PA1->PA1_ENVELO
					@ nLin,012 	PSAY	PA1->PA1_CODCLI+"-"+PA1->PA1_LOJA
					@ nLin,023 	PSAY	PA1->PA1_NOMCLI
					@ nLin,065	PSAY	PA1->PA1_TELCLI
					
					nLin++
					@ nLin,000 			PSAY 	REPLICATE("-",80)
					nLin++
					@ nLin,000			PSAY  OemToAnsi(STR0012)		//"Item       Produto          Descricao               Qtde    Vlr.Unit.     Total"
					nLin++
					
					lPrimVez := .F.
					
				EndIf
				
				//		@ nLin,000	PSAY	OemToAnsi("Produtos : ")
				@ nLin,001 	PSAY	PA2->PA2_ITEM
				@ nLin,006 	PSAY	PA2->PA2_PRODUT
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
				@ nLin,022 PSAY	SubStr(SB1->B1_DESC,1,25)
				
				
				dbSelectArea("PA2")
				
				@ nLin,049 	PSAY	PA2->PA2_QUANT		PICTURE	"@E 9,999.99"
				@ nLin,pCol()+2 	PSAY	PA2->PA2_VRUNIT	PICTURE	"@E 99,999.99"
				@ nLin,pCol()+2 	PSAY	(PA2->PA2_QUANT * PA2->PA2_VRUNIT)		PICTURE	"@E 999,999.99"
				
				nLin++
				
			EndIf
			
			dbSelectArea("PA2")
			dbSkip()
			
		End
		
		nLin++
		nLin++
		
		dbSelectArea("PA1")

		@ nLin,000 Psay Replicate("-",80)
			
		Roda(0,"",Tamanho)
		
	EndIf
	
EndIf

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return