#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshGraphPropsView
Objeto contendo todos as propriedades de uma visão/view do tipo Gráfico

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
/*/
//-------------------------------------------------------------------------------------
Class BIDshGraphPropsView from BIDshPropsView
	
	data axisTop
	data axisBottom
	data axisLeft
	data axisRight
	
	data axises
	
	method BIDshGraphPropsView() constructor
	method _new() constructor
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshGraphPropsView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshGraphPropsView() class BIDshGraphPropsView
	
	::BIDshPropsView()
	aAdd(::FClassesName, "BIDSHGRAPHPROPSVIEW")
	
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
method _new() class BIDshGraphPropsView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return