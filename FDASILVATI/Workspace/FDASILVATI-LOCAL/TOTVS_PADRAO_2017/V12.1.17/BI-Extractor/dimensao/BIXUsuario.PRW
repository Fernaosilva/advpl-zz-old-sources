#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUsuario
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXUsuario( aParam )
	BIXUsuario():BIXUsuario( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUsuario
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXUsuario from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXUsuario() CONSTRUCTOR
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
Method New() class BIXUsuario
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUsuario
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXUsuario
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUsuario
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXUsuario 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HSQ_USUARI"   	, "C", 32, 0, FK, "AO3"} ) 
	aAdd( aFields, {"HSQ_CODIGO"   	, "C", 10, 0} )	
	aAdd( aFields, {"HSQ_NOME"   	, "C", 50, 0} )

	aAdd( aIndexes, {"HSQ_USUARI"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUsuario
Visualiza as informações por código ou nome do usuário do CRM.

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
method BIXUsuario(aParam) class BIXUsuario
	Self:BIXProcess( aParam, Nil, "HSQ" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXUsuario
	AO3->( DBSetOrder( 1 ) ) 
	
	If ( AO3->( DBSeek( xFilial( "AO3" ) ) ) )
		While ( AO3->( ! EoF() ) .And. AO3->AO3_FILIAL == xFilial( "AO3" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->AO3_CODUSR	:= AO3->AO3_CODUSR
			(cAlias)->HSQ_CODIGO	:= AO3->AO3_CODUSR
			(cAlias)->HSQ_NOME    	:= UsrFullName( AO3->AO3_CODUSR )
						
			AO3->( DBSkip() )
		EndDo
	EndIf	
return