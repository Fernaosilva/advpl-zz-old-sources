#include "protheus.ch"
#include "bpmdefs.ch"

                                
Class TBPMActivities From TListObjects
	data foProcModel
	
	method new( oParent ) CONSTRUCTOR
	method newActivities( oParent ) CONSTRUCTOR
	method load()
	method getProcModel()
	method getEngine()
	method getProcess()
	method getObjects()
	method getActivity( cActivity )
	method addActivity( cActivityID, cSequence )
	method execute()

endclass

method new( oParent ) Class TBPMActivities
	::newActivities( oParent )
return

method newActivities( oParent ) Class TBPMActivities
	::foProcModel := oParent
	::listObjects()

	if select("IP5") == 0
		ChkFile("IP5")
	end

	::load()
return

method load() Class TBPMActivities
	local cAliasIP5 := GetNextAlias()
	local cQuery
	
	::free()
	
	cQuery := "select IP5_ATIVID, IP5_SHAPE from " + RetSqlName("IP5") + " where"
	cQuery += " IP5_FILIAL = '" + xFilial("IP5") + "'"
	cQuery += " and IP5_PROC = '" + ::getProcModel():getID() + "'"
	cQuery += " and IP5_VRPROC = '" + ::getProcModel():getVersion() + "'"
	cQuery += " and D_E_L_E_T_ = ''"
	cQuery := ChangeQuery( cQuery )

	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIP5, .F., .T. )
	dbSelectArea( cAliasIP5 )
	dbGotop()
	
	while !( eof() )
		::addObject( TBPMActivity():new( self, (cAliasIP5)->IP5_ATIVID, (cAliasIP5)->IP5_SHAPE  ) )
		dbSelectArea( cAliasIP5 )
		dbSkip()
	endDo
	
	dbCloseArea()
return

method getProcess() Class TBPMActivities
return ::getProcModel():getProcess()

method getProcModel() Class TBPMActivities
return ::foProcModel

method getEngine() Class TBPMActivities
return ::getProcess():getEngine()

method getObjects() Class TBPMActivities
return ::faObjects

method getActivity( cActivity ) Class TBPMActivities
return ::indexOf( cActivity )

method execute() Class TBPMActivities
	AEval( ::faObjects, { |atv| atv:execute() } )
return

