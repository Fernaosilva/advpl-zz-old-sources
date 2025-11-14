#include "BIXDefs.ch"
#include "bixtipoitem.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoItem
Extrator para a dimensão Tipo Item do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXTipoItem(aParam)
	
	// processa a tabela de Tipo Item
	BIXTipoItem():BIXTipoItem(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoItem
Classe do extrator para a dimensão Tipo Item do Projeto Extrator TOTVS B.I.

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
Class BIXTipoItem from BIXProcess
	
	method BIXTipoItem() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoItem
Construtor do extrator para a dimensão Tipo Item do Projeto Extrator TOTVS B.I.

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
method BIXTipoItem(aParam) class BIXTipoItem
	Local aFKs := {}
	::BIXProcess(aParam, aFKs, "HGC")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   26/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoItem
	Local nInd := 0
	Local aOrigem := {{ "1", STR0001 },; // "COMPRADO" 
						{ "2", STR0002 },; // "FABRICADO" 
						{ "3", STR0003 }}  // "MATERIA PRIMA" 

	for nInd := 1 to len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HGC_TIPITM := aOrigem[nInd][1]
		(cAlias)->HGC_CODIGO := aOrigem[nInd][1]
		(cAlias)->HGC_DESC   := aOrigem[nInd][2]
	next
	
return