// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : MVCWidget - Definição básica da classe de componentes visuais
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0000 - BI TEAM           | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWidget
Classe base que representa um componente visual

@author    0000 - BI TEAM            
@version   P11
@since     05/08/2009
/*/
//-------------------------------------------------------------------------------------
class MVCWidget from MVCObject
	data FIntPad 
	data FEvents
	data FRender
	data FCaptures
	data FView

	data Resizable 	as property       
	data Controller as property
	data Parent     as property
	data Order      as property
	
	data Top        as property
	data Bottom     as property
	data Left       as property
	data Right      as property
	data Width      as property
	data Height     as property
	data ToolTip    as property
	
	data FTopPx
	data FBottomPx
	data FLeftPx
	data FRightPx
	data FWidthPx
	data FHeightPx
	
	data FHeightPct
	data FWidthPct
	data FStyle   
	data FStyleAux

	data Name       as property
	data Align      as property
	data Visible    as property
	data Enabled    as property
	data FReadOnly

	data Droppable			 as property //booleano indicando que objeto pode ou não receber drop
	data DropScope			 as property //scopo dos objetos que aceitam o drag do objeto atual
	data Draggable			 as property //booleano indicando que objeto pode ou não gerar drag
	data DragScope			 as property //scopo dos objetos que aceitam o drop do objeto atual
//data DragConstraint  as property //string 'PARENT' ou array de coordenadas => { x1, y1, x2, y2 }
//data DragGrid			   as property //array que indica o tamanho do deslocamento => { x, y }
	data DragHandle		   as property //Elemento que deve ser utilizado como handle
	data DragHelper		   as property 
	data DragOnContainer as property 

	//Construtor
	method MVCWidget() constructor
	method _new() constructor
	method getRender()
	method getIntPad()

	method getReadOnly()
	method setReadOnly() 
	
	//Destrutor
	method _endMVCWidget()

	method init()
	method doInit()
	method afterInit()
	method render()
  method getView()
  method setView()

	method getPxWidth()
	method getPxHeight()
	method getPxTop()
	method getPxBottom()
	method getPxLeft()
	method getPxRight()
	
	method getPctWidth()
	method getPctHeight()

	method adjWidth()
	method adjHeight()

	method doAdjWidth()
	method doAdjHeight()

	method getFactory()

	method dispatch()
	method event()
	method addEvent()
	method hasEvent()
	method hasSameEvent()
	method doEvent()
	method getEvents()
	method doWiProcEvent()
	method wiProcEvent()
	method beforeAct()
	method addCapture()
	method notify()
	method refresh()
	method doActivate()
	method addStyle()
	method removeStyle()
	method getStyle()
	method hasStyle()

	method doLostFocus()
	method doRefresh()

	method getClient()
	method dispose()

	method afterRender()
endclass

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCWidget
Cria uma nova instância de MVCWidget

@param       oOwner objeto pai
@param       oWidget container
@author      BI TEAM
@version     P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method MVCWidget( cName ) class MVCWidget

	paramtype 0 var cName as character optional default ""

	::MVCObject()

	if empty(cName)
		cName := ::FInternalID
	endif

	::fName := upper(cName)

	aAdd(::FClassesName, "MVCWIDGET")
	
	::FRender := nil
	::FIntPad := { 0, 0, 0, 0 }
	  
	::FEvents 	:= {}
	::FCaptures := {}
	::FStyle	:= {}
	::FStyleAux	:= {{},{}}

	::FAlign := VW_ALIGN_NONE

	::FTop 	   		:= nil
	::FBottom 		:= nil
	::FLeft 		:= nil
	::FRight		:= nil
	::FHeight 		:= nil
	::FWidth 		:= nil
                     
	::FTopPx		:= 0
	::FBottomPx		:= 0
	::FLeftPx		:= 0
	::FRightPx		:= 0
	::FHeightPx 	:= 0
	::FWidthPx 		:= 0
	::FHeightPct 	:= 0
	::FWidthPct 	:= 0
	
	::FVisible 		:= .T.

	::FEnabled    	:= .T.
	::FReadOnly		:= .F.

	//Atributos de drag & drop
	::FDraggable		:= .F.
	::FDroppable		:= .F.
	::FDragScope		:= 'default'
	::FDropScope		:= 'default'
	::FDragHelper		:= HELPER_CLONE
	::FDragOnContainer 	:= .F.          
	::FDragHandle		:= nil

	::FResizable	:= .F.
	::FToolTip		:= ""
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _endMVCWidget
Destrói o objeto

@author      BI TEAM
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method _endMVCWidget() class MVCWidget

	::FController := nil
	::FRender := nil
	::FEvents := nil
	::FCaptures := nil
	::FView := nil

	::_endMVCObject()

return

//-------------------------------------------------------------------------------------
method setParent(aoParent) class MVCWidget

	if !isNull(::FParent)
	  ::FParent:getWidShow():removeWidget(self)
	endif

	if !isNull(aoParent)    
    if isNull(aoParent:getClient())
	    ::FParent := aoParent
    else
	    ::FParent := aoParent:getClient()
	  endif  
	  if isNull(::FParent)
	    ::FParent := aoParent
    endif                  
    ::FParent:getWidShow():addWidget(self)
  else
	  ::FParent := nil
  endif

  if !isNull(::FParent)
    ::adjWidth()
    ::adjHeight()
  endif

return  

//-------------------------------------------------------------------------------------
method getParent() class MVCWidget

return ::FParent

//-------------------------------------------------------------------------------------
method setOrder(anOrder) class MVCWidget

	::FParent:FWidShow:setOrder(self, anOrder)
	
return  

//-------------------------------------------------------------------------------------
method getOrder() class MVCWidget

return ::FParent:FWidShow:getOrder(self)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Recupera o objeto 'render'

@author      BI TEAM
@version   P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method getRender() class MVCWidget 
   
  if isNull(::FRender)
    ::initRender()
  endif  

return ::FRender

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} adjHeight
Calcula as coordenadas Height para o plano cartesiano 

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//------------------------------------------------------------------------------------- 
method adjHeight() class MVCWidget 
	local oParent := ::getParent()
	local oBiApp  := biGetApp()
	local aIntPad := {}
	local nParent := 0
	
	local nTop		:= ::getTop()
	local nHeight	:= ::getHeight()
	local nBottom	:= ::getBottom()
	
	local nHeightPx		:= 0
	local nBottomPx		:= 0
	local nTopPx		:= 0
	
	if !isNull( oParent )
		aIntPad := oParent:getIntPad()
		nParent := oParent:getPxHeight() - aIntPad[4] - aIntPad[1]
	else
		nParent := oBiApp:getHeight()
	endif
	//Converte percentual em pixels
	if !isnull(nHeight)
		if nHeight <= 1
			nHeight := int( nParent * nHeight )
		endif
	endif
	
	if !isNull( nTop ) .and. !isNull( nBottom )
		nHeightPx 	:= nParent-nBottom-nTop
		nTopPx 		:= nTop
		nBottomPx	:= nTopPx+nHeightPx
	elseif !isNull( nTop ) .and. !isNull( nHeight )
		nHeightPx 	:= nHeight
		nTopPx 		:= nTop
		nBottomPx	:= nTopPx+nHeightPx
	elseif !isNull( nBottom ) .and. !isNull( nHeight )
		nHeightPx 	:= nHeight
		nBottomPx	:= nParent-nBottom
		nTopPx 		:= nParent-nHeight-nBottom
	elseif  !isNull( nHeight )
		nHeightPx 	:= nHeight
	endif
	
	if nParent > 0
		::FHeightPct := int( ( nHeightPx * 100 ) / nParent )
	else
		::FHeightPct := 0
	endif
	
	::FHeightPx 	:= nHeightPx
	::FTopPx 		:= nTopPx
	::FBottomPx 	:= nBottomPx

	::doAdjHeight()
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} adjWidth
Calcula as coordenadas Width para o plano cartesiano

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method adjWidth() class MVCWidget 
	local oParent := ::getParent()
	local oBiApp  := biGetApp()
	local aIntPad := {}
	local nParent := 0
	
	local nLeft		:= ::getLeft()
	local nWidth	:= ::getWidth()
	local nRight	:= ::getRight()
	
	local nWidthPx		:= 0
	local nRightPx		:= 0
	local nLeftPx		:= 0
	
	if !isNull( oParent )
		aIntPad := oParent:getIntPad()
		nParent := oParent:getPxWidth() - aIntPad[3] - aIntPad[2]
	else
		nParent := oBiApp:getWidth()
	endif
	
	//Converte percentual em pixels
	if !isnull(nWidth)
		if nWidth <= 1
			nWidth := int( nParent * nWidth )
		endif
	endif
	
	if !isNull( nLeft ) .and. !isNull( nRight )
		nWidthPx 	:= nParent-nRight-nLeft
		nLeftPx 	:= nLeft
		nRightPx	:= nLeftPx+nWidthPx
	elseif !isNull( nLeft ) .and. !isNull( nWidth )
		nWidthPx 	:= nWidth
		nLeftPx 	:= nLeft
		nRightPx	:= nLeftPx+nWidthPx
	elseif !isNull( nRight ) .and. !isNull( nWidth )
		nWidthPx 	:= nWidth
		nRightPx	:= nParent-nRight
		nLeftPx 	:= nParent-nWidth-nRight
	elseif !isNull( nWidth )
		nWidthPx 	:= nWidth
	endif
	
	if nParent > 0
		::FWidthPct := int( ( nWidthPx * 100 ) / nParent )
	else
		::FWidthPct := 0
	endif
	
	::FWidthPx 	:= nWidthPx
	::FLeftPx 	:= nLeftPx
	::FRightPx 	:= nRightPx

	::doAdjWidth()
return


//-------------------------------------------------------------------------------------
method doAdjWidth() class MVCWidget

return

//-------------------------------------------------------------------------------------
method doAdjHeight() class MVCWidget 

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getFactory()
Recupera o "factory" de widgets.

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009

/*/
//-------------------------------------------------------------------------------------
method getFactory() class MVCWidget
	
return biWidgetFactory()

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getAlign()
Recupera o alinhamento

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009

/*/
//-------------------------------------------------------------------------------------
method getAlign() class MVCWidget
	
return ::FAlign

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setAlign()
Ajusta o alinhamento

@author      0548 - Alan Cândido
@version   P11 
@since      15/07/2009

/*/
//-------------------------------------------------------------------------------------
method setAlign(anValue) class MVCWidget

	::FAlign := anValue

return 

//-------------------------------------------------------------------------------------
method getName() class MVCWidget

return ::FName

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} render
Método abstrato para renderização do objeto

@author      BI TEAM
@version    P11 
@since       05/08/2009
/*/
//-------------------------------------------------------------------------------------
method render() class MVCWidget
	::FStyleAux := { aClone( ::FStyle ), {} }
	::doRender()
	::afterRender()
	::FStyleAux := { {},{} }
return

method afterRender() class MVCWidget

	if !isNull( ::FRender )
		::FRender:afterRender()
	endif

return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dispatch
Repassa eventos 'padrao' para o 'controller'

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method dispatch(anEventCode, axParam, aoContext) class MVCWidget

return ::getController():dispatch(iif(isNull(aoContext), ::getView():getPresentation(), aoContext), anEventCode, axParam)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} event
Trata os eventos

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method event(anEventCode, axParam) class MVCWidget
	local oEvent

  if ::hasEvent(anEventCode)
	  oEvent := MVCEvent():MVCEvent(anEventCode, self)
	  oEvent:setParam(axParam)
  	::doEvent(oEvent)
	  oEvent:_end()
  endif
  
return
	 
method doEvent(aoEvent) class MVCWidget
	local nLen, nInd, nTargetCode, xRet

	paramtype 0 var aoEvent as object

	nLen := len(::FEvents)

	if nLen > 0              
		nTargetCode := aoEvent:getCode()

		for nInd := 1 to nLen
			if ::FEvents[nInd, 1] == nTargetCode
        if valType(::FEvents[nInd, 3]) == "O"
		      xRet := eval(::FEvents[nInd, 2], aoEvent, ::FEvents[nInd, 3])
				else  
				  xRet := eval(::FEvents[nInd, 2], aoEvent, ::getView())
				endif  
			endif
		next
	endif
 
return xRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addEvent
Adiciona códigos de eventos a serem tratados.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method addEvent( anCode, acbAction, aoContext ) class MVCWidget
	local bCode, xRet, cAux

	paramtype 0 var anCode as numeric, character
	paramtype 1 var acbAction as character, block
	paramtype 2 var aoContext as object, numeric optional default self

	if valtype( acbAction ) == "C"
		cAux := allTrim( acbAction )
		if !( left( cAux, 1 ) == "{" )
			cAux := "{||" + cAux + "}"
		endif
	else
		cAux := bifwStr(acbAction, .T.)
	endif

	bCode := &( cAux )
  
  if !::hasSameEvent(anCode, bCode)
	  aAdd(::FEvents, {anCode, bCode, aoContext, {} } )
	  xRet := atail(::FEvents)
  endif
  
return xRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} hasEvent
Verifica se evento esta sendo tratado

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method hasEvent(anCode) class MVCWidget
	
	paramtype 0 var anCode as numeric, character

return ascan(::FEvents, { |x| x[1] == anCode } ) > 0


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} hasSameEvent
Verifica se evento o evento já existe e se "aponta" para o mesmo processamento

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method hasSameEvent(anCode, bCode) class MVCWidget
  local nPos, lRet := .f., aEvent
  
	paramtype 0 var anCode as numeric, character
	paramtype 1 var bCode  as block
  
  nPos := ascan(::FEvents, { |x| x[1] == anCode } )
  if nPos > 0
    aEvent := ::FEvents[nPos]
    lRet := ( bifwStr(bCode, .t.) == bifwStr(aEvent[2], .T.))
  endif
  
return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setView
Ajusta a propriedade View

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method setView( aoValue ) class MVCWidget
	
	::FView := aoValue 
	
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getView
Recupera a propriedade View

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method getView() class MVCWidget
	
return ::FView

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getEvents
Recupera a lista de eventos

@author		0000 - BI TEAM            
@version	P11 
@since		10/08/2009
/*/
//-------------------------------------------------------------------------------------
method getEvents( ) class MVCWidget
	
return ::FEvents

// --------------------------------------------------------------------------------------
method wiProcEvent(acEvent, xPar) class MVCWidget
	local cEvent := acEvent
	local aParams := dwToken(cEvent, ":", .f.)
 
return ::doWiProcEvent(aParams[1], -(hex2Int(aParams[2])), xPar)

method doWiProcEvent(acTarget, anEventCode, xParams) class MVCWidget
	local lRet := .f.

	if acTarget == ::getUID()
	 lRet := ::event(anEventCode, xParams)
	endif

return lRet

method getIntPad() class MVCWidget

return aClone(::FIntPad)
		

//------------------------------------------------------------------------------------- 
method getVisible() class MVCWidget 

return ::FVisible

//-------------------------------------------------------------------------------------
method setVisible(alValue) class MVCWidget

	if !(::FVisible == alValue)
	 ::FVisible := alValue
	 ::event(EV_SHOW, alValue)
	endif  
	 
return

//-------------------------------------------------------------------------------------

method init() class MVCWidget

  ::doInit()
  ::afterInit()

return

method doInit() class MVCWidget

return

method afterInit() class MVCWidget

return

//-------------------------------------------------------------------------------------
method beforeAct() class MVCWidget
  ::event(EV_BEFORE_ACTIVATE)
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} notify
Trata as notificações

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009
@return		
/*/
//-------------------------------------------------------------------------------------
method notify(anNotifyCode, axParam) class MVCWidget
	local oNotify
	local nLen, nInd, nTargetCode, aAux
	
	aAux := ::FCaptures
	nLen := len(aAux)
	if nLen > 0
		oNotify := MVCNotify():MVCNotify(anNotifyCode, axParam)
		nTargetCode := oNotify:getCode()
		for nInd := 1 to nLen
			if aAux[nInd, 1] == nTargetCode
				eval(aAux[nInd, 2], oNotify, aAux[nInd, 3])
			endif
		next
	endif

return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addCapture
Adiciona códigos de notificações a serem capturados.

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method addCapture(anCode, acbAction) class MVCWidget

	paramtype 0 var anCode as numeric, character
	paramtype 1 var acbAction as character, block
	
	aAdd(::FCaptures, { anCode, acbAction, self } )

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doActivate
Dispara o evento EV_ACTIVATE

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method doActivate() class MVCWidget

	::event(EV_ACTIVATE)

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} refresh
Atualiza o componente AdvPL/Html

@author		0548 - Alan Cândido
@version	P11 
@since		15/07/2009

/*/
//-------------------------------------------------------------------------------------
method refresh() class MVCWidget
//TODO: Implementar o conceito de begin/end update
	if !isNull(::FRender)
		::doRefresh()
		::FRender:refresh()
		::FStyleAux := { {},{} }
	endif  
	
	
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} addStyle
Adiciona estilo

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method addStyle(cStyle) class MVCWidget

  if ascan(::FStyle, {|x| x == cStyle } ) == 0
	  aadd( ::FStyle, cStyle )
	  aadd( ::FStyleAux[1], cStyle )
	endif
	  
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} removeStyle
Remove estilo

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method removeStyle(cStyle) class MVCWidget
	local nPos := 0
	local bRet := .F.
	
	cStyle := lower(cStyle)	
	nPos := aScan( ::FStyle, {|x| lower(x) == cStyle} )

	if nPos > 0
		aDel( ::FStyle, nPos )
		aSize( ::FStyle , len( ::FStyle ) - 1 )
		bRet := .T.
	endif
	
	aadd( ::FStyleAux[2], cStyle )
return bRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} hasStyle
Remove estilo

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method hasStyle(cStyle) class MVCWidget
	local nPos := 0
	local bRet := .F.
	
	cStyle := lower(cStyle)	
	nPos := aScan( ::FStyle, {|x| lower(x) == cStyle} )

	bRet := ( nPos > 0 )

return bRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MVCPanel
Retorna estilos

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getStyle() class MVCWidget 
return aclone(::FStyle)


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getTop
Retorna propriedade top

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getTop() class MVCWidget
return ::FTop


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setTop
Define propriedade top

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method setTop(anValue) class MVCWidget
	::FTop := anValue
	::adjHeight()
return
      

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getBottom
Retorna propriedade bottom

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getBottom() class MVCWidget 
return ::FBottom 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setBottom
Define propriedade bottom

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method setBottom(nValue) class MVCWidget
	::FBottom := nValue
	::adjHeight()
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getLeft
Retorna propriedade Left

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getLeft() class MVCWidget 
return ::FLeft


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setLeft
Define propriedade left

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method setLeft(anValue) class MVCWidget
	::FLeft := anValue
	::adjWidth()
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getRight
Retorna propriedade Right

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getRight() class MVCWidget 
return ::FRight 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setRight
Adiciona propriedade Right

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method setRight(nValue) class MVCWidget
	::FRight := nValue
	::adjWidth()	
return


//------------------------------------------------------------------------------------- 
method getHeight() class MVCWidget 
return ::FHeight

//-------------------------------------------------------------------------------------
method setHeight( anValue ) class MVCWidget
	::FHeight := anValue
	::adjHeight()
return


//------------------------------------------------------------------------------------- 
method getWidth() class MVCWidget 
return ::FWidth

//-------------------------------------------------------------------------------------
method setWidth(anValue) class MVCWidget
	::FWidth := anValue
	::adjWidth()
return
      

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPxTop
Retorna propriedade top calculada internamente

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getPxTop() class MVCWidget 
return ::FTopPx 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPxBottom
Retorna propriedade bottom calculada internamente

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getPxBottom() class MVCWidget 
return ::FBottomPx


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPxLeft
Retorna propriedade left calculada internamente

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getPxLeft() class MVCWidget 
return ::FLeftPx


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getPxRight
Retorna propriedade right calculada internamente

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getPxRight() class MVCWidget 
return ::FRightPx


//------------------------------------------------------------------------------------- 
method getPxWidth() class MVCWidget 
return ::FWidthPx


//------------------------------------------------------------------------------------- 
method getPxHeight() class MVCWidget 
return ::FHeightPx


//------------------------------------------------------------------------------------- 
method getPctWidth() class MVCWidget 
return ::FWidthPct


//------------------------------------------------------------------------------------- 
method getPctHeight() class MVCWidget 
return ::FHeightPct


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDraggable
Define que o widget pode ser movido

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method setDraggable( alValue ) class MVCWidget
	paramtype 0 var alValue as logical
	::FDraggable := alValue
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDraggable
Retorna se o widget pode ser movido

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getDraggable() class MVCWidget 
return ::FDraggable 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDroppable
Define que o widget aceita DROP de outros widgets

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method setDroppable( alValue ) class MVCWidget
	paramtype 0 var alValue as logical
	::FDroppable := alValue
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDroppable
Retorna se o widget pode ser movido

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getDroppable() class MVCWidget 
return ::FDroppable


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDropScope
Define que o scopo DROP

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method setDropScope( acValue ) class MVCWidget
	paramtype 0 var acValue as character
	::FDropScope := lower( acValue )
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDroppable
Retorna se o scopo DROP

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getDropScope() class MVCWidget 
return ::FDropScope


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDragScope
Define que o scopo DRAG

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method setDragScope( acValue ) class MVCWidget
	paramtype 0 var acValue as character
	::FDragScope := lower( acValue )
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDragScope
Retorna se o scopo DRAG

@author    1431 - BI Team
@version   P11
@since     09/11/2009
/*/
//-------------------------------------------------------------------------------------
method getDragScope() class MVCWidget 
return ::FDragScope


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDragHelper
Retorna o comportamento do objeto drag

@author    1431 - BI Team
@version   P11
@since     04/12/2009
/*/
//-------------------------------------------------------------------------------------
method getDragHelper() class MVCWidget 
return ::FDragHelper


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDragHelper
Define o comportamento do objeto drag

@author    1431 - BI Team
@version   P11
@since     04/12/2009
/*/
//-------------------------------------------------------------------------------------
method setDragHelper(xValue) class MVCWidget 
	::FDragHelper := xValue
return 



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDragHandle
Retorna o objeto DragHandle

@author    1431 - BI Team
@version   P11
@since     04/12/2009
/*/
//-------------------------------------------------------------------------------------
method getDragHandle() class MVCWidget 

return ::FDragHandle



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDragHandle
Define o objeto DragHandle

@author    1431 - BI Team
@version   P11
@since     04/12/2009
/*/
//-------------------------------------------------------------------------------------
method setDragHandle(xValue) class MVCWidget 

	::FDragHandle := xValue
return 



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setDragOnContainer
Permitir mover o objeto apenas dentro do objeto pai

@author    1431 - BI Team
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
method setDragOnContainer( alValue ) class MVCWidget
	paramtype 0 var alValue as logical
	::FDragOnContainer := alValue
return


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getDragOnContainer
Retorna True caso permita mover o objeto apenas dentro do objeto pai

@author    1431 - BI Team
@version   P11
@since     07/12/2009
/*/
//-------------------------------------------------------------------------------------
method getDragOnContainer() class MVCWidget
return ::FDragOnContainer 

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
method _new() class MVCWidget

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} doLostFocus
Evento de tratamento de perda de foco

@param      
@author     0000 - BI TEAM            
@version    P11 
@since      05/08/2009
/*/
//-------------------------------------------------------------------------------------
method doLostFocus() class MVCWidget
   local xRet := .T.

   ::event(EV_LOST_FOCUS)
   
return xRet

method doRefresh() class MVCWidget

return

// --------------------------------------------------------------------------------------
method getEnabled() class MVCWidget

return ::FEnabled

method setEnabled(alValue) class MVCWidget

  if !(::FEnabled == alValue)
    ::FEnabled := alValue
    ::refresh()
  endif
    
return 

// --------------------------------------------------------------------------------------
method getReadOnly() class MVCWidget

return ::FReadOnly

method setReadOnly(alValue) class MVCWidget

  if !(::FReadOnly == alValue)
    ::FReadOnly := alValue
    ::refresh()
  endif

return 

// --------------------------------------------------------------------------------------
method getResizable() class MVCWidget

return ::FResizable

method setResizable(alValue) class MVCWidget

  if !(::FResizable == alValue)
    ::FResizable := alValue
    ::refresh()
  endif
    
return 


// --------------------------------------------------------------------------------------
method getToolTip() class MVCWidget
return ::FToolTip

method setToolTip(alValue) class MVCWidget
	::FToolTip := alValue
return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} setController
Ajusta o "controller".

@author      BI TEAM
@version   P11
@since      14/09/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method setController(aoValue) class MVCWidget

	::FController := aoValue

return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} getController
Recupera o "controller".

@author      BI TEAM
@version   P11
@since      14/09/2009
@return      
/*/
//-------------------------------------------------------------------------------------
method getController() class MVCWidget
  
  if isNull(::FController)                        
    ::FController := ::getView():getController()
  endif
      
return ::FController

method getClient() class MVCWidget

return nil

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} dispose
Remove objeto

@author    BI TEAM
@version   P11
@since     15/01/2010
@return      
/*/
//-------------------------------------------------------------------------------------
method dispose() class MVCWidget

  if valtype( ::FRender ) == "O"
		::FRender:remove()
  endif                   
	
	::FStyleAux := { ::getStyle(),{} }
return 

// --------------------------------------------------------------------------------------
// Força a publicação do fonte
// --------------------------------------------------------------------------------------
function _MVCWidget()
	if .F.
		_MVCWidget()
	endif
return
