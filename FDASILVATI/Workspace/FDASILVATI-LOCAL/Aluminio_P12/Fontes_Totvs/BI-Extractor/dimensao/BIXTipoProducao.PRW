#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoProducao
Extrator para a dimensão Tipo Produção do Projeto Extrator TOTVS B.I.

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
function BIXTipoProducao(aParam)
	
	// processa a tabela de Tipo Produção
	BIXTipoProducao():BIXTipoProducao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoProducao
Classe do extrator para a dimensão Tipo Produção do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXTipoProducao from BIXProcess
	
	method BIXTipoProducao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoProducao
Construtor do extrator para a dimensão Tipo Produção do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXTipoProducao(aParam) class BIXTipoProducao
	Local aFKs := {}
	::BIXProcess(aParam, aFKs, "HQU")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   26/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoProducao
	Local aTpProd := {}
	Local nInd := 0	
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))        
	
	If SX3->(dbSeek("C2_TPOP"))
		aTpProd := StrToKarr( X3CBox(), ";" )
	EndIf

	for nInd := 1 to len( aTpProd )
		(cAlias)->( dbAppend() )
		(cAlias)->HQU_TIPPRD := SubSTR(aTpProd[nInd],1,1)
		(cAlias)->HQU_CODIGO := SubSTR(aTpProd[nInd],1,1)
		(cAlias)->HQU_DESC 	:= SubSTR(aTpProd[nInd],3, Len(aTpProd[nInd]))
	next
	
return