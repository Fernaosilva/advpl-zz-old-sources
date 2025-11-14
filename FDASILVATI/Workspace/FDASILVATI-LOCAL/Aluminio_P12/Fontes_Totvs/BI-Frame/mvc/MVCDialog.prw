// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte   : MVCDialog - Definição básica da classe de componentes visuais dialog
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDialog
Classe base que representa um componente visual container

@author     0000 - BI TEAM            
@version    P11
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCDialog from MVCContainer
  data FObjBar
  data FAnchor
  data FClient

  data ReturnCode as property
  data StatusBar  as property
  data Caption    as property
  data PopUp      as property 
   
  //Construtor
  method MVCDialog() constructor
	method _new() constructor

  //Destrutor
  method _endMVCDialog()

  //Métodos    
  method doInit()

  method activate()
  method close()

  method doRender()
  method initRender()

  method getValue()
  method setValue()

  method updStatusMsg()

  method setAnchor()
  method getAnchor()

  method beforeAct()

  method execCommand(acCommand, ap1, ap2, ap3, ap4, ap5, ap6, ap7, ap8, ap9, apA)
  method getDragOnContainer()
  method setDragOnContainer()
  method getClient()
  method ncChangeData(aoNotify)
  
  method getAutoMap()
  method setAutoMap()
  method getAutoShow()
  method setAutoShow()
  method getStatusMsg()
  
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCDialog
Cria uma nova instância de MVCDialog

@param       oOwner objeto pai
@param       oWidget container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCDialog( cName ) class MVCDialog

   paramtype 0 var cName as character

   ::MVCContainer( cName )
   aAdd(::FClassesName, "MVCDIALOG")

   ::FReturnCode := RC_NO_PROCESS
   ::FAnchor := { nil, nil }
   ::FStatusBar := .F.
   ::FPopUp := .T.  
   
  	::FIntPad := { 0, 0, 0, 0 }              
   
   ::addEvent( EV_CLOSE_VIEW, { |event, ctx| ctx:dispatch(EV_CLOSE_VIEW, RC_CANCEL) } )
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCDialog
Destrói o objeto

@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCDialog() class MVCDialog

  ::_endMVCContainer()

return

//-------------------------------------------------------------------------------------
method doInit() class MVCDialog
  local oWidMap := ::getWidMap()

  ::FObjBar := oWidMap:newStatusBar("_STATUSBAR")
  ::FObjBar:setParent(self)
  ::FObjBar:setHeight(33)
  ::FObjBar:setAlign(VW_ALIGN_BOTTOM)
  
  ::FObjBar:setVisible(::getStatusBar())

  ::addCapture(NC_STATUS_MSG  , { |notify, ctx| ctx:updStatusMsg(notify, .f.) })
  ::addCapture(NC_STATUS_RESET, { |notify, ctx| ctx:updStatusMsg(notify, .t.) })
  ::addCapture(NC_CHANGE_DATA , { |notify, ctx| ctx:ncChangeData() })

  ::FClient := nil

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} activate
Ativa o objeto

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method activate() class MVCDialog

  ::getView():pushPresentation()
  
  ::beforeAct()
  ::doActivate()
  ::render()
  ::FRender:activate()

  ::getView():popPresentation()
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} close
Fecha o objeto visual (abstrato)

@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method close(anReturnCode) class MVCDialog 

  paramtype 0 var anReturnCode as numeric optional default RC_OK
  
  if isnull(::FRender)
    ::getRender()
  endif  
  
  if !isnull(::FRender)
    oRender := ::FRender
    oRender:close()
    ::dispose()
  endif
  
  ::setReturnCode(anReturnCode)

return

//-------------------------------------------------------------------------------------
method getAutoMap() class MVCDialog

return ::FAutoMap

//-------------------------------------------------------------------------------------
method setAutoMap(alValue) class MVCDialog

   ::FAutoMap := alValue

return

//-------------------------------------------------------------------------------------
method getAutoShow() class MVCDialog

return ::FAutoShow

//-------------------------------------------------------------------------------------
method setAutoShow(alValue) class MVCDialog

   ::FAutoShow := alValue
   
return

//-------------------------------------------------------------------------------------
method setReturnCode(anValue) class MVCDialog 

   ::FReturnCode := anValue

return

//-------------------------------------------------------------------------------------
method getReturnCode() class MVCDialog 
   
return ::FReturnCode
        
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método abstrato para renderização do objeto

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method initRender() class MVCDialog
   if isNull(::FRender)
     ::FRender := ::getFactory():newDialog(self)
   endif
return
method doRender() class MVCDialog

   ::getWidShow():applyAlign()
   
   ::getRender():render()


   ::getWidShow():render()
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setStatusBar
Ajusta a propriedade StatusBar

@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method setStatusBar(alValue) class MVCDialog
 
  paramtype 0 var alValue as logical

  ::FStatusBar := alValue
  ::FObjBar:setVisible(alValue)

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getStatusBar
Recupera a propriedade StatusBar

@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getStatusBar()class MVCDialog

return ::FStatusBar

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} updStatusMsg
Ajusta a mensagem da StatusBar

@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method updStatusMsg(aoNotify, alReset) class MVCDialog

  if ::getStatusBar()
    if alReset
      ::FObjBar:setMessage("")
    else
      ::FObjBar:setMessage(aoNotify:getParam())
    endif  
  endif

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getStatusMsg
Recupera a mensagem da StatusBar

@author      0000 - BI TEAM            
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getStatusMsg() class MVCDialog
   local cRet := ""

   if ::getStatusBar()
      cRet := ::FObjBar:getMessage()
   endif
   
return cRet

// --------------------------------------------------------------------------------------
method getValue(acWidgetName) class MVCDialog
  local oWidget := ::getWidMap():getWidget(acWidgetName)
   
return oWidget:getValue()

// --------------------------------------------------------------------------------------
method setValue(acWidgetName, axValue) class MVCDialog
  local oWidget := ::getWidMap():getWidget(acWidgetName)
  
  oWidget:setValue(axValue)
   
return

// --------------------------------------------------------------------------------------
method getCaption() class MVCDialog

return ::FCaption

// --------------------------------------------------------------------------------------
method setCaption(acValue) class MVCDialog

   ::FCaption := acValue

return

// --------------------------------------------------------------------------------------
method setAnchor(acAnchorX, acAnchorY) class MVCDialog

  if !isNull(acAnchorX)
    ::FAnchor[1] := acAnchorX
  endif

  if !isNull(acAnchorY)
    ::FAnchor[2] := acAnchorY
  endif
    
return 

// --------------------------------------------------------------------------------------
method getAnchor() class MVCDialog

return aClone(::FAnchor)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} beforeAct
Executa procedimentos antes da ativação

@author     0548 - Alan Cândido
@version    P11 
@since      15/07/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method beforeAct() class MVCDialog
    
  ::getWidMap():eval({ |x| x:beforeAct()})

return

method setPopUp(axValue) class MVCDialog 

  ::FPopUp := axValue

return

method getPopUp() class MVCDialog 

return ::FPopUp 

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
method _new() class MVCDialog

return

method execCommand(acCommand, ap1, ap2, ap3, ap4, ap5, ap6, ap7, ap8, ap9, apA) class MVCDialog

return ::getView():execCommand(acCommand, ap1, ap2, ap3, ap4, ap5, ap6, ap7, ap8, ap9, apA)

method getDragOnContainer() class MVCDialog

return ::getView():getDragOnContainer()

method setDragOnContainer(alValue) class MVCDialog

return ::getView():setDragOnContainer(alValue)

method getClient() class MVCDialog 

return self //::FClient

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ncChangeData
Processamento padrão para a notificação NC_CHANGE_DATA

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method ncChangeData(aoNotify) class MVCDialog

  ::getWidMap():values2Widgets()
  
return

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCDialog()
   if .F.
      _MVCDialog()
   endif
return