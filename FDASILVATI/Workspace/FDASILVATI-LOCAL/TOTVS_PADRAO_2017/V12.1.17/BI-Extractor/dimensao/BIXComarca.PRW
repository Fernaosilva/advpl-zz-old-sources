#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComarca
Função de acesso direto ao método de processamento do extrator.
	
@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016
/*/
//-------------------------------------------------------------------
Function BIXComarca( aParam )
	BIXComarca():BIXComarca( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComarca
Representação do extrator.

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016
/*/
//-------------------------------------------------------------------
Class BIXComarca from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXComarca() CONSTRUCTOR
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
Method New() class BIXComarca
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComarca
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXComarca
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComarca
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Jorge Luis Branco Martins Junior
@version P12 
@since   19/05/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXComarca 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HYH_COMARC" , "C", 32, 0, FK, "NQ6"} )
	aAdd( aFields, {"HYH_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HYH_UF"     , "C",  2, 0} )
	aAdd( aFields, {"HYH_DESC"   , "C", 50, 0} )
	
	aAdd( aIndexes, {"HYH_COMARC"} )
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXComarca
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
method BIXComarca(aParam) class BIXComarca
	Self:BIXProcess( aParam, Nil, "HYH" )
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
@since   19/05/2016  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXComarca
	NQ6->( DBSetOrder(1) )
	
	While ( NQ6->( ! EoF() ) .And. NQ6->NQ6_FILIAL == xFilial( "NQ6" ) )
		(cAlias)->( dbAppend() )

		(cAlias)->NQ6_COD    := NQ6->NQ6_COD
		(cAlias)->HYH_CODIGO := NQ6->NQ6_COD
		(cAlias)->HYH_UF     := NQ6->NQ6_UF
		(cAlias)->HYH_DESC   := NQ6->NQ6_DESC

		NQ6->( dbSkip() )
	EndDo
return