#include 'totvs.ch'

//redefined in frameworkng.ch **************
#DEFINE __VALID_OBRIGAT__  'O'
#DEFINE __VALID_UNIQUE__   'U'
#DEFINE __VALID_FIELDS__   'F'
#DEFINE __VALID_BUSINESS__ 'B'
#DEFINE __VALID_ALL__      'OUFB'
#DEFINE __VALID_NONE__     ''
//******************************************

//------------------------------
// Força a publicação do fonte
//------------------------------
Function _NGFWError()
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} NGFWError
Classe responsavel por armazenar uma listagem de erros.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
/*/
//---------------------------------------------------------------------
CLASS NGFWError
	
	//METODOS PUBLICOS
	METHOD New() CONSTRUCTOR
	
	METHOD addError(cError)
	METHOD getErrorList()
	METHOD clearList()
	
	//METODOS PRIVADOS
	//--
	
	//ATRIBUTOS PUBLICOS
	//--
	
	//ATRIBUTOS PRIVADOS
	DATA aError AS Array

ENDCLASS

//---------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo inicializador da classe.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
METHOD New() CLASS NGFWError
	::aError := {}
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} addError
Metodo que adiciona um erro no objeto.

@param cError Descrição do erro.
@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
METHOD addError(cError) CLASS NGFWError
	aAdd(::aError,cError)
Return Nil

//---------------------------------------------------------------------
/*/{Protheus.doc} getErrorList
Método que retorna a lista completa de erros.

@author Felipe Nathan Welter
@author Vitor Emanuel Batista
@since 22/06/2012
@version P12
@return array Lista dos erros gerados.
/*/
//---------------------------------------------------------------------
METHOD getErrorList() CLASS NGFWError
Return ::aError

//---------------------------------------------------------------------
/*/{Protheus.doc} getErrorList
Metodo que limpa a lista de erros.

@author Felipe Nathan Welter
@since 17/04/2013
@version P12
@return Nil
/*/
//---------------------------------------------------------------------
METHOD clearList() CLASS NGFWError
	::aError := {}
Return Nil