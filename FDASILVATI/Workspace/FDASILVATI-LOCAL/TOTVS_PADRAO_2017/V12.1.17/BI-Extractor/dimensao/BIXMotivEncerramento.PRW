#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivEncerramento
Função de acesso direto ao método de processamento do extrator.
	
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//-------------------------------------------------------------------
Function BIXMotivEncerramento( aParam )
	BIXMotivEncerramento():BIXMotivEncerramento( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivEncerramento
Representação do extrator.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//-------------------------------------------------------------------
Class BIXMotivEncerramento from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXMotivEncerramento() CONSTRUCTOR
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
Method New() class BIXMotivEncerramento
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivEncerramento
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXMotivEncerramento
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivEncerramento
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXMotivEncerramento 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HYK_MOTIVO" , "C", 32, 0, FK, "NQI"} )
	aAdd( aFields, {"HYK_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HYK_DESC"   , "C", 80, 0} )
	
	aAdd( aIndexes, {"HYK_MOTIVO"} )
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotivEncerramento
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
@since   23/05/2016  
/*/
//-------------------------------------------------------------------
method BIXMotivEncerramento(aParam) class BIXMotivEncerramento
	Self:BIXProcess( aParam, Nil, "HYK" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array,Estrutura da tabela origem.     

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMotivEncerramento
	NQI->( DBSetOrder(1) )
	
	While ( NQI->( !EoF() ) .And. NQI->NQI_FILIAL == xFilial( "NQI" ) )
		(cAlias)->( dbAppend() )

		(cAlias)->NQI_COD    := NQI->NQI_COD
		(cAlias)->HYK_CODIGO := NQI->NQI_COD
		(cAlias)->HYK_DESC   := NQI->NQI_DESC

		NQI->( dbSkip() )
	EndDo
return