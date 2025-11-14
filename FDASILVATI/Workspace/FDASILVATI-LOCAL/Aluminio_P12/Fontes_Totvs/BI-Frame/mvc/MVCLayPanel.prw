// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCLayPanel - Widget LayPanel
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLayPanel
Componente visual LayPanel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLayPanel from MVCPanel
   data LayerPos 	as property      
   data Closable 	as property      
   data Slidable	as property  
   data Spacing	as property

   method MVCLayPanel() constructor
	method _new() constructor
   method _endMVCLayPanel()
   
   method setWidth()
   method setHeight()  
   
   method adjLayers()
  
   method doRender()
  method initRender()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLayPanel
Cria uma nova instância de MVCLayPanel

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLayPanel( cName ) class MVCLayPanel

   paramtype 0 var cName as character

   ::MVCPanel( cName )   
   aAdd( ::FClassesName, "MVCLAYPANEL" )  

   ::FResizable	:= .F.
   ::FClosable		:= .F.
   ::FSlidable		:= .F.

	::FSpacing		:= 0
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCLayPanel
Finaliza a instância de MVCLayPanel

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCLayPanel() class MVCLayPanel

   ::_endMVCPanel()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCLayPanel

   if isNull(::FRender)
      ::FRender := ::getFactory():newLayPanel(self)
   endif

return

method doRender() class MVCLayPanel

   _Super:doRender()

return

//-------------------------------------------------------------------------------------
method setLayerPos( nLayerPos ) class MVCLayPanel

   ::FLayerPos := nLayerPos
   
   if nLayerPos == LAYER_LAYOUT_NORTH .or. nLayerPos == LAYER_LAYOUT_SOUTH
      //Ajusta a largura para 100%
      ::setWidth( 1 )
   endif

return

//-------------------------------------------------------------------------------------
method getLayerPos() class MVCLayPanel

return ::FLayerPos 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getClosable
Recupera se o layer pode ser fechado

@return 	 Boolean
@author      1431 - BI Team
@version     P11 
@since       10/11/2009
/*/
//-------------------------------------------------------------------------------------
method getClosable() class MVCLayPanel
return ::FClosable


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setClosable
Define se o layer pode ser fechado

@param      lValue
@author     1431 - BI Team
@version    P11 
@since      10/11/2009
/*/
//-------------------------------------------------------------------------------------
method setClosable(lValue) class MVCLayPanel
	::FClosable := lValue
return 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getSlidable
Recupera se o layer pode ser deslisavel quando estiver fechado

@return 	 Boolean
@author      1431 - BI Team
@version     P11 
@since       10/11/2009
/*/
//-------------------------------------------------------------------------------------
method getSlidable() class MVCLayPanel
return ::FSlidable


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setSlidable
Define se o layer pode ser deslisavel quando estiver fechado

@param      lValue
@author     1431 - BI Team
@version    P11 
@since      10/11/2009
/*/
//-------------------------------------------------------------------------------------
method setSlidable(lValue) class MVCLayPanel
	::FSlidable := lValue
return 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getSpacing
Recupera o espacamento entre layers

@return 	 Numeric
@author      1431 - BI Team
@version     P11 
@since       10/11/2009
/*/
//-------------------------------------------------------------------------------------
method getSpacing() class MVCLayPanel
return ::FSpacing


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setSpacing
Define espacamento entre layers

@param      nValue
@author     1431 - BI Team
@version    P11 
@since      10/11/2009
/*/
//-------------------------------------------------------------------------------------
method setSpacing(nValue) class MVCLayPanel

	::FSpacing := nValue
	
return

//-------------------------------------------------------------------------------------
method setWidth(anValue) class MVCLayPanel
	local nPos := ::getLayerPos()

	_Super:setWidth(anValue)
   
	if ( nPos == LAYER_LAYOUT_EAST ) .or. ( nPos == LAYER_LAYOUT_WEST )
		::adjLayers()
	endif
		
return

//-------------------------------------------------------------------------------------
method setHeight(anValue) class MVCLayPanel
	local nPos := ::getLayerPos()

	_Super:setHeight(anValue)

	if ( nPos == LAYER_LAYOUT_NORTH ) .or. ( nPos == LAYER_LAYOUT_SOUTH )
		::adjLayers()
	endif

return

//-------------------------------------------------------------------------------------
method adjLayers() class MVCLayPanel
	local oParent := ::getParent()
	
	if !isNull( oParent ) 

		oParent:adjLayers()

	endif

return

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
method _new() class MVCLayPanel

return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLayPanel()
   if .F.
      _MVCLayPanel()
   endif
return