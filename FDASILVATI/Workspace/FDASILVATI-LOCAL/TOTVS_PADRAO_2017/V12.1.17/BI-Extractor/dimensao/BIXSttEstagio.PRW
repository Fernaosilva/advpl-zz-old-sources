#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXSTTESTAGIO.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttEstagio
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXSttEstagio( aParam )
	BIXSttEstagio():BIXSttEstagio( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttEstagio
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXSttEstagio from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXSttEstagio() CONSTRUCTOR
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
Method New() class BIXSttEstagio
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttEstagio
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSttEstagio
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttEstagio
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSttEstagio 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HSJ_STTEST"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HSJ_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HSJ_DESC"    	, "C", 20, 0} ) 
	
	aAdd( aIndexes, {"HSJ_STTEST"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttEstagio
Visualiza as informações pelo status em que se encontra o estágio da 
oportunidade de venda. Ex: Em andamento, em Atraso, etc.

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
method BIXSttEstagio(aParam) class BIXSttEstagio
	Self:BIXProcess( aParam, Nil, "HSJ" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSttEstagio
	Local aStatus 	:= {} 
	Local nStatus	:= 1
	
	aAdd( aStatus, {"1", STR0001 } )  //"Em Andamento"
	aAdd( aStatus, {"2", STR0002 } )  //"Em Atraso"	
	aAdd( aStatus, {"3", STR0003 } )  //"Encerrado sem Atraso"
	aAdd( aStatus, {"4", STR0004 } )  //"Encerrado com Atraso"
				    
	
	For nStatus := 1 To Len( aStatus )
 		(cAlias)->( dbAppend() )

		(cAlias)->HSJ_STTEST 	:= aStatus[nStatus][1]
		(cAlias)->HSJ_CODIGO 	:= aStatus[nStatus][1]
		(cAlias)->HSJ_DESC 		:= aStatus[nStatus][2]	
	Next nTipo 	
return