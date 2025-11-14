#INCLUDE "RWMAKE.CH"
#include "KEXR240.ch"    
/*                                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR240	³ Autor ³ Humberto S. Favero    ³ Data ³ 15.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Vendas por Grupo Produto/Acumulado         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 							              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR240()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := STR0001
Local cDesc2      := STR0002
Local cDesc3      := "" 
Local aRegs       := {}  
Private M_PAG     := 1
Private cQuery    := "" 
Private cQuery2   := "" 
Private cTamanho  := "G"
Private cString   := "SD2"
Private cTitulo   := STR0003
Private cPerg     := "KEXR24"
Private cWnrel    := "KEXR240"
Private nLastKey  := 0      
Private aOrdem    := {STR0015}   
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1}
Private nTipo     := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"mv_ch1","C",4,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
	AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"mv_ch2","C",4,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
	AADD(aRegs,{cPerg,"03",STR0016,STR0016,STR0016,"mv_ch3","D",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"04",STR0017,STR0017,STR0017,"mv_ch4","D",8,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"05",STR0018,STR0018,STR0018,"mv_ch5","N",14,2,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"06",STR0019,STR0019,STR0019,"mv_ch6","N",14,2,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,"KEXR24")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("KEXR24",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros    ³
//³ mv_par01	  //	Do Grupo            ³
//³ mv_par02	  //	Ate o Grupo         ³
//³ mv_par03	  //	Do Periodo          ³
//³ mv_par04	  //	Ate o Periodo       ³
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
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Humberto              ³ Data ³ 10.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Contas Correntes                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK070Imp(cTamanho) 
Local cCabec1    := STR0008
Local cCabec2    := STR0009
Local cnomeprog  := "KEXR240"
Local aCampos    := {}
Local cNomeArq   := ""
Local cConD2     := ""
Local cIndex     := ""
Local nRecD2     := 0
Local cChavD2    := ""
Local nIndD2     := 0
Local cIndD2     := ""
Local nTGeral1   := 0
Local nTGeral2   := 0
Local nTGeral3   := 0  
Local nTGeral4   := 0
Local nContreg   := 0 
Local li         := 80
Local cGrupo     := ""
Local nQuant     := 0
Local nValor     := 0
Local nQtdEst    := 0
Local nValEst    := 0
Local cGrpTrb    := ""
Local cDescri    := ""

cTitulo := cTitulo + " - " + STR0015

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para SD2 para criacao da Area TRB  ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                   
cIndD2 := CriaTrab(NIL,.F.)
DbSelectArea("SD2")
DbSetorder(1)
cChavD2 := IndexKey()  
IndRegua("SD2",cIndD2,cChavD2,,lr070chec(), STR0010)
//nIndD2:= RetIndex("SD2")
dbSelectArea("SD2")
#IFNDEF TOP
	dbSetIndex(cIndD2+OrdBagExt())
#ENDIF
//dbSetOrder(nIndD2+1)
dbGoTop()             

If Bof() .And. EOF()
   Set Device To Screen
   Help(" ",1,"RECNO")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices 							         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("SD2")
	Set Filter To
	dbGoTop()
	Ferase(cIndD2+OrdBagExt())
	Return
End

SetRegua(RecCount())

aTam:=TamSX3("D2_GRUPO")
AADD(aCampos,{"GRUPO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("BM_DESC")
AADD(aCampos,{"DESCR" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_QUANT")
AADD(aCampos,{"QUANT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("D2_TOTAL")
AADD(aCampos,{"VALOR" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("D2_QUANT")
AADD(aCampos,{"QUANTEST" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("D2_TOTAL")
AADD(aCampos,{"VALEST" ,"N",aTam[1],aTam[2]})

cNomeArq := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO DA QUEBRA POR VENDEDOR
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. ) 

dbSelectArea("SD2")
dbGoTop()

cGrupo := SD2->D2_GRUPO

While !SD2->(EOF())    //TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO
   IncRegua()

	IF cVersao == "5.07"
		DbSelectArea("SX5")
		DbSetOrder(1)
		DbSeek(xFilial()+"03"+SD2->D2_GRUPO)
   ELSE
		DbSelectArea("SBM")
		DbSetOrder(1)
		DbSeek(xFilial()+SD2->D2_GRUPO)
   ENDIF
   
	IF SD2->D2_GRUPO == cGrupo 
      	nValor  := nValor  +  SD2->D2_TOTAL
      	nQuant  := nQuant  +  SD2->D2_QUANT
    EndIf
    
	SD2->(DBSKIP())  
	
    If SD2->D2_GRUPO <> cGrupo
    	Reclock("TRB",.T.)
		TRB->GRUPO    :=  cGrupo
	   	IF cVersao == "5.07"
		  	TRB->DESCR    :=  SX5->X5_DESCRI
	   	ELSE
		  	TRB->DESCR    :=  SBM->BM_DESC
	   	ENDIF
	  	TRB->QUANT    :=  nQuant
	  	TRB->VALOR    :=  nValor
	  	TRB->QUANTEST :=  mv_par05
	  	TRB->VALEST   :=  mv_par06
	  	MSUnlock()              
	 	nQuant := nValor := nQtdEst := nValESt:= 0
	 	cGrupo :=  SD2->D2_GRUPO
	ENDIF
	 	
End   	

cIndex	:= CriaTrab(NIL,.F.)
cConD2   := "GRUPO"   //SELECIONA INDICE PARA A ORDEM SELECIONADA DEVIDO AS DIFERENTES QUEBRAS
IndRegua("TRB",cIndex,cConD2,,,STR0010)
dbClearIndex()
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(1)
dbGoTop()	  

SetRegua(TRB->(RecCount())) 

nContreg:=0
nQuant := nValor := nQtdEst := nValESt:= 0
cGrpTrb := TRB->GRUPO
		 	  
While !TRB->(Eof())  //INICIO DO BLOCO DE IMPRESSAO DAS LINHAS COM CHAMADAS PARA AS FUNCOES DE SUBTOTAIS
      IncRegua()
      nLastKey := Inkey()
      
      IF lEnd
		 @PROW()+1,001 PSAY STR0011 // "Operacao Cancelada pelo Operador"
		Exit
	  	EndIf 
	  
      If li >= 50 
         If  M_PAG <>1
             RODA(0,"","M")
         Endif
         cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
	      li := PROW() + 1		//8
	  	End
      
		While TRB->GRUPO == cGrpTrb
			nQuant := nQuant  +  TRB->QUANT
			cDescri:= TRB->DESCR
			nValor := nValor  +  TRB->VALOR
			nQtdEst:= nQtdEst +  TRB->QUANTEST
			nValEst:= nValEst +  TRB->VALEST
	   	TRB->(DBSKIP()) 
		End
     	@ li , 001 PSAY cGrpTrb
	  	@ li , 012 PSAY SUBSTR(cDescri,1,29) 
     	@ li , 041 PSAY nQuant Picture "9999,999,999.99"
	  	@ li , 059 PSAY nValor Picture "9999,999,999.99"
	  	@ li , 088 PSAY nQtdEst Picture "9999,999,999.99"
	  	@ li , 112 PSAY nValEst Picture "9999,999,999.99"
	  	nTGeral1 := nTGeral1 + nQuant
	  	nTGeral2 := nTGeral2 + nValor
	  	nTGeral3 := nTGeral3 + nQtdEst
	  	nTGeral4 := nTGeral4 + nValEst
	  	nContreg := nContreg + 1
	  	li := li + 1
		cGrpTrb := TRB->GRUPO
		nQuant := nValor := nQtdEst := nValEst := 0
		
End
li:=li+1
@ li , 000 PSAY STR0012     //"*Total"
@ li , 041 PSAY nTGeral1 Picture "9999,999,999.99"
@ li , 059 PSAY nTGeral2 Picture "9999,999,999.99"	
@ li , 088 PSAY nTGeral3 Picture "9999,999,999.99"
@ li , 112 PSAY nTGeral4 Picture "9999,999,999.99"

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()

Set Filter to

DbSelectArea("TRB")
DbCloseArea()

Ferase(cIndD2+OrdBagExt()) //Apaga indice SD2
Ferase(cIndex+OrdBagExt()) //Apaga indice 
Ferase(cNomeArq+".DBF")    // Apaga arquivo de Trabalho   

RetIndex("SD2")
RetIndex("SBM")

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Lr070Chec³ Autor ³ Pilar S Alabaladejo   ³ Data ³ 19/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os registros									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lr070Chec() 												           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function Lr070Chec()
cQuery :=          ' SD2->D2_GRUPO >="' + mv_par01 + '".And.'
cQuery := cQuery + ' SD2->D2_GRUPO <="' + mv_par02 + '".And.'
cQuery := cQuery + ' DTOS(SD2->D2_EMISSAO) >="' + DTOS(mv_par03) + '".And.'
cQuery := cQuery + ' DTOS(SD2->D2_EMISSAO) <="' + DTOS(mv_par04) + '"'
Return (cQuery)