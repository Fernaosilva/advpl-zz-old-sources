#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBco
Extrator para a dimensão Banco do Projeto Extrator TOTVS B.I.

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
function BIXBco(aParam)
	
	// processa a tabela de Operação
	BIXBco():BIXBco(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBco
Classe do extrator para a dimensão Banco do Projeto Extrator TOTVS B.I.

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
Class BIXBco from BIXProcess
	
	method BIXBco() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBco
Construtor do extrator para a dimensão Banco do Projeto Extrator TOTVS B.I.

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
method BIXBco(aParam) class BIXBco
	Local aFKs := {}

	aAdd( aFKs, {"HGK_BCO", "SA6"} )

	::BIXProcess(aParam, aFKs, "HGK")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXBco
	
	SA6->( dbSetOrder(1) )
	If SA6->( dbSeek(xFilial("SA6")) )
		While SA6->(! EoF() ) .And. SA6->A6_FILIAL == xFilial("SA6")
			(cAlias)->( dbAppend() )

			(cAlias)->A6_COD      := SA6->A6_COD
			(cAlias)->A6_AGENCIA  := SA6->A6_AGENCIA
			(cAlias)->A6_NUMCON   := SA6->A6_NUMCON  
			
			(cAlias)->HGK_CODIGO  := SA6->A6_COD
			(cAlias)->HGK_DESC    := SA6->A6_NOME
			(cAlias)->HGK_AGECIA  := SA6->A6_AGENCIA
			(cAlias)->HGK_NUMCON  := SA6->A6_NUMCON  
			
			SA6->( dbSkip() )
		EndDo
	EndIf
	
Return