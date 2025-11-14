#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegTransOrigem
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Function BIXRegTransOrigem( aParam )
	BIXRegTransOrigem():BIXRegTransOrigem( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegTransOrigem
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//-------------------------------------------------------------------
Class BIXRegTransOrigem from BIXProcess 
	Method New() CONSTRUCTOR
	Method BIXRegTransOrigem() CONSTRUCTOR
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
Method New() class BIXRegTransOrigem
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegTransOrigem
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXRegTransOrigem
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegTransOrigem
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   06/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXRegTransOrigem 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HO0_REGTRA"   	, "C", 32, 0, FK, "DUY"} )
	aAdd( aFields, {"HO0_CODIGO"    , "C", 10, 0} )
	aAdd( aFields, {"HO0_DESC"    	, "C", 30, 0} ) 
	
	aAdd( aIndexes, {"HO0_REGTRA"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRegTransOrigem
Visualiza as informações pela região que originou o transporte. 
As regiões de transporte não são necessariamente regiões geográficas,
podendo ser definidas de acordo com trajeto e preços aplicados pela 
transportadora.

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
method BIXRegTransOrigem(aParam) class BIXRegTransOrigem
	Self:BIXProcess( aParam, Nil, "HO0" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRegTransOrigem
	DUY->( DBSetOrder( 1 ) ) 
	
	If ( DUY->( DBSeek( xFilial( "DUY" ) ) ) )
		While ( DUY->( ! EoF() ) .And. DUY->DUY_FILIAL == xFilial( "DUY" ) )
			(cAlias)->( dbAppend() )
			
			(cAlias)->DUY_GRPVEN	:= DUY->DUY_GRPVEN
			(cAlias)->HO0_CODIGO 	:= DUY->DUY_GRPVEN   
			(cAlias)->HO0_DESC    	:= DUY->DUY_DESCRI 
			
			DUY->( DBSkip() )
		EndDo
	EndIf	
return