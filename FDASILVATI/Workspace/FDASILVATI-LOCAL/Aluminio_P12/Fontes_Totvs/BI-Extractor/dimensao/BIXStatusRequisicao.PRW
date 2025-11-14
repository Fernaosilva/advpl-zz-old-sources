#include "BIXDefs.ch"
#include "bixstatusrequisicao.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusRequisicao
Extrator para a dimensão Status Requisição do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXStatusRequisicao(aParam)
	
	// processa a tabela de Status Requisição  
	BIXStatusRequisicao():BIXStatusRequisicao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusRequisicao
Classe do extrator para a dimensão Status Requisição do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXStatusRequisicao from BIXProcess
	
	method BIXStatusRequisicao() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusRequisicao
Construtor do extrator para a dimensão Status Requisição do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXStatusRequisicao(aParam) class BIXStatusRequisicao
	::BIXProcess(aParam, NIL, "HQE")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   22/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXStatusRequisicao
	
	Local nInd  := 0
	Local aTipo := {{ "F", STR0001 } ,; // "Finalizada" 
					  { "A", STR0002 }}   // "Aberta" 

	For nInd := 1 To Len( aTipo )
		(cAlias)->( dbAppend() )

		(cAlias)->HQE_STAREQ := aTipo[nInd][1]
		(cAlias)->HQE_CODIGO := aTipo[nInd][1]
		(cAlias)->HQE_DESC   := aTipo[nInd][2]
	Next nInd

return