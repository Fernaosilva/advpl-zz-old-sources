#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUniComercial
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXUniComercial( aParam )
	BIXUniComercial():BIXUniComercial( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUniComercial
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXUniComercial from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXUniComercial() CONSTRUCTOR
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
Method New() class BIXUniComercial
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUniComercial
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXUniComercial
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUniComercial
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXUniComercial 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HSP_UNICOM"   	, "C", 32, 0, FK, "ADK"} ) 
	aAdd( aFields, {"HSP_CODIGO"   	, "C", 10, 0} )	
	aAdd( aFields, {"HSP_NOME"   	, "C", 40, 0} )

	aAdd( aIndexes, {"HSP_UNICOM"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUniComercial
Visualiza as informações por código ou descrição da unidade comercial. 
A unidade comercial permite o controle das unidades de negócio de uma 
organização ou empresa, como: filiais, franquias e revendas.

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
method BIXUniComercial(aParam) class BIXUniComercial
	Self:BIXProcess( aParam, Nil, "HSP" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXUniComercial
	ADK->( DBSetOrder( 1 ) ) 
	
	If ( ADK->( DBSeek( xFilial( "ADK" ) ) ) )
		While ( ADK->( ! EoF() ) .And. ADK->ADK_FILIAL == xFilial( "ADK" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->ADK_COD		:= ADK->ADK_COD 
			(cAlias)->HSP_CODIGO	:= ADK->ADK_COD
			(cAlias)->HSP_NOME    	:= ADK->ADK_NOME
						
			ADK->( DBSkip() )
		EndDo
	EndIf	
return