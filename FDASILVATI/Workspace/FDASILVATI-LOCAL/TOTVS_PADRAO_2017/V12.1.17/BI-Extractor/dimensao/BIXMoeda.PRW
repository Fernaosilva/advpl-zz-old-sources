#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMoeda
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Function BIXMoeda( aParameter )
	BIXMoeda():BIXMoeda( aParameter )	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMoeda
As informações são visualizadas por nome ou símbolo da Moeda e dizemos
que moeda é uma unidade financeira utilizada quando se faz necessária 
a conversão de valores.

@author  BI TEAM
@version P12 
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Class BIXMoeda from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXMoeda() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   07/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXMoeda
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
Method BIXNoSX() class BIXMoeda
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
Method BIXNoSXTable() class BIXMoeda 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJ6_MOEDA"  , "C", 32, 0, UK } )
	aAdd( aFields, {"HJ6_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HJ6_NOME"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HJ6_MOEDA"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMoeda
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXMoeda( aParameter ) class BIXMoeda
	::BIXProcess( aParameter,, "HJ6" )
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
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct) class BIXMoeda
  Local nMoeda  := 0
  Local aMoeda  := BIXLoadMoeda()

  For nMoeda := 1 To Len( aMoeda )	  
    (cAlias)->( DBAppend() )

    (cAlias)->HJ6_MOEDA	 := BIXCMValue( cBIStr( nMoeda ), 1 )
    (cAlias)->HJ6_CODIGO := BIXCMValue( cBIStr( nMoeda ), 1 )
    (cAlias)->HJ6_NOME   := BIXCMValue( cBIStr( nMoeda ), 2 )
  Next nMoeda  
Return 