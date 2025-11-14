#include "protheus.ch"

Function TBPMEngine( oBPM )
return TBPMEngine():new( oBPM )
                                

Class TBPMEngine From TBIObject
	data foBPM
	
//  METODOS PUBLICOS	
	method new( oBPM )
	method newProcess( cProcModelID, cVersion, cProcEvent )
	method getProcess( cProcModelID, cVersion, cProcessKey, cProcessID )
	method getProcModel( cProcModelID, cVersion )

//  METODOS PRIVADOS
	method Engine()
endclass

method new( oBPM ) Class TBPMEngine
	::Engine()
	::foBPM := oBPM
return

method Engine() Class TBPMEngine
	::newObject()

	if select("IP4") == 0
		ChkFile("IP4")
	endIf
		
	if select("IPK") == 0
		ChkFile("IPK")
	endIf

	if select("IPL") == 0
		ChkFile("IPL")
	endIf

return

method newProcess( cProcModelID, cVersion, cProcEvent ) Class TBPMEngine	
	local cFindKey
	
	cFindKey := xFilial( "IP4" )
	cFindKey += cProcModelID
	cFindKey += cVersion

	IP4->( dbSetOrder( 1 ) )
	
	if IP4->( dbSeek( cFindKey ) )
		return TBPMProcess():new( self, cProcModelID, cVersion,, cProcEvent )
	endIf
	
return nil

method getProcess( cProcModelID, cVersion, cProcessKey, cProcessID ) Class TBPMEngine
	local cFindKey
	local oProcess
	
	cFindKey := xFilial( "IP4" )
	cFindKey += cProcModelID
	cFindKey += cVersion
	
	IP4->( dbSetOrder( 1 ) )
	
	if IP4->( dbSeek( cFindKey ) )
	
		if !( cProcessKey == nil ) .and. ( cProcessID == nil )
			IPK->( dbSetOrder( 1 ) )
			cFindKey := xFilial( "IPK" ) + cProcModelID + cVersion + cProcessKey
			
			if IPK->( dbSeek( cFindKey ) )
				cProcessID := IPK->IPK_ID
			end
			
		endIf
		
		oProcess := TBPMProcess():new( self, cProcModelID, cVersion, cProcessID )
		oProcess:setProcKey( IPK_CHAVE )
		return oProcess
	endIf

return nil

method getProcModel( cProcModelID, cVersion ) Class TBPMEngine
	default cProcModelID := "", cVersion := ""

	if IP4->( dbSeek( xFilial( "IP4" ) + cProcModelID + cVersion ) )
		return TBPMProcModel():new( self, cProcModelID, cVersion )
	endIf

return nil
