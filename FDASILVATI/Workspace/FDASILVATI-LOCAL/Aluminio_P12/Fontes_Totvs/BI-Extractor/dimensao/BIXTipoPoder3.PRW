#include "BIXDefs.ch"
#include "bixtipopoder3.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoPoder3
Extrator para a dimensão Tipo Poder de Terceiro  do Projeto Extrator TOTVS B.I.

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
function BIXTipoPoder3(aParam)
	
	// processa a tabela de Tipo Poder de Terceiro  
	BIXTipoPoder3():BIXTipoPoder3(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoPoder3
Classe do extrator para a dimensão Tipo Poder de Terceiro do Projeto Extrator TOTVS B.I.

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
Class BIXTipoPoder3 from BIXProcess
	
	method BIXTipoPoder3() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoPoder3
Construtor do extrator para a dimensão Tipo Poder de Terceiro do Projeto Extrator TOTVS B.I.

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
method BIXTipoPoder3(aParam) class BIXTipoPoder3
	::BIXProcess(aParam, NIL, "HQX")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoPoder3
	Local nInd := 0
	Local aTipo := {{ "1", STR0001 } ,; // "INTERNO" 
					  { "2", STR0002 } }  // "EXTERNO" 

	for nInd := 1 to len( aTipo )
		(cAlias)->( dbAppend() )

		(cAlias)->HQX_TPODER := aTipo[nInd][1]
		(cAlias)->HQX_CODIGO := aTipo[nInd][1]
		(cAlias)->HQX_DESC   := aTipo[nInd][2]
	next

return