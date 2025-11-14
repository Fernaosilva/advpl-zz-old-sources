#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCondicaoPagto
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P11 
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Function BIXCondicaoPagto( aParameter )
  	BIXCondicaoPagto():BIXCondicaoPagto( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatOperacao
As informações são visualizadas por código ou descrição da Condição de 
Pagamento.

@author  BI TEAM
@version P11 
@since   23/06/2010
/*/
//-------------------------------------------------------------------
Class BIXCondicaoPagto from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCondicaoPagto() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXCondicaoPagto
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   07/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXCondicaoPagto
Return .T. 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXCondicaoPagto 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJA_CONDPG" , "C", 32, 0, FK, "SE4" } )
	aAdd( aFields, {"HJA_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HJA_DESC"   , "C", 35, 0} ) 

	aAdd( aIndexes, {"HJA_CONDPG"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCondicaoPagto
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P11 
@since   23/07/2010
/*/
//-------------------------------------------------------------------
Method BIXCondicaoPagto( aParameter ) class BIXCondicaoPagto
	::BIXProcess( aParameter,, "HJA" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P11 
@since   23/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCondicaoPagto
	SE4->( DBSetOrder( 1 ) )
	
	If SE4->( DBSeek( xFilial( "SE4" ) ) )
		While ( ! SE4->( EoF() ) .And. SE4->E4_FILIAL == xFilial( "SE4" ) )
			(cAlias)->( dbAppend() )

			(cAlias)->E4_CODIGO		:= SE4->E4_CODIGO
			(cAlias)->HJA_CODIGO	:= SE4->E4_CODIGO
			(cAlias)->HJA_DESC		:= SE4->E4_DESCRI
			
			SE4->( DBSkip() )
		EndDo
	EndIf	
Return 