#INCLUDE "BIXDEFS.CH"      
#INCLUDE "BIXSTTPOSTO.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPosto
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Function BIXSttPosto( aParam )
	BIXSttPosto():BIXSttPosto( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPosto
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Class BIXSttPosto from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXSttPosto() CONSTRUCTOR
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
Method New() class BIXSttPosto
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPosto
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXSttPosto
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPosto
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXSttPosto 
    Local aFields   := {}  
    Local aIndexes 	:= {}  

	aAdd( aFields, {"HOO_STTPOS"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HOO_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HOO_DESC"    	, "C", 30, 0} ) 
	
	aAdd( aIndexes, {"HOO_STTPOS"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSttPosto
Visualiza as informações pelo código e descrição do status do posto. 
Status do posto classifica o posto quanto ao atendimento dos serviços 
contratados. Exemplo: Posto Coberto, Posto Descoberto, Posto Excedido, etc.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014  
/*/
//-------------------------------------------------------------------
method BIXSttPosto(aParam) class BIXSttPosto
	Self:BIXProcess( aParam, Nil, "HOO" )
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
@since   27/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXSttPosto
	Local aStatus 	:= {} 
	Local nStatus	:= 1				    
	
	aAdd( aStatus, { "01", STR0001 } ) //"Posto Coberto"      
	aAdd( aStatus, { "02", STR0002 } ) //"Posto Descoberto"   
	aAdd( aStatus, { "03", STR0003 } ) //"Posto Excedido"
	aAdd( aStatus, { "04", STR0004 } ) //"Dia de Serviço não Contratado"                        
	
	For nStatus := 1 To Len( aStatus )
 		(cAlias)->( dbAppend() )

		(cAlias)->HOO_STTPOS 	:= aStatus[nStatus][1]
		(cAlias)->HOO_CODIGO 	:= aStatus[nStatus][1]
		(cAlias)->HOO_DESC 		:= aStatus[nStatus][2]	
	Next nTipo 	
return
