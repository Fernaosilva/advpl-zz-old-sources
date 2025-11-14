#include "protheus.ch"
#include "bpmdefs.ch"


/***
*	CLASSE TBPMTimer
*		Responsavel pela execucao das atividades do tipo loop
***/	
Class TBPMTimer From TBPMLoop

	method new( oParent, cShapeID ) CONSTRUCTOR
	method newTimer( oParent, cShapeID )
	method execute()
	
endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		(OBJECT)oParent: Instance da classe TBPMActivities (obrigatorio)
*		(cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cShapeID ) Class TBPMTimer

	::newTimer( oParent, cShapeID )

return

/***
*	METODO newTimer(): Sub Método Construtor
*	Parametros: 
*		(OBJECT)oParent: Objeto da classe pai TBPMAtivities
*		(STRING)cActivityID: Codigo da atividade (obrigatorio)
*	Retorno: NIL
***/	
method newTimer( oParent, cShapeID ) Class TBPMTimer

	::newLoop( oParent, cShapeID )	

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
method execute() Class TBPMTimer
	local uResult
	
	if empty( ::getActivity():getSeqParent() )
	
	   if ::getActivity():getTaskMode()
	   	uResult := .t.
	   else
	   
			// executa a condicao do loop...
			if !valtype( uResult := ::execFunc( ::getProperty( "CONDICAO" ) ) ) == "L"
				uResult := .f.
			endIf
			
		endIf
		
		// se o resultado for verdadeiro, indica que o loop deverá se manter em execução.
		if ( uResult )
			uResult := nil
			// remove alguma agenda associada a esta tarefa no scheduler
			::delSchedJob()
			::addSchedJob()
		else
			uResult := .t.
			// finaliza a tarefa atual e todas as atividades filhas que estiverem pendentes
			::getActivity():finishAll()
		endIf
		
	else

		uResult := ::execDefault()

	endIf
		
return uResult
