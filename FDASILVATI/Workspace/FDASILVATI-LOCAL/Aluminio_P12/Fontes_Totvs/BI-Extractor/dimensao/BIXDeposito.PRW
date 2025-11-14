#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDeposito
Extrator para a dimensão Depósito do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   06/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
function BIXDeposito(aParam)
	
	// processa a tabela de Depósito
	BIXDeposito():BIXDeposito(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDeposito
Classe do extrator para a dimensão Depósito do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   06/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXDeposito from BIXProcess
	
	method BIXDeposito() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDeposito
Construtor do extrator para a dimensão Depósito do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   06/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXDeposito(aParam) class BIXDeposito
	Local aPK := {}
	
	aAdd( aPk, {"HJD_DEPOSI", "SB2"} )

	::BIXProcess(aParam, aPK , "HJD" )
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@protected
@author  BI TEAM
@version P11 
@since   06/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDeposito
	Local cDescri	 := ""
	Local aArmazen	 := {}


	#IFDEF SPANISH
		cDescri := GetSx3Cache("B2_LOCAL","X3_TITSPA")
	#ELSE
		#IFDEF ENGLISH
			cDescri := GetSx3Cache("B2_LOCAL","X3_TITENG")
		#ELSE 
			cDescri := GetSx3Cache("B2_LOCAL","X3_TITULO")
		#ENDIF
	#ENDIF	
 	cDescri := alltrim(cDescri) + " "
	
	SB2->( dbSetOrder(1) )
	SB2->( dbSeek(xFilial("SB2")) )
	While SB2->(! EoF() ) .And. SB2->B2_FILIAL == xFilial("SB2")
	   if !empty(SB2->B2_LOCAL) .and. aScan(aArmazen,{|x| x == SB2->B2_LOCAL}) == 0
	   		aAdd(aArmazen,SB2->B2_LOCAL)
			(cAlias)->( dbAppend() )

			(cAlias)->B2_COD	:= ''
			(cAlias)->B2_LOCAL	:= SB2->B2_LOCAL
			
			(cAlias)->HJD_CODIGO:= SB2->B2_LOCAL
			(cAlias)->HJD_DESC	:= cDescri + SB2->B2_LOCAL
		endif
		SB2->( dbSkip() )
	EndDo
return