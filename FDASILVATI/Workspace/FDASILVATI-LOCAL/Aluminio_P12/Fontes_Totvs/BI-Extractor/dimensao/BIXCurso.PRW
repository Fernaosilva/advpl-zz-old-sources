#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCurso
Extrator para a dimensão Curso do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXCurso(aParam)
	
	// processa a tabela de Curso
	BIXCurso():BIXCurso(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCurso
Classe do extrator para a dimensão Curso do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCurso from BIXProcess
	
	method BIXCurso() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCurso
Construtor do extrator para a dimensão Curso do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCurso(aParam) class BIXCurso
	Local aPK := {}

	aAdd( aPK, {"HJL_CURSO", "RA1"} )

	::BIXProcess(aParam, aPK, "HJL")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   09/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCurso

	RA1->( dbSetOrder(1) )
	RA1->( dbSeek(xFilial("RA1")) )
		While RA1->(! EoF() ) .And. RA1->RA1_FILIAL == xFilial("RA1")				
			(cAlias)->( dbAppend() )
			//Chave Unica
			(cAlias)->RA1_CURSO := RA1->RA1_CURSO
	        
	        //Campos Stage
			(cAlias)->HJL_CODIGO := RA1->RA1_CURSO
			(cAlias)->HJL_DESC	 := RA1->RA1_DESC
			
			RA1->( dbSkip() )
		EndDo
	
return