#INCLUDE "PROTHEUS.CH"
#Include "APWIZARD.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} BlocoAPC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0 

/*/
//-------------------------------------------------------------------
Function BlocoAPC( aWizard, aFilSel, nHdlTxt, lGerBlocI )

Local cChvNF      := "" 
Local cDtEmiss    := ""
Local cDtEntSai   := "" 
Local cStringNF	  := ""
Local cStringIT	  := ""
Local cStringIT1  := ""
Local cStringIT2  := ""
Local cStringIT3  := ""
Local cString	  := ""
Local cDelimit	  := "|"
Local cDesComp	:= ""
Local nlI		 	:= 0 
Local lGerA001	:= .F.
Local nFil			:= 0
Local lNfCanc    	:= .F.
Local cAliasA100 	:= GetNextAlias()
Local cNumIte	  	:= ""

Local aTribIte   := {"",;  // 01 -CST_ICMS 
					  0,;  // 02 - VL_BC_ICMS
					  0,;  // 03 - ALIQ_ICMS
					  0,;  // 04 - VL_ICMS
					  0,;  // 05 - VL_BC_ICMS_ST
					  0,;  // 06 - ALIQ_ST
					  0,;  // 07 - VL_ICMS_ST
					  "",; // 08 - CST_IPI
					  0,;  // 09 - VL_BC_IPI
					  0,;  // 10 - ALIQ_IPI
					  0,;  // 11 - VL_IPI
					  "",; // 12 - CST_PIS
					  0,;  // 13 - VL_BC_PIS
					  0,;  // 14 - ALIQ_PIS
					  0,;  // 15 - QUANT_BC_PIS
					  0,;  // 16 - ALIQ_PIS_QUANT
					  0,;  // 17 - VL_PIS
					  "",; // 18 - CST_COFINS
					  0,;  // 19 - VL_BC_COFINS
					  0,;  // 20 - ALIQ_COFINS
					  0,;  // 21 - QUANT_BC_COFINS
					  0,;  // 22 - ALIQ_COFINS_QUANT
					  0,;  // 23 - VL_COFINS   
					  0,;  // 24 - VL_ISS
					  0,;  // 25 - VL_RET_PIS
					  0,;  // 26 - VL_RET_COF
					  0,;  // 27 - VL_PIS_ST
					  0,;  // 28 - VL_COF_ST  
					  0}   // 29 - VALOR TOTAL DOS ITENS

Default lGerBlocI := .F.

If !lGerBlocI
	For nFil := 1 To Len( aFilSel )	
		
		DbSelectArea("C14")
		C14->(DbSetOrder(3))
		
		DbSelectArea("C15")
		C15->(DbSetOrder(3))
		
		DbSelectArea("C17")
		C17->(DbSetOrder(3))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena Filial a ser processada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFilAnt := aFilSel[nFil][1]      
		cFilCNPJ := aFilSel[nFil][2]       
		
		T118Qry(cAliasA100,0,aWizard,"A100")
	
		If !(cAliasA100)->( Eof() )	    						
			If !lGerA001
				
				cString += cDelimit
				cString += "A001" 	+ cDelimit		
				cString += "0" 		+ cDelimit		
				cString += CRLF
						
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("A001",aTotRegA)
	
				WrtStrTxt( nHdlTxt , @cString )
				
				lGerA001 := .T.
				
			EndIf  		                                    
		EndIf			
	
		If !(cAliasA100)->( Eof() )	    				
			RegA010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
		EndIf 
			
		While !(cAliasA100)->( Eof() )	    
		    	     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se as Notas sao do Tipo Notas Fiscais Canceladas/   |
			//³Cancelada Extemporaneo/ NFe Denegada Inutilizada Nao Devem   ³
			//|ser gerados Filhos                                           |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    	
		    lNfCanc := (cAliasA100)->C02_CODIGO == "02" .Or. (cAliasA100)->C02_CODIGO == "03" .Or. ;
					   (cAliasA100)->C02_CODIGO == "04" .Or. (cAliasA100)->C02_CODIGO == "05"		     			
					   	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Trato Campos de Data para Geracao dos Registros³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cDtEmiss  := Right( (cAliasA100)->C20_DTDOC, 2 ) + SubStr( (cAliasA100)->C20_DTDOC, 5, 2 ) + Left( (cAliasA100)->C20_DTDOC, 4 )
			cDtEntSai := Right( (cAliasA100)->C20_DTES, 2 ) + SubStr( (cAliasA100)->C20_DTES, 5, 2 ) + Left( (cAliasA100)->C20_DTES, 4 )				   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizo a Chave da NF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChvNF := (cAliasA100)->C20_CHVNF  
	
			cStringNF += cDelimit                                 		
			cStringNF += "A100" + cDelimit
			cStringNF += AllTrim((cAliasA100)->C20_INDOPE) + cDelimit
			cStringNF += AllTrim((cAliasA100)->C20_INDEMI) + cDelimit
			cStringNF += AllTrim((cAliasA100)->C1H_CODPAR) + cDelimit 
			cStringNF += AllTrim((cAliasA100)->C02_CODIGO) + cDelimit
			cStringNF += AllTrim((cAliasA100)->C20_SERIE ) + cDelimit
			cStringNF += AllTrim((cAliasA100)->C20_SUBSER) + cDelimit
			cStringNF += AllTrim((cAliasA100)->C20_NUMDOC) + cDelimit
			cStringNF += AllTrim((cAliasA100)->C20_CHVELE) + cDelimit
			
			If !lNfCanc 
			
				cStringNF += cDtEmiss  + cDelimit
				cStringNF += cDtEntSai + cDelimit
				cStringNF += Val2Str(  (cAliasA100)->C20_VLDOC, 16, 2 ) + cDelimit   
				
				//Pelo Layout do Sped contribuicoes no casos de outros pagamentos/sem pagamento
				//deve ser gerado com o codigo 9, como o cadastro da NF permite que seja incluído o
				//código 2 ( Que nao eh usado para este registto ) eh necessario o tratamento abaixo
				If AllTrim((cAliasA100)->C20_INDPAG ) $ ( "2|9" )
					cStringNF += "9" + cDelimit
				Else
					cStringNF += AllTrim((cAliasA100)->C20_INDPAG ) + cDelimit
				EndIf
				cStringNF += Val2Str(  (cAliasA100)->C20_VLDESC, 16, 2 ) + cDelimit   
				cStringNF += Val2Str(  (cAliasA100)->C20_BCPIS, 16, 2  ) + cDelimit   
				cStringNF += Val2Str(  (cAliasA100)->C20_VLPIS, 16, 2  ) + cDelimit 
				cStringNF += Val2Str(  (cAliasA100)->C20_BCCOF, 16, 2  ) + cDelimit   
				cStringNF += Val2Str(  (cAliasA100)->C20_VLCOF, 16, 2  ) + cDelimit   
				cStringNF += Val2Str(  (cAliasA100)->C20_VLPISR, 16, 2 ) + cDelimit   
				cStringNF += Val2Str(  (cAliasA100)->C20_VLCOFR, 16, 2 ) + cDelimit   
				cStringNF += Val2Str(  (cAliasA100)->C20_VLISS, 16, 2  ) + cDelimit   
				cStringNF += CRLF 	 
			
			Else
	 		
	 			For nlI := 1 To 12
	 				cStringNF += cDelimit
			    Next nlI		 			
				
				cStringNF += CRLF  			 
			
			EndIf	
			         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("A100",aTotRegA)
			
			WrtStrTxt( nHdlTxt , @cStringNF )   	 	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realizo a Emissao do Registros Filhos para NFs que nao sejam ³
			//³"Canceladas"                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lNfCanc								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava Registro A110³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RegA110( aWizard, aFilSel, nHdlTxt, cChvNF )		
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava Registro A111³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				RegA111( aWizard, aFilSel, nHdlTxt, cChvNF )		
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava Registro A120³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				RegA120( aWizard, aFilSel, nHdlTxt, cChvNF )		
			EndIf
					
			While !(cAliasA100)->( Eof() )	.And. cChvNF == (cAliasA100)->C20_CHVNF     	    										   		                                                                                              		   				
	            
	           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Por se tratar de um campo Memo, deve-se retornar na query o RECNO e atraves³
				//³do Goto posicionar na tabela fisica para obter a informacao                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cDesComp  := " "
				If (cAliasA100)->C30REC > 0      
					DbSelectArea("C30")
					C30->(MsGoto((cAliasA100)->C30REC))
					cDesComp  := AllTrim(C30->C30_DESCRI)
					DbSelectArea(cAliasA100)
				Else
					cDesComp := (cAliasA100)->C1L_DESCRI
				EndIf
				
				cDesComp := STRTRAN(cDesComp, Chr(13), " ")
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Populo Array com dados do Item da NF que sera processado³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cStringIT1 += cDelimit                                 		
				cStringIT1 += "A170" + cDelimit
				cStringIT1 += AllTrim((cAliasA100)->C30_NUMITE ) + cDelimit	
				cStringIT1 += AllTrim((cAliasA100)->( C1L_CODIGO ) ) + cDelimit
				cStringIT1 += AllTrim(cDesComp) + cDelimit
				cStringIT1 += Val2Str(  (cAliasA100)->C30_TOTAL, 16, 2 ) + cDelimit   
				cStringIT1 += Val2Str(  (cAliasA100)->C30_VLDESC, 16, 2 ) + cDelimit   
				cStringIT1 += AllTrim((cAliasA100)->C11_CODIGO) + cDelimit	
				cStringIT1 += AllTrim((cAliasA100)->C30_ORICRE) + cDelimit				
				cStringIT3 += AllTrim((cAliasA100)->C1O_CODIGO ) + cDelimit	
				cStringIT3 += AllTrim((cAliasA100)->( C1P_CODCUS ) ) + cDelimit
	
				cNumIte := AllTrim((cAliasA100)->C30_NUMITE)																					
				While !(cAliasA100)->( Eof() )	.And. cChvNF == (cAliasA100)->C20_CHVNF .And. cNumIte == AllTrim((cAliasA100)->C30_NUMITE)
				        		    		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao que busca as informacoes de tributos por item             ³
					//³da NF                                                            ³
					//³                                                                 ³
					//³aTribIte - Retorna os valores por Item - zero o array a cada item³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
					A118GetTrib(@aTribIte, cAliasA100,"C100" )			    
					
					(cAliasA100)->(DbSkip())
				EndDo	 
				
				If C17->(MsSeek(xFilial()+aTribIte[12], .T.))
					cStringIT2 += AllTrim(C17->C17_CODIGO) + cDelimit		//CST_PIS 		
				Else
					cStringIT2 +=  "" + cDelimit    						//CST_PIS
				EndIf
	
				cStringIT2 += Val2Str(  aTribIte[13], 16, 2 ) + cDelimit   
				cStringIT2 += Val2Str(  aTribIte[14], 16, 2 ) + cDelimit   
				cStringIT2 += Val2Str(  aTribIte[17], 16, 2 ) + cDelimit   
				
				If C17->(MsSeek(xFilial()+aTribIte[18], .T.))
					cStringIT2 += AllTrim(C17->C17_CODIGO ) + cDelimit		//CST_COFINS 
				Else
					cStringIT2 +=  "" + cDelimit							//CST_COFINS 
				EndIf
				
				cStringIT2 += Val2Str(  aTribIte[19], 16, 2 ) + cDelimit   
				cStringIT2 += Val2Str(  aTribIte[20], 16, 2 ) + cDelimit   
				cStringIT2 += Val2Str(  aTribIte[23], 16, 2 ) + cDelimit   			
							
				cStringIT := cStringIT1+cStringIT2+cStringIT3
				cStringIT += CRLF
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("A170",aTotRegA)
				WrtStrTxt( nHdlTxt , @cStringIT ) 
				
				ZeraTrib(aTribIte)
				
				cStringIT1 := ""
				cStringIT2 := ""
				cStringIT3 := "" 	 	
					    
		    EndDo
	
	    EndDo                
	    (cAliasA100)->(DbCloseArea())
	
	Next nFil
EndIf

If !lGerA001

	cString += cDelimit
	cString += "A001" 	+ cDelimit		
	cString += "1" 		+ cDelimit		
	cString += CRLF
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("A001",aTotRegA)

	WrtStrTxt( nHdlTxt , @cString )

EndIf 

Return  ( aTotRegA )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegA010

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegA010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
				
Local 	cString		:= ""
Local 	cDelimit 	:= "|" 
        
cString += cDelimit		    	
cString += "A010" + cDelimit
cString += cFilCNPJ + cDelimit
cString += CRLF		    	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("A010",aTotRegA)

WrtStrTxt( nHdlTxt , @cString )   	 	                      
			
Return ( aTotRegA )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegA110

@author Fabio V. Santana
@since	22/02/2013
@version 1.0  

/*/
//-------------------------------------------------------------------
Static Function RegA110( aWizard, aFilSel, nHdlTxt, cChvNF )		

Local cAliasC21 := "C21"    
Local cAliasC3Q := "C3Q"
Local cString	:= ""
Local cDelimit  := "|"  
                                                                                                    
DbSelectArea( cAliasC3Q )
(cAliasC3Q)->(DbSetOrder(3))

DbSelectArea( cAliasC21 )
(cAliasC21)->(DbSetOrder(1))
If (cAliasC21)->( MsSeek( xFilial( "C21" ) + cChvNF ) )    
	While (cAliasC21)->(!Eof()) .And. (cAliasC21)->C21_CHVNF ==  cChvNF
		If (cAliasC3Q)->( MsSeek( xFilial( "C3Q" ) + (cAliasC21)->	C21_CODINF ) )	    		
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C110³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			cString += cDelimit
			cString += "A110" + cDelimit				           						//REG  	 		
			cString += AllTrim((cAliasC3Q)->(C3Q_CODINF)) + cDelimit   	//COD_INF   
			cString += Left( AllTrim( StrTran( (cAliasC21)->C21_DESCRI, CRLF, "" ) ), 255) + cDelimit                  	//TXT_COMPL
			cString += CRLF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			TaFContBlc("A110",aTotRegA)

			WrtStrTxt( nHdlTxt , @cString )
								
		EndIf          
		(cAliasC21)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegA )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegA111

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegA111( aWizard, aFilSel, nHdlTxt, cChvNF )		

Local cAliasC6W := "C6W"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"  
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC6W )
(cAliasC6W)->(DbSetOrder(1))
If (cAliasC6W)->( MsSeek( xFilial( "C6W" ) + cChvNF ) )    
	While (cAliasC6W)->(!Eof()) .And. (cAliasC6W)->C6W_CHVNF ==  cChvNF
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC6W)->	C6W_NUMERO) )
			
			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
				    					
				//Registro A111
				cString += cDelimit
				cString += "A111" + cDelimit 			          			 //REG  	 		
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  //NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit  //IND_PROC
				cString += CRLF		
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf	
				
				//Conta os registros para totalizar no bloco 9			   
				TaFContBlc("A111",aTotRegA)
				
				WrtStrTxt( nHdlTxt , @cString )			
			EndIf
		EndIf          
		(cAliasC6W)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegA )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegA120

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegA120( aWizard, aFilSel, nHdlTxt, cChvNF )		

Local cAliasC23 := "C23"    
Local cDataPIS	:= ""
Local cDataCOF	:= ""
Local cString	:= ""
Local cDelimit  := "|"  

DbSelectArea( cAliasC23 )
(cAliasC23)->(DbSetOrder(1))
If (cAliasC23)->( MsSeek( xFilial( "C23" ) + cChvNF ) )    
	While (cAliasC23)->(!Eof()) .And. (cAliasC23)->C23_CHVNF ==  cChvNF
		
        cDataPIS :=  Dt2Caract((cAliasC23)->C23_PGPIS)
        cDataCOF :=  Dt2Caract((cAliasC23)->C23_PGCOF)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro A120³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cString += cDelimit
		cString += "A120" + cDelimit 
		cString += Val2Str(  (cAliasC23)->C23_VLTOT, 16, 2 ) + cDelimit   		
		cString += Val2Str(  (cAliasC23)->C23_BCPIS, 16, 2 ) + cDelimit   				
		cString += Val2Str(  (cAliasC23)->C23_VLRPIS, 16, 2 ) + cDelimit   		
		cString += AllTrim(cDataPIS ) + cDelimit		
		cString += Val2Str(  (cAliasC23)->C23_BCCOF, 16, 2 ) + cDelimit   		
		cString += Val2Str(  (cAliasC23)->C23_VLRCOF, 16, 2 ) + cDelimit   						
		cString += AllTrim(cDataCOF ) + cDelimit
		cString += AllTrim((cAliasC23)->C23_LES ) + cDelimit
		cString	+= CRLF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		TaFContBlc("A120",aTotRegA)

		WrtStrTxt( nHdlTxt , @cString )			

	(cAliasC23)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegA )
