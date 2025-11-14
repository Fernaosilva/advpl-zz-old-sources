#INCLUDE "PROTHEUS.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "BIXDEFS.CH"   
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "BIXLOG.CH"
#INCLUDE "SHELL.CH"

Static aTables

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOpenLog
Define a estrutura das tabelas de log de extração e realiza a criação, 
abertura e ajustes na estrutura do arquivo. 

@author  Valdiney V GOMES
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Function BIXOpenLog()   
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
		oLog:AddField( TBIField():New( "HVY_TIPO"		,"C" ,13 ,0)) // Agent ou Extracao
		oLog:addIndex( TBIIndex():New( "HVY1", {"HVY_ID"}, .T.) )  
		oLog:addIndex( TBIIndex():New( "HVY2", {"HVY_EXEC"}, .F.) ) 
			
		aAdd( aTables, oLog )
	
		//-------------------------------------------------------------------
		// Cria a tabela de entidades. 
		//-------------------------------------------------------------------  
		oEntity := TBITable():New( "HVZ", "HVZ" ) 
	
		oEntity:AddField( TBIField():New( "HVZ_ID" 			,"C" ,06 ,0))
		oEntity:AddField( TBIField():New( "HVZ_AREA" 		,"C" ,02 ,0))
		oEntity:AddField( TBIField():New( "HVZ_ENTITY" 		,"C" ,20 ,0))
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
		oConfig:AddField( TBIField():New( "HY4_MEMO" 	,"C" ,255	,0))	
		oConfig:addIndex( TBIIndex():New( "HY41", {"HY4_CONFIG"}, .T.) )  
			
		aAdd( aTables, oConfig )
	
		//-------------------------------------------------------------------
		// Cria a tabela de validação de integridade. 
		//-------------------------------------------------------------------  
		oIntegrity := TBITable():New( "HY5", "HY5" ) 
	
		oIntegrity:AddField( TBIField():New( "HY5_ID" 		,"C" ,06 ,0))
		oIntegrity:AddField( TBIField():New( "HY5_AREA" 	,"C" ,02 ,0))
		oIntegrity:AddField( TBIField():New( "HY5_FACT" 	,"C" ,03 ,0))			
		oIntegrity:AddField( TBIField():New( "HY5_ENTITY"	,"C" ,03 ,0))	
		oIntegrity:AddField( TBIField():New( "HY5_DOMAIN"	,"C" ,40 ,0))
		oIntegrity:AddField( TBIField():New( "HY5_CODOMA"	,"C" ,40 ,0))		
		oIntegrity:AddField( TBIField():New( "HY5_FILIAL"	,"C" ,12 ,0))	
		oIntegrity:AddField( TBIField():New( "HY5_VALUE"	,"C" ,30 ,0))	
		oIntegrity:AddField( TBIField():New( "HY5_TOTAL"	,"N" ,05 ,0))	
		oIntegrity:addIndex( TBIIndex():New( "HY51", {"HY5_ID", "HY5_AREA", "HY5_FACT", "HY5_ENTITY", "HY5_DOMAIN", "HY5_CODOMA", "HY5_FILIAL", "HY5_VALUE" }, .T.) )  
			
		aAdd( aTables, oIntegrity )
	EndIf 

	//-------------------------------------------------------------------
	// Abre a tabela. 
	//------------------------------------------------------------------- 
	For nTable := 1 To Len( aTables ) 
		If !( aTables[nTable]:lIsOpen() )
			aTables[nTable]:bLogger( {|x| BIXSysOut("BIXOPENLOG", aTables[nTable]:cTablename() + " " + x, INFO )} )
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
	// Abre o log. 
	//-------------------------------------------------------------------  
	BIXLoadModelagem() 
		
	//-------------------------------------------------------------------
	// Inclui botões de acesso as operações. 
	//-------------------------------------------------------------------  
 	Aadd( aButtons, {"", {|| BIXLogOverview()}									, STR0038, STR0038 } ) //"Visão Geral"	  
   	Aadd( aButtons, {"", {|| BIXLogDetails( AllTrim(HVZ->HVZ_ENTITY) )}					, STR0001, STR0001 } ) //"Log de Extração"	  
   	Aadd( aButtons, {"", {|| BIXLogGraph( AllTrim(HVZ->HVZ_ENTITY), HVY->HVY_EMPFIL )}	, STR0017, STR0017 } ) //"Análise de Performance"	
 	Aadd( aButtons, {"", {|| BIXLogData( AllTrim(HVZ->HVZ_ENTITY) )}						, STR0025, STR0025 } ) //"Tabela de Dados"		
	Aadd( aButtons, {"", {|| BIXLogCfg() }										, STR0027, STR0027 } ) //"Configurar"	
	Aadd( aButtons, {"", {|| BIXLogRpt( .T.) }									, STR0066, STR0066 } ) //"Gerar Relatório"

	//-------------------------------------------------------------------
	// Monta a tela de visualização do log. 
	//------------------------------------------------------------------- 
	DEFINE MSDIALOG oDialog TITLE STR0001 FROM aPosition[1], aPosition[2] TO aPosition[3], aPosition[4] PIXEL //"Log de Extração"
		//-------------------------------------------------------------------
		// Define as sessões do log. 
		//-------------------------------------------------------------------  
		oLayer:Init(oDialog,.F.,.T.)
		oLayer:addLine( "TOP", 92, .F. )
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
			ADD COLUMN oColumn SIZE 05 DATA {|| iif( AlLTrim( Upper( HVY->HVY_TIPO ) ) == 'AGENT', "  ", HVY->HVY_EMPFIL )}			TITLE STR0007	OF oProcess //"Empresa" 
			ADD COLUMN oColumn SIZE 05 DATA {|| BIXDifTime( HVY->HVY_STARTD, HVY->HVY_STARTH, HVY->HVY_FINISD,  HVY->HVY_FINISH ) }	TITLE STR0011	OF oProcess //"Tempo" 
			ADD COLUMN oColumn SIZE 10 DATA {|| DToC( HVY->HVY_STARTD ) + " " + HVY->HVY_STARTH } 													TITLE STR0009 OF oProcess //"Início da Extração" 
			ADD COLUMN oColumn SIZE 10 DATA {|| DToC( HVY->HVY_FINISD ) + " " + HVY->HVY_FINISH }												TITLE STR0010	OF oProcess //"Fim da Extração"  
			ADD COLUMN oColumn SIZE 13 DATA {|| HVY->HVY_TIPO }																					TITLE "Tipo"	OF oProcess //"Tipo de extração"
			ADD COLUMN oColumn SIZE 20 DATA {|| iif( AlLTrim( Upper( HVY->HVY_TIPO ) ) == 'AGENT',"  ", HVY->HVY_PROFIL) }																						TITLE STR0008	OF oProcess //"Perfil"
		ACTIVATE FWBROWSE oProcess 	
		
		//-------------------------------------------------------------------
		// Monta o browse de entidades. 
		//-------------------------------------------------------------------  
		DEFINE FWBROWSE oEntity DATA TABLE ALIAS "HVZ" DOUBLECLICK {|| BIXLogDetails( AllTrim(HVZ->HVZ_ENTITY) ) } NO SEEK NO CONFIG NO REPORT NO LOCATE FILTER OF oRight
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
			ADD COLUMN oColumn SIZE 10 DATA {|| BIXGetEntName( HVZ->HVZ_AREA ) }																			TITLE STR0012	OF oEntity //"Área"
			ADD COLUMN oColumn SIZE 20 DATA {|| AllTrim(HVZ->HVZ_ENTITY) + iif(Empty(BIXGetEntName( AllTrim(HVZ->HVZ_ENTITY) )), "", " - " + BIXGetEntName( AllTrim(HVZ->HVZ_ENTITY) )) }										TITLE STR0013 OF oEntity //"Entidade"
			ADD COLUMN oColumn SIZE 05 DATA {|| BIXDifTime( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD,  HVZ->HVZ_FINISH ) }	TITLE STR0011	OF oEntity //"Tempo" 				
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
		oLayer:addLine( "LINE_TOP", 45, .F. )
		oLayer:addLine( "LINE_BOTTOM", 50, .F. )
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
		cFilter += "HY5_ID == '" + HVZ->HVZ_ID  + "' .And. HY5_AREA == '" + HVZ->HVZ_AREA + "' .And. HY5_FACT == '" + AllTrim(HVZ->HVZ_ENTITY) + "'"

		//-------------------------------------------------------------------
		// Monta o browse de validação de integridade. 
		//-------------------------------------------------------------------  
		DEFINE FWBROWSE oEntity DATA TABLE ALIAS "HY5" NO SEEK NO CONFIG NO REPORT NO LOCATE FILTER OF oIntegrity
			//-------------------------------------------------------------------
			// Monta as colunas do browse de validação de integridade. 
			//-------------------------------------------------------------------  
			ADD COLUMN oColumn SIZE 30 DATA {|| GetMsg( HY5->HY5_ENTITY , .T. ) }	TITLE STR0043	OF oEntity //"Dimensão"
			ADD COLUMN oColumn SIZE 20 DATA {|| HY5->HY5_DOMAIN }								TITLE STR0044 OF oEntity //"Domínio"   
			ADD COLUMN oColumn SIZE 20 DATA {|| HY5->HY5_CODOMA }								TITLE STR0045	OF oEntity //"Contradomínio" 				
			ADD COLUMN oColumn SIZE 05 DATA {|| HY5->HY5_FILIAL }								TITLE STR0046 OF oEntity //"Filial de busca" 
			ADD COLUMN oColumn SIZE 20 DATA {|| HY5->HY5_VALUE }								TITLE STR0047 OF oEntity //"Chave de busca"  
			ADD COLUMN oColumn SIZE 05 DATA {|| HY5->HY5_TOTAL }									TITLE STR0048 OF oEntity //"Ocorrências" 
		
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
		oLayer:addWindow( "COL_ALL", "WIN_ALL"		, STR0038, 92, .F., .T., {||} ) //"Visão Geral"  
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
				aAdd( aTime, { AllTrim(HVZ->HVZ_ENTITY), If( Empty( HVZ->HVZ_FINISD ) , 0, BIXDifTime( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD, HVZ->HVZ_FINISH, .F. ) ) } )  
				
				//-------------------------------------------------------------------
				// Registros por entidade. 
				//-------------------------------------------------------------------
				aAdd( aRecords, { AllTrim(HVZ->HVZ_ENTITY), HVZ->HVZ_RECORD } )

				//-------------------------------------------------------------------
				// Tempo por área. 
				//-------------------------------------------------------------------
				nPosition := aScan( aAreaTime, {|x| AllTrim( x[1] ) == AllTrim( HVZ->HVZ_AREA ) } )
				If ( nPosition == 0 ) 
					aAdd( aAreaTime, { HVZ->HVZ_AREA, If( Empty( HVZ->HVZ_FINISD ) , 0, BIXDifTime( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD, HVZ->HVZ_FINISH, .F. ) ) } )   
				Else
					aAreaTime[nPosition][2] += If( Empty( HVZ->HVZ_FINISD ) , 0, BIXDifTime( HVZ->HVZ_STARTD, HVZ->HVZ_STARTH, HVZ->HVZ_FINISD, HVZ->HVZ_FINISH, .F. ) )  	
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
			oAreaTime:addSerie( BIXGetEntName( aAreaTime[nSerie][1] ), aAreaTime[nSerie][2] ) 
		Next nSerie 

		oAreaTime:Build()	

		//-------------------------------------------------------------------
		// Monta o gráfico de registros extraídos por área. 
		//------------------------------------------------------------------- 	
		oAreaRecord:init( oRow:getColPanel( "COL_LEFT", "LINE_BOTTOM" ), .T. )
		oAreaRecord:setTitle( STR0035, CONTROL_ALIGN_CENTER ) //"Registros por área"
		
		For nSerie := 1 To Len( aAreaRecords )
			oAreaRecord:addSerie( BIXGetEntName( aAreaRecords[nSerie][1] ), aAreaRecords[nSerie][2] ) 
		Next nSerie 

		oAreaRecord:Build()	
		
		//-------------------------------------------------------------------
		// Monta o gráfico de tempo de extração por entidade.  
		//------------------------------------------------------------------- 	
		oEntityTime:init( oRow:getColPanel( "COL_RIGHT", "LINE_TOP" ), .T. )
		oEntityTime:setTitle( STR0036, CONTROL_ALIGN_CENTER ) //"Tempo em minutos por entidade"
		oEntityTime:SetColor( "RANDOM" )
		
		For nSerie := 1 To Len( aTime )
			oEntityTime:addSerie( aTime[nSerie][1] + " - " + BIXGetEntName( aTime[nSerie][1] ), aTime[nSerie][2] ) 
		Next nSerie 

		oEntityTime:Build()	
		
		//-------------------------------------------------------------------
		// Monta o gráfico de registros extraídos por entidade. 
		//------------------------------------------------------------------- 	
		oEntityRecord:init( oRow:getColPanel( "COL_RIGHT", "LINE_BOTTOM" ), .T. )
		oEntityRecord:setTitle( STR0037, CONTROL_ALIGN_CENTER ) //"Registros por entidade"
		oEntityRecord:SetColor( "RANDOM" )
				
		For nSerie := 1 To Len( aRecords )
			oEntityRecord:addSerie( aRecords[nSerie][1] + " - " + BIXGetEntName( aRecords[nSerie][1] ), aRecords[nSerie][2] ) 
		Next nSerie 

		oEntityRecord:Build()
	ACTIVATE MSDIALOG oDialog ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., {},,,.F.,.F.,.F.,.F., .F. )

	RestArea( aAreaProcess ) 
	RestArea( aAreaEntity ) 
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
	Local aUnifier		:= BIXGetUnifier( cEntity )
	Local aFields		:= {}
	Local nField		:= 0
	Local cFilter		:= ""
	Local bOK  			:= {|| oDialog:End() }
	Local bCancel		:= {|| oDialog:End() }
	
	Default cEntity		:= ""

	If ! Empty( cEntity ) .And. ! ( BIXBELinkFSD() < 0 ) 
		//-------------------------------------------------------------------
		// Abre a tabela da entidade. 
		//-------------------------------------------------------------------  			
		DBUseArea( .T., "TOPCONN", cEntity, cEntity, .T., .F. )

		//-------------------------------------------------------------------
		// Valida a abertura da tabela. 
		//-------------------------------------------------------------------
		If ( Select( cEntity ) <> 0 )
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
				oLayer:addWindow( "COL_ALL", "WIN_ALL", STR0025 + " - " + cEntity, 92, .F., .T., {||} ) //"Tabela"
				oWindow := oLayer:GetWinPanel("COL_ALL","WIN_ALL")

				//-------------------------------------------------------------------
				// Filtra apenas os registros do grupo de empresa do processo selecionado. 
				//-------------------------------------------------------------------  
				/*
				
				TODO - Filtro abaixo só funciona para dimensões, porém ele só é filtrado por Empresa. É
				necessário remodelar essa funcionalidade para que ela seja capaz de filtrar por empresa e filial,
				e se possível limitar a quantidade de registros que irá aparecer na browse. 
				
				If ! ( ( cEntity )->( FieldPos( cEntity + "_GRPEMP" ) ) == 0 )
					If ( Empty( aUnifier ) )
						cFilter := cEntity + "_GRPEMP = '" + SubStr( HVY->HVY_EMPFIL, 1, 2 ) + "'"
					EndIf
				EndIf 
				*/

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

					//--------------------------------------------------------------------
					// Fecha conexão com a Stage.
					//--------------------------------------------------------------------
					BIXBEUnlinkFSD()
					
				ACTIVATE FWBROWSE oData   		
			ACTIVATE MSDIALOG oDialog ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., { },,,.F.,.F.,.F.,.F., .F. )
	
			( cEntity )->( DBCloseArea() )
		Else
			ApMsgAlert(STR0082 , cEntity) //"Funcionalidade não disiponível para a entidade selecionada"
		EndIf
	EndIf

	BIXBEUnlinkFSD()
Return 