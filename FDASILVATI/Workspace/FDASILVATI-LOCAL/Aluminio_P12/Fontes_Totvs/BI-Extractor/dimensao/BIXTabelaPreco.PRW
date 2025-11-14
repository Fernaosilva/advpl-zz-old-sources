#include "BIXDefs.ch"
 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTabelaPreco
Extrator para a dimensão Tabela de Preço do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXTabelaPreco(aParam)
	
	// processa a tabela de Grupo Fornecedor 
	BIXTabelaPreco():BIXTabelaPreco(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTabelaPreco
Classe do extrator para a dimensão Tabela de Preço do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXTabelaPreco from BIXProcess
	
	method BIXTabelaPreco() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTabelaPreco
Construtor do extrator para a dimensão Tabela de Preço do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXTabelaPreco(aParam) class BIXTabelaPreco
	Local aFKs := {}
	
	aAdd( aFKs, {"HGN_TABPCO", "DA0"} )
	
	::BIXProcess(aParam, aFKs, "HGN")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   10/09/2012
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) Class BIXTabelaPreco

	DA0->( DbSetOrder(1) )
	If DA0->( DbSeek(xFilial("DA0")))
		While DA0->(! EoF() ) .And. DA0->DA0_FILIAL == xFilial("DA0")
		
			(cAlias)->( DbAppend() )
			
			(cAlias)->DA0_CODTAB  := DA0->DA0_CODTAB		
			(cAlias)->HGN_CODIGO  := DA0->DA0_CODTAB
			(cAlias)->HGN_DESC    := DA0->DA0_DESCRI
			
			DA0->( DbSkip() )
		EndDo
	EndIf
	
	
Return