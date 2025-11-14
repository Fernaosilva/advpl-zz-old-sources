#include "RWMAKE.ch"    
#include "KEXR280.ch"    

/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR280	³ Autor ³ Humberto S. Favero    ³ Data ³ 21.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio Acumulado da Producao de Envelopes               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR280()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := STR0001   // " "
Local cDesc2      := STR0002   // " "          
Local cDesc3      := "" 
Local cQuery      := "" 
Local aRegs       := {}  
Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "PA2"
Private cTitulo   := STR0003  //   "Historico de Vendas"
Private cPerg     := "KEXR28"
Private cWnrel    := "KEXR280"
Private nLastKey  := 0      
Private aOrdem    := {STR0035, STR0036, STR0037, STR0038}   
Private lim       := 162
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "", 1}  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"MV_CH1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"MV_CH2","C",02,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"03",STR0008,STR0008,STR0008,"MV_CH3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04",STR0009,STR0009,STR0009,"MV_CH4","C",04,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"05",STR0010,STR0010,STR0010,"MV_CH5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
	AADD(aRegs,{cPerg,"06",STR0011,STR0011,STR0011,"MV_CH6","C",15,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
	AADD(aRegs,{cPerg,"07",STR0012,STR0012,STR0012,"MV_CH7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"08",STR0013,STR0013,STR0013,"MV_CH8","D",08,0,0,"G","(mv_par08>=mv_par07)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,"KEXR28")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEXR28",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01	  //	FILIAL DE           ³
//³ mv_par02	  //	FILIAL ATE          ³
//³ mv_par03	  //	GRUPO DE PRODUTO DE ³
//³ mv_par04	  //	GRUPO DE PRODUTO ATE³
//³ mv_par05	  //	PRODUTO DE          ³
//³ mv_par06	  //	PRODUTO ATE         ³
//³ mv_par07	  //	DATA DE             ³
//³ mv_par08	  //	DATA ATE            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

nTipo := IF( aReturn[4]==1,15,18)

RptStatus({|lEnd| LJK070Imp(cTamanho)},cTitulo)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Humberto              ³ Data ³ 02.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK070Imp(cTamanho) 
LOCAL cCabec1, cCabec2
Local cnomeprog         := "KEXR280"
Local aCampos           := {}
Local nRecPA2           := 0
Local cNomeArq          := ""
Local cConPA2           := ""
Local cIndex            := ""
Local cChavPA2          := ""
Local nIndPA2           := 0
Local cIndPA2           := ""
Private nTGrpOrd        := 0
Private nTGrpQtd        := 0
Private nTGrpVal        := 0
Private nTLjaOrd        := 0
Private nTLjaQtd        := 0
Private nTLjaVal        := 0
Private nTProdOrd       := 0
Private nTProdQtd       := 0
Private nTProdVal       := 0
Private nTGeralOrd      := 0
Private nTGeralQtd      := 0
Private nTGeralVal      := 0
Private nContreg        := 0 
Private cProd           := ""
Private cLoja           := ""
Private cGrupo          := ""
Private li              := 80
Private nOpc	         := 0
Private cProduto        := ""
Private c_Filial         := ""
Private nOrdem          := 0
Private nValor          := 0 
Private nQuant          := 0 
Private cGrpTmp         := ""
Private lAjuda          := .T.
Private nCont	         := 0
Private nUltRec         := 0
Do Case 
   Case aReturn[8]=1
		cCabec1                := STR0014 
		cCabec2                := STR0015 
		cTitulo := cTitulo + " - " + STR0035
   Case aReturn[8]=2
		cCabec1                := STR0025 
		cCabec2                := STR0026 
		cTitulo := cTitulo + " - " + STR0036		
   Case aReturn[8]=3
		cCabec1                := STR0027 
		cCabec2                := STR0028 
		cTitulo := cTitulo + " - " + STR0037		
   Case aReturn[8]=4
		cCabec1                := STR0031 
		cCabec2                := STR0032 
		cTitulo := cTitulo + " - " + STR0038		
   Otherwise 
   Return(.T.)
Endcase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para PA2 para criacao da Area TRB  ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndPA2 := CriaTrab(NIL,.f.)
DbSelectArea("PA2")
dbGoBottom()
nUltRec:=Recno()
dbGoTop()
DbSetorder(1)
cChavPA2:= "PA2_FILIAL+PA2_PRODUT"
IndRegua("PA2",cIndPA2,cChavPA2,,lr070chec(), STR0016)
//nIndPA2 := RetIndex("PA2")
dbSelectArea("PA2")
#IFNDEF TOP
	dbSetIndex(cIndPA2+OrdBagExt())
#ENDIF
//dbSetOrder(nIndPA2+1)
//dbGoTop()             

If Bof() .And. EOF()
   Set Device To Screen
   Help(" ",1,"RECNO")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("PA2")
	Set Filter To
	dbGoTop()
	Ferase(cIndPA2+OrdBagExt())
	Return
End

SetRegua(RecCount())

aTam:=TamSX3("PA2_FILIAL")
AADD(aCampos,{"FILIAL" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_PRODUT")
AADD(aCampos,{"PRODUTO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_GRUPO")
AADD(aCampos,{"GRUPO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT")
AADD(aCampos,{"ORDEM" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT")
AADD(aCampos,{"QUANT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT")
AADD(aCampos,{"VRUNIT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_DTAINC")
AADD(aCampos,{"DTAINC" ,"D",aTam[1],aTam[2]})

cNomeArq := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO DA QUEBRA POR VENDEDOR
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. ) 

//TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO
PA2->(DBGOTOP())
cProduto := PA2->PA2_PRODUT
c_Filial  := PA2->PA2_FILIAL
nOrdem := nQuant := nValor := nCont := 0

While !PA2->(EOF())
   IncRegua()
   DbSelectArea("PA1")
   DbSetOrder(1)
   DbSeek(PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA)
   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(PA2->PA2_FILIAL+PA2->PA2_PRODUT)

IF	PA2->PA2_PRODUT == cProduto .And. PA2->PA2_FILIAL == c_Filial .And.;
	PA1->PA1_DTAINC >= MV_PAR07 .And. PA1->PA1_DTAINC <= MV_PAR08 .And.;
	PA2->PA2_FILIAL >= MV_PAR01 .And. PA2->PA2_FILIAL <= MV_PAR02 .And.;
	SB1->B1_GRUPO   >= MV_PAR03 .And. SB1->B1_GRUPO   <= MV_PAR04 .And.;
	PA2->PA2_PRODUT >= MV_PAR05 .And. PA2->PA2_PRODUT <= MV_PAR06
	
	nOrdem   :=  nOrdem + 1
	nValor   :=  nValor + (PA2->PA2_VRUNIT * PA2->PA2_QUANT)
	nQuant   :=  nQuant + PA2->PA2_QUANT
	cProduto :=  PA2->PA2_PRODUT
	c_Filial :=  PA2->PA2_FILIAL
	cGrpTmp  :=  SB1->B1_GRUPO
	nCont    :=  nCont + 1
	PA2->(dbskip())
	IF nUltRec == nCont
		IF PA1->PA1_DTAINC >= MV_PAR07 .And. PA1->PA1_DTAINC <= MV_PAR08 .And.;
			PA2->PA2_FILIAL >= MV_PAR01 .And. PA2->PA2_FILIAL <= MV_PAR02 .And.;
			SB1->B1_GRUPO   >= MV_PAR03 .And. SB1->B1_GRUPO   <= MV_PAR04 .And.;
			PA2->PA2_PRODUT >= MV_PAR05 .And. PA2->PA2_PRODUT <= MV_PAR06
			
			Reclock("TRB",.T.)
			TRB->FILIAL := c_Filial
			TRB->PRODUTO:= cProduto
			TRB->GRUPO  := cGrpTmp
			TRB->QUANT  := nQuant
			TRB->VRUNIT := nValor
			TRB->ORDEM  := nOrdem
			MSUnlock()
		ENDIF
	EndIF
ELSE
  	IF PA1->PA1_DTAINC >= MV_PAR07 .And. PA1->PA1_DTAINC <= MV_PAR08 .And.;
		PA2->PA2_FILIAL >= MV_PAR01 .And. PA2->PA2_FILIAL <= MV_PAR02 .And.;
		SB1->B1_GRUPO   >= MV_PAR03 .And. SB1->B1_GRUPO   <= MV_PAR04 .And.;
		PA2->PA2_PRODUT >= MV_PAR05 .And. PA2->PA2_PRODUT <= MV_PAR06
		
		Reclock("TRB",.T.)
		TRB->FILIAL := c_Filial
		TRB->PRODUTO:= cProduto
		TRB->GRUPO  := cGrpTmp
		TRB->QUANT  := nQuant
		TRB->VRUNIT := nValor
		TRB->ORDEM  := nOrdem
		MSUnlock()
		nOrdem := nValor := nQuant := 0
		cProduto :=  PA2->PA2_PRODUT
		c_Filial  :=  PA2->PA2_FILIAL
	ENDIF
	PA2->(dbskip())
ENDIF      
                 
End   	

cIndex	:= CriaTrab(NIL,.F.)

//SELECIONA INDICE PARA A ORDEM SELECIONADA DEVIDO AS DIFERENTES QUEBRAS
Do Case 
   Case aReturn[8]=1
   		cConPA2  := "FILIAL+PRODUTO"
   Case aReturn[8]=2
        cConPA2   := "PRODUTO+FILIAL"
   Case aReturn[8]=3
        cConPA2   := "FILIAL+GRUPO+PRODUTO"
   Case aReturn[8]=4
        cConPA2   := "GRUPO+PRODUTO+FILIAL"
   Otherwise 
   Return(.T.)
Endcase

IndRegua("TRB",cIndex,cConPA2,,,STR0016)
dbClearIndex()
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(1)
dbGoTop()	  
 
cLoja  := TRB->FILIAL
cGrupo := TRB->GRUPO
cProd  := TRB->PRODUTO
nContreg:=0

//INICIO DO BLOCO DE IMPRESSAO DAS LINHAS COM CHAMADAS PARA AS FUNCOES DE SUBTOTAIS
While !TRB->(Eof())  
      IncRegua()
      nLastKey := Inkey()
      IF lEnd
		 @PROW()+1,001 PSAY STR0017 // "Operacao Cancelada pelo Operador"
		 Exit
	   EndIf 
      If li >= 50 
	     cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
	     li := PROW() + 1		//8
	   End
 Do Case 
   Case aReturn[8]=1
     SubTotal1() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 1
     @ li , 000 PSAY TRB->FILIAL
     @ li , 009 PSAY TRB->PRODUTO
	  @ li , 029 PSAY TRB->GRUPO
	  @ li , 040 PSAY TRB->ORDEM   PICTURE "9,999,999,999,999.99"
	  @ li , 061 PSAY TRB->QUANT   PICTURE "9,999,999,999,999.99"
	  @ li , 082 PSAY TRB->VRUNIT  PICTURE "9,999,999,999,999.99"
     nTLjaOrd := nTLjaOrd + TRB->ORDEM
     nTljaQtd := nTLjaQtd+ TRB->QUANT 
     nTLjaVal := nTLjaVal+ TRB->VRUNIT
     nTGeralOrd:= nTGeralOrd+ TRB->ORDEM
     nTGeralQtd:= nTGeralQtd+ TRB->QUANT 
     nTGeralVal:= nTGeralVal+ TRB->VRUNIT
	  nContreg := nContreg + 1
	  li := li + 1
     IF  nContReg == LastRec()
	  		 li := li + 2                       
     		 @ li , 000 PSAY STR0020    //"TOTAL DA FILIAL"
     		 @ li , 017 PSAY cLoja
//     		 @ li , 018 PSAY "-------------->"
			 @ li , 040 PSAY nTLjaOrd  PICTURE "9,999,999,999,999.99"
	  		 @ li , 061 PSAY nTljaQtd  PICTURE "9,999,999,999,999.99"
	  		 @ li , 082 PSAY nTLjaVal  PICTURE "9,999,999,999,999.99"
 		    nTLjaOrd := 0                   
 		    nTljaQtd := 0
 		    nTLjaVal := 0
  			 li := li + 2 
			 cLoja    := TRB->FILIAL
	  EndIF
     TRB->(DbSkip())      

   Case aReturn[8]=2
     SubTotal2() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 2
     @ li , 000 PSAY TRB->PRODUTO
     @ li , 020 PSAY TRB->FILIAL
	  @ li , 029 PSAY TRB->GRUPO
	  @ li , 040 PSAY TRB->ORDEM   PICTURE "9,999,999,999,999.99"
	  @ li , 061 PSAY TRB->QUANT   PICTURE "9,999,999,999,999.99"
	  @ li , 082 PSAY TRB->VRUNIT  PICTURE "9,999,999,999,999.99"
     nTProdOrd := nTProdOrd + TRB->ORDEM
     nTProdQtd := nTProdQtd+ TRB->QUANT 
     nTProdVal := nTProdVal+ TRB->VRUNIT
     nTGeralOrd:= nTGeralOrd+ TRB->ORDEM
     nTGeralQtd:= nTGeralQtd+ TRB->QUANT 
     nTGeralVal:= nTGeralVal+ TRB->VRUNIT
	  nContreg := nContreg + 1
	  li := li + 1
	  IF  nContReg == LastRec()
  		 li := li + 2                       
  		 @ li , 000 PSAY STR0029    //"TOTAL DO PRODUTO"
  		 @ li , 017 PSAY cProd
//  		 @ li , 032 PSAY "------->"
	 	 @ li , 040 PSAY nTProdOrd  PICTURE "9,999,999,999,999.99"
	  	 @ li , 061 PSAY nTProdQtd  PICTURE "9,999,999,999,999.99"
	  	 @ li , 082 PSAY nTProdVal  PICTURE "9,999,999,999,999.99"
		 nTProdOrd := 0
	    nTProdQtd := 0	     
	    nTProdVal := 0
		 cProd    := TRB->PRODUTO  
		 li:=li+2
	  EndIF
     TRB->(DbSkip())      

   Case aReturn[8]=3
	  SubTotal3() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 3
     @ li , 000 PSAY TRB->FILIAL
	  @ li , 009 PSAY TRB->GRUPO
     @ li , 019 PSAY TRB->PRODUTO
	  @ li , 040 PSAY TRB->ORDEM   PICTURE "9,999,999,999,999.99"
	  @ li , 061 PSAY TRB->QUANT   PICTURE "9,999,999,999,999.99"
	  @ li , 082 PSAY TRB->VRUNIT  PICTURE "9,999,999,999,999.99"
     nTLjaOrd := nTLjaOrd + TRB->ORDEM
     nTljaQtd := nTLjaQtd+ TRB->QUANT 
     nTLjaVal := nTLjaVal+ TRB->VRUNIT
     nTGrpOrd := nTGrpOrd + TRB->ORDEM
     nTGrpQtd := nTGrpQtd+ TRB->QUANT 
     nTGrpVal := nTGrpVal+ TRB->VRUNIT
     nTGeralOrd:= nTGeralOrd+ TRB->ORDEM
     nTGeralQtd:= nTGeralQtd+ TRB->QUANT 
     nTGeralVal:= nTGeralVal+ TRB->VRUNIT
	  nContreg := nContreg + 1
	  li := li + 1
	  IF  nContReg == LastRec()
	  		li := li + 2
	  		@ li , 000 PSAY STR0018       //"TOTAL DO GRUPO"
     		@ li , 017 PSAY cGrupo
//	  		@ li , 020 PSAY "-------------->"
	  		@ li , 040 PSAY nTGrpOrd  PICTURE "9,999,999,999,999.99"
	  		@ li , 061 PSAY nTGrpQtd  PICTURE "9,999,999,999,999.99"
	  		@ li , 082 PSAY nTGrpVal  PICTURE "9,999,999,999,999.99"
     		nTGrpOrd := 0
     		nTGrpQtd := 0
     		nTGrpVal := 0
	  		li:=li+2
	  		cGrupo    := TRB->GRUPO
  		   li := li + 2                       
     		@ li , 000 PSAY STR0020    //"TOTAL DA FILIAL"
     		@ li , 017 PSAY cLoja
//     		@ li , 018 PSAY "-------------->"
			@ li , 040 PSAY nTLjaOrd  PICTURE "9,999,999,999,999.99"
	  		@ li , 061 PSAY nTljaQtd  PICTURE "9,999,999,999,999.99"
	  		@ li , 082 PSAY nTLjaVal  PICTURE "9,999,999,999,999.99"
 		   nTLjaOrd := 0                   
 		   nTljaQtd := 0
 		   nTLjaVal := 0
  			li := li + 2 
			cLoja    := TRB->FILIAL
		EndIF
      TRB->(DbSkip())

   Case aReturn[8]=4
     SubTotal4() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 4
	  @ li , 000 PSAY TRB->GRUPO
     @ li , 010 PSAY TRB->PRODUTO
     @ li , 030 PSAY TRB->FILIAL
	  @ li , 040 PSAY TRB->ORDEM   PICTURE "9,999,999,999,999.99"
	  @ li , 061 PSAY TRB->QUANT   PICTURE "9,999,999,999,999.99"
	  @ li , 082 PSAY TRB->VRUNIT  PICTURE "9,999,999,999,999.99"
     nTProdOrd:= nTProdOrd + TRB->ORDEM
     nTProdQtd:= nTProdQtd+ TRB->QUANT 
     nTProdVal:= nTProdVal+ TRB->VRUNIT
     nTGrpOrd := nTGrpOrd + TRB->ORDEM
     nTGrpQtd := nTGrpQtd+ TRB->QUANT 
     nTGrpVal := nTGrpVal+ TRB->VRUNIT
     nTGeralOrd:= nTGeralOrd+ TRB->ORDEM
     nTGeralQtd:= nTGeralQtd+ TRB->QUANT 
     nTGeralVal:= nTGeralVal+ TRB->VRUNIT
	  nContreg := nContreg + 1
	  li := li + 1
	  IF  nContReg == LastRec()
			li := li + 2                       
  		 	@ li , 000 PSAY STR0029    //"TOTAL DO PRODUTO"
  		 	@ li , 017 PSAY cProd
//  		 	@ li , 032 PSAY "------->"
	 	 	@ li , 040 PSAY nTProdOrd  PICTURE "9,999,999,999,999.99"
	  	 	@ li , 061 PSAY nTProdQtd  PICTURE "9,999,999,999,999.99"
	  	 	@ li , 082 PSAY nTProdVal  PICTURE "9,999,999,999,999.99"
		 	nTProdOrd := 0
	    	nTProdQtd := 0	     
	    	nTProdVal := 0
		 	cProd    := TRB->PRODUTO  
		 	li:=li+2
  		 	li := li + 2
  		 	@ li , 000 PSAY STR0018       //"TOTAL DO GRUPO"
  		 	@ li , 017 PSAY cGrupo
//  		 	@ li , 020 PSAY "-------------->"
		 	@ li , 040 PSAY nTGrpOrd PICTURE "9,999,999,999,999.99"
		 	@ li , 061 PSAY nTGrpQtd PICTURE "9,999,999,999,999.99"
		 	@ li , 082 PSAY nTGrpVal PICTURE "9,999,999,999,999.99"
  		 	nTGrpOrd := 0
  		 	nTGrpQtd := 0
  		 	nTGrpVal := 0
  		 	li:=li+2
  		 	cGrupo    := TRB->GRUPO
	  EndIF
     TRB->(DbSkip())  

   Otherwise 
   Return(.T.)
 Endcase
EndDo

//TOTALIZADOR GERAL 
li:=li+2
@ li , 000 PSAY STR0022     //"TOTAL GERAL"
//@ li , 012 PSAY "-------------->"
@ li , 040 PSAY nTGeralOrd PICTURE "9,999,999,999,999.99"
@ li , 061 PSAY nTGeralQtd PICTURE "9,999,999,999,999.99"
@ li , 082 PSAY nTGeralVal PICTURE "9,999,999,999,999.99"
//li:=li+2
//@ li , 000 PSAY STR0023     //"FIM DO RELATORIO ---->"
//@ li , 024 PSAY nContreg 
//@ li , 030 PSAY STR0024     //" REGISTRO(S) PROCESSADO(S)"	 

Roda(0,"","M")


Set Filter To	

RetIndex("PA2")

dbCloseArea("TRB")
If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal1³ Autor ³ Humberto da S. Favero ³ Data ³ 02/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal1()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal1()

IF  cLoja <> TRB->FILIAL  // Quebra Por Loja	    	
	 li := li + 2                       
    @ li , 000 PSAY STR0020    //"TOTAL DA FILIAL"
    @ li , 017 PSAY cLoja
//    @ li , 018 PSAY "-------------->"
	 @ li , 040 PSAY nTLjaOrd
	 @ li , 061 PSAY nTljaQtd
 	 @ li , 082 PSAY nTLjaVal
    nTLjaOrd := 0                   
    nTljaQtd := 0
    nTLjaVal := 0
	 li := li + 2 
	 cLoja    := TRB->FILIAL
EndIF 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal2³ Autor ³ Humberto da S. Favero ³ Data ³ 02/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal2()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal2()

IF  cProd <> TRB->PRODUTO   // Quebra Por Produto 
  	 li := li + 2                       
	 @ li , 000 PSAY STR0029    //"TOTAL DO PRODUTO"
	 @ li , 017 PSAY cProd
//	 @ li , 032 PSAY "------->"
 	 @ li , 040 PSAY nTProdOrd  PICTURE "9,999,999,999,999.99"
  	 @ li , 061 PSAY nTProdQtd  PICTURE "9,999,999,999,999.99"
  	 @ li , 082 PSAY nTProdVal  PICTURE "9,999,999,999,999.99"
	 nTProdOrd := 0
    nTProdQtd := 0	     
    nTProdVal := 0
	 cProd    := TRB->PRODUTO  
	 li:=li+2
EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal3³ Autor ³ Humberto da S. Favero ³ Data ³ 02/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal3()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal3()

Do Case 
	Case cLoja  <> TRB->FILIAL 
  		nOpc:=1
	Case cGrupo <> TRB->GRUPO  
  		nOpc:=2
  	Otherwise 
	Return(.T.)
Endcase

IF  nOpc = 2  // Quebra Por Grupo de Produto
	li := li + 2
	@ li , 000 PSAY STR0018       //"TOTAL DO GRUPO"
	@ li , 017 PSAY cGrupo
//	@ li , 020 PSAY "-------------->"
	@ li , 040 PSAY nTGrpOrd PICTURE "9,999,999,999,999.99"
	@ li , 061 PSAY nTGrpQtd PICTURE "9,999,999,999,999.99"
	@ li , 082 PSAY nTGrpVal PICTURE "9,999,999,999,999.99"
	nTGrpOrd := 0
	nTGrpQtd := 0
	nTGrpVal := 0
	li:=li+2
	cGrupo    := TRB->GRUPO
ElseIF  nOpc = 1  // Quebra Por Loja
	IF nTGrpQtd <> 0
  		li := li + 2
  		@ li , 000 PSAY STR0018       //"TOTAL DO GRUPO"
  		@ li , 017 PSAY cGrupo
//  		@ li , 020 PSAY "-------------->"
		@ li , 040 PSAY nTGrpOrd PICTURE "9,999,999,999,999.99"
		@ li , 061 PSAY nTGrpQtd PICTURE "9,999,999,999,999.99"
		@ li , 082 PSAY nTGrpVal PICTURE "9,999,999,999,999.99"
  		nTGrpOrd := 0
  		nTGrpQtd := 0
  		nTGrpVal := 0
 		li:=li+2
  		cGrupo    := TRB->GRUPO
   EndIF
 	li := li + 2                       
 	@ li , 000 PSAY STR0020    //"TOTAL DA FILIAL"
 	@ li , 017 PSAY cLoja
// 	@ li , 018 PSAY "-------------->"
 	@ li , 040 PSAY nTLjaOrd
 	@ li , 061 PSAY nTljaQtd
 	@ li , 082 PSAY nTLjaVal
 	nTLjaOrd := 0                   
 	nTljaQtd := 0
 	nTLjaVal := 0
 	li := li + 2 
 	cLoja    := TRB->FILIAL
EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal4³ Autor ³ Humberto da S. Favero ³ Data ³ 02/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal4()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal4()

Do Case 
	Case cGrupo <> TRB->GRUPO 
  		nOpc:=1
	Case cProd <> TRB->PRODUTO
		nOpc:=2
	Otherwise 
	Return(.T.)
Endcase

IF  nOpc = 2  // Quebra Por Produto
	 li := li + 2                       
	 @ li , 000 PSAY STR0029    //"TOTAL DO PRODUTO"
	 @ li , 017 PSAY cProd
//	 @ li , 032 PSAY "------->"
 	 @ li , 040 PSAY nTProdOrd  PICTURE "9,999,999,999,999.99"
  	 @ li , 061 PSAY nTProdQtd  PICTURE "9,999,999,999,999.99"
  	 @ li , 082 PSAY nTProdVal  PICTURE "9,999,999,999,999.99"
	 nTProdOrd := 0
    nTProdQtd := 0	     
    nTProdVal := 0
	 cProd    := TRB->PRODUTO  
	 li:=li+2
ElseIF  nOpc = 1  // Quebra Por Grupo de Produto 
	IF nTProdQtd <> 0
  		 li := li + 2                       
  		 @ li , 000 PSAY STR0029    //"TOTAL DO PRODUTO"
  		 @ li , 017 PSAY cProd
//  		 @ li , 032 PSAY "------->"
	 	 @ li , 040 PSAY nTProdOrd  PICTURE "9,999,999,999,999.99"
	  	 @ li , 061 PSAY nTProdQtd  PICTURE "9,999,999,999,999.99"
	  	 @ li , 082 PSAY nTProdVal  PICTURE "9,999,999,999,999.99"
		 nTProdOrd := 0
	    nTProdQtd := 0	     
	    nTProdVal := 0
		 cProd    := TRB->PRODUTO  
		 li:=li+2
	EndIF
	li := li + 2
	@ li , 000 PSAY STR0018       //"TOTAL DO GRUPO"
	@ li , 017 PSAY cGrupo
//	@ li , 020 PSAY "-------------->"
	@ li , 040 PSAY nTGrpOrd PICTURE "9,999,999,999,999.99"
	@ li , 061 PSAY nTGrpQtd PICTURE "9,999,999,999,999.99"
	@ li , 082 PSAY nTGrpVal PICTURE "9,999,999,999,999.99"
	nTGrpOrd := 0
	nTGrpQtd := 0
	nTGrpVal := 0
	li:=li+2
	cGrupo    := TRB->GRUPO
EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Lr070Chec³ Autor ³ Pilar S Alabaladejo   ³ Data ³ 19/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os registros                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lr070Chec()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function Lr070Chec()
cQuery :=          'PA2->PA2_FILIAL >="' + mv_par01 + '".And.'
cQuery := cQuery + 'PA2->PA2_FILIAL <="' + mv_par02 + '".And.'
cQuery := cQuery + 'PA2->PA2_PRODUT >="' + mv_par05 + '".And.'
cQuery := cQuery + 'PA2->PA2_PRODUT <="' + mv_par06 + '"' 
Return (cQuery)                                              