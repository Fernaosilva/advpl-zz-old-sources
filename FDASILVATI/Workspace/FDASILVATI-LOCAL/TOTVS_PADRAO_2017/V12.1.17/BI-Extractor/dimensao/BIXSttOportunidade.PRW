#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttOportunidade
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXSttOportunidade( aParam )
	BIXSttOportunidade():BIXSttOportunidade( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttOportunidade
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXSttOportunidade from BIXProcess    
	Method New() CONSTRUCTOR
	Method BIXSttOportunidade() CONSTRUCTOR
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
Method New() class BIXSttOportunidade
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttOportunidade
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSttOportunidade
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttOportunidade
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSttOportunidade 
    Local aFields   := {}  
    Local aIndexes 	:= {}        
	
	aAdd( aFields, {"HSG_STTOPO"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HSG_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HSG_DESC"   	, "C", 10, 0} )
	
	aAdd( aIndexes, {"HSG_STTOPO"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttOportunidade
Visualiza as informações pelo status em que se encontra a oportunidade 
de venda. Ex: aberta, suspensa, ganha, etc.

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
method BIXSttOportunidade(aParam) class BIXSttOportunidade
	Self:BIXProcess( aParam, Nil, "HSG" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSttOportunidade
	Local aStatus 	:= {}  
	Local nStatus 	:= 1      

	SX3->( DBSetOrder( 2 ) )        
	
	If ( SX3->( DBSeek( "AD1_STATUS" ) ) )  
		aStatus := aBIToken( X3CBox(), ";" )
	EndIf

	For nStatus := 1 To Len( aStatus )
		(cAlias)->( dbAppend() )  
		
		(cAlias)->HSG_STTOPO 	:= aBIToken( aStatus[nStatus], "=", .F. )[1]
		(cAlias)->HSG_CODIGO 	:= aBIToken( aStatus[nStatus], "=", .F. )[1]
		(cAlias)->HSG_DESC 		:= aBIToken( aStatus[nStatus], "=", .F. )[2]
	Next		
return