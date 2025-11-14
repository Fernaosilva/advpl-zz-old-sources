#include "BIXDefs.ch"

Static cLogID 
Static cScheduleID

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogAdd
Permite realizar a inserção de um registro no log. 

@param nStatus 	Status de extração. 
@param cEntity	Entidade que está sendo extraída. 	
@param dFrom	Data inicial da extração de uma entidade.  
@param dTo		Data final da extração de uma entidade.  
@param cProfile	Perfil de extração em uso em um processo. 
@param nRecord	Número de registros extraídos em uma entidade. 
@param cContent	Log adicional relacionado com uma entidade. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogAdd( nStatus, cEntity, dFrom, dTo, cProfile, nRecord, cContent, cTipo )
	Local lLog 			:= .F. 
	Local cProcess		:= ""
	Local cArea			:= ""
	Local cTo			:= ""
	Local cSubject		:= ""
	Local cBody			:= ""
	Local cAttachment	:= ""
	Local cWhen			:= ""
	Local bErro 		:= ErrorBlock( { || } )  

	Default cEntity		:= "" 
	Default cContent	:= "" 
	Default nStatus		:= EVENT_RUNNING 
	Default nRecord		:= 0
	Default dFrom 		:= Nil 
	Default dTo 		:= Nil 
	Default cProfile	:= ""
	Default cTipo		:= "EXTRACAO"

	//-------------------------------------------------------------------
	// Abre o log. 
	//-------------------------------------------------------------------  	
	BIXOpenLog() 
	
	BEGIN SEQUENCE
		//-------------------------------------------------------------------
		// Define o momento da ocorrência. 
		//-------------------------------------------------------------------  
		cWhen := + "[" + cBIStr( Date() ) + "][" + Time() + "]" 	
		
		//-------------------------------------------------------------------
		// Define o ID do processo. 
		//-------------------------------------------------------------------  	
		cProcess	:= BIXLogSetID()
	
		//-------------------------------------------------------------------
		// Identifica o tipo de log. 
		//------------------------------------------------------------------- 
		If ( Empty( cEntity ) .Or. ( cEntity == EXT_ST_UNDEFINED ) )
			lLog := HVY->( MSSeek( cProcess ) )
		
			//-------------------------------------------------------------------
			// Atualiza o log com informações de extração. 
			//------------------------------------------------------------------- 	
			If( RecLock( "HVY", ! lLog  ) )
				HVY->HVY_ID			:= cProcess
				HVY->HVY_EMPFIL 	:= cEmpAnt + "/" + cFilAnt
				HVY->HVY_STATUS 	:= nStatus
				HVY->HVY_TIPO		:= cTipo
	
				//-------------------------------------------------------------------
				// Grava os campos que precisam de validação. 
				//-------------------------------------------------------------------
				If !( Empty( cProfile ) ) 			
					HVY->HVY_PROFIL	:= cProfile
				EndIf 
	
				//-------------------------------------------------------------------
				// Grava o início e fim da extração. 
				//-------------------------------------------------------------------
				If ( nStatus == EVENT_RUNNING  .Or. nStatus == EVENT_DEBUG )
					//-------------------------------------------------------------------
					// Impede que a data e hora de início da extração seja atualizada. 
					//-------------------------------------------------------------------
					If ( Empty( HVY->HVY_STARTD ) .And. Empty( HVY->HVY_STARTH ) )
						HVY->HVY_STARTD		:= Date()
						HVY->HVY_STARTH		:= Time()
						HVY->HVY_EXEC		:= BIXGetRun()
					EndIf 
				Else
					//-------------------------------------------------------------------
					// Caso seja Status de licença loga as datas de início da extração.
					//-------------------------------------------------------------------
					If ( nStatus == EVENT_LICENSE .Or. nStatus == EVENT_LINK )
						HVY->HVY_STARTD	:= Date()
						HVY->HVY_STARTH	:= Time()
					EndIf
					
					HVY->HVY_FINISD	:= Date()
					HVY->HVY_FINISH	:= Time()

					//-------------------------------------------------------------------
					// Realiza a notificação por e-mail. 
					//-------------------------------------------------------------------
					If ( nStatus == EVENT_FINISH )
						BIXLogManMail( EVENT_FINISH )	
					EndIf
					
					//-------------------------------------------------------------------
					// Encerra o log e limpa o identificador. 
					//-------------------------------------------------------------------
					cLogID := Nil
				EndIf 
				
				HVY->( MsUnlock() )
			EndIf 		
		Else
			cArea 		:= Padr( BIXExtRunArea(), 2 )
			lEntity 	:= HVZ->( MSSeek( cProcess + cArea + cEntity ) )

			//-------------------------------------------------------------------
			// Atualiza o log com informações da entidade. 
			//------------------------------------------------------------------- 
		 	If( RecLock( "HVZ", ! lEntity ) ) 		
				HVZ->HVZ_ID		:= cProcess
				HVZ->HVZ_AREA		:= cArea
				HVZ->HVZ_ENTITY	:= cEntity
				HVZ->HVZ_STATUS	:= nStatus	
				
				//-------------------------------------------------------------------
				// Grava os campos que precisam de validação. 
				//-------------------------------------------------------------------
				If !( dFrom == Nil ) 
					HVZ->HVZ_PERIOF	:= dFrom
				EndIf 
				
				If !( dTo == Nil ) 
					HVZ->HVZ_PERIOT	:= dTo
				EndIf 			
				
				If !( nRecord == 0 )
					HVZ->HVZ_RECORD := nRecord
				EndIf
	  	
				//-------------------------------------------------------------------
				// Grava as mensagens de log. 
				//-------------------------------------------------------------------				
				If ! ( Empty( cContent ) )
					If( nStatus == EVENT_DEBUG )
						If ( BIXLogCfgGet( "CONFIG_DEBUG", "L" ) )
							HVZ->HVZ_MEMO := HVZ->HVZ_MEMO + "[DEBUG] " + cWhen + cContent + CRLF + CRLF
						EndIf				
					Else
						HVZ->HVZ_MEMO := HVZ->HVZ_MEMO + If( nStatus == EVENT_ERROR, "[ERROR] ", "[INFO] " ) + cWhen + cContent + CRLF + CRLF
					EndIf
				Else
					If ( BIXLogCfgGet( "CONFIG_DEBUG", "L" ) )
						If ( Empty( HVZ->HVZ_MEMO ) )
							//-------------------------------------------------------------------
							// Recupera fonte do extrator. 
							//-------------------------------------------------------------------
							cSource := BIXRetFunction( cEntity ) 
	
							If ! ( Empty( cSource ) )
								//-------------------------------------------------------------------
								// Recupera as informações dos fontes. 
								//-------------------------------------------------------------------
								aExtractor		:= GetAPOInfo( "BIEXTRACTOR.PRW" )
								aBaseExtractor	:= GetAPOInfo( "BIXBASEEXTRACTOR.PRW" )							
								aEntity 		:= GetAPOInfo( AllTrim( cSource ) + ".PRW" )

								If ! ( Empty( aEntity ) )
									//-------------------------------------------------------------------
									// Formata as informações dos fontes. 
									//-------------------------------------------------------------------
									cContent := "[DEBUG] " + cWhen +  Upper( aExtractor[1] ) 	 + " " + cBIStr( aExtractor[4] ) 	+ " " + cBIStr( aExtractor[5] ) + CRLF + CRLF	 
									cContent += "[DEBUG] " + cWhen +  Upper( aBaseExtractor[1] ) + " " + cBIStr( aBaseExtractor[4] ) + " " + cBIStr( aBaseExtractor[5] ) + CRLF + CRLF
									cContent += "[DEBUG] " + cWhen +  Upper( aEntity[1] ) 		 + " " + cBIStr( aEntity[4] )		+ " " + cBIStr( aEntity[5] ) + CRLF + CRLF									

									//-------------------------------------------------------------------
									// Grava as informações dos fontes. 
									//-------------------------------------------------------------------															
									HVZ->HVZ_MEMO := HVZ->HVZ_MEMO + cContent									
								EndIf
							EndIf 
						EndIf 
					Endif 			
				EndIf	  	
			
				//-------------------------------------------------------------------
				// Grava o início e fim da extração. 
				//-------------------------------------------------------------------
				If ( nStatus == EVENT_RUNNING  .Or. nStatus == EVENT_DEBUG )
					//-------------------------------------------------------------------
					// Impede que a data e hora de início da extração seja atualizada.
					//-------------------------------------------------------------------
					If ( Empty( HVZ->HVZ_STARTD ) .And. Empty( HVZ->HVZ_STARTH ) )
						HVZ->HVZ_STARTD	:= Date()
						HVZ->HVZ_STARTH	:= Time()
					EndIf 
				Else
					If ( nStatus == EVENT_UPDATED ) 
						HVZ->HVZ_STARTD	:= Date()
						HVZ->HVZ_STARTH	:= Time()				
					EndIf 				
				
					HVZ->HVZ_FINISD	:= Date()
					HVZ->HVZ_FINISH	:= Time()
					
					//-------------------------------------------------------------------
					// Realiza a notificação por e-mail. 
					//-------------------------------------------------------------------			
					If ( nStatus == EVENT_ERROR ) 
						BIXLogManMail( EVENT_ERROR )				
					EndIf 
				EndIf 
				
				HVZ->( MsUnlock() )
			EndIf 
		EndIf 
	END SEQUENCE
	ErrorBlock(bErro)
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogAddInt
Permite realizar a inserção de um registro no log. 

@param cFact 			
@param cEntity		
@param cDomain			
@param cCodomain		
@param cBranch	
@param cValue				

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogAddInt( cFact, cEntity, cDomain, cCodomain, cBranch, cValue )
	Local lIntegrity	:= .F. 
	Local cProcess		:= ""
	Local cArea			:= ""
	Local bErro 		:= ErrorBlock( { || } )  

	Default cFact		:= "" 
	Default cEntity		:= "" 
	Default cDomain		:= "" 
	Default cCodomain	:= "" 	
	Default cBranch		:= "" 
	Default cValue		:= "" 

	//-------------------------------------------------------------------
	// Abre o log. 
	//-------------------------------------------------------------------  	
	BIXOpenLog() 
	
	BEGIN SEQUENCE
		//-------------------------------------------------------------------
		// Define os tamanho e formato dos campos chave. 
		//-------------------------------------------------------------------  	
		cProcess	:= BIXLogSetID()
		cArea		:= Padr( BIXExtRunArea(), 2 )
		cFact		:= Padr( cFact, 3 )
		cEntity		:= Padr( cEntity, 3 )
		cDomain		:= Padr( cDomain, 40 )
		cCodomain	:= Padr( cCodomain, 40 )
		cBranch		:= Padr( cBranch, 12 )
		cValue		:= Padr( cValue, 30 )

		//-------------------------------------------------------------------
		// Identifica a operação a ser realizada. 
		//------------------------------------------------------------------- 
		lIntegrity := HY5->( DBSeek( cProcess + cArea + cFact + cEntity + cDomain + cCodomain + cBranch + cValue ) )

		//-------------------------------------------------------------------
		// Atualiza o log com informações da validação de integride. 
		//------------------------------------------------------------------- 	
		If( RecLock( "HY5", ! lIntegrity  ) )
			If ( ! lIntegrity )
				HY5->HY5_ID 	:= cProcess
				HY5->HY5_AREA 	:= cArea
				HY5->HY5_FACT 	:= cFact
				HY5->HY5_ENTITY := cEntity
				HY5->HY5_DOMAIN := cDomain
				HY5->HY5_CODOMA := cCodomain
				HY5->HY5_FILIAL	:= cBranch			
				HY5->HY5_VALUE 	:= cValue
				HY5->HY5_TOTAL 	:= 1
			Else
				HY5->HY5_TOTAL 	:= HY5->HY5_TOTAL + 1
			EndIf
			
			HY5->( MsUnlock() )
		EndIf 
	END SEQUENCE
	ErrorBlock(bErro)
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogSetID
Retorna um identificador único para cada processo de extração. 

@return cLogID		ID único. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogSetID()  
	Local aArea		:= GetArea() 
	Local cLock 	:= BIXLock( "BIXLOG", "", .F. ) 
	Local cTaskID	:= BIXTaskRunning()
	Local nHandle	:= 0 

	If ( cLogID == Nil .Or. ! ( cScheduleID == cTaskID  ) ) 
		//-------------------------------------------------------------------
		// Insere um lock para evitar duplicidade de ID. 
		//-------------------------------------------------------------------	
		While ( ( nHandle := FCreate( cLock, 1 ) ) == -1 )
			Sleep( 100 ) 
		EndDo 
		
		//-------------------------------------------------------------------
		// Incrementa o ID 
		//-------------------------------------------------------------------
		cLogID		:= Soma1( BIXLogMaxRecno() )

		//-------------------------------------------------------------------
		// Cria o cabeçalho do Log 
		//-------------------------------------------------------------------
		RecLock( "HVY", .T.  ) 
			HVY->HVY_ID			:= cLogID
			HVY->HVY_EMPFIL 	:= cEmpAnt + "/" + cFilAnt
			HVY->HVY_EXEC		:= BIXGetRun()
		HVY->( MsUnlock() )
	
		//-------------------------------------------------------------------
		// Recupera o ID da tarefa do schedule. 
		//-------------------------------------------------------------------		
		cScheduleID	:= cTaskID

		//-------------------------------------------------------------------
		// Remove o lock do processo. 
		//-------------------------------------------------------------------
		FClose( nHandle )  
		FErase( cLock ) 
	EndIf 
	RestArea( aArea )
Return cLogID

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogMaxRecno
Esta função é responsável por retornar o último ID da tabela de log, 
para que não haja duplicidade.

@author  	Marcia Junko
@since   	26/01/2016
@return		caracter, Último ID da tabela de Log
/*/
//-------------------------------------------------------------------
Static Function BIXLogMaxRecno()
	Local cID		:= "000000"
	Local cTemp		:= GetNextAlias() 
	
 	//-------------------------------------------------------------------
	// Recupera o último ID. 
	//-------------------------------------------------------------------		
	DBUseArea(.T., "TOPCONN", TCGenQry(,, "SELECT MAX( HVY_ID ) ID FROM HVY " ), cTemp, .T., .F.)
	
 	//-------------------------------------------------------------------
	// Retorna o último ID. 
	//-------------------------------------------------------------------		
 	If ! (cTemp)->( Eof() )
 		cID	:= (cTemp)->ID
 	EndIf 
 	
	(cTemp)->( DBCloseArea() )
Return cID
