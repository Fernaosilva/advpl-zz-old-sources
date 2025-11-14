#INCLUDE "BIXTOTVSKPI.CH"
#INCLUDE "BIXDEFS.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtQueue
Monta a fila de extração de fatos e dimensões de uma área. 

@param aArea		Área que será extraída. 
@param aHistory	Lista de fatos e dimensões já extraídas. 
@param lPr
@return aQueue		Relação de fatos e dimensões de uma área. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXExtQueue( aArea, aHistory, lProfile )
	Local aQueue		:= {} 
	Local nFact			:= 0
	Local nDimension	:= 0
	
	Default aArea		:= {}
	Default aHistory	:= {}
	Default lProfile	:= .F.
	
	For nFact := 1 To Len( aArea[2] )
		aFact := aArea[2][nFact]
		
		If lProfile
			//-------------------------------------------------------------------
			// Insere as dimensões na fila. 
			//-------------------------------------------------------------------
			For nDimension := 1 To Len( aFact[2] )
				If ( aScan( aQueue, {|x| x == aFact[2][nDimension] } ) == 0 )
					If ( aScan( aHistory, {|x| x == aFact[2][nDimension] } ) == 0 )
						aAdd( aQueue, aFact[2][nDimension] ) 
						aAdd( aHistory, aFact[2][nDimension] )
					EndIf 
				EndIf 
			Next nDimension
		Else
			//-------------------------------------------------------------------
			// Insere as dimensões na fila. 
			//-------------------------------------------------------------------
			For nDimension := 1 To Len( aFact[6] )
				If ( aScan( aQueue, {|x| x == aFact[6][nDimension][1] } ) == 0 )
					If ( aScan( aHistory, {|x| x == aFact[6][nDimension][1] } ) == 0 )
						aAdd( aQueue, aFact[6][nDimension][1] ) 
						aAdd( aHistory, aFact[6][nDimension][1] )
					EndIf 
				EndIf 
			Next nDimension
		EndIf
		
		//-------------------------------------------------------------------
		// Insere as fatos na fila. 
		//-------------------------------------------------------------------
		If ( aScan( aQueue, {|x| x == aFact[1] } ) == 0 )
			If ( aScan( aHistory, {|x| x == aFact[1] } ) == 0 )
				aAdd( aQueue, aFact[1] )
				aAdd( aHistory, aFact[1] )	
			EndIf 
		EndIf
	 Next nFact 
Return aQueue

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtOrdQueue
Gerencia qual entidade deve ser extraída quando a entidade corrente
estive sendo extraída por outro processo. 

@param aQueue			Fila de extração. 
@param nEntity			Posição da entidade corrente na fila. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXExtOrdQueue( aQueue, nEntity )
	Local aAuxiliar	:= {}
	Local nPosition 	:= 0

	Default aQueue	:= {}
	Default nEntity	:= {}
	
	//-------------------------------------------------------------------
	// Verifica se a entidade está locada e a reordena na fila. 
	//-------------------------------------------------------------------		
	If ( BIXHasLock( aQueue[nEntity], "RUN" ) )
		For nPosition := nEntity To Len( aQueue )
			//-------------------------------------------------------------------
			// Seleciona uma entidade que não esteja bloqueada. 
			//------------------------------------------------------------------- 
			If ! ( BIXHasLock( aQueue[nPosition], "RUN" ) ) 
				aAuxiliar 				:= aQueue[nEntity]
				aQueue[nEntity] 		:= aQueue[nPosition]
				aQueue[nPosition]		:= aAuxiliar

				Exit
			EndIf 
		Next nPosition
	EndIf
Return aQueue