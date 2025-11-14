#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshPropsView
Objeto contendo todos as propriedades de uma visão/view

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
/*/
//-------------------------------------------------------------------------------------
Class BIDshPropsView from bifwObject
	
	data title
	data drillDown
	data drillUp
	data pageNext
	data pagePrev
	data refresh
	
	data filters
	
	method BIDshPropsView() constructor
	method _new() constructor
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshPropsView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshPropsView() class BIDshPropsView
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHPROPSVIEW")
	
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
method _new() class BIDshPropsView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return