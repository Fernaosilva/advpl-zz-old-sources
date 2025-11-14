#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDespesa
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Function BIXDespesa( aParameter )
	BIXDespesa():BIXDespesa( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDespesa
Visualiza as informações por despesa / imposto dos processos de importação
e exportação. Exemplos: Capatazia, Entreposto, Siscomex.

@author  BI TEAM
@version P12 
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Class BIXDespesa from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXDespesa() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXDespesa
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXDespesa
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXDespesa 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HGL_DESPES" , "C", 32, 0, FK, "SYB"} )
	aAdd( aFields, {"HGL_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HGL_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HGL_DESPES"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDespesa
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Method BIXDespesa( aParameter ) class BIXDespesa
	::BIXProcess( aParameter,, "HGL" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDespesa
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
	 	
		(cAlias)->YB_DESP	  := (cTemp)->YB_DESP
		(cAlias)->HGL_CODIGO  := (cTemp)->YB_DESP
		(cAlias)->HGL_DESC	  := (cTemp)->YB_DESCR
 	
 		(cTemp)->( DBSkip() ) 
 	EndDo  
 	
 	(cTemp)->( DBCloseArea() )	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Fluxo de dados de clientes. 

@return cTemp, caracter, Alias temporário.

@author  Marcia Junko
@version P12
@since   23/06/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow()
	Local cFlow	:= ""  
	Local cTemp := GetNextAlias()

	cFlow += " SELECT" 
	cFlow += " 		SYB.YB_DESP,"
	cFlow += " 		SYB.YB_DESCR"
	cFlow += " 	FROM " + RetSQLName("SYB") + " SYB" 
	cFlow += " 	WHERE " 
	cFlow += "		SYB.YB_FILIAL = '" + xFilial("SYB") + "'"           
	cFlow += "		AND" 
	cFlow += "	   	SYB.D_E_L_E_T_ = ' '"   	 

	//-------------------------------------------------------------------
	// Transforma o DML.
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Monta o alias temporário com o resultado do DML. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. ) 
Return cTemp