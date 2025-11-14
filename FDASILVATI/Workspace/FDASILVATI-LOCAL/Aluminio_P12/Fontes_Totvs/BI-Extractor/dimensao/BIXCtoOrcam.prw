#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCtoOrcam
Extrator para a dimensão Conta Orçamentária Extrator TOTVS B.I.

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
function BIXCtoOrcam(aParam)
	
	// processa a tabela de Turno
	BIXCtoOrcam():BIXCtoOrcam(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCtoOrcam
Classe do extrator para a dimensão Conta Orçamentária Extrator TOTVS B.I.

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
Class BIXCtoOrcam from BIXProcess
	
	method BIXCtoOrcam() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCtoOrcam
Construtor do extrator para a dimensão Conta Orçamentária Extrator TOTVS B.I.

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
method BIXCtoOrcam(aParam) class BIXCtoOrcam
	Local aFKs := {}

	aAdd( aFKs, {"HHL_CTORCT", "AK5"} )

	::BIXProcess(aParam, aFKs, "HHL")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   25/02/2013
@param cAlias, Alias usado para abrir o Turnor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCtoOrcam
	
	Local aCodSup := {}
	Local cCodSup := ""
	Local cSup    := ""
	Local nRecno  := 0
	Local nCount  := 0

	AK5->( dbSetOrder(1) )
	AK5->( dbSeek(xFilial("AK5")) )
	
	While AK5->(! EoF() ) .And. AK5->AK5_FILIAL == xFilial("AK5")
		(cAlias)->( dbAppend() )
		
		(cAlias)->AK5_CODIGO := AK5->AK5_CODIGO
		
		(cAlias)->HHL_CODIGO := AK5->AK5_CODIGO
		(cAlias)->HHL_DESC   := AK5->AK5_DESCRI
		
		cCodSup := AK5->AK5_COSUP // Armazena a conta superior
		nRecno  := AK5->( Recno() ) // Guarda o ponteiro do registro na AK5
		
		AK5->( dbGoTop() )
		If AK5->( dbSeek(xFilial("AK5") + cCodSup) ) .And. AK5->AK5_TIPO == "1" // Posiciona o registro e verifica se a conta é sintética
			(cAlias)->HHL_CTORCP := BIXDoPkOrigem({{"AK5_CODIGO", cCodSup}}, "AK5")
			(cAlias)->HHL_CTPAI  := cCodSup
		Else
			(cAlias)->HHL_CTORCP := BIXDoPkOrigem({{"AK5_CODIGO", LK_EMPTY}}, "AK5")
			(cAlias)->HHL_CTPAI  := LK_EMPTY
			
			If !Empty(cCodSup)	
				If aScan(aCodSup,{|x| Alltrim(x) == Alltrim(cCodSup)}) == 0
					Aadd(aCodSup, Alltrim(cCodSup))
				EndIf
			EndIf			
			
		EndIf
		
		AK5->( dbGoTo(nRecno) )
		AK5->( dbSkip() )
	EndDo
	
	For nCount := 1 To Len(aCodSup)
       If nCount != 1
			cSup += + ","
		EndIf
       cSup += aCodSup[nCount]  // Acrescenta "," nos códigos.
  	Next nCount
  	
  	If !Empty(cSup)
  		BIXSetLog( EVENT_RUNNING, "HHL",,,,, GetMsg(ID_MSGCTORC) + AllTrim(cSup) + GetMsg(ID_MSGINDSP) + GetMsg(ID_MSGNSINT))
	EndIf
return