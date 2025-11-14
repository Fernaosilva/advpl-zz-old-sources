#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrauInstrucao
Extrator para a dimensão Grau de Instrucao do Projeto Extrator TOTVS B.I.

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
function BIXGrauInstrucao(aParam)
	
	// processa a tabela de Grau de Instrucao 
	BIXGrauInstrucao():BIXGrauInstrucao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrauInstrucao
Classe do extrator para a dimensão Grau de Instrucao do Projeto Extrator TOTVS B.I.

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
Class BIXGrauInstrucao from BIXProcess
	
	method BIXGrauInstrucao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrauInstrucao
Construtor do extrator para a dimensão Grau de Instrucao do Projeto Extrator TOTVS B.I.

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
method BIXGrauInstrucao(aParam) class BIXGrauInstrucao
	Local aFKs := {}
	
	aAdd( aFKs, {"HK9_GRAINS", "SX5"} )
	::BIXProcess(aParam, aFKs, "HK9")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXGrauInstrucao
	
	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'26') )
		While SX5->(! EoF() ) .AND. SX5->X5_TABELA == '26'
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HK9_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HK9_DESC		:= X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf
	
return