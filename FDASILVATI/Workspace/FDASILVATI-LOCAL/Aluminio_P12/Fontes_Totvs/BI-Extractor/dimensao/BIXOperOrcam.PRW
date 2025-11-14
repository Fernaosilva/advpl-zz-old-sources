#include "BIXDefs.ch"                  


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperOrcam
Extrator para a dimensão Operação Orçamentária do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   25/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXOperOrcam(aParam)
	
	// processa a tabela de Operação
	BIXOperOrcam():BIXOperOrcam(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperOrcam
Classe do extrator para a dimensão Operação Orçamentária do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   25/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXOperOrcam from BIXProcess
	
	method BIXOperOrcam() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperOrcam
Construtor do extrator para a dimensão Operação Orçamentária do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   25/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXOperOrcam(aParam) class BIXOperOrcam
	Local aFKs := {}

	aAdd( aFKs, {"HHN_OPORCT", "AKF"} )

	::BIXProcess(aParam, aFKs, "HHN")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   25/02/2013
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOperOrcam

	AKF->( dbSetOrder(1) )
	If AKF->( dbSeek(xFilial("AKF")) )
		While AKF->(! EoF() ) .And. AKF->AKF_FILIAL == xFilial("AKF")
			(cAlias)->( dbAppend() )
			
			//Chave Única
			(cAlias)->AKF_CODIGO := AKF->AKF_CODIGO
			
			//Campos Stage
			(cAlias)->HHN_CODIGO := AKF->AKF_CODIGO
			(cAlias)->HHN_DESC	 := AKF->AKF_DESCRI
			
			AKF->( dbSkip() )
		EndDo
	EndIf
	
return