#include "mvcIncs.ch"

// --------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} WGraph
WIDGET Graph

@author    BI TEAM
@version   P11
@since     06/01/2010
/*/
// --------------------------------------------------------------------------------------------------------------
extended widget DshGraph
	data cWidId 
	data cDshWidId
	
	method getWidID() 
	method setWidID() 
	method getDshWidID() 
	method setDshWidID() 
	method setGraphView()
	
end extended widget DshGraph
                      

method getWidID() widget DshGraph
return upper(::cWidId)


method setWidID(cValue) widget DshGraph
	::cWidId := cValue
return 


method getDshWidID() widget DshGraph
return upper(::cDshWidId)


method setDshWidID(cValue) widget DshGraph
	::cDshWidId := cValue
return 
                       

method setGraphView(oProtParm) widget DshGraph
	Local oWidget := ::getWidMap():getWidget( "WIDGGRAPH" ) 
	Local oCab := ::getWidMap():getWidget( "CABTITLE" )
	
	oCab:setCaption(oProtParm:getDefinition():Title)
	
	oWidget:setAxisTop(oProtParm:getDefinition():AxisTop)
	oWidget:setAxisLeft(oProtParm:getDefinition():AxisLeft)
	oWidget:setAxisBottom(oProtParm:getDefinition():AxisBottom)
	oWidget:setAxisRight(oProtParm:getDefinition():AxisRight)
	oWidget:setAxises(oProtParm:getDefinition():Axises)
	oWidget:setData(oProtParm:getData())
return


register extended widget DshGraph

//========================================= Presentation GRAPH ==================================================	
	presentation widget
	    width 200
		height 200
		resizable
		draggable
			helper original
		
		add widget WCabTitle name CABTITLE
			height 26
			width 100%
			caption "" 
			draghandle
		
		add panel
			top 26
			bottom 0
			width 100%
		
			add chart name WIDGGRAPH
				width 100%
				height 100%
						
	end presentation  
//===============================================================================================================	

end widget