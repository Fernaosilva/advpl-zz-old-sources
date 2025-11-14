#include "BIXDefs.ch"
 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitExportacao
Extrator para a dimensão Situação Exportação do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXSitExportacao(aParam)
	
	// processa a tabela de Categoria Salarial
	BIXSitExportacao():BIXSitExportacao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitExportacao
Classe do extrator para a dimensão Situação Exportação do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXSitExportacao from BIXProcess
	
	method BIXSitExportacao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitExportacao
Construtor do extrator para a dimensão Situação Exportação do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   12/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXSitExportacao(aParam) class BIXSitExportacao
	Local aFKs := {}
	
	aAdd( aFKs, {"HGJ_SITEXP", "SX5"} )
	::BIXProcess(aParam, aFKs, "HGJ")
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   12/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSitExportacao
	
	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'YC') )
		While SX5->(! EoF() ) .AND. SX5->X5_TABELA == 'YC'
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE 		:= SX5->X5_CHAVE
			(cAlias)->HGJ_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HGJ_DESC		:= X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf
	
return