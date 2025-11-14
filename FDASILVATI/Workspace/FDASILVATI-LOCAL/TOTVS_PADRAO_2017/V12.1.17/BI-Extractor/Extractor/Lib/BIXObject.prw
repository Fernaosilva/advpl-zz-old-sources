#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXObject
Carrega um extrator dinâmicamente a partir da informações da entidade.

@param cEntity, caracter, Entidade da qual o extrator serão carregados. 
@return oObject, Objeto do extrator da entidade. 

@author  Valdiney V GOMES
@version P12
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Function BIXObject( cEntity )
	Local bErro 	:= nil
	Local oObject 	:= nil 
	Local aSource	:= {}	
	Local cClass	:= ""
	
	Default cEntity := ""
	
	bErro 	:=  ErrorBlock( { || } )	 
	
	BEGIN SEQUENCE
		If ( FindFunction( cEntity + "_BI_" ) )
			GetFuncArray( cEntity + "_BI_",, aSource )
			
			If ! ( Empty( aSource ) )
				cClass 	:= aSource[ Len( aSource ) ]
				oObject	:= &( SubStr( cClass, 1, At(".", cClass ) - 1 ) + "():New()" )  
			EndIf 
		EndIf 
	END SEQUENCE
	
	ErrorBlock( bErro )
Return oObject
