#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProVenda
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Function BIXProVenda( aParam )
	BIXProVenda():BIXProVenda( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProVenda
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//-------------------------------------------------------------------
Class BIXProVenda from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXProVenda() CONSTRUCTOR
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
Method New() class BIXProVenda
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProVenda
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXProVenda
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProVenda
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   23/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXProVenda 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HSN_PROVEN"   	, "C", 32, 0, FK, "AC2"} ) 
	aAdd( aFields, {"HSN_CODIGO"   	, "C", 10, 0} )	
	aAdd( aFields, {"HSN_DESC"   	, "C", 30, 0} )
	aAdd( aFields, {"HSN_CODEST"   	, "C", 10, 0} )
	aAdd( aFields, {"HSN_DESEST"   	, "C", 30, 0} )

	aAdd( aIndexes, {"HSN_PROVEN"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProVenda
Visualiza as informações por código ou descrição do processo de venda. 
O processo de venda determina o processo para realizar uma venda de 
determinada organização, contendo etapas sequenciais que determinam 
os passos para completar a venda.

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
method BIXProVenda(aParam) class BIXProVenda
	Self:BIXProcess( aParam, Nil, "HSN" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXProVenda
	AC2->( DBSetOrder( 1 ) ) 
	
	If ( AC2->( DBSeek( xFilial( "AC2" ) ) ) )
		While ( AC2->( ! EoF() ) .And. AC2->AC2_FILIAL == xFilial( "AC2" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->AC2_PROVEN 	:= AC2->AC2_PROVEN  
			(cAlias)->AC2_STAGE     := AC2->AC2_STAGE
			(cAlias)->HSN_CODIGO	:= AC2->AC2_PROVEN 
			(cAlias)->HSN_CODEST    := AC2->AC2_STAGE
			(cAlias)->HSN_DESEST    := AC2->AC2_DESCRI    
			
			If ( AC1->( DBSeek( xFilial( "AC1" ) + AC2->AC2_PROVEN ) ) )
				(cAlias)->HSN_DESC 	:= AC1->AC1_DESCRI 
			EndIf 
						
			AC2->( DBSkip() )
		EndDo
	EndIf	
return