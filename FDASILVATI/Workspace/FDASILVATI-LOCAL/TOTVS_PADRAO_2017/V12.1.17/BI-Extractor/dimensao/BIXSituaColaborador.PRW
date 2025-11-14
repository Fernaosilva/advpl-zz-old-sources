#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituaColaborador
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Function BIXSituaColaborador( aParameter )
	BIXSituaColaborador():BIXSituaColaborador( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituaColaborador
As informações são visualizadas por código ou descrição da Situação do 
colaborador junto a empresa. As situações são: Situação Trabalhando, 
Saída por Transferência, Férias, Rescisão, Afastado.

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Class BIXSituaColaborador from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXSituaColaborador() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------  
Method New() class BIXSituaColaborador
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   11/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSituaColaborador
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   11/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSituaColaborador 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HKA_SITCLB" , "C", 32, 0, FK, "SX5" } )
	aAdd( aFields, {"HKA_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HKA_DESC"   , "C", 50, 0} )
	
	aAdd( aIndexes, {"HKA_SITCLB"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSituaColaborador
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXSituaColaborador( aParameter ) class BIXSituaColaborador
	::BIXProcess( aParameter,, "HKA" )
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
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSituaColaborador
	SX5->( DBSetOrder( 1 ) )
	
	If SX5->( DBSeek( xFilial( "SX5" ) + "31" ) )
		While ( ! SX5->( EoF() ) .AND. SX5->X5_TABELA == "31" )
			(cAlias)->( DBAppend() )

			(cAlias)->X5_CHAVE 	 := SX5->X5_CHAVE
			(cAlias)->HKA_CODIGO := SX5->X5_CHAVE
			(cAlias)->HKA_DESC	 := X5Descri()
			
			SX5->( DBSkip() )
		EndDo
	EndIf	
Return 