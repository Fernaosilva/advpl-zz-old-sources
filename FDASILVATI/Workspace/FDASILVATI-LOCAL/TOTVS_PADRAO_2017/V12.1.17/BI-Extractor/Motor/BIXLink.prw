#INCLUDE "BIXDEFS.CH"   

Static __aTable	
Static __aProperty := {}

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOpenLink
Define a estrutura da tabela de conexão com a Fluig Smart Data de extração e 
realiza a criação, abertura e ajustes na estrutura do arquivo. 

@author  Valdiney V GOMES
@since   07/01/2014
/*/
//-------------------------------------------------------------------
Static Function BIXOpenLink()   
	Local oLink		:= Nil
	Local nTable	:= 1      
	      
	If ( __aTable == Nil )
		//-------------------------------------------------------------------
		// Lista de tabelas de conexão com a Fluig Smart Data. 
		//------------------------------------------------------------------- 
		__aTable := {}	   
		                 
		//-------------------------------------------------------------------
		// Cria a tabela de processos. 
		//-------------------------------------------------------------------  
		oLink := TBITable():New( "HYN", "HYN" ) 
	
		oLink:AddField( TBIField():New( "HYN_ID" 		,"C" ,08 ,0))
		oLink:AddField( TBIField():New( "HYN_CONN" 		,"C" ,10 ,0))
		oLink:AddField( TBIField():New( "HYN_DB" 		,"C" ,20 ,0))	
		oLink:AddField( TBIField():New( "HYN_SERVER" 	,"C" ,40 ,0))			
		oLink:AddField( TBIField():New( "HYN_PORT"  	,"C" ,05 ,0))	    
		oLink:AddField( TBIField():New( "HYN_ALIAS"  	,"C" ,20 ,0))
		
		oLink:AddIndex( TBIIndex():New( "HYN1", {"HYN_ID"}, .T.) )  
			
		aAdd( __aTable, oLink )
	EndIf
	
	//-------------------------------------------------------------------
	// Abre a tabela. 
	//------------------------------------------------------------------- 
	For nTable := 1 To Len( __aTable ) 
		If !( __aTable[nTable]:lIsOpen() )
			__aTable[nTable]:ChkStruct()
			__aTable[nTable]:lOpen()
		EndIf
	Next nTable 
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLinkProperty
Define a estrutura da tabela de conexão com a Fluig Smart Data de extração e 
realiza a criação, abertura e ajustes na estrutura do arquivo. 

@param cID, caracter, Identificador da FSD
@param cProperty, caracter, Propriedade de conexão com FSD desejada. 
@return cValue, Valor da propriedade desejada. 

@author  Valdiney V GOMES
@since   07/01/2014
/*/
//-------------------------------------------------------------------
Function BIXLinkProperty( cID, cProperty )
	Local cValue 		:= ""
	Local nProperty		:= 0
	
	Default cID 		:= "DEFAULT"
	Default cProperty	:= ""
	
	//-------------------------------------------------------------------
	// Busca o conteúdo do cache de propriedades. 
	//-------------------------------------------------------------------		
	nProperty := aScan( __aProperty, {|x| x[1] == cID .And. x[2] == cProperty } )
		
	If ! ( nProperty == 0 )
		cValue := __aProperty[nProperty][3]
	EndIf 

	If ( Empty( cValue ) )
		//-------------------------------------------------------------------
		// Abre a tabela de parâmetros de conexão com a Fluig Smart Data. 
		//-------------------------------------------------------------------	
		If( BIXOpenLink() )		
			//-------------------------------------------------------------------
			// Busca as propriedades de conexão com a Fluig Smart Data...
			//-------------------------------------------------------------------
			If ( HYN->( MSSeek( cID ) ) )
				//-------------------------------------------------------------------
				// ... da tabela HYN.  
				//------------------------------------------------------------------- 
				Do Case
			   		Case cProperty == "CONNECTION" 
						cValue := HYN->HYN_CONN
			   		Case cProperty == "DATABASE" 
						cValue := HYN->HYN_DB
			   		Case cProperty == "SERVER" 
						cValue := HYN->HYN_SERVER
					Case cProperty == "PORT" 
						cValue := HYN->HYN_PORT
					Case cProperty == "ALIAS" 
						cValue := HYN->HYN_ALIAS
			   	EndCase	
			Else	
				//-------------------------------------------------------------------
				// ... dos parâmetros do Protheus.  
				//------------------------------------------------------------------- 
				Do Case
			   		Case cProperty == "CONNECTION" 
						cValue := SuperGetMv("MV_BIXTCON",, "")
			   		Case cProperty == "DATABASE" 
						cValue := SuperGetMv("MV_BIXDB"	 ,, "")
			   		Case cProperty == "SERVER" 
						cValue := SuperGetMv("MV_BIXSRVR",, "") 
					Case cProperty == "PORT" 
						cValue := SuperGetMv("MV_BIXPORT",, "")
					Case cProperty == "ALIAS" 
						cValue := SuperGetMv("MV_BIXALIA",, "")
			   	EndCase	
			EndIf 
			
			aAdd( __aProperty, { cID, cProperty, cValue } ) 
		EndIf
	EndIf 
Return AllTrim( cValue )

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLinkRecord
Define a estrutura da tabela de conexão com a Fluig Smart Data de extração e 
realiza a criação, abertura e ajustes na estrutura do arquivo. 

@param cID, caracter, Identificador da FSD
@param cConnection, caracter, Tipo de conexão com a FSD
@param cDatabase, caracter, Database da FSD
@param cServer, caracter, Servidor da FSD
@param cPort, caracter, Porta de conexão com a FSD
@param cAlias, caracter, Alias da FSD

@author  Valdiney V GOMES
@since   07/01/2014
/*/
//-------------------------------------------------------------------
Function BIXLinkRecord( cID, cConnection, cDatabase, cServer, cPort, cAlias )
	Local lInsert	:= .T.  
	
	Default cID 		:= "DEFAULT"
	Default cConnection	:= ""
	Default cDatabase	:= ""
	Default cServer		:= ""
	Default cPort		:= ""
	Default cAlias		:= ""
	
	//-------------------------------------------------------------------
	// Limpa o conteúdo do cache de propriedades. 
	//-------------------------------------------------------------------	
	__aProperty := {}		
	
	//-------------------------------------------------------------------
	// Abre a tabela de parâmetros de conexão com a Fluig Smart Data. 
	//-------------------------------------------------------------------	
	If( BIXOpenLink() ) 
		//-------------------------------------------------------------------
		// Identifica se insere ou atualiza uma propriedade. 
		//------------------------------------------------------------------- 
		lInsert := ! ( HYN->( DBSeek( cID ) ) )
	
		//-------------------------------------------------------------------
		// Grava as propriedades da Fluig Smart Data. 
		//-------------------------------------------------------------------	
		If( RecLock( "HYN", lInsert ) )
			HYN->HYN_ID		:= cID
			HYN->HYN_CONN	:= cConnection
			HYN->HYN_DB		:= cDatabase
			HYN->HYN_SERVER	:= cServer
			HYN->HYN_PORT	:= cPort
			HYN->HYN_ALIAS	:= cAlias
	
			HYN->( MsUnlock() )
		EndIf
	EndIf
Return Nil