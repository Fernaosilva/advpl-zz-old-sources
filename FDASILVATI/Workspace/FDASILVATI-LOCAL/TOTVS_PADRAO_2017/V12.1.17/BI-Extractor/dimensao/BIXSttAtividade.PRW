#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttAtividade
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXSttAtividade( aParam )
	BIXSttAtividade():BIXSttAtividade( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttAtividade
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXSttAtividade from BIXProcess    
	Method New() CONSTRUCTOR
	Method BIXSttAtividade() CONSTRUCTOR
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
Method New() class BIXSttAtividade
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttAtividade
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSttAtividade
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttAtividade
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSttAtividade 
    Local aFields   := {}  
    Local aIndexes 	:= {}        
	
	aAdd( aFields, {"HSK_STTATV"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HSK_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HSK_DESC"   	, "C", 20, 0} )
	
	aAdd( aIndexes, {"HSK_STTATV"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttAtividade
Visualiza as informações pelo status em que se encontra a atividade.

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
method BIXSttAtividade(aParam) class BIXSttAtividade
	Self:BIXProcess( aParam, Nil, "HSK" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSttAtividade
	Local aStatus  	:= {} 
	Local nStatus   	:= 1	       

	SX3->( DBSetOrder( 2 ) )        
	
	If ( SX3->( DBSeek( "AOF_STATUS" ) ) )  
		aStatus  := aBIToken( X3CBox(), ";" )
	EndIf

	For nStatus  := 1 To Len( aStatus  )
		(cAlias)->( dbAppend() ) 
		
		(cAlias)->HSK_STTATV 	:= aBIToken( aStatus[nStatus], "=", .F. )[1]
		(cAlias)->HSK_CODIGO 	:= aBIToken( aStatus[nStatus], "=", .F. )[1]
		(cAlias)->HSK_DESC 		:= aBIToken( aStatus[nStatus], "=", .F. )[2]
	Next		
return