#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCondicaoPagto
Extrator para a dimensão Condição de Pagamento do Projeto Extrator TOTVS B.I.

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
function BIXCondicaoPagto(aParam)
	
	// processa a tabela de Condição de Pagamento
	BIXCondicaoPagto():BIXCondicaoPagto(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCondicaoPagto
Classe do extrator para a dimensão Grupo de Cliente do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCondicaoPagto from BIXProcess
	
	method BIXCondicaoPagto() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCondicaoPagto
Construtor do extrator para a dimensão Condição de Pagamento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCondicaoPagto(aParam) class BIXCondicaoPagto
	Local aFKs := {}

	aAdd( aFKs, {"HJA_CONDPG", "SE4"} )

	::BIXProcess(aParam, aFKs, "HJA")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   23/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCondicaoPagto

	SE4->( dbSetOrder(1) )
	If SE4->( dbSeek(xFilial("SE4")) )
		While SE4->(! EoF() ) .And. SE4->E4_FILIAL == xFilial("SE4")
			(cAlias)->( dbAppend() )
			
			//Chave Única
			(cAlias)->E4_CODIGO	:= SE4->E4_CODIGO
			
			//Campos Stage
			(cAlias)->HJA_CODIGO	:= SE4->E4_CODIGO
			(cAlias)->HJA_DESC	:= SE4->E4_DESCRI
			
			SE4->( dbSkip() )
		EndDo
	EndIf
	
return