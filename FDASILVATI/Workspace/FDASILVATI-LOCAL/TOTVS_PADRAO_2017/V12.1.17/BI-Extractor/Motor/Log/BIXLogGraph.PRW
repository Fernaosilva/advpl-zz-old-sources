#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXDEFS.CH"   
#INCLUDE "BIXLOG.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogGraph
Monta a tela de visualização dos detalhes da extração de uma entidade. 

@param cEntity		Entidade que será analiada. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogGraph( cEntity, cEmpFil )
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
		oLayer:addWindow( "COL_ALL", "WIN_ALL"		, STR0017 + " - " + cEntity + " - " + AllTrim( cEmpFil ), 92, .F., .T., {||} ) //"Análise de Performance"  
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
			aAdd( aTime	, { cBIStr( (cTemp)->HVZ_STARTD ) + " " + (cTemp)->HVZ_STARTH, If( Empty( (cTemp)->HVZ_FINISD ) , 0, BIXDifTime( (cTemp)->HVZ_STARTD, (cTemp)->HVZ_STARTH, (cTemp)->HVZ_FINISD, (cTemp)->HVZ_FINISH, .F. ) ) } )
			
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
