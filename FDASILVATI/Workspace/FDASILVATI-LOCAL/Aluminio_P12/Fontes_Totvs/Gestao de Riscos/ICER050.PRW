#INCLUDE "ICER050.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICER050   ºAutor  ³Leandro Sabino      º Data ³  20/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Pesquisas (SigaICE).                          º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function ICER050()
Local oReport

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executar AjustaSX1 para criar perguntas...                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AjustaSX1()

	Pergunte("ICR050",.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
Else
    Return ICER050R3()	// Executa versão anterior do fonte
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 18/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio de Pesquisas"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir a rela‡„o das pesquisas"
Local cDesc2 	:= OemToAnsi(STR0003) 	// "que origina os procedimentos de controle e gerenciamento"
Local cDesc3    := OemToAnsi(STR0004) 	// "de riscos, considerando as normas de controles internos"
Local aMidia 	:= { STR0022,STR0023,STR0024}
Local aStatus 	:= { STR0025,STR0026}
Local aGestao 	:= { STR0027,STR0028,STR0029}
Local oSection1 
Local oSection2
Local oSection3  
Local oSection4

DEFINE REPORT oReport NAME "ICER050" TITLE cTitulo PARAMETER "ICR050" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2+cDesc3)
oReport:SetPortrait()

DEFINE SECTION oSection1 OF oReport TABLES "IC5" TITLE STR0011 // "Pesquisa"
DEFINE CELL NAME "IC5_CODPQ"  OF oSection1 ALIAS "IC5" 
DEFINE CELL NAME "IC5_DESC"   OF oSection1 ALIAS "IC5" 
DEFINE CELL NAME "IC5_GESTAO" OF oSection1 ALIAS "IC5" TITLE  TITSX3("IC5_GESTAO")[1] SIZE 100 BLOCK{|| aGestao[Val(IC5->IC5_GESTAO)]}
DEFINE CELL NAME "IC5_DATINA" OF oSection1 ALIAS "IC5" 

DEFINE SECTION oSection2 OF oSection1 TABLES "IC5" TITLE STR0030 // "Processos"
DEFINE CELL NAME "IC5_MIDIA"  OF oSection2 ALIAS "IC5" TITLE  TITSX3("IC5_MIDIA")[1]  SIZE 15 BLOCK{|| aMidia[Val(IC5->IC5_MIDIA)]	}
DEFINE CELL NAME "IC5_STATUS" OF oSection2 ALIAS "IC5" TITLE  TITSX3("IC5_STATUS")[1] SIZE 15 BLOCK{|| aStatus[Val(IC5->IC5_STATUS)]}
DEFINE CELL NAME "IC5_DTDE"   OF oSection2 ALIAS "IC5" 
DEFINE CELL NAME "IC5_INICIO" OF oSection2 ALIAS "IC5" 
DEFINE CELL NAME "IC5_DTATE"  OF oSection2 ALIAS "IC5" 
DEFINE CELL NAME "IC5_FINAL"  OF oSection2 ALIAS "IC5" 

DEFINE SECTION oSection3 OF oSection2 TABLES "IC5" TITLE STR0019 // "Publico Alvo"
DEFINE CELL NAME "IC5_PUBLIC" OF oSection3 ALIAS "IC5" 
DEFINE CELL NAME "IC5_RESP"   OF oSection3 ALIAS "IC5" 

DEFINE SECTION oSection4 OF oSection3 TABLES "IC5" TITLE STR0013 // "Descricao"
DEFINE CELL NAME "cDescricao" OF oSection4 ALIAS "IC5" TITLE TITSX3("IC5_OBJETI")[1] SIZE 100 LINE BREAK BLOCK{|| MSMM(IC5->IC5_CODOBJ)}

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 19/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Pesquisas (SigaICE) 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport) 
Local oSection1 := oReport:Section(1)
Local oSection2 := oSection1:Section(1)
Local oSection3 := oSection2:Section(1)
Local oSection4 := oSection3:Section(1)
Local cQuery	:= ""

MakeAdvplExpr(oReport:uParam)	

DbSelectArea("IC5")
DbSetOrder(1)
	
cQuery := 'IC5_FILIAL  ==  "' +xFilial("IC5")+ '"'
cQuery += ' .AND. IC5_CODPQ   >= "' +MV_PAR01+ '" .AND. IC5_CODPQ  <= "' + MV_PAR02 +'"' 
    
oSection1:SetFilter(cQuery) 
oSection2:SetRelation({|| xFilial("IC5")+IC5->IC5_CODPQ},"IC5",1,.T.)
oSection2:SetParentFilter( { |cParam| IC5->IC5_FILIAL+IC5->IC5_CODPQ == cParam },{ || IC5->IC5_FILIAL+IC5->IC5_CODPQ})  
oSection3:SetRelation({|| xFilial("IC5")+IC5->IC5_CODPQ},"IC5",1,.T.)
oSection3:SetParentFilter( { |cParam| IC5->IC5_FILIAL+IC5->IC5_CODPQ == cParam },{ || IC5->IC5_FILIAL+IC5->IC5_CODPQ})   
oSection4:SetRelation({|| xFilial("IC5")+IC5->IC5_CODPQ},"IC5",1,.T.)
oSection4:SetParentFilter( { |cParam| IC5->IC5_FILIAL+IC5->IC5_CODPQ == cParam },{ || IC5->IC5_FILIAL+IC5->IC5_CODPQ})

oSection1:Print()
oSection1:Finish()
    		
Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICER050R3³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Pesquisas (SigaICE).                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICER050R3()

Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio de Pesquisas"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir a rela‡„o das pesquisas"
Local cDesc2 	:= OemToAnsi(STR0003) 	// "que origina os procedimentos de controle e gerenciamento"
Local cDesc3    := OemToAnsi(STR0004) 	// "de riscos, considerando as normas de controles internos"
Local cString   := "IC5" 
Local wnrel     := "ICER050"
Local Tamanho	:= "M" // Define o Tamanho do relatorio

Private cPerg   := "ICR050"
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
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := AllTrim(SetPrint(cString,wnrel,cPerg,ctitulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho))

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| ICER050Imp(@lEnd,cTitulo,wnRel,tamanho)},cTitulo)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICER050Imp³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICER050Imp(ExpL1,ExpC1,ExpW1,ExpC2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ICER050Imp(lEnd,ctitulo,wnRel,tamanho)

Local cCabec1  := " "
Local cCabec2  := " "
Local cbtxt    := Space(10)
Local nTipo	   := 0
Local cBcont   := 0
Local nI       := 0
Local nTotalLin:= 0 

Local ctrace0 := "|"+Replicate("-",130)+"|"
Local ctrace1 := "|--------------|"+Replicate("-",115)+"|"
Local ctrace2 := "|--------------|--------------|----------------|"+Replicate("-",083)+"|"

Local aMidia := { STR0022,STR0023,STR0024}
Local aStatus := { STR0025,STR0026}
Local aGestao := { STR0027,STR0028,STR0029}

Li       := 80
m_pag    := 1   


DbSelectArea("IC5")
DbSetOrder(1)
DbSeek(xFilial("IC5")+mv_par01,.T.)

While !Eof() .and. IC5_FILIAL == xFilial("IC5") .and. IC5_CODPQ <= mv_par02

	If lEnd
		Li++
		@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
						
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
    EndIf
            
	@ Li,000 PSAY cTrace0
	Li++
	@ Li,000 PSAY "|"
	@ Li,002 PSAY STR0011		//Pesquisa
	@ Li,015 PSAY "|"
	@ Li,017 PSAY IC5->IC5_CODPQ	Picture PesqPict("IC5","IC5_CODPQ")
	@ Li,030 PSAY "|"
	@ Li,032 PSAY STR0012		//Inativado				        
	@ Li,047 PSAY "|"
	@ Li,049 PSAY IC5->IC5_DATINA     				        
	@ Li,131 PSAY "|"
	Li++
	@ Li,000 PSAY cTrace1
	Li++
	@ Li,000 PSAY "|"
	@ Li,002 PSAY STR0013		//Descricao
	@ Li,015 PSAY "|"
	@ Li,017 PSAY IC5->IC5_DESC 	Picture PesqPict("IC5","IC5_DESC")  
	@ Li,131 PSAY "|"
	Li++
	@ Li,000 PSAY cTrace1
	Li++
	@ Li,000 PSAY "|"
	@ Li,002 PSAY STR0014		//Disponivel
	@ Li,015 PSAY "|"
	@ Li,017 PSAY aMidia[Val(IC5->IC5_MIDIA)]
	@ Li,030 PSAY "|"
	@ Li,032 PSAY STR0015		//Status   				        
	@ Li,047 PSAY "|"
	@ Li,049 PSAY aStatus[Val(IC5->IC5_STATUS)]		        
	@ Li,131 PSAY "|"
	Li++
	@ Li,000 PSAY cTrace2
	Li++
	@ Li,000 PSAY "|"
	@ Li,002 PSAY STR0016		//Inicio
	@ Li,015 PSAY "|"
	@ Li,017 PSAY IC5->IC5_DTDE
	@ Li,030 PSAY "|"
	@ Li,032 PSAY STR0017		//Final   				        
	@ Li,047 PSAY "|"
	@ Li,049 PSAY IC5->IC5_DTATE		        
	@ Li,131 PSAY "|"
	Li++
	@ Li,000 PSAY cTrace2
	Li++
	@ Li,000 PSAY "|"
	@ Li,002 PSAY STR0018		//Hora:
	@ Li,015 PSAY "|"
	@ Li,017 PSAY IC5->IC5_INICIO
	@ Li,030 PSAY "|"
	@ Li,032 PSAY STR0018		//Hora:   				        
	@ Li,047 PSAY "|"
	@ Li,049 PSAY IC5->IC5_FINAL		        
	@ Li,131 PSAY "|"
	Li++
	@ Li,000 PSAY cTrace1
	Li++
	@ Li,000 PSAY "|"
	@ Li,002 PSAY STR0019		//Publico Alvo
	@ Li,015 PSAY "|"
	@ Li,017 PSAY IC5->IC5_PUBLIC		Picture PesqPict("IC5","IC5_PUBLIC")
	@ Li,131 PSAY "|"
	Li++
	@ Li,000 PSAY cTrace1
	Li++
	@ Li,000 PSAY "|"
	@ Li,002 PSAY STR0020		//Responsavel
	@ Li,015 PSAY "|"
	@ Li,017 PSAY IC5->IC5_RESP			Picture PesqPict("IC5","IC5_RESP")
	@ Li,131 PSAY "|"
	Li++
	@ Li,000 PSAY cTrace1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pegar e imprimir campo Memo (Descricao).                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
	cMemoObj	:= MSMM(IC5->IC5_CODOBJ)
	nTotalLin	:= MLCount(cMemoObj)
	For nI := 1 To nTotalLin
		cDescricao := MemoLine(cMemoObj,100,nI)
		If !Empty(cDescricao)
			If nI == 1
				Li++
				If Li > 58
					cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
			    EndIf
				@ Li,000 PSAY "|"
				@ Li,002 PSAY STR0031	//"Objetivo"
				@ Li,015 PSAY "|"
	   		   	@ Li,017 PSAY AllTrim(cDescricao)
				@ Li,131 PSAY "|"
			Else
				Li++	
		   		If Li > 58
					cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
			    EndIf
		   		@ Li,000 PSAY "|" 
	   		    @ Li,015 PSAY "|" 
		       	@ Li,017 PSAY AllTrim(cDescricao)
			    @ Li,131 PSAY "|"
			Endif
		Endif
	Next nI
	 
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
    EndIf
	@ Li,000 PSAY cTrace1
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
    EndIf
	@ Li,000 PSAY "|"
	@ Li,002 PSAY STR0021		//Gestao
	@ Li,015 PSAY "|"
	@ Li,017 PSAY aGestao[Val(IC5->IC5_GESTAO)]
	@ Li,131 PSAY "|"
	Li++
	If Li > 58
		cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
    EndIf
	@ Li,000 PSAY cTrace0
	Li++
		
    DbSelectArea("IC5")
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
±±³Descri‡…o ³ Ajustar arquivo de perguntas para o programa ICER010.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Static Function AjustaSX1()                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

PutSx1(	"ICR050","01","Da Pesquisa ?","¨De la Pesquisa ?","From Search ?","mv_cha",;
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

PutSx1(	"ICR050","02","Ate Pesquisa ?","¨Ate la Pesquisa ?","To Search ?","mv_chb",;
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
Return					    
