#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoAfastamento
Extrator para a dimensão Motivo de Afastamento do Projeto Extrator TOTVS B.I.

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
function BIXMotivoAfastamento(aParam)
	
	// processa a tabela de Motivo de Afastamento 
	BIXMotivoAfastamento():BIXMotivoAfastamento(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoAfastamento
Classe do extrator para a dimensão Motivo de Afastamento do Projeto Extrator TOTVS B.I.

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
Class BIXMotivoAfastamento from BIXProcess
	
	method BIXMotivoAfastamento() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivoAfastamento
Construtor do extrator para a dimensão Motivo de Afastamento do Projeto Extrator TOTVS B.I.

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
method BIXMotivoAfastamento(aParam) class BIXMotivoAfastamento
	Local aFKs := {}
	
	aAdd( aFKs, {"HJS_MOTMOV", "SX5"} )
	::BIXProcess(aParam, aFKs, "HJS")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMotivoAfastamento
	
	SX5->( dbSetOrder(1) )
	If SX5->( dbSeek(xFilial("SX5")+'30') )
		While SX5->(! EoF() ) .AND. SX5->X5_TABELA == '30'
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HJS_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HJS_DESC		:= X5Descri()
			
			SX5->( dbSkip() )
		EndDo
	EndIf
	SX5->( dbCloseArea() )

	SRX->( dbSetOrder(1) )
	If SRX->( dbSeek(xFilial("SX5")+'32') )
		While SRX->(! EoF() ) .AND. SRX->RX_TIP == '32'
			(cAlias)->( dbAppend() )

			(cAlias)->X5_CHAVE	 	:= SRX->RX_COD
			(cAlias)->HJS_CODIGO	:= SRX->RX_COD
			(cAlias)->HJS_DESC		:= SRX->RX_TXT
			
			SRX->( dbSkip() )
		EndDo
	EndIf
	
return