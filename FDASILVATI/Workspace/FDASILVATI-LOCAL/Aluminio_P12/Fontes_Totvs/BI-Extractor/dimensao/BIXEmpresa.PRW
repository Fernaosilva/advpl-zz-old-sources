#include "BIXDefs.ch"
#include "FWCommand.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEmpresa
Extrator para a dimensão Empresa do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   14/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXEmpresa(aParam)
	
	// processa a tabela de Empresa
	BIXEmpresa():BIXEmpresa(aParam)
	
return

//--------------------------------------------------------------------
/*/{Protheus.doc} BIXEmpresa
Classe do extrator para a dimensão Empresa do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXEmpresa from BIXProcess

	method BIXEmpresa() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEmpresa
Construtor do extrator para a dimensão Empresa do Projeto Extrator TOTVS B.I.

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
method BIXEmpresa(aParam) class BIXEmpresa
	::BIXProcess(aParam, nil, "HJ4")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEmpresa
	Local cCodCompany := FWGrpCompany()
	Local cEmpCompany := Trim(FWGrpName())

	if ! Empty(FWCompany())
		cCodCompany += "|" + Trim(FWCompany())

		if ! Empty(FWCompanyName())
			cEmpCompany += "|" + Trim(FWCompanyName())
		endif
	endif

	(cAlias)->( dbAppend() )
//	(cAlias)->HJ4_EMPRES - Tratamento padrão - Base Extractor
	(cAlias)->HJ4_CODIGO	:= cCodCompany
	(cAlias)->HJ4_DESCGR	:= FWGrpName()
	(cAlias)->HJ4_NOME		:= cEmpCompany

return .t.