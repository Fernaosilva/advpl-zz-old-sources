#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpTransporte
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXTpTransporte( aParam )
	BIXTpTransporte():BIXTpTransporte( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpTransporte
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXTpTransporte from BIXProcess  
	Method New() CONSTRUCTOR
	Method BIXTpTransporte() CONSTRUCTOR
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
Method New() class BIXTpTransporte
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpTransporte
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpTransporte
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpTransporte
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpTransporte 
    Local aFields   := {}  
    Local aIndexes := {}  
	
	aAdd( aFields, {"HHX_TIPTRA"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HHX_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HHX_DESC"   	, "C", 40, 0} )
	
	aAdd( aIndexes, {"HHX_TIPTRA"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpTransporte
Visualiza as informações por tipo de transporte. O tipo de transporte 
refere-se ao tipo de serviço prestado pela transportado para entrega 
da mercadoria ao cliente.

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
method BIXTpTransporte(aParam) class BIXTpTransporte
	Self:BIXProcess( aParam, Nil, "HHX" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpTransporte
	Local aTipo := TMSValField( "TIPTRA", .F., .F., .F., .T., .F., .T. )
	Local nTipo	:= 1				    
	
	For nTipo := 1 To Len( aTipo )
 		(cAlias)->( dbAppend() )

		(cAlias)->HHX_TIPTRA 	:= aTipo[nTipo][1]
		(cAlias)->HHX_CODIGO 	:= aTipo[nTipo][1]
		(cAlias)->HHX_DESC 		:= aTipo[nTipo][2]	
	Next nTipo 		
return