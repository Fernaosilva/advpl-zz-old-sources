#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrognostico
Função de acesso direto ao método de processamento do extrator.
	
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016
/*/
//-------------------------------------------------------------------
Function BIXPrognostico( aParam )
	BIXPrognostico():BIXPrognostico( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrognostico
Representação do extrator.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016
/*/
//-------------------------------------------------------------------
Class BIXPrognostico from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXPrognostico() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
   
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Jorge Luis Branco Martins Junior
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXPrognostico
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrognostico
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXPrognostico
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrognostico
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXPrognostico 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HYI_PROGNO" , "C", 32, 0, FK, "NQ7"} )
	aAdd( aFields, {"HYI_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HYI_DESC"   , "C", 50, 0} )
	aAdd( aFields, {"HYI_PORCEN" , "N",  4, 0} )
	aAdd( aFields, {"HYI_TIPO"   , "C", 10, 0} )
	
	aAdd( aIndexes, {"HYI_PROGNO"} )
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrognostico
Visualiza as informações pelo código e descrição da comarca. Área é a região 
em que o posto está localizado. Esta área pode ser configurada de acordo 
com a necessidade do cliente, delimitando zonas ou regiões que melhor 
caracterizam determinados locais de atendimento. 
Exemplo: Área 1 - Zona Norte, Área 2 - Grande ABC, etc.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016  
/*/
//-------------------------------------------------------------------
method BIXPrognostico(aParam) class BIXPrognostico
	Self:BIXProcess( aParam, Nil, "HYI" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array,Estrutura da tabela origem.    
a
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPrognostico
	NQ7->( DBSetOrder(1) )
	
	While ( NQ7->( ! EoF() ) .And. NQ7->NQ7_FILIAL == xFilial( "NQ7" ) )
		(cAlias)->( dbAppend() )

		(cAlias)->NQ7_COD    := NQ7->NQ7_COD
		(cAlias)->HYI_CODIGO := NQ7->NQ7_COD
		(cAlias)->HYI_DESC   := NQ7->NQ7_DESC
		(cAlias)->HYI_PORCEN := NQ7->NQ7_PORCEN
		(cAlias)->HYI_TIPO   := NQ7->NQ7_TIPO

		NQ7->( dbSkip() )
	EndDo
return