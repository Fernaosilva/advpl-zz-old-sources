#include "protheus.ch"

function TBPM()
return TBPM():new()


Class TBPM From TBIObject
	data foSettings
	data foEngine
	
	method new() CONSTRUCTOR
	method bpm()
	method newProcess( cProcModel, cVersion )
	method getProcess( cProcModel, cVersion, cProcessKey, cProcessID )
	method getProcModel( cProcModel, cVersion )
	method getSettings()
endclass

method new() Class TBPM
	::bpm()
	::foSettings := TBPMSettings():new( self )
	::foEngine := TBPMEngine():new( self )
return

method bpm() Class TBPM
	::newObject()
return

method newProcess( cProcModel, cVersion, cProcEvent ) Class TBPM
return ::foEngine:newProcess( cProcModel, cVersion, cProcEvent )

method getProcess( cProcModel, cVersion, cProcessKey, cProcessID ) Class TBPM
return ::foEngine:getProcess( cProcModel, cVersion, cProcessKey, cProcessID )

method getProcModel( cProcModel, cVersion ) Class TBPM
return ::foEngine:getProcModel( cProcModel, cVersion )

method getSettings() Class TBPM
return ::foSettings

