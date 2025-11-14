#include "mvcIncs.ch"

// --------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} WTable
WIDGET Table

@author    BI TEAM
@version   P11
@since     06/01/2010
/*/
// --------------------------------------------------------------------------------------------------------------
extended widget DshTable
	data cWidId 
	data cDshWidId
	
	method getWidID() 
	method setWidID() 
	method getDshWidID() 
	method setDshWidID() 
	method setTableView()
	
end extended widget DshTable
                      

method getWidID() widget DshTable
return upper(::cWidId)


method setWidID(cValue) widget DshTable
	::cWidId := cValue
return 


method getDshWidID() widget DshTable
return upper(::cDshWidId)


method setDshWidID(cValue) widget DshTable
	::cDshWidId := cValue
return 
                       
method setTableView(oView) widget DshTable    
	Local oWidget := ::getWidMap():getWidget( "WIDGTABLE" ) 
	Local oCab := ::getWidMap():getWidget( "CABTITLE" )
	
	oCab:setCaption(oView:getDefinition():Title)
	
	oWidget:setColumns(oView:getDefinition():Cols)
	oWidget:setData(oView:getData())
return


register extended widget DshTable

//========================================= Presentation TABLE ==================================================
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
			
		add table name WIDGTABLE
			width 100%
			height 100%
			
	end presentation
// ==============================================================================================================	

end widget