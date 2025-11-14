#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperacao
Extrator para a dimensão Operação do Projeto Extrator TOTVS B.I.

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
function BIXOperacao(aParam)
	
	// processa a tabela de Operação
	BIXOperacao():BIXOperacao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperacao
Classe do extrator para a dimensão Operação do Projeto Extrator TOTVS B.I.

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
Class BIXOperacao from BIXProcess
	
	method BIXOperacao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperacao
Construtor do extrator para a dimensão Operação do Projeto Extrator TOTVS B.I.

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
method BIXOperacao(aParam) class BIXOperacao
	Local aFKs := {}

	aAdd( aFKs, {"HQC_OPERA", "SG2"} )

	::BIXProcess(aParam, aFKs, "HQC")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOperacao
	
	SG2->( dbSetOrder(1) )
	If SG2->( dbSeek(xFilial("SG2")) )
		While SG2->(! EoF() ) .And. SG2->G2_FILIAL == xFilial("SG2")
			(cAlias)->( dbAppend() )

			(cAlias)->G2_PRODUTO  := SG2->G2_PRODUTO
			(cAlias)->G2_CODIGO   := SG2->G2_CODIGO
			(cAlias)->G2_OPERAC   := SG2->G2_OPERAC
			
			(cAlias)->HQC_CODIGO  := SG2->G2_OPERAC
			(cAlias)->HQC_CODPRO  := SG2->G2_PRODUTO
			(cAlias)->HQC_CODROT  := SG2->G2_CODIGO
			(cAlias)->HQC_DESC    := SG2->G2_DESCRI
			
			SG2->( dbSkip() )
		EndDo
	EndIf
	
	
return