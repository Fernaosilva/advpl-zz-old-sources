#include "rwmake.ch"      
#include "KEXR410.ch"    

/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR410	³ Autor ³ MARCIO                ³ Data ³ 19.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Rotas			 				               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ KEXR410       															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³	Nao tem                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Function kexr410()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

Local aRegs     := {}  

Local cDesc1    := STR0001 //"Rotas "
Local cDesc2    := STR0002 //"  "
Local cDesc3    := ""
Local cQuery    := "" 
Local cTamanho  := "P"
Local cString   := "PD2"
Local cWnrel    := "KEXR410"
Local cTitulo   := STR0001 //"Rotas "

Local nTipo		:= 0

Private aIndex	:= {}
Private nLastKey  := 0
Private M_PAG     := 1
Private aReturn   := { STR0016, 1,"", 1, 2, 1, "",1 } // Normal
Private cPerg     := "KER410"
Private cArquivo  := Space(08)



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//         +-----+-----+-------+------+------+--------+----+-------+---+------+
//         |GRUPO|ORDEM|PERGUNT|PERSPA|PERENG|VARIAVL |TIPO|TAMANHO|DEC|PRESEL|GSC|VALID|   VAR01  |DEF01   |DEFSPA1|DEFENG1|CNT01|VAR02|DEF02|DEFSAP2|DEFENG2|CNT02|VAR03|DEF03|DEFSPA3|DEFENG3|CNT03|VAR04|DEF04|DEFSPA4|DEFENG4|CNT04|VAR05|DEF05|DEFSPA5|DEFENG5|CNT05|  F3 |GRPSXG|
//  (aPerg,{cPerg,"01" ,STR013 ,STR023,STR033,"MV_CH1","C" ,   02  , 0 ,   0  ,"G",""   ,"mv_par01",""      ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"   ",""    }) // Modelo 508
AADD(aRegs,{cPerg,"01",STR0004,STR0004,STR0004,"mv_ch1","C",   03  , 0 ,   0  ,"G",""  ,"mv_par01",""      ,""    ,""     ,""   ,""   ,""  ,""     ,""     ,""   ,""  ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""    ,""     ,""   ,"PD2",""})
AADD(aRegs,{cPerg,"02",STR0005,STR0005,STR0005,"mv_ch2","C",   03  , 0 ,   0  ,"G",""  ,"mv_par02",""      ,""    ,""     ,"ZZZ",""   ,""  ,""     ,""     ,""   ,""  ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""    ,""     ,""   ,"PD2",""})

ValidPerg(aRegs,"KER410")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,{"Codigo","Descricao"},,cTamanho)

If nLastKey == 27 .or. Lastkey() == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27 .or. Lastkey() == 27
	Return
Endif   

nTipo := IF( aReturn[4]==1,15,18)

//RptStatus({|lEnd| LJR410Imp(cTamanho)},cTitulo)
RptStatus({|lEnd| LJR410Imp(cTamanho,cTitulo,cWnrel,nLastkey,nTipo)},cTitulo)  // Passando variaveis locais como parametro
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LJR410IMP³ Autor ³ MARCIO                ³ Data ³ 14.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Rotas						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

STATIC Function LJR410Imp(cTamanho,cTitulo,cWnrel,nLastkey,nTipo) 

Local cCabec1     :=  STR0022
Local cCabec2     :=  STR0023
Local cNomeProg   := "KEXR410"
Local li          := 60
Local cArqind	  := ""  
Local cFiltro	  := "PD2_CODIGO >= MV_PAR01 .AND. PD2_CODIGO <= MV_PAR02"
Local cChave 	  := If(aReturn[8]=1,"PD2_FILIAL+PD2_CODIGO","PD2_FILIAL+PD2_DESCRI")

dbSelectArea("PD2")          
cArqInd := Criatrab(nil,.F.)
IndRegua("PD2",cArqInd,cChave,,cFiltro,"")
#IFNDEF TOP
  dbSetIndex(cArqInd+OrdBagExt())
#ENDIF
dbGoTop()   
SetRegua(RecCount())
DO WHILE !EOF()
	If li >= 58     
      li := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
      li += 1
	End                                  
   @ li,02 psay PD2_FILIAL
   @ li,10 psay PD2_CODIGO
   @ li,18 psay PD2_DESCRI
   LI += 1  
   dbskip()   
   IncRegua()
Enddo             

//dbSelectArea("PD2")
//dbCloseArea()

RetIndex("PD2")

If File(cArqInd)
  Ferase(cArqInd+OrdBagExt())
Endif  

Roda(0,"",cTamanho)  

If aReturn[5] = 1
   Set Printer TO
   dbCommitAll()
   ourspool(cWnrel)
Endif
MS_FLUSH()