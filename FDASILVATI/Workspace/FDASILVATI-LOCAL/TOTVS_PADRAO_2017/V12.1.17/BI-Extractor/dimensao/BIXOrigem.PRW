#INCLUDE "BIXORIGEM.CH"
#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigem
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Function BIXOrigem( aParameter )
	BIXOrigem():BIXOrigem( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigem
As informações são visualizadas pela origem da composição financeira. 
Exemplo: Contas a Receber, Contas a Pagar, Pedido de Venda, etc.

@author  BI TEAM
@version P12 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Class BIXOrigem from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXOrigem() CONSTRUCTOR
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
Method New() class BIXOrigem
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
Method BIXNoSX() class BIXOrigem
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
Method BIXNoSXTable() class BIXOrigem 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HK7_ORIGEM" , "C", 32, 0, UK } )
	aAdd( aFields, {"HK7_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HK7_DESC"   , "C", 32, 0} ) 
	
	aAdd( aIndexes, {"HK7_ORIGEM"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigem
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   21/11/2016
/*/
//-------------------------------------------------------------------
Method BIXOrigem( aParameter ) class BIXOrigem
	::BIXProcess( aParameter,, "HK7" )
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
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOrigem
	Local aOrigem 	:= {} 
	Local nOrigem	:= 1				    
	
	aAdd( aOrigem, {"1", STR0001 } ) //"TITULOS A RECEBER"
	aAdd( aOrigem, {"2", STR0002 } ) //"TITULOS A PAGAR" 
	aAdd( aOrigem, {"3", STR0003 } ) //"COMISSOES" 
	aAdd( aOrigem, {"4", STR0004 } ) //"PEDIDO DE VENDA" 
	aAdd( aOrigem, {"5", STR0005 } ) //"PEDIDO DE COMPRA" 
	aAdd( aOrigem, {"6", STR0006 } ) //"APLICACOES" 
	aAdd( aOrigem, {"7", STR0007 } ) //"EMPRESTIMOS" 
	aAdd( aOrigem, {"8", STR0008 } ) //"CHEQUES NAO LIBERADOS" 
	aAdd( aOrigem, {"9", STR0009 } ) //"DOCTOS. DE TRANSPORTE" 
	
	For nOrigem := 1 To Len( aOrigem )
 		(cAlias)->( dbAppend() )

		(cAlias)->HK7_ORIGEM := aOrigem[nOrigem][1]
		(cAlias)->HK7_CODIGO := aOrigem[nOrigem][1]
		(cAlias)->HK7_DESC 	 := aOrigem[nOrigem][2]
	Next nOrigem 		
Return