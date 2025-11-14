#include "BIXDefs.ch"
#include "bixtpmov.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpMov
Extrator para a dimensão Origem do Projeto Extrator TOTVS B.I.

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
function BIXTpMov(aParam)
	
	// processa a tabela de Origem
	BIXTpMov():BIXTpMov(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpMov
Classe do extrator para a dimensão Origem do Projeto Extrator TOTVS B.I.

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
Class BIXTpMov from BIXProcess
	
	method BIXTpMov() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpMov
Construtor do extrator para a dimensão Origem do Projeto Extrator TOTVS B.I.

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
method BIXTpMov(aParam) class BIXTpMov
	::BIXProcess(aParam, NIL, "HK6")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpMov
	Local nInd := 0
	Local aOrigem := {{ "1", STR0001 },; // "SALDO INICIAL" 
						{ "2", STR0002 },; // "ENTRADA" 
						{ "3", STR0003 } } // "SAIDA" 

	for nInd := 1 to len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HK6_TIPMOV := aOrigem[nInd][1]
		(cAlias)->HK6_CODIGO := aOrigem[nInd][1]
		(cAlias)->HK6_DESC := aOrigem[nInd][2]
	next

return