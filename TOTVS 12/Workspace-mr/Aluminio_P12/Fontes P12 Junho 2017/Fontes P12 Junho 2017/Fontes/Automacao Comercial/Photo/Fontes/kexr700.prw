#INCLUDE "rwmake.ch"
#INCLUDE "KEXR700.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR700	³ Autor ³ Almeida               ³ Data ³ 10.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio "Historico de Pontos Fidelidade"			        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak Mexico                      			     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR700()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1   		:= OemToAnsi(STR001)	//"Este relatorio imprime Historico dos  Pontos decorrentes"
Local cDesc2   		:= OemToAnsi(STR002)	//"de Fidelidade do Cliente."
Local cDesc3   		:= ""
Private _aArea      := GetArea()
Private lAbortPrint := .F.
Private limite      := 132
Private ctamanho    := "M"
Private cnomeprog   := "KEXR700"
Private nTipo       := 15
Private aOrdem      := ""   
Private aReturn     := {STR003, 1, STR004, 1, 2, 1, "", 1}	//"Zebrado" ###  "Administracao"
Private nLastKey    := 0
Private cPerg       := ""
Private ctitulo     := OemToAnsi(STR005)  //"Historico de Pontos Fidelidade"
Private m_pag      	:= 01
Private wnrel      	:= "KEXR700" // Coloque aqui o nome do arquivo usado para impressao em disco
Private Li          := 60
Private aPerg       := {}                                                               
Private cPerg       := "KEX700"
Private cString     := "PE4"

//+--------------------------------------------------------------+
//| Verifica as perguntas selecionadas                           |
//+--------------------------------------------------------------+

//		#DEFINE STR012 "Da Filial          ? "
//		#DEFINE STR013 "Ate a Filial       ? "
AADD(aPerg,{cPerg,"01",STR012,STR012,STR012,"MV_CH1","C",02	,0	,0	,"G",""	                  	,"mv_par01",""		,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""})
AADD(aPerg,{cPerg,"02",STR013,STR013,STR013,"MV_CH2","C",02	,0	,0	,"G","(mv_par02>=mv_par01)"	,"mv_par02",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""}) 
//		#DEFINE STR014 "Do Periodo de      ? "
//		#DEFINE STR015 "Ate o  Periodo     ? "
AADD(aPerg,{cPerg,"03",STR014,STR014,STR014,"MV_CH3","D",08	,0	,0	,"G",""	                  	,"mv_par03",""		,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""})
AADD(aPerg,{cPerg,"04",STR015,STR015,STR015,"MV_CH4","D",08	,0	,0	,"G","(mv_par04>=mv_par03)"	,"mv_par04",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""}) 
//		#DEFINE STR016 "Do Cliente         ? "
//		#DEFINE STR017 "Ate o Cliente      ? "
AADD(aPerg,{cPerg,"05",STR016,STR016,STR016,"MV_CH5","C",06	,0	,0	,"G",""	                  	,"mv_par05",""		,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA1"	,""})
AADD(aPerg,{cPerg,"06",STR017,STR017,STR017,"MV_CH6","C",06	,0	,0	,"G","(mv_par06>=mv_par05)"	,"mv_par06",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA1"		,""}) 
//		#DEFINE STR018 "Da Loja            ? "
//		#DEFINE STR019 "Ate a Loja         ? "
AADD(aPerg,{cPerg,"07",STR018,STR018,STR018,"MV_CH7","C",02	,0	,0	,"G",""                 		,"mv_par07",""		,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""})
AADD(aPerg,{cPerg,"08",STR019,STR019,STR019,"MV_CH8","C",02	,0	,0	,"G","(mv_par08>=mv_par07)"	,"mv_par08",""				,""		,""		,""					,""	,""        		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""})
ValidPerg(aPerg,cPerg)

Pergunte(cPerg,.F.)               // Pergunta no SX1                            

//+--------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                        |
//+--------------------------------------------------------------+
Wnrel := SetPrint(cString,Wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem, ,cTamanho, , )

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

Local cCabec1    := STR006		//"Filial  Cliente Loja Nome                      Data     Responsavel      Saldo Inicial  Pontos Lancados   Saldo Atual  Origem"
Local cCabec2    := ""
Local cData      := ctod("")
Local DadosTrans := .T.               
Local nTipoRel   := 1
Local nReg       := 0
Local nPontos    := 0  

Private nTotal   := 0 
Private nGeral   := 0 

DbSelectArea("PE4")
Dbsetorder(2)
Dbseek(MV_PAR01+DTOS(MV_PAR03),.T.)
             
While !	PE4->(EOF()) .AND. PE4->PE4_MSFIL >= mv_par01 .AND. PE4->PE4_MSFIL <= mv_par02 .AND. ;
		PE4->PE4_DATA  >= mv_par03 .AND. PE4->PE4_DATA  <= mv_par04 
    
	if PE4->PE4_COD < mv_par05 .or. PE4->PE4_COD > mv_par06
		PE4->(DBSKIP())
		LOOP
	Endif

    
	if PE4->PE4_LOJA < mv_par07 .or. PE4->PE4_LOJA > mv_par08
		PE4->(DBSKIP())
		LOOP
	Endif

	If lAbortPrint
   	   @Li,00 PSAY STR007		//"*** CANCELADO PELO OPERADOR ***"
		Exit
   	Endif                             
         
   	If Li > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)       
		Li := Prow() + 1
	Endif                          
                                    
	DbselectArea("SA1")
	Dbsetorder(1)
	Dbseek(PE4->(xFilial("SA1")+PE4_COD+PE4_LOJA))
	DbSelectArea("PE4")
 
	nPontos:=IiF(PE4_TIPO == "A",PE4->PE4_PONTOS,PE4->PE4_PONTOS*-1)
	@ li , 000       PSAY PE4->PE4_MSFIL
	@ li , pCol()+6 PSAY PE4->PE4_COD 
	@ li , pCol()+2 PSAY PE4->PE4_LOJA
	@ li , pCol()+3 PSAY SUBSTR(SA1->A1_NOME,1,25)

	@ li , pCol()+1 PSAY PE4->PE4_DATA  
	@ li , pCol()+1 PSAY PE4->PE4_RESPON
	@ li , pCol()+1 PSAY PE4->PE4_SLDANT Picture "@E 9,999,999.99"
    @ li , pCol()+5 PSAY nPontos Picture "@E 9,999,999.99"
    @ li , pCol()+2 PSAY PE4->PE4_SLDANT+nPontos Picture "@E 9,999,999.99"
    @ li , pCol()+2 PSAY PE4->PE4_ORIGEM 
      
	li:=li+1
     
	@ li , 000       PSAY STR021+PE4_MOTIVO //		#DEFINE STR021 "Motivo: "

      
	li:=li+1
	
	PE4->(DbSkip())           

	nTotal   := nTotal + 1  
      
End     

    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

If nTotal == 0
	//	#DEFINE STR020 "Nenhum Registro foi encontrado.."
   MsgInfo(STR020)
   return(nil)
Endif
    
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