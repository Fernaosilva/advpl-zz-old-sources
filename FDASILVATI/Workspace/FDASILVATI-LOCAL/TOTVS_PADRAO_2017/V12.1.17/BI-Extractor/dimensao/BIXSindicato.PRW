#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSindicato
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Function BIXSindicato( aParameter )
	BIXSindicato():BIXSindicato( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSindicato
As informações são visualizadas por código ou descrição dos Sindicatos 
aos quais os colaboradores estão associados. Os Sindicatos são associações
com a finalidade de estudo, defesa e coordenação dos interesses econômicos
e profissionais de todos aqueles que exerçam atividades ou profissões 
idênticas ou similares.

@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Class BIXSindicato from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXSindicato() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXSindicato
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSindicato
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSindicato 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJV_SINDIC" , "C", 32, 0, FK, "RCE" } )
	aAdd( aFields, {"HJV_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HJV_DESC"   , "C", 120, 0} )
	
	aAdd( aIndexes, {"HJV_SINDIC"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSindicato
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Method BIXSindicato( aParameter ) class BIXSindicato
	::BIXProcess( aParameter,, "HJV" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter, Data inicial de extração. 
@param cDataAte, caracter, Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   09/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSindicato
	RCE->( DBSetOrder(1) )
	
	If( RCE->( DBSeek( xFilial( "RCE" ) ) ) )
		While (! RCE->( EoF() ) .And. RCE->RCE_FILIAL == xFilial("RCE") )
			(cAlias)->( DBAppend() )
			
			(cAlias)->RCE_CODIGO	:= RCE->RCE_CODIGO
			(cAlias)->HJV_CODIGO	:= RCE->RCE_CODIGO
			(cAlias)->HJV_DESC		:= RCE->RCE_DESCRI
			
			RCE->( DBSkip() )
		EndDo	
	EndIf
Return