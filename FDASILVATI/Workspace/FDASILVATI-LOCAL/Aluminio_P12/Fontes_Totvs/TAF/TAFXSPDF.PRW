#INCLUDE "PROTHEUS.CH"
#Include "APWIZARD.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BlocoF

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function BlocoF( aWizard, aFilSel, nHdlTxt )

Local nFil	   := 0  
Local lGerF001 := .F.   
Local lAbreFil := .F.
Local cString  := ""
Local cDelimit := "|"
					  
For nFil := 1 To Len( aFilSel )	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena Filial a ser processada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFilAnt := aFilSel[nFil][1]      
	cFilCNPJ := aFilSel[nFil][2]       
	
	lAbreFil := .F.
	
    RegF100( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
    
    RegF120( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
    
    RegF130( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)

    RegF150( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
    
    RegF200( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)

	//Tratamento para que os registros sejam gerados somente quando o regime for cumulativo/regime de caixa
	If AllTrim(SubStr(aWizard[4][1],1,1)) == "2" .And. AllTrim(SubStr(aWizard[4][3],1,1)) == "1"
		RegF500( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
		RegF510( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
		RegF525( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
	EndIf

	//Tratamento para que os registros sejam gerados somente quando o regime for cumulativo/regime de competencia
	If AllTrim(SubStr(aWizard[4][1],1,1)) == "2" .And. AllTrim(SubStr(aWizard[4][3],1,1)) == "2"
		RegF550( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
		RegF560( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
	EndIf
    
    RegF600( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
    
    RegF700( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)
    
    RegF800( aWizard, aFilSel, nHdlTxt,@lGerF001,@lAbreFil,cFilCNPJ)

Next nFil

//Tratamento para quando nao existirem informacoes para o Bloco F
If !lGerF001		

	cString += cDelimit
	cString += "F001" 	+ cDelimit		
	cString += "1" 		+ cDelimit		
	cString += CRLF
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F001",aTotRegF)
	
	WrtStrTxt( nHdlTxt , @cString ) 
	
EndIf

Return  ( aTotRegF )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF010

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
				
Local 	cString		:= ""
Local 	cDelimit 	:= "|" 
        
cString += cDelimit		    	
cString += "F010" + cDelimit
cString += cFilCNPJ + cDelimit
cString += CRLF		    	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("F010",aTotRegF)

WrtStrTxt( nHdlTxt , @cString )   	 	                      
			
Return ( aTotRegF ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF100

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF100( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF100  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 
Local cIdC3B	  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F100 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF100,0,aWizard,"F100")

While !(cAliasF100)->( Eof() )	 

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf 
   
	cString += cDelimit
	cString += "F100" + cDelimit
	cString += AllTrim((cAliasF100)->C3D_CODIGO) + cDelimit
	cString += AllTrim((cAliasF100)->C1H_CODPAR) + cDelimit
	cString += AllTrim((cAliasF100)->C1L_CODIGO) + cDelimit
	cString += AllTrim(Dt2Caract((cAliasF100)->C3B_DTOPER)) + cDelimit
	cString += Val2Str( (cAliasF100)->C3B_VLOPER, 16, 2 ) + cDelimit 
	cString += AllTrim((cAliasF100)->C17_CSTPIS) + cDelimit
	cString += Val2Str( (cAliasF100)->C3B_VBCPIS, 16, 2 ) + cDelimit 
	cString += Val2Str( (cAliasF100)->C3B_ALQPIS, 16, 4 ) + cDelimit 
	cString += Val2Str( (cAliasF100)->C3B_VPIS, 16, 2 ) + cDelimit 
	cString += AllTrim((cAliasF100)->C17_CSTCOF) + cDelimit
	cString += Val2Str( (cAliasF100)->C3B_VBCCOF, 16, 2 ) + cDelimit 
	cString += Val2Str( (cAliasF100)->C3B_ALQCOF, 16, 4 ) + cDelimit 
	cString += Val2Str( (cAliasF100)->C3B_VCOF, 16, 2 ) + cDelimit 
	cString += AllTrim((cAliasF100)->C11_CODIGO) + cDelimit
	cString += AllTrim((cAliasF100)->C3B_INDORI) + cDelimit
	cString += AllTrim((cAliasF100)->C1O_CODIGO) + cDelimit
	cString += AllTrim((cAliasF100)->C1P_CODCUS) + cDelimit
	cString += AllTrim((cAliasF100)->C3B_DESDOC) + cDelimit
    cString += CRLF																				
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F100",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )   	 	                      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro F111        ³
	//³Processo Referenciado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdC3B := (cAliasF100)->C3B_ID     
    RegF111( aWizard, aFilSel, nHdlTxt, cIdC3B) 

	(cAliasF100)->(DbSkip())
    
EndDo                
(cAliasF100)->(DbCloseArea())

Return (aTotRegF)

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF111

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegF111( aWizard, aFilSel, nHdlTxt, cIdC3B) 
        
Local cAliasC3C := "C3C"    
Local cAliasC1G := "C1G" 
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC3C )
(cAliasC3C)->(DbSetOrder(1))

If (cAliasC3C)->( MsSeek( xFilial( "C3C" ) + cIdC3B ) )    
	
	While (cAliasC3C)->(!Eof()) .And. (cAliasC3C)->C3C_ID ==  cIdC3B
		
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC3C)->	C3C_NUMPRO) )	    		
			
			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim( (cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")			
			
				//Registro F111
				cString += cDelimit
				cString += "F111" + cDelimit 				            //REG
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO) + cDelimit	//NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO) + cDelimit	//IND_PROC
				cString += CRLF  
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf								
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("F111",aTotRegF)
	
				WrtStrTxt( nHdlTxt , @cString )	   
			EndIf         	

		EndIf          
	(cAliasC3C)->(DbSkip())
	EndDo
EndIf    

Return (aTotRegF)     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF120

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF120( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF120  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 
Local cIdC4I	  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F120 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF120,0,aWizard,"F120")

While !(cAliasF120)->( Eof() )

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf 	    

	cString += cDelimit
	cString += "F120" + cDelimit
	cString += AllTrim((cAliasF120)->C11_CODIGO) + cDelimit
	cString += AllTrim((cAliasF120)->C4K_CODIGO) + cDelimit
	cString += AllTrim((cAliasF120)->C4I_INDORI) + cDelimit
	cString += AllTrim((cAliasF120)->C4I_UTBIMO) + cDelimit
	cString += Val2Str( (cAliasF120)->C4I_VLENDE, 16, 2 ) + cDelimit 
	cString += Val2Str( (cAliasF120)->C4I_PAVLEN, 16, 2 ) + cDelimit 	
	cString += AllTrim((cAliasF120)->C17_CSTPIS) + cDelimit
	cString += Val2Str( (cAliasF120)->C4I_VLBPIS, 16, 2 ) + cDelimit 	
	cString += Val2Str( (cAliasF120)->C4I_ALQPIS, 8, 4 ) + cDelimit 	
	cString += Val2Str( (cAliasF120)->C4I_VLPIS, 16, 2 ) + cDelimit 		
	cString += AllTrim((cAliasF120)->C17_CSTCOF) + cDelimit               
	cString += Val2Str( (cAliasF120)->C4I_VLBCOF, 16, 2 ) + cDelimit 		
	cString += Val2Str( (cAliasF120)->C4I_ALQCOF, 8, 4 ) + cDelimit 		
	cString += Val2Str( (cAliasF120)->C4I_VLRCOF, 16, 2 ) + cDelimit 					
	cString += AllTrim((cAliasF120)->C1O_CODIGO) + cDelimit
	cString += AllTrim((cAliasF120)->C1P_CODCUS) + cDelimit
	cString += AllTrim((cAliasF120)->C4I_DESBIM) + cDelimit
    cString += CRLF																				
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F120",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )   	 	                      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro F129        ³
	//³Processo Referenciado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdC4I := (cAliasF120)->C4I_ID     
	RegF129( aWizard, aFilSel, nHdlTxt, cIdC4I) 

	(cAliasF120)->(DbSkip())
    
EndDo                
(cAliasF120)->(DbCloseArea())

Return (aTotRegF)

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF129

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegF129( aWizard, aFilSel, nHdlTxt, cIdC4I) 
        
Local cAliasC4J := "C4J"    
Local cAliasC1G := "C1G" 
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC4J )
(cAliasC4J)->(DbSetOrder(2))

If (cAliasC4J)->( MsSeek( xFilial( "C4J" ) + cIdC4I ) )    
	
	While (cAliasC4J)->(!Eof()) .And. (cAliasC4J)->C4J_ID ==  cIdC4I
		
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC4J)->	C4J_NUMPRO) )	    		

			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim( (cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")			
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Registro F129³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cString += cDelimit
				cString += "F129" + cDelimit 				            //REG
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO) + cDelimit	//NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO) + cDelimit	//IND_PROC
				cString += CRLF 
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf								
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("F129",aTotRegF)
	
				WrtStrTxt( nHdlTxt , @cString )	            	
			EndIf
		EndIf          
	(cAliasC4J)->(DbSkip())
	EndDo
EndIf    

Return (aTotRegF)   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF130

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF130( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF130  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 
Local cIdC4L	  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F130 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF130,0,aWizard,"F130")

While !(cAliasF130)->( Eof() )

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf 	    
    
	cString += cDelimit
	cString += "F130" + cDelimit
	cString += "10" 	+ cDelimit 
	cString += AllTrim((cAliasF130)->C4K_CODIGO) 		+ cDelimit 
	cString += AllTrim((cAliasF130)->C4L_INDORI) 		+ cDelimit  
	cString += AllTrim((cAliasF130)->C4L_UTBIMO) 		+ cDelimit     
	cString += AllTrim((cAliasF130)->C4L_MESANO) 		+ cDelimit 
	cString += Val2Str( (cAliasF130)->C4L_VLAQBM, 16, 2 ) + cDelimit 		
	cString += Val2Str( (cAliasF130)->C4L_PAVAQS, 16, 2 ) + cDelimit 			
	cString += Val2Str( (cAliasF130)->C4L_BCCRED, 16, 2 ) + cDelimit 			   
	cString += AllTrim((cAliasF130)->C4L_INDNPC) 		+ cDelimit    
	cString += AllTrim((cAliasF130)->C17_CSTPIS) 		+ cDelimit     
	cString += Val2Str( (cAliasF130)->C4L_VLBPIS, 16, 2 ) + cDelimit 			   
	cString += Val2Str( (cAliasF130)->C4L_ALQPIS, 8, 4 ) + cDelimit 			   
	cString += Val2Str( (cAliasF130)->C4L_VLPIS, 16, 2 ) + cDelimit 			   
	cString += AllTrim((cAliasF130)->C17_CSTCOF) 		+ cDelimit                
	cString += Val2Str( (cAliasF130)->C4L_VLBCOF, 16, 2 ) + cDelimit 			   
	cString += Val2Str( (cAliasF130)->C4L_ALQCOF, 8, 4 ) + cDelimit 			   
	cString += Val2Str( (cAliasF130)->C4L_VLRCOF, 16, 2 ) + cDelimit 			   
	cString += AllTrim((cAliasF130)->C1O_CODIGO) 		+ cDelimit      
	cString += AllTrim(Left((cAliasF130)->C1P_CODCUS, 52)) 		+ cDelimit 
	cString += AllTrim((cAliasF130)->C4L_DESBIM) 		+ cDelimit	      
    cString += CRLF																				
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F130",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )   	 	                      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro F139        ³
	//³Processo Referenciado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdC4L := (cAliasF130)->C4L_ID     
	RegF139( aWizard, aFilSel, nHdlTxt, cIdC4L) 

	(cAliasF130)->(DbSkip())
    
EndDo                
(cAliasF130)->(DbCloseArea())

Return (aTotRegF)  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF150

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF150( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF150  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F150 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF150,0,aWizard,"F150")

While !(cAliasF150)->( Eof() )

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf 	    

	cString += cDelimit
	cString += "F150" + cDelimit 
	cString += "18"   + cDelimit   
	cString += Val2Str( (cAliasF150)->C6M_TOTEST, 16, 2 ) + cDelimit 			   
	cString += Val2Str( (cAliasF150)->C6M_ESTIMP, 16, 2 ) + cDelimit  
	cString += Val2Str( (cAliasF150)->C6M_VBCEST, 16, 2 ) + cDelimit 			   
	cString += Val2Str( (cAliasF150)->C6M_VBCMES, 16, 2 ) + cDelimit 			   
	cString += AllTrim((cAliasF150)->C17_CSTPIS) 		+ cDelimit                 
	cString += Val2Str( (cAliasF150)->C6M_ALQPIS, 8, 4 ) + cDelimit 			   
	cString += Val2Str( (cAliasF150)->C6M_CRDPIS, 16, 2 ) + cDelimit 			   	
	cString += AllTrim((cAliasF150)->C17_CSTCOF) 		+ cDelimit                 
	cString += Val2Str( (cAliasF150)->C6M_ALQCOF, 8, 4 ) + cDelimit 			   	
	cString += Val2Str( (cAliasF150)->C6M_CRDCOF, 16, 2 ) + cDelimit 			   	
	cString += AllTrim((cAliasF150)->C6M_DESEST) 		+ cDelimit   
	cString += AllTrim((cAliasF150)->C1O_CODIGO) 		+ cDelimit   
    cString += CRLF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F150",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )

(cAliasF150)->(DbSkip())
EndDo                

(cAliasF150)->(DbCloseArea())

Return (aTotRegF) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF139

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegF139( aWizard, aFilSel, nHdlTxt, cIdC4L) 
        
Local cAliasC4M := "C4M"    
Local cAliasC1G := "C1G" 
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC4M )
(cAliasC4M)->(DbSetOrder(1))

If (cAliasC4M)->( MsSeek( xFilial( "C4M" ) + cIdC4L ) )    
	
	While (cAliasC4M)->(!Eof()) .And. (cAliasC4M)->C4M_ID ==  cIdC4L
		
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC4M)->	C4M_NUMPRO) )	    		
			
			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim( (cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
				cString += cDelimit
				cString += "F139" + cDelimit 				            //REG
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO) + cDelimit	//NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO) + cDelimit	//IND_PROC
				cString += CRLF   
						
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf								
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("F139",aTotRegF)
	
				WrtStrTxt( nHdlTxt , @cString )	            	
			EndIf
		EndIf          
	(cAliasC4M)->(DbSkip())
	EndDo
EndIf    

Return (aTotRegF)   
              
//-------------------------------------------------------------------
/*/{Protheus.doc} RegF200

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF200( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF200  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 
Local cIdC40	  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F200 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF200,0,aWizard,"F200")

While !(cAliasF200)->( Eof() )

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf 	    
    
	cString += cDelimit
	cString += "F200" + cDelimit 
	cString += AllTrim((cAliasF200)->C41_CODIGO) 	+ cDelimit
	cString += AllTrim((cAliasF200)->C42_CODIGO) 	+ cDelimit
	cString += AllTrim((cAliasF200)->C40_IEMP) 	+ cDelimit
	cString += AllTrim((cAliasF200)->C40_DESUNI)	+ cDelimit
	cString += AllTrim((cAliasF200)->C40_NUMCON) 	+ cDelimit
    
    If !Empty((cAliasF200)->C40_CPF)
		cString += AllTrim((cAliasF200)->C40_CPF) 	+ cDelimit
	Else	
		cString += AllTrim((cAliasF200)->C40_CNPJ) + cDelimit
    EndIf
	
	cString += AllTrim(Dt2Caract((cAliasF200)->C40_DTO)) + cDelimit
	cString += Val2Str( (cAliasF200)->C40_VTOTVE, 16, 2 ) + cDelimit 			   		
	cString += Val2Str( (cAliasF200)->C40_VRECAC, 16, 2 ) + cDelimit 			   		
	cString += Val2Str( (cAliasF200)->C40_VTOTRE, 16, 2 ) + cDelimit 			   		
	cString += AllTrim((cAliasF200)->C17_CSTPIS) 		+ cDelimit                     
	cString += Val2Str( (cAliasF200)->C40_VBCPIS, 16, 2 ) + cDelimit 			   		
	cString += Val2Str( (cAliasF200)->C40_ALQPIS, 8, 4 ) + cDelimit 			   		
	cString += Val2Str( (cAliasF200)->C40_VPIS, 16, 2 ) + cDelimit 			   				
	cString += AllTrim((cAliasF200)->C17_CSTCOF) 		+ cDelimit
	cString += Val2Str( (cAliasF200)->C40_VBCCOF, 16, 2 ) + cDelimit 			   				
	cString += Val2Str( (cAliasF200)->C40_ALQCOF, 8, 4 ) + cDelimit 			   				
	cString += Val2Str( (cAliasF200)->C40_VCOFIN, 16, 2 ) + cDelimit 			   						
	cString += Val2Str( (cAliasF200)->C40_PERREC, 16, 2 ) + cDelimit 			   				
	cString += AllTrim((cAliasF200)->C40_INDNAT) 		+ cDelimit
	cString += AllTrim((cAliasF200)->C40_INFCOM) 		+ cDelimit
    cString += CRLF																				
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F200",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )   	 	                      

	cIdC40 := (cAliasF200)->C40_ID     

	RegF205( aWizard, aFilSel, nHdlTxt, cIdC40) 

	RegF210( aWizard, aFilSel, nHdlTxt, cIdC40) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro F211        ³
	//³Processo Referenciado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegF211( aWizard, aFilSel, nHdlTxt, cIdC40) 

	(cAliasF200)->(DbSkip())
    
EndDo                
(cAliasF200)->(DbCloseArea())

Return (aTotRegF)  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} RegF205

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegF205( aWizard, aFilSel, nHdlTxt, cIdC40) 
        
Local cAliasC44 := "C44"    
Local cAliasC17 := "C17"
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC44 )
(cAliasC44)->(DbSetOrder(1)) 

DbSelectArea(cAliasC17)
(cAliasC17)->(DbSetOrder(3))

If (cAliasC44)->( MsSeek( xFilial( "C44" ) + cIdC40 ) )    
	
	While (cAliasC44)->(!Eof()) .And. (cAliasC44)->C44_ID == cIdC40
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro F205³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cString += cDelimit
		cString += "F205" + cDelimit 
		cString += Val2Str( (cAliasC44)->C44_INCANT, 16, 2 ) + cDelimit 			   						
		cString += Val2Str( (cAliasC44)->C44_INCESC, 16, 2 ) + cDelimit 			   						
		cString += Val2Str( (cAliasC44)->C44_INCACU, 16, 2 ) + cDelimit 			   						
		cString += Val2Str( (cAliasC44)->C44_EXCBC, 16, 2 ) + cDelimit 			   						
		cString += Val2Str( (cAliasC44)->C44_BCINC, 16, 2 ) + cDelimit 			   														

		If (cAliasC17)->(MsSeek(xFilial()+(cAliasC44)->C44_CSTPIS, .T.))
			cString += AllTrim((cAliasC17)->C17_CODIGO) + cDelimit			//CST_PIS 		
		Else
			cString +=  "" + cDelimit    									//CST_PIS
		EndIf

		cString += Val2Str( (cAliasC44)->C44_ALQPIS, 8, 4 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC44)->C44_CRDACP, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC44)->C44_CRDANP, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC44)->C44_CRDDEP, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC44)->C44_CRDFUP, 16, 2 ) + cDelimit 			   														
	
		If (cAliasC17)->(MsSeek(xFilial()+(cAliasC44)->C44_CSTCOF, .T.))
			cString += AllTrim((cAliasC17)->C17_CODIGO) + cDelimit			//CST_COF
		Else
			cString +=  "" + cDelimit    									//CST_COF
		EndIf		
		
		cString += Val2Str( (cAliasC44)->C44_ALQCOF, 8, 4 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC44)->C44_CRDACC, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC44)->C44_CRDANC, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC44)->C44_CRDDEC, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC44)->C44_CRDFUC, 16, 2 ) + cDelimit 		
		cString += CRLF
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F205",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )	            	

	(cAliasC44)->(DbSkip())
	EndDo
EndIf    

Return (aTotRegF)  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF210

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegF210( aWizard, aFilSel, nHdlTxt, cIdC40) 
        
Local cAliasC45 := "C45" 
Local cAliasC17 := "C17"   
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC45 )
(cAliasC45)->(DbSetOrder(1))

DbSelectArea(cAliasC17)
(cAliasC17)->(DbSetOrder(3))

If (cAliasC45)->( MsSeek( xFilial( "C45" ) + cIdC40 ) )    
	
	While (cAliasC45)->(!Eof()) .And. (cAliasC45)->C45_ID == cIdC40			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro F210³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cString += cDelimit
		cString += "F210" + cDelimit 
		cString += Val2Str( (cAliasC45)->C45_CUSORC, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC45)->C45_VEXC, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC45)->C45_CUSAJU, 16, 2 ) + cDelimit 			   														
		cString += Val2Str( (cAliasC45)->C45_BCCRED, 16, 2 ) + cDelimit 			   																				

		If (cAliasC17)->(MsSeek(xFilial()+(cAliasC45)->C45_CSTPIS, .T.))
			cString += AllTrim((cAliasC17)->C17_CODIGO) + cDelimit			//CST_PIS 		
		Else
			cString +=  "" + cDelimit    								    //CST_PIS
		EndIf

		cString += Val2Str( (cAliasC45)->C45_ALQPIS, 8, 4 ) + cDelimit 			   																				
		cString += Val2Str( (cAliasC45)->C45_CRDPIS, 16, 2 ) + cDelimit 			   																				
		
		If (cAliasC17)->(MsSeek(xFilial()+(cAliasC45)->C45_CSTCOF, .T.))
			cString += AllTrim((cAliasC17)->C17_CODIGO) + cDelimit			//CST_PIS 		
		Else
			cString +=  "" + cDelimit    									//CST_PIS
		EndIf		         

		cString += Val2Str( (cAliasC45)->C45_ALQCOF, 8, 4 ) + cDelimit 			   																				
		cString += Val2Str( (cAliasC45)->C45_CRDCOF, 16, 2 ) + cDelimit 			   																				
		cString += CRLF
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F210",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )	            	

	(cAliasC45)->(DbSkip())
	EndDo
EndIf    

Return (aTotRegF)

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF211

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegF211( aWizard, aFilSel, nHdlTxt, cIdC40) 
        
Local cAliasC43 := "C43"    
Local cAliasC1G := "C1G" 
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC43 )
(cAliasC43)->(DbSetOrder(1))

If (cAliasC43)->( MsSeek( xFilial( "C43" ) + cIdC40 ) )    
	
	While (cAliasC43)->(!Eof()) .And. (cAliasC43)->C43_ID ==  cIdC40
		
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC43)->	C43_NUMPRO) )	    		

			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim( (cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")			
			
				cString += cDelimit
				cString += "F211" + cDelimit 				            //REG
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO) + cDelimit	//NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO) + cDelimit	//IND_PROC
				cString += CRLF   
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf				
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("F211",aTotRegF)
	
				WrtStrTxt( nHdlTxt , @cString )	            	
			EndIf
		EndIf          
	(cAliasC43)->(DbSkip())
	EndDo
EndIf    

Return (aTotRegF)   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF500

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF500( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF500  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 
Local aRegF500	  := {}	
Local aProcRef	  := {}	
Local nPosF500	  := 0	 
Local nX		  := 0	

//Registros F500 
T118Qry(cAliasF500,0,aWizard,"F500")

While !(cAliasF500)->( Eof() )	

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf     
    
    aAdd (aRegF500,{})
	nPosF500 :=	Len(aRegF500)
	aAdd (aRegF500[nPosF500], "F500"	)		             //01
	aAdd (aRegF500[nPosF500], (cAliasF500)->C83_VLREC	)		                    //02
	aAdd (aRegF500[nPosF500], (cAliasF500)->C17_CSTPIS )   //03
	aAdd (aRegF500[nPosF500], 0	)		                    //04
	aAdd (aRegF500[nPosF500], 0	)		                    //05
	aAdd (aRegF500[nPosF500], Val2Str( (cAliasF500)->C83_ALQPIS, 9, 4 ) )	  //06
	aAdd (aRegF500[nPosF500], 0	)		                    //07
	aAdd (aRegF500[nPosF500], (cAliasF500)->C17_CSTCOF )   //08
    aAdd (aRegF500[nPosF500], 0	)		                    //09
	aAdd (aRegF500[nPosF500], 0	)		                    //10
 	aAdd (aRegF500[nPosF500], Val2Str( (cAliasF500)->C83_ALQCOF	, 9,4 ) )  //11
	aAdd (aRegF500[nPosF500], 0	)					          //12
	aAdd (aRegF500[nPosF500], (cAliasF500)->C01_CODIGO	)  //13
	aAdd (aRegF500[nPosF500], (cAliasF500)->C0Y_CODIGO	)  //14
	aAdd (aRegF500[nPosF500], (cAliasF500)->C1O_CODIGO	)  //15
	aAdd (aRegF500[nPosF500], (cAliasF500)->C82_INFCOM	)  //16
	
	While !(cAliasF500)->( Eof() ) .And. aRegF500[nPosF500][03] == (cAliasF500)->C17_CSTPIS;       
									 .And. aRegF500[nPosF500][06] == Val2Str( (cAliasF500)->C83_ALQPIS, 9, 4 );       
									 .And. aRegF500[nPosF500][08] == (cAliasF500)->C17_CSTCOF;
							    	 .And. aRegF500[nPosF500][11] == Val2Str( (cAliasF500)->C83_ALQCOF, 9, 4 );       
									 .And. aRegF500[nPosF500][13] == (cAliasF500)->C01_CODIGO;
									 .And. aRegF500[nPosF500][14] == (cAliasF500)->C0Y_CODIGO;    
									 .And. aRegF500[nPosF500][15] == (cAliasF500)->C1O_CODIGO    									 
     	   
 	 	aRegF500[nPosF500][04] +=  (cAliasF500)->C83_VLDPIS  
 	 	aRegF500[nPosF500][05] +=  (cAliasF500)->C83_VBCPIS
 	 	aRegF500[nPosF500][07] +=  (cAliasF500)->C83_VLPIS
 	 	aRegF500[nPosF500][09] +=  (cAliasF500)->C83_VLDCOF
 	 	aRegF500[nPosF500][10] +=  (cAliasF500)->C83_VBCCOF
 	 	aRegF500[nPosF500][12] +=  (cAliasF500)->C83_VLCOF  
 	 		 			 	 											
		If ((aScan (aProcRef, {|aX| aX[1] == (cAliasF500)->C82_ID .And. aX[2] == (cAliasF500)->C17_CSTPIS .And. aX[3] == (cAliasF500)->C17_CSTCOF}))==0)		    
			AADD(aProcRef,{(cAliasF500)->C82_ID,(cAliasF500)->C83_CSTPIS,(cAliasF500)->C83_CSTCOF})			    
		EndIf
 	 	 	                      	
		(cAliasF500)->(DbSkip())

	EndDo
   
	cString += cDelimit	
	cString += aRegF500[nPosF500][01] + cDelimit 	
	cString += Val2Str( aRegF500[nPosF500][02], 16, 2 ) + cDelimit
	cString += AllTrim( aRegF500[nPosF500][03]) + cDelimit        
	cString += Val2Str( aRegF500[nPosF500][04], 16, 2 ) + cDelimit
	cString += Val2Str( aRegF500[nPosF500][05], 16, 2 ) + cDelimit
	cString += Val2Str( aRegF500[nPosF500][06], 8, 4 ) + cDelimit
	cString += Val2Str( aRegF500[nPosF500][07], 16, 2 ) + cDelimit	
	cString += AllTrim( aRegF500[nPosF500][08]) + cDelimit 	   	
	cString += Val2Str( aRegF500[nPosF500][09], 16, 2 ) + cDelimit
	cString += Val2Str( aRegF500[nPosF500][10], 16, 2 ) + cDelimit
	cString += Val2Str( aRegF500[nPosF500][11], 8, 4 ) + cDelimit
	cString += Val2Str( aRegF500[nPosF500][12], 16, 2 ) + cDelimit	
	cString += AllTrim( aRegF500[nPosF500][13]) + cDelimit 	
	cString += AllTrim( aRegF500[nPosF500][14]) + cDelimit 
	cString += AllTrim( aRegF500[nPosF500][15]) + cDelimit 	
	cString += AllTrim( aRegF500[nPosF500][16]) + cDelimit 				
    cString += CRLF																				
        
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("F500",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )  
	
	//Processos Referenciados
	RegF509( aWizard, aFilSel, nHdlTxt, aProcRef ) 

	//Zero o array de processos referenciados
	aProcRef := {}
       
EndDo                
(cAliasF500)->(DbCloseArea())

Return (aTotRegF)      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF509

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF509( aWizard, aFilSel, nHdlTxt, aProcRef )		

Local cAliasC84 := "C84"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"  
Local nX 		:= 0 

DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC84 )
(cAliasC84)->(DbSetOrder(1))

For nX := 1 to Len(aProcRef)  

	cChvNf :=  aProcRef[nX][01]+aProcRef[nX][02]+aProcRef[nX][03]

	If (cAliasC84)->( MsSeek( xFilial( "C84" ) + cChvNF ) )    
		While (cAliasC84)->(!Eof()) .And. (cAliasC84)->C84_ID+(cAliasC84)->C84_CSTPIS+(cAliasC84)->C84_CSTCOF == cChvNF 			 			
			If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC84)->	C84_NUMERO) )	    					

				//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
				//no sped contribuicoes
				If AllTrim( (cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
			
					//Registro F509
					cString += cDelimit
					cString += "F509" + cDelimit 			           			//REG  	 		
					cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  //NUM_PROC   
					cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit  //IND_PROC
					cString += CRLF		
					
					If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
						AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
					EndIf	
		
					//Conta os registros para totalizar no bloco 9
					TaFContBlc("F509",aTotRegF)
					
					WrtStrTxt( nHdlTxt , @cString )			
				EndIf
			EndIf          			
			(cAliasC84)->(DbSkip())			
		EndDo	
	EndIf    
Next nX	

Return ( aTotRegF )

/*/{Protheus.doc} RegF510

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF510( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF510  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 
Local aRegF510	  := {}	
Local aProcRef	  := {}	
Local nPosF510	  := 0	 
Local nX		  := 0	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F510 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF510,0,aWizard,"F510")

While !(cAliasF510)->( Eof() )	

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf     
    
    aAdd (aRegF510,{})
	nPosF510 :=	Len(aRegF510)
	aAdd (aRegF510[nPosF510], "F510"	)		            //01
	aAdd (aRegF510[nPosF510], 0	)		                   	//02
	aAdd (aRegF510[nPosF510], (cAliasF510)->C17_CSTPIS ) 	//03
	aAdd (aRegF510[nPosF510], 0	)		                    //04
	aAdd (aRegF510[nPosF510], 0	)		                    //05
	aAdd (aRegF510[nPosF510], (cAliasF510)->C83_ALQPQT	)  	//06
	aAdd (aRegF510[nPosF510], 0	)		                    //07
	aAdd (aRegF510[nPosF510], (cAliasF510)->C17_CSTCOF )  	//08
    aAdd (aRegF510[nPosF510], 0	)		                   	//09
	aAdd (aRegF510[nPosF510], 0	)		                   	//10
 	aAdd (aRegF510[nPosF510], (cAliasF510)->C83_ALQCQT	)  	//11
	aAdd (aRegF510[nPosF510], 0	)					       	//12
	aAdd (aRegF510[nPosF510], (cAliasF510)->C01_CODIGO	)  	//13
	aAdd (aRegF510[nPosF510], (cAliasF510)->C0Y_CODIGO	)  	//14
	aAdd (aRegF510[nPosF510], (cAliasF510)->C1O_CODIGO	)  	//15
	aAdd (aRegF510[nPosF510], (cAliasF510)->C82_INFCOM	)  	//16
	
	While !(cAliasF510)->( Eof() )	 .And. aRegF510[nPosF510][03] == (cAliasF510)->C17_CSTPIS;       
									 .And. aRegF510[nPosF510][06] == (cAliasF510)->C83_ALQPQT;       
									 .And. aRegF510[nPosF510][08] == (cAliasF510)->C17_CSTCOF;
							    	 .And. aRegF510[nPosF510][11] == (cAliasF510)->C83_ALQCQT;       
									 .And. aRegF510[nPosF510][13] == (cAliasF510)->C01_CODIGO;
									 .And. aRegF510[nPosF510][14] == (cAliasF510)->C0Y_CODIGO;    
									 .And. aRegF510[nPosF510][15] == (cAliasF510)->C1O_CODIGO    									 
     	   
 	 	aRegF510[nPosF510][04] +=  (cAliasF510)->C83_VLDPIS  
 	 	aRegF510[nPosF510][05] +=  (cAliasF510)->C83_QTBPIS
 	 	aRegF510[nPosF510][07] +=  (cAliasF510)->C83_VLPIS
 	 	aRegF510[nPosF510][09] +=  (cAliasF510)->C83_VLDCOF
 	 	aRegF510[nPosF510][10] +=  (cAliasF510)->C83_QTBCOF
 	 	aRegF510[nPosF510][12] +=  (cAliasF510)->C83_VLCOF  
 	 		 			 		
		aRegF510[nPosF510][02] += (cAliasF510)->C83_VLREC
		 		 											
		If ((aScan (aProcRef, {|aX| aX[1] == (cAliasF510)->C82_ID .And. aX[2] == (cAliasF510)->C17_CSTPIS .And. aX[3] == (cAliasF510)->C17_CSTCOF}))==0)		    
			AADD(aProcRef,{(cAliasF510)->C82_ID,(cAliasF510)->C83_CSTPIS,(cAliasF510)->C83_CSTCOF })			    
		EndIf
 	 	 	                      	
		(cAliasF510)->(DbSkip())

	EndDo
   
	cString += cDelimit	
	cString += aRegF510[nPosF510][01] + cDelimit 

	cString += Val2Str( aRegF510[nPosF510][02], 16, 2 ) + cDelimit
	cString += AllTrim( aRegF510[nPosF510][03]) + cDelimit        
	cString += Val2Str( aRegF510[nPosF510][04], 16, 2 ) + cDelimit
   	
	If aRegF510[nPosF510][05]> 0   	
   		cString += Val2Str(aRegF510[nPosF510][05], 16, 3) + cDelimit				
	Else
		cString += "" + cDelimit					
	EndIf
	
	If aRegF510[nPosF510][06]> 0
		cString += Val2Str(aRegF510[nPosF510][06], 16, 4) + cDelimit
	Else
		cString += "" + cDelimit						
	EndIf
		
	cString += Val2Str( aRegF510[nPosF510][07], 16, 2 ) + cDelimit	
	cString += AllTrim( aRegF510[nPosF510][08]) + cDelimit 	   
	cString += Val2Str( aRegF510[nPosF510][09], 16, 2 ) + cDelimit

	If aRegF510[nPosF510][10]> 0
		cString += Val2Str(aRegF510[nPosF510][10], 16, 3) + cDelimit				
    Else
		cString += "" + cDelimit				    
    EndIf
    
	If aRegF510[nPosF510][11]> 0
		cString += Val2Str(aRegF510[nPosF510][11], 16, 4) + cDelimit				
    Else
		cString += "" + cDelimit				    
    EndIf    

	cString += Val2Str( aRegF510[nPosF510][12], 16, 2 ) + cDelimit			
	cString += AllTrim( aRegF510[nPosF510][13]) + cDelimit 	
	cString += AllTrim( aRegF510[nPosF510][14]) + cDelimit 
	cString += AllTrim( aRegF510[nPosF510][15]) + cDelimit 	
	cString += AllTrim( aRegF510[nPosF510][16]) + cDelimit 				
    cString += CRLF			   
       
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F510",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processos Referenciados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegF519( aWizard, aFilSel, nHdlTxt, aProcRef ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zero o array de processos referenciados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aProcRef := {}
       
EndDo                
(cAliasF510)->(DbCloseArea())

Return (aTotRegF)      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF519

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF519( aWizard, aFilSel, nHdlTxt, aProcRef )		

Local cAliasC84 := "C84"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"  
Local nX 		:= 0 

DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC84 )
(cAliasC84)->(DbSetOrder(1))

For nX := 1 to Len(aProcRef)  

	cChvNf :=  aProcRef[nX][01]+aProcRef[nX][02]+aProcRef[nX][03]

	If (cAliasC84)->( MsSeek( xFilial( "C84" ) + cChvNF ) )    
		While (cAliasC84)->(!Eof()) .And. (cAliasC84)->C84_ID+(cAliasC84)->C84_CSTPIS+(cAliasC84)->C84_CSTCOF == cChvNF 			 			
			If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC84)->	C84_NUMERO) )	    					

				//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
				//no sped contribuicoes
				If AllTrim( (cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
								
					//Registro F519
					cString += cDelimit
					cString += "F519" + cDelimit 			          			 //REG  	 		
					cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  //NUM_PROC   
					cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit  //IND_PROC
					cString += CRLF		
					
					If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
						AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
					EndIf	
		
					//Conta os registros para totalizar no bloco 9
					TaFContBlc("F519",aTotRegF)
					
					WrtStrTxt( nHdlTxt , @cString )
				EndIf			
			EndIf          			
			(cAliasC84)->(DbSkip())			
		EndDo	
	EndIf    
Next nX	

Return ( aTotRegF )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF525

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF525( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF525  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F525 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF525,0,aWizard,"F525")

While !(cAliasF525)->( Eof() )	

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf     
    
	cString += cDelimit
	cString += "F525" + cDelimit 
	cString += Val2Str( (cAliasF525)->C85_VLREC, 16, 2 ) + cDelimit
	cString += Alltrim((cAliasF525)->C85_INDREC) + cDelimit  				
	cString += Alltrim((cAliasF525)->C85_CNPJ) + cDelimit	
   //	cString += Alltrim((cAliasF525)->C85_CPF) + cDelimit		
	cString += Alltrim((cAliasF525)->C85_NUMDOC) + cDelimit	
	cString += Alltrim((cAliasF525)->( C1L_CODIGO )) + cDelimit		
	cString += Val2Str( (cAliasF525)->C85_VLRDE, 16, 2 ) + cDelimit	
	cString += Alltrim((cAliasF525)->CODPIS) + cDelimit	                                                            
	cString += Alltrim((cAliasF525)->CODCFS) + cDelimit	                                                            
	cString += Alltrim((cAliasF525)->C85_INFCOM) + cDelimit
	cString += Alltrim((cAliasF525)->C1O_CODIGO) + cDelimit	                                                            
    cString += CRLF																				
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F525",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )   	 	                      

	(cAliasF525)->(DbSkip())
    
EndDo                
(cAliasF525)->(DbCloseArea())

Return (aTotRegF) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF550

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF550( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF550  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 
Local aRegF550	  := {}
Local aTotRec	  := {}	
Local aProcRef	  := {}	
Local nPosF550	  := 0	 
Local nX		  := 0	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F550 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF550,0,aWizard,"F550")

While !(cAliasF550)->( Eof() )	

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf     
    
    aAdd (aRegF550,{})
	nPosF550 :=	Len(aRegF550)
	aAdd (aRegF550[nPosF550], "F550"	)		            //01
	aAdd (aRegF550[nPosF550], 0	)		                   	//02
	aAdd (aRegF550[nPosF550], (cAliasF550)->C17_CSTPIS ) 	//03
	aAdd (aRegF550[nPosF550], 0	)		                    //04
	aAdd (aRegF550[nPosF550], 0	)		                    //05
	aAdd (aRegF550[nPosF550], (cAliasF550)->C83_ALQPIS	)  	//06
	aAdd (aRegF550[nPosF550], 0	)		                    //07
	aAdd (aRegF550[nPosF550], (cAliasF550)->C17_CSTCOF )  	//08
    aAdd (aRegF550[nPosF550], 0	)		                   	//09
	aAdd (aRegF550[nPosF550], 0	)		                   	//10
 	aAdd (aRegF550[nPosF550], (cAliasF550)->C83_ALQCOF	)  	//11
	aAdd (aRegF550[nPosF550], 0	)					       	//12
	aAdd (aRegF550[nPosF550], (cAliasF550)->C01_CODIGO	)  	//13
	aAdd (aRegF550[nPosF550], (cAliasF550)->C0Y_CODIGO	)  	//14
	aAdd (aRegF550[nPosF550], (cAliasF550)->C1O_CODIGO	)  	//15
	aAdd (aRegF550[nPosF550], (cAliasF550)->C82_INFCOM	)  	//16
	
	While !(cAliasF550)->( Eof() )	 .And. aRegF550[nPosF550][03] == (cAliasF550)->C17_CSTPIS;       
									 .And. aRegF550[nPosF550][06] == (cAliasF550)->C83_ALQPIS;       
									 .And. aRegF550[nPosF550][08] == (cAliasF550)->C17_CSTCOF;
							    	 .And. aRegF550[nPosF550][11] == (cAliasF550)->C83_ALQCOF;       
									 .And. aRegF550[nPosF550][13] == (cAliasF550)->C01_CODIGO;
									 .And. aRegF550[nPosF550][14] == (cAliasF550)->C0Y_CODIGO;    
									 .And. aRegF550[nPosF550][15] == (cAliasF550)->C1O_CODIGO    									 
     	   
 	 	aRegF550[nPosF550][04] +=  (cAliasF550)->C83_VLDPIS  
 	 	aRegF550[nPosF550][05] +=  (cAliasF550)->C83_VBCPIS
 	 	aRegF550[nPosF550][07] +=  (cAliasF550)->C83_VLPIS
 	 	aRegF550[nPosF550][09] +=  (cAliasF550)->C83_VLDCOF
 	 	aRegF550[nPosF550][10] +=  (cAliasF550)->C83_VBCCOF
 	 	aRegF550[nPosF550][12] +=  (cAliasF550)->C83_VLCOF  
 	 		 			
		If ((aScan (aTotRec, {|aX| aX[1] == (cAliasF550)->C82_NUMDOC }))==0)
			AADD(aTotRec,{(cAliasF550)->C82_NUMDOC,(cAliasF550)->C83_VLREC})
		EndIf
		
		aRegF550[nPosF550][02] += (cAliasF550)->C83_VLREC 	 											
		
		If ((aScan (aProcRef, {|aX| aX[1] == (cAliasF550)->C82_ID .And. aX[2] == (cAliasF550)->C17_CSTPIS .And. aX[3] == (cAliasF550)->C17_CSTCOF }))==0)		    
			AADD(aProcRef,{(cAliasF550)->C82_ID,(cAliasF550)->C83_CSTPIS,(cAliasF550)->C83_CSTCOF})			    
		EndIf  
		
		(cAliasF550)->(DbSkip())

	EndDo
   
	cString += cDelimit	
	cString += aRegF550[nPosF550][01] + cDelimit 
  
	
	cString += Val2Str(  aRegF550[nPosF550][02], 16, 2 ) + cDelimit		
	cString += AllTrim( aRegF550[nPosF550][03]) + cDelimit                
	cString += Val2Str(  aRegF550[nPosF550][04], 16, 2 ) + cDelimit		
	cString += Val2Str(  aRegF550[nPosF550][05], 16, 2 ) + cDelimit		
	cString += Val2Str(  aRegF550[nPosF550][06], 8, 4 ) + cDelimit		
	cString += Val2Str(  aRegF550[nPosF550][07], 16, 2 ) + cDelimit			
	cString += AllTrim( aRegF550[nPosF550][08]) + cDelimit 	                
	cString += Val2Str(  aRegF550[nPosF550][09], 16, 2 ) + cDelimit			
	cString += Val2Str(  aRegF550[nPosF550][10], 16, 2 ) + cDelimit			
	cString += Val2Str(  aRegF550[nPosF550][11], 8, 4 ) + cDelimit			
	cString += Val2Str(  aRegF550[nPosF550][12], 16, 2 ) + cDelimit			
	cString += AllTrim( aRegF550[nPosF550][13]) + cDelimit 	
	cString += AllTrim( aRegF550[nPosF550][14]) + cDelimit 
	cString += AllTrim( aRegF550[nPosF550][15]) + cDelimit 	
	cString += AllTrim( aRegF550[nPosF550][16]) + cDelimit 				
    cString += CRLF																				
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F550",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processos Referenciados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegF559( aWizard, aFilSel, nHdlTxt, aProcRef ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zero o array de processos referenciados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aProcRef := {}
       
EndDo                
(cAliasF550)->(DbCloseArea())

Return (aTotRegF)      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF559

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF559( aWizard, aFilSel, nHdlTxt, aProcRef )		

Local cAliasC84 := "C84"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"  
Local nX 		:= 0 

DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC84 )
(cAliasC84)->(DbSetOrder(1))

For nX := 1 to Len(aProcRef)  

	cChvNf :=  aProcRef[nX][01]+aProcRef[nX][02]+aProcRef[nX][03]

	If (cAliasC84)->( MsSeek( xFilial( "C84" ) + cChvNF ) )    

		While (cAliasC84)->(!Eof()) .And. (cAliasC84)->C84_ID+(cAliasC84)->C84_CSTPIS+(cAliasC84)->C84_CSTCOF == cChvNF 			 			

			If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC84)->	C84_NUMERO) )	    					

				//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
				//no sped contribuicoes
				If AllTrim( (cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
								
					//Registro F559
					cString += cDelimit
					cString += "F559" + cDelimit 			           			//REG  	 		
					cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  //NUM_PROC   
					cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit  //IND_PROC
					cString += CRLF		
					
					If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
						AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
					EndIf	
		
					//Conta os registros para totalizar no bloco 9
					TaFContBlc("F559",aTotRegF)
					
					WrtStrTxt( nHdlTxt , @cString )
				EndIf			
			EndIf          
			
			(cAliasC84)->(DbSkip())
			
		EndDo
	
	EndIf    
Next nX	

Return ( aTotRegF )
 
//-------------------------------------------------------------------
/*/{Protheus.doc} RegF560

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF560( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF560  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 
Local aRegF560	  := {}
Local aTotRec	  := {}	
Local aProcRef	  := {}	
Local nPosF560	  := 0	 
Local nX		  := 0	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F560 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF560,0,aWizard,"F560")

While !(cAliasF560)->( Eof() )	

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf     
    
    aAdd (aRegF560,{})
	nPosF560 :=	Len(aRegF560)
	aAdd (aRegF560[nPosF560], "F560"	)		            //01
	aAdd (aRegF560[nPosF560], 0	)		                   	//02
	aAdd (aRegF560[nPosF560], (cAliasF560)->C17_CSTPIS ) 	//03
	aAdd (aRegF560[nPosF560], 0	)		                    //04
	aAdd (aRegF560[nPosF560], 0	)		                    //05
	aAdd (aRegF560[nPosF560], (cAliasF560)->C83_ALQPQT	)  	//06
	aAdd (aRegF560[nPosF560], 0	)		                    //07
	aAdd (aRegF560[nPosF560], (cAliasF560)->C17_CSTCOF )  	//08
    aAdd (aRegF560[nPosF560], 0	)		                   	//09
	aAdd (aRegF560[nPosF560], 0	)		                   	//10
 	aAdd (aRegF560[nPosF560], (cAliasF560)->C83_ALQCQT	)  	//11
	aAdd (aRegF560[nPosF560], 0	)					       	//12
	aAdd (aRegF560[nPosF560], (cAliasF560)->C01_CODIGO	)  	//13
	aAdd (aRegF560[nPosF560], (cAliasF560)->C0Y_CODIGO	)  	//14
	aAdd (aRegF560[nPosF560], (cAliasF560)->C1O_CODIGO	)  	//15
	aAdd (aRegF560[nPosF560], (cAliasF560)->C82_INFCOM	)  	//16
	
	While !(cAliasF560)->( Eof() )	 .And. aRegF560[nPosF560][03] == (cAliasF560)->C17_CSTPIS;       
									 .And. aRegF560[nPosF560][06] == (cAliasF560)->C83_ALQPQT;       
									 .And. aRegF560[nPosF560][08] == (cAliasF560)->C17_CSTCOF;
							    	 .And. aRegF560[nPosF560][11] == (cAliasF560)->C83_ALQCQT;       
									 .And. aRegF560[nPosF560][13] == (cAliasF560)->C01_CODIGO;
									 .And. aRegF560[nPosF560][14] == (cAliasF560)->C0Y_CODIGO;    
									 .And. aRegF560[nPosF560][15] == (cAliasF560)->C1O_CODIGO    									 
     	   
 	 	aRegF560[nPosF560][04] +=  (cAliasF560)->C83_VLDPIS  
 	 	aRegF560[nPosF560][05] +=  (cAliasF560)->C83_QTBPIS
 	 	aRegF560[nPosF560][07] +=  (cAliasF560)->C83_VLPIS
 	 	aRegF560[nPosF560][09] +=  (cAliasF560)->C83_VLDCOF
 	 	aRegF560[nPosF560][10] +=  (cAliasF560)->C83_QTBCOF
 	 	aRegF560[nPosF560][12] +=  (cAliasF560)->C83_VLCOF  
 	 		 			
		If ((aScan (aTotRec, {|aX| aX[1] == (cAliasF560)->C82_NUMDOC }))==0)
			AADD(aTotRec,{(cAliasF560)->C82_NUMDOC,(cAliasF560)->C83_VLREC})
		EndIf
		aRegF560[nPosF560][02] += (cAliasF560)->C83_VLREC
		
		If ((aScan (aProcRef, {|aX| aX[1] == (cAliasF560)->C82_ID .And. aX[2] == (cAliasF560)->C17_CSTPIS .And. aX[3] == (cAliasF560)->C17_CSTCOF}))==0)		    
			AADD(aProcRef,{(cAliasF560)->C82_ID,(cAliasF560)->C83_CSTPIS,(cAliasF560)->C83_CSTCOF})			    
		EndIf
 	 	 	                      	
		(cAliasF560)->(DbSkip())

	EndDo
   
	cString += cDelimit	
	cString += aRegF560[nPosF560][01] + cDelimit 

	cString += Val2Str(aRegF560[nPosF560][02], 16, 2 ) + cDelimit			
	cString += AllTrim(aRegF560[nPosF560][03]) + cDelimit 
	cString += Val2Str(aRegF560[nPosF560][04], 16, 2 ) + cDelimit			

	If aRegF560[nPosF560][05]> 0
		cString += Val2Str(aRegF560[nPosF560][05], 16, 3) + cDelimit				
    Else
		cString += "" + cDelimit				    
    EndIf   
    
   	If aRegF560[nPosF560][06]> 0
		cString += Val2Str(aRegF560[nPosF560][06], 16, 4) + cDelimit				
    Else
		cString += "" + cDelimit				    
    EndIf   

	cString += Val2Str(aRegF560[nPosF560][07], 16, 2 ) + cDelimit							
	cString += AllTrim(aRegF560[nPosF560][08]) + cDelimit 	
	cString += Val2Str(aRegF560[nPosF560][09], 16, 2 ) + cDelimit			

	If aRegF560[nPosF560][10]> 0
		cString += Val2Str(aRegF560[nPosF560][10], 16, 3) + cDelimit				
    Else
		cString += "" + cDelimit				    
    EndIf   
    
   	If aRegF560[nPosF560][11]> 0
		cString += Val2Str(aRegF560[nPosF560][11], 16, 4) + cDelimit				
    Else
		cString += "" + cDelimit				    
    EndIf   
		
	cString += Val2Str(aRegF560[nPosF560][12], 16, 2 ) + cDelimit			
	cString += AllTrim(aRegF560[nPosF560][13]) + cDelimit 	
	cString += AllTrim(aRegF560[nPosF560][14]) + cDelimit 
	cString += AllTrim(aRegF560[nPosF560][15]) + cDelimit 	
	cString += AllTrim(aRegF560[nPosF560][16]) + cDelimit 				
    cString += CRLF																				
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F560",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processos Referenciados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegF569( aWizard, aFilSel, nHdlTxt, aProcRef ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zero o array de processos referenciados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aProcRef := {}
       
EndDo                
(cAliasF560)->(DbCloseArea())

Return (aTotRegF)      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF569

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF569( aWizard, aFilSel, nHdlTxt, aProcRef )		

Local cAliasC84 := "C84"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"  
Local nX 		:= 0 

DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC84 )
(cAliasC84)->(DbSetOrder(1))

For nX := 1 to Len(aProcRef)  

	cChvNf :=  aProcRef[nX][01]+aProcRef[nX][02]+aProcRef[nX][03]

	If (cAliasC84)->( MsSeek( xFilial( "C84" ) + cChvNF ) )    
		While (cAliasC84)->(!Eof()) .And. (cAliasC84)->C84_ID+(cAliasC84)->C84_CSTPIS+(cAliasC84)->C84_CSTCOF == cChvNF 			 			
			If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC84)->	C84_NUMERO) )	    					

				//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
				//no sped contribuicoes
				If AllTrim( (cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")				
					//Registro F569
					cString += cDelimit
					cString += "F569" + cDelimit 			           			//REG  	 		
					cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  //NUM_PROC   
					cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit  //IND_PROC
					cString += CRLF		
					
					If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
						AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
					EndIf	
		
					//Conta os registros para totalizar no bloco 9
					TaFContBlc("F569",aTotRegF)
					
					WrtStrTxt( nHdlTxt , @cString )			
				EndIf
			EndIf          			
			(cAliasC84)->(DbSkip())			
		EndDo	
	EndIf    
Next nX	

Return ( aTotRegF )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF600

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF600( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF600  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F600 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF600,0,aWizard,"F600")

While !(cAliasF600)->( Eof() )	

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf     
    
	cString += cDelimit
	cString += "F600" + cDelimit 
	cString += AllTrim((cAliasF600)->C1Q_CODIGO) 		+ cDelimit 
	cString += AllTrim(Dt2Caract((cAliasF600)->C5I_DTRETE)) 		+ cDelimit 
    cString += Val2Str(  (cAliasF600)->C5I_VBCRET, 16, 4 ) + cDelimit			
	cString += Val2Str(  (cAliasF600)->C5I_VLRETE, 16, 2 ) + cDelimit			
	cString += AllTrim((cAliasF600)->C5I_CODREC) 		+ cDelimit 
	cString += AllTrim((cAliasF600)->C5I_NATREC) 		+ cDelimit 
	cString += AllTrim((cAliasF600)->C5I_CNPJ) 		+ cDelimit 
	cString += Val2Str(  (cAliasF600)->C5I_RETPIS, 16, 2 ) + cDelimit			
	cString += Val2Str(  (cAliasF600)->C5I_RETCOF, 16, 2 ) + cDelimit			
	cString += AllTrim((cAliasF600)->C5I_INDDEC)	  	+ cDelimit 
    cString += CRLF																				
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F600",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )   	 	                      

	(cAliasF600)->(DbSkip())
    
EndDo                
(cAliasF600)->(DbCloseArea())

Return (aTotRegF)

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF700

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF700( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF700  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F700 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF700,0,aWizard,"F700")

While !(cAliasF700)->( Eof() )	    
    
	cString += cDelimit
	cString += "F700" + cDelimit 	
	cString += AllTrim((cAliasF700)->C1S_CODIGO) + cDelimit
	cString += AllTrim((cAliasF700)->C4Q_IDNTOP) + cDelimit 
	cString += Val2Str( (cAliasF700)->C4Q_VLDPIS, 16, 2 ) + cDelimit			
	cString += Val2Str( (cAliasF700)->C4Q_VLDCOF, 16, 2 ) + cDelimit			
	cString += Val2Str( (cAliasF700)->C4Q_VLBCOP, 16, 2 ) + cDelimit					
	cString += AllTrim((cAliasF700)->C4Q_CNPJ) + cDelimit
	cString += AllTrim((cAliasF700)->C4Q_INFCOM) + cDelimit
    cString += CRLF																				
     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F700",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )   	 	                      

	(cAliasF700)->(DbSkip())
    
EndDo                
(cAliasF700)->(DbCloseArea())

Return (aTotRegF) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegF800

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegF800( aWizard, aFilSel, nHdlTxt,lGerF001,lAbreFil,cFilCNPJ)

Local cAliasF800  := GetNextAlias() 
Local cString	  := ""
Local cDelimit    := "|" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros F800 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasF800,0,aWizard,"F800")

While !(cAliasF800)->( Eof() )	 

	If !lGerF001
		
		cString += cDelimit
		cString += "F001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("F001",aTotRegF)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerF001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegF010( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf    
    
	cString += cDelimit
	cString += "F800" + cDelimit 	                    
	cString += AllTrim((cAliasF800)->C4B_INDNAT) + cDelimit 	
	cString += AllTrim(Dt2Caract((cAliasF800)->C4B_DTEVEN)) + cDelimit 	
	cString += AllTrim((cAliasF800)->C4B_CNPJ) + cDelimit 	  
	cString += AllTrim((cAliasF800)->C4B_PACONT) + cDelimit 	
	cString += AllTrim((cAliasF800)->C4D_CODIGO) + cDelimit 	
	cString += Val2Str( (cAliasF800)->C4B_VCRDPI, 16, 2 ) + cDelimit			
	cString += Val2Str( (cAliasF800)->C4B_VCRDCO, 16, 2 ) + cDelimit			
	cString += Val2Str( (cAliasF800)->C4B_PERCRD, 16, 2 ) + cDelimit			
	cString += CRLF	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("F800",aTotRegF)

	WrtStrTxt( nHdlTxt , @cString )   	 	                      

	(cAliasF800)->(DbSkip())
    
EndDo                
(cAliasF800)->(DbCloseArea())

Return (aTotRegF)
