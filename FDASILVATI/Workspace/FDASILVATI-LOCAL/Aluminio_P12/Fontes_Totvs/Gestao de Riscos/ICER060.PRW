#INCLUDE "PROTHEUS.CH"
#INCLUDE "ICER060.CH"
#INCLUDE "REPORT.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICER060  ³ Autor ³ Cicero Cruz           ³ Data ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Questoes.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICER060(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICER060()

Local oReport        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta Grupo de Perguntas / Consulta Padrao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
AjustaSXB()
	
If FindFunction("TRepInUse") .And. TRepInUse()
	oReport := ReportDef()
 	oReport:PrintDialog()
Else
	ICER060R3()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Cicero Cruz           ³ Data ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ICER060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local oReport 
Local oSection1
Local aOrdem    := {}
Local cPerg		:="ICR061"

/* Criacao do objeto REPORT
DEFINE REPORT oReport NAME <Nome do relatorio> ;
					  TITLE <Titulo> 		   ;
					  PARAMETER <Pergunte>     ;
					  ACTION <Bloco de codigo que sera executado na confirmacao da impressao> ;
					  DESCRIPTION <Descricao>
*/
DEFINE REPORT oReport NAME "ICER060" TITLE STR0001 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION STR0002+STR0003

aOrdem := {}
/*
Criacao do objeto secao utilizada pelo relatorio                               
DEFINE SECTION  <Nome> OF <Objeto TReport que a secao pertence>  ;
       TITLE  <Descricao da secao>                               ;
       TABLES <Tabelas a ser usadas>                             ;
       ORDERS <Array com as Ordens do relatorio>                 ;
       LOAD CELLS            									 ; // Carrega campos do SX3 como celulas
       TOTAL TEXT //Carrega ordens do Sindex
*/
DEFINE SECTION oSection1 OF oReport TITLE STR0020 TABLES "IC5" // "Pesquisa"
DEFINE SECTION oSection2 OF oReport TITLE STR0019 TABLES "IC9"

/*
DEFINE CELL NAME <Nome da celula do relatorio>                          ;
            OF <Objeto TSection que a secao pertence>                   ;
            ALIAS <Nome da tabela de referencia da celula>              ;
            TITLE <Titulo da celula>                                    ;
            Picture <Picture>                                           ;
            SIZE <Tamanho> 												;               
            PIXEL 														;//Informe se o tamanho esta em pixel 
            BLOCK <Bloco de codigo para impressao>
*/

DEFINE CELL NAME "IC9_CODQST"  OF oSection2 ALIAS "IC9"
DEFINE CELL NAME "IC9_DESC"    OF oSection2 ALIAS "IC9"
DEFINE CELL NAME "IC9_TIPQST"  OF oSection2 ALIAS "IC9"
DEFINE CELL NAME "IC9_TIPEXI"  OF oSection2 ALIAS "IC9"
DEFINE CELL NAME "IC9_REPETE"  OF oSection2 ALIAS "IC9"
DEFINE CELL NAME "IC9_PONTO"   OF oSection2 ALIAS "IC9"
                                                         
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³PrintRepor³ Autor ³ Cicero Cruz           ³ Data ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao dos Textos	Reprogramacao R4	 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ICER060													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport( oReport )
Local oSection1 := oReport:Section(1)          
Local cFiltro   := ""
Local cPerg		:= "ICR061"
Local cSProcAnt := ""
Local lFirst    := .T.

Pergunte(cPerg,.F.)  

MakeAdvplExpr(cPerg)

DBSelectArea("IC5")
DbSetOrder(1)

cFiltro	:= 'IC5_FILIAL =="'+xFilial("IC5")+ '".AND. ' 
cFiltro += 'IC5_CODPQ  =="'+MV_PAR01+'"' 

oSection1:SetFilter(cFiltro,"IC5_FILIAL+IC5_CODPQ")

If !Eof()

	If !Empty(ALLTRIM(MV_PAR03))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posicionar Processos...                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("IC6")
		DbSetOrder(1)
		If DbSeek(xFilial("IC6")+IC5->IC5_CODPQ+MV_PAR02)	//FILIAL+CODPQ+CODQT
			If !Empty(ALLTRIM(MV_PAR03))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posicionar Sub-Processos...                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("IC4")
				DbSetOrder(1)
				If DbSeek(xFilial("IC4")+IC6->IC6_CODQT+MV_PAR03)	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Imprime o Cabecalho da Questao                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ICR060SQ(oReport, @lFirst)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Imprime a Questao                                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    ICR060Que(oReport)
				EndIf				
			EndIf
		EndIf 
	Else
		DbSelectArea("IC6")
		DbSetOrder(1)
		If DbSeek(xFilial("IC6")+IC5->IC5_CODPQ+MV_PAR02)
			DbSelectArea("IC4")
			DbSetOrder(1)
			If dbSeek(xFilial("IC4")+IC6->IC6_CODQT)
				While !IC4->(Eof()) .And. IC4->IC4_FILIAL == xFilial("IC4") .And. IC4->IC4_CODQT == IC6->IC6_CODQT
					If cSProcAnt != IC4->IC4_CODQT+IC4->IC4_PROCES
						If !lFirst 
							oSection1:Finish()
						EndIf
						oReport:EndPage()
						cSProcAnt := IC4->IC4_CODQT+IC4->IC4_PROCES
						ICR060SQ(oReport, @lFirst) 
					EndIf  
				    ICR060Que(oReport)
					IC4->(DBSkip())
				EndDo
			Endif
		EndIf
    EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ICR060SQ  ³ Autor ³ Cicero Cruz           ³ Data ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime o cabecalho da Questao toda vez que o sub-processo ³±±
±±³          ³ muda                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ICER060													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICR060SQ(oReport, lFirst) 

Local oSection1 := oReport:Section(1) 

oSection1:Init() 
If lFirst
	lFirst := .F.
EndIf
oReport:PrintText(STR0020+IC5->IC5_CODPQ+" - "+IC5->IC5_DESC,oReport:Row(),025)  // "Pesquisa: "
oReport:PrintText(STR0022+IIf(IC5->IC5_STATUS='1',STR0024,STR0025),oReport:Row(),1025)   // "Status: " ### "Ativa" ### "Inativa"
oSection1:PrintLine()

oReport:PrintText(STR0019+IC6->IC6_CODQT+" - "+IC6->IC6_DESC,oReport:Row(),025)    // "Processo: "
oSection1:PrintLine()
oReport:SkipLine()

oReport:PrintText(STR0023+IC4->IC4_PROCES+" - "+IC4->IC4_DESCRI,oReport:Row(),025)  // "Sub-Processo: "
oSection1:PrintLine()
oReport:SkipLine()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ICR060Que ³ Autor ³ Cicero Cruz           ³ Data ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime o cabecalho da Questao toda vez que o sub-processo ³±±
±±³          ³ muda                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ICER060													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICR060Que(oReport) 
Local oSection2 := oReport:Section(2) 
Local aTipo   := { STR0011,STR0012,STR0013 } //Unica, Multipla Escolha, Dissertativa
Local aExibe  := { STR0014,STR0015,STR0016 } //Sequencial, Linhas, Colunas
Local aRepete := { STR0017, STR0018 }        //Sim, Nao
Local lFirst  := .T.

DbSelectArea("IC9")
DbSetOrder(1) 

DbSeek(xFilial("IC9")+IC6->IC6_CODQT+MV_PAR04,.T.)
oSection2:Init()
While !IC9->(Eof()) .AND. IC9->IC9_FILIAL == xFilial("IC9") .And. IC9->IC9_CODQT == IC6->IC6_CODQT  .And. ;
	IC9->IC9_CODQST >= MV_PAR04 .And. IC9->IC9_CODQST <= MV_PAR05 
	
	If !Empty(ALLTRIM(MV_PAR03)) .AND. !(IC9->IC9_PROCES == IC4->IC4_PROCES) 
   		IC9->(dbSkip())
		Loop
	EndIf

	oReport:SkipLine()	
	oSection2:Cell("IC9_CODQST"):SetValue(IC9_CODQST)
	oSection2:Cell("IC9_DESC"):SetValue(IC9_DESC)
	oSection2:Cell("IC9_TIPQST"):SetValue(aTipo[Val(IC9_TIPQST)])
	oSection2:Cell("IC9_TIPEXI"):SetValue(aExibe[Val(IC9_TIPEXI)])
	oSection2:Cell("IC9_REPETE"):SetValue(IIF(Empty(IC9_REPETE)," - ",aRepete[Val(IC9_REPETE)]))
	oSection2:Cell("IC9_PONTO"):SetValue(IC9_PONTO) 
	oSection2:PrintLine()
	
	ICR060Det(oReport, @lFirst) 
	
	IC9->(dbSkip())
EndDo
oSection2:Finish()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ICR060Det ³ Autor ³ Cicero Cruz           ³ Data ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprime o cabecalho da Questao toda vez que o sub-processo ³±±
±±³          ³ muda                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ICER060													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICR060Det(oReport, lFirst) 

Local nI        := 0
Local nC        := 0 
Local cVar      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definindo array com perguntas e respostas por processo.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLinhas  := ICEXGetAlt(IC9->IC9_CODQST,3,2)
aComple  := ICEXGetAlt(IC9->IC9_CODQST,1)
aColunas := ICEXGetCol(IC9->IC9_CODQST,1)
aHabil   := ICEXGetCol(IC9->IC9_CODQST,2)

If IC9->IC9_TIPQST == "1" .AND. IC9->IC9_TIPEXI == "1"		
	If Len(aLinhas) > 0
		oReport:SkipLine()
		For nI := 1 To Len(aLinhas) 
			oReport:PrintText("[   ] - " + AllTrim(aLinhas[nI]),oReport:Row(),125)
			oReport:SkipLine()
		Next nI
		
	EndIf
EndIf

If IC9->IC9_TIPQST == "2"
	If Len(aLinhas) > 0 .and. Len(aColunas) > 0
		oReport:SkipLine()
		For nI := 1 To Len(aLinhas)
			cVar := PADR(AllTrim(aLinhas[nI]),15," ")
			For nC := 1 To Len(aColunas)
				cVar += PADR("[   ] - " + aColunas[nC],25," ")
			Next nC
			oReport:PrintText(cVar,oReport:Row(),125) 
			oReport:SkipLine()
		Next nI
	Else
		oReport:SkipLine()
		For nI := 1 To Len(aLinhas)
            cVar := PADR(AllTrim(aLinhas[nI]),15," ")+"[   ]"
			oReport:PrintText(cVar,oReport:Row(),125) 
			oReport:SkipLine()
		Next nI
	EndIf
EndIf

If IC9->IC9_TIPQST == "3"
	oReport:SkipLine()
Else
	If ! Empty(IC9->IC9_OBSERV)
		cVar := PADR(IC9->IC9_OBSERV,15," ")
		oReport:PrintText(cVar,oReport:Row(),125) 
		oReport:SkipLine(3)
		oReport:SkipLine()
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICER060  ³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Questoes (SigaICE).                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICER060R3()

Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio de Questoes"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir uma rela‡„o das questoes"
Local cDesc2 	:= OemToAnsi(STR0003) 	// "isoladamente de seu respectivo questionario.       "
Local cDesc3    := OemToAnsi(STR0004) 	// ""
Local cString   := "IC9" 
Local wnrel     := "ICER060"
Local Tamanho	:= "M" // Define o Tamanho do relatorio

Private cPerg   := "ICR061"
Private aReturn := {STR0005,1,STR0006, 1, 2, 1, "",1 } //"Zebrado" ### "Administra‡„o"
Private nLastKey:= 0  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                          ³
//³ mv_par01	// Da Questao                                     ³
//³ mv_par02	// Ate Questao                                    ³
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

RptStatus({|lEnd| ICER060Imp(@lEnd,cTitulo,wnRel,tamanho)},cTitulo)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ICER060Imp³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 10.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Envia para funcao que faz a impressao do relatorio.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ICER060Imp(ExpL1,ExpC1,ExpW1,ExpC2)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ICER060                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ICER060Imp(lEnd,ctitulo,wnRel,tamanho)

Local cbtxt		:= Space(10)
Local cBcont	:= 0
Local cSProcAnt := ""

Private Li		:= 80
Private m_pag	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionar Pesquisas...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("IC5")
dbSetOrder(1)
If dbSeek(xFilial("IC5")+MV_PAR01)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posicionar Processos...                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("IC6")
	dbSetOrder(1)
	If dbSeek(xFilial("IC6")+IC5->IC5_CODPQ+MV_PAR02)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Percorrer Sub-Processos...                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(Alltrim(MV_PAR03))
			dbSelectArea("IC4")
			dbSetOrder(1)
			If dbSeek(xFilial("IC4")+IC6->IC6_CODQT+MV_PAR03)	
				CabecR3(cTitulo,wnRel,Tamanho)		   				//Imprime o Cabecalho
			    ImpQueR3(@lEnd,cTitulo,wnRel,Tamanho,cbTxt,cbCont)	//Imprime a Questao
			EndIf
		Else
			dbSelectArea("IC4")
			dbSetOrder(1)
			If dbSeek(xFilial("IC4")+IC6->IC6_CODQT)
				While !IC4->(Eof()) .And. IC4->IC4_FILIAL == xFilial("IC4") .And. IC4->IC4_CODQT == IC6->IC6_CODQT
					If cSProcAnt != IC4->IC4_CODQT+IC4->IC4_PROCES
						cSProcAnt := IC4->IC4_CODQT+IC4->IC4_PROCES
						CabecR3(cTitulo,wnRel,Tamanho)		   				//Imprime o Cabecalho
					EndIf  
				    ImpQueR3(@lEnd,cTitulo,wnRel,Tamanho,cbTxt,cbCont)	//Imprime a Questao
					dbSelectArea("IC4")
					dbSkip()
		        Enddo
		   Endif
		Endif
		dbSelectArea("IC6")
		dbSkip()
	Endif
	dbSelectArea("IC5")
	dbSkip()
Endif

Set Device To Screen

If aReturn[5] = 1
	Set Printer TO 
	DbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ImpQueR3  ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 10.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Impressao das Questoes em R3.                               ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpQueR3(lEnd,cTitulo,wnRel,Tamanho,cbTxt,cbCont)

Local aArea		:= GetArea()
Local nI 		:= 0
Local nC 		:= 0
Local aTipo		:= { STR0011,STR0012,STR0013 } //Unica, Multipla Escolha, Dissertativa
Local aExibe	:= { STR0014,STR0015,STR0016 } //Sequencial, Linhas, Colunas
Local aRepete	:= { STR0017, STR0018 }        //Sim, Nao
Local nPosQuebra:= 0            
Local cMemoObj	:= ""
Local nTotalLin	:= 0
Local cProcesso	:= ""

dbSelectArea("IC9")
dbSetOrder(1) 
dbSeek(xFilial("IC9")+IC6->IC6_CODQT+MV_PAR04,.T.)

While !Eof() .And. IC9_FILIAL == xFilial("IC9") .And. IC9->IC9_CODQT == IC6->IC6_CODQT .And. ;
	( IC9->IC9_CODQST >= mv_par04 .And. IC9->IC9_CODQST <= mv_par05 )

	If lEnd
		Li++
		@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If !Empty(MV_PAR03) .And. IC9->IC9_PROCES <> IC4->IC4_PROCES
   		IC9->(dbSkip())
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definindo array com perguntas e respostas por processo.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLinhas  := ICEXGetAlt(IC9->IC9_CODQST,3,2)
	aComple  := ICEXGetAlt(IC9->IC9_CODQST,1)
	aColunas := ICEXGetCol(IC9->IC9_CODQST,1)
	aHabil   := ICEXGetCol(IC9->IC9_CODQST,2)
						
	If Li > 58
		CabecR3(cTitulo,wnRel,Tamanho)
	EndIf
	
	If Empty(mv_par03) .And. cProcesso <> IC9->IC9_CODQT
		If !Empty(cProcesso)
			@ Li,000 PSAY OemToANSI(STR0019)
			@ Li,015 PSAY cProcesso Picture PesqPict("IC9","IC9_CODQT")   
			Li := Li+2
		Endif
	   	cProcesso := IC9->IC9_CODQT
	EndIf
		    
	If IC9->IC9_TIPQST == "1"
	    nPosQuebra := AT(")",IC9->IC9_DESC)
	Else
	    nPosQuebra := AT("?",IC9->IC9_DESC)
	EndIf
	
	nPosQuebra	:= If(nPosQuebra>0,nPosQuebra,35)
	cMemoObj	:= MSMM(IC9->IC9_CODCOM)
	cDescriObj	:= MemoLine(cMemoObj,nPosQuebra,1)
		
   	@ Li,000 PSAY IC9->IC9_CODQST				Picture PesqPict("IC9","IC9_CODQST")
   	@ Li,015 PSAY cDescriObj
	@ Li,060 PSAY aTipo[Val(IC9->IC9_TIPQST)]	Picture "@!"
	@ Li,075 PSAY aExibe[Val(IC9->IC9_TIPEXI)]	Picture "@!"
	@ Li,095 PSAY iif(Val(IC9->IC9_REPETE)==0," - ",aRepete[Val(IC9->IC9_REPETE)])	Picture "@!"
	@ Li,103 PSAY IC9->IC9_PONTO				Picture PesqPict("IC9","IC9_PONTO")
	Li++
    
    nTotalLin := MLCount(cMemoObj,nPosQuebra)
    For nI := 2 To nTotalLin
      	cDescriObj := Padr(MemoLine(cMemoObj,nPosQuebra,nI),nPosQuebra)
       	If nI == 1                            
       		If Li > 58
				CabecR3(cTitulo,wnRel,Tamanho)
			Endif
	       	@ Li,015 PSAY cDescriObj						
		Else
			Li++
    	   		If Li > 58
				CabecR3(cTitulo,wnRel,Tamanho)
			Endif	
	       	@ Li,015 PSAY cDescriObj
		EndIf							        	        
	Next nI

	If IC9->IC9_TIPQST == "1" .AND. IC9->IC9_TIPEXI == "1"		
		If Len(aLinhas) > 0
			For nI := 1 To Len(aLinhas) 
				Li++
				If Li > 58
					CabecR3(cTitulo,wnRel,Tamanho)
				EndIf
			   	@ Li,015 PSAY "[  ] - " + AllTrim(aLinhas[nI]) + "  " + If(aComple[nI]=="1","[           ]","")
			Next nI   	
	   	EndIf	
   	EndIf

	If IC9->IC9_TIPQST == "2"		
		If Len(aLinhas) > 0 .and. Len(aColunas) > 0
			For nI := 1 To Len(aLinhas)
				Li := Li+2
		   		If Li > 58
					CabecR3(cTitulo,wnRel,Tamanho)
				EndIf
		   		@ Li,015 PSAY aLinhas[nI]	
		   		Li++	   		
				For nC := 1 To Len(aColunas)  
					If nC%2 == 0		
						@ Li,015+20 PSAY "[  ] - " + aColunas[nC] 
						If Len(aColunas)>nC
							Li++
					   		If Li > 58
								CabecR3(cTitulo,wnRel,Tamanho)
							EndIf
						EndIf
					Else
						@ Li,015+10 PSAY "[  ] - " + aColunas[nC]					
					Endif					
				Next nC
			Next nI		
	   	EndIf	
   	EndIf
   	
	If IC9->IC9_TIPQST == "3"
        Li := Li+2
	Else 		  
		If ! Empty(IC9->IC9_OBSERV)
			Li++
		 	If Li > 58
				CabecR3(cTitulo,wnRel,Tamanho)
			EndIf
   			@ Li,015 PSAY PADR(IC9->IC9_OBSERV,15," ")
   			Li := Li+2
    	EndIf
    EndIf	
 
	Li := Li+2

    dbSelectArea("IC9")
    dbSkip()	      
Enddo

If Li <> 80
	Roda(cbcont,cbtxt,tamanho)
EndIf

RestArea(aArea)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX1 ³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajustar arquivo de perguntas para o programa ICER060.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Static Function AjustaSX1()                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local cPerg := Padr("ICR061",10)

dbSelectArea("SX1")
dbSetOrder(1)

PutSx1(	"ICR061","01"    ,"Pesquisa ?","¨Pesquisa ?","Search ?","mv_cha",;
		"C"     ,6       ,0           ,0            ,"G"       ,""      ,;
		"IC5OBJ",""      ,""          ,"mv_par01"   ,""         ,""     ,;
		""      ,"000001",""          ,""           ,""         ,""     ,;
		""      ,""      ,""          ,""           ,"",	   "",     "",;
		"",     	{ 	"Informe o codigo da pesquisa que deseja",;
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


PutSx1(	"ICR061","02","Processo ?","¨Processo ?","Processo ?","mv_chc",;
		"C",6,0,0,"G","","IC6OBJ","","","mv_par03","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do processo que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todos os processos, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del cuestionario del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos cuestionarios, deje este",;
						"campo en blanco." },;
					{   "Imput the questionary code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR061","03","Sub-Processo?","Sub-Processo?","Sub-Processo?","mv_che",;
		"C",6,0,0,"G","","IC4OBJ","","","mv_par05","","","","000001","","","","","","","","","",;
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

PutSx1(	"ICR061","04","Da Questao ?","¨De la Cuestion ?","From Question ?","mv_cha",;
		"C",6,0,0,"G","","","","","mv_par01","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo da questao que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todas as questoes, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo de la question del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todas las questiones, deje este",;
						"campo en blanco." },;
					{   "Imput the question code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR061","05","Ate Questao ?","¨Ate la Cuestion ?","To Question ?","mv_chb",;
		"C",6,0,0,"G","","","","","mv_par02","","","","ZZZZZZ","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo da questao que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todas as questoes, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo de la question del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todas las questiones, deje este",;
						"campo en blanco." },;
					{   "Imput the question code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

If dbSeek(cPerg+"04")
	If !("IC9001" $ SX1->X1_F3)
		RecLock("SX1",.F.)
		SX1->X1_F3 := "IC9001"
		MsUnlock()
	Endif
Endif

If dbSeek(cPerg+"05")
	If !("IC9001" $ SX1->X1_F3)
		RecLock("SX1",.F.)
		SX1->X1_F3 := "IC9001"
		MsUnlock()
	Endif
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CabecR3   ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 10.10.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cabecalho do R3                                             ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CabecR3(cTitulo,wnRel,Tamanho)

Cabec(cTitulo,"","",wnRel,Tamanho)

@ Li,000 PSAY Upper(OemToAnsi(STR0020))+IC5->IC5_CODPQ+" - "+IC5->IC5_DESC  					// "Pesquisa: "
@ Li,080 PSAY Upper(OemToAnsi(STR0022))+OemToAnsi(IIf(IC5->IC5_STATUS="1",STR0024,STR0025))		// "Status: " ### "Ativa" ### "Inativa"

@ ++Li,000 PSAY Upper(OemToAnsi(STR0019))+IC6->IC6_CODQT+" - "+IC6->IC6_DESC						// "Processo: "

@ ++Li,000 PSAY Upper(OemToAnsi(STR0023))+IC4->IC4_PROCES+" - "+IC4->IC4_DESCRI					// "Sub-Processo: "

++Li

@ ++Li,000 PSAY OemToAnsi(STR0008)	//"QUESTAO        DESCRICAO                               TIPO           EXIBICAO            REPETE     PESO"
@ ++Li,000 PSAY Replicate("-",132)

Li++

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

If !dbSeek("IC9001")
	AADD(aDados,{"IC9001", "1", "01", "DB", "Questoes"		,"Preguntas"		,"Queries"			,"IC9"		  		})
	AADD(aDados,{"IC9001", "2", "01", "01", "Questao"		,"Pregunta"			,"Query"			,""					})
	AADD(aDados,{"IC9001", "4", "01", "01", "Questao"		,"Pregunta."		,"Query"			,"IC9_CODQST"		})
	AADD(aDados,{"IC9001", "4", "01", "02", "Resumo Qst."	,"Resumen Cuest."	,"Query Summary"	,"IC9_DESC"			})
	AADD(aDados,{"IC9001", "5", "01", ""  , ""				,""					,""					,"IC9->IC9_CODQST"	})
	AADD(aDados,{"IC9001", "6", "01", "01", ""				,""					,""					,"IC9->IC9_CODQT == MV_PAR02 .AND. IC9->IC9_PROCES == MV_PAR03"	})
		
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

