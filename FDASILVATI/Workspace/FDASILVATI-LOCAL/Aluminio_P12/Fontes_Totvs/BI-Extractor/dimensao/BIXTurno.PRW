#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTurno
Extrator para a dimensão Turno do Projeto Extrator TOTVS B.I.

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
function BIXTurno(aParam)
	
	// processa a tabela de Turno
	BIXTurno():BIXTurno(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTurno
Classe do extrator para a dimensão Turno do Projeto Extrator TOTVS B.I.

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
Class BIXTurno from BIXProcess
	
	method BIXTurno() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTurno
Construtor do extrator para a dimensão Turno do Projeto Extrator TOTVS B.I.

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
method BIXTurno(aParam) class BIXTurno
	Local aFKs := {}

	aAdd( aFKs, {"HJU_TURNO", "SR6"} )

	::BIXProcess(aParam, aFKs, "HJU")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   09/08/2010
@param cAlias, Alias usado para abrir o Turnor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTurno

	SR6->( dbSetOrder(1) )
	SR6->( dbSeek(xFilial("SR6")) )
	While SR6->(! EoF() ) .And. SR6->R6_FILIAL == xFilial("SR6")	
		(cAlias)->( dbAppend() )
		(cAlias)->R6_TURNO	:= SR6->R6_TURNO


		(cAlias)->HJU_CODIGO	:= SR6->R6_TURNO
		(cAlias)->HJU_DESC	:= SR6->R6_DESC
		
		SR6->( dbSkip() )
	EndDo
	
return