#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMEJSChart
Definição da classe HTMEJSChart

@author    2481 - Paulo R Vieira
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
class HTMEJSChart from HTMWidget
   	//Construtor
   	method HTMEJSChart() constructor

	method _new() constructor
    
   	//Métodos
	method doRefresh()
	
	method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMEJSChart
Cria uma nova instância de HTMEJSChart

@param     oOwner objeto pai
@author    2481 - Paulo R Vieira
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
method HTMEJSChart(aoRendered) class HTMEJSChart

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMEJSCHART")
   
   
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    2481 - Paulo R Vieira
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMEJSChart
  ::FControl := JQEJSChart():JQEJSChart(self)
return   
  

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Controla a renderização do objeto

@author    2481 - Paulo R Vieira
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMEJSChart
	local oControl := ::getControl()
	oControl:AxisTop := ::getRendered():getAxisTop()
	oControl:AxisLeft := ::getRendered():getAxisLeft()
	oControl:AxisBottom := ::getRendered():getAxisBottom()
	oControl:AxisRight := ::getRendered():getAxisRight()
	oControl:aAxises := ::getRendered():getAxises()
	oControl:aData := ::getRendered():getData()
return



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author    	2481 - Paulo R Vieira
@version   	P11
@since     	07/12/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class HTMEJSChart

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMEJSChart()
   if .F.
     _HTMEJSChart()
   endif
return