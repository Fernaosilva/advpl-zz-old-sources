#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTabelaPreco
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P11 
@since   10/09/2012
/*/
//-------------------------------------------------------------------
function BIXTabelaPreco(aParameter)
	BIXTabelaPreco():BIXTabelaPreco(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTabelaPreco
As informações são visualizadas por tabela de preço e esta contempla 
os preços de vendas dos itens atualizados na data da venda.

@author  BI TEAM
@version P11 
@since   10/09/2012
/*/
//-------------------------------------------------------------------
Class BIXTabelaPreco from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTabelaPreco() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXTabelaPreco
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTabelaPreco
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTabelaPreco
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTabelaPreco 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HGN_TABPCO" , "C", 32, 0, FK, "DA0"} )
	aAdd( aFields, {"HGN_CODIGO" , "C", 8, 0} )
	aAdd( aFields, {"HGN_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HGN_TABPCO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTabelaPreco
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P11 
@since   10/09/2012
/*/
//-------------------------------------------------------------------
method BIXTabelaPreco(aParameter) class BIXTabelaPreco
	::BIXProcess( aParameter,, "HGN" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator

@author  BI TEAM
@version P11 
@since   10/09/2012
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) Class BIXTabelaPreco
	DA0->( DbSetOrder(1) )
	If DA0->( DbSeek(xFilial("DA0")))
		While DA0->(! EoF() ) .And. DA0->DA0_FILIAL == xFilial("DA0")
			(cAlias)->( DbAppend() )
			
			(cAlias)->DA0_CODTAB  := DA0->DA0_CODTAB		
			(cAlias)->HGN_CODIGO  := DA0->DA0_CODTAB
			(cAlias)->HGN_DESC    := DA0->DA0_DESCRI
			
			DA0->( DbSkip() )
		EndDo
	EndIf
Return