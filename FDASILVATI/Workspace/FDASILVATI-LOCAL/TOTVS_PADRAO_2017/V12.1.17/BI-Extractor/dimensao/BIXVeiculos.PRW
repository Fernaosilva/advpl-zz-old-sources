#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVeiculos
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXVeiculos( aParam )
	BIXVeiculos():BIXVeiculos( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVeiculos
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXVeiculos from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXVeiculos() CONSTRUCTOR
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
Method New() class BIXVeiculos
Return Self 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVeiculos
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXVeiculos
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVeiculos
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXVeiculos 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HHZ_VEICLO"   	, "C", 32, 0, FK, "DA3"} )
	aAdd( aFields, {"HHZ_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HHZ_DESC"   	, "C", 30, 0} )
	
	aAdd( aIndexes, {"HHZ_VEICLO"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVeiculos
Visualiza as informações por veículo de transporte. O veículo é o 
transporte utilizado pela transportadora para a entrega da mercadoria.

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
method BIXVeiculos(aParam) class BIXVeiculos
	Self:BIXProcess( aParam, Nil, "HHZ" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXVeiculos
	DA3->( DBSetOrder( 1 ) ) 
	
	If ( DA3->( DBSeek( xFilial( "DA3" ) ) ) )
		While ( DA3->( ! EoF() ) .And. DA3->DA3_FILIAL == xFilial( "DA3" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->DA3_COD 		:= DA3->DA3_COD
			(cAlias)->HHZ_CODIGO 	:= DA3->DA3_COD   
			(cAlias)->HHZ_DESC    	:= DA3->DA3_DESC
			
			DA3->( DBSkip() )
		EndDo
	EndIf	
return