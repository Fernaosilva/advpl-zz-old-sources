#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "BIXPROFILE.CH"  
#include "BIXDefs.ch"

    
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfVArea
Realiza a marcação ou desmarcação dos itens das listas de áreas e reflete
a opção para as listas de fatos e dimensões de acordo com o relacionamento
definido no fonte BIXModelagem. 

@param oView	Objeto visual. 
@param cIDView	Identificador do objeto visual. 
@param cField	Identificador do campo do objeto visual. 
@param xValue	Valor do campo do objeto visual. 
@param xEntity	Entidade ou lista de entidades a serem alteradas. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfVArea( oView, cIDView, cField, xValue, xEntity )                           
	Local oModelArea		:= oView:oModel:GetModel( "MODEL_AREA" ) 
	Local oModelFact 		:= oView:oModel:GetModel( "MODEL_FACT" )   
    Local aFacts			:= {}
    Local aSharedFacts		:= {}                                    
    Local aMarkedAreas		:= {}
    Local nEntity			:= 1   
	Local nPosition			:= 0  
	Local cFact				:= ""
    
  	Default xEntity			:= oModelArea:GetValue("AREA_ID")        

  	//-------------------------------------------------------------------
	// Recupera todas as áreas selecionadas.
	//------------------------------------------------------------------- 
	nPosition	:= oModelArea:GetLine() 
	
	For nEntity := 1 To oModelArea:Length() 
   		oModelArea:GoLine(nEntity) 
   		
   		If ( oModelArea:GetValue("AREA_MARK") )	  
            aAdd( aMarkedAreas, oModelArea:GetValue("AREA_ID") ) 
            EndIf
	Next nEntity 
	
	oModelArea:GoLine( nPosition ) 

  	//-------------------------------------------------------------------
	// Recupera todos as fatos da área e as fatos compartilhadas.
	//-------------------------------------------------------------------     
 	aFacts			:= BIXPrfRelation( xEntity, AREA, FACT )    
    aSharedFacts	:= BIXPrfRelation( aMarkedAreas, AREA, FACT )

  	//-------------------------------------------------------------------
	// Marca ou desmarca as fatos filhas da área. 
	//-------------------------------------------------------------------  
	nPosition	:= oModelFact:GetLine()
	
	For nEntity := 1 To Len( aFacts ) 
		If ( oModelFact:SeekLine( {{ "FACT_TABLE",aFacts[nEntity] }} ) )  
			cFact 	:= oModelFact:GetValue("FACT_TABLE") 
   
   			If ! ( xValue )  
			  	//-------------------------------------------------------------------
				// Desmarca as fatos das áreas que não forem compatilhadas.
				//-------------------------------------------------------------------    
				If ( aScan( aSharedFacts, {|x| AllTrim( cFact ) == x }) == 0 ) 
					oModelFact:SetValue( "FACT_MARK", xValue ) 
					oModelFact:LoadValue( "FACT_FROM", "" ) 
			   		oModelFact:LoadValue( "FACT_TO", "" )    
				EndIf   
			Else
				oModelFact:SetValue( "FACT_MARK", xValue )  
			EndIf
	   	EndIf 
	Next nEntity
	
	oModelFact:GoLine( nPosition )  
	
  	//-------------------------------------------------------------------
	// Seleciona as dimensões filhas das fatos que são filhas da área. 
	//-------------------------------------------------------------------  
    BIXPrfVFact( oView, cIDView, cField, xValue, aFacts )
             
	//-------------------------------------------------------------------
	// Atualiza a interface. 
	//-------------------------------------------------------------------  
	oView:Refresh("VIEW_FACT") 
Return .T.         


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFactAction
Realiza a marcação ou desmarcação dos itens da lista de fatos e a
validação da opção escolhida de acordo. Reflete a opção para a lista 
de dimensões de acordo com o relacionamento definido no fonte BIXModelagem. 

@param oView	Objeto visual. 
@param cIDView	Identificador do objeto visual. 
@param cField	Identificador do campo do objeto visual. 
@param xValue	Valor do campo do objeto visual. 
@param xEntity	Entidade ou lista de entidades a serem alteradas. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfVFact( oView, cIDView, cField, xValue, xEntity )
	Local oModelArea		:= oView:oModel:GetModel( "MODEL_AREA" )                            
	Local oModelFact 		:= oView:oModel:GetModel( "MODEL_FACT" )   
	Local oModelDimension 	:= oView:oModel:GetModel( "MODEL_DIMENSION" )     
	Local aMarkedFacts		:= {} 
	Local aMarkedArea		:= {}
	Local aArea				:= {}
	Local aFact 			:= {}
	Local cDimension		:= ""  
	Local cArea				:= ""
	Local aSharedDimensions	:= ""
	Local nEntity			:= 0 
	Local nPosition			:= 0  
	Local nFact				:= 0
	Local nArea 				:= 0
	Local lHasFather		:= .F.
	Local lMark				:= .F.

	Default xEntity		:= oModelFact:GetValue("FACT_TABLE")  
 
	lHasFather := ( Valtype( xEntity ) == "A" )

  	//-------------------------------------------------------------------
	// Identifica se deve marcar ou desmarcar as dimensões. 
	//-------------------------------------------------------------------  
   	If ( xValue ) 
   		//-------------------------------------------------------------------
   		// Identifica se alguma área da qual a fato é filha está marcada. 
		//-------------------------------------------------------------------      
   		If ! ( lHasFather ) 
   			//-------------------------------------------------------------------
			// Lista as áreas relacionadas com a fato selecionada. 
			//------------------------------------------------------------------- 
	   		aArea		:= BIXPrfRelation( xEntity, FACT, AREA )  
	   		nPosition	:= oModelArea:GetLine()  
	   		              
			For nEntity := 1 To Len( aArea ) 
				If ( oModelArea:SeekLine( {{ "AREA_ID", aArea[nEntity] }} ) )
					//-------------------------------------------------------------------
					// Identifica se alguma área está selecionada. 
					//-------------------------------------------------------------------  
			   		If ( oModelArea:GetValue("AREA_MARK") ) 
						lHasFather := .T. 
						Exit   
				    EndIf 
			   	EndIf 	   		
			Next nEntity  
			     			
		   	If ! ( lHasFather ) 
		   		If ( MsgYesNo( STR0035 + CRLF + STR0036 ) ) //"A área da qual esta fato pertence não foi incluída no perfil de extração."###"Deseja selecionar a área da fato?"       
					lHasFather := ( Len( aArea ) == 1 ) 
					
					If ! ( lHasFather )  
						//-------------------------------------------------------------------
						// Exibe a lista de áreas para o usuário selecionar. 
						//-------------------------------------------------------------------  	
						cArea 		:= BIXPrfSelArea( oModelFact:GetValue("FACT_TABLE") )
				   		lHasFather 	:= ! ( Empty( cArea ) )  

				   		If ( lHasFather )          
					   		If ( oModelArea:SeekLine( {{ "AREA_ID", cArea }} ) )
	                        	oModelArea:LoadValue( "AREA_MARK", .T. ) 	
							EndIf  
						EndIf 
					Else								
						oModelArea:LoadValue( "AREA_MARK", .T. ) 
					EndIf 					
				EndIf
			EndIf 			

			oModelArea:GoLine( nPosition )
		EndIf
		
	  	//-------------------------------------------------------------------
		// Identifica se a dimensão é filha de alguma fato selecionada. 
		//------------------------------------------------------------------- 
		If ( lHasFather )    
    		aDimensions	:= BIXPrfRelation( xEntity , FACT, DIMENSION )
			nPosition	:= oModelDimension:GetLine()  

			For nEntity := 1 To Len( aDimensions ) 
				If ( oModelDimension:SeekLine( {{ "DIMENSION_TABLE",aDimensions[nEntity] }} ) )
                	oModelDimension:SetValue( "DIMENSION_MARK", xValue )  
			   	EndIf 
			Next nEntity
             
			oModelDimension:GoLine( nPosition ) 
			  
			//-------------------------------------------------------------------
			// Atualiza a interface. 
			//-------------------------------------------------------------------   
			oView:Refresh("VIEW_AREA")
			oView:Refresh("VIEW_DIMENSION")
		Else	
			MsgInfo( STR0020 ) //"A fato não pode ser incluída no perfil de extração pois não está relacionada com nenhuma área selecionada."
			//-------------------------------------------------------------------
			// Inverte a marcação do campo. 
			//-------------------------------------------------------------------   
			oModelFact:SetValue( "FACT_MARK", ! xValue )  
			   
			//-------------------------------------------------------------------
			// Atualiza a interface. 
			//-------------------------------------------------------------------   
			oView:Refresh("VIEW_FACT") 
		EndIf    
	Else 
		//-------------------------------------------------------------------
		// Remove a configuração de períodos do fato.
		//-------------------------------------------------------------------   
		If !( lHasFather )
			oModelFact:LoadValue( "FACT_FROM", "" ) 
			oModelFact:LoadValue( "FACT_TO", "" )   
		EndIf          
	
	  	//-------------------------------------------------------------------
		// Recupera todos os fatos selecionados.
		//------------------------------------------------------------------- 
		nPosition	:= oModelFact:GetLine() 
		
		For nEntity := 1 To oModelFact:Length() 
	   		oModelFact:GoLine(nEntity) 
	   		
	   		If ( oModelFact:GetValue("FACT_MARK") )	  
	            aAdd( aMarkedFacts, oModelFact:GetValue("FACT_TABLE") ) 
            EndIf
		Next nEntity 
		
		oModelFact:GoLine( nPosition )          

	  	//-------------------------------------------------------------------
		// Desmarca as dimensões das fatos que não forem compatilhadas.
		//-------------------------------------------------------------------   
		aDimensions			:= BIXPrfRelation( xEntity , FACT, DIMENSION )
		aSharedDimensions	:= BIXPrfRelation( aMarkedFacts , FACT, DIMENSION )
		nPosition			:= oModelDimension:GetLine()

		For nEntity := 1 To Len( aDimensions ) 
			If ( oModelDimension:SeekLine( {{ "DIMENSION_TABLE",aDimensions[nEntity] }} ) )  
				cDimension 	:= oModelDimension:GetValue("DIMENSION_TABLE")   
				
				If ( aScan( aSharedDimensions, {|x| AllTrim( cDimension ) == x }) == 0 ) 
					oModelDimension:SetValue( "DIMENSION_MARK", xValue )  
				EndIf 
		   	EndIf 
		Next nEntity		

		oModelDimension:GoLine( nPosition )	

		//-------------------------------------------------------------------
		// Atualiza a interface. 
		//-------------------------------------------------------------------  
		oView:Refresh("VIEW_DIMENSION")

		//-------------------------------------------------------------------
		// Recupera todas as áreas selecionadas.
		//------------------------------------------------------------------- 
		nPosition	:= oModelArea:GetLine() 

		For nEntity := 1 To oModelArea:Length() 
	   		oModelArea:GoLine(nEntity) 
	
	   		If ( oModelArea:GetValue("AREA_MARK") )	  
	            aAdd( aMarkedArea, oModelArea:GetValue("AREA_ID") ) 
            EndIf
		Next nEntity 

		//-------------------------------------------------------------------
		// Desmarca as áreas cujas fatos não estão marcadas.
		//------------------------------------------------------------------- 
	    For nArea := 1 To Len(aMarkedArea)
	    	lMark := .F.
	    
	    	If ( oModelArea:SeekLine( {{ "AREA_ID", aMarkedArea[nArea] }} ) )
	    		aFact := BIXPrfRelation( oModelArea:GetValue("AREA_ID"), AREA, FACT )

	    		For nFact := 1 To Len(aFact)
	    			If ( oModelFact:SeekLine( {{ "FACT_TABLE", aFact[nFact] }} ) )
	    			 	If oModelFact:GetValue("FACT_MARK")
	    			 		lMark := .T.
	    			 	EndIf
	    			EndIF
	    		Next nFact
	    		
	    		If !(lMark)
	    			oModelArea:SetValue( "AREA_MARK", lMark )	    		
	    		EndIf
	    	EndIf
	    Next nArea

		oModelArea:GoLine( nPosition )	
		//-------------------------------------------------------------------
		// Atualiza a interface. 
		//-------------------------------------------------------------------   
		oView:Refresh("VIEW_AREA")
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfVDimension
Realiza a marcação ou desmarcação dos itens da lista de dimensões e a
validação da opção escolhida de acordo o relacionamento definido no 
fonte BIXModelagem. 

@param oView	Objeto visual. 
@param cIDView	Identificador do objeto visual. 
@param cField	Identificador do campo do objeto visual. 
@param xValue	Valor do campo do objeto visual. 
@param xEntity	Entidade ou lista de entidades a serem alteradas. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfVDimension(  oView, cIDView, cField, xValue, xEntity  )
	Local oModelArea		:= oView:oModel:GetModel( "MODEL_AREA" )                             
	Local oModelFact 		:= oView:oModel:GetModel( "MODEL_FACT" )   
	Local oModelDimension 	:= oView:oModel:GetModel( "MODEL_DIMENSION" ) 
  	Local aAreas			:= {}
  	Local aFacts			:= {} 
  	Local nEntity			:= 1  
  	Local nPosition			:= 0
  	Local lHasFather		:= .F. 
  	Local cArea				:= ""
  	
  	Default xEntity			:= oModelDimension:GetValue("DIMENSION_TABLE")    

  	//-------------------------------------------------------------------
	// Identifica se é uma seleção. 
	//-------------------------------------------------------------------                  
 	If ( xValue ) 
 		//-------------------------------------------------------------------
		// Identifica se algum fato do qual a dimensão é filha está marcado. 
		//------------------------------------------------------------------- 
    	aFacts		:= BIXPrfRelation( xEntity , DIMENSION, FACT )           
		nPosition	:= oModelFact:GetLine()
             
		For nEntity := 1 To Len( aFacts ) 
			If ( oModelFact:SeekLine( {{ "FACT_TABLE",aFacts[nEntity] }} ) )  
				If ( oModelFact:GetValue("FACT_MARK") )
   					lHasFather := .T. 
					Exit 
   				EndIf 
		   	EndIf 
		Next nEntity 
		
		oModelFact:GoLine( nPosition ) 

		If ! ( lHasFather )  
			lHasFather := MsgYesNo( STR0037 + CRLF + STR0038 ) //"Nenhum fato da qual esta dimensão está relacionada foi incluída no perfil de extração."###"Deseja selecionar uma fato?"       
			
			//-------------------------------------------------------------------
			// Identifica se será selecionada a fato manualmente. 
			//------------------------------------------------------------------- 
			If ( lHasFather ) 
				cFact 		:= BIXPrfSelFact( oModelDimension:GetValue("DIMENSION_TABLE") ) 
			  	lHasFather 	:= ! ( Empty( cFact ) ) 
			  
				If ( lHasFather )  
					//-------------------------------------------------------------------
					// Marca a fato selecionada. 
					//------------------------------------------------------------------- 
					nPosition	:= oModelFact:GetLine()
             
					If ( oModelFact:SeekLine( {{ "FACT_TABLE", cFact }} ) )  
                    	oModelFact:LoadValue( "FACT_MARK", .T. )
				   	EndIf 

					//-------------------------------------------------------------------
					// Lista as áreas relacionadas com a fato selecionada. 
					//------------------------------------------------------------------- 
					aAreas		:= BIXPrfRelation( cFact, FACT, AREA )  
			   		nPosition	:= oModelArea:GetLine()  
 
	                If ! ( Len( aAreas ) == 1 )  
						For nEntity := 1 To Len( aAreas ) 
							If ( oModelArea:SeekLine( {{ "AREA_ID", aAreas[nEntity] }} ) ) 
								//-------------------------------------------------------------------
								// Identifica se alguma área está selecionada. 
								//-------------------------------------------------------------------  
								If ( oModelArea:GetValue("AREA_MARK") ) 
									Exit
								Else   
									//-------------------------------------------------------------------
									// Exibe a lista de áreas para o usuário selecionar. 
									//-------------------------------------------------------------------  	
									cArea := BIXPrfSelArea( oModelFact:GetValue("FACT_TABLE") ) 
							   		
							   		If ! ( Empty( cArea ) ) 
								   		If ( oModelArea:SeekLine( {{ "AREA_ID", cArea }} ) )
				                        	oModelArea:LoadValue( "AREA_MARK", .T. )  
				                          	Exit		
										EndIf  
									Else
										oModelArea:LoadValue( "AREA_MARK", .T. )  
				      					Exit
									EndIf			
								EndIf	 
						   	EndIf 
						Next nEntity 
					Else 
						//-------------------------------------------------------------------
						// Marca a área relacionada com a fato selecionada. 
						//-------------------------------------------------------------------  
						If ( oModelArea:SeekLine( {{ "AREA_ID", aAreas[ Len(aAreas) ] }} ) ) 
                        	oModelArea:LoadValue( "AREA_MARK", .T. )
						EndIf 
					EndIf   

					oModelArea:GoLine( nPosition ) 
					oModelFact:GoLine( nPosition )
					
					//-------------------------------------------------------------------
					// Atualiza a interface. 
					//-------------------------------------------------------------------    
					oView:Refresh("VIEW_AREA")
					oView:Refresh("VIEW_FACT")
				Endif  
			EndiF 
			
			//-------------------------------------------------------------------
			// Impede a marcação da dimensão caso não seja filha de uma fato selecionada. 
			//------------------------------------------------------------------- 
			If ! ( lHasFather ) 
				MsgInfo( STR0021 ) //"A dimensão não pode ser incluída no perfil de extração pois não está relacionada com nenhuma fato selecionada."
				
				//-------------------------------------------------------------------
				// Inverte a marcação do campo. 
				//-------------------------------------------------------------------   
				oModelDimension:SetValue( "DIMENSION_MARK", ! xValue )
				
				//-------------------------------------------------------------------
				// Atualiza a interface. 
				//------------------------------------------------------------------- 	
				oView:Refresh("VIEW_DIMENSION")  
			EndIf 					
		EndIf  
	EndIf  
Return .T.  


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfSelFact
Permite que o usuário selecione uma fato relacionada com uma dimensão.

@param cDimension 	Dimensão da qual serão exibidas as fatos relacionadas.  

@return cFact		Tabela da fato selecionada. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfSelFact( cDimension )
	Local oDialog		:= Nil
    Local oBrowse   	:= Nil 
    Local aAllFacts		:= BIXGetFato()
	Local aFacts		:= {} 
    Local cFact			:= ""
	Local bOK  	   		:= {|| cFact := aFacts[oBrowse:nAt], oDialog:End() }
	Local bCancel  		:= {|| oDialog:End() } 
	Local bTable		:= {|| aFacts[oBrowse:nAt] }
	Local bDescription	:= {|| aAllFacts[aScan( aAllFacts, {|x| x[1] == aFacts[oBrowse:nAt] } )][3] }

	//-------------------------------------------------------------------
	// Recupera a lista de fatos relacionada com a dimensão informada. 
	//-------------------------------------------------------------------
	aFacts	:= BIXPrfRelation( cDimension , DIMENSION, FACT )    
  
	//-------------------------------------------------------------------
	// Monta a lista de fatos. 
	//-------------------------------------------------------------------		 	  
    DEFINE DIALOG oDialog TITLE STR0016 FROM 050, 150 TO 400,600 PIXEL //"Fatos"   
		DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aFacts NO REPORT NO LOCATE NO CONFIG DOUBLECLICK bOK OF oDialog
			ADD COLUMN oColumn DATA bTable 			TITLE STR0011 OF oBrowse 
			ADD COLUMN oColumn DATA bDescription 	TITLE STR0012 OF oBrowse 
		ACTIVATE FWBROWSE oBrowse
     ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F.,{},,,.F.,.F.,.F.,.T., .F. )
Return cFact 


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfSelArea
Permite que o usuário selecione uma área relacionada com uma fato.

@param cFact 		Fato da qual serão exibidas as área relacionadas.  

@return cArea		ID da área selecionada. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfSelArea( cFact )
	Local oDialog		:= Nil
    Local oBrowse   	:= Nil 
    Local aAllAreas		:= BIXGetModInfo()
	Local aAreas		:= {} 
    Local cArea			:= ""
	Local bOK  	   		:= {|| cArea := aAreas[oBrowse:nAt], oDialog:End() }
	Local bCancel  		:= {|| oDialog:End() } 
	Local bTable		:= {|| aAreas[oBrowse:nAt] }
	Local bDescription	:= {|| aAllAreas[aScan( aAllAreas, {|x| x[1] == aAreas[oBrowse:nAt] } )][3] }

	//-------------------------------------------------------------------
	// Recupera a lista de áreas relacionada com a fato informada. 
	//-------------------------------------------------------------------
	aAreas	:= BIXPrfRelation( cFact, FACT, AREA ) 
  
	//-------------------------------------------------------------------
	// Monta a lista de áreas. 
	//-------------------------------------------------------------------		 	  
    DEFINE DIALOG oDialog TITLE STR0009 FROM 050, 150 TO 400,600 PIXEL //"Áreas"   
		DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aAreas NO REPORT NO LOCATE NO CONFIG DOUBLECLICK bOK OF oDialog
			ADD COLUMN oColumn DATA bTable 			TITLE "ID" OF oBrowse 
			ADD COLUMN oColumn DATA bDescription 	TITLE STR0040 OF oBrowse 
		ACTIVATE FWBROWSE oBrowse
     ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F.,{},,,.F.,.F.,.F.,.T., .F. )
Return cArea 