#INCLUDE "BIXDEFS.CH"
#INCLUDE "FWCOMMAND.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnOrganizacional
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   14/06/2010
/*/
//-------------------------------------------------------------------
function BIXUnOrganizacional(aParameter)
	BIXUnOrganizacional():BIXUnOrganizacional(aParameter)
return

//--------------------------------------------------------------------
/*/{Protheus.doc} BIXUnOrganizacional
Visualiza as informações por Unidade Organizacional. Este conceito 
trata a forma de organizar um grupo empresarial, que pode ser feito, 
por exemplo, por divisão, grupo, empresa, estabelecimento.

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Class BIXUnOrganizacional from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXUnOrganizacional() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXUnOrganizacional
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnOrganizacional
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXUnOrganizacional
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   21/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXUnOrganizacional 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HQ8_UNIORG" , "C", 32, 0, UK} )
	aAdd( aFields, {"HQ8_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HQ8_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HQ8_UNIORG"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnOrganizacional
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12 
@since   02/08/2010
/*/
//-------------------------------------------------------------------
method BIXUnOrganizacional(aParameter) class BIXUnOrganizacional
	::BIXProcess(aParameter,, "HQ8")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXUnOrganizacional
	(cAlias)->( dbAppend() )

	(cAlias)->HQ8_UNIORG	:= FWGrpCompany() //cCodCompany
	(cAlias)->HQ8_CODIGO	:= FWGrpCompany() //FWGrpName()
	(cAlias)->HQ8_DESC		:= FWGrpName() //cEmpCompany

Return