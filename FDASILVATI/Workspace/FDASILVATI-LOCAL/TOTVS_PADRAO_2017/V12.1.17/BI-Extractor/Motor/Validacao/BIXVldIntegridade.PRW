#INCLUDE "BIXVLDINTEGRIDADE.CH" 
#INCLUDE "BIXDEFS.CH"

Static __lLog := SuperGetMV("MV_LOGBI",,.F.)

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVldIntegridade 
Verifica a integridade referencial das dimensões

@param cFact	Alias da fato para manutenção do campo
@param aLookUp	Array com os itens a serem validados 
@param cTable 	Alias da tabela de fluxo principal. 
@param cSeek   	Chave de pesquisa na tabela de fluxo principal. 		 

@author  BI TEAM
@version P11
@since   27/03/2012
/*/
//-------------------------------------------------------------------
Function BIXVldIntegridade( cAlias, aLookup, cTable, cSeek ) 
	Local aArea      	:= {}
	Local aKey			:= {}
	Local aCodomain		:= {}
	Local aDomain		:= {}
	Local nLookUp      	:= 1
	Local nField        := 1
	Local nIndex   		:= 1 
	Local nToken		:= 0
	Local cFact			:= ""
	Local cDomain		:= ""
	Local cDimension  	:= ""
	Local cKey  		:= ""  
	Local cEntity		:= "" 
	Local cCodomain		:= "" 
	Local cBranch 		:= "" 
	Local cValue		:= "" 
	Local lReliable		:= .T. 

	Default aLookup  	:= {}
	Default cAlias 		:= ""	
 	Default cTable 		:= ""            
	Default cSeek 		:= ""

	//-------------------------------------------------------------------
	// Valida a integridade do registro principal.  
	//------------------------------------------------------------------- 
	If ( ! Empty ( cTable ) .And. ! Empty( cSeek ) )            
		lReliable := ( cTable )->( MSSeek( cSeek ) )			

 		If ! ( lReliable )	
 			For nLookUp := 1 To Len( aLookup )
				aLookup[nLookUp][6] 	:= .F. 
   			
   				If ( __lLog )
   					//-------------------------------------------------------------------
					// Formata os valores para o log de validação de integridade.  
					//-------------------------------------------------------------------
					cFact		:= BIXFactFunc()
					cEntity		:= cBIStr( aLookup[nLookUp][4] )
					cCodomain	:= BIXIndKey( ( cTable )->( IndexKey() ) )
					cBranch		:= xFilial( cTable )
					cValue		:= Substr( cSeek, Len( cBranch ) + 1, Len( cSeek ) )

	   				//-------------------------------------------------------------------
					// Loga a falha na pré-validação de integridade.  
					//-------------------------------------------------------------------
					BIXLogAddInt( cFact, cEntity, cDomain, cCodomain, cBranch, cValue )	
				EndIf 
			Next nLookUp			 
 		EndIf
	EndIf 
         
   	If ( lReliable )     
		//-------------------------------------------------------------------
		// Valida a integridade entre a fato e cada lookup.  
		//------------------------------------------------------------------- 
		For nLookUp := 1 To Len( aLookup )
	   		aArea 		:= GetArea()	 
	   		aKey		:= {}
	   		aCodomain	:= {} 
	   		aDomain		:= {}
			nIndex		:= aLookup[nLookUp][2]   
			cDimension	:= AllTrim( aLookup[nLookUp][1] ) 
			cKey      	:= ""   
			
			DBSelectArea( cDimension ) 				

			If ( Select( cDimension ) > 0 ) 
				//-------------------------------------------------------------------
				// Define a ordem de pesquisa no contradomínio.  
				//-------------------------------------------------------------------  
				( cDimension )->( dbSetOrder( nIndex ) )
				
				//-------------------------------------------------------------------
				// Monta a chave de pesquisa no contradomínio.  
				//------------------------------------------------------------------- 
				For nField := 1 To Len( aLookup[nLookUp][3] )   
					cKey += &( aLookup[nLookUp][3][nField] )
					
					If ( __lLog )
						//-------------------------------------------------------------------
						// Lista os valores para o log de validação de integridade.  
						//-------------------------------------------------------------------	
						cDomain 	:= aLookup[nLookUp][3][nField]
						nToken		:= At( "->", cDomain )
						
						If ! ( nToken == 0 )
							cDomain := Substr( cDomain, nToken + 2 , Len( cDomain ) ) 
						EndIf 

						aAdd( aDomain, cDomain )
						aAdd( aKey, cKey )	
					EndIf 
				Next nField 

	      		//-------------------------------------------------------------------
				// Valida a existência do registro no contradomínio.  
				//-------------------------------------------------------------------  			
	   			If ! ( ( cDimension )->( DBSeek( xFilial( cDimension ) + cKey ) ) ) 
	   				aLookup[nLookUp][6] 	:= .F. 
	   			
	   				If ( __lLog )
	   					//-------------------------------------------------------------------
						// Formata os valores para o log de validação de integridade.  
						//-------------------------------------------------------------------
						cFact		:= BIXFactFunc()
						cEntity		:= cBIStr( aLookup[nLookUp][4] )
						cDomain		:= cBIConcatWSep( "+", aDomain )
						cCodomain	:= BIXIndKey( ( cDimension )->( IndexKey() ) )
						cBranch		:= xFilial( cDimension )
						cValue		:= cBIConcatWSep( "", aKey )
	
		   				//-------------------------------------------------------------------
						// Loga a falha na validação de integridade.  
						//-------------------------------------------------------------------
						BIXLogAddInt( cFact, cEntity, cDomain, cCodomain, cBranch, cValue )	
					EndIf
				Else
					aLookup[nLookUp][6] 	:= .T. 
	   			EndIf 
			EndIf
			
			RestArea( aArea )
		Next nLookUp
	EndIf 
Return lReliable 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGravaLookUp
Realiza a gravação dos campos LK_EMPTY, desde que haja falha na verificação
de integridade referencial.
               
@param cAliasFato		alias da fato para manutenção do campo
@param aVldInt	 		array com os itens a serem validados
@param lAliasOf   	Identifica se é um alias de outra dimensão não presente na FK da fato. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXGravaLookUp( cAlias, aLookup, lAliasOf )
	Local aArea			:= {}
	Local aField		:= {} 
	Local aKey			:= {}
	Local aUnifier		:= {}
	Local nLookup 		:= 0
	Local nField		:= 0 
	Local nFilial		:= 0
	
	Default aLookup  	:= {}
	Default cAlias 		:= ""	
	Default lAliasOf 	:= .F.     

	For nLookup := 1 To Len(aLookup)
		//-------------------------------------------------------------------
		// Verifica se o registro foi validado. 
		//-------------------------------------------------------------------  
		If ( aLookup[nLookup][6] )
			If ( aLookup[nLookup][1] == "SX5" ) 
				(cAlias)->&(aLookup[nLookup][5][1]) :=  &(aLookup[nLookup][3][2])
			Else     
				If ( lAliasOf )  
					//-------------------------------------------------------------------
					// Recupera os campos e valores da chave do lookup. 
					//------------------------------------------------------------------- 	
					aField	:= BIXAliasOf( aLookup[nLookup] )
       
  	  	 			//-------------------------------------------------------------------
					// Monta a chave e grava no campo do alias temporário.  
					//-------------------------------------------------------------------  
					(cAlias)->&(aLookup[nLookup][5][1]) := BIXBEPkOrigem( aField, aLookup[nLookup][1] )
				Else  
					AEval(aLookup[nLookup][5],{|x,i| (cAlias)->&(aLookup[nLookup][5][i]) :=  &(aLookup[nLookup][3][i])})
				EndIf 
			EndIf
		Else   
			If ( lAliasOf )  
				//-------------------------------------------------------------------
				// Recupera os campos e valores da chave do lookup. 
				//------------------------------------------------------------------- 			 
				aField	:= BIXAliasOf( aLookup[nLookup] )
				
  	  	 		//-------------------------------------------------------------------
				// Monta a chave e grava no campo do alias temporário.  
				//-------------------------------------------------------------------  
				(cAlias)->&(aLookup[nLookup][5][1]) := BIXBEPkOrigem( aField, aLookup[nLookup][1] )
			Else    
				//-------------------------------------------------------------------
				// Identifica se a chave é composta ou simples.   
				//-------------------------------------------------------------------  
				If ( Len(aLookup[nLookup][5]) == 2 )  
					AEval(aLookup[nLookup][5],{|x,i| (cAlias)->&(aLookup[nLookup][5][i]) := "" } )
				Else  
					//-------------------------------------------------------------------
					// Atribui LK_EMPTY para o primeiro campo e VAZIO para os demais.   
					//-------------------------------------------------------------------                                                                   
					(cAlias)->&(aLookup[nLookup][5][1]) := LK_EMPTY 		
					AEval(aLookup[nLookup][5],{|x,i| (cAlias)->&(aLookup[nLookup][5][i]) := "" }, 2 )
				EndIf
			EndIf 
		EndIf
	Next nLookup
Return              