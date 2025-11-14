#INCLUDE "PROTHEUS.CH"
#Include "APWIZARD.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} BlocoP

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function BlocoP( aWizard, aFilSel, nHdlTxt, lGAberEnc )

Local nFil			:= 0     			// Contador For
Local cP100Alias  	:= GetNextalias() 	//      
Local cP200Alias	:= GetNextAlias()	//       
Local cP110Alias	:= cP100Alias		//
Local cP199Alias	:= "C5O"			// 
Local cC1GAlias		:= "C1G"			//
Local cChvP100		:= ""               // 
Local cChvP200		:= ""               // 
Local cFilSave		:= cFilAnt 			// Salva a Filial corrente
Local nQtdBlocP		:= 0    	        // Qtd. de registro bloco P
Local lGerP001		:= .F.				// Flag se ja gerou P001      
Local aInfo			:= {}				// Array contendo informacoes a ser gravadas
Local xInfo 		:= NIL

Default lGAberEnc := .F.

//Indica se deve gerar apenas a abertura/encerramento do Bloco P
If !lGAberEnc                      
	dbSelectArea(cP199Alias)
	(cP199Alias)->(dbSetOrder(1))  
	
	dbSelectArea(cC1GAlias)
	(cC1GAlias)->(dbSetOrder(3))  
	
	// Roda filiais selecionadas 
	For nFil := 1 To Len( aFilSel )
		cFilAnt	 	:= aFilSel[nFil][1] 	// Assume nova filial corrente                
		
		// Monta query para geração dos registros bloco P da filial corrente.
		If T118Qry(cP100Alias,0,aWizard,"P100")  
			                                         
			// --------------------------------------------->   
			// Verifico se ja gerou registro de abertura
			If !lGerP001
				lGerP001:=!lGerP001
				FGerBloco(nHdlTxt,"P001",{"0"},@nQtdBlocP)    
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("P001",aTotRegP)  
				
			EndIf    
			
			// Prepara array pro P200
			cPeriodo := StrZero(Month(StoD((cP100Alias)->C5M_DTINI)),2) 
			cPeriodo := cPeriodo + StrZero(Year(StoD((cP100Alias)->C5M_DTINI)),4) 
	
			// ---------------------->
		    // -> P010 
		    // ---------------------->
			FGerBloco(nHdlTxt,"P010",{aFilSel[nFil][2]},@nQtdBlocP)    
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("P010",aTotRegP) 
	
			// Laco principal - P100
			While (cP100Alias)->(!EOF())   
			                    
				// ---------------------->
			    // -> -> P100 
			    // ----------------------> 
				cChvP100 := (cP100Alias)->C5M_ID 
			
				aInfo:={}
				aAdd(aInfo,Dt2Caract((cP100Alias)->C5M_DTINI) 		)	// 02 - DT_INI			
				aAdd(aInfo,Dt2Caract((cP100Alias)->C5M_DTFIM)		) 	// 03 - DT_FIN
				aAdd(aInfo,Val2Str((cP100Alias)->C5M_VTOT,16,2)	)	// 04 - VL_REC_TOT_EST
				aAdd(aInfo,(cP100Alias)->C5V_CODIGO		  			)	// 05 - COD_ATIV_ECON
				aAdd(aInfo,Val2Str((cP100Alias)->C5M_VATIV,16,2)	) 	// 06 - 
				aAdd(aInfo,Val2Str((cP100Alias)->C5M_VEXC,16,2)	)			
				aAdd(aInfo,Val2Str((cP100Alias)->C5M_BASE,16,2)	)
				aAdd(aInfo,Val2Str((cP100Alias)->C5M_ALQCON	,8,4)	)
				aAdd(aInfo,Val2Str((cP100Alias)->C5M_VCON,16,2)	)
				aAdd(aInfo,(cP100Alias)->C1O_CODIGO  				)
				aAdd(aInfo,(cP100Alias)->C5M_INFCOM	   				)	 					
				FGerBloco(nHdlTxt,"P100",aInfo,@nQtdBlocP) 
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("P100",aTotRegP) 
	
			    // P110 
			    While (cP100Alias)->(!EOF()) .AND. (cChvP100==(cP100Alias)->C5M_ID)
			    	
			    	If !Empty( (cP110Alias)->C5X_CODIGO ) .And. !Empty( (cP110Alias)->C5N_DETVAL )  
					    	aInfo:={}
							aAdd(aInfo,(cP110Alias)->C5X_CODIGO		   				)	// 02 - 
							aAdd(aInfo,(cP110Alias)->C5P_CODIGO  					) 	// 03 - 
							aAdd(aInfo,Val2Str((cP110Alias)->C5N_DETVAL,16,2)		) 	// 04 - 
							aAdd(aInfo,(cP110Alias)->C5N_INFCOM		  				) 	// 05 -    
							FGerBloco(nHdlTxt,"P110",aInfo,@nQtdBlocP)                                
			
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Conta os registros para totalizar no bloco 9³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							TaFContBlc("P110",aTotRegP) 
					EndIf
			    	(cP100Alias)->(dbSkip())
			    EndDo 
			    
			    // P199 
			    If (cP199Alias)->(MsSeek(cChvP199:=xFilial(cP199Alias)+cChvP100)) 
					While (cP199Alias)->(!EOF()) .AND. ((cP199Alias)->C5O_FILIAL+(cP199Alias)->C5O_ID==cChvP199)   
						If (cC1GAlias)->(MsSeek( xFilial(cC1GAlias) + (cP199Alias)->C5O_NUMPRO   )) 
							
							//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
							//no sped contribuicoes
							If AllTrim( (cC1GAlias)->C1G_INDPRO ) $ ("1|3|9")							
								aInfo:={}
								aAdd(aInfo,(cC1GAlias)->C1G_NUMPRO		   				)	// 02 - 
								aAdd(aInfo,(cC1GAlias)->C1G_INDPRO 			   			) 	// 03 -    
								FGerBloco(nHdlTxt,"P199",aInfo,@nQtdBlocP)
		
								//Conta os registros para totalizar no bloco 9
								TaFContBlc("P199",aTotRegP) 
							EndIf
						EndIf 
			    		(cP199Alias)->(DbSkip())
			    	EndDo
				EndIf
				
			EndDo 
			
		EndIf 	     
		(cP100Alias)->(dbCloseArea())
		 	
		// P200 
		// Monta query para geração dos registros bloco P da filial corrente.
		If T118Qry(cP200Alias,0,aWizard,"P200")  
		
			// --------------------------------------------->   
			// Verifico se ja gerou registro de abertura
			If !lGerP001
				lGerP001:=!lGerP001
				FGerBloco(nHdlTxt,"P001",{"0"},@nQtdBlocP)    
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("P001",aTotRegP)  
				
			EndIf   		                      
			
			// Laco principal - P200
			While (cP200Alias)->(!EOF()) 
				
				cChvP200 := (cP200Alias)->C81_ID 
			
				aInfo:={}                                          
				xInfo := StrZero(Month(StoD((cP200Alias)->C81_DTMOV)),2)+StrZero(Year(StoD((cP200Alias)->C81_DTMOV)),4) 
				aAdd(aInfo,xInfo  									)	// 02 - DT_INI			                                               
				aAdd(aInfo,(cP200Alias)->C81_VALTOT				    )	// 03 - 
				aAdd(aInfo,(cP200Alias)->VLDEB	   					)	// 03 - 
				aAdd(aInfo,(cP200Alias)->VLCRED	  					)	// 03 -
				
				If (aInfo[2] - aInfo[3]+aInfo[4] ) > 0      
					aAdd(aInfo, (aInfo[2] - aInfo[3]+aInfo[4] )		)	// 03 -
				Else
					aAdd(aInfo,	0	)									// 03 -
				EndIf 
				
				aAdd(aInfo, (cP200Alias)->C81_CODREC  				)	// 03 -     
				
				aInfo[2]:= Val2Str(aInfo[2],16,2)
				aInfo[3]:= Val2Str(aInfo[3],16,2)
				aInfo[4]:= Val2Str(aInfo[4],16,2)
				aInfo[5]:= Val2Str(aInfo[5],16,2)     
				
				FGerBloco(nHdlTxt,"P200",aInfo,@nQtdBlocP) 
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("P200",aTotRegP) 
	
				//P210 
				While (cP200Alias)->(!EOF()) .AND. ((cP200Alias)->C81_ID==cChvP200)
	
		  			aInfo:={}
					aAdd(aInfo,(cP200Alias)->C6E_INDAJU				)	// 02 - DT_INI			
					aAdd(aInfo,Val2Str((cP200Alias)->C6E_VLRAJU	,16,2))	// 02 - DT_INI			
					aAdd(aInfo,(cP200Alias)->C1D_CODIGO				)	// 02 - DT_INI			
					aAdd(aInfo,(cP200Alias)->C6E_NUMDOC				)	// 02 - DT_INI			
					aAdd(aInfo,(cP200Alias)->C6E_DESRES				)	// 02 - DT_INI			 
					xInfo := StrZero(Day(StoD((cP200Alias)->C6E_DTREF)),2) + StrZero(Month(StoD((cP200Alias)->C6E_DTREF)),2) + StrZero(Year(StoD((cP200Alias)->C6E_DTREF)),4)
					aAdd(aInfo,xInfo								)	// 02 - DT_INI
					FGerBloco(nHdlTxt,"P210",aInfo,@nQtdBlocP)  
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Conta os registros para totalizar no bloco 9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TaFContBlc("P210",aTotRegP) 
	
					(cP200Alias)->(dbSkip())
				EndDo
				
			EndDo 
	
		EndIf                  
		
		(cP200Alias)->(dbCloseArea())       
	Next nFil 
EndIf   

// Verifica se registro de abertura ainda nao foi gerado                    
If !lGerP001
	FGerBloco(nHdlTxt,"P001",{"1"},@nQtdBlocP)    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("P001",aTotRegP) 

EndIf                     
         
// Gera registro de encerramento 
FGerBloco(nHdlTxt,"P990", {AllTrim(Str(nQtdBlocP+1)) })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("P990",aTotRegP) 

// Retorna a empresa/filial corrente
cFilAnt	:=	cFilSave

Return (aTotRegP)   