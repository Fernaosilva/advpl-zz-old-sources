#include "protheus.ch"
#include "bpmdefs.ch"

#define	ARRAY_LEVEL_SIZE		3

#define	LEVEL_HEADER	1
#define	LEVEL_BODY		2
#define	LEVEL_FOOTER	3

#define	FIELDS_ITEMS_COUNT	16

#define	FIELD_NAME				1
#define	FIELD_TYPE				2
#define	FIELD_SIZE				3
#define	FIELD_DECIMALS			4
#define	FIELD_CAPTION			5
#define	FIELD_PICTURE			6
#define	FIELD_KEYPRESS			7
#define	FIELD_VALID				8
#define	FIELD_INITVALUE		9
#define	FIELD_VARIABLE			10
#define	FIELD_OBJTYPE			11
#define	FIELD_ITEMS				12
#define	FIELD_VISIBLE			13
#define	FIELD_ENABLED			14
#define	FIELD_ORDER				15
#define	FIELD_VALUE				16


Class TBPMForm From TBIObject
	data fcID
	data fcSeq
	data faFields
	data fcProcModel
	data fcProcVer
	data fcActivityID
	data fcProcID
	data fcCurUserID
	data flValidForm
	data flFirstTime
	data fcMsgError
	data faReference
	data flPreview
	
	data foShape
	
	data fcTodoUserID
	data fcTodoProcList

	data fIPB_NOME
	data fIPB_DESCR
	data fIPB_APROV
	data fIPB_DOCS
	data fIPB_OBS
	data fIPB_LINHAS
	data fIPB_PREENC
	data fIPB_OK

	method new( oParent, cFormID ) CONSTRUCTOR
	method newForm( cFormID )
	method getShape()
	method load( cFormID )
	method loadFromIPA( cProcModel, cProcVer, cActivityID, cProcID, cSeqID )
	method loadFields()
	method loadIPCFields()
	method loadIPDFields()
	method loadIPEFields()
	method loadValues()
	method loadIPFValues( cActivity )
	method loadIPGValues( cActivity )
	method loadIPHValues( cActivity )
	method saveValues( cSeq )
	method savePostValues()
	method getID()
	method getName()
	method getTitle()
	method getActivity()
	method getProcess()
	method getProcModel()
	method getSequence()
	method getCurUserID()
	method getHeaderTable()
	method getBodyTable()
	method getBaseBoardTable()
	method getButtons()
	method getInputHidden()
	method getInputTag( cFieldName, lEnabled, uValue, nSize, cType )
	method getSelectTag( cFieldName, lEnabled, aOptions )
	method getTextAreaTag( cFieldName, lEnabled, uValue )
	method getFieldValue( cField )
	method setFieldValue( cField, uValue )
	method execFunc( cFuncName )
	method getWebForm()
	method getResult()
	method preview()
	method isPreview()
	method getItens() //Retorna o conteúdo dos itens de um formulário. 
endclass

/***
*	METODO new(): metodo construtor da classe TBPMForm
*	Parametros:
*		(STRING)cFormID: ID do formulario
*		(OBJECT)oParent: Instance da classe Shape (parametro opcional)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cFormID ) Class TBPMForm

	::foShape := oParent
	::newForm( cFormID )

return

method newForm( cFormID ) Class TBPMForm
	
	::newObject()
			
	if select("IPA") == 0
		ChkFile("IPA")
	endIf
	
	if select("IP5") == 0
		ChkFile("IP5")
	endIf
	
	if select("IP7") == 0
		ChkFile("IP7")
	endIf

	if select("IPB") == 0
		ChkFile("IPB")
	endIf
	
	if select("IPC") == 0
		ChkFile("IPC")
	endIf

	if select("IPD") == 0
		ChkFile("IPD")
	endIf

	if select("IPE") == 0
		ChkFile("IPE")
	endIf

	if select("IPF") == 0
		ChkFile("IPF")
	endIf

	if select("IPG") == 0
		ChkFile("IPG")
	endIf

	if select("IPK") == 0
		ChkFile("IPK")
	endIf

	::fcCurUserID	:= ""
	::faReference	:= {}

	::load( cFormID )
	
return              

method load( cFormID ) Class TBPMForm
	local cFindKey
	
	default cFormID := ""
	
	::fcID			:= ""
	::fcSeq			:= ""
	::fcActivityID := ""
	::fcProcID 		:= ""
	::fcProcModel  := ""
	::fcProcVer		:= ""
	::fIPB_NOME	 	:= ""
	::fIPB_DESCR 	:= ""
	::fIPB_APROV 	:= .F.
	::fIPB_DOCS	 	:= .F.
	::fIPB_OBS	 	:= .F.
	::fIPB_LINHAS	:= 1
	::fIPB_PREENC	:= ""
	::fIPB_OK		:= ""
	::flFirstTime	:= .F.
	::flPreview		:= .f.
	::fcMsgError	:= ""
	::faFields		:= Array( ARRAY_LEVEL_SIZE )
	::faFields[ LEVEL_HEADER ] := {}	// CABEÇALHO
	::faFields[ LEVEL_BODY	 ] := {}	// CORPO
	::faFields[ LEVEL_FOOTER ] := {}	// RODAPÉ

	if empty( cFormID )
		return
	endIf
	
	::fcID := cFormID

	IPB->( dbSetOrder(1) )
	
	cFindKey := xFilial("IPB")
	cFindKey += ::getID()
	
	if IPB->( dbSeek( cFindKey ) )
		::fIPB_NOME		:= IPB->IPB_NOME
		::fIPB_DESCR	:= IPB->IPB_DESCR
		::fIPB_APROV	:= IPB->IPB_APROV		
		::fIPB_DOCS		:= .F. //IPB->IPB_DOCS
		::fIPB_OBS		:= IPB->IPB_OBS		
		::fIPB_LINHAS	:= IPB->IPB_LINHAS
		::fIPB_PREENC	:= IPB->IPB_PREENC
		::fIPB_OK		:= IPB->IPB_OK
	endIf

	::loadFields()	
	
return

method loadFromIPA( cProcModel, cProcVer, cActivityID, cProcID, cSeqID ) Class TBPMForm
	local cFindKey
	local cFormID
	
	if ( cActivityID == NIL ) .or. ( cProcID == NIL )
		return .f.
	endIf
		
	if ( cProcModel == NIL ) .or. ( cProcVer == NIL )
		dbSelectArea("IPA")
		dbSetOrder(2) 
		cFindKey := xFilial("IPA")
		cFindKey += cProcID
		
		If !( dbSeek( cFindKey ) ) 
			return .f.
		endIf
		
		::fcProcModel := IPA->IPA_PROC
		::fcProcVer	  := IPA->IPA_VRPROC
	endIf
	
	if ( cSeqID == NIL )
		cQuery := "select max( IPA_SEQ ) SEQMAX from " + RetSqlName("IPA")
		cQuery += " where IPA_FILIAL = '" + xFilial("IPA") + "'"
		cQuery += " and IPA_PROC = '" + cProcModel + "'"
		cQuery += " and IPA_VRPROC = '" + cProcVer + "'"
		cQuery += " and IPA_ATIVID = '" + cActivityID + "'"
		cQuery += " and IPA_ID = '" + cProcID + "'"
		cQuery += " and D_E_L_E_T_ = ''"
		cQuery := ChangeQuery( cQuery )
			
		cQAlias := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cQAlias, .F., .T. )
		dbSelectArea( cQAlias )
		cSeqID := SEQMAX
		dbCloseArea()
	endIf
	
	dbSelectArea("IPA")
	dbSetOrder(1)

	cFindKey := xFilial("IPA")
	cFindKey += cProcModel
	cFindKey += cProcVer
	cFindKey += cActivityID
	cFindKey += cProcID	
	cFindKey += cSeqID
	
	If !( dbSeek( cFindKey ) )
		::fcMsgError := "Atividade nao encontrada."
		return .f.
	endIf

	dbSelectArea("IPK")
	dbSetOrder(3)

	cFindKey := xFilial("IPK")
	cFindKey += cProcID
		
	if ( dbSeek( cFindKey ) )
		
		if ( IPK->IPK_STATUS == "F" )
			::fcMsgError := "Processo Finalizado."
//			return .f.
		endIf
		
	endIf

	::fcCurUserID := IPA->IPA_POSTO					
	::faReference := {}

	dbSelectArea("IP5")
	dbSetOrder(1)
	
	cFindKey := xFilial("IP5")
	cFindKey += cProcModel
	cFindKey += cProcVer
	cFindKey += cActivityID
	
	if !( dbSeek( cFindKey ) )
		return .f.
	endIf

	cFormID := IP5->IP5_FORM
   
	if ( IPA->( IPA_DATAF ) == CtoD("/") ) .and. empty( IPA->( IPA_HORAF ) )
		dbSelectArea("IP7")
		dbSetOrder(2)
		
		cFindKey := xFilial("IP7")
		cFindKey += IP5->IP5_SHAPE
		cFindKey += PadR( "REFERENCIA", 30 )
	
		if ( dbSeek( cFindKey ) )
			dbSelectArea("IP8")
			dbSetOrder(1)
			cFindKey := xFilial("IP8")
			cFindKey += cProcModel
			cFindKey += cProcVer
			cFindKey += cActivityID
			cFindKey += IP7->IP7_SHAPE
			cFindKey += IP7->IP7_ITEM
				
			if ( dbSeek( cFindKey ) )
				aadd( ::faReference, left( alltrim(  IP8->IP8_VALOR ), 6 ) )
	
				dbSelectArea("IP5")
				dbSetOrder(1)
				
				cFindKey := xFilial("IP5")
				cFindKey += cProcModel
				cFindKey += cProcVer
				cFindKey += ::faReference[1]
				
				if dbSeek( cFindKey )
					aadd( ::faReference, IP5->IP5_FORM )
				else
					::faReference := {}
				endIf
				
			endIf
	
		endIf
		
	endIf

	::load( cFormID )

	::fcProcModel	:= cProcModel
	::fcProcVer		:= cProcVer
	::fcActivityID	:= cActivityID
	::fcProcID		:= cProcID
	::fcSeq			:= cSeqID

	::loadValues()

return .t.
     

method loadFields() Class TBPMForm
	::loadIPCFields()
	::loadIPDFields()
	::loadIPEFields()
return


method loadIPCFields() Class TBPMForm
	local cQuery
	local cAlias
	local aFields

	::faFields[ LEVEL_HEADER ] := {}	// CABEÇALHO
	
	if empty( ::getID() )
		return .f.
	endIf
				
	cQuery := "select * from " + RetSqlName( "IPC" )
	cQuery += " where IPC_FILIAL = '" + xFilial( "IPC" ) + "'"
	cQuery += " and   IPC_CODIGO = '" + ::fcID + "'"
	cQuery += " and   D_E_L_E_T_ = ''"
	cQuery += " order by IPC_ORDEM"
	cQuery := ChangeQuery( cQuery )
		
	cAlias := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAlias, .F., .T. )
	dbSelectArea( cAlias )
	dbGotop()	

	while !( eof() )
		aFields := Array( FIELDS_ITEMS_COUNT )

		aFields[ FIELD_NAME		 ] := IPC_NOME
		aFields[ FIELD_TYPE		 ] := IPC_TIPO
		aFields[ FIELD_SIZE		 ] := IPC_TAM
		aFields[ FIELD_DECIMALS	 ] := IPC_DEC
		aFields[ FIELD_ORDER		 ] := IPC_ORDEM
		aFields[ FIELD_CAPTION	 ] := IPC_DESC
		aFields[ FIELD_PICTURE	 ] := IPC_PICT
		aFields[ FIELD_KEYPRESS	 ] := IPC_KEY
		aFields[ FIELD_VALID		 ] := IPC_VALID
		aFields[ FIELD_INITVALUE ] := IPC_INIT
		aFields[ FIELD_VARIABLE	 ] := IPC_VAR
		aFields[ FIELD_OBJTYPE	 ] := IPC_OBJ
		aFields[ FIELD_ITEMS		 ] := IPC_CBOX
		aFields[ FIELD_VISIBLE	 ] := ( IPC_VISIV == "1" ) 
		aFields[ FIELD_ENABLED	 ] := ( IPC_EDIT == "1" )
		
		aFields[ FIELD_VALUE	] := "" 
		
		AAdd( ::faFields[ LEVEL_HEADER ], aFields )
		dbSkip()
	endDo
	
	dbCloseArea()
			
return .t.

method loadIPDFields() Class TBPMForm
	local cQuery
	local cAlias
	local aFields

	::faFields[ LEVEL_BODY ] := {}	// CORPO
	
	if empty( ::getID() )
		return .f.
	endIf
				
	cQuery := "select * from " + RetSqlName( "IPD" )
	cQuery += " where IPD_FILIAL = '" + xFilial( "IPD" ) + "'"
	cQuery += " and   IPD_CODIGO = '" + ::fcID + "'"
	cQuery += " and   D_E_L_E_T_ = ''"
	cQuery += " order by IPD_ORDEM"
	cQuery := ChangeQuery( cQuery )
		
	cAlias := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAlias, .F., .T. )
	dbSelectArea( cAlias )
	dbGotop()	

	while !( eof() )
		aFields := Array( FIELDS_ITEMS_COUNT )

		aFields[ FIELD_NAME		 ] := IPD_NOME
		aFields[ FIELD_TYPE		 ] := IPD_TIPO
		aFields[ FIELD_SIZE		 ] := IPD_TAM
		aFields[ FIELD_DECIMALS	 ] := IPD_DEC
		aFields[ FIELD_ORDER		 ] := IPD_ORDEM
		aFields[ FIELD_CAPTION	 ] := IPD_DESC
		aFields[ FIELD_PICTURE	 ] := IPD_PICT
		aFields[ FIELD_KEYPRESS	 ] := IPD_KEY
		aFields[ FIELD_VALID		 ] := IPD_VALID
		aFields[ FIELD_INITVALUE ] := IPD_INIT
		aFields[ FIELD_VARIABLE	 ] := IPD_VAR
		aFields[ FIELD_OBJTYPE	 ] := IPD_OBJ
		aFields[ FIELD_ITEMS		 ] := IPD_CBOX
		aFields[ FIELD_VISIBLE	 ] := ( IPD_VISIV == "1" ) 
		aFields[ FIELD_ENABLED	 ] := ( IPD_EDIT == "1" )
		
		aFields[ FIELD_VALUE	] := {}
		
		AAdd( ::faFields[ LEVEL_BODY ], aFields )
		dbSkip()
	endDo
	
	dbCloseArea()
			
return .t.

method loadIPEFields() Class TBPMForm
	local cQuery
	local cAlias
	local aFields

	::faFields[ LEVEL_FOOTER ] := {}	// RODA-PE
	
	if empty( ::getID() )
		return .f.
	endIf
				
	cQuery := "select * from " + RetSqlName( "IPE" )
	cQuery += " where IPE_FILIAL = '" + xFilial( "IPE" ) + "'"
	cQuery += " and   IPE_CODIGO = '" + ::fcID + "'"
	cQuery += " and   D_E_L_E_T_ = ''"
	cQuery += " order by IPE_ORDEM"
	cQuery := ChangeQuery( cQuery )
		
	cAlias := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAlias, .F., .T. )
	dbSelectArea( cAlias )
	dbGotop()	

	while !( eof() )
		aFields := Array( FIELDS_ITEMS_COUNT )

		aFields[ FIELD_NAME		 ] := IPE_NOME
		aFields[ FIELD_TYPE		 ] := IPE_TIPO
		aFields[ FIELD_SIZE		 ] := IPE_TAM
		aFields[ FIELD_DECIMALS	 ] := IPE_DEC
		aFields[ FIELD_ORDER		 ] := IPE_ORDEM
		aFields[ FIELD_CAPTION	 ] := IPE_DESC
		aFields[ FIELD_PICTURE	 ] := IPE_PICT
		aFields[ FIELD_KEYPRESS	 ] := IPE_KEY
		aFields[ FIELD_VALID		 ] := IPE_VALID
		aFields[ FIELD_INITVALUE ] := IPE_INIT
		aFields[ FIELD_VARIABLE	 ] := IPE_VAR
		aFields[ FIELD_OBJTYPE	 ] := IPE_OBJ
		aFields[ FIELD_ITEMS		 ] := IPE_CBOX
		aFields[ FIELD_VISIBLE	 ] := ( IPE_VISIV == "1" ) 
		aFields[ FIELD_ENABLED	 ] := ( IPE_EDIT == "1" )
		
		aFields[ FIELD_VALUE	] := "" 
		
		AAdd( ::faFields[ LEVEL_FOOTER ], aFields )
		dbSkip()
	endDo
	
	if ( ::fIPB_OBS )
		aFields := Array( FIELDS_ITEMS_COUNT )

		aFields[ FIELD_NAME		 ] := PadR( "IPH_OBS", 10 )
		aFields[ FIELD_TYPE		 ] := "1"
		aFields[ FIELD_SIZE		 ] := 254
		aFields[ FIELD_DECIMALS	 ] := 0
		aFields[ FIELD_ORDER		 ] := ""
		aFields[ FIELD_CAPTION	 ] := "Observação"
		aFields[ FIELD_PICTURE	 ] := ""
		aFields[ FIELD_KEYPRESS	 ] := ""
		aFields[ FIELD_VALID		 ] := ""
		aFields[ FIELD_INITVALUE ] := ""
		aFields[ FIELD_VARIABLE	 ] := ""
		aFields[ FIELD_OBJTYPE	 ] := "G"
		aFields[ FIELD_ITEMS		 ] := ""
		aFields[ FIELD_VISIBLE	 ] := .t.
		aFields[ FIELD_ENABLED	 ] := .t.
		aFields[ FIELD_VALUE		 ] := ""
		
		AAdd( ::faFields[ LEVEL_FOOTER ], aFields )		
	endIf
	
	dbCloseArea()
			
return .t.

	
method loadValues( cActivityID ) Class TBPMForm
	local lIPFEmpty := ::loadIPFValues( cActivityID )
	local lIPGEmpty := ::loadIPGValues( cActivityID )
	local lIPHEmpty := ::loadIPHValues( cActivityID )
return ( !( lIPFEmpty ) .or. !( lIPGEmpty ) .or. !( lIPHEmpty ) )


method loadIPFValues( cActivity ) Class TBPMForm
	local nPos
	local cQuery
	local cAlias
	local cField
	local uValue
	local lEmpty := .t.

	default cActivity := ::fcActivityID

   // criando um select para a tabela de cabeçalho
	cQuery := "select * from " + RetSqlName( "IPF" )
	cQuery += " where IPF_FILIAL = '" + xFilial( "IPF" ) + "'"
	cQuery += " and   IPF_CODFOR = '" + if( len( ::faReference ) > 0, ::faReference[2], ::fcID ) + "'"
	cQuery += " and   IPF_PROC = '"   + ::fcProcModel + "'"
	cQuery += " and   IPF_VRPROC = '" + ::fcProcVer + "'"
	cQuery += " and   IPF_ATIVID = '" + if( len( ::faReference ) > 0, ::faReference[1], cActivity ) + "'"
	cQuery += " and   IPF_SEQ = '"    + ::fcSeq + "'"
	cQuery += " and   IPF_ID = '"     + ::fcProcID + "'"
	cQuery += " and   D_E_L_E_T_ = ''"

	cQuery := ChangeQuery( cQuery )
	cAlias := GetNextAlias()
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAlias, .F., .T. )
	dbSelectArea( cAlias )
	dbGoTop()
	
	if !( eof() ) .and. !( bof() )
		lEmpty := .f.
		
		while !( eof() )
			uValue := IPF_VALOR
			cField := PadR( IPF_NOME, 10 )

			if ( nPos := AScan( ::faFields[ LEVEL_HEADER ], { |x| x[ FIELD_NAME ] == cField } ) ) > 0
				
				do case
					case ::faFields[ LEVEL_HEADER, nPos, FIELD_TYPE ] == "2" // NUMERICO
						uValue := AllTrim( uValue )
						uValue := if( empty( uValue ), 0, val( uValue ) )
						
					case ::faFields[ LEVEL_HEADER, nPos, FIELD_TYPE ] == "3" // LOGICO
						uValue := alltrim( uValue )
						uValue := if( empty( uValue ), .f., uValue )
						
						if !( valtype( uValue ) == "L" )
							uValue := if( lower( uValue ) $ "y|s|sim|si|t|.t.|true|1", .t., .f. )
						endIf
						
					case ::faFields[ LEVEL_HEADER, nPos, FIELD_TYPE ] == "4" // DATE
						uValue := SToD( AllTrim( uValue ) )
						
					case ::faFields[ LEVEL_HEADER, nPos, FIELD_TYPE ] == "5" // MEMO
						uValue := GetMemo(uValue)

					otherwise
						uValue := left( uValue, ::faFields[ LEVEL_HEADER, nPos, FIELD_SIZE ] )
						
				endCase
	
				::faFields[ LEVEL_HEADER, nPos, FIELD_VALUE ]   := uValue
//				::faFields[ LEVEL_HEADER, nPos, FIELD_ENABLED ] := 
			endIf
		
			dbSkip()
		endDo

	endIf
	
	dbCloseArea()

return lEmpty
	
method loadIPGValues( cActivity ) Class TBPMForm
	local nPos
	local n1, n2, nLinhas
	local cItem
	local cQuery
	local cAlias
	local cField
	local uValue
	local lEmpty := .t.

	default cActivity := ::fcActivityID

	cQuery := "select * from " + RetSqlName( "IPG" )
	cQuery += " where IPG_FILIAL = '" + xFilial( "IPG" ) + "'"
	cQuery += " and   IPG_CODFOR = '" + if( len( ::faReference ) > 0, ::faReference[2], ::fcID ) + "'"
	cQuery += " and   IPG_PROC = '"   + ::fcProcModel + "'"
	cQuery += " and   IPG_VRPROC = '" + ::fcProcVer + "'"
	cQuery += " and   IPG_ATIVID = '" + if( len( ::faReference ) > 0, ::faReference[1], cActivity ) + "'"
	cQuery += " and   IPG_SEQ = '"    + ::fcSeq + "'"
	cQuery += " and   IPG_ID = '"     + ::fcProcID + "'"
	cQuery += " and   D_E_L_E_T_ = ''"
	cQuery += " order by IPG_ITEM"
	
	cQuery := ChangeQuery( cQuery )
	cAlias := GetNextAlias()
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAlias, .F., .T. )
	dbSelectArea( cAlias )
	dbGoTop()

	for n1 := 1 to len( ::faFields[ LEVEL_BODY ] )
		::faFields[ LEVEL_BODY, n1, FIELD_VALUE ] := {}
	next
	
	if !( eof() ) .and. !( bof() )
		lIPGEmpty := .f.
		cItem := ""
		
		while !( eof() )
		
			if !( cItem == IPG_ITEM )
				cItem := IPG_ITEM
			
				for n1 := 1 to len( ::faFields[ LEVEL_BODY ] )

					do case
						case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "2" // NUMERICO
							uValue := 0

						case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "3" // LOGICO
							uValue := .f.

						case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "4" // DATA
							uValue := DtoC( CtoD("/") )

						otherwise
							uValue := space( ::faFields[ LEVEL_BODY, n1, FIELD_SIZE ] )

					endCase

					aadd( ::faFields[ LEVEL_BODY, n1, FIELD_VALUE ], uValue )
				next
				
			endIf
					
			uValue := IPG_VALOR 
			cField := PadR( IPG_NOME, 10 )

			if ( nPos := AScan( ::faFields[ LEVEL_BODY ], { |x| x[ FIELD_NAME ] == cField } ) ) > 0
				
				do case
					case ::faFields[ LEVEL_BODY, nPos, FIELD_TYPE ] == "2" // NUMERICO
						uValue := alltrim( uValue )
						uValue := if( empty( uValue ), 0, val( uValue ) )
						
					case ::faFields[ LEVEL_BODY, nPos, FIELD_TYPE ] == "3" // LOGICO
						uValue := alltrim( uValue )
						uValue := if( empty( uValue ), .f., uValue )
						
						if !( valtype( uValue ) == "L" )
							uValue := if( lower( uValue ) $ "y|s|sim|si|t|.t.|true|1", .t., .f. )
						endIf
						
					case ::faFields[ LEVEL_BODY, nPos, FIELD_TYPE ] == "4" // DATE
						uValue := SToD( AllTrim( uValue ) )
						
					otherwise
						uValue := left( uValue, ::faFields[ LEVEL_BODY, nPos, FIELD_SIZE ] )
						
				endCase
	
				::faFields[ LEVEL_BODY, nPos, FIELD_VALUE, len( ::faFields[ LEVEL_BODY, nPos, FIELD_VALUE ] ) ] := uValue
//				::faFields[ LEVEL_BODY, nPos, FIELD_ENABLED ] := ( IPA->IPA_DATAF == CToD( "/" ) )
			endIf

			dbSkip()
			
		endDo
		
	Endif
			
	dbCloseArea()

	for n2 := 1 to len( ::faFields[ LEVEL_BODY ] )
		
		nLinhas := ::fIPB_LINHAS - Len(::faFields[ LEVEL_BODY, n2, FIELD_VALUE])

		do case
			case ::faFields[ LEVEL_BODY, n2, FIELD_TYPE ] == "2" // NUMERICO
				uValue := 0

			case ::faFields[ LEVEL_BODY, n2, FIELD_TYPE ] == "3" // LOGICO
				uValue := .f.

			case ::faFields[ LEVEL_BODY, n2, FIELD_TYPE ] == "4" // DATA
				uValue := DtoC( CtoD("/") )

			otherwise
				uValue := space( ::faFields[ LEVEL_BODY, n2, FIELD_SIZE ] )
		endCase
	
		for n1 := 1 To nLinhas
			aadd( ::faFields[ LEVEL_BODY, n2, FIELD_VALUE ], uValue )
		next
			
	next

return lEmpty

method loadIPHValues( cActivity ) Class TBPMForm
	local nPos
	local cQuery
	local cAlias
	local cField
	local uValue
	local lEmpty := .t.

	default cActivity := ::fcActivityID

   // criando um select para a tabela de cabeçalho
	cQuery := "select * from " + RetSqlName( "IPH" )
	cQuery += " where IPH_FILIAL = '" + xFilial( "IPH" ) + "'"
	cQuery += " and   IPH_CODFOR = '" + if( len( ::faReference ) > 0, ::faReference[2], ::fcID ) + "'"
	cQuery += " and   IPH_PROC = '"   + ::fcProcModel + "'"
	cQuery += " and   IPH_VRPROC = '" + ::fcProcVer + "'"
	cQuery += " and   IPH_ATIVID = '" + if( len( ::faReference ) > 0, ::faReference[1], cActivity ) + "'"
	cQuery += " and   IPH_SEQ = '"    + ::fcSeq + "'"
	cQuery += " and   IPH_ID = '"     + ::fcProcID + "'"
	cQuery += " and   D_E_L_E_T_ = ''"

	cQuery := ChangeQuery( cQuery )
	cAlias := GetNextAlias()
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cAlias, .F., .T. )
	dbSelectArea( cAlias )
	dbGoTop()
	
	if !( eof() ) .and. !( bof() )
		lEmpty := .f.
		
		while !( eof() )
			uValue := IPH_VALOR
			cField := PadR( IPH_NOME, 10 )

			if ( nPos := AScan( ::faFields[ LEVEL_FOOTER ], { |x| x[ FIELD_NAME ] == cField } ) ) > 0
				
				do case
					case ::faFields[ LEVEL_FOOTER, nPos, FIELD_TYPE ] == "2" // NUMERICO
						uValue := alltrim( uValue )
						uValue := if( empty( uValue ), 0, val( uValue ) )
						
					case ::faFields[ LEVEL_FOOTER, nPos, FIELD_TYPE ] == "3" // LOGICO
						uValue := alltrim( uValue )
						uValue := if( empty( uValue ), .f., uValue )
						
						if !( valtype( uValue ) == "L" )
							uValue := if( lower( uValue ) $ "y|s|sim|si|t|.t.|true|1", .t., .f. )
						endIf
						
					case ::faFields[ LEVEL_FOOTER, nPos, FIELD_TYPE ] == "4" // DATE
						uValue := SToD( AllTrim( uValue ) )
						
					case ::faFields[ LEVEL_FOOTER, nPos, FIELD_TYPE ] == "5" // MEMO
						uValue := GetMemo(uValue)
						
					otherwise
						uValue := left( uValue, ::faFields[ LEVEL_FOOTER, nPos, FIELD_SIZE ] )

				endCase
	
				::faFields[ LEVEL_FOOTER, nPos, FIELD_VALUE ]   := uValue
//				::faFields[ LEVEL_FOOTER, nPos, FIELD_ENABLED ] := ( IPA->IPA_DATAF == CToD( "/" ) )
			endIf
		
			dbSkip()
		endDo

	endIf
	
	dbCloseArea()

return lEmpty


method saveValues( cSeq ) Class TBPMForm
	local n1, n2
	local cValue
	local cFindKey
	
	default cSeq := ::getSequence()
		
	begin transaction

		dbSelectArea("IPF")
		dbSetOrder(2)
	
		for n1 := 1 to len( ::faFields[ LEVEL_HEADER ] )
			cFindKey := xFilial("IPF")
			cFindKey += ::getID()
			cFindKey += ::getProcModel():getID()
			cFindKey += ::getProcModel():getVersion()
			cFindKey += ::getActivity():getID()
			cFindKey += cSeq
			cFindKey += ::getProcess():getID()
			cFindKey += ::faFields[ LEVEL_HEADER, n1, FIELD_NAME ]

			if dbSeek( cFindKey )
				RecLock( "IPF", .f. )	
			else
				RecLock( "IPF", .t. )
				IPF->IPF_FILIAL	:= xFilial("IPF")
				IPF->IPF_CODFOR	:= ::getID()
				IPF->IPF_PROC		:= ::getProcModel():getID()
				IPF->IPF_VRPROC	:= ::getProcModel():getVersion()
				IPF->IPF_ATIVID	:= ::getActivity():getID()
				IPF->IPF_SEQ		:= cSeq
				IPF->IPF_ID			:= ::getProcess():getID()
				IPF->IPF_NOME		:= ::faFields[ LEVEL_HEADER, n1, FIELD_NAME ]
			endIf
			
			cValue := AsString( ::faFields[ LEVEL_HEADER, n1, FIELD_VALUE ] )

			do case
					
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "4" // DATA
					IPF->IPF_VALOR := DtoS( CToD( cValue ) )
					
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "5" // MEMO
					GravaMemo (cValue, "IPF", "IPF_VALOR")
					
				otherwise
					IPF->IPF_VALOR := cValue
			endcase
				
			MsUnlock()			
		next
		
		dbSelectArea("IPG")
		dbSetOrder(2)

		for n1 := 1 to len( ::faFields[ LEVEL_BODY ] )
		
			for n2 := 1 to len( ::faFields[ LEVEL_BODY, n1, FIELD_VALUE ] )
				cFindKey := xFilial("IPG")
				cFindKey += ::getID()
				cFindKey += ::getProcModel():getID()
				cFindKey += ::getProcModel():getVersion()
				cFindKey += ::getActivity():getID()
				cFindKey += cSeq
				cFindKey += ::getProcess():getID()
				cFindKey += strzero( n2,3 )
				cFindKey += ::faFields[ LEVEL_BODY, n1, FIELD_NAME ]
	
				if dbSeek( cFindKey )
					RecLock( "IPG", .f. )	
				else
					RecLock( "IPG", .t. )
					IPG->IPG_FILIAL	:= xFilial("IPG")
					IPG->IPG_CODFOR	:= ::getID()
					IPG->IPG_PROC		:= ::getProcModel():getID()
					IPG->IPG_VRPROC	:= ::getProcModel():getVersion()
					IPG->IPG_ATIVID	:= ::getActivity():getID()
					IPG->IPG_SEQ		:= cSeq
					IPG->IPG_ID			:= ::getProcess():getID()
					IPG->IPG_ITEM		:= strzero( n2,3 )
					IPG->IPG_NOME		:= ::faFields[ LEVEL_BODY, n1, FIELD_NAME ]
				endIf

				cValue := AsString( ::faFields[ LEVEL_BODY, n1, FIELD_VALUE, n2 ] )

				do case
					case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "4" // DATA
						IPG->IPG_VALOR := DtoS( CToD( cValue ) )
					otherwise
						IPG->IPG_VALOR := cValue
				endcase
					
				MsUnlock()
			next
				
		next

		dbSelectArea("IPH")
		dbSetOrder(2)

		for n1 := 1 to len( ::faFields[ LEVEL_FOOTER ] )
			cFindKey := xFilial("IPH")
			cFindKey += ::getID()
			cFindKey += ::getProcModel():getID()
			cFindKey += ::getProcModel():getVersion()
			cFindKey += ::getActivity():getID()
			cFindKey += cSeq
			cFindKey += ::getProcess():getID()
			cFindKey += ::faFields[ LEVEL_FOOTER, n1, FIELD_NAME ]

			if dbSeek( cFindKey )
				RecLock( "IPH", .f. )	
			else
				RecLock( "IPH", .t. )
				IPH->IPH_FILIAL	:= xFilial("IPH")
				IPH->IPH_CODFOR	:= ::getID()
				IPH->IPH_PROC		:= ::getProcModel():getID()
				IPH->IPH_VRPROC	:= ::getProcModel():getVersion()
				IPH->IPH_ATIVID	:= ::getActivity():getID()
				IPH->IPH_SEQ		:= cSeq
				IPH->IPH_ID			:= ::getProcess():getID()
				IPH->IPH_NOME		:= ::faFields[ LEVEL_FOOTER, n1, FIELD_NAME ]
			endIf

			cValue := AsString( ::faFields[ LEVEL_FOOTER, n1, FIELD_VALUE ] )

			do case
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "4" // DATA
					IPH->IPH_VALOR := DtoS( CToD( cValue ) )
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "5" // MEMO
					GravaMemo (cValue, "IPH", "IPH_VALOR")
				otherwise
					IPH->IPH_VALOR := cValue
			endcase
				
			MsUnlock()
		next
		
	end transaction
	
return .t.


method savePostValues() Class TBPMForm
	local n1, n2
	local nPos
	local cValue
	local uValue
	local cFindKey
	local cFieldName
		
	for n1 := 1 to len( ::faFields[ LEVEL_HEADER ] )
		cFieldName := lower( "cab_" + alltrim( ::faFields[ LEVEL_HEADER, n1, FIELD_NAME ] ) )
		if AScan( HttpPost->APost, { |x| lower( x ) == cFieldName } ) > 0
			cValue := &( "HttpPost->" + cFieldName ) 
			do case
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "2" // NUMERICO
					cValue := AllTrim( cValue )
					uValue := if( empty( cValue ), 0, val( cValue ) )
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "3" // LOGICO
					cValue := alltrim( cValue )
					uValue := if( lower( cValue ) $ "y|s|sim|si|t|.t.|true|1", .t., .f. )
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "4" // DATE
					uValue := SToD( AllTrim( cValue ) )
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "5" // MEMO
					uValue := cValue
				otherwise
					uValue := left( cValue, ::faFields[ LEVEL_HEADER, n1, FIELD_SIZE ] )
			endCase
		else
			do case
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "3" // LOGICO
					uValue := .F.
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "2" // NUMERICO
					uValue := 0
				case ::faFields[ LEVEL_HEADER, n1, FIELD_TYPE ] == "4" // DATE
					uValue := Ctod("//")
				otherwise
					uValue := Nil
			endcase
		endIf
		if !( valtype( uValue ) == "U" )
			::faFields[ LEVEL_HEADER, n1, FIELD_VALUE ] := uValue
		endIf
	next

	for n1 := 1 to len( ::faFields[ LEVEL_BODY ] )
		for n2 := 1 to ::fIPB_LINHAS
			cFieldName := lower( "cor_" + alltrim( ::faFields[ LEVEL_BODY, n1, FIELD_NAME ] ) + "_" + strzero( n2,3 ) )
			if AScan( HttpPost->APost, { |x| lower( x ) == cFieldName } ) > 0
				cValue := &( "HttpPost->" + cFieldName ) 
				do case
					case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "2" // NUMERICO
						cValue := AllTrim( cValue )
						uValue := if( empty( cValue ), 0, val( cValue ) )
					case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "3" // LOGICO
						cValue := alltrim( cValue )
						uValue := if( lower( cValue ) $ "y|s|sim|si|t|.t.|true|1", .t., .f. )
					case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "4" // DATE
						uValue := SToD( AllTrim( cValue ) )
					case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "5" // MEMO
						uValue := cValue
					otherwise
						uValue := left( cValue, ::faFields[ LEVEL_BODY, n1, FIELD_SIZE ] )
				endCase
			else
				do case
					case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "3" // LOGICO
						uValue := .F.
					case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "2" // NUMERICO
						uValue := 0
					case ::faFields[ LEVEL_BODY, n1, FIELD_TYPE ] == "4" // DATE
						uValue := Ctod("//")
					otherwise
						uValue := Nil
				endcase
			endIf
			if !( valtype( uValue ) == "U" )
				::faFields[ LEVEL_BODY, n1, FIELD_VALUE, n2 ] := uValue
			endIf
		next
	next

	for n1 := 1 to len( ::faFields[ LEVEL_FOOTER ] )
		cFieldName := lower( "rod_" + alltrim( ::faFields[ LEVEL_FOOTER, n1, FIELD_NAME ] ) )
		if AScan( HttpPost->APost, { |x| lower( x ) == cFieldName } ) > 0
			cValue := &( "HttpPost->" + cFieldName ) 
			do case
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "2" // NUMERICO
					cValue := AllTrim( cValue )
					uValue := if( empty( cValue ), 0, val( cValue ) )
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "3" // LOGICO
					cValue := alltrim( cValue )
					uValue := if( lower( cValue ) $ "y|s|sim|si|t|.t.|true|1", .t., .f. )
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "4" // DATE
					uValue := SToD( AllTrim( cValue ) )
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "5" // MEMO
					uValue := cValue
				otherwise
					uValue := left( cValue, ::faFields[ LEVEL_FOOTER, n1, FIELD_SIZE ] )
			endCase 
		else
			do case
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "3" // LOGICO
					uValue := .F.
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "2" // NUMERICO
					uValue := 0
				case ::faFields[ LEVEL_FOOTER, n1, FIELD_TYPE ] == "4" // DATE
					uValue := Ctod("//")
				otherwise
					uValue := Nil
			endcase
		endIf
		if !( valtype( uValue ) == "U" )
			::faFields[ LEVEL_FOOTER, n1, FIELD_VALUE ] := uValue
		endIf
	next
	
	cFieldName := "btn_result"
	
	if AScan( HttpPost->APost, { |x| lower( x ) == cFieldName } ) > 0
		
		if !( valtype( cValue := &( "HttpPost->" + cFieldName ) ) == "U" )
			::getActivity():setResult( cValue )
		endIf
		
	endIf

return .t.

method getHeaderTable() Class TBPMForm
	local n1, n2
	local cTable	:= ""
	local aFields	:= {}
	local lEnabled	:= .t.

	if !( ::isPreview() )

		if !( IPA->IPA_DATAF == CToD( "/" ) ) .and. !empty( ::fcActivityID )
			lEnabled := .f.
			cTable += '<table width="100%" height="30" border="0" align="center" cellpadding="0" cellspacing="0" bgcolor="#FF6600">' + CRLF
			cTable += '<tr>' + CRLF
			cTable += '<td width="130" height="11"><font size="1"><strong><font face="Tahoma">'
			cTable += 'Status do Processo'
			cTable += ':</font></strong></font></td>' + CRLF
			cTable += '<td width="107"><font size="1"><strong><font color="#FFFFFF" face="Tahoma">'
			
			if ( IPK->IPK_STATUS == "F" )
				cTable += "FINALIZADO"
			elseIf( IPK->IPK_STATUS == "B" )
				cTable += 'BLOQUEADO'
			else
				cTable += 'NORMAL'
			endIf
			
			cTable += '</font></strong></font></td>' + CRLF
			cTable += '<td width="130" height="11"><font size="1"><strong><font face="Tahoma">'
			cTable += 'Status da Tarefa'
			cTable += ':</font></strong></font></td>' + CRLF
			cTable += '<td width="107"><font size="1"><strong><font color="#FFFFFF" face="Tahoma">'		
			cTable += 'CONCLUÍDO'
			cTable += '</font></strong></font></td>' + CRLF
			cTable += '<td width="130"><font size="1"><strong><font face="Tahoma">'
			cTable += 'Data da conclusão'
			cTable += ':</font></strong></font></td>' + CRLF
			cTable += '<td width="388"><font size="1"><strong><font face="Tahoma"><font color="#FFFFFF">'
			cTable += DtoC( IPA->IPA_DATAF )
			cTable += '</font></font></strong></font></td>' + CRLF
			cTable += '</tr>'
			cTable += '<tr>'
			cTable += '<td width="130" height="11"><font size="1"><strong><font face="Tahoma">'
			cTable += 'Horário'
			cTable += ':</font></strong></font></td>' + CRLF
			cTable += '<td width="107"><font size="1"><strong><font face="Tahoma"><font color="#FFFFFF">'
			cTable += IPA->IPA_HORAF
			cTable += '</font></font></strong></font></td>' + CRLF
			cTable += '<td width="130"><font size="1"><strong><font face="Tahoma">'
			cTable += 'Responsável'
			cTable += ':</font></strong></font></td>' + CRLF
			cTable += '<td width="388"><font size="1"><strong><font face="Tahoma"><font color="#FFFFFF">'
	
			If PswSeek( IPA->IPA_POSTO )
				cTable += upper( alltrim( PswRet()[1][4] ) )
			else
				cTable += ''
			endIf
			
			cTable += '</font></font></strong></font></td>' + CRLF
			cTable += '</tr>' + CRLF
			cTable += '</table>' + CRLF
		endIf
		
	endIf
					
	for n1 := 1 to len( ::faFields[ LEVEL_HEADER ] )
		::faFields[ LEVEL_HEADER, n1, FIELD_ENABLED ] := if( lEnabled, ::faFields[ LEVEL_HEADER, n1, FIELD_ENABLED ], lEnabled )

		if ( ::faFields[ LEVEL_HEADER, n1, FIELD_VISIBLE ] )
			aadd( aFields, ::faFields[ LEVEL_HEADER, n1 ] )
		endIf
		
	next
	
	if len( aFields ) == 0
		return cTable
	endIf
	
	cTable += '<table width="100%" border="0" cellpadding="0" cellspacing="10" id="cabecalho">' + CRLF 
	cTable += '<tr>' + CRLF 
	cTable += '<td valign="top">' + CRLF 
	cTable += '<table width="100%" border="0" align="center" cellpadding="0" cellspacing="0">' + CRLF 
	
	n1 := 1
	
	while n1 <= len( aFields )
		cTable += '<tr>' + CRLF
	
		// titulos dos campos	
		for n2 := n1 to min( n1 + 1, len( aFields ) )
			cTable += '<td width="184" height="10" valign="top">'
			cTable += '<strong><font size="1" face="Tahoma">'
			cTable += AllTrim( aFields[ n2, FIELD_CAPTION ] ) + ":"
			cTable += '</font></strong></td>' + CRLF
		next
		
		cTable += '</tr>' + CRLF
		cTable += '<tr>' + CRLF
		
		// campos e valores
		for n2 := n1 to min( n1 + 1, len( aFields ) )
			cTable += '<td width="50%" height="15" valign="top">'
			
			if ( aFields[ n2, FIELD_VISIBLE ] )

				if aFields[ n2, FIELD_OBJTYPE ] == "C" // Combobox
					cTable += ::getSelectTag( ;
						"cab_" + lower( alltrim( aFields[ n2, FIELD_NAME ] ) ),;
						aFields[ n2, FIELD_ENABLED ],;
						WFTokenChar( aFields[ n2, FIELD_ITEMS ], ";" ) )
				else

					if aFields[ n2, FIELD_TYPE ] == "5"
						cTable += ::getTextAreaTag( ;
							"cab_" + lower( alltrim( aFields[ n2, FIELD_NAME ] ) ),;
							aFields[ n2, FIELD_ENABLED ],;
							alltrim( aFields[ n2, FIELD_VALUE ] ) )
					else
						cTable += ::getInputTag( ;
							"cab_" + lower( allTrim( aFields[ n2, FIELD_NAME ] ) ),;
							aFields[ n2, FIELD_ENABLED ],;
							aFields[ n2, FIELD_VALUE ],;
							aFields[ n2, FIELD_SIZE ],;
							aFields[ n2, FIELD_TYPE ] )
					endIf
					
				endIf
				
			endIf
	
			cTable += '</td>' + CRLF					
		next
		
		cTable += '</tr>' + CRLF
		n1 += 2
	endDo

	cTable += '</table>' + CRLF
	cTable += '</td>' + CRLF 
	cTable += '</tr>' + CRLF 
	cTable += '</table>' + CRLF 
                    	
return cTable

method getBodyTable() Class TBPMForm
	local n1, n2
	local nMaxRows := 0
	local cTable := ""
	local aFields	:= {}
	local lEnabled	:= .t.
	
	if !( ::isPreview() )

		if !( IPA->IPA_DATAF == CToD( "/" ) ) .and. !empty( ::fcActivityID )
			lEnabled := .f.
		endIf
		
	endIf
	
	for n1 := 1 to len( ::faFields[ LEVEL_BODY ] )
		::faFields[ LEVEL_BODY, n1, FIELD_ENABLED ] := if( lEnabled, ::faFields[ LEVEL_BODY, n1, FIELD_ENABLED ], lEnabled )

		if ( ::faFields[ LEVEL_BODY, n1, FIELD_VISIBLE ] )
			aadd( aFields, ::faFields[ LEVEL_BODY, n1 ] )
		endIf
		
	next
	
	if len( aFields ) == 0
		return cTable
	endIf	

	cTable += '<table width="100%" border="0" cellpadding="0" cellspacing="10" id="corpo">' + CRLF
	cTable += '<tr>' + CRLF
	cTable += '<td valign="top"><div class="divscrollable">' + CRLF
	cTable += '<table class="body_table_rows" width="100%" border="1" align="center" cellpadding="0" cellspacing="0" bordercolor="#999999">' + CRLF 
	cTable += '<tr nowrap class="body_table_title">' + CRLF

	// titulos dos campos	
	for n1 := 1 to len( aFields )
//		cTable += '<td width="100" height="20">'
		cTable += '<td>'
		cTable += AllTrim( aFields[ n1, FIELD_CAPTION ] )
		cTable += '</td>' + CRLF
		nMaxRows := max( len( aFields[ n1, FIELD_VALUE ] ), nMaxRows )
	next
	
	cTable += '</tr>' + CRLF

	// campos e valores
	for n1 := 1 to nMaxRows
		cTable += '<tr nowrap class="body_table_rows">' + CRLF

		for n2 := 1 to len( aFields )
			cTable += '<td>'

			if aFields[ n2, FIELD_OBJTYPE ] == "C" // Combobox
				cTable += ::getSelectTag( ;
					"cor_" + lower( alltrim( aFields[ n2, FIELD_NAME ] ) ) + '_' + strzero( n1,3 ),;
					aFields[ n2, FIELD_ENABLED ],;
					WFTokenChar( aFields[ n2, FIELD_ITEMS ], ";" ) )
			else
			
				if aFields[ n2, FIELD_TYPE ] == "5" 
					cTable += ::getTextAreaTag( ;
						"cor_" + lower( alltrim( aFields[ n2, FIELD_NAME ] ) ),;
						aFields[ n2, FIELD_ENABLED ],;
						alltrim( aFields[ n2, FIELD_VALUE ] ) )
				else
					cTable += ::getInputTag( ;
						"cor_" + lower( allTrim( aFields[ n2, FIELD_NAME ] ) ) + '_' + strzero( n1,3 ),;
						aFields[ n2, FIELD_ENABLED ],;
						aFields[ n2, FIELD_VALUE, n1 ],;
						aFields[ n2, FIELD_SIZE ],;
						aFields[ n2, FIELD_TYPE ] )
				endIf
				
			endIf
			
			cTable += '</td>' + CRLF
		next
		    
		cTable += '</tr>' + CRLF
	next
		
	cTable += '</table>' + CRLF
	cTable += '</div></td>' + CRLF
	cTable += '</tr>' + CRLF
	cTable += '</table>' + CRLF
                    	
return cTable

method getBaseBoardTable() Class TBPMForm
	local n1, n2
	local cTable	:= ""
	local aFields	:= {}
	local lEnabled	:= .t.

	if !( ::isPreview() )
	
		if !( IPA->IPA_DATAF == CToD( "/" ) ) .and. !empty( ::fcActivityID )
			lEnabled := .f.
		endIf
		
	endIf
	
	for n1 := 1 to len( ::faFields[ LEVEL_FOOTER ] )
		::faFields[ LEVEL_FOOTER, n1, FIELD_ENABLED ] := if( lEnabled, ::faFields[ LEVEL_FOOTER, n1, FIELD_ENABLED ], lEnabled )

		if ( ::faFields[ LEVEL_FOOTER, n1, FIELD_VISIBLE ] )
			aadd( aFields, ::faFields[ LEVEL_FOOTER, n1 ] )
		endIf
		
	next
	
	if len( aFields ) == 0
		return cTable
	endIf	
	
	cTable += '<table width="100%" border="0" cellpadding="0" cellspacing="10" id="rodape">' + CRLF
	cTable += '<tr>' + CRLF
	cTable += '<td valign="bottom">' + CRLF
	cTable += '<table width="100%" border="0" align="center" cellpadding="0" cellspacing="0">' + CRLF 
	
	n1 := 1
	
	while n1 <= len( aFields )
		cTable += '<tr>' + CRLF
	
		// titulos dos campos	
 		for n2 := n1 to min( n1 + 1, len( aFields ) )
			cTable += '<td valign="top">'
			cTable += '<strong><font size="1" face="Tahoma">'
			cTable += AllTrim( aFields[ n2, FIELD_CAPTION ] ) + ":"
			cTable += '</font></strong></td>' + CRLF
		next

		cTable += '</tr>' + CRLF                   
		cTable += '<tr>' + CRLF

		for n2 := n1 to min( n1 + 1, len( aFields ) )
			cTable += '<td width="50%" valign="top">'
			
			if aFields[ n2, FIELD_OBJTYPE ] == "C" // Combobox
				cTable += ::getSelectTag( ;
					"rod_" + lower( alltrim( aFields[ n2, FIELD_NAME ] ) ),;
					aFields[ n2, FIELD_ENABLED ],;
					WFTokenChar( aFields[ n2, FIELD_ITEMS ], ";" ) )
			else

				if ( alltrim( aFields[ n2, FIELD_NAME ] ) == "IPH_OBS" ) .or. ( aFields[ n2, FIELD_TYPE ] == "5" )
					cTable += ::getTextAreaTag( ;
						"rod_" + lower( alltrim( aFields[ n2, FIELD_NAME ] ) ),;
						aFields[ n2, FIELD_ENABLED ],;
						alltrim( aFields[ n2, FIELD_VALUE ] ) )
				else	
					cTable += ::getInputTag( ;
						"rod_" + lower( allTrim( aFields[ n2, FIELD_NAME ] ) ),;
						aFields[ n2, FIELD_ENABLED ],;
						aFields[ n2, FIELD_VALUE ],;
						aFields[ n2, FIELD_SIZE ],;
						aFields[ n2, FIELD_TYPE ] )
				endIf
				
			endIf

			cTable += '</td>' + CRLF					
		next
		
		cTable += '</tr>' + CRLF
		n1 += 2
	endDo
	
	cTable += '</table>' + CRLF
	cTable += '</td>' + CRLF
	cTable += '</tr>' + CRLF
	cTable += '</table>' + CRLF
                    	
return cTable

method getButtons() Class TBPMForm
	local cTable := ""

	if ( len( ::faFields[ LEVEL_HEADER ] ) == 0 ) .and. ( len( ::faFields[ LEVEL_BODY ] ) == 0 ) .and. ;
		( len( ::faFields[ LEVEL_FOOTER ] ) == 0 ) .or. !( IPA->IPA_DATAF == CToD( "/" ) )
		return cTable
	endIf

	cTable += '<table width="' + alltrim( str( if( ::fIPB_DOCS, 270, 180 ) ) ) + '" border="0" align="center" cellpadding="0" cellspacing="0" id="botoes">' + CRLF
	cTable += '<tr>' + CRLF
    
	//Verifica se é a primeira vez que o formulário é executado em um determinado processo. 
	//Caso haja valor nas tabelas IPG, IPF ou IPF, a função loadValues() retorna .T. 
	if  ( ::loadValues() ) .And. ( ::fIPB_APROV ) 
		// botao [ Aprovar ]
		cTable += '<td width="90"><div align="center"><a href="#" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('
		cTable += "'btnAprovar','','bpm/imagens/btnaprovar2.png',1)"
		cTable += '" onClick="MM_postAction('
		cTable += "'btnAprovar')"
		cTable += '"><img src="bpm/imagens/btnaprovar1.png" alt="'
		cTable += "Aprovar solicitação"
		cTable += '" name="btnAprovar" width="80" height="20" border="0" id="btnAprovar"></a></div></td>'
		// botao [ Rejeitar ]
		cTable += '<td width="90"><div align="center"><a href="#" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('
		cTable += "'btnRejeitar','','bpm/imagens/btnrejeitar2.png',1)"
		cTable += '" onClick="MM_postAction('
		cTable += "'btnRejeitar')"
		cTable += '"><img src="bpm/imagens/btnrejeitar1.png" alt="'
		cTable += "Rejeitar solicitação"
		cTable += '" name="btnRejeitar" width="80" height="20" border="0" id="btnRejeitar"></a></div></td>'
	else
		// botao [ Confirmar ]
		cTable += '<td width="90"><div align="center"><a href="#" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('
		cTable += "'btnConfirmar','','bpm/imagens/btnconfirmar2.png',1)"
		cTable += '" onClick="MM_postAction('
		cTable += "'btnConfirmar')"
		cTable += '"><img src="bpm/imagens/btnconfirmar1.png" alt="'
		cTable += "Confirma aprovação"
		cTable += '" name="btnConfirmar" width="80" height="20" border="0" id="btnConfirmar"></a></div></td>'
	endIf
			  
			
	if ( ::fIPB_DOCS ) // arquivo anexos...
		// botao [ Anexos... ]
		cTable += '<td width="110"><div align="center"><a href="#" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('
		cTable += "'btnAnexar','','bpm/imagens/btnanexar2.png',1)"
		cTable += '" onClick="MM_postAction('
		cTable += "'btnAnexar')"
		cTable += '"><img src="bpm/imagens/btnanexar.png" alt="'
		cTable += "Anexar documento..."
		cTable += '" name="btnAnexar" width="99" height="25" border="0" id="btnAnexar"></a></div></td>'
	endIf
	
	cTable += '</tr>' + CRLF
	cTable += '</table>' + CRLF

return cTable

method getInputTag( cFieldName, lEnabled, cValue, nSize, cType ) Class TBPMForm
	local cTag
	local uValue
	
	default cFieldName := "input", lEnabled := .t., cValue := "", nSize := 1, cType := "text"

	do case
		case cType == "2" // NUMERICO
			uValue := xBIConvTo("N",cValue)
		case cType =="3" // LOGICO
			uValue := xBIConvTo("L",cValue)
		case cType =="4" // DATE
			uValue := xBIConvTo("D",cValue)
		case cType =="5" // MEMO
			uValue := cValue
		otherwise
			uValue := left( cValue, nSize )
	endCase
										
	cTag := '<input name="' + cFieldName + '" '
	cTag += 'id="' + cFieldName + '" '

	if cType == "2"  // numerico
		cTag += 'dir="rtl" '
	endIf
		
	if cType == "3"  // logico
		cTag += 'type="checkbox" '
		cTag += if( uValue, 'checked ', "" )		
	else
		cTag += 'type="text" '
		cTag += 'size="' + alltrim( str( nSize ) ) + '" '
		cTag += 'maxlength="' + alltrim( str( nSize ) ) + '" '
	endIf

	if !( lEnabled )
		cTag += 'disabled '
	endIf

	cTag += 'value="'
	
	if cType == "3"  // logico
		cTag += ".T."
	else
		cTag += AsString( uValue )
	endIf
	
	cTag += '">'
	
return cTag

method getSelectTag( cFieldName, lEnabled, aOptions ) Class TBPMForm
	local n, nPos
	local cTag
	
	default cFieldName := "select", lEnabled := .t., aOptions := {}
	
	cFieldName := lower( alltrim( cFieldName ) )
	
	cTag := '<select name="' + cFieldName + '" '
	
	if !( lEnabled )
		cTag += 'disabled '
	endIf
	
	cTag += '>'

	for n := 1 to len( aOptions )
		cTag += '<option value="'
		
		if ( nPos := at( "=", aOptions[ n ] ) ) > 0
			cTag += left( aOptions[ n ], nPos -1 )
			cTag += '">'
			cTag += alltrim( substr( aOptions[ n ], nPos +1 ) )
		else
			cTag += '">'
		endIf
		
		cTag += '</option>'
	next		
	
	cTag += '</select>'
return cTag

method getTextAreaTag( cFieldName, lEnabled, uValue ) Class TBPMForm
	local cTag
	
	default cFieldName := "textarea", lEnabled := .t., uValue := ""
	
	cFieldName := lower( alltrim( cFieldName ) )
	
	cTag := '<textarea name="' + cFieldName + '" '

	if !( lEnabled )
		cTag += 'disabled '
	endIf

	cTag += 'style="width:100%;height:100" >'
	cTag += AsString( uValue )
	cTag += '</textarea>'

return cTag

method getInputHidden() Class TBPMForm
	local n
	local cInputTag := ""
	
	if !( ::isPreview() )
		cInputTag += '<input type="hidden" name="BTN_Result"		value="'												+ '">' + CRLF
		cInputTag += '<input type="hidden" name="BPM_Empresa"		value="' + cEmpAnt 								+ '">' + CRLF
		cInputTag += '<input type="hidden" name="BPM_Filial"		value="' + cFilAnt 								+ '">' + CRLF
		cInputTag += '<input type="hidden" name="BPM_ProcID"		value="' + ::getProcess():getID() 			+ '">' + CRLF
		cInputTag += '<input type="hidden" name="BPM_ProcModel"	value="' + ::getProcModel():getID() 		+ '">' + CRLF
		cInputTag += '<input type="hidden" name="BPM_ProcVer"		value="' + ::getProcModel():getVersion()	+ '">' + CRLF
		cInputTag += '<input type="hidden" name="BPM_Activity"	value="' + ::getActivity():getID() 			+ '">' + CRLF
		cInputTag += '<input type="hidden" name="BPM_Sequence"	value="' + ::getSequence() 					+ '">' + CRLF
		cInputTag += '<input type="hidden" name="BPM_UserID"		value="' + ::getProcess():getCurUserID()	+ '">' + CRLF
	endIf
	
	for n := 1 to len( ::faFields[ LEVEL_HEADER ] )
	
		if !( ::faFields[ LEVEL_HEADER, n, FIELD_VISIBLE ] )
			cInputTag += '<input type="hidden" name="'
			cInputTag += ::faFields[ LEVEL_HEADER, n, FIELD_NAME ]
			cInputTag += '"		value="'
			cInputTag += AsString( ::faFields[ LEVEL_HEADER, n, FIELD_VALUE ] )
			cInputTag += '">' + CRLF
		endIf
		
	next

	for n := 1 to len( ::faFields[ LEVEL_BODY ] )

		if !( ::faFields[ LEVEL_BODY, n, FIELD_VISIBLE ] )
			cInputTag += '<input type="hidden" name="'
			cInputTag += ::faFields[ LEVEL_BODY, n, FIELD_NAME ]
			cInputTag += '"		value="'
			cInputTag += AsString( ::faFields[ LEVEL_BODY, n, FIELD_VALUE ] )
			cInputTag += '">' + CRLF
		endIf

	next

	for n := 1 to len( ::faFields[ LEVEL_FOOTER ] )

		if !( ::faFields[ LEVEL_FOOTER, n, FIELD_VISIBLE ] )
			cInputTag += '<input type="hidden" name="'
			cInputTag += ::faFields[ LEVEL_FOOTER, n, FIELD_NAME ]
			cInputTag += '"		value="'
			cInputTag += AsString( ::faFields[ LEVEL_FOOTER, n, FIELD_VALUE ] )
			cInputTag += '">' + CRLF
		endIf

	next
		
return cInputTag

method getName() Class TBPMForm
return ::fIPB_NOME

method getTitle() Class TBPMForm
return if( empty( ::fIPB_DESCR ), ::fIPB_NOME, ::fIPB_DESCR )

method getID() Class TBPMForm
return ::fcID

method getShape() Class TBPMForm
return ::foShape

method getActivity() Class TBPMForm
return if( ::getShape() == nil, nil, ::getShape():getActivity() )

method getProcess() Class TBPMForm
return if( ::getShape() == nil, nil, ::getActivity():getProcess() )

method getProcModel() Class TBPMForm
return if( ::getShape() == nil, nil, ::getActivity():getProcModel() )

method getSequence() Class TBPMForm
return if( ::getShape() == nil, nil, ::getActivity():getSequence() )

method getCurUserID() Class TBPMForm
return if( ::getShape() == nil, nil, ::getShape():getActivity():getProcess():getCurUserID() )

method getMsgError( nError ) Class TBPMForm
/*	local cMsg
	do case
		case nError == BPM_ERROR_10001
			cMsg := 
		*/
return ::fcMsgError

method getFieldValue( cField ) Class TBPMForm
	local nPos
	
	if !( cField == nil )

		if len( ::faFields[ LEVEL_HEADER ] ) > 0
		
			if ( nPos := Ascan( ::faFields[ LEVEL_HEADER ], { |x| upper( alltrim( x[1] ) ) == upper( alltrim( cField ) ) } ) ) > 0
				return ::faFields[ LEVEL_HEADER, nPos, FIELD_VALUE ]
			endIf
			
		endIf
			
		if len( ::faFields[ LEVEL_BODY ] ) > 0
		
			if ( nPos := Ascan( ::faFields[ LEVEL_BODY ], { |x| upper( alltrim( x[1] ) ) == upper( alltrim( cField ) ) } ) ) > 0
				return ::faFields[ LEVEL_BODY, nPos, FIELD_VALUE ]
			endIf
			
		endIf
		
		if len( ::faFields[ LEVEL_FOOTER ] ) > 0

			if ( nPos := Ascan( ::faFields[ LEVEL_FOOTER ], { |x| upper( alltrim( x[1] ) ) == upper( alltrim( cField ) ) } ) ) > 0
				return ::faFields[ LEVEL_FOOTER, nPos, FIELD_VALUE ]
			endIf
			
		endIf

	endIf
	
return nil  


method setFieldValue( cField, uValue ) Class TBPMForm
	local nPos
	
	if !( cField == nil )

		if len( ::faFields[ LEVEL_HEADER ] ) > 0
		
			if ( nPos := Ascan( ::faFields[ LEVEL_HEADER ], { |x| upper( alltrim( x[1] ) ) == upper( alltrim( cField ) ) } ) ) > 0
				::faFields[ LEVEL_HEADER, nPos, FIELD_VALUE ] := uValue
				return .t.
			endIf
			
		endIf
			
		if len( ::faFields[ LEVEL_BODY ] ) > 0
		
			if ( nPos := Ascan( ::faFields[ LEVEL_BODY ], { |x| upper( alltrim( x[1] ) ) == upper( alltrim( cField ) ) } ) ) > 0
				AAdd( ::faFields[ LEVEL_BODY, nPos, FIELD_VALUE ], uValue )
				return .t.
			endIf
			
		endIf
		
		if len( ::faFields[ LEVEL_FOOTER ] ) > 0

			if ( nPos := Ascan( ::faFields[ LEVEL_FOOTER ], { |x| upper( alltrim( x[1] ) ) == upper( alltrim( cField ) ) } ) ) > 0
				::faFields[ LEVEL_FOOTER, nPos, FIELD_VALUE ] := uValue
				return .t.
			endIf
			
		endIf

	endIf

return .f.

method execFunc( cFuncName ) Class TBPMForm
	local nPos
	local cParams := ""
	local lResult := .t.

	default cFuncName := ""

	if empty( cFuncName := AllTrim( lower( cFuncName ) ) )
		return lResult
	endIf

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
	
	cParams := "(" + if( empty( cParams ), "", cParams + "," ) + "oForm )"
	
	cFuncName := "{| oForm | " + cFuncName + cParams + "}"
	cFuncName := &cFuncName
		
	//	bLastError := ErrorBlock( { |e| BPMErrorBlock( e, BPM_ERROR_1000 ) } )
	
	BEGIN SEQUENCE
		lResult := eval( cFuncName, self )
	END SEQUENCE

//	ErrorBlock( bLastError )

Return ( if ( valtype( lResult ) <> "L", .f., lResult ) )


method getWebForm() Class TBPMForm
	PUBLIC oBPMForm := self
return h_BPMFormPage()


method getResult() Class TBPMForm
return ::getActivity():getResult()


method preview() Class TBPMForm
	::flPreview := .t.
return ::getWebForm()


method isPreview() Class TBPMForm
return ::flPreview
          

/**  
 * Retorna todos os itens de um formulário. O número de item no array é definido 
 * pelo número informado em "Número de Linha" nas propriedades do formulário.  
 * @nObrig   (Opcional) Coluna do GetDados na qual só serão aceitos itens com valores preenchidos.
 * @nInicio  (Opcional) A partir de qual linha de itens os valores começam a ser recuperados.
 * @nFinal	 (Opcional) Até qual linha de itens os valores serao recuperados.
 * @Return    aRet      Array no qual cada item correspode a uma linha de itens
 */                      
Method getItens( nObrig, nInicio, nFinal ) Class TBPMForm

Local nLinha  //Corresponde à disposição de cada linha dos itens
Local nCampo  //Corresponde à disposição de cada coluna dos itens
   
Local aCampos := {}  
Local aItens  := {} 

Local lNovo   := .T. //Controla a inclusão de novos valores no array aItens.

Default nInicio := 1
Default nFinal  := ::fIPB_LINHAS
Default nObrig  := Nil   
 
nFinal  := Min( nFinal, ::fIPB_LINHAS )
nInicio := Min( If(nInicio <= 0, 1 , nInicio), nFinal )           
     
For nLinha := nInicio to nFinal     
	For nCampo := 1 to Len(::faFields[ LEVEL_BODY ] )
		
		If (nObrig == Nil)		
		   	aAdd(aCampos, ::faFields[ LEVEL_BODY ] [nCampo] [FIELD_VALUE] [nLinha] )
		Else
			//Caso tenha sido informado algum campo como obrigatório.
			//O campo deverá conter algum valor para ser incluído no array aCampos	
		  	If ( lNovo := !Empty(::faFields[ LEVEL_BODY ] [nObrig] [FIELD_VALUE] [nLinha]) )
		  		aAdd(aCampos, ::faFields[ LEVEL_BODY ] [nCampo] [FIELD_VALUE] [nLinha] ) 
			EndIf		
		EndIf			
	Next nCampo      
    //Verifica se poderá se incluído um novo item de acordo com a validação realizada no campo 
    //obrigatório. Se não houver campo obrigatório o valor padrão é true.  
	If ( lNovo )		
		aAdd( aItens, aCampos )	
		aCampos := {}
	EndIf
		
Next nLinha

Return aClone(aItens)

 