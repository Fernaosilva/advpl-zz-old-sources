#include "protheus.ch"

//function TBPMSettings(oOwner)
//return TBPMSettings():new(oOwner)

Class TBPMSettings From TBIObject
	data foBPM
	
	method new( oBPM )
	method newSettings()
	method load()
	method loadDefault()
	method save()
	method property( cName, uValue )
endclass

method new( oBPM ) class TBPMSettings
	::newSettings()
	::foOwner := oBPM
return

method newSettings() class TBPMSettings
	::newObject()
return

method load() class TBPMSettings
return

method loadDefault() class TBPMSettings
return

method save() class TBPMSettings
return

method property(cName,uValue) class TBPMSettings
return uValue
