// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCLabel - Widget Label
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLabel
Componente visual Label

@author		0000 - BI TEAM            
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLabel from MVCWidget
	data Caption as property
   
	//Construtor
	method MVCLabel() constructor
	method _new() constructor
	method _endMVCLabel()

	method doRender()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLabel
Cria uma nova instância de MVCLabel

@param     oOwner objeto pai
@param     oContainer container
@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLabel( cName ) class MVCLabel

	paramtype 0 var cName		as character

	::MVCWidget( cName )

	aAdd( ::FClassesName, "MVCLABEL" )

  ::setHeight( VW_WIDGET_LBL_HEIGHT )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCLabel
Finaliza a instância de MVCLabel

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCLabel() class MVCLabel

	::_endMVCWidget()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author    0000 - BI TEAM            
@version   P11 
@since	   05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class MVCLabel
  
  if isNull(::FRender)
    ::FRender := ::getFactory():newLabel(self)
  endif
  ::FRender:render()  

return

// --------------------------------------------------------------------------------------
method getCaption() class MVCLabel

return ::FCaption

// --------------------------------------------------------------------------------------
method setCaption(acValue) class MVCLabel

   ::FCaption := acValue
   ::refresh()

return self

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _new
Inicializa uma nova instância do objeto para efetuar a deserealização.
NÃO UTILIZA-LA PARA INSTANCIAR UM OBJETO.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		Instância do bifwObject
/*/
//-------------------------------------------------------------------------------------
method _new() class MVCLabel

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLabel()
	if .F.
    	_MVCLabel()
	endif
return