#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt06
Extrator para a dimensão Entidade Orçamentária 06 Extrator TOTVS B.I.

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
function BIXEnt06(aParam)
	
	// processa a tabela de Turno
	BIXEnt06():BIXEnt06(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt06
Classe do extrator para a dimensão Entidade Orçamentária 06 Extrator TOTVS B.I.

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
Class BIXEnt06 from BIXProcess
	
	method BIXEnt06() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt06
Construtor do extrator para a dimensão Entidade Orçamentária 06 Extrator TOTVS B.I.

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
method BIXEnt06(aParam) class BIXEnt06
	Local aFKs := {}

	aAdd( aFKs, {"HHP_ENOR06", "CV0"} )

	::BIXProcess(aParam, aFKs, "HHP")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEnt06
	
	Local aEntSup := ""
	Local cEntSup := ""
	Local cSup     := ""
	Local nRecno := 0
	Local nCount := 0

	CV0->( dbSetOrder(1) )
	CV0->( dbSeek(xFilial("CV0") + '06' ) ) 
	While CV0->(! EoF() ) .And. CV0->CV0_FILIAL == xFilial("CV0") .And. CV0->CV0_PLANO == '06'
		(cAlias)->( dbAppend() )
		
		(cAlias)->CV0_PLANO  := CV0->CV0_PLANO
		(cAlias)->CV0_CODIGO := CV0->CV0_CODIGO
		
		(cAlias)->HHP_CODIGO := CV0->CV0_CODIGO
		(cAlias)->HHP_DESC   := CV0->CV0_DESC 
		
		(cAlias)->HHP_DESCPL := CV0->CV0_PLANO 
		
		cEntSup := CV0->CV0_ENTSUP  // Armazena a conta superior
		nRecno  := CV0->( Recno() ) // Guarda o ponteiro do registro na CV0
		
		CV0->( dbGoTop() )
		If CV0->( dbSeek(xFilial("CV0") + "06" + cEntSup) ) .And. CV0->CV0_CLASSE == "1" // Posiciona o registro e verifica se a conta é sintética
			(cAlias)->HHP_ENOPAI := cEntSup
			(cAlias)->HHP_ENOP06 := BIXDoPkOrigem({{"CV0_PLANO","06"},{"CV0_CODIGO", cEntSup}}, "CV0")
		Else
			(cAlias)->HHP_ENOPAI := LK_EMPTY
			(cAlias)->HHP_ENOP06 := BIXDoPkOrigem({{"CV0_PLANO",LK_EMPTY},{"CV0_CODIGO", LK_EMPTY}}, "CV0")
			
			If !Empty(cEntSup)	
				If aScan(aEntSup,{|x| Alltrim(x) == Alltrim(cEntSup)}) == 0
					Aadd(aEntSup, Alltrim(cEntSup))
				EndIf 
			EndIf
								
		EndIf                                                          
		
		CV0->(dbGoTo(nRecno))
		CV0->( dbSkip() )
	EndDo
	
	For nCount := 1 To Len(aEntSup)
       If nCount != 1
			cSup += + ","
		EndIf
       cSup += aEntSup[nCount]  // Acrescenta "," nos códigos.
  	Next nCount
	
	If !Empty(cSup)
		BIXSetLog( EVENT_RUNNING, "HHP",,,,, GetMsg(ID_MSGENT06) + AllTrim(cSup) + GetMsg(ID_MSGINDSP) + GetMsg(ID_MSGNSINT))
	EndIf
return