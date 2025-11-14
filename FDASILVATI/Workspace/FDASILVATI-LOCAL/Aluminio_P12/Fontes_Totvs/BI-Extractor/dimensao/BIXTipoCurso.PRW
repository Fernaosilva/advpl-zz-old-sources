#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoCurso
Extrator para a dimensão Tipo de Curso do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXTipoCurso(aParam)
	
	// processa a tabela de TipoCurso
	BIXTipoCurso():BIXTipoCurso(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoCurso
Classe do extrator para a dimensão Tipo de Curso do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXTipoCurso from BIXProcess
	
	method BIXTipoCurso() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoCurso
Construtor do extrator para a dimensão Tipo de Curso do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   09/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXTipoCurso(aParam) class BIXTipoCurso
	Local aFKs := {}

	aAdd( aFKs, {"HG6_TIPCUR", "SQX"} )

	::BIXProcess(aParam, aFKs, "HG6")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   09/08/2010
@param cAlias, Alias usado para abrir o TipoCurso
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoCurso	
	
	SQX->( dbSetOrder(1) )
	SQX->( dbSeek(xFilial("SQX")) )
	While SQX->(! EoF() ) .And. SQX->QX_FILIAL == xFilial("SQX")			
		(cAlias)->( dbAppend() )
		(cAlias)->QX_CODIGO 	:= SQX->QX_CODIGO


		(cAlias)->HG6_CODIGO	:= SQX->QX_CODIGO
		(cAlias)->HG6_DESC	:= SQX->QX_DESC
		
		SQX->( dbSkip() )
	EndDo
	
return