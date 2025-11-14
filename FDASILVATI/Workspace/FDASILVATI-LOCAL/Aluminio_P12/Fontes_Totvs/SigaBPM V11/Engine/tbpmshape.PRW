#include "protheus.ch"
#include "bpmdefs.ch"
#include "bpmshapeinc.ch"
#include "bpmevents.ch"


/***
*	FUNCAO TBPMShape(): Cria um instance da classe TBPMShape()
*	Parametros:
*		(OBJECT)oParent: Objeto da classe TBPMActivity (Obrigatorio)
*		(STRING)cShapeID: ID do shape especificado para o tipo de atividade (inicio, tarefa, mensagem, etc.)
*	Retorno: (OBJECT): Retorna a instance da classe TBPMShape()
***/	
Function TBPMShape( oParent, cShapeID )
	local oShape

	do case
		case ( cShapeID == BPM_SHAPE_MENSAGEM )
			oShape := TBPMMail():new( oParent, cShapeID )
		case ( cShapeID == BPM_SHAPE_AND )
			oShape := TBPMAnd():new( oParent, cShapeID )
		case ( cShapeID == BPM_SHAPE_LOOP )
			oShape := TBPMLoop():new( oParent, cShapeID )
		case ( cShapeID == BPM_SHAPE_XOR )
			oShape := TBPMXOR():new( oParent, cShapeID )
		case ( cShapeID == BPM_SHAPE_TIMEOUT )
			oShape := TBPMTimeout():new( oParent, cShapeID )
		case ( cShapeID == BPM_SHAPE_TAREFA )
			oShape := TBPMTask():new( oParent, cShapeID )
		case ( cShapeID == BPM_SHAPE_SUBPROC )
			oShape := TBPMSubProc():new( oParent, cShapeID )
		case ( cShapeID == BPM_SHAPE_TIMER )
			oShape := TBPMTimer():new( oParent, cShapeID )
		otherwise			
			oShape := TBPMShape():new( oParent, cShapeID )
	endcase
	
return oShape

Class TBPMShape From TBIObject
	data foActivity
	data fcID
	data faProperties
	data fcFormID
	data foForm
	
	method new( oParent, cShapeID ) CONSTRUCTOR
	method newShape( oParent, cShapeID )
	method execute()
	method execDefault()
	method execFunc( cFuncName )
	method prepForm()
	method execForm()
	method load()
	method loadProperties()
	method setProperty( cProperty, cValue )
	method setFormRef( oFormRef )
	method getProperty( cProperty )
	method getActivity()
	method getFormID()
	method getForm()
	method getID()
	method addSchedJob()
	method delSchedJob()
	method addTrackLog( dDateI, cTimeI, dDateF, cTimeF, cUserID, cPosto, cSeqParent, cResult )
endclass

/***
*	METODO new(): Construtor da classe
*		(OBJECT)oParent: Objeto da classe TBPMActivity (Obrigatorio)
*		(STRING)cShapeID: ID do shape especificado para o tipo de atividade (inicio, tarefa, mensagem, etc.)
*	Retorno: (OBJECT): Retorna a instance da classe TBPMShape()
***/	
method new( oParent, cShapeID ) Class TBPMShape

	::newShape( oParent, cShapeID )

return

/***
*	METODO newShape(): Método sub-construtor da classe
*		(OBJECT)oParent: Objeto da classe TBPMActivity (Obrigatorio)
*		(STRING)cShapeID: ID do shape especificado para o tipo de atividade (inicio, tarefa, mensagem, etc.)
*	Retorno: (OBJECT): Retorna a instance da classe TBPMShape()
***/	
method newShape( oParent, cShapeID ) Class TBPMShape

	::newObject()
	
	::foActivity	:= oParent
	::fcID			:= cShapeID
	::faProperties := {}
		
	if select("IP7") == 0
		ChkFile("IP7")
	endIf

	if select("IP8") == 0
		ChkFile("IP8")
	endIf

	if select("IPB") == 0
		ChkFile("IPB")
	endIf

	::load()
return

/***
*	METODO load(): Lê das propriedades da atividade corrente.
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method load() Class TBPMShape
	local cFindKey

	cFindKey := xFilial( "IP5" )	
	cFindKey += ::getActivity():getProcModel():getID()
	cFindKey += ::getActivity():getProcModel():getVersion()
	cFindKey += ::getActivity():getID()

	::loadProperties()
	::fcFormID := ""

	IP5->( dbSetOrder( 1 ) )
	
	if IP5->( dbSeek( cFindKey ) )
		::fcID := IP5->IP5_SHAPE
		::fcFormID := IP5->IP5_FORM

		if !empty( ::fcFormID )
			::foForm := TBPMForm():new( self, ::fcFormID )
		endIf
		
	endIf
		
return

/***
*	METODO loadProperties(): Lê das propriedades da atividade corrente.
*	Parametros: Nenhum
*	Retorno: NIL
***/	
method loadProperties() Class TBPMShape
	local nPos
	local cQuery
	local cAliasIP := GetNextAlias()
	local aProperties
	
	cQuery := "select IP7_PROPR,IP7_ITEM,IP7_TIPO,IP7_TAM,IP7_DEC"
	cQuery += " from " + RetSqlName("IP7")
	cQuery += " where IP7_FILIAL = '" + xFilial("IP7") + "'"
	cQuery += " and IP7_SHAPE = '" + ::getID() + "'"
	cQuery += " and D_E_L_E_T_ = ''"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry( ,, cQuery ), cAliasIP, .F., .T. )
	dbSelectArea( cAliasIP )

	while !( eof() )
		aProperties := Array( APROP_NTAM )

		aProperties[ APROP_ITEM ] := IP7_ITEM
		aProperties[ APROP_PROP ] := IP7_PROPR
		aProperties[ APROP_TIPO ] := IP7_TIPO
		aProperties[ APROP_TAM  ] := IP7_TAM
		aProperties[ APROP_DEC  ] := IP7_DEC
		
		do case
			case IP7_TIPO == "2"	// NUMERICO
				aProperties[ APROP_VAL  ] := 0
			case IP7_TIPO == "3"	// LOGICO
				aProperties[ APROP_VAL  ] := .f.
			case IP7_TIPO == "4"	// DATA
				aProperties[ APROP_VAL  ] := ctod("/")
			otherwise
				aProperties[ APROP_VAL  ] := ""
		endcase			
		
		AAdd( ::faProperties, aProperties )
		dbSkip()
	enddo
	
	dbCloseArea() 

	cQuery := "select IP8_ITEM,IP8_VALOR"
	cQuery += " from " + RetSqlName("IP8") + " where"
	cQuery += " IP8_FILIAL = '" + xFilial("IP8") + "'"
	cQuery += " and IP8_PROC = '" + ::getActivity():getProcModel():getID() + "'"
	cQuery += " and IP8_VRPROC = '" + ::getActivity():getProcModel():getVersion() + "'"
	cQuery += " and IP8_ATIVID = '" + ::getActivity():getID() + "'"
	cQuery += " and D_E_L_E_T_ = ''"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry( ,, cQuery ), cAliasIP, .F., .T. )
	dbSelectArea( cAliasIP )

	while !( eof() )

		if ( nPos := AScan( ::faProperties, { |x| x[1] == (cAliasIP)->IP8_ITEM } ) ) > 0
			::setProperty( ::faProperties[ nPos, APROP_PROP ], AllTrim( IP8_VALOR ) )
		endIf
		
		dbSkip()
	endDo
	
	dbCloseArea()
return

/***
*	METODO setProperty(): Define os valores nas propriedades
*	Parametros:
*		(STRING)cProperty: Nome da propriedade
*		(STRING)uValue: Valor da propriedade
*	Retorno: NIL
***/	
method setProperty( cProperty, uValue ) Class TBPMShape
	local nPos
	
	default cProperty := "", uValue := ""
	
	if len( ::faProperties ) > 0
		cProperty := AllTrim( cProperty )

		if ( nPos := AScan( ::faProperties, { |x| lower( AllTrim( x[ APROP_PROP ] ) ) == lower( cProperty ) } ) ) > 0

			do Case
				Case ::faProperties[ nPos, APROP_TIPO ] == "2"		//Numerico
					uValue := if( valtype( uValue ) == "N", uValue, val( AsString( uValue ) ) )
				Case ::faProperties[ nPos, APROP_TIPO ] == "3"		//Logico
					uValue := if( valtype( uValue ) == "L", uValue, AllTrim( AsString( uValue ) ) == "1" )
				Case ::faProperties[ nPos, APROP_TIPO ] == "4"		//Data
					uValue := if( valtype( uValue ) == "D", uValue, CToD( AllTrim( AsString( uValue ) ) ) )
				OtherWise
					uValue := if( valtype( uValue ) == "C", uValue, AsString( uValue ) )
//					uValue := PadR( uValue, ::faProperties[ nPos, APROP_TAM ] )
			endCase
			
			::faProperties[ nPos, APROP_VAL ] := uValue
		endIf
		
	endIf

return

/***
*	METODO getProperty(): Obtem os valores nas propriedades
*	Parametros:
*		(STRING)cProperty: Nome da propriedade
*	Retorno: (STRING, DATE, NUMERIC, LOGIC e NIL )
***/	
method getProperty( cProperty ) Class TBPMShape
	local nPos

	if len( ::faProperties ) > 0
		cProperty := AllTrim( cProperty )

		if ( nPos := AScan( ::faProperties, { |x| lower( AllTrim( x[ APROP_PROP ] ) ) == lower( cProperty ) } ) ) > 0
			return ::faProperties[ nPos, APROP_VAL ]
		endIf
		
	endIf
	
return NIL

/***
*	PROPERTY getID(): Obtem o ID (tipo) do shape
*	Parametros: NENHUM
*	Retorno: (STRING)
***/	
method getID() Class TBPMShape
return ::fcID

/***
*	PROPERTY getFormID(): Obtem o ID (tipo) do shape
*	Parametros: NENHUM
*	Retorno: (STRING)
***/	
method getFormID() Class TBPMShape
return ::fcFormID

/***
*	PROPERTY getForm(): Obtem o Objeto da classe TBPMForm() associado a atividade.
*	Parametros: NENHUM
*	Retorno: (STRING)
***/	
method getForm() Class TBPMShape
return ::foForm

/***
*	PROPERTY getActivity(): Obtem o objeto instance da classe TBPMActivity 
*	Parametros: NENHUM
*	Retorno: (OBJECT)
***/	
method getActivity() Class TBPMShape
return ::foActivity

/***
*	METODO execute(): Executa a acao definida para o shape
*	Parametros:
*	Retorno: (LOGIC)
***/	
method execute() Class TBPMShape
	local cQuery
	local cUserID
	local cAliasIPA
	local oProcess
	local oActivity
	local oProcModel
	local uResult
	                                      
	if ( valtype( uResult := ::execDefault() ) == "L" )
		oActivity  := ::getActivity()
		oProcess   := oActivity:getProcess()
		oProcModel := oActivity:getProcModel()
			
		if !empty( oActivity:getSeqParent() )
			cAliasIPA := GetNextAlias()
			cQuery := "select * from " 			+ RetSqlName("IPA") 
			cQuery += " where IPA_FILIAL = '"	+ xFilial("IPA") + "'"
			cQuery += " and IPA_PROC = '"			+ oProcModel:getID() + "'"
			cQuery += " and IPA_VRPROC = '"		+ oProcModel:getVersion() + "'"
			cQuery += " and IPA_ATIVID = '"		+ oActivity:getID() + "'"
			cQuery += " and IPA_ID = '"			+ oProcess:getID() + "'"
			cQuery += " and IPA_SEQPAI <> '"		+ space( 3 ) + "'"
			cQuery += " and IPA_DATAF = '"		+ space( 8 ) + "'"
			cQuery += " and IPA_HORAF = '"		+ space( 5 ) + "'"
			cQuery += " and D_E_L_E_T_ = ''"
			cQuery := ChangeQuery( cQuery )

			dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAliasIPA, .F., .T. )
			dbSelectArea( cAliasIPA )
			dbGotop()			

			uResult := if( eof() .and. bof(), .t., NIL ) 
			dbCloseArea()
			
			if valtype( uResult ) == "L"
				cFindKey := xFilial( "IPA" )
				cFindKey += oProcModel:getID()
				cFindKey += oProcModel:getVersion()
				cFindKey += oActivity:getID()
				cFindKey += oProcess:getID()
				cFindKey += oActivity:getSeqParent()
				
				IPA->( dbSetOrder( 1 ) )
			
				if IPA->( dbSeek( cFindKey ) ) 
					cUserID := oProcess:getCurUserID()
					oProcess:addTrackLog( oActivity, oActivity:getSeqParent(), IPA->IPA_DATAI, IPA->IPA_HORAI, MsDate(), Left( Time(),5 ), cUserID)
				endIf
				
			endIf
			
		endIf
		
	endIf
	
return uResult

/***
*	METODO execDefault(): Executa a acao definida para o shape
*	Parametros:
*	Retorno: (LOGIC)
***/	
method execDefault() Class TBPMShape
	Local uResult
    Local cResult
	Local oForm := ::getForm()
	
	
	if !( ::getActivity():getProcess():isWebPost() )
		// executa a funcao de usuario definido na propriedade "AOENTRAR" do shape
		::execFunc( ::getProperty( "AOENTRAR" ) )
	endIf
	
	// executa o formulario definido na propriedade "FORMULARIO" do shape		
	if valtype( uResult := ::execForm() ) == "L" 
		 
		//Resultado do formulário. "1" para Aprovado e "2" para Reprovado e "" caso não haja formulário.  
		cResult := If( !( oForm == NIL ), If (uResult == .T., "1", "2"), "" )
		
		// executa a funcao de usuario definido na propriedade "AOSAIR" do shape
		::execFunc( ::getProperty( "AOSAIR" ) )
		
		// remove a tarefa agendada no scheduler se houver.
		::delSchedJob()
	
		// finaliza a pendencia no IPA.
		::getActivity():addTrackLog( ,, MsDate(), Left( Time(),5 ),, ::getProperty( "RESPONSAVEL" ),,; 
		Iif (::getActivity():getProcess():isWeb(), ,cResult))

		uResult := .t.
	endIf
		
return uResult

/***
*	METODO prepForm(): Prepara o conteudo dos campos do formulario
*	Parametros: NENHUM
*	Retorno:(LOGIC)
***/	
method prepForm() Class TBPMShape
	local n
	local oRef
	local cRef
	local aPosto
		
	if !( ::getForm() == nil )
		::getForm():fcProcModel := ::getActivity():getProcModel():getID()
		::getForm():fcProcVer := ::getActivity():getProcModel():getVersion()
		::getForm():fcActivityID := ::getActivity():getID()
		::getForm():fcProcID := ::getActivity():getProcess():getID()
				
		if !( ::getForm():loadValues() )
	
			if !( empty( cRef := ::getProperty( "REFERENCIA" ) ) )
			
				if !( ( oRef := ::getActivity():getActivities():getActivity( cRef ) ) == NIL )
					::setFormRef( oRef:getForm() )
				endIf
				
			endIf
			
			if !empty( ::getForm():fIPB_PREENC )
				::getActivity():getProcess():callProcEvent( BPM_ACTIVITY_ONFILLFORM, ::getActivity() )
				::getForm():execFunc( ::getForm():fIPB_PREENC )
			endIf
			
		endIf
		                                                                      

		if len( aPosto := WFTokenChar( ::getProperty( "RESPONSAVEL" ) ) ) > 1		
			for n := 1 to len( aPosto )
				::getForm():saveValues( strzero( val( ::getActivity():getSequence() ) + n, 3 ) )
			next			
		endIf
	
	endIf

return

method setFormRef( oFormRef ) Class TBPMShape
return

/***
*	METODO execForm(): Executa o formulario associado a atividade
*	Parametros: NENHUM
*	Retorno:(LOGIC)
***/	
method execForm() Class TBPMShape
	local cMsg := "Não há formulário definido para esta atividade"
	local cProcModelID
	local cProcVersion
	local cActivityID
	local cProcessID
	local cSequence
	local cRef
	local oRef
	local aRef := {}
	local aActivity := {}                 
	local oForm := ::getForm()
	
	if !( oForm == nil )
		IPB->( dbSetOrder( 1 ) )
		
		if IPB->( dbSeek( xFilial( "IPB" ) + ::getFormID() ) )
			cProcModelID := ::getActivity():getProcModel():getID()
			cProcVersion := ::getActivity():getProcModel():getVersion()
			cActivityID  := ::getActivity():getID()
			cProcessID   := ::getActivity():getProcess():getID()
			cSequence    := ::getActivity():getSequence()

			if ( ::getActivity():getProcess():isWeb() )
			
				if ( ::getActivity():getProcess():isWebPost() )
					oForm:loadFromIPA( cProcModelID, cProcVersion, cActivityID, cProcessID, cSequence )
					oForm:savePostValues()
					oForm:saveValues()
					oForm:execFunc( oForm:fIPB_OK )
					return .t.
				else
					oForm:loadFromIPA( cProcModelID, cProcVersion, cActivityID, cProcessID, cSequence )
					return oForm:getWebForm()
				endIf
				
			else
				AAdd( aActivity, ::getActivity():getID() )
				AAdd( aActivity, ::getActivity():getSequence() )
				AAdd( aActivity, ::getActivity():getProcess():getID() )
				AAdd( aActivity, ::getFormID() )
				
				if !( empty( cRef := ::getProperty( "REFERENCIA" ) ) )
				
					if !( ( oRef := ::getActivity():getActivities():getActivity( cRef ) ) == NIL )
						aAdd( aRef, oRef:getID() )
						aAdd( aRef, oRef:getSequence() )
						aAdd( aRef, oRef:getProcess():getID() )
						aAdd( aRef, oRef:getShape():getFormID() )
					endIf
					
				endIf
			
				return B015Mostrar( cProcModelID, cProcVersion, aActivity, aRef )
			endIf
				
		else
			cMsg := "Formulario não encontrado."
			
			if !( ::getActivity():getProcess():isWeb() )
				MsgAlert( cMsg )
			endIf
			
			return cMsg
		endIf
		
	endIf
	
return .t.

/***
*	METODO execFunc(): Executa funcao
*	Parametros:
*		(STRING)cFuncName: Nome da funcao a ser executada
*	Retorno:
*		(LOGIC)
***/	
method execFunc( cFuncName ) Class TBPMShape
	local nPos
	local cParams := ""
	local lResult := .t.
	local oCallEvent

	default cFuncName := ""

	if empty( cFuncName := AllTrim( lower( cFuncName ) ) )
		return lResult
	endIf

	oCallEvent := TBPMCallEvent():new( ::getActivity() )

	cFuncName := strtran( cFuncName, "@atividade", "oE:atividade" )
	cFuncName := strtran( cFuncName, "@formulario", "oE:formulario" )
	cFuncName := strtran( cFuncName, "@processoatual", "oE:processoatual" )
	cFuncName := strtran( cFuncName, "@subprocesso", "oE:subprocesso" )
	cFuncName := strtran( cFuncName, "@processoant", "oE:processoant" )

/*
	if ( nPos := At( "(", cFuncName ) ) > 0
		cParams := SubStr( cFuncName, nPos +1 )
		cFuncName := Left( cFuncName, nPos -1 )
	endIf
		
	if !( FindFunction( cFuncName ) )
		return lResult
	endIf
		
	if ( nPos := Rat( ")", cParams ) ) > 0
	
		if nPos > 1
			cParams := Left( cParams, nPos -1 )
		else
			cParams := ""
		endIf
		
	endIf			

	cParams := "(" + if( empty( cParams ), "", cParams + "," ) + "o )"

	cFuncName := "{|o| " + cFuncName + cParams + "}"
	cFuncName := &cFuncName
*/

	cFuncName := "{|oE| " + cFuncName + "}"
	cFuncName := &cFuncName
		
//	bLastError := ErrorBlock( { |e| BPMErrorBlock( e, BPM_ERROR_1000 ) } )

	BEGIN SEQUENCE

		lResult := eval( cFuncName, oCallEvent )
	END SEQUENCE

//	ErrorBlock( bLastError )

Return ( if ( valtype( lResult ) == "L", lResult, .t. ) )

/***
*	METODO addSchedJob(): Agenda o shape atual para execucao pelo scheduler
*	Parametros: NENHUM
*	Retorno: (LOGIC): indica True se inserido com sucesso.
***/	
method addSchedJob() Class TBPMShape
	local nDays
	local nHours
	local nMinutes
	local cTimer

	if !( empty( cTimer := AllTrim( ::getProperty( "TEMPOAGENDA" ) ) ) )
		cTimer := strTran( cTimer, ":", "" )
		nDays	 := val( left( cTimer, 2 ) )
		nHours := val( subs( cTimer, 3, 2 ) )
		nMinutes := val( subs( cTimer, 5, 2 ) )
		::getActivity():addSchedJob( nDays, nHours, nMinutes )
	else
		return NIL
	endIf

return .t.

/***
*	METODO delSchedJob(): Executa funcao
*	Parametros:
*		(STRING)cFuncName: Nome da funcao a ser executada
*	Retorno: NIL
***/	
method delSchedJob() Class TBPMShape
	local cTimer

	if !( empty( cTimer := AllTrim( ::getProperty( "TEMPOAGENDA" ) ) ) )
		::getActivity():delSchedJob()
	endIf
	
return

/***
*	METODO addTrackLog(): cria uma nova pendencia no IPA.
*	Parametros: 
*		(DATE)dDateI: Data inicial.
*		(STRING)cTimeI: Hora inicial
*		(DATE)dDateF: Data final
*		(STRING)cTimeF: Hora final
*		(STRING)cUserID: Codigo (ID) do usuario corrente
*		(STRING)cPosto: Codigo (ID) do usuario responsavel pela tarefa
*		(STRING)cSeqParent: Codigo sequencial (pai) que gerou a nova sub-tarefa.
*		(STRING)cResult: Resultado da tarefa
*	Retorno: NIL
***/	
method addTrackLog( dDateI, cTimeI, dDateF, cTimeF, cUserID, cPosto, cSeqParent, cResult ) Class TBPMShape
	local cVisao
	
	default dDateI := MsDate(), dDateF := CToD( "/" )
	default cTimeI := Left( Time(),5 ), cTimeF := ""
	default cUserID := "", cPosto := ::getProperty( "RESPONSAVEL" )
	
	if !( empty( cVisao := ::getProperty( "VISAO" ) ) )
		cPosto := cVisao
	endIf

	// cria uma nova pendencia no IPA.
return ::getActivity():addTrackLog( dDateI, cTimeI, dDateF, cTimeF, cUserID, cPosto, cSeqParent, cResult )
