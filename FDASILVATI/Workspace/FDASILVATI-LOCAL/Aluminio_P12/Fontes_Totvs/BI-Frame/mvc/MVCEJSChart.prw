#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCEJSChart
Componente visual Chart

@author		2481 - Paulo R Vieira
@version	P11
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------
class MVCEJSChart from MVCWidget
	data AxisTop	As Property
	data AxisLeft	As Property
	data AxisBottom As Property
	data AxisRight	As Property
	data Axises		As Property
	data Data		As Property
	
	//Construtor
	method MVCEJSChart() constructor
	method _new() constructor
	method _endMVCEJSChart()

	method doRender()
  method initRender()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCEJSChart
Cria uma nova instância de MVCEJSChart

@param     oOwner objeto pai
@param     oContainer container
@author    2481 - Paulo R Vieira
@version   P11 
@since	   07/12/2009
/*/
//-------------------------------------------------------------------------------------
method MVCEJSChart( cName ) class MVCEJSChart

	::MVCWidget( cName )

	aAdd( ::FClassesName, "MVCEJSChart" )

  ::setHeight( VW_WIDGET_LBL_HEIGHT )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCEJSChart
Finaliza a instância de MVCEJSChart

@author    2481 - Paulo R Vieira
@version   P11 
@since	   07/12/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCEJSChart() class MVCEJSChart

  ::_endMVCWidget()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    2481 - Paulo R Vieira
@version   P11 
@since	   07/12/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCEJSChart
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newChart(self)
  endif

return

method doRender() class MVCEJSChart
  
  ::getRender():render()  

return

method getAxisTop() class MVCEJSChart
return ::FAxisTop

method setAxisTop(xValue) class MVCEJSChart
	::FAxisTop := xValue
return

method getAxisLeft() class MVCEJSChart
return ::FAxisLeft

method setAxisLeft(xValue) class MVCEJSChart
	::FAxisLeft := xValue
return 

method getAxisBottom() class MVCEJSChart
return ::FAxisBottom

method setAxisBottom(xValue) class MVCEJSChart
	::FAxisBottom := xValue
return 

method getAxisRight() class MVCEJSChart
return ::FAxisRight

method setAxisRight(xValue) class MVCEJSChart
	::FAxisRight := xValue
return 

method getAxises() class MVCEJSChart
return ::FAxises

method setAxises(xValue) class MVCEJSChart
	::FAxises := xValue
return 

method getData() class MVCEJSChart
return ::FData

method setData(xValue) class MVCEJSChart
	::FData := xValue
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		2481 - Paulo R Vieira
@version	P11 
@since		07/12/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCEJSChart

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCEJSChart()
	if .F.
    	_MVCEJSChart()
	endif
return