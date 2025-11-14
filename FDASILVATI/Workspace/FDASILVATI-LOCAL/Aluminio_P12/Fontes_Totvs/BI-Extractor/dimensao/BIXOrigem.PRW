#include "BIXDefs.ch"
#include "bixorigem.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigem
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
function BIXOrigem(aParam)
	
	// processa a tabela de Origem
	BIXOrigem():BIXOrigem(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigem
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
Class BIXOrigem from BIXProcess
	
	method BIXOrigem() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigem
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
method BIXOrigem(aParam) class BIXOrigem
	::BIXProcess(aParam, NIL, "HK7")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOrigem
	Local nInd := 0
	Local aOrigem := {{ "01", STR0001 },; // "TITULOS A RECEBER"
						{ "02", STR0002 },; // "TITULOS A PAGAR" 
						{ "03", STR0003 },; // "COMISSOES" 
						{ "04", STR0004 },; // "PEDIDO DE VENDA" 
						{ "05", STR0005 },; // "PEDIDO DE COMPRA" 
						{ "06", STR0006 },; // "APLICACOES" 
						{ "07", STR0007 },; // "EMPRESTIMOS" 
						{ "08", STR0008 },; // "CHEQUES NAO LIBERADOS" 
						{ "09", STR0009 }}  // "DOCTOS. DE TRANSPORTE" 

	for nInd := 1 to len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HK7_ORIGEM := aOrigem[nInd][1]
		(cAlias)->HK7_CODIGO := aOrigem[nInd][1]
		(cAlias)->HK7_DESC := aOrigem[nInd][2]
	next

return