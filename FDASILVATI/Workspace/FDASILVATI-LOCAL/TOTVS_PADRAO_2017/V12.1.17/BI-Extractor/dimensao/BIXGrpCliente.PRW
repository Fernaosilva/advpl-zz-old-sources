#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpCliente
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P11 
@since   11/06/2010
/*/
//-------------------------------------------------------------------
function BIXGrpCliente(aParameter)
	BIXGrpCliente():BIXGrpCliente(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpCliente
As informações são visualizadas por código ou descrição do Grupo de 
Clientes, que é o agrupamento dos mesmos com características comuns.
Exemplo: Atacadista, Varejista, Consumidor Final.

@author  BI TEAM
@version P11 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Class BIXGrpCliente from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXGrpCliente() CONSTRUCTOR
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
Method New() class BIXGrpCliente
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpCliente
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXGrpCliente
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
Method BIXNoSXTable() class BIXGrpCliente 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HJ0_GRPCLI" , "C", 32, 0, UK} )
	aAdd( aFields, {"HJ0_CODIGO" , "C", 11, 0} )
	aAdd( aFields, {"HJ0_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HJ0_GRPCLI"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpCliente
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P11 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXGrpCliente(aParameter) class BIXGrpCliente
	::BIXProcess(aParameter,, "HJ0")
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
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXGrpCliente
	Local aGrupos := {}
	Local nInd := 0	
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))        
	
	If SX3->(dbSeek("A1_TIPO"))
		aGrupos := StrToKarr( X3CBox(), ";" )
	EndIf

	for nInd := 1 to len( aGrupos )
		(cAlias)->( dbAppend() )
		(cAlias)->HJ0_GRPCLI := SubSTR(aGrupos[nInd],1,1)
		(cAlias)->HJ0_CODIGO := SubSTR(aGrupos[nInd],1,1)
		(cAlias)->HJ0_DESC 	:= SubSTR(aGrupos[nInd],3, Len(aGrupos[nInd]))
	next
return