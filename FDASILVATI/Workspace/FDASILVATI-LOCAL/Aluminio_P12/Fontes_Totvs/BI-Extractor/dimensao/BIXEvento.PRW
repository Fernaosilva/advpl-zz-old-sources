#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvento
Extrator para a dimensão Evento/Verba do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXEvento(aParam)
	
	// processa a tabela de Evento
	BIXEvento():BIXEvento(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvento
Classe do extrator para a dimensão Evento/Verba do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXEvento from BIXProcess
	
	method BIXEvento() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvento
Construtor do extrator para a dimensão Evento/Verba do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXEvento(aParam) class BIXEvento
	Local aFKs := {}

	aAdd( aFKs, {"HJR_EVENTO", "SRV"} )

	::BIXProcess(aParam, aFKs, "HJR")
return



//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   10/08/2010
@param cAlias, Alias usado para abrir o Eventor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEvento
	
	SRV->( dbSetOrder(1) )
	SRV->( dbSeek(xFilial("SRV")) )
	While SRV->(! EoF() ) .And. SRV->RV_FILIAL == xFilial("SRV")	
		(cAlias)->( dbAppend() )
		(cAlias)->RV_COD 		:= SRV->RV_COD

		(cAlias)->HJR_CODIGO	:= SRV->RV_COD
		(cAlias)->HJR_DESC	:= SRV->RV_DESC
		(cAlias)->HJR_INCIDE	:= DESC_EMPTY
		
		SRV->( dbSkip() )
	EndDo
	
return