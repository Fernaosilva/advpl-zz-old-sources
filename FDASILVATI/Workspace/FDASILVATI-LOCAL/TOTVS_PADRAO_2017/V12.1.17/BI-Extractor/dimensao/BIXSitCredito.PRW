#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXSITCREDITO.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCredito
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   04/02/2011
/*/
//-------------------------------------------------------------------
Function BIXSitCredito( aParameter )
	BIXSitCredito():BIXSitCredito( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCredito
Visualiza as informações por Situação de Crédito do cliente para as 
vendas que estão em aberto. Exemplos: Vendas Aprovadas, Vendas Reprovadas, 
Vendas Avaliadas.

@author  BI TEAM
@version P12 
@since   04/02/2011
/*/
//-------------------------------------------------------------------
Class BIXSitCredito from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXSitCredito() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXSitCredito
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSitCredito
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSitCredito 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HK1_STCRED" , "C", 32, 0, UK} )
	aAdd( aFields, {"HK1_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HK1_DESC"   , "C", 30, 0} ) 

	aAdd( aIndexes, {"HK1_STCRED"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitCredito
Método responsável por definir os parâmetros de extração.

@Return aGroup, array, Array no formato: {[ENTITY], {[CAMPO CHAVE], [CAMPO ORIGEM], [DESCRICAO]}}

@author  BI TEAM
@version P12 
@since   04/02/2011
/*/
//-------------------------------------------------------------------
Method BIXSitCredito(aParameter) class BIXSitCredito
	::BIXProcess(aParameter,, "HK1")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@param cAlias, caracter, Alias temporário.
@param cDataDe, caracter,Data inicial de extração.
@param cDataAte, caracter,Data final de extração.
@param aStruct, array, Estrutura da tabela origem.

@author  BI TEAM
@version P12
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSitCredito
	Local nInd := 0
	Local aOrigem := { { "0", LK_DESC_EMPTY},; // "INDEFINIDO" 
						 { "1", STR0001 		},; // "Não Avaliado" 
						 { "2", STR0002		},; // "Avaliado" 
						 { "3", STR0003		},; // "Aprovado" 
						 { "4", STR0004		},; // "Não Aprovado" 
						 { "5", STR0005		} } // "Pendente Informação" 

	for nInd := 1 to len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HK1_STCRED := aOrigem[nInd][1]
		(cAlias)->HK1_CODIGO := aOrigem[nInd][1]
		(cAlias)->HK1_DESC := aOrigem[nInd][2]
	next
return