#include "KEXR640.ch"    
#include "rwmake.ch"    
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR640	³ Autor ³ Humberto S. Favero    ³ Data ³ 31.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Faturas emitidas dos Tickets                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak MEXICO 							              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR640()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := STR0001   // "Este programa emitira o relatorio de Impostos"
Local cDesc2      := STR0002   // "conforme parametros do usuario"          
Local cDesc3      := "" 
Local cQuery      := "" 
Local aRegs       := {}  
Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "SF2"
Private cTitulo   := STR0003  //   "Impostos Acumulados"
Private cPerg     := "KEX640"
Private cWnrel    := "KEXR640"
Private nLastKey  := 0      
Private aOrdem    := {STR0006}   
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",STR0007,STR0007,STR0007,"MV_CH1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR0008,STR0008,STR0008,"MV_CH2","C",06,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR0009,STR0009,STR0009,"MV_CH3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",STR0010,STR0010,STR0010,"MV_CH4","C",03,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,"KEX640")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEX640",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01  //	Do Documento(NF)    ³
//³ mv_par02  //	Ate o Documento(NF) ³
//³ mv_par03  //	Da serie            ³
//³ mv_par04  //	Ate o serie         ³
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

RptStatus({|lEnd| LJK640Imp(cTamanho)},cTitulo)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK640IMP³ Autor ³ Humberto              ³ Data ³ 31.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Impostos Acumulados              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK640Imp(cTamanho) 

Private aImpostos := {}
Private cCabec1      := STR0011    
Private cCabec2      := ""
Private cnomeprog    := "KEXR640"   
Private cNomeArq     := ""
Private cChavD2      := ""
Private cIndD2       := ""
Private cNota        := ""
Private cSerie       := ""    
Private dEmissao     := ctod("")
Private nTotal       := 0
Private cCliente     := "" 
Private cLoja        := ""
Private nValImp      := 0
Private nGeral       := 0
Private nGerImp      := 0
Private li         := 80
Private nOpc	   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para SD2 para criacao da Area TRB  ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SD2")
cIndD2  := CriaTrab(NIL,.f.)
cChavD2 := "D2_FILIAL+D2_NOTFAT+D2_SERFAT" 
cFiltro := "!Empty(D2_NOTFAT)"
IndRegua("SD2",cIndD2,cChavD2,,cFiltro, STR0012)

dbSelectArea("SD2")

If Empty(MV_PAR01)
   DbGoTop()
Else
   If !DbSeek(xFilial("SD2") + MV_PAR01, .T.)
      Return
   Endif
Endif   

#IFNDEF TOP
	dbSetIndex(cIndD2+OrdBagExt())
#ENDIF
                        
cNota  := SD2->D2_NOTFAT 
cSerie := SD2->D2_SERFAT 

While !SD2->(EOF()) .and. SD2->D2_NOTFAT >= MV_PAR01 .and. SD2->D2_NOTFAT <= MV_PAR02
        // Despreza as series diferentes da parametrizada        
        If SD2->D2_SERFAT < MV_PAR03 .or. SD2->D2_SERFAT > MV_PAR04
           SD2->(Dbskip())
           Loop
        Endif
 
        dEmissao := SD2->D2_EMISSAO
        cCliente := SD2->D2_CLIENTE
        cLoja    := SD2->D2_LOJA          
        
        nTotal   := nTotal + SD2->D2_TOTAL
                   
        aImpostos := {}	       
                
        dbSelectArea("SF4")
     	dbSetOrder(1)
    	dbSeek(xFilial("SF4")+SD2->D2_TES)  //TES

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
        //³ item 															   ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
	    
    	aImpostos := TesImpInf(SD2->D2_TES)	   
	                                          
	    If Len(aImpostos) > 0
           cCampo := aImpostos[1][2]  //Nome do campo onde grava os impostos
    	   aTam:=TamSX3(cCampo)                        
    	   cCampo := "SD2->"+cCampo                       
           nValImp	+=	Round(&(cCampo),aTam[2])
		Endif   

        DbSelectArea("SD2")	    
        SD2->(dbskip())
        
        If cNota <> SD2->D2_NOTFAT .or. cSerie <> SD2->D2_SERFAT
           Impr640()
           cNota  := SD2->D2_NOTFAT 
           cSerie := SD2->D2_SERFAT            
        Endif
End       

If nGeral > 0
   li+=2   
   @ li,000      Psay STR0014
   @ li,073      Psay nGeral  picture PesqPict("SD2","D2_TOTAL")
   @ li,PCol()+1 Psay nGerImp picture PesqPict("SD2","D2_VALIMP1")    
   @ li,PCol()+1 Psay (nGeral - nGerImp) picture PesqPict("SD2","D2_TOTAL")    
Endif

Roda(0,"",cTamanho)
      
set device to screen
            
DbSelectArea("SD2")
RetIndex("SD2")
Set Filter To
dbGoTop()
Ferase(cIndD2+OrdBagExt())

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Impr640  ³ Autor ³ Mauricio Canalle      ³ Data ³ 21.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Impostos Acumulados              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function Impr640(cTamanho) 

IF lEnd
   @PROW()+1,001 PSAY STR0013 // "Operacao Cancelada pelo Operador"
   Return
EndIf    

IF li >= 55 
   cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,15)
   li := PROW() + 1		
End
                               
DbSelectArea("SA1")
DbSetOrder(1)    
DbSeek(xFilial()+cCliente+cLoja)  
DbSelectArea("SD2")

@ li,000      Psay cNota
@ li,PCol()+3 Psay cSerie
@ li,PCol()+1 Psay dEmissao
@ li,PCol()+1 Psay cCliente
@ li,PCol()+1 Psay cLoja
@ li,PCol()+1 Psay SA1->A1_NOME
@ li,PCol()+1 Psay nTotal  picture PesqPict("SD2","D2_TOTAL")
@ li,PCol()+1 Psay nValImp picture PesqPict("SD2","D2_VALIMP1")
@ li,PCol()+1 Psay (nTotal - nValImp) picture PesqPict("SD2","D2_TOTAL")
li++
      
nGeral  += nTotal
nGerImp += nValImp

nTotal  := 0
nValImp := 0

Return