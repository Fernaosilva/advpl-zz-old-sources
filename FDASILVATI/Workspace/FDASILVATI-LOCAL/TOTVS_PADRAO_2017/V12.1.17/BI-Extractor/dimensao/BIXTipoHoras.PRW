#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoHoras
Função de acesso ao extrator.

@protected	
@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Function BIXTipoHoras( aParameter )
	BIXTipoHoras():BIXTipoHoras( aParameter )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoHoras
As informações são visualizadas por código e descrição do tipos de horas. 
Referem-se aos tipos de horas cadastrados no Ponto Eletrônico (Banco de Horas). 
Exemplo: Extras, Lançamento Positivo Banco Horas, Hora Usada na Compensação, 
Hora Extra não Autorizada. 

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Class BIXTipoHoras from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXTipoHoras() CONSTRUCTOR
	Method BIXNoSX()
	Method BIXNoSXTable()
	Method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método construtor.  

@author  Valdiney V GOMES
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------  
Method New() class BIXTipoHoras
Return Self  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Método responsável por definir se a tabela da entidade é criada por
meio de código ou por meio do dicionário de dados.  

@author  Valdiney V GOMES
@version P12 
@since   11/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXTipoHoras
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Método responsável por definir a estrutura da tabela da entidade.  
           
@Return aStruct, array,	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   11/08/2010
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXTipoHoras 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	
	aAdd( aFields, {"HJI_TIPHRS" , "C", 32, 0, UK } )
	aAdd( aFields, {"HJI_CODIGO" , "C", 10, 0} )
	aAdd( aFields, {"HJI_DESC"   , "C", 55, 0} )
	
	aAdd( aIndexes, {"HJI_TIPHRS"} )  
Return { aFields, aIndexes }

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoHoras
Método responsável por definir os parâmetros extração. 

@param aParameter, array, Parâmetros para execução do extrator no formato: 	{ [EMPRESA], [FILIAL], [PERÍODO INICIAL], [PERÍODO FINAL] } 

@author  BI TEAM
@version P12
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXTipoHoras( aParameter ) class BIXTipoHoras
	::BIXProcess( aParameter,, "HJI" )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias, caracter, Alias temporário. 
@param cDataDe, caracter,Data inicial de extração. 
@param cDataAte, caracter,Data final de extração. 
@param aStruct, array, Estrutura da tabela origem.  

@author  BI TEAM
@version P12 
@since   11/08/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXTipoHoras 
	Local aType 	:= {}  
	Local nType 	:= 1      

	SX3->( DBSetOrder( 2 ) )        
	
	If ( SX3->( DBSeek( "P9_CLASEV" ) ) )  
		aType := aBIToken( X3CBox(), ";" )
	
		For nType := 1 To Len( aType )
			(cAlias)->( DBAppend() )  
			
			(cAlias)->HJI_TIPHRS 	:= aBIToken( aType[nType], "=", .F. )[1]
			(cAlias)->HJI_CODIGO 	:= aBIToken( aType[nType], "=", .F. )[1]
			(cAlias)->HJI_DESC 		:= aBIToken( aType[nType], "=", .F. )[2]
		Next	
	EndIf	
Return