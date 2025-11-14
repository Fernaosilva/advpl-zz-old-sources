#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpPendencia
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXTpPendencia( aParam )
	BIXTpPendencia():BIXTpPendencia( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpPendencia
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXTpPendencia from BIXProcess    
	Method New() CONSTRUCTOR
	Method BIXTpPendencia() CONSTRUCTOR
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
Method New() class BIXTpPendencia
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpPendencia
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpPendencia
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpPendencia
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpPendencia 
    Local aFields   := {}  
    Local aIndexes 	:= {}        
	
	aAdd( aFields, {"HHY_TIPPEN"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HHY_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HHY_DESC"   	, "C", 20, 0} )
	
	aAdd( aIndexes, {"HHY_TIPPEN"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpPendencia
Visualiza as informações por tipo de pendência gerada durante o processo 
de entrega da mercadoria. O tipo da pendência é o detalhe da ocorrência 
de viagem, quando esta gera alguma pendência no processo.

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
method BIXTpPendencia(aParam) class BIXTpPendencia
	Self:BIXProcess( aParam, Nil, "HHY" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpPendencia
	Local aTipo := TMSValField( "TIPPND", .F., .F., .F., .T., .F., .T. )
	Local nTipo	:= 1				    
	
	For nTipo := 1 To Len( aTipo )
 		(cAlias)->( dbAppend() )

		(cAlias)->HHY_TIPPEN 	:= aTipo[nTipo][1]
		(cAlias)->HHY_CODIGO 	:= aTipo[nTipo][1]
		(cAlias)->HHY_DESC 		:= aTipo[nTipo][2]	
	Next nTipo 		
return