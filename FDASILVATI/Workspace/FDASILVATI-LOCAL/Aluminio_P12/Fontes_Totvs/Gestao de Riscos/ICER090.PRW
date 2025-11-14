#INCLUDE "ICER090.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICER090   ºAutor  ³Leandro Sabino      º Data ³  28/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Pesquisas (SigaICE).                          º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function ICER090()
Local oReport

If !FindFunction("TRepInUse") .Or. !TRepInUse()
	Return ICER090R3()	// Executa versão anterior do fonte
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executar AjustaSX1 para criar perguntas...                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AjustaSX1()

	Pergunte("ICR090",.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
EndIF                    

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 28/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport                                             
Local oSection1, oSection2,oSection3,oSection4,oSection5, oSection6
Local cTitulo   := OemToAnsi(STR0001) 	// "Follow-Up"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ira                  imprimir o acompanhamento de todo o processo"
Local cDesc2 	:= OemToAnsi(STR0003) 	// "desde a pesquisa ate o plano de acao dos processos internos mais"
Local cDesc3    := OemToAnsi(STR0004) 	// "os respectivos eventos potencias de risco."

DEFINE REPORT oReport NAME "ICER090" TITLE cTitulo PARAMETER "ICR090" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2+cDesc3)
oReport:SetLandscape(.T.)

DEFINE SECTION oSection1 OF oReport TABLES "IC5"
DEFINE CELL NAME "IC5_CODPQ" OF oSection1 ALIAS "IC5" 
DEFINE CELL NAME "IC5_DESC"  OF oSection1 ALIAS "IC5" 

DEFINE SECTION oSection2 OF oSection1 TABLES "IC6"
DEFINE CELL NAME "IC6_CODQT" OF oSection2 ALIAS "IC6" TITLE  STR0012 PICTURE PesqPict("IC6","IC6_CODQT") SIZE (TamSx3("IC6_CODQT")[1]) //Processo
DEFINE CELL NAME "IC6_DESC"  OF oSection2 ALIAS "IC6" 

DEFINE SECTION oSection3 OF oSection2 TABLES "IC4"
DEFINE CELL NAME "IC4_PROCES" OF oSection3 ALIAS "IC4" TITLE  TitSx3("IC4_PROCES")[1] PICTURE PesqPict("IC4","IC4_PROCES") SIZE (TamSx3("IC4_PROCES")[1]) 
DEFINE CELL NAME "IC4_DESCRI" OF oSection3 ALIAS "IC4" 
DEFINE CELL NAME "cDESCRI" OF oSection3 ALIAS "IC4" TITLE  STR0014 SIZE (TamSx3("IC4_DESCRI")[1]) BLOCK{||IIF(IC4->IC4_PERGS=="1",STR0016,STR0017)}//Sim###Nao
DEFINE CELL NAME "cDESCRI" OF oSection3 ALIAS "IC4" TITLE  STR0015 SIZE (TamSx3("QMZ_DTSAID")[1]) BLOCK{||IF(IC4->IC4_FLUXOS=="1",STR0016,STR0017)}//Sim###Nao
DEFINE CELL NAME "cDESCRI" OF oSection3 ALIAS "IC4" TITLE  STR0019 SIZE (TamSx3("QMZ_DTSAID")[1]) BLOCK{||If(IC4->IC4_FLUXOS=="1".AND.!EMPTY(IC4->IC4_NOMDOC),LEFT(Alltrim(IC4->IC4_NOMDOC),25)," ")}

DEFINE SECTION oSection4 OF oSection3 TABLES "IC6"
DEFINE CELL NAME "cCODPQ" OF oSection4 ALIAS "IC6" TITLE  STR0018 BLOCK{||MSMM(IC4->IC4_CODOBJ)}
                                                                    
DEFINE SECTION oSection5 OF oSection4 TABLES "ICI"
DEFINE CELL NAME "ICI_RISCO" OF oSection5 ALIAS "ICI" TITLE  STR0023 //Risco
DEFINE CELL NAME "ICI_DESC"  OF oSection5 ALIAS "ICI" TITLE  STR0024 SIZE 39 //Descricao do Risco
DEFINE CELL NAME "ICI_RISCO" OF oSection5 ALIAS "ICI" TITLE  STR0025 SIZE 62 //Risco Referencia 

DEFINE SECTION oSection6 OF oSection5 TABLES "ICI"
DEFINE CELL NAME "cREV"    OF oSection6 ALIAS "ICI" TITLE  TitSx3("ICN_REV")[1]   SIZE (TamSx3("ICN_REV")[1])

DEFINE CELL NAME "cDTREV"  OF oSection6 ALIAS "ICI" TITLE  TitSx3("ICN_DTREV")[1] SIZE (TamSx3("ICN_DTREV")[1])
DEFINE CELL NAME "cNOME"   OF oSection6 ALIAS "ICI" TITLE  TitSx3("QAA_NOME")[1]  SIZE (TamSx3("QAA_NOME")[1])

DEFINE CELL NAME "cREGIST" OF oSection6 ALIAS "ICI" TITLE  STR0032 //Registrada
DEFINE CELL NAME "cMAT"    OF oSection6 ALIAS "ICI" TITLE  STR0032 //Responsavel
DEFINE CELL NAME "cCODACA" OF oSection6 ALIAS "ICI" TITLE  STR0033 // ID: R/P

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 28/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Follow-up						 						  ³±±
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
Local oSection1   := oReport:Section(1)
Local oSection2   := oReport:Section(1):Section(1)
Local oSection3   := oReport:Section(1):Section(1):Section(1)
Local oSection4   := oReport:Section(1):Section(1):Section(1):Section(1)
Local oSection5   := oReport:Section(1):Section(1):Section(1):Section(1):Section(1) 
Local oSection6   := oReport:Section(1):Section(1):Section(1):Section(1):Section(1):Section(1)

Local lIntegraQNC := GetNewPar("MV_ICEXQNC","2")=="1"
Local aGestao     := { STR0020,STR0021,STR0022}
Local lCabec      := .T.

MakeAdvplExpr(oReport:uParam)	

DbSelectArea("IC5")
DbSetOrder(1)
DbSeek(xFilial("IC5")+mv_par01,.T.)

While !Eof() .and. IC5_FILIAL == xFilial("IC5") .and. IC5_CODPQ <= mv_par02
	DbSelectArea("IC6")
	DbSetOrder(1)
	DbSeek(xFilial("IC6")+IC5->IC5_CODPQ)

	While !Eof() .and. IC6_FILIAL == xFilial("IC6") .and. IC6_CODPQ == IC5->IC5_CODPQ 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considerar os Questionarios conforme perguntas....	           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	If IC6->IC6_CODQT < mv_par03 .OR. IC6->IC6_CODQT > mv_par04
			DbSelectArea("IC6")
			DbSkip()
		EndIf
		
   		DbSelectArea("IC4")
		DbSetOrder(1)
		DbSeek(xFilial("IC4")+IC6->IC6_CODQT)

		While !Eof() .and. IC4_FILIAL == xFilial("IC4") .and. IC4_CODQT == IC6->IC6_CODQT

		   	If IC4->IC4_PROCES < mv_par05 .OR. IC4->IC4_PROCES > mv_par06
				DbSelectArea("IC4")
				DbSkip()
			EndIf

			cSindex := IC5->IC5_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES
			
			DbSelectArea("ICH")
			DbSetOrder(2)
			If DbSeek(xFilial("ICH")+cSindex)
                
				While !Eof() .and. ICH_FILIAL == xFilial("ICH") .and. ICH_CODPQ == IC5->IC5_CODPQ .and.;
							   	   ICH_CODQT == IC6->IC6_CODQT .and. ICH_PROCES == IC4->IC4_PROCES				
					
					If lCabec 
						oSection1:Init()//Pesquisa
						oSection2:Init()//Processo
						oSection3:Init()//Sub-Processo
						oSection4:Init()//Objetivo
							
						oSection1:PrintLine()
						oSection2:PrintLine()
						oSection3:PrintLine()
						oSection4:PrintLine()
						lCabec := .F.
										
						oReport:PrintText(" ___________________________",oReport:Row(),025) 
						oReport:SkipLine(1)	
						oReport:PrintText("/ "+aGestao[Val(IC5->IC5_GESTAO)],oReport:Row(),025) 
						oReport:PrintText("\__________________________________________________________________________________" ,oReport:Row(),025) 
						oReport:SkipLine(1)			
						
					Endif
							
					DbSelectArea("ICI")
					DbSetOrder(1)
					DbSeek(xFilial("ICI")+ICH->ICH_EVENTO)

					While ICI->(!Eof()) .and. ICI->ICI_FILIAL == xFilial("ICI") .and. ICI->ICI_EVENTO == ICH->ICH_EVENTO

    					oSection5:Init()
						oSection5:PrintLine()
			
						oReport:SkipLine(1) 
						oReport:PrintText(STR0026,oReport:Row(),0850) //PLANO DE ACAO
						oReport:SkipLine(1)	

                        oReport:PrintText(STR0027+": "+ICI->ICI_RISCO+"  "+STR0028+IIF(!Empty(ICI->ICI_CODACA),LEFT(ICI->ICI_CODACA,64)," "),oReport:Row(),025) //"Risco"##PLANO DE  ACAO/FNC"
						oReport:SkipLine(1)	
 
						DbSelectArea("ICM")	
						ICM->(DbSetOrder(1))
						ICM->(DbSeek(xFilial("ICM")+ICI->ICI_CODACA))	

						
						If !lIntegraQNC 
                            DbSelectArea("QAA")
							QAA->(DbSetOrder(1))
							QAA->(DbSeek(xFilial("QAA")+ICM->ICM_MAT))
				   			 						
				   			oReport:PrintText(STR0029+": "+QAA->QAA_NOME,oReport:Row(),025)//Responsavel
							oReport:SkipLine(1)		
							oReport:PrintText(STR0030+": "+STR0031+"             "+STR0033,oReport:Row(),025)//Revisao##Registrada##ID.QNC 
				    		oReport:SkipLine(1)	

							DbSelectArea("ICN")
							ICN->(DbSetOrder(1))
							ICN->(DbSeek(xFilial("ICN")+ICM->ICM_CODIGO))
							
							oSection6:Init()
							
							While !Eof() .AND. ICN_FILIAL == xFilial("ICN") .AND.ICN_CODIGO == ICM->ICM_CODIGO

								QAA->(DbSetOrder(1))
								QAA->(DbSeek(xFilial("QAA")+ICN->ICN_MAT))    								
	                                                       
								oSection6:Cell("cREV"):SetValue(ICN->ICN_REV)
								oSection6:Cell("cREV"):Show()

								oSection6:Cell("cDTREV"):SetValue(ICN->ICN_DTREV)
								oSection6:Cell("cDTREV"):Show()

								oSection6:Cell("cNOME"):SetValue(QAA->QAA_NOME)
								oSection6:Cell("cNOME"):Show()

								oSection6:Cell("cREGIST"):Hide()
								oSection6:Cell("cREGIST"):HideHeader()
								
								oSection6:Cell("cMAT"):Hide()         
								oSection6:Cell("cMAT"):HideHeader()
								
								oSection6:Cell("cCODACA"):Hide()					
								oSection6:Cell("cCODACA"):HideHeader()
								
							    oSection6:PrintLine()
							    oSection6:Finish()                             
								DbSkip()
					    	End    
					    Else
							DbSelectArea("QI2")
							QI2->(DbSetOrder(5))
							QI2->(DbSeek(xFilial("ICM")+ICI->ICI_CODACA))
	
							oReport:PrintText(STR0028+" "+QI2->QI2_DESCR,oReport:Row(),025) //PLANO DE  ACAO/FNC"
							oReport:SkipLine(1)	

							DbSelectArea("QAA")
	                        QAA->(DbSetOrder(1))
							QAA->(DbSeek(xFilial("QAA")+QI2->QI2_MATRES))			   			
			
							oReport:PrintText(STR0029+" "+QAA->QAA_NOME,oReport:Row(),025) //Responsavel
							oReport:SkipLine(1)	
				    		
							oSection6:Init()                           

							DbSelectArea("QI2")
							QI2->(DbSetOrder(5))
							QI2->(DbSeek(xFilial("QI2")+ICM->ICM_CODIGO))
							
							While QI2->(!Eof()) .AND. QI2->QI2_FILIAL == xFilial("QI2") .AND. QI2->QI2_FNC == ICM->ICM_CODIGO

								oSection6:Cell("cREV"):SetValue(ICN->ICN_REV)
								oSection6:Cell("cREV"):Show()
								
								oSection6:Cell("cDTREV"):Hide()
								oSection6:Cell("cDTREV"):HideHeader()
								
								oSection6:Cell("cNOME"):Hide()
								oSection6:Cell("cNOME"):HideHeader()
								
								oSection6:Cell("cREGIST"):SetValue(QI2->QI2_REGIST)
								oSection6:Cell("cREGIST"):Show()
								
								oSection6:Cell("cMAT"):SetValue(QAA->QAA_MAT) 
								oSection6:Cell("cMAT"):Show()
								
								oSection6:Cell("cCODACA"):SetValue(QI2->QI2_CODACA)
								oSection6:Cell("cCODACA"):Show()
								
								oSection6:PrintLine()
  
					  	  	    DbSkip()
					    	End   		    
					    EndIf	   	
            
					    DbSelectArea("ICI")
	        			DbSkip() 
	        				      
	        			oSection5:Finish()
	        			
	   				End
		        	DbSelectArea("ICH")
		        	DbSkip() 
		        	lCabec := .T.	      
	    	    End  
	  		Endif
        	DbSelectArea("IC4")
	    	DbSkip()	      
		End
    	DbSelectArea("IC6")
	    DbSkip()	      
	End	     
	DbSelectArea("IC5")
    DbSkip()	      
End	     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICER090R3³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Follow-up (SigaICE).  			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICER090R3()

Local cTitulo   := OemToAnsi(STR0001) 	// "Follow-Up"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ira  imprimir o acompanhamento de todo o processo"
Local cDesc2 	:= OemToAnsi(STR0003) 	// "desde a pesquisa ate o plano de acao dos processos internos mais"
Local cDesc3    := OemToAnsi(STR0004) 	// "os respectivos eventos potencias de risco."
Local cString   := "ICH" 
Local wnrel     := "ICER090"
Local Tamanho   := "M" // Define o Tamanho do relatorio

Private cPerg   := "ICR090"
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

wnrel :=AllTrim(SetPrint(cString,wnrel,cPerg,ctitulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho))

If nLastKey == 27
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| ICER090Imp(@lEnd,cTitulo,wnRel,tamanho)},cTitulo)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICER090Imp³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICER090Imp(ExpL1,ExpC1,ExpW1,ExpC2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ICER090Imp(lEnd,ctitulo,wnRel,tamanho)

Local cCabec1  := ""
Local cCabec2  := ""
Local cbtxt    := Space(10)
Local nTipo	   := 0
Local cBcont   := 0
Local aGestao := { STR0020,STR0021,STR0022}
Local cMemoObj := ""
Local cDescricao := ""
Local nI := 0
Local nTotalLin := 0
Local ctrace0   := "|"+Replicate("-",130)+"|"
Local ctrace1   := "|--------------|"+Replicate("-",115)+"|"
Local lIntegraQNC := GetNewPar("MV_ICEXQNC","2")=="1"

Li       := 80
m_pag    := 1

DbSelectArea("IC5")
DbSetOrder(1)
DbSeek(xFilial("IC5")+mv_par01,.T.)

While !Eof() .and. IC5_FILIAL == xFilial("IC5") .and. IC5_CODPQ <= mv_par02

	If lEnd
		@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf  

	DbSelectArea("IC6")
	DbSetOrder(1)
	DbSeek(xFilial("IC6")+IC5->IC5_CODPQ)

	While !Eof() .and. IC6_FILIAL == xFilial("IC6") .and. IC6_CODPQ == IC5->IC5_CODPQ 

		If lEnd
			@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
			Exit
		EndIf  

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considerar os Questionarios conforme perguntas....	           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	If IC6->IC6_CODQT < mv_par03 .OR. IC6->IC6_CODQT > mv_par04
			DbSelectArea("IC6")
			DbSkip()
		EndIf
		
   		DbSelectArea("IC4")
		DbSetOrder(1)
		DbSeek(xFilial("IC4")+IC6->IC6_CODQT)

		While !Eof() .and. IC4_FILIAL == xFilial("IC4") .and. IC4_CODQT == IC6->IC6_CODQT

		   	If IC4->IC4_PROCES < mv_par05 .OR. IC4->IC4_PROCES > mv_par06
					DbSelectArea("IC4")
					DbSkip()
			EndIf

			If lEnd
				@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
				Exit
			EndIf  
		
			Li := 80
                        
			cSindex := IC5->IC5_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES
			
			DbSelectArea("ICH")
			DbSetOrder(2)
			If DbSeek(xFilial("ICH")+cSindex)

				While !Eof() .and. ICH_FILIAL == xFilial("ICH") .and. ICH_CODPQ == IC5->IC5_CODPQ .and.;
										  ICH_CODQT == IC6->IC6_CODQT .and. ICH_PROCES == IC4->IC4_PROCES

					If Li > 58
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
						@ Li,002 PSAY STR0012		//"Processo"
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
					@ Li,002 PSAY STR0013		//"Sub-Processo"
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
	        		@ Li,104 PSAY If(IC4->IC4_FLUXOS=="1".AND.!EMPTY(IC4->IC4_NOMDOC),LEFT(Alltrim(IC4->IC4_NOMDOC),25)," ")			//Nome do Fluxo 
					@ Li,131 PSAY "|"
					Li++            
  	        		@ Li,000 PSAY cTrace0
					Li++
					@ Li,000 PSAY "|"
					@ Li,002 PSAY STR0018		//Objetivo
					@ Li,015 PSAY "|"
			
	        		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pegar e imprimir campo Memo (Descricao).                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	       
				    cMemoObj := MSMM(IC4->IC4_CODOBJ)
					If Empty(cMemoObj)
						@ Li,131 PSAY " |"
						Li++
					EndIf	
					nTotalLin := MLCount(cMemoObj)
					For nI := 1 To nTotalLin
	   					cDescricao := MemoLine(cMemoObj,100,nI)
					   	If nI == 1
	    				   	@ Li,017 PSAY Left(AllTrim(cDescricao),110)
							@ Li,131 PSAY "|"
						Else
							Li++	
					   		@ Li,000 PSAY "|" 
	 			   		    @ Li,015 PSAY "|" 
					       	@ Li,017 PSAY Left(AllTrim(cDescricao),110)
						    @ Li,131 PSAY "|"
						EndIf							        	        
					Next nI 
					Li++            
  	        		@ Li,000 PSAY cTrace0
					Li++            	
					@ Li,000 PSAY " ___________________________"
			   		@ Li,000 PSAY"/ "+aGestao[Val(IC5->IC5_GESTAO)]
			   		@ Li,020 PSAY "\__________________________________________________________________________________" 
			   		Li++
			   		@ Li,000 PSAY "|" 
			   		@ Li,002 PSAY STR0023			//Risco
		   		    @ Li,015 PSAY "|" 
			   		@ Li,017 PSAY STR0024			//Descricao do Risco
	   			    @ Li,058 PSAY "|" 
		   			@ Li,060 PSAY STR0025			//Risco Referencia 
		   			@ Li,131 PSAY "|"

					DbSelectArea("ICI")
					DbSetOrder(1)
					DbSeek(xFilial("ICI")+ICH->ICH_EVENTO)

					While !Eof() .and. ICI_FILIAL == xFilial("ICI") .and. ICI_EVENTO == ICH->ICH_EVENTO

						If lEnd
							@ PROW()+1,001 PSAY OemToAnsi(STR0010)	//"CANCELADO PELO OPERADOR"
							Exit
						EndIf  
						
						If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						EndIf
							
						Li++            
						If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						EndIf
				   		@ Li,000 PSAY "|" 
				   		@ Li,002 PSAY ICI->ICI_RISCO		//PesqPict("ICI","ICI_ITEM")
		   			    @ Li,015 PSAY "|" 
			   			@ Li,017 PSAY Left(ICI->ICI_DESC,39) 		 //PesqPict("ICI","ICI_DESC")
		   			    @ Li,058 PSAY "|" 
		   			    @ Li,063 PSAY Left(ICI->ICI_RISCO,62)	    //PesqPict("ICI","ICI_RISCO")
				    	@ Li,131 PSAY "|"
							
			   			Li++
						If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						EndIf

					   	@ Li,000 PSAY "|" 
	 			   		@ Li,015 PSAY "|" 
					    @ Li,017 PSAY AllTrim(cDescricao)
						@ Li,131 PSAY "|"
					
			   			Li++
						If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						EndIf
				   		@ Li,000 PSAY "|" 
			   			@ Li,060 PSAY STR0026		//PLANO DE ACAO
						@ Li,131 PSAY "|"
						Li++
						If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						EndIf
			    	    @ Li,000 PSAY cTrace0
						Li++
						If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						EndIf
			   			@ Li,000 PSAY "| "+STR0027+ " |"			//RISCO
			  	 		@ Li,010 PSAY ICI->ICI_RISCO				//PesqPict("ICI","ICI_ITEM")
					    @ Li,015 PSAY "|" 			    
			   			@ Li,017 PSAY STR0028						//PLANO DE  ACAO/FNC"
		   			    @ Li,058 PSAY "|" 
			   			@ Li,063 PSAY IF(!Empty(ICI->ICI_CODACA),LEFT(ICI->ICI_CODACA,64)," ")			//PesqPict("ICI","ICI_CODACA")
				    	@ Li,131 PSAY "| "

						Li++
						If Li > 58
							cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
						EndIf
				        @ Li,000 PSAY cTrace0

						If !lIntegraQNC 
							ICM->(DbSetOrder(1))
							ICM->(DbSeek(xFilial("ICM")+ICI->ICI_CODACA))
							Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf
				   		 
			                Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf
							
							nTotalLin := MLCount(cMemoObj)

						    Li++   
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf
			        		@ Li,000 PSAY cTrace0
							Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf
							QAA->(DbSetOrder(1))
							QAA->(DbSeek(xFilial("QAA")+ICM->ICM_MAT))
				   			@ Li,000 PSAY "| "+STR0029			//Responsavel
		   				    @ Li,015 PSAY "|"
				       		@ Li,017 PSAY QAA->QAA_NOME
					    	@ Li,131 PSAY "|"  	
	   					    Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf
			    	    	@ Li,000 PSAY cTrace0
			        		Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf
				 	  		@ Li,000 PSAY "| "+STR0030			//Revisao
	   					    @ Li,015 PSAY "| "+STR0031         //Registrada
	   				    	@ Li,076 PSAY "| "+STR0033        // ID.QNC
					    	@ Li,131 PSAY "|"  	
					    	Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf
						
                            DbSelectArea("ICN")
							ICN->(DbSetOrder(1))
							ICN->(DbSeek(xFilial("ICN")+ICM->ICM_CODIGO))
							
							While !Eof() .AND. ICN_FILIAL == xFilial("ICN") .AND.ICN_CODIGO == ICM->ICM_CODIGO

								QAA->(DbSetOrder(1))
								QAA->(DbSeek(xFilial("QAA")+ICN->ICN_MAT))
							
								@ Li,000 PSAY "| "
								@ Li,002 PSAY ICN->ICN_REV
								@ Li,015 PSAY "| "
								@ Li,017 PSAY ICN->ICN_DTREV
					    		@ Li,032 PSAY "|"  	
			       				@ Li,034 PSAY QAA->QAA_NOME
				    			@ Li,131 PSAY "|"  	
					    	    Li++
								If Li > 58
									cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
								EndIf
					    	    DbSkip()
					    	End    
					    Else
							QI2->(DbSetOrder(5))
							QI2->(DbSeek(xFilial("ICM")+ICI->ICI_CODACA))
							Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf
					   		@ Li,000 PSAY "| "+STR0028+ " |"			//"Plano de Acao/FNC:"
	   					    @ Li,015 PSAY "|"
						    cMemoAcao := QI2->QI2_DESCR//MSMM(QI2->QI2_MEMO1)
							If Empty(cMemoAcao)
								@ Li,017 PSAY " "
								@ Li,131 PSAY "| "
								Li++
							EndIf	
				    
							nTotalLin := MLCount(cMemoObj)
							For nI := 1 To nTotalLin
	   							cDescricao := MemoLine(cMemoAcao,100,nI)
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
	   				    	Li++
			        		@ Li,000 PSAY cTrace0
							Li++                 
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf							
							QAA->(DbSetOrder(1))
							QAA->(DbSeek(xFilial("QAA")+QI2->QI2_MATRES))
				   			@ Li,000 PSAY "| "+STR0029+ " |"			//Responsavel
	   				    	@ Li,015 PSAY "|"
			       			@ Li,017 PSAY LEFT(QAA->QAA_NOME,110)
				    		@ Li,131 PSAY "|"  	
		   				    Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf				        	
							@ Li,000 PSAY cTrace0
				        	Li++
							If Li > 58
								cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
							EndIf				        	
					   		@ Li,000 PSAY "| "+STR0030			//Revisao
	   					    @ Li,015 PSAY "| "+STR0031         //Registrada
					    	@ Li,032 PSAY "|"  	
				       		@ Li,034 PSAY "| "+STR0032         //Responsavel
					    	@ Li,076 PSAY "| "+STR0033        // ID: R/P
					    	@ Li,131 PSAY "|"  	
					    	Li++
						
                            DbSelectArea("QI2")
							QI2->(DbSetOrder(5))
							QI2->(DbSeek(xFilial("QI2")+ICM->ICM_CODIGO))
							
							While !Eof() .AND. QI2_FILIAL == xFilial("QI2") .AND. QI2_FNC == ICM->ICM_CODIGO
							
								@ Li,000 PSAY "| "
								@ Li,002 PSAY QI2->QI2_REV
								@ Li,015 PSAY "| "
								@ Li,017 PSAY QI2->QI2_REGIST
					    		@ Li,032 PSAY "|"  	
				       			@ Li,034 PSAY QAA->QAA_MAT
						    	@ Li,076 PSAY "|"
						    	@ Li,078 PSAY QI2->QI2_CODACA  	
					    		@ Li,131 PSAY "|"  	

				    		    Li++
								If Li > 58
									cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo)
								EndIf
					  	  	    DbSkip()
					    	End   		    
					    EndIf	   	
   					    Li++
		     		   	@ Li,000 PSAY cTrace0
					    DbSelectArea("ICI")
	        			DbSkip()	      
	   				End
	   				
	   				If mv_par07 == 1 .or. mv_par07 ==  4
	   					ICER090Mosler()
	   				ElseIf mv_par07 == 2 .or. mv_par07 ==  4
	   					ICER090TFine()
	   				ElseIf mv_par07 == 3 .or. mv_par07 ==  4
	   					ICER090Statisc()
	   				EndIf	     
		        	DbSelectArea("ICH")
		        	DbSkip()	      
	    	    End  
//	        	DbSelectArea("ICH")
//	        	DbSkip()	      
	  		Endif
        	DbSelectArea("IC4")
	    	DbSkip()	      
		End
    	DbSelectArea("IC6")
	    DbSkip()	      
	End	     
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


Function ICER090Mosler()
Return

Function ICER090TFine()
Return

Function ICER090Statisc()
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX1 ³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajustar arquivo de perguntas para o programa ICER090.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Static Function AjustaSX1()                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER090                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
// Caso as perguntas ja estejam criadas elas serao ajustadas.
dbSelectArea("SX1")
SX1->( dbSetOrder( 1 ) )
If  SX1->( dbSeek( "ICR09003" ) )
	If ("Questionario" $ SX1->X1_PERGUNT)
		SX1->( dbGoTop() )
		SX1->( dbSeek( "ICR090" ) )
		While !EoF() .and. SX1->X1_GRUPO $ "ICR090"
			RecLock( "SX1", .F. )
			SX1->( DbDelete() )
			SX1->( MsUnlock() )
			SX1->( DbSkip() )
		End
	EndIf
EndIf                    

PutSx1(	"ICR090","01","Da Pesquisa ?","¨De la Pesquisa ?","From Search ?","mv_cha",;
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

PutSx1(	"ICR090","02","Ate Pesquisa ?","¨Ate la Pesquisa ?","To Search ?","mv_chb",;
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

PutSx1(	"ICR090","03","Do Processo ?","¨Del Cuestionario ?","From Questionary ?","mv_chc",;
		"C",6,0,0,"G","","","","","mv_par03","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do processo que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todas os processos, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del cuestionario del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos cuestionarios, deje este",;
						"campo en blanco." },;
					{   "Imput the questionary code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR090","04","Ate Processo ?","¨Ate Cuestionario ?","To Questionary ?","mv_chd",;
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

PutSx1(	"ICR090","05","Do Sub-Processo ?","¨Del Processo ?","From Control Objetive ?","mv_che",;
		"C",6,0,0,"G","","","","","mv_par05","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do sub-processo que de",;
						"seja imprimir o relatório.Caso queira",;
						"imprimir todos sub-processos,deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del proceso del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos procesos, deje este",;
						"campo en blanco." },;
					{   "Imput the objetive code will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })					    
					    
PutSx1(	"ICR090","06","Ate Sub-Processo ?","¨Ate Proceso ?","To Control Objetive ?","mv_chf",;
		"C",6,0,0,"G","","","","","mv_par06","","","","ZZZZZZ","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do sub-processo que des",;
						"eja imprimir o relatório. Caso queira",;
						"imprimir todos sub-processos, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el codigo del proceso del cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos procesos, deje este",;
						"campo en blanco." },;
					{   "Imput the objetive code will be could wish", ;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })
PutSx1( "ICR090", "07","Imprime Metodo ?","Imprime Metodo ?","List Method ?","mv_chh",;
		"N",1,0,0,"G","","","","","mv_par07","Mosler","Mosler","Mosler","","W.T.Fine","W.T.Fine","W.T.Fine",;
		"","Estatiscto","Estadistico","Statistic","",;	
   				 	{ 	"Informe o metodo que deseja imprimir,",;
					 	"caso queira nas todos, selecione todos" },;		 	
					{ 	"Informe la opcion del metodo que desea presentar la pregunta,",;
					 	"si queira en las dos lenguas, seleccione todos" },;
					{ 	"Imput the method choice if could wish printer ask,",;
					 	"if hopes on at all, put all" })   
					    					    
Return					    