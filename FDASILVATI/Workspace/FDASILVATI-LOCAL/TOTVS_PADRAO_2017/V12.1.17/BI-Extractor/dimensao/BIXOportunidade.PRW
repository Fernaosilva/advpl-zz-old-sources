#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOportunidade
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXOportunidade( aParam )
	BIXOportunidade():BIXOportunidade( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOportunidade
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXOportunidade from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXOportunidade() CONSTRUCTOR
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
Method New() class BIXOportunidade
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOportunidade
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXOportunidade
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOportunidade
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXOportunidade 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HSM_OPOVEN"   	, "C", 32, 0, FK, "AD1"} ) 
	aAdd( aFields, {"HSM_CODIGO"   	, "C", 10, 0} )	
	aAdd( aFields, {"HSM_DESC"   	, "C", 30, 0} )
	aAdd( aFields, {"HSM_REVISA"   	, "C", 03, 0} )

	aAdd( aIndexes, {"HSM_CODIGO"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOportunidade
Visualiza as informações por código ou descrição da oportunidade de venda. 
A oportunidade de venda é destinada ao acompanhamento de uma venda potencial, 
visando a geração de receita e que precisa ser monitorada através de um 
processo de venda até sua conclusão.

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
method BIXOportunidade(aParam) class BIXOportunidade
	Self:BIXProcess( aParam, Nil, "HSM" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXOportunidade
	AD1->( DBSetOrder( 1 ) ) 
	
	If ( AD1->( DBSeek( xFilial( "AD1" ) ) ) )
		While ( AD1->( ! EoF() ) .And. AD1->AD1_FILIAL == xFilial( "AD1" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->AD1_NROPOR	:= AD1->AD1_NROPOR  
			(cAlias)->HSM_CODIGO	:= AD1->AD1_NROPOR  
			(cAlias)->HSM_DESC 		:= AD1->AD1_DESCRI  
			(cAlias)->HSM_REVISA    := AD1->AD1_REVISA 
			
			AD1->( DBSkip() )
		EndDo
	EndIf	
return