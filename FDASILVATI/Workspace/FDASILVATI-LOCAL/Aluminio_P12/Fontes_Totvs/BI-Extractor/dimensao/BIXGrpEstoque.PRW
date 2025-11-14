#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpCliente
Extrator para a dimensão Grupo de Estoque do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   30/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXGrpEstoque(aParam)
	
	// processa a tabela de Grupo de Estoque
	BIXGrpEstoque():BIXGrpEstoque(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpEstoque
Classe do extrator para a dimensão Grupo de Estoque do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   30/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXGrpEstoque from BIXProcess
	
	method BIXGrpEstoque() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpEstoque
Construtor do extrator para a dimensão Grupo de Estoque do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   30/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXGrpEstoque(aParam) class BIXGrpEstoque
	Local aFKs := {}

	aAdd( aFKs, {"HG3_GRPEST", "SBM"} )

	::BIXProcess(aParam, aFKs, "HG3")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   30/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXGrpEstoque

	SBM->( dbSetOrder(1) )
	If SBM->( dbSeek(xFilial("SBM")) )
		While SBM->(! EoF() ) .And. SBM->BM_FILIAL == xFilial("SBM")
			(cAlias)->( dbAppend() )
			
			//Chave Única 
			(cAlias)->BM_GRUPO	:= SBM->BM_GRUPO
			
			//Campos Stage 
			(cAlias)->HG3_CODIGO	:= SBM->BM_GRUPO
			(cAlias)->HG3_DESC	:= SBM->BM_DESC
			
			SBM->( dbSkip() )
		EndDo
	EndIf
	
return