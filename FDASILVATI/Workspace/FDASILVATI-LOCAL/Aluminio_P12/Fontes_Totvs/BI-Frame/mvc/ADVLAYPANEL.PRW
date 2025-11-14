// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : ADVLayPanel - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVLayPanel
Classe base que representa um componente visual container ADVPL

@author      0000 - BI TEAM            
@version   P11
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVLayPanel from ADVWidget

   //Construtor
   method ADVLayPanel() constructor

   //Destrutor
   method _endADVLayPanel()
   method initControl()
   method refresh()

   method getControl()
   method remove()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVLayPanel
Cria uma nova instância de ADVLayPanel

@param     aoRendered objeto que será renderizado
@author    0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVLayPanel(aoRendered) class ADVLayPanel

   paramtype 0 var aoRendered as object
   
   ::ADVWidget(aoRendered)
   aAdd(::FClassesName, "ADVLAYPANEL")
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVLayPanel
Finaliza a instância de ADVLayPanel

@author    0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVLayPanel() class ADVLayPanel

  ::_endADVWidget()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVLayPanel

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle 

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method remove() class ADVLayPanel

return

//-------------------------------------------------------------------------------------
method refresh() class ADVLayPanel
   if !isNull(::FControl)   
      ::doRefresh()
                 
      processMessages()
   endif  
return

//-------------------------------------------------------------------------------------
method getControl() class ADVLayPanel
   local cCol, cRow
   local nLayerPos := ::getRendered():getLayerPos()

   do case
      case nLayerPos == LAYER_LAYOUT_CENTER
         cCol := "CENTER"
         cRow := "CENTER"

      case nLayerPos == LAYER_LAYOUT_NORTH
         cCol := "NORTH"
         cRow := "NORTH"

      case nLayerPos == LAYER_LAYOUT_SOUTH
         cCol := "SOUTH"
         cRow := "SOUTH"

      case nLayerPos == LAYER_LAYOUT_EAST
         cCol := "EAST"
         cRow := "CENTER"

      case nLayerPos == LAYER_LAYOUT_WEST
         cCol := "WEST"
         cRow := "CENTER"
   endcase

return ::getRendered():getParent():getRender():getControl():getColPanel( cCol, cRow )

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVLayPanel()
   if .F.
       _ADVLayPanel()
   endif
return