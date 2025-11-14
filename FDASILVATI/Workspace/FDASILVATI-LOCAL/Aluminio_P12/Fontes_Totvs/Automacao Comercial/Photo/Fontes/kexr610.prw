#INCLUDE "rwmake.ch"
#INCLUDE "KEXR610.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR610	³ Autor ³ Mauricio Canalle      ³ Data ³ 16.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de transferencia de estoque, emite dois documentos±±
±±³por transferencia. O rel. de trans.f e um protocolo de recebimento      ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak Mexico                      			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR610()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cString		:= "SD3"
Local cDesc1   		:= OemToAnsi(STR001)
Local cDesc2   		:= OemToAnsi(STR002)
Local cDesc3   		:= ""
Private _aArea      := GetArea()
Private lAbortPrint := .F.
Private limite      := 132
Private ctamanho    := "M"
Private cnomeprog   := "KEXR610"
Private nTipo       := 15
Private aOrdem      := {STR021}   
Private aReturn     := {STR003, 1, STR004, 1, 2, 1, "", 1}
Private nLastKey    := 0
Private cPerg       := "KEX610"
Private ctitulo     := OemToAnsi(STR005)  // Relatorio de Transferencia de Materiais
Private m_pag      	:= 01
Private wnrel      	:= "KEXR610" // Coloque aqui o nome do arquivo usado para impressao em disco
Private Li          := 60

ValidPerg()

pergunte(cPerg,.F.)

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|lAbortPrint| RunReport() },cTitulo)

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
Local cDoc       := ""
Local DadosTrans := .T.               
Local nTipoRel   := 1
Local nReg       := 0

Private nTotal   := 0 

dbSelectArea("SD3")
SetRegua(RecCount())	  
dbSetOrder(8)
dbSeek(xFilial()+mv_par01,.T.)
                   
cDoc := SD3->D3_DOC  
nReg := SD3->(Recno())

While !EOF() .and. SD3->D3_DOC >= mv_par01 .and. SD3->D3_DOC <= mv_par02

   IncRegua()	  	
	
   If lAbortPrint
      @Li,00 PSAY STR007		//"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif                 
             
   If SD3->D3_ESTORNO = "S"
      SD3->(DbSkip())
      Loop
   Endif
      
   If Li > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
//	   If M_pag <> 1
//  		  Roda(0,"","M")
// 	   Endif                                                  

       cTitulo := Iif(nTipoRel == 1,STR005,STR016)
    	   
       cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
       
       Li := Prow() + 1
       DadosTrans := .T.
   Endif
   
   If DadosTrans  // Imprime os dados da Transferencia 
	  DbSelectArea("SA1")
	  DbSetOrder(1)
	  DbSeek(xFilial()+SD3->D3_CLIENTE+SD3->D3_LOJA)
	  DbSelectArea("SD3")
       
	  DadosTrans := .F.                     
	                                          
	  If nTipoRel == 1          
		@ Li,000 PSAY STR010+SM0->M0_NOME
		@ Li,060 PSAY STR012+SD3->D3_DOC
		Li++	  
		@ Li,000 PSAY STR011+SA1->A1_COD+" "+SA1->A1_LOJA+" "+SA1->A1_NOME
		@ Li,060 PSAY STR013+DTOC(SD3->D3_EMISSAO)
	  Else
		@ Li,000 PSAY STR018+DTOC(SD3->D3_EMISSAO)
		Li += 2
		@ Li,000 PSAY STR019+SA1->A1_COD+" "+SA1->A1_LOJA+" "+SA1->A1_NOME
		Li++                             
		@ Li,000 PSAY STR020+SM0->M0_NOME
		@ Li,060 PSAY STR012+SD3->D3_DOC
	  Endif
	   
	  Li++
	  @ Li,000 PSAY Replicate("-",Limite)
	  Li += 2
   Endif	  
                              
   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial()+SD3->D3_COD)
   DbSelectArea("SD3")
   
   @ li , 000      PSAY SD3->D3_COD
   @ li , pCol()+1 PSAY SB1->B1_DESC
   @ li , pCol()+1 PSAY SD3->D3_UM
   @ li , pCol()+1 PSAY SD3->D3_QUANT  picture PesqPict("SD3","D3_QUANT")
   @ li , pCol()+1 PSAY SD3->D3_CUSTO1 picture PesqPict("SD3","D3_CUSTO1")
   @ li , pCol()+1 PSAY ROUND(SD3->D3_QUANT*SD3->D3_CUSTO1,2) picture PesqPict("SD3","D3_CUSTO1")  

   li := li + 1
   nTotal += ROUND(SD3->D3_QUANT*SD3->D3_CUSTO1,2)
	
   SD3->(DbSkip())          
   
      If cDoc <> SD3->D3_DOC     
      Li++

      If nTotal > 0 
         @ Li,070 PSAY STR014 
         @ Li,077 PSAY nTotal picture PesqPict("SD3","D3_CUSTO1")
         nTotal := 0 
         Li += 5
         @ Li,000 PSAY Iif(nTipoRel == 1,STR015,STR017)
         Roda(0,"","M")
      Endif

      If nTipoRel == 1
	     DbGoTo(nReg)
      Else                     
         cDoc := SD3->D3_DOC
         nReg := SD3->(RECNO())
      Endif
                 
      nTipoRel := Iif(nTipoRel == 1,2,1) 
      Li := 60               
   Endif
   
End     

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³ AP5 IDE            º Data ³  27/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j
Local nTam :={}

nTam := TamSx3("D3_DOC")

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)

AADD(aRegs,{cPerg,"01",STR008 ,STR008,STR008,"mv_ch1","C",nTam[1],0,0,"G",""	,"mv_par01","","",""	,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SD3",""})
AADD(aRegs,{cPerg,"02",STR009 ,STR009,STR009,"mv_ch2","C",nTam[1],0,0,"G","(mv_par02>=mv_par01)"	,"mv_par02",""				,""		,""		,"ZZZZZZ"	,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SD3",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01        - Documento de       ?³
//³mv_par02        - Documento ate      ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For i:=1 to Len(aRegs)
    If !dbSeek(cPerg+aRegs[i,2])
        RecLock("SX1",.T.)
        For j:=1 to FCount()
            If j <= Len(aRegs[i])
                FieldPut(j,aRegs[i,j])
            Endif
        Next
        MsUnlock()
    Endif
Next

dbSelectArea(_sAlias)

Return