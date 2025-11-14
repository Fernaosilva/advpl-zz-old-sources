#INCLUDE "PROTHEUS.CH"
#Include "APWIZARD.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} BlocoM

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function BlocoM( aWizard, aFilSel, nHdlTxt, cFilSel )

Local cM350Alias  	:= GetNextalias() 	//            
Local lGerM001		:= .F.   
Local nQtdBlocM		:= 0 
Local aM350			:= {}  
                

// PIS 
// M100/M105/M110
GerM100500("M100",aWizard, aFilSel, nHdlTxt, cFilSel, @lGerM001, @nQtdBlocM)

// M200/M210/M211/M220/M230
GerM200600("M200",aWizard, aFilSel, nHdlTxt, cFilSel, @lGerM001, @nQtdBlocM)      

// M300                                                                      
GerM300700("M300",aWizard, aFilSel, nHdlTxt, cFilSel, @lGerM001, @nQtdBlocM)

// M350 - REGISTRO SOMENTE PARA PIS 
If T118Qry(cM350Alias,0,aWizard,"M350",cFilSel)     
        	
	While (cM350Alias)->(!EOF())   
	
		// Verifico se ja gerou registro de abertura
		If !lGerM001
			lGerM001:=!lGerM001
			FGerBloco(nHdlTxt,"M001",{"0"},@nQtdBlocM)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("M001",aTotRegM)
	
		EndIf          
		
		aM350 := {}
		aAdd(aM350,Val2Str((cM350Alias)->C5E_TOTFOL,16,2))		//02 VL_TOT_FOL			                            
		aAdd(aM350,Val2Str((cM350Alias)->C5E_TOEXBC,16,2))		//03 VL_EXC_BC	
		aAdd(aM350,Val2Str((cM350Alias)->C5E_VTOTBC,16,2))		//04 VL_TOT_BC	
		aAdd(aM350,Val2Str((cM350Alias)->C5E_ALQPIS,6,2))		//05 ALIQ_PIS_FOL	
		aAdd(aM350,Val2Str((cM350Alias)->C5E_VCOFOL,16,2))		//06 VL_TOT_CONT_FOL
		FGerBloco(nHdlTxt,"M350",aM350,@nQtdBlocM)    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("M350",aTotRegM)   
		
		(cM350Alias)->(dbSkip())
	EndDo
EndIf 
(cM350Alias)->(dbCloseArea())     

//M400/M410
GerM400800("M400",aWizard, aFilSel, nHdlTxt, cFilSel, @lGerM001, @nQtdBlocM)   
             
// COFINS                
// M500/M505/M510
GerM100500("M500",aWizard, aFilSel, nHdlTxt, cFilSel, @lGerM001, @nQtdBlocM)

// M600/M610/M611/M620/M630
GerM200600("M600",aWizard, aFilSel, nHdlTxt, cFilSel, @lGerM001, @nQtdBlocM)

// M700
GerM300700("M700",aWizard, aFilSel, nHdlTxt, cFilSel, @lGerM001, @nQtdBlocM)

// M800/M810
GerM400800("M800",aWizard, aFilSel, nHdlTxt, cFilSel, @lGerM001, @nQtdBlocM)   

// Verifica se registro de abertura ainda nao foi gerado                    
If !lGerM001
	FGerBloco(nHdlTxt,"M001",{"1"},@nQtdBlocM) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("M001",aTotRegM)   

EndIf            
                  
// Gera registro de encerramento 
FGerBloco(nHdlTxt,"M990", {AllTrim(Str(nQtdBlocM+1)) }) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("M990",aTotRegM)   
     
Return (aTotRegM)      
  
// ------------------------------------------------------------------
/*/{Protheus.doc} GerM400800

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function GerM400800(cReg,aWizard, aFilSel, nHdlTxt, cFilSel, lGerM001, nQtdBlocM)  
                              
Local cM400Alias	:= GetNextAlias()  
Local aM400800		:= {}	
Local cChave		:= ""
Local cDelimit		:= "|"   
Local cString 		:= ""

If T118Qry(cM400Alias,0,aWizard,cReg,cFilSel)                 
	 
	While (cM400Alias)->(!EOF())

		// Verifico se ja gerou registro de abertura
		If !lGerM001
			lGerM001:=!lGerM001
			FGerBloco(nHdlTxt,"M001",{"0"},@nQtdBlocM)    
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("M001",aTotRegM)   
	
		EndIf     
		    
	    aM400800 	:= {}
	    cString		:= ""
		cChave 		:= (cM400Alias)->C17_CODIGO + (cM400Alias)->C1O_CODIGO  + AllTrim((cM400Alias)->C58_DESCOM)
		
		aAdd(aM400800,(cM400Alias)->C17_CODIGO ) 	//02 CST_PIS
		aAdd(aM400800, 0 ) 			  				//03 VL_TOT_REC
		aAdd(aM400800,(cM400Alias)->C1O_FILIAL + C1O_CODIGO ) 	//04 COD_CTA
		aAdd(aM400800,(cM400Alias)->C58_DESCOM ) 	//05 DESC_COMPL

		While (cM400Alias)->(!EOF()) .AND. ((cM400Alias)->C17_CODIGO+(cM400Alias)->C1O_CODIGO+AllTrim((cM400Alias)->C58_DESCOM)==cChave)
			
			cString += cDelimit
			cString += Iif(cReg=="M400","M410","M810") 		+ cDelimit 	//01 REG
			cString += AllTrim((cM400Alias)->C1U_CODIGO ) 		+ cDelimit  //02 NAT_REC
			cString += Val2Str((cM400Alias)->VLTOT410,16,2)	+ cDelimit  //03 VL_REC 
			cString += AllTrim((cM400Alias)->C1O_FILIAL + C1O_CODIGO )		+ cDelimit	//04 COD_CTA
			cString += AllTrim((cM400Alias)->C58_DESCOM)		+ cDelimit  //05 DESC_COMPL  
			cString	+= CRLF  
    		nQtdBlocM++   

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc(Iif(cReg=="M400","M410","M810"),aTotRegM)   

			aM400800[02] += (cM400Alias)->VLTOT410 

			(cM400Alias)->(dbSkip())                             
		EndDo       
		
		aM400800[02] := Val2Str(aM400800[02],16,2)
		
  		// Grava M400/M800
		FGerBloco(nHdlTxt,cReg,aM400800,@nQtdBlocM) 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc(cReg,aTotRegM)
		
		// Grava M410/M810         
   		WrtStrTxt( nHdlTxt , @cString )
	
	EndDo  
	    
EndIf  
(cM400Alias)->(dbCloseArea())

Return (aTotRegM)
     
//-------------------------------------------------------------------
/*/{Protheus.doc} GerM300700

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function GerM300700(cReg,aWizard, aFilSel, nHdlTxt, cFilSel, lGerM001, nQtdBlocM)  

Local cM300Alias  	:= GetNextalias()
Local aM300700		:= {}

If T118Qry(cM300Alias,0,aWizard,cReg,cFilSel)  
	
	While (cM300Alias)->(!EOF())   

		// Verifico se ja gerou registro de abertura
		If !lGerM001
			lGerM001:=!lGerM001
			FGerBloco(nHdlTxt,"M001",{"0"},@nQtdBlocM)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("M001",aTotRegM)
	
		EndIf    
	
		aM300700 := {}
		aAdd(aM300700,(cM300Alias)->C1C_CODIGO) 								//02 COD_CONT		                            
		aAdd(aM300700,Val2Str((cM300Alias)->C4E_VCONTR,16,2))					//03 VL_CONT_APUR_DIF
		aAdd(aM300700,(cM300Alias)->C0V_CODIGO) 								//04 NAT_CRED_DESC
		aAdd(aM300700,Val2Str((cM300Alias)->C4E_VCRDDI,16,2))					//05 VL_CRED_DESC_DIFER
		aAdd(aM300700,Val2Str((cM300Alias)->C4E_VCONAN,16,2))					//06 VL_CONT_DIFER_ANT
		aAdd(aM300700,(cM300Alias)->C4E_PERAPU)								//07 PER_APUR
		aAdd(aM300700,StrTran(DToC(StoD((cM300Alias)->C4E_DTRECE)),"/",""))	//08 DT_RECEB
		FGerBloco(nHdlTxt,cReg,aM300700,@nQtdBlocM)        

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc(cReg,aTotRegM)

		(cM300Alias)->(dbSkip())
	EndDo

EndIf     
(cM300Alias)->(dbCloseArea())          

Return (aTotRegM)  
  
//-------------------------------------------------------------------
/*/{Protheus.doc} GerM200600

@Author Rodrigo Aguilar
@Since	16/10/2014
@Version 1.0

/*/
//-------------------------------------------------------------------
Static Function GerM200600( cReg, aWizard, aFilSel, nHdlTxt, cFilSel, lGerM001, nQtdBlocM )   

Local cString   := ""
Local cChvM200  := ""
Local cChvM225  := ""
Local cChvAux   := ""
Local cIndTpSoc := ""
Local cCodAju   := ""
Local cCst      := ""
Local cCodCta   := ""
Local cCodCre   := ""
 
Local cDelimit := "|"   

Local aM200600 := {}
Local nCont	 := 0        

Local lFamM200    := Iif( cReg == "M200", .T., .F. )
Local cM200Alias  := GetNextalias()

DbSelectArea( "C47" )
C47->( DbSetOrder( 1 ) )

DbSelectArea( "C4C" )
C4C->( DbSetOrder( 1 ) )

DbSelectArea( "CUX" )
CUX->( DbSetOrder( 1 ) )

DbSelectArea( "CAA" )
CAA->( DbSetOrder( 1 ) )

DbSelectArea( "C1T" )
C1T->( DbSetOrder( 3 ) )

DbSelectArea( "C1D" )
C1D->( DbSetOrder( 3 ) )

DbSelectArea( "C17" )
C17->( DbSetOrder( 3 ) )

DbSelectArea( "C1O" )
C1O->( DbSetOrder( 3 ) )

DbSelectArea( "C4D" )
C4D->( DbSetOrder( 3 ) )

// Monta query para geração dos registros bloco M 
If T118Qry( cM200Alias, 0, aWizard, cReg, cFilSel )               
	
	While (cM200Alias)->( !Eof() )

		// Verifico se ja gerou registro de abertura
		If !lGerM001			
			lGerM001 := !lGerM001
			FGerBloco( nHdlTxt, "M001", { "0" }, @nQtdBlocM )
	
			//Conta os registros para totalizar no bloco 9
			TaFContBlc( "M001", aTotRegM )				
		EndIf   
					
		//Geracao do registro M200		
		cString := cDelimit
		cString += Iif( lFamM200, "M200", "M600" ) 			 + cDelimit	//01 - REG		
		cString += Val2Str( (cM200Alias)->C46_VLTCNC, 16, 2 ) + cDelimit	//02 - VL_TOT_CONT_NC_PER
		cString += Val2Str( (cM200Alias)->C46_VLCRDE, 16, 2 ) + cDelimit	//03 - VL_TOT_CRED_DESC
		cString += Val2Str( (cM200Alias)->C46_VLCRDA, 16, 2 ) + cDelimit	//04 - VL_TOT_CRED_DESC_ANT
		cString += Val2Str( (cM200Alias)->C46_VLTNCD, 16, 2 ) + cDelimit	//05 - VL_TOT_CONT_NC_DEV
		cString += Val2Str( (cM200Alias)->C46_VLRENC, 16, 2 ) + cDelimit	//06 - VL_RET_NC
		cString += Val2Str( (cM200Alias)->C46_VLOTNC, 16, 2 ) + cDelimit	//07 - VL_OUT_DED_NC
		cString += Val2Str( (cM200Alias)->C46_VLNCRE, 16, 2 ) + cDelimit	//08 - VL_CONT_NC_REC
		cString += Val2Str( (cM200Alias)->C46_VLCUPE, 16, 2 ) + cDelimit	//09 - VL_TOT_CONT_CUM_PER
		cString += Val2Str( (cM200Alias)->C46_VLRECU, 16, 2 ) + cDelimit	//10 - VL_RET_CUM
		cString += Val2Str( (cM200Alias)->C46_VLOTDE, 16, 2 ) + cDelimit	//11 - VL_OUT_DED_CUM
		cString += Val2Str( (cM200Alias)->C46_VLCTCU, 16, 2 ) + cDelimit	//12 - VL_CONT_CUM_REC
		cString += Val2Str( (cM200Alias)->C46_VLTCNT, 16, 2 ) + cDelimit  	//13 - VL_TOT_CONT_REC			
		cString += CRLF
		
		//Geracao do Registro M200 atualizando o contador do bloco 9 com +1
		WrtStrTxt( nHdlTxt , @cString )
		nQtdBlocM++
		
		//Atualiza contador do M200
		TaFContBlc( Iif( lFamM200, "M200", "M600" ), aTotRegM )

		//Monta a chave do Registro M200
		cChvM200 := (cM200Alias)->( C46_FILIAL + C46_ID )
		
		//Verifico se existe informação a ser gerada para o registro M205			
		If C47->( MsSeek( cChvM200 ) )
			
			While C47->( !Eof() ) .And. C47->( C47_FILIAL + C47_ID ) == cChvM200  
				
				If !Empty( C47->C47_NUMCMP )
					
					//Geracao do registro M205
					cString := cDelimit
					cString += Iif( lFamM200, "M205", "M605" )	+ cDelimit  //01 - REG
					cString += C47->C47_NUMCMP 						+ cDelimit  //02 - NUM_CAMP
					cString += Alltrim( C47->C47_CODREC )			+ cDelimit	 //03 - COD_REC
					cString += Val2Str( C47->C47_VLDEBI, 16, 2 ) 	+ cDelimit	 //04 - VL_DEBITO
					cString += CRLF
	
					//Geracao do Registro M110 atualizando o contador do bloco 9 com +1
					WrtStrTxt( nHdlTxt , @cString )
					nQtdBlocM++
					
					//Atualiza contador do M110
					TaFContBlc( Iif( lFamM200, "M205", "M605" ), aTotRegM )
				EndIf			
				C47->( DbSkip() )
			EndDo
		EndIf		 
				 		
		//Laço para geracao da Familia 
		While (cM200Alias)->( !Eof() ) .And. cChvM200 == (cM200Alias)->( C46_FILIAL + C46_ID )  
		    												
			//Verifico se existe informação a ser gerada para o registro M210			
			If !Empty( (cM200Alias)->C1C_CODIGO )
				
				//Geracao do registro M210
				cString := cDelimit
				cString += Iif( lFamM200, "M210", "M610" )					+ cDelimit  //01 - REG
				cString += (cM200Alias)->C1C_CODIGO 						+ cDelimit	//02 - COD_CONT
				cString += Val2Str( (cM200Alias)->C48_VLRCBR, 16, 2 ) 		+ cDelimit 	//03 - VL_REC_BRT
				cString += Val2Str( (cM200Alias)->C48_VLBCCT, 16, 2 ) 		+ cDelimit 	//04 - VL_BC_CONT
				cString += Val2Str( (cM200Alias)->C48_ALQPER, 08, 4 , .T. ) + cDelimit 	//05 - ALIQ_PIS        
				cString += Val2Str( (cM200Alias)->C48_QTDBCC, 16, 3 , .T. ) + cDelimit 	//06 - QUANT_BC_PIS    
				cString += Val2Str( (cM200Alias)->C48_ALQQTD, 08, 4 , .T. ) + cDelimit 	//07 - ALIQ_PIS_QUANT   
				cString += Val2Str( (cM200Alias)->C48_VLCTAP, 16, 2 ) 		+ cDelimit 	//08 - VL_CONT_APUR
				cString += Val2Str( (cM200Alias)->C48_VLALAC, 16, 2 ) 		+ cDelimit 	//09 - VL_AJUS_ACRES
				cString += Val2Str( (cM200Alias)->C48_VLAJRD, 16, 2 ) 		+ cDelimit 	//10 - VL_AJUS_REDUC
				cString += Val2Str( (cM200Alias)->C48_VLCTDF, 16, 2 ) 		+ cDelimit 	//11 - VL_CONT_DIFER
				cString += Val2Str( (cM200Alias)->C48_VLCTDA, 16, 2 ) 		+ cDelimit	//12 - VL_CONT_DIFER_ANT
				cString += Val2Str( (cM200Alias)->C48_VLCTPE, 16, 2 ) 		+ cDelimit 	//13 - VL_CONT_PER				 
				cString += CRLF

				//Geracao do Registro M210 atualizando o contador do bloco 9 com +1
				WrtStrTxt( nHdlTxt , @cString )
				nQtdBlocM++
				
				//Atualiza contador do M210
				TaFContBlc( Iif( lFamM200, "M210", "M610" ), aTotRegM )
				
				//Chave para geracao dos registros M211/M220/M225
				cChvAux := (cM200Alias)->( C46_FILIAL + C46_ID + C48_CODCON + Str( C48_ALQPER, 8, 4 ) + Str( C48_ALQQTD, 16, 4 ) )
				
				//Geracao do registro M211				 				
				If C4C->( MsSeek( cChvAux ) ) 	
					While C4C->( !Eof() ) .And. cChvAux == C4C->( C4C_FILIAL + C4C_ID + C4C_CODCON + Str( C4C_ALQPER, 8, 4 ) + Str( C4C_ALQQTD, 16, 4 ) ) 

						//Verifico se existe informação a ser gerada para o registro M211
						If !Empty( C4C->C4C_INDCOO )
						
							cIndTpSoc := ""
							If C1T->( MsSeek( xFilial( "C1T" ) + C4C->C4C_INDCOO ) )
								cIndTpSoc := C1T->C1T_CODIGO
							EndIf
						
							//Geracao do registro M211
							cString := cDelimit
							cString += Iif( lFamM200, "M211", "M611" )	+ cDelimit 	//01 - REG
							cString += cIndTpSoc 							+ cDelimit 	//02 - IND_TIP_COOP
							cString += Val2Str( C4C->C4C_VLBCCT, 16, 2 )	+ cDelimit		//03 - VL_BC_CONT_ANT_EXC_COOP
							cString += Val2Str( C4C->C4C_VLEXCC, 16, 2 )	+ cDelimit		//04 - VL_EXC_COOP_GER
							cString += Val2Str( C4C->C4C_VLEXBC, 16, 2 )	+ cDelimit		//05 - VL_EXC_ESP_COOP
							cString += Val2Str( C4C->C4C_VLBCFI, 16, 2 )	+ cDelimit		//06 - VL_BC_CONT						 
							cString += CRLF						
							
							//Geracao do Registro M211 atualizando o contador do bloco 9 com +1
							WrtStrTxt( nHdlTxt , @cString )
							nQtdBlocM++
							
							//Atualiza contador do M210
							TaFContBlc( Iif( lFamM200, "M211", "M611" ), aTotRegM )	
						EndIf
															
						C4C->( DbSkip() )
					EndDO
				EndIf

				//Geracao do registro M220				 				
				If CUX->( MsSeek( cChvAux ) ) 	
					While CUX->( !Eof() ) .And. cChvAux == CUX->( CUX_FILIAL + CUX_ID + CUX_CODCON + Str( CUX_ALQPER, 8, 4 ) + Str( CUX_ALQQTD, 16, 4 ) ) 

						//Verifico se existe informação a ser gerada para o registro M220
						If !Empty( CUX->CUX_INDAJU )
							
							cCodAju := ""
							If C1D->( MsSeek( xFilial( "C1D" ) + CUX->CUX_CODAJU ) )
								cCodAju := C1D->C1D_CODIGO
							EndIf
						
							//Geracao do registro M220
							cString := cDelimit
							cString += Iif( lFamM200, "M220", "M620" )	+ cDelimit 	//01 - REG
							cString += CUX->CUX_INDAJU						+ cDelimit		//02 - IND_AJ
							cString += Val2Str( CUX->CUX_VLRAJU, 16, 2 )  + cDelimit 	//03 - VL_AJ
							cString += cCodAju 								+ cDelimit 	//04 - COD_AJ
							cString += Alltrim( CUX->CUX_NUMDOC ) 			+ cDelimit		//05 - NUM_DOC
							cString += Alltrim( CUX->CUX_DESAJU )			+ cDelimit		//06 - DESCR_AJ
							cString += DToS( CUX->CUX_DTREF ) 				+ cDelimit 	//07 - DT_REF 							 
							cString += CRLF						
							
							//Geracao do Registro M220 atualizando o contador do bloco 9 com +1
							WrtStrTxt( nHdlTxt , @cString )
							nQtdBlocM++
							
							//Atualiza contador do M220
							TaFContBlc( Iif( lFamM200, "M220", "M620" ), aTotRegM )	
						EndIf
						
						//Geracao do registro M225
						cChvM225 := cChvAux + CUX->(CUX_INDAJU + CUX_CODAJU + CUX_NUMDOC + DTOS( CUX_DTREF ) )						                                                                                                                                                           						
						
						If CAA->( MsSeek( cChvM225 ) )
							While CAA->( !Eof() ) .And. cChvM225 == CAA->( CAA_FILIAL + CAA_ID + CAA_CODCON + Str( CAA_ALQPER, 8, 4 ) + Str( CAA_ALQQTD, 16, 4 ) + CAA_INDAJU + CAA_CODAJU + CAA_NUMDOC + DTOS( CAA_DTREF ) ) 	
								
								//Verifico se existe informação a ser gerada para o registro M225
								If !Empty( CAA->CAA_DETVAL )
									
									cCst := ""
									If C17->( MsSeek( xFilial( "C17" ) + CAA->CAA_CSTPC ) )
										cCst := C17->C17_CODIGO
									EndIf

									cCodCta := ""
									If C1O->( MsSeek( xFilial( "C1O" ) + CAA->CAA_CODCTA ) )
										cCodCta := C1O->C1O_CODIGO
									EndIf
																	
									//Geracao do registro M225
									cString := cDelimit
									cString += Iif( lFamM200, "M225", "M625" )	+ cDelimit 	//01 - REG
									cString += Val2Str( CAA->CAA_DETVAL, 16, 2 )	+ cDelimit		//02 - DET_VALOR_AJ
									cString += cCst									+ cDelimit		//03 - CST_PIS
									cString += Val2Str( CAA->CAA_DETBCC, 16, 3 )	+ cDelimit		//04 - DET_BC_CRED
									cString += Val2Str( CAA->CAA_DETALI, 08, 4 )	+ cDelimit		//05 - DET_ALIQ
									cString += DToS( CAA->CAA_DTAJUS )				+ cDelimit		//06 - DT_OPER_AJ
									cString += Alltrim( CAA->CAA_DESAJU )			+ cDelimit		//07 - DESC_AJ
									cString += Alltrim( cCodCta	)					+ cDelimit		//08 - COD_CTA
									cString += Alltrim( CAA->CAA_INFCOM )			+ cDelimit		//09 - INFO_COMPL		 							 
									cString += CRLF						
									
									//Geracao do Registro M225 atualizando o contador do bloco 9 com +1
									WrtStrTxt( nHdlTxt , @cString )
									nQtdBlocM++
									
									//Atualiza contador do M225
									TaFContBlc( Iif( lFamM200, "M225", "M625" ), aTotRegM )	
								EndIf
																				
								CAA->( DbSkip() )
							EndDo
						EndIf 
															
						CUX->( DbSkip() )
					EndDO
				EndIf
				
				//Geracao do registro M230				 				
				If CZO->( MsSeek( cChvAux ) ) 	
					While CZO->( !Eof() ) .And. cChvAux == CZO->( CZO_FILIAL + CZO_ID + CZO_CODCON + Str( CZO_ALQPER, 8, 4 ) + Str( CZO_ALQQTD, 16, 4 ) ) 

						//Verifico se existe informação a ser gerada para o registro M230
						If !Empty( CZO->CZO_CNPJ )
						
							cCodCre := ""
							If C4D->( MsSeek( xFilial( "C4D" ) + CZO->CZO_CODCRE ) )
								cCodCre := C4D->C4D_CODIGO
							EndIf
						
							//Geracao do registro M230
							cString := cDelimit
							cString += Iif( lFamM200, "M230", "M630" )	+ cDelimit 	//01 - REG
							cString += Alltrim( CZO->CZO_CNPJ	)			+ cDelimit		//02 - CNPJ
							cString += Val2Str( CZO->CZO_VLVEND, 16, 2 )	+ cDelimit 	//03 - VL_VEND	
							cString += Val2Str( CZO->CZO_VLNRPR, 16, 2 )	+ cDelimit 	//04 - VL_NAO_RECEB	
							cString += Val2Str( CZO->CZO_VLCTDI, 16, 2 )	+ cDelimit 	//05 - VL_CONT_DIF	
							cString += Val2Str( CZO->CZO_VLCRDI, 16, 2 )	+ cDelimit		//06 - VL_CRED_DIF
							cString += cCodCre								+ cDelimit 	//07 - COD_CRED	 							 
							cString += CRLF						
							
							//Geracao do Registro M230 atualizando o contador do bloco 9 com +1
							WrtStrTxt( nHdlTxt , @cString )
							nQtdBlocM++
							
							//Atualiza contador do M230
							TaFContBlc( Iif( lFamM200, "M230", "M630" ), aTotRegM )	
						EndIf
															
						CZO->( DbSkip() )
					EndDo
				EndIf
			EndIf													
			(cM200Alias)->( DbSkip() )
		EndDo		
	EndDo 	
Else 

	// Verifico se jah gerou registro de abertura
	If !lGerM001		
		lGerM001 := !lGerM001
		FGerBloco( nHdlTxt, "M001", { "0" }, @nQtdBlocM )  

		//Conta os registros para totalizar no bloco 9
		TaFContBlc( "M001", aTotRegM )
	EndIf 
		
    //Caso nao tenha registro cria-se o M200 e M600 zerado, conforme validador e guia pratico que diz que e obrigatorio os registros
	aM200600 := {}    
	
	aAdd(aM200600,0 )		//02 VL_TOT_CONT_NC_PER
	aAdd(aM200600,0 )		//03 VL_TOT_CRED_DESC  		
	aAdd(aM200600,0 )		//04 VL_TOT_CRED_DESC_ANT
	aAdd(aM200600,0 )		//05 VL_TOT_CONT_NC_DEV   
	aAdd(aM200600,0 )		//06 VL_RET_NC
	aAdd(aM200600,0 )		//07 VL_OUT_DED_NC
	aAdd(aM200600,0 )		//08 VL_CONT_NC_REC  	
	aAdd(aM200600,0 )		//09 VL_TOT_CONT_CUM_PER  	
	aAdd(aM200600,0 )		//10 VL_RET_CUM
	aAdd(aM200600,0 )		//11 VL_OUT_DED_CUM
	aAdd(aM200600,0 ) 	//12 VL_CONT_CUM_REC
	aAdd(aM200600,0 ) 	//13 VL_TOT_CONT_REC
	
	// Transformando valores em STR para arq. magnetico  
	For ncont := 1 To Len( aM200600 )
		aM200600[nCont] := Val2Str( aM200600[nCont], 16, 2 )
	Next nCont 
	FGerBloco( nHdlTxt, Iif( cReg == "M200", cReg, "M600" ), aM200600, @nQtdBlocM ) 
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc( Iif( cReg == "M200", cReg, "M600" ), aTotRegM )	
	
	// Grava filhos do M200/M600                
	WrtStrTxt( nHdlTxt , @cString )
	
EndIf  
(cM200Alias)->( DbCloseArea() )

Return ( aTotRegM )         

//-------------------------------------------------------------------
/*/{Protheus.doc} GerM100500

@author Rodrigo Aguilar
@since	07/10/2014
@version 1.1

ESTE BLOCO FOI REESCRITO DEVIDO A ALTERAÇÕES OCORRIDAS NO LAYOUT TOTVS PARA
GERAÇÃO DOS REGISTROS T023/T023AA/T023AB/T023AC

/*/
//-------------------------------------------------------------------
Static Function GerM100500( cReg, aWizard, aFilSel, nHdlTxt, cFilSel, lGerM001, nQtdBlocM )

Local cString  := ""
Local cDelimit := "|"

Local cChvM100 := ""
Local cChvM105 := ""
Local cChvM110 := ""

Local cNatBc   := ""
Local cCST     := ""

Local cM100Alias := GetNextalias()

Local lFamM100 := Iif( cReg == "M100", .T., .F. )

//Seto o Alias por busca de FILIAL + ID
CZM->( DbSetOrder(1) )
C11->( DbSetOrder(3) )
C17->( DbSetOrder(3) )

// Monta query para geração dos registros bloco M 
If T118Qry( cM100Alias, 0, aWizard, cReg, cFilSel )     
	
	While (cM100Alias)->( !Eof() )

		// Verifico se ja gerou registro de abertura
		If !lGerM001			
			lGerM001 := !lGerM001
			FGerBloco( nHdlTxt, "M001", { "0" }, @nQtdBlocM )
	
			//Conta os registros para totalizar no bloco 9
			TaFContBlc( "M001", aTotRegM )				
		EndIf   
		
		//Geracao do registro M100		
		cString := cDelimit
		cString += Iif( lFamM100, "M100", "M500" )  			  		+ cDelimit	//01 - REG		
		cString += (cM100Alias)->C4D_CODIGO 							+ cDelimit  //02 - COD_CRED
		cString += (cM100Alias)->C49_INDCOR 							+ cDelimit  //03 - IND_CRED_ORI 
		cString += Val2Str( (cM100Alias)->C49_VLBCPC, 16, 02 ) 			+ cDelimit  //04 - VL_BC_PIS
		cString += Val2Str( (cM100Alias)->C49_ALIQPC, 08, 04 , .T. )	+ cDelimit  //05 - ALIQ_PIS  
		cString += Val2Str( (cM100Alias)->C49_QTBCPC, 16, 03 , .T. )	+ cDelimit  //06 - QUANT_BC_PIS  
		cString += Val2Str( (cM100Alias)->C49_ALPCQT, 08, 04 , .T. )	+ cDelimit  //07 - ALIQ_PIS_QUANT
		cString += Val2Str( (cM100Alias)->C49_VLCRED, 16, 02 ) 			+ cDelimit  //08 - VL_CRED
		cString += Val2Str( (cM100Alias)->C49_VLAJAC, 16, 02 ) 			+ cDelimit  //09 - VL_AJUS_ACRES
		cString += Val2Str( (cM100Alias)->C49_VLAJRD, 16, 02 ) 			+ cDelimit  //10 - VL_AJUS_REDUC
		cString += Val2Str( (cM100Alias)->C49_VLCRDF, 16, 02 ) 			+ cDelimit  //11 - VL_CRED_DIF
		cString += Val2Str( (cM100Alias)->C49_VLCRDI, 16, 02 ) 			+ cDelimit  //12 - VL_CRED_DISP
		cString += (cM100Alias)->C49_INDDCR                    			+ cDelimit  //13 - IND_DESC_CRED
		cString += Val2Str( (cM100Alias)->C49_VLCRDE, 16, 02 ) 			+ cDelimit  //14 - VL_CRED_DESC
		cString += Val2Str( (cM100Alias)->C49_SLDCRD, 16, 02 ) 			+ cDelimit  //15 - SLD_CRED
		cString += CRLF
		
		//Geracao do Registro M100 atualizando o contador do bloco 9 com +1
		WrtStrTxt( nHdlTxt , @cString )
		nQtdBlocM++
		
		//Atualiza contador do M100
		TaFContBlc( Iif( lFamM100, "M100", "M500" ), aTotRegM )

		//Monta a chave do Registro M100
		cChvM100 := (cM100Alias)->( C49_FILIAL + C49_ID ) 
					 				
		//Verifico se existe registro M105 com o ID em questão
		If CZM->( MsSeek ( cChvM100 ) )
			
			While CZM->( !Eof() ) .And. (cM100Alias)->( C49_FILIAL + C49_ID ) == ( CZM->( CZM_FILIAL + CZM_ID ) )
				
				//Busca o Codigo da Natureza
				If C11->( MsSeek ( xFilial( "C11" ) + CZM->CZM_NATBC ) )
					cNatBc := C11->C11_CODIGO 
				EndIf

				//Busca o código do CST
				If C17->( MsSeek ( xFilial( "C17" ) + CZM->CZM_CST ) )
					cCst := C17->C17_CODIGO
				EndIf
								
				//Verifico se existe informação a ser gerada para o registro M105
				If !Empty( cNatBc +  cCst )
					
					//Geracao do registro M105
					cString := cDelimit
					cString += Iif( lFamM100, "M105", "M505" )    + cDelimit	//01 - REG				
					cString += cNatBc + cDelimit  									//02 - NAT_BC_CRED
					cString += cCst   + cDelimit  									//03 - CST_PIS
					cString += Val2Str( CZM->CZM_VTOTBC, 16, 02 ) + cDelimit	//04 - VL_BC_PIS_TOT
					cString += Val2Str( CZM->CZM_PVLTOT, 16, 02 ) + cDelimit	//05 - VL_BC_PIS_CUM
					cString += Val2Str( CZM->CZM_BCCRNC, 16, 02 ) + cDelimit	//06 - VL_BC_PIS_NC
					cString += Val2Str( CZM->CZM_VLBCCR, 16, 02 ) + cDelimit	//07 - VL_BC_PIS
					cString += Val2Str( CZM->CZM_QTBCCR, 16, 03, .T. ) + cDelimit	//08 - QUANT_BC_PIS_TOT  mauro
					cString += Val2Str( CZM->CZM_PRBCQT, 16, 03 ) + cDelimit	//09 - QUANT_BC_PIS      
					cString += Alltrim( CZM->CZM_DESCRD ) + cDelimit  			//10 - DESC_CRED
					cString += CRLF

					//Geracao do Registro M110 atualizando o contador do bloco 9 com +1
					WrtStrTxt( nHdlTxt , @cString )
					nQtdBlocM++
					
					//Atualiza contador do M110
					TaFContBlc( Iif( lFamM100, "M105", "M505" ), aTotRegM )
													
				EndIf																				   	
				CZM->( DbSkip() )
			EndDo
		EndIf


		//Laço para geracao da Familia do M100
		While (cM100Alias)->( !Eof() ) .And. cChvM100 == (cM100Alias)->( C49_FILIAL + C49_ID )  
		    										
			//Verifico se existe informação a ser gerada para o registro M110			
			If !Empty( (cM100Alias)->( C4A_INDAJU + C1D_CODIGO ) )
				
				//Geracao do registro M110
				cString := cDelimit
				cString += Iif( lFamM100, "M110", "M510" )					+ cDelimit 	//01 - REG
				cString += (cM100Alias)->C4A_INDAJU 						+ cDelimit	//02 - IND_AJ
				cString += Val2Str( (cM100Alias)->C4A_VLAJPC, 16, 02 ) 		+ cDelimit 	//03 - VL_AJ
				cString += (cM100Alias)->C1D_CODIGO 						+ cDelimit 	//04 - COD_AJ
				cString += Alltrim( (cM100Alias)->C4A_NUMDOC )				+ cDelimit 	//05 - NUM_DOC
				cString += Alltrim( (cM100Alias)->C4A_DCAPUR )				+ cDelimit 	//06 - DESCR_AJ
				cString += Dt2Caract( Alltrim( (cM100Alias)->C4A_DTREF ) )	+ cDelimit  //07 - DT_REF
				cString += CRLF

				//Geracao do Registro M110 atualizando o contador do bloco 9 com +1
				WrtStrTxt( nHdlTxt , @cString )
				nQtdBlocM++
				
				//Atualiza contador do M110
				TaFContBlc( Iif( lFamM100, "M110", "M510" ), aTotRegM )
		
				//Monta a chave do Registro M110
				cChvM110 := (cM100Alias)->( C4A_INDAJU + C1D_CODIGO + C4A_NUMDOC )
									
				//Laço para geracao da Familia do M110
				While (cM100Alias)->( !Eof() ) .And.  cChvM110 == (cM100Alias)->( C4A_INDAJU + C1D_CODIGO + C4A_NUMDOC )
					
					//Verifico se existe informação a ser gerada para o registro M115
					If !Empty( (cM100Alias)->CA9_DETVAL )
						
						//Geracao do registro M115
						cString := cDelimit
						cString += Iif( lFamM100, "M115", "M515" )				+ cDelimit 	//01 - REG
						cString += Val2Str( (cM100Alias)->CA9_DETVAL, 16, 02 )  + cDelimit	//02 - DET_VALOR_AJ
						cString += (cM100Alias)->C17_CODIGO 					+ cDelimit	//03 - CST_PIS
						cString += Val2Str( (cM100Alias)->CA9_DETBCC, 16, 03 )  + cDelimit	//04 - DET_BC_CRED   
						cString += Val2Str( (cM100Alias)->CA9_DETALI, 16, 04 )  + cDelimit	//05 - DET_ALIQ      
						cString += Dt2Caract( (cM100Alias)->CA9_DTAJUS )  		+ cDelimit	//06 - DT_OPER_AJ
						cString += Alltrim( (cM100Alias)->CA9_DESAJU )  		+ cDelimit	//07 - DESC_AJ
						cString += Alltrim( (cM100Alias)->C1O_CODIGO )  		+ cDelimit	//08 - COD_CTA
						cString += Alltrim( (cM100Alias)->CA9_INFCOM )  		+ cDelimit	//09 - INFO_COMPL
						cString += CRLF

						//Geracao do Registro M115 atualizando o contador do bloco 9 com +1
						WrtStrTxt( nHdlTxt , @cString )
						nQtdBlocM++
						
						//Atualiza contador do M115
						TaFContBlc( Iif( lFamM100, "M115", "M515" ), aTotRegM )
				
					EndIf	
					(cM100Alias)->( DbSkip() )
				EndDo	
			Else
				(cM100Alias)->( DbSkip() )
			EndIf						
		EndDo		
	EndDo 

EndIf 
(cM100Alias)->(dbCloseArea())

Return ( aTotRegM )
