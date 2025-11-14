#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComprador
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Function BIXComprador( aParameter )
	BIXComprador():BIXComprador( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComprador
Visualiza as informações por Comprador. O Comprador está relacionado às 
diversas movimentações de compras, devoluções e recebimentos.

@author  BI TEAM
@version P12 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Class BIXComprador from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXComprador() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXComprador
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXComprador
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXComprador 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJZ_CMPRDR" , "C", 32, 0, FK, "SY1" } )
	aAdd( aFields, {"HJZ_CODIGO" , "C", 16, 0} )
	aAdd( aFields, {"HJZ_NOME"   , "C", 80, 0} ) 
	
	aAdd( aIndexes, {"HJZ_CMPRDR"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComprador
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   21/11/2016
/*/
//-------------------------------------------------------------------
Method BIXComprador( aParameter ) class BIXComprador
	::BIXProcess( aParameter,, "HJZ" )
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
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXComprador
	SY1->( DBSetOrder( 1 ) )
	SY1->( DBSeek( xFilial("SY1") ) ) 
	
	While ( ! SY1->( EoF() ) .And. SY1->Y1_FILIAL == xFilial("SY1") )
		(cAlias)->( DBAppend() )

		(cAlias)->Y1_COD		:= SY1->Y1_COD
		(cAlias)->HJZ_CODIGO	:= SY1->Y1_USER
		(cAlias)->HJZ_NOME		:= SY1->Y1_NOME
		
		SY1->( DBSkip() )
	EndDo
Return