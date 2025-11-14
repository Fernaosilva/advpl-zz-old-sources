#include "BIXDefs.ch"
#include "FWCommand.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstabelecimento
Extrator para a dimensão Estabelecimento do Projeto Extrator TOTVS B.I.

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
function BIXEstabelecimento(aParam)
	
	// processa a tabela de Estabelecimento
	BIXEstabelecimento():BIXEstabelecimento(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstabelecimento
Classe do extrator para a dimensão Estabelecimento do Projeto Extrator TOTVS B.I.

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
Class BIXEstabelecimento from BIXProcess
	
	method BIXEstabelecimento() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstabelecimento
Construtor do extrator para a dimensão Estabelecimento do Projeto Extrator TOTVS B.I.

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
method BIXEstabelecimento(aParam) class BIXEstabelecimento
	::BIXProcess(aParam, nil, "HKK")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEstabelecimento
	Local cCodFil	:= ""
	Local cLayEmp	:= FWSM0Layout(, 1) // Retorna o layout para a empresa
	Local cLayUni	:= FWSM0Layout(, 2) // Retorna o layout para a unidade de negócio

	//---------------------------------------------------------------------------
	// Se estiver utilizando gestão de empresa, a chave gerada deve conter as
	// informações do grupo de empresas, empresa, unidade de negócio e filial
	// seguindo a definição do layout no SIGAMAT.EMP (M0_LEIAUTE)
	//---------------------------------------------------------------------------
	If !Empty(cLayEmp) .Or. !Empty(cLayUni)
		// Atribui a empresa para criação da chave (caso exista)
		if !Empty(FWCompany())
			cCodFil += FWCompany() + "|"
		endif

		// Atribui a unidade de negócio para criação da chave (caso exista)
		if !Empty(FWUnitBusiness())
			cCodFil += FWUnitBusiness() + "|"
		endif
	EndIf

	cCodFil += FWFilial()

	(cAlias)->( dbAppend() )

//	(cAlias)->HKK_ESTABL - Tratamento padrão - Base Extractor

	(cAlias)->HKK_CODIGO := cCodFil
	(cAlias)->HKK_NOME := FWFilialName()
return