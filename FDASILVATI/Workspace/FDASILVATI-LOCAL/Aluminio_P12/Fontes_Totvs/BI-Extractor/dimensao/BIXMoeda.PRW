#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMoeda
Extrator para a dimensão Moeda do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXMoeda(aParam)
	
	// processa a tabela de Moeda
	BIXMoeda():BIXMoeda(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMoeda
Classe do extrator para a dimensão Moeda do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXMoeda from BIXProcess
	
	method BIXMoeda() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMoeda
Construtor do extrator para a dimensão Moeda do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXMoeda(aParam) class BIXMoeda
	::BIXProcess(aParam, nil, "HJ6")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMoeda
	Local cAux := ""
	Local nInd := 1

	While !empty( cAux:=SuperGetMV( "MV_MOEDA" + cBIStr(nInd), , "" ) )
	  
		(cAlias)->( dbAppend() )

		(cAlias)->HJ6_MOEDA	:= cBIStr(nInd)
		(cAlias)->HJ6_CODIGO := cBIStr(nInd)
		(cAlias)->HJ6_NOME := cAux

		nInd++
	EndDo

return