#INCLUDE "PROTHEUS.CH"

#DEFINE FIELD 	1
#DEFINE VALUE 	2
#DEFINE TYPE 	3
#DEFINE LENGHT 	4
#DEFINE DECIMAL 5
#DEFINE KEY		6
#DEFINE OUTPUT	7

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecord  
Representa um registro. Um registro contém os campos fixos e os que 
são inseridos de forma dinâmica em um entidade. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Class BIXRecord
	Data aField 

	Method New( cTable, oModel ) CONSTRUCTOR
	Method Build( oEntity ) CONSTRUCTOR
	Method Init( lDefault )
	Method AddField( cField, cType, nLength, nDecimal, lKey, lOutput  )
	Method AddERPField( cTable ) 
	Method SetValue( cField, uValue ) 
	Method GetValue( cField )
	Method GetStruct( )	
	Method ListField( )
	Method ListValue( )
	Method Destroy( ) 	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método contrutor.
  
@param cTable, caracter, Tabela da entidade.
@param oModel, objeto, Modelo de dados da entidade. 
@Return self, Instância da Classe.    
  
@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method New( cTable, oModel ) Class BIXRecord
	Local aLookup	:= {}
	Local aUnifier	:= {}
	Local aField 	:= {}
	Local nLookup	:= 0
	Local nGroup	:= 0
	Local nField 	:= 0
	
	Default cTable	:= ""
	Default oModel	:= nil

	::aField := {}
	
	//-------------------------------------------------------------------
	// Recupera os campos da tabela origem da entidade.
	//-------------------------------------------------------------------	
	If ! ( Empty( cTable ) )
		::AddERPField( cTable )
	EndIf		
	
	If ! ( Empty( oModel ) )
		//-------------------------------------------------------------------
		// Recupera a estrutura do modelo de dados.
		//-------------------------------------------------------------------
		aField 		:= oModel:GetField( )
		aUnifier	:= oModel:GetUnifier( )
		aLookup		:= oModel:GetLookup( )

		//-------------------------------------------------------------------
		// Recupera os campos do modelo de dados.
		//-------------------------------------------------------------------
		For nLookup := 1 to Len( aLookup )
			::AddERPField( aLookup[nLookup][2] )
		Next nLookup
		
		For nGroup := 1 to Len( aUnifier )
			For nField := 1 To Len ( aUnifier[nGroup][1] )
				::AddERPField( aUnifier[nGroup][1][nField] )
			Next nField		
		Next nGroup
			
		For nField := 1 to Len( aField )
			::AddField( aField[nField][1], aField[nField][2], aField[nField][3], aField[nField][4], aField[nField][5] )
		Next nField				
	EndIf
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
Method Build( oEntity ) Class BIXRecord
	Local cTable 	:= ""
	Local oModel	:= nil
	
	Default oEntity	:= nil 
	
	If ! ( Empty( oEntity ) )
		cTable	:= oEntity:GetTable() 
		oModel 	:= oEntity:GetModel() 

		::New( cTable, oModel )
	EndIf 
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Init  
Prepara o registro para inclusão de valores, o método Init deve ser 
invocado a cada novo registro incluído. 

@param lDefault, lógico, Identifica se utiliza valor padrão dos campos do framework. 
 
@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Init( lDefault ) Class BIXRecord
	Local cField	:= ""
	Local uValue	:= nil 	
	Local nField 	:= 1
	
	Default lDefault	:= .T. 

	For nField := 1 to Len( ::aField )
		If ( ::aField[nField][TYPE] == "C" )
			//-------------------------------------------------------------------
			// Identifica se utiliza o valor padrão dos campos do framework.
			//-------------------------------------------------------------------			
			If( lDefault )			
				//-------------------------------------------------------------------
				// Recupera os atributos do campo.
				//-------------------------------------------------------------------
				cField 	:= ::aField[nField][FIELD]
				uValue	:= ::aField[nField][VALUE]
				
				Do Case		
					//-------------------------------------------------------------------
					// Identifica se é um campo do framework e atribui o valor padrão.
					//-------------------------------------------------------------------		
					Case ( "_ISTCIA" $ cField )
						If ( Empty( uValue ) )
							uValue := BIXBEInstancia()
						EndIf
					Case ( "_LINPRO" $ cField )
						If ( Empty( uValue ) )
							uValue := "P "
						EndIf
					Case ( "_GRPEMP" $ cField )
						If ( Empty( uValue ) )
							uValue := FWGrpCompany()
						EndIf
					Case ( "_CDUNEG" $ cField )
						If ( Empty( uValue ) )
							uValue := FWUnitBusiness()
						EndIf
					Case ( "_CDEMPR" $ cField )
						If ( Empty( uValue ) )
							uValue := FWCompany()
						EndIf
					OtherWise
						uValue := ""
				EndCase
			Else
				uValue := ""
			Endif
		ElseIf ( ::aField[nField][TYPE] == "N" )
			uValue := 0
		ElseIf ( ::aField[nField][TYPE] == "D" )
			uValue := cToD("")
		EndIf
	
		//-------------------------------------------------------------------
		// Inicializa o valor do campo do registro.
		//-------------------------------------------------------------------	
		::aField[nField][VALUE] := uValue
	Next nField 
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AddField  
Insere um novo campo no registro. 

@param cField, caracter, Nome do campo. 
@param cType, caracter, Tipo do campo. 
@param nLength, numérico, Tamanho do campo. 
@param nDecimal, numérico, Tamanho do parte decimal do campo. 
@param lKey, lógico, IdentIfica se o campo é chave. 
@param lOutput, lógico, IdentIfica se o campo será persistido. 
@Return aField, Lista de campos. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method AddField( cField, cType, nLength, nDecimal, lKey, lOutput ) Class BIXRecord
	Local uValue		:= nil	
	Local nField		:= 0

	Default cField		:= ""
	Default cType		:= ""
	Default	nLength		:= 0
	Default	nDecimal	:= 0
	Default lKey		:= .F. 
	Default lOutput		:= .T.
	
	nField := AScan( ::aField, {|x| x[FIELD] == cField } )
	
	If( Empty( nField ) )
		AAdd( ::aField, { cField, uValue, cType, nLength, nDecimal, lKey, lOutput } )
	EndIf 
Return ::aField

//-------------------------------------------------------------------
/*/{Protheus.doc} SetValue  
Insere um valor em um campo do registro. 
  
@param cField, caracter, Nome do campo.   
@param uValue, indefinido, Valor a ser inserido no campo.
@Return uValue, Valor inserido no campo.   
  
@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method SetValue( cField, uValue ) Class BIXRecord
	Local nField 	:= 0
	
	Default cField	:= ""
	Default uValue	:= nil

	nField := AScan( ::aField, {|x| x[FIELD] == cField } )
	
	If ! ( Empty( nField ) )
		::aField[nField][VALUE] := uValue
	EndIf 
Return uValue

//-------------------------------------------------------------------
/*/{Protheus.doc} GetValue  
Retorna o valor de um campo do registro. 
 
@param cField, caracter, Nome do campo. 
@Return uValue, Valor do campo.  
 
@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method GetValue( cField ) Class BIXRecord
	Local uValue	:= nil 
	Local nField 	:= 0
	
	nField := AScan( ::aField, {|x| x[FIELD] == cField } )
	
	If ! ( Empty( nField ) )
		uValue := ::aField[nField][VALUE]
	EndIf 
Return uValue

//-------------------------------------------------------------------
/*/{Protheus.doc} GetStruct  
Retorna a estrutura do registro. 

@param lOutput, lógico, Identifica se deve retornar apenas campos graváveis. 
@Return aField, Estrutura do registro.

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method GetStruct( lOutput ) Class BIXRecord
	Local aField 	:= {}
	Local nField 	:= 1
	
	Default lOutput	:= .T.
	
	For nField := 1 to Len( ::aField )
		If( lOutput )
			If ( ::aField[nField][OUTPUT] )
				AAdd( aField, ::aField[nField] )
			EndIf
		Else
			AAdd( aField, ::aField[nField] )
		EndIf 
	Next nField 
Return  aField

//-------------------------------------------------------------------
/*/{Protheus.doc} ListField  
Retorna os campos do registro. 

@param lOutput, lógico, Identifica se deve retornar apenas campos graváveis. 
@Return aField, Lista de campos do registro.  
 
@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method ListField( lOutput ) Class BIXRecord
	Local aField 	:= {}
	Local nField 	:= 1
	
	Default lOutput	:= .T.

	For nField := 1 to Len( ::aField )
		If( lOutput )
			If ( ::aField[nField][OUTPUT] )
				AAdd( aField, ::aField[nField][FIELD] )
			EndIf
		Else
			AAdd( aField, ::aField[nField][FIELD] )
		EndIf 
	Next nField 
Return aField

//-------------------------------------------------------------------
/*/{Protheus.doc} ListValue   
Retorna os valores dos campos do registro. 

@param lOutput, lógico, Identifica se deve retornar apenas campos graváveis. 
@param lFormat, caracter, IdentIfica se deve retornar o valor formatado. 
@Return aField, Lista de campos do registro. 
 
@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method ListValue( lOutput, lFormat ) Class BIXRecord
	Local aValue 	:= {}
	Local nField 	:= 1
	Local uValue	:= nil
	
	Default lOutput	:= .T.
	Default lFormat	:= .T. 

	For nField := 1 to Len( ::aField )
		//-------------------------------------------------------------------
		// Identifica o tipo de campo que será listado.
		//-------------------------------------------------------------------
		If( lOutput )
			If ( ::aField[nField][OUTPUT] )
				//-------------------------------------------------------------------
				// Identifica se o campo deve ser formatado para gravação.
				//-------------------------------------------------------------------
				If ( lFormat ) 
					uValue := ::aField[nField][VALUE]
	
					If ( ::aField[nField][TYPE] == "C" ) 
						//-------------------------------------------------------------------
						// Identifica se o campo é chave. 
						//-------------------------------------------------------------------
						If ( ::aField[nField][KEY] )
							//-------------------------------------------------------------------
							// Codifica em MD5 chaves que excedem o tamanho do campo. 
							//-------------------------------------------------------------------
							If ( Len( uValue ) > ::aField[nField][LENGHT] )
								uValue := Upper( MD5( cKey, 2 ) )
							EndIf 
						EndIf 
			
						AAdd( aValue, "'" + StrTran( Right( BIXBEClChar( uValue ), ::aField[nField][LENGHT] ), "'", "''" ) + "'" ) 
					Else
						If ( ::aField[nField][TYPE] == "D" )
							//-------------------------------------------------------------------
							// Converte campos do tipo data em caracter. 
							//-------------------------------------------------------------------	
							AAdd( aValue, "'" + DToS( uValue ) + "'" )  
						ElseIf ( ::aField[nField][TYPE] == "N" )
							//-------------------------------------------------------------------
							// Converte campos numérico em caracter. 
							//-------------------------------------------------------------------	
							AAdd( aValue, cBIStr( uValue ) ) 
						EndIf 
					EndIf		
				Else
					AAdd( aValue, ::aField[nField][VALUE] )
				EndIf
			EndIf
		Else
			AAdd( aValue, ::aField[nField][VALUE] )
		EndIf
	Next nField 
Return aValue

//-------------------------------------------------------------------
/*/{Protheus.doc} AddERPField  
Adiciona os campos da chave primária de uma tabela para o registro.
  
@param cTable, caracter, Tabela.   
@Return aField, Lista de campos.  
  
@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method AddERPField( cTable ) Class BIXRecord
	Local aKey		:= {}
	Local cKey		:= ""
	Local cType		:= ""
	Local nKey		:= 0
	Local nLenght	:= 0
	Local nDecimal	:= 0
	Local lKey		:= .F.
	Local lOutput	:= .F. 
	Local uValue	:= nil
	
	Default cTable	:= ""
	
	//-------------------------------------------------------------------
	// Recupera a chave única da tabela. 
	//-------------------------------------------------------------------	
	cKey := BIXBEX2Unico( cTable )
	
	If ( ! Empty( cKey ) )
		//-------------------------------------------------------------------
		// Recupera os campos da chave única. 
		//-------------------------------------------------------------------
		aKey := aBItoken( cKey, "+")

		For nKey := 1 to Len( aKey )	
			//-------------------------------------------------------------------
			// Ignora o campo filial da chave única. 
			//-------------------------------------------------------------------
			if ( ! "_FILIAL" $ aKey[nKey]	)		
				SX3->( DBSetOrder( 2 ) )
	
				//-------------------------------------------------------------------
				// Localiza o campo no dicionário de dados. 
				//-------------------------------------------------------------------
				If ( SX3->( DBSeek( aKey[nKey] ) ) )
					//-------------------------------------------------------------------
					// Recupera os atributos do campo. 
					//-------------------------------------------------------------------
					cType		:= SX3->X3_TIPO
					nLenght		:= SX3->X3_TAMANHO
					nDecimal	:= SX3->X3_DECIMAL
					lKey		:= .F. 
					lOutput		:= .F. 
					
					//-------------------------------------------------------------------
					// Lista o campo recupera do dicionário. 
					//-------------------------------------------------------------------
					::AddField( AllTrim( aKey[nKey] ), cType, nLenght, nDecimal, lKey, lOutput )		
				EndIf 	
			EndIf						
		Next nKey	
	EndIf 	
Return ::aField

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy  
Destroi o objeto e libera a memória alocada. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Destroy() Class BIXRecord
	aSize( ::aField, 0 )
	
	::aField	:= nil
Return nil