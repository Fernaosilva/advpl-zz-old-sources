#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXDEFS.CH"   
#INCLUDE "BIXLOG.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogClear
Remove registros antigos do arquivo de log. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogClear() 
	Local nProcess 		:= HVY->( LastRec() ) 
	Local nLimit		:= BIXLogCfgGet( "CONFIG_RECORD", "N", 200 )
	Local nPeriodo		:= BIXLogCfgGet( "CONFIG_PERIOD", "N", 30 )
	Local nRecord		:= 0	
	Local nRemove		:= 0
	Local nActive		:= 0
	Local nTimeDiff		:= 0

	If !( HVY->( Eof() ) )
		HVY->( DBSetOrder(1) )
		HVY->( DBGoTop() )
		
		//-------------------------------------------------------------------
		// Identifica o range que precisa se removido. 
		//-------------------------------------------------------------------	
		nActive := ( nProcess - HVY->( Recno() ) )
		nRemove	:= ( nActive - nLimit )
		
		//-------------------------------------------------------------------
		// Varredura em todos os processos. Rotina criada para cancelar extrações obsoletas.
		//-------------------------------------------------------------------
		For nRecord := 0 To ( nActive )
			//-------------------------------------------------------------------
			// Verifica se o processo está marcado como em andamento.
			//-------------------------------------------------------------------
			If ( HVY->HVY_STATUS == EXT_ST_RUNNING )
				//-------------------------------------------------------------------
				// Verifica se o tempo que o processo está em andamento é maior igual do que período marcado nas configurações.
				//-------------------------------------------------------------------
				nTimeDiff := ( BIXDifTime( HVY->HVY_STARTD, HVY->HVY_STARTH, , , .F. ) ) / 1440
				
				If ( nTimeDiff >= nPeriodo )
					//-------------------------------------------------------------------
					// Efetua o controle do envio por e-mail.
					//-------------------------------------------------------------------	
					If ( TCCanOpen( "HVY") )
						If ! ( TCSQLExec( "UPDATE HVY SET HVY_STATUS =" + cBIStr( EXT_ST_CANCEL ) + " , HVY_FINISD = '" + DToS( Date() ) + "' , HVY_FINISH = '" + Time() + "' WHERE HVY_ID = '" + HVY->HVY_ID + "'" ) < 0 )
							TCSQLExec( "UPDATE HVZ SET HVZ_STATUS =" + cBIStr( EXT_ST_CANCEL ) + " , HVZ_FINISD = '" + DToS( Date() ) + "' , HVZ_FINISH = '" + Time() + "' WHERE HVZ_ID = '" + HVY->HVY_ID + "'" )
						Endif 
					EndIf
					
					//-------------------------------------------------------------------
					// Envia o alerta por e-mail.
					//-------------------------------------------------------------------
					BIXLogManMail( EXT_ST_CANCEL )						
				EndIf				
			EndIf	
						
			HVY->( DBSkip() )
		Next nRecord

		nRecord := 0
		HVY->( DBGoTop() )
				
		//-------------------------------------------------------------------
		// Verifica se é necessário realizar a limpeza. 
		//-------------------------------------------------------------------	
		If ( nRemove > 0 )  
			For nRecord := 0 To ( nRemove )		
				If ( TCCanOpen( "HVY") )
					If ! ( TCSQLExec( "DELETE FROM HVY WHERE HVY_ID ='" + HVY->HVY_ID + "'" ) < 0 ) 
						If ! ( TCSQLExec( "DELETE FROM HVZ WHERE HVZ_ID ='" + HVY->HVY_ID + "'" ) < 0 )
							TCSQLExec( "DELETE FROM HY5 WHERE HY5_ID ='" + HVY->HVY_ID + "' AND HY5_AREA ='" + HVZ->HVZ_AREA + "'AND HY5_FACT ='" + HVZ->HVZ_ENTITY + "'" )	
						EndIf
					Endif 
				EndIf
					
				HVY->( DBSkip() )
			Next nRecord
		EndIf		
	EndIf 
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogStExec
Retorna o status de uma entidade dentro de uma execução do schedule. 
O status da extração de uma entidade é definido pelo menor status en
contrado para entidades igual em qualquer processo dentro de uma ext
ração.

@param cEntity, caracter, Entidade em extração. 
@param cTaskID, caracter, Tarefa em execução no schedule.
@return nStatus		Status da extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogStExec( cEntity, cTaskID  )
	Local aAreaProcess	:= HVY->( GetArea() )
	Local aAreaEntity	:= HVZ->( GetArea() )
	Local cRun			:= ""
	Local nStatus 		:= EXT_ST_FINISH

	Default cEntity 	:= ""
	Default cTaskID		:= ""
	Default nDelay		:= 0
 	
 	//-------------------------------------------------------------------
	// Recupera o processo em execução. 
	//-------------------------------------------------------------------	
 	cRun := BIXGetRun( cTaskID )
 	
	//-------------------------------------------------------------------
	// Identifica se é um processo ou entidade. 
	//------------------------------------------------------------------- 
	If ( Empty( cEntity ) )
		//-------------------------------------------------------------------
		// Identifica se um processo está em execução na extração corrente. 
		//------------------------------------------------------------------- 
		HVY->( DBSetOrder(2) )

		If( HVY->( DBSeek( cRun ) ) )
			While ( ! HVY->( Eof() ) .And. HVY->HVY_EXEC == cRun ) 
				If ( HVY->HVY_STATUS == EXT_ST_ERROR .Or. HVY->HVY_STATUS == EXT_ST_RUNNING )
					nStatus := HVY->HVY_STATUS
					Exit 
				EndIf 
			
				HVY->( DBSkip() )
			EndDo 
		EndIf 
	Else
		//-------------------------------------------------------------------
		// Indentifica se alguma entidade está em execução na extração corrente. 
		//------------------------------------------------------------------- 
		HVY->( DBSetOrder(2) )
		
		If( HVY->( DBSeek( cRun ) ) )
			While ( ! HVY->( Eof() ) .And. HVY->HVY_EXEC == cRun ) 	
				HVZ->( DBSetOrder(2) )
				
				If( HVZ->( DBSeek( HVY->HVY_ID + cEntity ) ) )
					While ( ! HVZ->( Eof() ) .And. HVZ->HVZ_ID == HVY->HVY_ID .And. HVZ->HVZ_ENTITY == cEntity ) 	
						If ( HVZ->HVZ_STATUS == EXT_ST_ERROR .Or. HVZ->HVZ_STATUS == EXT_ST_RUNNING )
							nStatus := HVZ->HVZ_STATUS
							Exit 
						EndIf 
					
						HVZ->( DBSkip() )
					EndDo 	
				EndIf 	
				
				HVY->( DBSkip() )
			EndDo 
		EndIf 	
	EndIf 	
	
	RestArea( aAreaProcess )
	RestArea( aAreaEntity )	
Return nStatus
