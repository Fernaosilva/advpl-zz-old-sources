#include "protheus.ch"
#include "bpmdefs.ch"


/***
*	CLASSE TBPMActivity
*		Responsavel pela execucao das atividades dos processos
***/	
Class TBPMAnd From TBPMShape

	method new( oParent, cShapeID ) CONSTRUCTOR
	method newAnd( oParent, cShapeID )
	method execute()
	
endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		(OBJECT)oParent: Instance da classe TBPMActivities (obrigatorio)
*		(cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cShapeID ) Class TBPMAnd

	::newAnd( oParent, cShapeID )

return

/***
*	METODO newAnd(): Sub Método Construtor
*	Parametros: 
*		(OBJECT)oParent: Objeto da classe pai TBPMAtivities
*		(STRING)cActivityID: Codigo da atividade (obrigatorio)
*	Retorno: NIL
***/	
method newAnd( oParent, cShapeID ) Class TBPMAnd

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
method execute() Class TBPMAnd
   local cUserFunc
   local cQuery
   local cAliasIP9
   local cAliasIPA
   local cConnections := ""
   local lResult := NIL
   
	// executa a funcao de usuario definido na propriedade "AOENTRAR" do shape
	::execFunc( ::getProperty( "AOENTRAR" ) )
	
	if empty( cUserFunc := ::getProperty( "CONDICAO" ) )
		cAliasIP9 := GetNextAlias()
		cQuery := "select * from " + RetSqlName("IP9")
		cQuery += " where IP9_FILIAL = '" + xFilial("IP9") + "'"
		cQuery += " and IP9_PROC = '" + ::getActivity():getProcModel():getID() + "'"
		cQuery += " and IP9_VRPROC = '" + ::getActivity():getProcModel():getVersion() + "'"
		cQuery += " and IP9_ATIVID <> '" + ::getActivity():getID() + "'"
		cQuery += " and IP9_PARA = '" + ::getActivity():getID() + "'"
		cQuery += " and D_E_L_E_T_ = ''"

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasIP9, .F., .T. )
		dbSelectArea( cAliasIP9 )
		
		while !( eof() )
		
			if !( empty( cConnections ) )
				cConnections += ","
			endIf
			
			cConnections += "'" + (cAliasIP9)->IP9_ATIVID + "'"
			dbSkip()
		endDo
		
		dbCloseArea()

		if !( empty( cConnections ) )
			cAliasIPA := GetNextAlias()
			cQuery := "select IPA_DATAF,IPA_HORAF from " + RetSQLName("IPA")
			cQuery += " where IPA_PROC = '" + ::getActivity():getProcModel():getID() + "'"
			cQuery += " and IPA_VRPROC = '" + ::getActivity():getProcModel():getVersion() + "'"
			cQuery += " and IPA_ID = '" + ::getActivity():getProcess():getID() + "'"
			cQuery += " and IPA_SEQ = '" + ::getActivity():getSequence() + "'"
			cQuery += " and IPA_ATIVID in (" + cConnections + ")"
			cQuery += " and IPA_DATAF = '" + space(8) + "'"
			cQuery += " and IPA_HORAF = '" + space(5) + "'"
			cQuery += " and D_E_L_E_T_= ''"

			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasIPA, .F., .T. )
			dbSelectArea( cAliasIPA )

			lResult := ( eof() .and. bof() )

			dbCloseArea()
		endIf

	else
		lResult := ::execFunc( cUserFunc )
	endIf

	// executa a funcao de usuario definido na propriedade "AOSAIR" do shape
	::execFunc( ::getProperty( "AOSAIR" ) )
	
	// verifica se o tipo do resultado for Logico	
	if valtype( lResult ) == "L"
		// se o resultado for verdadeiro...
		if ( lResult )
			// remove a tarefa agendada no scheduler se houver.
			::delSchedJob()
			// finaliza a pendencia no IPA.
			::getActivity():addTrackLog( ,, MsDate(), Left( Time(),5 ), ::getProperty( "RESPONSAVEL" ) )
		else
			// agenda novamente a tarefa no scheduler.
			::addSchedJob()
			// indica que nao devera executar a proxima tarefa.
			lResult := NIL
		endIf
		
	endIf
			
return lResult

