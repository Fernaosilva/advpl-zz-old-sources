#include "protheus.ch"
#include "bpmdefs.ch"

Function TBPMProcModel( oProcess, cProcModel, cVersion )
return TBPMProcModel():new( oProcess, cProcModel, cVersion )
                                
Class TBPMProcModel From TBIObject
	data foProcess
 	data fcID
 	data fcVersion
 	data fcName
 	data fcDesc
 	data fcResp
 	data fcStream
 	data fcStatus
 	data fdDate
 	data fcTime
 	data foActivities
 		
//  METODOS PUBLICOS	
	method new( oProcess, cProcModelID, cVersion ) CONSTRUCTOR
	method newProcModel( oProcess, cProcModelID, cVersion )
	method load()
	method getID()
	method getVersion()
	method getEngine()
	method getProcess()
	method getName()
	method getDescription()

//  METODOS PRIVADOS
	method getActivities()
endclass

/***
*	METODO new(): Construtor da classe
*	Parametros: 
*		oProcess: Objeto processo (Class TBPMProcess)
*		cProcModelID: Codigo do modelo do processo
*		cVersion: Versao do modelo do processo
*	Retorno: NIL
***/	
method new( oProcess, cProcModelID, cVersion ) Class TBPMProcModel
	::newProcModel( oProcess, cProcModelID, cVersion )
return

/***
*	METODO procModel(): Subconstrutor da class
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method newProcModel( oProcess, cProcModelID, cVersion ) Class TBPMProcModel
	::foProcess	:= oProcess
 	::fcID		:= cProcModelID
	::fcVersion	:= cVersion

	::newObject()

	if select("IPA") == 0
		ChkFile("IPA")
	end

	if select("IP4") == 0
		ChkFile("IP4")
	end

	::load()
return

/***
*	METODO load(): Subconstrutor da class
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method load() Class TBPMProcModel
	local cFindKey

	cFindKey := xFilial( "IP4" )
	cFindKey += ::getID()
	cFindKey += ::getVersion()
	
	if IP4->( dbSeek( cFindKey ) )
		::fcName	:= IP4->IP4_NOME
		::fcDesc	:= IP4->IP4_DESCR
		::fcResp	:= IP4->IP4_RESP
		::fcStream	:= IP4->IP4_STREAM
		::fcStatus	:= IP4->IP4_SATUS
		::fdDate	:= IP4->IP4_DATA
		::fcTime	:= IP4->IP4_HORA
	else
		::fcName	:= CriaVar( "IP4_NOME" )
		::fcDesc	:= CriaVar( "IP4_DESCR" )
		::fcResp	:= CriaVar( "IP4_RESP" )
		::fcStream	:= CriaVar( "IP4_STREAM" )
		::fcStatus	:= CriaVar( "IP4_SATUS" )
		::fcDate	:= CriaVar( "IP4_DATA" )
		::fcTime	:= CriaVar( "IP4_HORA" )
	end

	::foActivities	:= TBPMActivities():new( self )
return

/***
*	PROPRIEDADE getActivities(): Obtem o objeto da lista de atividades
*	Parametros: Nenhum
*	Retorno: OBJETO
***/	
method getActivities() Class TBPMProcModel
return ::foActivities

/***
*	PROPRIEDADE getID(): Obtem o ID do Modelo do processo
*	Parametros: Nenhum
*	Retorno: CARACTER
***/	
method getID() Class TBPMProcModel
return ::fcID

/***
*	PROPRIEDADE getVersion(): Obtem a versao do Modelo do processo
*	Parametros: Nenhum
*	Retorno: CARACTER
***/	
method getVersion() Class TBPMProcModel
return ::fcVersion
 
/***
*	PROPRIEDADE getProcess(): Obtem o objeto Process
*	Parametros: Nenhum
*	Retorno: OBJETO (Class TBPMProcess)
***/	
method getProcess() Class TBPMProcModel
return ::foProcess

/***
*	PROPRIEDADE getEngine(): Obtem o objeto Engine.
*	Parametros: Nenhum
*	Retorno: OBJETO (Class TBPMEngine)
***/	
method getEngine() Class TBPMProcModel
return ::getProcess():getEngine()

method getName() Class TBPMProcModel
return ::fcName

method getDescription() Class TBPMProcModel
return ::fcDesc

