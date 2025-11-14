#INCLUDE "PROTHEUS.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "BIXDEFS.CH"   
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "BIXLOG.CH"
#INCLUDE "SHELL.CH"

#DEFINE RUNNING		1 
#DEFINE ERROR  		2
#DEFINE FINISH  	3
#DEFINE CANCEL  	4
#DEFINE UPDATED  	5
#DEFINE LICENSE  	5
#DEFINE DEBUG  		6
#DEFINE LINK  		7
#DEFINE UNDEFINED	"___"

Static cLogID 
Static cScheduleID
Static aTables

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOpenLog
Define a estrutura das tabelas de log de extração e realiza a criação, 
abertura e ajustes na estrutura do arquivo. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXOpenLog()   
	Local oLog	 		:= Nil
	Local oEntity 		:= Nil     
	Local oConfig		:= Nil 
	Local oIntegrity	:= Nil 
	Local nTable		:= 1

	If ( aTables == Nil )
		//-------------------------------------------------------------------
		// Lista de tabelas do log de extração. 
		//------------------------------------------------------------------- 
		aTables := {}
		
		//-------------------------------------------------------------------
		// Cria a tabela de processos. 
		//-------------------------------------------------------------------  
		oLog := TBITable():New( "HVY", "HVY" ) 
	
		oLog:AddField( TBIField():New( "HVY_ID" 		,"C" ,06 ,0))
		oLog:AddField( TBIField():New( "HVY_EMPFIL" 	,"C" ,15 ,0))	
		oLog:AddField( TBIField():New( "HVY_PROFIL" 	,"C" ,50 ,0))			
		oLog:AddField( TBIField():New( "HVY_STARTD"  	,"D" ,08 ,0))	    
		oLog:AddField( TBIField():New( "HVY_FINISD"  	,"D" ,08 ,0))
		oLog:AddField( TBIField():New( "HVY_STARTH"  	,"C" ,08 ,0))	    
		oLog:AddField( TBIField():New( "HVY_FINISH"  	,"C" ,08 ,0))	
		oLog:AddField( TBIField():New( "HVY_STATUS"  	,"N" ,01 ,0))
		oLog:AddField( TBIField():New( "HVY_MEMO"		,"M" ,10 ,0))	
		oLog:AddField( TBIField():New( "HVY_EXEC"		,"C" ,13 ,0))		
		oLog:addIndex( TBIIndex():New( "HVY1", {"HVY_ID"}, .T.) )  
		oLog:addIndex( TBIIndex():New( "HVY2", {"HVY_EXEC"}, .F.) ) 
			
		aAdd( aTables, oLog )
	
		//-------------------------------------------------------------------
		// Cria a tabela de entidades. 
		//-------------------------------------------------------------------  
		oEntity := TBITable():New( "HVZ", "HVZ" ) 
	
		oEntity:AddField( TBIField():New( "HVZ_ID" 		,"C" ,06 ,0))
		oEntity:AddField( TBIField():New( "HVZ_AREA" 		,"C" ,01 ,0))
		oEntity:AddField( TBIField():New( "HVZ_ENTITY" 	,"C" ,03 ,0))
		oEntity:AddField( TBIField():New( "HVZ_PERIOF"  	,"D" ,08 ,0))	
		oEntity:AddField( TBIField():New( "HVZ_PERIOT"  	,"D" ,08 ,0))	
		oEntity:AddField( TBIField():New( "HVZ_STARTD"  	,"D" ,08 ,0))	    
		oEntity:AddField( TBIField():New( "HVZ_FINISD"  	,"D" ,08 ,0))
		oEntity:AddField( TBIField():New( "HVZ_STARTH"  	,"C" ,08 ,0))	    
		oEntity:AddField( TBIField():New( "HVZ_FINISH"  	,"C" ,08 ,0))
		oEntity:AddField( TBIField():New( "HVZ_RECORD"  	,"N" ,10 ,0))	
		oEntity:AddField( TBIField():New( "HVZ_STATUS"  	,"N" ,01 ,0))
		oEntity:AddField( TBIField():New( "HVZ_MEMO"		,"M" ,10 ,0))
		oEntity:addIndex( TBIIndex():New( "HVZ1", {"HVZ_ID", "HVZ_AREA", "HVZ_ENTITY"}, .T.) ) 
		oEntity:addIndex( TBIIndex():New( "HVZ2", {"HVZ_ID", "HVZ_ENTITY"}, .F.) )  
		
		aAdd( aTables, oEntity )
		
		//-------------------------------------------------------------------
		// Cria a tabela de configuração. 
		//-------------------------------------------------------------------  
		oConfig := TBITable():New( "HY4", "HY4" ) 
	
		oConfig:AddField( TBIField():New( "HY4_CONFIG" 	,"C" ,15 	,0))	
		oConfig:AddField( TBIField():New( "HY4_MEMO" 		,"C" ,255	,0))	
		oConfig:addIndex( TBIIndex():New( "HY41", {"HY4_CONFIG"}, .T.) )  
			
		aAdd( aTables, oConfig )
	
		//-------------------------------------------------------------------
		// Cria a tabela de validação de integridade. 
		//-------------------------------------------------------------------  
		oIntegrity := TBITable():New( "HY5", "HY5" ) 
	
		oIntegrity:AddField( TBIField():New( "HY5_ID" 		,"C" ,06 ,0))
		oIntegrity:AddField( TBIField():New( "HY5_AREA" 		,"C" ,01 ,0))
		oIntegrity:AddField( TBIField():New( "HY5_FACT" 		,"C" ,03 ,0))			
		oIntegrity:AddField( TBIField():New( "HY5_ENTITY"	,"C" ,03 ,0))	
		oIntegrity:AddField( TBIField():New( "HY5_DOMAIN"	,"C" ,40 ,0))
		oIntegrity:AddField( TBIField():New( "HY5_CODOMA"	,"C" ,40 ,0))		
		oIntegrity:AddField( TBIField():New( "HY5_FILIAL"	,"C" ,12 ,0))	
		oIntegrity:AddField( TBIField():New( "HY5_VALUE"		,"C" ,30 ,0))	
		oIntegrity:AddField( TBIField():New( "HY5_TOTAL"		,"N" ,05 ,0))	
		oIntegrity:addIndex( TBIIndex():New( "HY51", {"HY5_ID", "HY5_AREA", "HY5_FACT", "HY5_ENTITY", "HY5_DOMAIN", "HY5_CODOMA", "HY5_FILIAL", "HY5_VALUE" }, .T.) )  
			
		aAdd( aTables, oIntegrity )
	EndIf 

	//-------------------------------------------------------------------
	// Abre a tabela. 
	//------------------------------------------------------------------- 
	For nTable := 1 To Len( aTables ) 
		If !( aTables[nTable]:lIsOpen() )
			aTables[nTable]:bLogger( {|x| Sysout("BIXOPENLOG", aTables[nTable]:cTablename() + " " + x, INFO )} )
			aTables[nTable]:ChkStruct()
			aTables[nTable]:lPack()
			aTables[nTable]:lOpen()
		EndIf
	Next nTable 
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLog
Monta a tela de visualização do log. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Function BIXLog() 
	Local oDialog		:= Nil 
	Local oRelation		:= Nil 
	Local oProcess		:= Nil	
	Local oEntity		:= Nil
	Local oLeft			:= Nil
	Local oRight		:= Nil
	Local oBotton		:= Nil
	Local oFilial		:= Nil
	Local oStart		:= Nil
	Local oFinish		:= Nil
	Local oProfile		:= Nil
	Local oTime			:= Nil
	Local oArea			:= Nil
	Local oName			:= Nil
	Local oPeriod		:= Nil
	Local oEntityStart	:= Nil
	Local oEntityFinish	:= Nil
	Local oRecord		:= Nil
	Local oEntityTime	:= Nil
	Local oLayer		:= FWLayer():New()
	Local oLeftTool		:= FWButtonBar():New()
	Local oRightTool	:= FWButtonBar():New()
	Local aPosition 	:= FWGetDialogSize( oMainWnd )
  	Local aButtons		:= {}
	Local bOK  			:= {|| oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }
		
	//-------------------------------------------------------------------
	// Abre o log. 
	//-------------------------------------------------------------------  
	BIXOpenLog() 
	
	//-------------------------------------------------------------------
	// Inclui botões de acesso as operações. 
	//-------------------------------------------------------------------  
 	Aadd( aButtons, {"", {|| BIXLogOverview()}											, STR0038, STR0038 } ) //"Visão Geral"	  
   	Aadd( aButtons, {"", {|| BIXLogDetails( HVZ->HVZ_ENTITY )}							, STR0001, STR0001 } ) //"Log de Extração"	  
   	Aadd( aButtons, {"", {|| BIXLogPerformance( HVZ->HVZ_ENTITY, HVY->HVY_EMPFIL )}	, STR0017, STR0017 } ) //"Análise de Performance"	
 	Aadd( aButtons, {"", {|| BIXLogData( HVZ->HVZ_ENTITY )}								, STR0025, STR0025 } ) //"Tabela de Dados"	
	Aadd( aButtons, {"", {|| BIXLogConfig() }												, STR0027, STR0027 } ) //"Configurar"	
	Aadd( aButtons, {"", {|| BIXLogReport(.T.) }											, STR0066, STR0066 } ) //"Gerar Relatório"

	//-------------------------------------------------------------------
	// Monta a tela de visualização do log. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0001 FROM aPosition[1], aPosition[2] TO aPosition[3], aPosition[4] PIXEL //"Log de Extração"
		//-------------------------------------------------------------------
		// Define as sessões do log. 
		//-------------------------------------------------------------------  
		oLayer:Init(oDialog,.F.,.T.)
		oLayer:addLine( "TOP", 97, .F. )
		oLayer:AddCollumn( "TOP_LEFT", 40, .T., "TOP" )
		oLayer:setColSplit( "TOP_LEFT", CONTROL_ALIGN_RIGHT, "TOP", ) 
		oLayer:AddCollumn( "TOP_RIGHT", 60, .F., "TOP" )
		oLayer:AddWindow( "TOP_LEFT"	,"LEFT"	,STR0002,100,.F.,.T.,, "TOP", { || } ) //"Extrações"
		oLayer:AddWindow( "TOP_RIGHT"	,"RIGHT"	,STR0003,100,.F.,.T.,, "TOP", { || } ) //"Dimensões e Fatos"
		oLeft 	:= oLayer:GetWinPanel( "TOP_LEFT", "LEFT", "TOP" )
		oRight := oLayer:GetWinPanel( "TOP_RIGHT"	, "RIGHT", "TOP" )	

		//-------------------------------------------------------------------
		// Monta o browse de processos. 
		//-------------------------------------------------------------------  	
  		DEFINE FWBROWSE oProcess DATA TABLE ALIAS "HVY" NO SEEK NO CONFIG NO REPORT NO LOCATE FILTER OF oLeft
  			//-------------------------------------------------------------------
			// Monta a legenda. 
			//-------------------------------------------------------------------  
  			ADD LEGEND DATA {|| HVY->HVY_STATUS == 1} COLOR "YELLOW" 	TITLE STR0004 OF oProcess //"Executando"
			ADD LEGEND DATA {|| HVY->HVY_STATUS == 3} COLOR "GREEN"  	TITLE STR0006 OF oProcess //"Finalizado"
			ADD LEGEND DATA {|| HVY->HVY_STATUS == 2} COLOR "RED"  		TITLE STR0005 OF oProcess //"Finalizado com erro"
			ADD LEGEND DATA {|| HVY->HVY_STATUS == 4} COLOR "GRAY"  	TITLE STR0040 OF oProcess //"Cancelado"
			ADD LEGEND DATA {|| HVY->HVY_STATUS == 5} COLOR "WHITE"  	TITLE STR0050 OF oProcess //"Sem Licença disponível"
			ADD LEGEND DATA {|| HVY->HVY_STATUS == 7} COLOR "BLACK"  	TITLE STR0083 OF oProcess //"Sem conexão com a Fluig Smart Data"
			
			//-------------------------------------------------------------------
			// Monta o browse de processos. 
			//-------------------------------------------------------------------  
			ADD COLUMN oColumn SIZE 05 DATA {|| HVY->HVY_EMPFIL }																							TITLE STR0007	OF oProcess //"Empresa" 
			ADD COLUMN oColumn SIZE 05 DATA {|| BIXTimeDiff( HVY->HVY_STARTD, HVY->HVY_STARTH, HVY->HVY_FINISD,  HVY->HVY_FINISH ) }	TITLE STR0011	OF oProcess //"Tempo" 
			ADD COLUMN oColumn SIZE 10 DATA {|| DToC( HVY->HVY_STARTD ) + " " + HVY->HVY_STARTH } 													TITLE STR0009 OF oProcess //"Início da Extração" 
			ADD COLUMN oColumn SIZE 10 DATA {|| DToC( HVY->HVY_FINISD ) + " " + HVY->HVY_FINISH }												TITLE STR0010	OF oProcess //"Fim da Extração"  
			ADD COLUMN oColumn SIZE 20 DATA {|| HVY->HVY_PROFIL }																						TITLE STR0008	OF oProcess //"Perfil"
		ACTIVATE FWBROWSE oProcess 		
		
		//-------------------------------------------------------------------
		// Monta o browse de entidades. 
		//-------------------------------------------------------------------  
		DEFINE FWBROWSE oEntity DATA TABLE ALIAS "HVZ" DOUBLECLICK {|| BIXLogDetails( HVZ->HVZ_ENTITY ) } NO SEEK NO CONFIG NO REPORT NO LOCATE FILTER OF oRight
  			//-------------------------------------------------------------------
			// Monta a legenda. 
			//-------------------------------------------------------------------  
  			ADD LEGEND DATA {|| HVZ->HVZ_STATUS == 1} COLOR "YELLOW" 	TITLE STR0004 OF oEntity //"Executando"
			ADD LEGEND DATA {|| HVZ->HVZ_STATUS == 3} COLOR "GREEN"  	TITLE STR0006 OF oEntity //"Finalizado"
			ADD LEGEND DATA {|| HVZ->HVZ_STATUS == 5} COLOR "BLUE"  	TITLE STR0042 OF oEntity //"Atualizado anteriormente"	
			ADD LEGEND DATA {|| HVZ->HVZ_STATUS == 2} COLOR "RED"  		TITLE STR0005 OF oEntity //"Finalizado com erro"
			ADD LEGEND DATA {|| HVZ->HVZ_STATUS == 4} COLOR "GRAY"  	TITLE STR0040 OF oEntity //"Cancelado"

			//-------------------------------------------------------------------
			// Monta o browse de entidades. 
			//-------------------------------------------------------------------  
			ADD COLUMN oColumn SIZE 10 DATA {|| BIXGetName( HVZ->HVZ_AREA ) }																			TITLE STR0012	OF oEntity //"Área"
			ADD COLUMN oColumn SIZE 20 DATA {|| HVZ->HVZ_ENTITY + " - " + BIXGetName( HVZ->HVZ_ENTITY ) }										TITLE STR0013 OF oEntity //"Entidade" 
			ADD COLUMN oColumn SIZE 05 DATA {|| BIXTimeDiff( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD,  HVZ->HVZ_FINISH ) }	TITLE STR0011	OF oEntity //"Tempo" 				
			ADD COLUMN oColumn SIZE 05 DATA {|| HVZ->HVZ_RECORD }																						TITLE STR0015	OF oEntity //"Registros"  
			ADD COLUMN oColumn SIZE 15 DATA {|| cBIStr( HVZ->HVZ_PERIOF ) + " - " + cBIStr( HVZ->HVZ_PERIOT ) }								TITLE STR0014	OF oEntity //"Período" 
			ADD COLUMN oColumn SIZE 15 DATA {|| DToC( HVZ->HVZ_STARTD ) + " " + HVZ->HVZ_STARTH }													TITLE STR0009	OF oEntity //"Início da Extração" 
			ADD COLUMN oColumn SIZE 15 DATA {|| DToC( HVZ->HVZ_FINISD ) + " " + HVZ->HVZ_FINISH }												TITLE STR0010	OF oEntity //"Fim da Extração" 
		ACTIVATE FWBROWSE oEntity  

		//-------------------------------------------------------------------
		// Define o relacionamento entre processos e entidades. 
		//------------------------------------------------------------------- 
		oRelation	:= FWBrwRelation():New() 
		oRelation:AddRelation(oProcess,oEntity,{{"HVZ_ID", "HVY_ID"}})
		oRelation:Activate()
	ACTIVATE MSDIALOG oDialog ON INIT ( EnchoiceBar( oDialog, bOK, bCancel, .F., aButtons,,,.F.,.F.,.F.,.F., .F. ), SetKey( VK_F5, {|| oProcess:Refresh() } ) )
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSetLog
Permite realizar a inserção de um registro no log. 

@param nStatus 	Status de extração. 
@param cEntity		Entidade que está sendo extraída. 	
@param dFrom		Data inicial da extração de uma entidade.  
@param dTo			Data final da extração de uma entidade.  
@param cProfile	Perfil de extração em uso em um processo. 
@param nRecord		Número de registros extraídos em uma entidade. 
@param cContent	Log adicional relacionado com uma entidade. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Function BIXSetLog( nStatus, cEntity, dFrom, dTo, cProfile, nRecord, cContent )
	Local lLog 				:= .F. 
	Local cProcess			:= ""
	Local cArea				:= ""
	Local cTo				:= ""
	Local cSubject			:= ""
	Local cBody				:= ""
	Local cAttachment		:= ""
	Local cWhen				:= ""
	Local cSource			:= ""
	Local aEntity			:= {}
	Local aExtractor		:= {}
	Local aBaseExtractor 	:= {}
	Local bErro 			:= ErrorBlock( { || } ) 

	Default cEntity			:= "" 
	Default cContent		:= "" 
	Default nStatus			:= RUNNING 
	Default nRecord			:= 0
	Default dFrom 			:= Nil 
	Default dTo 			:= Nil 
	Default cProfile		:= ""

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
		cProcess	:= BIXLogID()
		
		//-------------------------------------------------------------------
		// Identifica o tipo de log. 
		//------------------------------------------------------------------- 
		If ( Empty( cEntity ) .Or. ( cEntity == UNDEFINED ) )
			lLog := HVY->( MSSeek( cProcess ) )
		
			//-------------------------------------------------------------------
			// Atualiza o log com informações de extração. 
			//------------------------------------------------------------------- 	
			If( RecLock( "HVY", ! lLog  ) )
				HVY->HVY_ID			:= cProcess
				HVY->HVY_EMPFIL 	:= cEmpAnt + "/" + cFilAnt
				HVY->HVY_STATUS 	:= nStatus

				//-------------------------------------------------------------------
				// Grava os campos que precisam de validação. 
				//-------------------------------------------------------------------
				If !( Empty( cProfile ) ) 			
					HVY->HVY_PROFIL	:= cProfile
				EndIf 
	
				//-------------------------------------------------------------------
				// Grava o início e fim da extração. 
				//-------------------------------------------------------------------
				If ( nStatus == RUNNING .Or. nStatus == DEBUG )
					//-------------------------------------------------------------------
					// Impede que a data e hora de início da extração seja atualizada. 
					//-------------------------------------------------------------------
					If ( Empty( HVY->HVY_STARTD ) .And. Empty( HVY->HVY_STARTH ) )
						HVY->HVY_STARTD		:= Date()
						HVY->HVY_STARTH		:= Time()
						HVY->HVY_EXEC		:= BIXGetRun()
					EndIf 
				Else
					If ( nStatus == LICENSE .Or. nStatus == LINK )
						HVY->HVY_STARTD	:= Date()
						HVY->HVY_STARTH	:= Time()
					EndIf
					
					HVY->HVY_FINISD	:= Date()
					HVY->HVY_FINISH	:= Time()
					
					//-------------------------------------------------------------------
					// Realiza a notificação por e-mail. 
					//-------------------------------------------------------------------					
					If ( nStatus == FINISH )
						BIXManageMail( FINISH )						
					EndIf
					
					//-------------------------------------------------------------------
					// Encerra o log e limpa o identificador. 
					//-------------------------------------------------------------------
					cLogID := Nil
				EndIf 
				
				HVY->( MsUnlock() )
			EndIf 		
		Else
			cArea		:= BIXAreaRunning()
			lEntity 	:= HVZ->( MSSeek( cProcess + cArea + cEntity ) )
					   
			//-------------------------------------------------------------------
			// Atualiza o log com informações da entidade. 
			//------------------------------------------------------------------- 
		 	If( RecLock( "HVZ", ! lEntity ) ) 		
				HVZ->HVZ_ID		:= cProcess
				HVZ->HVZ_AREA	:= cArea
				HVZ->HVZ_ENTITY	:= cEntity
				HVZ->HVZ_STATUS	:= nStatus	
				
				//-------------------------------------------------------------------
				// Grava o período de extração. 
				//-------------------------------------------------------------------
				If !( dFrom == Nil ) 
					HVZ->HVZ_PERIOF	:= dFrom
				EndIf 
				
				If !( dTo == Nil ) 
					HVZ->HVZ_PERIOT	:= dTo
				EndIf 	
						
				//-------------------------------------------------------------------
				// Grava a quantidade de registros. 
				//-------------------------------------------------------------------				
				If !( nRecord == 0 )
					HVZ->HVZ_RECORD 	:= nRecord
				EndIf

				//-------------------------------------------------------------------
				// Grava as mensagens de log. 
				//-------------------------------------------------------------------				
				If ! ( Empty( cContent ) )
					If( nStatus == DEBUG )
						If ( BIXGetConfig( "CONFIG_DEBUG", "L" ) )
							HVZ->HVZ_MEMO := HVZ->HVZ_MEMO + "[DEBUG] " + cWhen + cContent + CRLF + CRLF
						EndIf				
					Else
						HVZ->HVZ_MEMO := HVZ->HVZ_MEMO + If( nStatus == ERROR, "[ERROR] ", "[INFO] " ) + cWhen + cContent + CRLF + CRLF
					EndIf
				Else
					If ( BIXGetConfig( "CONFIG_DEBUG", "L" ) )
						If ( Empty( HVZ->HVZ_MEMO ) )
							//-------------------------------------------------------------------
							// Recupera fonte do extrator. 
							//-------------------------------------------------------------------
							cSource := BIXGetFunction( cEntity ) 
	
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
									cContent := "[DEBUG] " + cWhen +  Upper( aExtractor[1] ) 	+ " " + cBIStr( aExtractor[4] ) 	+ " " + cBIStr( aExtractor[5] ) + CRLF + CRLF	 
									cContent += "[DEBUG] " + cWhen +  Upper( aBaseExtractor[1] ) + " " + cBIStr( aBaseExtractor[4] ) + " " + cBIStr( aBaseExtractor[5] ) + CRLF + CRLF
									cContent += "[DEBUG] " + cWhen +  Upper( aEntity[1] ) 		+ " " + cBIStr( aEntity[4] )		+ " " + cBIStr( aEntity[5] ) + CRLF + CRLF									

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
				If ( nStatus == RUNNING .Or. nStatus == DEBUG )
					//-------------------------------------------------------------------
					// Impede que a data e hora de início da extração seja atualizada.
					//-------------------------------------------------------------------
					If ( Empty( HVZ->HVZ_STARTD ) .And. Empty( HVZ->HVZ_STARTH ) )
						HVZ->HVZ_STARTD	:= Date()
						HVZ->HVZ_STARTH	:= Time()
					EndIf 
				Else
					If ( nStatus == UPDATED ) 
						HVZ->HVZ_STARTD	:= Date()
						HVZ->HVZ_STARTH	:= Time()				
					EndIf 				
				
					HVZ->HVZ_FINISD	:= Date()
					HVZ->HVZ_FINISH	:= Time()
					
					//-------------------------------------------------------------------
					// Realiza a notificação por e-mail. 
					//-------------------------------------------------------------------				
					If ( nStatus == ERROR )
						BIXManageMail( ERROR )
					EndIf 
				EndIf 

				HVZ->( MsUnlock() )
			EndIf 
		EndIf 
	END SEQUENCE
	ErrorBlock(bErro)
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogIntegrity
Permite realizar a inserção de um registro no log. 

@param cFact 		Fato.			
@param cEntity		Tabela de origem da informação.  	
@param cDomain		Campo de Origem da infomação. 		
@param cCodomain	Campos para verificação da informação.
@param cBranch		Filial  
@param cValue		Informação a ser validada. 		

@author  Valdiney V GOMES
@since   19/01/2011
/*/
//-------------------------------------------------------------------
Function BIXLogIntegrity( cFact, cEntity, cDomain, cCodomain, cBranch, cValue )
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
		cProcess	:= BIXLogID()
		cArea		:= BIXAreaRunning()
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
/*/{Protheus.doc} BIXLogDetails
Monta a tela de visualização dos detalhes da extração de uma entidade. 

@param cEntity		Entidade que será analiada. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXLogDetails( cEntity )
	Local oDialog		:= Nil 
	Local oDetails		:= Nil 
	Local oWindow		:= Nil 
	Local oLayer		:= Nil 
	Local oLog 			:= Nil
	Local oIntegrity	:= Nil 
	Local oTool			:= FWButtonBar():new()	
	Local aPosition 	:= FWGetDialogSize( oMainWnd )
	Local aAreaProcess	:= HVY->( GetArea() )
	Local aAreaEntity	:= HVZ->( GetArea() )
	Local cContent		:= HVZ->HVZ_MEMO
	Local cFilter		:= ""
	Local bOK  			:= {|| oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }
	
	//-------------------------------------------------------------------
	// Monta o detalhe. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0016 FROM aPosition[1], aPosition[2] TO aPosition[3], aPosition[4] PIXEL //"Detalhes da Extração"
		//-------------------------------------------------------------------
		// Define as sessões dos detalhes. 
		//-------------------------------------------------------------------  
		oLayer := FWLayer():New()
		oLayer:init( oDialog )
		oLayer:addLine( "LINE_TOP", 55, .F. )
		oLayer:addLine( "LINE_BOTTOM", 40, .F. )
		oLayer:addCollumn( "COL_TOP", 100,, "LINE_TOP" )	
		oLayer:addCollumn( "COL_BOTTOM", 100,, "LINE_BOTTOM" )	
		oLayer:addWindow( "COL_TOP", "WIN_TOP", STR0001, 100, .F., .F.,, "LINE_TOP") //"Log de Extração"
		oLayer:addWindow( "COL_BOTTOM", "WIN_BOTTOM", STR0049, 100, .F., .F.,, "LINE_BOTTOM") //"Log de Integridade"
		
		oLog 			:= oLayer:GetWinPanel("COL_TOP", "WIN_TOP", "LINE_TOP")
		oIntegrity  	:= oLayer:GetWinPanel("COL_BOTTOM", "WIN_BOTTOM", "LINE_BOTTOM")	
		
		//-------------------------------------------------------------------
		// Monta o campo para exibição dos erros e mensagens diversas. 
		//-------------------------------------------------------- -----------  		
		oDetails := TMultiget():New(15,10,{|| cContent },oLog,180,45,,,,,,.T.)
		oDetails:SetCss("TMultiGet{border:none;}")
		oDetails:lFocusOnFirst 	:= .T.
		oDetails:lReadOnly 		:= .T.
		oDetails:Align 			:= CONTROL_ALIGN_ALLCLIENT

		//-------------------------------------------------------------------
		// Monta o filtro para o log de integridade.
		//-------------------------------------------------------------------	
		cFilter += "HY5_ID == '" + HVZ->HVZ_ID  + "' .And. HY5_AREA == '" + HVZ->HVZ_AREA + "' .And. HY5_FACT == '" + HVZ->HVZ_ENTITY + "'"

		//-------------------------------------------------------------------
		// Monta o browse de validação de integridade. 
		//-------------------------------------------------------------------  
		DEFINE FWBROWSE oEntity DATA TABLE ALIAS "HY5" NO SEEK NO CONFIG NO REPORT NO LOCATE FILTER OF oIntegrity
			//-------------------------------------------------------------------
			// Monta as colunas do browse de validação de integridade. 
			//-------------------------------------------------------------------  
			ADD COLUMN oColumn SIZE 30 DATA {|| GetMsg( nBIVal( HY5->HY5_ENTITY ), .T. ) }	TITLE STR0043	OF oEntity //"Dimensão"
			ADD COLUMN oColumn SIZE 20 DATA {|| HY5->HY5_DOMAIN }							TITLE STR0044 OF oEntity //"Domínio"   
			ADD COLUMN oColumn SIZE 20 DATA {|| HY5->HY5_CODOMA }							TITLE STR0045	OF oEntity //"Contradomínio" 				
			ADD COLUMN oColumn SIZE 05 DATA {|| HY5->HY5_FILIAL }							TITLE STR0046 OF oEntity //"Filial de busca" 
			ADD COLUMN oColumn SIZE 20 DATA {|| HY5->HY5_VALUE }							TITLE STR0047 OF oEntity //"Chave de busca"  
			ADD COLUMN oColumn SIZE 05 DATA {|| HY5->HY5_TOTAL }							TITLE STR0048 OF oEntity //"Ocorrências" 
		
			oEntity:SetFilterDefault( cFilter )
		ACTIVATE FWBROWSE oEntity 		
	ACTIVATE MSDIALOG oDialog ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., {},,,.F.,.F.,.F.,.F., .F. )
	
	RestArea( aAreaProcess ) 
	RestArea( aAreaEntity ) 
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogOverview
Monta a tela de visualização dos detalhes da extração de um processo. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXLogOverview()
	Local oDialog		:= Nil 
	Local oDetails		:= Nil 
	Local oWindow		:= Nil 
	Local oRow			:= Nil 
	Local oBottom		:= Nil 
	Local oLayer		:= Nil 
	Local oTool			:= FWButtonBar():New()	
	Local oEntityRecord	:= FWChartPie():New()
	Local oEntityTime	:= FWChartPie():New()
	Local oAreaTime		:= FWChartBar():New()
	Local oAreaRecord	:= FWChartBar():New()	
	Local aPosition 	:= FWGetDialogSize( oMainWnd )
	Local aAreaProcess	:= HVY->( GetArea() )
	Local aAreaEntity	:= HVZ->( GetArea() )
	Local aRecords		:= {}
	Local aTime			:= {} 	
	Local aAreaRecords	:= {}
	Local aAreaTime		:= {} 	
	Local nSerie		:= 0
	Local bOK  			:= {|| oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }
		
	//-------------------------------------------------------------------
	// Monta o detalhe. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0016 FROM aPosition[1], aPosition[2] TO aPosition[3], aPosition[4] PIXEL //"Detalhes da Extração"
		//-------------------------------------------------------------------
		// Define as camadas da interface. 
		//-------------------------------------------------------------------  
		oLayer := FWLayer():New()
		oLayer:init( oDialog )
		oLayer:addCollumn( "COL_ALL", 100, .F. )
		oLayer:addWindow( "COL_ALL", "WIN_ALL"		, STR0038, 98, .F., .T., {||} ) //"Visão Geral"  
		oWindow := oLayer:GetWinPanel("COL_ALL","WIN_ALL")	
		
		//-------------------------------------------------------------------
		// Define linhas e colunas. 
		//------------------------------------------------------------------- 	
		oRow := FWLayer():New()
		oRow:init( oWindow )
		oRow:addLine("LINE_TOP", 45)
		oRow:addLine("LINE_BOTTOM", 45)
		oRow:addCollumn( "COL_LEFT", 50,, "LINE_TOP" )	
		oRow:addCollumn( "COL_RIGHT", 50,, "LINE_TOP" )			
		oRow:addCollumn( "COL_LEFT", 50,, "LINE_BOTTOM" )	
		oRow:addCollumn( "COL_RIGHT", 50,, "LINE_BOTTOM" )			

		//-------------------------------------------------------------------
		// Recupera as informações para montagem do gráfico. 
		//------------------------------------------------------------------- 	
		If ( HVZ->( DBSeek( HVY->HVY_ID ) ) )
			While ( ! HVZ->( Eof() ) .And. HVZ->HVZ_ID == HVY->HVY_ID )  
				//-------------------------------------------------------------------
				// Tempo por entidade. 
				//-------------------------------------------------------------------
				aAdd( aTime, { HVZ->HVZ_ENTITY, If( Empty( HVZ->HVZ_FINISD ) , 0, BIXTimeDiff( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD, HVZ->HVZ_FINISH, .F. ) ) } ) 
				
				//-------------------------------------------------------------------
				// Registros por entidade. 
				//-------------------------------------------------------------------
				aAdd( aRecords, { HVZ->HVZ_ENTITY, HVZ->HVZ_RECORD } )

				//-------------------------------------------------------------------
				// Tempo por área. 
				//-------------------------------------------------------------------
				nPosition := aScan( aAreaTime, {|x| AllTrim( x[1] ) == AllTrim( HVZ->HVZ_AREA ) } )
				If ( nPosition == 0 ) 
					aAdd( aAreaTime, { HVZ->HVZ_AREA, If( Empty( HVZ->HVZ_FINISD ) , 0, BIXTimeDiff( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD, HVZ->HVZ_FINISH, .F. ) ) } )   
				Else
					aAreaTime[nPosition][2] += If( Empty( HVZ->HVZ_FINISD ) , 0, BIXTimeDiff( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD, HVZ->HVZ_FINISH, .F. ) )  	
				EndIf 

				//-------------------------------------------------------------------
				// Registros por área. 
				//-------------------------------------------------------------------
				nPosition := aScan( aAreaRecords, {|x| AllTrim( x[1] ) == AllTrim( HVZ->HVZ_AREA ) } )
				If ( nPosition == 0 ) 
					aAdd( aAreaRecords, { HVZ->HVZ_AREA, HVZ->HVZ_RECORD } )  
				Else
					aAreaRecords[nPosition][2] += HVZ->HVZ_RECORD	
				EndIf 

				HVZ->( DBSkip() )
			EndDo 
		EndIf 

		//-------------------------------------------------------------------
		// Monta o gráfico de tempo de extração por área.  
		//------------------------------------------------------------------- 	
		oAreaTime:init( oRow:getColPanel( "COL_LEFT", "LINE_TOP" ), .T. )
		oAreaTime:setTitle( STR0034, CONTROL_ALIGN_CENTER ) //"Tempo em minutos por área"
		
		For nSerie := 1 To Len( aAreaTime )
			oAreaTime:addSerie( BIXGetName( aAreaTime[nSerie][1] ), aAreaTime[nSerie][2] ) 
		Next nSerie 

		oAreaTime:Build()	

		//-------------------------------------------------------------------
		// Monta o gráfico de registros extraídos por área. 
		//------------------------------------------------------------------- 	
		oAreaRecord:init( oRow:getColPanel( "COL_LEFT", "LINE_BOTTOM" ), .T. )
		oAreaRecord:setTitle( STR0035, CONTROL_ALIGN_CENTER ) //"Registros por área"
		
		For nSerie := 1 To Len( aAreaRecords )
			oAreaRecord:addSerie( BIXGetName( aAreaRecords[nSerie][1] ), aAreaRecords[nSerie][2] ) 
		Next nSerie 

		oAreaRecord:Build()	
		
		//-------------------------------------------------------------------
		// Monta o gráfico de tempo de extração por entidade.  
		//------------------------------------------------------------------- 	
		oEntityTime:init( oRow:getColPanel( "COL_RIGHT", "LINE_TOP" ), .T. )
		oEntityTime:setTitle( STR0036, CONTROL_ALIGN_CENTER ) //"Tempo em minutos por entidade"
		oEntityTime:SetColor( "RANDOM" )
		
		For nSerie := 1 To Len( aTime )
			oEntityTime:addSerie( aTime[nSerie][1] + " - " + BIXGetName( aTime[nSerie][1] ), aTime[nSerie][2] ) 
		Next nSerie 

		oEntityTime:Build()	
		
		//-------------------------------------------------------------------
		// Monta o gráfico de registros extraídos por entidade. 
		//------------------------------------------------------------------- 	
		oEntityRecord:init( oRow:getColPanel( "COL_RIGHT", "LINE_BOTTOM" ), .T. )
		oEntityRecord:setTitle( STR0037, CONTROL_ALIGN_CENTER ) //"Registros por entidade"
		oEntityRecord:SetColor( "RANDOM" )
				
		For nSerie := 1 To Len( aRecords )
			oEntityRecord:addSerie( aRecords[nSerie][1] + " - " + BIXGetName( aRecords[nSerie][1] ), aRecords[nSerie][2] ) 
		Next nSerie 

		oEntityRecord:Build()
	ACTIVATE MSDIALOG oDialog ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., {},,,.F.,.F.,.F.,.F., .F. )

	RestArea( aAreaProcess ) 
	RestArea( aAreaEntity ) 
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogPerformance
Monta a tela de visualização dos detalhes da extração de uma entidade. 

@param cEntity		Entidade que será analiada. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXLogPerformance( cEntity, cEmpFil )
	Local oDialog		:= Nil 
	Local oDetails		:= Nil 
	Local oWindow		:= Nil 
	Local oRow			:= Nil 
	Local oBottom		:= Nil 
	Local oLayer		:= Nil 
	Local oTool			:= FWButtonBar():New()	
	Local oEntityRecord	:= FWChartLine():New()
	Local oEntityTime	:= FWChartLine():New()
	Local aPosition 	:= FWGetDialogSize( oMainWnd )
	Local aRecords		:= {}
	Local aTime			:= {}
	Local cQuery		:= ""
	Local cTemp 		:= GetNextAlias()	
	Local nLimit		:= 30 
	Local bOK  			:= {|| oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }
	
	Default cEntity		:= ""
	Default cEmpFil		:= ""
	
	//-------------------------------------------------------------------
	// Monta o detalhe. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0016 FROM aPosition[1], aPosition[2] TO aPosition[3], aPosition[4] PIXEL //"Detalhes da Extração"
		//-------------------------------------------------------------------
		// Define as camadas da interface. 
		//-------------------------------------------------------------------  
		oLayer := FWLayer():New()
		oLayer:init( oDialog )
		oLayer:addCollumn( "COL_ALL", 100, .F. )
		oLayer:addWindow( "COL_ALL", "WIN_ALL"		, STR0017 + " - " + cEntity + " - " + AllTrim( cEmpFil ), 98, .F., .T., {||} ) //"Análise de Performance"  
		oWindow := oLayer:GetWinPanel("COL_ALL","WIN_ALL")	
		
		//-------------------------------------------------------------------
		// Define linhas e colunas. 
		//------------------------------------------------------------------- 
		oRow := FWLayer():New()
		oRow:init( oWindow )
		oRow:addLine("LIN_TOP", 45)
		oRow:addCollumn( "COL_TOP", 100,, "LIN_TOP" )			
		oRow:addLine("LIN_BOTTOM", 45)
		oRow:addCollumn( "COL_BOTTOM", 100,, "LIN_BOTTOM" )			
		
		//-------------------------------------------------------------------
		// Recupera as informações para montagem do gráfico. 
		//------------------------------------------------------------------- 
		cQuery += " SELECT * FROM HVZ" 
		cQuery += " INNER JOIN HVY"
		cQuery += " ON" 
		cQuery += " 	HVY_ID = HVZ_ID"
		cQuery += " WHERE " 
		cQuery += " 	HVZ_ENTITY = '" + cEntity + "'"
		cQuery += " AND"
		cQuery += " 	HVY_EMPFIL = '" + cEmpFil + "'"
		cQuery += " AND"
		cQuery += " 	HVZ.D_E_L_E_T_ = ' '"
		cQuery += " ORDER BY" 
		cQuery += " 	HVY_ID DESC"
		
		//-------------------------------------------------------------------
		// Abre a área de trabalho temporária. 
		//-------------------------------------------------------------------  
		DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery ), cTemp, .T., .F.)	
		
		//-------------------------------------------------------------------
		// Converte os campos do tipo data. 
		//------------------------------------------------------------------- 
		TcSetField( cTemp, "HVZ_STARTD", "D", 8, 0 ) 
		TcSetField( cTemp, "HVZ_FINISD", "D", 8, 0 ) 

		While ( ! (cTemp)->( Eof() ) ) 
			//-------------------------------------------------------------------
			// Registros extraídos. 
			//-------------------------------------------------------------------
			aAdd( aRecords, { cBIStr( (cTemp)->HVZ_STARTD ) + " " + (cTemp)->HVZ_STARTH, (cTemp)->HVZ_RECORD } )

			//-------------------------------------------------------------------
			// Tempo em minutos. 
			//-------------------------------------------------------------------
			aAdd( aTime	, { cBIStr( (cTemp)->HVZ_STARTD ) + " " + (cTemp)->HVZ_STARTH, If( Empty( (cTemp)->HVZ_FINISD ) , 0, BIXTimeDiff( (cTemp)->HVZ_STARTD, (cTemp)->HVZ_STARTH, (cTemp)->HVZ_FINISD, (cTemp)->HVZ_FINISH, .F. ) ) } )
			
			//-------------------------------------------------------------------
			// Limite os registros no gráfico. 
			//-------------------------------------------------------------------
			If ( Len( aRecords ) >= nLimit )
				Exit
			EndIf 
			
			(cTemp)->( DBSkip() )
		EndDo	

		//-------------------------------------------------------------------
		// Ordena as informações do gráfico por data e hora. 
		//------------------------------------------------------------------- 
		ASort(aRecords, , , {|x,y| y[1] > x[1] })
		ASort(aTime	, , , {|x,y| y[1] > x[1] })
		
		//-------------------------------------------------------------------
		// Monta o gráfico de registros extraídos. 
		//------------------------------------------------------------------- 	
		oEntityRecord:init( oRow:getColPanel( "COL_TOP", "LIN_TOP" ), .T. ) 
		oEntityRecord:addSerie( STR0023, If ( Len( aRecords ) == 0, {{"",0}}, aRecords ) ) //"Registros extraídos"
		oEntityRecord:setTitle( STR0023 )
		oEntityRecord:Build()

		//-------------------------------------------------------------------
		// Monta o gráfico de tempo em minutos. 
		//------------------------------------------------------------------- 	
		oEntityTime:init( oRow:getColPanel( "COL_BOTTOM", "LIN_BOTTOM" ), .T. ) 
		oEntityTime:addSerie( STR0018, If ( Len( aTime ) == 0, {{"",0}}	, aTime ) ) //"Tempo em minutos"
		oEntityTime:setTitle( STR0018 )
		oEntityTime:Build()
	ACTIVATE MSDIALOG oDialog ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., {},,,.F.,.F.,.F.,.F., .F. )
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogData
Monta a tela de visualização dos dados da entidade. 

@param cEntity		Entidade que será analiada. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXLogData( cEntity )
	Local oDialog		:= Nil 
	Local oData			:= Nil 
	Local oTool			:= FWButtonBar():new()	
	Local aPosition 	:= FWGetDialogSize( oMainWnd )
	Local aFields		:= {}
	Local nField		:= 0
	Local cFilter		:= ""
	Local bOK  			:= {|| oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }
	
	Default cEntity		:= ""

	If ! Empty( cEntity ) .And. ! ( BIXLinkStage() < 0 ) 
		//-------------------------------------------------------------------
		// Abre a tabela da entidade. 
		//-------------------------------------------------------------------  			
		DBUseArea( .T., "TOPCONN", cEntity, cEntity, .T., .F. )

		//-------------------------------------------------------------------
		// Monta o detalhe. 
		//------------------------------------------------------------------- 
		DEFINE MSDIALOG oDialog TITLE STR0025 FROM aPosition[1], aPosition[2] TO aPosition[3], aPosition[4] PIXEL //"Tabela"
			//-------------------------------------------------------------------
			// Define as camadas da interface. 
			//-------------------------------------------------------------------  
			oLayer := FWLayer():New()
			oLayer:init( oDialog )
			oLayer:addCollumn( "COL_ALL", 100, .F. )
			oLayer:addWindow( "COL_ALL", "WIN_ALL", STR0025 + " - " + cEntity, 98, .F., .T., {||} ) //"Tabela"
			oWindow := oLayer:GetWinPanel("COL_ALL","WIN_ALL")

			//-------------------------------------------------------------------
			// Filtra apenas os registros do grupo de empresa do processo selecionado. 
			//-------------------------------------------------------------------  
			If ! ( ( cEntity )->( FieldPos( cEntity + "_GRPEMP" ) ) == 0 )
				cFilter := cEntity + "_GRPEMP = '" + SubStr( HVY->HVY_EMPFIL, 1, 2 ) + "'"
			EndIf 

			//-------------------------------------------------------------------
			// Monta o browse de dados. 
			//-------------------------------------------------------------------  
			DEFINE FWBROWSE oData DATA TABLE ALIAS cEntity NO SEEK NO CONFIG NO REPORT NO LOCATE FILTER OF oWindow
	  			//-------------------------------------------------------------------
				// Recupera a estrutura da tabela. 
				//-------------------------------------------------------------------  
				aFields := ( cEntity )->( DBStruct() )
	  			
	  			//-------------------------------------------------------------------
				// Monta as colunas do browse. 
				//------------------------------------------------------------------- 
		      	For nField := 1 To Len( aFields )
		        	ADD COLUMN oColumn DATA &("{||" + aFields[nField][1] + " }")  Title aFields[nField][1] SIZE ( aFields[nField][3] + aFields[nField][4] ) / 3 Of oData
				Next
				
				//-------------------------------------------------------------------
				// Aplica o filtro no browse. 
				//------------------------------------------------------------------- 				
				If ! ( Empty( cFilter ) )
					oData:SetFilterDefault( cFilter )
				EndIf 
	  		ACTIVATE FWBROWSE oData   		
		ACTIVATE MSDIALOG oDialog ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., { },,,.F.,.F.,.F.,.F., .F. )
	
		( cEntity )->( DBCloseArea() )
	EndIf

	BIXUnLinkStage()
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogConfig
Monta a tela de configuração do log. 

@author  Valdiney V GOMES
@since   11/11/2014
/*/
//-------------------------------------------------------------------
Static Function BIXLogConfig()
	Local oDialog		:= Nil 
	Local oMail			:= Nil 
	Local oPeriod		:= Nil
	Local oRecord		:= Nil
	Local bOK  			:= {|| lSave := .T., oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }
	Local aConfig		:= {}
	Local aPosition 	:= FWGetDialogSize( oMainWnd )
	Local lAlert		:= BIXGetConfig( "CONFIG_ALERT"		, "L" 		)
	Local lEndAlert		:= BIXGetConfig( "CONFIG_FINISH"	, "L" 		)
	Local lCancelAlert	:= BIXGetConfig( "CONFIG_CANCEL"	, "L" 		)
	Local lDebug		:= BIXGetConfig( "CONFIG_DEBUG"		, "L" 		)
	Local cMail 		:= BIXGetConfig( "CONFIG_EMAIL"		, "C"		)
	Local nPeriodo		:= BIXGetConfig( "CONFIG_PERIOD"	, "N", 30	)
	Local nRecord		:= BIXGetConfig( "CONFIG_RECORD"	, "N", 200	)
	Local lSave			:= .F. 

	cMail := Padr( cMail, 255 )

	//-------------------------------------------------------------------
	// Monta a tela de configuração. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0027 FROM aPosition[1], aPosition[2] TO aPosition[3], aPosition[4] PIXEL //Configurar
    	@ 000, 000 MSPANEL oPanel OF oDialog SIZE 000,000 
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT
		
		//-------------------------------------------------------------------
		// Campo alertar quando ouver erro na extração.
		//-------------------------------------------------------------------	
		@ 15,20 CHECKBOX lDebug PROMPT STR0081 PIXEL SIZE 400,10 OF oPanel	// "Habilitar o modo de debug ?"	
		
		//-------------------------------------------------------------------
		// Campo alertar quando ouver erro na extração.
		//-------------------------------------------------------------------	
		@ 35,20 CHECKBOX lAlert PROMPT STR0029 PIXEL SIZE 400,10 OF oPanel	// "Alertar sobre ocorrência de erro na extração de fatos e dimensões ?"

		//-------------------------------------------------------------------
		// Campo alertar quando uma extração for finalizada.
		//-------------------------------------------------------------------	
		@ 55,20 CHECKBOX lEndAlert PROMPT STR0074 PIXEL SIZE 400,10 OF oPanel // "Alertar no momento em que uma extração for finalizada ? "
		
		//-------------------------------------------------------------------
		// Campo alertar quando uma extração ficar obsoleta / Cancelada.
		//-------------------------------------------------------------------	
		@ 75,20 CHECKBOX lCancelAlert PROMPT STR0075 PIXEL SIZE 400,10 OF oPanel // "Alertar no momento em que uma extração for cancelada ?"
		
		//-------------------------------------------------------------------
		// Descrição do campo email.
		//-------------------------------------------------------------------
		@ 95,20 SAY STR0030 OF oPanel PIXEL //"Quem deve ser comunicado quando alguma das opções acima for contemplada ? Os emails devem ser separador por ponto e vírgula."
		
		//-------------------------------------------------------------------
		// Campo email.
		//-------------------------------------------------------------------
		@ 105,20 MSGET oMail VAR cMail SIZE 400,10 OF oPanel PIXEL PICTURE "@" 
		
		//-------------------------------------------------------------------
		// Descrição do campo de cancelamento de processo de extração.
		//-------------------------------------------------------------------
		@ 125,20 SAY STR0039 OF oPanel PIXEL // "Marcar como canceladas extrações não finalizadas em quantos dias?"
		
		//-------------------------------------------------------------------
		// Campo período.
		//-------------------------------------------------------------------
		oPeriod := tSpinBox():new(135, 20, oPanel, {|x| nPeriodo := x } , 35, 13)
		oPeriod:setRange(1, 30)
	   	oPeriod:setStep(1)
	   	oPeriod:setValue( nPeriodo )
	   	
	   	//-------------------------------------------------------------------
		// Descrição do campo de quantidade de registros que serão guardados na sessão de extrações.
		//-------------------------------------------------------------------
		@ 155,20 SAY STR0041 OF oPanel PIXEL // "Qual a quantidade de registros que deseja manter na sessão de extrações?"
		
		//-------------------------------------------------------------------
		// Campo Informar quantidade de registros que serão mantidos na sessão de extrações.
		//-------------------------------------------------------------------
		oRecord := tSpinBox():new(165, 20, oPanel, {|x| nRecord := x } , 35, 13)
		oRecord:setRange(1, 500)
	   	oRecord:setStep(1)
	   	oRecord:setValue( nRecord )
	ACTIVATE MSDIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., { },,,.F.,.F.,.F.,.T., .F. )

	//-------------------------------------------------------------------
	// Identifica se deve gravar a configuração.
	//-------------------------------------------------------------------	
	If ( lSave )
		aAdd( aConfig, {"CONFIG_ALERT"	, lAlert 		} )
		aAdd( aConfig, {"CONFIG_FINISH"	, lEndAlert		} )
		aAdd( aConfig, {"CONFIG_CANCEL"	, lCancelAlert	} )	
		aAdd( aConfig, {"CONFIG_DEBUG"	, lDebug 		} )			
		aAdd( aConfig, {"CONFIG_EMAIL"	, cMail 		} )
		aAdd( aConfig, {"CONFIG_PERIOD"	, nPeriodo 		} )
		aAdd( aConfig, {"CONFIG_RECORD"	, nRecord 		} )	
			
		//-------------------------------------------------------------------
		// Grava as configurações.
		//-------------------------------------------------------------------		
		BIXSetConfig( aConfig )
	EndIf 
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSetConfig
Grava uma ou mais configurações. 

@param aConfig		Lista no formato {CONFIG, CONTENT}. 

@author  Valdiney V GOMES
@since   11/11/2014
/*/
//-------------------------------------------------------------------
Static Function BIXSetConfig( aConfig )
	Local nConfig 	:= 0
	Local lConfig	:= .F. 
	
	Default aConfig := {}
	
	For nConfig := 1 To Len( aConfig )
		//-------------------------------------------------------------------
		// Identifica se é para incluir ou atualizar a configuração.
		//-------------------------------------------------------------------	
		lConfig := HY4->( DBSeek( aConfig[nConfig][1] ) )		
		
		//-------------------------------------------------------------------
		// Incluir ou atualizar a configuração.
		//-------------------------------------------------------------------	
		If( RecLock( "HY4", ! lConfig  ) )
			HY4->HY4_CONFIG	:= aConfig[nConfig][1]
			HY4->HY4_MEMO 	:= cBIStr( aConfig[nConfig][2] )
			HY4->( MsUnlock() )
		EndIf 
	Next aConfig
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetConfig
Retorna o conteúdo de uma configuração do log. 

@param cConfig		Identificador da configuração. 
@param cType		Tipo de retorno. 

@return xValue		Configuração convertida para o tipo informado. 

@author  Valdiney V GOMES
@since   11/11/2014
/*/
//-------------------------------------------------------------------
Static Function BIXGetConfig( cConfig, cType, xDefault )
	Local xValue 		:= Nil 
	
	Default cConfig 	:= ""	
	Default cType 		:= ""
	Default xDefault	:= Nil 

	//-------------------------------------------------------------------
	// Retorna a configuração convertida para o tipo correto.
	//-------------------------------------------------------------------
	If ( HY4->( MSSeek( cConfig ) ) )	
		xValue := xBIConvTo( cType, HY4->HY4_MEMO )
	EndIf 
	
	//-------------------------------------------------------------------
	// Verifica se deve assumir o valor padrão.
	//-------------------------------------------------------------------	
	If ( xValue == Nil .And. ! ( xDefault == Nil ) )
		xValue := xBIConvTo( cType, xDefault )
	EndIf	
Return xValue

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogID
Retorna um identificador único para cada processo de extração. 

@return cLogID		ID único. 

@author  Valdiney V GOMES
@since   07/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXLogID()  
	Local aArea		:= GetArea() 
	Local cLock 	:= BIXLock( "BIXLOG", "", .F. ) 
	Local cTaskID	:= BIXTaskRunning()
	Local nHandle	:= 0 

	//-------------------------------------------------------------------
	// Cria um novo identificador 
	//-------------------------------------------------------------------
	If ( cLogID == Nil .Or. ! ( cScheduleID == cTaskID  ) ) 
		//-------------------------------------------------------------------
		// Aguarda enquanto outros processos de criação estiverem em andamento. 
		//-------------------------------------------------------------------
		IF File( cLock )
			While File( cLock) 
				Sleep( 100 ) 
			EndDo
		EndIf 
		
		While ( ( nHandle := FCreate(cLock) ) == -1 )
			Sleep( 100 )
		EndDo

		//-------------------------------------------------------------------
		// Incrementa o ID 
		//-------------------------------------------------------------------
		cLogID		:= Soma1( BIXMaxRecno() )

		//-------------------------------------------------------------------
		// Cria o cabeçalho do Log 
		//-------------------------------------------------------------------
		RecLock( "HVY", .T.  ) 
			HVY->HVY_ID			:= cLogID
			HVY->HVY_EMPFIL 	:= cEmpAnt + "/" + cFilAnt
			HVY->HVY_EXEC		:= GetRun()
		HVY->( MsUnlock() )
	
		//-------------------------------------------------------------------
		// Recupera o ID da tarefa do schedule. 
		//-------------------------------------------------------------------		
		cScheduleID	:= cTaskID

		//-------------------------------------------------------------------
		// Realiza a manutenção automática do log. 
		//-------------------------------------------------------------------
		BIXClearLog()	
		
		//-------------------------------------------------------------------
		// Limpa as variáveis globais. 
		//-------------------------------------------------------------------
		ClearGlbValue( "H??", 120 )

		//-------------------------------------------------------------------
		// Remove o lock do processo. 
		//-------------------------------------------------------------------		
		FClose( nHandle )  
		FErase( cLock )   
	EndIf 
	RestArea( aArea )
Return cLogID

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMail
Envia uma email considerando as configurações de Email/Proxy. 

@param cTo			Lista de destinatários separados por ;. 
@param cSubject	Assunto do email. 
@param cMensagem	Corpo de mensagem.
 
@return lOK		Identifica se o email foi enviado. 

@author  Valdiney V GOMES
@since   11/11/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMail( cTo, cSubject, cMensagem, cAnexo )
	Local cSMTPServer	:= AllTrim( GetMV("MV_RELSERV"))
	Local cLogin     	:= AllTrim( GetMV("MV_RELACNT"))
	Local cPassword		:= AllTrim( GetMV("MV_RELPSW" ))
	Local cMail 		:= AllTrim( GetMV("MV_RELACNT"))
	Local cFrom 		:= AllTrim( GetMV("MV_RELFROM"))
	Local lAuth			:= GetMV("MV_RELAUTH" )
	Local lOk			:= .F. 

	Default cTo			:= ""
	Default cSubject	:= ""
	Default cMensagem	:= ""
	Default cAnexo		:= ""

	//-------------------------------------------------------------------
	// Verifica se o Email/Proxy foi configurado. 
	//-------------------------------------------------------------------		
	If ( ! Empty( cSMTPServer ) .And. ! Empty( cMail ) .And. ! Empty( cLogin )  )
		//-------------------------------------------------------------------
		// Conecta no servidor SMTP
		//-------------------------------------------------------------------
		CONNECT SMTP SERVER cSMTPServer ACCOUNT cLogin PASSWORD cPassword RESULT lOk

		//-------------------------------------------------------------------
		// Verifica se o servidor requer autenticação. 
		//-------------------------------------------------------------------
		If ( lOk )
			If ( lAuth )
				lOk := MailAuth( cLogin, cPassword )
			EndIf
		EndIf

		//-------------------------------------------------------------------
		// Identifica a conta do remetente.
		//-------------------------------------------------------------------
		If ( Empty( cFrom ) ) 
			cFrom := cMail
		EndIf

		//-------------------------------------------------------------------
		// Envia o e-mail.
		//-------------------------------------------------------------------
		If ( lOk )
			SEND MAIL FROM cFrom TO cTo SUBJECT cSubject BODY cMensagem ATTACHMENT cAnexo RESULT lOk
		EndIf

		//-------------------------------------------------------------------
		// Verifica se ocorreu erro no envio.
		//-------------------------------------------------------------------	
		If ! ( lOk )
			SysOut("BIXLOG", STR0032, ERROR) //"O email não pode ser enviado"
		EndIf

		//-------------------------------------------------------------------
		// Disconecta do servidor SMTP.
		//-------------------------------------------------------------------	
		DISCONNECT SMTP SERVER
	Else
		SysOut("BIXLOG", STR0033 + cEmpAnt, ERROR)  //"Email/Proxy não configurado para empresa "
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTimeDiff
Calcula a diferença entre duas datas informadas. 

@param dInitialDate	Data Inicial 
@param cInitialTime	Hora Inicial 
@param dFinalDate		Data Final 
@param cFinalTime		Hora Final
@param lDescription	Identifica se retorna a descrição do intervalo ou o 
						número de minutos transcorridos.
			
@return xTimeDiff		Número de minutos ou descrição do período transcorrido. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXTimeDiff( dInitialDate, cInitialTime, dFinalDate, cFinalTime, lDescription ) 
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
	nDayToMinute  := ( nBIVal( dFinalDate - dInitialDate ) ) * 1440 
	nHourToMinute := ( nBIVal( Substr( cFinalTime, 1, 2 ) ) - nBIVal( Substr( cInitialTime, 1, 2 ) ) ) * 60
	nMinute       := ( nBIVal( Substr( cFinalTime, 4, 2 ) ) - nBIVal( Substr( cInitialTime, 4, 2 ) ) )  
	nSecond		:= ( nBIVal( Substr( cFinalTime, 7, 2 ) ) - nBIVal( Substr( cInitialTime, 7, 2 ) ) )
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
/*/{Protheus.doc} BIXGetName
Retorna a descrição de uma entidade do modelo de dados. 

@param cEntity		Identificador da entidade que será procurada. 
@return cName 		Descrição da entidade procurada. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXGetName( cEntity )  
	Local cName			:= ""
	Local nEntity		:= 0
	Local aAreas 		:= BIXAreas()
	Local aFacts 		:= BIXGetFato() 
	Local aDimensions	:= BIXGetDimension() 
	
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
			cName := STR0019 + aFacts[nEntity][3] //"Fato "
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
/*/{Protheus.doc} BIXClearLog
Remove registros antigos do arquivo de log. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXClearLog() 
	Local aAreaProcess		:= HVY->( GetArea() )
	Local aAreaEntity		:= HVZ->( GetArea() )
	Local nProcess 			:= HVY->( LastRec() ) 
	Local nLimit			:= BIXGetConfig( "CONFIG_RECORD", "N", 200 )
	Local nPeriodo			:= BIXGetConfig( "CONFIG_PERIOD", "N", 30 )
	Local nRecord			:= 0	
	Local nRemove			:= 0
	Local nRecno			:= 0
	Local nActive			:= 0	
	Local nTimeDiff			:= 0

	If !( HVY->( Eof() ) )
		HVY->( DBSetOrder(1) )
		HVY->( DBGoTop() )
		
		//-------------------------------------------------------------------
		// Identifica o range que precisa se removido. 
		//-------------------------------------------------------------------	
		nRecno		:= HVY->( Recno() )
		nActive 	:= ( nProcess - nRecno )
		nRemove	:= ( nActive - nLimit )
		
		//-------------------------------------------------------------------
		// Varredura em todos os processos. Rotina criada para cancelar extrações obsoletas.
		//-------------------------------------------------------------------
		For nRecord := 0 To ( nActive )
				//-------------------------------------------------------------------
				// Verifica se o processo está marcado como em andamento.
				//-------------------------------------------------------------------
				If ( HVY->HVY_STATUS == RUNNING )
					//-------------------------------------------------------------------
					// Verifica se o tempo que o processo está em andamento é maior igual do que período marcado nas configurações.
					//-------------------------------------------------------------------
					nTimeDiff := ( BIXTimeDiff( HVY->HVY_STARTD, HVY->HVY_STARTH, , , .F. ) ) / 1440
					
					If ( nTimeDiff >= nPeriodo )
						If ( RecLock( "HVY", .F. ) )
							HVY->HVY_STATUS 	:= CANCEL
							HVY->HVY_FINISD	:= Date()
							HVY->HVY_FINISH	:= Time()
							
							//-------------------------------------------------------------------
							// Atualiza todas as entidades relacionadas com o processo. 
							//-------------------------------------------------------------------	
							If ( HVZ->( DBSeek( AllTrim( HVY->HVY_ID ) ) ) )
								While ( ! HVZ->( Eof() ) .And. HVZ->HVZ_ID == HVY->HVY_ID ) 
									//-------------------------------------------------------------------
									// Verifica se a entidade corrente está marcada como em andamento. 
									//-------------------------------------------------------------------	
									If ( HVZ->HVZ_STATUS == RUNNING )
										If ( RecLock( "HVZ", .F. ) )  
											HVZ->HVZ_STATUS 	:= CANCEL
											HVZ->HVZ_FINISD	:= Date() 
											HVZ->HVZ_FINISH	:= Time()
											
											HVZ->( MsUnlock() )
										EndIf
									EndIf								
									
									HVZ->( DBSkip() )
								EndDo
							EndIf							

							//-------------------------------------------------------------------
							// Efetua o controle do envio por e-mail.
							//-------------------------------------------------------------------
							BIXManageMail( CANCEL )

							HVY->( MsUnlock() )
						EndIf						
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
				If ( RecLock( "HVY", .F. ) ) 
					//-------------------------------------------------------------------
					// Remove o processo. 
					//-------------------------------------------------------------------			
					HVY->( DBDelete() ) 
					
					//-------------------------------------------------------------------
					// Remove todas as entidade relacionadas com o processo. 
					//-------------------------------------------------------------------	
					If ( HVZ->( DBSeek( AllTrim( HVY->HVY_ID ) ) ) )
						While ( ! HVZ->( Eof() ) .And. HVZ->HVZ_ID == HVY->HVY_ID ) 
							If ( RecLock( "HVZ", .F. ) )  
								HVZ->( DBDelete() )
						
								//-------------------------------------------------------------------
								// Remove todos os logs de integridade relacionado com a entidade. 
								//-------------------------------------------------------------------		
								If ( HY5->( DBSeek( HVZ->HVZ_ID + HVZ->HVZ_AREA + HVZ->HVZ_ENTITY ) ) )
									While ( ! HY5->( Eof() ) .And. HY5->HY5_ID == HVZ->HVZ_ID .And. HY5->HY5_AREA == HVZ->HVZ_AREA .And. HY5->HY5_FACT == HVZ->HVZ_ENTITY ) 
										If ( RecLock( "HY5", .F. ) )  
											HY5->( DBDelete() )
											HY5->( MsUnlock() )	
										EndIf 
								
										HY5->( DBSkip() )
									EndDo 
								EndIf 	
								
								HVZ->( MsUnlock() )						
							EndIf
							
							HVZ->( DBSkip() )
						EndDo 		 
					EndIf	
					
					HVY->( MsUnlock() )
				EndIf
		
				HVY->( DBSkip() )
			Next nRecord
		EndIf		
	EndIf 

	RestArea( aAreaProcess ) 
	RestArea( aAreaEntity )  
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogReport
Rotina que cria um relatório do log de extração.

@Param lDialog - Booleano que identifica se deve abrir a tela de configuração de envio de e-mail.
@Return String - Retorna uma cadeia de caracteres que contem o caminho do relatório gerado.
@author  Helio Leal
@since   28/01/2015
/*/
//-------------------------------------------------------------------
Static Function BIXLogReport( lDialog )
	Local aAreaProcess	:= HVY->( GetArea() )
	Local cPath			:= "\BIEXTRACTOR\REPORTS\"
	Local cReport 		:= CriaTrab(NIL, .F.) + ".HTML"
	Local oHtmFile		:= Nil
	Local cClass		:= ""

	Default lDialog		:= .F.

	//-------------------------------------------------------------------
	// Inicia o Objeto de manipulação de arquivos.
	//-------------------------------------------------------------------
	oHtmFile := TBIFileIO():New( cPath + cReport )

	//-------------------------------------------------------------------
	// Cria o arquivo HTML.
	//-------------------------------------------------------------------
	If ( oHtmFile:lCreate( FO_READWRITE + FO_EXCLUSIVE, .T. ) )
		//-------------------------------------------------------------------
		// Montagem do cabeçalho e do corpo do relatório.
		//-------------------------------------------------------------------
		oHtmFile:nWriteLN("<html>")
		oHtmFile:nWriteLN("	<head>")
		oHtmFile:nWriteLN("		<title>"+ STR0052 +"</title>") // "Relatório do Log de Extração"
		oHtmFile:nWriteLN("		<meta content='text/html; charset=iso-8859-1' http-equiv='Content-Type'>")
		oHtmFile:nWriteLN("		<style type='text/css'>")
		oHtmFile:nWriteLN("		.tabela {")
		oHtmFile:nWriteLN("			color: #000000;")
		oHtmFile:nWriteLN("			padding: 0px;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.tabela tr td {")
		oHtmFile:nWriteLN("			border:1px solid #6B6B6B;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.cabecalho_2 {")
		oHtmFile:nWriteLN("			color: #000000;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #7BA0CA;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.texto3 {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #FFFFFF;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.textoExec {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #FFFF6F;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.titulo{")
		oHtmFile:nWriteLN("			font-family: Verdana, Arial, Helvetica, sans-serif;")
		oHtmFile:nWriteLN("			font-size: 16px;")
		oHtmFile:nWriteLN("			font-weight: bold;")
		oHtmFile:nWriteLN("			color: #406496;")
		oHtmFile:nWriteLN("			margin: 0px;")
		oHtmFile:nWriteLN("			padding: 0px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.texto {")
		oHtmFile:nWriteLN("			color: #666666;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #FFFFFF;")
		oHtmFile:nWriteLN("			margin: 0px;")
		oHtmFile:nWriteLN("			padding: 0px;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.textoAviso {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #B5F9B7;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")	
		oHtmFile:nWriteLN("		.textoErro { ")
		oHtmFile:nWriteLN("			color: #333333; ")
		oHtmFile:nWriteLN("			font-family: Verdana; ")
		oHtmFile:nWriteLN("			font-size: 10px; ")
		oHtmFile:nWriteLN("			background-color: #FF8282; ")
		oHtmFile:nWriteLN("			border-collapse: collapse; ")
		oHtmFile:nWriteLN("			margin: 3px; ")
		oHtmFile:nWriteLN("			padding: 3px; ")
		oHtmFile:nWriteLN("		} ")
		oHtmFile:nWriteLN("		.textoAtu {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #A7F3F8;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		.textoCancel {")
		oHtmFile:nWriteLN("			color: #333333;")
		oHtmFile:nWriteLN("			font-family: Verdana;")
		oHtmFile:nWriteLN("			font-size: 10px;")
		oHtmFile:nWriteLN("			background-color: #CFCFCF;")
		oHtmFile:nWriteLN("			border-collapse: collapse;")
		oHtmFile:nWriteLN("			margin: 3px;")
		oHtmFile:nWriteLN("			padding: 3px;")
		oHtmFile:nWriteLN("		}")
		oHtmFile:nWriteLN("		</style>")
		oHtmFile:nWriteLN("	</head>")
		oHtmFile:nWriteLN("	<body leftmargin='0' topmargin='0' marginwidth='0' marginheight='0'>")
		oHtmFile:nWriteLN("		<table style='margin-left:1%' width='99%' border='0' cellpadding='0' cellspacing='0' class='tabela'>")
		oHtmFile:nWriteLN("			<tr>")
		oHtmFile:nWriteLN("				<td width='80%' class='titulo'>")
		oHtmFile:nWriteLN("					<div align='center'>")
		oHtmFile:nWriteLN("						"+ STR0052 ) // Relatório do Log de Extração
		oHtmFile:nWriteLN("					</div>")
		oHtmFile:nWriteLN("				</td>")
		oHtmFile:nWriteLN("				<td width='20%' class='texto'>")
		oHtmFile:nWriteLN("					<div align='right'>")
		oHtmFile:nWriteLN("						"+ STR0007 + ": " + HVY->HVY_EMPFIL + "<br />")
		oHtmFile:nWriteLN("						"+ STR0011 + ": " + BIXTimeDiff( HVY->HVY_STARTD, HVY->HVY_STARTH, HVY->HVY_FINISD,  HVY->HVY_FINISH ) + "<br />")
		oHtmFile:nWriteLN("						"+ STR0009 + ": " + DToC( HVY->HVY_STARTD ) + " " + HVY->HVY_STARTH + "<br />")
		oHtmFile:nWriteLN("						"+ STR0010 + ": " + DToC( HVY->HVY_FINISD ) + " " + HVY->HVY_FINISH +" <br />")
		
		If !Empty( HVY->HVY_PROFIL )
			oHtmFile:nWriteLN("					"+ STR0008 + ": " + HVY->HVY_PROFIL +" <br />")
		EndIf
		
		oHtmFile:nWriteLN("					</div>")
		oHtmFile:nWriteLN("				</td>")
		oHtmFile:nWriteLN("			</tr>")
		oHtmFile:nWriteLN("		</table>")
		oHtmFile:nWriteLN("		<br />")
		oHtmFile:nWriteLN("		<table style='margin-left:1%' width='99%' border='0' cellpadding='0' cellspacing='0' class='tabela'>")
		oHtmFile:nWriteLN("			<tr class='cabecalho_2'>") 
		oHtmFile:nWriteLN("				<td width='14.5%' align='center'><Strong> " + STR0054 + " 	</Strong></td>") // "Status"
		oHtmFile:nWriteLN("				<td width='11.0%' align='center'><strong> " + STR0012 + " </Strong></td>") // "Área"
		oHtmFile:nWriteLN("				<td width='23.5%' align='center'><strong> " + STR0013 + " </Strong></td>") // "Entidade"
		oHtmFile:nWriteLN("				<td width='06.0%' align='center'><strong> " + STR0011 + " </Strong></td>") // "Tempo"
		oHtmFile:nWriteLN("				<td width='06.0%' align='center'><strong> " + STR0015 + " </Strong></td>") // "Registros"
		oHtmFile:nWriteLN("				<td width='15.0%' align='center'><strong> " + STR0014 + " </Strong></td>") // "Período"
		oHtmFile:nWriteLN("				<td width='12.0%' align='center'><strong> Início </Strong></td>")
		oHtmFile:nWriteLN("				<td width='12.0%' align='center'><strong> Final </Strong></td>")
		oHtmFile:nWriteLN("			</tr>")
		
		//-------------------------------------------------------------------
		// Recebe a tabela com as entidades que são ligadas ao processo.
		//-------------------------------------------------------------------
		If ( HVZ->( DBSeek( HVY->HVY_ID ) ) )
			While ( ! HVZ->( Eof() ) .And. HVZ->HVZ_ID == HVY->HVY_ID )
				//-------------------------------------------------------------------
				// Verifica o Status da entidade.
				//-------------------------------------------------------------------
				Do Case
					Case HVZ->HVZ_STATUS == 1
						cClass := " class='textoExec' "
						cDescr := STR0004 //"Executando"
					Case HVZ->HVZ_STATUS == 3				
						cClass := " class='texto3' "
						cDescr := STR0006 //"Finalizado"
					Case HVZ->HVZ_STATUS == 5
						cClass := " class='textoAtu' "
						cDescr := STR0042 //"Atualizado anteriormente"
					Case HVZ->HVZ_STATUS == 2
						cClass := " class='textoErro' "
						cDescr := STR0005 //"Finalizado com erro"
					Case HVZ->HVZ_STATUS == 4
						cClass := " class='textoCancel' "
						cDescr := STR0040 //"Cancelado"
				EndCase
	
				oHtmFile:nWriteLN("			<tr>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>"	+ cDescr +"</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ BIXGetName( HVZ->HVZ_AREA ) + "</td>")			
				oHtmFile:nWriteLN("				<td " + cClass + " align='left'>")
				oHtmFile:nWriteLN(					HVZ->HVZ_ENTITY + " - " + BIXGetName( HVZ->HVZ_ENTITY ))
				oHtmFile:nWriteLN("				</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ BIXTimeDiff( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD,  HVZ->HVZ_FINISH ) + "</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>"	+ cBIStr( HVZ->HVZ_RECORD ) + "</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ cBIStr( HVZ->HVZ_PERIOF ) + " - " + cBIStr( HVZ->HVZ_PERIOT ) + "</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ DToC( HVZ->HVZ_STARTD ) + " " + HVZ->HVZ_STARTH + "</td>")
				oHtmFile:nWriteLN("				<td " + cClass + " align='center'>" 	+ DToC( HVZ->HVZ_FINISD ) + " " + HVZ->HVZ_FINISH + "</td>")
				oHtmFile:nWriteLN("			</tr>")
				
				//------------------------------------------------------------------------------
				// Caso exista algum conteúdo para a entidade, o conteúdo é colocado na tela.
				//------------------------------------------------------------------------------
				If ( HVZ->HVZ_STATUS == 2 )
					oHtmFile:nWriteLN("			<tr>")				
					oHtmFile:nWriteLN("				<td " + cClass + " colspan='8' align='justify'>" + StrTran(HVZ->HVZ_MEMO, chr(10), "<br/>") + "</td>")
					oHtmFile:nWriteLN("			</tr>")
				ElseIf ( !Empty(HVZ->HVZ_MEMO) )
					oHtmFile:nWriteLN("			<tr>")	 			
					oHtmFile:nWriteLN("				<td colspan='8' align='justify' class='texto'>" + StrTran(HVZ->HVZ_MEMO, chr(10), "<br/>") + "</td>")
					oHtmFile:nWriteLN("			</tr>")
				EndIf		
				
				HVZ->( DBSkip() )
			EndDo
		EndIf
	
		oHtmFile:nWriteLN("		</table>")
		oHtmFile:nWriteLN("	</body>	")
		oHtmFile:nWriteLN("</html>")
		
		//-------------------------------------------------------------------
		// Fecha o arquivo e restaura a área.
		//-------------------------------------------------------------------
		oHtmFile:lClose()
	
		//-------------------------------------------------------------------
		// Chama a 'tela' de envio de e-mail e se deve mostrar o relatório no browser.
		//-------------------------------------------------------------------
		If ( lDialog )
			BIXSendReport( cPath, cReport )
			//-------------------------------------------------------------------
			// Remove o arquivo de relatório do LOG.
			//-------------------------------------------------------------------
			FErase(cPath + cReport)
		EndIf
	Else
		SysOut( "BIXLOGREPORT", STR0051, ERROR ) // "Erro na criação do arquivo HTML"
	EndIf
	
	RestArea( aAreaProcess )
Return cPath + cReport

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSendReport
Rotina que envia o relatório criado por e-mail e pergunta se o usuário 
deseja abrir o relatório pelo browser de internet.

@Param cReport String Nome do arquivo para ser enviado por e-mail.

@author  Helio Leal
@since   25/02/2015
/*/
//-------------------------------------------------------------------
Static Function BIXSendReport( cPath, cReport )
	Local oDialog 		:= Nil
	Local oMail			:= Nil
	Local aPosition 	:= FWGetDialogSize( oMainWnd )
	Local cMail			:= Space( 255 )
	Local cSubject		:= ""
	Local cBody			:= ""
	Local lMail			:= .F.
	Local lSave			:= .F.
	Local lBrowser		:= .F.
	Local bOK  			:= {|| lSave := .T., oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }

	Default cReport		:= ""
	Default cPath		:= ""

	//-------------------------------------------------------------------
	// Monta a tela de configuração. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0056 FROM 050, 150 TO 250,720 PIXEL // "Relatório Gerado com sucesso"
    	@ 000, 000 MSPANEL oPanel OF oDialog SIZE 000,000 
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT
		
		//-------------------------------------------------------------------
		// Campo 'Enviar arquivo HTML gerado por e-mail?'.
		//-------------------------------------------------------------------	
		@ 15,20 CHECKBOX lMail PROMPT STR0057 PIXEL SIZE 400,10 OF oPanel // "Enviar arquivo HTML gerado por e-mail ? "	
		
		//-------------------------------------------------------------------
		// Descrição do 'Enviar arquivo HTML gerado por e-mail?'.
		//-------------------------------------------------------------------
		@ 35,20 SAY STR0058 OF oPanel PIXEL // "Quem deve receber e-mail com o relatório gerado anexo ?"
		
		//-------------------------------------------------------------------
		// Campo 'Enviar arquivo HTML gerado por e-mail?'.
		//-------------------------------------------------------------------
		@ 45,20 MSGET oMail VAR cMail SIZE 250,10 OF oPanel PIXEL PICTURE "@"
		
		//-------------------------------------------------------------------
		// Campo 'Abrir arquivo HTML gerado no browser após confirmação?'.
		//-------------------------------------------------------------------	
		@ 65,20 CHECKBOX lBrowser PROMPT STR0059 PIXEL SIZE 400,10 OF oPanel // "Abrir arquivo HTML gerado no browser após confirmação? " 
	ACTIVATE MSDIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., { },,,.F.,.F.,.F.,.T., .F. )
	
	//-------------------------------------------------------------------
	// Identifica se deve efetuar o envio e a abertura do arquivo.
	//-------------------------------------------------------------------	
	If ( lSave )
		//-------------------------------------------------------------------
		// Verifica se deve ser enviado por e-mail.
		//-------------------------------------------------------------------
		If ( lMail )
			//-------------------------------------------------------------------
			// Efetua o controle do envio por e-mail.
			//-------------------------------------------------------------------
			BIXManageMail( 0, cMail, cPath + cReport )
		EndIf
		
		//-------------------------------------------------------------------
		// Verifica se deve ser aberto o browser.
		//-------------------------------------------------------------------
	  	If ( lBrowser )
		  	If ( CpyS2T ( cPath + cReport, GetTempPath(.T.), .T. ) )
		  		If ! ( GetRemoteType() == 5 )
			  		ShellExecute("OPEN", cBIFixPath( GetTempPath(.T.), "\") + cReport ,"" ,"" ,SW_SHOWMAXIMIZED )
		  		Else
		  			MsgInfo(STR0067, STR0053) // "Relatório não disponível para visualização no SmartCliente HTML." ### "Aviso" 
		  		EndIf
		  	EndIf
	  	EndIf 
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogStatus
Retorna o status de uma entidade dentro de uma execução do schedule. 
O status da extração de uma entidade é definido pelo menor status en
contrado para entidades igual em qualquer processo dentro de uma ext
ração.

@param cEntity		Entidade em extração. 
@return nStatus		Status da extração. 

@author  Valdiney V GOMES
@since   25/03/2015
/*/
//-------------------------------------------------------------------
Function BIXLogStatus( cEntity )
	Local aAreaProcess	:= HVY->( GetArea() )
	Local aAreaEntity	:= HVZ->( GetArea() )
	Local cRun			:= BIXGetRun()
	Local nStatus 		:= FINISH

	Default cEntity 	:= ""
 	
	//-------------------------------------------------------------------
	// Identifica se é um processo ou entidade. 
	//------------------------------------------------------------------- 
	If ( cEntity == UNDEFINED )
		//-------------------------------------------------------------------
		// Identifica se um processo foi finalizado com erro na extração corrente. 
		//------------------------------------------------------------------- 
		HVY->( DBSetOrder(2) )
		
		If( HVY->( DBSeek( cRun ) ) )
			While ( ! HVY->( Eof() ) .And. HVY->HVY_EXEC == cRun ) 	
				If ( HVY->HVY_STATUS == ERROR .Or. HVY->HVY_STATUS == RUNNING )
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
						If ( HVZ->HVZ_STATUS == ERROR .Or. HVZ->HVZ_STATUS == RUNNING )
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

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXManageEmails
Esta função é responsável por gerenciar os e-mails que serão enviados. ela
será responsável por direcionar a opção de envio ( se é de origem erro, cancelada,
finalizada etc.)

@Param nTipo Numérico Recebe o tipo de origem: (0: Gerar relatório; 2: Erro; 3: Finalizada 4: Cancelada)
@author  Helio Leal
@since   30/03/2015
/*/
//-------------------------------------------------------------------
Static Function BIXManageMail( nTipo, cMail, cReport )
	Local cBody 		:= ""
	Local cSubject		:= ""
	Local cTo			:= ""
	Local cAttachment	:= ""

	Default nTipo 		:= 0
	Default cMail		:= ""
	Default cReport		:= ""

	Do Case
		Case nTipo == 0
			//-------------------------------------------------------------------
			// Verifica se algum email foi informado.
			//-------------------------------------------------------------------
			If ( ! Empty( cMail ) )
				//-------------------------------------------------------------------
				// Monta o assunto. 
				//-------------------------------------------------------------------
				cSubject 	:= STR0052 // "Relatório do Log de Extração"
				
				//-------------------------------------------------------------------
				// Monta o corpo. 
				//-------------------------------------------------------------------
				cBody	 	+= STR0060 + ",<br><br>" // "Prezado(s)"
				cBody		+= STR0061 + "<br><br>" // "Segue em anexo Relatório do LOG DE EXTRAÇÃO." 			 
				cBody		+= "<b>" + STR0062 + "</b>" + cBIStr( Date() ) + "<br>" // "Data da geração:" 
				cBody		+= "<b>" + STR0063 + "</b>" + cBIStr( Time() ) // "Hora da geração:"
				
				//-------------------------------------------------------------------
				// Envia o email. 
				//-------------------------------------------------------------------
				If( BIXMail( cMail, cSubject, cBody, cReport ) )
					MsgInfo(STR0064, STR0065) // "E-mail Enviado com sucesso." ### "Sucesso"
				Else
					MsgInfo(STR0032) //"O email não pode ser enviado" 
				EndIf
				//-------------------------------------------------------------------
				// Remove o arquivo de relatório do LOG.
				//-------------------------------------------------------------------
				FErase( cReport )
			EndIf
		Case nTipo == ERROR
			If ( BIXGetConfig( "CONFIG_ALERT", "L" ) )
				cTo := BIXGetConfig( "CONFIG_EMAIL", "C" )

				//-------------------------------------------------------------------
				// Verifica se algum email foi informado.
				//-------------------------------------------------------------------
				If ! ( Empty( cTo ) )
					//-------------------------------------------------------------------
					// Monta o assunto. 
					//-------------------------------------------------------------------
					cSubject 	:= STR0028 + HVZ->HVZ_ENTITY + " - " + BIXGetName( HVZ->HVZ_ENTITY ) //"TOTVS Protheus - Erro de extração: "
					
					//-------------------------------------------------------------------
					// Monta o corpo. 
					//-------------------------------------------------------------------
					cBody		:= StrTran( HVZ->HVZ_MEMO, Chr(10), "<br>" )
					
					//-------------------------------------------------------------------
					// Monta o anexo. 
					//-------------------------------------------------------------------
					cAttachment := BIXLogReport( )

					//-------------------------------------------------------------------
					// Envia o email. 
					//-------------------------------------------------------------------	
					If ( BIXMail( cTo, cSubject, cBody, cAttachment ) )
						SysOut("BIXMANAGEMAIL", STR0064, INFO) // "E-mail Enviado com sucesso." ### "Sucesso"
					Else
						SysOut("BIXMANAGEMAIL", STR0032, ERROR) //"O email não pode ser enviado"
					EndIf
					
					//-------------------------------------------------------------------
					// Remove o arquivo de relatório do LOG.
					//-------------------------------------------------------------------
					FErase( cAttachment )
				EndIf 
			EndIf
		Case nTipo == FINISH
			//-------------------------------------------------------------------
			// Enviar e-mail quando finalizar a extração ?
			//-------------------------------------------------------------------
			If ( BIXGetConfig( "CONFIG_FINISH"	, "L" ) )					
				cTo := BIXGetConfig( "CONFIG_EMAIL", "C" )
	
				If ! ( Empty( cTo ) )
					//-------------------------------------------------------------------
					// Monta o assunto. 
					//-------------------------------------------------------------------
					cSubject 	:= STR0071 + " (" + cEmpAnt + "/" + cFilAnt + ")" // "Processo de Extração Finalizado"
					
					//-------------------------------------------------------------------
					// Monta o corpo. 
					//-------------------------------------------------------------------
					cBody		+= STR0072 + " <br><br>" // "O Processo de extração foi finalizado com sucesso."
					cBody		+= "<b>" + STR0007 + ": </b>" + HVY->HVY_EMPFIL + "<br />
					cBody		+= "<b>" + STR0011 + ": </b>" + BIXTimeDiff( HVY->HVY_STARTD, HVY->HVY_STARTH, HVY->HVY_FINISD,  HVY->HVY_FINISH ) + "<br />
					cBody		+= "<b>" + STR0009 + ": </b>" + DToC( HVY->HVY_STARTD ) + " " + HVY->HVY_STARTH + "<br />
					cBody		+= "<b>" + STR0010 + ": </b>" + DToC( HVY->HVY_FINISD ) + " " + HVY->HVY_FINISH +" <br />
					cBody		+= "<b>" + STR0008 + ": </b>" + HVY->HVY_PROFIL +" <br />
	
					//-------------------------------------------------------------------
					// Monta o anexo. 
					//-------------------------------------------------------------------
					cAttachment := BIXLogReport( )
	
					//-------------------------------------------------------------------
					// Envia o email. 
					//-------------------------------------------------------------------	
					If ( BIXMail( cTo, cSubject, cBody, cAttachment ) )
						SysOut("BIXMANAGEMAIL", STR0064, INFO) // "E-mail Enviado com sucesso." ### "Sucesso"
					Else
						SysOut("BIXMANAGEMAIL", STR0032, ERROR) //"O email não pode ser enviado"
					EndIf
					
					//-------------------------------------------------------------------
					// Remove o arquivo de relatório do LOG.
					//-------------------------------------------------------------------
					FErase( cAttachment )
				Else
					SysOut("BIXMANAGEMAIL", STR0073, INFO) // "Destinatários não informados nas configurações do LOG"
				EndIf 
			EndIf
		Case nTipo == CANCEL
			//-------------------------------------------------------------------
			// Enviar e-mail quando cancelar a extração?
			//-------------------------------------------------------------------
			If ( BIXGetConfig( "CONFIG_CANCEL"	, "L" ) )
				cTo := BIXGetConfig( "CONFIG_EMAIL", "C" )
	
				If ! ( Empty( cTo ) )
					//-------------------------------------------------------------------
					// Monta o assunto. 
					//-------------------------------------------------------------------
					cSubject 	:= STR0076 // "Processo de Extração Cancelado"
					
					//-------------------------------------------------------------------
					// Monta o corpo. 
					//-------------------------------------------------------------------
					cBody		+= STR0077 + " <br><br>" // "O Processo de extração foi marcado como cancelado."
					cBody		+= "<b>" + STR0007 + ": </b>" + HVY->HVY_EMPFIL + "<br />"
					cBody		+= "<b>" + STR0009 + ": </b>" + DToC( HVY->HVY_STARTD ) + " " + HVY->HVY_STARTH + " <br />" 
					cBody		+= "<b>" + STR0078 + ": </b>" + DToC( HVY->HVY_FINISD ) + " " + HVY->HVY_FINISH + " <br />" //  Cancelada no dia
					cBody		+= "<b>" + STR0008 + ": </b>" + HVY->HVY_PROFIL +" <br />"
					
					//-------------------------------------------------------------------
					// Monta o anexo. 
					//-------------------------------------------------------------------
					cAttachment := BIXLogReport( )

					//-------------------------------------------------------------------
					// Envia o email. 
					//-------------------------------------------------------------------	
					If ( BIXMail( cTo, cSubject, cBody, cAttachment ) )
						SysOut("BIXMANAGEMAIL", STR0064, INFO) // "E-mail Enviado com sucesso." ### "Sucesso"
					Else
						SysOut("BIXMANAGEMAIL", STR0032, ERROR) //"O email não pode ser enviado"
					EndIf
					
					//-------------------------------------------------------------------
					// Remove o arquivo de relatório do LOG.
					//-------------------------------------------------------------------
					FErase( cAttachment )
				Else
					SysOut("BIXSETLOG", STR0073, INFO) //"Destinatários não informados nas configurações do LOG"
				EndIf
			EndIf
	EndCase	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMaxRecno
Esta função é responsável por retornar o último ID da tabela de log, 
para que não haja duplicidade.

@author  	Marcia Junko
@since   	29/07/2015
@return		caracter, Último ID da tabela de Log
/*/
//-------------------------------------------------------------------
Static Function BIXMaxRecno()
	Local cQuery 	:= ""
	Local cID		:= "000000"
	Local cTemp		:= GetNextAlias() 
	
	cQuery += "SELECT MAX(HVY_ID) ID FROM HVY " 
	
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTemp, .T., .F.)
	
 	//-------------------------------------------------------------------
	// Retorna da tabela a hora de execução do agendamento em execução. 
	//-------------------------------------------------------------------		
 	If ! (cTemp)->( Eof() )
 		cID	:= (cTemp)->ID
 	EndIf 
 	
	(cTemp)->( DBCloseArea() )
Return cID