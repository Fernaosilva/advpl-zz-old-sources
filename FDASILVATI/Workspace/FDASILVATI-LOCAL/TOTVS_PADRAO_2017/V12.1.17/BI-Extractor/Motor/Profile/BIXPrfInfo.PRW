#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "BIXPROFILE.CH"  
#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfGPeriod
Retorna o período específico definido para uma fato em um perfil de extração. 

@param cFact 		Fato que terá as datas de extração verificadas no profile.
@param aParameters 	Array obtido pela função BIXVerParam
 
@return aPeriod 	Data inicial e final de extração da fato informado. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfGPeriod( cFact, aParameters ) 
	Local aAllFacts 	:= BIXGetFato()  
	Local aFacts		:= {} 
	Local aPeriod		:= {} 
	Local cFrom			:= ""   
	Local cTo			:= ""  
	Local cTemp			:= ""    
	Local cDateFrom		:= aParameters[1]	 
	Local cDateTo		:= aParameters[2]    
	Local nFact			:= 1   
	Local lFact			:= .F. 
	Local lHistory		:= .F. 
 	Local lProfile		:= BIXPrfHasProfile( aParameters ) 

	Default	cFact		:= "" 

	//-------------------------------------------------------------------
	// Verifica se a entidade é uma fato. 
	//-------------------------------------------------------------------
	lFact := ( aScan( aAllFacts, {|x| AllTrim( x[1] ) == AllTrim( cFact ) } ) > 0 ) 

	If ( lFact )
		If ! ( BIXBELinkFSD() == 0 )
			//-------------------------------------------------------------------
			// Recupera um alias temporário. 
			//-------------------------------------------------------------------
			cTemp := GetNextAlias()     
		
			//-------------------------------------------------------------------
			// Executa a instrução SQL na tabela de períodos. 
			//-------------------------------------------------------------------
			DBUseArea(.T., "TOPCONN", TcGenQry(,, "SELECT HJJ_INFPER, HJJ_PERINI, HJJ_PERFIN FROM HJJ WHERE HJJ_CDFATO = '" + cFact + "'" ), cTemp, .T., .T.)
		 
			//-------------------------------------------------------------------
			// Recupera o período de extração da fato. 
			//-------------------------------------------------------------------			  
			If ! ( (cTemp)->( Eof() ) )
				If ( (cTemp)->HJJ_INFPER == "T" )
					cDateFrom 	:= (cTemp)->HJJ_PERINI
					cDateTo		:= (cTemp)->HJJ_PERFIN
					lHistory 	:= .T. 
				Endif 	
			EndIf
			
			//-------------------------------------------------------------------
			// Fecha o alias temporário. 
			//-------------------------------------------------------------------				
			(cTemp)->( DBCloseArea() )			
			BIXBEUnLinkFSD()
		EndIf
		
		If ! ( lHistory )
			//-------------------------------------------------------------------
			// Identifica se tem perfil de extração. 
			//-------------------------------------------------------------------
			If ( lProfile ) 
				If ( HRC->( DBSeek( Padr( AllTrim( aParameters[4] ), 6 ) ) ) ) 
			 		aFacts 		:= aBIToken( HRC->HRC_FACT, "|" )
			 		nFact		:= aScan( aFacts, {|x| x == AllTrim( cFact ) } )      
			 		
					//-------------------------------------------------------------------
					// Verifica se a fato foi incluída no profile. 
					//-------------------------------------------------------------------
					If ( nFact > 0 )   
						//-------------------------------------------------------------------
						// Recupera o intervalo da tabela adicional. 
						//------------------------------------------------------------------- 
		 				If ( HRB->( DBSeek( HRC->HRC_ID + aFacts[nFact] ) ) )   
		 					cFrom	:= AllTrim( HRB->HRB_INITIA )
		 					cTo  	:= AllTrim( HRB->HRB_FINAL )
		 				EndIf 
			
						//-------------------------------------------------------------------
						// Verifica se o intervalo é definido por expressão. 
						//-------------------------------------------------------------------			
					 	If ( ( ! ( Empty( cFrom ) ) .And. ! ( Empty( cTo ) ) ) ) 
					   		cDateFrom 	:= BIXEvalDate( cFrom, .T. ) 					   						 	 
					 	   	cDateTo	 	:= BIXEvalDate( cTo, .T. )  
			
							//-------------------------------------------------------------------
							// Verifica a ordem cronológica do intervalo. 
							//-------------------------------------------------------------------		
							If ( Empty( cFrom ) ) .Or. ( Empty( cTo ) ) .Or. ( cFrom > cTo )
								cDateFrom	:= aParameters[1]
						 		cDateTo		:= aParameters[2]	
						 	Else 
						 		BIXSysOut("BIXPrfGPeriod", STR0029 + AllTrim( HRC->HRC_TITLE ) + STR0030 + DToC( SToD( cDateFrom ) )  + STR0031 + DToC( SToD( cDateTo ) ) ) //"O intervalo do perfil ["###"] para extração da fato é de "###" até "
							EndIf 	
					 	EndIf			
					EndIf 	
			 	EndIf   
			EndIf  
			
			//-------------------------------------------------------------------
			// Fecha a área de trabalho temporária. 
			//-------------------------------------------------------------------			
			If ! ( Select( cTemp ) == 0 )
				(cTemp)->( DBCloseArea() )
			EndIf
		Endif 
	EndIf	
	
	aAdd( aPeriod, cDateFrom ) 
	aAdd( aPeriod, cDateTo ) 
Return aPeriod  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfGProfile
Retorna a relação de área X fato x dimensão de acordo com os valores
do perfil de extração.    
            
@param aParameters 	Array obtido pela função BIXVerParam

@return aProfile 	Relação de área X fato x dimensão. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfGProfile( aParameters ) 
	Local aProfile		:= {}    
	Local aAreas		:= {} 
	Local aFacts		:= {}
	Local aDimension	:= {}
	Local cAreas     	:= ""
	Local cFacts      	:= ""
	Local cDimensions	:= ""  
	Local nArea			:= 1
	Local nFact			:= 1
	Local nDimension	:= 1  
	Local nProfile		:= 1
	Local lProfile		:= BIXPrfHasProfile( aParameters ) 
	
	If ( lProfile )
		If ( HRC->( DBSeek( Padr( AllTrim( aParameters[4] ), 6 ) ) ) )  
	 		cAreas			:= HRC->HRC_AREA
	 		cFacts	   		:= HRC->HRC_FACT 
	 		cDimensions		:= HRC->HRC_DIMEN  
	
	 		//-------------------------------------------------------------------
			// Lista as áreas. 
			//-------------------------------------------------------------------  
			aAreas := aBIToken( cAreas, "|", .F.)		
	    	
	      	For nArea := 1 To Len( aAreas )  
	      		aAdd( aProfile, { aAreas[nArea], {} } )  
	      	Next nArea	
	
	 		//-------------------------------------------------------------------
			// Lista as fatos. 
			//-------------------------------------------------------------------   
	      	For nProfile := 1 To Len( aProfile )
	      	   	aFacts := BIXPrfRelation( aProfile[nProfile][1], AREA, FACT )	
	       	
		      	For nFact := 1 To Len( aFacts ) 
		      		If (  aFacts[nFact] $ cFacts )
		      	 		aAdd( aProfile[nProfile][2], { aFacts[nFact], {} } )   
		      	 	EndIf
		      	Next nFact 	
	      	Next nProfile
	      	
	 		//-------------------------------------------------------------------
			// Lista as dimensões. 
			//-------------------------------------------------------------------        
	       	For nProfile := 1 To Len( aProfile )
		      	For nFact := 1 To Len( aProfile[nProfile][2] ) 
					aDimension := BIXPrfRelation( aProfile[nProfile][2][nFact][1], FACT, DIMENSION )            
	         		
		    		For nDimension := 1 To Len( aDimension ) 
			      		If (  aDimension[nDimension] $ cDimensions )
			      	 		aAdd( aProfile[nProfile][2][nFact][2], aDimension[nDimension] )   
			      	 	EndIf
			      	Next nDimension 
		      	Next nFact 	
	   		Next nProfile 		
	   	EndIf     
	Else
		aProfile := BIXGetModInfo()
	EndIf 
Return aProfile  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfGType
Retorna o tipo de extração configurado no perfil. 

@param aParameters 	Array obtido pela função BIXVerParam
 
@return nType 		Tipo de extração (1=Completa, 2=Condicional). 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfGType( aParameters ) 
 	Local lProfile		:= BIXPrfHasProfile( aParameters ) 
 	Local nType			:= 1   
 	
	If ( lProfile ) 
    	nType := HRC->HRC_TYPE
	EndIf  	
Return nType 