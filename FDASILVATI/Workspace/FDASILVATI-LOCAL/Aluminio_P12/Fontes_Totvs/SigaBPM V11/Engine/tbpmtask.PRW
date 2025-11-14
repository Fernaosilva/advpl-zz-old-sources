#include "protheus.ch"
#include "bpmdefs.ch"


/***
*	CLASSE TBPMTask
*		Responsavel pela execucao das atividades dos processos
***/	
Class TBPMTask From TBPMShape

	method new( oParent, cShapeID ) CONSTRUCTOR
	method newTask( oParent, cShapeID )

endclass

/***
*	METODO new(): Método construtor
*	Parametros:
*		oParent: Instance da classe TBPMActivities (obrigatorio)
*		cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method new( oParent, cShapeID ) Class TBPMTask

	::newTask( oParent, cShapeID )

return

/***
*	METODO newTask(): Método construtor
*	Parametros:
*		oParent: Instance da classe TBPMActivities (obrigatorio)
*		cActivityID: ID (codigo) da atividade (obrigatorio)
*	Retorno: Instance da propria classe
***/	
method newTask( oParent, cShapeID ) Class TBPMTask

	::newShape( oParent, cShapeID )

return


