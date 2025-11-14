#include "rwmake.ch"    
#include "KEXR690.ch"    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR690	³ Autor ³ Ronaldo               ³ Data ³ 30.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio dos dados da Fidelidade no cadastro de clientes. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXR690(void)								                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico KODAK							                  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR690()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := OemToAnsi(STR0012)		//"Imprime o relatorio dos dados da Fidelidade "
Local cDesc2      := OemToAnsi(STR0013)		//"do cadastro de clientes."
Local cDesc3      := "" 
Local aRegs       := {}  

Private lAbortPrint  := .F.
Private li			:= 80
Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "SA1"
Private cTitulo   := OemToAnsi(STR0014)		//"Relatorio dos dados da Fidelidade dos Clientes"
Private aOrdem    := {STR0026,STR0027,STR0028}   	//Cliente, Data Vencimento, Data Ultima Utilizacao
Private cPerg     := "KEX690"
Private Wnrel     := "KEXR690"
Private nLastKey  := 0
Private aReturn   := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 1, 2, 1, "",1 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Da Fiial					³
//³ Ate a Filial				³
//³ Do Cliente					³
//³ Da Loja						³
//³ Ate o Cliente				³
//³ Ate a Loja					³
//³ Pontos de 					³
//³ Pontos ate					³
//³ Dt Vencto de	 			³
//³ Dt Vencto ate 			³
//³ Dt ult. util. de			³
//³ Dt ult. util. ate		³
//³ Dt ult. compra de		³
//³ Dt ult. compra ate		³
//³ Tipo							³
//³ Fat. em Batch				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

           *   1    2            3                4     5   6  7 8  9  10   11        12    13 14    15    16 17 18 19 20 21 22 23 24 25  26
           *ÚÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÂÄÄÂÄÂÄÂÄÄÄÂÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÄÄÄ¿
           *³G    ³ O  ³ PERGUNT              ³V       ³T  ³T ³D³P³ G ³V ³V         ³ D    ³C ³V ³D       ³C ³V ³D ³C ³V ³D ³C ³V ³D ³C ³F    ³
           *³ R   ³ R  ³                      ³ A      ³ I ³A ³E³R³ S ³A ³ A        ³  E   ³N ³A ³ E      ³N ³A ³E ³N ³A ³E ³N ³A ³E ³N ³3    ³
           *³  U  ³ D  ³                      ³  R     ³  P³MA³C³E³ C ³ L³  R       ³   F  ³ T³ R³  F     ³ T³R ³F ³ T³R ³F ³ T³R ³F ³ T³     ³
           *³   P ³ E  ³                      ³   I    ³  O³NH³ ³S³   ³ I³   0      ³    0 ³ 0³ 0³   0    ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³     ³
           *³    O³ M  ³                      ³    AVL ³   ³ O³ ³E³   ³ D³    1     ³    1 ³ 1³ 2³    2   ³ 2³3 ³3 ³ 3³4 ³4 ³ 4³5 ³5 ³ 5³     ³

AADD(aRegs,{cPerg,"01",OemToAnsi(STR0030),OemToAnsi(STR0030),OemToAnsi(STR0030),"mv_ch1","C",02,0,0,"G","","mv_par01",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","",""}) 
AADD(aRegs,{cPerg,"02",OemToAnsi(STR0031),OemToAnsi(STR0031),OemToAnsi(STR0031),"mv_ch2","C",02,0,0,"G","","mv_par02","(mv_par02>=mv_par01)"         ,""         ,""      ,""             ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"03",OemToAnsi(STR0015),OemToAnsi(STR0015),OemToAnsi(STR0015),"mv_ch1","C",06,0,0,"G","","mv_par03",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SA1",""}) 
AADD(aRegs,{cPerg,"04",OemToAnsi(STR0016),OemToAnsi(STR0016),OemToAnsi(STR0016),"mv_ch2","C",02,0,0,"G","","mv_par04",""         ,""         ,""      ,""             ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0008),OemToAnsi(STR0008),OemToAnsi(STR0008),"mv_ch3","C",06,0,0,"G","(mv_par05>=mv_par03)","mv_par05",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SA1",""}) 
AADD(aRegs,{cPerg,"06",OemToAnsi(STR0009),OemToAnsi(STR0009),OemToAnsi(STR0009),"mv_ch4","C",02,0,0,"G","(mv_par06>=mv_par04)","mv_par06",""         ,""         ,""      ,""     ,"",""         ,"","","","","","","","","","","","","","","","","","","",""}) 
AADD(aRegs,{cPerg,"07",OemToAnsi(STR0017),OemToAnsi(STR0017),OemToAnsi(STR0017),"mv_ch5","N",14,2,0,"G","","mv_par07",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","",""}) 
AADD(aRegs,{cPerg,"08",OemToAnsi(STR0018),OemToAnsi(STR0018),OemToAnsi(STR0018),"mv_ch6","N",14,2,0,"G","(mv_par08>=mv_par07)","mv_par08",""         ,""         ,""      ,""         ,"",""         ,"","","","","","","","","","","","","","","","","","","",""}) 
AADD(aRegs,{cPerg,"09",OemToAnsi(STR0010),OemToAnsi(STR0010),OemToAnsi(STR0010),"mv_ch7","D",08,0,0,"G","","mv_par09",""         ,""         ,""      ,"","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"10",OemToAnsi(STR0011),OemToAnsi(STR0011),OemToAnsi(STR0011),"mv_ch8","D",08,0,0,"G","(mv_par10>=mv_par09)","mv_par10",""         ,""         ,""      ,"","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"11",OemToAnsi(STR0006),OemToAnsi(STR0006),OemToAnsi(STR0006),"mv_ch9","D",08,0,0,"G","","mv_par11",""         ,""         ,""      ,"","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"12",OemToAnsi(STR0007),OemToAnsi(STR0007),OemToAnsi(STR0007),"mv_chA","D",08,0,0,"G","(mv_par12>=mv_par11)","mv_par12",""         ,""         ,""      ,"","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"13",OemToAnsi(STR0020),OemToAnsi(STR0020),OemToAnsi(STR0020),"mv_chB","D",08,0,0,"G","","mv_par13",""         ,""         ,""      ,"","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"14",OemToAnsi(STR0021),OemToAnsi(STR0021),OemToAnsi(STR0021),"mv_chC","D",08,0,0,"G","(mv_par14>=mv_par13)","mv_par14",""         ,""         ,""      ,"","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"15",OemToAnsi(STR0022),OemToAnsi(STR0022),OemToAnsi(STR0022),"mv_chD","N",01,0,0,"C","","mv_par15",STR0023,STR0023,STR0023,"","",STR0024,STR0024,STR0024,"","",STR0025,STR0025,STR0025,"","","","","","","","","","","",""   ,""}) 
AADD(aRegs,{cPerg,"16",OemToAnsi(STR0035),OemToAnsi(STR0035),OemToAnsi(STR0035),"mv_chE","N",01,0,0,"C","","mv_par16",STR0036,STR0036,STR0036,"","",STR0037,STR0037,STR0037,"","",STR0025,STR0025,STR0025,"","","","","","","","","","","",""   ,""}) 

ValidPerg(aRegs,cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Wnrel := SetPrint(cString,Wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| LJK690Proc()},OemToAnsi(STR0019)) 

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LjK690Proc³ Autor ³ Ronaldo               ³ Data ³ 30.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Arquivo Temporario com os Dados a Serem Impressos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK690Proc() 

Local nRegua:=	0

Private aCampos :=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera um arquivo temporario com os dados a Imprimir³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("A1_FILIAL");	AADD(aCampos,{"TRB_FILIAL"		,"C",aTam[1],aTam[2]})
aTam:=TamSX3("A1_COD");		AADD(aCampos,{"TRB_COD"			,"C",aTam[1],aTam[2]})
aTam:=TamSX3("A1_LOJA");		AADD(aCampos,{"TRB_LOJA"		,"C",aTam[1],aTam[2]})
aTam:=TamSX3("A1_PARTIFI");	AADD(aCampos,{"TRB_PARTIF"		,"C",aTam[1],aTam[2]})
aTam:=TamSX3("A1_PTATUFI");	AADD(aCampos,{"TRB_PTATUF"		,"N",aTam[1],aTam[2]})
aTam:=TamSX3("A1_DTVALFI");	AADD(aCampos,{"TRB_DTVALF"		,"D",aTam[1],aTam[2]})
aTam:=TamSX3("A1_PTUTIFI");	AADD(aCampos,{"TRB_PTUTIF"		,"N",aTam[1],aTam[2]})
aTam:=TamSX3("A1_DTULTFI");	AADD(aCampos,{"TRB_DTULTF"		,"D",aTam[1],aTam[2]})
aTam:=TamSX3("A1_DOCTOFI");	AADD(aCampos,{"TRB_DOCTOF"		,"C",aTam[1],aTam[2]})
aTam:=TamSX3("A1_ULTCOM");   AADD(aCampos,{"TRB_ULTCOM"	,"D",aTam[1],aTam[2]})

// Cria Arquivo
cNomeArq := CriaTrab(aCampos)
dbUseArea(.T.,,cNomeArq,"TRB",.F.,.F.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Regua                                    ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRegua	:=	SA1->(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere os Dados para o Arquivo Temporario      ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
dbSetOrder(1)	// FILIAL+COD.CLIENTE+LOJ.CLIENTE
SetRegua(nRegua)
dbSeek(mv_par01,.T.) // Localiza Filial

While SA1->(!Eof()) .AND. A1_FILIAL <= mv_par02
	
	IncRegua()
  
	// Filtra os registros
	If	(SA1->A1_COD+SA1->A1_LOJA < mv_par03+mv_par04 .OR. SA1->A1_COD+SA1->A1_LOJA > mv_par05+mv_par06 .OR.;
		SA1->A1_PTATUFI 	< 	mv_par07 	.OR.	SA1->A1_PTATUFI 	> 	mv_par08	.OR.;
		SA1->A1_DTVALFI 	< 	mv_par09 	.OR.	SA1->A1_DTVALFI 	> 	mv_par10	.OR.;
		SA1->A1_DTULTFI 	< 	mv_par11 	.OR.	SA1->A1_DTULTFI 	> 	mv_par12	.OR.;
		SA1->A1_ULTCOM 	< 	mv_par13 	.OR.	SA1->A1_ULTCOM 	> 	mv_par14	)
		
		DbSelectArea("SA1")
		dbSkip()
		Loop
	Endif
	
	If mv_par15 == 1		//Participa da Fidelidade
		If !(SA1->A1_PARTIFI == "1")

			DbSelectArea("SA1")		
			DbSkip()
			Loop
		Endif
	ElseIf mv_par15 == 2		//Nao Participa
		If SA1->A1_PARTIFI == "1" 

			DbSelectArea("SA1")		
			DbSkip()
			Loop
		Endif	
	Endif
	
	If mv_par16 == 1		//Cliente Faturamento em batch
		If !(SA1->A1_FATBAT == "S")
		
			DbSelectArea("SA1")
			DbSkip()
			Loop
		Endif
	ElseIf mv_par16 == 2			//Nao e faturamento
		If SA1->A1_FATBAT == "S"

			DbSelectArea("SA1")
			DbSkip()
			Loop		
		Endif	
	EndIf	
	
	// Grava o Arquivo
	Reclock("TRB",.T.)
	TRB->TRB_FILIAL 	:= SA1->A1_FILIAL
	TRB->TRB_COD	 	:= SA1->A1_COD
	TRB->TRB_LOJA	 	:= SA1->A1_LOJA
	TRB->TRB_PARTIFI	:= SA1->A1_PARTIFI
	TRB->TRB_PTATUFI	:= SA1->A1_PTATUFI
	TRB->TRB_DTVALFI	:= SA1->A1_DTVALFI
	TRB->TRB_PTUTIFI	:= SA1->A1_PTUTIFI
	TRB->TRB_DTULTFI	:= SA1->A1_DTULTFI
	TRB->TRB_DOCTOFI	:= SA1->A1_DOCTOFI
	TRB->TRB_ULTCOM	:= SA1->A1_ULTCOM
	MsUnlock()
	
	
	dbSelectArea("SA1")
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| LJK690Imp()},OemToAnsi(STR0000))

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK690IMP³ Autor ³ Almeida               ³ Data ³ 30.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao dos dados do relatorio.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK690Imp() 

//" CODIGO           NOME               DATA        DATA         SALDO DE        PONTOS      TOTAL GERAL       DATA       NUMERO"
//"                                  VENCIMENTO  ULT. COMPRA      PONTOS       UTILIZADOS     DE PONTOS      ULT. UTIL.  DOCUMENTO"
//"XXXXXX-XX  XXXXXXXXXXXXXXXXXXXX    99/99/99    99/99/99     9,999,999.99  999,999,999.99  999,999,999.99   99/99/99   XXX-XXXXXX"
//"0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//"          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         9         0         1

Local cCabec1     := OemToAnsi(STR0002)		//" CODIGO           NOME               DATA        DATA        NUMERO DE        PONTOS        DATA       NUMERO"
Local cCabec2     := OemToAnsi(STR0003)		//"                                  VENCIMENTO  ULT. COMPRA      PONTOS       UTILIZADOS    ULT. UTIL.  DOCUMENTO"
Local cnomeprog   := "KEXR690"
Local cArqIndex, I
Local cOrdem

Private nOrdem 	:= 0

li := 80

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Ordem do Relatorio conforme a Selecao                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[8]=1
	cOrdem	:= "TRB_FILIAL+TRB_COD+TRB_LOJA"
	cTitulo  := cTitulo + STR0032		//" - por cliente"
ElseIf aReturn[8]=2
  	cOrdem   := "TRB_FILIAL+DTOS(TRB_DTVALF)+TRB_COD+TRB_LOJA"	
	cTitulo  := cTitulo + STR0033		//" - por data de vencimento"  	
ElseIf aReturn[8]=3
  	cOrdem   := "TRB_FILIAL+DTOS(TRB_DTULTF)+TRB_COD+TRB_LOJA"	
	cTitulo  := cTitulo + STR0034		//" - por data de ultima utilizacao"  	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para TRB - Arquivo de Trabalho     ³          		 
//³ que contem os dados a serem Impressos             ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqIndex 	:= CriaTrab(nil,.f.)
DbSelectArea("TRB")
IndRegua("TRB",cArqIndex,cOrdem,,,OemToAnsi(STR0001)) // "Aguarde... Gerando Arquivo para Impressao..."
SetRegua(RecCount())

dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() 

	IncRegua()
   nLastKey := Inkey()
      
   IF lEnd
	   // CANCELADO PELO OPERADOR
	   @PROW()+1,001 PSAY OemToAnsi(STR0029)// "Operacao Cancelada pelo Operador"
	   Exit
	EndIf 
	  
   If li >= 58
	   cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End

   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(TRB->TRB_FILIAL+TRB->TRB_COD+TRB->TRB_LOJA)

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Detalha do relatorio							   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ li,000	PSAY TRB->TRB_COD+"-"+TRB->TRB_LOJA
	@ li,011	PSAY SA1->A1_NREDUZ
	@ li,034	PSAY TRB->TRB_DTVALF
	@ li,047	PSAY TRB->TRB_ULTCOM		
	@ li,060	PSAY TRB->TRB_PTATUF	PICTURE "@E 9,999,999.99"
	@ li,074	PSAY TRB->TRB_PTUTIF	PICTURE "@E 999,999,999.99"
	@ li,090	PSAY TRB->TRB_PTATUF+TRB->TRB_PTUTIF PICTURE "@E 999,999,999.99"	
	@ li,107	PSAY TRB->TRB_DTULTF
	@ li,118	PSAY TRB->TRB_DOCTOF
	
	li++
	
   DbSelectArea("TRB")
   dbSkip()
   
End

//apaga arquivo temporario
dbSelectArea("TRB")
dbCloseArea()
Ferase(cNomeArq + ".DBF" )
Ferase(cArqIndex+ OrdBagExt( ))

Set Device To Screen
Set Filter To

If aReturn[5] == 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return