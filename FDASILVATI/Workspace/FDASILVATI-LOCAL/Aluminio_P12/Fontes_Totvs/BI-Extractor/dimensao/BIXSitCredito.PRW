#include "BIXDefs.ch"
#include "bixsitcredito.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCredito
Extrator para a dimensão Situação de Crédito do Projeto Extrator TOTVS B.I.
Controle da situação de credito dos clientes. 

@author  BI TEAM
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXSitCredito(aParam)
	
	// processa a tabela de Origem
	BIXSitCredito():BIXSitCredito(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCredito
Extrator para a dimensão Situação de Crédito do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXSitCredito from BIXProcess
	
	method BIXSitCredito() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCredito
Extrator para a dimensão Situação de Crédito do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXSitCredito(aParam) class BIXSitCredito
	::BIXProcess(aParam, NIL, "HK1")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSitCredito
	Local nInd := 0
	Local aOrigem := { { "0", LK_DESC_EMPTY},; // "INDEFINIDO" 
						 { "1", STR0001 		},; // "Não Avaliado" 
						 { "2", STR0002		},; // "Avaliado" 
						 { "3", STR0003		},; // "Aprovado" 
						 { "4", STR0004		},; // "Não Aprovado" 
						 { "5", STR0005		} } // "Pendente Informação" 

	for nInd := 1 to len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HK1_STCRED := aOrigem[nInd][1]
		(cAlias)->HK1_CODIGO := aOrigem[nInd][1]
		(cAlias)->HK1_DESC := aOrigem[nInd][2]
	next

return