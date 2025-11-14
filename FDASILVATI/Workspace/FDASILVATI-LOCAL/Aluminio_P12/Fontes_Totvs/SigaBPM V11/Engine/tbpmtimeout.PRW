#include "protheus.ch"
#include "bpmdefs.ch"


/***
*	CLASSE TBPMTimeout
*		Responsavel pela execucao das atividades do tipo loop
***/	
Class TBPMTimeout From TBPMShape

	method new( oParent, cShapeID ) CONSTRUCTOR
	method newTimeout( oParent, cShapeID )
	method execute()
	method addTrackLog( dDateI, cTimeI, dDateF, cTimeF, cUserID, cPosto, cSeqParent, cResult )
	method addSchedJob()
	method delSchedJob()
	
endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		(OBJECT)oParent: Instance da classe TBPMActivities (obrigatorio)
*		(cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cShapeID ) Class TBPMTimeout

	::newTimeout( oParent, cShapeID )

return

/***
*	METODO newTimeout(): Sub Método Construtor
*	Parametros: 
*		(OBJECT)oParent: Objeto da classe pai TBPMAtivities
*		(STRING)cActivityID: Codigo da atividade (obrigatorio)
*	Retorno: NIL
***/	
method newTimeout( oParent, cShapeID ) Class TBPMTimeout

	::newShape( oParent, cShapeID )	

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
method execute() Class TBPMTimeout
   local lResult := NIL

	// executa a funcao de usuario definido na propriedade "AOENTRAR" do shape
	::execFunc( ::getProperty( "AOENTRAR" ) )

	// executa a condicao do loop...
	lResult := ::execFunc( ::getProperty( "TIMEOUT" ) )

	// executa a funcao de usuario definido na propriedade "AOSAIR" do shape
	::execFunc( ::getProperty( "AOSAIR" ) )
	
	// verifica se o tipo do resultado for Logico	
	if valtype( lResult ) == "L"
		// finaliza a pendencia no IPA.
		::getActivity():addTrackLog( ,, MsDate(), Left( Time(),5 ), ::getProperty( "RESPONSAVEL" ) )
	endIf
	
return lResult

/***
*	METODO addTrackLog(): cria uma nova pendencia no IPA.
*	Parametros: NENHUM
*		(DATE)dDateI: Data inicial.
*		(STRING)cTimeI: Hora inicial
*		(DATE)dDateF: Data final
*		(STRING)cTimeF: Hora final
*		(STRING)cUserID: Codigo (ID) do usuario corrente
*		(STRING)cPosto: Codigo (ID) do usuario responsavel pela tarefa
*		(STRING)cSeqParent: Codigo sequencial (pai) que gerou a nova sub-tarefa.
*	Retorno: NIL
***/	
method addTrackLog( dDateI, cTimeI, dDateF, cTimeF, cUserID, cPosto, cSeqParent, cResult ) Class TBPMTimeout

	default dDateI := MsDate(), dDateF := CToD( "/" )
	default cTimeI := Left( Time(),5 ), cTimeF := ""
	default cUserID := "", cPosto := ::getProperty( "RESPONSAVEL" )

	// cria uma nova pendencia no IPA.
	::getActivity():addTrackLog( dDateI, cTimeI, dDateF, cTimeF, cUserID, cPosto, cSeqParent, cResult )
	// ha shapes que necessitam agendar para que sejam executados peridiodicamente.
	::addSchedJob()

return

/***
*	METODO addSchedJob(): Agenda o shape atual para execucao pelo scheduler
*	Parametros: NENHUM
*	Retorno: (LOGIC): indica True se inserido com sucesso.
***/	
method addSchedJob() Class TBPMTimeout
	local nPos
	local nDays
	local nHours
	local nMinutes
	local cTimer
	local oActivity := NIL

	if !( empty( cTimer := AllTrim( ::getProperty( "TEMPOAGENDA" ) ) ) )
		nDays	 := val( left( cTimer, 2 ) )
		nHours := val( subs( cTimer, 4, 2 ) )
		nMinutes := val( right( cTimer, 2 ) )

		if ( nPos := AScan( ::getActivity():faActivities, { |a| a[1] == "T" } ) ) > 0

			if ( nPos := AScan( ::getActivity():getActivities():getObjects(), { |a| a:getId() == ::getActivity():faActivities[ nPos,2 ] } ) ) > 0
				oActivity := ::getActivity():foActivities:getObjects()[nPos]
				oActivity:addSchedJob( nDays, nHours, nMinutes )
			endIf
			
		endIf
		
	endIf

return ( oActivity == NIL )

/***
*	METODO delSchedJob(): Executa funcao
*	Parametros:
*		(STRING)cFuncName: Nome da funcao a ser executada
*	Retorno:
*		(LOGIC)
***/	
method delSchedJob() Class TBPMTimeout
	local nPos
	local cTimer
	local oActivity

	if !( empty( cTimer := AllTrim( ::getProperty( "TEMPOAGENDA" ) ) ) )

		if ( nPos := AScan( ::getActivity():faActivities, { |a| a[1] == "T" } ) ) > 0

			if ( nPos := AScan( ::getActivity():getActivities():getObjects(), { |a| a:getId() == ::getActivity():faActivities[ nPos,2 ] } ) ) > 0
				oActivity := ::getActivity():foActivities:getObjects()[nPos]
				oActivity:delSchedJob()
			endIf
			
		endIf
		
	endIf
	
return
