#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXORIGLCTO.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigLcto
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//-------------------------------------------------------------------
Function BIXOrigLcto( aParam )
	BIXOrigLcto():BIXOrigLcto( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigLcto
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//-------------------------------------------------------------------
Class BIXOrigLcto from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXOrigLcto() CONSTRUCTOR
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
Method New() class BIXOrigLcto
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigLcto
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXOrigLcto
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigLcto
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   10/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXOrigLcto 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HS7_ORILAN"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HS7_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HS7_DESC"    	, "C", 15, 0} ) 
	
	aAdd( aIndexes, {"HS7_ORILAN"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrigLcto
Visualiza as informações pela origem do lançamento. A origem do lançamento 
determina se ele é proveniente do módulo de faturamento ou do varejo.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
method BIXOrigLcto(aParam) class BIXOrigLcto
	Self:BIXProcess( aParam, Nil, "HS7" )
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
@since   10/04/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOrigLcto
	Local aOrigem 	:= {}
	Local nOrigem	:= 1  
	
	aAdd( aOrigem, {"LF", STR0001} ) //"Livro Fiscal"			    
	aAdd( aOrigem, {"VD", STR0002} ) //"Venda Direta"
	aAdd( aOrigem, {"LO", STR0003} ) //"Loja"
			
	For nOrigem := 1 To Len( aOrigem )
 		(cAlias)->( dbAppend() )

		(cAlias)->HS7_ORILAN 	:= aOrigem[nOrigem][1]
		(cAlias)->HS7_CODIGO 	:= aOrigem[nOrigem][1]
		(cAlias)->HS7_DESC 		:= aOrigem[nOrigem][2]	
	Next nTipo 	
return