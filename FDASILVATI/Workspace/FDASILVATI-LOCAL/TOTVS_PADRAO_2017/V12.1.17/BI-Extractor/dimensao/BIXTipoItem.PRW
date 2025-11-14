#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXTIPOITEM.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoItem
Função de acesso ao extrator.

@author  BI TEAM
@version P11 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Function BIXTipoItem( aParameter )
	BIXTipoItem():BIXTipoItem( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoItem
Visualiza as informações de tipo de item entre Comprados, Fabricados e Material.

@author  BI TEAM
@version P11 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Class BIXTipoItem from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTipoItem() CONSTRUCTOR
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
Method New() class BIXTipoItem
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
Method BIXNoSX() class BIXTipoItem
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
Method BIXNoSXTable() class BIXTipoItem
    Local aFields   := {}
    Local aIndexes 	:= {}

	aAdd( aFields, {"HGC_TIPITM" , "C", 32, 0, UK} )
	aAdd( aFields, {"HGC_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HGC_DESC"   , "C", 30, 0} ) 

	aAdd( aIndexes, {"HGC_TIPITM"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoItem
Construtor do extrator para a dimensão Tipo Item do Projeto Extrator TOTVS B.I.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXTipoItem( aParameter ) class BIXTipoItem
	::BIXProcess( aParameter ,, "HGC")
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
@since   26/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoItem
	Local nInd := 0
	Local aOrigem := {{ "1", STR0001 },; // "COMPRADO" 
						{ "2", STR0002 },; // "FABRICADO" 
						{ "3", STR0003 }}  // "MATERIA PRIMA" 

	for nInd := 1 to len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HGC_TIPITM := aOrigem[nInd][1]
		(cAlias)->HGC_CODIGO := aOrigem[nInd][1]
		(cAlias)->HGC_DESC   := aOrigem[nInd][2]
	next
	
return