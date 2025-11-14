#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreasJuridico
Função de acesso direto ao método de processamento do extrator.
	
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//-------------------------------------------------------------------
Function BIXAreasJuridico( aParam )
	BIXAreasJuridico():BIXAreasJuridico( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreasJuridico
Representação do extrator.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//-------------------------------------------------------------------
Class BIXAreasJuridico from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXAreasJuridico() CONSTRUCTOR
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
Method New() class BIXAreasJuridico
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreasJuridico
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX, Identifica se a tabela é criada via código. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXAreasJuridico
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreasJuridico
Define a estrutura da tabela destino.  
           
@Return aStruct, Estrutura de campos e índices da tabela. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXAreasJuridico 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HYJ_AREAJU" , "C", 32, 0, FK, "NRB"} )
	aAdd( aFields, {"HYJ_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HYJ_DESC"   , "C", 50, 0} )
	
	aAdd( aIndexes, {"HYJ_AREAJU"} )
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreasJuridico
Visualiza as informações pelo código e descrição da comarca. Área é a região 
em que o posto está localizado. Esta área pode ser configurada de acordo 
com a necessidade do cliente, delimitando zonas ou regiões que melhor 
caracterizam determinados locais de atendimento. 
Exemplo: Área 1 - Zona Norte, Área 2 - Grande ABC, etc.

@param aParam, array, Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016  
/*/
//-------------------------------------------------------------------
method BIXAreasJuridico(aParam) class BIXAreasJuridico
	Self:BIXProcess( aParam, Nil, "HYJ" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAreasJuridico
	NRB->( DBSetOrder(1) )
	
	While ( NRB->( ! EoF() ) .And. NRB->NRB_FILIAL == xFilial( "NRB" ) )
		(cAlias)->( dbAppend() )

		(cAlias)->NRB_COD    := NRB->NRB_COD
		(cAlias)->HYJ_CODIGO := NRB->NRB_COD
		(cAlias)->HYJ_DESC   := NRB->NRB_DESC

		NRB->( dbSkip() )
	EndDo
return
