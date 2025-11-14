#include "protheus.ch"
#include "bpmdefs.ch"
#include "bpmevents.ch"

/***
*	FUNCAO BPMJobActivity(): Job que executara a atividade agendada no scheduler.
*	Parametros:
*		(STRING)aParams[1]: Codigo da Empresa
*		(STRING)aParams[2]: Codigo da Filial
*		(STRING)aParams[3]: Codigo da Atividade
*		(STRING)aParams[4]: Sequencia da Atividade
*		(STRING)aParams[5]: ID do Processo
*	Retorno: (Nenhum)
***/	

Function BPMJobActivity( aParams )
	local cFindKey
	local cProcModel
	local cProcVer
	local oBPM
	local oProcess

	default aParams := {}
		
	if len( aParams ) == 0 .or. !( valtype( aParams ) == "A" )
		return
	endIf
		
	WFPrepEnv( aParams[1], aParams[2], "BPMJobActivity" )

	BEGIN SEQUENCE
		ChkFile("IPK")
		cFindKey := xFilial("IPK")
		cFindKey += aParams[5]
		
		IPK->( dbSetOrder( 3 ) )
	
		if IPK->( dbSeek( cFindKey ) )
		
			if !( IPK->IPK_STATUS == "F" )
				cProcModel := IPK->IPK_PROC
				cProcVer   := IPK->IPK_VRPROC
				oBPM := TBPM()
				oProcess := oBPM:getProcess( cProcModel, cProcVer,, aParams[5] )
				oProcess:start( aParams[3], aParams[4] )	
			endIf

		endIf
	
	END SEQUENCE
	
return

////////////////////////////////////////////////////////////////////////////////

/***
*	CLASSE TBPMActivity
*		Responsavel pela execucao das atividades dos processos
***/	
Class TBPMActivity From TBIObject
	data foActivities
	data foShape
	data fcID
	data faActivities
	data faFromActivities
	data fcUserID
	data fdDateI
	data fcTimeI
	data fdDateF
	data fcTimeF
	data flStarted
	data flEnded
	data fcSeq
	data fcSeqParent
	data fcSubProcID
	data fcDocKey
	data fcResult
	data flTaskMode

	method new( oParent, cActivityID, cShapeID ) CONSTRUCTOR
	method newActivity( oParent, cActivityID, cShapeID )
	method load( cShapeID )
	method chkStatusMode( cSequence, lGetLastSeq )
	method execute( cSequence )
	method prepareExec( cSequence )
	method execNextActivity( lNextActivity )
	method setDocKey( cDocKey )
	method getID()
	method getDocKey()
	method getSequence()
	method getSeqParent()
	method getShape() 
	method getForm()
	method getProcModel()
	method getEngine()
	method getProcess()
	method getActivities()
	method setTaskMode( lMode )
	method getTaskMode()
	method setProperty( cProperty, cValue )
	method getProperty( cProperty )
	method getResult()
	method setResult( cResult )
	method getSubProcID()
	method isFinished()
	method isStarted()
	method isValid()
	method sendMailLink( cUserID )
	method addSchedJob( nDays, nHours, nMinutes )
	method delSchedJob()
	method finishAll()
	method addTrackLog( dDateI, cTimeI, dDateF, cTimeF, cUserID, cPosto, cSeqParent, cResult )
endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		oParent: Instance da classe TBPMActivities (obrigatorio)
*		cActivityID: ID (codigo) da atividade (obrigatorio)
*		cShapeID: ID do Shape (tipo)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cActivityID, cShapeID ) Class TBPMActivity

	::newActivity( oParent, cActivityID, cShapeID )

return

/***
*	METODO activity(): Sub Método Construtor
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method newActivity( oParent, cActivityID, cShapeID ) Class TBPMActivity

	default cActivityID := ""

	::foActivities	:= oParent
	::fcID			:= cActivityID
	::fcSeq			:= "000"
	::newObject()	
	
	if select("IP5") == 0
		ChkFile("IP5")
	endIf

	if select("IP9") == 0
		ChkFile("IP9")
	endIf
	
	if select("IPA") == 0
		ChkFile("IPA")
	endIf

	if select("RDE") == 0
		ChkFile("RDE")
	endIf

	if select("RD0") == 0
		ChkFile("RD0")
	endIf
	
	::load( cShapeID )
return

/***
*	METODO load(): Método de leitura das propriedades da atividade corrente.
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method load( cShapeID ) Class TBPMActivity
	local cAliasIP9
	local cQuery
	
	::fcUserID		:= ""
	::fdDateI		:= CToD( "/" )
	::fcTimeI		:= ""
	::fdDateF		:= CToD( "/" )
	::fcTimeF		:= ""
	::flStarted		:= .f.
	::flEnded		:= .f.
	::fcSubProcID	:= ""
	::fcDocKey		:= ""
	::fcResult		:= ""
	
   // Localiza todas as conexoes que a atividade conecta (PARA)...
	cAliasIP9 := GetNextAlias()

	cQuery := "select IP9_COND, IP9_PARA from " + RetSqlName("IP9") + " where"
	cQuery += " IP9_FILIAL = '" + xFilial("IP9") + "'"
	cQuery += " and IP9_PROC = '" + ::getProcModel():getID() + "'"
	cQuery += " and IP9_VRPROC = '" + ::getProcModel():getVersion() + "'"
	cQuery += " and IP9_ATIVID = '" + ::getID() + "'"
	cQuery += " and D_E_L_E_T_ = ''"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIP9, .F., .T. )
	dbSelectArea( cAliasIP9 )
	dbGotop()

	::faActivities := {}
	
	while !( eof() )
		AAdd( ::faActivities, { (cAliasIP9)->IP9_COND, (cAliasIP9)->IP9_PARA } )
		dbSkip()
	endDo
	
	if len( ::faActivities ) > 0
		::faActivities := ASort( ::faActivities,,, { |x,y| x[ 1 ] < y[ 1 ] } )
	endIf

	dbCloseArea()
	
   // localiza todas as conexoes que a atividade esta conectada (DE)...
	cQuery := "select * from " + RetSqlName("IP9")
	cQuery += " where IP9_FILIAL = '" + xFilial("IP9") + "'"
	cQuery += " and IP9_PROC = '" + ::getProcModel():getID() + "'"
	cQuery += " and IP9_VRPROC = '" + ::getProcModel():getVersion() + "'"
	cQuery += " and IP9_ATIVID <> '" + ::getID() + "'"
	cQuery += " and IP9_PARA = '" + ::getID() + "'"
	cQuery += " and D_E_L_E_T_ = ''"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasIP9, .F., .T. )
	dbSelectArea( cAliasIP9 )
	dbGotop()
	
	::faFromActivities := {}

	while !( eof() )
		AAdd( ::faFromActivities, { (cAliasIP9)->IP9_COND, (cAliasIP9)->IP9_ATIVID } )
		dbSkip()
	endDo
	
	dbCloseArea()

	::chkStatusMode(,.t.)
	::foShape := TBPMShape( self, cShapeID )
	
return

/***
*	METODO execute(): Método de execucao da atividade
*	Parametros: 
*		(STRING)cSequence: Parametro opcional.
*						   Executa uma atividade gerada para uma determinada sequencia especifica.
*						   O valor padrao é determinada pela ultima sequencia válida no IPA.
*	Retorno: LOGICO
*		retorna .T. se a execucao ocorreu com sucesso. .F. se ocorrer alguma falha na execucao.
***/	
method execute( cSequence ) Class TBPMActivity
	local lResult
	local lFinish
	local cQuery
	local cFindKey
	local cAliasIPA

	// verifica se a atividade esta de acordo com as validações, entre elas se o usuario corrente é o responsavel.		
	if !( ::prepareExec( cSequence ) )
		return if( ::getProcess():isWeb(), ::getProcess():getMsgError(), NIL )
	endIf

	lResult := ::getShape():execute()
		
	if ::getProcess():isWeb()
	
		if ::getProcess():isWebPost()
			::getProcess():setCurUserID( WFCodUser( SubStr( "Admin", 7, 15 ) ) )
			::getProcess():callProcEvent( BPM_ACTIVITY_ONEXIT, self )
		else
			return lResult
		endIf
		
	endIf
			                        	
	if ( valtype( lResult ) == "L" )
		::getProcess():callProcEvent( BPM_ACTIVITY_ONEXIT, self )

		// executa as proximas atividades. Se nao houver, finaliza o processo.
		if ( ::execNextActivity( lResult ) == NIL )
			cQuery := "select * from " + RetSQLName("IPA")
			cQuery += " where IPA_FILIAL = '" + xFilial( "IPA" ) + "'"
			cQuery += " and IPA_PROC = '" + ::getProcModel():getID() + "'"
			cQuery += " and IPA_VRPROC = '" + ::getProcModel():getVersion() + "'"
			cQuery += " and IPA_DATAF = '" + space(8) + "'"
			cQuery += " and IPA_HORAF = '" + space(5) + "'"
			cQuery += " and IPA_ID = '" + ::getProcess():getID() + "'"
			cQuery += " and D_E_L_E_T_ = ''"
			cQuery := ChangeQuery( cQuery )
			
			cAliasIPA := GetNextAlias()

			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasIPA, .F., .T. )
			dbSelectArea( cAliasIPA )
			lFinish := ( ( eof() .and. bof() ) )
			dbCloseArea()
			
			if ( lFinish )
				::getProcess():finish()
				
				dbSelectArea( "IPA" )
				dbSetOrder( 3 )
				
				cFindKey := xFilial( "IPA" )
				cFindKey += ::getProcess():getID()

				if dbSeek( cFindKey )
		    		StartJob( "WFLauncher",	GetEnvServer(), .f.,;
		    			{ "BPMJobActivity", { cEmpAnt, cFilAnt, IPA->IPA_ATIVID, IPA->IPA_SEQ, IPA->IPA_ID } } )
				endIf
				
			endIf
			
		endIf		
		
	endIf
		
return .t.

/***
*	METODO prepareExec(): Lê e atribui o status da atividade a partir do log da rastreabilidade e 
*		verifica a partir de validaçoes se a atividade esta apta ser executada no momento.
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method prepareExec( cSequence ) Class TBPMActivity
	local n
	local aPosto
	local cPosto
	local cQuery
	local cAliasIP
	local cConnections := ""
	local cSeq
	local cSeqParent
	local lSendMailLink
	
	for n := 1 to len( ::faFromActivities	)

		if !( empty( cConnections ) )
			cConnections += ","
		endIf
		
		cConnections += "'" + ::faFromActivities[ n,2 ] + "'"
	next
	
	if !( empty( cConnections ) )
		cQuery := "select * from " + RetSQLName("IP5")
		cQuery += " where IP5_FILIAL = '" + xFilial( "IP5" ) + "'"
		cQuery += " and IP5_PROC = '" + ::getProcModel():getID() + "'"
		cQuery += " and IP5_VRPROC = '" + ::getProcModel():getVersion() + "'"
		cQuery += " and IP5_SHAPE = '" + BPM_SHAPE_TIMEOUT + "'"
		cQuery += " and IP5_ATIVID in (" + cConnections + ")"
		cQuery += " and D_E_L_E_T_= ''"
		cQuery := ChangeQuery( cQuery )

		cAliasIP := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasIP, .F., .T. )
		dbSelectArea( cAliasIP )
		cQuery := ""

		if !( ( eof() .and. bof() ) )
			cQuery := "select * from " + RetSQLName("IPA")
			cQuery += " where IPA_FILIAL = '" + xFilial( "IPA" ) + "'"
			cQuery += " and IPA_PROC = '" + ::getProcModel():getID() + "'"
			cQuery += " and IPA_VRPROC = '" + ::getProcModel():getVersion() + "'"
			cQuery += " and IPA_ATIVID = '" + (cAliasIP)->IP5_ATIVID + "'"
			cQuery += " and IPA_DATAF = '" + space(8) + "'"
			cQuery += " and IPA_HORAF = '" + space(5) + "'"
			cQuery += " and IPA_ID = '" + ::getProcess():getID() + "'"
			cQuery += " and D_E_L_E_T_ = ''"
			cQuery := ChangeQuery( cQuery )
		endIf

		dbCloseArea()
		
		if !( empty( cQuery ) )
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasIP, .F., .T. )
			dbSelectArea( cAliasIP )
			
			if ( ( eof() .and. bof() ) )
				return .f.
			endIf
					
		endIf
		
	endIf	

	// verifica o status da atividade no log de rastreabilidade...
	if !( ::chkStatusMode( cSequence ) ) .or. ( ::flEnded )
		return .f.
	endIf

	// valida se o processo atual nao se encontra bloqueado, finalizado ou cancelado.
	if !( ::isValid() )
		return .f.
	endIf
	
	// caso nao tenha sido inicializado (primeira vez), é gerado uma pendencia.
	if !( ::flStarted ) .and. ( ::fdDateI == CtoD( "/" ) ) .and. empty( ::fcTimeI )
		lSendMailLink := ::getShape():getProperty( "ENVIARLINK" )
		lSendMailLink := if( lSendMailLink == nil, .f., lSendMailLink )
		::getProcess():callProcEvent( BPM_ACTIVITY_ONCREATE, self )
		cPosto := ::getShape():getProperty( "RESPONSAVEL" )
		aPosto := WFTokenChar( cPosto )
	
		if len( aPosto ) > 0
		
			// cria uma nova pendencia no IPA.
			// Só cria a tarefa para o administrador caso haja mais de um usuário responsável pela tarefa 
			If len( aPosto ) > 1
				::addTrackLog( MsDate(), left( Time(),5 ),,,"", "" )
			EndIf
			
			::getShape():addSchedJob()
									
		   	cSeq := ::fcSeq
			cSeqParent := ::fcSeqParent
	
			// cria uma nova pendencia no IPA para cada participante e indica a sequencia pai
			for n := 1 to len( aPosto )  
			
				//Cria sequencia para as atividades filhas caso haja mais de um responsável
				if ( len( aPosto ) > 1 ) 
					::fcSeq := strzero( val( cSeq ) + n, 3 )
				EndIf 
				
				//Caso a atividade tenha apenas um responsável não será considerado o IPA_SEQPAI na gravação do log
				::addTrackLog( MsDate(), left( Time(),5 ),,,"", aPosto[ n ], if( len( aPosto ) > 1, cSeq, "" ) )
	
				if ( lSendMailLink ) .and. !( empty( ::getShape():getFormID() ) )
					::sendMailLink( aPosto[ n ] )
				endIf
				
			next
			
			//Caso a atividade não tenha pai (cSeq == "000"), a sequencia na tabela IPA é a definida por ::fcSeq 
			::fcSeq := if( cSeq == "000", ::fcSeq , cSeq)
 		       		
			::fcSeqParent := cSeqParent
			
			if !( empty( ::getShape():getFormID() ) )
			
				if ( nPos := AScan( aPosto, ::getShape():getFormID() ) ) > 0
					cPosto := aPosto[ nPos ]
				endIf
				
			endIf
			
		else
			// cria uma nova pendencia no IPA.
			::addTrackLog( MsDate(), left( Time(),5 ),,,"", "" )
//			::getShape():addSchedJob()
		endIf

		::getShape():prepForm()
	else
		cPosto := ::getShape():getProperty( "RESPONSAVEL" )
	endIf

	// Verifica se o usuario atual faz parte do posto que a atividade exige...
	if !( empty( cPosto ) ) .and. !( cPosto == ::getProcess():getCurUserID() )
		return .f.
	endIf

return .t.

/***
*	METODO execNextActivity(): Executa a proxima atividade.
*	Parametros: 
*		(LOGIC)lNext: Identificador da proxima atividade a ser executada, baseado no campo IP9_COND
*	Retorno:
*		(OBJECT): atividade no qual foi executado. Se nao houver, o valor retornado sera NIL.
***/	
method execNextActivity( lNextActivity ) Class TBPMActivity
	local n
	local nPos
	local oActivity := NIL
	
	default lNextActivity := .t.

	// executa as atividades que NAO PERTENCEM ao usuario atual. Desta forma, será criado
	// registros de pendencia para cada posto associado à atividade.
	for n := 1 to len( ::faActivities )
	
		if ( ::faActivities[ n,1 ] == if( lNextActivity, "T", "F" ) )
			if ( nPos := AScan( ::getActivities():getObjects(), { |a| a:getId() == ::faActivities[ n,2 ] } ) ) > 0
				oActivity := ::getActivities():getObjects()[ nPos ]

				if !( oActivity:getProperty( "RESPONSAVEL" ) == ::getProcess():getCurUserID() )			
					oActivity:Execute()									
				endIf
				
			endIf
		endIf
	next
	
	// executa as atividades que PERTENCEM ao usuario atual.
	for n := 1 to len( ::faActivities )
	
		if ( ::faActivities[ n,1 ] == if( lNextActivity, "T", "F" ) )
			if ( nPos := AScan( ::getActivities():getObjects(), { |a| a:getId() == ::faActivities[ n,2 ] } ) ) > 0
				oActivity := ::getActivities():getObjects()[ nPos ]			
				
				if ( oActivity:getProperty( "RESPONSAVEL" ) == ::getProcess():getCurUserID() )
					oActivity:Execute()             
			   	endIf
			   					
			endIf
		endIf		
	next

return oActivity

/***
*	METODO setStatusMode(): Lê e atribui o status da atividade a partir do log da rastreabilidade.
*	Parametros: Nenhum
*	Retorno: LOGIC
***/	
method chkStatusMode( cSequence, lGetLastSeq ) Class TBPMActivity
	local cQuery
	local cAliasIPA
		
	::fcSeq		  := "000"
	::fcUserID	  := ""
	::fdDateI	  := CToD( "/" )
	::fcTimeI	  := ""
	::fdDateF	  := CToD( "/" )
	::fcTimeF	  := ""
	::flEnded	  := .t.
	::fcSubProcID := ""
	::fcSeqParent := ""
	::fcResult	  := ""
	
	default lGetLastSeq := .f.

	if ( ::getProcess():getID() == Nil )
		return .f.
	endIf
	
	cAliasIPA := GetNextAlias()

	cQuery := "select * from " + RetSqlName("IPA")
	cQuery += " where IPA_FILIAL = '" + xFilial("IPA") + "'"
	cQuery += " and IPA_PROC = '" + ::getProcModel():getID() + "'"
	cQuery += " and IPA_VRPROC = '" + ::getProcModel():getVersion() + "'"
	cQuery += " and IPA_ATIVID = '" + ::getId() + "'"
	cQuery += " and IPA_ID = '" + ::getProcess():getID() + "'"

	if ( cSequence == NIL )
		cQuery += " and IPA_SEQPAI = '" + CriaVar( "IPA_SEQPAI" ) + "'"
	else
		cQuery += " and IPA_SEQ = '" + cSequence + "'"
	endIf
	
	cQuery += " and D_E_L_E_T_ = ''"
	cQuery := ChangeQuery( cQuery )
		
	cAliasIPA := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIPA, .F., .T. )
	TCSetField(cAliasIPA,"IPA_DATAI","D",8,0)
	TCSetField(cAliasIPA,"IPA_DATAF","D",8,0)
	dbSelectArea( cAliasIPA )
	
	while !( eof() )
		::flStarted	  := .t.
		::fcUserID	  := (cAliasIPA)->IPA_CODUSU
		
		if !empty( (cAliasIPA)->IPA_SEQPAI )
			::setProperty( "RESPONSAVEL", (cAliasIPA)->IPA_POSTO )
		endIf
		
		::fdDateI	  := (cAliasIPA)->IPA_DATAI
		::fcTimeI	  := (cAliasIPA)->IPA_HORAI
		::fdDateF	  := (cAliasIPA)->IPA_DATAF
		::fcTimeF	  := (cAliasIPA)->IPA_HORAF	
		::fcSubProcID := (cAliasIPA)->IPA_SUBID
		::fcSeqParent := (cAliasIPA)->IPA_SEQPAI
		::fcDocKey	  := (cAliasIPA)->IPA_KEY
		::fcSeq		  := if( ::flStarted, (cAliasIPA)->IPA_SEQ, "001" )
		::fcResult 	  := (cAliasIPA)->IPA_RESULT
		
		dbSkip()
	endDo

	::flEnded := ( !( ::fdDateF == CToD( "/" ) ) .and. !empty( ::fcTimeF ) )
	  
	if ( ::flEnded ) .and. ( cSequence == NIL ) .and. !( lGetLastSeq )
         
 		//Verifica quantas conexões chegam a um determinado shape.  
	    if Len(::faFromActivities) > 1
	        //Havendo mais de uma conexão, seta a propriedade responsável com o ID do primeiro usuário que a executou. 
	    	::getShape():setProperty( "RESPONSAVEL", ::fcUserID ) 	              
       	EndIf
  	  	
		::flEnded     := .f.
		::flStarted   := .f.
		::fcSeq       := strzero( val( ::fcSeq ) + 1, 3 )
		::fcUserID	  := ""
		::fdDateI	  := CToD( "/" )
		::fcTimeI	  := ""
		::fdDateF	  := CToD( "/" )
		::fcTimeF	  := ""
		::fcSubProcID := ""
		::fcSeqParent := ""
		::fcResult	  := ""
		
	endIf
	
	dbCloseArea()		

return .t.

/***
*	METODO delSchedJob(): Apaga a tarefa agendada no scheduler
*	Parametros: Nenhum
*	Retorno: NIL
***/	     

method delSchedJob() Class TBPMActivity
return ::getProcess():delSchedJob( ::getID() )

/***
*	METODO addSchedJob(): Apaga a tarefa agendada no scheduler
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method addSchedJob( nDays, nHours, nMinutes ) Class TBPMActivity
return ::getProcess():addSchedJob( ::getID(), ::getSequence(), nDays, nHours, nMinutes )

/***
*	METODO finishAll(): Força finalizacao da atividade, incluido as atividades filhas se houver.
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method finishAll() Class TBPMActivity
	local cAliasIPA
	local cQuery
	local lResult := .f.
	
	// verificando se há tarefas filhas pendentes
	cAliasIPA := GetNextAlias()
	cQuery := "select * from " 			+ RetSqlName("IPA") 
	cQuery += " where IPA_FILIAL = '"	+ xFilial("IPA") + "'"
	cQuery += " and IPA_PROC = '"			+ ::getProcModel():getID() + "'"
	cQuery += " and IPA_VRPROC = '"		+ ::getProcModel():getVersion() + "'"
	cQuery += " and IPA_ATIVID = '"		+ ::getID() + "'"
	cQuery += " and IPA_ID = '"			+ ::getProcess():getID() + "'"
	cQuery += " and IPA_SEQPAI <> '"		+ space( 3 ) + "'"
	cQuery += " and IPA_DATAF = '"		+ space( 8 ) + "'"
	cQuery += " and IPA_HORAF = '"		+ space( 5 ) + "'"
	cQuery += " and D_E_L_E_T_ = ''"
	cQuery := ChangeQuery( cQuery )

	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIPA, .F., .T. )
	dbSelectArea( cAliasIPA )
	
	tcSetField( cAliasIPA, "IPA_DATAI", "D", 8, 0)
	tcSetField( cAliasIPA, "IPA_DATAF", "D", 8, 0)

	dbGotop()
	
   if !( eof() )
		lResult := .t.

		while !( eof() )
			// se existir, será finalizada.
			::getProcess():addTrackLog( self, IPA_SEQ, IPA_DATAI, IPA_HORAI, MsDate(), Left( Time(),5 ), ::getProcess():getCurUserID(), IPA_POSTO, IPA_SEQPAI, IPA_RESULT )
			dbSelectArea( cAliasIPA )
			dbSkip()
		endDo
		
	endIf
	
	dbCloseArea()
			
	// finaliza a pendencia atual no IPA.
	::addTrackLog( ,, MsDate(), Left( Time(),5 ), ::getProperty( "RESPONSAVEL" ) )

return lResult

/***
*	METODO addTrackLog(): Cria ou finaliza uma pendencia de tarefa na tabela IPA (rastreabilidade)
*	Parametros:
*		(DATE)dDateI: Data inicial.
*		(STRING)cTimeI: Hora inicial
*		(DATE)dDateF: Data final
*		(STRING)cTimeF: Hora final
*		(STRING)cUserID: Codigo (ID) do usuario corrente
*		(STRING)cPosto: Codigo (ID) do usuario responsavel pela tarefa
*		(STRING)cSeqParent: Codigo sequencial (pai) que gerou a nova sub-tarefa.
*		(STRING)cResult: Resultado da operacao
*	Retorno: NIL
***/	
method addTrackLog( dDateI, cTimeI, dDateF, cTimeF, cUserID, cPosto, cSeqParent, cResult ) Class TBPMActivity
		
	::fdDateI     := if( dDateI     == NIL, ::fdDateI,  dDateI  )
	::fcTimeI     := if( cTimeI     == NIL, ::fcTimeI,  cTimeI  )
	::fdDateF     := if( dDateF     == NIL, ::fdDateF,  dDateF  )
	::fcTimeF     := if( cTimeF     == NIL, ::fcTimeF,  cTimeF  )
	::fcUserID	  := if( cUserID    == NIL, ::getProcess():getCurUserID(), cUserID )
	::fcSeqParent := if( cSeqParent == NIL, ::fcSeqParent, cSeqParent )
	::fcResult	  := if( cResult    == NIL, ::fcResult, cResult )

	// cria/atualiza pendencia no IPA.
	::getProcess():addTrackLog( self, @::fcSeq, ::fdDateI, ::fcTimeI, ::fdDateF, ::fcTimeF, ::fcUserID, cPosto, ::fcSeqParent, ::fcResult )

return 

/***
*	METODO sendMailLink(): Envia link para acesso ao formulario
*	Parametros:
*		(STRING)cUserID: Codigo do usuario protheus
*	Retorno:
*     LOGICO
***/	
method sendMailLink( cUserID ) Class TBPMActivity
	local cURL
	local cBody
	local cTitle
	local cUserName
	local cUserMail 
	local cFindKey
	local cMailBox := WFGetMV( "MV_WFMLBOX", "" )
	
	default cUserID := ""

	if empty( cMailBox )
		return .f.
	endIf
	
	PswOrder(1)

	If !( PswSeek( cUserID ) )
		return .f.
	endIf
	
	if empty( cUserMail := allTrim( PswRet()[1][14] ) )
		return .f.
	endIf

  	cUserName := PswRet()[1][4]
     	
  	cURL := allTrim( WFGetMV( "MV_WFBRWSR", "http://127.0.0.1/" ) )
  	cURL := if ( empty( cURL ), "http://127.0.0.1/", strTran( cURL, "\", "/" ) )
 	cURL += if ( right( cURL, 1 ) == "/", "", "/" )
  	cURL := if ( left( lower( cURL ), 7 ) == "http://", "", "http://" ) + cURL
  	cURL += "sigabpm.apw?activity="
  	cURL += ::getProcModel():getID()
  	cURL += ::getProcModel():getVersion()
  	cURL += ::getID()
  	cURL += ::getProcess():getID()
  	cURL += ::getSequence()
  	cURL += cUserID
     	
	IPB->( dbSetOrder(1) )
	cFindKey := xFilial( "IPB" )
	cFindKey += ::getShape():getFormID()

	if IPB->( dbSeek( cFindKey ) )
     	cTitle := allTrim( IPB->IPB_DESCR )
 	else
     	cTitle := "sem título"
 	endIf
 			
	cBody := '<html>'
	cBody += '<head>'
	cBody += '<title>'
	cBody := cTitle
	cBody += '</title>'
	cBody += '<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">'
	cBody += '</head>'
	cBody += '<body bgcolor="#FFFFFF" bgproperties="fixed" >'
	cBody += '<form name="formlink">'
	cBody += '<p>&nbsp;</p><p>&nbsp;</p>'
	cBody += '<p>'
	cBody += 'Caro(a)'
	cBody += cUserName
	cBody += '</p><p>'
	cBody += "Favor queira acessar o"
	cBody += " <a href=" + cURL
	cBody += " title=" + cTitle
	cBody += ">"
	cBody += "processo"
	cBody += "</a>"
	cBody += '</p>'
	cBody += '</form>'
	cBody += '</body>'
	cBody += '</html>'
	
	WFNewMsg( cMailBox, cUserMail, , , cTitle, cBody )
	WFSendMail( { cEmpAnt, cFilAnt } )
	
return .t.

/****************************
** P R O P R I E D A D E S **
*****************************/

/***
*	PROPRIEDADE getId(): Obtem o codigo da atividade (IP5_ATIVID).
*	Parametros: Nenhum
*	Retorno: (STRING)
***/	
method getId() Class TBPMActivity
return ::fcID

/***
*	PROPRIEDADE getDocKey(): Obtem o documento chave da atividade
*	Parametros: Nenhum
*	Retorno: (STRING)
***/	
method getDocKey() Class TBPMActivity
return ::fcDocKey

/***
*	PROPRIEDADE setDocKey(): Define o documento chave da atividade
*	Parametros: 
*   (STRING)cDocKey: Chave do documento
*	Retorno: NIL
***/	
method setDocKey( cDocKey ) Class TBPMActivity
	default cDocKey := ""
	::fcDocKey := cDocKey
return nil

/***
*	PROPRIEDADE getSequence(): Obtem a sequencia da ultima execucao.
*	Parametros: Nenhum
*	Retorno: (STRING)
***/	
method getSequence() Class TBPMActivity
return ::fcSeq

/***
*	PROPRIEDADE getSeqParent(): Obtem a sequencia Pai (quem originou a tarefa)
*	Parametros: Nenhum
*	Retorno: (STRING)
***/	
method getSeqParent() Class TBPMActivity
return ::fcSeqParent

/***
*	PROPRIEDADE getShape(): Obtem o objecto da classe TBPMShape associado a atividade
*	Parametros: Nenhum
*	Retorno: (OBJECT)
***/	
method getShape() Class TBPMActivity
return ::foShape

/***
*	PROPRIEDADE getForm(): Obtem o objecto da classe TBPMForm associado a atividade
*	Parametros: Nenhum
*	Retorno: (OBJECT)
***/	
method getForm() Class TBPMActivity
return ::getShape():getForm()

/***
*	PROPRIEDADE getProcModel(): Obtem o objeto Modelo de Processo (TBPMProcModel)
*	Parametros: Nenhum
*	Retorno: (OBJECT)
***/	
method getProcModel() Class TBPMActivity
return ::foActivities:getProcModel()

/***
*	PROPRIEDADE getEngine(): Obtem o objeto engine (TBPMEngine).
*	Parametros: Nenhum
*	Retorno: (OBJECT)
***/	
method getEngine() Class TBPMActivity
return ::getProcModel():getEngine()

/***
*	PROPRIEDADE getProcess(): Obtem o objeto Process (TBPMProcess).
*	Parametros: Nenhum
*	Retorno: (OBJECT)
***/	
method getProcess() Class TBPMActivity
return ::getProcModel():getProcess()

/***
*	PROPRIEDADE getActivities(): Obtem o objeto Activities (TBPMAcitivities).
*	Parametros: Nenhum
*	Retorno: (OBJECT)
***/	
method getActivities() Class TBPMActivity
return ::foActivities

/***
*	METODO setProperty(): Define os valores nas propriedades
*	Parametros:
*		(STRING)cProperty: Nome da propriedade
*		(STRING)uValue: Valor da propriedade
*	Retorno: NIL
***/	
method setProperty( cProperty, uValue ) Class TBPMActivity
return ::getShape():setProperty( cProperty, uValue )

/***
*	METODO setTaskMode(): Define o modo da tarefa
*	Parametros:
*		(STRING)lMode:
*			True: Tarefa recem criada
*			False: Tarefa criada anteriormente.
*	Retorno: NIL
***/	
method setTaskMode( lMode ) Class TBPMActivity
	default lMode := .f.
	::flTaskMode := lMode
return 

/***
*	METODO getTaskMode(): Obtem o modo da tarefa
*	Parametros: Nenhum
*	Retorno:
*		(LOGICO) Modo de criacao da tarefa
***/	
method getTaskMode() Class TBPMActivity
return ::flTaskMode

/***
*	METODO getProperty(): Obtem os valores nas propriedades
*	Parametros:
*		(STRING)cProperty: Nome da propriedade
*	Retorno: (STRING, DATE, NUMERIC, LOGIC e NIL )
***/	
method getProperty( cProperty ) Class TBPMActivity
return ::getShape():getProperty( cProperty )

/***
*	METODO getProperty(): Obtem os valores nas propriedades
*	Parametros:
*		(STRING)cProperty: Nome da propriedade
*	Retorno: (STRING, DATE, NUMERIC, LOGIC e NIL )
***/	
method getResult() Class TBPMActivity
	local cQuery
	local cAliasIPA
	local cResp := ::getShape():getProperty( "RESPONSAVEL" )
	local uResult := ::fcResult
		
	if ( cResp == nil ) .or. !empty( ::getSeqParent() )
		return uResult
	endIf
	
	// verificando se há tarefas filhas pendentes
	cAliasIPA := GetNextAlias()
	cQuery := "select * from " 			+ RetSqlName("IPA") 
	cQuery += " where IPA_FILIAL = '"	+ xFilial("IPA") + "'"
	cQuery += " and IPA_PROC = '"			+ ::getProcModel():getID() + "'"
	cQuery += " and IPA_VRPROC = '"		+ ::getProcModel():getVersion() + "'"
	cQuery += " and IPA_ATIVID = '"		+ ::getID() + "'"
	cQuery += " and IPA_ID = '"			+ ::getProcess():getID() + "'"
	cQuery += " and IPA_SEQPAI <> '"		+ space( 3 ) + "'"
	cQuery += " and D_E_L_E_T_ = ''"
	cQuery := ChangeQuery( cQuery )

	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIPA, .F., .T. )
	dbSelectArea( cAliasIPA )
	
	tcSetField( cAliasIPA, "IPA_DATAI", "D", 8, 0)
	tcSetField( cAliasIPA, "IPA_DATAF", "D", 8, 0)

	dbGotop()
	
	if !( eof() )
		uResult := {}
	
		while !( eof() )
			aadd( uResult, { IPA_RESULT, IPA_POSTO, IPA_CODUSU }  )
			dbSkip()
		endDo
		
	endIf
		
	dbCloseArea()

return uResult

/***
*	METODO getProperty(): Obtem os valores nas propriedades
*	Parametros:
*		(STRING)cProperty: Nome da propriedade
*	Retorno: (STRING, DATE, NUMERIC, LOGIC e NIL )
***/	
method setResult( cResult ) Class TBPMActivity
	::fcResult := cResult	
return nil

/***
*	PROPRIEDADE getSubProcID(): Obtem o ID do Sub-Processo (TBPMProcess)
*	Parametros: Nenhum
*	Retorno: (OBJECT)
***/	
method getSubProcID() Class TBPMActivity
return ::fcSubProcID

/***
*	PROPRIEDADE isFinished(): Verifica se o processo esta FINALIZADO
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method isFinished() Class TBPMActivity
return ::flEnded

/***
*	PROPRIEDADE isStarted(): Verifica se o processo esta FINALIZADO
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method isStarted() Class TBPMActivity
return ::flStarted

/***
*	PROPRIEDADE isValid(): Verifica se a atividade podera ser executada
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method isValid() Class TBPMActivity
	local lResult := .f.
	
	if ( ::getProcess():getID() == Nil )
		return lResult
	endIf

	if ( ::getProcess():isCanceled() )
		return lResult
	endIf
	
	if ( ::getProcess():isLocked() )
		return lResult
	endIf

	if ( ::getProcess():isFinished() )
		return lResult
	endIf
	
return !( ::isFinished() )
                                      

