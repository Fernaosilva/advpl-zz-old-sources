#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMaoObra
Função de acesso direto ao método de processamento do extrator.
	
@author  BI TEAM
@version P12 
@since   01/09/2010
/*/
//-------------------------------------------------------------------
Function BIXMaoObra( aParameter )
	BIXMaoObra():BIXMaoObra( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMaoObra
As informações são visualizadas pela descrição do tipo de Mão de Obra, 
ao qual cada colaborador está associado. Exemplo: Direta, Indireta. 

@author  BI TEAM
@version P12 
@since   01/09/2010
/*/
//-------------------------------------------------------------------
Class BIXMaoObra from BIXProcess    
	Method New() CONSTRUCTOR
	Method BIXMaoObra() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
   
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//-------------------------------------------------------------------  
Method New() class BIXMaoObra
Return Self  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.   

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXMaoObra
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela.

@author  Valdiney V GOMES
@version P12 
@since   04/01/2017
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXMaoObra 
    Local aFields   := {}  
    Local aIndexes 	:= {}        
	
	aAdd( aFields, {"HJQ_TIPMOB"   	, "C", 32, 0, UK} )
	aAdd( aFields, {"HJQ_CODIGO"   	, "C", 10, 0} )
	aAdd( aFields, {"HJQ_DESC"   	, "C", 20, 0} )
	
	aAdd( aIndexes, {"HJQ_TIPMOB"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMaoObra
Método responsável por definir os parâmetros extração. 

@param aParametereter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 
				
@author  BI TEAM
@version P12 
@since   01/09/2010
/*/
//-------------------------------------------------------------------
method BIXMaoObra(aParameter) class BIXMaoObra
	Self:BIXProcess( aParameter,, "HJQ" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter, Data inicial de extração. 
@param cDataAte, caracter, Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   01/09/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMaoObra
	Local aLabor  	:= {} 
	Local nLabor   := 1	       

	SX3->( DBSetOrder( 2 ) )        
	
	If ( SX3->( DBSeek( "RJ_MAOBRA" ) ) )  
		aLabor  := aBIToken( X3CBox(), ";" )
	
		For nLabor  := 1 To Len( aLabor  )
			(cAlias)->( DBAppend() ) 
			
			(cAlias)->HJQ_TIPMOB := aBIToken( aLabor[nLabor], "=", .F. )[1]
			(cAlias)->HJQ_CODIGO := aBIToken( aLabor[nLabor], "=", .F. )[1]
			(cAlias)->HJQ_DESC 	 := aBIToken( aLabor[nLabor], "=", .F. )[2]
		Next	
	EndIf	
Return