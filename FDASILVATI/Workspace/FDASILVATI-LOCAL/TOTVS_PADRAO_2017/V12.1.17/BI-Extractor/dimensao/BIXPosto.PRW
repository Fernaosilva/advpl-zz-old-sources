#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPosto
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Function BIXPosto( aParam )
	BIXPosto():BIXPosto( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPosto
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//-------------------------------------------------------------------
Class BIXPosto from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXPosto() CONSTRUCTOR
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
Method New() class BIXPosto
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPosto
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXPosto
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPosto
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   27/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXPosto 
    Local aFields   := {}  
    Local aIndexes := {}  

	aAdd( aFields, {"HOI_POSTO"   	, "C", 32, 0, FK, "ABS"} )
	aAdd( aFields, {"HOI_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HOI_DESC"   	, "C", 50, 0} )

	aAdd( aIndexes, {"HOI_POSTO"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPosto
Visualiza as informações pelo código e descrição do posto. Posto é o 
local exato para a prestação de serviço. Exemplo: Posto TOTVS Braz Leme 2º andar.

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
method BIXPosto(aParam) class BIXPosto
	Self:BIXProcess( aParam, Nil, "HOI" )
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPosto
	ABS->( DBSetOrder( 1 ) ) 
	
	If ( ABS->( DBSeek( xFilial( "ABS" ) ) ) )
		While ( ABS->( ! EoF() ) .And. ABS->ABS_FILIAL == xFilial( "ABS" ) )
			(cAlias)->( dbAppend() )
			 
			(cAlias)->ABS_LOCAL		:= ABS->ABS_LOCAL 
			(cAlias)->HOI_CODIGO	:= ABS->ABS_LOCAL
			(cAlias)->HOI_DESC   	:= ABS->ABS_DESCRI
			
			ABS->( DBSkip() )
		EndDo
	EndIf	
Return
