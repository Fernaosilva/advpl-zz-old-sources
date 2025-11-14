#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXTPMOV.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpMov
Função de acesso ao extrator.

@author  BI TEAM
@version P11 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
function BIXTpMov( aParameter )
	BIXTpMov():BIXTpMov( aParameter )	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpMov
Visualiza as informações por Tipo de Movimento, como entrada, 
saída ou saldo inicial.

@author  BI TEAM
@version P11 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Class BIXTpMov from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTpMov() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXTpMov
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpMov
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   02/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpMov 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HK6_TIPMOV" , "C", 32, 0, UK} )
	aAdd( aFields, {"HK6_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HK6_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HK6_TIPMOV"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpMov
Construtor do extrator para a dimensão Origem do Projeto Extrator TOTVS B.I.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Method BIXTpMov( aParameter ) class BIXTpMov
	::BIXProcess( aParameter,, "HK6")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem. 

@author  BI TEAM
@version P11 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpMov
	Local nInd := 0
	Local aOrigem := {{ "1", STR0001 },; // "SALDO INICIAL" 
						{ "2", STR0002 },; // "ENTRADA" 
						{ "3", STR0003 },; // "SAIDA"
						{ "4", STR0004 } } // "MOVIMENTOS INTERNOS - Opção exclusiva ao WMS"

	for nInd := 1 to len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HK6_TIPMOV := aOrigem[nInd][1]
		(cAlias)->HK6_CODIGO := aOrigem[nInd][1]
		(cAlias)->HK6_DESC := aOrigem[nInd][2]
	next
return