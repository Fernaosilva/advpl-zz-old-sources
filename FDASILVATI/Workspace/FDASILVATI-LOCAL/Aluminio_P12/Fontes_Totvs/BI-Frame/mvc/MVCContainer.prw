// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCContainer - "widget" container
// ---------+-----------------------+----------------------------------------------------
// Data       | Autor                         | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCContainer
Componente visual Panel

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCContainer from MVCWidget
  data WidShow   as property
  data layout    as property
  data automap   as property
  data autoShow  as property
  data Resizable as property

  data FWidMap

  method MVCContainer() constructor
	method _new() constructor
  method _endMVCContainer()

  method getWidMap()
  method addWidMap()
   
  method init()
 
  method doAdjWidth()
  method doAdjHeight()
  
  method event()
  method getWidget()
  method applyLayout()
  method getClient()
  method execCommand()
  method dispose()
  method notify()

endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCContainer
Cria uma nova instância de MVCContainer

@param       oOwner objeto pai
@param       oContainer container
@author      0000 - BI TEAM            
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCContainer( cName ) class MVCContainer
  paramtype 0 var cName as character

  ::MVCWidget( cName )

  aAdd( ::FClassesName, "MVCCONTAINER")
 
  ::FWidShow := MVCWidgetsShow():MVCWidgetsShow()
  ::FAutoMap := .F.
  ::FAutoShow := .T.
  ::FResizable := .F.
  ::FLayout := { LAYOUT_FREE, 1 }
   
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCContainer
Finaliza a instância de MVCContainer

@author      0000 - BI TEAM            
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCContainer() Class MVCContainer
  local oView := ::getView()
  local nInd, oAux, nLen
  
  oView:removePresentation(self)

  release object ::FWidShow
  if !isNull(::FWidMap)
    release object ::FWidMap
  endif
  ::_endMVCWidget()
     
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getWidShow
Recupera a lista de 'widgets' a serem apresentados

@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getWidShow() class MVCContainer
   
return ::FWidShow

//-------------------------------------------------------------------------------------
method getWidMap() class MVCContainer
	local oWidMap := nil
	local nLen := 0
	local nInd := 0

	if isNull( ::FWidMap )
		if ::getAutoMap()   
			oWidMap := MVCWidgetsMap():MVCWidgetsMap( ::getController():getFieldsMap(), ::getView() )
			if ::getAutoShow()
				nLen := oWidMap:childCount()
				for nInd := 1 to nLen
					oWidMap:childByPos(nInd):setParent( self )
				next
			endif
		else
			oWidMap := MVCWidgetsMap():MVCWidgetsMap(nil, ::getView() )
		endif
		::FWidMap := oWidMap
	endif

return ::FWidMap

//-------------------------------------------------------------------------------------
method addWidMap( aoWidMap ) class MVCContainer

  paramtype 0 var aoWidMap as object

  if isNull(::FWidMap)
    ::getWidMap()
  endif

  aEval(aoWidMap:getChildren(), { |x| ::FWidMap:addWidget(x) })
  aoWidMap:setFreeChildren(.f.)

return

//-------------------------------------------------------------------------------------
method getAutoMap() class MVCContainer

return ::FAutoMap

//-------------------------------------------------------------------------------------
method setAutoMap(alValue) class MVCContainer

   ::FAutoMap := alValue

return

//-------------------------------------------------------------------------------------
method getAutoShow() class MVCContainer

return ::FAutoShow

//-------------------------------------------------------------------------------------
method setAutoShow(alValue) class MVCContainer

   ::FAutoShow := alValue
   
return


//------------------------------------------------------------------------------------- 
method doAdjHeight() class MVCContainer 

  ::getWidShow():eval({ |x,i| x:adjHeight()})

return
      

//------------------------------------------------------------------------------------- 
method doAdjWidth() class MVCContainer

  ::getWidShow():eval({ |x| x:adjWidth()})

return


//------------------------------------------------------------------------------------- 
method event(anEventCode, axParam) class MVCContainer

  _Super:event(anEventCode, axParam)
                                             
  if anEventCode == EV_ACTIVATE .or. anEventCode == EV_SHOW
    ::getWidShow():eval({ |x| x:event(anEventCode, axParam)})
  endif
  
return .t.

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} notify
Trata as notificações

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method notify(anNotifyCode, axParam) class MVCContainer
  local aProcNotify := {}
  local aList, nInd, nLen, cUID
  
  _Super:notify(anNotifyCode, axParam)

	if anNotifyCode <> NC_STATUS_MSG
    aList := ::getWidMap():getChildren()
    nLen := len(aList)
    for nInd := 1 to nLen
      cUID := aList[nInd]:getUID()
      aAdd(aProcNotify, cUID)
      aList[nInd]:notify(anNotifyCode, axParam)
    next    

/*
    aList := ::getWidShow():getChildren()
    nLen := len(aList)
    for nInd := 1 to nLen
      cUID := aList[nInd]:getUID()
      if ascan(aProcNotify, {|x| x == cUID}) == 0
        aList[nInd]:notify(anNotifyCode, axParam)
      endif
    next
*/
  endif

return 

//------------------------------------------------------------------------------------- 
method init() class MVCContainer

  _Super:init()
  ::getWidShow():eval({ |x| x:init()})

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
method _new() class MVCContainer

return

// --------------------------------------------------------------------------------------
method getWidget(acWidgetName) class MVCContainer
   
return ::getWidMap():getWidget(acWidgetName)

//-------------------------------------------------------------------------------------
method getResizable() class MVCContainer

return ::FResizable

//-------------------------------------------------------------------------------------
method setResizable(alValue) class MVCContainer

   ::FResizable := alValue

return

//-------------------------------------------------------------------------------------
method setLayout(anLayout, axParam) class MVCContainer

  paramtype 0 var anLayout as numeric
     
  ::FLayout := { anLayout, axParam } 
  
return 

method getLayout() class MVCContainer

return ::FLayout

static _aLayOuts := { MVCLayCol():MVCLayCol() }

method applyLayout() class MVCContainer
  local aAux := ::getLayout()
  
  if !(aAux[1] == LAYOUT_FREE)
    _aLayouts[aAux[1]]:layout(self, aAux[2])
  endif
     
return

method getClient() class MVCContainer

return self 

method execCommand(acCommand, ap1, ap2, ap3, ap4, ap5, ap6, ap7, ap8, ap9, apA) class MVCContainer

return ::getView():execCommand(acCommand, ap1, ap2, ap3, ap4, ap5, ap6, ap7, ap8, ap9, apA)

method dispose() class MVCContainer

  ::getWidShow():eval({|x| x:dispose() })

  _Super:dispose()
  
return
      
// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCContainer()

   if .F.
      _MVCContainer()
   endif

return