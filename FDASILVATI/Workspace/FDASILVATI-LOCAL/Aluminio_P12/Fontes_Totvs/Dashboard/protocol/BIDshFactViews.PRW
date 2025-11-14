#include "bifwIncs.ch"
#include "BIDshProtocol.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshFactViews
Fábrica dos tipos de visões utilizadas no Dashboard. Tabela ou Gráfico.

@author		2481 - Paulo R Vieira
@version	P11 
@since		03/11/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshFactViews from bifwObject
	
	method BIDshFactViews() constructor
	method _new() constructor
	
	method getViewProtocol(viewType)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshFactViews
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshFactViews() class BIDshFactViews
	
	::bifwObject()
	aAdd(::FClassesName, "BIDSHFACTVIEWS")
	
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
method _new() class BIDshFactViews
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getViewProtocol
Retorna uma view com base no viewType passado como parâmetro

@author		2481 - Paulo R Vieira
@version	P11 
@since		03/11/2009
@return    	Instância do tipo específico de BIDshView
@paramater 	viewType, tipo de Visão do protocolo
@see       	Connector
/*/
//-------------------------------------------------------------------------------------
method getViewProtocol(viewType) class BIDshFactViews
	
	Local view
	
	If viewType == VIEW_TABLE
		view := BIDshTableView():BIDshTableView()
	ElseIf viewType == VIEW_GRAPH
		view := BIDshGraphView():BIDshGraphView()
	Else
		ClassException BIDshFactViews Message STR0009 + viewType //"Tipo de Visão informado erroneamente: " 
	EndIf
	
return view