#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCFOP
Extrator para a dimensão CFOP do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXCFOP(aParam)
	
	// processa a tabela de CFOP
	BIXCFOP():BIXCFOP(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCFOP
Classe do extrator para a dimensão CFOP do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCFOP from BIXProcess
	
	method BIXCFOP() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCFOP
Construtor do extrator para a dimensão CFOP do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCFOP(aParam) class BIXCFOP
	Local aFKs := {}
	
	aAdd( aFKs, {"HG0_CFOP", "SX5"} )
	
	::BIXProcess(aParam, aFKs, "HG0")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   22/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCFOP

	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'13') )
		While SX5->(! EoF() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == '13'
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE	:= SX5->X5_CHAVE
			(cAlias)->HG0_CODIGO:= SX5->X5_CHAVE
			(cAlias)->HG0_DESC	:= X5Descri()

			SX5->( dbSkip() )
		EndDo
	EndIf
	
return