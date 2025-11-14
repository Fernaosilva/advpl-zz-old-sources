#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilComercial
Extrator para a dimensão Familia Comercial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   05/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXFamilComercial(aParam)
	
	// processa a tabela de Familia Comercial
	BIXFamilComercial():BIXFamilComercial(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilComercial
Classe do extrator para a dimensão Familia Comercial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   05/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXFamilComercial from BIXProcess
	
	method BIXFamilComercial() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilComercial
Construtor do extrator para a dimensão Familia Comercial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   05/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXFamilComercial(aParam) class BIXFamilComercial
	Local aFKs := {}

	aAdd( aFKs, {"HG1_FAMCOM", "ACU"} )

	::BIXProcess(aParam, aFKs, "HG1")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   05/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFamilComercial

	ACU->( dbSetOrder(1) )
	If ACU->( dbSeek(xFilial("ACU")) )
		While ACU->(! EoF() ) .And. ACU->ACU_FILIAL == xFilial("ACU")
			(cAlias)->( dbAppend() )
			
			//CHAVES ÚNICAS 
			(cAlias)->ACU_COD		:= ACU->ACU_COD
			
			//Campos stage 
			(cAlias)->HG1_CODIGO	:= ACU->ACU_COD
			(cAlias)->HG1_DESC	:= ACU->ACU_DESC
			(cAlias)->HG1_UNFACO	:= DESC_EMPTY
			
			ACU->( dbSkip() )
		EndDo
	EndIf
	
return