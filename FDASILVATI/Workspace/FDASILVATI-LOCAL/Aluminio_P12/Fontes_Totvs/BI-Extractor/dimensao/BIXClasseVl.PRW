#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClasseVl
Extrator para a dimensão Classe Valor Extrator TOTVS B.I.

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
function BIXClasseVl(aParam)
	
	// processa a tabela de Turno
	BIXClasseVl():BIXClasseVl(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClasseVl
Classe do extrator para a dimensão Classe Valor Extrator TOTVS B.I.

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
Class BIXClasseVl from BIXProcess
	
	method BIXClasseVl() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClasseVl
Construtor do extrator para a dimensão Classe Valor Extrator TOTVS B.I.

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
method BIXClasseVl(aParam) class BIXClasseVl
	Local aFKs := {}

	aAdd( aFKs, {"HG8_CLVL", "CTH"} )

	::BIXProcess(aParam, aFKs, "HG8")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXClasseVl
	
	Local aClSup := {}
	Local cClSup := ""
	Local cSup   := ""
	Local nRecno := 0
	Local nCount := 0

	CTH->( dbSetOrder(1) )
	CTH->( dbSeek(xFilial("CTH")) )
	While CTH->(! EoF() ) .And. CTH->CTH_FILIAL == xFilial("CTH")
		(cAlias)->( dbAppend() )
		
		(cAlias)->CTH_CLVL   := CTH->CTH_CLVL
		
		(cAlias)->HG8_CODIGO := CTH->CTH_CLVL
		(cAlias)->HG8_DESC   := CTH->CTH_DESC01
		
		cClSup := CTH->CTH_CLSUP // Armazena a conta superior
		nRecno := CTH->( Recno() ) // Guarda o ponteiro do registro na CTH
		
		CTH->( dbGoTop() )
		If CTH->( dbSeek(xFilial("CTH") + cClSup) ) .And. CTH->CTH_CLASSE == "1" // Posiciona o registro e verifica se a conta é sintética
			(cAlias)->HG8_CLVLP := BIXDoPkOrigem({{"CTH_CLVL", cClSup}}, "CTH")
			(cAlias)->HG8_CODPAI := cClSup
		Else
			(cAlias)->HG8_CODPAI := LK_EMPTY
			(cAlias)->HG8_CLVLP := BIXDoPkOrigem({{"CTH_CLVL", LK_EMPTY}}, "CTH")
			
			If !Empty(cClSup)
				If aScan(aClSup,{|x| Alltrim(x) == Alltrim(cClSup)}) == 0
					Aadd(aClSup, Alltrim(cClSup))
				EndIf
			EndIf			
		EndIf
		
		CTH->(dbGoTo(nRecno))
		CTH->( dbSkip() )
	EndDo
	
	For nCount := 1 To Len(aClSup)
       If nCount != 1
			cSup += + ","
		EndIf
       cSup += aClSup[nCount]  // Acrescenta "," nos códigos.
  	Next nCount
  	
  	If !Empty(cSup)
		BIXSetLog( EVENT_RUNNING, "HG8",,,,, GetMsg(ID_MSGCLSVL) + AllTrim(cSup) + GetMsg(ID_MSGINDSP) + GetMsg(ID_MSGNSINT) )
	EndIf
return