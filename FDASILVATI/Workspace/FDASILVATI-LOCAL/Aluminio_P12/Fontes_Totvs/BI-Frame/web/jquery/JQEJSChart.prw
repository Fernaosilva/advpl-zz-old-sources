#include "mvcIncs.ch"
#include "BIDshProtocol.ch"
#include "bifjqejsch.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQEJSChart
Definição classe para renderização de gráficos da biblioteca EJSChart

@author		2481 - Paulo R Vieira
@version	P11 
@since		04/12/2009
/*/
//-------------------------------------------------------------------------------------
class JQEJSChart from JQObject
	data AxisTop
	data AxisLeft
	data AxisBottom
	data AxisRight
	data aAxises
	data aData
	
	//Construtor
	method JQEJSChart() constructor
	method _new() constructor
	
	method build()
	method doRefresh()
	
	//Destrutor
	method _endJQEJSChart()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} JQEJSChart
Cria uma nova instância de JQEJSChart

@author		2481 - Paulo R Vieira
@version	P11 
@since		04/12/2009
/*/
//-------------------------------------------------------------------------------------
method JQEJSChart(aoHtmOwner) class JQEJSChart
	
	::JQObject(aoHtmOwner)
	
	aAdd(::FClassesName, "JQEJSCHART")
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endJQEJSChart
Finaliza a instância de JQEJSChart

@author		2481 - Paulo R Vieira
@version	P11 
@since		04/12/2009
/*/
//-------------------------------------------------------------------------------------
method _endJQEJSChart class JQEJSChart
	
	::_endJQObject(aoHtmOwner)
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		2481 - Paulo R Vieira
@version	P11 
@since		04/12/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class JQEJSChart

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} build
Envia o código de construção

@author		2481 - Paulo R Vieira
@version	P11 
@since		04/12/2009
/*/
//-------------------------------------------------------------------------------------
method build() class JQEJSChart
	wiHttpSend("$("+ASPAS_D+"<div id='" + wiStr2Js( ::FObjID ) + "'></div>"+ASPAS_D+")")
	wiHttpSend(".appendTo('#" + wiStr2Js( ::getParentControl():FObjID ) +"')")
	wiHttpSend(".addClass('wi-" + lower( wiStr2Js( ::className() ) ) +"')")
	
	_Super:build()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualização do objeto

@version	P11
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class JQEJSChart

	Local nInd, nInd2, aParms, aAux
	Local cJSCode := ""
 	
	wiHttpSend("$('#" + wiStr2Js( ::FObjID )  +"').html('')")
	
	cJSCode += '' +CRLF+;
		'	EJSC.STRINGS = {' +CRLF+;
		'   	building_message: "' + STR0001 + '",' +CRLF+;				//###Construindo...
	   '    	max_zoom_message: "' + STR0002 + '",' +CRLF+;			//###Ops, zoom maximo
    	'    	drawing_message: "' + STR0003 + '",' +CRLF+;					//###Aguarde...
      '		chart_legend_title: "' + STR0004 + '",' +CRLF+;		   //###Legenda
	   '    	y_axis_caption: "' + STR0005 + '",' +CRLF+;				//###Eixo Y
    	'    	x_axis_caption: "' + STR0006 + '"' +CRLF+;					//###Eixo X
	   '	};' +CRLF
    
    cJScode += '' +CRLF+;
	 	'	var props = {' +CRLF+;
	   '   	show_legend: false,' +CRLF+;
	   '   	axis_top: 	{ caption: "' + ::AxisTop + '" },' +CRLF+;
		'   	axis_left: 	{ caption: "' + ::AxisLeft + '" },' +CRLF+;
		'   	axis_bottom:{ caption: "' + ::AxisBottom + '" },' +CRLF+;
		'   	axis_right: { caption: "' + ::AxisRight + '" },' +CRLF+;
		'		show_titlebar: false' +CRLF+;
		'	};'+CRLF
	
	cJSCode += '	var chart = new EJSC.Chart("'+wiStr2Js( ::FObjID )+'", props);'+CRLF
	cJSCode += '	var dados, handlerAxis, propsAxis, serie;'+CRLF
	
	For nInd := 1 to len(::aAxises)
		oAxis := ::aAxises[nInd]

		cJSCode += '	dados = ['
		aEval(::aData[nInd], {|x| cJSCode += "			['" + wiStr2Js(x[1]) + "', '" + wiStr2Js(x[2]) + "'],"+CRLF})
		cJSCode := left(cJSCode, len(cJSCode)-3)
		cJSCode += '	];'+CRLF
		
		cJSCode += '	handlerAxis = new EJSC.ArrayDataHandler(dados);'+CRLF
		
		cJSCode += '	propsAxis = {'+CRLF+;
			'				title: "' + oAxis:TitleLeg + '"'+CRLF+;
    		'			};'+CRLF                                                  	

		cJSCode += 'propsAxis.min = ' + cBiStr(oAxis:AxisMin) + ';'+CRLF
		cJSCode += 'propsAxis.max = ' + cBiStr(oAxis:AxisMax) + ';'+CRLF

		
		If oAxis:Type == GRAPH_LINE
			cJSCode += '		serie = new EJSC.LineSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_AREA
			cJSCode += '		serie = new EJSC.AreaSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_PIE
			cJSCode += '		serie = new EJSC.PieSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_BAR
			cJSCode += '		serie = new EJSC.BarSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_STACKED_BAR
			cJSCode += '		serie = new EJSC.StackedBarSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_CANDLESTICK
			cJSCode += '		serie = new EJSC.CandlestickSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_SCATTER
			cJSCode += '		serie = new EJSC.ScatterSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_ANALOG_GAUGE
			cJSCode += '	propsAxis.needle = {'+CRLF+;
						'			color				: "rgb(127,169,193)",'+CRLF+;
						'			opacity 			: 100,'+CRLF+;
						'			borderColor		: "rgb(0,0,0)",'+CRLF+;
						'			borderOpacity	: 100,'+CRLF+;
						'			borderWidth    : 1,'+CRLF+;
						'			size          	: 5'+CRLF+;
						'		};'+CRLF+;
						'		propsAxis.axis = {'+CRLF+;
						'			color          			: "rgb(236,243,249)",'+CRLF+;
						'           innerBorderVisible  	: false,'+CRLF+;
						'           opacity          		: 100,'+CRLF+;
						'           outerBorderColor    	: "rgb(127,169,193)",'+CRLF+;
						'           outerBorderOpacity  	: 100,'+CRLF+;
						'           outerBorderWidth    	: 2,'+CRLF+;
						'           outerBorderVisible  	: true,'+CRLF+;
						'           thickness        		: 10'+CRLF+;
						'		};'+CRLF+;
						'		propsAxis.range = {'+CRLF+;
						'			borderColor 	: "rgb(0,0,0)",'+CRLF+;
						'			borderOpacity 	: 50,'+CRLF+;
						'			borderWidth 	: 1,'+CRLF+;
						'			offset 			: 5,'+CRLF+;
						'			style 			: "pie",'+CRLF+;
						'			thickness		: 15'+CRLF+;
						'		};'+CRLF

			cJSCode += '		propsAxis.ranges = [   '+CRLF
						
			aParms := oAxis:typeParm
			For nInd2 := 1 to len(aParms)
				If lower(aParms[nInd2, 1]) == "ranges"
					aAux := aBIToken(aParms[nInd2, 2], "|", .F.)
					cJSCode += '			["'+aAux[1]+'","'+aAux[2]+'","'+aAux[3]+'"],'+CRLF
				EndIf
			Next

			cJSCode := left(cJSCode, len(cJSCode)-3)

			cJSCode += '		];'+CRLF
			
			cJSCode += '		serie = new EJSC.AnalogGaugeSeries(handlerAxis, propsAxis);'+CRLF
			
		ElseIf oAxis:Type == GRAPH_FLOATING_BAR
			cJSCode += '		serie = new EJSC.FloatingBarSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_TREND
			cJSCode += '		serie = new EJSC.TrendSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_OPEN_HIGH_LOW_CLOSE
			cJSCode += '		serie = new EJSC.OpenHighLowCloseSeries(handlerAxis, propsAxis);'+CRLF
		ElseIf oAxis:Type == GRAPH_FUNCTION
			cJSCode += '		serie = new EJSC.FunctionSeries(' + oAxis:TypeParm + ', propsAxis);'+CRLF
		EndIf
		
		cJSCode += '		chart.addSeries(serie);'+CRLF
	Next
	
	wiHttpSend(cJSCode)
 	
 	_Super:doRefresh()
 	
return	

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _JQEJSChart()
	if .F.
		_JQEJSChart()
	endif
return