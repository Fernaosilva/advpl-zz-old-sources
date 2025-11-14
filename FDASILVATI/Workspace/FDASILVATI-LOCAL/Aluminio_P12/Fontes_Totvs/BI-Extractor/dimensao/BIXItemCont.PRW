#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItemCont
Extrator para a dimensão Item Contábil Extrator TOTVS B.I.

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
function BIXItemCont(aParam)
	
	// processa a tabela de Turno
	BIXItemCont():BIXItemCont(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItemCont
Classe do extrator para a dimensão Item Contábil Extrator TOTVS B.I.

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
Class BIXItemCont from BIXProcess
	
	method BIXItemCont() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItemCont
Construtor do extrator para a dimensão Item Contábil Extrator TOTVS B.I.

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
method BIXItemCont(aParam) class BIXItemCont
	Local aFKs := {}

	aAdd( aFKs, {"HG9_ITMCTB", "CTD"} )

	::BIXProcess(aParam, aFKs, "HG9")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   09/08/2010
@param cAlias, Alias usado para abrir o Turnor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXItemCont
	
	Local aItSup := {}
	Local cItSup := ""
	Local cSup   := ""
	Local nRecno := 0
	Local nCount := 0
	
	CTD->( dbSetOrder(1) )
	CTD->( dbSeek(xFilial("CTD")) )
	While CTD->(! EoF() ) .And. CTD->CTD_FILIAL == xFilial("CTD")
		(cAlias)->( dbAppend() )

		(cAlias)->CTD_ITEM   := CTD->CTD_ITEM
		
		(cAlias)->HG9_CODIGO := CTD->CTD_ITEM
		(cAlias)->HG9_DESC   := CTD->CTD_DESC01
		
		cItSup := CTD->CTD_ITSUP // Armazena a conta superior
		nRecno := CTD->( Recno() ) // Guarda o ponteiro do registro na CTD

		CTD->( dbGoTop() )
		If CTD->( dbSeek(xFilial("CTD") + cItSup) ) .And. CTD->CTD_CLASSE == "1" // Posiciona o registro e verifica se a conta é sintética
			(cAlias)->HG9_CODPAI := cItSup
			(cAlias)->HG9_ITMCTP := BIXDoPkOrigem({{"CTD_ITEM", cItSup}}, "CTD")
		Else
			(cAlias)->HG9_ITMCTP :=	BIXDoPkOrigem({{"CTD_ITEM", LK_EMPTY}}, "CTD")
			(cAlias)->HG9_CODPAI := LK_EMPTY
			
			If !Empty(cItSup)
				If aScan(aItSup,{|x| Alltrim(x) == Alltrim(cItSup)}) == 0
					Aadd(aItSup, Alltrim(cItSup))
				EndIf
			EndIf	
   					
		EndIf
		
		CTD->( dbGoTo(nRecno) )
		CTD->( dbSkip() )

	EndDo
	
	For nCount := 1 To Len(aItSup)
		If nCount != 1
			cSup += + ","
		EndIf
       cSup += aItSup[nCount]  // Acrescenta "," nos códigos.
  	Next nCount
	
	If !Empty(cSup)
   		BIXSetLog( EVENT_RUNNING, "HG9",,,,, GetMsg(ID_MSGITMCT) + AllTrim(cSup) + GetMsg(ID_MSGITMSUP) + GetMsg(ID_MSGNSINT))
   	EndIf 
	
return