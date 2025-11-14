// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte  : WCabTitle - Definição do widget para cabeçalho
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 13.11.09 | 0000-BI TEAM          | 
// --------------------------------------------------------------------------------------
#include "dshIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WCabTitle
Componente utilizado como cabeçalho de janelas

@author		0000-BI TEAM
@version		P11
@since		13/11/2009
/*/
//-------------------------------------------------------------------------------------
extended widget WCabTitle 
	data oldHeight
	data oldWidth
	data oldTop
	data oldLeft
	
	method setCaption()
	method getCaption()   
	method setShowClose() 
	method setShowMaximize()
end extended widget WCabTitle
    
method setCaption(acValue) widget WCabTitle
	local oWidget := ::getWidMap():getWidget( "LBLCAPTION" )
	
	oWidget:setCaption( acValue )
	oWidget:refresh()
return


method getCaption() widget WCabTitle
	local oWidget := ::getWidMap():getWidget( "LBLCAPTION" )

return oWidget:getCaption()


//-------------------------------------------------------------------------------------
method setShowClose(lValue,oClose) widget WCabTitle
	local oWidget := ::getWidMap():getWidget( "BTNCLOSE" )
	
	oWidget:setVisible( lValue )
//	oWidget:addEvent(EV_MOUSE_CLICK,{ |event, ctx| ::execCommand('BtnClose_onClick', event) }, self)

return

//-------------------------------------------------------------------------------------
method setShowMaximize(lValue) widget WCabTitle
	local oWidget := ::getWidMap():getWidget( "BTNMAX" )
	
	oWidget:setVisible( lValue )
return

register extended widget WCabTitle 

	presentation widget 
		add style "cab_title"
		height 26
		width 100%
	
		add panel
			add style "left"
			top 0   
			bottom 0
			left 0
			width 10
		end panel
	
		add panel
			add style "center"
			top 0
			bottom 0
			left 10
			right 10
	
			add label name LBLCAPTION
				add style "cab_caption"
				top 5
				bottom 5
				left 2
				right 50 
	
		end panel
	
		add panel
			add style "right"	
			top 0   
			bottom 0
			right 0
			width 10
		end panel     
		
		add panel name BTNCLOSE
			add style "close"	
			top 4   
			bottom 0
			right 5
			width 18 
			hide               
			on click BtnClose_onClick()
		end panel     

		add panel name BTNMAX
			add style "maximizar"	
			top 4   
			bottom 0
			right 25
			width 18 
			hide 
			on click BtnMax_onClick()
		end panel     
		
	
	end presentation
	
	
	//-------------------------------------------------------------------------------------
	command BtnMax_onClick(e)         
		local oWidget := self:getParent()
		local cStyle  := "bi-maximized"
		
        if ascan(oWidget:getStyle(), {|x| x == cStyle}) > 0    
	        oWidget:setHeight(::oldHeight)
			oWidget:setWidth(::oldWidth)
			oWidget:setTop(::oldTop)
			oWidget:setLeft(::oldLeft)
			oWidget:removeStyle(cStyle)
			
        else
        	::oldHeight := oWidget:getHeight()
			::oldWidth := oWidget:getWidth()
			::oldTop := oWidget:getTop()
			::oldLeft := oWidget:getLeft() 
			
	        oWidget:setHeight(1)
			oWidget:setWidth(1)
			oWidget:setTop(0)
			oWidget:setLeft(0)        
			oWidget:addStyle(cStyle)
        endif
         
		oWidget:refresh()
		
	end command
	
		//-------------------------------------------------------------------------------------
	command BtnClose_onClick(e)      
		call closeWidGet( self:getParent() ) of ::getController()
	end command
                   

end widget
