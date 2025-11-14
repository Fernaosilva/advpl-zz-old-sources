#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCategSalarial
Extrator para a dimensão Categoria Salarial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXCategSalarial(aParam)
	
	// processa a tabela de Categoria Salarial
	BIXCategSalarial():BIXCategSalarial(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCategSalarial
Classe do extrator para a dimensão Categoria Salarial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCategSalarial from BIXProcess
	
	method BIXCategSalarial() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCategSalarial
Construtor do extrator para a dimensão Categoria Salarial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCategSalarial(aParam) class BIXCategSalarial
	Local aFKs := {}
	
	aAdd( aFKs, {"HJT_CATSAL", "SX5"} )
	::BIXProcess(aParam, aFKs, "HJT")
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   12/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCategSalarial
	
	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'28') )
		While SX5->(! EoF() ) .AND. SX5->X5_TABELA == '28'
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE 		:= SX5->X5_CHAVE
			(cAlias)->HJT_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HJT_DESC		:= X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf

return