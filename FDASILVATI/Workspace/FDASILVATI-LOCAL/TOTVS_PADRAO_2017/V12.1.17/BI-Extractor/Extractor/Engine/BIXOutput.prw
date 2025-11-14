#INCLUDE "PROTHEUS.CH"
	
#DEFINE SQL_LIMIT  10

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOutput  
Representa a saída de dados de um processo de extração. Os registros
enviados para o output do extrator são armazenados em um pool e posteriomente
inseridos diretamente na Fluig Smart Data. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Class BIXOutput
	Data aField
	Data aPool
	Data cEntity
	Data cDatabase

	Method New( cEntity ) CONSTRUCTOR
	Method Build( oEntity ) CONSTRUCTOR
	Method SetEntity( cEntity )
	Method SetDatabase( cDatabase )
	Method Send( oRecord ) 
	Method Pool( )
	Method GetEntity( )
	Method GetDatabase( )
	Method Release( )
	Method Destroy( ) 	
EndClass 

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método contrutor.
  
@param cEntity, caracter, Entidade.
@Return Self, Instância da Classe.   

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method New( cEntity ) Class BIXOutput 
	Default cEntity := ""
	
	::aField  	:= {}	
	::aPool	  	:= {}	
	::cEntity	:= cEntity
	::cDatabase	:= TCGetDB()
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Build  
Método contrutor.
 
@param oEntity, objeto, Objeto de uma entidade.
@Return Self, Instância da Classe.   

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Build( oEntity ) Class BIXOutput
	Local cEntity 	:= ""
	
	Default oEntity	:= nil 
	
	If ! ( Empty( oEntity ) )
		cEntity	:= oEntity:GetEntity() 
	
		::New( cEntity )
	EndIf 
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} SetEntity 
Define a entidade.  

@param cEntity, caracter, Entidades. 
@Return cEntity, Entidade. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method SetEntity( cEntity ) Class BIXOutput
	Default cEntity := ""
	
	::cEntity := cEntity
Return ::cEntity

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDatabase 
Definen o tipo de banco de dados.  

@param cDatabase, caracter, Tipo de banco de dados.
@Return cDatabase, Tipo de banco de dados.

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method SetDatabase( cDatabase ) Class BIXOutput
	Default cDatabase := ""
	
	::cDatabase := cDatabase
Return ::cDatabase

//-------------------------------------------------------------------
/*/{Protheus.doc} Send  
Envia o registro para o pool de gravação. 

@param oRecord, objeto, Registro.

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Send( oRecord ) Class BIXOutput	
	::Pool( oRecord, SQL_LIMIT )
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} Pool  
Pool para gravação de registros em lote. 

@param oRecord, objeto, Registro.
@param nLimit, numérico, Limite de armazemaneto do pool.

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Pool( oRecord, nLimit ) Class BIXOutput
	Local aRecord	:= {}
	Local aValue	:= {}
	Local cDML		:= ""
	Local nRecord	:= 0

	Default oRecord	:= nil
	Default	nLimit 	:= 1

	//-------------------------------------------------------------------
	// Recupera os campos e valores do registro.
	//-------------------------------------------------------------------
	If ( ! Empty ( oRecord ) ) 
		If ( Empty ( ::aField ) )		
			::aField := oRecord:listField( )
		EndIf

		aValue := oRecord:ListValue( )
	EndIf

	//-------------------------------------------------------------------
	// Insere o registro no pool de gravação.
	//-------------------------------------------------------------------
	If ! ( Empty( aValue ) )
		AAdd( ::aPool, aValue )
	EndIf 

	//-------------------------------------------------------------------
	// Identifica se deve liberar o pool de gravação.
	//-------------------------------------------------------------------	
	If ( Len( ::aPool ) >= nLimit )	
		//-------------------------------------------------------------------
		// Conecta na Fluig Smart Data.
		//-------------------------------------------------------------------		
		If ! ( Empty( BIXBELinkFSD() ) )
			//-------------------------------------------------------------------
			// Monta o DML de acordo com o banco de dados.
			//-------------------------------------------------------------------		
			If ( ::cDatabase $ "ORACLE" )
				cDML := " INSERT ALL "
				
				For nRecord := 1 to Len( ::aPool )			
					cDML += " INTO " + ::cEntity + " (" + cBIConcatWSep( ",", ::aField ) + ")"
					cDML += " VALUES " + "(" + cBIConcatWSep( ",", ::aPool[nRecord] ) + ")"   
				Next nRecord
				
				cDML += " SELECT 1 FROM DUAL"						
			else
				cDML := " INSERT INTO " + ::cEntity + " (" + cBIConcatWSep( ",", ::aField ) + ")"
				
				For nRecord := 1 to Len( ::aPool )	
					AAdd( aRecord, "(" + cBIConcatWSep( ",", ::aPool[nRecord] ) + ")" ) 
				Next nRecord
				
				cDML +=	" VALUES " + cBIConcatWSep( ",", aRecord )			
			EndIf

			//-------------------------------------------------------------------
			// Limpa o pool.
			//-------------------------------------------------------------------			
			aSize( ::aPool, 0 )

			//-------------------------------------------------------------------
			// Executa o DML.
			//-------------------------------------------------------------------	
			If ! ( TCSQLExec( cDML ) == 0 )
				//TODO - Implementar log. 
  			EndIf

			//-------------------------------------------------------------------
			// Desconecta da Fluig Smart Data.
			//-------------------------------------------------------------------			
			BIXBEUnlinkFSD()
		EndIf 
	EndIf
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GetEntity
Retorna a entidade. 

@Return cEntity, Entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetEntity() Class BIXOutput
Return ::cEntity

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDatabase
Retorna o tipo de banco de dados. 

@Return cDatabase, Tipo de banco de dados.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetDatabase() Class BIXOutput
Return ::cDatabase

//-------------------------------------------------------------------
/*/{Protheus.doc} Release  
Libera o pool e grava os registros pendentes. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Release() Class BIXOutput
	::Pool()
	::Destroy()
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy  
Destroi o objeto e libera a memória alocada. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Destroy() Class BIXOutput
	aSize( ::aPool, 0 )
	aSize( ::aField, 0 )
	
	::aPool		:= nil
	::aField	:= nil
	::cEntity 	:= nil
	::cDatabase	:= nil
Return nil