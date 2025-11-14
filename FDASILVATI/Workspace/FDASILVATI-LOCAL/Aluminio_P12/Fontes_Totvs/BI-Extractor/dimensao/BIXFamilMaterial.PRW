#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilMaterial
Extrator para a dimensão Familia Material do Projeto Extrator TOTVS B.I.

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
function BIXFamilMaterial(aParam)
	
	// processa a tabela de Familia Material
	BIXFamilMaterial():BIXFamilMaterial(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilMaterial
Classe do extrator para a dimensão Familia Material do Projeto Extrator TOTVS B.I.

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
Class BIXFamilMaterial from BIXProcess
	
	method BIXFamilMaterial() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilMaterial
Construtor do extrator para a dimensão Familia Material do Projeto Extrator TOTVS B.I.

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
method BIXFamilMaterial(aParam) class BIXFamilMaterial
	Local aFKs := {}
	
	aAdd( aFKs, {"HG2_FAMMAT", "SX5"} )
	
	::BIXProcess(aParam, aFKs, "HG2")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFamilMaterial

	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'02') )
		While SX5->(! EoF() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == '02'
		
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE	 	:= SX5->X5_CHAVE
			(cAlias)->HG2_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HG2_DESC		:= X5Descri()
			(cAlias)->HG2_UNFAMA 	:= DESC_EMPTY
			
			SX5->( dbSkip() )
		EndDo
	EndIf
	
return