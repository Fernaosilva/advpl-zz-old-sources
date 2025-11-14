#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXNATEXPORTACAO.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatExportacao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P11 
@since   26/06/2010
/*/
//-------------------------------------------------------------------
Function BIXNatExportacao( aParameter )
	BIXNatExportacao():BIXNatExportacao( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatExportacao
Visualiza as informações pelos tipo de natureza de operação de exportação.
Exemplo: Exportação Direta, Exportação Indireta.

@author  BI TEAM
@version P11 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Class BIXNatExportacao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXNatExportacao() CONSTRUCTOR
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
Method New() class BIXNatExportacao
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
Method BIXNoSX() class BIXNatExportacao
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
Method BIXNoSXTable() class BIXNatExportacao
    Local aFields   := {}
    Local aIndexes 	:= {}

	aAdd( aFields, {"HGP_NATEXP" , "C", 32, 0, UK} )
	aAdd( aFields, {"HGP_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HGP_DESC"   , "C", 55, 0} )

	aAdd( aIndexes, {"HGP_NATEXP"} )
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNatExportacao
Método responsável por definir os parâmetros extração.

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] }

@author  BI TEAM
@version P11 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
method BIXNatExportacao(aParameter) class BIXNatExportacao
	::BIXProcess(aParameter,, "HGP")
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela recuperação de dados do Protheus

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.

@author  BI TEAM
@version P11 
@since   26/07/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) Class BIXNatExportacao
	Local nInd := 0
	Local aOrigem := {{ "1" , STR0001 },; // "EMBARQUE REGULAR"
						{ "2" , STR0002 },; // "EMBARQUE DE REMESSA POR CONSIGNACAO"
						{ "3" , STR0003 },; // "EMBARQUE DE VENDA POR CONSIGNACAO COM BACK TO BACK"
						{ "4" , STR0004 },; // "EMBARQUE DE BACK TO BACK REGULAR"
						{ "5" , STR0005 },; // "EMBARQUE DE REMESSA POR CONSIGNACAO COM BACK TO BACK"
						{ "6" , STR0006 },; // "EMBARQUE DE VENDA POR CONSIGNACAO"
						{ "7" , STR0007 },; // "EMBARQUE DE VENDA POR CONSIGNACAO COM BACK TO BACK"
						{ "8" , STR0008 },; // "EMBARQUE DE EXPORTACAO DE CAFE"
						{ "9" , STR0009 }}  // "EMBARQUE DE EXPORTACAO DE ACUCAR"                     

	For nInd := 1 To Len( aOrigem )
		(cAlias)->( dbAppend() )

		(cAlias)->HGP_NATEXP := aOrigem[nInd][1]
		(cAlias)->HGP_CODIGO := aOrigem[nInd][1]
		(cAlias)->HGP_DESC   := aOrigem[nInd][2]
	Next
Return