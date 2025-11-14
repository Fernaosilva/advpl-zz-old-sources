#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSecao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Function BIXSecao( aParameter )
	BIXSecao():BIXSecao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSecao
As informações são visualizadas pelas seções onde os funcionários estão 
alocados, como: Endereço, Filial, Departamento, Dados para INSS, etc. 
Cada funcionário está vinculado a uma seção, exemplo: Funcionários da 
área administrativa estão vinculados a seção Administrativa. Funcionários 
do departamento de Desenvolvimento estão vinculados a seção relativa ao 
Desenvolvimento

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Class BIXSecao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXSecao() CONSTRUCTOR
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
Method New() class BIXSecao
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
Method BIXNoSX() class BIXSecao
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
Method BIXNoSXTable() class BIXSecao 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HQ0_SECAO"  , "C", 32, 0, FK, "SQB" } )
	aAdd( aFields, {"HQ0_CODIGO" , "C", 35, 0} )
	aAdd( aFields, {"HQ0_DESC"   , "C", 60, 0} )
	
	aAdd( aIndexes, {"HQ0_SECAO"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSecao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXSecao( aParameter ) class BIXSecao
	::BIXProcess( aParameter,, "HQ0" )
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
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSecao
	SQB->( DBSetOrder( 1 ) )
	
	If (  SQB->( DBSeek( xFilial( "SQB") ) ) )
		While ( ! SQB->( EoF() ) .And. SQB->QB_FILIAL == xFilial("SQB") )
			(cAlias)->( dbAppend() )

			(cAlias)->QB_DEPTO    := SQB->QB_DEPTO
			(cAlias)->HQ0_CODIGO  := SQB->QB_DEPTO
			(cAlias)->HQ0_DESC    := SQB->QB_DESCRIC

			SQB->( DBSkip() )
		EndDo
	EndIf	
Return