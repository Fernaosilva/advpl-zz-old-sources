#include "bifwIncs.ch"
#include "BIDshProtocol.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshAxisView
Objeto que representa um eixo de uma visão/view do tipo Gráfico

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
/*/
//-------------------------------------------------------------------------------------
Class BIDshAxisView from bifwObject
	
	data id
	data titleLeg
	data AxisMin
	data AxisMax
	data posAxisX
	data posAxisY
	data type
	data typeParm
	
	method BIDshAxisView() constructor
	method _new() constructor
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshAxisView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
@parameter	Id do Axis/Eixo
@parameter	titleLeg	título a ser apresentado na legenda
@parameter	position Posição na qual o eixo será apresentado
@parameter	type Tipo de Eixo
@parameter	typeParm Parâmetros extras requeridos para um tipo específico de eixo
@parameter	min Valor mínimo do eixo
@parameter	max Valor máximo do eixo
/*/
//-------------------------------------------------------------------------------------
method BIDshAxisView( id, titleLeg, position, type, typeParm, min, max ) class BIDshAxisView
	Local nInd

	default typeParm	:= ""
	default min			:= 0
	default max			:= 100

	::bifwObject()
	aAdd(::FClassesName, "BIDSHAXISVIEW")
	
	::id		:= id
	::titleLeg	:= titleLeg
	::AxisMin	:= min
	::AxisMax	:= max
	
	// verifica os tipos de posicionamentos para os eixos do gráfico
	position := aBIToken(position, " ", .F.)
	For nInd := 1 to len(position)
		If position[nInd] $ "x"+GRAPH_TOP+"x"+GRAPH_BOTTOM
			::posAxisX := strTran( position[nInd], "x", "" )
		ElseIf position[nInd] $ "y"+GRAPH_LEFT+"y"+GRAPH_RIGHT
			::posAxisY := strTran( position[nInd], "y", "" )
		Else
			ClassException BIDshAxisView Message STR0013 + position //"Elemento XML Position (Posicionamento do Eixo) informado erroneamente: " 
		EndIf
	Next
	
	// verifica os tipos de posicionamentos para os eixos do gráfico
	If type $ GRAPH_LINE+GRAPH_AREA+GRAPH_PIE+GRAPH_BAR+GRAPH_STACKED_BAR+GRAPH_CANDLESTICK+GRAPH_SCATTER+GRAPH_ANALOG_GAUGE+GRAPH_FLOATING_BAR+GRAPH_TREND+GRAPH_OPEN_HIGH_LOW_CLOSE+GRAPH_FUNCTION
		If type == GRAPH_FUNCTION .and. empty(typeParm)
			ClassException BIDshAxisView Message STR0014 //"Gráficos do tipo Function devem necessáriamente ser informada a função que será utilizada no Gráfico. Informe a função via nó typeParm do XML"
		EndIf
		::type		:= type
		::typeParm 	:= typeParm
	Else
		ClassException BIDshAxisView Message STR0015 + type //"Elemento XML (Tipo de Gráfico) informado erroneamente: "
	EndIf
	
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
method _new() class BIDshAxisView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return