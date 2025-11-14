#INCLUDE "rwmake.ch"
#INCLUDE "KEXR630.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR630	³ Autor ³ Mauricio Canalle      ³ Data ³ 16.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de tickets sem fatura emitida                     ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak Mexico                      			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR630()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cString		:= "SF2"
Local cDesc1   		:= OemToAnsi(STR001)
Local cDesc2   		:= OemToAnsi(STR002)
Local cDesc3   		:= ""
Private _aArea      := GetArea()
Private lAbortPrint := .F.
Private limite      := 132
Private ctamanho    := "M"
Private cnomeprog   := "KEXR630"
Private nTipo       := 15
Private aOrdem      := {STR011}   
Private aReturn     := {STR003, 1, STR004, 1, 2, 1, "", 1}
Private nLastKey    := 0
Private cPerg       := ""
Private ctitulo     := OemToAnsi(STR005)  // Relatorio de Tickets sem fatura        
Private m_pag      	:= 01
Private wnrel      	:= "KEXR630" // Coloque aqui o nome do arquivo usado para impressao em disco
Private Li          := 60

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Wnrel := SetPrint(cString,Wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)

If nLastKey == 27
	RestArea(_aArea)	
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	RestArea(_aArea)	
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

DbSelectArea("SF2")
cChave := "DTOS(F2_FATURA)+DTOS(F2_EMISSAO)+F2_DOC+F2_SERIE"
cInd := CriaTrab(Nil,.F.)
IndRegua("SF2", cInd, cChave,,,STR010)

DbSelectArea("SF2")
DbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                       

RptStatus({|lAbortPrint| RunReport() },cTitulo)
                
DbSelectArea("SF2")
RetIndex("SF2")
Set Filter To
dbGoTop()
Ferase(cInd+OrdBagExt())

RestArea(_aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Mauricio Canalle     Data ³  16/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport()

Local cCabec1    := STR006
Local cCabec2    := ""
Local cData      := ctod("")
Local DadosTrans := .T.               
Local nTipoRel   := 1
Local nReg       := 0

Private nTotal   := 0 
Private nGeral   := 0 
             
cData := SF2->F2_EMISSAO
While !EOF() .and. Empty(F2_FATURA)
   If lAbortPrint
      @Li,00 PSAY STR007		//"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif                             

   If cData <> SF2->F2_EMISSAO .and. nTotal > 0 
      @ Li,000 PSAY STR008+DTOC(cData) 
      @ Li,072 PSAY nTotal picture PesqPict("SF2","F2_VALFAT")
      nGeral += nTotal
      nTotal := 0 
      Li += 2
      cData := SF2->F2_EMISSAO
   Endif
              
   // Despreza as notas fiscais que nao foram originadas de uma venda
   DbSelectArea("SL1")
   DbSetOrder(2)
   If !DbSeek(xFilial("SL1")+SF2->F2_SERIE+SF2->F2_DOC)
      DbSelectArea("SF2")   
      SF2->(DbSkip())
      Loop
   Endif
   DbSelectArea("SF2")   
         
   If Li > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	   If M_pag <> 1
  		  Roda(0,"","M")
 	   Endif                                                  
       cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)       
       Li := Prow() + 1
   Endif                          
                                    
   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
   DbSelectArea("SF2")   
   
   @ li , 000      PSAY SF2->F2_DOC
   @ li , pCol()+1 PSAY SF2->F2_SERIE
   @ li , pCol()+2 PSAY SF2->F2_CLIENTE
   @ li , pCol()+1 PSAY SF2->F2_LOJA
   @ li , pCol()+1 PSAY SA1->A1_NOME  
   @ li , pCol()+1 PSAY SF2->F2_EMISSAO
   @ li , pCol()+1 PSAY SF2->F2_VALFAT picture PesqPict("SF2","F2_VALFAT")

   li := li + 1
   nTotal += SF2->F2_VALFAT
	
   SF2->(DbSkip())           
End     

If nTotal > 0 
   @ Li,000 PSAY STR008+DTOC(cData)  
   @ Li,072 PSAY nTotal picture PesqPict("SF2","F2_VALFAT")
   nGeral += nTotal
   nTotal := 0 
   Li += 2   
Endif
   
If nGeral > 0 
   Li++
   @ Li,000 PSAY STR009 
   @ Li,072 PSAY nGeral picture PesqPict("SF2","F2_VALFAT")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return