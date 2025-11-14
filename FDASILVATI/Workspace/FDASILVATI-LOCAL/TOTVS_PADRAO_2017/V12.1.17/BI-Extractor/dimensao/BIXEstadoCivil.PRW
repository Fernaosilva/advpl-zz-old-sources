#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstadoCivil
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Function BIXEstadoCivil( aParameter )
	BIXEstadoCivil():BIXEstadoCivil( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstadoCivil
Visualiza as informações por Estado Civil do colaborador. Exemplo: 
Solteiro, Casado, Separado, Desquitado.

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Class BIXEstadoCivil from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEstadoCivil() CONSTRUCTOR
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
Method New() class BIXEstadoCivil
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
Method BIXNoSX() class BIXEstadoCivil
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
Method BIXNoSXTable() class BIXEstadoCivil 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HKE_ESTCIV", "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HKE_CODIGO", "C", 10, 0} )
	aAdd( aFields, {"HKE_DESC" 	, "C", 50, 0} )

	
	aAdd( aIndexes, {"HKE_ESTCIV"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstadoCivil
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXEstadoCivil( aParameter ) class BIXEstadoCivil
	::BIXProcess( aParameter,, "HKE" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEstadoCivil
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial("SX5") + "33" ) ) )
		While ( SX5->(! EoF() ) .AND. SX5->X5_TABELA == "33" )
			(cAlias)->( DBAppend() )

			(cAlias)->X5_CHAVE   	:= SX5->X5_CHAVE
			(cAlias)->HKE_CODIGO 	:= SX5->X5_CHAVE
			(cAlias)->HKE_DESC		:= X5Descri()
			
			SX5->( DBSkip() )
		EndDo
	EndIf	
Return