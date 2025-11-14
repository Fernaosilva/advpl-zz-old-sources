#include "KEXR190.ch"      
#include "rwmake.ch"    

/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR190	³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 24.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Romaneio                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ Especifico Kodak 							              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function KEXR190()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Private cDesc1   := STR0001   // Este programa emitira o relatorio de romaneio
Private aCampos  := {}
Private cDesc3   := "" 
Private aRegs    := {}  
Private M_PAG    := 1
Private cString  := "SD2"
Private cTitulo  := STR0002  //   Romaneio
Private cPerg    := "KEX190"
Private cWnrel   := "KEXR190"
Private nLastKey := 0      
Private aReturn  := {STR0004,1,STR0005, 1, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo    := 0
Private cNomeArq := "" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",OemToAnsi(STR0007),OemToAnsi(STR0007),OemToAnsi(STR0007),"MV_CH1","C",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",OemToAnsi(STR0008),OemToAnsi(STR0008),OemToAnsi(STR0008),"MV_CH2","C",08,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",OemToAnsi(STR0009),OemToAnsi(STR0009),OemToAnsi(STR0009),"MV_CH3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",OemToAnsi(STR0010),OemToAnsi(STR0010),OemToAnsi(STR0010),"MV_CH4","D",08,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0011),OemToAnsi(STR0011),OemToAnsi(STR0011),"MV_CH5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"06",OemToAnsi(STR0012),OemToAnsi(STR0012),OemToAnsi(STR0012),"MV_CH6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"07",OemToAnsi(STR0013),OemToAnsi(STR0013),OemToAnsi(STR0013),"MV_CH7","C",06,0,0,"G","(mv_par07>=mv_par05)","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"08",OemToAnsi(STR0014),OemToAnsi(STR0014),OemToAnsi(STR0014),"MV_CH8","C",02,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"09",OemToAnsi(STR0015),OemToAnsi(STR0015),OemToAnsi(STR0015),"Mv_CH9","N",01,0,0,"C","","mv_par09",OemToAnsi(STR0016),OemToAnsi(STR0016),OemToAnsi(STR0016),"","",OemToAnsi(STR0017),OemToAnsi(STR0017),OemToAnsi(STR0017),"","",OemToAnsi(STR0018),OemToAnsi(STR0018),OemToAnsi(STR0018),"","","","","","","","","","","","",""})
	   
ValidPerg(aRegs,"KEX190")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEX190",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01  //	Romaneio de          ³
//³ mv_par02  //	Romaneio ate         ³
//³ mv_par03  //	Data de              ³
//³ mv_par04  //	Data ate             ³
//³ mv_par05  //	Cliente de           ³
//³ mv_par06  //	Loja de              ³ 
//³ mv_par07  //	Cliente ate          ³
//³ mv_par08  //	Loja ate             ³ 
//³ mv_par09  //	Pedido (Origem)      ³
//³               - 1 Envelope           ³
//³               - 2 Normal             ³
//³               - 3 Ambos              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,      ,cDesc3,.F.,,,"P",,)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

//CRIACAO DE AREA DE TRABALHO
aTam:=TamSX3("D2_ROMANEI")
AADD(aCampos,{"TRB_ROMANE","C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_EMISSAO")
AADD(aCampos,{"TRB_DATA"  ,"D",aTam[1],aTam[2]})
aTam:=TamSX3("D2_CLIENTE")
AADD(aCampos,{"TRB_CLIENT","C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_LOJA")
AADD(aCampos,{"TRB_LOJA"  ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_DOC")
AADD(aCampos,{"TRB_DOC"   ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_SERIE") 
AADD(aCampos,{"TRB_SERIE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_ENVELO")
AADD(aCampos,{"TRB_ENVELO","C",aTam[1],aTam[2]})
aTam:=TamSX3("D2_TOTAL") 
AADD(aCampos,{"TRB_TOTAL" ,"N",aTam[1],aTam[2]})
cNomeArq := CriaTrab(aCampos)          
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. ) 

DbSelectArea("TRB")
cArquivo := CriaTrab(NIL,.F.)
cIndex   := "TRB_ROMANE+TRB_DOC+TRB_SERIE+TRB_ENVELOPE"
IndRegua("TRB",cArquivo,cIndex,,,STR0021)

Processa({|| GeraImp()},STR0017,STR0018,.F.) 

DbSelectArea("TRB")
DbCloseArea()
Ferase(cNomeArq+ ".DBF")
Ferase(cArquivo+OrdBagExt()) 
Ferase(cIndex+OrdBagExt()) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GeraImp  ³ Autor ³ Maurcelo L. Hruschka  ³ Data ³ 25.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama funcao para imprimir                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak    					            				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                    
Static Function GeraImp()      

Local lFlagData := .T.
Local i

DbSelectArea("SD2")
DbSetOrder(5)
If !DbSeek(xFilial("SD2") + dtos(Mv_PAR03))
   For i:= 1 to (MV_PAR04 - MV_PAR03)
      If DbSeek(xFilial("SD2") + dtos(Mv_PAR03 + i))
         lFlagData := .T. 
         Exit
      Else   
         lFlagData := .F. 
      Endif   
   Next
   If !lFlagData 
      DbGotop()
   Endif   
Endif   

ProcRegua(RecCount())

While !SD2->(Eof()) .and. SD2->D2_FILIAL == xFilial("SD2") .and. SD2->D2_EMISSAO >= MV_PAR03 .and. SD2->D2_EMISSAO <= MV_PAR04

    IncProc()

    // Verificando parametros do Cliente
    If SD2->D2_CLIENTE+SD2->D2_LOJA < MV_PAR05+MV_PAR06 .or. ;
       SD2->D2_CLIENTE+SD2->D2_LOJA > MV_PAR07+MV_PAR08
       SD2->(DbSkip())
       Loop
    Endif
    
    // Verificando parametros do Romaneio
    If SD2->D2_ROMANEI < MV_PAR01 .or. SD2->D2_ROMANEI > MV_PAR02
       SD2->(DbSkip())
       Loop
    Endif

    // Tipo de Pedido
    If MV_PAR09 == 1  // Somente Envelope
       If Empty(SD2->D2_ENVELO)
          SD2->(DbSkip())
          Loop
       Endif
    ElseIf MV_PAR09 == 2  // Somente Pedidos
       If !Empty(SD2->D2_ENVELO)
          SD2->(DbSkip())
          Loop
       Endif
    Endif               
    
    DbSelectArea("TRB")  
	IF DbSeek(SD2->D2_ROMANEI + SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_ENVELO)
	   Reclock("TRB",.F.)		                                
	   TRB->TRB_TOTAL += SD2->D2_TOTAL										
	Else
	   Reclock("TRB",.T.)
       TRB->TRB_ROMANE := SD2->D2_ROMANEI
       TRB->TRB_DATA   := SD2->D2_EMISSAO
       TRB->TRB_CLIENT := SD2->D2_CLIENTE
       TRB->TRB_LOJA   := SD2->D2_LOJA
       TRB->TRB_DOC    := SD2->D2_DOC
       TRB->TRB_SERIE  := SD2->D2_SERIE
       TRB->TRB_ENVELO := SD2->D2_ENVELO
       TRB->TRB_TOTAL  := SD2->D2_TOTAL
	Endif
		
   	MSUnlock()     

	DbSelectArea("SD2")	       
	SD2->(DbSkip())

End
     
RptStatus({|lEnd| Imprime()},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Imprime  ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 25.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak      			            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Imprime() 

Local nTipo := 15
Private aImpostos := {}
Private cCabec1      := ""
Private cCabec2      := ""
Private cnomeprog    := "KEXR190"   
Private cNomeArq     := ""
Private cCliente     := "" 
Private cRomaneio    := ""
Private cLoja        := ""
Private li           := 80
Private nOpc         := 0
Private cNome        := ""
Private lPrimeira    := .T. 
Private Li2          := 0
Private nVlrTotal    := 0

nTipo := If(aReturn[4] == 1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para Area TRB ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("TRB")
SetRegua(RecCount())
DbgoTop()                        

While !TRB->(EOF()) 

    IncRegua()       
    
    IF lEnd
       @PROW()+1,001 PSAY STR0022 // "Operacao Cancelada pelo Operador"
       Return
    EndIf    
      
    IF li >= 55
       cabec(cTitulo,"","",cNomeprog,"P",15)
	   li := PROW() + 1		
	Endif
	
    If lPrimeira .or. cRomaneio <> TRB->TRB_ROMANE .or. cCliente <> TRB->TRB_CLIENT
       
       // Se nao for a primeira pagina, pula uma
       If !lPrimeira
          // Imprime totalizacao quando for cliente aglutinado
          If SA1->A1_AGLUT == "S"
             Li:=Li+2
             @ Li,27 PSay OemToAnsi(STR0023)
             @ Li,67 PSay nVlrTotal Picture "@E 9,999,999.99"   //Valor Total
             nVlrTotal := 0
          Endif
   	      cabec(cTitulo,"","",cNomeprog,"P",15)
	      li := PROW() + 1		
       Endif
          
       // Romaneio
       Li++
       @ Li,01 PSay "--> " + OemToAnsi(STR0002) + ": " + TRB->TRB_ROMANE

       // Cliente
       Li := Li + 2      
       DbSelectArea("SA1")
       DbSetOrder(1)
       DbSeek( xFilial("SA1") + TRB->TRB_CLIENT + TRB->TRB_LOJA )
       @ Li,10 PSay OemToAnsi(STR0003) + ": " + TRB->TRB_CLIENT + "/" + TRB->TRB_LOJA + " - " + SA1->A1_NOME

       // Cabecalho de itens
       Li := Li + 3  
       If SA1->A1_AGLUT == "S"
          @ Li,00 PSay OemToAnsi(IIF(cPaisLoc=="SAL",STR0026,STR0024)) // "ENVELOPE    NOTA FISCAL    ASSOCIADO                                  VLR.TOTAL"
       Else
          @ Li,00 PSay OemToAnsi(IIF(cPaisLoc=="SAL",STR0027,STR0025)) // "ENVELOPE    NOTA FISCAL    ASSOCIADO                                           "
       Endif
       Li++
//     @ Li,00 PSay "012345678901234567890123456781234567890123456789012345678901234567890  999,999.9912345678"                     
//     @ Li,00 PSay "0123456789012345678901234567890123456789012345678901234567890123456789,999,999.9912345678"                     
//     @ Li,01 PSay "          1         2         3         4         5         6         7         8        "                     
//     Li++

       // Variavel lPrimeira
       lPrimeira := .F. 
    Endif

    // Envelope
    @ Li,00 PSay TRB->TRB_ENVELO
    
    // Nota Fiscal
    @ Li,12 PSay TRB->TRB_DOC + "/" + TRB->TRB_SERIE

    // Associado
    DbSelectArea("PA1")
    DbSetOrder(1)
    DbSeek( xFilial("PA1") + TRB->TRB_ENVELO + TRB->TRB_CLIENT + TRB->TRB_LOJA )
    If Len( Trim(PA1->PA1_DESC1) + " " + Trim(PA1->PA1_DESC2) ) <= 40
       @ Li,27 PSay Trim(PA1->PA1_DESC1) + " " + Trim(PA1->PA1_DESC2)
       If SA1->A1_AGLUT == "S"
          @ Li,70 PSay TRB->TRB_TOTAL Picture "@E 99,999.99"   // Valor Total
          nVlrTotal := nVlrTotal + TRB->TRB_TOTAL
       Endif   
    Else
       @ Li,27 PSay PA1->PA1_DESC1 
       Li2 := Li
       If !Empty(PA1->PA1_DESC2)
          If SA1->A1_AGLUT == "S"
             @ Li,70 PSay TRB->TRB_TOTAL Picture "@E 99,999.99"   //Valor Total
             nVlrTotal := nVlrTotal + TRB->TRB_TOTAL
          Endif   
          Li++
          @ Li,27 PSay PA1->PA1_DESC2
       Endif
    Endif       
    
    Li++
    
    cRomaneio := TRB->TRB_ROMANE
    cCliente  := TRB->TRB_CLIENT
    
    DbSelectArea("TRB")
    TRB->(DbSkip())                      
    
End       

// Imprime totalizacao quando for cliente aglutinado
   If SA1->A1_AGLUT == "S" 
      Li:=Li+2
      If nVlrTotal > 0
         @ Li,27 PSay OemToAnsi(STR0023)
         @ Li,67 PSay nVlrTotal Picture "@E 9,999,999.99"   //Valor Total
      Endif   
      nVlrTotal := 0
   Endif
      

set device to screen

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()

Return