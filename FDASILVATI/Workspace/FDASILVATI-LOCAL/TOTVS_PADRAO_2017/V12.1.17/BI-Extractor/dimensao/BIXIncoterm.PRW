#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIncoterm
Função de acesso ao extrator.
 
@author  BI TEAM
@version P11 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Function BIXIncoterm( aParameter )
	BIXIncoterm():BIXIncoterm( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIncoterm
Visualiza as informações por modalidade de negociação do mercado Internacional.

@author  BI TEAM
@version P11 
@since   27/07/2010
/*/
//-------------------------------------------------------------------
Class BIXIncoterm from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXIncoterm() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXIncoterm
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXIncoterm
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXIncoterm 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HGM_INCOTR" , "C", 32, 0, FK, "SYJ"} )
	aAdd( aFields, {"HGM_CODIGO" , "C", 3 , 0} )
	aAdd( aFields, {"HGM_DESC"   , "C", 30, 0} ) 
	
	aAdd( aIndexes, {"HGM_INCOTR"} )  
Return { aFields, aIndexes }


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIncoterm
Método responsável por definir os parâmetros extração.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   27/07/2010
/*/
//-------------------------------------------------------------------
Method BIXIncoterm(aParameter) class BIXIncoterm
	::BIXProcess(aParameter,, "HGM")
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@param cAlias, caracter, Alias temporário.
@param cDataDe, caracter,Data inicial de extração.
@param cDataAte, caracter,Data final de extração.
@param aStruct, array, Estrutura da tabela origem.

@author  BI TEAM
@version P11 
@since   27/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXIncoterm
	Private cRetAlias := getNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária.
	//-------------------------------------------------------------------
	BIXMainFlow( cRetAlias )
		
	While (cRetAlias)->(! EoF() )
		(cAlias)->( dbAppend() )

		(cAlias)->YJ_COD		:= (cRetAlias)->YJ_COD

		(cAlias)->HGM_CODIGO	:= (cRetAlias)->YJ_COD
		(cAlias)->HGM_DESC		:= (cRetAlias)->YJ_DESCR
		
		(cRetAlias)->( dbSkip() )
	EndDo
	(cRetAlias)->( DbCloseArea() )
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Monta a query que virá do protheus para FLUIG SMART DATA.

@author  Marcia Junko
@version P11 
@since   02/07/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias )
	Local cQuery := ""

	cQuery := "SELECT YJ_COD, YJ_DESCR "
	cQuery += "FROM " + RetSqlName("SYJ") + " SYJ " 
	cQuery += "WHERE YJ_FILIAL = '" + xFilial("SYJ") + "' "
	cQuery += "   AND SYJ.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
Return Nil
