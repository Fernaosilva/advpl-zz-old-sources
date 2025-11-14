#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCFlexigrid
Componente visual Chart

@author		2481 - Paulo R Vieira
@version	P11
@since		07/12/2009
/*/
//-------------------------------------------------------------------------------------
class MVCFlexigrid from MVCWidget
	data Columns	As Property
	data Data		As Property
	
	//Construtor
	method MVCFlexigrid() constructor
	method _new() constructor
	method _endMVCFlexigrid()

	method doRender()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCFlexigrid
Cria uma nova instância de MVCFlexigrid

@param     oOwner objeto pai
@param     oContainer container
@author    2481 - Paulo R Vieira
@version   P11 
@since	   08/12/2009
/*/
//-------------------------------------------------------------------------------------
method MVCFlexigrid( cName ) class MVCFlexigrid

	::MVCWidget( cName )

	aAdd( ::FClassesName, "MVCFlexigrid" )

   ::setHeight( VW_WIDGET_LBL_HEIGHT )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCFlexigrid
Finaliza a instância de MVCFlexigrid

@author    2481 - Paulo R Vieira
@version   P11 
@since	   08/12/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCFlexigrid() class MVCFlexigrid

  if !isNull(::FColumns)
	  ::FColumns:_end()
	  ::FColumns := nil
  endif
	::FData := nil

	::_endMVCWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    2481 - Paulo R Vieira
@version   P11 
@since	   08/12/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCFlexigrid
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newTable(self)
  endif
  ::FRender:render()  

return

method getColumns() class MVCFlexigrid
return ::FColumns

method setColumns(xValue) class MVCFlexigrid
	::FColumns := xValue
return

method getData() class MVCFlexigrid
return ::FData

method setData(xValue) class MVCFlexigrid
	::FData := xValue
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		2481 - Paulo R Vieira
@version	P11 
@since		08/12/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCFlexigrid

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCFlexigrid()
	if .F.
    	_MVCFlexigrid()
	endif
return