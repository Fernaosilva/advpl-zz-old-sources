// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : ADVWidget - Definição básica da classe de componentes ADVPL (container)
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVWidget
Classe base que representa um componente visual container ADVPL

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class ADVWidget from bifwObject
   data FRendered
   data FControl

   //Construtor
   method ADVWidget() constructor

   //Destrutor
   method _endADVWidget()

   method getControl()

   method render()
   method doRender()
   method afterRender()
   method initControl()
   method getRendered()

  method refresh()
  method doRefresh()

  method assignEvents()
  method remove()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ADVWidget
Cria uma nova instância de ADVWidget

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ADVWidget(aoRendered) class ADVWidget

   paramtype 0 var aoRendered as object
   
   ::bifwObject()

   aAdd(::FClassesName, "ADVWIDGET" )
   
   ::FRendered := aoRendered
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endADVWidget
Finaliza instância de ADVWidget

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endADVWidget() class ADVWidget

   ::FRendered := nil
   ::_endbifwObject()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getControl
Recupera o controle ADV/PL

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getControl() class ADVWidget
    
return ::FControl

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Controla a renderização do objeto ADVPL

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method render() class ADVWidget

  if isNull(::FControl)
    ::initControl()
    ::assignEvents()  
  else
    //conout(">>>>> RENDER chamado em duplicidade")
  endif
  ::doRender()
  ::refresh()
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRender
Controla a renderização do objeto ADVPL

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRender() class ADVWidget

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getRendered
Recupera a propriedade Rendered

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getRendered() class ADVWidget

return ::FRendered

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} initControl
Inicializa o controle

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initControl() class ADVWidget
  
return
      


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} refresh
Força o refresh do controle em 'tela'

@author    0000 - BI TEAM            
@version   P11 
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
method refresh() class ADVWidget
  local  oRendered
  local	 oControl  := ::getControl() 

  if !isNull(oControl)   
    oRendered         := ::getRendered()
    
    oControl:nTop     := oRendered:getPxTop()
    oControl:nLeft    := oRendered:getPxLeft()

    oControl:nWidth   := oRendered:getPxWidth()
    oControl:nHeight  := oRendered:getPxHeight()

    if oRendered:instanceOf("MVCDialog")
      oControl:lVisible := oRendered:getVisible()
    else
      oControl:lVisibleControl := oRendered:getVisible()
    endif  

    if oRendered:getEnabled()
      oControl:enable()
    else
      oControl:disable()
    endif

    ::doRefresh()
    oControl:CoorsUpdate()
  	oControl:refresh()
    processMessages()
  endif  

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doRefresh
Atualiza as propriedades do objeto atual

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method doRefresh() class ADVWidget

return

//-------------------------------------------------------------------------------------
method afterRender() class ADVWidget

return

method assignEvents() class ADVWidget
  local oRendered := ::getRendered()
  local oControl := ::getControl()
  local aEvents := oRendered:getEvents()

  if oRendered:hasEvent(EV_LOST_FOCUS)
    oControl:bLostFocus := {||oRendered:doLostFocus()}
  endif
  
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} remove
Remove o Objeto

@author    0000 - BI Team
@version   P11 
@since	   18/08/2009
/*/
//-------------------------------------------------------------------------------------
method remove() class ADVWidget
//	local oControl := ::FControl

//  oControl:end()
  ::FControl := nil
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _ADVWidget()
   if .F.
      _ADVWidget()
   endif
return