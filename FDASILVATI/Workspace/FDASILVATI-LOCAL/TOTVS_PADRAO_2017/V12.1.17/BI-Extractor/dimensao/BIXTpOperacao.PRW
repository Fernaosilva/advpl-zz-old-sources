#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXTPOPERACAO.CH"                                                                                                                                                                                                                                               

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOperacao
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXTpOperacao( aParam )
	BIXTpOperacao():BIXTpOperacao( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOperacao
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXTpOperacao from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXTpOperacao() CONSTRUCTOR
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
Method New() class BIXTpOperacao
Return Self       

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOperacao
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpOperacao
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOperacao
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpOperacao 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HO6_TIPOPE"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HO6_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HO6_DESC"    	, "C", 12, 0} )
	
	aAdd( aIndexes, {"HO6_TIPOPE"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpOperacao
Visualiza as informações por tipo de operação. O tipo da operação indica 
se o serviço operacional é do tipo transporte ou carregamento.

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
method BIXTpOperacao(aParam) class BIXTpOperacao
	Self:BIXProcess( aParam, Nil, "HO6" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpOperacao
	Local aOperacao 	:= { {"1", STR0001 }, {"2", STR0002 } }  //"CARREGAMENTO"###"TRANSPORTE"
	Local nOperacao		:= 1				    
	
	For nOperacao := 1 To Len( aOperacao )
 		(cAlias)->( dbAppend() )

		(cAlias)->HO6_TIPOPE 	:= aOperacao[nOperacao][1]
		(cAlias)->HO6_CODIGO 	:= aOperacao[nOperacao][1]
		(cAlias)->HO6_DESC 		:= aOperacao[nOperacao][2]	
	Next nTipo 	
return