#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXENTITY.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntity
Representa uma entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Class BIXEntity
	Data oModel 
	Data aApp
	Data cType
	Data cEntity
	Data _cFilial
	Data cTable
	Data cTitle

	Method New( cType, cEntity, cTitle, cTable, aApp ) CONSTRUCTOR
	Method Go( aParameters )
	Method Runner( cDateFrom, cDateTo )
	Method Model( ) 
	Method Filial( )
	Method SetEntity( cEntity )
	Method SetType( cType )
	Method SetTable( cTable )
	Method SetApp( aApp )
	Method SetTitle( cTitle )
	Method GetModel( )
	Method GetFilial( )
	Method GetEntity( )
	Method GetType( )
	Method GetTable( )
	Method GetApp() 
	Method GetTitle( )
	Method Destroy( )
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Método contrutor.
  
@param cType, caracter, Tipo da entidade (fato ou dimensão).
@param cEntity, caracter, Nome da entidade.
@param cTable, caracter, Tabela origem da entidade no Protheus.
@param aApp, array, Tabela origem da entidade no Protheus.
@param cTitle, caracter, Descrição da entidade.
@Return Self, Instância da Classe. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method New( cType, cEntity, cTitle, cTable, aApp ) Class BIXEntity
	Default aApp	:= {}
	Default cType	:= ""
	Default cEntity	:= ""
	Default cTitle	:= ""
	Default cTable	:= ""

	::cType		:= cType
	::cEntity	:= cEntity
	::cTitle	:= cTitle
	::aApp		:= aApp
	::cTable	:= cTable
	
	If ( Empty( cType ) .Or.  Empty( cEntity ) .Or. Empty( cTitle ) )
		UserException ( STR0001 ) //"Os parâmetros obrigatórios da entidade não foram preenchidos!"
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
Method SetEntity( cEntity ) Class BIXEntity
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
Method SetType( cType ) Class BIXEntity
	Default cType := ""
	
	::cType := cType
Return ::cType

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTable
Tabela origem da entidade. 

@param cTable, Tabela origem da entidade.
@Return cTable, Tabela origem da entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method SetTable( cTable ) Class BIXEntity
	Default cTable := ""
	
	::cTable := cTable
Return ::cTable

//-------------------------------------------------------------------
/*/{Protheus.doc} SetApp
App da entidade. 

@param aApp, App da entidade.
@Return aApp, App da entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method SetApp( aApp ) Class BIXEntity
	Default aApp := ""
	
	::aApp := aApp
Return ::aApp

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTitle
Título da entidade. 

@param cTable, Título da entidade.
@Return cTable, Título da entidade.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method SetTitle( cTitle ) Class BIXEntity
	Default cTitle := ""
	
	::cTitle := cTitle
Return ::cTitle

//-------------------------------------------------------------------
/*/{Protheus.doc} Go
Executa o processo de extração. 

@param aParameters, array, Parâmetros para execução

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method Go( aParameters ) Class BIXEntity
Return nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} Runner
Executa a extração dos dados da entidade. 

@param cDateFrom, caracter, Período inicial de extração.
@param cDateTo, caracter, Período final de extração.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method Runner( cDateFrom, cDateTo ) Class BIXEntity
Return nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} Model
Define o modelo de dados da entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method Model() Class BIXEntity
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} Filial
Define a regra de filial para a entidade. 

@Return _cFilial, Filial da entidade.  

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method Filial() Class BIXEntity
	Local _cFilial := ""
	
	If ! ( Empty( ::cTable ) )
		_cFilial := xFilial( ::cTable )
	EndIf
Return _cFilial

//-------------------------------------------------------------------
/*/{Protheus.doc} GetType
Retorna o tipo da entidade. 

@Return cType, Tipo da entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetType() Class BIXEntity
Return ::cType

//-------------------------------------------------------------------
/*/{Protheus.doc} GetEntity
Retorna a entidade. 

@Return cEntity, Entidade. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetEntity() Class BIXEntity
Return ::cEntity

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTable
Retorna a tabela de origem da entidade no Protheus

@Return cTable, Tabela de origem da entidade no Protheus.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetTable() Class BIXEntity
Return ::cTable

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTitle
Retorna o título da entidade. 

@Return cTitle, Título da entidade.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetTitle() Class BIXEntity
Return ::cTitle

//-------------------------------------------------------------------
/*/{Protheus.doc} GetApp
Retorna o app da entidade. 

@Return cApp, App da entidade.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetApp() Class BIXEntity
Return ::aApp

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFilial
Retorna a filial da entidade. 

@Return _cFilial, Filial da entidade.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetFilial( ) Class BIXEntity
	If( Empty( ::_cFilial ) )
		::_cFilial := ::Filial()
	EndIf
Return ::_cFilial

//-------------------------------------------------------------------
/*/{Protheus.doc} GetModel
Retorna o modelo de dados da entidade. 

@Return oModel, Modelo de dados da entidade.

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method GetModel()  Class BIXEntity
	If( Empty( ::oModel ) )
		::oModel := ::Model()
	EndIf
Return ::oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Destroi o objeto e libera a memória alocada. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//-------------------------------------------------------------------
Method Destroy() Class BIXEntity
	aSize( ::aApp, 0 )
	
	If( ! Empty( ::oModel ) )
		::oModel:Destroy()
	EndIf
	
	::aApp		:= nil
	::oModel	:= nil
	::cType		:= nil
	::cEntity	:= nil
	::cTable	:= nil
	::cTitle	:= nil
Return nil