#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstrutor
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   10/08/2010
/*/
//-------------------------------------------------------------------
Function BIXInstrutor( aParameter )
	BIXInstrutor():BIXInstrutor( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstrutor
Visualiza as informações por código ou nome do Instrutor do curso/treinamento.

@author  BI TEAM
@version P12 
@since   10/08/2010
/*/
//-------------------------------------------------------------------
Class BIXInstrutor from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXInstrutor() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXInstrutor
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXInstrutor
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXInstrutor 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJO_INSTRU", "C", 32, 0, FK, "RA7"} )
	aAdd( aFields, {"HJO_CODIGO", "C", 10, 0} )
	aAdd( aFields, {"HJO_NOME" 	, "C", 120, 0} )
	
	aAdd( aIndexes, {"HJO_INSTRU"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXInstrutor
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   10/08/2010
/*/
//-------------------------------------------------------------------
Method BIXInstrutor( aParameter ) class BIXInstrutor
	::BIXProcess( aParameter,, "HJO" )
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
@since   10/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXInstrutor
	RA7->( DBSetOrder(1) )
	
	If( RA7->( DBSeek(xFilial("RA7")) ) )
		While ( ! RA7->( EoF() ) .And. RA7->RA7_FILIAL == xFilial("RA7")	)
			(cAlias)->( DBAppend() )
			
			(cAlias)->RA7_INSTRU	:= RA7->RA7_INSTRU
			(cAlias)->HJO_CODIGO	:= RA7->RA7_INSTRU
			(cAlias)->HJO_NOME		:= RA7->RA7_NOME
			
			RA7->( dbSkip() )
		EndDo
	EndIf
Return