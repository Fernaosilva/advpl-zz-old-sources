#include "BIXDefs.ch"
#include "FWCommand.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnOrganizacional
Extrator para a dimensão Unidade Organizacional Extrator TOTVS B.I.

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
function BIXUnOrganizacional(aParam)
	
	// processa a tabela de Empresa
	BIXUnOrganizacional():BIXUnOrganizacional(aParam)
	
return

//--------------------------------------------------------------------
/*/{Protheus.doc} BIXUnOrganizacional
Classe do extrator para a dimensão Unidade Organizacional Extrator TOTVS B.I.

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
Class BIXUnOrganizacional from BIXProcess

	method BIXUnOrganizacional() constructor
	method BIXAdvPL()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnOrganizacional
Construtor do extrator para a dimensão Unidade Organizacional Extrator TOTVS B.I.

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
method BIXUnOrganizacional(aParam) class BIXUnOrganizacional
	::BIXProcess(aParam, nil, "HQ8")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXUnOrganizacional
	//Local cCodCompany := FWGrpCompany()
	//Local cEmpCompany := FWGrpName()

	/*if ! Empty(FWCompany())
		cCodCompany += "|" + Trim(FWCompany())
	endif

	if ! Empty(FWCompanyName())
		cEmpCompany += "|" + Trim(FWCompanyName())
	endif*/
	
	(cAlias)->( dbAppend() )

	(cAlias)->HQ8_UNIORG	:= FWGrpCompany() //cCodCompany
	(cAlias)->HQ8_CODIGO	:= FWGrpCompany() //FWGrpName()
	(cAlias)->HQ8_DESC		:= FWGrpName() //cEmpCompany

return .t.