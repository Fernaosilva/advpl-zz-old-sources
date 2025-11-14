#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRota
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXRota( aParam )
	BIXRota():BIXRota( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRota
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXRota from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXRota() CONSTRUCTOR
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
Method New() class BIXRota
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRota
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXRota
Return .T.    

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRota
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXRota 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HGI_ROTA"   	, "C", 32, 0, FK, "DA8"} )
	aAdd( aFields, {"HGI_CODIGO"    , "C", 12, 0} )
	aAdd( aFields, {"HGI_DESC"    	, "C", 40, 0} ) 
	
	aAdd( aIndexes, {"HGI_ROTA"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRota
As informações são visualizadas por Rota. Rota são itinerários (caminhos) 
definidos pela transportadora.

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
method BIXRota(aParam) class BIXRota
	Self:BIXProcess( aParam, Nil, "HGI" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRota
	DA8->( DBSetOrder( 1 ) ) 
	
	If ( DA8->( DBSeek( xFilial( "DA8" ) ) ) )
		While ( DA8->( !EoF() ) .And. DA8->DA8_FILIAL == xFilial( "DA8" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->DA8_COD 		:= DA8->DA8_COD
			(cAlias)->HGI_CODIGO 	:= DA8->DA8_COD   
			(cAlias)->HGI_DESC      := DA8->DA8_DESC 
			
			DA8->( DBSkip() )
		EndDo
	EndIf	
return