#INCLUDE "rwmake.ch"
#INCLUDE "KEXR250.CH"
/*/                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR250	³ Autor ³ Humberto S. Favero    ³ Data ³ 28.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio Diario dos Contadores do Minilab                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak                                           ³±±
±±³    		 ³                                                            ³±±
±±³Alteracao ³ Kelly Christine Lopes - 28/11/2000                         ³±±
±±³    		 ³ Reformulacao deste Relatorio, validando Totalizacoes e     ³±±
±±³    		 ³ Quebras.                                                   ³±±
±±³    		 ³                                                            ³±±
±±³Alteracao ³ Marcos Farineli       - 28/11/2000                         ³±±
±±³    		 ³ Alteracao da totalizacao de perdas por filial/data         ³±±
±±³    		 ³                                                            ³±±
±±³Alteracao ³ Luiz Eduardo Fael     - 20/06/2001                         ³±±
±±³          ³ Alteracao do cabechalho na Include                         ³±±
±±³    		 ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR250()

Local cDesc1	:= OemToAnsi(STR0001) 
Local cDesc2	:= OemToAnsi(STR0002)
Local cDesc3	:= ""
Local cPict    := ""
Local titulo   := OemToAnsi(STR0003) 
Local Cabec1  	:= OemToAnsi(STR0014) 
Local Cabec2   := OemToAnsi(STR0015) 
Local Imprime  := .T.

Private	nLin      := 220
Private CbTxt  	 := ""
Private lEnd   	 := .F.
Private lAbortPrint:= .F.
Private Tamanho    := "G"
Private nomeprog   := "KEXR250" 
Private nTipo      := 15
Private aReturn    := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 1, 2, 1, "", 1}	// ("Zebrado", ,"Administracao", , , , "", )
Private nLastKey   := 0
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "KEXR250" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString 	 := "PB8"
Private cPerg      := "KEXR25"
Private aOrd	    := {STR0012}   
Private aRegs		 := {}
Private cLojaAtu, nMaqAtu, dDataAtu	  //Variaveis para controlar quebra

Private DRevelado 	:= 0		// Totais por Data
Private DImpresso 	:= 0
Private DProdRevel 	:= 0
Private DProdImp   	:= 0
Private DPerdRevel 	:= 0
Private DPerdImp   	:= 0
Private MRevelado		:= 0		// Totais por Maquina

Private MImpresso		:= 0
Private MProdRevel 	:= 0
Private MProdImp   	:= 0
Private MPerdRevel 	:= 0
Private MPerdImp   	:= 0

Private LRevelado		:= 0		// Totais por Loja
Private LImpresso		:= 0
Private LProdRevel 	:= 0
Private LProdImp   	:= 0
Private LPerdRevel 	:= 0
Private LPerdImp   	:= 0

Private TRevelado		:= 0		// Totais Gerais  
Private TImpresso		:= 0
Private TProdRevel 	:= 0
Private TProdImp   	:= 0
Private TPerdRevel 	:= 0
Private TPerdImp   	:= 0

AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"mv_ch1","C",2,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"mv_ch2","C",2,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR0008,STR0008,STR0008,"mv_ch3","D",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",STR0009,STR0009,STR0009,"mv_ch4","D",8,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",STR0010,STR0010,STR0010,"mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","K70",""})
AADD(aRegs,{cPerg,"06",STR0011,STR0011,STR0011,"mv_ch6","C",6,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","K70",""})
AADD(aRegs,{cPerg,"07",STR0026,STR0026,STR0026,"mv_ch7","N",1,0,0,"C","","mv_par07",STR0042,STR0042,""    ,"","",STR0043,STR0043,""    ,"","","","","","","","","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg(aRegs,"KEXR25")

Pergunte("KEXR25",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01	  //	Da Filial        ³
//³ mv_par02	  //	Ate a Filial     ³
//³ mv_par03	  //	Da Data          ³
//³ mv_par04	  //	Ate a Data       ³
//³ mv_par05	  //	Da Maquina       ³
//³ mv_par06	  //	Ate a Maquina    ³
//³ mv_par07	  //	Tipo de Impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo) },Titulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ RunReport³ Autor ³ Humberto              ³ Data ³ 01.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio Contadores do Minilab               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo)

Local nOrdem
Local	cArqTrb, cIndTrb
Local lQbrLj := .F.

If aReturn[8] == 1
	Titulo := Titulo + " - " + OemToAnsi(STR0012)
EndIf

dbSelectArea("PB8")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cArqTrb	:= CriaTrab(NIL,.F.)
cIndTrb	:=	 "PB8_FILIAL+DTOS(PB8_DATA)+PB8_NUMMAQ"

DbSelectArea("PB8")
DbSetorder(1)
IndRegua("PB8",cArqTrb,cIndTrb,,lr250Chec(),STR0016)

dbSelectArea("PB8")

dbGoTop()
                       
If Bof() .And. EOF()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("PB8")
	Set Filter To
	dbGoTop()
	Ferase(cIndTrb+OrdBagExt())

Else
	
	SetRegua(RecCount())
	dbGoTop()
	
	If mv_par07 == 2   // Impressao Normal
		
		dDataAtu	:=	PB8->PB8_DATA
		cLojaAtu	:=	PB8->PB8_FILIAL
		nMaqAtu  :=	PB8->PB8_NUMMAQ
		
		While !EOF()
			
			If lAbortPrint
				@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
				Exit
			Endif
			
			If nLin > 55 // Salto de Pagina. Neste caso o formulario tem 55 linhas...
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := PROW() + 1		//8
			Endif
			
			/*
			If	PB8->PB8_NUMMAQ <> nMaqAtu	// Quebra por Maquina
			nLin := nLin + 1
			Lj250Maq()
			nMaqAtu  	:=	PB8->PB8_NUMMAQ
			Endif
			*/
			
			If	PB8->PB8_FILIAL <> cLojaAtu .or. PB8->PB8_DATA <> dDataAtu // Quebra por Loja
				nLin++
				lQbrLj := .T.   			//marca que houve quebra por filial
				Lj250Loja()
				cLojaAtu		:=	PB8->PB8_FILIAL
			Endif
			
			If	PB8->PB8_DATA <> dDataAtu		// Quebra por Data
				nLin++
				Lj250Data()
				dDataAtu		:=	PB8->PB8_DATA
			Endif
			
			nLin := nLin + 1
			@ nlin,000		PSAY PB8->PB8_DATA
			@ nlin,011		PSAY PB8->PB8_FILIAL
			@ nlin,017 		PSAY PB8->PB8_NUMMAQ		PICTURE "@!"
			@ nlin,035		PSAY PB8->PB8_REVINI		PICTURE "@E 999999"
			@ nlin,043		PSAY PB8->PB8_REVFIM   	PICTURE "@E 999999"
			@ nlin,052		PSAY PB8->PB8_DIFREV		PICTURE "@E 999999"
			@ nlin,061		PSAY PB8->PB8_IMPINI		PICTURE "@E 999999"
			@ nlin,069		PSAY PB8->PB8_IMPFIM		PICTURE "@E 999999"
			@ nlin,079		PSAY PB8->PB8_DIFIMP		PICTURE "@E 999999"
			@ nlin,090		PSAY PB8->PB8_REVELA		PICTURE "@E 999999"
			@ nlin,101		PSAY PB8->PB8_IMPRES		PICTURE "@E 999999"
			
			//	Caso o Contador Minilab tenha iniciado com 0 e tenha fechado com 0 ou nao tenha sido fechado,
			// mas mesmo assim houve producao. - Kelly Christine.
			If	PB8->PB8_DIFREV == 0 .AND. PB8->PB8_REVELA > 0
				@ nlin,113		PSAY Transform(-100,"@E 9999.99")	// Ganho de 100 % na Revelacao
			Else
				@ nlin,113		PSAY ((PB8->PB8_DIFREV - PB8->PB8_REVELA)*100)/PB8->PB8_DIFREV		PICTURE "@E 9999.99"
			Endif
			
			If	PB8->PB8_DIFIMP == 0 .AND. PB8->PB8_IMPRES > 0
				@ nlin,124		PSAY Transform(-100,"@E 9999.99")	// Ganho de 100 % na Impressao
			Else
				@ nlin,124		PSAY ((PB8->PB8_DIFIMP - PB8->PB8_IMPRES)*100)/PB8->PB8_DIFIMP		PICTURE "@E 9999.99"
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Totaliza por Maquina                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MRevelado := MRevelado 	+ 	PB8->PB8_DIFREV
			MImpresso := MImpresso 	+	PB8->PB8_DIFIMP
			MProdRevel:= MProdRevel	+	PB8->PB8_REVELA
			MProdImp	 := MProdImp	+	PB8->PB8_IMPRES
			
			If	MRevelado == 0 .AND. MProdRevel > 0
				MPerdRevel:= -100
			Else
				MPerdRevel:= ((MRevelado-MProdRevel)*100)/MRevelado
			Endif
			
			If	MImpresso == 0 .AND. MProdImp > 0
				MPerdImp  := -100
			Else
				MPerdImp  := ((MImpresso-MProdImp)*100)/MImpresso
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Totaliza por Loja                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LRevelado := LRevelado 	+ 	PB8->PB8_DIFREV
			LImpresso := LImpresso 	+	PB8->PB8_DIFIMP
			LProdRevel:= LProdRevel	+	PB8->PB8_REVELA
			LProdImp	 := LProdImp	+	PB8->PB8_IMPRES
			
			If	lRevelado == 0 .AND. LProdRevel > 0
				LPerdRevel := -100
			Else
				LPerdRevel := ((LRevelado-LProdRevel)*100)/LRevelado
			Endif
			
			If	LImpresso == 0 .AND. LProdImp > 0
				LPerdImp   := -100
			Else
				LPerdImp   := ((LImpresso-LProdImp)*100)/LImpresso
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Totaliza por Data                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DRevelado := DRevelado 	+ 	PB8->PB8_DIFREV
			DImpresso := DImpresso 	+	PB8->PB8_DIFIMP
			DProdRevel:= DProdRevel	+	PB8->PB8_REVELA
			DProdImp	 := DProdImp	+	PB8->PB8_IMPRES
			
			If	DRevelado == 0 .AND. DProdRevel > 0
				DPerdRevel:= -100
			Else
				DPerdRevel:= ((DRevelado-DProdRevel)*100)/DRevelado
			Endif
			
			If	DImpresso == 0 .AND. DProdImp > 0
				DPerdImp  := -100
			Else
				DPerdImp  := ((DImpresso-DProdImp)*100)/DImpresso
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Total Geral                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TRevelado := TRevelado 	+ 	PB8->PB8_DIFREV
			TImpresso := TImpresso 	+	PB8->PB8_DIFIMP
			TProdRevel:= TProdRevel	+	PB8->PB8_REVELA
			TProdImp	 := TProdImp	+	PB8->PB8_IMPRES
			
			If	TRevelado == 0 .AND. TProdRevel > 0
				TPerdRevel:= -100
			Else
				TPerdRevel:= ((TRevelado-TProdRevel)*100)/TRevelado
			Endif
			
			If	TImpresso == 0 .AND. TProdImp > 0
				TPerdImp  := -100
			Else
				TPerdImp  := ((TImpresso-TProdImp)*100)/TImpresso
			Endif
			
			nLin++
			
			dbSkip()
			
		End
		
		//nLin := nLin + 1
		//Lj250Maq()	// Quebra por Maquina
		
		nLin++
		Lj250Loja()	// Quebra por Loja
		Lj250Data()	// Quebra por Data
		
		// Total Geral
		nLin++
		@ nlin,000		PSAY OemToAnsi(STR0022)
		@ nlin,052		PSAY TRevelado	PICTURE "@E 999999"
		@ nlin,079		PSAY TImpresso	PICTURE "@E 999999"
		@ nlin,090		PSAY TProdRevel	PICTURE "@E 999999"
		@ nlin,101		PSAY TProdImp	PICTURE "@E 999999"
		@ nlin,113		PSAY TPerdRevel	PICTURE "@E 9999.99"
		@ nlin,124		PSAY TPerdImp	PICTURE "@E 9999.99"
		
		Roda(0,"",Tamanho)
		
		SET DEVICE TO SCREEN
		
	Else	// Impressao de Ticket
		
		KDImpTicket()
		
		SET DEVICE TO SCREEN
		
		SetPgEject(.f.)
		
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Ferase(cIndTrb+OrdBagExt())
       
RetIndex("PB8")

Return         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Lj250Data ³ Autor ³ Kelly Christine Lopes ³ Data ³ 28/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebra por Data                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJ250DATA()
		
@ nlin,000		PSAY OemToAnsi(STR0018)
@ nlin,017		PSAY dDataAtu
@ nlin,052		PSAY DRevelado		PICTURE "@E 999999"
@ nlin,079		PSAY DImpresso		PICTURE "@E 999999"
@ nlin,090		PSAY DProdRevel	PICTURE "@E 999999"
@ nlin,101		PSAY DProdImp		PICTURE "@E 999999"
@ nlin,113		PSAY DPerdRevel	PICTURE "@E 9999.99"
@ nlin,124		PSAY DPerdImp		PICTURE "@E 9999.99"
nLin++
nLin++

DRevelado	:= 0
DImpresso	:= 0
DProdRevel 	:= 0
DProdImp   	:= 0
DPerdRevel  := 0
DPerdImp    := 0

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Lj250Loja ³ Autor ³ Kelly Christine Lopes ³ Data ³ 28/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebra por Loja                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJ250LOJA()
		
@ nlin,000		PSAY OemToAnsi(STR0020)
@ nlin,017		PSAY cLojaAtu
@ nlin,052		PSAY LRevelado		PICTURE "@E 999999"
@ nlin,079		PSAY LImpresso		PICTURE "@E 999999"
@ nlin,090		PSAY LProdRevel	PICTURE "@E 999999"
@ nlin,101		PSAY LProdImp		PICTURE "@E 999999"
@ nlin,113		PSAY LPerdRevel	PICTURE "@E 9999.99"
@ nlin,124		PSAY LPerdImp		PICTURE "@E 9999.99"
nLin++
nLin++

LRevelado	:= 0
LImpresso	:= 0
LProdRevel 	:= 0
LProdImp   	:= 0
LPerdRevel  := 0
LPerdImp    := 0

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Lj250Maq  ³ Autor ³ Kelly Christine Lopes ³ Data ³ 28/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebra por Maquina                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION LJ250MAQ()

@ nlin,000		PSAY OemToAnsi(STR0025)
@ nlin,017		PSAY nMaqAtu
@ nlin,052		PSAY MRevelado		PICTURE "@E 999999"
@ nlin,079		PSAY MImpresso		PICTURE "@E 999999"
@ nlin,090		PSAY MProdRevel	PICTURE "@E 999999"
@ nlin,101		PSAY MProdImp		PICTURE "@E 999999"
@ nlin,113		PSAY MPerdRevel	PICTURE "@E 9999.99"
@ nlin,124		PSAY MPerdImp		PICTURE "@E 9999.99"
nLin++
nLin++

MRevelado	:= 0
MImpresso	:= 0
MProdRevel 	:= 0
MProdImp   	:= 0
MPerdRevel  := 0
MPredImp    := 0


Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ Lr250Chec³ Autor ³ Pilar S Alabaladejo   ³ Data ³ 19/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os registros                                        ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lr250Chec()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Lr250Chec()

cQuery :=          'PB8_FILIAL     >="' + mv_par01 + '".And.'
cQuery := cQuery + 'PB8_FILIAL     <="' + mv_par02 + '".And.'
cQuery := cQuery + 'DTOS(PB8_DATA) >="' + DTOS(mv_par03)+ '".And.'
cQuery := cQuery + 'DTOS(PB8_DATA) <="' + DTOS(mv_par04)+ '".And.'
cQuery := cQuery + 'PB8_NUMMAQ     >="' + mv_par05 + '".And.'
cQuery := cQuery + 'PB8_NUMMAQ     <="' + mv_par06 + '"'

Return (cQuery)                             



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KDImpTicket³ Autor ³ Marco Aurelio     	³ Data ³ 27.10.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime Ticket de Contadores de Minilab 			 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KDImpTicket()  											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso    	 ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KDImpTicket
Local cTipProd := "" 	// Tipo do produto
Local nValRev  := 0		// Valor total Revelacao
Local nValIMp  := 0		// Valor total Copia
Local nLin     := 0		// Registro atual do arquivo de empresas
Local nRegEmp  := ""	// Registro atual do arquivo de empresas
Local nCol     := ""	// Coluna variavel para alinhamento de informacoes a direita do formulario

nRegAnt := SM0->(RecNo())

SetPrc(0,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Loop para impressao  dos contadores referentes as Minilabs selecionadas³
//³conforme filtro estabelecido pelos parametros.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !EOF()

	dbSelectArea("PA1")	// Tabela de Header de Envelopes
	dbSetOrder(12)		// Ordem: Filial+Data Precificacao(PA2_DTPREC)+Numero da Maquina(PA1_MAQUIN)

	PA1->(dbSeek(&(KxRetFil("PA1","PB8->PB8_FILIAL"))+DtoS(PB8->PB8_DATA)+PB8->PB8_NUMMAQ))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Loop para apurar os envelopes processados pela Minilab ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While PA1->PA1_FILIAL+DtoS(PA1->PA1_DTPREC)+PA1->PA1_MAQUIN == &(KxRetFil("PA1","PB8->PB8_FILIAL"))+DtoS(PB8->PB8_DATA)+PB8->PB8_NUMMAQ

		dbSelectArea("PA2")	// Tabela de Itens de Envelopes
		dbSetOrder(1)		// Ordem: Filial+Envelope(PA2_ENVELO)+Cliente(PA2_CLIENT)+Loja(PA2_LOJA)+Item(PA2_ITEM)
	
		PA2->(dbSeek(&(KxRetFil("PA2","PA1->PA1_FILIAL"))+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Loop para apurar os produtos relacionados ao envelope ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA == &(KxRetFil("PA2","PA1->PA1_FILIAL"))+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA
		
			cTipProd := Posicione("SB1",1,&(KxRetFil("SB1","PA2->PA2_FILIAL"))+PA2->PA2_PRODUT,"B1_PROD")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Considera somente quando o envelope nao for "Reutilizacao" e o produto for ³
			//³tipo "Revelacao" ou "Copia".                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (AllTrim(PA2->PA2_NOTA) # "REUTIL") .and. (cTipProd $ "RC")
				
				If cTipProd == "R"
					nValRev += (PA2->PA2_QUANT*PA2->PA2_VRUNIT)
				Else
					nValImp += (PA2->PA2_QUANT*PA2->PA2_VRUNIT)
				EndIf			
											
			EndIf    
			
			dbSkip()
			
		EndDo
					
		dbSelectArea("PA1")	// Tabela de Header de Envelopes
		dbSkip()
		
	EndDo

	SM0->(dbSeek(SM0->M0_CODIGO+PB8->PB8_FILIAL))

	@ nLin,00 PSAY SM0->M0_FILIAL
	@ nLin,30 PSAY STR0027+PB8->PB8_FILIAL	// "FILIAL: "
	nLin++
	@ nLin,09 PSAY STR0028	// "CONTADORES DE MINILAB"
	nLin++
	@ nLin,00 PSAY PB8->PB8_DATA
	@ nLin,29 PSAY STR0029+Left(Time(),5)	// "Hora: "

	nLin ++
	nCol := ( 40 - Len(STR0030+AllTrim(SubsTr(cUsuario,7,15))) )	// "Oper: "
	
	@ nLin,00   PSAY STR0031+PB8->PB8_NUMMAQ	//  "Minilab: "
	@ nLin,nCol PSAY STR0032+AllTrim(SubsTr(cUsuario,7,15))	// "Oper: "
	
	nLin += 2

	@ nLin,00 PSAY STR0033 	// "Contadores:"
	nLin ++
	@ nLin,00 PSAY STR0034 	// "Rev. Inicial:"
	@ nLin,33 PSAY Transform(PB8->PB8_REVINI,"@E 999,999")
	nLin ++
	@ nLin,00 PSAY STR0035 	// "Rev. Final:"
	@ nLin,33 PSAY Transform(PB8->PB8_REVFIM,"@E 999,999")
	nLin ++
	@ nLin,00 PSAY STR0036 	// "Total:"
	@ nLin,33 PSAY Transform(PB8->PB8_REVFIM-PB8->PB8_REVINI,"@E 999,999")
	
	nLin += 2

	@ nLin,00 PSAY STR0037 	// "Imp. Inicial:"
	@ nLin,33 PSAY Transform(PB8->PB8_IMPINI,"@E 999,999")
	nLin ++
	@ nLin,00 PSAY STR0038 	// "Imp. Final:"
	@ nLin,33 PSAY Transform(PB8->PB8_IMPFIM,"@E 999,999")
	nLin ++
	@ nLin,00 PSAY STR0039 	// "Total:"
	@ nLin,33 PSAY Transform(PB8->PB8_IMPFIM-PB8->PB8_IMPINI,"@E 999,999")

	nLin += 2

	@ nLin,00 PSAY STR0040 +Transform(PB8->PB8_REVELA,"@E 999,999") 	// "Revelacao: "
	@ nLin,26 PSAY Transform(nValRev,"@E 999,999,999.99")
	nLin ++
	@ nLin,00 PSAY STR0041+Transform(PB8->PB8_IMPRES,"@E 999,999")		// "Impressao: "
	@ nLin,26 PSAY Transform(nValImp,"@E 999,999,999.99")
	nLin ++
	@ nLin,00 PSAY STR0039+"     "+Transform(PB8->PB8_REVELA+PB8->PB8_IMPRES,"@E 999,999")		// "Total:
	@ nLin,26 PSAY Transform(nValImp+nValRev,"@E 999,999,999.99")

	nLin += 3
	
	dbSelectArea("PB8")
	dbSkip()
	
EndDo

nLin += GetMv("MV_KAVTICK",,10)

@ nLin,00 PSAY  ""

SetPrc(0,0)

SM0->(dbGoTo(nRegAnt))

Return(Nil)
