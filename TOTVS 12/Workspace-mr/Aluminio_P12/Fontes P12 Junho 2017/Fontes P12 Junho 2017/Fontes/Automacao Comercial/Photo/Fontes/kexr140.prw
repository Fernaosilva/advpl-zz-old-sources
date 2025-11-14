#include "KEXR140.ch"    
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR140	³ Autor ³ Humberto S. Favero    ³ Data ³ 07.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ LISTAGEM CONTROLE KIT                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function KEXR140()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := STR0001   // "Este programa emitira a Listagem de Controles Kit"
Local cDesc2      := STR0002   // "conforme parametros do usuario"          
Local cDesc3      := "" 
Local cQuery      := "" 
Local aRegs       := {}  
Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "PB5"
Private cTitulo   := STR0003  //   "Controle Kit"
Private cPerg     := "KEXR14"
Private cWnrel    := "KEXR140"
Private nLastKey  := 0      
Private aOrdem    := {STR0012}   
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0                                 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","PB5",""})
AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"mv_ch2","C",15,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","PB5",""})

ValidPerg(aRegs,"KEXR14")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEXR14",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01	  //	Da Estrutura        ³
//³ mv_par02	  //	Ate a Estrutura     ³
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
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Humberto              ³ Data ³ 07.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao das Estruturas dwe Produtos                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

STATIC Function LJK070Imp(cTamanho) 
Local cCabec1     := STR0008   
Local cCabec2     := STR0009   
Local cnomeprog   := "KEXR140"   
Local aCampos     := {}
Local nRecG1      := 0
Local cNomeArq    := ""
Local cConPB5     := ""
Local cIndex      := ""
Local cChavPB5    := ""
Local nIndPB5     := 0
Local cIndPB5     := ""
Local cDescricao  :=""
Private cEst      := ""
Private lin       := 80
Private nCont  := 0

If aReturn[8] == 1
	cTitulo := cTitulo + " - " +STR0012
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para PB5 para criacao da Area TRB  ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndPB5 := CriaTrab(NIL,.F.)
DbSelectArea("PB5")
DbSetOrder(1)
cChavPB5:= IndexKey()
IndRegua("PB5",cIndPB5,cChavPB5,,lr070chec(), STR0010)
//nIndPB5 := RetIndex("PB5")  // Farineli - 26/10/00
dbSelectArea("PB5")
#IFNDEF TOP
	dbSetIndex(cIndPB5+OrdBagExt())
#ENDIF
//dbSetOrder(nIndPB5+1)   // Farineli - 26/10/00
//dbGoTop()               // Farineli - 26/10/00

If Bof() .And. EOF()
   Set Device To Screen
   Help(" ",1,"RECNO")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("PB5")
	Set Filter To
	dbGoTop()
	Ferase(cIndPB5+OrdBagExt())
	Return
End
SetRegua(RecCount())

aTam:=TamSX3("PB5_CODKIT")
AADD(aCampos,{"CODKIT" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PB5_DESCRI")
AADD(aCampos,{"DESC" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PB5_CODPRO")
AADD(aCampos,{"COMP" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_DESC")
AADD(aCampos,{"DESCCOMP" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PB5_QUANT")
AADD(aCampos,{"QUANT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("B0_PRV1")
AADD(aCampos,{"PRUNIT" ,"N",aTam[1],aTam[2]})

cNomeArq := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO DA QUEBRA POR VENDEDOR
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. ) 
dbSelectArea("PB5")
dbGotop()

While !PB5->(EOF())  //TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO

	DbSelectArea("SB0")
	DbSetOrder(1)
	DbGoTop()
	DbSeek(xFilial("SB0")+PB5->PB5_CODPRO)
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbGoTop()
	DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
	
   IncRegua()
		Reclock("TRB",.T.)
		TRB->CODKIT  := PB5->PB5_CODKIT   
    	TRB->DESC    := PB5->PB5_DESCRI
    	TRB->COMP    := PB5->PB5_CODPRO
    	TRB->QUANT   := PB5->PB5_QUANT 
  		TRB->DESCCOMP:= SB1->B1_DESC
  		TRB->PRUNIT  := VERTAB(0)      // Retorna o Preco da Tabela Padrao de Acordo
                                         // com parametro MV_TABPAD que define tabela Padrao.
 
    	MSUnlock()     
      PB5->(dbskip())
End
   	
cIndex	:= CriaTrab(NIL,.F.)
cConPB5   := "CODKIT+COMP"  //SELECIONA INDICE PARA A AREA DE TRABALHO
IndRegua("TRB",cIndex,cConPB5,,,STR0010)
dbClearIndex()
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(1)
dbGoTop()	  

cEst := TRB->CODKIT
nCont:=0

While !TRB->(Eof())  //INICIO DO BLOCO DE IMPRESSAO DOS REGISTROS DA AREA DE TRABALHO
     IncRegua()
     nLastKey := Inkey()
     
     IF lEnd
		 @PROW()+1,001 PSAY STR0011 // "Operacao Cancelada pelo Operador"
		 Exit
	  EndIf 
	  
     IF lin >= 50 
	     cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
	     lin:= PROW() + 1		//8
	  End
   
   IF cEst <> ALLTRIM(TRB->CODKIT) .OR. nCont == 0
     Lin := Lin + 1
	  @ lin, 000 PSAY TRB->CODKIT
	  @ lin, 016 PSAY SUBSTR(TRB->DESC,1,34)
	  @ lin, 052 PSAY TRB->COMP
	  @ lin, 068 PSAY SUBSTR(TRB->DESCCOMP,1,14)
	  @ lin, 087 PSAY TRB->QUANT Picture "999999.99"
      @ lin, 105 PSAY TRB->PRUNIT Picture PesqPict("SB0","B0_PRV1") // "9999,999,999.99"

	Else
	
	  @ lin, 052 PSAY TRB->COMP
	  @ lin, 068 PSAY SUBSTR(TRB->DESCCOMP,1,14)
	  @ lin, 087 PSAY TRB->QUANT Picture "999999.99"
      @ lin, 105 PSAY TRB->PRUNIT Picture PesqPict("SB0","B0_PRV1") // "9999,999,999.99"

	EndIF
	lin  := Lin + 1
   cEst := ALLTRIM(TRB->CODKIT)
	TRB->(DBSKIP())                        
	nCont := nCont + 1  
		  
EndDo

DbCloseArea("TRB")
Lin := Lin + 1	
//@ Lin , 000 PSAY "Fim do Relatorio->       "     // TI1469 - PAULO FELIX - 30/08/2000
//@ Lin , 025 PSAY nCont Picture "99999"           // TI1469 - PAULO FELIX - 30/08/2000
//@ Lin , 032 PSAY " Registro(s) Processado(s)"    // TI1469 - PAULO FELIX - 30/08/2000

Roda(0,"","M")      // TI1469 - PAULO FELIX - 30/08/2000

RetIndex("PB5")  // Farineli - 26/10/00

IF aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()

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
cQuery :=          'PB5_CODKIT >="' + MV_PAR01 + '".And.'
cQuery := cQuery + 'PB5_CODKIT <="' + MV_PAR02 + '"'
Return (cQuery)                             
