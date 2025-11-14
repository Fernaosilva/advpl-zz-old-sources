#INCLUDE "BIXDEFS.CH"
#INCLUDE "FWCOMMAND.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnidadeNegocio
Função de acesso ao extrator.

@protected
@author  BI TEAM
@version P11 
@since   02/08/2010
/*/
//-------------------------------------------------------------------
Function BIXUnidadeNegocio(aParameter)
	BIXUnidadeNegocio():BIXUnidadeNegocio(aParameter)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnidadeNegocio
Visualiza as informações por código ou nome da Unidade de Negócio. 
Unidades de Negócio são divisões que identificam as atividades desenvolvidas
 pelos estabelecimentos ou filiais de um grupo empresarial.

@author  BI TEAM
@version P11 
@since   02/08/2010
/*/
//-------------------------------------------------------------------
Class BIXUnidadeNegocio from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXUnidadeNegocio() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXUnidadeNegocio
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXUnidadeNegocio
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   18/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXUnidadeNegocio 
    Local aFields   := {}
    Local aIndexes 	:= {}
    
    //---------------------------------------------------------
	// A Estrutura da tabela de Unidade de negócio não segue o modelo padrão das outras dimensões.
	// A Tabela não contém o campo _CDUNEG. 
	//---------------------------------------------------------
	::BIXSetStruct(.F.)

	aAdd( aFields, {"HJ1_UNDNEG" , "C", 32, 0, UK} )
	aAdd( aFields, {"HJ1_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HJ1_NOME"   , "C", 40, 0} )	
 	aAdd( aFields, {"HJ1_ISTCIA" , "C", 02, 0} )
	aAdd( aFields, {"HJ1_LINPRO" , "C", 02, 0} )
    aAdd( aFields, {"HJ1_GRPEMP" , "C", 10, 0} )
    aAdd( aFields, {"HJ1_CDEMPR" , "C", 10, 0} )

	aAdd( aIndexes, {"HJ1_UNDNEG"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnidadeNegocio
Método responsável por definir os parâmetros extração.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   02/08/2010
/*/
//-------------------------------------------------------------------
Method BIXUnidadeNegocio(aParameter) class BIXUnidadeNegocio
	::BIXProcess(aParameter,, "HJ1")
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
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXUnidadeNegocio
	Local cCod		:= FWUnitBusiness()
	Local cCodUnNeg	:= ""
	Local cDescUnNeg:= ""

	If !Empty(cCod)
		// Atribui a empresa para criação da chave (caso exista)
		if !Empty(FWCompany())
			cCodUnNeg += FWCompany() + "|"
			if !Empty(FWCompanyName())
				cDescUnNeg += Trim(FWCompanyName()) + "|"
			endif
		endif

		cCodUnNeg 	+= cCod
		cDescUnNeg	+= FWUnitName()

		(cAlias)->( dbAppend() )

		(cAlias)->HJ1_CODIGO 	:= cCodUnNeg
		(cAlias)->HJ1_NOME 		:= cDescUnNeg
	EndIf
return