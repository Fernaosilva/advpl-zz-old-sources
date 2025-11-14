#include "rwmake.ch"      
#include "KEXR300.ch"    

/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR300	³ Autor ³ MARCIO                ³ Data ³ 14.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Produtos sem Movimentacao                 	  ³±±
±±³          ³                                                        	  ³±±
±±³Alteracao ³ Kelly Christine Lopes - 19/09/2000                     	  ³±±
±±³          ³ Incluido Tratamento para Calcular a Qtde de Dias em que o  ³±±
±±³          ³ Produto esta sem Movimentacao; Data da Ultima Saida;  Sal- ³±±
±±³          ³ do em Estoque e Data da Ultima Entrada (considerando  tam- ³±±
±±³          ³ bem entradas por Movimentacoes (SD3).              	  	  ³±±
±±³Alteracao ³ Marcos Farineli - 17/11/2000                               ³±±
±±³          ³ Desconsiderada a movimentacao do SD3 a pedido da KODAK,    ³±±
±±³          ³ passando a considerar somente o SD2 e o calculo de dias sem³±±
±±³          ³ movimentacao                                       	  	  ³±±
±±³Alteracao ³ Kelly Christine Lopes - 06/01/2001                     	  ³±±
±±³          ³ Inclusao dos Parametros "Filial De / Ate" e "Dias Parados  ³±±
±±³          ³ De / Ate", e inclusao da Impressao da Filial.          	  ³±±
±±³Alteracao ³ Sergio Morilo Rodrigues - 16/01/01                     	  ³±±
±±³          ³ Retirado parametro de data de/ate, a pedido da Kodak. Veri-³±±
±±³          ³ ficado tratamento de dias sem movimentacao de/ate.     	  ³±±
±±³Alteracao ³ Kelly Christine Lopes - 22/01/2001                     	  ³±±
±±³          ³ Inclusao de Quebra por Filial e Total Geral.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KRMS       	               									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function kexr300()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

Local aRegs     := {}  
Local cDesc1    := STR0001 //"Relatorio de Produtos sem Movimentacao baseado "
Local cDesc2    := STR0002 //"Nos Parametros: Periodo, Produto e Grupo  "
Local cDesc3    := ""
Local cQuery    := "" 
Local cTamanho  := "G"
Local cString   := "SB1"
Local cWnrel    := "KEXR300"
Local cTitulo   := STR0003 //"Relatorio de Promocoes e Grupos de Desconto"    
Local nTipo		 := 0

Private aIndex		:= {}; cMovim := {}
Private nLastKey  := 0
Private M_PAG     := 1
Private aReturn   := { STR0016, 1,"", 2, 2, 1, "",1 } // Normal
Private cPerg     := "KER300"
Private cArquivo  := Space(08)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(aRegs,{cPerg,"01",STR0024,STR0024,STR0024,"mv_ch1", "C",02	,0	,0	,"G",""		,"mv_par01",""				,""		,""   	,""      			,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""})
AADD(aRegs,{cPerg,"02",STR0025,STR0025,STR0025,"mv_ch2", "C",02	,0	,0	,"G",""		,"mv_par02",""   			,""		,""		,"99"    			,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""})
AADD(aRegs,{cPerg,"03",STR0006,STR0006,STR0006,"mv_ch3", "C",15	,0	,0	,"G",""		,"mv_par03",""   			,""		,""		,""        			,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SB1",""})
AADD(aRegs,{cPerg,"04",STR0007,STR0007,STR0007,"mv_ch4", "C",15	,0	,0	,"G",""		,"mv_par04",""   			,""		,""		,"ZZZZZZZZZZZZZZZ"  ,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SB1",""})
AADD(aRegs,{cPerg,"05",STR0008,STR0008,STR0008,"mv_ch5", "C",04	,0	,0	,"G",""		,"mv_par05",""   			,""		,""		,""        			,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SBM",""})
AADD(aRegs,{cPerg,"06",STR0009,STR0009,STR0009,"mv_ch6", "C",04	,0	,0	,"G",""		,"mv_par06",""   			,""		,""		,"ZZZZ"    			,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SBM",""})
AADD(aRegs,{cPerg,"07",STR0026,STR0026,STR0026,"mv_ch7", "N",06	,0	,0	,"G",""		,"mv_par07",""   			,""		,""		,""        			,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"",""})
AADD(aRegs,{cPerg,"08",STR0027,STR0027,STR0027,"mv_ch8", "N",06	,0	,0	,"G",""		,"mv_par08",""   			,""		,""		,"999999"    	   ,"",""				,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"",""})

ValidPerg(aRegs,"KER300")    

// MV_PAR01: Filial de
// MV_PAR02: Filial ate
// MV_PAR03: produto de
// MV_PAR04: produto ate
// MV_PAR05: grupo de
// MV_PAR06: grupo ate
// MV_PAR07: dias de
// MV_PAR08: dias ate

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,;
{STR0017,STR0018,STR0019,STR0020,STR0021})

If nLastKey == 27 .or. Lastkey() == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27 .or. Lastkey() == 27
	Return
Endif   

nTipo := IF( aReturn[4]==1,15,18)

Processa({||LJR300PRO(),OemToAnsi(STR0029),OemToAnsi(STR0030)})

RptStatus({|lEnd| LJR300Imp(cTamanho,cTitulo,cWnrel,nLastkey,nTipo)},cTitulo)  // Passando variaveis locais como parametro

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LJR300PRO³ Autor ³ MARCIO                ³ Data ³ 14.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Produtos sem Movimentacao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJR300PRO()

Local aEstru		:= {}
Local aTam     	:= {}
Local nTotDias 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Estrutura do Arquivo Temporário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam	:= TamSx3("B2_FILIAL");		AADD(aEstru,{"TRB_FILIAL","C",aTam[1],aTam[2]})
aTam	:= TamSx3("B2_COD");			AADD(aEstru,{"TRB_COD"	  ,"C",aTam[1],aTam[2]})
aTam	:= TamSx3("B1_DESC");			AADD(aEstru,{"TRB_DESC"	  ,"C",aTam[1],aTam[2]})
aTam	:= TamSx3("B1_TIPO");			AADD(aEstru,{"TRB_TIPO"	  ,"C",aTam[1],aTam[2]})
aTam	:= TamSx3("B1_GRUPO");			AADD(aEstru,{"TRB_GRUPO" ,"C",aTam[1],aTam[2]})
aTam	:= TamSx3("B1_UCOM");			AADD(aEstru,{"TRB_UCOM"	  ,"D",aTam[1],aTam[2]})
aTam	:= TamSx3("B1_UPRC");			AADD(aEstru,{"TRB_UPRC"	  ,"N",aTam[1],aTam[2]})
aTam	:= TamSx3("B2_USAI");			AADD(aEstru,{"TRB_USAI"	  ,"D",aTam[1],aTam[2]})	//	Ultima Saida
aTam	:= TamSx3("B2_QATU");			AADD(aEstru,{"TRB_QATU"	  ,"N",aTam[1],aTam[2]})	//	Qtde em Estoque
												AADD(aEstru,{"TRB_DIAS"	  ,"N",006,0})	//	Dias

cArquivo := Criatrab(aEstru,.T.)
dbUseArea(.T.,,cArquivo,"TRB",.F.)

AADD(aIndex,{"TRB_FILIAL+TRB_COD",Criatrab(nil,.F.)})
AADD(aIndex,{"TRB_FILIAL+TRB_TIPO+TRB_COD",Criatrab(nil,.F.)})
AADD(aIndex,{"TRB_FILIAL+TRB_DESC+TRB_COD",Criatrab(nil,.F.)})
AADD(aIndex,{"TRB_FILIAL+TRB_GRUPO+TRB_COD",Criatrab(nil,.F.)})
AADD(aIndex,{"TRB_FILIAL+DESCEND(STRZERO(TRB_DIAS,6))",Criatrab(nil,.F.)})

IndRegua("TRB",aIndex[aReturn[8],2],aIndex[aReturn[8],1],,".T.","")

#IFNDEF TOP
	dbSetIndex(aIndex[aReturn[8],2]+OrdBagExt())
#ENDIF

dbSelectArea("SB2")
dbGoTop()            
ProcRegua(RecCount())

dbSeek(mv_par01,.T.)

While	!Eof() .AND.	SB2->B2_FILIAL <= mv_par02

	IncProc()
	
	nTotDias := 0

	If SB2->B2_COD		<	mv_par03	.OR.	SB1->B1_COD		>	mv_par04
		dbSkip()
		Loop
	Endif
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	If	Empty(xFilial("SB1"))	//	O SB1 esta' Compartilhado
		dbSeek(xFilial("SB1")+SB2->B2_COD)
	Else	// O SB1 esta' Exclusivo
		dbSeek(SB2->B2_FILIAL+SB2->B2_COD)		
	Endif

	If SB1->B1_GRUPO	<		mv_par05 	.OR. 		SB1->B1_GRUPO	> 	mv_par06 
		dbSelectArea("SB2")
		dbSkip()
		Loop
	Endif

	dbSelectArea("SB2")
			
	// Calcula Qtde Dias Sem Movimento
	If !Empty(SB2->B2_USAI)
		nTotDias := dDataBase - SB2->B2_USAI // Ultima Saida

      If nTotDias >= MV_PAR07 .And. nTotDias <= MV_PAR08
         //
         // se o total de dias sem movimentacao estiver dentro da faixa do parametro,
         // considera o registro
         //
   		dbSelectArea("TRB")
	   	Reclock("TRB",.T.)
		   TRB->TRB_FILIAL	:=	SB2->B2_FILIAL
			TRB->TRB_COD   	:=	SB2->B2_COD
   		TRB->TRB_DESC 		:=	SB1->B1_DESC
	   	TRB->TRB_TIPO  	:=	SB1->B1_TIPO
		   TRB->TRB_GRUPO		:=	SB1->B1_GRUPO
			TRB->TRB_UCOM		:=	SB1->B1_UCOM
   		TRB->TRB_USAI 		:=	SB2->B2_USAI
	   	TRB->TRB_QATU  	:=	SB2->B2_QATU
		   TRB->TRB_DIAS  	:=	nTotdias
			TRB->TRB_UPRC  	:=	SB1->B1_UPRC
  			MSUnlock()
     	EndIf
	Endif
	dbSelectArea("SB2")
	dbskip()
End

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LJR300IMP³ Autor ³ MARCIO                ³ Data ³ 14.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Produtos sem Movimentacao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJR300Imp(cTamanho,cTitulo,cWnrel,nLastkey,nTipo) 

Local cCabec1     :=  STR0022
Local cCabec2     :=  STR0023
Local cNomeProg   := "KEXR300"
Local li          := 60
Local	lVez			:=	.T.
Local	cFilAtu		
Local	nTotEstoq	:=	0
Local	nGerEstoq	:=	0

dbSelectArea("TRB")
dbGoTop()   

If Bof() .And. EOF()
   Set Device To Screen
   Help(" ",1,"RECNO")
   dbCloseArea()                             
   Ferase(cArquivo+".DBF")
   Ferase(aIndex[aReturn[8],2]+OrdBagExt())
	Return
End

SetRegua(RecCount())

While	!Eof()
   IncRegua()

   If lAbortPrint
      @nLin,00 PSAY OemToAnsi(STR0028)	//	"Cancelado Pelo Operador"                  
      Exit
   Endif

	If li >= 58     
      li := cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,ntipo) 
      li += 1
	End                                  

	If	lVez
		cFilAtu	:=	TRB->TRB_FILIAL
		lVez		:=	.F.
	Endif

   @ li,000				PSAY	TRB->TRB_FILIAL
   @ li,pCol()+1 	PSAY 	TRB->TRB_COD
   @ li,pCol()+1 	PSAY 	TRB->TRB_DESC
   @ li,pCol()+1		PSAY 	TRB->TRB_TIPO
   @ li,pCol()+1		PSAY 	TRB->TRB_GRUPO
   @ li,pCol()+1		PSAY 	TRB->TRB_UCOM
   @ li,pCol()+1		PSAY 	TRB->TRB_USAI
   @ li,pCol()+1		PSAY 	TRB->TRB_DIAS PICTURE 	"@E 999999"
   @ li,pCol()+1		PSAY 	TRB->TRB_QATU PICTURE 	"@E 9,999,999.99"
   @ li,pCol()+1		PSAY 	TRB->TRB_UPRC PICTURE 	"@E 9,999,999.99"
   li++

	nTotEstoq	:=	nTotEstoq + TRB->TRB_QATU
	nGerEstoq	:=	nGerEstoq + TRB->TRB_QATU

   dbskip()   

	If	cFilAtu	<>		TRB->TRB_FILIAL 	.OR. Eof()
		@ li,000					PSAY	OemToAnsi(STR0031)	//	Total Filial
		@ li,pCol()+1			PSAY	cFilAtu
	   @ li,pCol()+65 		PSAY 	nTotEstoq PICTURE 	"@E 999,999,999.99"
	   nTotEstoq := 0                                                    
	   cFilAtu	 := TRB->TRB_FILIAL
      li++
      li++
	Endif

End

// Total Geral
@ li,000					PSAY	OemToAnsi(STR0032)	//	Total Geral
@ li,pCol()+68 		PSAY 	nGerEstoq PICTURE 	"@E 999,999,999.99"

Roda(0,"",cTamanho)  

If Select("TRB") # 0
  dbSelectArea("TRB")
  dbCloseArea()                             
  Ferase(cArquivo+".DBF")
  Ferase(aIndex[aReturn[8],2]+OrdBagExt())
Endif  

If aReturn[5] = 1
   Set Printer TO
   dbCommitAll()
   ourspool(cWnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ MyDay    ³ Autor ³ MARCIO                ³ Data ³ 14.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Myday(wTipo)

Local cData                       

If wTipo = 1                                           
	cData := "01/01/"+Subs(Strzero(Year(Date()),4),-2,2)
Else	
	cData := "31/12/"+Subs(Strzero(Year(Date()),4),-2,2)
Endif	

Return (cData)
