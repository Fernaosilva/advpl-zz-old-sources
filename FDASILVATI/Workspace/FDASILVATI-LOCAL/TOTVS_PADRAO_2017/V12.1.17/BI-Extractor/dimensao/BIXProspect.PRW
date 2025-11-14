#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProspect
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXProspect( aParam )
	BIXProspect():BIXProspect( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProspect
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXProspect from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXProspect() CONSTRUCTOR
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
Method New() class BIXProspect
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProspect
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXProspect
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProspect
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXProspect 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HSR_PROSPE"   	, "C", 32, 0, FK, "SUS"} ) 
	aAdd( aFields, {"HSR_CODIGO"   	, "C", 10, 0} )	
	aAdd( aFields, {"HSR_LOJA"   	, "C", 02, 0} )
	aAdd( aFields, {"HSR_RAZAO"   	, "C", 40, 0} )
	aAdd( aFields, {"HSR_NOME"   	, "C", 20, 0} )
	
	aAdd( aIndexes, {"HSR_PROSPE"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProspect
Visualiza as informações por código ou descrição do prospect. 
O prospect é uma conta para ser trabalhada através de uma oportunidade 
de venda afim de gerar um cliente no futuro.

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
method BIXProspect(aParam) class BIXProspect
	Self:BIXProcess( aParam, Nil, "HSR" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXProspect
	SUS->( DBSetOrder( 1 ) ) 
	
	If ( SUS->( DBSeek( xFilial( "SUS" ) ) ) )
		While ( SUS->( ! EoF() ) .And. SUS->US_FILIAL == xFilial( "SUS" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->US_COD 		:= SUS->US_COD  
			(cAlias)->US_LOJA		:= SUS->US_LOJA 
			(cAlias)->HSR_CODIGO	:= SUS->US_COD					
			(cAlias)->HSR_LOJA		:= SUS->US_LOJA
			(cAlias)->HSR_RAZAO    	:= SUS->US_NOME
			(cAlias)->HSR_NOME    	:= SUS->US_NREDUZ
									
			SUS->( DBSkip() )
		EndDo
	EndIf	
return