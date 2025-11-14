#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXDEFS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "BIXHISTORY.CH"      
  
#DEFINE FILIAL_SIZE 	12 
#DEFINE FILE_SIZE 		06

#DEFINE LOG_NONE		0 
#DEFINE LOG_INSERT		1 
#DEFINE LOG_UPDATE		2

#DEFINE COMPLETE		1 
#DEFINE CONDITIONAL		2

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
		oHistory:AddField( TBIField():New( "HY6_CDEMPR"  	,"C",FILIAL_SIZE	,0))	
		oHistory:AddField( TBIField():New( "HY6_CDUNEG"  	,"C",FILIAL_SIZE	,0))	    
		oHistory:AddField( TBIField():New( "HY6_FILIAL"  	,"C",FILIAL_SIZE	,0))
		oHistory:AddField( TBIField():New( "HY6_DATE"  		,"C",08 			,0))
		oHistory:AddField( TBIField():New( "HY6_HASH"  		,"C",32 			,0))		
		oHistory:AddField( TBIField():New( "HY6_EXEC"  		,"C",32 			,0))
		oHistory:addIndex( TBIIndex():New( "HY61", {"HY6_TABLE", "HY6_FILE", "HY6_OPER", "HY6_CDEMPR", "HY6_CDUNEG", "HY6_FILIAL"}, .F.) )  
			
		aAdd( aTables, oHistory )
	EndIf 

	//-------------------------------------------------------------------
	// Abre a tabela. 
	//------------------------------------------------------------------- 
	For nTable := 1 To Len( aTables )
		If !( aTables[nTable]:lIsOpen() )
			aTables[nTable]:bLogger( {|x| Sysout("BIXOPENHISTORY", aTables[nTable]:cTablename() + " " + x, INFO )} )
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
@param lDelete, lógico, Indica se é limpeza ou extração. 

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------
Function BIXSetHistory( cEntity, nType, lDelete )     
	Local nLog				:= 0
	Local cCompany	   		:= Space( FILIAL_SIZE ) 
	Local cUnitBusiness		:= Space( FILIAL_SIZE )
	Local cBranch			:= Space( FILIAL_SIZE )  
	Local cFile				:= Space( FILE_SIZE )  
	Local cTable			:= ""
	Local cMD5				:= "" 
	Local cUpdate			:= "" 
	Local cOperation		:= ""
	Local lHistory			:= .F. 

	Default cEntity			:= ""
	Default nType			:= COMPLETE
	Default lDelete			:= .F.
	
	//-------------------------------------------------------------------
	// Identifica a operação que esá sendo realizada. 
	//-------------------------------------------------------------------	
	cOperation := If( lDelete, "1", "2" )
	
	//-------------------------------------------------------------------
	// Identifica a tabela do fluxo principal da entidade. 
	//-------------------------------------------------------------------
	cTable	:= BIXGetTable( cEntity )

	If ! ( Empty( cTable ) )   
		//-------------------------------------------------------------------
		// Identifica o compartilhamento da tabela. 
		//-------------------------------------------------------------------		
		If ! ( lDelete )
			cFile 			:= BIXGetFile( cTable, cEntity )
			cCompany		:= PadR( FWCompany( cTable )		, FILIAL_SIZE )
			cUnitBusiness	:= PadR( FWUnitBusiness( cTable )	, FILIAL_SIZE )
			cBranch	   		:= PadR( FWFilial( cTable )			, FILIAL_SIZE )   
		EndIf 
		
		//-------------------------------------------------------------------
		// Identifica se a extração é condicional. 
		//-------------------------------------------------------------------
		If ( ! lDelete .And. BIXConditional( cEntity, cTable, nType ) )		         
		 	nLog := BIXGetConfig( cTable )

	   		//-------------------------------------------------------------------
			// Identifica se o log de registro está configurado. 
			//-------------------------------------------------------------------	
		   	If ! ( nLog == LOG_NONE )                
				cTemp 	:= BIXGetLog( cTable, nLog )  
				
				If ( Select( cTemp ) > 0 )
		   	   		While !( cTemp )->( Eof() )       
						cUpdate := BIXGetChange( cTable, (cTemp)->TRB_INSERT, (cTemp)->TRB_UPDATE ) 
	                     
		       			If ( ! Empty( cUpdate ) )    
							If ( CToD( cUpdate ) == Date() )    
								cMD5 += BIXGetRecno( cTemp )						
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
   	lHistory := HY6->( DBSeek( cEntity + cFile + cOperation + cCompany + cUnitBusiness + cBranch ) )
   
	//-------------------------------------------------------------------
	// Insere a entidade no histórico. 
	//-------------------------------------------------------------------
 	If ( ( lHistory .And. HY6->( SimpleLock() ) ) .Or. ! lHistory )
	 	If ( RecLock( "HY6", ! lHistory  ) )
			HY6->HY6_TABLE	:= cEntity
			HY6->HY6_FILE	:= cFile
			HY6->HY6_OPER	:= cOperation
			HY6->HY6_CDEMPR := cCompany
			HY6->HY6_CDUNEG := cUnitBusiness
			HY6->HY6_FILIAL := cBranch  
			HY6->HY6_DATE  	:= DToC( Date() )
			IF !lDelete 
				HY6->HY6_HASH  	:= cMD5
			EndIf	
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
mesmo registro for alterado novamente a próxima extração do mesmo dia da 
alteração não considerará a origem de dados alterada. 

@param cEntity, caracter, Tabela da Smart Area que será extraída. 
@param nType, numérico, Tipo da extração COMPLETE ou CONDITIONAL.
@param lSet, lógico, Identifica se deve atualizar o histórico. 
@param lDelete, lógico, Indica se é limpeza ou extração.  

@return Indica se haverá extração da dimensão. 

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------
Function BIXCheckHistory( cEntity, nType, lSet, lDelete )  
	Local cCompany	   		:= Space( FILIAL_SIZE ) 
	Local cUnitBusiness		:= Space( FILIAL_SIZE )
	Local cBranch			:= Space( FILIAL_SIZE )    
	Local cFile				:= Space( FILE_SIZE ) 
	Local cTable			:= ""
	Local cMD5				:= "" 
	Local cUpdate			:= "" 
	Local cOperation		:= ""
	Local cLock				:= ""
	Local nLog				:= 0
	Local nHandle			:= 0
	Local lHistory			:= .F. 
	Local lExtract			:= .T. 

	Default cEntity			:= ""
	Default nType			:= COMPLETE
	Default lSet 			:= .T. 
	Default lDelete			:= .F.
	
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
	cOperation := If( lDelete, "1", "2" )
	
	//-------------------------------------------------------------------
	// Identifica a tabela do fluxo principal da entidade. 
	//-------------------------------------------------------------------
	cTable	:= BIXGetTable( cEntity )

	If ( ! Empty( cTable ) .Or. lDelete )  
		BIXOpenHistory()  		

		If ! ( lDelete )
			//-------------------------------------------------------------------
			// Identifica o compartilhamento da tabela. 
			//-------------------------------------------------------------------
			cFile 			:= BIXGetFile( cTable, cEntity )
			cCompany		:= PadR( FWCompany( cTable )		, FILIAL_SIZE )
			cUnitBusiness	:= PadR( FWUnitBusiness( cTable )	, FILIAL_SIZE )
			cBranch	   		:= PadR( FWFilial( cTable )			, FILIAL_SIZE ) 
		Endif 

		//-------------------------------------------------------------------
		// Localiza as informações do histórico. 
		//-------------------------------------------------------------------
		lHistory := HY6->( DBSeek( cEntity + cFile + cOperation + cCompany + cUnitBusiness + cBranch ) )
		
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
	   	If ( ! lDelete .And. BIXConditional( cEntity, cTable, nType )  .And. ( lHistory ) .And. ( lExtract ) )
		 	nLog := BIXGetConfig( cTable )

			//-------------------------------------------------------------------
			// Identifica se o log de registro está configurado. 
			//-------------------------------------------------------------------	
		   	If ! ( nLog == LOG_NONE )		   	    
				cTemp 	:= BIXGetLog( cTable, nLog )
				  
				If ( Select( cTemp ) > 0 )
		   	   		While !( cTemp )->( Eof() )  
		   	   			//-------------------------------------------------------------------
						// Recupera a data de gravação do log do registro. 
						//-------------------------------------------------------------------    
						cUpdate := BIXGetChange( cTable, (cTemp)->TRB_INSERT, (cTemp)->TRB_UPDATE  )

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
								cMD5 += BIXGetRecno( cTemp ) 	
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
				SysOut("BIXCheckHistory", STR0001 + cTable + STR0002 + cEntity, WARNING) //'Log de registro não configurado para a tabela ' ### ' do Protheus, origem da dimensão '
			EndIf
		EndIf			
	EndIf	
	
	//-------------------------------------------------------------------
	// Atualiza o histórico de extração. 
	//------------------------------------------------------------------- 
	If ( lSet )
		BIXSetHistory( cEntity, nType, lDelete ) 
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
/*/{Protheus.doc} BIXGetTable
Retorna a tabela principal do fluxo de extração de uma fato ou dimensão.                                          

@param cEntity, caracter, Fato ou dimensão analisada.    
@return cTable, caracter, Tabala principal do fluxo de extração.  

@author  Valdiney V GOMES
@since   02/03/2015
/*/
//-------------------------------------------------------------------   
Function BIXGetTable( cEntity ) 
	Local aDimension 	:= BIXGetDimensao()
	Local aFact   		:= BIXGetMap()
	Local cTable		:= ""
	Local nDimension 	:= 0
	Local nFact			:= 0

	Default cEntity		:= ""
	
	//-------------------------------------------------------------------
	// Localiza a dimensão... 
	//-------------------------------------------------------------------
    nDimension := aScan( aDimension, {|x| x[1] == AllTrim( cEntity ) } )  
	
	If ( nDimension > 0 )
		//-------------------------------------------------------------------
		// ...retorna a tabela do fluxo principal. 
		//-------------------------------------------------------------------	
		cTable := aDimension[nDimension][4] 
	Else
		//-------------------------------------------------------------------
		// Localiza a fato... 
		//-------------------------------------------------------------------
    	nFact := aScan( aFact, {|x| x[1] == AllTrim( cEntity ) } )  
		
		If ( nFact > 0 )
			//-------------------------------------------------------------------
			// ...retorna a tabela do fluxo principal. 
			//-------------------------------------------------------------------	
			cTable := aFact[nFact][2]	
		EndIf 	
	EndIf
Return cTable    

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXConditional
Identifica se pode ser executa extração condicional para um entidade .                                          

@param cEntity, caracter, Fato ou dimensão analisada.    
@param cTable, caracter, Tabela origem da entidade no ERP.   
@param nType, numérico, Tipo de extração.   
@return lConditional, lógico, Identifica se pode ser realizada extração condicional.  

@author  Valdiney V GOMES
@since   02/03/2015
/*/
//-------------------------------------------------------------------   
Static Function BIXConditional( cEntity, cTable, nType ) 
	Local aDimension 	:= BIXGetDimensao() 
	Local nEntity			:= 0
	Local lConditional	:= .F.
	
	Default cEntity		:= ""
	Default nType			:= COMPLETE
	
	//-------------------------------------------------------------------
	// Identifica se a extração é condicional. 
	//-------------------------------------------------------------------
	lConditional := ( nType == CONDITIONAL )
	
	If ( lConditional )
		//-------------------------------------------------------------------
		// Identifica se a entidade é uma dimensão. 
		//-------------------------------------------------------------------
		lConditional	:= ( aScan( aDimension, {|x| x[1] == AllTrim( cEntity ) } )  > 0 )   
		
		If ( lConditional )
			//-------------------------------------------------------------------
			// Identifica se o fluxo principal é diferente de SX5 ou BIX. 
			//-------------------------------------------------------------------
			lConditional := ! ( cTable $ "SX5|BIX" )
		EndIf 
	EndIf
Return lConditional  
       
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetChange
Retorna a maior data entre inclusão e alteração do log de registros
para um determinado registro do alias gerado pela função BIXGetLog
posicionado no momento da execução da função.                                          

@param cTable, caracter, Tabela que será analisada.    
@param cInfoInsert, caracter, Informações de inclusão do registro
@param cInfoUpdate, caracter, Informações de alteração do registro
@return cUpdate, caracter, Data da última alteração do registro.  

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------   
Static Function BIXGetChange( cTable, cInfoInsert, cInfoUpdate ) 
	Local cUpdate		:= ""
	Local nLog			:=  BIXGetConfig( cTable )  
	
	//-------------------------------------------------------------------
	// Log de alteração. 
	//-------------------------------------------------------------------
	If ( nLog == LOG_INSERT + LOG_UPDATE .Or. nLog == LOG_UPDATE ) 
		cUpdate := BIXLeLg(cInfoUpdate)
	EndIf	   		 

	//-------------------------------------------------------------------
	// Log de inclusão. 
	//-------------------------------------------------------------------
	If ( nLog == LOG_INSERT + LOG_UPDATE .Or. nLog == LOG_INSERT ) 
		If ( Empty( cUpdate ) )
			cUpdate := BIXLeLg(cInfoInsert)	
		EndIf
	EndIf
Return cUpdate  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetRecno  
Retorna o recno do registro posicionado. 

@param cTemp, caracter, Alias gerado pela função BIXGetLog. 
@return cRecno, caracter, Chave de alteração registro. 

@author  Valdiney V GOMES
@since   02/12/2013
/*/
//-------------------------------------------------------------------   
Static Function BIXGetRecno( cTemp ) 
	Local cRecno := ""
	
	cRecno += AllTrim( cBIStr( ( cTemp )->R_E_C_N_O_ ) ) 
Return cRecno

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetConfig  
Retorna os logs configurados para uma determinada tabela, podendo tra
tar qualquer configuração de log.

@param cTable, caracter, Tabela que será analisada. 
@return nLog, numérico, Indica qual log de registro foi configurado. 

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------   
Static Function BIXGetConfig( cTable )
	Local aArea		:= GetArea()
   	Local cInsertLog	:= BIXLogField( cTable, "USERLGI" )      
   	Local cUpdateLog	:= BIXLogField( cTable, "USERLGA" )  	
	Local nLog			:= LOG_NONE
   	Local lUpdateLog	:= .F. 
   	Local lInsertLog	:= .F. 
   	
   	Default cTable	:= ""
   	
	DBSelectArea( cTable ) 	
	
	//-------------------------------------------------------------------
	// Localiza os campos do log de registro. 
	//-------------------------------------------------------------------
   	lInsertLog := ( cTable )->( FieldPos( cInsertLog ) ) > 0
   	lUpdateLog := ( cTable )->( FieldPos( cUpdateLog ) ) > 0  
   	
	//-------------------------------------------------------------------
	// Identifica se os logs estão configurados. 
	//-------------------------------------------------------------------	       
    If ( lInsertLog .And. lUpdateLog  ) 
		nLog := LOG_INSERT + LOG_UPDATE
    ElseIf ( lUpdateLog )
      	nLog := LOG_UPDATE
    ElseIf ( lInsertLog )  
      	nLog := LOG_INSERT     
    EndIf 
	
	RestArea( aArea )
Return nLog

Function BIXLGConfig( cTable )
Return BIXGetConfig( cTable )

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetLog   
Retorna todos os logs de registro de uma determinada tabela ordenado
pelo R_E_C_N_O_ em ordem decrescente. Desta forma, caso tenha ocorri
do uma inclusão, não é necessário iterar por todos os registros. 

@param cTable, caracter, Tabela que será analisada. 
@return cTemp, caracter, Alias aberto da lista de logs de registro.  

@author  Valdiney V GOMES
@since   28/11/2013
/*/
//-------------------------------------------------------------------
Static Function BIXGetLog( cTable, nLog )
	Local cTemp		:= GetNextAlias() 
   	Local cInsertLog	:= BIXLogField( cTable, "USERLGI" )      
   	Local cUpdateLog	:= BIXLogField( cTable, "USERLGA" )
	
	Default cTable	:= ""
	Default nLog		:= BIXGetConfig( cTable, .T. )

	//-------------------------------------------------------------------
	// Monta a pesquisa para registros com log. 
	//-------------------------------------------------------------------
    If ! ( nLog == 0 )       
    	cQuery := " SELECT " 
    	
    	//-------------------------------------------------------------------
		// Verifica quais os campos de log. 
		//-------------------------------------------------------------------
    	Do Case
	   		Case ( nLog == LOG_INSERT + LOG_UPDATE )
				cQuery += cInsertLog + " TRB_INSERT , "
				cQuery += cUpdateLog + " TRB_UPDATE, R_E_C_N_O_ "
	   		Case ( nLog == LOG_INSERT )
				cQuery += cInsertLog + " TRB_INSERT, ' ' TRB_UPDATE, R_E_C_N_O_ "
	   		Case ( nLog == LOG_UPDATE )
				cQuery += cUpdateLog + " TRB_UPDATE, ' ' TRB_INSERT, R_E_C_N_O_ "
	   	EndCase

    	cQuery += " FROM " + RetSqlName( cTable ) 
      	cQuery += " WHERE "
      
      	//-------------------------------------------------------------------
		// Verifica o conteúdo do log. 
		//-------------------------------------------------------------------
      	Do Case
	   		Case ( nLog == LOG_INSERT + LOG_UPDATE )
				cQuery += "(" + cInsertLog + " <> '' OR "	
	      		cQuery += cUpdateLog + " <> '') " 
	   		Case ( nLog == LOG_INSERT )
				cQuery += cInsertLog + " <> '' "	
	   		Case ( nLog == LOG_UPDATE )
				cQuery += cUpdateLog + " <> '' "		
	   	EndCase
      	     
      	cQuery += " AND D_E_L_E_T_ = ' ' "
      	cQuery += " ORDER BY R_E_C_N_O_ DESC" 

	 	DBUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cTemp, .T., .F. )
 	EndIf  	      	 
Return cTemp

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogField  
Retorna o nome do campo de log de inclusão e alteração de uma tabela. 

@return cField 	Nome do campo do log de alteração e inclusão. 

@author  Valdiney V GOMES
@since   02/03/2015
/*/
//-------------------------------------------------------------------
Static Function BIXLogField( cTable, cLog )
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
/*/{Protheus.doc} BIXGetRun  
Retorna a data e hora do agendamento da extração realizada. 

@return cExecution, caracter, Data e hora do agendamento em execução. 

@author  Valdiney V GOMES
@since   11/09/2013
/*/
//-------------------------------------------------------------------
Function BIXGetRun()
	Local cTemp			:= ""
	Local cQuery 		:= ""
	Local cTaskID		:= ""
	Local cExecution 	:= ""
	
	//-------------------------------------------------------------------
	// Recupera o ID da tarefa em execução pelo schedule. 
	//-------------------------------------------------------------------		
	cTaskID 	:= BIXTaskRunning()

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

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetFile  
Retorna a data e hora do agendamento da extração realizada. 

@param cTable, caracter, Alias de uma tabela do Protheus. 
@param cEntity, caracter, Entidade em processamento.   
@return cFile, caracter, Nome do arquivo no banco de dados.. 

@author  Valdiney V GOMES
@since   29/02/2015
/*/
//-------------------------------------------------------------------
Static Function BIXGetFile( cTable, cEntity )
	Local cGroup	:= PadR( FWGrpCompany(), 2 )
	Local cFile 	:= ""
	
	Default cTable	:= ""
	Default cEntity	:= ""
	
	//-------------------------------------------------------------------
	// Identifica se é uma tabela do Protheus.  
	//-------------------------------------------------------------------
	If ( ! cTable == "BIX" .And. AliasInDic( cTable ) )
		//-------------------------------------------------------------------
		// Retorna o nome do arquivo do alias.  
		//-------------------------------------------------------------------		
		SX2->( DBSetOrder(1) )
		
		If ( SX2->( MSSeek( cTable ) ) )
			cFile := AllTrim( SX2->X2_ARQUIVO )		
		EndIf	
	Else
		//-------------------------------------------------------------------
		// Retorna o próprio alias da entidade.  
		//-------------------------------------------------------------------	
		If ( cEntity == "HK2" )
			cFile := PadR( cEntity, 6, "0" ) 
		Else
			cFile := PadR( cEntity + cGroup, 6, "0" )
		EndIf			
	EndIf 
Return cFile   

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAddLGField  
Retorna a data e hora do agendamento da extração realizada. 

@param cTable, caracter, Alias de uma tabela do Protheus. 
@return cCampos, caracter, Contém os campos _USERLGI\_USERLGA 

@author  Marcia Junko
@since   05/06/2017
/*/
//-------------------------------------------------------------------
Function BIXAddLGField( cTable ) 
	Local cCampos 	 := ""
	Local cInsertLog := ""      
   	Local cUpdateLog := ""
	Local nLog 	  	 := BIXGetConfig( cTable )
	
	If nLog > 0 
		cInsertLog	:= BIXLogField( cTable, "USERLGI" )      
	   	cUpdateLog	:= BIXLogField( cTable, "USERLGA" )
	EndIf
	
	//-------------------------------------------------------------------
	// Identifica quais campos devem ser adicionados 
	//-------------------------------------------------------------------	       
    If ( nLog == 3  ) 
		cCampos := cInsertLog + " USERLGI, " + cUpdateLog + " USERLGA "
    ElseIf ( nLog == 2  ) 
      	cCampos := cUpdateLog + " USERLGA, ' ' USERLGI"
    ElseIf ( nLog == 1  )   
      	cCampos := cInsertLog + " USERLGI, ' ' USERLGA"
    Else       
    	cCampos := " ' ' USERLGI, ' ' USERLGA"
    EndIf 		
Return cCampos 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAddLGField  
Retorna a data e hora do agendamento da extração realizada. 

@param cTable, caracter, Alias de uma tabela do Protheus. 
@return cCampos, caracter, Contém os campos _USERLGI\_USERLGA 

@author  Marcia Junko
@since   05/06/2017
/*/
//-------------------------------------------------------------------
Function BIXLastExec( cEntity )
 	Local cSvAlias := Alias()
	Local cQuery := ""
	Local cTmpTbl := GetNextAlias()
	Local cLastExec := ""
	
	cQuery := "SELECT HY6_DATE FROM HY6 WHERE HY6_TABLE = '" + cEntity + "' AND HY6_OPER = 1 AND D_E_L_E_T_ = ' '"
	
	//-------------------------------------------------------------------
	// Executa o DML. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,, cQuery ), cTmpTbl, .T., .F. )
	
	If (cTmpTbl)->(!Eof())
		cLastExec := DtoC(CTOD((cTmpTbl)->HY6_DATE))
	EndIf

	(cTmpTbl)->(DBCloseArea())
	
	If !Empty( cSvAlias )
		DbSelectArea( cSvAlias )
	EndIf
Return cLastExec

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLeLg  
Retorna a data da inclusão\alteração de determinado registro

@param cValue, caracter, conteúdo a ser validado 
@return cDateLG, caracter, data da inclusão\alteração do registro

@author  Marcia Junko
@since   05/06/2017
/*/
//-------------------------------------------------------------------
Function BIXLeLg(cValue)
	Local cLGDecript	:= ""
	Local cDateLG		:= ""
	
	Default cValue := ""
	
	If !Empty(cValue)
		//-------------------------------------------------------------------
		//Desembaralha o conteúdo da _USERLG
		//-------------------------------------------------------------------
		cLGDecript := Embaralha(cValue, 1)
		
		//-------------------------------------------------------------------
		// Converte a data
		//-------------------------------------------------------------------
		cDateLG := DtoC(CTOD("01/01/96","DDMMYY") + Load2In4(Substr(cLGDecript,16)))
	EndIf	
Return cDateLG
