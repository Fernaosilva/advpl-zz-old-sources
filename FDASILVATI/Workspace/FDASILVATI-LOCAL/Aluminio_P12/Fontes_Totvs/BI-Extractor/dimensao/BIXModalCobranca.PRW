#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModalCobranca
Extrator para a dimensão Modalidade (Cobrança) do Projeto Extrator TOTVS B.I.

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
function BIXModalCobranca(aParam)
	
	// processa a tabela de Modalidade (Cobranca)
	BIXModalCobranca():BIXModalCobranca(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModalCobranca
Classe do extrator para a dimensão Modalidade (Cobrança) do Projeto Extrator TOTVS B.I.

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
Class BIXModalCobranca from BIXProcess
	
	method BIXModalCobranca() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModalCobranca
Construtor do extrator para a dimensão Modalidade (Cobrança) do Projeto Extrator TOTVS B.I.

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
method BIXModalCobranca(aParam) class BIXModalCobranca
	Local aFKs := {}
	
	aAdd( aFKs, {"HJF_MODALI", "SX5"} )
	
	::BIXProcess(aParam, aFKs, "HJF")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXModalCobranca
	
	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'07') )
		While SX5->(! EoF() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == '07'
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE   := SX5->X5_CHAVE
			(cAlias)->HJF_CODIGO := SX5->X5_CHAVE
			(cAlias)->HJF_DESC	 := X5Descri()

			SX5->( dbSkip() )
		EndDo
	EndIf
	
return