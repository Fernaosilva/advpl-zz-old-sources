#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTransportadora
Extrator para a dimensão Transportadora do Projeto Extrator TOTVS B.I.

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
function BIXTransportadora(aParam)
	
	// processa a tabela de Transportadora
	BIXTransportadora():BIXTransportadora(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTransportadora
Classe do extrator para a dimensão Transportadora do Projeto Extrator TOTVS B.I.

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
Class BIXTransportadora from BIXProcess
	
	method BIXTransportadora() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTransportadora
Construtor do extrator para a dimensão Transportadora do Projeto Extrator TOTVS B.I.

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
method BIXTransportadora(aParam) class BIXTransportadora
	Local aFKs := {}

	aAdd( aFKs, {"HJ2_TRANSP", "SA4"} )

	::BIXProcess(aParam, aFKs, "HJ2")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTransportadora
	
	SA4->( dbSetOrder(1) )
	If SA4->( dbSeek(xFilial("SA4")) )
		While SA4->(! EoF() ) .And. SA4->A4_FILIAL == xFilial("SA4")
			(cAlias)->( dbAppend() )
			
			//Chave Única 

			(cAlias)->A4_COD		:= SA4->A4_COD
			
			//Campos Stage 

			(cAlias)->HJ2_CODIGO	:= SA4->A4_COD
			(cAlias)->HJ2_NOME		:= SA4->A4_NOME
			(cAlias)->HJ2_NOMEAB	:= SA4->A4_NREDUZ
			
			SA4->( dbSkip() )
		EndDo
	EndIf
	
	
return