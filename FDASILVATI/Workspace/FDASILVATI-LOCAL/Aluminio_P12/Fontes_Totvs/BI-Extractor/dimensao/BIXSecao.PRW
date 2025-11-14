#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSecao
Extrator para a dimensão Seção do Projeto Extrator TOTVS B.I.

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
function BIXSecao(aParam)
	
	// processa a tabela de Operação
	BIXSecao():BIXSecao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSecao
Classe do extrator para a dimensão Seção do Projeto Extrator TOTVS B.I.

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
Class BIXSecao from BIXProcess
	
	method BIXSecao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSecao
Construtor do extrator para a dimensão Seção do Projeto Extrator TOTVS B.I.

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
method BIXSecao(aParam) class BIXSecao
	Local aFKs := {}

	aAdd( aFKs, {"HQ0_SECAO", "SQB"} )

	::BIXProcess(aParam, aFKs, "HQ0")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSecao
	
	SQB->( dbSetOrder(1) )
	If SQB->( dbSeek(xFilial("SQB")) )
		While SQB->(! EoF() ) .And. SQB->QB_FILIAL == xFilial("SQB")
			(cAlias)->( dbAppend() )

			(cAlias)->QB_DEPTO    := SQB->QB_DEPTO

			(cAlias)->HQ0_CODIGO  := SQB->QB_DEPTO
			(cAlias)->HQ0_DESC    := SQB->QB_DESCRIC

			SQB->( dbSkip() )
		EndDo
	EndIf
	
Return