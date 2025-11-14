#include "BIXDefs.ch"
#include "bixsitcompra.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCompra
Extrator para a dimensão Situação de Compra do Projeto Extrator TOTVS B.I.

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
function BIXSitCompra(aParam)
	
	// processa a tabela de Situação de Compra
	BIXSitCompra():BIXSitCompra(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCompra
Classe do extrator para a dimensão Situação de Compra do Projeto Extrator TOTVS B.I.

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
Class BIXSitCompra from BIXProcess
	
	method BIXSitCompra() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCompra
Construtor do extrator para a dimensão Situação de Compra do Projeto Extrator TOTVS B.I.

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
method BIXSitCompra(aParam) class BIXSitCompra
	::BIXProcess(aParam, NIL, "HQG")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSitCompra
	Local nInd := 0
	Local aSituacao := {	{ "F", STR0001 } ,; // "CONFIRMADA"
						  	{ "P", STR0002 } ,; // "PROGRAMADA"
						  	{ "R", STR0003 } ,; // "RECEBIDA PARCIALMENTE"  
						  	{ "I", STR0004 } ,; // "RECEBIDA INTEGRALMENTE" 
						  	{ "D", STR0005 } }  // "DEVOLVIDA"              

	for nInd := 1 to len( aSituacao )
		(cAlias)->( dbAppend() )

		(cAlias)->HQG_SITCMP := aSituacao[nInd][1]
		(cAlias)->HQG_CODIGO := aSituacao[nInd][1]
		(cAlias)->HQG_DESC   := aSituacao[nInd][2]
	next

return