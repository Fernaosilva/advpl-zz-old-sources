#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpContrato
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXTpContrato( aParam )
	BIXTpContrato():BIXTpContrato( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpContrato
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXTpContrato from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTpContrato() CONSTRUCTOR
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
Method New() class BIXTpContrato
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpContrato
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTpContrato
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpContrato
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTpContrato 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HON_TPCONT"   	, "C", 32, 0, FK, "CN1"} )
	aAdd( aFields, {"HON_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HON_DESC"   	, "C", 30, 0} )

	aAdd( aIndexes, {"HON_TPCONT"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpContrato
Visualiza as informações pelo código e descrição do tipo de contrato. 
Tipo de contrato atribui diversas características padronizadas para os 
contratos de trabalho, de acordo com o ramo das empresas. 
Exemplo: Terceirização, locação de equipamentos, etc.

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
method BIXTpContrato(aParam) class BIXTpContrato
	Self:BIXProcess( aParam, Nil, "HON" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTpContrato
	CN1->( DBSetOrder( 1 ) ) 
	
	If ( CN1->( DBSeek( xFilial( "CN1" ) ) ) )
		While ( CN1->( ! EoF() ) .And. CN1->CN1_FILIAL == xFilial( "CN1" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->CN1_CODIGO	:= CN1->CN1_CODIGO
			(cAlias)->HON_CODIGO	:= CN1->CN1_CODIGO  
			(cAlias)->HON_DESC    	:= CN1->CN1_DESCRI
			
			CN1->( DBSkip() )
		EndDo
	EndIf	
return
