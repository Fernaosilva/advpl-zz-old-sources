#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.Ch"  
#Include "GPER740.Ch"  
#include "report.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPER740  ³ Autor ³ SSERVICE		        ³ Data ³ 11/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Grupo de Verbas		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GPER740()
Local	aArea 		:= GetArea()
Local oReport
Private cPerg  		:= "GPR740"    
Private aOrd		:= {OemToAnsi(STR0006),OemToAnsi(STR0007)}           
Private cFilVerb  	:="",cCodGrp	:= "",cCodVerb	:="",cDesVerb:=""
pergunte(cPerg,.F.) 
If FindFunction("TRepInUse") .And. TRepInUse()    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  
   oReport :=GPERTREP()//TREPORT
   oReport:PrintDialog()
Else
	GPERPAD()//RELEASE 3
Endif
RestArea( aArea )
Return    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPERTREP ³ Autor ³ SSERVICE		        ³ Data ³ 30/05/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estrtura do relatorio em TReport	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GPERTREP()
Local oReport
Local oSection1,oSection2
Local cTitulo	:=STR0001
Local cDesc1	:=OemToAnsi(STR0002) + OemToAnsi(STR0003) + OemToAnsi(STR0004)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE REPORT oReport NAME "GPER740" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R740Imp(oReport)} DESCRIPTION cDesc1 TOTAL IN COLUMN
   	oReport:SetPortrait(.T.)//Impressao Retrato
   	//oReport:DisableOrientation()//Desabilita a mudanca de impressao
   	//-------------------------------------------------------------------------------------------------------
	// oSection1 = usado para montar o cabeçalho do relatorio
	//-------------------------------------------------------------------------------------------------------
	DEFINE SECTION oSection1 OF oReport TITLE OemToAnsi(STR0005) ORDERS aOrd TABLE "RGF" TOTAL IN COLUMN
		//oSection1:SetLineStyle()	// Impressao da descricao e conteudo do campo na mesma linha      
		DEFINE CELL NAME "cCodGrp" 		OF oSection1 TITLE STR0006 SIZE 14 ALIGN LEFT
		DEFINE CELL NAME "cDesGrp" 		OF oSection1 TITLE STR0007 SIZE 50 ALIGN LEFT
		
		TRPosition():New(oSection1,"RGF",1,{||(cAliasQry)->FILIAL+(cAliasQry)->CODGRP})
	//----------------------------------------------------------------------------------------------------
	// oSection2 = usado para fazer a segunda quebra no relatorio
	//----------------------------------------------------------------------------------------------------
	DEFINE SECTION oSection2 OF oReport TITLE OemToAnsi(STR0008) ORDERS aOrd TABLE "SRV" TOTAL IN COLUMN     
 
		DEFINE CELL NAME "cCodVer"		OF oSection2 	TITLE OemToAnsi(STR0009)	 SIZE 14 ALIGN LEFT
		DEFINE CELL NAME "cDesVer"   	OF oSection2 	TITLE OemToAnsi(STR0010)     SIZE 20 ALIGN LEFT	
		DEFINE CELL NAME "nValor" 		OF oSection2 	TITLE OemToAnsi(STR0011)	 SIZE 14 ALIGN RIGHT   PICTURE "@E 999,999,999.99"
		TRPosition():New(oSection2,"SRV",1,{||XFILIAL("SRV")+cCodVerb})//Filial da Verba+Codigo da Verba	
		
Return oReport
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R740Imp   ºAutor  ³SSERVICE            º Data ³  12/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do Detalhe do Relatorio Grupo de Verba em TREPORT º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R740Imp(oReport)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Declaracao de variaveis                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oBreakVal
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(2)
Local nOrdem	:= oSection1:GetOrder()
Local nValVer	:= 0                                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estes DEFINE tem a finalidade de fazer a soma das colunas (SUM)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FUNCTION FROM oSection2:Cell("nValor"	)	FUNCTION SUM   BREAK oBreakVal PICTURE "@E 999,999,999.99"//NO END SECTION//NO END REPORT  // [No End Report] -  nao faz a impressao no final geral do relatgorio.

cAliasQry:=MontInf(nOrdem)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da impressao do fluxo do relatório ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:SetMeter(100)
	
DbSelectArea(cAliasQry)
(cAliasQry)->(dbGotop())  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Iniciando a oSection 1 com o Init()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do While (cAliasQry)->(!EOF() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua Processamento                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	oReport:IncMeter()
	If oReport:Cancel()
		Exit
	EndIf     
	 
    
		oSection1:Init()          
		cCodGrp	:=(cAliasQry)->CODGRP//Grupo de Verba  
		cDesGrp :=IIF(EMPTY((cAliasQry)->DESGRP),STR0012,(cAliasQry)->DESGRP)
	    oSection1:Cell("cCodGrp"	):SetBlock({||cCodGrp})
		oSection1:Cell("cDesGrp"   	):SetBlock({||cDesGrp})
		oSection1:PrintLine()   
		oSection2:Init()                                         
		//=====================================================================
		//Impressao da Verba - Executa enquanto for a mesma verba
		//=====================================================================
		Do While (cAliasQry)->(!Eof()) .And. cCodGrp==(cAliasQry)->CODGRP
			cFilVerb:=(cAliasQry)->FILIAL
			cCodVerb:=(cAliasQry)->CODVER 
			cDesVerb:=(cAliasQry)->DESVER
			nValVer	:=0                                   
			oSection2:Cell("cCodVer"):SetBlock({|| cCodVerb	})//Codigo da Verba
			oSection2:Cell("cDesVer"):SetBlock({|| cDesVerb	})//Descricao da Verba
			//=================================================================              
			//Somarizacao da Verba                                             
			//=================================================================
			Do While (cAliasQry)->(!Eof()) .And. cCodVerb==(cAliasQry)->CODVER
				nValVer	+=(cAliasQry)->VALOR
				cCodVerb:=(cAliasQry)->CODVER			
				(cAliasQry)->(dbSkip())
			End        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao dos Valores                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSection2:Cell("nValor"	):SetBlock({|| nValVer				})
			oSection2:PrintLine()
		End
		oSection2:Finish()
		oSection1:Finish()
End
Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPERPAD()³ Autor ³ SSERVICE		        ³ Data ³ 30/05/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Grupo de Verbas		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GPERPAD()

Local wnrel                  
Private cString := ""
Private Limite  := 80
Private Titulo  := OemToAnsi(STR0001)
Private cDesc1   :=OemToAnsi(STR0002)
Private cDesc2   :=OemToAnsi(STR0003)
Private cDesc3   :=OemToAnsi(STR0004)
Private tamanho  := "P"
Private aReturn  := {STR0013, 1,STR0014, 1, 1, 1, "",1 }//ZEBRADO#ADMINISTRACAO 
Private nomeprog := "GPER740"
Private nLastKey := 0
Private cAlias   := ""                                     

m_pag := 01
wnrel := "GPER740"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("GPR740",.F.)
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)
If nLastKey = 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	dbClearFilter()
	Return
Endif
nOrdem     := aReturn[8]
cAliasQry:=MontInf(nOrdem)

DbSelectArea(cAliasQry)                                        
(cAliasQry)->(dbGoTop())
If (cAliasQry)->(!Eof())
	RptStatus({|lEnd| GrpVerImp(@lEnd,wnRel,cString)})
Else
	MsgAlert(STR0015,STR0016)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GrpVerImp ³ Autor ³ SSERVICE              ³ Data ³ 31.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ layout do Relatorio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Portugal                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrpVerImp(lEnd,WnRel,cString)

Local lImprimiu := .F.
Local Li 		:= 80 
Local nBCont	:= 1                         

cCabec1:=""
cCabec2:=""
li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,15)


DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())
nGerVal:=0
Do While (cAliasQry)->(!Eof())
	//=================================================================== 		
	li++
	@ li,000 PSAY __PrtThinLine() 
	li++  
	@ li,000 PSAY STR0006
	@ li,020 PSAY STR0007 
	li++
	@ li,000 PSAY __PrtThinLine() 
	li++  
	cCodGrp:=(cAliasQry)->CODGRP     
	cDesGRP:=IIF(EMPTY((cAliasQry)->DESGRP),STR0012,(cAliasQry)->DESGRP)
	nTotVal:=0              
	@ li,000 PSAY cCodGRP
	@ li,020 PSAY cDesGRP         
	li++    
	@ li,000 PSAY "|"
	@ li,001 PSAY Replicate("-",78)
	@ li,080 PSAY "|"
	li++
	@ li,000 PSAY "|"+STR0009       
	@ li,019 PSAY "|"           	
	@ li,020 PSAY STR0010
	@ li,059 PSAY "|"           	
	@ li,060 PSAY STR0011
	@ li,080 PSAY "|"
	li++             
	@ li,000 PSAY "|"           
	@ li,001 PSAY Replicate("-",18)	 
	@ li,019 PSAY "|"           	
	@ li,020 PSAY Replicate("-",38)
	@ li,059 PSAY "|"           	
	@ li,060 PSAY Replicate("-",19)
	@ li,080 PSAY "|"
	Do While (cAliasQry)->(!Eof()) .And. cCodGrp==(cAliasQry)->CODGRP
		cCodVer:=(cAliasQry)->CODVER
		cDesVer:=IIF(EMPTY((cAliasQry)->DESVER),STR0012,(cAliasQry)->DESVER)
		li++
		@ li,000 PSAY "|"+cCodVer
		@ li,019 PSAY "|"
		@ li,020 PSAY Substr(cDesVer,1,36)   
		@ li,059 PSAY "|"
		nValVer:=0
		Do While (cAliasQry)->(!Eof()) .And. cCodVer==(cAliasQry)->CODVER
			nValVer	+=(cAliasQry)->VALOR
			cCodVerb:=(cAliasQry)->CODVER			
			(cAliasQry)->(dbSkip())
		End
		@ li,060 PSAY nValVer		Picture "@E 99,999,999.99"			
		@ li,080 PSAY "|"		
		nTotVal+=nValVer
		If lEnd
			@PROW()+1,001 PSAY STR0017
			Exit
		EndIf
			
		If li>=60 
			li++
			@ li,000 PSAY STR0018
			li++
			li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,15)
			li++	 
		Endif       
	End  
		li++             
	@ li,000 PSAY "|"           
	@ li,001 PSAY Replicate("-",18)	 
	@ li,019 PSAY "|"           	
	@ li,020 PSAY Replicate("-",38)
	@ li,059 PSAY "|"           	
	@ li,060 PSAY Replicate("-",19)
	@ li,080 PSAY "|"
	li++                          
	@ li,000 PSAY Replicate("=",80)
	li++	
	@ li,046 PSAY STR0019+":"
	@ li,060 PSAY nTotVal 		Picture "@E 99,999,999.99"	
	li++     
	@ li,000 PSAY Replicate("=",80)
	nGerVal+=nTotVal   
	
End
li++
@ li,000 PSAY __PrtThinLine()
li++
@ li,046 PSAY STR0020+":"
@ li,060 PSAY nGerVal 		Picture "@E 99,999,999.99"
lImprimiu := .T. 
li++

If lImprimiu
	Roda(nbCont,"",Tamanho)
EndIf

If ( aReturn[5] = 1 )
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MontInf   ³ Autor ³ SSERVICE              ³ Data ³ 31.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Informacoes do Relatorio                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Portugal                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontInf(nOrdem)
Local aCpo		:={}
Local cIndex 	:= "",cKey   :=""        
Local cOrdem 	:= ""

#IFDEF TOP
	If nOrdem==1
		cOrdem:="%RGF_CODIGO%"
	ElseIf nOrdem==2
		cOrdem:="%RGF_DESCRI%"
	Endif     

	cAliasQry 	:= GetNextAlias()

	BeginSql Alias cAliasQry
	//==============================================================================================================
	//GRUPO DE VERBA 
	//==============================================================================================================	SELECT RGF_FILIAL FILIAL,RGF_CODIGO CODGRP,RGF_DESCRI DESGRP,
	SELECT RGF_FILIAL FILIAL,RGF_CODIGO CODGRP,RGF_DESCRI DESGRP,
	RV_COD   CODVER , RV_DESC DESVER, RC_PERIODO PERIODO , RC_VALOR VALOR
	FROM %table:SRV% SRV
	LEFT JOIN %table:RGF% RGF ON
	RGF_CODIGO=RV_CODGRU
	AND RGF.RGF_FILIAL=%exp:xFilial("RGF")%	
	AND RGF.%NotDel%
	INNER JOIN  %table:SRC% SRC ON
	RV_COD=RC_PD
	AND SRC.RC_FILIAL=%exp:xFilial("SRC")%	
	AND RC_PERIODO=%exp:UPPER(MV_PAR03)%
	AND RC_PROCES=%exp:UPPER(MV_PAR04)%	
	AND SRC.%NotDel%
	WHERE SRV.%NotDel%           
	AND SRV.RV_FILIAL=%exp:xFilial("SRV")%	
    AND SRV.RV_CODGRU BETWEEN %exp:UPPER(MV_PAR01)% AND %exp:UPPER(MV_PAR02)%
	//=================================
	UNION                            
	//=================================
	SELECT RGF_FILIAL FILIAL,RGF_CODIGO CODGRP,RGF_DESCRI DESGRP,
	RV_COD  CODVER , RV_DESC DESVER, RD_PERIODO PERIODO , RD_VALOR VALOR
	FROM %table:SRV% SRV
	LEFT JOIN %table:RGF% RGF ON
	RGF_CODIGO=RV_CODGRU  
	AND RGF.RGF_FILIAL=%exp:xFilial("RGF")%		
	AND RGF.%NotDel%
	INNER JOIN  %table:SRD% SRD ON
	RV_COD=RD_PD                        
	AND RD_PERIODO=%exp:UPPER(MV_PAR03)%
	AND RD_PROCES=%exp:UPPER(MV_PAR04)%
	AND SRD.%NotDel% 
	WHERE SRV.%NotDel%                 
	AND SRV.RV_FILIAL=%exp:xFilial("SRV")%	
	AND SRV.RV_CODGRU BETWEEN %exp:UPPER(MV_PAR01)% AND %exp:UPPER(MV_PAR02)%
    ORDER BY %exp:cOrdem%
	EndSql

#ELSE  

	//==============================================================================================================
	//Montagem da Estrutura da Tabela Temporaria TRB
	//==============================================================================================================
	aCpo := {}
	AADD(aCpo,{"FILIAL"   	,"C",02,0})
	AADD(aCpo,{"CODGRP"   	,"C",06,0})
	AADD(aCpo,{"DESGRP"   	,"C",50,0})
	AADD(aCpo,{"CODVER"	    ,"C",03,0})
	AADD(aCpo,{"DESVER"	    ,"C",20,0})
	AADD(aCpo,{"PERIODO"    ,"C",06,0})
	AADD(aCpo,{"VALOR"    	,"N",14,2})

	If Select("TRB")>0
		DbSelectArea("TRB")
		TRB->(DbCloseArea())
	Endif
	
	cTRB   := CriaTrab(aCpo,.T.)
	DbUseArea(.T.,,cTRB,"TRB",.T.,.F.)
	
	cIndex   := CriaTrab(Nil,.F.)

	If nOrdem==1
		cKey:="CODGRP"
	ElseIf nOrdem==2
		cKey:="DESGRP"
	Endif

	IndRegua("TRB",cIndex,cKey,,,"Selecionando Registros:" + "  TRB")
	//==============================================================================	
	//Cadastro de Verbas
	//==============================================================================
	DbSelectArea("SRV")	
	SRV->(DbSetOrder(RetOrder("SRV","RV_FILIAL+RV_CODGRU+RV_COD")))
	SRV->(DbGoTop())
	If DbSeek(xFilial("SRV")+MV_PAR01)  
		Do While SRV->(!Eof()) .And. (SRV->RV_CODGRU>=MV_PAR01 .And. SRV->RV_CODGRU<=MV_PAR02)
			//==============================================================================	
			//Movimentos Mensais                                                           
			//==============================================================================
			DbSelectArea("SRC")
			SRC->(DbSetOrder(RetOrder("SRC","RC_FILIAL+RC_PROCES+RC_PERIODO")))
			SRC->(DbGoTop())      
			If DbSeek(xFilial("SRC")+MV_PAR04+MV_PAR03)
				Do While SRC->(!EOF()) .And. (Alltrim(SRC->RC_PROCES)+Alltrim(SRC->RC_PERIODO)==Alltrim(MV_PAR04)+Alltrim(MV_PAR03))   
					If SRC->RC_PD==SRV->RV_COD
						//==============================================================================	
						//Grupo de Verba
						//==============================================================================
						DbSelectArea("RGF")	
						RGF->(DbSetOrder(RetOrder("RGF","RGF_FILIAL+RGF_CODIGO")))
						RGF->(DbGoTop()) 
						If Dbseek(xFilial("RGF")+SRV->RV_CODGRU)
							cCodGrupo:=RGF->RGF_CODIGO
							cDesGrupo:=RGF->RGF_DESCRI				           
						Else
							cCodGrupo:=Space(06)
							cDesGrupo:=Space(20)				           
						Endif  
						Begin Transaction
						RecLock("TRB",.T.)
                        TRB->FILIAL	:=SRC->RC_FILIAL
						TRB->CODGRP	:=cCodGrupo
						TRB->DESGRP	:=cDesGrupo
						TRB->CODVER	:=SRC->RC_PD
						TRB->DESVER	:=SRV->RV_DESC
						TRB->PERIODO:=SRC->RC_PERIODO
						TRB->VALOR	:=SRC->RC_VALOR
						TRB->(MsUnlock())
						End Transaction 
					Endif
					SRC->(DbSkip())
				End
				//==============================================================================	
				//Historico de Movimentos                                                          
				//==============================================================================
				DbSelectArea("SRD")
				SRD->(DbSetOrder(RetOrder("SRD","RD_FILIAL+RD_PROCES+RD_PERIODO")))
				SRD->(DbGoTop())      
				If DbSeek(xFilial("SRD")+MV_PAR04+MV_PAR03)
					Do While SRD->(!EOF()) .And.(Alltrim(SRC->RC_PROCES)+Alltrim(SRC->RC_PERIODO)==Alltrim(MV_PAR04)+Alltrim(MV_PAR03))      
					If SRD->RD_PD==SRV->RV_COD
						//==============================================================================	
						//Grupo de Verba
						//==============================================================================
						DbSelectArea("RGF")	
						RGF->(DbSetOrder(RetOrder("RGF","RGF_FILIAL+RGF_CODIGO")))
						RGF->(DbGoTop()) 
						If Dbseek(xFilial("RGF")+SRV->RV_CODGRU)
							cCodGrupo:=RGF->RGF_CODIGO
							cDesGrupo:=RGF->RGF_DESCRI				           
						Else
							cCodGrupo:=Space(06)
							cDesGrupo:=Space(20)		           
						Endif  
						Begin Transaction
						RecLock("TRB",.T.)
                       	TRB->FILIAL	:=SRD->RD_FILIAL
						TRB->CODGRP	:=cCodGrupo
						TRB->DESGRP	:=cDesGrupo
						TRB->CODVER	:=SRD->RD_PD
						TRB->DESVER	:=SRV->RV_DESC
						TRB->PERIODO:=SRD->RD_PERIODO
						TRB->VALOR	:=SRD->RD_VALOR
						TRB->(MsUnlock())
						End Transaction 
					Endif
					SRD->(DbSkip())
					End
				Endif				
			Endif    
			SRV->(DbSkip())
		End
	Endif	
	cAliasQry:="TRB"
#ENDIF

Return cAliasQry