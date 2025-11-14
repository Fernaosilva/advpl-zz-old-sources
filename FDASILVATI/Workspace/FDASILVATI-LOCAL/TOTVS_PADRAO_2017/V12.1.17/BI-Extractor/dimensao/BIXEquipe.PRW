#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEquipe
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXEquipe( aParam )
	BIXEquipe():BIXEquipe( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEquipe
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXEquipe from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEquipe() CONSTRUCTOR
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
Method New() class BIXEquipe
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEquipe
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXEquipe
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEquipe
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXEquipe 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HSO_EQUVEN"   	, "C", 32, 0, FK, "ACA"} ) 
	aAdd( aFields, {"HSO_CODIGO"   	, "C", 10, 0} )	
	aAdd( aFields, {"HSO_DESC"   	, "C", 30, 0} )

	aAdd( aIndexes, {"HSO_EQUVEN"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEquipe
Visualiza as informações por código ou descrição da equipe de venda. 
Equipe de venda é um grupo de vendedores ou representantes destinados 
à realização de vendas.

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
method BIXEquipe(aParam) class BIXEquipe
	Self:BIXProcess( aParam, Nil, "HSO" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEquipe
	ACA->( DBSetOrder( 1 ) ) 
	
	If ( ACA->( DBSeek( xFilial( "ACA" ) ) ) )
		While ( ACA->( ! EoF() ) .And. ACA->ACA_FILIAL == xFilial( "ACA" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->ACA_GRPREP 	:= ACA->ACA_GRPREP  
			(cAlias)->HSO_CODIGO	:= ACA->ACA_GRPREP
			(cAlias)->HSO_DESC    	:= ACA->ACA_DESCRI
						
			ACA->( DBSkip() )
		EndDo
	EndIf	
return