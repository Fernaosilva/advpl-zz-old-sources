#include "protheus.ch"
#include "bpmdefs.ch"
#include "bpmevents.ch"

/***
*	FUNCAO BPMJobProcess(): Job que iniciará o processo atraves do scheduler (agenda).
*	Parametros:
*		aParams: ARRAY
*			aParams[1]: Codigo da Empresa
*			aParams[2]: Codigo da Filial
*			aParams[3]: Modelo do processo
*			aParams[4]: Versao do Modelo
*			aParams[5]: ID do Processo (somente para processos iniciados anteriormente)
*			aParams[6]: Chave de pesquisa IPA para assinalar o campo IPA_SUBID com o ID do processo pai.
*	Retorno: (Nenhum)
***/	
Function BPMJobProcess( aParams )
	local oBPM
	local oProcess
	
	default aParams := {}
	
	if len( aParams ) == 0 .or. !( valtype( aParams ) == "A" )
		return
	endIf
	
	while len( aParams ) < 6
		ASize( aParams, len( aParams ) + 1 )
	endDo
	
	WFPrepEnv( aParams[ 1 ], aParams[ 2 ], "BPMJobProcess" )

	oBPM := TBPM()
	
	if aParams[ 5 ] == NIL
		oProcess := oBPM:newProcess( aParams[ 3 ], aParams[ 4 ] )
	else
		oProcess := oBPM:getProcess( aParams[ 3 ], aParams[ 4 ],, aParams[ 5 ] )
	endIf		

	if !( aParams[ 6 ] == NIL )
		dbSelectArea( "IPA" )
		dbSetOrder( 1 )

		If IPA->( dbSeek( aParams[ 6 ] ) )
			RecLock( "IPA", .f. )
			IPA->IPA_SUBID := oProcess:getID()
			IPA->( MsUnLock() )
		endIf
				
	endIf

	oProcess:start()

return


/***
*	CLASSE TBPMProcess
*	Objetivo: esta classe é responsavel por gerenciar as atividades associadas ao fluxo de um processo.
***/	
Class TBPMProcess From TBIObject
	data foEngine
	data foProcModel
	data foDgViewer
	data fcID
	data fcProcessKey
	data foError
	data fcCurUserID
	data flWeb
	data flWebPost
	data fnLastError 
	data fcProcEvent
	
	method new( oEngine, cProcModelID, cVersion, cProcessID, cProcEvent ) CONSTRUCTOR
	method newProcess( oEngine, cProcModelID, cVersion, cProcessID, cProcEvent )
	method loadProcModel( cProcModelID, cVersion )
	method start( cActivityID, cSequence )
	method webStart( cActivityID, cSequence, aPostParms )
	method setProcKey( cKey )
	method setProcEvent( cProcEvent )
	method callProcEvent( nProcEvent, oActivity )
	method getProcEvent()
	method getProcKey()
	method getID()
	method getActivities()
	method getEngine() 
	method getProcModel()
	method getCurUserID()
	method getLastError()
	method getMsgError()
	method setLastError( nError )
	method setCurUserID( cUserID )
	method Cancel( cDescription )
	method Lock( lLock, cDescription )
	method Finish( cDescription )
	method isCanceled() 
	method isFinished() 
	method isLocked()
	method isWeb()
	method isWebPost()
	method makeID()
	method addTrackLog( cActivityID, cSequence, dDateI, cTimerI, dDateF, cTimerF, cUserID, cPosto, cSeqParent, cResult ) 
	method addSchedJob( cActivityID, cSequence, nDays, nHours, nMinutes )
	method delSchedJob( cActivityID )
endclass

/***
*	METODO new(): Metodo construtor da classe
*	Parametros:
*		oEngine: Objeto da classe TBPMEngine
*		cProcModelID: Codigo do Modelo do Processo
*		cVersion: Versao do Modelo do Processso
*		cID: ID do Processo
*	Retorno:
*		(OBJETO): Instance da classe TBPMProcess
***/	
method new( oEngine, cProcModelID, cVersion, cProcessID, cProcEvent ) Class TBPMProcess
	::newProcess( oEngine, cProcModelID, cVersion, cProcessID, cProcEvent )	
	::callProcEvent( BPM_PROCESS_ONCREATE )
return

/***
*	METODO process(): Inicializador de variaveis. É chamado automaticamente pelo metodo new().
*	Parametros:
*		oEngine: Objeto da classe TBPMEngine
*	Retorno: NIL		
***/	
method newProcess( oEngine, cProcModelID, cVersion, cProcessID, cProcEvent ) Class TBPMProcess
	local cFindKey

	::newObject()
	::foEngine := oEngine
	::flWeb := .f.
	::setLastError()

	if ( cProcModelID == nil ) .or. ( cVersion == nil ) .and. !( cProcessID == nil )
		cProcessID := lower( cProcessID )
		cFindKey := xFilial("IPK") + cProcessID
		IPK->( dbSetOrder( 3 ) )
			
		if IPK->( dbSeek( cFindKey ) )
			cProcModelID := IPK->IPK_PROC
			cVersion	 := IPK->IPK_VRPROC
		else
			cProcessID := nil
		endIf
		
	endIf
	
	::fcID := cProcessID
	::loadProcModel( cProcModelID, cVersion )
	::fcCurUserID := __cUserID	

	if ( ::getID() == nil )
		::fcID := ::makeID()
	endIf

	::setProcEvent( cProcEvent )

return

/***
*	METODO loadProcModel(): Inicializador de variaveis
*	Parametros:
*		cProcModelID: Codigo do Modelo do Processo
*		cVersion: Versão do Modelo do Processo
*	Retorno:
*		(OBJETO): Instance da classe TBPMProcModel
***/	
method loadProcModel( cProcModelID, cVersion ) Class TBPMProcess
	::foProcModel := TBPMProcModel():new( self, cProcModelID, cVersion )
return ::foProcModel

/***
*	METODO webStart(): Executa o processo
*	Parametros:
*		(STRING)cActivityID: Objeto da classe TBPMEngine
*		(STRING)cSequence: Codigo da sequencia da atividade
*		(ARRAY)aPostParams: Lista de campos obtidos pela acao "post" do formulario html
*	Retorno:
*		(LOGIC): (True) Indica se foi executado com sucesso.
***/	
method webStart( cActivityID, cSequence ) Class TBPMProcess
	
	if ( cActivityID == NIL ) .or. ( cSequence == NIL )
		return .f.
	endIf
	
	::flWeb := .t.
	::flWebPost := ( alltrim( lower( HttpHeadIn->Command ) ) == "post" )

return ::start( cActivityID, cSequence )

/***
*	METODO start(): Executa o processo
*	Parametros:
*		(STRING)cActivityID: Objeto da classe TBPMEngine
*		(STRING)cSequence: Codigo da sequencia da atividade
*	Retorno:
*		(LOGIC): (True) Indica se foi executado com sucesso.
***/	
method start( cActivityID, cSequence ) Class TBPMProcess
	local n
	local nPos
	local lReturn := .f.
	local cMsg
	local cQuery
	local cAliasIP9
	local oActivity
	local oActivities := ::getProcModel():getActivities()
	local aActivities := {}
	
	if ( cActivityID == NIL ) .and. ( cSequence == NIL )
		cAliasIP9 := GetNextAlias()
		cQuery := "select IP9_PARA"
		cQuery += " from " + RetSqlName("IP9") + " where"
		cQuery += " IP9_FILIAL = '" + xFilial("IP9") + "'"
		cQuery += " and IP9_PROC = '" + ::getProcModel():getID() + "'"
		cQuery += " and IP9_VRPROC = '" + ::getProcModel():getVersion() + "'"
		cQuery += " and IP9_ATIVID = '" + "000000" + "'"
		cQuery += " and D_E_L_E_T_ = ''"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIP9, .F., .T. )
		dbSelectArea( cAliasIP9 )
		dbGotop()
		
		while !( eof() )
			AAdd( aActivities, (cAliasIP9)->IP9_PARA )
			dbSkip()
		endDo
		
		dbCloseArea()
	else
		AAdd( aActivities, cActivityID )
	endIf		
	
	if ( len( aActivities ) == 0 )
		::setLastError( BPM_ERROR_NOACTIVITIES )
		return if( ::isWeb(), ::getMsgError(), lReturn )
	endIf

	if ( ::getID() == nil )
		::fcID := ::makeID()
	else
		cMsg := "Execução cancelada!. Este processo encontra-se"
		cMsg += " "
		
		do case
			case ::isLocked()
				return if( ::isWeb(), ::getMsgError(), lReturn )
			case ::isCanceled()
				return if( ::isWeb(), ::getMsgError(), lReturn )
			case ::isFinished()
				return if( ::isWeb(), ::getMsgError(), lReturn )
		endcase
					
	endIf

	cFindKey := xFilial("IPK")
	cFindKey += ::getID()

	IPK->( dbSetOrder( 3 ) )
	
	if IPK->( dbSeek( cFindKey ) )
	
		if ( IPK->IPK_CHAVE <> ::getProcKey() ) .and. !empty( ::getProcKey() )
			Reclock( "IPK", .f. )
			IPK->IPK_CHAVE	:= ::getProcKey()
			IPK->( MsUnLock() )
		endIf
			
	else
		Reclock( "IPK", .t. )
		IPK->IPK_FILIAL	:= xFilial("IPK")
		IPK->IPK_PROC		:= ::foProcModel:getID()
		IPK->IPK_VRPROC	:= ::foProcModel:getVersion()
		IPK->IPK_CHAVE		:= ::getProcKey()
		IPK->IPK_ID			:= ::getID()
		IPK->IPK_STATUS	:= "N"
		IPK->( MsUnLock() )
	endIf
	
	if ( cActivityID == NIL ) .and. ( cSequence == NIL )
		::callProcEvent( BPM_PROCESS_ONSTART )
		n := 1

		// executa as atividades que NAO PERTENCEREM ao usuario atual. Desta forma, será criado
		// registros de pendencia para cada posto associado à atividade.
		while ( n <= len( aActivities ) )
			
			if ( nPos := AScan( oActivities:getObjects(), { |a| a:getId() == aActivities[ n ] } ) ) > 0
				oActivity := oActivities:getObjects()[ nPos ]
			
				if !( oActivity:getProperty( "RESPONSAVEL" ) == ::getCurUserID() )
					oActivity:Execute()
					ADel( aActivities, n )
					ASize( aActivities, len( aActivities ) -1 )
					lReturn := .t.
					loop
				endIf

			endIf

			n++
		endDo
		
	endIf
		
	n := 1

	// executa as atividades que PERTENCEM ao usuario atual.
	while ( n <= len( aActivities ) )
		
		if ( nPos := AScan( oActivities:getObjects(), { |a| a:getId() == aActivities[ n ] } ) ) > 0
			oActivity := oActivities:getObjects()[ nPos ]
		
			if !( cActivityID == NIL ) .and. !( cSequence == NIL )
				oActivity:chkStatusMode( cSequence )
			endIf

			if ( oActivity:getProperty( "RESPONSAVEL" ) == ::getCurUserID() ) .or. ( oActivity:getProperty( "RESPONSAVEL" ) == NIL )
			
				if ::isWeb()
					return oActivity:execute( cSequence )
				else
					oActivity:execute( cSequence )
				endIf
				
				ADel( aActivities, n )
				ASize( aActivities, len( aActivities ) -1 )
				lReturn := .t.
				loop
			endIf

		endIf

		n++
	endDo

return if( ::isWeb(), ::getMsgError(), lReturn )

/***
*	METODO makeID(): Gera o ID sequencial (HEXADECIMAL) para uma instance de um processo
*	Parametros: NENHUM
*	Retorno:
*		(STRING): retorna o ID.
***/	
method makeID() Class TBPMProcess
	local nID := 1
	local cFindKey, cMV_BPMPRID := "MV_BPMPRID"

	cFindKey := xFilial("SX6")
	cFindKey += substr( cMV_BPMPRID, 1, 10 )
	
	dbSelectArea( "SX6" )
	
	if SX6->( dbSeek( cFindKey ) )

		while !Reclock( "SX6", .f. )
			Sleep(500)
		endDo

		nID := Val( SX6->( X6_CONTEUD ) )
		nID++
	else
	
		while !Reclock( "SX6", .t. )
			sleep(500)
		endDo
		
		SX6->X6_Fil     := xFilial( "SX6" )
		SX6->X6_Var     := cMV_BPMPRID
		SX6->X6_Tipo    := "N"
		SX6->X6_DESCRIC := "Geração de código sequencial de processos (SIGABPM)"
	endIf
	
	SX6->X6_CONTEUD := Str( nID, 10, 0 )
	MSUnlock( "SX6" )
	
return lower( int2Hex( nID,6 ) )

/***
*	METODO addTrackLog(): Gera ou baixa uma pendencia no IPA
*	Parametros:
*		(STRING)cActivityID: Codigo da atividade
*		(STRING)cSequence: Codigo da sequencia. Valor padrao é "000" caso nao informado.
*		(DATE)  dDateI: Data inicial. Data em que foi gerado a pendencia.
*		(STRING)cTimerI: Horario inicial. Hora em que foi gerado a pendencia.
*		(DATE)  dDateF: Data finial. Data em que foi finalizado a pendencia.
*		(STRING)cTimerF: Horario final. Hora em que foi finalizado a pendencia.
*		(STRING)cUserID: Codigo ID do usuario corrente que efetuou a finalizacao da tarefa
*		(STRING)cPosto: Codigo do posto ao qual deve pertencer o participante da tarefa.
*		(STRING)cSeqParent: Codigo sequencial (pai) que gerou a nova sub-tarefa.
*	Retorno:
*		(LOGICO): retorna .T. (true) se foi realizado com sucesso a gravacao das informacoes.
***/	
method addTrackLog( oActivity, cSequence, dDateI, cTimerI, dDateF, cTimerF, cUserID, cPosto, cSeqParent, cResult ) Class TBPMProcess
	local cFindKey
	local cAliasIPA
	local cQuery
	
	if ( ::getID() == nil ) .or. ( oActivity == Nil )
		return .f.
	endIf 

	default cSequence := "000", cUserID := ::getCurUserID(), cPosto := ""
	default dDateI := MsDate(), dDateF := MsDate()
	default cTimerI := Left( Time(),5 ), cTimerF := Left( Time(),5 )
	default cSeqParent := "", cResult := ""
		
	if ( cSequence == "000" )
		cAliasIPA := GetNextAlias()
		cQuery := "select IPA_SEQ"
		cQuery += " from " + RetSqlName("IPA") + " where"
		cQuery += " IPA_FILIAL = '" + xFilial("IPA") + "'"
		cQuery += " and IPA_PROC = '" + ::getProcModel():getID() + "'"
		cQuery += " and IPA_VRPROC = '" + ::getProcModel():getVersion() + "'"
		cQuery += " and IPA_ATIVID = '" + oActivity:getID() + "'"
		cQuery += " and IPA_ID = '" + ::getID() + "'"
		cQuery += " and D_E_L_E_T_ = ''"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIPA, .F., .T. )
		dbSelectArea( cAliasIPA )
		
		while !( eof() )
			cSequence := (cAliasIPA)->IPA_SEQ			
			dbSkip()
		endDo
		
		dbCloseArea()
		cSequence := StrZero( Val( cSequence ) + 1, 3, 0 )	
		RecLock( "IPA", .t. )
		oActivity:setTaskMode( .t. )
	else	
		cFindKey  := xFilial( "IPA" )
		cFindKey  += ::getProcModel():getID()
		cFindKey  += ::getProcModel():getVersion()
		cFindKey  += oActivity:getID()
		cFindKey  += ::getID()
		
		IPA->( dbSetOrder( 1 ) )
	
		if IPA->( dbSeek( cFindKey + cSequence ) )
			RecLock( "IPA", .f. )
			oActivity:setTaskMode( .f. )
		else
			RecLock( "IPA", .t. )
			oActivity:setTaskMode( .t. )
		endIf
		
	endIf

	IPA->IPA_FILIAL := xFilial( "IPA" )
	IPA->IPA_PROC	 := ::getProcModel():getID()
	IPA->IPA_VRPROC := ::getProcModel():getVersion()
	IPA->IPA_ATIVID := oActivity:getID()	
	IPA->IPA_KEY	 := ::getProcKey()
	IPA->IPA_ID		 := ::getID()
	IPA->IPA_SEQ	 := cSequence
	IPA->IPA_DATAI	 := dDateI
	IPA->IPA_HORAI	 := cTimerI
	IPA->IPA_DATAF	 := dDateF
	IPA->IPA_HORAF	 := cTimerF
	IPA->IPA_CODUSU := cUserID
	IPA->IPA_POSTO	 := cPosto
	IPA->IPA_SEQPAI := cSeqParent
	IPA->IPA_RESULT := cResult
	IPA->( MsUnLock() )	
return .t.        

/***
*	METODO addSchedJob(): Adiciona uma tarefa no scheduler
*	Parametros: 
*		nDays: Dias somado ao dia atual. 0 = dia atual.
*		nHours: Horas somado as horas atual
*		nMinutes: Minutos somado ao minuto atual
*	Retorno: LOGICO
***/	
method addSchedJob( cActivityID, cSequence, nDays, nHours, nMinutes ) Class TBPMProcess
	local cTime
	local dDate
	local oScheduler
	local aFields, aTasks
	local cAliasIPA
	local cQuery
	
	default nDays := 0, nHours := 0, nMinutes := 10

	if ( ::getID() == nil ) .or. ( cActivityID == Nil )
		return .f.
	end
	
	if ( cSequence == NIL )
		cSequence := "001"
		cAliasIPA := GetNextAlias()
		cQuery := "select IPA_SEQ"
		cQuery += " from " + RetSqlName("IPA") + " where"
		cQuery += " IPA_FILIAL = '" + xFilial("IPA") + "'"
		cQuery += " and IPA_PROC = '" + ::getProcModel():getID() + "'"
		cQuery += " and IPA_VRPROC = '" + ::getProcModel():getVersion() + "'"
		cQuery += " and IPA_ATIVID = '" + cActivityID + "'"
		cQuery += " and IPA_ID = '" + ::getID() + "'"
		cQuery += " and D_E_L_E_T_ = ''"
		cQuery := ChangeQuery( cQuery )

		dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIPA, .F., .T. )
		dbSelectArea( cAliasIPA )
		dbGoBottom()
		
		while !( eof() )
			cSequence := (cAliasIPA)->IPA_SEQ			
			dbSkip()
		endDo
		
		dbCloseArea()				
	endIf
	
	cTime		:= Left( Time(),5 )
	nHours	:= val( Left( cTime,2 ) ) + Min( nHours, 23 )
	nMinutes := val( Right( cTime,2 ) ) + Min( nMinutes, 59 )
	dDate		:= MsDate() + nDays

	while ( nMinutes > 59 )
		nHours++
		nMinutes := nMinutes - 60
	endDo
	
	while ( nHours > 23 )
		dDate++
		nHours := ( nHours - 24 )
	endDo
	
	cTime := strZero( nHours,2 ) + ":" + strZero( nMinutes,2 )
	
	aTasks := {}
	aFields := {}
	
	AAdd( aFields, { "XM_FILIAL", xFilial( "SXM" ) } )
	AAdd( aFields, { "XM_CODIGO", cActivityID + ::getID() } )
	AAdd( aFields, { "XM_NOME", cActivityID + ::getID() } )
	AAdd( aFields, { "XM_DESCR", "BPM - Executar Atividade..." } )
	AAdd( aFields, { "XM_TIPO", 4 } )
	AAdd( aFields, { "XM_DTINI", dDate } )
	AAdd( aFields, { "XM_HRINI", cTime } )
	AAdd( aFields, { "XM_DTFIM", dDate } )
	AAdd( aFields, { "XM_HRFIM", cTime } )
	AAdd( aFields, { "XM_INTERV", "00:00" } )
	AAdd( aFields, { "XM_SEMANA", "" } )
	AAdd( aFields, { "XM_MENSAL", "" } )
	AAdd( aFields, { "XM_DTPROX", dDate } )
	AAdd( aFields, { "XM_HRPROX", cTime } )
	AAdd( aFields, { "XM_AMBIENT", GetEnvServer() } )
	AAdd( aFields, { "XM_ACAO", "BPMJobActivity('" + cEmpAnt + "','" + cFilAnt + "','" + cActivityID + "','" + cSequence + "','" + ::getID() + "')" } )
	AAdd( aFields, { "XM_ATIVO", "T" } )
	AAdd( aFields, { "XM_TIMEOUT", "T" } )
	AAdd( aFields, { "XM_ID", "" } )
	AAdd( aFields, { "XM_NUMTENT", 0 } )
	AAdd( aFields, { "XM_TENTEXE", 0 } )

	AAdd( aTasks, aFields )

	oScheduler := TWFScheduler():new( { cEmpAnt, cFilAnt } )
	oScheduler:SaveTasks( aTasks )
			
return .t.

/***
*	METODO delSchedJob(): Apaga a tarefa agendada no scheduler
*	Parametros:
*		(STRING)cActivityID: ID da atividade
*	Retorno: (LOGIC): retorna se a operacao foi bem sucedida (true) ou nao(false).
***/	
method delSchedJob( cActivityID ) Class TBPMProcess
	local lResult := .f.
	
	if !( cActivityID == NIL )
		lResult := WFSchDelete( Upper( cActivityID + ::getID() ) )
	endIf
	
return lResult

/***
*	PROPRIEDADE getID(): Obtem o ID do processo corrente.
*	Parametros: Nenhum
*	Retorno: CARACTER
***/	
method getID() Class TBPMProcess
return ::fcID

/***
*	PROPRIEDADE getProcKey(): Obtem a chave de pesquisa do processo.
*	Parametros: Nenhum
*	Retorno: CARACTER
***/	
method getProcKey() Class TBPMProcess
return ::fcProcessKey

/***
*	PROPRIEDADE setProcKey(): Define a chave de pesquisa do processo.
*	Parametros:
*		(CARACTER)cKey: Conteudo da chave de pesquisa
*	Retorno: CARACTER
*		Retorna o mesmo valor informado pelo parametro cKey
***/	
method setProcKey( cKey ) Class TBPMProcess
	default cKey := ""
return ::fcProcessKey := cKey

/***
*	PROPRIEDADE setProcEvent(): Define o bloco de codigo para chamadas de eventos do processo.
*	Parametros:
*		(CODEBLOCK)bEvent: Bloco de codigo para chamada de função
*	Retorno: NIL
***/	
method setProcEvent( cProcEvent ) Class TBPMProcess
	local cFindKey
	
	default cProcEvent := ::getProcEvent()
	
	::fcProcEvent := cProcEvent

	cFindKey := xFilial("IPK")
	cFindKey += ::getID()

	IPK->( dbSetOrder( 3 ) )
	
	if IPK->( dbSeek( cFindKey ) )
		Reclock( "IPK", .f. )
	else
		Reclock( "IPK", .t. )
		IPK->IPK_FILIAL := xFilial("IPK")
		IPK->IPK_PROC	 := ::foProcModel:getID()
		IPK->IPK_VRPROC := ::foProcModel:getVersion()
		IPK->IPK_CHAVE	 := ::getProcKey()
		IPK->IPK_ID		 := ::getID()
		IPK->IPK_STATUS := "N"
	endIf

	IPK->IPK_EVENTO := cProcEvent
	IPK->( MsUnLock() )		
return nil

/***
*	PROPRIEDADE getProcEvent(): retorna o bloco de codigo para chamadas de eventos do processo.
*	Parametros (NENHUM):
*	Retorno: NIL
***/	
method getProcEvent() Class TBPMProcess
	local cFindKey
	
	if empty( ::fcProcEvent )
		cFindKey := xFilial("IPK")
		cFindKey += ::getID()
	
		IPK->( dbSetOrder( 3 ) )
		
		if IPK->( dbSeek( cFindKey ) )
			::fcProcEvent := alltrim( IPK->IPK_EVENTO )
		endIf
		
	endIf

return ::fcProcEvent

/***
*	PROPRIEDADE callProcEvent(): Executa o bloco de codigo para chamadas de eventos do processo.
*	Parametros (NENHUM):
*	Retorno: NIL
***/	
method callProcEvent( nProcEvent, oActivity ) Class TBPMProcess
	local nPos
	local cParams := ""
	local bProcEvent := ::getProcEvent()
	
	if ( nProcEvent == nil )
		return .f.
	endIf
		
	if !empty( bProcEvent )
	
		if ( nPos := At( "(", bProcEvent ) ) > 0
			cParams := SubStr( bProcEvent, nPos +1 )
			bProcEvent := Left( bProcEvent, nPos -1 )
		endIf
			
		if !( FindFunction( bProcEvent ) )
			return .f.
		endIf
			
		if ( nPos := Rat( ")", cParams ) ) > 0
		
			if nPos > 1
				cParams := Left( cParams, nPos -1 )
			else
				cParams := ""
			endIf
			
		endIf			
	
		cParams := "( " + if( empty( cParams ), "", cParams + ", " ) + "nProcEvent, oActivity )"
	
		bProcEvent := "{ | nProcEvent, oActivity | " + bProcEvent + cParams + " }"
		bProcEvent := &( bProcEvent )
			
		BEGIN SEQUENCE
			eval( bProcEvent, nProcEvent, oActivity )
		END SEQUENCE
		
	endIf
		
return .t.

/***
*	PROPRIEDADE getActivities(): Obtem o objeto da classe TBPMActivities
*	Parametros: Nenhum
*	Retorno:
*		(OBJETO): Retorna o objeto da classe TBPMActivities que contem a lista de atividades do Modelo de Processo.
***/	
method getActivities() Class TBPMProcess
return ::getProcModel():getActivities()

/***
*	PROPRIEDADE getCurUserID(): Obtem o codigo do usuario protheus corrente.
*	Parametros: Nenhum
*	Retorno:
*		STRING: ID do usuario protheus.
***/	
method getCurUserID() Class TBPMProcess
return ::fcCurUserID

/***
*	PROPRIEDADE setCurUserID( cUserID ): Define o codigo do usuario protheus corrente.
*	Parametros:
*		(STRING)cUserID: Codigo do usuario corrente.
*	Retorno:
*		STRING: ID do usuario.
***/	
method setCurUserID( cUserID ) Class TBPMProcess
	::fcCurUserID := cUserID
return ::fcCurUserID

/***
*	PROPRIEDADE getEngine(): Obtem o objeto engine.
*	Parametros: Nenhum
*	Retorno:
*		(OBJETO): Retorna o objeto da classe TBPMEngine que gerencia os processos.
***/	
method getEngine() Class TBPMProcess
return ::foEngine

/***
*	PROPRIEDADE getProcModel(): Obtem o objeto Modelo de Processo.
*	Parametros: Nenhum
*	Retorno:
*		(OBJETO): Retorna o objeto da classe TBPMProcModel utilizado pelo processo
***/	
method getProcModel() Class TBPMProcess
return ::foProcModel

/***
*	PROPRIEDADE Cancel(): Cancela o processo.
*	Parametros:
*		(CARACTER) cDescription: Descricao sobre o proposito do cancelamento.
*	Retorno:
*		(LOGICO): Sucesso(TRUE) ou Fracasso(FALSE) do cancelamento.
***/	
method cancel( cDescription ) Class TBPMProcess
	local cFindKey
	
	if ( ::getID() == nil )
		return .f.
	endIf
	
	if ::isCanceled()
		return .t.
	endIf
	
	default cDescription := "Cancelando processo..."
	
	cFindKey := xFilial("IPK")
	cFindKey += ::getID()

	IPK->( dbSetOrder( 3 ) )
	
	if IPK->( dbSeek( cFindKey ) )
		Reclock( "IPK", .f. )
	else
		Reclock( "IPK", .t. )
		IPK->IPK_FILIAL := xFilial("IPK")
		IPK->IPK_PROC	 := ::foProcModel:getID()
		IPK->IPK_VRPROC := ::foProcModel:getVersion()
		IPK->IPK_CHAVE	 := ::getProcKey()
		IPK->IPK_ID		 := ::getID()
	endIf

	IPK->IPK_STATUS := "C"
	IPK->( MsUnLock() )	
	
	Reclock( "IPL", .t. )
	IPL->IPL_FILIAL := xFilial("IPL")
	IPL->IPL_PROC	 := ::foProcModel:getID()
	IPL->IPL_VRPROC := ::foProcModel:getVersion()
	IPL->IPL_ID		 := ::getID()
	IPL->IPL_STATUS := "C"
	IPL->IPL_DESC	 := cDescription
	IPL->IPL_DATAI	 := MsDate()
	IPL->IPL_HORAI	 := Left( Time(),5 )
	IPL->IPL_DATAF	 := MsDate()
	IPL->IPL_HORAF	 := Left( Time(),5 )
	IPL->( MsUnLock() )
	
	::callProcEvent( BPM_PROCESS_ONCANCEL )
return .t.

/***
*	PROPRIEDADE Lock(): Bloquear/Desbloquear o processo
*	Parametros:
*		(LOGICO)lLock: bloquear(TRUE), Desbloquear(FALSE)
*	Retorno: LOGICO --> Estado atual
***/	
method lock( lLock, cDescription ) Class TBPMProcess
    local cFindKey
    
	default lLock := .t.

	// verifica se o processo foi iniciado anteriormente.	
	if ( ::getID() == nil )
		return .f.
	endIf

	// impede bloquear se o processo encontra-se Cancelado ou Finalizado.
	if ::isCanceled() .or. ::isFinished()
		return .f.
	endIf

	// impede bloquear novamente se o processo ja encontra-se bloqueado.	
	if ( lLock ) .and. ::isLocked()
		return .t.
	endIf 
	
	// impede desbloquear se o processo nao encontra-se bloqueado.
	if !( lLock ) .and. !::isLocked()
		return .f.
	endIf
	
	default cDescription := if( lLock, "Bloqueando temporariamente o processo...", "Desbloqueando o processo." )
		
	cFindKey := xFilial("IPK")
	cFindKey += ::getID()

	IPK->( dbSetOrder( 3 ) )
	
	if IPK->( dbSeek( cFindKey ) )
		Reclock( "IPK", .f. )
		cDescription	:= IPL->IPL_DESC
	else
		Reclock( "IPK", .t. )
		IPK->IPK_FILIAL := xFilial("IPK")
		IPK->IPK_PROC	 := ::foProcModel:getID()
		IPK->IPK_VRPROC := ::foProcModel:getVersion()
		IPK->IPK_CHAVE	 := ::getProcKey()
		IPK->IPK_ID		 := ::getID()
	endIf

	IPK->IPK_STATUS := if( lLock, "B", "N" )	// (B)loquear ou (N)ormal
	IPK->( MsUnLock() )	

	// Se for para (B)loquear
	if ( lLock )
		Reclock( "IPL", .t.  )
		IPL->IPL_FILIAL := xFilial("IPL")
		IPL->IPL_PROC	 := ::foProcModel:getID()
		IPL->IPL_VRPROC := ::foProcModel:getVersion()
		IPL->IPL_ID		 := ::getID()
		IPL->IPL_STATUS := "B"
		IPL->IPL_DESC	 := cDescription
		IPL->IPL_DATAI	 := MsDate()
		IPL->IPL_HORAI	 := Left( Time(),5 )	
		IPL->( MsUnLock() )		
	else
		cFindKey := xFilial("IPL")
		cFindKey += ::foProcModel:getID()
		cFindKey += ::foProcModel:getVersion()
		cFindKey += ::getID()
		cFindKey += "B"
	
		IPL->( dbSetOrder( 1 ) )
		IPL->( dbSeek( cFindKey ) )
		
		while !IPL->( Eof() ) .and. ;
			( IPL->IPL_FILIAL + IPL->IPL_PROC + IPL->IPL_VRPROC + IPL->IPL_ID + IPL->IPL_STATUS == cFindKey )
			
			if ( IPL->IPL_DATAF == CtoD("/") ) .and. ( IPL->IPL_HORAF == Space( 5 ) )
				Reclock( "IPL", .f.  )
				IPL->IPL_DESC	:= cDescription
				IPL->IPL_DATAF	:= MsDate()
				IPL->IPL_HORAF	:= Left( Time(),5 )
				IPL->( MsUnLock() )
			else
				IPL->( dbSkip() )			
			endIf
			
			exit
		endDo								
		
	endIf	

return .t.

/***
*	PROPRIEDADE Finish(): Finaliza o processo
*	Parametros: Nenhum
*	Retorno: LOGICO --> Estado atual
***/	
method finish( cDescription ) Class TBPMProcess
    local cFindKey
    
	// verifica se o processo foi iniciado anteriormente.	
	if ( ::getID() == nil )
		return .f.
	endIf

	// impede bloquear se o processo encontra-se Cancelado ou Finalizado.
	if ::isCanceled() .or. ::isFinished()
		return .t.
	endIf
	
	default cDescription := "Finalizando o processo..."
			
	cFindKey := xFilial("IPK")
	cFindKey += ::getID()

	IPK->( dbSetOrder( 3 ) )
	
	if IPK->( dbSeek( cFindKey ) )
		Reclock( "IPK", .f. )
	else
		Reclock( "IPK", .t. )
		IPK->IPK_FILIAL	:= xFilial("IPK")
		IPK->IPK_PROC	:= ::foProcModel:getID()
		IPK->IPK_VRPROC	:= ::foProcModel:getVersion()
		IPK->IPK_CHAVE	:= ::getProcKey()
		IPK->IPK_ID		:= ::getID()
	endIf

	IPK->IPK_STATUS := "F"	
	IPK->( MsUnLock() )	

	Reclock( "IPL", .t.  )
	IPL->IPL_FILIAL	:= xFilial("IPL")
	IPL->IPL_PROC	:= ::foProcModel:getID()
	IPL->IPL_VRPROC	:= ::foProcModel:getVersion()
	IPL->IPL_ID		:= ::getID()
	IPL->IPL_STATUS := "F"
	IPL->IPL_DESC	:= cDescription
	IPL->IPL_DATAI	:= MsDate()
	IPL->IPL_HORAI	:= Left( Time(),5 )	
	IPL->IPL_DATAF	:= MsDate()
	IPL->IPL_HORAF	:= Left( Time(),5 )	
	IPL->( MsUnLock() )		

return

/***
*	PROPRIEDADE isCanceled(): Verifica se o processo esta bloqueado
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method isCanceled() Class TBPMProcess
	local cFindKey
	
	if ( ::getID() == nil )
		return .f.
	endIf

	cFindKey  := xFilial( "IPK" )
	cFindKey  += ::getID()		    

	IPK->( dbSetOrder( 3 ) )
		
	if IPK->( dbSeek( cFindKey ) )
	
		if ( lResult := ( IPK->IPK_STATUS == "C" ) )
			::setLastError( BPM_ERROR_PROCCANCELED )
		endIf
		
	endIf
		
return lResult

/***
*	PROPRIEDADE isLocked(): Verifica se o processo esta bloqueado
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method isLocked() Class TBPMProcess
	local cFindKey
	local lResult := .f.
	
	if ( ::getID() == nil )
		return lResult
	endIf

	cFindKey  := xFilial( "IPK" )
	cFindKey  += ::getID()		    

	IPK->( dbSetOrder( 3 ) )

	if IPK->( dbSeek( cFindKey ) )
	
		if ( lResult := ( IPK->IPK_STATUS == "B" ) )
			::setLastError( BPM_ERROR_PROCLOCKED )
		endIf
		
	endIf
		
return lResult

/***
*	PROPRIEDADE isFinished(): Verifica se o processo esta finalizado. 
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method isFinished() Class TBPMProcess
	local cFindKey
	local lResult := .f.
	
	if ( ::getID() == nil )
		return lResult
	endIf

	cFindKey  := xFilial( "IPK" )
	cFindKey  += ::getID()		    

	IPK->( dbSetOrder( 3 ) )
		
	if IPK->( dbSeek( cFindKey ) )
	
		if ( lResult := ( IPK->IPK_STATUS == "F" ) )
			::setLastError( BPM_ERROR_PROCFINISHED )
		endIf
		
	endIf
		
return lResult

/***
*	PROPRIEDADE isWeb(): Verifica se o processo foi iniciado via servico HTTP
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method isWeb() Class TBPMProcess
return ::flWeb

/***
*	PROPRIEDADE isWebPost(): Verifica se o processo foi iniciado por um Post via servico HTTP
*	Parametros: Nenhum
*	Retorno: LOGICO
***/	
method isWebPost() Class TBPMProcess
return ::flWebPost

/***
*	PROPRIEDADE getLastError(): Obtem a lista de parametros passado pelo Post 
*	Parametros: Nenhum
*	Retorno: NUMERICO
***/	
method getLastError() Class TBPMProcess
return ::fnLastError

method getMsgError() Class TBPMProcess
return BPMMsgError( ::getLastError() )

method setLastError( nError ) Class TBPMProcess
	::fnLastError := if( nError == nil, BPM_ERROR_NONE, nError )
return
