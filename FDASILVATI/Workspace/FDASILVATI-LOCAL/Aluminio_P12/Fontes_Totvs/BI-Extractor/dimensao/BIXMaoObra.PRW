#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMaoObra
Extrator para a dimensão Mão de Obra do Projeto Extrator TOTVS B.I.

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
function BIXMaoObra(aParam)
	
	// processa a tabela de Mão de Obra
	BIXMaoObra():BIXMaoObra(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMaoObra
Classe do extrator para a dimensão Mão de Obra do Projeto Extrator TOTVS B.I.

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
Class BIXMaoObra from BIXProcess
	
	method BIXMaoObra() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMaoObra
Construtor do extrator para a dimensão Mão de Obra do Projeto Extrator TOTVS B.I.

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
method BIXMaoObra(aParam) class BIXMaoObra
	::BIXProcess(aParam, nil, "HJQ")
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
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMaoObra
	Local aTpMob := {}
	Local nInd := 0	
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))        
	
	If SX3->(dbSeek("RJ_MAOBRA"))
		aTpMob := StrToKarr( X3CBox(), ";" )
	EndIf

	for nInd := 1 to len( aTpMob )
		(cAlias)->( dbAppend() )
		(cAlias)->HJQ_TIPMOB := SubSTR(aTpMob[nInd],1,1)
		(cAlias)->HJQ_CODIGO := SubSTR(aTpMob[nInd],1,1)
		(cAlias)->HJQ_DESC 	:= SubSTR(aTpMob[nInd],3, Len(aTpMob[nInd]))
	next

return