#INCLUDE "ICER040.CH"
#INCLUDE "Protheus.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICER040   ºAutor  ³Leandro Sabino      º Data ³  20/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Processos		                              º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function ICER040()
Local oReport

If !FindFunction("TRepInUse") .Or. !TRepInUse()
    ICER040R3()	// Executa versão anterior do fonte
Else
	AjustaSX1()
	Pergunte("ICR040",.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
EndIF    

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio de Processos"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir uma rela‡„o dos processos  "
Local cDesc2 	:= OemToAnsi(STR0003) 	// "vinculados pelo respectivo questionario e pesquisa.   "
Local cDesc3    := OemToAnsi(STR0004) 	// ""
Local oSection1 
Local oSection2

DEFINE REPORT oReport NAME "ICER040" TITLE cTitulo PARAMETER "ICR040" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2+cDesc3)
oReport:SetLandscape(.T.)

DEFINE SECTION oSection1 OF oReport TABLES "IC5","IC6" TITLE STR0012 // "Processo"
DEFINE CELL NAME "IC5_CODPQ" OF oSection1 ALIAS "IC5" 
DEFINE CELL NAME "IC5_DESC"  OF oSection1 ALIAS "IC5" 
DEFINE CELL NAME "IC6_CODQT" OF oSection1 ALIAS "IC6"
DEFINE CELL NAME "IC6_DESC"  OF oSection1 ALIAS "IC6" 
oSection1:SetPageBreak()

DEFINE SECTION oSection2 OF oSection1 TABLES "IC4" TITLE STR0020 // "Objetivo de Controle"
DEFINE CELL NAME "IC4_PROCES" OF oSection2 ALIAS "IC4"
DEFINE CELL NAME "IC4_DESCRI" OF oSection2 ALIAS "IC4" 
DEFINE CELL NAME "cPERGS"     OF oSection2 ALIAS "" TITLE STR0014 SIZE 08 BLOCK{|| IIF(IC4->IC4_PERGS=="1",STR0016,STR0017) }//Sim###Nao
DEFINE CELL NAME "cFLUXOS"    OF oSection2 ALIAS "" TITLE STR0015 SIZE 08 BLOCK{|| IIF(IC4->IC4_PERGS=="1",STR0016,STR0017) }//Sim###Nao		
DEFINE CELL NAME "cNOMDOC"    OF oSection2 ALIAS "" TITLE STR0019 SIZE 80 BLOCK{|| IIf(IC4->IC4_FLUXOS=="1".AND. !EMPTY(IC4->IC4_NOMDOC),Alltrim(IC4->IC4_NOMDOC),"")}//Nome do Fluxo 		

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 20/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Processos       							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport) 
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local cProcesso := ""

MakeAdvplExpr(oReport:uParam)	

DbSelectArea("IC6")
DbSetOrder(3)
DbSeek(xFilial("IC6")+mv_par03,.T.)
    
While !Eof() .and. IC6_FILIAL == xFilial("IC6") .and. IC6_CODQT <= mv_par04
	DbSelectArea("IC4")
	DbSetOrder(1)
	DbSeek(xFilial("IC4")+IC6->IC6_CODQT+mv_par05,.T.)

	While IC4->(!Eof()) .and. IC4_FILIAL == xFilial("IC4") .and.;
		IC4_CODQT == IC6->IC6_CODQT .and. IC4_PROCES <= mv_par06
	
		If cProcesso <> IC6->IC6_CODQT
			cProcesso:=IC6->IC6_CODQT
			oSection1:Finish()
			oSection1:Init()
			oSection1:PrintLine()
		Endif
 
		oSection2:Finish()                                                                                                        
		oSection2:Init()
		oSection2:PrintLine()							
		
		oReport:SkipLine(1)	
		oReport:PrintText(STR0018 +":"+MSMM(IC4->IC4_CODOBJ) ,oReport:Row(),025) //Objetivo
		oReport:SkipLine(1)	
		oReport:ThinLine()
		oReport:SkipLine(1)	
		
        dbSelectArea("IC4")
        dbSkip()	      
    Enddo
	dbSelectArea("IC6")
	dbSkip()
Enddo
    		
Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICER040R3³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Processos (SigaICE).                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICER040R3()

Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio de Processos"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir uma rela‡„o dos processos  "
Local cDesc2 	:= OemToAnsi(STR0003) 	// "vinculados pelo respectivo questionario e pesquisa.   "
Local cDesc3    := OemToAnsi(STR0004) 	// ""
Local cString   := "IC4" 
Local wnrel     := "ICER040"
Local Tamanho	 := "M" // Define o Tamanho do relatorio

Private cPerg   := "ICR040"
Private aReturn := {STR0005,1,STR0006, 1, 2, 1, "",1 } //"Zebrado" ### "Administra‡„o"
Private nLastKey:= 0  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar AjustaSX1 para criar perguntas...                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                          ³
//³ mv_par01	// Da Pesquisa                                    ³
//³ mv_par02	// Ate Pesquisa                                   ³
//³ mv_par03	// Do Questionario                                ³
//³ mv_par04	// Ate Questionario                               ³
//³ mv_par05	// Do Processo                                    ³
//³ mv_par06	// Ate Processo                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel :=AllTrim(SetPrint(cString,wnrel,cPerg,ctitulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho))

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| ICER040Imp(@lEnd,cTitulo,wnRel,tamanho)},cTitulo)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICER040Imp³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICER040Imp(ExpL1,ExpC1,ExpW1,ExpC2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ICER040Imp(lEnd,ctitulo,wnRel,tamanho)

Local cCabec1  := ""
Local cCabec2  := ""
Local cbtxt    := Space(10)
Local nTipo	   := 0
Local cBcont   := 0
Local cMemoObj := ""
Local cDescricao := ""
Local nI := 0
Local nTotalLin := 0

//                       0              10              20              30              40              50              60              70              80              90            100              11              12                123
//Regua              0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012                
//						"|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|"
//                      "| Pesquisa      |                                                                                                                                                                                                               |
// 						"|--------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|"
//                       | Questionario |                                                                                                                                  | PERG?     |  Nome do Fluxo                                   |
//                       |                    |                                                                                                                                  |--------|---------|-----------------------------------------------------------|
//                        |                    |                                                                                                                                  |        |         |
//                         |--------------------|----------------------------------------------------------------------------------------------------------------------------------|--------|---------|----------------------------------------------------------------|"
//                       | Control         |
//                       | Objetive        |

Local ctrace0 := "|"+Replicate("-",130)+"|"
Local ctrace1 := "|--------------|"+Replicate("-",115)+"|"

Li       := 80
m_pag    := 1

DbSelectArea("IC6")
DbSetOrder(3)
DbSeek(xFilial("IC6")+mv_par03,.T.)

While !Eof() .and. IC6_FILIAL == xFilial("IC6") .and. IC6_CODQT <= mv_par04

	If lEnd
		@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf  
	
	Li := 80

	DbSelectArea("IC4")
	DbSetOrder(1)
	DbSeek(xFilial("IC4")+IC6->IC6_CODQT+mv_par05,.T.)

	While !Eof() .and. IC4_FILIAL == xFilial("IC4") .and.;
		IC4->IC4_CODQT == IC6->IC6_CODQT .and. IC4->IC4_PROCES <= mv_par06

		IC5->(DbSeek(xFilial("IC5")+IC6->IC6_CODPQ))
						
		If Li > 58
	 	    
	 	    If m_pag > 1
				Roda(cbcont,cbtxt,tamanho)
			EndIf
			cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
            
			@ Li,000 PSAY cTrace0
			Li++
			@ Li,000 PSAY "|"
			@ Li,002 PSAY STR0011		//Pesquisa
			@ Li,015 PSAY "|"
			@ Li,017 PSAY IC5->IC5_CODPQ	Picture PesqPict("IC5","IC5_CODPQ")
			@ Li,024 PSAY "-"
			@ Li,026 PSAY IC5->IC5_DESC 	Picture PesqPict("IC5","IC5_DESC")				        
			@ Li,131 PSAY "|"
			Li++
    	        @ Li,000 PSAY cTrace0
			Li++
			@ Li,000 PSAY "|"
				@ Li,002 PSAY STR0012		//Processo
			@ Li,015 PSAY "|"
			@ Li,017 PSAY IC6->IC6_CODQT	Picture PesqPict("IC6","IC6_CODQT")
			@ Li,024 PSAY "-"
			@ Li,026 PSAY IC6->IC6_DESC 	Picture PesqPict("IC6","IC6_DESC")				        
			@ Li,131 PSAY "|"
		EndIf
		Li++            
  	        @ Li,000 PSAY cTrace1
		Li++
		@ Li,000 PSAY "|"
			@ Li,002 PSAY STR0013		//Sub-Processo
		@ Li,015 PSAY "|"
        @ Li,017 PSAY IC4->IC4_PROCES		Picture PesqPict("IC4","IC4_PROCES")
		@ Li,024 PSAY "-"      
        @ Li,026 PSAY IC4->IC4_DESCRI		Picture PesqPict("IC4","IC4_DESCRI")
		@ Li,084 PSAY "|"
        @ Li,086 PSAY STR0014		//PERG.?
		@ Li,093 PSAY "|"
        @ Li,095 PSAY STR0015		//FLUXO? 
        @ Li,102 PSAY "|"
        @ Li,104 PSAY STR0019		//Nome do Fluxo 
		@ Li,131 PSAY "|"
		Li++
		@ Li,000 PSAY "|"
		@ Li,015 PSAY "|"
		@ Li,084 PSAY "|--------|--------|----------------------------|"
		Li++
		@ Li,000 PSAY "|"
		@ Li,015 PSAY "|"
		@ Li,084 PSAY "|"
        @ Li,086 PSAY IF(IC4->IC4_PERGS=="1",STR0016,STR0017) 	//Sim###Nao
		@ Li,093 PSAY "|"
        @ Li,095 PSAY IF(IC4->IC4_FLUXOS=="1",STR0016,STR0017)	//Sim###Nao
        @ Li,102 PSAY "|"
        @ Li,104 PSAY If(IC4->IC4_FLUXOS=="1".AND.!EMPTY(IC4->IC4_NOMDOC),Alltrim(IC4->IC4_NOMDOC),"")			//Nome do Fluxo 
		@ Li,130 PSAY "|"
		Li++            
	  	    @ Li,000 PSAY cTrace0
		Li++

		@ Li,000 PSAY "|"
		@ Li,002 PSAY STR0018		//Objetivo
		@ Li,015 PSAY "|"
		If Empty(cMemoObj)
			@ Li,130 PSAY " |"
		EndIf	
		
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pegar e imprimir campo Memo (Descricao).                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
	    cMemoObj := MSMM(IC4->IC4_CODOBJ)
		nTotalLin := MLCount(cMemoObj)
		For nI := 1 To nTotalLin
   			cDescricao := MemoLine(cMemoObj,100,nI)
		   	If nI == 1
    		   	@ Li,017 PSAY AllTrim(cDescricao)
				@ Li,131 PSAY "|"
			Else
				Li++	
		   		@ Li,000 PSAY "|" 
    		    @ Li,015 PSAY "|" 
		       	@ Li,017 PSAY AllTrim(cDescricao)
			    @ Li,131 PSAY "|"  
			EndIf							        	        
		Next nI 
        
        DbSelectArea("IC4")
        DbSkip()	      
    End
    If li != 80
		Li++
		@ Li,000 PSAY cTrace1
    EndIf
	DbSelectArea("IC6")
	DbSkip()
End

Set Device To Screen

If aReturn[5] = 1
	Set Printer TO 
	DbCommitAll()
	ourspool(wnrel)
Endif
MS_FLUSH()
Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX1 ³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajustar arquivo de perguntas para o programa ICER040.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Static Function AjustaSX1()                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

// Caso as perguntas ja estejam criadas elas serao ajustadas.
dbSelectArea("SX1")
SX1->( dbSetOrder( 1 ) )
If  SX1->( dbSeek( "ICR04003" ) )
	If ("Questionario" $ SX1->X1_PERGUNT)
		SX1->( dbGoTop() )
		SX1->( dbSeek( "ICR040" ) )
		While !EoF() .and. SX1->X1_GRUPO $ "ICR040"
			RecLock( "SX1", .F. )
			SX1->( DbDelete() )
			SX1->( MsUnlock() )
			SX1->( DbSkip() )
		End
	EndIf
EndIf

PutSx1(	"ICR040","01","Da Pesquisa ?","¨De la Pesquisa ?","From Search ?","mv_cha",;
		"C",6,0,0,"G","","","","","mv_par01","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo da pesquisa que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todas as pesquisas, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo de la pesquisa del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todas las pesquisas, deje este",;
						"campo en blanco." },;
					{   "Imput the search code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR040","02","Ate Pesquisa ?","¨Ate la Pesquisa ?","To Search ?","mv_chb",;
		"C",6,0,0,"G","","","","","mv_par02","","","","ZZZZZZ","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo da pesquisa que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todas as pesquisas, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo de la pesquisa del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todas las pesquisas, deje este",;
						"campo en blanco." },;
					{   "Imput the search code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR040","03","Do Processo     ?","¨Del Cuestionario ?","From Questionary ?","mv_chc",;
		"C",6,0,0,"G","","","","","mv_par03","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do processo que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todas os questionarios, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del cuestionario del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos cuestionarios, deje este",;
						"campo en blanco." },;
					{   "Imput the questionary code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR040","04","Ate Processo     ?","¨Ate Cuestionario ?","To Questionary ?","mv_chd",;
		"C",6,0,0,"G","","","","","mv_par04","","","","ZZZZZZ","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do processo que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todos processos, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del questionario del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos cuestionarios, deje este",;
						"campo en blanco." },;
					{   "Imput the questionary code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })					    
                                         
PutSx1(	"ICR040","05","Do Sub-Processo  ?","¨Del Processo ?","From Control Objetive ?","mv_che",;
		"C",6,0,0,"G","","","","","mv_par05","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do sub-processo que des",;
						"eja imprimir o relatório. Caso queira",;
						"imprimir todos sub-processos, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del proceso del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos procesos, deje este",;
						"campo en blanco." },;
					{   "Imput the objetive code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })					    
					    
PutSx1(	"ICR040","06","Ate Sub-Processo?","¨Ate Proceso ?","To Control Objetive ?","mv_chf",;
		"C",6,0,0,"G","","","","","mv_par06","","","","ZZZZZZ","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do sub-processo que des",;
						"eja imprimir o relatório. Caso queira",;
						"imprimir todos sub-processos, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del proceso del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos procesos, deje este",;
						"campo en blanco." },;
					{   "Imput the objetive code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })					    

	
Return					    
