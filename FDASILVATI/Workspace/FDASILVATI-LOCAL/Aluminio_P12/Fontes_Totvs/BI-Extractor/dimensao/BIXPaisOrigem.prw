#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPaisOrigem
Extrator para a dimensão País Origem do Projeto Extrator TOTVS B.I.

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
function BIXPaisOrigem(aParam)
	
	// processa a tabela de País Origem
	BIXPaisOrigem():BIXPaisOrigem(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPaisOrigem
Classe do extrator para a dimensão País Origem do Projeto Extrator TOTVS B.I.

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
Class BIXPaisOrigem from BIXProcess
	
	method BIXPaisOrigem() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPaisOrigem
Construtor do extrator para a dimensão País Origem do Projeto Extrator TOTVS B.I.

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
method BIXPaisOrigem(aParam) class BIXPaisOrigem
	Local aFKs := {}

	aAdd( aFKs, {"HQL_PAIS", "SYA"} )

	::BIXProcess(aParam, aFKs, "HQL")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPaisOrigem
	Private cRetAlias := getNextAlias()  
	
	BIXMainFlow( cRetAlias )
	
	While (cRetAlias)->(! EoF()) 
		(cAlias)->( dbAppend() )
                                                            
		(cAlias)->YA_CODGI	  := (cRetAlias)->YA_CODGI

		(cAlias)->HQL_CODIGO  := (cRetAlias)->YA_CODGI
		(cAlias)->HQL_DESC	  := (cRetAlias)->YA_DESCR
		
		(cRetAlias)->( dbSkip() )
	EndDo
	(cRetAlias)->( DbCloseArea() )
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela DTC 
(Doc. Cliente para Transporte) da filial corrente.

@param cRetAlias	Alias que será alimentada pela query 

@author  Marcia Junko
@version P11 
@since   23/06/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias )
	Local cQuery := ""

	cQuery := "SELECT YA_CODGI, YA_DESCR "
	cQuery += "FROM " + RetSqlName("SYA") + " SYA " 
	cQuery += "WHERE YA_FILIAL = '" + xFilial("SYA") + "' "
	cQuery += "   AND SYA.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
Return NIL