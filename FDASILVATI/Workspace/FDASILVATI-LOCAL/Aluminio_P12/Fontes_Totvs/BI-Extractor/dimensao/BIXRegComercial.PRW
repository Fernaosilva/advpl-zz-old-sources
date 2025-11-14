#include "BIXDefs.ch"
 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegComercial
Extrator para a dimensão Região Comercial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXRegComercial(aParam)
	
	// processa a tabela de Região Comercial 
	BIXRegComercial():BIXRegComercial(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegComercial
Classe do extrator para a dimensão Região Comercial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXRegComercial from BIXProcess
	
	method BIXRegComercial() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegComercial
Construtor do extrator para a dimensão Região Comercial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXRegComercial(aParam) class BIXRegComercial
	Local aFKs := {}
	
	aAdd( aFKs, {"HGD_REGCOM", "ACY"} )
	
	::BIXProcess(aParam, aFKs, "HGD")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   10/09/2012
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) Class BIXRegComercial

	ACY->( DbSetOrder(1) )
	If ACY->( DbSeek(xFilial("ACY")))
		While ACY->(! EoF() ) .And. ACY->ACY_FILIAL == xFilial("ACY")
		
			(cAlias)->( DbAppend() )
			
			(cAlias)->ACY_GRPVEN  := ACY->ACY_GRPVEN		
			(cAlias)->HGD_CODIGO  := ACY->ACY_GRPVEN
			(cAlias)->HGD_DESC    := ACY->ACY_DESCRI
			
			ACY->( DbSkip() )
		EndDo
	EndIf
	
	
Return