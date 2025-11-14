#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAssuntoJuridico
Função de acesso direto ao método de processamento do extrator.
	
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//-------------------------------------------------------------------
Function BIXAssuntoJuridico( aParam )
	BIXAssuntoJuridico():BIXAssuntoJuridico( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAssuntoJuridico
Representação do extrator.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//-------------------------------------------------------------------
Class BIXAssuntoJuridico from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXAssuntoJuridico() CONSTRUCTOR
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
Method New() class BIXAssuntoJuridico
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAssuntoJuridico
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXAssuntoJuridico
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAssuntoJuridico
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   23/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXAssuntoJuridico 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HYO_ASSUNT" , "C", 32, 0, FK, "NYB"} )
	aAdd( aFields, {"HYO_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HYO_DESC"   , "C", 50, 0} )
	
	aAdd( aIndexes, {"HYO_ASSUNT"} )
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAssuntoJuridico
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
method BIXAssuntoJuridico(aParam) class BIXAssuntoJuridico
	Self:BIXProcess( aParam, Nil, "HYO" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAssuntoJuridico
	NYB->( DBSetOrder(1) )
	
	While ( NYB->( !EoF() ) .And. NYB->NYB_FILIAL == xFilial( "NYB" ) )
		(cAlias)->( dbAppend() )

		(cAlias)->NYB_COD    := NYB->NYB_COD
		(cAlias)->HYO_CODIGO := NYB->NYB_COD
		(cAlias)->HYO_DESC   := NYB->NYB_DESC

		NYB->( dbSkip() )
	EndDo
return
