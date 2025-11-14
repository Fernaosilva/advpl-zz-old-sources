#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIncoterm
Extrator para a dimensão Incoterm do Projeto Extrator TOTVS B.I.
 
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
function BIXIncoterm(aParam)
	
	// processa a tabela de Incoterm
	BIXIncoterm():BIXIncoterm(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIncoterm
Classe do extrator para a dimensão Incoterm do Projeto Extrator TOTVS B.I.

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
Class BIXIncoterm from BIXProcess
	
	method BIXIncoterm() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIncoterm
Construtor do extrator para a dimensão Incoterm do Projeto Extrator TOTVS B.I.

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
method BIXIncoterm(aParam) class BIXIncoterm
	Local aFKs := {}

	aAdd( aFKs, {"HGM_INCOTR", "SYJ"} )

	::BIXProcess(aParam, aFKs, "HGM")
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
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXIncoterm
	Private cRetAlias := getNextAlias()

	BIXFunIncoTerm( cRetAlias )
	
	While (cRetAlias)->(! EoF() )
	
		(cAlias)->( dbAppend() )

		(cAlias)->YJ_COD		:= (cRetAlias)->YJ_COD

		(cAlias)->HGM_CODIGO	:= (cRetAlias)->YJ_COD
		(cAlias)->HGM_DESC		:= (cRetAlias)->YJ_DESCR
		
		(cRetAlias)->( dbSkip() )
	EndDo
	
	(cRetAlias)->( DbCloseArea() )
	
return




//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFunIncoTerm
Monta a query que virá do protheus para FLUIG SMART DATA.

@author  Helio Leal
@version P11 
@since   23/06/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXFunIncoTerm( cRetAlias )
	Local cQuery := ""

	cQuery := "SELECT YJ_COD, YJ_DESCR "
	cQuery += "FROM " + RetSqlName("SYJ") + " SYJ " 
	cQuery += "WHERE YJ_FILIAL = '" + xFilial("SYJ") + "' "
	cQuery += "   AND YJ_DESCR <> ' ' "  
	cQuery += "   AND SYJ.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
Return Nil