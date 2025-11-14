#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatOperacao
Função de acesso ao extrator.

@protected	
@author  Tamara Clemente
@version P12 
@since   13/05/2016
/*/
//-------------------------------------------------------------------
Function BIXNatOperacao( aParameter )
  	BIXNatOperacao():BIXNatOperacao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItem
As informações são visualizadas por código ou descrição da Natureza de 
Operação. Permitir identificar as características fiscais dos itens 
referentes à operação fiscal que está sendo realizada..

@author  Tamara Clemente
@version P12 
@since   13/05/2016
/*/
//-------------------------------------------------------------------
Class BIXNatOperacao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXNatOperacao() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXNatOperacao
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   07/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXNatOperacao
Return .T. 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXNatOperacao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJ9_NATOPR" , "C", 32, 0, FK, "SF4" } )
	aAdd( aFields, {"HJ9_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HJ9_DESC"   , "C", 40, 0} ) 
	aAdd( aFields, {"HJ9_MERCAD" , "C", 30, 0} ) 	
	aAdd( aFields, {"HJ9_ATUSTA" , "C", 01, 0} )
	aAdd( aFields, {"HJ9_DRAWBK" , "C", 01, 0} )
	aAdd( aFields, {"HJ9_GERDUP" , "C", 01, 0} )
	
	aAdd( aIndexes, {"HJ9_NATOPR"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatOperacao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  Tamara Clemente
@version P12 
@since   13/05/2016
/*/
//-------------------------------------------------------------------
Method BIXNatOperacao( aParameter ) class BIXNatOperacao
	::BIXProcess( aParameter,, "HJ9" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  Tamara Clemente
@version P12 
@since   13/05/2016
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXNatOperacao
   	Local cTemp := ""
   	
   	//-------------------------------------------------------------------
	// Recupera os dados do fluxo principal da dimensão. 
	//-------------------------------------------------------------------
	cTemp := BIXMainFlow()
   
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() )  
	 	(cAlias)->( dbAppend() ) 
	 	
	  	(cAlias)->F4_CODIGO		:= (cTemp)->F4_CODIGO
	   	(cAlias)->HJ9_CODIGO	:= (cTemp)->F4_CODIGO
	    (cAlias)->HJ9_DESC		:= (cTemp)->F4_TEXTO
      	(cAlias)->HJ9_GERDUP	:= (cTemp)->F4_DUPLIC
      	(cAlias)->HJ9_MERCAD	:= DESC_EMPTY
      	(cAlias)->HJ9_ATUSTA	:= DESC_EMPTY
      	(cAlias)->HJ9_DRAWBK	:= DESC_EMPTY
 	
 		(cTemp)->( DBSkip() ) 
 	EndDo  
 	
 	(cTemp)->( dbCloseArea() )
Return 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de natureza de operação. 

@return cTemp, caracter, Alias temporário.

@author  Tamara Clemente
@version P12 
@since   13/05/2016
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( )
	Local cFlow	:= ""  
	Local cTemp := GetNextAlias() 

	cFlow += " SELECT" 
	cFlow += " 		SF4.F4_CODIGO,"
	cFlow += " 		SF4.F4_TEXTO,"
	cFlow += " 		SF4.F4_DUPLIC"
	cFlow += " 	FROM " + RetSQLName("SF4") + " SF4" 
	cFlow += " 	WHERE " 
	cFlow += "		SF4.F4_FILIAL = '" + xFilial("SF4") + "'"           
	cFlow += "		AND" 
	cFlow += "	   	SF4.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma o DML. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Monta o alias temporário com o resultado do DML. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return cTemp 