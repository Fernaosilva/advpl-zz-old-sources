#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXMODEL.CH"

#DEFINE FIELD 	1
#DEFINE TYPE 	2
#DEFINE LENGHT 	3
#DEFINE DECIMAL 4
#DEFINE KEY		5
#DEFINE LOOKUP	6
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXModel  
Representa o modelo de uma entidade. O modelo contém a representação
de todas as características fixas de uma entidade. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Class BIXModel
	Data aField
	Data aLookup
	Data aUnifier
	Data aBK
	Data cSK
	Data cEntity
	Data cType
	Data lSnapshot
	Data lMonthly
	Data lUndefined
	Data lFormula
	Data lShared

	Method New( cType, cEntity, lDefault ) CONSTRUCTOR
	Method Build( oEntity ) CONSTRUCTOR
	Method SetEntity( cEntity )
	Method SetType( cType )
	Method SetSK( cSK ) 
	Method SetBK( aBK ) 		
	Method AddField( cField, cType, nLength, nDecimal, lKey, cLookup )  
	Method DefaultField( ) 
	Method FreeField( )
	Method AddUnifier( aField, cTitle )
	Method GetEntity( )
	Method GetType( )
	Method GetField( )
	Method GetLookup( )	
	Method GetUnifier( )	
	Method IsSnapshot( lSnapshot )
	Method IsMonthly( lMonthly )
	Method HasUndefined( lUndefined )
	Method HasFormula( lFormula )
	Method HasShared( lShared )
	Method GetBK( ) 
	Method GetSK( )
	Method Destroy( ) 	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método contrutor.
 
@param cType, caracter, Tipo da entidade. 
@param cEntity, caracter, Entidade.
@param lDefault, lógico, Identifica se devem ser criados os campos obrigatórios. 
@Return Self, Instância da Classe.   

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method New( cType, cEntity, lDefault ) Class BIXModel
	Default cEntity 	:= ""
	Default cType 		:= ""
	Default lDefault	:= .T. 
	
	::aField		:= {}
	::aLookup		:= {}
	::aUnifier		:= {}
	::aBK			:= {}
	::cSK			:= ""
	::cEntity		:= cEntity
	::cType			:= cType
	::lSnapshot		:= .F. 
	::lMonthly		:= .F. 
	::lUndefined	:= .T. 
	::lFormula		:= .F. 
	::lShared		:= .F. 
	
	If ( lDefault )
		::DefaultField()
	EndIf
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Build  
Método contrutor.
 
@param oEntity, objeto, Objeto de uma entidade.
@param lDefault, lógico, Identifica se devem ser criados os campos obrigatórios. 
@Return Self, Instância da Classe.   

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Build( oEntity, lDefault ) Class BIXModel
	Local cEntity 	:= ""
	Local cType		:= ""
	
	Default oEntity		:= nil 
	Default lDefault	:= .T. 
	
	If ! ( Empty( oEntity ) )
		cEntity	:= oEntity:GetEntity() 
		cType	:= oEntity:GetType()
	
		::New( cType, cEntity, lDefault )
	EndIf 
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} SetEntity
Define a entidade. 

@param cEntity, Entidade. 
@Return cEntity, Retorna a entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method SetEntity( cEntity ) Class BIXModel
	Default cEntity := ""
	
	::cEntity := cEntity
Return ::cEntity

//-------------------------------------------------------------------
/*/{Protheus.doc} SetType
Define o tipo da entidade. 

@param cType, Tipo da entidade.
@Return cType, Retorna a entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method SetType( cType ) Class BIXModel
	Default cType := ""
	
	::cType := cType
Return ::cType

//-------------------------------------------------------------------
/*/{Protheus.doc} SetSK 
IdentIfica o campo que armazena a surrogate key da entidade. 

@param cSK, caracter, Campo que armazena a surrogate key da entidade.
@Return cSK, Campo que armazena a surrogate key da entidade. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method SetSK( cSK ) Class BIXModel
	Default cSK := ""
	
	::cSK := cSK
Return ::cSK

//-------------------------------------------------------------------
/*/{Protheus.doc} SetBK  
IdentIfica o campo que armazena a business key da entidade.

@Return aBK, array, Campo que armazena a business key da entidade.
@Return aBK, Campo que armazena a business key da entidade.

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method SetBK( aBK ) Class BIXModel
	Default aBK := {}

	::aBK := aBK
Return ::aBK

//-------------------------------------------------------------------
/*/{Protheus.doc} AddField  
Insere um campo no modelo. 

@param cField, caracter, Nome do campo. 
@param cType, caracter, Tipo do campo. 
@param nLength, numérico, Tamanho do campo. 
@param nDecimal, numérico, Tamanho do parte decimal do campo. 
@param lKey, lógico, Identifica se o campo é chave. 
@param cLookup, caracter, Identifica o lookup para o campo.
@Return aField, Lista de campos. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method AddField( cField, cType, nLength, nDecimal, lKey, cLookup ) Class BIXModel
	Local nField		:= 0
	
	Default cField		:= ""
	Default cType		:= ""
	Default cLookup		:= ""
	Default	nLength		:= 0
	Default	nDecimal	:= 0
	Default lKey		:= .F. 
	
	nField := AScan( ::aField, { |x| x[1] == cField } )
	
	If ( Empty( nField ) )
		AAdd( ::aField, { cField, cType, nLength, nDecimal, lKey, cLookup } )
	EndIf 
Return ::aField

//-------------------------------------------------------------------
/*/{Protheus.doc} AddUnifier  
Adiciona um consolidador. 

@param aField, array, Campo consolidador. 
@param cTitle, array, Título do consolidador. 
@Return aUnifier, Lista de campos para consolidação. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method AddUnifier( aField, cTitle ) Class BIXModel
	Local nUnifier	:= 0
	
	Default aField	:= {}
	Default cTitle	:= ""

	nUnifier := AScan( ::aUnifier, {|x| cBIStr( x[1] ) == cBIStr( aField ) } )
	
	If( Empty( nUnifier ) )
		AAdd( ::aUnifier, { aField, cTitle } )
	EndIf 
Return ::aUnifier

//-------------------------------------------------------------------
/*/{Protheus.doc} DefaultField  
Adiciona os campos padrão no modelo de dados.  

@Return aField, Lista de campos. 

@author  Valdiney V GOMES
@since   20/01/2017
/*/
//------------------------------------------------------------------- 
Method DefaultField() Class BIXModel
	Local aField 	:= {}
	Local nField	:= 0

	//-------------------------------------------------------------------
	// Define a estrutura dos campos padrão.
	//-------------------------------------------------------------------	
 	AAdd( aField, { "_ISTCIA" , "C", 02, 0 } )
 	AAdd( aField, { "_LINPRO" , "C", 02, 0 } )
 	AAdd( aField, { "_FILIAL" , "C", FWSizeFilial(), 0 } )	
	
	 If ( ::cType == "D" )
		//-------------------------------------------------------------------
		// Define a estrutura dos campos padrão das dimensões.
		//-------------------------------------------------------------------
		AAdd( aField, { "_GRPEMP" , "C", 10, 0 } )
 		AAdd( aField, { "_CDUNEG" , "C", 10, 0 } )
 		AAdd( aField, { "_CDEMPR" , "C", 10, 0 } )	
	EndIf  

	//-------------------------------------------------------------------
	// Adiciona os campos do framework no modelo.
	//-------------------------------------------------------------------
	For nField := 1 To Len( aField )
		::AddField( AllTrim( ::cEntity ) + aField[nField][1], aField[nField][2], aField[nField][3], aField[nField][4] )
	Next nField
Return ::aField


//-------------------------------------------------------------------
/*/{Protheus.doc} FreeField  
Adiciona os campos livres no modelo de dados. 

@Return aField, Lista de campos. 

@author  Valdiney V GOMES
@since   20/01/2017
/*/
//------------------------------------------------------------------- 
Method FreeField() Class BIXModel
	Local aField 	:= {}
	Local nField	:= 0
	
	//-------------------------------------------------------------------
	// Identifica o tipo da entidade do modelo.
	//-------------------------------------------------------------------	
 	If ( ::cType == "F"  )
 		//-------------------------------------------------------------------
		// Define a estrutura dos campos livre das fatos.
		//-------------------------------------------------------------------
	 	AAdd( aField, { "_LIVRE0", "N", 16, 4 } )
	    AAdd( aField, { "_LIVRE1", "N", 16, 4 } )
	    AAdd( aField, { "_LIVRE2", "N", 16, 4 } )
	    AAdd( aField, { "_LIVRE3", "N", 16, 4 } )
	    AAdd( aField, { "_LIVRE4", "N", 16, 4 } )
	    AAdd( aField, { "_LIVRE5", "D", 08, 0 } )
	    AAdd( aField, { "_LIVRE6", "D", 08, 0 } )	 
		AAdd( aField, { "_LIVRE7", "D", 08, 0 } )	
		AAdd( aField, { "_LIVRE8", "C", 50, 0 } )
		AAdd( aField, { "_LIVRE9", "C", 50, 0 } ) 
	ElseIf( ::cType == "D" )
		//-------------------------------------------------------------------
		// Define a estrutura dos campos livre das dimensões.
		//-------------------------------------------------------------------
		AAdd( aField, { "_LIVRE0", "C", 50, 0 } )
	    AAdd( aField, { "_LIVRE1", "C", 50, 0 } )
	    AAdd( aField, { "_LIVRE2", "C", 50, 0 } )
	    AAdd( aField, { "_LIVRE3", "C", 50, 0 } )
	    AAdd( aField, { "_LIVRE4", "C", 50, 0 } )
	    AAdd( aField, { "_LIVRE5", "C", 50, 0 } )
	    AAdd( aField, { "_LIVRE6", "C", 50, 0 } )
		AAdd( aField, { "_LIVRE7", "C", 50, 0 } )
		AAdd( aField, { "_LIVRE8", "C", 50, 0 } )
		AAdd( aField, { "_LIVRE9", "C", 50, 0 } )
	EndIf  

	//-------------------------------------------------------------------
	// Adiciona os campos livres no modelo.
	//-------------------------------------------------------------------
	For nField := 1 To Len( aField )
		::AddField( AllTrim( ::cEntity ) + aField[nField][1], aField[nField][2], aField[nField][3], aField[nField][4] )
	Next nField
Return ::aField

//-------------------------------------------------------------------
/*/{Protheus.doc} GetUnifier  
Retorna os consolidadores configurados.

@Return aUnifier, Lista de consolidadores configurados.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method GetUnifier() class BIXModel
Return ::aUnifier

//-------------------------------------------------------------------
/*/{Protheus.doc} GetLookup  
Retorna os lookups configurados para cada campo. 

@Return aLookup, Lista de lookups configurados. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method GetLookup() class BIXModel
	Local oEntity		:= nil
	Local aBusinessKey	:= {}
	Local aLookupField	:= {}
	Local cEntity		:= ""
	Local _cFilial		:= ""
	Local cSurrogateKey	:= ""
	Local nField 		:= 0
	Local nLookup		:= 0
	Local nLookupField	:= 0
	Local lUnified		:= .F. 

	For nField := 1 To Len( ::aField )
		nLookup := AScan( ::aLookup, {|x| x[1] == ::aField[nField][LOOKUP] } )
		
		If( Empty( nLookup ) )
			//-------------------------------------------------------------------
			// Recupera o objeto da entidade do lookup.
			//-------------------------------------------------------------------	
			oEntity := BIXObject( ::aField[nField][LOOKUP] ) 
		
			If ! ( Empty( oEntity ) )	
				//-------------------------------------------------------------------
				// Recupera os atributos da entidade do lookup.
				//-------------------------------------------------------------------				
				cEntity 		:= oEntity:GetEntity()
				_cFilial		:= oEntity:GetFilial()
				cSurrogateKey	:= oEntity:GetModel():GetSK()
				aBusinessKey	:= oEntity:GetModel():GetBK()					
				aLookupField 	:= oEntity:GetModel():GetField()	
				
				//-------------------------------------------------------------------
				// Localiza o campo da surrogate key no modelo de dados.
				//-------------------------------------------------------------------										
				nLookupField 	:= AScan( aLookupField, {|x| x[1] == cSurrogateKey } )
				
				//-------------------------------------------------------------------
				// Identifica se o campo da surrogate key é válido.
				//-------------------------------------------------------------------			
				If ( Empty( nLookupField ) )
					UserException ( STR0001  + cSurrogateKey + STR0002 ) //"O campo "###" identificado como surrogate key não foi encontrado no modelo!"
				Else
					If ! ( aLookupField[nLookupField][KEY] )
						UserException ( STR0001 + cSurrogateKey + STR0003 ) //"O campo "###" identificado como surrogate key não é chave do modelo!"
					EndIf
				EndIf 

				//-------------------------------------------------------------------
				// Identifica se a chave da entidade é consolidada.
				//-------------------------------------------------------------------			
				lUnified := ! ( Empty( BIXGetUnifier( ::cEntity ) ) )

				//-------------------------------------------------------------------
				// Lista a entidade para lookup. 
				//-------------------------------------------------------------------				
				AAdd( ::aLookup, { cEntity, _cFilial, cSurrogateKey, aBusinessKey, lUnified } )

				//-------------------------------------------------------------------
				// Remove a referência do objeto. 
				//-------------------------------------------------------------------	
				FreeObj( oEntity )
			EndIf 
		EndIf 	
	Next nField	
Return ::aLookup

//-------------------------------------------------------------------
/*/{Protheus.doc} GetType
Retorna o tipo da entidade. 

@Return cType, Tipo da entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetType() Class BIXModel
Return ::cType

//-------------------------------------------------------------------
/*/{Protheus.doc} GetEntity
Retorna a entidade. 

@Return cEntity, Retorna a entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetEntity() Class BIXModel
Return ::cEntity

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSK 
Retorna o campo que armazena a surrogate key da entidade.  

@Return cSK, Campo que armazena a surrogate key da entidade. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method GetSK( ) Class BIXModel
Return ::cSK

//-------------------------------------------------------------------
/*/{Protheus.doc} GetBK  
Retorna o campo que armazena a business key da entidade. 

@Return aBK, Campo que armazena a business key da entidade.  

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method GetBK( ) Class BIXModel
Return ::aBK

//-------------------------------------------------------------------
/*/{Protheus.doc} GetField 
Retorna os campos do modelo de dados. 

@Return aField, Campos do modelo de dados. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method GetField( ) Class BIXModel
Return ::aField

//-------------------------------------------------------------------
/*/{Protheus.doc} IsSnapshot 
Indica se a entidade é extraída como snapshot. 

@Return IsSnapshot, lógico, Indica se a entidade é extraída como snapshot. 

@author  Valdiney V GOMES
@since   23/01/2017
/*/
//------------------------------------------------------------------- 
Method IsSnapshot( lSnapshot ) Class BIXModel
	If ! ( Empty( lSnapshot ) )
		::lSnapshot := lSnapshot
	EndIf
Return ::lSnapshot

//-------------------------------------------------------------------
/*/{Protheus.doc} IsMonthly 
Identifica se a entidade é extraída com período mensal. 

@Return IsMonthly, lógico, Identifica se a entidade é extraída com período mensal. 

@author  Valdiney V GOMES
@since   23/01/2017
/*/
//------------------------------------------------------------------- 
Method IsMonthly( lMonthly ) Class BIXModel
	If ! ( Empty( lMonthly ) )
		::lMonthly := lMonthly
	EndIf
Return ::lMonthly

//-------------------------------------------------------------------
/*/{Protheus.doc} HasUndefined 
Identifica se deve ser gerado o registro indefinido. 

@Return lUndefined, lógico, Identifica se deve ser gerado o registro indefinido. 

@author  Valdiney V GOMES
@since   23/01/2017
/*/
//------------------------------------------------------------------- 
Method HasUndefined( lUndefined ) Class BIXModel
	If ! ( Empty( lUndefined ) )
		::lUndefined := lUndefined
	EndIf
Return ::lUndefined

//-------------------------------------------------------------------
/*/{Protheus.doc} HasFormula 
Identifica se deve ser gerado o registro fórmula. 

@Return IsMonthly, lógico, Identifica se deve ser gerado o registro fórmula. 

@author  Valdiney V GOMES
@since   23/01/2017
/*/
//------------------------------------------------------------------- 
Method HasFormula( lFormula ) Class BIXModel
	If ! ( Empty( lFormula ) )
		::lFormula := lFormula
	EndIf
Return ::lFormula

//-------------------------------------------------------------------
/*/{Protheus.doc} HasShared 
Identifica se deve ser gerado o registro compartilhado. 

@Return lShared, lógico, Identifica se deve ser gerado o registro compartilhado. 

@author  Valdiney V GOMES
@since   23/01/2017
/*/
//------------------------------------------------------------------- 
Method HasShared( lShared ) Class BIXModel
	If ! ( Empty( lShared ) )
		::lShared := lShared
	EndIf
Return ::lShared

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy  
Destroi o objeto e libera a memória alocada. 

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Destroy() Class BIXModel
	aSize( ::aBK, 0 )
	aSize( ::aField, 0 )
	aSize( ::aLookup, 0 )
	aSize( ::aUnifier, 0 )

	::aBK			:= nil
	::aField		:= nil
	::aLookup		:= nil
	::aUnifier		:= nil
	::cSK			:= nil
	::cEntity		:= nil
	::cType			:= nil
	::cEntity		:= nil
	::cType			:= nil
	::lSnapshot		:= nil 
	::lMonthly		:= nil 
	::lUndefined	:= nil 
	::lFormula		:= nil 
	::lShared		:= nil 
Return nil