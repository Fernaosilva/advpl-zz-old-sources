#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperOrcam
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Function BIXOperOrcam( aParameter )
	BIXOperOrcam():BIXOperOrcam( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperOrcam
As informações são visualizadas pela caracterização de níveis de detalhes 
que o gestor do orçamento poderá utilizar na concepção e acompanhamento da 
execução orçamentária. 

@author  BI TEAM
@version P12 
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Class BIXOperOrcam from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXOperOrcam() CONSTRUCTOR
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
Method New() class BIXOperOrcam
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
Method BIXNoSX() class BIXOperOrcam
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
Method BIXNoSXTable() class BIXOperOrcam 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HHN_OPORCT" , "C", 32, 0, FK, "AKF" } )
	aAdd( aFields, {"HHN_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HHN_DESC"   , "C", 80, 0} )
	
	aAdd( aIndexes, {"HHN_OPORCT"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOperOrcam
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   25/02/2013
/*/
//-------------------------------------------------------------------
Method BIXOperOrcam( aParameter ) class BIXOperOrcam
	::BIXProcess( aParameter,, "HHN" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOperOrcam
	AKF->( DBSetOrder(1) )
	
	If ( AKF->( DBSeek( xFilial( "AKF" ) ) ) )
		While ( ! AKF->( EoF() ) .And. AKF->AKF_FILIAL == xFilial( "AKF" ) )
			(cAlias)->( DBAppend() )

			(cAlias)->AKF_CODIGO := AKF->AKF_CODIGO
			(cAlias)->HHN_CODIGO := AKF->AKF_CODIGO
			(cAlias)->HHN_DESC	 := AKF->AKF_DESCRI
			
			AKF->( DBSkip() )
		EndDo
	EndIf	
Return