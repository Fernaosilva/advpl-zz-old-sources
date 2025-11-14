#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCargo
Extrator para a dimensão Cargo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//--------------------------------------------------------------------
function BIXCargo(aParam)
	
	// processa a tabela de Cargo 
	BIXCargo():BIXCargo(aParam)
	
return

//--------------------------------------------------------------------
/*/{Protheus.doc} BIXCargo
Classe do extrator para a dimensão Cargo do Projeto Extrator TOTVS B.I.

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
Class BIXCargo from BIXProcess
	
	method BIXCargo() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCargo
Construtor do extrator para a dimensão Cargo do Projeto Extrator TOTVS B.I.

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
method BIXCargo(aParam) class BIXCargo
	Local aFKs := {}

	aAdd( aFKs, {"HJP_CARGO", "SRJ"} )
	::BIXProcess(aParam, aFKs, "HJP")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCargo

	SRJ->( dbSetOrder(1) )
	SRJ->( dbSeek(xFilial("SRJ")) )
	While SRJ->(! EoF() ) .And. SRJ->RJ_FILIAL == xFilial("SRJ")	
		(cAlias)->( dbAppend() )

		(cAlias)->RJ_FUNCAO  := SRJ->RJ_FUNCAO

		(cAlias)->HJP_CODIGO := SRJ->RJ_FUNCAO
		(cAlias)->HJP_DESC   := SRJ->RJ_DESC   
		(cAlias)->HJP_NIVEL  := DESC_EMPTY
		(cAlias)->HJP_CC     := DESC_EMPTY
				
		SRJ->( dbSkip() )
	EndDo
	
return