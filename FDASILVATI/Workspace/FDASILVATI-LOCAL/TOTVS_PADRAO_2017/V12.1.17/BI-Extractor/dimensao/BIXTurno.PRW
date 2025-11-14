#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTurno
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Function BIXTurno( aParameter )
	BIXTurno():BIXTurno( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTurno
As informações são visualizadas por código ou descrição dos turnos de 
trabalho existentes na empresa. Exemplo: Turno Matutino, Turno Noturno, 
Turno Normal. 

@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Class BIXTurno from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTurno() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------  
Method New() class BIXTurno
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   09/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTurno
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   09/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTurno 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJU_TURNO"  , "C", 32, 0, FK, "SR6" } )
	aAdd( aFields, {"HJU_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HJU_DESC"   , "C", 30, 0} )
	
	aAdd( aIndexes, {"HJU_TURNO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTurno
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Method BIXTurno( aParameter ) class BIXTurno
	::BIXProcess( aParameter,, "HJU" )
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
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTurno
	SR6->( dbSetOrder(1) )
	
	If( SR6->( DBSeek( xFilial("SR6") ) ) )	
		While ( ! SR6->( EoF() ) .And. SR6->R6_FILIAL == xFilial("SR6") )
			(cAlias)->( DBAppend() )
			
			(cAlias)->R6_TURNO		:= SR6->R6_TURNO
			(cAlias)->HJU_CODIGO	:= SR6->R6_TURNO
			(cAlias)->HJU_DESC		:= SR6->R6_DESC
			
			SR6->( DBSkip() )
		EndDo	
	EndIf
Return 