#include "bifwIncs.ch"
#include "BIDshProtocol.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshExprView
Objeto que representa um elemento de expressões para alertas e filtros.

@author		2481 - Paulo R Vieira
@version	P11 
@since		16/11/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshExprView from bifwObject
	
	data id
	data type
	data value
	
	method BIDshExprView(id, type, value) constructor
	method _new() constructor
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshExprView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		16/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshExprView(id, type, value) class BIDshExprView
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHEXPRVIEW")
	
	type := upper(type)
	
	If !(type $ EXPR_TEXT+EXPR_LABEL+EXPR_SPAN+EXPR_DATE+EXPR_EDIT+EXPR_CHECKBOX+EXPR_RADIO+EXPR_COMBOBOX+EXPR_COMMAND)
		ClassException BIDshExprView Message STR0016 + type //"Tipo de Comando errado: " 
	EndIf
	
	::id 	:= id
	::type	:= type
	::value	:= value
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Construtor para única utilização interna pelo framework MVC.
NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização.

@author		2481 - Paulo R Vieira
@version	P11
@since		24/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method _new() class BIDshExprView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return