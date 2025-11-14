#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPedidosJuridico
Função de acesso direto ao método de processamento do extrator.
	
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//-------------------------------------------------------------------
Function BIXPedidosJuridico( aParam )
	BIXPedidosJuridico():BIXPedidosJuridico( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPedidosJuridico
Representação do extrator.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//-------------------------------------------------------------------
Class BIXPedidosJuridico from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXPedidosJuridico() CONSTRUCTOR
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
Method New() class BIXPedidosJuridico
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPedidosJuridico
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXPedidosJuridico
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPedidosJuridico
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXPedidosJuridico 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HYL_PEDJUR" , "C", 32, 0, FK, "NSP"} )
	aAdd( aFields, {"HYL_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HYL_DESC"   , "C",100, 0} )
	aAdd( aFields, {"HYL_TIPO"   , "C", 15, 0} )
	
	aAdd( aIndexes, {"HYL_PEDJUR"} )
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPedidosJuridico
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
method BIXPedidosJuridico(aParam) class BIXPedidosJuridico
	Self:BIXProcess( aParam, Nil, "HYL" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPedidosJuridico
	NSP->( DBSetOrder(1) )
	
	While ( NSP->( !EoF() ) .And. NSP->NSP_FILIAL == xFilial( "NSP" ) )
		(cAlias)->( dbAppend() )

		(cAlias)->NSP_COD    := NSP->NSP_COD
		(cAlias)->HYL_CODIGO := NSP->NSP_COD
		(cAlias)->HYL_DESC   := NSP->NSP_DESC
		(cAlias)->HYL_TIPO   := NSP->NSP_TIPO

		NSP->( dbSkip() )
	EndDo
return