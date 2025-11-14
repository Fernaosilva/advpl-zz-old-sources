#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClssOrcam
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Function BIXClssOrcam( aParameter )
	BIXClssOrcam():BIXClssOrcam( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClssOrcam
As informações são visualizadas pela organização dos orçamentos, segundo 
critérios que possibilitam a compreensão dos tipos dos valores apresentados, 
fomentando a tomada de decisões.

@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Class BIXClssOrcam from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXClssOrcam() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------  
Method New() class BIXClssOrcam
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXClssOrcam
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   25/02/2013
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXClssOrcam 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HHM_CLORCT" , "C", 32, 0, FK, "AK6" } )
	aAdd( aFields, {"HHM_CODIGO" , "C", 06, 0} )
	aAdd( aFields, {"HHM_DESC"   , "C", 60, 0} )
	
	aAdd( aIndexes, {"HHM_CLORCT"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXClssOrcam
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Method BIXClssOrcam( aParameter ) class BIXClssOrcam
	::BIXProcess( aParameter,, "HHM" )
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
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXClssOrcam
	AK6->( DBSetOrder( 1 ) )
	
	If ( AK6->( DBSeek( xFilial( "AK6" ) ) ) )
		While (! AK6->( EoF() ) .And. AK6->AK6_FILIAL == xFilial("AK6") )
			(cAlias)->( DBAppend() )

			(cAlias)->AK6_CODIGO := AK6->AK6_CODIGO
			(cAlias)->HHM_CODIGO := AK6->AK6_CODIGO
			(cAlias)->HHM_DESC	 := AK6->AK6_DESCRI
			
			AK6->( DBSkip() )
		EndDo
	EndIf	
Return