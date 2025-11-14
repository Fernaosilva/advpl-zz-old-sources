#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXSTTPROPCOMERCIAL.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPropComercial
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXSttPropComercial( aParam )
	BIXSttPropComercial():BIXSttPropComercial( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPropComercial
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXSttPropComercial from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXSttPropComercial() CONSTRUCTOR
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
Method New() class BIXSttPropComercial
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPropComercial
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSttPropComercial
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPropComercial
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSttPropComercial 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HSI_STTPRO"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HSI_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HSI_DESC"    	, "C", 12, 0} ) 
	
	aAdd( aIndexes, {"HSI_STTPRO"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPropComercial
Visualiza as informações pelo status em que se encontra a proposta 
comercial vinculada a oportunidade de venda. Ex: Aberta, fechada, Cancelada, etc.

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
method BIXSttPropComercial(aParam) class BIXSttPropComercial
	Self:BIXProcess( aParam, Nil, "HSI" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSttPropComercial
	Local aStatus 	:= {} 
	Local nStatus	:= 1
	
	aAdd( aStatus, {"A", STR0001 } )  //"Aberta"
	aAdd( aStatus, {"B", STR0002 } )  //"Fechada"	
	aAdd( aStatus, {"C", STR0003 } )  //"Cancelada"
	aAdd( aStatus, {"D", STR0004 } )  //"Não Aprovada"
	aAdd( aStatus, {"E", STR0005 } )  //"Aprovada"
	aAdd( aStatus, {"F", STR0006 } )  //"Bloqueada"					    
	
	For nStatus := 1 To Len( aStatus )
 		(cAlias)->( dbAppend() )

		(cAlias)->HSI_STTPRO 	:= aStatus[nStatus][1]
		(cAlias)->HSI_CODIGO 	:= aStatus[nStatus][1]
		(cAlias)->HSI_DESC 		:= aStatus[nStatus][2]	
	Next nTipo 	
return