#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFUN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainTable
Retorna a tabela principal do fluxo de extração de uma fato ou dimensão.                                          

@param cEntity, caracter, Entidade analisada 
@param cAttribute, caracter, Atributo analisado.   
@return cTable, caracter, Tabala principal do fluxo de extração.  

@author  Márcia Junko
@author  Valdiney V GOMES
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXMainTable( cEntity, cAttribute, lDimension ) 
	Local aDimension 	:= BIXGetDimensao()
	Local aFact   		:= BIXGetFato()
	Local cTable		:= ""
	Local nDimension 	:= 0
	Local nFact			:= 0

	Default cEntity		:= ""
	Default cAttribute	:= ""
	Default lDimension	:= .F. 
	
	If ! ( Empty( cEntity ) )
		//-------------------------------------------------------------------
		// Localiza a entidade nas dimensões.  
		//-------------------------------------------------------------------
	    nDimension := aScan( aDimension, {|x| x[1] == AllTrim( cEntity ) } )  
		
		If ( nDimension > 0 )
			//-------------------------------------------------------------------
			// Retorna a tabela do fluxo principal da dimensão. 
			//-------------------------------------------------------------------	
			cTable := aDimension[nDimension][4]
		Else
			//-------------------------------------------------------------------
			// Localiza a entidade nas fatos 
			//-------------------------------------------------------------------
	    	nFact := aScan( aFact, {|x| x[1] == AllTrim( cEntity ) } )  
			
			If ( nFact > 0 )
				//-------------------------------------------------------------------
				// Retorna a tabela do fluxo principal da fato. 
				//-------------------------------------------------------------------	
				If ( Empty( cAttribute ) )
					cTable := aFact[nFact][4]
				Else
					For nDimension := 1 To Len( aFact[nFact][6] )
						If ( aFact[nFact][6][nDimension][6]  == cAttribute )
							//-------------------------------------------------------------------
							// Retorna a tabela do fluxo principal de uma dimensão da fato. 
							//-------------------------------------------------------------------
							If ! ( lDimension )
								cTable := aFact[nFact][6][nDimension][4]	
							Else
								cTable := aFact[nFact][6][nDimension][1]
							EndIf
						EndIf 
					Next nDimension			
				Endif 	
			EndIf 	
		EndIf
	EndIf	
Return cTable   

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLGIField  
Retorna o nome do campo de log de inclusão e alteração de uma tabela. 

@return cField 	Nome do campo do log de alteração e inclusão. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLGIField( cTable, cLog )
	Local cField		:= ""
	
	Default cTable 	:= ""
 	Default cLog		:= "USERLGI"
 
 	If ( cLog == "USERLGI" ) 
 		//-------------------------------------------------------------------
		// Campo do log de inclusão. 
		//-------------------------------------------------------------------
		If ( Substr(cTable, 1, 1) == "S" )
			cField 	:= Substr(cTable,2) + "_USERLGI"
		Else
			cField 	:= cTable + "_USERGI"
		EndIf 
 	Else
 	 	//-------------------------------------------------------------------
		// Campo do log de alteração. 
		//-------------------------------------------------------------------
		If ( Substr(cTable, 1, 1) == "S" )
			cField 	:= Substr(cTable,2) + "_USERLGA"
		Else
			cField 	:= cTable + "_USERGA"
		EndIf 
 	EndIf
Return cField

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDifTime
Calcula a diferença entre duas datas informadas. 

@param dInitialDate	Data Inicial 
@param cInitialTime	Hora Inicial 
@param dFinalDate		Data Final 
@param cFinalTime		Hora Final
@param lDescription	Identifica se retorna a descrição do intervalo ou o 
						número de minutos transcorridos.
			
@return xTimeDiff		Número de minutos ou descrição do período transcorrido. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXDifTime( dInitialDate, cInitialTime, dFinalDate, cFinalTime, lDescription ) 
	Local xTimeDiff 		:= ""
	Local nMinute			:= 0
	Local nSecond			:= 0
	Local nDayToMinute		:= 0
	Local nHourToMinute		:= 0
	Local nTimeInMinute		:= 0
	Local nMinuteToHour		:= 0
	Local nSecondToInt		:= 0
	
	Default dInitialDate	:= Date()
	Default cInitialTime	:= Time()
	Default dFinalDate		:= Date()
	Default cFinalTime		:= Time()
	Default lDescription	:= .T. 

 	//-------------------------------------------------------------------
	// Considera o dia e hora atual para cálculo de período em aberto.  
	//------------------------------------------------------------------- 
	dFinalDate	:= If( Empty( dFinalDate ), Date(), dFinalDate )
	cFinalTime	:= If( Empty( cFinalTime ), Time(), cFinalTime )

 	//-------------------------------------------------------------------
	// Converte dias e horas para minutos e segundos.  
	//------------------------------------------------------------------- 
	nDayToMinute  	:= ( nBIVal( dFinalDate - dInitialDate ) ) * 1440 
	nHourToMinute 	:= ( nBIVal( Substr( cFinalTime, 1, 2 ) ) - nBIVal( Substr( cInitialTime, 1, 2 ) ) ) * 60
	nMinute       	:= ( nBIVal( Substr( cFinalTime, 4, 2 ) ) - nBIVal( Substr( cInitialTime, 4, 2 ) ) )  
	nSecond			:= ( nBIVal( Substr( cFinalTime, 7, 2 ) ) - nBIVal( Substr( cInitialTime, 7, 2 ) ) )
	nTimeInMinute	:= ( nDayToMinute + nHourToMinute + nMinute ) 

	If ! ( lDescription ) 
		//-------------------------------------------------------------------
		// Transforma o segundo em fração de minuto. 
		//------------------------------------------------------------------- 
		If ! ( nSecond == 0 )
			nSecondToInt := ( nSecond / 60 )
		EndIf 
		
		//-------------------------------------------------------------------
		// Calcula o tempo total. 
		//------------------------------------------------------------------- 	
		xTimeDiff := Round( nTimeInMinute + nSecondToInt, 2 )
	Else
		//-------------------------------------------------------------------
		// Calcula a quantidade minutos quando segundos são negativos. 
		//------------------------------------------------------------------- 
		If ( nSecond < 0 ) 
			nTimeInMinute := nTimeInMinute - 1
			nSecond		:= 60 + nSecond
		EndIf 

		//-------------------------------------------------------------------
		// Expressa a diferença em horas, minutos e segundos. 
		//------------------------------------------------------------------- 	
		If ( nTimeInMinute == 0 )
			xTimeDiff := cBIStr( nSecond ) + "s"
		Else	
			If ( nTimeInMinute < 60 ) 
				xTimeDiff := cBIStr( nTimeInMinute ) + "m" + cBIStr( nSecond ) + "s"
			Else
				nMinuteToHour := Int( nTimeInMinute / 60 )
				xTimeDiff 		:= cBIStr( nMinuteToHour ) + "h" + cBIStr( Mod( nTimeInMinute, 60 ) ) + "m" + cBIStr( nSecond ) + "s"	
			EndIf 
		EndIf
	EndIf 	
Return xTimeDiff

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetEntName
Retorna a descrição de uma entidade do modelo de dados. 

@param cEntity		Identificador da entidade que será procurada. 
@return cName 		Descrição da entidade procurada. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXGetEntName( cEntity )  
	Local cName			:= ""
	Local nEntity			:= 0
	Local aAreas 			:= BIXAreas()
	Local aFacts 			:= BIXGetFato() 
	Local aDimensions		:= BIXGetDimension() 
	
	Default cEntity		:= ""
	
	//-------------------------------------------------------------------
	// Verifica se a entidade é uma área. 
	//-------------------------------------------------------------------	
	nEntity := aScan( aAreas, {|x| x[1] == AllTrim( cEntity ) } ) 
	
	If ( nEntity > 0 )
		cName := aAreas[nEntity][3]
	Else
		//-------------------------------------------------------------------
		// Verifica se a entidade é uma fato. 
		//-------------------------------------------------------------------	
		nEntity := aScan( aFacts, {|x| x[1] == AllTrim( cEntity ) } )    
		
		If ( nEntity > 0 )
			cName := STR0005 + aFacts[nEntity][3] //"Fato "
		Else 
			//-------------------------------------------------------------------
			// Verifica se a entidade é uma dimensão. 
			//-------------------------------------------------------------------	
			nEntity := aScan( aDimensions, {|x| x[1] == AllTrim( cEntity ) } )   
			
			If ( nEntity > 0 )
				cName := aDimensions[nEntity][3]
			EndIf 	
		EndIf 
	EndIF
Return cName

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXParamTrim
Retorna String com um, ou mais, elemento(s) com seu tamanho modificado e entre aspas simples para ser 
utilizado dentro de uma clausula IN (WHERE) em um SELECT no banco de dados.

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@param @cInfo, Informação(oes) que estarão dentro do IN do SELECT, entre aspas e com o tamanho adaptado.
	   @cPipe, Caracter que será avaliada pela função StrTokArr()
@return String com um, ou mais, elemento(s) com seu tamanho modificado e entre aspas simples para ser 
		utilizado dentro de uma clausula IN (WHERE) em um SELECT no banco de dados.
/*/                
//-------------------------------------------------------------------
Function BIXParamTrim(cInfo,cPipe)
Local aAux := {}
Local cRet := ""  
Local nInd := 0     

	aAux := StrTokArr(cInfo, cPipe)
	
	For nInd := 1 To Len(aAux)
		If nInd == Len(aAux)
			cRet += "'"+AllTrim(aAux[nInd])+"'"
		Else
			cRet += "'"+AllTrim(aAux[nInd])+"',"
		EndIf
	Next nInd
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBookLoad
Carrega o livro digitado anteriormente pelo usuario. Se não existir retorna vazio.

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return (String) Livro
/*/
//-------------------------------------------------------------------  
function BIXBookLoad()
	Local cRet := "BIX"

	If ( HNA->( DBseek( xFilial("HNA") + "BIX_LIV_") ) )
		cRet := HNA->HNA_CODVGE
	EndIf
return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFactFunc
Retorna a função de extração de uma entidade. 

@param cEntity			Entidade corrente. 
@return cFunction 	Função de extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXFactFunc()  
	Local aFact 		:= BIXGetFato() 
	Local nEntity		:= 0
	Local cFact		:= ""

	//-------------------------------------------------------------------
	// Localiza a fato ou dimensão e retorna a função do extrator. 
	//------------------------------------------------------------------- 	
	nEntity := aScan( aFact, {|x| Upper( x[2] ) == Upper( AllTrim( ProcName( 5 ) ) ) } )   
	
	If ! ( nEntity == 0 )
		cFact := aFact[nEntity][1]		
	EndIf 
Return cFact

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIndKey
Retorna um índice sem o campo filial. 

@param cIndex		Entidade corrente. 
@return cKey 		Função de extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXIndKey( cIndex )  
	Local aKey  		:= {} 
	Local nToken		:= 0
	Local cKey			:= ""
	
	Default cIndex	:= ""

  	//-------------------------------------------------------------------
	// Remove o campo filial da chave. 
	//-------------------------------------------------------------------  
  	aKey		:= aBIToken( cIndex, "+" ) 
  	nToken 	:= aScan( aKey, {|x| "_FILIAL" $ x } )	 

	If ! ( nToken == 0 )     
 		aDel( aKey, nToken ) 
  		ASize( aKey, Len( aKey ) - 1 )
  	EndIf 
  	
  	//-------------------------------------------------------------------
	// Retorna o índice no formato de entrada. 
	//-------------------------------------------------------------------  	
  	cKey := cBIConcatWSep( "+", aKey )
Return cKey

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAliasOf
Monta uma lista contendo a relação dos campos do fluxo principal com 
os campos da chave das dimensões 'Alias De'. 
               
@param  aVldInt	Lista com campos da validação de integridade. 
@Return aField  Lista do tipo chave e valor contendo os campos da chave
				do das dimensões 'Alias De' e o valor passado pelo fluxo
				principal. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXAliasOf( aVldInt )
	Local aField		:= {} 
	Local aKey			:= {}
	Local nField		:= 0 
	Local nFilial		:= 0
 
	//-------------------------------------------------------------------
	// Recupera a chave do alias principal. 
	//-------------------------------------------------------------------   
	aField		:= {} 
  	aKey  		:= StrTokArr( BIXBEX2Unico( aVldInt[1] ), "+" ) 
  	nFilial 	:= aScan( aKey, {|x| "_FILIAL" $ x } )	 
  				 
 	//-------------------------------------------------------------------
	// Remove o campo filial. 
	//-------------------------------------------------------------------   
	If ! ( nFilial == 0 )     
 		aDel( aKey, nFilial ) 
  		ASize( aKey, Len( aKey ) - 1 )
  	EndIf 	     
  	 		
  	//-------------------------------------------------------------------
	// Relaciona o valor dos campos do fluxo com os campos do alias.  
	//-------------------------------------------------------------------  			     
 	For nField := 1 To Len( aKey )   
  		aAdd( aField, { aKey[ nField ], &( aVldInt[3][nField] ) } ) 
  	Next nField 
Return aField      

