#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilComercial
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   05/08/2010
/*/
//-------------------------------------------------------------------
Function BIXFamilComercial( aParameter )
	BIXFamilComercial():BIXFamilComercial( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilComercial
As informações são visualizadas por código ou descrição da Família Comercial, 
que é um conjunto de itens do estoque, agrupados segundo critérios comerciais, 
que possibilitam à área comercial um melhor gerenciamento sobre produtos vendidos.

@author  BI TEAM
@version P12 
@since   05/08/2010
/*/
//-------------------------------------------------------------------
Class BIXFamilComercial from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXFamilComercial() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXFamilComercial
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXFamilComercial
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
Method BIXNoSXTable() class BIXFamilComercial 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HG1_FAMCOM" , "C", 32, 0, FK, "ACU"} )
	aAdd( aFields, {"HG1_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HG1_DESC"   , "C", 30, 0} ) 
	aAdd( aFields, {"HG1_UNFACO" , "C", 05, 0} )
	
	aAdd( aIndexes, {"HG1_FAMCOM"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFamilComercial
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXFamilComercial( aParameter ) class BIXFamilComercial
	::BIXProcess( aParameter,, "HG1" )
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
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXFamilComercial
	ACU->( DBSetOrder(1) )
	
	If ( ACU->( DBSeek( xFilial("ACU") ) ) )
		While ( ! ACU->( EoF() ) .And. ACU->ACU_FILIAL == xFilial("ACU") )
			(cAlias)->( DBAppend() )

			(cAlias)->ACU_COD		:= ACU->ACU_COD
			(cAlias)->HG1_CODIGO	:= ACU->ACU_COD
			(cAlias)->HG1_DESC		:= ACU->ACU_DESC
			(cAlias)->HG1_UNFACO	:= DESC_EMPTY
			
			ACU->( DBSkip() )
		EndDo
	EndIf	
Return