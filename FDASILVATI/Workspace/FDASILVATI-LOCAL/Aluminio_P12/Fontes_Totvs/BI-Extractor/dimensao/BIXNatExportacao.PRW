#include "BIXDefs.ch"
#include "bixnatexportacao.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatExportacao
Extrator para a dimensão Natureza Exportação do Projeto Extrator TOTVS B.I.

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
function BIXNatExportacao(aParam)
	
	// processa a tabela de Natureza Exportação
	BIXNatExportacao():BIXNatExportacao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatExportacao
Classe do extrator para a dimensão Natureza Exportação do Projeto Extrator TOTVS B.I.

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
Class BIXNatExportacao from BIXProcess
	
	method BIXNatExportacao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatExportacao
Construtor do extrator para a dimensão Natureza Exportação do Projeto Extrator TOTVS B.I.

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
method BIXNatExportacao(aParam) class BIXNatExportacao
	Local aFKs := {}
	::BIXProcess(aParam, aFKs, "HGP")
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) Class BIXNatExportacao
	Local nInd := 0
	Local aOrigem := {{ "1" , STR0001 },; // "EMBARQUE REGULAR"
						{ "2" , STR0002 },; // "EMBARQUE DE REMESSA POR CONSIGNACAO"
						{ "3" , STR0003 },; // "EMBARQUE DE VENDA POR CONSIGNACAO COM BACK TO BACK"
						{ "4" , STR0004 },; // "EMBARQUE DE BACK TO BACK REGULAR"
						{ "5" , STR0005 },; // "EMBARQUE DE REMESSA POR CONSIGNACAO COM BACK TO BACK"
						{ "6" , STR0006 },; // "EMBARQUE DE VENDA POR CONSIGNACAO"
						{ "7" , STR0007 },; // "EMBARQUE DE VENDA POR CONSIGNACAO COM BACK TO BACK"
						{ "8" , STR0008 },; // "EMBARQUE DE EXPORTACAO DE CAFE"
						{ "9" , STR0009 }}  // "EMBARQUE DE EXPORTACAO DE ACUCAR"                     

	For nInd := 1 To Len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HGP_NATEXP := aOrigem[nInd][1]
		(cAlias)->HGP_CODIGO := aOrigem[nInd][1]
		(cAlias)->HGP_DESC   := aOrigem[nInd][2]
	Next
	
Return