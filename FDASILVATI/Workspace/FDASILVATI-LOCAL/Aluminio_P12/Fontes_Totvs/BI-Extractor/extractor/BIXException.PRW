#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXException
Classe para controle de erros

@author  BI TEAM
@version P11 
@since   06/04/2011
/*/
//-------------------------------------------------------------------
Class BIXException
	data oError
	data lError
	data cErrorMsg

	method BIXException() constructor
	method clearError()
	method setError()
	method hasError()
	method getError()
	method getErrorMsg() 
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXException
Construtor

@author  BI TEAM
@version P11 
@since   06/04/2011
/*/
//-------------------------------------------------------------------
method BIXException() class BIXException
	::clearError()
return

//-------------------------------------------------------------------
/*/{Protheus.doc} setError
Define ocorrência de erro

@author  BI TEAM
@version P11 
@since   06/04/2011
/*/
//-------------------------------------------------------------------
method setError(oE) class BIXException
	::oError 	:= oE
	::lError 	:= .T.
	::cErrorMsg := oE:ErrorStack
return

//-------------------------------------------------------------------
/*/{Protheus.doc} clearError
Limpa ocorrência de erro

@author  BI TEAM
@version P11 
@since   06/04/2011
/*/
//-------------------------------------------------------------------
method clearError() class BIXException
	::oError := nil
	::lError := .F.
return

//-------------------------------------------------------------------
/*/{Protheus.doc} hasError
Verifica ocorrência de erro

@author  BI TEAM
@version P11 
@since   06/04/2011
/*/
//-------------------------------------------------------------------
method hasError() class BIXException
return ::lError

//-------------------------------------------------------------------
/*/{Protheus.doc} getError
Retorna objeto de erro

@author  BI TEAM
@version P11 
@since   06/04/2011
/*/
//-------------------------------------------------------------------
method getError() class BIXException
return ::oError

//-------------------------------------------------------------------
/*/{Protheus.doc} getError
Retorna objeto de erro

@author  BI TEAM
@version P11 
@since   06/04/2011
/*/
//-------------------------------------------------------------------
method getErrorMsg() class BIXException
return ::cErrorMsg