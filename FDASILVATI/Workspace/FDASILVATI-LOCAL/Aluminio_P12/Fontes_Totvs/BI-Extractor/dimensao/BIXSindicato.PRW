#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSindicato
Extrator para a dimensão Sindicato do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXSindicato(aParam)
	
	// processa a tabela de Sindicato
	BIXSindicato():BIXSindicato(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSindicato
Classe do extrator para a dimensão Sindicato do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXSindicato from BIXProcess
	
	method BIXSindicato() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSindicato
Construtor do extrator para a dimensão Sindicato do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXSindicato(aParam) class BIXSindicato
	Local aFKs := {}

	aAdd( aFKs, {"HJV_SINDIC", "RCE"} )

	::BIXProcess(aParam, aFKs, "HJV")
return



//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   09/08/2010
@param cAlias, Alias usado para abrir o Sindicator
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSindicato

	RCE->( dbSetOrder(1) )
	RCE->( dbSeek(xFilial("RCE")) )
	While RCE->(! EoF() ) .And. RCE->RCE_FILIAL == xFilial("RCE")
		(cAlias)->( dbAppend() )
		(cAlias)->RCE_CODIGO	:= RCE->RCE_CODIGO

		(cAlias)->HJV_CODIGO	:= RCE->RCE_CODIGO
		(cAlias)->HJV_DESC	:= RCE->RCE_DESCRI
		
		RCE->( dbSkip() )
	EndDo
	
return