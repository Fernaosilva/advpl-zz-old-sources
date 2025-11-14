#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoHoras
Extrator para a dimensão Tipo de Horas do Projeto Extrator TOTVS B.I.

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
function BIXTipoHoras(aParam)
	
	// processa a tabela de Tipo de Horas 
	BIXTipoHoras():BIXTipoHoras(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoHoras
Classe do extrator para a dimensão Tipo de Horas do Projeto Extrator TOTVS B.I.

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
Class BIXTipoHoras from BIXProcess
	
	method BIXTipoHoras() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoHoras
Construtor do extrator para a dimensão Tipo de Horas do Projeto Extrator TOTVS B.I.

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
method BIXTipoHoras(aParam) class BIXTipoHoras
	Local aFKs := {}
	::BIXProcess(aParam, aFKs, "HJI")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoHoras 
	Local aTpHoras := {}
	Local nInd := 0	
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))        
	
	If SX3->(dbSeek("P9_CLASEV"))
		aTpHoras := StrToKarr( X3CBox(), ";" )
	EndIf

	for nInd := 1 to len( aTpHoras )
		(cAlias)->( dbAppend() )
		(cAlias)->HJI_TIPHRS := SubSTR(aTpHoras[nInd],1,2)
		(cAlias)->HJI_CODIGO := SubSTR(aTpHoras[nInd],1,2)
		(cAlias)->HJI_DESC 	:= SubSTR(aTpHoras[nInd],4, Len(aTpHoras[nInd]))
	next

Return