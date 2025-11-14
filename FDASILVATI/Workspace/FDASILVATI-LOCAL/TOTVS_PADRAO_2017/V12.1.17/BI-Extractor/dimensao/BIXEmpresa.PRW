#INCLUDE "BIXDEFS.CH"
#INCLUDE "FWCOMMAND.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEmpresa
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P11 
@since   14/06/2010
/*/
//-------------------------------------------------------------------
function BIXEmpresa(aParameter)
	BIXEmpresa():BIXEmpresa(aParameter)
return

//--------------------------------------------------------------------
/*/{Protheus.doc} BIXEmpresa
As informações são visualizadas por código ou nome da empresa.

@author  BI TEAM
@version P11 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
Class BIXEmpresa from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEmpresa() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXEmpresa
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEmpresa
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXEmpresa
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEmpresa
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   04/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXEmpresa
    Local aFields   := {}
    Local aIndexes := {}

	//---------------------------------------------------------
	// A Estrutura da tabela de Empresa não segue o modelo padrão das outras dimensões.
	// A Tabela não contém o campo _CDEMP.
	//---------------------------------------------------------
	::BIXSetStruct(.F.)

	aAdd( aFields, {"HJ4_EMPRES" , "C",  32, 0, UK} )
	aAdd( aFields, {"HJ4_CODIGO" , "C",  10, 0} )
	aAdd( aFields, {"HJ4_DESCGR" , "C",  60, 0} )
 	aAdd( aFields, {"HJ4_NOME"	 , "C", 100, 0} )
	aAdd( aFields, {"HJ4_FLUIG"  , "C",  50, 0} )
	aAdd( aFields, {"HJ4_ISTCIA" , "C", 02, 0} )
	aAdd( aFields, {"HJ4_LINPRO" , "C", 02, 0} )
    aAdd( aFields, {"HJ4_GRPEMP" , "C", 10, 0} )

	aAdd( aIndexes, {"HJ4_EMPRES"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEmpresa
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P11 
@since   02/08/2010
/*/
//-------------------------------------------------------------------
method BIXEmpresa(aParameter) class BIXEmpresa
	::BIXProcess(aParameter,, "HJ4")
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados.

@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator

@author  BI TEAM
@version P11 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEmpresa
	Local cCodCompany := FWGrpCompany()
	Local cEmpCompany := Trim(FWGrpName())

	if ! Empty(FWCompany())
		cCodCompany += "|" + Trim(FWCompany())

		if ! Empty(FWCompanyName())
			cEmpCompany += "|" + Trim(FWCompanyName())
		endif
	endif

	(cAlias)->( dbAppend() )

	(cAlias)->HJ4_CODIGO	:= cCodCompany
	(cAlias)->HJ4_DESCGR	:= FWGrpName()
	(cAlias)->HJ4_NOME		:= cEmpCompany
	(cAlias)->HJ4_FLUIG		:= FwGrpFluigId()
return