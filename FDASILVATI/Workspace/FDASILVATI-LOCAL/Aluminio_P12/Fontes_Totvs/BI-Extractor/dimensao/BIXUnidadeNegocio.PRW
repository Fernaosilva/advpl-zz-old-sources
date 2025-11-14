#include "BIXDefs.ch"
#include "FWCommand.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnidadeNegocio
Extrator para a dimensão Unidade de Negocio do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   02/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXUnidadeNegocio(aParam)
	
	// processa a tabela de Unidade de Negocio
	BIXUnidadeNegocio():BIXUnidadeNegocio(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnidadeNegocio
Classe do extrator para a dimensão Unidade de Negocio do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   02/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXUnidadeNegocio from BIXProcess
	
	method BIXUnidadeNegocio() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnidadeNegocio
Construtor do extrator para a dimensão Unidade de Negocio do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   02/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXUnidadeNegocio(aParam) class BIXUnidadeNegocio
	::BIXProcess(aParam, nil, "HJ1")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXUnidadeNegocio
	Local cCod		:= FWUnitBusiness()
	Local cCodUnNeg	:= ""
	Local cDescUnNeg:= ""

	If !Empty(cCod)
		// Atribui a empresa para criação da chave (caso exista)
		if !Empty(FWCompany())
			cCodUnNeg += FWCompany() + "|"
			if !Empty(FWCompanyName())
				cDescUnNeg += Trim(FWCompanyName()) + "|"
			endif
		endif

		cCodUnNeg 	+= cCod
		cDescUnNeg	+= FWUnitName()

		(cAlias)->( dbAppend() )

		(cAlias)->HJ1_CODIGO 	:= cCodUnNeg
		(cAlias)->HJ1_NOME 		:= cDescUnNeg
	EndIf
return