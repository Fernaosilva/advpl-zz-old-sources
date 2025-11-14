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

Pergunte("ICR010",.F.) 
oReport := ReportDef()
oReport:PrintDialog()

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
