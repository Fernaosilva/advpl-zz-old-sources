#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaPosto
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXAreaPosto( aParam )
	BIXAreaPosto():BIXAreaPosto( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaPosto
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXAreaPosto from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXAreaPosto() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
   
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXAreaPosto
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaPosto
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXAreaPosto
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaPosto
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXAreaPosto 
    Local aFields   := {}  
    Local aIndexes := {}  
             
	aAdd( aFields, {"HOK_AREA"   	, "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HOK_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HOK_DESC"    	, "C", 55, 0} )
	
	aAdd( aIndexes, {"HOK_AREA"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAreaPosto
Visualiza as informações pelo código e descrição da área. Área é a região 
em que o posto está localizado. Esta área pode ser configurada de acordo 
com a necessidade do cliente, delimitando zonas ou regiões que melhor 
caracterizam determinados locais de atendimento. 
Exemplo: Área 1 - Zona Norte, Área 2 - Grande ABC, etc.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAreaPosto(aParam) class BIXAreaPosto
	Self:BIXProcess( aParam, Nil, "HOK" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAreaPosto
	Local cTable := "A2"
	
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial( "SX5" ) + cTable ) ) )
		While ( SX5->( !EoF() ) .And. SX5->X5_FILIAL == xFilial( "SX5" ) .And. SX5->X5_TABELA == cTable )
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HOK_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HOK_DESC		:= X5Descri()

			SX5->( dbSkip() )
		EndDo
	EndIf
return

