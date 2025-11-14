
#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstrutor
Extrator para a dimensão Instrutor do Projeto Extrator TOTVS B.I.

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
function BIXInstrutor(aParam)
	
	// processa a tabela de Instrutor
	BIXInstrutor():BIXInstrutor(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstrutor
Classe do extrator para a dimensão Instrutor do Projeto Extrator TOTVS B.I.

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
Class BIXInstrutor from BIXProcess
	
	method BIXInstrutor() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstrutor
Construtor do extrator para a dimensão Instrutor do Projeto Extrator TOTVS B.I.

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
method BIXInstrutor(aParam) class BIXInstrutor
	Local aFKs := {}

	aAdd( aFKs, {"HJO_INSTRU", "RA7"} )

	::BIXProcess(aParam, aFKs, "HJO")
return



//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   10/08/2010
@param cAlias, Alias usado para abrir o Instrutorr
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXInstrutor

	RA7->( dbSetOrder(1) )
	RA7->( dbSeek(xFilial("RA7")) )
	While RA7->(! EoF() ) .And. RA7->RA7_FILIAL == xFilial("RA7")	
		(cAlias)->( dbAppend() )
		(cAlias)->RA7_INSTRU	:= RA7->RA7_INSTRU

		(cAlias)->HJO_CODIGO	:= RA7->RA7_INSTRU
		(cAlias)->HJO_NOME	:= RA7->RA7_NOME
		
		RA7->( dbSkip() )
	EndDo

return