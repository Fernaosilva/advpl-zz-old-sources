#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshAttrPropsView
Objeto que representa uma coluna de uma visão/view do tipo Tabela

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
/*/
//-------------------------------------------------------------------------------------
Class BIDshAttrPropsView from bifwObject
	
	data id
	data desc
	data expression
	data applied
	data lReadOnly
	
	method BIDshAttrPropsView() constructor
	method _new() constructor
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshAttrPropsView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshAttrPropsView() class BIDshAttrPropsView
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHATTRPROPSVIEW")
	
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
method _new() class BIDshAttrPropsView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return