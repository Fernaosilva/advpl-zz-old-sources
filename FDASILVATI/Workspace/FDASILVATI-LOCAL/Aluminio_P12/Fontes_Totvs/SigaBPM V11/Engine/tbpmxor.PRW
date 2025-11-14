#include "protheus.ch"
#include "bpmdefs.ch"


/***
*	CLASSE TBPMXOR
*		Responsavel pela execucao das atividades do tipo loop
***/	
Class TBPMXOR From TBPMShape

	method new( oParent, cShapeID ) CONSTRUCTOR
	method newXOR( oParent, cShapeID )
	method execute()
	
endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		(OBJECT)oParent: Instance da classe TBPMActivities (obrigatorio)
*		(cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cShapeID ) Class TBPMXOR

	::newXOR( oParent, cShapeID )

return

/***
*	METODO newLoop(): Sub Método Construtor
*	Parametros: 
*		(OBJECT)oParent: Objeto da classe pai TBPMAtivities
*		(STRING)cActivityID: Codigo da atividade (obrigatorio)
*	Retorno: NIL
***/	
method newXOR( oParent, cShapeID ) Class TBPMXOR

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
method execute() Class TBPMXOR
   local lResult := .t.

	// executa a funcao de usuario definido na propriedade "AOENTRAR" do shape
	::execFunc( ::getProperty( "AOENTRAR" ) )

	// executa a condicao do loop...
	lResult := ::execFunc( ::getProperty( "CONDICAO" ) )

	// executa a funcao de usuario definido na propriedade "AOSAIR" do shape
	::execFunc( ::getProperty( "AOSAIR" ) )
	
	// verifica se o tipo do resultado for Logico	
	if valtype( lResult ) == "L"
		// finaliza a pendencia no IPA.
		::getActivity():addTrackLog( ,, MsDate(), Left( Time(),5 ), ::getProperty( "RESPONSAVEL" ) )
	else
		lResult := NIL
	endIf
			
return lResult

