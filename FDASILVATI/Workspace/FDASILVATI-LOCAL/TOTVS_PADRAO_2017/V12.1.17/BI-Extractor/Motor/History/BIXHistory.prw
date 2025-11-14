#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXDEFS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "BIXHISTORY.CH"      
 
#DEFINE GROUP_SIZE 		2   
#DEFINE FILIAL_SIZE 	12 
#DEFINE FILE_SIZE 		06

Static cTaskTime	
Static aTables

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOpenHistory
Define a estrutura da tabela de histórico de extração e realiza a criação, 
abertura e ajustes na estrutura do arquivo. 

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXOpenHistory()   
	Local oHistory 	:= Nil   
	Local nTable	:= 1

	If ( aTables == Nil )
		//-------------------------------------------------------------------
		// Lista de tabelas do histórico.
		//-------------------------------------------------------------------
		aTables := {}	 
		
		//-------------------------------------------------------------------
		// Cria a tabela de períodos. 
		//-------------------------------------------------------------------  
		oHistory	:= TBITable():New( "HY6", "HY6" ) 
	
		oHistory:AddField( TBIField():New( "HY6_TABLE" 		,"C",03				,0))
		oHistory:AddField( TBIField():New( "HY6_FILE"  		,"C",06 			,0))
		oHistory:AddField( TBIField():New( "HY6_OPER"  		,"C",01 			,0))
		oHistory:AddField( TBIField():New( "HY6_GRPEMP"  	,"C",GROUP_SIZE		,0))	
		oHistory:AddField( TBIField():New( "HY6_CDEMPR"  	,"C",FILIAL_SIZE	,0))	
		oHistory:AddField( TBIField():New( "HY6_CDUNEG"  	,"C",FILIAL_SIZE	,0))	    
		oHistory:AddField( TBIField():New( "HY6_FILIAL"  	,"C",FILIAL_SIZE	,0))
		oHistory:AddField( TBIField():New( "HY6_DATE"  		,"C",08 			,0))
		oHistory:AddField( TBIField():New( "HY6_HASH"  		,"C",32 			,0))		
		oHistory:AddField( TBIField():New( "HY6_EXEC"  		,"C",32 			,0))
		oHistory:addIndex( TBIIndex():New( "HY61", {"HY6_TABLE", "HY6_FILE", "HY6_OPER", "HY6_CDEMPR", "HY6_CDUNEG", "HY6_FILIAL", "HY6_GRPEMP"}, .F.) )  
			
		aAdd( aTables, oHistory )
	EndIf 

	//-------------------------------------------------------------------
	// Abre a tabela. 
	//------------------------------------------------------------------- 
	For nTable := 1 To Len( aTables )
		If !( aTables[nTable]:lIsOpen() )
			aTables[nTable]:bLogger( {|x| BIXSysOut("BIXOPENHISTORY", aTables[nTable]:cTablename() + " " + x, INFO )} )
			aTables[nTable]:ChkStruct(.T.)
			aTables[nTable]:lOpen()
		EndIf
	Next nTable 
Return .T.        

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSetHistory
Grava o histórico de extração da entidade. 

@param cEntity, caracter, Tabela de Smart Area que terá o histórico gravado. 
@param nType, numérico, Tipo da extração COMPLETE ou CONDITIONAL. 
@param lUnique, lógico, Indica se é limpeza ou extração. 

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------
Function BIXSetHistory( cEntity, nType, lUnique )    
	Local nLog				:= 0
	Local cCompany	   		:= Space( FILIAL_SIZE ) 
	Local cUnitBusiness		:= Space( FILIAL_SIZE )
	Local cBranch			:= Space( FILIAL_SIZE )  
	Local cFile				:= Space( FILE_SIZE )
	Local cGrpEmp	   		:= Space( GROUP_SIZE )   
	Local cTable			:= ""
	Local cMD5				:= "" 
	Local cUpdate			:= "" 
	Local cOperation		:= ""
	Local lHistory			:= .F.
	Local lShared			:= .F. 

	Default cEntity			:= ""
	Default nType			:= COMPLETE
	Default lUnique			:= .F.
	
	//-------------------------------------------------------------------
	// Identifica a operação que esá sendo realizada. 
	//-------------------------------------------------------------------	
	cOperation := If( lUnique, "1", "2" )
	
	//-------------------------------------------------------------------
	// Identifica a tabela do fluxo principal da entidade. 
	//-------------------------------------------------------------------
	cTable	:= BIXMainTable( cEntity )
	
	//-------------------------------------------------------------------
	// Identifica se a opção de compartilhamento de tabelas entre 
	// empresas está habilitada. 
	//-------------------------------------------------------------------
	lShared := BIXParInfo( PARM_COMPEMP, "L", .F. )

	If ! ( Empty( cTable ) )   
		//-------------------------------------------------------------------
		// Identifica o compartilhamento da tabela. 
		//-------------------------------------------------------------------		
		If ! ( lUnique )
			cFile 			:= BIXGetFile( cTable, cEntity )
			cCompany		:= PadR( FWCompany( cTable )		, FILIAL_SIZE )
			cUnitBusiness	:= PadR( FWUnitBusiness( cTable )	, FILIAL_SIZE )
			cBranch	   		:= PadR( FWFilial( cTable )			, FILIAL_SIZE )
			
			If ! ( lShared ) .And. ! ( cEntity == "HK2" )  
				cGrpEmp	   	:= PadR( cEmpAnt					, GROUP_SIZE )
			EndIf   
		EndIf 
		
		//-------------------------------------------------------------------
		// Identifica se a extração é condicional. 
		//-------------------------------------------------------------------
		If ( ! lUnique .And. BIXHistCond( cEntity, cTable, nType ) )		         
		 	nLog := BIXHistCfg( cTable )

	   		//-------------------------------------------------------------------
			// Identifica se o log de registro está configurado. 
			//-------------------------------------------------------------------	
		   	If ! ( nLog == LOG_NONE )                
				cTemp 	:= BIXHistLog( cTable, nLog )  
				
				If ( Select( cTemp ) > 0 )
		   	   		While !( cTemp )->( Eof() )       
						cUpdate := BIXHistChange( cTable ) 
	                     
		       			If ( ! Empty( cUpdate ) )    
							If ( CToD( cUpdate ) == Date() )    
								cMD5 += BIXHistRecno( cTemp )						
							EndIf  		
						EndIf 
		
						( cTemp )->( dbSkip() ) 
					EndDo    

					( cTemp )->( DBCloseArea() )   
				EndIf
			EndIf
			
			//-------------------------------------------------------------------
			// Hash com os registro alterados antes da última extração. 
			//-------------------------------------------------------------------	
		   	cMD5 := MD5( cMD5, 2 )
		EndIf 	
	EndIf   	   

   	BIXOpenHistory()   
        
	//-------------------------------------------------------------------
	// Identifica se grava ou atualiza o histórico. 
	//-------------------------------------------------------------------    
   	lHistory := HY6->( DBSeek( cEntity + cFile + cOperation + cCompany + cUnitBusiness + cBranch + cGrpEmp) )
   
	//-------------------------------------------------------------------
	// Insere a entidade no histórico. 
	//-------------------------------------------------------------------
 	If ( ( lHistory .And. HY6->( SimpleLock() ) ) .Or. ! lHistory )
	 	If ( RecLock( "HY6", ! lHistory  ) )
			HY6->HY6_TABLE	:= cEntity
			HY6->HY6_FILE	:= cFile
			HY6->HY6_OPER	:= cOperation
			HY6->HY6_GRPEMP := cGrpEmp
			HY6->HY6_CDEMPR := cCompany
			HY6->HY6_CDUNEG := cUnitBusiness
			HY6->HY6_FILIAL := cBranch  
			HY6->HY6_DATE  	:= DToC( Date() )   
			HY6->HY6_HASH  	:= cMD5	
			HY6->HY6_EXEC	:= BIXGetRun()

			HY6->( MsUnlock() )
		EndIf 
	EndIf 
Return    
        
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCheckHistory
Identifica se uma determinada entidade da Smart Area, relacionada com 
uma tabela do Protheus, deve ser extraída. Para determinar se uma 
dimensão deve ser extraída, é verificado se a tabela do Protheus rela
cionada com a dimensão sofreu alteração desde a última importação. Sem
pre que houver inclusão a função retornará .T. Em caso de alteração, 
quando um registro for alterado antes da extração e, no mesmo dia o 
mesmo registro for alterado novamente a próxima extração do mesmo dia 
da alteração não considerará a origem de dados alterada. 

@param cEntity, caracter, Tabela da Smart Area que será extraída. 
@param nType, numérico, Tipo da extração COMPLETE ou CONDITIONAL.
@param lSet, lógico, Identifica se deve atualizar o histórico. 
@param lUnique, lógico, Identifica se a verificação é única, ou seja, identifica apenas se a entidade já foi 
						verificada em um processo de extração.   
@return Indica se haverá extração da dimensão. 

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------
Function BIXCheckHistory( cEntity, nType, lSet, lUnique ) 
	Local cCompany	   		:= Space( FILIAL_SIZE ) 
	Local cUnitBusiness		:= Space( FILIAL_SIZE )
	Local cBranch			:= Space( FILIAL_SIZE )    
	Local cFile				:= Space( FILE_SIZE )
	Local cGrpEmp	   		:= Space( GROUP_SIZE )   
	Local cTable			:= ""
	Local cMD5				:= "" 
	Local cUpdate			:= "" 
	Local cOperation		:= ""
	Local cLock				:= ""
	Local nLog				:= 0
	Local nHandle			:= 0
	Local lHistory			:= .F. 
	Local lShared			:= .F. 
	Local lExtract			:= .T. 

	Default cEntity			:= ""
	Default nType			:= COMPLETE
	Default lSet 			:= .T. 
	Default lUnique			:= .F.
	
	//-------------------------------------------------------------------
	// Monta o lock. 
	//------------------------------------------------------------------- 
	cLock 	:= BIXLock( "CHECK", cEntity, .F. )  

	// ------------------------------------------------------
	// Realiza o lock da entidade. 
	// ------------------------------------------------------
	While ( ( nHandle := FCreate( cLock, 1 ) ) == -1 )
		Sleep( 100 )    
	EndDo	
	
	//-------------------------------------------------------------------
	// Identifica a operação que esá sendo realizada. 
	//-------------------------------------------------------------------	
	cOperation := If( lUnique, "1", "2" )
	
	//-------------------------------------------------------------------
	// Identifica a tabela do fluxo principal da entidade. 
	//-------------------------------------------------------------------
	cTable	:= BIXMainTable( cEntity )

	//-------------------------------------------------------------------
	// Identifica se a opção de compartilhamento de tabelas entre 
	// empresas está habilitada. 
	//-------------------------------------------------------------------
	lShared := BIXParInfo( PARM_COMPEMP, "L", .F. )

	If ( ! Empty( cTable ) .Or. lUnique )  
		BIXOpenHistory()  		

		If ! ( lUnique )
			//-------------------------------------------------------------------
			// Identifica o compartilhamento da tabela. 
			//-------------------------------------------------------------------
			cFile 			:= BIXGetFile( cTable, cEntity )
			cCompany		:= PadR( FWCompany( cTable )		, FILIAL_SIZE )
			cUnitBusiness	:= PadR( FWUnitBusiness( cTable )	, FILIAL_SIZE )
			cBranch	   		:= PadR( FWFilial( cTable )			, FILIAL_SIZE )
			
			If ! ( lShared ) .And. ! ( cEntity == "HK2" )   
				cGrpEmp	   	:= PadR( cEmpAnt					, GROUP_SIZE )
			EndIf   
		Endif 
		
		//-------------------------------------------------------------------
		// Localiza as informações do histórico. 
		//-------------------------------------------------------------------
		lHistory := HY6->( DBSeek( cEntity + cFile + cOperation + cCompany + cUnitBusiness + cBranch + cGrpEmp ) )  	

		//-------------------------------------------------------------------
		// Verifica se a entidade já foi extraída. 
		//-------------------------------------------------------------------
		If ( lHistory ) 
			If ( BIXGetRun() == AllTrim( HY6->HY6_EXEC )	)
				lExtract := .F.
			EndIf
		EndIf 

		//-------------------------------------------------------------------
		// Identifica se a extração é condicional. 
		//-------------------------------------------------------------------
	   	If ( ! lUnique .And. BIXHistCond( cEntity, cTable, nType )  .And. ( lHistory ) .And. ( lExtract ) )
		 	nLog := BIXHistCfg( cTable )

			//-------------------------------------------------------------------
			// Identifica se o log de registro está configurado. 
			//-------------------------------------------------------------------	
		   	If ! ( nLog == LOG_NONE )		   	    
				cTemp 	:= BIXHistLog( cTable, nLog )
				  
				If ( Select( cTemp ) > 0 )
		   	   		While !( cTemp )->( Eof() )  
		   	   			//-------------------------------------------------------------------
						// Recupera a data de gravação do log do registro. 
						//-------------------------------------------------------------------    
						cUpdate := BIXHistChange( cTable )   
						
		       			If ( ! Empty( cUpdate ) )  
							//-------------------------------------------------------------------
							// Verifica se a origem é mais atual que a dimensão?
							//-------------------------------------------------------------------  
							If ( CToD( cUpdate ) > CToD( HY6->HY6_DATE ) ) 
								lExtract := .T. 
							 	Exit  
							//-------------------------------------------------------------------
							// Verifica se a  origem é tão recente quanto a dimensão? 
							//------------------------------------------------------------------- 	  	 	   
							ElseIf ( CToD( cUpdate ) == CToD( HY6->HY6_DATE ) ) 
								lExtract := .F. 
								cMD5 += BIXHistRecno( cTemp ) 	
							//-------------------------------------------------------------------
							// Verifica se a  origem é menos atual que a dimensão?
							//------------------------------------------------------------------- 
							Else
							  	lExtract := .F.							
							EndIf  		
						EndIf 
		
						( cTemp )->( dbSkip() ) 
					EndDo
                      
					//-------------------------------------------------------------------
					// Realiza a comparação do hash para determinar se houve alteração.  
					//------------------------------------------------------------------- 	
					If ! ( lExtract ) .Or. ( ( cTemp )->( RecCount() ) == 0 ) 
						If ! ( MD5( cMD5, 2 ) == HY6->HY6_HASH ) 
					   		lExtract := .T.
					   	Else
					   	  	lExtract := .F.		 
						EndIf 
					EndIf   

					( cTemp )->( DBCloseArea() ) 
				EndIf
			Else
				BIXSysOut("BIXCheckHistory", STR0001 + cTable + STR0002 + cEntity, WARNING) //'Log de registro não configurado para a tabela ' ### ' do Protheus, origem da dimensão '
			EndIf
		EndIf			
	EndIf	
	
	//-------------------------------------------------------------------
	// Atualiza o histórico de extração. 
	//------------------------------------------------------------------- 
	If ( lSet )
		BIXSetHistory( cEntity, nType, lUnique ) 
	EndIf 
	
	//-------------------------------------------------------------------
	// Remove a marca de bloqueio do processo. 
	//------------------------------------------------------------------- 
	If ! ( nHandle == -1 )
		FClose( nHandle )  
		FErase( cLock )
	EndIf
Return lExtract  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetRun  
Retorna a data e hora do agendamento da extração realizada. 

@param cTaskID, caracter, Tarefa em execução no schedule.
@return cExecution, caracter, Data e hora do agendamento em execução. 

@author  Valdiney V GOMES
@since   11/09/2013
/*/
//-------------------------------------------------------------------
Function BIXGetRun( cTaskID )
	Local cTemp			:= ""
	Local cQuery 		:= ""
	Local cTaskID		:= ""
	Local cExecution 	:= ""
	
	Default cTaskID		:= ""
	
	//-------------------------------------------------------------------
	// Recupera o ID da tarefa em execução pelo schedule. 
	//-------------------------------------------------------------------		
	If ( Empty( cTaskID ) )
		cTaskID := BIXTaskRunning()
	EndIf

	//-------------------------------------------------------------------
	// Recupera a data e hora de execução. 
	//-------------------------------------------------------------------		
	cExecution	:= DToS( Date() ) + Substr( Time(), 1, 5 ) 	

	If ! ( Empty( cTaskID ) )
		//-------------------------------------------------------------------
		// Verifica se a hora do agendamento está em cache. 
		//-------------------------------------------------------------------		
		If ( Empty( cTaskTime ) ) 
			//-------------------------------------------------------------------
			// Verifica se a extração está sendo executada simulando o schedule. 
			//-------------------------------------------------------------------				
			If ( "DUMMY" $ Upper( cTaskID ) )		
				cTaskTime := StrTran( cTaskID, "DUMMY", "" )
			Else
				If ( TCCanOpen( "SCHDTSK" ) )
					cTemp		:= GetNextAlias() 
					
				    //-------------------------------------------------------------------
					// Monta a query para recuperar a hora de execução do agendamento. 
					//-------------------------------------------------------------------			
					cQuery := " SELECT" 
					cQuery += "		TSK_DIA," 
					cQuery += "		TSK_HORA"
					cQuery += " FROM"
					cQuery += " 	SCHDTSK "
					cQuery += " WHERE "
					cQuery += "		TSK_CODIGO = '" + SubStr( cTaskID, 1, 6 ) + "'" 
					cQuery += "		AND " 
					cQuery += "		TSK_ITEM   = '" + SubStr( cTaskID, 7 ) + "'" 
		
				 	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTemp, .T., .F.)
				 	
				 	//-------------------------------------------------------------------
					// Recupera a hora de execução da tarefa. 
					//-------------------------------------------------------------------		
				 	If ! (cTemp)->( Eof() )
				 		cTaskTime 	:= AllTrim( (cTemp)->TSK_DIA + (cTemp)->TSK_HORA )
				 	EndIf 
				 	
					(cTemp)->( DBCloseArea() )
				EndIf 
			EndIf
			 
			//-------------------------------------------------------------------
			// Retorna a hora de execução da tarefa.  
			//-------------------------------------------------------------------		
			If ! ( Empty( cTaskTime ) )
				cExecution := AllTrim( cTaskTime )
			EndIf
		Else	
		 	//-------------------------------------------------------------------
			// Retorna, do cache, a hora de execução da tarefa. 
			//-------------------------------------------------------------------	
			cExecution := AllTrim( cTaskTime )
		EndIf 
 	EndIf 
Return cExecution