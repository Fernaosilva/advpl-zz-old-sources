#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProbabilidade
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXProbabilidade( aParam )
	BIXProbabilidade():BIXProbabilidade( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProbabilidade
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXProbabilidade from BIXProcess    
	Method New() CONSTRUCTOR
	Method BIXProbabilidade() CONSTRUCTOR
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
Method New() class BIXProbabilidade
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProbabilidade
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXProbabilidade
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProbabilidade
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXProbabilidade 
    Local aFields   := {}  
    Local aIndexes 	:= {}        
	
	aAdd( aFields, {"HSH_PROBAB"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HSH_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HSH_DESC"   	, "C", 40, 0} )
	
	aAdd( aIndexes, {"HSH_PROBAB"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProbabilidade
Visualiza as informações de acordo com a probabilidade de sucesso de 
finalizar uma oportunidade de venda como ganha.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014  
/*/
//-------------------------------------------------------------------
method BIXProbabilidade(aParam) class BIXProbabilidade
	Self:BIXProcess( aParam, Nil, "HSH" )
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
@since   23/04/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXProbabilidade
	Local aProbabilidade  	:= {} 
	Local nProbabilidade   	:= 1	       

	SX3->( DBSetOrder( 2 ) )        
	
	If ( SX3->( DBSeek( "AD1_FEELIN" ) ) )  
		aProbabilidade  := aBIToken( X3CBox(), ";" )
	EndIf

	For nProbabilidade  := 1 To Len( aProbabilidade  )
		(cAlias)->( dbAppend() ) 
		
		(cAlias)->HSH_PROBAB 	:= aBIToken( aProbabilidade[nProbabilidade], "=", .F. )[1]
		(cAlias)->HSH_CODIGO 	:= aBIToken( aProbabilidade[nProbabilidade], "=", .F. )[1]
		(cAlias)->HSH_DESC 		:= aBIToken( aProbabilidade[nProbabilidade], "=", .F. )[2]
	Next		
return