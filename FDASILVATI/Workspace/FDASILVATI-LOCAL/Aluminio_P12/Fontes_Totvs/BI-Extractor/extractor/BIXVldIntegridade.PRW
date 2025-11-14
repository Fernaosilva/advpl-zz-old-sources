#INCLUDE "BIXVLDINTEGRIDADE.CH" 
#INCLUDE "BIXDEFMSGREJ.CH"
#INCLUDE "BIXDEFS.CH"

Static lLog := SuperGetMV("MV_LOGBI",,.F.)
Static aCbxValue := {}

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVldIntegridade
Retorna a função de extração de uma entidade. 

@param cFact		Alias da fato para manutenção do campo
@param aLookup		Array com os itens a serem validados 
@param cTable 		Alias da tabela de fluxo principal. 
@param cSeek   	Chave de pesquisa na tabela de fluxo principal. 	 

@author  BI TEAM
@since   16/01/2015
/*/
//-------------------------------------------------------------------
Function BIXVldIntegridade( cAlias, aLookup, cTable, cSeek ) 
	Local aArea      		:= {}
	Local aKey				:= {}
	Local aCodomain		:= {}
	Local aDomain			:= {}
	Local nLookUp      	:= 1
	Local nField        	:= 1
	Local nIndex   		:= 1 
	Local nToken			:= 0
	Local cFact			:= ""
	Local cDomain			:= ""
	Local cDimension  	:= ""
	Local cKey  			:= ""  
	Local cEntity			:= "" 
	Local cCodomain		:= "" 
	Local cBranch 		:= "" 
	Local cValue			:= "" 
	Local lReliable		:= .T. 

	Default aLookup  		:= {}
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
   			
   				If ( lLog )
   					//-------------------------------------------------------------------
					// Formata os valores para o log de validação de integridade.  
					//-------------------------------------------------------------------
					cFact		:= BIXFact()
					cEntity	:= cBIStr( aLookup[nLookUp][4] )
					cCodomain	:= BIXKey( ( cTable )->( IndexKey() ) )
					cBranch	:= xFilial( cTable )
					cValue		:= Substr( cSeek, Len( cBranch ) + 1, Len( cSeek ) )

	   				//-------------------------------------------------------------------
					// Loga a falha na pré-validação de integridade.  
					//-------------------------------------------------------------------
					BIXLogIntegrity( cFact, cEntity, cDomain, cCodomain, cBranch, cValue )	
				EndIf 
			Next nLookUp			 
 		EndIf
	EndIf 
         
   	If ( lReliable )     
		//-------------------------------------------------------------------
		// Valida a integridade entre a fato e cada lookup.  
		//------------------------------------------------------------------- 
		For nLookUp := 1 To Len( aLookup )
	   		aArea 			:= GetArea()	 
	   		aKey			:= {}
	   		aCodomain		:= {} 
	   		aDomain		:= {}
			nIndex			:= aLookup[nLookUp][2]   
			cDimension		:= AllTrim( aLookup[nLookUp][1] ) 
			cKey      		:= ""   
			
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
					
					If ( lLog )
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
	   			
	   				If ( lLog )
	   					//-------------------------------------------------------------------
						// Formata os valores para o log de validação de integridade.  
						//-------------------------------------------------------------------
						cFact		:= BIXFact()
						cEntity	:= cBIStr( aLookup[nLookUp][4] )
						cDomain	:= cBIConcatWSep( "+", aDomain )
						cCodomain	:= BIXKey( ( cDimension )->( IndexKey() ) )
						cBranch	:= xFilial( cDimension )
						cValue		:= cBIConcatWSep( "", aKey )
	
		   				//-------------------------------------------------------------------
						// Loga a falha na validação de integridade.  
						//-------------------------------------------------------------------
						BIXLogIntegrity( cFact, cEntity, cDomain, cCodomain, cBranch, cValue )	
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
/*/{Protheus.doc} BIXFact
Retorna a função de extração de uma entidade. 

@param cEntity			Entidade corrente. 
@return cFunction 	Função de extração. 

@author  Valdiney V GOMES
@since   16/01/2015
/*/
//-------------------------------------------------------------------
Static Function BIXFact()  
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
/*/{Protheus.doc} BIXKey
Retorna um índice sem o campo filial. 

@param cIndex		Entidade corrente. 
@return cKey 		Função de extração. 

@author  Valdiney V GOMES
@since   22/01/2015
/*/
//-------------------------------------------------------------------
Static Function BIXKey( cIndex )  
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
/*/{Protheus.doc} BIXGravaLookup
Realiza a gravação dos campos LK_EMPTY, desde que haja falha na verificação
de integridade referencial. 

@param cAlias		Alias da fato para manutenção do campo
@param  aLookup	Array com os itens a serem validados

@author  BI TEAM
@since   27/03/2012
/*/
//-------------------------------------------------------------------
Function BIXGravaLookup( cAlias, aLookup )
	Local nLookup 	:= 0
	
	Default cAlias	:= ""
	Default aLookup	:= {}
	
	//-------------------------------------------------------------------
	// Para cada lookup.
	//------------------------------------------------------------------- 
	For nLookup := 1 To Len( aLookup )
		//-------------------------------------------------------------------
		// Grava os valores para os lookups validados.  
		//------------------------------------------------------------------- 
		If ( aLookup[nLookup][6] )	
			If ( aLookup[nLookup][1] == "SX5" )
				(cAlias)->&(aLookup[nLookup][5][1]) :=  &(aLookup[nLookup][3][2])
			Else
				AEval( aLookup[nLookup][5], {|x,i| (cAlias)->&(aLookup[nLookup][5][i]) :=  &(aLookup[nLookup][3][i]) } )
			EndIf	
		Else
			//-------------------------------------------------------------------
			// Grava os valores para os lookups não validados.  
			//-------------------------------------------------------------------
			If ( Len(aLookup[nLookup][5]) == 2 )
				AEval(aLookup[nLookup][5],{|x,i| (cAlias)->&(aLookup[nLookup][5][i]) := "" })
			Else                                                                    
				(cAlias)->&(aLookup[nLookup][5][1]) := LK_EMPTY
				AEval(aLookup[nLookup][5],{|x,i| (cAlias)->&(aLookup[nLookup][5][i]) := "" },2)
			EndIf
		EndIf
	Next nLookup
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCriaLog
Realiza a gravação dos campos LK_EMPTY, desde que haja falha na verificação
de integridade referencial. Tratamento acrescentado para validação de regra
de negócios - Na sétima posição do array de validação (aLookup) no caso de 
numérico, não será gerado log do registro. Caso caracter, a mensagem será 
personalizada conforme regra de negócio específica. Se não informada, o
tratamento permanece padrão.

@author  BI TEAM
@version P11
@since   27/03/2012
@param   aLookup, array com os itens validados
         cMsg, Mensagem inicial
/*/
//-------------------------------------------------------------------
Function BIXCriaLog(aLookup, cMsg)
	/*
	Local   cRotina   := ""
	Local   cChave    := ""
	Local   lRet      := .T.
	Local   nX        := 1
	Local   nY        := 1
	Local   nZ        := 1
	Local   nLenCpos  := 0
	
	DEFAULT cMsg      := " "
	
	// Se o parametro estiver como Falso - Aborta a rotina (não loga) 
	If !SuperGetMV("MV_LOGBI",,.T.)
		Return       
		
	EndIf
	
	cRotina := ProcName(4)
	
	// Percorre cada array recebido como parâmetro
	For nX := 1 To Len(aVldInt)
		
		// Percorre cada item do array de validação
		For nY := 1 To Len(aVldInt[nX])
			cChave   := ""
			nLenCpos := Len(aVldInt[nX][nY])
			
			// Validação específica para BIXPoder3 (regra de negócio) - não deve gerar log neste caso
			If !aVldInt[nX][nY][6] .And. nLenCpos > 6 .And. Valtype(aVldInt[nX][nY][7]) == "N"
				exit
			EndIf
			
			// Se o registro for inválido, aciona o mecanismo de Log
			If !aVldInt[nX][nY][6]
			
				Do case
				    
					Case nLenCpos = 6 .Or. Empty(aVldInt[nX][nY][7])// Caso seja Log utilizando validação de integridade
						// Imprime a linha incial do log
						IIf(lRet, BIXLogMsgRej(cRotina,cMsg ),)
			
						For nZ := 1 To Len(aVldInt[nX][nY][3])
							cAux := &(aVldInt[nX][nY][3][nZ])
							If cAux != Nil
								cChave += cAux
							EndIf
						Next nZ
				
						// Log do item
						If !Empty(cChave)
							BIXLogMsgRej(cRotina, AllTrim(GetMsg(aVldInt[nX][nY][4]) + cChave + GetMsg(ID_MSGNENCE) + aVldInt[nX][nY][1]) ) // Log
						Else
							BIXLogMsgRej(cRotina, AllTrim(GetMsg(aVldInt[nX][nY][4]) + cChave + GetMsg(ID_MSGNESPR) ) ) // Log
						EndIf
						lRet := .F. 			
					Case nLenCpos > 6 .And. !Empty(aVldInt[nX][nY][7]) // Caso seja Log utilizando validação de regra de negócio
	
						// Log do item
						IIf(lRet, BIXLogMsgRej(cRotina,cMsg ),)
	
						For nZ := 1 To Len(aVldInt[nX][nY][3])
							cAux := &(aVldInt[nX][nY][3][nZ])
							If cAux != Nil
								cChave += cAux
							EndIf
						Next nZ
				
						BIXLogMsgRej(cRotina, AllTrim(GetMsg(aVldInt[nX][nY][4]) + cChave + GetMsg(aVldInt[nX][nY][7]))) // Log
						lRet := .F.
				EndCase
			EndIf
	
			// Registro precisa ser validado pela regra de negócios
			// mas não está setado como .F., já que existe no BD
			If nLenCpos > 6 .And. !Empty(aVldInt[nX][nY][7])
				// Log do item
				IIf(lRet, BIXLogMsgRej(cRotina,cMsg ),)
		
				For nZ := 1 To Len(aVldInt[nX][nY][3])
					cAux := &(aVldInt[nX][nY][3][nZ])
					If cAux != Nil
						cChave += cAux
					EndIf
				Next nZ
		
				BIXLogMsgRej(cRotina, AllTrim(GetMsg(aVldInt[nX][nY][4]) + cChave + GetMsg(aVldInt[nX][nY][7]))) // Log
				lRet := .F.
				
			EndIf
	
		Next nY
	Next nX
	
	// Imprime mensagem final
	IIf(!lRet, BIXLogMsgRej(cRotina, GetMsg(ID_MSGFIMAN) + "" + CRLF),) // "Fim da análise."
	*/
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVldCbx
Retorna a função de extração de uma entidade. 
@param cSeek   		Valor a ser pesquisado no conteúdo do combo
@param cField		Campo origem para pesquisa do conteúdo.   	 

@return cRet		Conteúdo válido e localizado dentro das opçoes do combo.
@author  Marcia Junko
@since   01/04/2015
/*/
//-------------------------------------------------------------------
Function BIXVldCbx( cSeek, cField )
	Local cRet 		:= ""
	Local aArea 	:= {}
	Local aOptions 	:= {}
	Local nPos		:= 0
	Local nAux		:= 0 
	
	//------------------------------------------------------------------
	// Se estiver vazio, o item é indefinido
	//------------------------------------------------------------------
	If Empty( cSeek )
		cRet := LK_EMPTY 
	Else
		//------------------------------------------------------------------
		// Pesquisa dentro da variável de memória se alguma pesquisa 
		// relacionada ao campo já foi feita.
		//------------------------------------------------------------------
		iF ( nPos := Ascan( aCbxValue, {|x| Upper(Alltrim(x[1])) == Upper(Alltrim(cField))}) ) == 0 
			aArea := GetArea()
			dbSelectArea("SX3")
			SX3->(dbSetOrder(2))        
			
			//------------------------------------------------------------------
			// Pesquisa o campo para obter as opçoes do combobox.
			//------------------------------------------------------------------
			If SX3->(dbSeek(cField))
				aAdd( aCbxValue, {cField, X3CBox() } )
				nPos := Len(aCbxValue)
			EndIf
			RestArea(aArea)
		EndIF

		//------------------------------------------------------------------
		// Se tiver localizado o campo ou se existir na variável de 
		// memória verifica o lookup do campo
		//------------------------------------------------------------------
		If nPos > 0		
			//------------------------------------------------------------------
			// Transforma o conteúdo do combo em array para facilitar 
			// a pesquisa.
			//------------------------------------------------------------------
			aOptions := StrToKarr( aCbxValue[nPos][2], ";" )

			//------------------------------------------------------------------
			// Caso seja uma opção válida, retorna o conteúdo pesquisado.
			//------------------------------------------------------------------
			If ( nAux := Ascan(aOptions, {|z| Upper(Alltrim(Left(z, 1))) == Upper(Alltrim(cSeek)) }) ) > 0
				cRet := cSeek
			EndIf
		EndIf
	Endif
Return cRet