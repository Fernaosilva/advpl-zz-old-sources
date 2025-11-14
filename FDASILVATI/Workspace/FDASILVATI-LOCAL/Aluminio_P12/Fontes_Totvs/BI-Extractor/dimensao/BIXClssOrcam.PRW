#include "BIXDefs.ch" 


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClssOrcam
Extrator para a dimensão Classe Orçamentária do Projeto Extrator TOTVS B.I.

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
function BIXClssOrcam(aParam)
	
	// processa a tabela de Operação
	BIXClssOrcam():BIXClssOrcam(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClssOrcam
Classe do extrator para a dimensão Classe Orçamentária do Projeto Extrator TOTVS B.I.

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
Class BIXClssOrcam from BIXProcess
	
	method BIXClssOrcam() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClssOrcam
Construtor do extrator para a dimensão Classe Orçamentária do Projeto Extrator TOTVS B.I.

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
method BIXClssOrcam(aParam) class BIXClssOrcam
	Local aFKs := {}

	aAdd( aFKs, {"HHM_CLORCT", "AK6"} )

	::BIXProcess(aParam, aFKs, "HHM")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXClssOrcam

	AK6->( dbSetOrder(1) )
	If AK6->( dbSeek(xFilial("AK6")) )
		While AK6->(! EoF() ) .And. AK6->AK6_FILIAL == xFilial("AK6")
			(cAlias)->( dbAppend() )
			
			//Chave Única
			(cAlias)->AK6_CODIGO := AK6->AK6_CODIGO
			
			//Campos Stage
			(cAlias)->HHM_CODIGO := AK6->AK6_CODIGO
			(cAlias)->HHM_DESC	 := AK6->AK6_DESCRI
			
			AK6->( dbSkip() )
		EndDo
	EndIf
	
return