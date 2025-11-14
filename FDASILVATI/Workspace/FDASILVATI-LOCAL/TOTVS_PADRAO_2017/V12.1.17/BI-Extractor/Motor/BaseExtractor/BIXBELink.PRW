#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXBASEEXTRACTOR.CH"

Static __nLink		:= 0
Static __nLinkERP 	:= 0	
Static __nLinkFSD	:= 0	
	
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEGetLink
Recupera a conexão corrente. 

@author  Valdiney V GOMES
@since   15/03/2016
/*/
//-------------------------------------------------------------------
Function BIXBEGetLink()
Return __nLink	
	
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBESetLink
Define a conexão corrente.

@param nLink, numérico, Conexão com o ERP ou com a FSD  
@return nLink, Conexão com o ERP ou com a FSD  

@author  Valdiney V GOMES
@since   15/03/2016
/*/
//-------------------------------------------------------------------
Function BIXBESetLink( nLink )
	Default nLink := 0

	If ( TCSetConn( nLink ) )
		__nLink	:= nLink
	EndIf 
Return __nLink	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEUnlinkFSD
Realiza a conexão com o ERP. 
 
@return nLink, Conexão com o ERP.  

@author  Valdiney V GOMES
@since   15/03/2016
/*/
//-------------------------------------------------------------------
Function BIXBEUnlinkFSD()
	If ( TCSetConn( __nLinkERP ) )
		__nLink	:= __nLinkERP
	EndIf 	
Return __nLink

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBELinkFSD
Realiza a conexão com a FLuig Smart Data. 
 
@return nLink, Conexão com a FLuig Smart Data.   

@author  Valdiney V GOMES
@since   15/03/2016
/*/
//-------------------------------------------------------------------
Function BIXBELinkFSD()
	Local cType		:= ""	
	Local cDatabase	:= ""
	Local cAlias	:= ""	
	Local cServer	:= ""		
	Local cPort		:= ""	
	Local bLogger	:= Nil	

	If ( Empty( __nLinkFSD ) )
		//-------------------------------------------------------------------
		// Define o logger para a conexão.  
		//------------------------------------------------------------------- 
		bLogger		:= {|x| BIXSysOut( "BIXBELinkFSD", x, INFO ) }
	
		//-------------------------------------------------------------------
		// Recupera os parâmetros para conexão.  
		//------------------------------------------------------------------- 
	 	cType		:= BIXLinkProperty(,"CONNECTION")	
	 	cDatabase	:= BIXLinkProperty(,"DATABASE") 	
	 	cAlias		:= BIXLinkProperty(,"ALIAS")		
	 	cServer		:= BIXLinkProperty(,"SERVER")		
	 	cPort		:= BIXLinkProperty(,"PORT")		

		//-------------------------------------------------------------------
		// Abre a conexão com a Fluig Smart Data.  
		//------------------------------------------------------------------- 	
		If ! ( Empty( cType ) .Or. Empty( cDatabase ) .Or. Empty( cAlias ) .Or. Empty( cServer )  .Or. Empty( cPort )  )
			__nLinkFSD 	:= nBIOpenDB( cDatabase, cAlias, cServer, cType, bLogger, nBIVal( cPort ) )
			__nLink		:= __nLinkFSD
		Endif
	Else
		//-------------------------------------------------------------------
		// Define como ativa a conexão com a Fluig Smart Data.  
		//------------------------------------------------------------------- 
		If ( TCSetConn( __nLinkFSD ) )
			__nLink	:= __nLinkFSD
		EndIf 
	EndIf
Return __nLink

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBECloseFSD
Fecha a conexão com a FLuig Smart Data. 

@return nLink, Conexão com o ERP.   

@author  Valdiney V GOMES
@since   15/03/2016
/*/
//-------------------------------------------------------------------
Function BIXBECloseFSD()
	If ! ( Empty( __nLinkFSD ) )
		If( TcUnlink( __nLinkFSD ) )
			__nLink := __nLinkERP
		EndIf 
	EndIf 
Return __nLink