#include "mvcIncs.ch"
#include "dshparm.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} vDshParameter
Definição da visão de parâmetros

@author    2481 - Paulo R Vieira
@version   P11
@since     06/01/2010
/*/
//-------------------------------------------------------------------------------------
register view DshParameter
	
	presentation WIZARD type dialog automap no show  
		width 600
		height 400
		caption STR0002 //###"Assistente"
		status bar off

		message NC_DATA_ERROR  process BIncDataError
 		message NC_DATA_OK     process BIncDataOK
		
		add panel
			top 5
			bottom 35
			width 1		
			
			show NAME
				top 10
				left 5
				width 80
			
			show DESCRIPT
				top 50
				left 5
				width 120
				
			show REQUIRED
				top 100
				left 5
				width 60
			
			show VL_DEFAULT
				top 150
				left 5
				width 60
				
		end panel
		
		add panel
			bottom 0
			width 1
			height 30
			
			add button name CANCELAR
				bottom 0
				right 5
				width 80
				height 23
				caption STR0003 //###"Cancelar"
				on click closeView()					
				
			add button name PROXIMO
				bottom 0
				right 175
				width 80
				height 23
				caption STR0004 //###"Finalizar"
				on click saveData()
				
		end panel   						
		
	end presentation
	
	//--------------------------------------------------------------------------------------
	command BIncDataError(aoEvent)
	
		bifwMsgStop( aoEvent:getParam() )
	
	end command
	
	//--------------------------------------------------------------------------------------
	command BIncDataChange(aoEvent)
	
//		::getWidMap():values2Widgets()
	
	end command
	
	//-------------------------------------------------------------------------------------
	command BIncDataOK(aoNotify)

	    local oContMain := biGetController("dshMain")
		presentation:dispatch( EV_CLOSE_VIEW, RC_OK )
		oContMain:execCommand("reLoadTree")

	return
	
	command saveData()
	
		presentation:dispatch(EV_SAVE_DATA)

	end command
	
	command closeView()
		
	  	presentation:dispatch(EV_CLOSE_VIEW, RC_CANCEL)
		
	end command
	
	command nextWizard()
		call saveData() of self
		call nextWizard("DshWidget") of ::getController()
	end command
	
	command prevWizard()
		call saveData() of self
		call prevWizard("DshWidget") of ::getController()
	end command
	
	command defineConection()
		call prevWizard("DshWidget") of ::getController()
	end command
	
	command wzdConnection()
		call saveData() of self
		call showGrid() of biGetController("CONNECTOR")
	end command
	
end view