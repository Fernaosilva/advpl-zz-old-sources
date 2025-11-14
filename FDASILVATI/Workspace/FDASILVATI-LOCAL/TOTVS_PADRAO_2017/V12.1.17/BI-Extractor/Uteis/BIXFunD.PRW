#INCLUDE "PROTHEUS.CH"
#include "BIXFun.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvalDate 
Evalia um valor informado para definir se o valor ou expressões definida 
retorna uma data. 

@param xValue 	Valor a ser avaliado. 
@param lString 	Indica se deve retornar a data como string. 

@return xReturn Data retornada pela expressões em formato data ou string. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXEvalDate( xValue, lString )         
	Local cValue 		:= Upper( StrTran( AllTrim( xValue ), " ", "" ) )
	Local cParameter	:= ""
	Local nOpen			:= 0
	Local nClose		:= 0
	Local lValid		:= .T. 
	Local dValid    	:= Nil   
	Local xReturn		:= Nil
	Local bErro 		:= ErrorBlock( { || } )  

	Default xValue		:= "" 	
	Default lString		:= .F. 
	
	BEGIN SEQUENCE
		//-------------------------------------------------------------------
		// Não valida o parâmetro das funções complexas BIXFDAY e BIXLDAY.
		//-------------------------------------------------------------------
		If ( Left( cValue, 7 ) $ "BIFDAY(|BILDAY(" )
			//-------------------------------------------------------------------
			// Macroexecuta o conteúdo informado. 
			//------------------------------------------------------------------- 
			dValid := &( cValue )	
			
			//-------------------------------------------------------------------
			// Verifica se retornou uma data válida. 
			//------------------------------------------------------------------- 
			If ( ValType( dValid ) == "D" )
				lValid := ! Empty( DToS( dValid ) ) 
			EndIf 
		Else
			//-------------------------------------------------------------------
			// Força a conversão valor informado em data. 
			//------------------------------------------------------------------- 
	 		dValid 	:= xBIConvTo("D", cValue) 
	        
	       //-------------------------------------------------------------------
			// Verifica se retornou uma data válida. 
			//------------------------------------------------------------------- 
			lValid := ! Empty( DToS( dValid ) ) 
			
			If ! ( lValid ) 
				//-------------------------------------------------------------------
				// Verifica se foram utilizadas funções de manipulação de data. 
				//------------------------------------------------------------------- 
				If ( Left( cValue, 5 ) $ "DATE(|STOD(|CTOD(" )
					lValid := ( "DATE(" $ cValue )
					
					If !( lValid )
						nOpen 	:= At( "(", cValue )
						nClose	:= At( ")", cValue )
						
						If ( nOpen < nClose )						
							//-------------------------------------------------------------------
							// Encontra o parâmetro passado para as funções STOD ou CTOD. 
							//------------------------------------------------------------------- 
							cParameter := AllTrim( SubStr ( cValue, ( nOpen + 1 ), ( ( nClose - nOpen ) - 1 ) ) )
							
							//-------------------------------------------------------------------
							// Verifica o parâmetro da função é uma data válida.
							//------------------------------------------------------------------- 
							If ( ! Empty( cParameter ) )
								dValid 	:= xBIConvTo( "D", cParameter ) 
								
								If ( ValType( dValid ) == "D" )
									lValid := ! Empty( DToS( dValid ) ) 
								EndIf 
							EndIf						
						EndIf 
					EndIf
				
					If ( lValid )
						//-------------------------------------------------------------------
						// Macroexecuta o conteúdo informado. 
						//------------------------------------------------------------------- 
						dValid := &( cValue )	
						
						//-------------------------------------------------------------------
						// Verifica se retornou uma data válida. 
						//------------------------------------------------------------------- 
						If ( ValType( dValid ) == "D" )
							lValid := ! Empty( DToS( dValid ) ) 
						EndIf 
					EndIf
			 	EndIf
			EndIf
		EndIf

		//-------------------------------------------------------------------
		// Identifica a formato do retorno. 
		//------------------------------------------------------------------- 
		If !( lValid ) 
			xReturn := If( !lString, Nil, "" )
		Else
			xReturn := If( !lString, dValid, DToS( dValid ) )
		EndIf 
	END SEQUENCE
	ErrorBlock(bErro)
Return xReturn  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFirstDay
Retorna o primeiro dia do mês e ano solicitado. 
            
@param xDate 		Data ou Mês utilizado para definir a data.
@param nType 		Tipo de retorno. Ver função Lastday 

@return dDate 		Primeiro dia do mês. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXFirstDay( xDate, nType )
	Local dDate		:= Nil
	Local nYear 	:= Year( Date() )
	Local cDate		:= ""

	Default xDate 	:= Month( Date() )
	Default nType 	:= 0

	If ValType( xDate ) == "D"
		dDate := FirstDay( xDate, nType )
	Else
		//-------------------------------------------------------------------
		// Ajusta a data para o ano correto.
		//-------------------------------------------------------------------
		Do Case
			Case (xDate > 12)
				While( xDate > 12 )
					xDate := ( xDate - 12 )
					nYear	:= 	nYear + 1
				Enddo
			Case (xDate <= 0)
				While( xDate <= 0 )
					xDate := ( 12 + xDate )
					nYear	:= 	nYear - 1
				Enddo
		EndCase
	
		//-------------------------------------------------------------------
		// Calcula o primeiro dia do mês.
		//------------------------------------------------------------------- 		
		cDate := cBIStr( nYear ) + StrZero( xDate, 2 ) + "01"
		dDate := FirstDay( SToD( cDate ), nType )
	EndIf
	
Return dDate

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLastDay
Retorna o último dia do mês e ano solicitado.   
            
@param xDate 		Data ou Mês utilizado para definir a data.
@param nType 		Tipo de retorno. Ver função Lastday 

@return dDate 		Último dia do mês. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLastDay( xDate, nType ) 
	Local dDate		:= Nil
	Local nYear 	:= Year( Date() )
	Local cDate		:= ""

	Default xDate 	:= Month( Date() )
	Default nType 	:= 0
	
	If ValType( xDate ) == "D"
		dDate := LastDay( xDate, nType )
	Else
		//-------------------------------------------------------------------
		// Ajusta a data para o ano correto.
		//-------------------------------------------------------------------
		Do Case
			Case (xDate > 12)
				While( xDate > 12 )
					xDate := ( xDate - 12 )
					nYear	:= 	nYear + 1
				Enddo
			Case (xDate <= 0)
				While( xDate <= 0 )
					xDate := ( 12 + xDate )
					nYear	:= 	nYear - 1
				Enddo
		EndCase
	
		//-------------------------------------------------------------------
		// Calcula o último dia do mês.
		//------------------------------------------------------------------- 		
		cDate := cBIStr( nYear ) + StrZero( xDate, 2 ) + "01"
		dDate := LastDay( SToD( cDate ), nType )
	EndIf	
Return dDate  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXValidDate 
Evalia os possíveis valores para os campos De e Até da fato. 

@param oModel 	Objeto do modelo de dados do perfil de extração. 
@param cId   	ID do campo
@param xValue 	Valor informado.  

@return lValid	Indica se o valor informado é válido.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXValidDate( oModel, cId, xValue )        
	Local lValid 	:= .F.  
	Local dValid    := Nil 
	Local bErro 	:= ErrorBlock( { || } )
	  
	//-------------------------------------------------------------------
	// Valida se uma expressão foi informada. 
	//-------------------------------------------------------------------     
	lValid  := Empty( xValue )
	
	If ! ( lValid )    
		//-------------------------------------------------------------------
		// Valida se a expressão informada retorna uma data. 
		//------------------------------------------------------------------- 
		lValid := ! (  BIXEvalDate( xValue ) == Nil )  

		If ! ( lValid )
			oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", STR0006, STR0007, "", "") //"A expressão não retorna uma data." ### "Por favor, informe uma expressão de data. As funções Date(), SToD() e CTod() podem ser utilizadas."
		EndIf  
	EndIf
Return lValid    

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXValidFactPeriod
Evalia os valores informados nos campos De e Até da lista de fatos
para avaliar se são exibidos em ordem cronológica. 

@param oModel 	Objeto do modelo de dados do perfil de extração. 
   
@return lValid	Indica se o valor informado é válido.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXVldPerFact( oModel )  
	Local cFrom 	:= oModel:GetValue("FACT_FROM")
	Local cTo 		:= oModel:GetValue("FACT_TO") 
	Local lHasFrom  := ! Empty( cFrom )
	Local lHasTo	:= ! Empty( cTo )  
	Local lValid	:= .T. 
   
   	//-------------------------------------------------------------------
	// Valida se não é utilizado período por excessão. 
	//-------------------------------------------------------------------      
	lValid  := ( ! ( lHasFrom ) .And. ! ( lHasTo ) )

    If ! ( lValid )   
    	//-------------------------------------------------------------------
		// Valida se a data inicial e final foi informada. 
		//-------------------------------------------------------------------   
  		lValid  := ( lHasFrom ) .And. ( lHasTo ) 
    
      	If ( lValid )
	      	//-------------------------------------------------------------------
			// Valida se a ordem cronológica foi respeitada. 
			//-------------------------------------------------------------------    
      	 	lValid := ( BIXEvalDate( cFrom ) <= BIXEvalDate( cTo ) )   
      	 	
      	 	If ! ( lValid ) 
      	 		oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", STR0008, STR0009 + AllTrim( oModel:GetValue("FACT_TITLE") ) , "", "") //"A data inicial deve ser menor ou igual a data final de extração."###"Por favor, informe uma expressões que retorne valores válidos para a data inicial e final para a fato "
      	 	EndIf 
      	Else
   			 oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", STR0010, STR0011 + AllTrim( oModel:GetValue("FACT_TITLE") ) , "", "") //"As datas inicial e final para a extração da fato devem ser informadas."###"Por favor, informa a expressões para a data inicial e final de extração da fato "
      	EndIf
    EndIf     
Return lValid  
 
