#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshTablePropsView
Objeto contendo todos as propriedades de uma visão/view do tipo Tabela

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
/*/
//-------------------------------------------------------------------------------------
Class BIDshTablePropsView from BIDshPropsView
	
	data alerts
	
	data cols
	
	method BIDshTablePropsView() constructor
	method _new() constructor
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshTablePropsView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshTablePropsView() class BIDshTablePropsView
	
	::BIDshPropsView()
	aAdd(::FClassesName, "BIDSHTABLEPROPSVIEW")
	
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
method _new() class BIDshTablePropsView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return