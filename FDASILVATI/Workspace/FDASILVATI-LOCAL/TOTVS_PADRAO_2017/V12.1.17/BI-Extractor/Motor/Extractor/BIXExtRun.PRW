#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXTOTVSKPI.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtRunner
Gerencia a execução dos extratores. 

@param aParameter		Parâmetros para extração. 
@param aQueue			Fila de extração.	
@param nType			Tipo de extração. 			
@return lOk			Identifica se a extração foi bem sucedida. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXExtRunner( aParameter, aQueue, nType ) 
	Local nEntity 	:= 0
	Local lOk			:= .T. 

	Default aParameter	:= {}
	Default aQueue		:= {}	
	Default nType			:= COMPLETE

	//-------------------------------------------------------------------
	// Percorre a fila. 
	//-------------------------------------------------------------------	
	For nEntity := 1 To Len ( aQueue )
		If ( lOk )
			//-------------------------------------------------------------------
			// Ordena a fila para evitar concorrência na extração. 
			//-------------------------------------------------------------------	
			aQueue := BIXExtOrdQueue( aQueue, nEntity )

			If ( BIXCheckHistory( aQueue[nEntity], nType, .T. ) )  
				//-------------------------------------------------------------------
				// Executa a extração da entidade. 
				//-------------------------------------------------------------------  
				lOk := BIXExtRun( aQueue[nEntity], aParameter )		
			Else
				//-------------------------------------------------------------------
				// Loga as dimensões já atualizadas por outro processo. 
				//-------------------------------------------------------------------
				BIXLogAdd( EVENT_UPDATED, aQueue[nEntity], SToD( aParameter[1] ), SToD( aParameter[2] ) )  
			EndIf 
		Else
			Exit	
		EndIf
	Next nEntity  
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtRun
Executa o extrator de uma fato ou dimensão. 

@param cEntity			Entidade que será extraída. 
@param aParameter		Parâmetros de extração. 
@return lOK			Identifica se a extração foi bem sucedida. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXExtRun( cEntity, aParameter )
	Local nHandle			:= 0
	Local cLock 			:= ""  	
	Local cFunction			:= BIXRetFunction( cEntity )
	Local lWithout			:= BIXIsWithoutConcept( cEntity )   	
	Local bExtractor 		:= Nil	
	Local lOK				:= .T.

	Default cEntity		:= ""
	Default aParameter	:= {}

	//-------------------------------------------------------------------
	// Marca o processo como bloqueado apenas quando houver entidades disponíveis. 
	//------------------------------------------------------------------- 
	cLock 	:= BIXLock( "RUN", cEntity, .F. )  
	
	//-------------------------------------------------------------------
	// Marca o processo como bloqueado. 
	//-------------------------------------------------------------------                             
	nHandle := FCreate( cLock, 1 ) 

	//-------------------------------------------------------------------
	// Executa o extrator. 
	//------------------------------------------------------------------- 	
	If ! Empty( cFunction ) 
		BIXSysOut("BIXExtRun", STR0004 + " " + cFunction ) //"Preparando "
		IncProc( cEntity )
		If lWithout
			bExtractor := &( "{|x, y| BIXWithoutConcept(x, y)}" )
			EVal( bExtractor, aClone( aParameter ) , cEntity )  
		ElseIf FindFunction( cFunction ) 
			bExtractor := &( "{|x| " + cFunction + "(x)}" )
			EVal( bExtractor, aClone( aParameter )  )
		Else
		  	BIXSysOut("BIXExtRun", STR0005 + " " + cFunction , ERROR) //"Função não localizada: "
		EndIf
		lOK := ! ( __bixerror:hasError() )	
	Else
		BIXSysOut("BIXExtRun", STR0016 + cEntity , ERROR) //"Função não informada para a entidade "
	EndIf
	
	//-------------------------------------------------------------------
	// Remove a marca de bloqueio do processo. 
	//------------------------------------------------------------------- 
	If ! ( nHandle == -1 )
		FClose( nHandle )  
		FErase( cLock )
	EndIf
Return lOK   

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtRunArea
Retorna a área que está sendo extraída no momento da chamada função. 

@param lDescription		Identifica se deve retornar o nome da área ou o código. 
@return cArea		Nome ou código da área. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXExtRunArea( lDescription )
	Local aAreas 		:= BIXAreas()
	Local cEntity		:= BIXExtGetAreaRunning()
	Local cArea		:= ""
	Local nEntity		:= 0
	
	Default lDescription		:= .F. 

	If ! ( BIXExtGetAreaRunning() == Nil ) 
		If ! ( lDescription )
			//-------------------------------------------------------------------
			// Retorna o código da área. 
			//------------------------------------------------------------------- 
			cArea := BIXExtGetAreaRunning()
		Else	
			nEntity := aScan( aAreas, {|x| x[1] == AllTrim( cEntity ) } ) 
			
			//-------------------------------------------------------------------
			// Retorna o nome da área. 
			//------------------------------------------------------------------- 
			If ( nEntity > 0 )
				cArea 	:= aAreas[nEntity][3]
			EndIf 
		EndIf 
	EndIf 
Return cArea 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtRunItens
Realiza a verificação das fatos, dimensões e parâmetros na Fluig Smart Data. 

@param cArea	Área que será extraída. 	 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXExtRunItens( aArea, aParameter )	
	Local aDefault		:= BIXExtEntDefault()
	Local aDimension   	:= BIXGetDimensao()
	Local aFact			:= BIXGetFato()  
	Local cDBType 		:= BIXParInfo( PARM_DBTYPE, "C", "" )
	Local cLinPro		:= BIXParInfo( PARM_LINPRO, "C", "" ) 
	Local lIdentity		:= BIXParInfo( PARM_IDENTITY, "L", .F. )  
	Local nDimension	:= 0
	Local nFact			:= 0
	Local nDefault		:= 0
	
	Default aArea		:= {}
	Default aParameter	:= {}
	
	//-------------------------------------------------------------------
	// Cria as tabelas padrão. 
	//------------------------------------------------------------------- 		
	For nDefault := 1 To Len( aDefault )
		If ( BIXBELinkFSD() > 0 )
			BIXBECheck( aDefault[nDefault] )  
			BIXBEUnlinkFSD()
		EndIf 
	Next nDefault
		
	//-------------------------------------------------------------------
	// Limpa os dados dos peróodos extração.
	//-------------------------------------------------------------------  	
	If ( BIXCheckHistory( "HJJ",,, .T. ) )  
		If ( BIXBELinkFSD() > 0 )
			BIXCleanUp( "HJJ" ) 
			BIXBEUnlinkFSD()
		EndIf 
	EndIf	
	
	//-------------------------------------------------------------------
	// Verifica a estrutura e limpa os dados das dimensões.
	//------------------------------------------------------------------- 	
	For nDimension := 1 To Len( aDimension )			
		If ( BIXCheckHistory( aDimension[nDimension][1],,, .T. ) ) 
			If ( BIXBELinkFSD() > 0 )
				//-------------------------------------------------------------------
				// Identifica se é necessário recriar a tabela.
				//-------------------------------------------------------------------
				If ! ( lIdentity )
					If ( TCCanOpen( aDimension[nDimension][1] ) )
						TCDelFile( aDimension[nDimension][1] ) 		
					EndIf			
				EndIf
				
				//-------------------------------------------------------------------
				// Cria ou atualiza a tabela.
				//-------------------------------------------------------------------				
				BIXBEHasStruct( aDimension[nDimension][1], .T. )

				//-------------------------------------------------------------------
				// Limpa os dados da tabela para nova inserção.
				//-------------------------------------------------------------------				
				If ( lIdentity )
					BIXCleanUp( aDimension[nDimension][1] )
				EndIf

				BIXBEUnlinkFSD()
			EndIf	
		EndIf 				
	Next nDimension  

	//-------------------------------------------------------------------
	// Verifica a estrutura e limpa os dados das fatos.
	//------------------------------------------------------------------- 	
	For nFact := 1 To Len( aFact )				
		If ( BIXCheckHistory( aFact[nFact][1],,, .T. ) ) 
			If ( BIXBELinkFSD() > 0 )	
				//-------------------------------------------------------------------
				// Identifica se é necessário recriar a tabela.
				//-------------------------------------------------------------------
				If ! ( lIdentity )
					If ( TCCanOpen( aFact[nFact][1] ) )
						TCDelFile( aFact[nFact][1] ) 
					EndIf
				EndIf
				
				//-------------------------------------------------------------------
				// Cria ou atualiza a tabela.
				//-------------------------------------------------------------------					
				BIXBEHasStruct( aFact[nFact][1], .T. )
	
				//-------------------------------------------------------------------
				// Limpa os dados da tabela para nova inserção.
				//-------------------------------------------------------------------			
				If ( lIdentity )
					BIXCleanUp( aFact[nFact][1] )
				EndIf
				
				BIXBEUnlinkFSD()
			EndIf  
		EndIf 	
	Next nFact  

	//-------------------------------------------------------------------
	// Identifica se está sendo utilizado recno auto-incremental. 
	//-------------------------------------------------------------------		
	If ! ( lIdentity )	  	
  		BIXSaveParam( PARM_IDENTITY, "T" )
  	EndIf

	//-------------------------------------------------------------------
	// Atualiza a informação do tipo de banco de dados da stage.  
	//------------------------------------------------------------------- 
	If ( Empty( cDBType ) )
		BIXSaveDBParam( BIXLinkProperty( , "DATABASE" ) )
	Endif	
	
	//-------------------------------------------------------------------
	// Grava o parãmetro de linha de produto na Fluig Smart Data. 
	//-------------------------------------------------------------------		
	If ( Empty( cLinPro ) )	  	
  		BIXSaveParam( PARM_LINPRO, LINHA_PRODUTO )
  	EndIf	
  	
 	//-------------------------------------------------------------------
	// Atualiza o campo fato da tabela de parâmetros.  
	//------------------------------------------------------------------- 
	BIXParUpdFato()  	
Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCleanUp
Limpa os dados da entidade. 

@param cEntity, caracter, Entidade que será limpa. 

@author  Valdiney V GOMES
@version P11
@since   29/02/2016
/*/
//-------------------------------------------------------------------
Static Function BIXCleanUp( cEntity )
	Local cQuery 	:= ""
	
	Default cEntity := ""

	//-------------------------------------------------------------------
	// Loga a entidade cujos registros serão deletados.
	//------------------------------------------------------------------- 		
	BIXSysOut("BIXCleanUp", STR0017 + cEntity ) //"Limpando "
		
	//-------------------------------------------------------------------
	// Formata a instrução.
	//-------------------------------------------------------------------   		
	cQuery 	:= " DELETE FROM " + cEntity 
	
	//--------------------------------------------------------------------
	// Executa a instrução. 
	//--------------------------------------------------------------------
	If ( TCSQLExec( cQuery ) < 0 )
		BIXSysOut("BIXCleanUp", TCSQLError() )
	EndIf 	
Return  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtEntDefault
Mantém a lista de dimensões que criam o registro de Formula.

@return aRet	Retorna a lista de dimensões que criam o registro de Formula. 
					
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Static Function BIXExtEntDefault()
	Local aRet := {}

	//-------------------------------------------------------------------
	// Adiciona as dimensões padrão para extração
	//-------------------------------------------------------------------
  	aAdd( aRet, "HJJ") //Periodo Extração
	aAdd( aRet, "HKC") //Moeda Extração
	aAdd( aRet, "HK4") //Áreas
	aAdd( aRet, "HK3") //Fatos    	
Return aRet