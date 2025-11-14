#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXViaTransporte
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Function BIXViaTransporte( aParameter )
	BIXViaTransporte():BIXViaTransporte( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXViaTransporte
As informações são visualizadas por via de transporte. Trata-se da via 
de transporte usada na negociação das importações e exportações.

@author  BI TEAM
@version P12 
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Class BIXViaTransporte from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXViaTransporte() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXViaTransporte
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXViaTransporte
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXViaTransporte 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HGR_VIATRA" , "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HGR_CODIGO" , "C", 12, 0} )
	aAdd( aFields, {"HGR_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HGR_VIATRA"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXViaTransporte
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Method BIXViaTransporte( aParameter ) class BIXViaTransporte
	::BIXProcess( aParameter,, "HGR" )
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
@since   12/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXViaTransporte
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial("SX5") + "Y3") ) )
		While ( ! SX5->( EoF() ) .And. SX5->X5_TABELA == "Y3" )
			(cAlias)->( DBAppend() )

			(cAlias)->X5_CHAVE 		:= SX5->X5_CHAVE
			(cAlias)->HGR_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HGR_DESC		:= X5Descri()
			
			SX5->( DBSkip() )
		EndDo
	EndIf	
Return