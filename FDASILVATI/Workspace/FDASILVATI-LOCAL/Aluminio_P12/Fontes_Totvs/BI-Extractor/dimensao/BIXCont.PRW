#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCont
Extrator para a dimensão Conta Contábil do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   18/11/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXCont(aParam)
	
	// processa a tabela de Conta Contábil
	BIXCont():BIXCont(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCont
Classe do extrator para a dimensão Conta Contábil do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCont from BIXProcess
	
	method BIXCont() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCont
Construtor do extrator para a dimensão Conta Contábil do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   22/07/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCont(aParam) class BIXCont
	local aPk := {}

	aAdd( aPk, {"HJE_CNTCTB", "CT1"} )
	::BIXProcess(aParam, aPk, "HJE")
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   22/07/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCont
	
	Local aCtaSup :={}
	Local cCtaSup := ""
	Local cSup    := ""
	Local nRecno  := 0
	Local nCount	:= 0
	
	dbSelectArea("CT1")
	CT1->( dbSetOrder(1) )
	if CT1->( dbSeek(xFilial("CT1")) )
		while CT1->(! EoF() ) .AND. CT1->CT1_FILIAL == xFilial("CT1")
			(cAlias)->( dbAppend() )

			//CHAVES ÚNICAS
			(cAlias)->CT1_CONTA	:= CT1->CT1_CONTA

			//CAMPOS STAGE
			(cAlias)->HJE_CODIGO := CT1->CT1_CONTA
			(cAlias)->HJE_DESC   := CT1->CT1_DESC01
			(cAlias)->HJE_PLCONT := LK_EMPTY

			cCtaSup := CT1->CT1_CTASUP // Armazena a conta superior
			nRecno  := CT1->( Recno() ) // Guarda o ponteiro do registro na CT1
			
			CT1->( dbGoTop() )
			If CT1->( dbSeek(xFilial("CT1") + cCtaSup) ) .And. CT1->CT1_CLASSE == "1" // Posiciona o registro e verifica se a conta é sintética
				(cAlias)->HJE_CNTCTP := BIXDoPkOrigem({{"CT1_CONTA", cCtaSup}}, "CT1")
				(cAlias)->HJE_CNTPAI := cCtaSup
			Else
				(cAlias)->HJE_CNTPAI := LK_EMPTY
				(cAlias)->HJE_CNTCTP := BIXDoPkOrigem({{"CT1_CONTA", LK_EMPTY}}, "CT1")
				
				If !Empty(cCtaSup)
					If aScan(aCtaSup,{|x| Alltrim(x) == Alltrim(cCtaSup)}) == 0
						Aadd(aCtaSup, Alltrim(cCtaSup))
					EndIf
				EndIf				
			EndIf
			
			CT1->( dbGoTo(nRecno) )
			CT1->( dbSkip() )
		enddo
	endif
	
	For nCount := 1 To Len(aCtaSup)
       If nCount != 1
			cSup += + ","
		EndIf
       cSup += aCtaSup[nCount]  // Acrescenta "," nos códigos.
  	Next nCount
  	
  	If !Empty(cSup)
  		BIXSetLog( EVENT_RUNNING, "HJE",,,,, GetMsg(ID_MSGCTCTB) + AllTrim(cSup) + GetMsg(ID_MSGINDSP) + GetMsg(ID_MSGNSINT))
  	EndIf
return