#include "bifwIncs.ch"
#include "BIDshProtocol.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshOperation
Objeto contendo todos os parâmetros de uma operação/comando utilizado no protocolo entre
o dashboard e outras aplicações

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
/*/
//-------------------------------------------------------------------------------------
Class BIDshOperation from bifwObject
	
	data commands
	data viewID
	data viewType
	data oService
	
	method BIDshOperation(viewID, viewType) constructor
	method _new() constructor
	method addCommand(cCommand, xValue)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshOperation
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
@parameter	ID da Visão aonde ocorreu o evento
@parameter	Tipo de Visão aonde ocorreu o evento
/*/
//-------------------------------------------------------------------------------------
method BIDshOperation(viewID, viewType) class BIDshOperation
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHOPERATION")
	
	::commands		:= {}
	::viewID		:= viewID
	::viewType		:= viewType
	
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
method _new() class BIDshOperation
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Método responsável por adicionar um comando a lista de comandos a serem executados na
aplicação externa

@author		2481 - Paulo R Vieira
@version	P11
@since		02/12/2009
@parameter	Comando a ser adicionado
@parameter	Valor para o comando ou um objeto do tipo BIDshExprView
@see		Comandos em BIDshProtocol.ch
/*/
//-------------------------------------------------------------------------------------
method addCommand(cCommand, xValue) class BIDshOperation
	
	default xValue := ""
	
	If valType(xValue) == "C"
		xValue := BIDshExprView():BIDshExprView(0, EXPR_COMMAND, xValue)
	EndIf
	aAdd(::commands, { cCommand, xValue })
	
return