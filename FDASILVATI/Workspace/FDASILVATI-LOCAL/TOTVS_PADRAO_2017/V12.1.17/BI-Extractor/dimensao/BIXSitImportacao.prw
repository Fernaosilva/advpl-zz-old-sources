#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXSITIMPORTACAO.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitImportacao
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
function BIXSitImportacao(aParameter)
	BIXSitImportacao():BIXSitImportacao(aParameter)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitImportacao
Visualiza as informações pela situação do processo de importação. 
Exemplo: Embarcado Parcial, Não Embarcado, Encerrado.

@author  BI TEAM
@version P12 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
Class BIXSitImportacao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXSitImportacao() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//-------------------------------------------------------------------  
Method New() class BIXSitImportacao
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitImportacao
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSitImportacao
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Tamara Clemente
@version P12 
@since   05/12/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSitImportacao 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HQM_SITIMP" , "C", 32, 0, UK} )
	aAdd( aFields, {"HQM_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HQM_DESC"   , "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HQM_SITIMP"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSitImportacao
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 
@author  BI TEAM
@version P12 
@since   17/11/2010
/*/
//-------------------------------------------------------------------
method BIXSitImportacao(aParameter) class BIXSitImportacao   
	::BIXProcess(aParameter, , "HQM")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSitImportacao
	Local nInd := 0
	Local aSituacao := {	{ "01" , STR0001 } ,; // "AGUARDANDO EMBARQUE"
						   	{ "02" , STR0002 } ,; // "AGUARDANDO ATRACAÇÃO"
						 	{ "03" , STR0003 } ,; // "AGUARDANDO DESEMBARAÇO"
						 	{ "04" , STR0004 } ,; // "AGUARDANDO ENTREGA"
						 	{ "05" , STR0005 } ,; // "ENTREGUE"
						 	{ "06" , STR0006 } }  // "ENCERRADO"       
						 	       
	for nInd := 1 to len( aSituacao )
		(cAlias)->( dbAppend() )

		(cAlias)->HQM_SITIMP := aSituacao[nInd][1]
		(cAlias)->HQM_CODIGO := aSituacao[nInd][1]
		(cAlias)->HQM_DESC   := aSituacao[nInd][2]
	next
	
return