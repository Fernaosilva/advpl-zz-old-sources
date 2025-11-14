#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComprador
Extrator para a dimensão Comprador do Projeto Extrator TOTVS B.I.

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
function BIXComprador(aParam)
	
	// processa a tabela de Comprador
	BIXComprador():BIXComprador(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComprador
Classe do extrator para a dimensão Comprador do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   27/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXComprador from BIXProcess
	
	method BIXComprador() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComprador
Construtor do extrator para a dimensão Comprador do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   27/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXComprador(aParam) class BIXComprador
	Local aFKs := {}

	aAdd( aFKs, {"HJZ_CMPRDR", "SY1"} )

	::BIXProcess(aParam, aFKs, "HJZ")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   27/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXComprador

	SY1->( dbSetOrder(1) )
	SY1->( dbSeek(xFilial("SY1")) ) 
	While SY1->(! EoF() ) .And. SY1->Y1_FILIAL == xFilial("SY1")
		(cAlias)->( dbAppend() )

		(cAlias)->Y1_COD		:= SY1->Y1_COD

		(cAlias)->HJZ_CODIGO	:= SY1->Y1_USER
		(cAlias)->HJZ_NOME	:= SY1->Y1_NOME
		
		SY1->( dbSkip() )
	EndDo
	
return