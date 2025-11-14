#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoRejeicao
Extrator para a dimensão Motivo de Rejeição do Projeto Extrator TOTVS B.I.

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
function BIXMotivoRejeicao(aParam)
	
	// processa a tabela de Motivo de Rejeição  
	BIXMotivoRejeicao():BIXMotivoRejeicao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoRejeicao
Classe do extrator para a dimensão Motivo de Rejeição do Projeto Extrator TOTVS B.I.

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
Class BIXMotivoRejeicao from BIXProcess
	
	method BIXMotivoRejeicao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoRejeicao
Construtor do extrator para a dimensão Motivo de Rejeição do Projeto Extrator TOTVS B.I.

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
method BIXMotivoRejeicao(aParam) class BIXMotivoRejeicao
	::BIXProcess(aParam, nil, "HK0")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMotivoRejeicao
	
	EY1->( dbSetOrder(1) )
	EY1->( dbSeek(xFilial("EY1")) )
	
	While EY1->(! EoF() ) .And. EY1->EY1_FILIAL == xFilial("EY1")			
		(cAlias)->( dbAppend() )

		(cAlias)->HK0_CODIGO	:= EY1->EY1_CLAREJ
		(cAlias)->HK0_DESC	:= EY1->EY1_DSCREJ
		
		EY1->( dbSkip() )
	EndDo
   	
return