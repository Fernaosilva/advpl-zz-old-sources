#include "RWMAKE.ch"    
#include "KEXR320.ch"    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR320	³ Autor ³ Humberto S. Favero    ³ Data ³ 24.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio Producao de Envelopes Dia/Mes              	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR320()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1      := STR0001
Local cDesc2      := STR0002
Local cDesc3      := ""
Local cQuery      := ""
Local aRegs       := {}
Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "PA2"
Private cTitulo   := STR0003
Private cPerg     := "KEXR32"
Private cWnrel    := "KEXR320"
Private nLastKey  := 0
Private aOrdem    := {STR0035, STR0036}
Private lim       := 132
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "", 1}  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           *   1    2      3        4     5   6  7 8  9  10   11        12    13 14    15    16 17 18 19 20 21 22 23 24 25  26
           *ÚÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÂÄÄÂÄÂÄÂÄÄÄÂÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÄÄÄ¿
           *³G    ³ O  ³PERGUNTA³V       ³T  ³T ³D³P³ G ³V ³V         ³ D    ³C ³V ³D       ³C ³V ³D ³C ³V ³D ³C ³V ³D ³C ³F    ³
           *³ R   ³ R  ³        ³ A      ³ I ³A ³E³R³ S ³A ³ A        ³  E   ³N ³A ³ E      ³N ³A ³E ³N ³A ³E ³N ³A ³E ³N ³3    ³
           *³  U  ³ D  ³        ³  R     ³  P³MA³C³E³ C ³ L³  R       ³   F  ³ T³ R³  F     ³ T³R ³F ³ T³R ³F ³ T³R ³F ³ T³     ³
           *³   P ³ E  ³        ³   I    ³  O³NH³ ³S³   ³ I³   0      ³    0 ³ 0³ 0³   0    ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³     ³
           *³    O³ M  ³        ³    AVL ³   ³ O³ ³E³   ³ D³    1     ³    1 ³ 1³ 2³    2   ³ 2³3 ³3 ³ 3³4 ³4 ³ 4³5 ³5 ³ 5³     ³
   AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"MV_CH1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"MV_CH2","C",02,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"03",STR0008,STR0008,STR0008,"MV_CH3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04",STR0009,STR0009,STR0009,"MV_CH4","C",04,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"05",STR0010,STR0010,STR0010,"MV_CH5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
	AADD(aRegs,{cPerg,"06",STR0011,STR0011,STR0011,"MV_CH6","C",15,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
	AADD(aRegs,{cPerg,"07",STR0012,STR0012,STR0012,"MV_CH7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"08",STR0013,STR0013,STR0013,"MV_CH8","D",08,0,0,"G","(mv_par08>=mv_par07)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"09",STR0027,STR0027,STR0027,"MV_CH9","N",01,0,0,"C","","mv_par09",STR0050,"","","","",STR0051,"","","","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,"KEXR32")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEXR32",.F.)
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
//³ mv_par09	  //	Analitico/Sintetico ³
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
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Humberto              ³ Data ³ 24.08.00 ³±±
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
Local cnomeprog         := "KEXR320"
Local aCampos           := {}
Local nRecPA2           := 0
Local cNomeArq          := ""
Local cNomeArq2         := ""
Local cConPA2           := ""
Local cConWRK           := ""
Local cIndex            := ""
Local cChavPA2          := ""
Local nIndPA2           := 0
Local cIndPA2           := ""
Private nTGrpOrd        := 0
Private nTGrpQtd        := 0
Private nTGrpVlr        := 0
Private nTLjaOrd        := 0
Private nTLjaQtd        := 0
Private nTLjaVlr        := 0
Private nTProdOrd       := 0
Private nTProdQtd       := 0
Private nTProdVlr       := 0
Private nTGeralOrd      := 0
Private nTGeralQtd      := 0
Private nTGeralVlr      := 0
Private nContreg        := 0 
Private cProd           := ""
Private cLoja           := ""
Private cGrupo          := ""
Private li              := 80
Private nOpc	         := 0
Private cProduto        := ""
Private cFili         := ""
Private nOrdem          := 0
Private nValor          := 0 
Private nQuant          := 0 
Private cGrpTmp         := ""
Private lAjuda          := .T.
Private nCont	         := 0
Private nUltRec         := 0

IF MV_PAR09 == 1	
	Do Case 
   	Case aReturn[8]=1
			cCabec1                := STR0014 
			cCabec2                := STR0015 
			cTitulo := cTitulo + " - " + STR0035 + " - " + STR0050
	   Case aReturn[8]=2
			cCabec1                := STR0025 
			cCabec2                := STR0026 
			cTitulo := cTitulo + " - " + STR0036 + " - " + STR0050		
	   Otherwise 
	   Return(.T.)
	Endcase
Else
	Do Case 
   	Case aReturn[8]=1
			cCabec1                := STR0014 
			cCabec2                := STR0015 
			cTitulo := cTitulo + " - " + STR0035 + " - " + STR0051
	   Case aReturn[8]=2
			cCabec1                := STR0025 
			cCabec2                := STR0026 
			cTitulo := cTitulo + " - " + STR0036 + " - " + STR0051		
	   Otherwise 
	   Return(.T.)
	Endcase
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para PA2 para criacao da Area TRB  ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndPA2 := CriaTrab(NIL,.F.)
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
AADD(aCampos,{"DTA" ,"D",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_ENVELO")
AADD(aCampos,{"ENVELO" ,"C",aTam[1],aTam[2]})

cNomeArq  := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO 
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. )
cNomeArq2 := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO2 PARA TRATAMENTO DO TIPO DE RELATORIO SINTETICO
dbUseArea( .T.,, cNomeArq2, "WRK", , , .F. )

PA2->(DBGOTOP())

IF MV_PAR09 == 2

	cProduto := PA2->PA2_PRODUT
	cFili  := PA2->PA2_FILIAL               
	nOrdem := nQuant := nValor := nCont := 0
	dbSelectArea("PA2")

	While !PA2->(EOF()) //TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO
   	IncRegua()
   	DbSelectArea("PA1")
   	DbSetOrder(1)
   	DbSeek(PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA)
   	DbSelectArea("SB1")
   	DbSetOrder(1)
   	DbSeek(PA2->PA2_FILIAL+PA2->PA2_PRODUT)
		IF	PA2->PA2_PRODUT == cProduto .And. PA2->PA2_FILIAL == cFili .And.;
			PA1->PA1_DTAINC >= MV_PAR07 .And. PA1->PA1_DTAINC <= MV_PAR08 .And.;
		   PA2->PA2_FILIAL >= MV_PAR01 .And. PA2->PA2_FILIAL <= MV_PAR02 .And.;
			SB1->B1_GRUPO   >= MV_PAR03 .And. SB1->B1_GRUPO   <= MV_PAR04 .And.;
			PA2->PA2_PRODUT >= MV_PAR05 .And. PA2->PA2_PRODUT <= MV_PAR06 
   	
	   		nOrdem   :=  nOrdem + 1
			   nValor   :=  nValor + (PA2->PA2_VRUNIT * PA2->PA2_QUANT)
	  	 	   nQuant   :=  nQuant + PA2->PA2_QUANT
			 	cProduto :=  PA2->PA2_PRODUT
				cFili  :=  PA2->PA2_FILIAL
				cGrpTmp  :=  SB1->B1_GRUPO
				nCont    :=  nCont + 1
	   	   dData    :=  PA1->PA1_DTAINC
				PA2->(dbskip())
			IF nUltRec == nCont
				IF PA1->PA1_DTAINC >= MV_PAR07 .And. PA1->PA1_DTAINC <= MV_PAR08 .And.;
			   	PA2->PA2_FILIAL >= MV_PAR01 .And. PA2->PA2_FILIAL <= MV_PAR02 .And.;
					SB1->B1_GRUPO   >= MV_PAR03 .And. SB1->B1_GRUPO   <= MV_PAR04 .And.;
					PA2->PA2_PRODUT >= MV_PAR05 .And. PA2->PA2_PRODUT <= MV_PAR06 
	 					Reclock("TRB",.T.)
						TRB->FILIAL := cFili
				  		TRB->PRODUTO:= cProduto
				  		TRB->GRUPO  := cGrpTmp
						TRB->ORDEM  := nOrdem
				  		TRB->QUANT  := PA2->PA2_QUANT
						TRB->VRUNIT := nValor
						TRB->DTA   := dData
				  		MSUnlock()
			  	ENDIF	
			EndIF
   	ELSE
			IF PA1->PA1_DTAINC >= MV_PAR07 .And. PA1->PA1_DTAINC <= MV_PAR08 .And.;
		   	PA2->PA2_FILIAL >= MV_PAR01 .And. PA2->PA2_FILIAL <= MV_PAR02 .And.;
				SB1->B1_GRUPO   >= MV_PAR03 .And. SB1->B1_GRUPO   <= MV_PAR04 .And.;
				PA2->PA2_PRODUT >= MV_PAR05 .And. PA2->PA2_PRODUT <= MV_PAR06
					Reclock("TRB",.T.)
					TRB->FILIAL := cFili
		  			TRB->PRODUTO:= cProduto
		  			TRB->GRUPO  := cGrpTmp
					TRB->ORDEM  := nOrdem
		  			TRB->QUANT  := nQuant
					TRB->VRUNIT := nValor
		  			MSUnlock()
		  			nOrdem := nValor := nQuant := 0
			 		cProduto :=  PA2->PA2_PRODUT
					cFili  :=  PA2->PA2_FILIAL
		  	ENDIF	                                                                                 
	   ENDIF
	End

ELSEIF MV_PAR09 == 1

	dbSelectArea("PA2")
	
	While !PA2->(EOF())//TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO
     
   	IncRegua()
   	DbSelectArea("PA1")
   	DbSetOrder(1)
   	DbSeek(PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA)
   	DbSelectArea("SB1")
   	DbSetOrder(1)
   	DbSeek(PA2->PA2_FILIAL+PA2->PA2_PRODUT)
		IF PA1->PA1_DTAINC >= MV_PAR07 .And. PA1->PA1_DTAINC <= MV_PAR08 .And.;
	   	PA2->PA2_FILIAL >= MV_PAR01 .And. PA2->PA2_FILIAL <= MV_PAR02 .And.;
			SB1->B1_GRUPO   >= MV_PAR03 .And. SB1->B1_GRUPO   <= MV_PAR04 .And.;
			PA2->PA2_PRODUT >= MV_PAR05 .And. PA2->PA2_PRODUT <= MV_PAR06

			Reclock("WRK",.T.)
			WRK->FILIAL := PA2->PA2_FILIAL
  			WRK->PRODUTO:= PA2->PA2_PRODUT
  			WRK->GRUPO  := SB1->B1_GRUPO
  			WRK->QUANT  := PA2->PA2_QUANT
			WRK->VRUNIT := PA2->PA2_VRUNIT * PA2->PA2_QUANT
			WRK->ENVELO := PA2->PA2_ENVELO
			WRK->DTA   := PA1->PA1_DTAINC
  			MSUnlock()
			PA2->(DBSKIP())
		ENDIF
   END
	Do Case	// Criacao do indice da Segunda area de trabalho para contagem de envelopes/produtos por dia
	   Case aReturn[8]=1
	   		cConWRK  := "FILIAL+PRODUTO+DTOS(DTA)"
	   Case aReturn[8]=2
	         cConWRK  := "FILIAL+GRUPO+PRODUTO+DTOS(DTA)"
	   Otherwise
	   Return(.T.)
	Endcase
	IndRegua("WRK",cIndex,cConWRK,,,STR0016)
	dbClearIndex()
	dbSetIndex(cIndex+OrdBagExt())
	dbSetOrder(1)
	dbGoTop()                  
	nOrdem := nValor := nQuant := 0
	cProduto := WRK->PRODUTO
	cFili    := WRK->FILIAL
	dData    := WRK->DTA
   WHILE !WRK->(EOF())
		IF	WRK->PRODUTO == cProduto .And. WRK->FILIAL == cFili .And. WRK->DTA == dData
   		nOrdem   :=  nOrdem + 1
		   nValor   :=  nValor + WRK->VRUNIT
   	   nQuant   :=  nQuant + WRK->QUANT  
		 	cProduto :=  WRK->PRODUTO
			cFili    :=  WRK->FILIAL
			cGrpTmp  :=  WRK->GRUPO
			nCont    :=  nCont + 1
   	   dData    :=  WRK->DTA
			cEnvelope:=  WRK->ENVELO
			WRK->(DBSKIP())
		ELSE
			Reclock("TRB",.T.)
			TRB->FILIAL := cFili
	  		TRB->PRODUTO:= cProduto
	  		TRB->GRUPO  := cGrupo  
	  		TRB->QUANT  := nQuant
			TRB->VRUNIT := nValor
	      TRB->ORDEM  := nOrdem
	  		TRB->ENVELO := cEnvelope
	  		MSUnlock()
  			nOrdem := nValor := nQuant := 0
			cProduto := WRK->PRODUTO
			cFili  := WRK->FILIAL
			dData  := WRK->DTA
		ENDIF
   END
ENDIF  
cIndex	:= CriaTrab(NIL,.F.)
Do Case   //SELECIONA INDICE PARA A ORDEM SELECIONADA DEVIDO AS DIFERENTES QUEBRAS
   Case aReturn[8]=1
   		cConPA2  := "FILIAL+PRODUTO+DTOS(DTA)"
   Case aReturn[8]=2
         cConPA2  := "FILIAL+GRUPO+PRODUTO+DTOS(DTA)"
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
While !TRB->(Eof())  //INICIO DO BLOCO DE IMPRESSAO DAS LINHAS COM CHAMADAS PARA AS FUNCOES DE SUBTOTAIS
      IncRegua()
      nLastKey := Inkey()
      IF lEnd
		 @PROW()+1,001 PSAY STR0017 // "Operacao Cancelada pelo Operador"
		 Exit
	   EndIf
      If li >= 50           
         If M_PAG <> 1
            Roda(0,"","M")
         Endif
         cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
	      li := PROW() + 1		//8
	   End
	 Do Case
  	 		Case aReturn[8]=1
     			SubTotal1() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 1
     			@ li , 000 PSAY TRB->FILIAL
     			@ li , 008 PSAY TRB->PRODUTO
	  			@ li , 025 PSAY TRB->GRUPO
	  			@ li , 035 PSAY TRB->ORDEM    PICTURE "999999,999,999.99"
	  			@ li , 054 PSAY TRB->QUANT    PICTURE "999999,999,999.99"
	  			@ li , 073 PSAY TRB->VRUNIT   PICTURE "999999,999,999.99"
     			nTLjaOrd := nTLjaOrd + TRB->ORDEM 
     			nTljaQtd := nTLjaQtd + TRB->QUANT 
     			nTLjaVlr := nTLjaVlr + TRB->VRUNIT
     			nTProdOrd := nTProdOrd + TRB->ORDEM 
     			nTProdQtd := nTProdQtd + TRB->QUANT 
     			nTProdVlr := nTProdVlr + TRB->VRUNIT
     			nTGeralOrd:= nTGeralOrd+ TRB->ORDEM 
     			nTGeralQtd:= nTGeralQtd+ TRB->QUANT 
     			nTGeralVlr:= nTGeralVlr+ TRB->VRUNIT
	  			nContreg := nContreg + 1
	  			li := li + 1
     			IF  nContReg == LastRec()
					li := li + 1
					@ li , 000 PSAY STR0029       //"TOTAL PRODUTO"
					@ li , 015 PSAY cProd 
					@ li , 035 PSAY nTProdOrd    PICTURE "999999,999,999.99"
					@ li , 054 PSAY nTProdQtd    PICTURE "999999,999,999.99"
					@ li , 073 PSAY nTProdVlr    PICTURE "999999,999,999.99"
					nTProdOrd := nTProdQtd := nTProdVlr := 0
					li:=li+2
					cProd    := TRB->Produto
	  				li := li + 1                       
     				@ li , 000 PSAY STR0020    //"TOTAL DA FILIAL"
     				@ li , 015 PSAY cLoja
					@ li , 035 PSAY nTLjaOrd  PICTURE "999999,999,999.99"
	  				@ li , 054 PSAY nTljaQtd  PICTURE "999999,999,999.99"
	  				@ li , 073 PSAY nTLjaVlr  PICTURE "999999,999,999.99"
 				   nTLjaOrd := nTljaQtd := nTLjaVlr := 0
  					li := li + 2
					cLoja    := TRB->FILIAL
	  			EndIF
     			TRB->(DbSkip())

			Case aReturn[8]=2
	  			SubTotal2() //CHAMA FUNCAO SUBTOTAL ESPECIFICA PARA A ORDEM 3
     			@ li , 000 PSAY TRB->FILIAL
     			@ li , 008 PSAY TRB->GRUPO
	  			@ li , 018 PSAY TRB->PRODUTO
	  			@ li , 035 PSAY TRB->ORDEM    PICTURE "999999,999,999.99"
	  			@ li , 054 PSAY TRB->QUANT    PICTURE "999999,999,999.99"
	  			@ li , 073 PSAY TRB->VRUNIT   PICTURE "999999,999,999.99"
     			nTLjaOrd  := nTLjaOrd + TRB->ORDEM 
    			nTljaQtd  := nTLjaQtd + TRB->QUANT 
    			nTLjaVlr  := nTLjaVlr + TRB->VRUNIT
     			nTProdOrd := nTProdOrd + TRB->ORDEM 
     			nTProdQtd := nTProdQtd + TRB->QUANT 
     			nTProdVlr := nTProdVlr + TRB->VRUNIT
     			nTGrpOrd  := nTGrpOrd + TRB->ORDEM 
     			nTGrpQtd  := nTGrpQtd + TRB->QUANT 
     			nTGrpVlr  := nTGrpVlr + TRB->VRUNIT 
     			nTGeralOrd:= nTGeralOrd+ TRB->ORDEM 
     			nTGeralQtd:= nTGeralQtd+ TRB->QUANT 
     			nTGeralVlr:= nTGeralVlr+ TRB->VRUNIT 
	  			nContreg := nContreg + 1
	  			li := li + 1
	  			IF  nContReg == LastRec()
						li := li + 1
						@ li , 000 PSAY STR0029       //"TOTAL PRODUTO"
						@ li , 015 PSAY cProd 
						@ li , 035 PSAY nTProdOrd    PICTURE "999999,999,999.99"
						@ li , 054 PSAY nTProdQtd    PICTURE "999999,999,999.99"
						@ li , 073 PSAY nTProdVlr    PICTURE "999999,999,999.99"
						nTProdOrd := nTProdQtd := nTProdVlr := 0
						li:=li+2
						cProd    := TRB->Produto
	  					li := li + 1
	  					@ li , 000 PSAY STR0018       //"TOTAL DO GRUPO"
     					@ li , 015 PSAY cGrupo
	  					@ li , 035 PSAY nTGrpOrd  PICTURE "999999,999,999.99"
	  					@ li , 054 PSAY nTGrpQtd  PICTURE "999999,999,999.99"
	  					@ li , 073 PSAY nTGrpVlr  PICTURE "999999,999,999.99"
     					nTGrpOrd := nTGrpQtd := nTGrpVlr := 0
	  					li:=li+2
	  					cGrupo    := TRB->GRUPO
  			   		li := li + 1
     					@ li , 000 PSAY STR0020    //"TOTAL DA FILIAL"
     					@ li , 015 PSAY cLoja
						@ li , 035 PSAY nTLjaOrd  PICTURE "999999,999,999.99"
	  					@ li , 054 PSAY nTljaQtd  PICTURE "999999,999,999.99"
	  					@ li , 073 PSAY nTLjaVlr  PICTURE "999999,999,999.99"
 			   		nTLjaOrd := nTljaQtd := nTLjaVlr := 0
  						li := li + 2
						cLoja    := TRB->FILIAL
					EndIF
     		 		TRB->(DbSkip())
     		Otherwise
   		Return(.T.)
		Endcase
EndDo
//TOTALIZADOR GERAL
li:=li+2
@ li , 000 PSAY STR0022     //"TOTAL GERAL"
@ li , 035 PSAY nTGeralOrd    PICTURE "999999,999,999.99"
@ li , 054 PSAY nTGeralQtd    PICTURE "999999,999,999.99"
@ li , 073 PSAY nTGeralVlr    PICTURE "999999,999,999.99"
li:=li+2
Set Filter To              

Roda(0,"","M")

dbSelectArea("TRB")
dbCloseArea()
dbSelectArea("WRK")
dbCloseArea()
Ferase(cNomeArq)
Ferase(cNomeArq2)

RetIndex("PA2")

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
±±³Fun‡…o	 ³ SubTotal1³ Autor ³ Humberto da S. Favero ³ Data ³ 24/08/00 ³±±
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
Do Case 
	Case cLoja <> TRB->FILIAL  
  		nOpc:=1
	Case cProd <> TRB->PRODUTO
  		nOpc:=2
  	Otherwise
	Return(.T.)
Endcase
IF  nOpc = 2  // Quebra Por Produto
	li := li + 1
	@ li , 000 PSAY STR0029       //"TOTAL PRODUTO"
	@ li , 015 PSAY cProd 
	@ li , 035 PSAY nTProdOrd    PICTURE "999999,999,999.99"
	@ li , 054 PSAY nTProdQtd    PICTURE "999999,999,999.99"
	@ li , 073 PSAY nTProdVlr    PICTURE "999999,999,999.99"
	nTProdOrd := nTProdQtd := nTProdVlr := 0
	li:=li+2
	cProd    := TRB->Produto
ElseIF  nOpc = 1  // Quebra Por Loja
	IF nTProdQtd <> 0
  		li := li + 1
		@ li , 000 PSAY STR0029       //"TOTAL PRODUTO"
		@ li , 015 PSAY cProd 
		@ li , 035 PSAY nTProdOrd    PICTURE "999999,999,999.99"
		@ li , 054 PSAY nTProdQtd    PICTURE "999999,999,999.99"
		@ li , 073 PSAY nTProdVlr    PICTURE "999999,999,999.99"
  		nTProdOrd := nTProdQtd := nTProdVlr := 0
 		li:=li+2
  		cProd     := TRB->PRODUTO
   EndIF
	li := li + 1
	@ li , 000 PSAY STR0020    //"TOTAL DA FILIAL"
	@ li , 015 PSAY cLoja
	@ li , 035 PSAY nTLjaOrd   PICTURE "999999,999,999.99"
	@ li , 054 PSAY nTljaQtd   PICTURE "999999,999,999.99"
	@ li , 073 PSAY nTLjaVlr   PICTURE "999999,999,999.99"
	nTLjaOrd := nTljaQtd := nTLjaVlr := 0
	li := li + 2
	cLoja    := TRB->FILIAL
EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal2³ Autor ³ Humberto da S. Favero ³ Data ³ 24/08/00 ³±±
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
Do Case 
	Case cLoja  <> TRB->FILIAL
  		nOpc:=1
	Case cGrupo <> TRB->GRUPO
  		nOpc:=2
	Case cProd <> TRB->PRODUTO
  		nOpc:=3
  	Otherwise
	Return(.T.)
Endcase
IF  nOpc = 3  // Quebra Por Produto
	li := li + 1
	@ li , 000 PSAY STR0029       //"TOTAL PRODUTO"
	@ li , 015 PSAY cProd 
	@ li , 035 PSAY nTProdOrd    PICTURE "999999,999,999.99"
	@ li , 054 PSAY nTProdQtd    PICTURE "999999,999,999.99"
	@ li , 073 PSAY nTProdVlr    PICTURE "999999,999,999.99"
	nTProdOrd := nTProdQtd := nTProdVlr := 0
	li:=li+2
	cProd    := TRB->Produto
ELSEIF  nOpc = 2  // Quebra Por Grupo de Produto
	IF nTProdQtd <> 0
  		li := li + 1
		@ li , 000 PSAY STR0029       //"TOTAL PRODUTO"
		@ li , 015 PSAY cProd 
		@ li , 035 PSAY nTProdOrd    PICTURE "999999,999,999.99"
		@ li , 054 PSAY nTProdQtd    PICTURE "999999,999,999.99"
		@ li , 073 PSAY nTProdVlr    PICTURE "999999,999,999.99"
  		nTProdOrd := nTProdQtd := nTProdVlr := 0
 		li:=li+2
  		cProd     := TRB->PRODUTO
	ENDIF
	li := li + 1
	@ li , 000 PSAY STR0018       //"TOTAL DO GRUPO"
	@ li , 015 PSAY cGrupo
	@ li , 035 PSAY nTGrpOrd    PICTURE "999999,999,999.99"
	@ li , 054 PSAY nTGrpQtd    PICTURE "999999,999,999.99"
	@ li , 073 PSAY nTGrpVlr    PICTURE "999999,999,999.99"
	nTGrpOrd := nTGrpQtd := nTGrpVlr := 0
	li:=li+2
	cGrupo    := TRB->GRUPO
ElseIF  nOpc = 1  // Quebra Por Loja
	IF nTGrpQtd <> 0
		IF nTProdQtd <> 0
	  		li := li + 1
			@ li , 000 PSAY STR0029       //"TOTAL PRODUTO"
			@ li , 015 PSAY cProd 
			@ li , 035 PSAY nTProdOrd    PICTURE "999999,999,999.99"
			@ li , 054 PSAY nTProdQtd    PICTURE "999999,999,999.99"
			@ li , 073 PSAY nTProdVlr    PICTURE "999999,999,999.99"
	  		nTProdOrd := nTProdQtd := nTProdVlr := 0
	 		li:=li+2
	  		cProd     := TRB->PRODUTO
		ENDIF
  		li := li + 1
  		@ li , 000 PSAY STR0018       //"TOTAL DO GRUPO"
  		@ li , 015 PSAY cGrupo
		@ li , 035 PSAY nTGrpOrd    PICTURE "999999,999,999.99"
		@ li , 054 PSAY nTGrpQtd    PICTURE "999999,999,999.99"
		@ li , 073 PSAY nTGrpVlr    PICTURE "999999,999,999.99"
  		nTGrpOrd := nTGrpQtd := nTGrpVlr := 0
 		li:=li+2
  		cGrupo    := TRB->GRUPO
   EndIF
 	li := li + 1
 	@ li , 000 PSAY STR0020    //"TOTAL DA FILIAL"
 	@ li , 015 PSAY cLoja
 	@ li , 035 PSAY nTLjaOrd   PICTURE "999999,999,999.99"
 	@ li , 054 PSAY nTljaQtd   PICTURE "999999,999,999.99"
 	@ li , 073 PSAY nTLjaVlr   PICTURE "999999,999,999.99"
 	nTLjaOrd := 0
 	nTljaQtd := 0
 	nTLjaVlr := 0
 	li := li + 2
 	cLoja    := TRB->FILIAL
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