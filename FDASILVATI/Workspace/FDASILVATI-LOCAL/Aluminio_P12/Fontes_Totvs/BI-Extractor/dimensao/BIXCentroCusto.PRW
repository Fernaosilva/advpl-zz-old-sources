#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCentroCusto
Extrator para a dimensão Centro de Custo do Projeto Extrator TOTVS B.I.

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
function BIXCentroCusto(aParam)
	
	// processa a tabela de CentroCusto
	BIXCentroCusto():BIXCentroCusto(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCentroCusto
Classe do extrator para a dimensão Centro de Custo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   27/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCentroCusto from BIXProcess
	
	method BIXCentroCusto() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCentroCusto
Construtor do extrator para a dimensão Centro de Custo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   27/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCentroCusto(aParam) class BIXCentroCusto
	local aPk := {}
	
	aAdd( aPk, {"HJ5_CCUSTO", "CTT"} )

	::BIXProcess(aParam, aPk, "HJ5")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   27/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCentroCusto
	
	Local aCCSup := {}
	Local cCCSup := ""
	Local cSup	  := ""
	Local nRecno := 0
	Local nCount := 0
	
	CTT->( dbSetOrder(1) )
	CTT->( dbSeek(xFilial("CTT")) )
	While CTT->(! EoF() ) .And. CTT->CTT_FILIAL == xFilial("CTT")			
		(cAlias)->( dbAppend() )
		
		// Chave única 
		(cAlias)->CTT_CUSTO  := CTT->CTT_CUSTO

		// Campo no stage 
		(cAlias)->HJ5_CODIGO := CTT->CTT_CUSTO
		(cAlias)->HJ5_DESC   := CTT->CTT_DESC01
		(cAlias)->HJ5_PLCUST := LK_EMPTY
		
		cCCSup := CTT->CTT_CCSUP // Armazena a conta superior
		nRecno := CTT->(Recno()) // Guarda o ponteiro do registro na CTT

		CTT->( dbGoTop() )
		If CTT->( dbSeek(xFilial("CTT") + cCCSup) ) .And. CTT->CTT_CLASSE == "1" // Posiciona o registro e verifica se a conta é sintética
			(cAlias)->HJ5_CODPAI := cCCSup
			(cAlias)->HJ5_CCPAI  := BIXDoPkOrigem({{"CTT_CUSTO", cCCSup}}, "CTT")
		Else
			(cAlias)->HJ5_CODPAI := LK_EMPTY
			(cAlias)->HJ5_CCPAI  := BIXDoPkOrigem({{"CTT_CUSTO", LK_EMPTY}}, "CTT")
			
			If !Empty(cCCSup)
				If aScan(aCCSup,{|x| Alltrim(x) == Alltrim(cCCSup)}) == 0
					Aadd(aCCSup, Alltrim(cCCSup))
				EndIf
			EndIf
		EndIf
		
		CTT->( dbGoTo(nRecno) )
		CTT->( dbSkip() )
	EndDo
	
	For nCount := 1 To Len(aCCSup)
      If nCount != 1
			cSup += + ","
		EndIf
       cSup += aCCSup[nCount]  // Acrescenta "," nos códigos.
  	Next nCount
  	
  	If !Empty(cSup)
  		BIXSetLog( EVENT_RUNNING, "HJ5",,,,, GetMsg(ID_MSGCEDCU) + AllTrim(cSup) + GetMsg(ID_MSGINDSP) + GetMsg(ID_MSGNSINT) )
  	EndIf
return