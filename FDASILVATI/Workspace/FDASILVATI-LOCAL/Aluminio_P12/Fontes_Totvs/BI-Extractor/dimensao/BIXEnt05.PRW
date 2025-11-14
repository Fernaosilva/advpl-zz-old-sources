#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt05
Extrator para a dimensão Entidade Orçamentária 05 Extrator TOTVS B.I.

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
function BIXEnt05(aParam)
	
	// processa a tabela de Turno
	BIXEnt05():BIXEnt05(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt05
Classe do extrator para a dimensão Entidade Orçamentária 05 Extrator TOTVS B.I.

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
Class BIXEnt05 from BIXProcess
	
	method BIXEnt05() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEnt05
Construtor do extrator para a dimensão Entidade Orçamentária 05 Extrator TOTVS B.I.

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
method BIXEnt05(aParam) class BIXEnt05
	Local aFKs := {}

	aAdd( aFKs, {"HHO_ENOR05", "CV0"} )

	::BIXProcess(aParam, aFKs, "HHO")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEnt05

	Local aEntSup := {}
	Local cEntSup := ""
	Local cSup    := ""
	Local nRecno := 0
	Local nCount := 0

	CV0->( dbSetOrder(1) )
	CV0->( dbSeek(xFilial("CV0") + '05' ) ) 
	While CV0->(! EoF() ) .And. CV0->CV0_FILIAL == xFilial("CV0") .And. CV0->CV0_PLANO == '05'
		(cAlias)->( dbAppend() )
		
		(cAlias)->CV0_PLANO  := CV0->CV0_PLANO
		(cAlias)->CV0_CODIGO := CV0->CV0_CODIGO
		
		(cAlias)->HHO_CODIGO := CV0->CV0_CODIGO
		(cAlias)->HHO_DESC   := CV0->CV0_DESC 
		
		(cAlias)->HHO_DESCPL := CV0->CV0_PLANO 
		
		cEntSup := CV0->CV0_ENTSUP  // Armazena a conta superior
		nRecno  := CV0->( Recno() ) // Guarda o ponteiro do registro na CV0
				
		CV0->( dbGoTop() )
		If CV0->( dbSeek(xFilial("CV0") + "05" + cEntSup) ) .And. CV0->CV0_CLASSE == "1" // Posiciona o registro e verifica se a conta é sintética
			(cAlias)->HHO_ENOPAI := cEntSup
			(cAlias)->HHO_ENOP05 := BIXDoPkOrigem({{"CV0_PLANO","05"},{"CV0_CODIGO", cEntSup}}, "CV0")
		Else
			(cAlias)->HHO_ENOPAI := LK_EMPTY
			(cAlias)->HHO_ENOP05 := BIXDoPkOrigem({{"CV0_PLANO", LK_EMPTY},{"CV0_CODIGO", LK_EMPTY}}, "CV0")
			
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
		BIXSetLog( EVENT_RUNNING, "HHO",,,,, GetMsg(ID_MSGENT05) + AllTrim(cSup) + GetMsg(ID_MSGINDSP) + GetMsg(ID_MSGNSINT))
	EndIf
	
return