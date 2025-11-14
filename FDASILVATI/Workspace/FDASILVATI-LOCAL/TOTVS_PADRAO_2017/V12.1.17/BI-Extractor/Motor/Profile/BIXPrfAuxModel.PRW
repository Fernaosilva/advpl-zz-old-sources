#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "BIXPROFILE.CH"  
#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLoadArea
Carrega o conteúdo da lista de áreas com base na relação definida 
no fonte BIXModelagem. 

@param oModel Objeto do modelo de dados do perfil de extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfMArea( oModel )    
	Local oModelArea	:= oModel:GetModel("MODEL_AREA")
	Local aAreas 		:= BIXGetModInfo()
	Local aMarkedAreas	:= {}
	Local cAreas		:= ""  
	Local nArea			:= 1  
	Local nOperation	:= oModel:GetOperation() 
	Local lMarked		:= .T. 	

	//-------------------------------------------------------------------
	// Ordena por ID. 
	//-------------------------------------------------------------------       
	aSort( aAreas,,, {|x,y| nBIVal(x[1]) < nBIVal(y[1]) })  
       
    //-------------------------------------------------------------------
	// Recupera os dados da área do perfil. 
	//-------------------------------------------------------------------  
	If ! ( nOperation == MODEL_OPERATION_INSERT ) 
		aMarkedAreas := aBIToken( HRC->HRC_AREA, "|", .F. )
	EndIf 

	//-------------------------------------------------------------------
	// Preenche o grid de áreas. 
	//-------------------------------------------------------------------
	For nArea := 1 To Len( aAreas )  
		If ! ( nArea == 1 )
			oModelArea:AddLine(.T.)    
			oModelArea:GoLine( oModelArea:Length() ) 
		EndIf
			
		If !( nOperation == MODEL_OPERATION_INSERT ) 		
	 		lMarked := !( aScan( aMarkedArea, {|x| x == aAreas[nArea][1]  } ) == 0 )
	 	EndIf   	
 		 
 		If !( nOperation == MODEL_OPERATION_DELETE )  
 			oModelArea:LoadValue( "AREA_MARK"  	, lMarked )  
			oModelArea:LoadValue( "AREA_ID"	   	, aAreas[nArea][1] )
			oModelArea:LoadValue( "AREA_TITLE"	, aAreas[nArea][3] )    
 		Else
 			oModelArea:ForceValue( "AREA_MARK"  , lMarked )  
			oModelArea:ForceValue( "AREA_ID"	, aAreas[nArea][1] )
			oModelArea:ForceValue( "AREA_TITLE"	, aAreas[nArea][3] )  			
 		EndIf  				                                     		  
	Next nArea 
	
    //-------------------------------------------------------------------
	// Restaura propriedades do modelo. 
	//------------------------------------------------------------------- 	
	oModelArea:GoLine(1)
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfMFact
Carrega o conteúdo da lista de fatos com base na relação definida 
no fonte BIXModelagem. 

@param oModel Objeto do modelo de dados do perfil de extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfMFact( oModel )  
	Local oModelFact	:= oModel:GetModel("MODEL_FACT")
	Local aFacts 		:= BIXGetFato() 
	Local aMarkedFacts	:= {}  
	Local cFacts		:= ""  
	Local cFrom			:= ""
	Local cTo	      	:= ""
	Local nFact			:= 1
	Local nOperation	:= oModel:GetOperation()  
	Local nAt			:= 0
	Local lMarked		:= .T.  
	Local lInsert		:= .F. 
 
 	//-------------------------------------------------------------------
	// Ordena por descrição. 
	//-------------------------------------------------------------------            
	aSort( aFacts,,, {|x,y| AllTrim( Upper(x[3]) ) < AllTrim( Upper(y[3]) ) }) 
  
    //-------------------------------------------------------------------
	// Recupera os dados da fato do perfil. 
	//-------------------------------------------------------------------  
	If ! ( nOperation == MODEL_OPERATION_INSERT )  
		cFacts	:= HRC->HRC_FACT  
	EndIf 
            
 	//-------------------------------------------------------------------
	// Recupera todos as fatos selecionados. 
	//-------------------------------------------------------------------    
	aMarkedFacts := aBIToken( cFacts, "|" )
   
	//-------------------------------------------------------------------
	// Preenche o grid de fatos. 
	//-------------------------------------------------------------------
	For nFact := 1 To Len( aFacts )  
		//-------------------------------------------------------------------
		// Verifica se a dimensão é sem conceito no Protheus. 
		//-------------------------------------------------------------------
		If ( cBIStr( aFacts[nFact][5] ) == "T" )
			Loop 
		EndIf 
 	  
		If ! ( nFact == 1 )
			oModelFact:AddLine(.T.) 
			oModelFact:GoLine( oModelFact:Length() )
		EndIf   
		
  		//-------------------------------------------------------------------
		// Verifica se a fato deve ser exibida selecionada.   
		//-------------------------------------------------------------------
		If !( nOperation == MODEL_OPERATION_INSERT ) 
	 		lMarked := ( AllTrim( aFacts[nFact][1] ) $ cFacts )
	 	EndIf  
	   	 
	  	cFrom 	:= ""
	 	cTo 	:= ""
	   			 	                                                	 	   
	 	If ( lMarked )      
	 		nAt 	:= aScan( aMarkedFacts, {|x| aFacts[nFact][1] $ x } )

	 		If ( nAt > 0 )
 				//-------------------------------------------------------------------
				// Recupera o intervalo da tabela adicional. 
				//------------------------------------------------------------------- 
 				If ( HRB->( DBSeek( oModel:GetValue( "MODEL_MAIN", "HRC_ID" ) + aFacts[nFact][1] ) ) )   
 					cFrom	:= AllTrim( HRB->HRB_INITIA )
 					cTo  	:= AllTrim( HRB->HRB_FINAL )
 				EndIf 
	 		EndIf 
	 	EndIf	 	 	 	   
		
		If !( nOperation == MODEL_OPERATION_DELETE )   
	  		oModelFact:LoadValue( "FACT_MARK"  , lMarked )
			oModelFact:LoadValue( "FACT_TABLE" , aFacts[nFact][1] )
			oModelFact:LoadValue( "FACT_TITLE"	, aFacts[nFact][3] )
			oModelFact:LoadValue( "FACT_FROM"	, cFrom ) 
			oModelFact:LoadValue( "FACT_TO"		, cTo )
		Else
			oModelFact:ForceValue( "FACT_MARK"  	, lMarked )
			oModelFact:ForceValue( "FACT_TABLE" 	, aFacts[nFact][1] )
			oModelFact:ForceValue( "FACT_TITLE"	, aFacts[nFact][3] )
			oModelFact:ForceValue( "FACT_FROM"		, cFrom ) 
			oModelFact:ForceValue( "FACT_TO"		, cTo )	
		EndIf 		
	Next nFact 
	
    //-------------------------------------------------------------------
	// Restaura propriedades do modelo. 
	//------------------------------------------------------------------- 	    
	oModelFact:GoLine(1) 
Return .T.
     

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfMDimension
Carrega o conteúdo da lista de dimensões com base na relação definida 
no fonte BIXModelagem. 

@param oModel Objeto do modelo de dados do perfil de extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfMDimension( oModel )
	Local oModelDimension	:= oModel:GetModel("MODEL_DIMENSION")
	Local aDimensions 		:= BIXGetDimensao()
	Local cDimensions		:= "" 
	Local cTable			:= ""
	Local nDimension		:= 1
	Local nOperation		:= oModel:GetOperation()   
	Local lMarked	   		:= .T.  
    
    //-------------------------------------------------------------------
	// Ordena por descrição. 
	//-------------------------------------------------------------------       
	aSort( aDimensions,,, {|x,y| AllTrim( Upper(x[3]) ) < AllTrim( Upper(y[3]) ) })
       
 	//-------------------------------------------------------------------
	// Recupera os dados da dimensão do perfil. 
	//-------------------------------------------------------------------  
	If ! ( nOperation == MODEL_OPERATION_INSERT )  
		cDimensions	:= HRC->HRC_DIMEN  
	EndIf  
	
	//-------------------------------------------------------------------
	// Preenche o grid de dimensões. 
	//-------------------------------------------------------------------
	For nDimension := 1 To Len( aDimensions )  
		If ! ( nDimension == 1 )  
			oModelDimension:AddLine(.T.) 
			oModelDimension:GoLine( oModelDimension:Length() ) 
		EndIf  
		
  		//-------------------------------------------------------------------
		// Verifica se a dimensão deve ser exibida selecionada.   
		//-------------------------------------------------------------------		  		
		If !( nOperation == MODEL_OPERATION_INSERT ) 
	 		lMarked := ( AllTrim( aDimensions[nDimension][1] ) $ cDimensions )
	 	EndIf  
           
        cTable := If( aDimensions[nDimension][4] == Nil .Or. aDimensions[nDimension][4] == "BIX", "", aDimensions[nDimension][4] )

		If !( nOperation == MODEL_OPERATION_DELETE ) 
	 		oModelDimension:LoadValue( "DIMENSION_MARK"  		, lMarked )
			oModelDimension:LoadValue( "DIMENSION_TABLE" 		, aDimensions[nDimension][1] )
	   		oModelDimension:LoadValue( "DIMENSION_TITLE"		, aDimensions[nDimension][3] )
	   		oModelDimension:LoadValue( "DIMENSION_PROTHEUS"	, cTable )		
   		Else
		 	oModelDimension:ForceValue( "DIMENSION_MARK"  	, lMarked )
			oModelDimension:ForceValue( "DIMENSION_TABLE" 	, aDimensions[nDimension][1] )
	   		oModelDimension:ForceValue( "DIMENSION_TITLE"	, aDimensions[nDimension][3] ) 
	   		oModelDimension:ForceValue( "DIMENSION_PROTHEUS", cTable )	   		
   		EndIf    	
	Next nFact  
	 
    //-------------------------------------------------------------------
	// Restaura propriedades do modelo. 
	//------------------------------------------------------------------- 		
	oModelDimension:GoLine(1)
Return .T.  
     

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfMValid
Faz a validação dos campos colocados no formulário do perfil.

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfMValid( oModel )
	Local nOperation	:= oModel:GetOperation()
	Local oModelArea	:= oModel:GetModel("MODEL_AREA")
	Local nEntity		:= 0
	Local lOk			:= .T.

	//-------------------------------------------------------------------
	// Validação Para operação de inserção.
	//-------------------------------------------------------------------
	If ( nOperation == MODEL_OPERATION_INSERT ) .Or. ( nOperation == MODEL_OPERATION_UPDATE )
		
		If nOperation == MODEL_OPERATION_INSERT
			//-------------------------------------------------------------------
			// Verifica se o código inserido não é um código reservado.
			//-------------------------------------------------------------------
			If oModel:GetValue( "MODEL_MAIN", "HRC_ID" ) == "BIXTSA"
				Help( ,, STR0045 + " - " + STR0054,, STR0055, 1, 0) // Atenção###"Campo Código"###'O Código BIXTSA está reservado para o Totvs Smart Analytics. Favor selecionar outro código.'       
				lOk := .F.
			EndIf
		EndIf
		
		//-------------------------------------------------------------------
		// Verifica se há alguma área selecionada.
		//-------------------------------------------------------------------
		If lOk
			lOk := .F.

			For nEntity := 1 To oModelArea:Length()
		   		oModelArea:GoLine(nEntity)

		   		If ( oModelArea:GetValue("AREA_MARK") )
					lOk := .T.
				EndIf
			Next nEntity

			If !lOk
				Help( ,, STR0045 + " - " + STR0064,, STR0065, 1, 0) // Atenção###Seção Áreas###"Não há nenhuma área selecionada, por favor selecione no mínimo uma área com suas respectivas fatos e dimensões desejadas"
			EndIf
		EndIf
	EndIf
Return lOk     