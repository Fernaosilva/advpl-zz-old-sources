#INCLUDE "PROTHEUS.CH"
#Include "APWIZARD.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} BlocoI

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function BlocoI( aWizard, aFilSel, nHdlTxt, lGerBlocI )

Local nFil	   := 0  
Local cString  := ""
Local cDelimit := "|" 
Local cAliasCA2  := GetNextAlias() 
Local lGerI001 := .F.  

Local cAliasCA3		:= "CA3"
Local cAliasCA4		:= "CA4"
Local cAliasCA5		:= "CA5"
Local cAliasCA6		:= "CA6" 
Local cAliasCA7		:= "CA7"
Local cAliasCA8		:= "CA8" 

Local cChaveI010 := "" 
Local cChaveI100 := ""
Local cChaveI200 := ""
Local cChaveI300 := ""

//Indica se deve somente gerar o registro de abertura, sem processar o Bloco
Default lGerBlocI := .T.
  
dbSelectArea(cAliasCA3) 
(cAliasCA3)->(dbSetOrder(1))
dbSelectArea(cAliasCA4) 
(cAliasCA4)->(dbSetOrder(1))
dbSelectArea(cAliasCA5) 
(cAliasCA5)->(dbSetOrder(1))
dbSelectArea(cAliasCA6) 
(cAliasCA6)->(dbSetOrder(1)) 
dbSelectArea(cAliasCA7)
(cAliasCA7)->(dbsetOrder(1))   
dbSelectArea(cAliasCA8)
(cAliasCA8)->(dbsetOrder(1))   
					  
If lGerBlocI
					  
	For nFil := 1 To Len( aFilSel )	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena Filial a ser processada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFilAnt := aFilSel[nFil][1]      
		cFilCNPJ := aFilSel[nFil][2]       

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registros I010 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		T118Qry(cAliasCA2,0,aWizard,"I010",,,cFilCNPJ)
		
		While !(cAliasCA2)->( Eof() )	 
		
			//Tratamento para quando nao existirem informacoes para o Bloco I
			If !lGerI001		
				lGerI001 := .T.
				cString += cDelimit
				cString += "I001" 	+ cDelimit		
				cString += "0" 		+ cDelimit		
				cString += CRLF
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("I001",aTotRegI)
				
				WrtStrTxt( nHdlTxt , @cString ) 
				
			EndIf
		
			cString += cDelimit
			cString += "I010" + cDelimit
		    cString += (cAliasCA2)->CA2_CNPJ + cDelimit 
		    cString += AllTrim(POSICIONE("CA0",1, xFilial("CA0")+(cAliasCA2)->CA2_INDATV  ,"CA0_CODIGO"))		+ cDelimit	
		    cString += AllTrim((cAliasCA2)->CA2_INFCOM) + cDelimit 	    
		    cString += CRLF																				
		     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("I010",aTotRegI)
			WrtStrTxt( nHdlTxt , @cString )   	 	                      
		   
			cChaveI010 :=(cAliasCA2)->CA2_FILIAL+(cAliasCA2)->CA2_ID
						
			If (cAliasCA3)->(MsSeek(cChaveI010))
				
				While (cAliasCA3)->(!EOF()) .AND. ((cAliasCA3)->CA3_FILIAL+(cAliasCA3)->CA3_ID == cChaveI010)                                             	
						
					cString += cDelimit
					cString += "I100" 		+ cDelimit 	  //01 - REG
					cString += Val2Str((cAliasCA3)->CA3_VLREC,16,2)	+ cDelimit 
					cString += AllTrim(POSICIONE("C17",3, xFilial("C17")+(cAliasCA3)->CA3_CSTPC  ,"C17_CODIGO"))		+ cDelimit	
					cString += Val2Str((cAliasCA3)->CA3_VLGER,16,2)	+ cDelimit 
					cString += Val2Str((cAliasCA3)->CA3_VLESP,16,2)	+ cDelimit 
					cString += Val2Str((cAliasCA3)->CA3_VLBCPI,16,2)	+ cDelimit 
					cString += Val2Str((cAliasCA3)->CA3_ALQPIS,8,2)	+ cDelimit 
					cString += Val2Str((cAliasCA3)->CA3_VLPIS,16,2) 	+ cDelimit 
					cString += Val2Str((cAliasCA3)->CA3_VLBCCO,16,2)  	+ cDelimit                                               
					cString += Val2Str((cAliasCA3)->CA3_ALQCOF,8,2)	+ cDelimit 
					cString += Val2Str((cAliasCA3)->CA3_VLCOF,16,2)  	+ cDelimit                                               
					cString += AllTrim((cAliasCA3)->CA3_INFCOM)	+ cDelimit 	
					cString	+= CRLF  
	
		    		TaFContBlc("I100",aTotRegI)
					WrtStrTxt( nHdlTxt , @cString ) 
	                
		 			cChaveI100 :=(cAliasCA3)->CA3_FILIAL+(cAliasCA3)->CA3_ID+(cAliasCA3)->CA3_CSTPC+(cAliasCA3)->CA3_SEQREG
		 			
					If (cAliasCA4)->(MsSeek(cChaveI100))
			
						While (cAliasCA4)->(!EOF()) .AND. ((cAliasCA4)->CA4_FILIAL+(cAliasCA4)->CA4_ID+(cAliasCA4)->CA4_CSTPC+(cAliasCA4)->CA4_SEQREG == cChaveI100)                                             	
							
							If 	!Empty( (cAliasCA4)->CA4_IDPROC )
							
								//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
								//no sped contribuicoes
								If AllTrim( POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA4)->CA4_IDPROC  ,"C1G_INDPRO")) $ ("1|3|9")
											
									cString += cDelimit
									cString += "I199"	+ cDelimit
									cString += 	AllTrim(POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA4)->CA4_IDPROC  ,"C1G_NUMPRO"))	+ cDelimit
									cString += 	AllTrim(POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA4)->CA4_IDPROC  ,"C1G_INDPRO"))	+ cDelimit
									cString	+= CRLF  
					
						    		TaFContBlc("I199",aTotRegI)
									WrtStrTxt( nHdlTxt , @cString )
								EndIf
							EndIf 
	
					   		(cAliasCA4)->(DbSkip())
	  		   			EndDo   			
					
					EndIf
					
					If (cAliasCA5)->(MsSeek(cChaveI100))
			
						While (cAliasCA5)->(!EOF()) .AND. ((cAliasCA5)->CA5_FILIAL+(cAliasCA5)->CA5_ID +(cAliasCA5)->CA5_CSTPC+(cAliasCA5)->CA5_SEQREG == cChaveI100)                                             	
								
							cString += cDelimit
							cString += "I200" 		+ cDelimit 	  //01 - REG
							cString += AllTrim((cAliasCA5)->CA5_NUMCPO)	+ cDelimit 
							cString += 	AllTrim(POSICIONE("CUZ",1, xFilial("CUZ")+(cAliasCA5)->CA5_CODDET  ,"CUZ_CODIGO"))	+ cDelimit
							cString += Val2Str((cAliasCA5)->CA5_DETVAL,16,2)  	+ cDelimit
							cString += 	AllTrim(POSICIONE("C1O",3, xFilial("C1O")+(cAliasCA5)->CA5_CODCTA  ,"C1O_CODIGO"))	+ cDelimit
							cString += AllTrim((cAliasCA5)->CA5_INFCOM)	+ cDelimit     
							cString	+= CRLF  
			
				    		TaFContBlc("I200",aTotRegI)
							WrtStrTxt( nHdlTxt , @cString ) 
	                        
	
							cChaveI200 :=(cAliasCA5)->CA5_FILIAL+(cAliasCA5)->CA5_ID+(cAliasCA5)->CA5_CSTPC+(cAliasCA5)->CA5_SEQREG+;
										 (cAliasCA5)->CA5_NUMCPO+(cAliasCA5)->CA5_CODDET+(cAliasCA5)->CA5_CODCTA    
	                       
							If (cAliasCA6)->(MsSeek(cChaveI200))
					
								While (cAliasCA6)->(!EOF()) .AND. ((cAliasCA6)->CA6_FILIAL+(cAliasCA6)->CA6_ID +(cAliasCA6)->CA6_CSTPC+(cAliasCA6)->CA6_SEQREG+(cAliasCA6)->CA6_NUMCPO+(cAliasCA6)->CA6_CODDET+(cAliasCA6)->CA6_CODCTA == cChaveI200)                                             												
									
									If !Empty( (cAliasCA6)->CA6_IDPROC )
										
										//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
										//no sped contribuicoes
										If AllTrim( POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA6)->CA6_IDPROC  ,"C1G_INDPRO")) $ ("1|3|9")									
											cString += cDelimit
											cString += "I299" 		+ cDelimit
											cString += 	AllTrim(POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA6)->CA6_IDPROC  ,"C1G_NUMPRO"))	+ cDelimit
											cString += 	AllTrim(POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA6)->CA6_IDPROC  ,"C1G_INDPRO"))	+ cDelimit
											cString	+= CRLF
											
								    		TaFContBlc("I299",aTotRegI)
											WrtStrTxt( nHdlTxt , @cString ) 
										EndIf
									EndIf
							   		(cAliasCA6)->(DbSkip())
			
			  		   			EndDo   			
							
							EndIf
							
							//De acordo com o Layout o Registro I300 somente pode ser gerado
							//a partir de Janeiro de 2014
							If DToS( aWizard[1][1] ) >= "20140101"
							
								If (cAliasCA7)->(MsSeek(cChaveI200))
						
									While (cAliasCA7)->(!EOF()) .AND. ((cAliasCA7)->CA7_FILIAL+(cAliasCA7)->CA7_ID +(cAliasCA7)->CA7_CSTPC+(cAliasCA7)->CA7_SEQREG+(cAliasCA7)->CA7_NUMCPO+(cAliasCA7)->CA7_CODDET+(cAliasCA7)->CA7_CODCTA == cChaveI200)                                             	
											
										cString += cDelimit
										cString += "I300" 		+ cDelimit 	  //01 - REG
										cString += 	AllTrim(POSICIONE("CUY",1, xFilial("CUY")+(cAliasCA7)->CA7_CODCOM  ,"CUY_CODIGO"))	+ cDelimit
										cString += Val2Str((cAliasCA7)->CA7_DETVAL,16,2)  	+ cDelimit
										cString += 	AllTrim(POSICIONE("C1O",3, xFilial("C1O")+(cAliasCA7)->CA7_CONTA  ,"C1O_CODIGO"))	+ cDelimit
							   			cString += AllTrim((cAliasCA7)->CA7_INFCOM)	+ cDelimit  		
										cString	+= CRLF  
						
							    		TaFContBlc("I300",aTotRegI)
										WrtStrTxt( nHdlTxt , @cString ) 
		
								   		cChaveI300 :=(cAliasCA7)->CA7_FILIAL+(cAliasCA7)->CA7_ID+(cAliasCA7)->CA7_CSTPC+(cAliasCA7)->CA7_SEQREG+;
										             (cAliasCA7)->CA7_NUMCPO+(cAliasCA7)->CA7_CODDET+(cAliasCA7)->CA7_CODCTA+(cAliasCA7)->CA7_CODCOM+(cAliasCA7)->CA7_CONTA
								   		
								  		If (cAliasCA8)->(MsSeek(cChaveI300))
						
											While (cAliasCA8)->(!EOF()) .AND. ((cAliasCA8)->CA8_FILIAL+(cAliasCA8)->CA8_ID +(cAliasCA8)->CA8_CSTPC+(cAliasCA8)->CA8_SEQREG+(cAliasCA8)->CA8_NUMCPO+(cAliasCA8)->CA8_CODDET+(cAliasCA8)->CA8_CODCTA == cChaveI300)                                             	
												
												If !Empty( (cAliasCA8)->CA8_IDPROC )

													//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
													//no sped contribuicoes
													If AllTrim( POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA8)->CA8_IDPROC  ,"C1G_INDPRO")) $ ("1|3|9")													
														cString += cDelimit
														cString += "I399" 		+ cDelimit
														cString += 	AllTrim(POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA8)->CA8_IDPROC  ,"C1G_NUMPRO"))	+ cDelimit
														cString += 	AllTrim(POSICIONE("C1G",3, xFilial("C1G")+(cAliasCA8)->CA8_IDPROC  ,"C1G_INDPRO"))	+ cDelimit
														cString	+= CRLF 
										
											    		TaFContBlc("I399",aTotRegI)
														WrtStrTxt( nHdlTxt , @cString ) 
													EndIf
												EndIf
												
										   		(cAliasCA8)->(DbSkip())
						
						  		   			EndDo   			
										EndIf  		
								   		(cAliasCA7)->(DbSkip())
				  		   			EndDo   			
								EndIf 
							EndIf
					   		(cAliasCA5)->(DbSkip())
	  		   			EndDo   			
					EndIf				
				(cAliasCA3)->(DbSkip())
	  			EndDo   
		   EndIf
			(cAliasCA2)->(DbSkip()) 
		EndDo
		(cAliasCA2)->(DbCloseArea())                          
	Next nFil 
EndIf 

//Tratamento para quando nao existirem informacoes para o Bloco I
If !lGerI001		
	
	//Apenas realiza a geracao do Bloco I para periodo maior do que 01/08/2013 de acordo com layout
	If DToS( aWizard[1][1] ) >= "20130801"
		cString += cDelimit
		cString += "I001" 	+ cDelimit		
		cString += "1" 		+ cDelimit		
		cString += CRLF
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("I001",aTotRegI)
		
		WrtStrTxt( nHdlTxt , @cString ) 
	EndIf
	
EndIf

Return ( aTotRegI )  