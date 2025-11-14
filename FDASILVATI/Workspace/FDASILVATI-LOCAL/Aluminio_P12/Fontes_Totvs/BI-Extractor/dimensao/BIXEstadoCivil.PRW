#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstadoCivil
Extrator para a dimensão Estado Civil do Projeto Extrator TOTVS B.I.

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
function BIXEstadoCivil(aParam)
	
	// processa a tabela de Estado Civil 
	BIXEstadoCivil():BIXEstadoCivil(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstadoCivil
Classe do extrator para a dimensão Estado Civil do Projeto Extrator TOTVS B.I.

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
Class BIXEstadoCivil from BIXProcess
	
	method BIXEstadoCivil() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstadoCivil
Construtor do extrator para a dimensão Estado Civil do Projeto Extrator TOTVS B.I.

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
method BIXEstadoCivil(aParam) class BIXEstadoCivil
	Local aFKs := {}

	aAdd( aFKs, {"HKE_ESTCIV", "SX5"} )

	::BIXProcess(aParam, aFKs, "HKE")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEstadoCivil

	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'33') )
		While SX5->(! EoF() ) .AND. SX5->X5_TABELA == '33'
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE   	:= SX5->X5_CHAVE
			(cAlias)->HKE_CODIGO 	:= SX5->X5_CHAVE
			(cAlias)->HKE_DESC		:= X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf
	
return