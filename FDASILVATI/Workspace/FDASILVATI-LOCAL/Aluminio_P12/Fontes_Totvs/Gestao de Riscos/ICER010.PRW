#INCLUDE "ICER010.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICER010   ºAutor  ³Leandro Sabino      º Data ³  10/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Comite Disciplinar                            º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function ICER010()
Local oReport

If !FindFunction("TRepInUse") .Or. !TRepInUse()
    ICER010R3()	// Executa versão anterior do fonte
Else
	AjustaSX1()
	Pergunte("ICR010",.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
EndIF    

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 10/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport                                             
Local oSection1 
Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio de Comite Disciplinar"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir uma rela‡„o dos comites "
Local cDesc2 	:= OemToAnsi(STR0003) 	// "disciplinares responsaveis pela execucao e controle"
Local cDesc3    := OemToAnsi(STR0004) 	// "dos processos internos e submetidos a avalicao de riscos"

DEFINE REPORT oReport NAME "ICER010" TITLE cTitulo PARAMETER "ICR010" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2+cDesc3)
oReport:SetLandscape(.T.)

DEFINE SECTION oSection1 OF oReport TABLES "IC1" TITLE STR0011
DEFINE CELL NAME "cDESOBJ" OF oSection1	TITLE STR0013 SIZE 180 LINE BREAK //"Objetivo"

DEFINE SECTION oSection2 OF oSection1 	TITLE OemToAnsi(STR0011) TABLES "IC2","QAA" //"Comite"
DEFINE CELL NAME "cMAT"   OF oSection2 ALIAS "" TITLE TitSX3("IC2_MAT")[1]   SIZE TAMSX3("IC2_MAT")[1]
DEFINE CELL NAME "cNOME"  OF oSection2 ALIAS "" TITLE TitSX3("QAA_NOME")[1]  SIZE TAMSX3("QAA_NOME")[1]
DEFINE CELL NAME "cNIVEL" OF oSection2 ALIAS "" TITLE TitSX3("IC2_NIVEL")[1] SIZE TAMSX3("IC2_NIVEL")[1]
DEFINE CELL NAME "cEMAIL" OF oSection2 ALIAS "" TITLE TitSX3("QAA_EMAIL")[1] SIZE TAMSX3("QAA_EMAIL")[1]

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 10/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Comite Disciplinar 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport) 
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local aNivel    := ICEXCBOX("IC2_NIVEL")
Local cFiltro   := ""
Local lCabec    := .T.
Local nI
Local ctexto    := ""

MakeAdvplExpr("ICR010")
DbSelectArea("IC1")

cFiltro:= 'IC1_FILIAL=="'  +xFilial("IC1")+'" .And. '
cFiltro+= 'IC1_COMITE >= "'+mv_par01+'" .And. IC1_COMITE <= "'+mv_par02+'"'

oSection1:SetFilter(cFiltro)

While !oReport:Cancel() .And. IC1->(!Eof())

	DbSelectArea("IC2")
	DbSetOrder(1)
	If DbSeek(xFilial("IC2")+IC1->IC1_COMITE)    
		While !Eof() .and. IC2_FILIAL == xFilial("IC2") .and. IC2_COMITE == IC1->IC1_COMITE

			If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("IC2")))
				If !IC2->(&(oReport:Section(1):GetAdvplExp("IC2")))
					IC2->(dbSkip())
					Loop
				Endif
			EndIf

			QAA->(DbSeek(xFilial("QAA")+IC2->IC2_MAT))

			If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QAA")))
				If !QAA->(&(oReport:Section(1):GetAdvplExp("QAA")))
					IC2->(dbSkip())
					Loop
				Endif
			EndIf
		
			If lCabec
				oSection1:Init()
				oReport:SkipLine(2)
				oReport:ThinLine()
				oReport:PrintText(STR0011 +":"+ IC1->IC1_COMITE,oReport:Row(),025) //"Comite"
				oReport:SkipLine(1)	
				oReport:PrintText(STR0012 +":"+ IC1->IC1_DESCRI,oReport:Row(),025) //"Descricao"
				oReport:SkipLine(1)	
				ctexto:= MSMM(IC1->IC1_CODOBJ,180)
				oSection1:Cell("cDESOBJ"):SetValue(ctexto)				
				oSection1:PrintLine()
				oSection1:Finish()
				oReport:ThinLine()	
				lCabec:= .F.		       
			Endif
			
			oSection2:Init()
			oSection2:CELL("cMAT"):SetValue(IC2->IC2_MAT)
			oSection2:CELL("cNOME"):SetValue(QAA->QAA_NOME)
			oSection2:CELL("cNIVEL"):SetValue(IC2->IC2_NIVEL)
			oSection2:CELL("cEMAIL"):SetValue(QAA->QAA_EMAIL)

			oSection2:PrintLine()
	   
		    DbSelectArea("IC2")
		    DbSkip()	      
		   	
	      End
	Endif
	   
	IC1->(dbSkip())
	lCabec:= .T. 
	oSection2:Finish()
    oSection1:SetPageBreak(.T.)    

	//Legenda
	oReport:SkipLine(1)	
	oReport:PrintText(STR0018,oReport:Row(),025) 
	For nI := 1 To Len(aNivel)
		oReport:PrintText(aNivel[nI][1]+"-"+aNivel[nI][2],oReport:Row(),400) 
		oReport:SkipLine(1)	
	Next nI		

Enddo

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICER010R3³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Comite Disciplinar (SigaICE).                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICER010R3()

Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio de Comite Disciplinar"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir uma rela‡„o dos comites "
Local cDesc2 	:= OemToAnsi(STR0003) 	// "disciplinares responsaveis pela execucao e controle"
Local cDesc3    := OemToAnsi(STR0004) 	// "dos processos internos e submetidos a avalicao de riscos"
Local cString   := "IC1" 
Local wnrel     := "ICER010"
Local Tamanho	:= "M" // Define o Tamanho do relatorio

Private cPerg   := "ICR010"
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
//³ mv_par01	// Da Comite                                      ³
//³ mv_par02	// Ate Comite                                     ³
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

RptStatus({|lEnd| ICER010Imp(@lEnd,cTitulo,wnRel,tamanho)},cTitulo)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICER010Imp³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICER010Imp(ExpL1,ExpC1,ExpW1,ExpC2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ICER010Imp(lEnd,ctitulo,wnRel,tamanho)

Local cCabec1  := " "
Local cCabec2  := " "
//                 0        10        20        30        40        50        60        70        80        90         100
//                 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//                  |------------------------------------------------------------------------------------------------------|
//                  |  Comite    | Descricao                                                                               |  
//trace0            |------------|-----------------------------------------------------------------------------------------|
//                  |  XXXXXX    | XXX---------------------------------------------------------------------------------XXX |
//trace0            |------------|-----------------------------------------------------------------------------------------|
//                  | Objetivo   | XXX---------------------                                                                |                         |
//                  |            | XXX---------------------                                                                |
//trace0            |------------|-----------------------------------------------------------------------------------------|
//                  | Member     | Nome                                     | Nivel | E-mail                               |
//                  |------------|------------------------------------------|-------|--------------------------------------|
//                  | ########## | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX |   X   | josehlucasdasilva@click21.com.br     |
//                  |------------------------------------------------------------------------------------------------------|         
Local cbtxt    := Space(10)
Local nTipo	   := 0  
Local cBcont   := 0
Local cMemoObj := ""
Local nTotalLin := 0
Local nI := 0

Local cTrace0  := "|------------|-----------------------------------------------------------------------------------------------------------|"
Local cTrace1  := "|------------|------------------------------------------|-------|--------------------------------------------------------|"
Local cTrace2  := "|------------------------------------------------------------------------------------------------------------------------|"
Local aNivel   := ICEXCBOX("IC2_NIVEL")
Local lImpD    := .T.

Li       := 80
m_pag    := 1

DbSelectArea("IC1")
DbSetOrder(1)
DbSeek(xFilial("IC1")+mv_par01,.T.)

While !Eof() .and. IC1_FILIAL == xFilial("IC1") .and. IC1_COMITE <= mv_par02

	If lEnd
		Li++
		@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	Li := 80
	
	DbSelectArea("IC2")
	DbSetOrder(1)
	If DbSeek(xFilial("IC2")+IC1->IC1_COMITE)    
		While !Eof() .and. IC2_FILIAL == xFilial("IC2") .and.;
			IC2_COMITE == IC1->IC1_COMITE

			QAA->(DbSeek(xFilial("QAA")+IC2->IC2_MAT))
							
			If Li > 58 .And. lImpD

				cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
				
				Li++
				@ Li,001 PSAY cTrace2
				Li++
		        @ Li,001 PSAY "|  "+STR0011
		        @ Li,014 PSAY "| "+STR0012
		        @ Li,122 PSAY "|"		        
				Li++
		        @ Li,001 PSAY cTrace0
				Li++
		        @ Li,001 PSAY "|"
		        @ Li,003 PSAY IC1->IC1_COMITE		Picture PesqPict("IC1","IC1_COMITE")
		        @ Li,014 PSAY "|"
		        @ Li,016 PSAY IC1->IC1_DESCRI		Picture PesqPict("IC5","IC5_DESC")
		        @ Li,122 PSAY "|"		        	        
				Li++
		        @ Li,001 PSAY cTrace0
				Li++
		        @ Li,001 PSAY "| "+STR0013 
		        @ Li,014 PSAY "|"  
		        
                cMemoObj := MSMM(IC1->IC1_CODOBJ)
		        nTotalLin := MLCount(cMemoObj)
		        For nI := 1 To nTotalLin
		        	cDescriObj := MemoLine(cMemoObj,80,nI)
		        	If nI == 1                            
		        		If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						Endif
			        	@ Li,016 PSAY cDescriObj						
						@ Li,122 PSAY "|"
					Else
						Li++
		        		If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						Endif	
		        		@ Li,001 PSAY "|" 
				        @ Li,014 PSAY "|" 
				       	@ Li,016 PSAY cDescriObj
					    @ Li,122 PSAY "|"
					EndIf							        	        
				Next nI
				Li++        
    	   		If Li > 55
					cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
				Endif
		        @ Li,001 PSAY cTrace1
				Li++
	            @ Li,001 PSAY "|"
  				@ Li,003 PSAY STR0014		//Part.
    	        @ Li,014 PSAY "|"
    	        @ Li,016 PSAY STR0015		//Nome
	    	    @ Li,057 PSAY "|"
				@ Li,059 PSAY STR0016		//Nivel
	        	@ Li,065 PSAY "|"
	        	@ Li,067 PSAY STR0017		//E-Mail
		        @ Li,122 PSAY "|"
				Li++ 
		        @ Li,001 PSAY cTrace1
				Li++  
			EndIf	            

       		If Li > 58
				cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
			Endif
			lImpD := .F.
			@ Li,001 PSAY "|"
			@ Li,003 PSAY IC2->IC2_MAT				Picture PesqPict("IC2","IC2_MAT")
	        @ Li,014 PSAY "|"
	        @ Li,016 PSAY QAA->QAA_NOME				Picture PesqPict("QAA","QAA_NOME")
	        @ Li,057 PSAY "|"
	        @ Li,061 PSAY IC2->IC2_NIVEL			Picture "@!"
	        @ Li,065 PSAY "|"
	        @ Li,067 PSAY Subs(QAA->QAA_EMAIL,1,30)	Picture PesqPict("QAA","QAA_EMAIL")
	        @ Li,122 PSAY "|"
	        Li++    
       		If Li > 58
				cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
			Endif
        
	        DbSelectArea("IC2")
	        DbSkip()	      
	   End
	   @ Li,001 PSAY cTrace2
	   @ Li++
	   If Li > 58
			cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
	   Endif	   
	   @ Li,002 PSAY STR0018
	   For nI := 1 To Len(aNivel)
		   @Li,022 PSAY aNivel[nI][1]+"-"+aNivel[nI][2]
		   Li++
		   If Li > 58
				cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
		   Endif
	   Next nI		
	EndIf
	lImpD := .T.
	DbSelectArea("IC1")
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

Local cPerg := Padr("ICR010",10)

PutSx1(	"ICR010","01","Do Comite ?","¨Del Comite ?","From Gov. Body ?","mv_cha",;
		"C",6,0,0,"G","","","","","mv_par01","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo da comite que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todo, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del comite del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos, deje este",;
						"campo en blanco." },;
					{   "Imput the Governament Body code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR010","02","Ate Comite ?","¨Ate Comite ?","To Gov. Body ?","mv_chb",;
		"C",6,0,0,"G","","","","","mv_par02","","","","ZZZZZZ","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo da comite que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todo, preencher esse",;
						"campo com ZZZZZ." },;
					{ 	"Informe el codigo del comite del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos, llene este",;
						"campo con ZZZZZZ." },;
					{   "Imput the Governament Body code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "does fill a field witch ZZZZZZ." })

dbSelectArea("SX1")
dbSetOrder(1)

If dbSeek(cPerg+"01")
	If !("IC1" $ SX1->X1_F3)
		RecLock("SX1",.F.)
		SX1->X1_F3 := "IC1"
		MsUnlock()
	Endif
Endif

If dbSeek(cPerg+"02")
	If !("IC1" $ SX1->X1_F3)
		RecLock("SX1",.F.)
		SX1->X1_F3 := "IC1"
		MsUnlock()
	Endif
Endif

Return
