#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXTPCARTEIRA.CH"                                                                                                                                                                                                                                               

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpCarteira
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   08/04/2016
/*/
//-------------------------------------------------------------------
Function BIXTpCarteira( aParameter )
	BIXTpCarteira():BIXTpCarteira( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpCarteira
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016
/*/
//-------------------------------------------------------------------
Class BIXTpCarteira from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXTpCarteira() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass    

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@version P12
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXTpCarteira
Return Self       

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpCarteira
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpCarteira
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpCarteira
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpCarteira 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HYX_TPCART"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HYX_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HYX_DESC "    	, "C", 20, 0} )
	
	aAdd( aIndexes, {"HYX_TPCART"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpCarteira
Visualiza as informações por tipo de carteira. O tipo da operação indica 
se a carteira é do tipo Previsto ou Realizado.

@param aParameter	Parâmetros para execução do extrator, onde: 
				aParameter[1] -> Empresa
				aParameter[2] -> Filial
				aParameter[3] -> Período Inicial
				aParameter[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   08/04/2016  
/*/
//-------------------------------------------------------------------
Method BIXTpCarteira(aParameter) class BIXTpCarteira
	Self:BIXProcess( aParameter, Nil, "HYX" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Valdiney V GOMES
@version P12 
@since   08/04/2016  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpCarteira
	Local aCarteira 	:= {} 
	Local nCarteira		:= 1				    
	
	aAdd( aCarteira, {"P", STR0001 } ) //"PREVISTO"
	aAdd( aCarteira, {"R", STR0002 } ) //"REALIZADO"	 
	
	For nCarteira := 1 To Len( aCarteira )
 		(cAlias)->( dbAppend() )

		(cAlias)->HYX_TPCART 	:= aCarteira[nCarteira][1]
		(cAlias)->HYX_CODIGO 	:= aCarteira[nCarteira][1]
		(cAlias)->HYX_DESC 		:= aCarteira[nCarteira][2]	
	Next nCarteira 	
Return