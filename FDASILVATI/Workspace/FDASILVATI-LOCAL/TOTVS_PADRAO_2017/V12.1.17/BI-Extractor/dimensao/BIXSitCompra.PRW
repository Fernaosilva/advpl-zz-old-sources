#INCLUDE "BIXSITCOMPRA.CH"
#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCompra
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Function BIXSitCompra( aParameter )
	BIXSitCompra():BIXSitCompra( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCompra
As informações são visualizadas pela situação do processo de compra.

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Class BIXSitCompra from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXSitCompra() CONSTRUCTOR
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
Method New() class BIXSitCompra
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
Method BIXNoSX() class BIXSitCompra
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
Method BIXNoSXTable() class BIXSitCompra 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HQG_SITCMP" , "C", 32, 0, UK } )
	aAdd( aFields, {"HQG_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HQG_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HQG_SITCMP"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCompra
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   21/11/2016
/*/
//-------------------------------------------------------------------
Method BIXSitCompra( aParameter ) class BIXSitCompra
	::BIXProcess( aParameter,, "HQG" )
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
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXSitCompra
	Local nStatus := 0
	Local aStatus := {}          

	aAdd( aStatus, { "F", STR0001 } ) //"CONFIRMADA"
	aAdd( aStatus, { "P", STR0002 } ) //"PROGRAMADA" 
	aAdd( aStatus, { "R", STR0003 } ) //"RECEBIDA PARCIALMENTE" 
	aAdd( aStatus, { "I", STR0004 } ) //"RECEBIDA INTEGRALMENTE" 
	aAdd( aStatus, { "D", STR0005 } ) //"DEVOLVIDA" 

	For nStatus := 1 To Len( aStatus )
		(cAlias)->( DBAppend() )

		(cAlias)->HQG_SITCMP := aStatus[nStatus][1]
		(cAlias)->HQG_CODIGO := aStatus[nStatus][1]
		(cAlias)->HQG_DESC   := aStatus[nStatus][2]
	Next
Return