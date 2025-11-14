#include "protheus.ch"
#include "bpmdefs.ch"


/***
*	CLASSE TBPMLoop
*		Responsavel pela execucao das atividades do tipo loop
***/	
Class TBPMLoop From TBPMShape

	method new( oParent, cShapeID ) CONSTRUCTOR
	method newLoop( oParent, cShapeID )
	method execute()
	method execDefault()
	
endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		(OBJECT)oParent: Instance da classe TBPMActivities (obrigatorio)
*		(cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cShapeID ) Class TBPMLoop

	::newLoop( oParent, cShapeID )

return

/***
*	METODO newLoop(): Sub Método Construtor
*	Parametros: 
*		(OBJECT)oParent: Objeto da classe pai TBPMAtivities
*		(STRING)cActivityID: Codigo da atividade (obrigatorio)
*	Retorno: NIL
***/	
method newLoop( oParent, cShapeID ) Class TBPMLoop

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
method execute() Class TBPMLoop
	local uResult

	if empty( ::getActivity():getSeqParent() )
	
		// executa a condicao do loop...
		if !valtype( uResult := ::execFunc( ::getProperty( "CONDICAO" ) ) ) == "L"
			uResult := .f.
		endIf
		
		// se o resultado for verdadeiro, indica que o loop deverá se manter em execução.
		if ( uResult )
			uResult := nil
			// remove alguma agenda associada a esta tarefa no scheduler
			::delSchedJob()
			::addSchedJob()
		else
			// finaliza a tarefa atual e todas as atividades filhas que estiverem pendentes
			::getActivity():finishAll()
		endIf
		
	else

		uResult := ::execDefault()

	endIf
		
return uResult
				
/***
*	METODO execDefault(): Executa a acao definida para o shape
*	Parametros:
*	Retorno: (LOGIC)
***/	
method execDefault() Class TBPMLoop
	local uResult
		
	if !( ::getActivity():getProcess():isWebPost() )
		// executa a funcao de usuario definido na propriedade "AOENTRAR" do shape
		::execFunc( ::getProperty( "AOENTRAR" ) )
	endIf

	// executa o formulario definido na propriedade "FORMULARIO" do shape		
	if valtype( uResult := ::execForm() ) == "L" 
		uResult := .t.

		// executa a funcao de usuario definido na propriedade "AOSAIR" do shape
		::execFunc( ::getProperty( "AOSAIR" ) )
		
		// finaliza a pendencia no IPA.
		::getActivity():addTrackLog( ,, MsDate(), Left( Time(),5 ),, ::getProperty( "RESPONSAVEL" ) )
	endIf
			
return uResult
