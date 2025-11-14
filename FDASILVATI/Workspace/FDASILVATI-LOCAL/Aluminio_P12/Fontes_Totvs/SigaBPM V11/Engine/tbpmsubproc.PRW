#include "protheus.ch"
#include "bpmdefs.ch"
#include "bpmprocinc.ch"

/***
*	CLASSE TBPMSubProc
*		Responsavel pela execucao das atividades do tipo loop
***/	
Class TBPMSubProc From TBPMShape

	method new( oParent, cShapeID ) CONSTRUCTOR
	method newSubProc( oParent, cShapeID )
	method execute()
	
endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		(OBJECT)oParent: Instance da classe TBPMActivities (obrigatorio)
*		(cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cShapeID ) Class TBPMSubProc

	::newSubProc( oParent, cShapeID )

return

/***
*	METODO newTimeout(): Sub Método Construtor
*	Parametros: 
*		(OBJECT)oParent: Objeto da classe pai TBPMAtivities
*		(STRING)cActivityID: Codigo da atividade (obrigatorio)
*	Retorno: NIL
***/	
method newSubProc( oParent, cShapeID ) Class TBPMSubProc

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
method execute() Class TBPMSubProc
	local cQuery
	local cFindKey
	local cAliasIP4
	local cProcModel
   local lResult := NIL

	if empty( ::getActivity():getSubProcID() )
		// executa a funcao de usuario definido na propriedade "AOENTRAR" do shape
		::execFunc( ::getProperty( "AOENTRAR" ) )
	
		If empty( cProcModel := ::getProperty( "PROC" ) )
			lResult := .t.
		else
			//encontrando a versao atual
			cQuery := "select IP4_VRPROC from " + RetSqlName("IP4")
			cQuery += " where IP4_FILIAL = '" + xFilial("IP4") + "'"
			cQuery += " and IP4_PROC = '" + cProcModel + "'"
			cQuery += " and IP4_SATUS = '" + BPM_PROC_STAT_DESENV + "'"		//versao em producao
			cQuery += " and D_E_L_E_T_=''"
			cQuery := ChangeQuery( cQuery )

			cAliasIP4 := GetNextAlias()
			dbUseArea( .T., "TOPCONN", TCGenQry( ,, cQuery ), cAliasIP4, .F., .T. )
			dbSelectArea( cAliasIP4 )
			dbGoTop()
			
			if !( eof() )
				cFindKey := xFilial( "IPA" ) 
				cFindKey += ::getActivity():getProcModel():getID() 
				cFindKey += ::getActivity():getProcModel():getVersion() 
				cFindKey += ::getActivity():getId() 
				cFindKey += ::getActivity():getProcess():getID() 
				cFindKey += ::getActivity():getSequence() 

	    		StartJob( "WFLauncher",	GetEnvServer(), .f.,;
	    			{ "BPMJobProcess", { cEmpAnt, cFilAnt, cProcModel, ( cAliasIP4 )->IP4_VRPROC, nil, cFindKey } } )
			endIf
			
			dbCloseArea()
		endIf
		
	else		
		lResult := .t.
		
		// executa a funcao de usuario definido na propriedade "AOSAIR" do shape
		::execFunc( ::getProperty( "AOSAIR" ) )
		
		// remove a tarefa agendada no scheduler se houver.
		::delSchedJob()
	
		// finaliza a pendencia no IPA.
		::getActivity():addTrackLog( ,, MsDate(), Left( Time(),5 ),, ::getProperty( "RESPONSAVEL" ) )
	endIf
	
return lResult


