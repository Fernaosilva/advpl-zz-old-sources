#INCLUDE "BIXDEFS.CH"
#INCLUDE "FWCOMMAND.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstabelecimento
Função de acesso ao extrator.

@author  BI TEAM
@version P12 
@since   02/08/2010
/*/
//-------------------------------------------------------------------
Function BIXEstabelecimento( aParameter )
	BIXEstabelecimento():BIXEstabelecimento( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstabelecimento
Visualiza as informações por código ou nome do Estabelecimento ou Filial da Empresa.

@author  BI TEAM
@version P12 
@since   02/08/2010
/*/
//-------------------------------------------------------------------
Class BIXEstabelecimento from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEstabelecimento() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Helio Leal
@version P12
@since   08/11/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXEstabelecimento
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Helio Leal
@version P12 
@since   08/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXEstabelecimento
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Helio Leal
@version P12 
@since   08/11/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXEstabelecimento 
    Local aFields   := {}
    Local aIndexes 	:= {}
	
	aAdd( aFields, {"HKK_ESTABL" , "C", 32 , 0, UK} )
	aAdd( aFields, {"HKK_CODIGO" , "C", 12 , 0} )
	aAdd( aFields, {"HKK_NOME"   , "C", 100, 0} ) 
	
	aAdd( aIndexes, {"HKK_ESTABL"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEstabelecimento
Construtor do extrator para a dimensão Estabelecimento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P12 
@since   02/08/2010
/*/
//-------------------------------------------------------------------
method BIXEstabelecimento( aParameter ) class BIXEstabelecimento
	::BIXProcess( aParameter, Nil, "HKK")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator

@author  BI TEAM
@version P12 
@since   22/07/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEstabelecimento
	Local cCodFil	:= ""
	Local cLayEmp	:= FWSM0Layout(, 1) // Retorna o layout para a empresa
	Local cLayUni	:= FWSM0Layout(, 2) // Retorna o layout para a unidade de negócio

	//---------------------------------------------------------------------------
	// Se estiver utilizando gestão de empresa, a chave gerada deve conter as
	// informações do grupo de empresas, empresa, unidade de negócio e filial
	// seguindo a definição do layout no SIGAMAT.EMP (M0_LEIAUTE)
	//---------------------------------------------------------------------------
	If !Empty(cLayEmp) .Or. !Empty(cLayUni)
		// Atribui a empresa para criação da chave (caso exista)
		if !Empty(FWCompany())
			cCodFil += FWCompany() + "|"
		endif

		// Atribui a unidade de negócio para criação da chave (caso exista)
		if !Empty(FWUnitBusiness())
			cCodFil += FWUnitBusiness() + "|"
		endif
	EndIf

	cCodFil += FWFilial()

	(cAlias)->( dbAppend() )
	(cAlias)->HKK_CODIGO := cCodFil
	(cAlias)->HKK_NOME := FWFilialName()
return