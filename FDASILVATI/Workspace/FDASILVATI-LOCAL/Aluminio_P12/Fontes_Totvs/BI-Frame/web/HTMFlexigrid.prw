#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMFlexigrid
Definição da classe HTMFlexigrid

@author    2481 - Paulo R Vieira
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
class HTMFlexigrid from HTMWidget
   	//Construtor
   	method HTMFlexigrid() constructor

	method _new() constructor
    
   	//Métodos
	method doRefresh()
	
	method initControl()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} HTMFlexigrid
Cria uma nova instância de HTMFlexigrid

@param     oOwner objeto pai
@author    2481 - Paulo R Vieira
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
method HTMFlexigrid(aoRendered) class HTMFlexigrid

   paramtype 0 var aoRendered as object
   
   ::HTMWidget(aoRendered)
   aAdd(::FClassesName, "HTMFLEXIGRID")
  
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    2481 - Paulo R Vieira
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class HTMFlexigrid
  ::FControl := JQFlexigrid():JQFlexigrid(self)
return   
  

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Controla a renderização do objeto

@author    2481 - Paulo R Vieira
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class HTMFlexigrid
  local oControl := ::getControl()
  oControl:aCols := ::getRendered():getColumns()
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
method _new() class HTMFlexigrid

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _HTMFlexigrid()
   if .F.
     _HTMFlexigrid()
   endif
return