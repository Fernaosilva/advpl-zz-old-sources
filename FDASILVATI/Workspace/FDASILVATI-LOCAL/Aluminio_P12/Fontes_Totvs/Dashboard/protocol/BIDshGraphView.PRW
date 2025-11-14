#include "bifwIncs.ch"
#include "BIDshProtocol.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshGraphView
Visão do tipo Gráfico utilizada no Dashboard.

@author		2481 - Paulo R Vieira
@version	P11 
@since		03/11/2009

/*/
//-------------------------------------------------------------------------------------
Class BIDshGraphView from BIDshView
	
	method BIDshGraphView() constructor
	method _new() constructor
	
	method bindDefinition(oXml)
	method bindData(oXml)
	
EndClass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshGraphView
Inicializa uma nova instancia.

@author		2481 - Paulo R Vieira
@version	P11
@since		09/11/2009
@return    	Instância do objeto
/*/
//-------------------------------------------------------------------------------------
method BIDshGraphView() class BIDshGraphView
	
	::BIDshView(VIEW_GRAPH)
	aAdd(::FClassesName, "BIDSHGRAPHVIEW")
	
	::viewType	:= VIEW_GRAPH
	::definition:= BIDshGraphPropsView():BIDshGraphPropsView()
	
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
method _new() class BIDshGraphView
	//este método NÃO DEVE FAZER NADA e NEM SER UTILIZADO fora da serialização
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bindDefinition
Esté método será responsável por recuperar a definição do arquivo XML e setar no objeto da
propriedade definition para esta visão

@author		2481 - Paulo R Vieira
@version	P11
@since		11/11/2009
@parameter	Objeto XML cotendo a definição para esta visão
/*/
//-------------------------------------------------------------------------------------
method bindDefinition(oXml) class BIDshGraphView
                 
	Local oAux
	Local aParms := {}
	Local axises
	Local nInd
	Local nInd2
	Local nMinimo
	Local nMaximo 
	
	_Super:bindDefinition(oXml)
	
	::definition:AxisTop 	:= BIDshRetrieveNode(oXml, "_AXISTOP")
	::definition:AxisLeft 	:= BIDshRetrieveNode(oXml, "_AXISLEFT")
	::definition:AxisBottom := BIDshRetrieveNode(oXml, "_AXISBOTTOM")
	::definition:AxisRIGHT	:= BIDshRetrieveNode(oXml, "_AXISRIGHT")
	
	// validação pelo nó de eixos
	BIDshRetrieveNode(oXml, "_AXISES")
	
	axises := XmlChildEx(oXml:_AXISES, "_AXIS")
	If valType(axises) == "U"
		ClassException BIDshGraphView Message STR0012 //"Não é permitido Visão do Tipo Gráfico sem NENHUM EIXO"
	ElseIf valType(axises) == "O"
		axises := { axises }
	EndIf
	
	::definition:Axises := {}
	For nInd := 1 to len(axises)
		oAux := BIDshRetrieveNode(axises[nInd], "_TYPEPARM", .T., .F.)
		If valType(oAux) == "O"
			aParms := BIDshRetrieveNode(oAux:_PARAMETERS, "_PARAMETER", , .F.)
			aParms := iif(valType(aParms) == "O", {aParms}, aParms)
			
			For nInd2 := 1 to len(aParms)
				aParms[nInd2] := { BIDshRetrieveNode(aParms[nInd2], "_NAME"), BIDshRetrieveNode(aParms[nInd2], "_VALUE") }
			Next
		EndIf
		  
		nMinimo := BIDshRetrieveNode(axises[nInd], "_MIN", .T.)
		nMaximo := BIDshRetrieveNode(axises[nInd], "_MAX", .T.)
		
		oAxis := BIDshAxisView():BIDshAxisView(; 
				BIDshRetrieveNode(axises[nInd], "_ID"),;
				BIDshRetrieveNode(axises[nInd], "_TITLELEG"),;
				BIDshRetrieveNode(axises[nInd], "_POSITION"),;
				BIDshRetrieveNode(axises[nInd], "_TYPE"),;
				aParms,;
				Iif(ValType(nMinimo) == "N", nMinimo, 0  ),;
				Iif(ValType(nMaximo) == "N", nMaximo, 100 ))

		aAdd( ::definition:Axises, oAxis )
	Next
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} bindData
Esté método será responsável por recuperar os dados do arquivo XML e setar no objeto da
propriedade cData para esta visão

@author		2481 - Paulo R Vieira
@version	P11
@since		11/11/2009
@parameter	Objeto XML cotendo a definição para esta visão
/*/
//-------------------------------------------------------------------------------------
method bindData(oXml) class BIDshGraphView
	
	Local nInd, nInd2, nAxises := 0, aAxises, oAxis, nXY, aXY
	
	// validação pelo nó de linhas
	BIDshRetrieveNode(oXml, "_AXISES")
	aAxises := XmlChildEx(oXml:_AXISES, "_AXIS")
	
	if valType(aAxises) == "O"
		aAxises := { aAxises }
	EndIf
	
	nAxises := len(aAxises)
	::data := Array(nAxises)
	For nInd := 1 to nAxises
		oAxis := aAxises[nInd]
		
		aXY := XmlChildEx(oAxis:_XYS, "_XY")

		If valType(aXY) == "O"
			aXY := { aXY }
		EndIf
		
		nXY := len(aXY)
		::data[nInd] := Array(nXY)
		For nInd2 := 1 to nXY
			::data[nInd, nInd2] := { XmlChildEx(aXY[nInd2], "_X"):TEXT, XmlChildEx(aXY[nInd2], "_Y"):TEXT }
		Next
	Next
	
return