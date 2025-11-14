#INCLUDE "ICER030.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICER030   ºAutor  ³Leandro Sabino      º Data ³  14/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio da Tabela de Riscos (Referencia)                 º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function ICER030()
Local oReport

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta Grupo de Perguntas e Consulta Padrao   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
AjustaSXB()

If !FindFunction("TRepInUse") .Or. !TRepInUse()
	 ICER030R3()	// Executa versão anterior do fonte
Else
	Pergunte("ICR030",.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
EndIF                    

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 14/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport                                             
Local oSection1,oSection2,oSection3,oSection4
Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio da Tabela de Riscos (Referencia)"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir a tabela generica de Riscos  "
Local cDesc2 	:= OemToAnsi(STR0003) 	// "a tabela e criada com base nas reunioes de Brianstorming"
Local cDesc3    := OemToAnsi(STR0004) 	// "realizadas pelo participantes do Comite Disciplinar.    "

DEFINE REPORT oReport NAME "ICER030" TITLE cTitulo PARAMETER "ICR030" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2+cDesc3)
oReport:SetLandscape(.T.)

DEFINE SECTION oSection1 OF oReport TABLES "ICG" TITLE STR0016 // "Tabela de Riscos"
DEFINE CELL NAME "ICG_RISCO"  OF oSection1 ALIAS "ICG" 
DEFINE CELL NAME "cDESCRI"    OF oSection1 ALIAS "ICG" SIZE 80 TITLE STR0012 

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 14/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio da Tabela de Riscos (Referencia)    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport) 
Local oSection1 := oReport:Section(1)
Local cFiltro   := ""
Local cMemoDesc := ""
Local cMemoCons := ""
Local cMemoFato := ""
Local nTotalLin := 0
Local nI        := 0

DbSelectArea("ICG")
DbSetOrder(1)

cFiltro:= 'ICG_FILIAL=="'  +xFilial("ICG")+'" .And. '
cFiltro+= 'ICG_RISCO >= "'+mv_par01+'" .And. ICG_RISCO <= "'+mv_par02+'"'

oSection1:SetFilter(cFiltro)

While !oReport:Cancel() .And. ICG->(!Eof())
								
	oSection1:Init()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pegar e imprimir campo Memo (Descricao).                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
    cMemoDesc := MSMM(ICG->ICG_CODOBJ)
	nTotalLin := MLCount(cMemoDesc)
	For nI := 1 To nTotalLin
	   	cDescricao := MemoLine(cMemoDesc,80,nI)
	    oSection1:CELL("cDESCRI"):SetValue(AllTrim(cDescricao))
	    If nI > 1
	    	oSection1:CELL("ICG_RISCO"):Hide()
	    	oSection1:CELL("cDESCRI"):Show()
	    Else
	    	oSection1:CELL("ICG_RISCO"):Show()
	    Endif	
	    oSection1:PrintLine()	    
	Next nI
	oSection1:Finish()

    oReport:PrintText(STR0013+"        : "+AllTrim(ICG->ICG_TIPO) +" - "+ POSICIONE("SX5",1,XFILIAL("SX5")+"I1"+ICG->ICG_TIPO,"X5_DESCRI"),oReport:Row(),010) //Tipo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pegar e imprimir campo Memo (Consequencia).                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
    cMemoCons := MSMM(ICG->ICG_CODCON)
	nTotalLin := MLCount(cMemoCons)
	For nI := 1 To nTotalLin
	   	cDescrCons := MemoLine(cMemoCons,80,nI)
	    oReport:SkipLine(1)
	    If nI == 1
	    	oReport:PrintText(STR0014+": "+AllTrim(cDescrCons),oReport:Row(),010) //Consequencia
	    Else
	        oReport:PrintText("             "+AllTrim(cDescrCons),oReport:Row(),010) //Consequencia
	    Endif    	
	    oReport:SkipLine(1)
	Next nI


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pegar e imprimir campo Memo (Fato).                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
    cMemoFato := MSMM(ICG->ICG_CODFAT)
	nTotalLin := MLCount(cMemoFato)
	For nI := 1 To nTotalLin
	   	cDescrFato := MemoLine(cMemoFato,80,nI)
	    oReport:SkipLine(1)
	    If nI == 1
		    oReport:PrintText(STR0015+"        : "+AllTrim(cDescrFato),oReport:Row(),010)//Fato 
		Else
		    oReport:PrintText("               "+AllTrim(cDescrFato),oReport:Row(),010)//Fato 
		Endif   
	    oReport:SkipLine(1)
	Next nI

	oReport:ThinLine()
	("ICG")->(dbSkip()) 

Enddo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICER010R3³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio da Tabela de Riscos (Referencia) - SigaICE.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICER030R3()

Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio da Tabela de Riscos (Referencia)"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir a tabela generica de Riscos  "
Local cDesc2 	:= OemToAnsi(STR0003) 	// "a tabela e criada com base nas reunioes de Brianstorming"
Local cDesc3    := OemToAnsi(STR0004) 	// "realizadas pelo participantes do Comite Disciplinar.    "
Local cString   := "ICG" 
Local wnrel     := "ICER030"
Local Tamanho	 := "M" // Define o Tamanho do relatorio

Private cPerg   := "ICR030"
Private aReturn := {STR0005,1,STR0006, 1, 2, 1, "",1 } //"Zebrado" ### "Administra‡„o"
Private nLastKey:= 0  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                          ³
//³ mv_par01	// Do Risco                                       ³
//³ mv_par02	// Ate Risco                                      ³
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

RptStatus({|lEnd| ICER030Imp(@lEnd,cTitulo,wnRel,tamanho)},cTitulo)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICER030Imp³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICER030Imp(ExpL1,ExpC1,ExpW1,ExpC2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ICER030Imp(lEnd,ctitulo,wnRel,tamanho)

Local cCabec1  := " "
Local cCabec2  := " "
//                 0        10        20        30        40        50        60        70        80        90         100
//                 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//                  |------------------------------------------------------------------------------------------------------|
//                  | Cod. Risco  | Descricao                                                                              |  
//trace0         |-------------|----------------------------------------------------------------------------------------|
//                  |  XXXXXX     | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |
//                  |             | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |                         |
//                  |             | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |
//trace0            |-------------|----------------------------------------------------------------------------------------|
//                  | Tipo        | ## - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX                                                |
//                  |-------------|----------------------------------------------------------------------------------------|
//                  | Consequecia | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |
//                  |             | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |                         |
//                  |             | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |
//                  |-------------|----------------------------------------------------------------------------------------|
//                  | Fato        | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |
//                  |             | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |                         |
//                  |             | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |
//                  |-------------|----------------------------------------------------------------------------------------|

Local cbtxt    := Space(10)
Local nTipo	   := 0
Local cBcont   := 0
Local cMemoDesc := ""
Local cMemoCons := ""
Local cMemoFato := ""
Local nTotalLin := 0
Local nI := 0

Local cTrace0  := "|---------------|-----------------------------------------------------------------------------------------------------------|"
Local cTrace1  := "|---------------------------------------------------------------------------------------------------------------------------|"

Li       := 80
m_pag    := 1

DbSelectArea("ICG")
DbSetOrder(1)
DbSeek(xFilial("ICG")+mv_par01,.T.)

While !Eof() .and. ICG_FILIAL == xFilial("ICG") .and. ICG_RISCO <= mv_par02

	If lEnd
		Li++
		@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
							
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	
	@ Li,001 PSAY cTrace1
	Li++ 
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	@ Li,001 PSAY "| "+STR0011
	@ Li,017 PSAY "| "+STR0012
	@ Li,125 PSAY "|"		        
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	@ Li,001 PSAY cTrace0
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	@ Li,001 PSAY "|"
	@ Li,003 PSAY ICG->ICG_RISCO		Picture PesqPict("ICG","ICG_RISCO")
	@ Li,017 PSAY "|"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pegar e imprimir campo Memo (Descricao).                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
    cMemoDesc := MSMM(ICG->ICG_CODOBJ)
	nTotalLin := MLCount(cMemoDesc)
	For nI := 1 To nTotalLin
	   	cDescricao := MemoLine(cMemoDesc,80,nI)
	   	If nI == 1
	       	@ Li,019 PSAY AllTrim(cDescricao	)
			@ Li,125 PSAY "|"
		Else
			Li++	
			If Li > 58
				cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
			EndIf
	   		@ Li,001 PSAY "|" 
	        @ Li,017 PSAY "|" 
	       	@ Li,019 PSAY AllTrim(cDescricao	)
		    @ Li,125 PSAY "|"
		EndIf							        	        
	Next nI
	If Empty(cMemoDesc)
		@ Li,125 PSAY "|"
	EndIf	

	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	@ Li,001 PSAY cTrace1
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	@ Li,001 PSAY "| "+STR0013
	@ Li,017 PSAY "| "
		@ Li,019 PSAY AllTrim(ICG->ICG_TIPO) +" - "+ POSICIONE("SX5",1,XFILIAL("SX5")+"I1"+ICG->ICG_TIPO,"X5_DESCRI")
	@ Li,125 PSAY "|"
	Li++		        
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	@ Li,001 PSAY cTrace1
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pegar e imprimir campo Memo (Consequencia).                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
    cMemoCons := MSMM(ICG->ICG_CODCON)
	nTotalLin := MLCount(cMemoCons)
	For nI := 1 To nTotalLin
	   	cDescrCons := MemoLine(cMemoCons,80,nI)
	   	If nI == 1
	   		@ Li,001 PSAY "|" 
	   		@ Li,003 PSAY STR0014		//Consequencia 
	        @ Li,017 PSAY "|" 
	       	@ Li,019 PSAY AllTrim(cDescrCons)
			@ Li,125 PSAY "|"
		Else
			Li++	
			If Li > 58
				cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
			EndIf
	   		@ Li,001 PSAY "|" 
	        @ Li,017 PSAY "|" 
	       	@ Li,019 PSAY AllTrim(cDescrCons)
		    @ Li,125 PSAY "|"
		EndIf							        	        
	Next nI
	If Empty(cMemoCons)
		@ Li,125 PSAY "|"
	EndIf	
	Li++		        
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	@ Li,001 PSAY cTrace1
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pegar e imprimir campo Memo (Fato).                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
    cMemoFato := MSMM(ICG->ICG_CODFAT)
	nTotalLin := MLCount(cMemoFato)
	For nI := 1 To nTotalLin
	   	cDescrFato := MemoLine(cMemoFato,80,nI)
	   	If nI == 1
	   		@ Li,001 PSAY "|" 
	   		@ Li,003 PSAY STR0015		//Fato 
	        @ Li,017 PSAY "|" 
	       	@ Li,019 PSAY AllTrim(cDescrFato)
			@ Li,125 PSAY "|"
		Else
			Li++	
			If Li > 58
				cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
			EndIf
	   		@ Li,001 PSAY "|" 
	        @ Li,017 PSAY "|" 
	       	@ Li,019 PSAY AllTrim(cDescrFato)
		    @ Li,125 PSAY "|"
		EndIf							        	        
	Next nI
	If Empty(cMemoFato)
		@ Li,125 PSAY "|"
	EndIf	
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	EndIf
	@ Li,001 PSAY cTrace1
	Li++
	Li++
			
	DbSelectArea("ICG")
	DbSkip()
End

If Li <> 80
	Roda(cbcont,cbtxt,tamanho)
EndIf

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

Local cPerg := Padr("ICR030",10)

PutSx1(	"ICR030","01","Do Risco ?","¨Del Riesgo ?","From Risk ?","mv_cha",;
		"C",6,0,0,"G","","","","","mv_par01","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do risco que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todos, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del riesgo del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos, deje este",;
						"campo en blanco." },;
					{   "Imput the risk code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR030","02","Ate Risco ?","¨Ate Riesgo ?","To Risk ?","mv_chb",;
		"C",6,0,0,"G","","","","","mv_par02","","","","ZZZZZZ","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do risco que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todo, preencher esse",;
						"campo com ZZZZZ." },;
					{ 	"Informe el codigo del riesgo del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos, llene este",;
						"campo con ZZZZZZ." },;
					{   "Imput the risk code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "does fill a field witch ZZZZZZ." })

dbSelectArea("SX1")
dbSetOrder(1)

If dbSeek(cPerg+"01")
	If !("ICG001" $ SX1->X1_F3)
		RecLock("SX1",.F.)
		SX1->X1_F3 := "ICG001"
		MsUnlock()
	Endif
Endif

If dbSeek(cPerg+"02")
	If !("ICG001" $ SX1->X1_F3)
		RecLock("SX1",.F.)
		SX1->X1_F3 := "ICG001"
		MsUnlock()
	Endif
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSXB ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 19.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajustar Consulta Padrao                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSXB()

Local aDados 	:= {}
Local nI		:= 0

dbSelectArea("SXB")
dbSetOrder(1)

If !dbSeek("ICG001")
	AADD(aDados,{"ICG001", "1", "01", "DB", "Riscos/Referencia"		,"Riesgos/Referencia"	,"Risks/Reference"	,"ICG"		  		})
	AADD(aDados,{"ICG001", "2", "01", "01", "Codigo de Risco"		,"Codigo de Riesgo"		,"Risk Code"		,""					})
	AADD(aDados,{"ICG001", "3", "01", "01", "Cadastro Novo"			,"Registra Nuevo"		,"Add New"			,"01"				})
	AADD(aDados,{"ICG001", "4", "03", "01", "Codigo do Risco"		,"Codigo de Riesgo"		,"Risk Code"		,"ICG_RISCO"		})
	AADD(aDados,{"ICG001", "4", "03", "02", "Descricao"				,"Descripcion"			,"Description"		,"ICG_DESC"			})
	AADD(aDados,{"ICG001", "5", "01", ""  , ""						,""						,""					,"ICG->ICG_RISCO"	})
		
	For nI := 1 To Len(aDados)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aDados[nI,1]
		SXB->XB_TIPO	:= aDados[nI,2]
		SXB->XB_SEQ		:= aDados[nI,3]
		SXB->XB_COLUNA	:= aDados[nI,4]
		SXB->XB_DESCRI	:= aDados[nI,5]
		SXB->XB_DESCSPA	:= aDados[nI,6]
		SXB->XB_DESCENG	:= aDados[nI,7]
		SXB->XB_CONTEM	:= aDados[nI,8]
		MsUnlock()
	Next
EndIf	

Return Nil
