#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDocEspec
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   01/09/2010
/*/
//-------------------------------------------------------------------
function BIXDocEspec(aParameter)
	BIXDocEspec():BIXDocEspec(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDocEspec
Visualiza as informações por espécie de documento utilizado pela 
empresa. Espécies de documentos identificam os tipos de documentos 
utilizados dentro da organização, facilitando o controle.

@author  BI TEAM
@version P12
@since   01/09/2010
/*/
//-------------------------------------------------------------------
Class BIXDocEspec from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXDocEspec() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXDocEspec
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDocEspec
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXDocEspec
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXDocEspec 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HJG_ESPDOC" , "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HJG_TIPO"	 , "C",  1, 0} )
	aAdd( aFields, {"HJG_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HJG_DESC"   , "C", 55, 0} ) 
	
	aAdd( aIndexes, {"HJG_ESPDOC"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDocEspec
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12 
@since   01/09/2010
/*/
//-------------------------------------------------------------------
method BIXDocEspec(aParameter) class BIXDocEspec
	::BIXProcess(aParameter,, "HJG")	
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
@since   01/09/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDocEspec
	SX5->( dbSetOrder(1) )
	
	If SX5->( dbSeek(xFilial("SX5")+'05') )
		While SX5->(! EoF() ) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == '05'
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE	 	:= SX5->X5_CHAVE
			(cAlias)->HJG_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HJG_DESC		:= X5Descri()
			(cAlias)->HJG_TIPO		:= DESC_EMPTY

			SX5->( dbSkip() )
		EndDo
	EndIf
	
Return