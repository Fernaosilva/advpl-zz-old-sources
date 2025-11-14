
#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstituicao
Extrator para a dimensão Instituição do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   06/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXInstituicao(aParam)
	
	// processa a tabela de Instituicao
	BIXInstituicao():BIXInstituicao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstituicao
Classe do extrator para a dimensão Instituição do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   06/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXInstituicao from BIXProcess
	
	method BIXInstituicao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstituicao
Construtor do extrator para a dimensão Instituição do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   06/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXInstituicao(aParam) class BIXInstituicao
	Local aFKs := {}

	aAdd( aFKs, {"HJN_INSTIT", "RA0"} )

	::BIXProcess(aParam, aFKs, "HJN")
return



//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   06/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXInstituicao

	RA0->( dbSetOrder(1) )
	RA0->( dbSeek(xFilial("RA0")) )
	While RA0->(! EoF() ) .And. RA0->RA0_FILIAL == xFilial("RA0")
		(cAlias)->( dbAppend() )

		(cAlias)->RA0_ENTIDA	:= RA0->RA0_ENTIDA

		(cAlias)->HJN_CODIGO	:= RA0->RA0_ENTIDA
		(cAlias)->HJN_DESC	:= RA0->RA0_DESC
		
		RA0->( dbSkip() )
	EndDo
	
return