#INCLUDE "BIXTOTVSKPI.CH"
#INCLUDE "BIXDEFS.CH"

#DEFINE COMPLETE	 	1 
#DEFINE CONDITIONAL  	2

#DEFINE AREA			1
#DEFINE FACT	   		2
#DEFINE DIMENSION		3  

Static cAreaRunning 	
Static cTaskRunning
Static dStartRunning	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIEXTRACTOR
Extrator central de todas as dimensões e fatos para o TOTVS KPI.
Esta função deverá ser chamada via Protheus Scheduler

@param aParam, array, Parâmetros do schedule para execução. 
@param cTaskID, caracter, ID da tarefa em execução. 

@author  BI TEAM
@version P11
@since   31/01/2011
/*/
//-------------------------------------------------------------------
Function BIExtractor( aParam, cTaskID )
	Local aParameter := BIXGetParms( aParam )

	Default cTaskID	 := FWGetIDTask()

	StartJob( "BIXJobExtractor", GetEnvServer(), .T., cEmpAnt, cFilAnt, aParameter, cTaskID )

	//-------------------------------------------------------------------
	// Limpeza das variáveis estáticas.
	//-------------------------------------------------------------------
	BIXClearEnv()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXJobExtractor
Job exclusivo de extração. 

@param cEmpAnt, caracter, Empresa corrente.  
@param cFilAnt, caracter, Filial corrente.    	
@param aParameter, array, arâmetros para extração.   
@param cTaskID, caracter, Retorno da função FWGetIDTask.    	  	

@author  BI TEAM
@version P11
@since   31/01/2011
/*/
//-------------------------------------------------------------------
Function BIXJobExtractor( cEmpAnt, cFilAnt, aParameter, cTaskID )
	Local aHistory		:= {}
	Local aExtract		:= {} 
	Local aArea			:= {}          
	Local aQueue		:= {}
	Local nType			:= COMPLETE 
	Local nArea			:= 0
	Local lOK			:= .T.

	Default aParameter	:= {}	
	Default cEmpAnt		:= ""	
	Default cFilAnt		:= ""	
	Default cTaskID		:= ""	

	//-------------------------------------------------------------------
	// Prepara o ambiente para execução do extrator. 
	//-------------------------------------------------------------------
	RpcSetType( 3 )
 	RpcSetEnv( cEmpAnt, cFilAnt ) 
	
	//-------------------------------------------------------------------
	// Verifica se tem licença disponível. 
	//-------------------------------------------------------------------
	If ( BIXIsCognos() ) 
		//-------------------------------------------------------------------
		// Verifica se tem conexão com a Fluig Smart Data. 
		//------------------------------------------------------------------- 					
		If ( BIXLinkStage() > 0 )
			//-------------------------------------------------------------------
			// Fecha a conexão com a Fluig Smart Data. 
			//------------------------------------------------------------------- 	
			BIXUnLinkStage()
			
			//-------------------------------------------------------------------
			// Recupera a informação para extração. 
			//------------------------------------------------------------------- 
			aArea 			:= BIXGetProfile( aParameter ) 
			nType			:= BIXGetType( aParameter )  
			aExtract		:= aBIToken( aParameter[3], ",", .F. )
			cTaskRunning	:= cTaskID
			dStartRunning	:= Date()
		
			//-------------------------------------------------------------------
			// Inicia todas as tabelas das áreas selecionadas. 
			//------------------------------------------------------------------- 
			BIXCheckDB( aArea, aParameter )
	
		 	//-------------------------------------------------------------------
			// Loga as informações da extração. 
			//------------------------------------------------------------------- 		
			SYSOut("BIXJobExtractor", I18n( STR0015, { SToD( aParameter[1] ), SToD(  aParameter[2] ) } ) ) //"Período para extração [de #1 até #2]"
			If ( BIXHasProfile( aParameter ) )       
				SYSOut("BIXJobExtractor", STR0011 + AllTrim( HRC->HRC_TITLE ) + "]" ) //'Extração por perfil ['
			   	BIXSetLog( EVENT_RUNNING,,,,HRC->HRC_TITLE  )  
			EndIf 
			
			//-------------------------------------------------------------------
			// Atualiza o status da extração. 
			//------------------------------------------------------------------- 
			BIXSaveParam( PARM_START , DToS(Date()) + ' ' + StrTran(time(), ':', '') )
			BIXSaveParam( PARM_STATUS, PARM_STATUS_RUNNING )
	
			//-------------------------------------------------------------------
			// Executa a extração das fatos e dimensões. 
			//------------------------------------------------------------------- 
			For nArea := 1 To Len( aArea ) 
				If ( lOk ) 
					If ( Empty( aParameter[3] ) .Or. ! ( aScan( aExtract, {|x| AllTrim( x ) == aArea[nArea][1] } ) == 0 ) )
						cAreaRunning	:= aArea[nArea][1]
						
						//-------------------------------------------------------------------
						// Loga o início da extração. 
						//-------------------------------------------------------------------
						SYSOut("BIXJobExtractor", STR0006 + STR0008 + ": " + Upper( BIXAreaRunning(.T.) ), INFO)
					
					 	aQueue 	:= BIXQueue( aArea[nArea], aHistory )
						lOk 	:= BIXRunner( aParameter, aQueue, nType )
						
						//-------------------------------------------------------------------
						// Loga o final da extração. 
						//-------------------------------------------------------------------	
						SYSOut("BIXJobExtractor", STR0007 + STR0008 + ": " + Upper( BIXAreaRunning(.T.) ), INFO)
					EndIf 
				EndIf 
			Next nArea
	
			//-------------------------------------------------------------------
			// Atualiza o status da extração. 
			//-------------------------------------------------------------------
			BIXSaveParam( PARM_STATUS, If( lOk, PARM_STATUS_OK, PARM_STATUS_ERROR ) )
			BIXSaveParam( PARM_FINISH, DToS( Date() ) + ' ' + StrTran( Time(), ':', '' ) )
		Else
			BIXSetLog( EVENT_LINK )
		EndIf 
	Else
		BIXSetLog( EVENT_LICENSE )
	Endif
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXQueue
Monta a fila de extração de fatos e dimensões de uma área. 

@param aArea, array, Área que será extraída. 
@param aHistory, array, Lista de fatos e dimensões já extraídas. 
@return aQueue, array, Relação de fatos e dimensões de uma área. 

@author  Valdiney V GOMES
@since   01/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXQueue( aArea, aHistory )
	Local aQueue		:= {} 
	Local nFact			:= 0
	Local nDimension	:= 0
	
	Default aArea		:= {}
	Default aHistory	:= {}

	For nFact := 1 To Len( aArea[2] )
		aFact := aArea[2][nFact]
		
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
/*/{Protheus.doc} BIXRunner
Gerencia a execução dos extratores. 

@param aParameter, array, Parâmetros para extração. 
@param aQueue, array, Fila de extração.	
@param nType, numérico, Tipo de extração. 			
@return lOk, lógico, Identifica se a extração foi bem sucedida. 

@author  Valdiney V GOMES
@since   01/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXRunner( aParameter, aQueue, nType ) 
	Local nEntity 		:= 0
	Local lOk			:= .T. 

	Default aParameter	:= {}
	Default aQueue		:= {}	
	Default nType		:= COMPLETE

	//-------------------------------------------------------------------
	// Percorre a fila. 
	//-------------------------------------------------------------------	
	For nEntity := 1 To Len ( aQueue )
		If ( lOk )
			//-------------------------------------------------------------------
			// Ordena a fila para evitar concorrência na extração. 
			//-------------------------------------------------------------------	
			aQueue := BIXQueueReorder( aQueue, nEntity )

			If ( BIXCheckHistory( aQueue[nEntity], nType, .T. ) )  
				//-------------------------------------------------------------------
				// Executa a extração da entidade. 
				//-------------------------------------------------------------------  
				lOk := BIXRun( aQueue[nEntity], aParameter )		
			Else
				//-------------------------------------------------------------------
				// Loga as dimensões já atualizadas por outro processo. 
				//-------------------------------------------------------------------
				BIXSetLog( EVENT_UPDATED, aQueue[nEntity], SToD( aParameter[1] ), SToD( aParameter[2] ) )  
			EndIf 
		Else
			Exit	
		EndIf
	Next nEntity  
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXQueueReorder
Gerencia qual entidade deve ser extraída quando a entidade corrente
estive sendo extraída por outro processo. 

@param aQueue, array, Fila de extração. 
@param nEntity, numérico, Posição da entidade corrente na fila. 

@author  Valdiney V GOMES
@since   01/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXQueueReorder( aQueue, nEntity )
	Local aAuxiliar	:= {}
	Local nPosition := 0

	Default aQueue	:= {}
	Default nEntity	:= {}
	
	//-------------------------------------------------------------------
	// Verifica se a entidade está locada e a reordena na fila. 
	//-------------------------------------------------------------------		
	If ( BIXIsLocked( aQueue[nEntity] ) )
		For nPosition := nEntity To Len( aQueue )
			//-------------------------------------------------------------------
			// Seleciona uma entidade que não esteja bloqueada. 
			//------------------------------------------------------------------- 
			If ! ( BIXIsLocked( aQueue[nPosition] ) ) 
				aAuxiliar 				:= aQueue[nEntity]
				aQueue[nEntity] 		:= aQueue[nPosition]
				aQueue[nPosition]		:= aAuxiliar

				Exit
			EndIf 
		Next nPosition
	EndIf
Return aQueue

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIsLocked
Identifica se uma entidade está sendo extraída por outra thread. 

@param cEntity, caracter, Entidade que será extraída. 
@return lIsLocked, lógico, Identifica se a entidade está locada. 

@author  Valdiney V GOMES
@since   01/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXIsLocked( cEntity )
	Local cLock 		:= BIXLock( "RUN", cEntity, .F. ) 
	Local lIsLocked 	:= .F. 

	If ( File( cLock ) )
		If ! ( FErase( cLock ) == 0 )
			lIsLocked := .T. 
		EndIf 
	EndIf 
Return lIsLocked

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRun
Executa o extrator de uma fato ou dimensão. 

@param cEntity, caracter, Entidade que será extraída. 
@param aParameter, array, Parâmetros de extração. 
@return lOK, lógico, Identifica se a extração foi bem sucedida. 

@author  Valdiney V GOMES
@since   01/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXRun( cEntity, aParameter )
	Local nHandle		:= 0
	Local cLock 		:= ""  	
	Local cFunction		:= BIXGetFunction( cEntity ) 	
	Local bExtractor 	:= Nil	
	Local lOK			:= .T.

	Default cEntity		:= ""
	Default aParameter	:= {}

	//-------------------------------------------------------------------
	// Monta o lock. 
	//------------------------------------------------------------------- 
	cLock 	:= BIXLock( "RUN", cEntity, .F. )  
	
	//-------------------------------------------------------------------
	// Marca o processo como bloqueado. 
	//-------------------------------------------------------------------                             
	nHandle := FCreate( cLock, 1 ) 

	//-------------------------------------------------------------------
	// Executa o extrator. 
	//------------------------------------------------------------------- 	
	If ( ! Empty( cFunction ) .And. FindFunction( cFunction ) )
		SYSOut("BIXRun", STR0004 + " " + cFunction ) //"Preparando "
			
		bExtractor := &( "{|x| " + cFunction + "(x)}" )
		EVal( bExtractor, aClone( aParameter ) )  
		lOK := ! ( __bixerror:hasError() )	
	Else
		SYSOut("BIXRun", STR0005 + " " + cFunction , ERROR) //"Função não localizada: "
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
/*/{Protheus.doc} BIXGetFunction
Retorna a função de extração de uma entidade. 

@param cEntity, caracter, Entidade corrente. 
@return cFunction, caracter, Função de extração. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Function BIXGetFunction( cEntity )  
	Local aFact 		:= BIXGetFato() 
	Local aDimension	:= BIXGetDimension() 
	Local nEntity		:= 0
	Local cFunction		:= ""
	
	Default cEntity		:= ""
	
	//-------------------------------------------------------------------
	// Localiza a fato ou dimensão e retorna a função do extrator. 
	//------------------------------------------------------------------- 	
	nEntity := aScan( aFact, {|x| x[1] == AllTrim( cEntity ) } )   
	If ! ( nEntity == 0 )
		cFunction := aFact[nEntity][2]	
	Else
		nEntity := aScan( aDimension, {|x| x[1] == AllTrim( cEntity ) } )   
		If ! ( nEntity == 0 )
			cFunction := aDimension[nEntity][2]		
		EndIf 	
	EndIf 
Return cFunction

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTaskRunning
Retorna o identificado do processo em execução pelo schedule do Protheus. 
 
@return cTaskRunning	Identificador da tarefa. 

@author  Valdiney V GOMES
@since   01/12/2014
/*/
//-------------------------------------------------------------------
Function BIXTaskRunning()
Return cTaskRunning

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaRunning
Retorna a área que está sendo extraída no momento da chamada função. 

@param lDescription, lógico, Identifica se deve retornar o nome da área ou o código. 
@return cArea, caracter, Nome ou código da área. 

@author  Valdiney V GOMES
@since   01/12/2014
/*/
//-------------------------------------------------------------------
Function BIXAreaRunning( lDescription )
	Local aAreas 	:= BIXAreas()
	Local cEntity	:= cAreaRunning
	Local cArea		:= ""
	Local nEntity	:= 0
	
	Default lDescription	:= .F. 

	If ! ( cAreaRunning == Nil ) 
		If ! ( lDescription )
			//-------------------------------------------------------------------
			// Retorna o código da área. 
			//------------------------------------------------------------------- 
			cArea := cAreaRunning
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
/*/{Protheus.doc} BIXStartRunning
Retorna a data de início do processo de extração da thread.  

@return cTaskRunning, caracter, Data de inicio da extração. 

@author  Valdiney V GOMES
@since   03/03/2015
/*/
//-------------------------------------------------------------------
Function BIXStartRunning( )
	If ( Empty( dStartRunning ) )
		dStartRunning := Date()
	EndIf 
Return dStartRunning

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCheckDB
Realiza a verificação das fatos, dimensões e parâmetros na Fluig Smart Data. 

@param aArea, array, Área em execução. 
@param aParameter, array, Parâmetros para extração.  

@author  Valdiney V GOMES
@since   01/12/2014
/*/
//-------------------------------------------------------------------
Static Function BIXCheckDB( aArea, aParameter )	
	Local aDimension   	:= BIXGetDimensao()
	Local aFact			:= BIXGetFato()  
	Local cDBType 		:= BIXGetParam( PARM_DBTYPE, "C", "" )
	Local cLinPro		:= BIXGetParam( PARM_LINPRO, "C", "" )    
	Local nDimension	:= 0
	Local nFact			:= 0

	Default aArea		:= {}
	Default aParameter	:= {}
	
	If ( BIXLinkStage() > 0 )
		//-------------------------------------------------------------------
		// Cria as tabelas padrão. 
		//------------------------------------------------------------------- 		
		BIXCheckStage("HJJ") //Periodo Extração
		BIXCheckStage("HKC") //Moeda Extração
		BIXCheckStage("HK4") //Áreas
		BIXCheckStage("HK3") //Fatos  

		//-------------------------------------------------------------------
		// Cria todas as dimensões da área na Fluig Smart Data. 
		//------------------------------------------------------------------- 	
		For nDimension := 1 To Len( aDimension )
			If ( AliasInDic( aDimension[nDimension][1] ) )
				BIXCheckStage( aDimension[nDimension][1] )			
			EndIf
		Next nDimension  

		//-------------------------------------------------------------------
		// Cria todas as fato da área na Fluig Smart Data. 
		//------------------------------------------------------------------- 
		For nFact := 1 To Len( aFact )
			If ( AliasInDic( aFact[nFact][1] ) )
				BIXCheckStage( aFact[nFact][1] )	
			EndIf
		Next nFact  

		BIXUnLinkStage()
	EndIf

	//-------------------------------------------------------------------
	// Limpa os dados dos peróodos extração.
	//-------------------------------------------------------------------  	
	If ( BIXCheckHistory( "HJJ",,, .T. ) )  
		BIXCleanUp( "HJJ" ) 
	EndIf	
	
	//-------------------------------------------------------------------
	// Limpa os dados das dimensões.
	//------------------------------------------------------------------- 	
	For nDimension := 1 To Len( aDimension )			
		If ( BIXCheckHistory( aDimension[nDimension][1],,, .T. ) )  
			BIXCleanUp( aDimension[nDimension][1] )
		EndIf 				
	Next nDimension  

	//-------------------------------------------------------------------
	// Limpa os dados das fatos.
	//------------------------------------------------------------------- 	
	For nFact := 1 To Len( aFact )				
		If ( BIXCheckHistory( aFact[nFact][1],,, .T. ) )  
			BIXCleanUp( aFact[nFact][1] )
		EndIf 	
	Next nFact  

	//-------------------------------------------------------------------
	// Atualiza a informação do tipo de banco de dados da stage.  
	//------------------------------------------------------------------- 
	If ( Empty( cDBType ) )
		BIXSaveDBParam( GetMv( "MV_BIXDB",, TCGetDB() ) )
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
	BIXUpdParam()  	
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
	SYSOut("BIXCleanUp", STR0017 + cEntity ) //"Limpando "
		
	If ( BIXLinkStage() > 0 )		
		//-------------------------------------------------------------------
		// Formata a instrução.
		//-------------------------------------------------------------------   		
		cQuery 	:= " DELETE FROM " + cEntity 

		If ! ( cEntity $ "|HJJ|HK2|" )
			cQuery	+= " 	WHERE " 
			cQuery	+=		cEntity + "_ISTCIA = '" + BIXInstancia() + "'"
			cQuery	+= " 	AND " 
			cQuery	+= 		cEntity + "_LINPRO = '" + BIXLinhaProduto() + "'"
		EndIf 
		
	   	//--------------------------------------------------------------------
		// Executa a instrução. 
		//--------------------------------------------------------------------
		If ( TCSQLExec( cQuery ) < 0 )
			SYSOut("BIXCleanUp", TCSQLError() )
		EndIf 	
		
		BIXUnLinkStage()
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClearEnv
Limpeza das variáveis estáticas. 

@author  Helio Leal
@version P11
@since   28/10/2016
/*/
//-------------------------------------------------------------------
Static Function BIXClearEnv()
	cAreaRunning	:= Nil	
	cTaskRunning	:= Nil
	dStartRunning	:= Nil
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} SchedDef
Possibilita a utilização da rotina através do schedule. 

@author  BI TEAM
@version P11
@since   31/01/2011
/*/
//-------------------------------------------------------------------
Static Function SchedDef()
Return { "P","BIXDT1","",{},} 