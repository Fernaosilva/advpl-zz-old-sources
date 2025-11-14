#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpFornecedor
Extrator para a dimensão Grupo Fornecedor do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXGrpFornecedor(aParam)
	
	// processa a tabela de Grupo Fornecedor 
	BIXGrpFornecedor():BIXGrpFornecedor(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpFornecedor
Classe do extrator para a dimensão Grupo Fornecedor do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXGrpFornecedor from BIXProcess
	
	method BIXGrpFornecedor() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpFornecedor
Construtor do extrator para a dimensão Grupo Fornecedor do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXGrpFornecedor(aParam) class BIXGrpFornecedor
	Local aFKs := {}
	
	aAdd( aFKs, {"HGE_GRPFOR", "SX5"} )
	
	::BIXProcess(aParam, aFKs, "HGE")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   11/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXGrpFornecedor

	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'Y7') )
		While SX5->(! EoF() ) .AND. SX5->X5_TABELA == 'Y7'
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE	 	:= SX5->X5_CHAVE
			(cAlias)->HGE_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HGE_DESC		:= X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf
	
	
return