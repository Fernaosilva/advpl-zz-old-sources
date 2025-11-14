#INCLUDE "PROTHEUS.CH"
#INCLUDE "ICER070.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ICER070  ³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Respostas (SigaICE).                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICER070()

Local cTitulo   := OemToAnsi(STR0001) 	// "Relatorio de Questoes"
Local cDesc1    := OemToAnsi(STR0002) 	// "Este programa ir  imprimir uma rela‡„o das questoes"
Local cDesc2 	:= OemToAnsi(STR0003) 	// "isoladamente de seu respectivo questionario.       "
Local cDesc3    := OemToAnsi(STR0004) 	// ""
Local cString   := "IC9" 
Local wnrel     := "ICER070"
Local Tamanho	:= "M" // Define o Tamanho do relatorio

Private cPerg   := "ICR070"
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

RptStatus({|lEnd| ICER070Imp(@lEnd,cTitulo,wnRel,tamanho)},cTitulo)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICER070Imp³ Autor ³ Lucas                 ³ Data ³ 22/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICER070Imp(ExpL1,ExpC1,ExpW1,ExpC2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ICER070Imp(lEnd,ctitulo,wnRel,tamanho)

//                 0        10        20        30        40        50        60        70        80        90
//                 0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Local cbtxt    		:= Space(10)
Local cBcont   		:= 0      
Local cProAnt
Local cSPAnt
Local cQstAnt
Local nPosQuebra	:= 0
Local nI 			:= 0
Local nC 			:= 0
Local nTamObs		:= 66
Local cPesquisa		:= ""	//Pesquisa
Local cProcesso		:= ""	//Processo
Local cSubProc		:= ""	//Sub-Processo
Local cMat			:= ""	//Participante
Local cObj			:= ""	//Objetivo de Controle

Li       := 80
m_pag    := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorrer arquivo de Pesquisas...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("IC5")
DbSetOrder(1)
DbSeek(xFilial("IC5")+mv_par01,.T.)	//FILIAL+CODPQ+MAT

While !Eof() .and. IC5_FILIAL == xFilial("IC5") .and. IC5_CODPQ <= mv_par02

	If lEnd
		Li++
		@ PROW()+1,001 PSAY OemToAnsi(STR0010)		//"CANCELADO PELO OPERADOR"
		Exit
	EndIf  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Percorrer Processos...                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("IC6")
	DbSetOrder(1)
	If DbSeek(xFilial("IC6")+IC5->IC5_CODPQ)	//FILIAL+CODPQ+CODQT

		While !Eof() .and. IC6_FILIAL == xFilial("IC6") .and. IC6_CODPQ == IC5->IC5_CODPQ
	
			If IC6->IC6_CODQT >= mv_par03 .and. IC6->IC6_CODQT <= mv_par04
	             
				If lEnd
					Li++
					@ PROW()+1,001 PSAY OemToAnsi(STR0010)		//"CANCELADO PELO OPERADOR"
					Exit
				EndIf  
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Percorrer Sub-Processos...                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("IC4")
				DbSetOrder(1)
				If DbSeek(xFilial("IC4")+IC6->IC6_CODQT)	//	FILIAL+CODPQ
	
					While !Eof() .and. IC4_FILIAL == xFilial("IC4") .and. IC4_CODQT == IC6->IC6_CODQT
		            
						If IC4->IC4_PROCES >= mv_par05 .and. IC4->IC4_PROCES <= mv_par06
		
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Percorrer Respostas...                                    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							DbSelectArea("ICC")
							DbSetOrder(2)
							If DbSeek(xFilial("ICC")+IC6->IC6_CODPQ)	//	FILIAL+CODPQ
		            		
								While !Eof() .and. ICC_FILIAL == xFilial("ICC") .and. ICC_CODPQ == IC6->IC6_CODPQ
							
									If lEnd
										Li++
											@ PROW()+1,001 PSAY OemToAnsi(STR0010)		//"CANCELADO PELO OPERADOR"
										Exit
									EndIf  
			    	        	            	
									If ICC->ICC_MAT >= mv_par07 .and. ICC->ICC_MAT <= mv_par08
				            	        
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Percorrer Itens da Resposta...                            ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										DbSelectArea("ICD")
										DbSetOrder(1)
										DbSeek(xFilial("ICD")+ICC->ICC_RESPPQ+IC6->IC6_CODQT+IC4->IC4_PROCES,.T.)	//FILIAL+RESPPQ+PROCESSO+SUB-PROCESSO+OBJ.CONTROLE+QUESTAO+ALTERNATIVA
			    	            	
										While !Eof() .and. ICD_FILIAL == xFilial("ICD") .and. ICD_RESPPQ == ICC->ICC_RESPPQ .and. ICD_CODQT == IC6->IC6_CODQT .and. ICD_PROCES == IC4->IC4_PROCES
			
											IC9->(DbSetOrder(1))
											If IC9->(DbSeek(xFilial("IC9")+IC6->IC6_CODQT+ICD->ICD_CODQST))
					                	
							                	If  ICD_CODQT == cProAnt  .and. ICD_PROCES == cSPAnt .and. ICD_CODQST ==cQstAnt
				                                      ICD->(DbSkip())
				                                      Loop
							                	EndIf
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³ Definindo array com perguntas e respostas por processo.      ³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
												aLinhas  := ICEXGetAlt(ICD->ICD_CODQST,3,2)
												aComple  := ICEXGetAlt(ICD->ICD_CODQST,1)
												aColunas := ICEXGetCol(ICD->ICD_CODQST,1)
												aHabil   := ICEXGetCol(ICD->ICD_CODQST,2)
													
												If Li > 50 .Or. IC5->IC5_CODPQ <> cPesquisa
													CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.,.F.,.F.)
													cPesquisa	:= IC5->IC5_CODPQ
													cProcesso	:= IC6->IC6_CODQT
													cSubProc	:= IC4->IC4_PROCES
													cMat		:= ICC->ICC_MAT
													cObj		:= ICD->ICD_OBJCON
												Else
													If IC6->IC6_CODQT <> cProcesso
														CabecRel(cTitulo,wnrel,Tamanho,@Li,.F.,.T.,.T.,.T.,.T.)	
														cProcesso	:= IC6->IC6_CODQT
														cSubProc	:= IC4->IC4_PROCES
														cMat		:= ICC->ICC_MAT
														cObj		:= ICD->ICD_OBJCON
												    Else
														If IC4->IC4_PROCES <> cSubProc
															CabecRel(cTitulo,wnrel,Tamanho,@Li,.F.,.F.,.T.,.T.,.T.)	
															cSubProc	:= IC4->IC4_PROCES
															cMat		:= ICC->ICC_MAT
															cObj		:= ICD->ICD_OBJCON
														Else
															If ICC->ICC_MAT <> cMat
																CabecRel(cTitulo,wnrel,Tamanho,@Li,.F.,.F.,.F.,.T.,.T.)
																cMat		:= ICC->ICC_MAT
																cObj		:= ICD->ICD_OBJCON
															Else
																If ICD->ICD_OBJCON <> cObj
																	CabecRel(cTitulo,wnrel,Tamanho,@Li,.F.,.F.,.F.,.F.,.T.)
																	cObj		:= ICD->ICD_OBJCON
																Endif
															Endif
													    Endif
													Endif
												EndIf
				                                	
												If IC9->IC9_TIPQST == "1"
									    			nPosQuebra := AT(")",IC9->IC9_DESC)
												Else
												    nPosQuebra := AT("?",IC9->IC9_DESC)
												EndIf
												nPosQuebra := If(nPosQuebra>0,nPosQuebra,35)
						
											   	@ Li,000 PSAY IC9->IC9_CODQST				Picture PesqPict("IC9","IC9_CODQST")
				   								@ Li,015 PSAY SUBS(IC9->IC9_DESC,1,nPosQuebra)		Picture PesqPict("IC9","IC9_DESC")
							    	
											    Li++
				  								@ Li,015 PSAY SUBS(IC9->IC9_DESC,nPosQuebra+1,35)		Picture PesqPict("IC9","IC9_DESC")
					        	            	
												If IC9->IC9_TIPQST == "1" .AND. IC9->IC9_TIPEXI == "1"		
													If Len(aLinhas) > 0
														For nI := 1 To Len(aLinhas) 
															Li++
															If Li > 50
																CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
															EndIf
													   		@ Li,015 PSAY If(Val(ICD->ICD_CODALT)==nI,"[ X ] - ","[   ] - ") + AllTrim(aLinhas[nI]) + "  " + ;
													   					  If(aComple[nI]=="1".AND.!Empty(ICD->ICD_COMALT),"["+AllTrim(ICD->ICD_COMALT)+"]"," ")
														Next nI   	
												   	EndIf		
									   			EndIf
												If IC9->IC9_TIPQST == "2"		
													If Len(aLinhas) > 0 .and. Len(aColunas) > 0
														For nI := 1 To Len(aLinhas)
															Li++
															If Li > 50
																CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
															EndIf
//			   								                                                          1
//00000000001111111111222222222233333333334444444444555555555566666666667777777777888888888899999999990000000000111111111122222222223
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//
// XXXXXXXXX [ ] - XXXXXXXXXXXX      [ ] - XXXXXXXXXXXXX      [ ] - XXXXXXXXXXXXX      [ ] - XXXXXXXXXXXXX      [ ] - XXXXXXXXXXXXX
//
							   								@ Li,001 PSAY aLinhas[nI]		   		
															For nC := 1 To Len(aColunas)
																@ Li,005+(iif(nC==1,11,(nC*25)-15)) PSAY If(Val(ICD->ICD_CODCOL)==nC,"[ X ] - ","[   ] - ") + aColunas[nC]
															Next nC
														Next nI		
										   			Else
														For nI := 1 To Len(aLinhas)
															Li++
															If Li > 50
																CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
															EndIf
							   								@ Li,027 PSAY If(Val(ICD->ICD_CODALT)==nI,"[ X ]","[   ]") 
							   								@ Li,016 PSAY aLinhas[nI]	
														Next nI		
										   			EndIf	
								   				EndIf
					   	
												If IC9->IC9_TIPQST == "3"
													cMemoDiss := MSMM(ICD->ICD_CODISS)
											        Li++   
													If Li > 50
														CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
													EndIf					        
												   	@ Li,015 PSAY PADR("",nTamObs,"-")
													nI := 0  
													nC := nTamObs - 3
													nLinTotal := MlCount( cMemoDiss,nC)
													For	nI := 1 To nLinTotal
														cDescricao := MemoLine( cMemoDiss, nC, nI )
								   						Li++
														If Li > 50
															CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
														EndIf  
								   						@ Li,015 PSAY "| "+cDescricao
						                	    	    @ Li,nTamObs+14 PSAY "|"
													Next nI
										   			Li++
													If Li > 50
														CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
													EndIf
												   	@ Li,015 PSAY PADR("",nTamObs,"-")
												Else 		  
													If ! Empty(IC9->IC9_OBSERV)
														cMemoObs := MSMM(ICD->ICD_CODISS)
														Li++
														If Li > 50
															CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
														EndIf
										   				@ Li,000 PSAY "Observacao:"
											   			@ Li,015 PSAY PADR("",nTamObs,"-")
														nI := 0 
														nC := nTamObs - 3
														nLinTotal := MlCount( cMemoObs,nC)
														For nI := 1 To nLinTotal
															cDescricao := MemoLine( cMemoObs, nC, nI )
													   		Li++
															If Li > 50
																CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
															EndIf
							   								@ Li,015 PSAY "| "+cDescricao
					    	                        		@ Li,nTamObs+14 PSAY "|"
														Next nI
													   	Li++
														If Li > 50
															CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
														EndIf
											   			@ Li,015 PSAY PADR("",nTamObs,"-")
												   	EndIf
							    				EndIf
										    	Li++ 
												If Li > 50
													CabecRel(cTitulo,wnrel,Tamanho,@Li,.T.,.F.,.F.)	
												EndIf
												Li++
											Endif
											DbSelectArea("ICD")
									    	cProAnt := ICD_CODQT  
											cSPAnt  := ICD_PROCES 
											cQstAnt := ICD_CODQST
											DbSkip()
										End	
									EndIf	       
								    DbSelectArea("ICC")
							    	DbSkip()	      
								End
							Endif
						EndIf	       
					    DbSelectArea("IC4")
				    	DbSkip()	      
					End
				Endif
			EndIf		       
		    DbSelectArea("IC6")
	    	DbSkip()
		End	       
    Endif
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
±±³Descri‡…o ³ Ajustar arquivo de perguntas para o programa ICER070.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Static Function AjustaSX1()                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local cPerg := Padr("ICR070",10)

// Caso as perguntas ja estejam criadas elas serao ajustadas.
dbSelectArea("SX1")
dbSetOrder(1)

If  SX1->( dbSeek( cPerg+"03" ) )
	If ("QUESTIONARIO" $ Upper(SX1->X1_PERGUNT))
		SX1->( dbGoTop() )
		SX1->( dbSeek( cPerg ) )
		While !EoF() .And. SX1->X1_GRUPO == cPerg
			RecLock( "SX1", .F. )
			SX1->( DbDelete() )
			SX1->( MsUnlock() )
			SX1->( DbSkip() )
		Enddo
	EndIf
EndIf

PutSx1(	"ICR070","01","Da Pesquisa ?","¨De la Pesquisa ?","From Search ?","mv_cha",;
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

PutSx1(	"ICR070","02","Ate Pesquisa ?","¨Ate la Pesquisa ?","To Search ?","mv_chb",;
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

PutSx1(	"ICR070","03","Do Processo ?","¨Del Cuestionario ?","From Questionary ?","mv_chc",;
		"C",6,0,0,"G","","","","","mv_par03","","","","000001","","","","","","","","","",;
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

PutSx1(	"ICR070","04","Ate Processo ?","¨Ate Cuestionario ?","To Questionary ?","mv_chd",;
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

PutSx1(	"ICR070","05","Do Sub-Processo?","¨Del Processo ?","From Control Objetive ?","mv_che",;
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
					    
PutSx1(	"ICR070","06","Ate Sub-Processo?","¨Ate Proceso ?","To Control Objetive ?","mv_chf",;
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
					    			
PutSx1(	"ICR070","07","Do Participante ?","¨Del Participante ?","From Member ?","mv_chg",;
		"C",6,0,0,"G","","","","","mv_par07","","","","000001","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo do participante do comite para que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todos, deixe esse",;
						"campo em branco." },;
					{ 	"Informe el participante del comite de cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos, deje este",;
						"campo en blanco." },;
					{   "Imput the Member Code of Governament Body will be could wish",;
					    "print the report. If wish printer at all,",;
					    "doesn't fill a field." })

PutSx1(	"ICR070","08","Ate Participante ?","¨Ate el Partctipante ?","To Member ?","mv_chh",;
		"C",6,0,0,"G","","","","","mv_par08","","","","ZZZZZZ","","","","","","","","","",;
		"","","", 	{ 	"Informe o codigo da questao que deseja",;
						"imprimir o relatório. Caso queira",;
						"imprimir todas as questoes, preencha esse",;
						"campo com ZZZZZZ." },;
					{ 	"Informe el codigo del participante del comite de cual se",;
						"desea imprimir el informe. Cuando desse",;
						"imprimir todos, llene este",;
						"campo con ZZZZZZ." },;
					{   "Imput the Member Code of Governament Body will be could wish",;
					    "print the report. If wish printer at all,",;
					    "does fill a field witch ZZZZZZ." })

If SX1->(dbSeek(cPerg))
	While SX1->(!Eof()) .And. SX1->X1_GRUPO == cPerg
		Do Case
			Case SX1->X1_ORDEM $ "01/02"	//Pesquisa
				If !("IC5OBJ" $ SX1->X1_F3)
					SX1->(RecLock("SX1",.F.))
					SX1->X1_F3 := "IC5OBJ"
					SX1->(MsUnlock())
				EndIf
			Case SX1->X1_ORDEM $ "03/04"	//Processo
				If !("IC6OBJ" $ SX1->X1_F3)
					SX1->(RecLock("SX1",.F.))
					SX1->X1_F3 := "IC6OBJ"
					SX1->(MsUnlock())
				EndIf
			Case SX1->X1_ORDEM $ "05/06"	//Sub-Processo
				If !("IC4OBJ" $ SX1->X1_F3)
					SX1->(RecLock("SX1",.F.))
					SX1->X1_F3 := "IC4OBJ"
					SX1->(MsUnlock())
				EndIf
			Case SX1->X1_ORDEM $ "07/08"	//Participante
				If !("QAA   " $ SX1->X1_F3)
					SX1->(RecLock("SX1",.F.))
					SX1->X1_F3 := "QAA"
					SX1->(MsUnlock())
				EndIf
		EndCase
		SX1->(dbSkip())
	Enddo
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ICER070  ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 28.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cabecalho                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPar01 - Titulo                                            ³±±
±±³          ³ cPar02 - Relatorio                                         ³±±
±±³          ³ cPar03 - Tamanho: P/M/G                                    ³±±
±±³          ³ nPar04 - Linha                                             ³±±
±±³          ³ lPar05 - Pesquisa                                          ³±±
±±³          ³ lPar06 - Processo                                          ³±±
±±³          ³ lPar07 - Sub-Processo                                      ³±±
±±³          ³ lPar08 - Participante                                      ³±±
±±³          ³ lPar09 - Objetivo de Controle                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CabecRel(cTitulo, wnrel, Tamanho, Li, lPesq, lProc, lSubProc, lMat, lObj)

Local aArea 	:= GetArea()
Local nTipo		:= 0
Local cObj		:= ""
Local nPos		:= 1
Local nTam		:= 115
Local cTraco	:= "-"
Local nTraco	:= 130

Default lPesq	:= .T.
Default lProc	:= .F.
Default lSubProc:= .F.
Default lMat	:= .F.
Default lObj	:= .F.

If !lPesq
	@ ++Li,000 PSAY Replicate(cTraco,nTraco)
Endif

If lPesq .And. !lProc .And. !lSubProc
	Cabec(cTitulo,"","",wnrel,Tamanho,nTipo)
	@ Li  ,000 PSAY OemToAnsi(STR0028) + IC5->IC5_CODPQ + " - " + Upper(IC5->IC5_DESC)		//"PESQUISA....: "
Endif

If lPesq .Or. lProc
	@ ++Li,000 PSAY OemToAnsi(STR0029) + IC6->IC6_CODQT + " - " + Upper(IC6->IC6_DESC)	//"PROCESSO....: "
Endif

If lPesq .Or. lProc .Or. lSubProc
	@ ++Li,000 PSAY OemToAnsi(STR0030) + IC4->IC4_PROCES + " - " + Upper(IC4->IC4_DESCRI)	//"SUB-PROCESSO: "
Endif

If lPesq .Or. lProc .Or. lSubProc .Or. lMat
	@ ++Li,000 PSAY OemToAnsi(STR0031) + StrZero(Val(ICC->ICC_MAT),TamSx3("ICC_MAT")[1]) + " - " + Upper(Posicione("QAA",1,xFilial("QAA")+ICC->ICC_MAT,"QAA->QAA_NOME"))	//"PARTICIPANTE: "
Endif

If lPesq .Or. lObj
	dbSelectArea("ICS")	
	dbSetOrder(1)
	If dbSeek(xFilial("ICS")+ICC->ICC_CODPQ+IC6->IC6_CODQT+IC4->IC4_PROCES+ICD->ICD_OBJCON)
		cObj := MSMM(ICS->ICS_CODDES)
		If Len(cObj) > nTam
			@ ++Li,000 PSAY OemToAnsi(STR0032) + Subs(cObj,nPos,nTam)	//"OBJETIVO....: "
			nPos := (nPos+nTam)
			While nPos <= Len(cObj)			
				cObj := LTrim(Subs(cObj,nPos,nTam))
				@ ++Li,000 PSAY Space(14) + cObj	
				nPos := (nPos+nTam)
			Enddo
		Else
			@ ++Li,000 PSAY OemToAnsi(STR0032) + cObj
		Endif
	Endif
Endif

@ ++Li,000 PSAY Replicate(cTraco,nTraco)
@ ++Li,000 PSAY OemToAnsi(STR0008)
@ ++Li,000 PSAY Replicate(cTraco,nTraco)
++Li

RestArea(aArea)

Return Nil
