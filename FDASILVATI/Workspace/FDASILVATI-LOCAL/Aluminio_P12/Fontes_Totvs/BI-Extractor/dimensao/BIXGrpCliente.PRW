#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpCliente
Extrator para a dimensão Grupo de Cliente do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/06/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXGrpCliente(aParam)
	
	// processa a tabela de Grupo de Cliente
	BIXGrpCliente():BIXGrpCliente(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpCliente
Classe do extrator para a dimensão Grupo de Cliente do Projeto Extrator TOTVS B.I.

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
Class BIXGrpCliente from BIXProcess
	
	method BIXGrpCliente() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpCliente
Construtor do extrator para a dimensão Grupo de Cliente do Projeto Extrator TOTVS B.I.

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
method BIXGrpCliente(aParam) class BIXGrpCliente
	::BIXProcess(aParam, NIL, "HJ0")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXGrpCliente
	Local aGrupos := {}
	Local nInd := 0	
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))        
	
	If SX3->(dbSeek("A1_TIPO"))
		aGrupos := StrToKarr( X3CBox(), ";" )
	EndIf

	for nInd := 1 to len( aGrupos )
		(cAlias)->( dbAppend() )
		(cAlias)->HJ0_GRPCLI := SubSTR(aGrupos[nInd],1,1)
		(cAlias)->HJ0_CODIGO := SubSTR(aGrupos[nInd],1,1)
		(cAlias)->HJ0_DESC 	:= SubSTR(aGrupos[nInd],3, Len(aGrupos[nInd]))
	next

return