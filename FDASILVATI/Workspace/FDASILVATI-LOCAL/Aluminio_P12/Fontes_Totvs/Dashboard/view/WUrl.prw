#include "mvcIncs.ch"

// --------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} WDshUrl
WIDGET URL

@author    BI TEAM
@version   P11
@since     05/02/2010
/*/
// --------------------------------------------------------------------------------------------------------------
extended widget DshUrl
	data cWidId 
	data cDshWidId
	
	method getWidID() 
	method setWidID() 
	method getDshWidID() 
	method setDshWidID() 
	method setURL()
	method setCaption()
	
end extended widget DshUrl
                      

method getWidID() widget DshUrl
return upper(::cWidId)


method setWidID(cValue) widget DshUrl
	::cWidId := cValue
return 


method getDshWidID() widget DshUrl
return upper(::cDshWidId)


method setDshWidID(cValue) widget DshUrl
	::cDshWidId := cValue
return 

method setURL(cURL) widget DshUrl
	local oWidget

	oWidget := ::getWidMap():getWidget( "WIDGETURL" ) 

	oWidget:setURL(cURL)		
return
      

method setCaption(cCaption) widget DshUrl
	local oCab  
	
	oCab 	:= ::getWidMap():getWidget( "CABTITLE" ) 

	oCab:setCaption(cCaption)		
return


register extended widget DshUrl

// ======================================== Presentation URL ====================================================	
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
		
		add frame name WIDGETURL url "http://www.totvs.com.br" 
			top 26
			bottom 0
			width 100%
						
	end presentation
// ==============================================================================================================	

	
end widget
