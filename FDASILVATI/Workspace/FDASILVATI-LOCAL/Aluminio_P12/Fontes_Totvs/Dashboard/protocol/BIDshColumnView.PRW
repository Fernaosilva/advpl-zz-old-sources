#include "bifwIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshColumnView
Objeto que representa uma coluna de uma visão/view do tipo Tabela

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
/*/
//-------------------------------------------------------------------------------------
Class BIDshColumnView from bifwObject
	
	data id
	data title
	data size
	data sorteable
	data searchable
	data align
	
	method BIDshColumnView() constructor
	method _new() constructor
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshColumnView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshColumnView() class BIDshColumnView
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHCOLUMNVIEW")
	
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
method _new() class BIDshColumnView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return