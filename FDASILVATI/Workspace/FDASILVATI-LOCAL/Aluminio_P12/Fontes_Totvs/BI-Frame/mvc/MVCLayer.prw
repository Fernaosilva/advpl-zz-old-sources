// ####################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCLayer - Widget Layer
// ---------+-----------------------+--------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+--------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// ------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLayer
Componente visual Layer

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCLayer from MVCContainer
  data FLayPanel

  method MVCLayer() constructor
  method _new() constructor
  method _endMVCLayer()

  method doRender()   
  method initRender()

  method enableLayer()
  method disableLayer()

  method getLayer()
  method dispose()

  method adjLayers()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCLayer
Cria uma nova instância de MVCLayer

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCLayer( cName ) class MVCLayer

   paramtype 0 var cName as character

   ::MVCContainer( cName )

   aAdd( ::FClassesName, "MVCLAYER" )
 
   ::setAlign( VW_ALIGN_ALLCLIENT )

   ::FLayPanel := array(LAYER_QTD_LAYOUT)
   ::enableLayer( LAYER_LAYOUT_CENTER )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCLayer
Finaliza a instância de MVCLayer

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCLayer() class MVCLayer

   release object ::FWidShow
   ::_endMVCContainer()

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método para renderização do objeto

@author   0000 - BI TEAM            
@version  P11 
@since    05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCLayer

   if isNull(::FRender)
      ::FRender := ::getFactory():newLayer( self )
   endif

return

method doRender() class MVCLayer

	::adjLayers()

   ::getWidShow():applyAlign()

   ::getRender():render()   

   ::getWidShow():render() 
   
return

//-------------------------------------------------------------------------------------
method enableLayer( anLayer ) class MVCLayer
   local oLayer := nil

   oLayer := ::getLayer( anLayer )

   if isNull( oLayer )
      oLayer := ::getWidMap():newLayPanel()
      oLayer:setLayerPos( anLayer )

      ::FLayPanel[anLayer] := oLayer

      oLayer:setParent( self )

      ::adjLayers()
   endif

return oLayer

//-------------------------------------------------------------------------------------
method disableLayer( anLayer ) class MVCLayer
   local oLayer := nil

   if !( anLayer == LAYER_LAYOUT_CENTER )

      oLayer := ::getLayer( anLayer )
      oLayer:setParent( nil )

      ::getWidMap():removeWidget( oLayer )

      release object oLayer

      oLayer := nil

      ::adjLayers()
   endif

return

//-------------------------------------------------------------------------------------
method getLayer( anLayer ) class MVCLayer

return ::FLayPanel[anLayer]

//-------------------------------------------------------------------------------------
method adjLayers() class MVCLayer 

   local oLayNorth	:= nil
   local oLaySouth	:= nil
   local oLayEast		:= nil
   local oLayWest		:= nil
   local oLayCenter	:= nil   

   local nWidth		:= 1
   local nHeight		:= 1
   
   oLayCenter := ::getLayer( LAYER_LAYOUT_CENTER )
   oLayNorth  := ::getLayer( LAYER_LAYOUT_NORTH )
   oLaySouth  := ::getLayer( LAYER_LAYOUT_SOUTH )
   oLayEast   := ::getLayer( LAYER_LAYOUT_EAST )   
   oLayWest   := ::getLayer( LAYER_LAYOUT_WEST )

   if !isNull( oLayNorth )
      nHeight -= oLayNorth:getPctHeight() / 100
   endif

   if !isNull( oLaySouth )
      nHeight -= oLaySouth:getPctHeight() / 100
   endif

   if !isNull( oLayEast )
      nWidth -= oLayEast:getPctWidth() / 100
   endif

   if !isNull( oLayWest )
      nWidth -= oLayWest:getPctWidth() / 100
   endif

   oLayCenter:setWidth( nWidth )
   oLayCenter:setHeight( nHeight )

   if !isNull( oLayEast )
      oLayEast:setHeight( nHeight )
   endif

   if !isNull( oLayWest )
      oLayWest:setHeight( nHeight )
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
method _new() class MVCLayer

return

method dispose() class MVCLayer

  aEval(::FLayPanel, { |x, i| iif(isNull(x), nil, x:dispose()) })

  _Super:dispose()
  
return  

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCLayer()
   if .F.
      _MVCLayer()
   endif
return