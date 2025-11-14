#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXSTATUSENTREGA.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusEntrega
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXStatusEntrega( aParam )
	BIXStatusEntrega():BIXStatusEntrega( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusEntrega
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXStatusEntrega from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXStatusEntrega() CONSTRUCTOR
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
Method New() class BIXStatusEntrega
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusEntrega
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXStatusEntrega
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusEntrega
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXStatusEntrega 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HOA_STAENT"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HOA_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HOA_DESC"    	, "C", 20, 0} ) 
	
	aAdd( aIndexes, {"HOA_STAENT"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXStatusEntrega
Visualiza as Informações pelo status de entrega. O status de entrega 
caracteriza a condição da entrega como entrega dentro do prazo ou 
entrega fora do prazo.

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
method BIXStatusEntrega(aParam) class BIXStatusEntrega
	Self:BIXProcess( aParam, Nil, "HOA" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXStatusEntrega
	Local aOperacao 	:= { {"1", STR0001 }, {"2", STR0002 } } //"DENTRO DO PRAZO"###"FORA DO PRAZO"
	Local nOperacao		:= 1				    
	
	For nOperacao := 1 To Len( aOperacao )
 		(cAlias)->( dbAppend() )

		(cAlias)->HOA_STAENT 	:= aOperacao[nOperacao][1]
		(cAlias)->HOA_CODIGO 	:= aOperacao[nOperacao][1]
		(cAlias)->HOA_DESC 		:= aOperacao[nOperacao][2]	
	Next nTipo 	
return