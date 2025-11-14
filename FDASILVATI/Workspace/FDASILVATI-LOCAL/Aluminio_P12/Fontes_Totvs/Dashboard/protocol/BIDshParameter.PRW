#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshConnection
Abastração de um parâmetro necessário na conexão com uma aplicação externa.

@author		2481 - Paulo R Vieira
@version	P11
@since		04/12/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshParameter from bifwObject
	
	data Name
	data Description
	data Type
	data Required
	data DefaultValue
	data aOptions
	data cValue
	
	method BIDshParameter(name, description, type, required, defaultValue, cValue) constructor
	method _new() constructor
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshParameter
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		04/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshParameter(name, description, type, required, defaultValue, options, cValue) class BIDshParameter
 	
    ::bifwObject()
	aAdd(::FClassesName, "BIDSHPARAMETER")
	
	::Name 			:= name
	::description 	:= description
	::Type			:= type
	::Required		:= required
	::DefaultValue	:= defaultValue
	::aOptions		:= options
	::cValue		:= cValue
	
	default ::description 	:= name
	default ::Type			:= "String"
	default ::Required		:= "true"
	default ::DefaultValue 	:= ""
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Construtor para única utilização interna pelo framework MVC.
NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização.

@author		2481 - Paulo R Vieira
@version	P11
@since		04/12/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method _new() class BIDshParameter
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return