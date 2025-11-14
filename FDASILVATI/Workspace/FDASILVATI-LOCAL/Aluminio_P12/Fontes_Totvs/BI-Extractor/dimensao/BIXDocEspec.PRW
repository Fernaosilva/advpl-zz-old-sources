#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDocEspec
Extrator para a dimensão Espécie de Documento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXDocEspec(aParam)
	
	// processa a tabela de Espécie de Documento
	BIXDocEspec():BIXDocEspec(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDocEspec
Classe do extrator para a dimensão Espécie de Documento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXDocEspec from BIXProcess
	
	method BIXDocEspec() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDocEspec
Construtor do extrator para a dimensão Espécie de Documento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXDocEspec(aParam) class BIXDocEspec
	Local aFKs := {}
	
	aAdd( aFKs, {"HJG_ESPDOC", "SX5"} )
	::BIXProcess(aParam, aFKs, "HJG")
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   01/09/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDocEspec

	SX5->( dbSetOrder(1) )
	
	If SX5->( dbSeek(xFilial("SX5")+'05') )
		While SX5->(! EoF() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == '05'
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE	 	:= SX5->X5_CHAVE
			(cAlias)->HJG_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HJG_DESC		:= X5Descri()
			(cAlias)->HJG_TIPO		:= DESC_EMPTY

			SX5->( dbSkip() )
		EndDo
	EndIf
	
return