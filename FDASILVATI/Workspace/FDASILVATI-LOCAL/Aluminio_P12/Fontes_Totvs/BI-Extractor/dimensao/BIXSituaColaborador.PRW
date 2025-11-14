#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituaColaborador
Extrator para a dimensão Situação do Colaborador do Projeto Extrator TOTVS B.I.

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
function BIXSituaColaborador(aParam)
	
	// processa a tabela de Situação do Colaborador 
	BIXSituaColaborador():BIXSituaColaborador(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituaColaborador
Classe do extrator para a dimensão Situação do Colaborador do Projeto Extrator TOTVS B.I.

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
Class BIXSituaColaborador from BIXProcess
	
	method BIXSituaColaborador() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituaColaborador
Construtor do extrator para a dimensão Situação do Colaborador do Projeto Extrator TOTVS B.I.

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
method BIXSituaColaborador(aParam) class BIXSituaColaborador
	Local aFKs := {}
	
	aAdd( aFKs, {"HKA_SITCLB", "SX5"} )
	
	::BIXProcess(aParam, aFKs, "HKA")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSituaColaborador
	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'31') )
		While SX5->(! EoF() ) .AND. SX5->X5_TABELA == '31'
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE 	 := SX5->X5_CHAVE
			(cAlias)->HKA_CODIGO := SX5->X5_CHAVE
			(cAlias)->HKA_DESC	 := X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf
	
return