// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte  : WItemTree - Definição do widget para cabeçalho
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 13.11.09 | 0000-BI TEAM          | 
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

extended widget WItemTree
  data IDWidget
  		
  method setIconClick()
  method setLabelClick()
  method setCaption()
  method addIconStyle() 
  method addLabelStyle() 
  method setIDWidget() 
  method getIDWidget()
  method setDraggable()
  method setDragScope()  
  method setToolTipIcon()  
   
end extended widget WItemTree

//-------------------------------------------------------------------------------------
method setIconClick(bValue,oValue, cExecInClient, cMessage) widget WItemTree
	local oWidget := ::getWidMap():getWidget( "ICON" )
	Local aEvents
		
	aEvents := oWidget:addEvent(EV_MOUSE_CLICK, bValue, oValue)
	
	If !empty(cExecInClient)
		aEvents[4] := {cExecInClient, {cMessage}}
	EndIf                                           
	//TODO: Reestruturar
return


//-------------------------------------------------------------------------------------
method setLabelClick(bValue,oValue) widget WItemTree
	local oWidget := ::getWidMap():getWidget( "LBLCAPTION" )
	oWidget:addEvent(EV_MOUSE_CLICK, bValue, oValue)
return

//-------------------------------------------------------------------------------------
method setCaption(acValue) widget WItemTree
	local oWidget := ::getWidMap():getWidget( "LBLCAPTION" )

	oWidget:setCaption(acValue)
return

//-------------------------------------------------------------------------------------
method setDraggable(acValue) widget WItemTree
	local oWidget := ::getWidMap():getWidget( "LBLCAPTION" )

	oWidget:setDraggable(acValue)
return   

//-------------------------------------------------------------------------------------
method setDragScope(acValue) widget WItemTree
	local oWidget := ::getWidMap():getWidget( "LBLCAPTION" )

	oWidget:setDragScope(acValue)
return   

//-------------------------------------------------------------------------------------
method addIconStyle( cStyle ) widget WItemTree
	local oWidMap := ::getWidMap()

	cStyle := lower(cStyle)
	oWidMap:getWidget( "ICON" ):addStyle( cStyle )

	_Super:addStyle(cStyle)
return    

//-------------------------------------------------------------------------------------
method addLabelStyle( cStyle ) widget WItemTree
	local oWidMap := ::getWidMap()

	cStyle := lower(cStyle)
	oWidMap:getWidget( "LBLCAPTION" ):addStyle( cStyle )

	_Super:addStyle(cStyle)
return    



//-------------------------------------------------------------------------------------
method setIDWidget(cValue) widget WItemTree
	::IDWidget := cValue
return

//-------------------------------------------------------------------------------------
method getIDWidget() widget WItemTree
return ::IDWidget


//-------------------------------------------------------------------------------------
method setToolTipIcon(cValue) widget WItemTree
	local oWidget := ::getWidMap():getWidget( "ICON" )
	oWidget:setToolTip(cValue)
return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WItemTree
Componente utilizado como item da Tree

@author		0000-BI TEAM
@version		P11
@since		23/11/2009
/*/
//-------------------------------------------------------------------------------------
register extended widget WItemTree
  
//-------------------------------------------------------------------------------------
presentation widget
 	height 16
 	scroll none
 	add style "bi-treeitem"

 	add panel name ICON
  		left 0
 		width 16
  		height 16
 	end panel
	
 	add label name LBLCAPTION
	  	left 20 
	  	
	
end presentation

end widget