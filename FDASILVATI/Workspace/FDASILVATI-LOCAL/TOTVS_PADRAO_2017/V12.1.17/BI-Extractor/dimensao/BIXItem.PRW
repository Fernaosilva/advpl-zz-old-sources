#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItem
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   16/06/2010
/*/
//-------------------------------------------------------------------
Function BIXItem( aParameter )
  	BIXItem():BIXItem( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItem
As informações são visualizadas por código ou descrição do Item. Item 
é todo e qualquer material individualmente considerado e mantido em 
estoque, com o objetivo de venda, consumo ou transformação. Estes itens 
podem ser os itens fabricados que são vendidos, ou itens que são componentes
 de produtos comerciais.

@author  BI TEAM
@version P12 
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Class BIXItem from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXItem() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
	Method BIXGroupBy()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXItem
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
Method BIXNoSX() class BIXItem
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
Method BIXNoSXTable() class BIXItem 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJ8_ITEM" 	 , "C", 32, 0, FK, "SB1" } )
	aAdd( aFields, {"HJ8_CODIGO" , "C", 30, 0} )
	aAdd( aFields, {"HJ8_TIPO"   , "C", 04, 0} ) 
	aAdd( aFields, {"HJ8_DESC" 	 , "C", 60, 0} ) 	
	aAdd( aFields, {"HJ8_DESCTP" , "C", 30, 0} )
	aAdd( aFields, {"HJ8_UNITEM" , "C", 05, 0} )
	aAdd( aFields, {"HJ8_CFITEM" , "C", 10, 0} )
	
	aAdd( aIndexes, {"HJ8_ITEM"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXItem
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXItem( aParameter ) class BIXItem
	::BIXProcess( aParameter,, "HJ8" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGroupBy
Identifica os campos que serão utilizados para consolidação de dados.  
           
@Return aGroup, array, Array no formato { [ENTITY], { [CAMPO CHAVE], [CAMPO ORIGEM], [DESCRIÇÃO] } }  

@author  Valdiney V GOMES
@version P12 
@since   16/03/2016
/*/
//------------------------------------------------------------------- 
Method BIXGroupBy() class BIXItem
	Local aFields := {}
	
	aAdd( aFields, { } )		
	aAdd( aFields, { "HJ8_ITEM", "B1_COD" } )
Return { "HJ8", aFields }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXItem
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
	 	
	  	(cAlias)->B1_COD		:= (cTemp)->B1_COD
	   	(cAlias)->HJ8_CODIGO	:= (cTemp)->B1_COD  
	 	(cAlias)->HJ8_DESC		:= (cTemp)->B1_DESC 
	  	(cAlias)->HJ8_CFITEM	:= (cTemp)->B1_POSIPI 
	    (cAlias)->HJ8_TIPO		:= DESC_EMPTY
      	(cAlias)->HJ8_DESCTP	:= DESC_EMPTY     
      	(cAlias)->HJ8_UNITEM	:= DESC_EMPTY
 	
 		(cTemp)->( DBSkip() ) 
 	EndDo  
 	
 	( cTemp )->( DBCloseArea() ) 	
Return 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de produtos. 

@return cTemp, caracter, Alias temporário.

@author  Valdiney V GOMES
@version P11 
@since   28/05/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow()
	Local cFlow	:= ""  
	Local cTemp := GetNextAlias()

	cFlow += " SELECT" 
	cFlow += " 		SB1.B1_COD,"
	cFlow += " 		SB1.B1_DESC,"
	cFlow += " 		SB1.B1_POSIPI"
	cFlow += " 	FROM " + RetSQLName("SB1") + " SB1" 
	cFlow += " 	WHERE " 
	cFlow += "		SB1.B1_FILIAL = '" + xFilial("SB1") + "'"           
	cFlow += "		AND" 
	cFlow += "	   	SB1.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma o DML.
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Monta o alias temporário com o resultado do DML.  
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return cTemp 