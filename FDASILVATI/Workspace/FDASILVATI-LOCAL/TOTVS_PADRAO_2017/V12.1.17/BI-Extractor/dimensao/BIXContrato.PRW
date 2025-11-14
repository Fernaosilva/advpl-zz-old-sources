#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXContrato
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Function BIXContrato( aParam )
	BIXContrato():BIXContrato( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXContrato
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Class BIXContrato from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXContrato() CONSTRUCTOR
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
Method New() class BIXContrato
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXContrato
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXContrato
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXContrato
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXContrato 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HOJ_CONTRA"   	, "C", 32, 0, FK, "CN9"} )
	aAdd( aFields, {"HOJ_CODIGO"   	, "C", 15, 0} )
	aAdd( aFields, {"HOJ_REVISA"   	, "C", 03, 0} )

	aAdd( aIndexes, {"HOJ_CONTRA"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXContrato
Visualiza as informações pelo código e revisão do contrato. Contrato é 
o acordo firmado entre as partes que define os recursos necessários na 
contratação da prestação do serviço.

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
method BIXContrato(aParam) class BIXContrato
	Self:BIXProcess( aParam, Nil, "HOJ" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXContrato
	CN9->( DBSetOrder( 1 ) ) 
	
	If ( CN9->( DBSeek( xFilial( "CN9" ) ) ) )
		While ( CN9->( ! EoF() ) .And. CN9->CN9_FILIAL == xFilial( "CN9" ) )
			(cAlias)->( dbAppend() )
			 
			(cAlias)->CN9_NUMERO 	:= CN9->CN9_NUMERO  
			(cAlias)->CN9_REVISA	:= CN9->CN9_REVISA
			(cAlias)->HOJ_CODIGO	:= CN9->CN9_NUMERO 
			(cAlias)->HOJ_REVISA   	:= CN9->CN9_REVISA
			
			CN9->( DBSkip() )
		EndDo
	EndIf	
return
