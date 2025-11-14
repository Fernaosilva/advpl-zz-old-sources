#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServOperacional
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXServOperacional( aParam )
	BIXServOperacional():BIXServOperacional( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServOperacional
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXServOperacional from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXServOperacional() CONSTRUCTOR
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
Method New() class BIXServOperacional
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServOperacional
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXServOperacional
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServOperacional
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXServOperacional 
    Local aFields   := {}  
    Local aIndexes := {}  
             
	aAdd( aFields, {"HO3_SEROPE"   	, "C", 32, 0, FK, "SX5"} )
	aAdd( aFields, {"HO3_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HO3_DESC"    	, "C", 55, 0} )
	
	aAdd( aIndexes, {"HO3_SEROPE"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXServOperacional
Visualiza as informações pelo serviço operacional. O serviço operacional 
caracteriza a execução de uma ou mais tarefas, como Viagem SP x RJ, 
Viagem SC X AM, etc.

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
method BIXServOperacional(aParam) class BIXServOperacional
	Self:BIXProcess( aParam, Nil, "HO3" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXServOperacional
	Local cTable := "L4"
	
	SX5->( DBSetOrder(1) )
	
	If ( SX5->( DBSeek( xFilial( "SX5" ) + cTable ) ) )
		While ( SX5->( !EoF() ) .And. SX5->X5_FILIAL == xFilial( "SX5" ) .And. SX5->X5_TABELA == cTable )
			(cAlias)->( dbAppend() )
			
			(cAlias)->X5_CHAVE		:= SX5->X5_CHAVE
			(cAlias)->HO3_CODIGO	:= SX5->X5_CHAVE
			(cAlias)->HO3_DESC		:= X5Descri()

			SX5->( dbSkip() )
		EndDo
	EndIf
return