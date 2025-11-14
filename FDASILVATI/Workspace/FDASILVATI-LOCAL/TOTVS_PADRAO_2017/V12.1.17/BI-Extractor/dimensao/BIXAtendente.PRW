#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtendente
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Function BIXAtendente( aParam )
	BIXAtendente():BIXAtendente( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtendente
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Class BIXAtendente from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXAtendente() CONSTRUCTOR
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
Method New() class BIXAtendente
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtendente
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXAtendente
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtendente
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXAtendente 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HOH_ATENDE"   	, "C", 32, 0, FK, "AA1"} )
	aAdd( aFields, {"HOH_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HOH_NOME"   	, "C", 30, 0} )

	aAdd( aIndexes, {"HOH_ATENDE"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtendente
Visualiza as informações pelo código e nome do atendente. Atendente 
representa a pessoa/recurso disponível para a prestação de serviços contratados.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAtendente(aParam) class BIXAtendente
	Self:BIXProcess( aParam, Nil, "HOH" )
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
@since   27/03/2014  
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAtendente
	AA1->( DBSetOrder( 1 ) ) 
	
	If ( AA1->( DBSeek( xFilial( "AA1" ) ) ) )
		While ( AA1->( ! EoF() ) .And. AA1->AA1_FILIAL == xFilial( "AA1" ) )
			(cAlias)->( dbAppend() )
			 
			(cAlias)->AA1_CODTEC	:= AA1->AA1_CODTEC
			(cAlias)->HOH_CODIGO	:= AA1->AA1_CODTEC
			(cAlias)->HOH_NOME   	:= AA1->AA1_NOMTEC
			
			AA1->( DBSkip() )
		EndDo
	EndIf	
return
