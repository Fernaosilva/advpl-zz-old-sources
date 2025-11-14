#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPaisOrigem
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
function BIXPaisOrigem(aParameter)
	BIXPaisOrigem():BIXPaisOrigem(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPaisOrigem
Visualiza as informações pelo país de origem da mercadoria no 
processo de importação.

@author  BI TEAM
@version P12 
@since   27/07/2010
/*/
//-------------------------------------------------------------------
Class BIXPaisOrigem from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXPaisOrigem() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXPaisOrigem
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPaisOrigem
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXPaisOrigem
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXPaisOrigem 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HQL_PAIS" ,   "C", 32, 0, FK, "SYA"} )
	aAdd( aFields, {"HQL_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HQL_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HQL_PAIS"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPaisOrigem
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12 
@since   27/07/2010
/*/
//-------------------------------------------------------------------
method BIXPaisOrigem(aParameter) class BIXPaisOrigem
	::BIXProcess( aParameter,, "HQL" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12
@since   27/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPaisOrigem
	Private cRetAlias := getNextAlias()  
	
	BIXMainFlow( cRetAlias )
	
	While (cRetAlias)->(! EoF()) 
		(cAlias)->( dbAppend() )
                                                            
		(cAlias)->YA_CODGI	:= (cRetAlias)->YA_CODGI
		(cAlias)->HQL_CODIGO	:= (cRetAlias)->YA_CODGI
		(cAlias)->HQL_DESC	:= (cRetAlias)->YA_DESCR
		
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
@since   23/07/2014  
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

