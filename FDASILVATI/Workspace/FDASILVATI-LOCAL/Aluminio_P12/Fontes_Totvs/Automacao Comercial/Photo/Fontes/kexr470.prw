#INCLUDE "rwmake.ch"
#INCLUDE "kexr470.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ KEXR470  ³ Autor ³ Kelly Christine Lopes ³ Data ³ 06/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao de Envelopes Transf. Terceiros (PA1 e PA2)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 							 			   		           ³±±
±±³          ³ Chamada em KEXA460 e KEXA470 (Transf. Env. p/ Terceiros)	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR470()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local   cString 	  := "TA1"
Local   aOrd 		  := {}
Local   cDesc1      := OemToAnsi(STR0001) // Este programa tem como objetivo imprimir relatorio
Local   cDesc2      := OemToAnsi(STR0002) // de acordo com os Envelopes exportados.
Local   cDesc3      := OemToAnsi("")
Local   cPict       := ""
Local   titulo      := OemToAnsi(STR0003) // Relatorio de Envelopes enviados a Terceiros
Local   nLin        := 80
Local   Cabec1      := ""
Local   Cabec2      := ""
Local   imprime     := .T.
Private CbTxt   	  := ""
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 132
Private tamanho     := "G"
Private nomeprog    := "KEXR470" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 2, 2, 1, "", 1}  //"Zebrado", 1, "Administracao", 2, 2, 1, "", 1
Private nLastKey    := 0
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 1
Private wnrel       := "KEXR470" // Coloque aqui o nome do arquivo usado para impressao em disco

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

Cabec1 := OemToAnsi(STR0008) 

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
Local lObsEnv := GetMV("MV_KOBSENV",,.F.)
Local cObs    := ""

dbSelectArea("TA1")
SetRegua(RecCount())
DbGoTop()

While !EOF()

   If lAbortPrint
      @nLin,00 PSAY OemToAnsi(STR0006)	// *** CANCELADO PELO OPERADOR ***
      Exit
   Endif

   If nLin > 55 
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := PROW() + 1		//8
   Endif                                                                              

	IncRegua()   
        
   @ nLin,000 			PSAY 	TA1->PA1_ENVELO
   @ nLin,pCol()+3	    PSAY	SubStr(Status(TA1->PA1_FLGSTA),1,20)
   @ nLin,pCol()+3 	PSAY	TA1->PA1_DTAINC
   @ nLin,pCol()+3 	PSAY	TA1->PA1_DTAPRE   
   @ nLin,pCol()+3 	PSAY	TA1->PA1_CODCLI   
   @ nLin,pCol()+3 	PSAY	TA1->PA1_LOJA
   @ nLin,pCol()+3 	PSAY	TA1->PA1_NOMCLI
   @ nLin,pCol()+3	    PSAY	TA1->PA1_TELCLI   
   @ nLin,pCol()+3 	PSAY	TA1->PA1_OBS   

   nLin++
   @ nLin,000 			PSAY 	REPLICATE("-",132)
   nLin++                                    
   @ nLin,012			PSAY  OemToAnsi(STR0009)
   nLin++                                    
      
	dbSelectArea("TA2")
	dbSeek(xFilial()+TA1->PA1_ENVELO+TA1->PA1_CODCLI+TA1->PA1_LOJA)   

	While	!Eof() .AND. xFilial() == TA1->PA1_FILIAL .AND. TA2->PA2_ENVELO == TA1->PA1_ENVELO .AND.;
			TA2->PA2_CLIENT == TA1->PA1_CODCLI .AND. TA2->PA2_LOJA == TA1->PA1_LOJA
			  
		   @ nLin,000			PSAY	OemToAnsi(STR0007)	// Produtos : 
  		   @ nLin,pCol()+3 	PSAY	TA2->PA2_ITEM
  		   @ nLin,pCol()+3 	PSAY	TA2->PA2_PRODUT
  		   
  		   dbSelectArea("SB1")
  		   dbSetOrder(1)
  		   If	dbSeek(xFilial("SB1")+TA2->PA2_PRODUT)
  		      @ nLin,pCol()+3 PSAY	SB1->B1_DESC
  		   Endif
  		   
  		   dbSelectArea("TA2")

		   @ nLin,pCol()+3 	PSAY	TA2->PA2_QUANT		PICTURE	"@E 999,999.99"
  		   @ nLin,pCol()+3 	PSAY	TA2->PA2_VRUNIT	PICTURE	"@E 999,999.99"
  		   @ nLin,pCol()+3 	PSAY	(TA2->PA2_QUANT * TA2->PA2_VRUNIT)		PICTURE	"@E 999,999,999.99"

         // Imprime a observacao da captacao do envelope caso o parametro mv_mv_kobsenv.
         If lObsEnv
            cObs := TA1->PA1_OBSENV
         Endif
         
			nLin++
		   dbSkip() 
   End

   // Imprime a observacao da captacao do envelope caso o parametro mv_mv_kobsenv.
   If lObsEnv
      If !Empty(cObs)
         nLin++
         @ nLin,000			PSAY	OemToAnsi(STR0010) // Observacao
         @ nLin,pCol()+3 	PSAY	cObs
      Endif
   Endif

	nLin++   
	nLin++
	
   dbSelectArea("TA1")
   dbSkip()

End

SET DEVICE TO SCREEN

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
