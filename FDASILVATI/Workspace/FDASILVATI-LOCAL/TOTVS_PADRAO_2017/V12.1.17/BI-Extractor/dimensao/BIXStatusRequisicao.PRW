#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXSTATUSREQUISICAO.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusRequisicao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Function BIXStatusRequisicao( aParameter )
	BIXStatusRequisicao():BIXStatusRequisicao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusRequisicao
As informações são visualizadas por status em que se encontra a requisição
 de contratação. Exemplo: Em Andamento, Aprovada, Pendente etc. 

@author  BI TEAM
@version P12 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Class BIXStatusRequisicao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXStatusRequisicao() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   17/11/2010
/*/
//-------------------------------------------------------------------  
Method New() class BIXStatusRequisicao
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   17/11/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXStatusRequisicao
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   17/11/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXStatusRequisicao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HQE_STAREQ" , "C", 32, 0, UK } )
	aAdd( aFields, {"HQE_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HQE_DESC"   , "C", 20, 0} )
	
	aAdd( aIndexes, {"HQE_STAREQ"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusRequisicao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Method BIXStatusRequisicao( aParameter ) class BIXStatusRequisicao
	::BIXProcess( aParameter,, "HQE" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXStatusRequisicao
	Local aStatus := {}
	Local nStatus  := 0
	
	aAdd( aStatus, { "F", STR0001 } ) //"FINALIZADA" 
	aAdd( aStatus, { "A", STR0002 } ) //"ABERTA" 

	For nStatus := 1 To Len( aStatus )
		(cAlias)->( DBAppend() )

		(cAlias)->HQE_STAREQ := aStatus[nStatus][1]
		(cAlias)->HQE_CODIGO := aStatus[nStatus][1]
		(cAlias)->HQE_DESC   := aStatus[nStatus][2]
	Next nStatus
Return