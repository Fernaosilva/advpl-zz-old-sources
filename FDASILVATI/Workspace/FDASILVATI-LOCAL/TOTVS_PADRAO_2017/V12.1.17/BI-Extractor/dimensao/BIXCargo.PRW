#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCargo
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Function BIXCargo( aParameter )
	BIXCargo():BIXCargo( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCargo
Visualiza as informações por código ou descrição do cargo dos colaboradores. 
Os Cargos descriminam as funções exercidas dentro da organização.

@author  BI TEAM
@version P12 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Class BIXCargo from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCargo() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXCargo
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXCargo
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXCargo 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJP_CARGO"  , "C", 32, 0, FK, "SRJ"} )
	aAdd( aFields, {"HJP_CODIGO" , "C", 20, 0} )
	aAdd( aFields, {"HJP_NIVEL"  , "C", 16, 0} )
	aAdd( aFields, {"HJP_DESC" 	 , "C", 40, 0} )
	aAdd( aFields, {"HJP_CC"   	 , "C", 25, 0} ) 
	
	aAdd( aIndexes, {"HJP_CARGO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCargo
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXCargo( aParameter ) class BIXCargo
	::BIXProcess( aParameter,, "HJP" )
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
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCargo
	SRJ->( DBSetOrder(1) )
	
	If( SRJ->( DBSeek( xFilial("SRJ") ) ) )
		While ( ! SRJ->( EoF() ) .And. SRJ->RJ_FILIAL == xFilial( "SRJ" ) )
			(cAlias)->( DBAppend() )
	
			(cAlias)->RJ_FUNCAO  := SRJ->RJ_FUNCAO
			(cAlias)->HJP_CODIGO := SRJ->RJ_FUNCAO
			(cAlias)->HJP_DESC   := SRJ->RJ_DESC   
			(cAlias)->HJP_NIVEL  := DESC_EMPTY
			(cAlias)->HJP_CC     := DESC_EMPTY
					
			SRJ->( DBSkip() )
		EndDo	
	EndIf
Return