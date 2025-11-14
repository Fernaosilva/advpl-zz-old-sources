#include "BIXDefs.ch"
#include "bixsitimportacao.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitImportacao
Extrator para a dimensão Situação de Importação do Projeto Extrator TOTVS B.I.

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
function BIXSitImportacao(aParam)
	
	// processa a tabela de Situação de Importação
	BIXSitImportacao():BIXSitImportacao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitImportacao
Classe do extrator para a dimensão Situação de Importação do Projeto Extrator TOTVS B.I.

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
Class BIXSitImportacao from BIXProcess
	
	method BIXSitImportacao() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitImportacao
Construtor do extrator para a dimensão Situação de Importação do Projeto Extrator TOTVS B.I.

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
method BIXSitImportacao(aParam) class BIXSitImportacao   
	Local aFKs := {}
	::BIXProcess(aParam, aFKs, "HQM")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSitImportacao
	Local nInd := 0
	Local aSituacao := {	{ "01" , STR0001 } ,; // "AGUARDANDO EMBARQUE"
						   	{ "02" , STR0002 } ,; // "AGUARDANDO ATRACAÇÃO"
						 	{ "03" , STR0003 } ,; // "AGUARDANDO DESEMBARAÇO"
						 	{ "04" , STR0004 } ,; // "AGUARDANDO ENTREGA"
						 	{ "05" , STR0005 } ,; // "ENTREGUE"
						 	{ "06" , STR0006 } }  // "ENCERRADO"              
	for nInd := 1 to len( aSituacao )
		(cAlias)->( dbAppend() )

		(cAlias)->HQM_SITIMP := aSituacao[nInd][1]
		(cAlias)->HQM_CODIGO := aSituacao[nInd][1]
		(cAlias)->HQM_DESC   := aSituacao[nInd][2]
	next

return