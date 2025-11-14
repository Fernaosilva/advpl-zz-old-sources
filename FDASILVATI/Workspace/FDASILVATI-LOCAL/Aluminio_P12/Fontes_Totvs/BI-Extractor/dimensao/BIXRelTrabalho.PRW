#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRelTrabalho
Extrator para a dimensão Relação de Trabalho do Projeto Extrator TOTVS B.I.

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
function BIXRelTrabalho(aParam)
	
	// processa a tabela de Familia Material
	BIXRelTrabalho():BIXRelTrabalho(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRelTrabalho
Classe do extrator para a dimensão Relação de Trabalho do Projeto Extrator TOTVS B.I.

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
Class BIXRelTrabalho from BIXProcess
	
	method BIXRelTrabalho() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRelTrabalho
Construtor do extrator para a dimensão Relação de Trabalho do Projeto Extrator TOTVS B.I.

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
method BIXRelTrabalho(aParam) class BIXRelTrabalho
	Local aFKs := {}
	
	aAdd( aFKs, {"HKD_RELTRB", "SX5"} )
	::BIXProcess(aParam, aFKs, "HKD")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRelTrabalho
	
	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'38') )
		While SX5->(! EoF() ) .AND. SX5->X5_TABELA == '38'
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HKD_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HKD_DESC		:= X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf
	
return