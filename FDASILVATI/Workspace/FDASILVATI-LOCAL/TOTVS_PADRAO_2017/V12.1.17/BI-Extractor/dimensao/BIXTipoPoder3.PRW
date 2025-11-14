#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXTIPOPODER3.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoPoder3
Função de acesso ao extrator.

@author  BI TEAM
@version P11 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Function BIXTipoPoder3( aParameter )
	BIXTipoPoder3():BIXTipoPoder3( aParameter )	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoPoder3
Visualiza as informações por Tipo de Poder de Terceiros. 
O tipo caracteriza a modalidade do poder de terceiro exercido, 
podendo ser interno ou externo.

@author  BI TEAM
@version P11 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Class BIXTipoPoder3 from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTipoPoder3() CONSTRUCTOR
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
Method New() class BIXTipoPoder3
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
Method BIXNoSX() class BIXTipoPoder3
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
Method BIXNoSXTable() class BIXTipoPoder3 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HQX_TPODER" , "C", 32, 0, UK} )
	aAdd( aFields, {"HQX_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HQX_DESC"   , "C", 20, 0} ) 
	
	aAdd( aIndexes, {"HQX_TPODER"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoPoder3
Construtor do extrator para a dimensão Tipo Poder de Terceiro do Projeto Extrator TOTVS B.I.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Method BIXTipoPoder3( aParameter ) class BIXTipoPoder3
	::BIXProcess( aParameter,, "HQX")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoPoder3
	Local nInd := 0
	Local aTipo := {{ "1", STR0001 } ,; // "INTERNO" 
					  { "2", STR0002 } }  // "EXTERNO" 

	for nInd := 1 to len( aTipo )
		(cAlias)->( dbAppend() )

		(cAlias)->HQX_TPODER := aTipo[nInd][1]
		(cAlias)->HQX_CODIGO := aTipo[nInd][1]
		(cAlias)->HQX_DESC   := aTipo[nInd][2]
	next
return