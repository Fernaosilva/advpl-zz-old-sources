#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpSaldo
Extrator para a dimensão Tipo Saldo do Projeto Extrator TOTVS B.I.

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
function BIXTpSaldo(aParam)
	
	// processa a tabela de Operação
	BIXTpSaldo():BIXTpSaldo(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpSaldo
Classe do extrator para a dimensão Tipo Saldo do Projeto Extrator TOTVS B.I.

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
Class BIXTpSaldo from BIXProcess
	
	method BIXTpSaldo() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpSaldo
Construtor do extrator para a dimensão Tipo Saldo do Projeto Extrator TOTVS B.I.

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
method BIXTpSaldo(aParam) class BIXTpSaldo
	Local aFKs := {}

	aAdd( aFKs, {"HHT_TPSALD", "AL2"} )

	::BIXProcess(aParam, aFKs, "HHT")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpSaldo 
	Local aGrupos := retGrupos()       
	Local lOk := .F.
	Local nX

	AL2->( dbSetOrder(1) )
	If AL2->( dbSeek( xFilial("AL2") ) )
		While AL2->(! EoF() ) .And. AL2->AL2_FILIAL == xFilial("AL2")
			(cAlias)->( dbAppend() )

			(cAlias)->AL2_TPSALD  := AL2->AL2_TPSALD
			
			(cAlias)->HHT_CODIGO  := AL2->AL2_TPSALD
			(cAlias)->HHT_DESC    := AL2->AL2_DESCRI   
			
			For nX := 1 To Len(aGrupos)
				If aScan(aGrupos[nX][2] , AllTrim(AL2->AL2_TPSALD ) ) <> 0
					(cAlias)->HHT_GRPCOD  := aGrupos[nX][3]
					(cAlias)->HHT_GRUPO   := aGrupos[nX][1] 
					lOk := .T.
				EndIf
			Next nX 
			
			If !lOk
				(cAlias)->HHT_GRPCOD  := DESC_EMPTY
				(cAlias)->HHT_GRUPO   := DESC_EMPTY
			EndIf 
			
			AL2->( dbSkip() )
		EndDo
	EndIf
	
return

Static Function RetGrupos()
	Local aGrupos := BIXGetParam( PARM_GRPSLD,,,, .T. ) 
	Local aRet    := {}
	Local aAux    := {}    
	Local aAux2   := {}
	Local aItens  := {}
	Local nX, nY            
	
	For nX := 1 To Len(aGrupos)
		aAux   := StrTokArr( aGrupos[nX][3] , ";")   
		aAux2  := {} 
		aItens := {}
		aAdd( aAux2 , aAux[1] )    
		For nY := 2 to Len(aAux)
			aAdd( aItens , AllTrim(aAux[nY]) )
		Next nY                            
		aAdd( aAux2 , aItens )
		aAdd( aAux2 , StrZero( nX , 10 ) )
		aAdd( aRet  , aAux2 )
	Next nX	
	
Return aRet