#INCLUDE "BIXTOTVSKPI.CH"
#INCLUDE "BIXDEFS.CH"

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
	Local aParameter := BIXVerParam( aParam )

	Default cTaskID	 := FWGetIDTask()

	//-------------------------------------------------------------------
	// Inicia o processo de extração. 
	//-------------------------------------------------------------------  
	StartJob( "BIXJobExtractor", GetEnvServer(), .T., cEmpAnt, cFilAnt, aParameter, cTaskID )

	//-------------------------------------------------------------------
	// Limpeza das variáveis estáticas.
	//-------------------------------------------------------------------
	BIXClearEnv()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXJobExtractor
Job exclusivo de extração. 

@param cEmpAnt  		Empresa corrente.  
@param cFilAnt   		Filial corrente.    	
@param aParameter 		Parâmetros para extração.   
@param cTaskID			Retorno da função FWGetIdTask.    	  	

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXJobExtractor( cEmpAnt, cFilAnt, aParameter, cTaskID )
	Local aHistory	:= {}
	Local aExtract	:= {} 
	Local aArea		:= {}          
	Local aQueue	:= {}
	Local nType		:= COMPLETE 
	Local nArea		:= 0
	Local lOK		:= .T.
	Local lProfile	:= .F.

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
		If ( BIXBELinkFSD() > 0 )
			//-------------------------------------------------------------------
			// Fecha a conexão com a Fluig Smart Data. 
			//------------------------------------------------------------------- 	
			BIXBEUnlinkFSD()
			
			//-------------------------------------------------------------------
			// Executa a carga da modelagem das áreas.
			//-------------------------------------------------------------------
			BIXLoadModelagem( .T. )

			//-------------------------------------------------------------------
			// Recupera a informação para extração. 
			//------------------------------------------------------------------- 
			aArea 			:= BIXPrfGProfile( aParameter ) 
			nType			:= BIXPrfGType( aParameter )  
			aExtract		:= aBIToken( aParameter[3], ",", .F. )
			cTaskRunning	:= cTaskID
			dStartRunning	:= Date()
			lProfile		:= BIXPrfHasProfile( aParameter )
			//-------------------------------------------------------------------
			// Inicia todas as tabelas das áreas selecionadas. 
			//------------------------------------------------------------------- 
			BIXExtRunItens( aArea, aParameter )
	
		 	//-------------------------------------------------------------------
			// Loga as informações da extração. 
			//------------------------------------------------------------------- 		
			BIXSysOut("BIXJobExtractor", I18n( STR0015, { SToD( aParameter[1] ), SToD(  aParameter[2] ) } ) ) //"Período para extração [de #1 até #2]"
			If ( lProfile )       
				BIXSysOut("BIXJobExtractor", STR0011 + AllTrim( HRC->HRC_TITLE ) + "]" ) //'Extração por perfil ['
			   	BIXLogAdd( EVENT_RUNNING,,,,HRC->HRC_TITLE  )  
			EndIf 
			
			//-------------------------------------------------------------------
			// Atualiza o status da extração. 
			//------------------------------------------------------------------- 
			BIXSaveParam( PARM_START , DToS(Date()) + ' ' + StrTran(time(), ':', '') )
			BIXSaveParam( PARM_STATUS, PARM_STATUS_RUNNING )
	
			//-------------------------------------------------------------------
			// Caso tenha o Agent esteja ativo.
			//-------------------------------------------------------------------
			/*
			If ( BIXAgntVal( 'HYM_ACTIV', 'L', 'F' ) )
				//-------------------------------------------------------------------
				// Atualiza o status do agent para LISTENING.
				//-------------------------------------------------------------------
				BIXSaveParam( AGENT_PARAMETRO, AGENT_LISTENING )	
			EndIf
			*/
	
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
						BIXSysOut("BIXJobExtractor", STR0006 + STR0008 + ": " + Upper( BIXExtRunArea(.T.) ), INFO)
					
					 	aQueue 	:= BIXExtQueue( aArea[nArea], aHistory, lProfile )
						lOk 	:= BIXExtRunner( aParameter, aQueue, nType )
						
						//-------------------------------------------------------------------
						// Loga o final da extração. 
						//-------------------------------------------------------------------	
						BIXSysOut("BIXJobExtractor", STR0007 + STR0008 + ": " + Upper( BIXExtRunArea(.T.) ), INFO)
					EndIf 
				EndIf 
			Next nArea
	
			//-------------------------------------------------------------------
			// Atualiza o status da extração. 
			//-------------------------------------------------------------------
			BIXSaveParam( PARM_STATUS, If( lOk, PARM_STATUS_OK, PARM_STATUS_ERROR ) )
			BIXSaveParam( PARM_FINISH, DToS( Date() ) + ' ' + StrTran( Time(), ':', '' ) )

			//-------------------------------------------------------------------
			// Verifica se algum processo está em execução. 
			//-------------------------------------------------------------------  	
			If ( BIXLogStExec() == EXT_ST_FINISH )
				//-------------------------------------------------------------------
				// Realiza a limpeza do log de extração. 
				//------------------------------------------------------------------- 
				BIXLogClear()
			EndIf 
		Else
			BIXLogAdd( EVENT_LINK )
		EndIf 
	Else
		BIXSysOut( "BIXJobExtractor", STR0003, ERROR ) //Nao existe licenca disponivel para TOTVS BA
		BIXLogAdd( EVENT_LICENSE )
	Endif 
Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTaskRunning
Retorna o identificado do processo em execução pelo schedule do Protheus. 
 
@return cTaskRunning	Identificador da tarefa. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXTaskRunning()
Return cTaskRunning

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStartRunning
Retorna a data de início do processo de extração da thread.  

@return cTaskRunning	Data de inicio da extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXStartRunning( )
	If ( dStartRunning == Nil )
		dStartRunning := Date()
	EndIf 
Return dStartRunning

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExtGetAreaRunning
Retorna a área que está sendo executada no momento.

@author  Marcia Junko
@version P12
@since   31/01/2011
/*/
//-------------------------------------------------------------------
Function BIXExtGetAreaRunning()
Return cAreaRunning

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClearEnv
Limpeza das variáveis estáticas. 

@author  Helio Leal
@version P12
@since   18/01/2017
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

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Static Function SchedDef()
Return { "P","BIXDT1","",{},}