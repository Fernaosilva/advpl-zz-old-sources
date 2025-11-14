#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCliente
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   11/06/2010
/*/
//-------------------------------------------------------------------
Function BIXCliente( aParameter )
	BIXCliente():BIXCliente( aParameter )	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCliente
As informações são visualizadas por código ou nome do Cliente. 

@author  BI TEAM
@version P12 
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Class BIXCliente from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCliente() CONSTRUCTOR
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
Method New() class BIXCliente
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
Method BIXNoSX() class BIXCliente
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
Method BIXNoSXTable() class BIXCliente 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJ7_CLIENT" , "C", 32, 0, FK, "SA1" } )
	aAdd( aFields, {"HJ7_CODIGO" , "C", 25, 0} )
	aAdd( aFields, {"HJ7_LOJA"   , "C", 02, 0} ) 
	aAdd( aFields, {"HJ7_CLIEMT" , "C", 25, 0} ) 
	aAdd( aFields, {"HJ7_NOME" 	 , "C", 60, 0} )
	aAdd( aFields, {"HJ7_MATRIZ" , "C", 60, 0} )
	aAdd( aFields, {"HJ7_RAMO" 	 , "C", 30, 0} )
	aAdd( aFields, {"HJ7_MATCLI" , "C", 32, 0} )
	
	aAdd( aIndexes, {"HJ7_CLIENT"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCliente
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXCliente( aParameter ) class BIXCliente
	::BIXProcess( aParameter,, "HJ7" )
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
Method BIXGroupBy() class BIXCliente
	Local aFields := {}
	
	aAdd( aFields, {} )	
	aAdd( aFields, { "HJ7_CLIENT", "A1_COD"} )
	aAdd( aFields, { "HJ7_CLIENT", "A1_CGC"} )
Return { "HJ7", aFields } 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCliente
   	Local cTemp := ""
   	
   	//-------------------------------------------------------------------
	// Recupera os dados do fluxo principal da dimensão. 
	//-------------------------------------------------------------------
	cTemp := BIXMainFlow()

	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() )  
	 	(cAlias)->( DBAppend() ) 
	
		(cAlias)->A1_COD 		:= (cTemp)->A1_COD
		(cAlias)->A1_LOJA 		:= (cTemp)->A1_LOJA
		(cAlias)->HJ7_CODIGO 	:= (cTemp)->A1_COD
		(cAlias)->HJ7_LOJA 		:= (cTemp)->A1_LOJA
		(cAlias)->HJ7_NOME 		:= (cTemp)->A1_NOME
		(cAlias)->HJ7_RAMO 		:= (cTemp)->A1_SATIV1
 		(cAlias)->HJ7_MATRIZ 	:= LK_DESC_EMPTY
 		(cAlias)->HJ7_CLIEMT 	:= LK_EMPTY
		(cAlias)->HJ7_MATCLI 	:= LK_EMPTY	
 	
 		(cTemp)->( DBSkip() ) 
 	EndDo  
 	
 	(cTemp)->( DBCloseArea() )
Return 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de clientes. 

@return cTemp, caracter, Alias temporário.

@author  Valdiney V GOMES
@version P11 
@since   18/12/2014 
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow()
	Local cFlow	:= ""  
	Local cTemp := GetNextAlias()

	cFlow += " SELECT" 
	cFlow += " 		SA1.A1_COD,"
	cFlow += " 		SA1.A1_LOJA,"
	cFlow += " 		SA1.A1_NOME,"
	cFlow += " 		SA1.A1_SATIV1"
	cFlow += " 	FROM " + RetSQLName("SA1") + " SA1" 
	cFlow += " 	WHERE " 
	cFlow += "		SA1.A1_FILIAL = '" + xFilial("SA1") + "'"           
	cFlow += "		AND" 
	cFlow += "	   	SA1.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma o DML.
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Monta o alias temporário com o resultado do DML. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return cTemp 