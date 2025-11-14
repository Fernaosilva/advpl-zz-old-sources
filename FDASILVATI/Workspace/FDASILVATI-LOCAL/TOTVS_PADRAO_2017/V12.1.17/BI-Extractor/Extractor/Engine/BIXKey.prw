#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXKey  
Representa uma surrogate key. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Class BIXKey
	Data oRecord
	Data aUnifier	
	Data _cFilial 	
	Data cTable
	Data cEntity
	Data cShare	
	Data lShare 
	
	Method New( cEntity, _cFilial, cTable, oRecord ) CONSTRUCTOR
	Method Build( oEntity, oRecord ) CONSTRUCTOR
	Method SetEntity( cEntity )
	Method SetTable( cTable )
	Method GetKey( aBK, lFilial )
	Method LoadUnifier( ) 
	Method GetShare( ) 
	Method Destroy( )
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método contrutor.

@param cEntity, caracter, Entidade.
@param _cFilial, caracter, Filial.
@param cTable, caracter, Tabela origem da entidade.
@param oRecord, objeto, Objeto do registro quando a entidade é consolidada.
@Return Self, Instância da Classe.   

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method New( cEntity, _cFilial, cTable, oRecord ) Class BIXKey	
	Default _cFilial	:= ""
	Default cTable		:= ""
	Default cEntity		:= ""	
	Default oRecord		:= nil	

	::aUnifier	:= {}
	::cEntity	:= cEntity
	::_cFilial 	:= _cFilial
	::cTable 	:= cTable
	::oRecord	:= oRecord 
	::cShare	:= ""
	::lShare 	:= .F.	
	
	::aUnifier	:= ::LoadUnifier()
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
Method Build( oEntity, oRecord ) Class BIXKey
	Local cEntity 	:= ""
	Local _cFilial	:= ""
	Local cTable	:= ""
	
	Default oEntity	:= nil 
	Default oRecord	:= nil 
	
	If ! ( Empty( oEntity ) )
		cEntity		:= oEntity:GetEntity() 
		_cFilial	:= oEntity:GetFilial()
		cTable		:= oEntity:GetTable()
		
		::New( cEntity, _cFilial, cTable, oRecord )
	EndIf 
Return Self


//-------------------------------------------------------------------
/*/{Protheus.doc} SetEntity
Define a entidade. 

@param cEntity, Entidade. 
@Return cEntity, Entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method SetEntity( cEntity ) Class BIXKey
	Default cEntity := ""
	
	::cEntity := cEntity
Return ::cEntity

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTable
Define a tabela de origem da entidade no Protheus

@param cTable, Tabela de origem da entidade no Protheus. 
@Return cTable, Tabela de origem da entidade no Protheus.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method SetTable( cTable ) Class BIXKey
	Default cTable := ""
	
	::cTable := cTable
Return ::cTable

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadUnifier
Recupera os campos que serão utilizados para consolidar os dados de uma 
entidade.  

@return aUnifier, Campos consolidadores. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method LoadUnifier( ) Class BIXKey
	Local aUnifier 	:= {}

	If ( ! Empty( ::cEntity ) )
		//-------------------------------------------------------------------
		// Recupera o consolidados configurado para entidade.
		//-------------------------------------------------------------------
		aUnifier := BIXGetUnifier( ::cEntity )
		
		If ! ( Empty( aUnifier ) )
			//-------------------------------------------------------------------
			// Recupera os campos para consolidação dos dados.
			//-------------------------------------------------------------------
			::aUnifier := aBItoken( aUnifier[2], "+", .F. ) 
		EndIf 
	EndIf
Return ::aUnifier

//-------------------------------------------------------------------
/*/{Protheus.doc} GetShare
Define a tabela ou empresa de origem dos dados no Protheus. Quando o 
compartilhamento estive ligado é utilizado o nome da tabela na chave. 
Nos outros casos, é utilizado o código do grupo de empresas.  

@Return cShare, Retorna o grupo de empresa ou nome da origem da entidade.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetShare( ) Class BIXKey
	If ( Empty( ::cShare ) )
		//-------------------------------------------------------------------
		// Recupera o grupo de empresas.
		//-------------------------------------------------------------------
		::cShare 	:= cEmpAnt
		
		//-------------------------------------------------------------------
		// Identifica se o compartilhamento está configurado.
		//-------------------------------------------------------------------
		::lShare 	:= BIXParInfo( "BIX_CMPEMP", "L", .F. )
		
		If ( ::lShare )
			//-------------------------------------------------------------------
			// Identifica se a tabela de origem da entidade está no dicionário.
			//-------------------------------------------------------------------
			If ( ! Empty( ::cTable ) ) .And. ( AliasInDic( ::cTable ) )
				SX2->( DBSetOrder( 1 ) )	
				
				//-------------------------------------------------------------------
				// Recupera o nome do arquivo.
				//-------------------------------------------------------------------
				If ( SX2->( MSSeek( ::cTable ) ) )
					::cShare := AllTrim( SX2->X2_ARQUIVO )	
				EndIf								
			EndIf 
		EndIf
	EndIf
Return ::cShare

//-------------------------------------------------------------------
/*/{Protheus.doc} GetKey  
Retorna a surrogate key para uma business key. 
   
@param aBK, array, Business key. 
@param lFilial, lógico, Identifica se a filial deve ser incluída na chave. 
@return cKey, Surrogate key.
   
@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method GetKey( aBK, lFilial ) Class BIXKey
	Local aKey		:= {}
	Local cCommon	:= ""
	Local cKey		:= ""
	Local nKey 		:= 0

	Default aBK 	:= {}
	Default lFilial	:= .T. 

	//-------------------------------------------------------------------
	// Recupera a parte fixa da surrogate key.
	//-------------------------------------------------------------------	
	cCommon	 := BIXBELinPro() + "|" + BIXBEInstancia()  + "|"

	//-------------------------------------------------------------------
	// Recupera a business key.
	//-------------------------------------------------------------------	
	If ( ! ( Empty( ::aUnifier ) ) )
		If ! ( Empty( ::oRecord ) ) 
			For nKey := 1 To Len( ::aUnifier  )
				AAdd( aKey, AllTrim( ::oRecord:GetValue( ::aUnifier[nKey] ) ) )
			Next nKey
		EndIf
	Else
		For nKey := 1 To Len( aBK )
			AAdd( aKey, AllTrim( aBK[nKey] ) )
		Next nKey
	EndIf
	
	//-------------------------------------------------------------------
	// Monta a surrogate key.
	//-------------------------------------------------------------------	
	If ( Empty( StrTran( cBIConcatWSep( "", aKey ), LK_EMPTY, "" ) ) )
		cKey := cCommon + LK_EMPTY + "|"+ LK_EMPTY + "|" 	
	Else	
		If ( ! ( Empty( ::aUnifier ) ) )
			cKey := cCommon + cBIConcatWSep( "|", aKey ) + "|"
		Else
			cKey := cCommon + ::GetShare() + "|"
	
			If ( lFilial )
				cKey += AllTrim( ::_cFilial ) + "|" + cBIConcatWSep( "|", aKey ) + "|"
			Else
				cKey += cBIConcatWSep( "|", aKey ) + "|"
			EndIf 	
		EndIf
	EndIf 
Return cKey

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy  
Destroi o objeto e libera a memória alocada. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method Destroy( ) Class BIXKey
	ASize( ::aUnifier,  0 )
	
	::aUnifier	:= nil 
	::_cFilial	:= nil 	
	::cTable	:= nil
	::cEntity	:= nil
	::cShare	:= nil
	::lShare 	:= nil
Return nil